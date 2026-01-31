LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY compteur_4bit IS
    PORT (
        clk     : IN std_logic;
        rst     : IN std_logic; 
        load    : IN std_logic;
        up_down : IN std_logic;
        enable  : IN std_logic; --comme la retenue entrante du LSB
        data_in : IN std_logic_vector(3 DOWNTO 0);
        cout    : OUT std_logic;
        q_out   : OUT std_logic_vector(3 DOWNTO 0)
    );
END compteur_4bit;

ARCHITECTURE struct OF compteur_4bit IS

    -- déclaration du composant 
    COMPONENT compteur_1bit
        PORT (
            clk     : IN std_logic;
            rst     : IN std_logic; 
            load    : IN std_logic;
            up_down : IN std_logic;
            cin     : IN std_logic;
            din     : IN std_logic;
            cout    : OUT std_logic;
            q       : OUT std_logic
        );
    END COMPONENT;

    -- signal de chaîne de retenue (carry chain)
    -- c(0) sera l'entrée du bit 0, c(1) la sortie du bit 0 / entrée du bit 1, etc.
    SIGNAL c : std_logic_vector(4 DOWNTO 0);

BEGIN

    -- connexion de l'enable global sur la retenue d'entrée du premier bit (LSB)
    c(0) <= enable;

    -- génération des 4 instances connectées en série 
    gen_compteur : FOR i IN 0 TO 3 GENERATE
        bit_inst : compteur_1bit
        PORT MAP(
            clk     => clk,
            rst     => rst,
            load    => load,
            up_down => up_down,   -- cmdcommune à tous les bits
            cin     => c(i),      -- prend la retenue précédente
            din     => data_in(i),-- prend le bit de data correspondant
            cout    => c(i + 1),  -- sort la retenue vers le suivant
            q       => q_out(i)   -- sort le bit calculé
        );
    END GENERATE;

    -- retenue finale (overflow) sort du dernier étage
    cout <= c(4);

END struct;