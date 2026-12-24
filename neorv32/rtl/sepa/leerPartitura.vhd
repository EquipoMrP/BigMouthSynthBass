library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity leerPartitura is
    generic (
        DATA_WIDTH : integer ;
        ADDR_WIDTH : integer 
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
        fNota: out unsigned(11 DOWNTO 0)
    );
end entity;

architecture rtl of leerPartitura is

    signal cont, cont_p: UNSIGNED(7 DOWNTO 0); --Necesitamos que pueda almacenar hasta redonda con punto, por tanto basta con 7 bits
    signal fNota_p: unsigned(11 DOWNTO 0);
    signal durNota, durNota_p: UNSIGNED(7 DOWNTO 0) := "00000001"; -- Duracion de la nota para que cont pueda orientarse
    signal addr_i_p: unsigned(ADDR_WIDTH-1 downto 0);
    signal finPartitura_p,finPartitura_p2: STD_LOGIC;

    function calculoDeFrecuencia(data: std_logic_vector(7 DOWNTO 0)) return unsigned is
        -- Argumentos: 3 primeros bit = octava, 3 siguientes = nota, 2 penultimos bits = "sharp" o "flat"
        -- Devuelve: Frecuencia de la nota    
            
        -- Variables
        variable fNota_aux, fSalida, vAux : unsigned(11 DOWNTO 0);
    begin
        -- 1. Sacamos la nota segun la octava maxima
        case (data(4 DOWNTO 2)) is
            when "001" => vAux := to_unsigned(2093,vAux'length); --Do
            when "010" => vAux := to_unsigned(2349,vAux'length); --Re
            when "011" => vAux := to_unsigned(2637,vAux'length); --Mi
            when "100" => vAux := to_unsigned(2794,vAux'length); --Fa
            when "101" => vAux := to_unsigned(3136,vAux'length); --Sol
            when "110" => vAux := to_unsigned(3520,vAux'length); --La
            when "111" => vAux := to_unsigned(3951,vAux'length); --Si
            when others => vAux := (others => '0'); -- Silencio
        end case;

        -- 2. Dividimos para llegar a la octava correcta (Errores de precision que se tienen que tanquear ya que no da la memoria de otra forma)
        fNota_aux := SHIFT_RIGHT(vAux,to_integer(unsigned(not(data(7 DOWNTO 5))))); -- El not invierte el valor, por tanto octava max pasa a ser 000, y octava min pasa a ser 111, se le da la vuelta a todo, se invierte haha

        -- 3. Sharps y flats
        if(data(1 DOWNTO 0) = "01") then -- Flat
            fSalida := fNota_aux - shift_right(fNota_aux,4);
        elsif (data(1 DOWNTO 0) = "10") then -- Sharp
            fSalida := fNota_aux + shift_right(fNota_aux,4);
        else -- Sin bemol
            fSalida := fNota_aux;
        end if;
    
        return fSalida;

    end calculoDeFrecuencia;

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
        case data_o(5 DOWNTO 3) & data_o(0) is
            when "0000" => durNota_p <= "00000001"; -- Garrapatea (1 tick = 1/32 beat)
            when "0001" => durNota_p <= "00000010"; -- Garrapatea con punto (2 tick por redondeo)
            when "0010" => durNota_p <= "00000010"; -- Semifusa (2 tick = 1/16 beat)
            when "0011" => durNota_p <= "00000011"; -- Semifusa con punto (3 tick)
            when "0100" => durNota_p <= "00000100"; -- Fusa (4 tick = 1/8 beat)
            when "0101" => durNota_p <= "00000110"; -- Fusa con punto (6 tick)
            when "0110" => durNota_p <= "00001000"; -- Semicorchea (8 tick = 1/4 beat)
            when "0111" => durNota_p <= "00001100"; -- Semicorchea con punto (12 tick)
            when "1000" => durNota_p <= "00010000"; -- Corchea  (16 tick = 1/2 beat)
            when "1001" => durNota_p <= "00011000"; -- Corchea con punto (24 tick)
            when "1010" => durNota_p <= "00100000"; -- Negra (32 tick = 1 beat)
            when "1011" => durNota_p <= "00110000"; -- Negra con punto (48 tick)
            when "1100" => durNota_p <= "01000000"; -- Blanca (64 tick = 2 beat)
            when "1101" => durNota_p <= "01100000"; -- Blanca con punto (96 tick)
            when "1110" => durNota_p <= "10000000"; -- Redonda (128 tick = 4 beat)
            when others => durNota_p <= "11000000"; -- Redonda con punto (192 tick)
        end case;

        -- Interpretar data_o -> Frecuencia de la nota. Por reducir numero de celdas logicas ocupadas he probado hacerlo como funcion
            -- Primeros tres bits = octava
            -- Segundos tres bits = nota
            -- Penultimos 2 bits = Bemol sharp of flat
            fNota_p <= calculoDeFrecuencia((data_o(11 DOWNTO 6)) & data_o(2 DOWNTO 1));

        -- Finalmente, si llega el "caracter terminado", data_o="000000000110", se da por finalizada la melodia
            -- Se sigue buscando reproducir la partitura, por si acaso. Es el micro quien controla
        if (data_o(11 DOWNTO 0) = "000000000110") then
            finPartitura_p<='1';
        else 
            finPartitura_p <= finPartitura;
        end if;
        
        
    end process;

    sincrono: process(clk, reset)
    begin
        if(reset='0') then
            fNota <= (others => '0') ;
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

