LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY tb_parite IS
-- Un testbench n'a pas de ports
END tb_parite;

ARCHITECTURE sim OF tb_parite IS

    -- Déclaration du composant à tester
    COMPONENT parite
        PORT (
            data_in : IN  std_logic_vector(7 downto 0);
            p_out   : OUT std_logic
        );
    END COMPONENT;

    -- Signaux de stimulation
    SIGNAL data_in : std_logic_vector(7 downto 0) := (others => '0');
    SIGNAL p_out   : std_logic;

BEGIN

    -- Instanciation du composant (Unit Under Test)
    UUT : parite PORT MAP (
        data_in => data_in,
        p_out   => p_out
    );

    -- Process de stimulation
    stim : PROCESS
    BEGIN
        -- Cas 1 : 0x00 -> 0 bits à 1 -> parité paire -> p_out doit être 0
        data_in <= "00000000"; WAIT FOR 20 ns;
        -- Cas 2 : 0x01 -> 1 bit à 1 -> parité impaire -> p_out doit être 1
        data_in <= "00000001"; WAIT FOR 20 ns;

        -- Cas 3 : 0x03 -> 2 bits à 1 -> parité paire -> p_out doit être 0
        data_in <= "00000011"; WAIT FOR 20 ns;

        -- Cas 4 : 0xFF -> 8 bits à 1 -> parité paire -> p_out doit être 0
        data_in <= "11111111"; WAIT FOR 20 ns;

        -- Cas 5 : 0x80 -> 1 bit à 1 -> parité impaire -> p_out doit être 1
        data_in <= "10000000"; WAIT FOR 20 ns;

        WAIT FOR 100 ns;
        -- Boucle infinie
        LOOP
            WAIT FOR 1 ns;
        END LOOP;
    END PROCESS;

END sim;

