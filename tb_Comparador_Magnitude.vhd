library IEEE;
use IEEE.STD_LOGIC_1164.all;
use ieee.numeric_std.all;

entity tb_Comparador_Magnitude is
end tb_Comparador_Magnitude;

architecture teste of tb_Comparador_Magnitude is

component Comparador_Magnitude is
	generic
	(
		DATA_WIDTH : natural := 16 --numero de bits das entradas
	);

	port 
	(
		cm_a	   	: in std_logic_vector	((DATA_WIDTH-1) downto 0); -- entrada 1
		cm_b	   	: in std_logic_vector	((DATA_WIDTH-1) downto 0); -- entrada 2
		cm_eq 	: out std_logic -- saida que mostra se é igual ou diferente
	);
end component;	

signal sig_a, sig_b: std_logic_vector(15 downto 0);
signal sig_eq : std_logic;

begin

inst_Comparador: Comparador_Magnitude port map(cm_a => sig_a, cm_b => sig_b, cm_eq => sig_eq);

sig_a <= "0000000000000000", "0000100000100000" after 20 ns, "1010010100010000" after 40 ns, "0100000010010000" after 60 ns, "0100000010010000" after 65 ns;
sig_b <= "0000000000000000", "1100100001001000" after 10 ns, "0000010001000100" after 30 ns, "0100000010010000" after 50 ns;
end teste;