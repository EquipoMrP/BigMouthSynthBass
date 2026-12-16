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
    signal vCont_p, vCont: unsigned(11 DOWNTO 0) := "000000000001";
    signal last_fNota, last_fNota_p: unsigned(11 DOWNTO 0) := (others => '0');

begin

    --- MAQUINA COMBINACIONAL
    comb: process(cont, fnota, vCont)
    begin
        --- PWM
        cont_p <= cont + vCont;
            buz_out_p<='0';

        if(cont>F_clk/2) then -- PWM de 0.5
            buz_out_p <= '1';
        end if;
        
        if (cont>=F_clk) then -- Contador con limite F_clk
            cont_p <= (others => '0');
        end if;

        -- Cambios de velocidad
        vCont_p <= vCont;
        --if(fNota /= last_fNota) then
            last_fNota_p <= fNota;
            if(fNota = 0) then
                vCont_p <= (others=>'0'); -- En caso de no desear frecuencia, no hay movimiento
            else
                vCont_p <= fNota; -- Tam contador * diff de frecuencias = tamano de step deseado
            end if;
        --end if;
    end process;


    --- MAQUINA SINCRONA
    sincrono: process(clk, reset)
    begin
        if(reset='0') then
            buz_out<='0';
            cont <= (others => '0');
            vCont <= "000000000001";
            last_fNota <= (others=>'0');

        elsif (rising_edge(clk) and enable='1') then
            buz_out <= buz_out_p;
            cont <= cont_p;
            vCont <= vCont_p;
            last_fNota <= last_fNota_p;

        end if;

    end process;


end architecture;