library IEEE;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_signed.all;
use ieee.numeric_std.all;

entity Digital_Locker is
	generic
	(
		data_width : natural :=16
	);
	port(
		dl_I_Pass 							   : in std_logic_vector (data_width-1 downto 0);
		dl_Adm_Pass							   : in std_logic_vector (data_width-1 downto 0);
		
		dl_Clock									: in std_logic;
		
		dl_Reset									: in std_logic;
		dl_Pass0									: in std_logic;
		dl_Go										: in std_logic;
		dl_Admin									: in std_logic;
		dl_User									: in std_logic;
		dl_Enter									: in std_logic;
		dl_Confirmado							: in std_logic;
		dl_N_Confirmado						: in std_logic;
		dl_Clear									: in std_logic;
		dl_Unlkd									: in std_logic;
		dl_Show									: in std_logic;
		dl_Select0								: in std_logic;
		dl_Select1								: in std_logic;
		dl_Select2								: in std_logic;
		dl_Select3								: in std_logic;
		dl_U_in									: in std_logic;
		dl_A_in									: in std_logic;
		
		dl_E										: out std_logic;
		dl_Unlkd_o								: out std_logic;
		
		--dl_teste									: out std_logic_vector (data_width-1 downto 0);
		
		dl_User_Pass_O 						: out std_logic_vector (27 downto 0);
		dl_User_addr_O						   : out std_logic_vector (6 downto 0);
		dl_U_O									: out std_logic_vector(6 downto 0);
		dl_A_O									: out std_logic_vector(6 downto 0);
		dl_J_O									: out std_logic_vector(6 downto 0);
		dl_I_Pass_O								: out std_logic_vector (27 downto 0);
		dl_Adm_Pass_O							: out std_logic_vector (27 downto 0)
	
	);
end Digital_Locker;

architecture arch of Digital_Locker is

component Controladora is 
    port (
	 --entradas de fora
		ct_Clock									: in std_logic;
		ct_Reset									: in std_logic;
		ct_Pass0									: in std_logic;
		ct_Go										: in std_logic;
		ct_Admin									: in std_logic;
		ct_User									: in std_logic;
		ct_Enter									: in std_logic;
		ct_Confirmado							: in std_logic;
		ct_N_Confirmado						: in std_logic;
		ct_Clear									: in std_logic;
		ct_Unlkd									: in std_logic;
		ct_Show									: in std_logic;
		ct_Select0								: in std_logic;
		ct_Select1								: in std_logic;
		ct_Select2								: in std_logic;
		ct_Select3								: in std_logic;
		ct_U_in									: in std_logic;
		ct_A_in									: in std_logic;
		--saidas para fora
		ct_E										: out std_logic;
		ct_Unlkd_o								: out std_logic;
		--entradas do datapath
		ct_I_Pass_eq_Adm_Pass				: in std_logic;
		ct_CA0_Eq								: in std_logic;
		ct_CA_Eq									: in std_logic;
		ct_cs_A_eq_B							: in std_logic;
		ct_cs_A_eq_C							: in std_logic;
		ct_Timer_10								: in std_logic;
		ct_Cout_I								: in std_logic_vector(3 downto 0);
		ct_J_LT_3								: in std_logic;
		--saidas para o datapath	
		ct_br_Clear								: out std_logic;
		ct_br_R_En								: out std_logic;
		ct_br_W_En								: out std_logic;
		ct_MUX_S									: out std_logic;
		ct_J_cnt									: out std_logic;
		ct_J_rst									: out std_logic;
		ct_Adm_rst								: out std_logic;
		ct_Adm_ld								: out std_logic;
		ct_S_Adm_rst							: out std_logic;
		ct_S_Adm_ld								: out std_logic;
		ct_U_Addr_ld							: out std_logic;
		ct_U_Addr_rst							: out std_logic;
		ct_A_U_rst								: out std_logic;
		ct_A_U_ld								: out std_logic;
		ct_Timer_rst							: out std_logic;
		ct_I_cnt									: out std_logic;
		ct_U										: out std_logic_vector(3 downto 0);
		ct_A										: out std_logic_vector(3 downto 0);
		ct_I_Pass_rst							: out std_logic;
		ct_I_Pass_ld							: out std_logic;
		ct_User_addr_o						   : out std_logic_vector (3 downto 0);
		ct_I_rst									: out std_logic

	 );
