LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY compteur_1bit IS
    PORT (
        clk     : IN std_logic;
        rst     : IN std_logic; 
        load    : IN std_logic; -- chargement synchrone
        up_down : IN std_logic; -- 1 = xompteur (Up), 0 = décompteur (down)
        cin     : IN std_logic; -- retenue précédente (carry prec)
        din     : IN std_logic; -- donnée d'entrée pour le chargement
        cout    : OUT std_logic; -- retenue de sortie
        q       : OUT std_logic  -- sortie du bit (val_cpt)
    );
END compteur_1bit;

ARCHITECTURE RTL OF compteur_1bit IS
    SIGNAL q_s : std_logic; -- signal interne pour la lecture de q
    SIGNAL d_s : std_logic; -- signal combinatoire pour l'entrée de la bascule
BEGIN

    -- 1. logique combi de transition (calcul de D)
    -- si load = 1 est déplacé dans le process (sload).
    -- on effectue un XOR entre q et cin 
    d_s <= q_s XOR cin;

    -- 2. partie séquentielle
    PROCESS (clk, rst)
    BEGIN
        IF rst = '1' THEN
            q_s <= '0';
        ELSIF rising_edge(clk) THEN
            -- si load = 1, on charge din direct.
            IF load = '1' THEN
                q_s <= din;
            ELSE
                -- sinon, on prend le résultat du calcul précédent
                q_s <= d_s;
            END IF;
        END IF;
    END PROCESS;

    -- 3. Logique combinatoire de sortie (carry out) 
    -- mode compteur (up_down='1') : cout = 1 si q=1 et cin=1 (propagation)
    -- mode décompteur (up_down='0') : cout = 1 si q=0 et cin=1 (emprunt)
    cout <= (q_s AND cin) WHEN up_down = '1' ELSE ((NOT q_s) AND cin);

    -- assignation de la sortie
    q <= q_s;

END RTL;