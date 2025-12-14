library IEEE;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_signed.all;
--use ieee.numeric_std.all;

entity BancoReg is
	generic(
	br_n_user: integer := 4; -- Número de Usuários, default = 4
	br_tamanho: integer := 16 -- Quantidade de bits de cada senha, default = 16
	--br_tamanho_vetor_cont : integer := 2 -- Quantidade de bits para addr na hora da leitura, default = 2
	);
	
	port(
	--br_entrada	: in std_logic_vector (br_tamanho-1 downto 0); -- input para escrita da senha
	--br_saida	 	: out std_logic_vector (br_tamanho-1 downto 0); -- output da leitura
	--br_addr	 	: in std_logic_vector (3 downto 0); -- endereco para usar na leitura
	--br_clear	 	: in std_logic; -- reseta todas as senhas para 0 (senha default)
	--br_escrita 	: in std_logic; -- habilita a escrita, quando 0 a leitura pode ser feita
	--br_c1,br_c2 : in std_logic -- bits para selecionar o usuario na hora da troca de senha
	
	br_clear: in std_logic;
	br_clk, br_R_en, br_W_en: in std_logic;
	br_R_add : in integer range 0 to 3;
	br_W_add : in integer range 0 to 3;
	--br_W_dt : in integer range 0 to 15;
	--br_R_dt : out integer range 0 to 15
	br_W_dt : in std_logic_vector(15 downto 0);
	br_R_dt : out std_logic_vector(15 downto 0)
	);
end BancoReg;

architecture logica of BancoReg is
	--type memoria is array(0 to (2**br_n_user)-1) of integer range 0 to (2**br_tamanho-1); -- array de de vector para armazenar a senha dos usuarios
	type memoria is array(0 to br_n_user-1) of std_logic_vector(br_tamanho-1 downto 0); -- array de de vector para armazenar a senha dos usuarios
	signal Data: memoria;
		
begin
	process(br_clear, br_clk)
	--variable endereco_de_insercao: integer range 0 to br_n_user-1; -- variavel para armazenar o endereco do usuario desejado (escrita)
	--variable x: integer range 0 to br_n_user-1; -- variavel usada para armazenar o numero do usuario desejado (leitura)
		begin
		
		if br_clear = '1' then -- reseta a senha de todos os usuarios (admin não esta incluso)
			--for i in 0 to (2**br_n_user-1) loop
			for i in Data'range loop
				Data(i) <= "0000000000000000";
			end loop;
			
		elsif(rising_edge(br_clk)) then 
			if(br_W_en = '1') then
				Data(br_W_add) <= br_W_dt;
			end if;
			if(br_R_en = '1') then 
				br_R_dt <= Data(br_R_add);
			end if;
			
		--else
			--if br_escrita = '1' then
			--	if br_c1='0' and br_c2='0' then -- seta a endereco do usuario 0
			--		endereco_de_insercao := 0;
			--	elsif br_c1='0' and br_c2='1' then -- seta a endereco do usuario 1
			--		endereco_de_insercao := 1;
			--	elsif br_c1='1' and br_c2='0' then -- seta a endereco do usuario 2
			--		endereco_de_insercao := 2;
			--	elsif br_c1='1' and br_c2='1' then -- seta a endereco do usuario 3
			--		endereco_de_insercao := 3;		
			--	end if;
		--	banco(endereco_de_insercao) <= br_entrada; -- seta a senha nova
		--	else
			--	x:= conv_integer(br_addr); -- recebe o endereco em binario e converte para decimal
			--	br_saida <= banco(x); -- le a senha do usuario desejado e manda pra saida
			--end if;
		end if;
	end process;
end logica;
		