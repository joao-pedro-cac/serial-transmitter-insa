library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity COMPTEUR_DECOMPTEUR is
	port (
		Up_Down : in     std_logic;              -- Control signal for counting up/down
		CLK     : in     std_logic;              -- Clock signal
		RST     : in     std_logic;              -- Asynchronous reset
		Load    : in     std_logic;              -- Synchronous load control signal
		Din     : in     unsigned(3 downto 0);   -- Load value to the counter
		Cin     : in     std_logic;              -- Carry in
		Cout    : out    std_logic;              -- Carry out
		Dout    : buffer unsigned(3 downto 0)    -- Counter value
	);
end entity;

architecture arch of COMPTEUR_DECOMPTEUR is
begin
	description : process(CLK) begin
			if RST = '0' then
				Dout <= "0000";
			elsif rising_edge(CLK) then
				Dout <= Dout + 1;
			end if;
	end process;
end architecture;
