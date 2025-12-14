library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
-- FPGA projects using Verilog code VHDL code
-- fpga4student.com: FPGA projects, Verilog projects, VHDL projects
-- VHDL project: VHDL code for counters with testbench  
-- VHDL project: Testbench VHDL code for up up_contador
entity tb_counters is
end tb_counters;

architecture Behavioral of tb_counters is

component Up_Counter 
	generic(
		up_bit_counter : integer := 4 -- numero de bit do contador, default = 4;
	);
    port ( 
		up_clk: in std_logic; -- clock input
      up_reset: in std_logic; -- up_reset input 
		up_count : in std_logic; -- habilita o contador a somar 1
      up_contador: out std_logic_vector(up_bit_counter-1 downto 0) -- output, default 4-bit up_counter
    );
end component;
signal up_reset,up_clk, sig_up_count: std_logic;
signal up_contador:std_logic_vector(3 downto 0); --caso o número de bits seja mudado, deve mudar aqui também

begin
dut: Up_Counter port map (up_clk => up_clk, up_reset=>up_reset, up_contador => up_contador, up_count => sig_up_count);
-- Clock process definitions
clock_process :process
begin
     up_clk <= '0';
     wait for 2 ns;
     up_clk <= '1';
     wait for 2 ns;
end process;

count_process :process
begin
     sig_up_count <= '0';
     wait for 10 ns;
     sig_up_count <= '1';
     wait for 10 ns;
end process;

-- Stimulus process
stim_proc: process
begin        
   -- hold up_reset state for 100 ns.
     up_reset <= '1';
   wait for 20 ns;    
    up_reset <= '0';
   wait;
end process;
end Behavioral;