LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
LIBRARY lpm;
USE lpm.lpm_components.all;

ENTITY compteur_LPM IS 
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
  END compteur_LPM;
  
  
ARCHITECTURE syn OF compteur_LPM IS
	BEGIN
	lpm_counter_component : LPM_COUNTER
	
		GENERIC MAP (
			lpm_width => 4,				--4 bits largeur compteur 
			lpm_direction => "UNUSED", -- laisse le port up_down decider
			lpm_type => "LPM_COUNTER"
			)
			
			PORT MAP (
				clock => clk, 
				aclr  => rst,  		--clear asynchrone
				sload => load, 		-- load synchrone 
				updown => up_down, 	-- up= 1, down = 0
				cnt_en=> enable, 		-- enable (carry in du LSB)
				data => data_in, 		-- donnée chargement 
				cout => cout, 
				q => q_out
				);
END syn;