end component;

component Datapath is
	generic
	(
		data_width : natural :=16
	);
	port
	(
		--entradas de fora
		dp_I_Pass 							   : in std_logic_vector (data_width-1 downto 0);
		dp_Adm_Pass							   : in std_logic_vector (data_width-1 downto 0);
		dp_Clock									: in std_logic;
		
		--saidas para fora
		dp_User_Pass_O 						: out std_logic_vector (27 downto 0);
		--dp_Adm_Pass_O							: out std_logic_vector (27 downto 0);
		dp_User_addr_O						   : out std_logic_vector (6 downto 0);
		dp_U_O									: out std_logic_vector(6 downto 0);
		dp_A_O									: out std_logic_vector(6 downto 0);
		dp_I_Pass_O								: out std_logic_vector (27 downto 0);
		dp_Adm_Pass_O							: out std_logic_vector (27 downto 0);
		dp_J_O									: out std_logic_vector(6 downto 0);
		--dp_teste									: out std_logic_vector (data_width-1 downto 0);
		
		--entradas da controladora
		dp_User_addr						   : in std_logic_vector (3 downto 0);
		dp_U										: in std_logic_vector(3 downto 0);
		dp_A										: in std_logic_vector(3 downto 0);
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
		
		--saidas pra controladora
		dp_CA0_Eq								: out std_logic;
		dp_CA_Eq									: out std_logic;
		dp_cs_A_eq_B							: out std_logic;
		dp_cs_A_eq_C							: out std_logic;
		dp_Timer_10								: out std_logic;
		dp_Cout_I								: out std_logic_vector(3 downto 0);
		dp_J_LT_3								: out std_logic;
		dp_I_Pass_eq_Adm_Pass				: out std_logic
	
	);
end component;

signal sig_br_Clear, sig_br_R_En, sig_br_W_En, sig_MUX_S, sig_J_cnt,
sig_J_rst, sig_Adm_rst, sig_Adm_ld, sig_I_Pass_rst, sig_I_Pass_ld, sig_U_Addr_ld, sig_U_Addr_rst, 
sig_A_U_rst, sig_A_U_ld, sig_Timer_rst, sig_I_cnt, sig_I_rst, sig_CA0_Eq, sig_CA_Eq, sig_cs_A_eq_B, 
sig_cs_A_eq_C, sig_Timer_10, sig_J_LT_3, sig_I_Pass_eq_Adm_Pass, sig_Adm_S_ld, sig_Adm_S_rst : std_logic;
signal sig_Cout_I, sig_User_addr, sig_U, sig_A : std_logic_vector(3 downto 0);	

--signal dp_teste : std_logic_vector (15 downto 0);				
begin

