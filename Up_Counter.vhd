library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use ieee.numeric_std.all;
-- FPGA projects using Verilog code VHDL code
-- fpga4student.com: FPGA projects, Verilog projects, VHDL projects
-- VHDL project: VHDL code for counters with testbench  
-- VHDL project: VHDL code for up up_contador   
entity Up_Counter is
	generic(
		up_bit_counter : integer := 4 -- numero de bit do contador, default = 4;
	);
   port ( up_clk: in std_logic; -- clock input
           up_reset: in std_logic; -- up_reset input 
			  up_count : in std_logic; -- habilita o contador a somar 1
           up_contador: out std_logic_vector(up_bit_counter-1 downto 0) -- output, default 4-bit counter
     );
end Up_Counter;

architecture Behavioral of Up_Counter is
signal counter_up: std_logic_vector(up_bit_counter-1 downto 0);
begin
-- up counter
process(up_clk)
begin
if(rising_edge(up_clk)) then
    if(up_reset='1' or counter_up = "0111") then
         counter_up <= x"0";
    elsif(up_reset = '0' and up_count = '1') then
        counter_up <= counter_up + x"1";
    end if;
 end if;
end process;
 up_contador <= counter_up;

end Behavioral;