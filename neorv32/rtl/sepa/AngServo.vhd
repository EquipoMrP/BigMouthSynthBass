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

        reset :     in std_logic; -- INVERTED (Reset only when Reset=0)
        enable:     in std_logic; 

        ang: in unsigned(7 downto 0);
        servo_pwm:    out std_logic
    );
end entity;

---
architecture rtl of AngServo is
    -- _p para maquina sincrona y combinacional

    signal cont_p, cont: unsigned(17 downto 0); -- Contador del paso del tiempo

    signal ciclos_pulso, ciclos_pulso_p : unsigned(17 downto 0); -- Numero de ciclos para un ángulo en concreto
    signal servo_pwm_p: STD_LOGIC;

    constant fPwm : unsigned(17 DOWNTO 0) := to_unsigned(F_clk/50,18);
    
begin

    --- MAQUINA COMBINACIONAL
    comb: process(cont, ang,ciclos_pulso,servo_pwm)
        variable ciclos_calc : unsigned(17 downto 0);
    begin

        -- AUMENTO o RESETEO del contador
        if cont = fPwm then -- La condición compara cuando se alcanza fPwm/50
            cont_p <= (others => '0');
        else
            cont_p <= cont + 1;
        end if;

        -- CÁLCULO del ángulo
        if ang > 180 then   -- saturación
            ciclos_calc := to_unsigned(28800, ciclos_calc'length);
        else                                        -- calculo a partir del mínimo (12000)
            -- Nota, se deberia realizar un cambio de unidades de ang*21600/180, pero por reducir consumo se simplifica directamente a ang*120, o ang*128 - ang*8, mucho mas manejables como sifht_left 7 y 3 respectivamente
            ciclos_calc := to_unsigned(7200,ciclos_calc'length) + (SHIFT_LEFT(resize(ang,ciclos_calc'length), 7) - SHIFT_LEFT(resize(ang,ciclos_calc'length), 3));
        end if;
        ciclos_pulso_p <= ciclos_calc;

        -- SALIDA PWM
        if cont < ciclos_calc then
            servo_pwm_p <= '1';
        else
            servo_pwm_p <= '0';
        end if;


    end process;


    --- MAQUINA SINCRONA
    sincrono: process(clk, reset)
    begin

        if reset = '0' then
            cont <= (others => '0');
            servo_pwm <= '0';
            ciclos_pulso <= (others => '0');
        elsif (rising_edge(clk) and enable='1') then
            cont <= cont_p;
            servo_pwm <= servo_pwm_p;
            ciclos_pulso <= ciclos_pulso_p;
        end if;

    end process;
    


end architecture;