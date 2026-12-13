-- This code infers a BRAM when synthesized
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity AngServo is
    generic (
        F_clk: integer
    );
    port (
        clk   :     in std_logic;

        reset :     in std_logic; 
        enable:     in std_logic; -- INVERTED (Enabled only when Enable=0)

        ang: in unsigned(7 downto 0);
        servo_pwm:    out std_logic
    );
end entity;

---
architecture rtl of AngServo is
    -- _p para maquina sincrona y combinacional

    signal cont_p, cont: unsigned(17 downto 0); -- Contador del paso del tiempo

    signal ciclos_pulso : unsigned(17 downto 0); -- Numero de ciclos para un ángulo en concreto

begin

    --- MAQUINA COMBINACIONAL
    comb: process(cont, ang, reset, enable)
        variable ciclos_calc : unsigned(17 downto 0);
    begin

        -- AUMENTO o RESETEO del contador
        if reset = '1' or enable = '1' then
            cont_p <= (others => '0');
        elsif cont = to_unsigned(F_clk/50 - 1, cont'length) then -- La condición compara cuando se alcanza _______
            cont_p <= (others => '0');
        else
            cont_p <= cont + 1;
        end if;

        -- CÁLCULO del ángulo
        if ang > to_unsigned(180, ang'length) then   -- saturación
            ciclos_calc := to_unsigned(28800, ciclos_calc'length);
        else                                        -- calculo a partir del mínimo (12000)
            ciclos_calc := to_unsigned(7200 + (to_integer(ang) * 21600) / 180,ciclos_calc'length);
        end if;
        ciclos_pulso <= ciclos_calc;

        -- SALIDA PWM
        if reset = '1' or enable = '1' then
            servo_pwm <= '0';
        elsif cont < ciclos_calc then
            servo_pwm <= '1';
        else
            servo_pwm <= '0';
        end if;


    end process;


    --- MAQUINA SINCRONA
    sincrono: process(clk, reset)
    begin

        if reset = '1' then
            cont <= (others => '0');
        elsif rising_edge(clk) then
            cont <= cont_p;
        end if;

    end process;
    


end architecture;