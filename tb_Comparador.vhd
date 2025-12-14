library IEEE;
use IEEE.STD_LOGIC_1164.all;
use ieee.numeric_std.all;

entity tb_comparador is
end tb_comparador;

architecture teste of tb_comparador is

component comparador is 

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

end component;
signal fio_A, fio_B: std_logic_vector(3 downto 0);
signal fio_maior, fio_menor, fio_igual: std_logic;
begin
instancia_comparador: comparador port map(a_comparador=>fio_A,b_comparador=>fio_B,maior_comparador=>fio_maior, 
menor_comparador=>fio_menor,igual_comparador=>fio_igual);
fio_A <= x"0", x"8" after 20 ns, x"7" after 40 ns, x"4" after 60 ns;
fio_B <= x"0", x"7" after 10 ns, x"8" after 30 ns, x"1" after 50 ns;
end teste;