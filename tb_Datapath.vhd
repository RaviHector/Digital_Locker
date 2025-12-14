library IEEE;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_signed.all;
use ieee.numeric_std.all;

entity tb_Datapath is
end tb_Datapath;

architecture teste of tb_Datapath is

component Datapath is
	generic
	(
		data_width : natural :=16
	);
	port
	(
		dp_I_Pass 							   : in std_logic_vector (data_width-1 downto 0);
		dp_Adm_Pass							   : in std_logic_vector (data_width-1 downto 0);
		dp_User_addr						   : in std_logic_vector (3 downto 0);
		dp_U										: in std_logic_vector(3 downto 0);
		dp_A										: in std_logic_vector(3 downto 0);
		dp_Clock									: in std_logic;
		
		dp_User_Pass_O 						: out std_logic_vector (27 downto 0);
		--dp_teste_User_Pass_O 						: out std_logic_vector (15 downto 0);
		dp_Adm_Pass_O							: out std_logic_vector (27 downto 0);
		dp_User_addr_O						   : out std_logic_vector (6 downto 0);
		dp_U_O									: out std_logic_vector(6 downto 0);
		dp_A_O									: out std_logic_vector(6 downto 0);
		--dp_teste_User_addr_O						   : out std_logic_vector (3 downto 0);
		--dp_teste_U_O									: out std_logic_vector(3 downto 0);
		--dp_teste_A_O									: out std_logic_vector(3 downto 0);
		dp_I_Pass_O								: out std_logic_vector (27 downto 0);
		--_teste_I_Pass_O								: out std_logic_vector (15 downto 0);
		
		dp_br_Clear								: in std_logic;
		dp_br_R_En								: in std_logic;
		dp_br_W_En								: in std_logic;
		dp_MUX_S									: in std_logic;
		dp_J_cnt									: in std_logic;
		dp_J_rst									: in std_logic;
		dp_Adm_rst								: in std_logic;
		dp_Adm_ld								: in std_logic;
		dp_I_Pass_rst							: in std_logic;
		dp_I_Pass_ld							: in std_logic;
		dp_U_Addr_ld							: in std_logic;
		dp_U_Addr_rst							: in std_logic;
		dp_A_U_rst								: in std_logic;
		dp_A_U_ld								: in std_logic;
		dp_Timer_rst							: in std_logic;
		dp_I_cnt									: in std_logic;
		dp_I_rst									: in std_logic;
		dp_Adm_S_ld 							: in std_logic;
		dp_Adm_S_rst							: in std_logic;
		
		dp_CA0_Eq								: out std_logic;
		dp_CA_Eq									: out std_logic;
		dp_cs_A_eq_B							: out std_logic;
		dp_cs_A_eq_C							: out std_logic;
		dp_Timer_10								: out std_logic;
		dp_Cout_I								: out std_logic_vector(3 downto 0);
		dp_J_LT_3								: out std_logic;
		dp_I_Pass_eq_Adm_Pass				: out std_logic
		
		--dp_teste_User_addr_O						   : out std_logic_vector (3 downto 0);
		--dp_teste_U_O									: out std_logic_vector(3 downto 0);
		--dp_teste_A_O									: out std_logic_vector(3 downto 0);
		--dp_teste_I_Pass_O								: out std_logic_vector (15 downto 0);
		--dp_teste_User_Pass_O 						: out std_logic_vector (15 downto 0)
	
	);
end component;

signal sig_dp_I_Pass 						: std_logic_vector (15 downto 0) := (others =>'0');
signal sig_dp_Adm_Pass						: std_logic_vector (15 downto 0) := (others => '0');
signal sig_dp_User_addr						: std_logic_vector (3 downto 0) := (others => '0');
signal sig_dp_U								: std_logic_vector(3 downto 0) := (others => '0');
signal sig_dp_A								: std_logic_vector(3 downto 0) := (others => '0');
signal sig_dp_Clock							: std_logic := '0';
		
signal sig_dp_User_Pass_O 					: std_logic_vector (27 downto 0);
signal sig_dp_Adm_Pass_O					: std_logic_vector (27 downto 0);
signal sig_dp_User_addr_O					: std_logic_vector (6 downto 0);
signal sig_dp_U_O								: std_logic_vector(6 downto 0);
signal sig_dp_A_O								: std_logic_vector(6 downto 0);
		
signal sig_dp_br_Clear						: std_logic := '0';
signal sig_dp_br_R_En						: std_logic := '0';
signal sig_dp_br_W_En						: std_logic := '0';
signal sig_dp_MUX_S							: std_logic := '0';
signal sig_dp_J_cnt							: std_logic := '0';
signal sig_dp_J_rst							: std_logic := '0';
signal sig_dp_Adm_rst						: std_logic := '0';
signal sig_dp_Adm_ld							: std_logic := '0';
signal sig_dp_S_Adm_rst						: std_logic := '0';
signal sig_dp_S_Adm_ld						: std_logic := '0';
signal sig_dp_U_Addr_ld						: std_logic := '0';
signal sig_dp_U_Addr_rst					: std_logic := '0';
signal sig_dp_A_U_rst						: std_logic := '0';
signal sig_dp_A_U_ld							: std_logic := '0';
signal sig_dp_Timer_rst						: std_logic := '0';
signal sig_dp_I_cnt							: std_logic := '0';
signal sig_dp_I_rst							: std_logic := '0';
		
