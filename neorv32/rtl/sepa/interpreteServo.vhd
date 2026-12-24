library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity interpreteServo is
    generic (
        DATA_WIDTH : integer := 16 ;   
        ADDR_WIDTH : integer := 10     
        ); 
    
    port (
        clk   : in std_logic;
        
        reset : in std_logic; -- Negado
        enable: in STD_LOGIC; 
        
        data_o: in std_logic_vector (DATA_WIDTH-1 downto 0); -- Solo hace falta datao, ya que addri la cambia leer partitura
            -- Aqui solamente nos importan los primeros 4 bits. 
                -- Bit 15 indica si debe moverse o mantener la posicion actual (hace todo mucho mas facil)
                -- Bits 14 DOWNTO 12 indican el angulo deseado /10 
        
        ang: out unsigned(7 downto 0) -- Salida que contiene el angulo al que debe despalazarse el servo
    );
end entity;

architecture interpreteServo_rtl of interpreteServo is
    signal ang_p: unsigned(7 DOWNTO 0);
begin

    comb: process(ang, data_o)
    begin
        -- Evitamos latches
        ang_p <= ang;

        if(data_o(15)='1') then -- En caso de movimiento indicado
            case data_o(14 DOWNTO 12) is -- Switch case porque es lo mas eficiente en memoria creo
                when "001" => ang_p  <= "00001010"; -- 10 grados
                when "010" => ang_p  <= "00010100"; -- 20 grados
                when "011" => ang_p  <= "00011110"; -- 30 grados
                when "100" => ang_p  <= "00101000"; -- 40 grados
                when "101" => ang_p  <= "00110010"; -- 50 grados
                when "110" => ang_p  <= "00111100"; -- 60 grados
                when "111" => ang_p  <= "01000110"; -- 70 grados
                when others => ang_p <= "00000000"; --  0 grados
            end case;

        end if;

        --- EN CASO DE DARSE POR FINALIAZADA LA PARTITURA HAY QUE REINICIARLO TODO
        if(data_o(11 DOWNTO 0) = "000000000110") then
            ang_p <= (others => '0');
        end if;
    end process;

    sinc: process(reset, clk)
    begin
        if(reset='0') then
            ang <= (others => '0');
        elsif (rising_edge(clk) and enable='1') then
            ang <= ang_p;
        end if;
    end process;
    

end architecture;