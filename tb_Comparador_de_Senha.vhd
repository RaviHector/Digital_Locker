library IEEE;
use IEEE.STD_LOGIC_1164.all;
use ieee.numeric_std.all;

entity tb_Comparador_de_Senha is
end tb_Comparador_de_Senha;

architecture teste of tb_Comparador_de_Senha is

component Comparador_de_Senha is
	generic
	(
		DATA_WIDTH : natural := 16 --numero de bits das entradas
	);

	port 
	(
		cs_a	   	: in std_logic_vector	((DATA_WIDTH-1) downto 0); -- entrada 1
		cs_b	   	: in std_logic_vector	((DATA_WIDTH-1) downto 0); -- entrada 2
		cs_c	   	: in std_logic_vector	((DATA_WIDTH-1) downto 0) := "0000000000000000"; -- entrada 3 (tudo 0)
		cs_a_eq_b 	: out std_logic; -- saida que mostra se é igual ou diferente
		cs_a_eq_c 	: out std_logic -- saida que mostra se é igual ou diferente
	);
end component;	

signal sig_a, sig_b: std_logic_vector(15 downto 0);
signal sig_a_eq_b, sig_a_eq_c : std_logic;
signal sig_c: std_logic_vector (15 downto 0) := "0000000000000000";

begin

inst_Comparador: Comparador_de_Senha port map(cs_a => sig_a, cs_b => sig_b, cs_c => sig_c, cs_a_eq_b => sig_a_eq_b, cs_a_eq_c => sig_a_eq_c);

sig_a <= "0000000000000000", "0000100000100000" after 20 ns, "1010010100010000" after 40 ns, "0100000010010000" after 60 ns, "0100000010010000" after 65 ns;
sig_b <= "0000000000000000", "1100100001001000" after 10 ns, "0000010001000100" after 30 ns, "0100000010010000" after 50 ns;
end teste;