library ieee;
use ieee.std_logic_1164.all; 

entity tb_Mux_2_1 is
end tb_Mux_2_1;

architecture teste of tb_Mux_2_1 is

component Mux_2_1 is
  port (w0, w1 : in std_logic_vector(3 downto 0);
	  s : in std_logic;
     f : out std_logic_vector(3 downto 0)); 
end component;

signal sig_w0, sig_w1, sig_f: std_logic_vector(3 downto 0);
signal sig_s : std_logic;

begin

inst_Mux : Mux_2_1 port map (w0 => sig_w0, w1=>sig_w1, s=>sig_s, f=>sig_f);

sig_w0 <= x"1", x"0" after 10 ns;
sig_w1 <= x"3", x"2" after 10 ns;
sig_s <= '1', '0' after 5 ns, '1' after 10 ns, '0' after 15 ns;
end teste;