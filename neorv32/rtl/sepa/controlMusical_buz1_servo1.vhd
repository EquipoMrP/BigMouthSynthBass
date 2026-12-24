library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
-- Library where the processor is located
library neorv32;

entity controlMusical_buz1_servo1 is    
    generic (
        F_clk : INTEGER;
        bpm: INTEGER; -- Beats por minuto. Valores no multiplos de 60 tienen error de rpecision.
    
        DATA_WIDTH : integer := 16 ;   -- 16 bits por direccion
        ADDR_WIDTH : integer := 10  ---- 1024 direcciones de memoria dispobibles, es decir, partituras de hasta 512 notas
    );
    port (
        clk   : in std_logic;
        
        reset : in std_logic;
        enable: in std_logic; ---Invertido

        finPartitura: out std_logic;
        pwmNota: out std_logic;
        pwmServo: out Std_logic
    );
end entity;

architecture controlMusical_buz1_servo1_rtl of controlMusical_buz1_servo1 is

    --------------------------------------------
    -- GESTOR DE CANCIONES --
    --------------------------------------------
    component bloque_partitura_buz1_servo1 is
    generic (
        DATA_WIDTH : integer;   --- 512 direcciones de memoria dispobibles, es decir, partituras de hasta 512 notas
        ADDR_WIDTH : integer); --- 9 bits por direccion
    port (clk   : in  std_logic;
            addri : in  unsigned (ADDR_WIDTH-1 downto 0);           -- Posicion de memoria que se lee
            datai : in  std_logic_vector (DATA_WIDTH-1 downto 0);   -- Dato para inscribir, en caso de que se quiera sobreescribir algo
            we    : in  std_logic;                                  -- Activar escritura
            datao : out std_logic_vector (DATA_WIDTH-1 downto 0));  -- Salida con el dato correspondiente a la posicion de memoria indicada
    end component;

    -----------------------------------
    ---- GENERADOR DE FRECUENCIAS -----
    -----------------------------------
    component leerPartitura is
    generic (
        DATA_WIDTH : integer;   --- 512 direcciones de memoria dispobibles, es decir, partituras de hasta 512 notas
        ADDR_WIDTH : integer     --- 12 bits por direccion
        ); 
    
    port (
        clk   : in std_logic;
        -- Comunicacion con neorv32
        reset : in std_logic;
        enable: in STD_LOGIC; -- NEGADO
        -- Comunicacion con leer partitura
        addr_i: out STD_LOGIC_VECTOR(ADDR_WIDTH-1 downto 0);
        data_o: in std_logic_vector (DATA_WIDTH-1 downto 0); -- Cada dato constara de cuatro grupos de 3 bits = 12 bits
        finPartitura: out STD_LOGIC;
        -- Metronomo
        tickMetronomo: in STD_LOGIC;
        -- Salida
        fNota: out unsigned(11 DOWNTO 0)
    );
    
    end component;

    component tocarNota is
      generic (
        F_clk: integer
      );
      Port (
          clk   :     in std_logic;

          reset :     in std_logic; 
          enable:     in std_logic; -- INVERTED (Enabled only when Enable=0)

          fnota:      in unsigned(11 DOWNTO 0);
          buz_out:    out std_logic
      );
    end component;

    --------------- METREONOMO  ------------------------------
    component bloqueMetronomo is
    generic(
        F_clk: INTEGER;
        bpm: INTEGER -- Beats por minuto
    );
    port (
        clk   : in std_logic;

        reset : in std_logic;
        enable: in STD_LOGIC; -- Invertido
        
        beat  : out STD_LOGIC
    );
    end component;


    --------------- SERVOS  ------------------------------
    component interpreteServo is
    generic (
        DATA_WIDTH : integer := 16 ;   
        ADDR_WIDTH : integer := 10    
    ); 
    port (
        clk   : in std_logic;
        
        reset : in std_logic; -- Negado
        enable: in STD_LOGIC; 
    
        data_o: in std_logic_vector (DATA_WIDTH-1 downto 0); 
        ang: out unsigned(7 downto 0) -- Salida que contiene el angulo al que debe despalazarse el servo
    );
    end component;

    component AngServo is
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
    end component;



    ---------------------- FIN COMPONENTS
    signal addri: unsigned (ADDR_WIDTH-1 downto 0);
    signal datao: std_logic_vector (DATA_WIDTH-1 downto 0);
    signal fNota:  unsigned(11 DOWNTO 0);
    signal beat: STD_LOGIC;
    signal ang: unsigned(7 DOWNTO 0);

begin


    ------------------ GESTOR DE CANCIONES
    partitura: entity neorv32.bloque_partitura_buz1_servo1
     generic map(
        DATA_WIDTH => DATA_WIDTH,
        ADDR_WIDTH => ADDR_WIDTH
    )
     port map(
        clk => clk,
        addri => addri,
        datai => (others=>'0'), -- No escribimos
        we => '0',
        datao => datao
    );


    interprete: entity neorv32.leerPartitura
     generic map(
        DATA_WIDTH => DATA_WIDTH,
        ADDR_WIDTH => ADDR_WIDTH
    )
     port map(
        clk => clk,
        reset => reset,
        enable => enable,
        finPartitura => finPartitura,

        addr_i => addri,
        data_o => datao,

        tickMetronomo => beat,

        fNota => fNota
    );

    musical: entity neorv32.tocarNota
     generic map(
        F_clk => F_clk
    )
     port map(
        clk => clk,
        reset => reset,
        enable => enable,

        fnota => fNota,
        buz_out => pwmNota
    );

    metronomo: entity neorv32.bloqueMetronomo
     generic map(
        F_clk => F_clk,
        bpm => bpm
    )
     port map(
        clk => clk,
        reset => reset,
        enable => enable,
        beat => beat
    );

    ------------ CONTROL DE LOS SERVOS -------------
    moverServo: entity neorv32.AngServo
    generic map (
        F_clk => F_clk
    )
    port map (
        clk   => clk,
        reset => reset,
        enable => enable,
        ang => ang,
        servo_pwm => pwmServo
    );

    leerPosServo: entity neorv32.interpreteServo
    generic map(
        DATA_WIDTH => DATA_WIDTH,
        ADDR_WIDTH => ADDR_WIDTH
    )
    port map(
        clk   => clk,
        reset => reset,
        enable => enable,
        data_o => datao,
        ang => ang
    );


end architecture; 