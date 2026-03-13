LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY parite IS
	PORT (
		data_in : IN  std_logic_vector(7 downto 0);
		p_out : OUT std_logic
		);
END parite;


ARCHITECTURE RTL OF parite IS
BEGIN
--calcul combi par XOR
p_out <= data_in(7) XOR data_in(6) XOR data_in(5) XOR data_in(4) 
			XOR data_in(3) XOR data_in(2) XOR data_in(1) XOR data_in(0);
END RTL; 