inst_Controladora : Controladora 
port map(
ct_Clock  					=> dl_Clock,
ct_Reset  					=> dl_Reset,
ct_Pass0  					=> dl_Pass0,
ct_Go	  						=> dl_Go,
ct_Admin  					=> dl_Admin,
ct_User  					=> dl_User,
ct_Enter  					=> dl_Enter,
ct_Confirmado				=> dl_Confirmado,
ct_N_Confirmado			=> dl_N_Confirmado,
ct_Clear  					=> dl_Clear,
ct_Unlkd  					=> dl_Unlkd,
ct_Show  					=> dl_Show,
ct_Select0					=> dl_Select0,
ct_Select1					=> dl_Select1,
ct_Select2					=> dl_Select2,
ct_Select3					=> dl_Select3,
ct_U_in  					=> dl_U_in,
ct_A_in  					=> dl_A_in,
ct_E							=> dl_E,
ct_Unlkd_o					=> dl_Unlkd_o,
ct_User_Addr_o				=> sig_User_addr,
ct_U							=> sig_U,
ct_A							=> sig_A,
ct_br_Clear					=> sig_br_Clear,
ct_br_R_En					=> sig_br_R_En,
ct_br_W_En					=> sig_br_W_En,
ct_MUX_S						=> sig_MUX_S,
ct_J_cnt						=> sig_J_cnt,
ct_J_rst						=> sig_J_rst,
ct_S_Adm_rst				=> sig_Adm_S_rst,
ct_S_Adm_ld					=> sig_Adm_S_ld,
ct_Adm_rst					=> sig_Adm_rst,
ct_Adm_ld					=> sig_Adm_ld,
ct_I_Pass_rst				=> sig_I_Pass_rst,
ct_I_Pass_ld				=> sig_I_Pass_ld,
ct_U_Addr_ld				=> sig_U_Addr_ld,
ct_U_Addr_rst				=> sig_U_Addr_rst,
ct_A_U_rst					=> sig_A_U_rst,
ct_A_U_ld					=> sig_A_U_ld,
ct_Timer_rst				=> sig_Timer_rst,
ct_I_cnt						=> sig_I_cnt,
ct_I_rst						=> sig_I_rst,
ct_CA0_Eq					=> sig_CA0_Eq,
ct_CA_Eq						=> sig_CA_Eq,
ct_cs_A_eq_B				=> sig_cs_A_eq_B,
ct_cs_A_eq_C				=> sig_cs_A_eq_C,
ct_Timer_10					=> sig_Timer_10,
ct_Cout_I					=> sig_Cout_I,
ct_J_LT_3					=> sig_J_LT_3,
ct_I_Pass_eq_Adm_Pass	=> sig_I_Pass_eq_Adm_Pass
);

inst_Datapath: Datapath
port map(
--dp_teste => dl_teste,
dp_I_Pass 					=> dl_I_Pass,
dp_Adm_Pass 				=> dl_Adm_Pass,
dp_Clock						=> dl_Clock,
dp_User_Pass_O 			=> dl_User_Pass_O,
dp_User_addr_O				=> dl_User_addr_O,
dp_Adm_Pass_O				=> dl_Adm_Pass_O,
dp_U_O						=> dl_U_O,
dp_A_O						=> dl_A_O,
dp_J_O						=> dl_J_O,
dp_I_Pass_O					=> dl_I_Pass_O,
dp_User_addr				=> sig_User_addr,
dp_U							=> sig_U,
dp_A							=> sig_A,
dp_br_Clear					=> sig_br_Clear,
dp_br_R_En					=> sig_br_R_En,
dp_br_W_En					=> sig_br_W_En,
dp_MUX_S						=> sig_MUX_S,
dp_J_cnt						=> sig_J_cnt,
dp_J_rst						=> sig_J_rst,
dp_Adm_rst					=> sig_Adm_rst,
dp_Adm_ld					=> sig_Adm_ld,
dp_Adm_S_rst				=> sig_Adm_S_rst,
dp_Adm_S_ld					=> sig_Adm_S_ld,
dp_I_Pass_rst				=> sig_I_Pass_rst,
dp_I_Pass_ld				=> sig_I_Pass_ld,
dp_U_Addr_ld				=> sig_U_Addr_ld,
dp_U_Addr_rst				=> sig_U_Addr_rst,
dp_A_U_rst					=> sig_A_U_rst,
dp_A_U_ld					=> sig_A_U_ld,
dp_Timer_rst				=> sig_Timer_rst,
dp_I_cnt						=> sig_I_cnt,
dp_I_rst						=> sig_I_rst,
dp_CA0_Eq					=> sig_CA0_Eq,
dp_CA_Eq						=> sig_CA_Eq,
dp_cs_A_eq_B				=> sig_cs_A_eq_B,
dp_cs_A_eq_C				=> sig_cs_A_eq_C,
dp_Timer_10					=> sig_Timer_10,
dp_Cout_I					=> sig_Cout_I,
dp_J_LT_3					=> sig_J_LT_3,
dp_I_Pass_eq_Adm_Pass	=> sig_I_Pass_eq_Adm_Pass
);

end arch;