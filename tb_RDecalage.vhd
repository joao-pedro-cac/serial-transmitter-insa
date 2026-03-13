LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY tb_RDecalage IS
END tb_RDecalage;

			
ARCHITECTURE sim OF tb_RDecalage IS
    COMPONENT RDecalage
        PORT (
            clk      : IN  std_logic;
            rst      : IN  std_logic;
            load     : IN  std_logic;
            shift    : IN  std_logic;
            data_in  : IN  std_logic_vector(7 DOWNTO 0);
            p_in     : IN  std_logic;
            tx_out   : OUT std_logic
        );
    END COMPONENT;

   -- Signaux de stimulation
    SIGNAL clk     : std_logic := '0';
    SIGNAL rst     : std_logic := '0';
    SIGNAL load    : std_logic := '0';
    SIGNAL shift   : std_logic := '0';
    SIGNAL data_in : std_logic_vector(7 DOWNTO 0) := (others => '0');
    SIGNAL p_in    : std_logic := '0';
    SIGNAL tx_out  : std_logic;

    -- periode d'horloge
    CONSTANT T : time := 20 ns;

BEGIN
	-- Instanciation du composant
    UUT : RDecalage PORT MAP (
        clk     => clk,
        rst     => rst,
        load    => load,
        shift   => shift,
        data_in => data_in,
        p_in    => p_in,
        tx_out  => tx_out
    );

    -- génération horloge
    clk <= NOT clk AFTER T/2;

    stim : PROCESS
    BEGIN
        -- Au repos reg = "11111111111", tx_out = reg(0) = '1'
        rst <= '1';	-- RESET
        WAIT FOR 2*T;
        rst <= '0';
        WAIT FOR T;

        -- TEST 1 : Chargement de data=0x55, parité=0
        -- data = "01010101", p=0
        -- reg chargé = {0, p=0, D[7:0]="01010101", 1}
        --            = "0" & "0" & "01010101" & "1"
        --            = "00010101011"  (bit 10 à gauche)
        -- lecture en série depuis reg(0) :
        -- tx_out attendu cycle par cycle : 1, 1, 0, 1, 0, 1, 0, 1, 0, 0, 0
        -- (start=1 en 1er, puis D[0]..D[7], puis parité, puis stop=0 en dernier)
        data_in <= "01010101";
        p_in    <= '0'; -- parité paire : 4 bits à 1 -> XOR = 0
        load    <= '1';
        WAIT FOR T;
        load    <= '0';

        -- On décale 10 fois pour lire les 11 bits (le 1er est déjà sorti via reg(0))
        -- cycle 0 : tx_out = reg(0) = start bit = 1
        -- cycles 1 à 8 : données D[0]..D[7]
        -- cycle 9  : parité
        -- cycle 10 : stop bit
        shift <= '1';
        WAIT FOR 10*T;
        shift <= '0';
        WAIT FOR 2*T;

        --TEST 2 : data=0xAA, parité=0
        -- data = "10101010", p=0
        data_in <= "10101010";
        p_in    <= '0';
        load    <= '1';
        WAIT FOR T;
        load    <= '0';

        shift <= '1';
        WAIT FOR 10*T;
        shift <= '0';
        WAIT FOR 2*T;

        -- TEST 3 : data=0x01, parité=1
        -- data = "00000001", 1 bit à 1, XOR = 1 -> p=1
        data_in <= "00000001";
        p_in    <= '1';
        load    <= '1';
        WAIT FOR T;
        load    <= '0';

        shift <= '1';
        WAIT FOR 10*T;
        shift <= '0';
        WAIT FOR 2*T;

        --TEST 5 : Reset en cours de décalage
        data_in <= "10110101";
        p_in    <= '1';
        load    <= '1';
        WAIT FOR T;
        load    <= '0';

        shift <= '1';
        WAIT FOR 4*T; -- on décale 4 fois puis on reset
        rst   <= '1';
        WAIT FOR T;
        rst   <= '0';
        shift <= '0';
        -- tx_out doit être revenu à '1' (repos)
        WAIT FOR 2*T;

        WAIT;
    END PROCESS;

END sim;