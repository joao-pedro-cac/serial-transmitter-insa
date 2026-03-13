LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;


ENTITY tb_decompteur_tx IS
END tb_decompteur_tx;


ARCHITECTURE sim OF tb_decompteur_tx IS
COMPONENT decompteur_tx
        PORT (
			clk : IN std_logic;
			rst : IN std_logic;
			load_10 : IN std_logic; -- force I=10
			dec: IN std_logic; --I :=I-1 
			zero: OUT std_logic -- test I :=0
			);
END COMPONENT;

--signaux
	 SIGNAL clk     : std_logic := '0';
    SIGNAL rst     : std_logic := '0';
    SIGNAL load_10 : std_logic := '0';
    SIGNAL dec     : std_logic := '0';
    SIGNAL zero    : std_logic;
--tps cste
    CONSTANT T : time := 20 ns;

	 BEGIN 
	 
	  UUT : decompteur_tx PORT MAP (
        clk     => clk,
        rst     => rst,
        load_10 => load_10,
        dec     => dec,
        zero    => zero
    );

    clk <= NOT clk AFTER T/2;

    stim : PROCESS
    BEGIN
        --RESET initial
        -- i_reg doit valoir 0 après reset, donc zero='1'
        rst <= '1';
        WAIT FOR 2*T;
        rst <= '0';
        WAIT FOR T;
        -- Vérification : zero doit être '1' ici

        -- TEST 1 : Chargement à 10 puis décompte jusqu'à 0
        -- On charge I=10 ("1010")
        load_10 <= '1';
        WAIT FOR T;
        load_10 <= '0';
        -- Vérif : zero doit être '0' (10 ≠ 0)
        -- On décrémente 10 fois : I passe de 10 à 0
        -- zero ne doit passer à '1' qu'après le 10ème dec
        dec <= '1';
        WAIT FOR 9*T;
        -- Ici I=1, zero='0'
        dec <= '0'; -- on s'arrête à 1 pour vérifier que zero est bien '0'
        WAIT FOR T;

        dec <= '1';
        WAIT FOR T;
        -- Ici I=0, zero doit passer à '1'
        dec <= '0';
        WAIT FOR 2*T;

        -- TEST 2 : décompte en dessous de 0 (unsigned -> wraps)
        -- on continue à décrémenter : 0 - 1 = 15 (0xF) en unsigned 4 bits
        -- zero doit repasser à '0'
        dec <= '1';
        WAIT FOR T;
        dec <= '0';
        WAIT FOR 2*T;

        -- TEST 3 : re-chargement à 10 depuis une valeur quelconque 
        load_10 <= '1';
        WAIT FOR T;
        load_10 <= '0';
        WAIT FOR T;
        -- zero doit être '0'

        -- décompte complet rapide
        dec <= '1';
        WAIT FOR 10*T;
        dec <= '0';
        -- zero doit être '1'
        WAIT FOR 2*T;

        --TEST 4 : Reset en cours de décompte
        load_10 <= '1';
        WAIT FOR T;
        load_10 <= '0';

        dec <= '1';
        WAIT FOR 5*T; -- I=5 environ
        rst <= '1';   -- reset : I retourne à 0
        WAIT FOR T;
        rst <= '0';
        dec <= '0';
        -- zero doit être '1' (I=0 après reset)
        WAIT FOR 2*T;

        -- TEST 5 : load_10 et dec simultanés
        -- load_10 a la priorité dans le code (IF load_10 THEN ... ELSIF dec THEN)
        -- Donc I doit valoir 10, pas 9
        load_10 <= '1';
        dec     <= '1';
        WAIT FOR T;
        load_10 <= '0';
        dec     <= '0';
        -- zero doit être '0' (I=10)
        WAIT FOR 2*T;

        WAIT;
    END PROCESS;

END sim;