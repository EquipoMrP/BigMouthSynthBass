library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity IR_sinc is
    port (
        clk  : in  std_logic;
        ir1  : in  std_logic;
        ir2  : in  std_logic;
        ir3  : in  std_logic;
        det1 : out std_logic;
        det2 : out std_logic;
        det3 : out std_logic
    );
end entity;

architecture rtl of IR_sinc is
    -- p_ = valor siguiente (combinacional), sin prefijo = registro (síncrono)
    signal p_cont, cont       : unsigned(16 downto 0) := (others => '0');
    signal p_s1, s1           : std_logic_vector(2 downto 0) := "000";  -- 1er flip-flop (sincronizador)
    signal p_s2, s2           : std_logic_vector(2 downto 0) := "000";  -- 2º flip-flop
    signal p_previo, previo   : std_logic_vector(2 downto 0) := "000";  -- muestra anterior
    signal p_estable, estable : std_logic_vector(2 downto 0) := "000";  -- valor ya filtrado
begin

    --- MAQUINA COMBINACIONAL
    comb: process(cont, s1, s2, previo, estable, ir1, ir2, ir3)
    begin

        -- Sincronización de las 3 entradas
        p_s1 <= ir3 & ir2 & ir1;
        p_s2 <= s1;

        -- Por defecto, se mantiene y el contador avanza
        p_cont    <= cont + 1;
        p_previo  <= previo;
        p_estable <= estable;

        -- Cada 10 ms se toma una muestra para verificar si no hay rebote
        if cont = 119999 then
            p_cont   <= (others => '0');
            p_previo <= s2;

            -- La salida solo cambia si dos muestras seguidas coinciden
            if s2(0) = previo(0) then p_estable(0) <= s2(0); end if;
            if s2(1) = previo(1) then p_estable(1) <= s2(1); end if;
            if s2(2) = previo(2) then p_estable(2) <= s2(2); end if;
        end if;

    end process;


    --- MAQUINA SINCRONA
    sincrono: process(clk)
    begin
        if rising_edge(clk) then
            cont    <= p_cont;
            s1      <= p_s1;
            s2      <= p_s2;
            previo  <= p_previo;
            estable <= p_estable;
        end if;
    end process;

    det1 <= estable(0);
    det2 <= estable(1);
    det3 <= estable(2);

end architecture;