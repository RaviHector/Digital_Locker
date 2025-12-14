library IEEE;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Timer_10 is

	port(
	Clock_32768Hz : in std_logic;
	reset : in std_logic;
	timer : out std_logic := '0'
	);
end Timer_10;

architecture rtl of Timer_10 is 
	signal Clock_1Hz : std_logic;
begin

	process (Clock_32768Hz, reset)
		variable cnt: integer range 0 to 16384;
		variable clk: std_logic := '0';
	begin
		if(reset='1') then 
			cnt := 0;
		elsif(rising_edge(Clock_32768Hz)) then
			if(cnt=16384) then 
				clk := not clk;
				cnt := 0;
			else
				cnt := cnt + 1;
			end if;
		end if;
		Clock_1Hz <= clk;
	end process;
	
	process(Clock_1Hz, reset)
		variable cnt2: integer range 0 to 10;
		variable clk2: std_logic := '0';
	begin
		if(reset='1') then 
			cnt2 := 0;
			clk2 := '0';
		elsif(rising_edge(Clock_1Hz)) then
			if(cnt2>9) then 
				clk2 := '1';
				cnt2 := 0;
			else
				cnt2 := cnt2 + 1;
			end if;
		end if;
		timer <= clk2;
	end process;
end rtl;