library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity bloqueMetronomo is
    generic(
        F_clk: INTEGER;
        bpm: INTEGER
    );
    port (
        clk   : in std_logic;

        reset : in std_logic; -- Invertido
        enable: in STD_LOGIC; 
        
        beat  : out STD_LOGIC
    );
end entity;

architecture bloqueMetronomo_rtl of bloqueMetronomo is

    signal cont, cont_p: UNSIGNED(30 downto 0);
    signal beat_p: STD_LOGIC;
    constant bps: integer:= bpm*100/60; -- Multiplicamos por 100 para poder tener decimales

begin

    comb: process(beat, cont)
    begin
        -- Para evitar latches

        if(cont < F_clk*100) then
            cont_p <= cont+ bps*32; -- 32 garrapateas en un beat
        else
            cont_p <= cont - (F_clk*100); -- Pa porsi se pasa un pulso
        end if;

        if(cont < F_clk*100/2) then
            beat_p <= '1';
        else 
            beat_p <= '0';
        end if;

    end process;

    sinc: process(clk, reset)
    begin
        if (reset='0') then
            cont <= (others => '0');
            beat <= '0';
        elsif (enable='1' and rising_edge(clk)) then
            cont <= cont_p;
            beat <= beat_p;
        end if;

    end process;

end architecture;