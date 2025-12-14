library IEEE;
use IEEE.STD_LOGIC_1164.all;
use ieee.numeric_std.all;

entity Comparador_de_Senha is 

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

end Comparador_de_Senha;


architecture arch of Comparador_de_Senha is
begin

cs_a_eq_b <= '1' when unsigned(cs_a)=unsigned(cs_b) else '0';
cs_a_eq_c <= '1' when unsigned(cs_a)=unsigned(cs_c) else '0';

end arch;