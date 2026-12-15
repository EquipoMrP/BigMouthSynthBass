library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
-- Library where the processor is located
library neorv32;

entity controlMusical is    
    generic (
        F_clk : INTEGER;
        --bpm: INTEGER; -- Beats por minuto. Valores no multiplos de 60 tienen error de rpecision.
    
        DATA_WIDTH : integer := 16 ;   --- 512 direcciones de memoria dispobibles, es decir, partituras de hasta 512 notas
        ADDR_WIDTH : integer := 10;  --- 9 bits por direccion

        NCanciones: integer := 2);
    port (
        clk   : in std_logic;
        
        reset : in std_logic;
        enable: in std_logic; ---Invertido

        siguiente: in STD_LOGIC;
        --- anterior: in STD_LOGIC;

        finPartitura: out std_logic;
        pwmNota: out std_logic
    );
end entity;

architecture controlMusical_rtl of controlMusical is

    --------------------------------------------
    -- GESTOR DE CANCIONES --
    --------------------------------------------
    component bloque_partitura1_buz1 is
    generic (
        DATA_WIDTH : integer;   --- 512 direcciones de memoria dispobibles, es decir, partituras de hasta 512 notas
        ADDR_WIDTH : integer); --- 9 bits por direccion
    port (clk   : in  std_logic;
            addri : in  unsigned (ADDR_WIDTH-1 downto 0);           -- Posicion de memoria que se lee
            datai : in  std_logic_vector (DATA_WIDTH-1 downto 0);   -- Dato para inscribir, en caso de que se quiera sobreescribir algo
            we    : in  std_logic;                                  -- Activar escritura
            datao : out std_logic_vector (DATA_WIDTH-1 downto 0));  -- Salida con el dato correspondiente a la posicion de memoria indicada
    end component;


    component bloque_partitura2_buz1 is
    generic (
        DATA_WIDTH : integer;   --- 512 direcciones de memoria dispobibles, es decir, partituras de hasta 512 notas
        ADDR_WIDTH : integer); --- 9 bits por direccion
    port (clk   : in  std_logic;
            addri : in  unsigned (ADDR_WIDTH-1 downto 0);           -- Posicion de memoria que se lee
            datai : in  std_logic_vector (DATA_WIDTH-1 downto 0);   -- Dato para inscribir, en caso de que se quiera sobreescribir algo
            we    : in  std_logic;                                  -- Activar escritura
            datao : out std_logic_vector (DATA_WIDTH-1 downto 0));  -- Salida con el dato correspondiente a la posicion de memoria indicada
    end component;

    component selectorMusica is
        generic (
            DATA_WIDTH : integer;    -- Num de bits que contienen los datos
            NCanciones: integer;
            BPM1: unsigned(7 DOWNTO 0);
            BPM2: unsigned(7 DOWNTO 0)
        );
        port (
            clk   : in std_logic;

            siguiente: in STD_LOGIC;
            --anterior: in STD_LOGIC;

            data_o1: in STD_LOGIC_VECTOR(DATA_WIDTH-1 DOWNTO 0);
            data_o2: in STD_LOGIC_VECTOR(DATA_WIDTH-1 DOWNTO 0);

            data_o: out STD_LOGIC_VECTOR(DATA_WIDTH-1 DOWNTO 0);
            bpmo: out UNSIGNED(7 DOWNTO 0)
        );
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
        fNota: out INTEGER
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

          fnota:      in INTEGER;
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


    ---------------------- FIN COMPONENTS
    signal addri: unsigned (ADDR_WIDTH-1 downto 0);
    signal datao1, datao2, datao: std_logic_vector (DATA_WIDTH-1 downto 0);
    signal fNota:  integer;
    signal beat: STD_LOGIC;
    signal bpmo: unsigned(7 DOWNTO 0);

begin


    ------------------ GESTOR DE CANCIONES
    partitura1: entity neorv32.bloque_partitura1_buz1
     generic map(
        DATA_WIDTH => DATA_WIDTH,
        ADDR_WIDTH => ADDR_WIDTH
    )
     port map(
        clk => clk,
        addri => addri,
        datai => (others=>'0'), -- No escribimos
        we => '0',
        datao => datao1
    );

    partitura2: entity neorv32.bloque_partitura2_buz1
     generic map(
        DATA_WIDTH => DATA_WIDTH,
        ADDR_WIDTH => ADDR_WIDTH
    )
     port map(
        clk => clk,
        addri => addri,
        datai => (others=>'0'), -- No escribimos
        we => '0',
        datao => datao2
    );

    selectorMusica_inst: entity neorv32.selectorMusica
     generic map(
        DATA_WIDTH => DATA_WIDTH,
        NCanciones => NCanciones,
        BPM1 => "10010110",
        BPM2 => "01011111"
    )
     port map(
        clk => clk,
        siguiente => siguiente,
        data_o1 => datao1,
        data_o2 => datao2,
        data_o => datao,
        bpmo => bpmo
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
        F_clk => F_clk
    )
     port map(
        clk => clk,
        reset => reset,
        enable => enable,
        beat => beat,
        bpm => bpmo
    );

end architecture;