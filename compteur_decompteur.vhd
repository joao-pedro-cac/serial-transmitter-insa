library ieee;
use ieee.std_logic_1164.all;

entity COMPTEUR_DECOMPTEUR is
	port (
		Up_Down : in     std_logic;                      -- Control signal for counting up/down
		CLK     : in     std_logic;                      -- Clock signal
		RST     : in     std_logic;                      -- Asynchronous reset
		Load    : in     std_logic;                      -- Synchronous load control signal
		Din     : in     std_logic_vector(3 downto 0);   -- Load value to the counter
		Cin     : in     std_logic;                      -- Carry in
		Cout    : buffer std_logic;                      -- Carry out
		Dout    : buffer std_logic_vector(3 downto 0)    -- Counter value
	);
end entity;

architecture arch of COMPTEUR_DECOMPTEUR is
begin
	description : process(CLK) begin
			if RST = '0' then
				Dout <= "0000";
			elsif rising_edge(CLK) then        -- these equations do not consider Cin
				Dout(0) <= not Dout(0);
				Dout(1) <= Dout(1) xor Dout(0);
				Dout(2) <= (Dout(2) and (not Dout(1))) or (Dout(1) and (Dout(2) xor Dout(0)));
				Dout(3) <= (Dout(3) and (not (Dout(2) and Dout(1) and Dout(0)))) or ((not Dout(3)) and Dout(2) and Dout(1) and Dout(0));
				
				Cout <= Dout(3) and Dout(2) and Dout(1) and Dout(0) and not Cout;
			end if;
	end process;
end architecture;