signal sig_dp_CA0_Eq							: std_logic := '0';
signal sig_dp_CA_Eq							: std_logic := '0';
signal sig_dp_cs_A_eq_B						: std_logic := '0';
signal sig_dp_cs_A_eq_C						: std_logic := '0';
signal sig_dp_Timer_10						: std_logic := '0';
signal sig_dp_Cout_I							: std_logic_vector(3 downto 0) := (others => '0');
signal sig_dp_J_LT_3							: std_logic:= '0';
signal sig_I_Pass_rst						: std_logic := '0'; 
signal sig_I_Pass_ld							: std_logic:= '0';
signal sig_I_Pass_eq_Adm_Pass				: std_logic:= '0';

--signal		sig_dp_teste_User_addr_O						   :  std_logic_vector (3 downto 0);
--signal		sig_dp_teste_U_O									:  std_logic_vector(3 downto 0);
--signal		sig_dp_teste_A_O									:  std_logic_vector(3 downto 0);
--signal		sig_dp_teste_I_Pass_O								:  std_logic_vector (15 downto 0);
--signal		sig_dp_teste_User_Pass_O 						:  std_logic_vector (15 downto 0);
begin


instance_Datapath : Datapath 
port map (
dp_I_Pass_ld			=> sig_I_Pass_ld,
dp_I_Pass_rst			=> sig_I_Pass_rst,
dp_I_Pass_eq_Adm_Pass => sig_I_Pass_eq_Adm_Pass,
dp_I_Pass            => sig_dp_I_Pass,
dp_Adm_Pass          => sig_dp_Adm_Pass,
dp_User_addr         => sig_dp_User_addr,
dp_U                 => sig_dp_U,
dp_A                 => sig_dp_A,
dp_Clock             => sig_dp_Clock,
dp_User_Pass_O       => sig_dp_User_Pass_O,
dp_Adm_Pass_O        => sig_dp_Adm_Pass_O,
dp_User_addr_O       => sig_dp_User_addr_O,
dp_U_O               => sig_dp_U_O,
dp_A_O               => sig_dp_A_O,
dp_br_Clear          => sig_dp_br_Clear,
dp_br_R_En           => sig_dp_br_R_En,
dp_br_W_En           => sig_dp_br_W_En,
dp_MUX_S             => sig_dp_MUX_S,
dp_J_cnt             => sig_dp_J_cnt,
dp_J_rst             => sig_dp_J_rst,
dp_Adm_rst           => sig_dp_Adm_rst,
dp_Adm_ld            => sig_dp_Adm_ld,
dp_Adm_S_rst         => sig_dp_S_Adm_rst,
dp_Adm_S_ld          => sig_dp_S_Adm_ld,
dp_U_Addr_ld         => sig_dp_U_Addr_ld,
dp_U_Addr_rst        => sig_dp_U_Addr_rst,
dp_A_U_rst           => sig_dp_A_U_rst,
dp_A_U_ld            => sig_dp_A_U_ld,
dp_Timer_rst         => sig_dp_Timer_rst,
dp_I_cnt             => sig_dp_I_cnt,
dp_I_rst             => sig_dp_I_rst,
dp_CA0_Eq            => sig_dp_CA0_Eq,
dp_CA_Eq             => sig_dp_CA_Eq,
dp_cs_A_eq_B         => sig_dp_cs_A_eq_B,
dp_cs_A_eq_C         => sig_dp_cs_A_eq_C,
dp_Timer_10          => sig_dp_Timer_10,
dp_Cout_I            => sig_dp_Cout_I,
dp_J_LT_3            => sig_dp_J_LT_3

--dp_teste_User_addr_O => sig_dp_teste_User_addr_O,
--dp_teste_U_O => sig_dp_teste_U_O,
--dp_teste_A_O => sig_dp_teste_A_O,
--dp_teste_I_Pass_O => sig_dp_teste_I_Pass_O,
--dp_teste_User_Pass_O => sig_dp_teste_User_Pass_O 
);


sig_dp_I_Pass <= "0001010010010101", "0010100111001010" after 3 ns, "0000111111110001" after 67 ns; 
--"0001110101010010" after 115 ns, "1101001101010101" after 175 ns;
sig_dp_Adm_Pass <= "0000111111110001"; 
sig_I_Pass_ld <= '1';
sig_dp_User_addr <= "0001", "0010" after 32 ns, "0011" after 67 ns, "0000" after 115 ns;
sig_dp_U <= "1111"; 
sig_dp_A <= "1010";
sig_dp_Clock <= not sig_dp_Clock after 1 ns; 
sig_dp_br_Clear <= '0', '1' after 175 ns; 
sig_dp_br_R_En <= not sig_dp_br_R_En after 3 ns;--, '0' after 120 ns;
sig_dp_br_W_En <= not sig_dp_br_W_En after 2 ns;--, '0' after 115 ns;
sig_dp_MUX_S <= '1'; --'1' after 32 ns, '0' after 67 ns, '1' after 115 ns;
--sig_dp_J_cnt <= '1', '0' after 32 ns, '1' after 67 ns, '0' after 115 ns;
--sig_dp_J_rst <= '0', '1' after 32 ns, '0' after 67 ns, '1' after 115 ns;
sig_dp_Adm_rst <= '0';
sig_dp_Adm_ld <= '1';
sig_dp_U_Addr_ld <= '1';
sig_dp_U_Addr_rst <= '0';
sig_dp_A_U_rst <= '0';
sig_dp_A_U_ld <= '1';
--sig_dp_Timer_rst <= '1', '0' after 115 ns;
--sig_dp_I_cnt <= '1', '0' after 32 ns, '1' after 67 ns, '0' after 115 ns;
--sig_dp_I_rst <= '0', '1' after 32 ns, '0' after 67 ns, '1' after 115 ns;
end teste;
