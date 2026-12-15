-- This code infers a BRAM when synthesized
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity leerPartitura is
    generic (
        DATA_WIDTH : integer := 16 ;   --- 512 direcciones de memoria dispobibles, es decir, partituras de hasta 512 notas
        ADDR_WIDTH : integer := 10     --- 12 bits por direccion
        ); 
    
    port (
        clk   : in std_logic;
        -- Comunicacion con neorv32
        reset : in std_logic; -- Negado
        enable: in STD_LOGIC; 
        -- Comunicacion con leer partitura
        addr_i: out unsigned(ADDR_WIDTH-1 downto 0);
        data_o: in std_logic_vector (DATA_WIDTH-1 downto 0); -- Cada dato constara de cuatro grupos de 3 bits = 12 bits
        finPartitura: out STD_LOGIC;
        -- Metronomo
        tickMetronomo: in STD_LOGIC;
        -- Salida
        fNota: out INTEGER
    );
end entity;

architecture rtl of leerPartitura is

    signal cont, cont_p: UNSIGNED(25 DOWNTO 0); --Necesitamos que pueda almacenar hasta 4*F_clk, es decir 4s
    signal fNota_p: INTEGER;
    signal durNota, durNota_p: UNSIGNED(7 DOWNTO 0) := "00000001"; -- Duracion de la nota para que cont pueda orientarse
    signal addr_i_p: unsigned(ADDR_WIDTH-1 downto 0);
    signal finPartitura_p,finPartitura_p2: STD_LOGIC;

    type lut_notas is array (0 TO 71) of integer;
    constant tabla_FNota: lut_notas := (
        -- Octava 0: Silencio, Do, Re, Mi, Fa, Sol, La, Si
        0, 16, 18, 21, 22, 25, 28, 31,
        -- Octava 1: Silencio, Do, Re, Mi, Fa, Sol, La, Si
        0, 33, 37, 41, 44, 49, 55, 62,
        -- Octava 2: Silencio, Do, Re, Mi, Fa, Sol, La, Si
        0, 65, 73, 82, 87, 98, 110, 123,
        -- Octava 3: Silencio, Do, Re, Mi, Fa, Sol, La, Si
        0, 131, 147, 165, 175, 196, 220, 247,
        -- Octava 4: Silencio, Do, Re, Mi, Fa, Sol, La, Si -- "LA" DE ESTA ESCALA ES EL ORIGEN DE REFERENCIA
        0, 262, 294, 330, 349, 392, 440, 494,
        -- Octava 5: Silencio, Do, Re, Mi, Fa, Sol, La, Si
        0, 523, 587, 659, 698, 784, 880, 988,
        -- Octava 6: Silencio, Do, Re, Mi, Fa, Sol, La, Si
        0, 1047, 1175, 1319, 1397, 1568, 1760, 1976,
        -- Octava 7: Silencio, Do, Re, Mi, Fa, Sol, La, Si
        0, 2093, 2349, 2637, 2794, 3136, 3520, 3951,
        -- Octava 8: Silencio, Do, Re, Mi, Fa, Sol, La, Si
        0, 4186, 4699, 5274, 5588, 6272, 7040, 7902
    );

begin

    comb_memoria: process(cont, addr_i,durNota,finPartitura)
    begin
        -- Para evitar latches
        cont_p <= cont;
        addr_i_p <= addr_i;
        finPartitura_p2 <= finPartitura;
        
        -- Contador para ir cambiando la nota que se lee
        if(cont >= durNota-1) then -- Cuando se termine el contador leemos siguiente nota.
            if(addr_i<(2**ADDR_WIDTH)-1) then
                addr_i_p <= (addr_i) + (1); -- Vamos a la siguiente direccion de memoria
            else
                addr_i_p <= (others=>'0');
                finPartitura_p2 <= '0';
            end if;
            cont_p <= (others=>'0');
        else -- Si no se ha terminado la nota proseguimos el contador
            cont_p <= cont + 1;
        end if;

    end process; 

        -- Interpretacion de data_o
    comb_interpretacion: process(data_o, fNota, durNota,finPartitura)
    begin
        -- Para evitar latches
        fNota_p <= fNota;
        durNota_p <= durNota;

        -- Interpretar data_o -> Duracion de la nota (en numero de ticks del metronomo, que va de garrapatea en garrapatea)
            -- Terceros tres bits = Duracion. Ordenado tal que {0...7}={Garrapatea, Semifusa, Fusa, Semicorchea, Corchea, Negra, Blanca, Redonda}
            -- Ultimo bit = Modificador de *1.5 pulsos
        if(data_o(5 DOWNTO 3)="000") then -- En caso de garrapaeta el punto cuenta como un +1 debido a que el metronomo no va mas rapido
            if (data_o(0)='0') then
                durNota_p <= "00000001";
            else -- Punto
                durNota_p <= "00000010"; -- 2 pulsos
            end if;
        else -- En el resto de casos,  2^valor, 0->1 tick, 1->2 tick ... 8->128 ticks = 128 garrapateas = 4 beats = 1 blanca
            if(data_o(0)='0') then
                durNota_p <= SHIFT_LEFT("00000001",to_integer(unsigned(data_o(5 DOWNTO 3))));
            else --Punto
                durNota_p <= SHIFT_LEFT("00000001",to_integer(unsigned(data_o(5 DOWNTO 3)))) +  SHIFT_LEFT("00000001",to_integer(unsigned(data_o(5 DOWNTO 3)))-1);
            end if;
        end if;

        -- Interpretar data_o -> Frecuencia de la nota
            -- Primeros tres bits = octava
            -- Segundos tres bits = nota
            -- Penultimos 2 bits = Bemol sharp of flat
        if(data_o(2 DOWNTO 1) = "01") then --- Flat
            fNota_p <= (tabla_FNota(to_integer(unsigned(data_o(11 DOWNTO 6)))) + tabla_FNota(to_integer(unsigned(data_o(11 DOWNTO 6)))-1))/2;

        elsif (data_o(2 DOWNTO 1) = "10") then -- Sharp
            fNota_p <= (tabla_FNota(to_integer(unsigned(data_o(11 DOWNTO 6)))) + tabla_FNota(to_integer(unsigned(data_o(11 DOWNTO 6)))+1))/2;
            
        else -- Sin bemol
            fNota_p <= tabla_FNota(to_integer(unsigned(data_o(11 DOWNTO 6))));

        end if;

        -- Finalmente, si llega el "caracter terminado", data_o="000000000110", se da por finalizada la melodia
            -- Se sigue buscando reproducir la partitura, por si acaso. Es el micro quien controla
        if (data_o = "0000000000000110") then
            finPartitura_p<='1';
        else 
            finPartitura_p <= finPartitura;
        end if;
        
        
    end process;

    sincrono: process(clk, reset)
    begin
        if(reset='0') then
            fNota <= 0;
            durNota <= "00000001";
            finPartitura <= '0';

        elsif (rising_edge(clk) and enable='1') then
            fNota <= fNota_p;
            durNota <= durNota_p;
            finPartitura <= finPartitura_p or finPartitura_p2;
        end if;
    end process;
    
    sincrono_metronomo: process (tickMetronomo, reset)
    begin
        if(reset='0') then
            cont <= (others => '0');
            addr_i <= (others => '0');

        elsif (rising_edge(tickMetronomo) and enable='1') then
            cont <= cont_p;
            addr_i <= addr_i_p;
        end if;
    end process;

end architecture;