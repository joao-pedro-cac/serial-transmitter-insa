LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY tb_compteur_LPM IS
END tb_compteur_LPM;

ARCHITECTURE behavior OF tb_compteur_LPM IS

    COMPONENT compteur_LPM
        PORT(
            clk     : IN  std_logic;
            rst     : IN  std_logic;
            load    : IN  std_logic;
            up_down : IN  std_logic;
            enable  : IN  std_logic;
            data_in : IN  std_logic_vector(3 downto 0);
            cout    : OUT std_logic;
            q_out   : OUT std_logic_vector(3 downto 0)
        );
    END COMPONENT;

    -- Signaux internes
    SIGNAL clk     : std_logic := '0';
    SIGNAL rst     : std_logic := '0';
    SIGNAL load    : std_logic := '0';
    SIGNAL up_down : std_logic := '0';
    SIGNAL enable  : std_logic := '0';
    SIGNAL data_in : std_logic_vector(3 downto 0) := (others => '0');
    SIGNAL cout    : std_logic;
    SIGNAL q_out   : std_logic_vector(3 downto 0);

BEGIN

    uut: compteur_LPM
	 PORT MAP (
        clk => clk, 
		  rst => rst, 
		  load => load, 
        up_down => up_down, 
		  enable => enable, 
        data_in => data_in, 
		  cout => cout, 
		  q_out => q_out
    );

    -- Génération d'horloge (100 MHz)
    clk_process :PROCESS
    BEGIN
        clk <= '0'; WAIT FOR 5 ns;
        clk <= '1'; WAIT FOR 5 ns;
    END PROCESS;

    -- Scénario de test
    stim_proc: PROCESS
    BEGIN		
        -- 1. Reset
        rst <= '1'; WAIT FOR 20 ns; rst <= '0';
        
        -- 2. Test Load (Valeur 13 = "1101")
        load <= '1'; data_in <= "1101"; WAIT FOR 10 ns;
        load <= '0';
        
        -- 3. Test Comptage (UP)
        enable <= '1'; up_down <= '1';
        WAIT FOR 50 ns; -- Doit passer de 13 -> 14 -> 15 (Cout=1) -> 0 -> 1
        
        -- 4. Test Décomptage (DOWN)
        up_down <= '0';
        WAIT FOR 50 ns; -- Doit reculer
        
        WAIT;
    END PROCESS;

END behavior;