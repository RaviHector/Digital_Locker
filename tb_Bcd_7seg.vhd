LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;

ENTITY tb_Bcd_7seg IS
END tb_Bcd_7seg;

ARCHITECTURE behavior OF tb_Bcd_7seg IS
   signal clk : std_logic := '0';
   signal Cin_BCD : std_logic_vector(3 downto 0) := (others => '0');
   signal Cout_BCD : std_logic_vector(6 downto 0);
   constant clk_period : time := 1 ns;
BEGIN
   uut: entity work.Bcd_7seg PORT MAP (clk,Cin_BCD,Cout_BCD);
   clk_process :process
   begin
                clk <= '0';
               wait for clk_period/2;
                clk <= '1';
                wait for clk_period/2;
   end process;     
   stim_proc: process
   begin               
     for i in 0 to 9 loop
           Cin_BCD <= conv_std_logic_vector(i,4);
          wait for 2 ns;
     end loop;
   end process;

END;