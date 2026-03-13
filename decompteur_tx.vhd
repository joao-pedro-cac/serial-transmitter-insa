LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL; 

ENTITY decompteur_tx IS
	PORT (
			clk : IN std_logic;
			rst : IN std_logic;
			load_10 : IN std_logic; -- force I=10
			dec: IN std_logic; --I :=I-1 
			zero: OUT std_logic -- test I :=0
			);
END decompteur_tx;

ARCHITECTURE RTL OF decompteur_tx IS 
-- sig interne 4bits
SIGNAL i_reg : unsigned(3 DOWNTO 0);
BEGIN
PROCESS(clk, rst)
BEGIN
IF rst = '1' THEN
            i_reg <= (others => '0');
        ELSIF rising_edge(clk) THEN
            IF load_10 = '1' THEN
                i_reg <= to_unsigned(10, 4);-- charge la valeur 10 en binaire ("1010")
            ELSIF dec = '1' THEN
                i_reg <= i_reg - 1;-- décrémentation
            END IF;
        END IF;
    END PROCESS;

    -- logique combinatoire pour le test de 0
    -- la sortie vaut '1' que quand i_reg est à "0000"
    zero <= '1' WHEN i_reg = "0000" ELSE '0';

END RTL;