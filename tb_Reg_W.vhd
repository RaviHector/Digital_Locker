LIBRARY IEEE;
use ieee.std_logic_1164.all;

entity tb_Reg_W is
end tb_Reg_W;

architecture teste of tb_Reg_W is

component Reg_W is
	generic (
	W : integer:=4
	);
	port( 
		LOAD_Reg_W : in std_logic;
	   reset_Reg_W: in std_logic;
	   clock_Reg_W: in std_logic;
		    INPUT_Reg_W: in std_logic_vector(W-1 downto 0);
	       OUTPUT_Reg_W: out std_logic_vector(W-1 downto 0)
	    );
end component;

signal fio_reset, fio_L: std_logic;
signal fio_Q, fio_D : std_logic_vector(4-1 downto 0);
signal fio_clock_Reg_W: std_logic := '0';
begin

instance_Reg_W: Reg_W port map(reset_Reg_W=>fio_reset, clock_Reg_W=>fio_clock_Reg_W, INPUT_Reg_W=>fio_D, OUTPUT_Reg_W=>fio_Q, LOAD_Reg_W=>fio_L);

fio_clock_Reg_W <= not fio_clock_Reg_W after 2 ns;
fio_L <= '1';
fio_reset <= '1', '0' after 5 ns, '1' after 23 ns;
fio_D <= "0001", "0010" after 10 ns, "0100" after 15 ns, "0110" after 20 ns;

end teste;