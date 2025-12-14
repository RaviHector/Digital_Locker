library IEEE;
use IEEE.STD_LOGIC_1164.all;
use ieee.numeric_std.all;

entity Comparador_Magnitude is 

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

end Comparador_Magnitude;


architecture arch of Comparador_Magnitude is
begin

cm_eq <= '1' when unsigned(cm_a)=unsigned(cm_b) else '0';

end arch;