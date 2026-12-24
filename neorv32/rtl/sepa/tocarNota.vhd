library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tocarNota is
    generic (
        F_clk: integer
    );
    port (
        clk   :     in std_logic;

        reset :     in std_logic; -- INVERTEDO
        enable:     in std_logic; 

        fnota:      in unsigned(11 DOWNTO 0);
        buz_out:    out std_logic
    );
end entity;

---
architecture rtl of tocarNota is
    -- _p para maquina sincrona y combinacional

    signal cont_p, cont: unsigned(23 DOWNTO 0); --Contador suficientemente grande como para poder contener la frecuencia del reloj
    signal buz_out_p: std_logic;

begin

    --- MAQUINA COMBINACIONAL
    comb: process(cont, fnota)
    begin
        --- PWM
        cont_p <= cont + fNota; -- Tam contador * diff de frecuencias = tamano de step deseado | Periodo maximo de 1s implica que Tam*1Hz/fclk=tamano step, si tamano step=1, Tam=fClk. De aqui sacamos que fClk*fNota/fClk=tamStep -> tamStep=fnota
        buz_out_p<=cont(23); -- Para PWM de 50% solo tengo que mirar si el ultimo bit es 1 o 0

        if (cont>=F_clk) then -- Contador con limite F_clk
            cont_p <= (others => '0');
        end if;

    end process;


    --- MAQUINA SINCRONA
    sincrono: process(clk, reset)
    begin
        if(reset='0') then
            buz_out<='0';
            cont <= (others => '0');

        elsif (rising_edge(clk) and enable='1') then
            buz_out <= buz_out_p;
            cont <= cont_p;

        end if;

    end process;


end architecture;