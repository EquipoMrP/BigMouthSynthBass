library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity selectorMusica is
    generic (
    DATA_WIDTH : integer := 12;    -- Num de bits que contienen los datos
    NCanciones: integer := 2
    );
    port (
        clk   : in std_logic;

        siguiente: in STD_LOGIC;
        --anterior: in STD_LOGIC;

        data_o1: in STD_LOGIC_VECTOR(DATA_WIDTH-1 DOWNTO 0);
        data_o2: in STD_LOGIC_VECTOR(DATA_WIDTH-1 DOWNTO 0);

        data_o: out STD_LOGIC_VECTOR(DATA_WIDTH-1 DOWNTO 0) 
    );
end entity selectorMusica;

architecture rtl of selectorMusica is
    signal data_o_p: STD_LOGIC_VECTOR(DATA_WIDTH-1 DOWNTO 0);
    signal cancionSelect, cancionSelect_p: unsigned(0 DOWNTO 0):="0"; -- Por ahora solo 2 canciones
    signal siguienteOn, siguienteOn_p: STD_LOGIC:='0'; -- Necesario porque rising edge da problemas
begin
    comb: process(siguiente,cancionSelect,data_o)
    begin
        --Evitar latches
        cancionSelect_p<=cancionSelect;
        data_o_p <= data_o;
        siguienteOn_p <= siguienteOn;

        --- Cambio de cancion seleccionada
        if(siguiente='1' and siguienteOn='0') then
            cancionSelect_p <= cancionSelect + 1;
            siguienteOn_p <= '1';
        elsif (siguiente='0' and siguienteOn='1') then
            siguienteOn_p <= '0';
        end if;

        --- Cambio de datos
        case cancionSelect is
            when "0" => data_o_p <= data_o1;
            when "1" => data_o_p <= data_o2;
            when others => data_o_p <= "000000000110";
        end case;

    end process;
    
    sinc: process(clk)
    begin
        if (rising_edge(clk)) then
            cancionSelect <= cancionSelect_p;
            data_o <= data_o_p;
            siguienteOn <= siguienteOn_p;
        end if;
    end process;

end architecture;