library IEEE;
use IEEE.STD_LOGIC_1164.all;
use ieee.numeric_std.all;



entity comparador is 

	generic
	(
		DATA_WIDTH : natural := 4
	);

	port 
	(
		a_comparador	   : in std_logic_vector	((DATA_WIDTH-1) downto 0);
		b_comparador	   : in std_logic_vector	((DATA_WIDTH-1) downto 0);
		maior_comparador : out std_logic;
		menor_comparador : out std_logic;
		igual_comparador : out std_logic
	);

end comparador;

architecture comportamental of comparador is
begin

	maior_comparador <= '1' when unsigned(a_comparador)>unsigned(b_comparador)  else '0';
	menor_comparador <= '1' when unsigned(a_comparador)<unsigned(b_comparador)  else '0';
	igual_comparador <= '1' when unsigned(a_comparador)=unsigned(b_comparador)  else '0';
	
	end comportamental;
	