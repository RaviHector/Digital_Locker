library IEEE;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_signed.all;
use ieee.numeric_std.all;

entity tb_Controladora is
end tb_Controladora;

architecture teste of tb_Controladora is

component Controladora is 
    port (
		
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
		ct_I_Pass_eq_Adm_Pass				: in std_logic;
		
		ct_E										: out std_logic;
		ct_Unlkd_o								: out std_logic;
		
		ct_CA0_Eq								: in std_logic;
		ct_CA_Eq									: in std_logic;
		ct_cs_A_eq_B							: in std_logic;
		ct_cs_A_eq_C							: in std_logic;
		ct_Timer_10								: in std_logic;
		ct_Cout_I								: in std_logic_vector(3 downto 0);
		ct_J_LT_3								: in std_logic;
			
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

signal sig_Clock : std_logic := '0';
signal sig_Reset,sig_Pass0,sig_Go,sig_Admin,sig_User,sig_Enter,sig_Confirmado,sig_N_Confirmado,
sig_Clear,sig_Unlkd,sig_Show,sig_Select0,sig_Select1,sig_Select2,sig_Select3,sig_U_in,sig_A_in,
sig_I_Pass_eq_Adm_Pass,sig_E,sig_Unlkd_o,sig_CA0_Eq,sig_CA_Eq,sig_cs_A_eq_B,sig_cs_A_eq_C,
sig_Timer_10,sig_J_LT_3,sig_br_Clear,sig_br_R_En,sig_br_W_En,sig_MUX_S,sig_J_cnt,sig_J_rst,
sig_Adm_rst,sig_Adm_ld,sig_U_Addr_ld,sig_U_Addr_rst,sig_A_U_rst,sig_A_U_ld,sig_Timer_rst,
sig_I_cnt,sig_I_Pass_rst,sig_I_Pass_ld,sig_I_rst,sig_S_Adm_rst,sig_S_Adm_ld : std_logic;

signal sig_Cout_I,sig_U,sig_A,sig_User_addr_o : std_logic_vector(3 downto 0);
begin
inst_Controladora : Controladora
port map(
ct_Clock		=> sig_Clock,
ct_Reset		=> sig_Reset,
ct_Pass0		=> sig_Pass0,
ct_Go		=> sig_Go,
ct_Admin		=> sig_Admin,
ct_User		=> sig_User,
ct_Enter		=> sig_Enter,
ct_Confirmado		=> sig_Confirmado,
ct_N_Confirmado		=> sig_N_Confirmado,
ct_Clear		=> sig_Clear,
ct_Unlkd		=> sig_Unlkd,
ct_Show		=> sig_Show,
ct_Select0		=> sig_Select0,
ct_Select1		=> sig_Select1,
ct_Select2		=> sig_Select2,
ct_Select3		=> sig_Select3,
ct_U_in		=> sig_U_in,
ct_A_in		=> sig_A_in,
ct_I_Pass_eq_Adm_Pass		=> sig_I_Pass_eq_Adm_Pass,
		
ct_E		=> sig_E,
ct_Unlkd_o		=> sig_Unlkd_o,
		
ct_CA0_Eq		=> sig_CA0_Eq,
ct_CA_Eq		=> sig_CA_Eq,
ct_cs_A_eq_B		=> sig_cs_A_eq_B,
ct_cs_A_eq_C		=> sig_cs_A_eq_C,
ct_Timer_10		=> sig_Timer_10,
ct_J_LT_3	=> sig_J_LT_3,

ct_br_Clear		=> sig_br_Clear,
ct_br_R_En	=> sig_br_R_En,
ct_br_W_En		=> sig_br_W_En,
ct_MUX_S		=> sig_MUX_S,
ct_J_cnt		=> sig_J_cnt,
ct_J_rst		=> sig_J_rst,
ct_Adm_rst		=> sig_Adm_rst,
ct_Adm_ld		=> sig_Adm_ld,
ct_S_Adm_rst		=> sig_S_Adm_rst,
ct_S_Adm_ld		=> sig_S_Adm_ld,
ct_U_Addr_ld		=> sig_U_Addr_ld,
ct_U_Addr_rst		=> sig_U_Addr_rst,
ct_A_U_rst		=> sig_A_U_rst,
ct_A_U_ld		=> sig_A_U_ld,
ct_Timer_rst		=> sig_Timer_rst,
ct_I_cnt		=> sig_I_cnt,
ct_I_Pass_rst		=> sig_I_Pass_rst,
ct_I_Pass_ld		=> sig_I_Pass_ld,
ct_I_rst		=> sig_I_rst,
		
ct_Cout_I		=> sig_Cout_I,
ct_U		=> sig_U,
ct_A		=> sig_A,
ct_User_addr_o		=> sig_User_addr_o

);

sig_Reset <= '0';
sig_Clock <= not sig_Clock after 1 ns;
sig_Pass0 <= '1' after 2 ns, '0' after 4 ns;
sig_Confirmado <= '1' after 5 ns, '0' after 8 ns, '1' after 27 ns;
sig_N_Confirmado <= '0';
sig_CA0_Eq <= '0';
sig_Go <= '1', '0' after 15 ns;
sig_A_in <= '0';
sig_U_in <= '1';
sig_Show <= '1', '0' after 25 ns;
sig_J_LT_3 <= '1';
sig_cs_A_eq_B <= '1';
sig_cs_A_eq_C <= '0';


 


end teste;