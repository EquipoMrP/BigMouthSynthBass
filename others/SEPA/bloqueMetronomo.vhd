library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity bloqueMetronomo is
    generic(
        F_clk: INTEGER
    );
    port (
        clk   : in std_logic;

        reset : in std_logic; -- Invertido
        enable: in STD_LOGIC; 
        
        bpm     : in unsigned(7 DOWNTO 0);
        beat    : out STD_LOGIC
    );
end entity;

architecture bloqueMetronomo_rtl of bloqueMetronomo is

    signal cont, cont_p: UNSIGNED(30 downto 0);
    signal beat_p: STD_LOGIC;
    signal bps, bps_p: integer:= 100; -- Multiplicamos por 100 para poder tener decimales, por tanto de base vamos a 1bps o 60bps

begin

    comb: process(beat, cont, bps)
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

    nuevoBpm: process(bpm, bps)
    begin
        bps_p <= (to_integer(bpm)*100)/60;
    end procesS;

    sinc: process(clk, reset)
    begin
        if (reset='0') then
            cont <= (others => '0');
            beat <= '0';
            bps <= 100;
        elsif (enable='1' and rising_edge(clk)) then
            cont <= cont_p;
            beat <= beat_p;
            bps <= bps_p;
        end if;

    end process;

end architecture;