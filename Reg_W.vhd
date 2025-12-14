LIBRARY IEEE;
use ieee.std_logic_1164.all;

entity Reg_W is
	
	generic (
	W : integer:=4
	);
	
	port(
		LOAD_Reg_W: in std_logic;
	   reset_Reg_W: in std_logic;
	   clock_Reg_W: in std_logic;
		    INPUT_Reg_W: in std_logic_vector(W-1 downto 0);
	       OUTPUT_Reg_W: out std_logic_vector(W-1 downto 0)
	    );
end Reg_W;

architecture RTL of Reg_W is
begin
	process(clock_Reg_W, LOAD_Reg_W, reset_Reg_W)
	begin
		if (reset_Reg_W = '1') then
		OUTPUT_Reg_W <= (others => '0');
		elsif((LOAD_Reg_W = '1') and (clock_Reg_W = '1' and clock_Reg_W'event)) then
		OUTPUT_Reg_W <= INPUT_Reg_W;
		end if;
	end process;	
end RTL;