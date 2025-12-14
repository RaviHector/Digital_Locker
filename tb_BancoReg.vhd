library IEEE;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_signed.all;

entity tb_BancoReg is
end tb_BancoReg;

architecture teste of tb_BancoReg is

component BancoReg is
	generic(
	br_n_user: integer := 4; -- Número de Usuários, default = 4
	br_tamanho: integer := 16 -- Quantidade de bits de cada senha, default = 16
	
	);
	
	port(	
	br_clear: in std_logic;
	br_clk, br_R_en, br_W_en: in std_logic;
	br_R_add : in integer range 0 to 3;
	br_W_add : in integer range 0 to 3;
	br_W_dt : in std_logic_vector(15 downto 0);
	br_R_dt : out std_logic_vector(15 downto 0)
	);
end component;

signal sig_clear, sig_w_en, sig_r_en :std_logic;
signal sig_clk : std_logic := '0';
signal sig_r_add, sig_w_add : integer range 0 to 3;
signal sig_w_dt, sig_r_dt : std_logic_vector(15 downto 0);

begin

inst_Banco : BancoReg port map( br_clear => sig_clear, br_clk => sig_clk, br_R_en => sig_r_en,
	br_W_en => sig_w_en, br_R_add => sig_r_add, br_W_add => sig_w_add, br_W_dt => sig_w_dt, br_R_dt => sig_r_dt);
	
sig_clk <= not sig_clk after 2 ns;
sig_clear <= '0', '1' after 40 ns;
sig_w_en <= '0', '1' after 5 ns;
sig_r_en <= '0', '1' after 5 ns;
sig_w_dt <= "0000000000010100", "0000000000000000" after 5 ns, "0001000100010100" after 12 ns, "0000010010111111" after 20 ns;
sig_w_add <= 1, 3 after 10 ns, 0 after 15 ns, 2 after 20 ns;
sig_r_add <= 1, 3 after 15 ns, 0 after 20 ns, 2 after 25 ns;

end teste;