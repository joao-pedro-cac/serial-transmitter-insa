LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY RDecalage IS
	PORT (
			clk : IN std_logic;
			rst : IN std_logic;
			load : IN std_logic; -- chargement des 11 bits
			shift : IN std_logic; --cmd decalage vers droite
			data_in : IN std_logic_vector(7 DOWNTO 0); -- donnée brute
			p_in : IN std_logic; --bit parité calc par bloc1
			tx_out : OUT std_logic -- sortie série
			);
END RDecalage;
			
			
ARCHITECTURE RTL OF RDecalage IS
--registre interne 11bits
SIGNAL reg: std_logic_vector(10 downto 0);
BEGIN
PROCESS(rst, clk)
BEGIN
	IF rst='1' THEN
	reg<= (others=>'1'); --au repos =1
	ELSIF rising_edge(clk) THEN 
	IF load='1' THEN
	--chargement // de {0,P,D[7 :0],1}
	reg(10) <='0' ; --bit de start
	reg(9) <= p_in; --bit de parité 
	reg(8 DOWNTO 1) <= data_in; --8 bits de data
	reg(0) <='1'; --bit de stop
	
	  ELSIF shift = '1' THEN
	  --decalafe vers la droite, insertion 0 à gauche puis on décale reste
	  reg<='0' & reg(10 DOWNTO 1);
	END IF;
END IF;
END PROCESS;
-- sortie serie est le bit de poids faible (celui qui sort en premier)
    tx_out <= reg(0); 

END RTL;
	