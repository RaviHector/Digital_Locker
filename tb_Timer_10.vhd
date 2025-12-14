library IEEE;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_Timer_10 is
end entity;

architecture teste of tb_Timer_10 is

component Timer_10 is

	port(
	Clock_32768Hz : in std_logic;
	reset : in std_logic;
	timer : out std_logic := '0'
	);
end component;

signal sig_clock_32768Hz : std_logic := '0';
signal sig_reset, sig_timer : std_logic;

begin

inst_Timer : Timer_10 port map(clock_32768Hz => sig_clock_32768Hz, reset => sig_reset, timer => sig_timer);

process
begin
	wait for 15.26 us;
	sig_clock_32768Hz <= not sig_clock_32768Hz;
end process;
	sig_reset <= '0', '1' after 200 ms, '0' after 400 ms, '1' after 2600 ms, '1' after 5000 ms, '0' after 5200 ms;
end teste;