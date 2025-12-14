library IEEE;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_signed.all;
use ieee.numeric_std.all;

entity tb_Digital_Locker is
end tb_Digital_Locker;

architecture teste of tb_Digital_Locker is

component Digital_Locker is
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
end component;

signal sig_I_Pass, sig_Adm_Pass : std_logic_vector(15 downto 0);
signal sig_Clock, sig_Reset, sig_Pass0, sig_Go, sig_Admin, sig_User,
		 sig_Enter, sig_Confirmado,	 sig_N_Confirmado, sig_Clear, sig_Unlkd, sig_Show, sig_Select0,
		 sig_Select1, sig_Select2, sig_Select3, sig_U_in, sig_A_in, sig_E, sig_Unlkd_o: std_logic := '0';
signal sig_User_addr_O, sig_U_O, sig_A_O,sig_J_O : std_logic_vector(6 downto 0);--:= (others => '0');
signal sig_I_Pass_O, sig_User_Pass_O, sig_Adm_Pass_O : std_logic_vector(27 downto 0) := (others => '0');

--signal sig_teste : std_logic_vector (15 downto 0);		

begin 

inst_Digital_Locker : Digital_Locker 
port map(

--dl_teste => sig_teste,

dl_I_Pass 			=> sig_I_Pass,
dl_Adm_Pass			=> sig_Adm_Pass,
		
dl_Clock				=> sig_Clock,
		
dl_Reset				=> sig_Reset,
dl_Pass0				=> sig_Pass0,
dl_Go					=> sig_Go,
dl_Admin				=> sig_Admin,
dl_User				=> sig_User,
dl_Enter				=> sig_Enter,
dl_Confirmado		=> sig_Confirmado,
dl_N_Confirmado	=> sig_N_Confirmado,
dl_Clear				=> sig_Clear,
dl_Unlkd				=> sig_Unlkd,
dl_Show				=> sig_Show,
dl_Select0			=> sig_Select0,
dl_Select1			=> sig_Select1,
dl_Select2			=> sig_Select2,
dl_Select3			=> sig_Select3,
dl_U_in				=> sig_U_in,
dl_A_in				=> sig_A_in,
		
dl_E					=> sig_E,
dl_Unlkd_o			=> sig_Unlkd_o,
		
dl_User_Pass_O 	=> sig_User_Pass_O,
dl_User_addr_O		=> sig_User_addr_O,
dl_U_O				=> sig_U_O,
dl_A_O				=> sig_A_O,
dl_J_O				=> sig_J_O,
dl_I_Pass_O			=> sig_I_Pass_O,
dl_Adm_Pass_O		=> sig_Adm_Pass_O

);

sig_Clock 				<= not sig_Clock after 1 ns;
sig_Pass0 				<= '1' after 2 ns, '0' after 5 ns;
sig_Adm_Pass 			<= "0101010101010101" after 2 ns, "0000000000000000" after 20 ns;
sig_Confirmado 		<= not sig_Confirmado after 1 ns;--'1' after 7 ns, '0' after 10 ns, '1' after 21 ns, '0' after 25 ns, '1' after 32 ns, '0' after 37 ns,
								--'1' after 52 ns, '0' after 55 ns,'1' after 65 ns, '0' after 70 ns,'1' after 80 ns, '0' after 85 ns,
								--'1' after 95 ns, '0' after 100 ns;
sig_Go					<= not sig_Go after 1 ns;--'1' after 18 ns, '0' after 30 ns, '1' after 40 ns, '0' after 45 ns, '1' after 60 ns, '0' after 80 ns; --'1' after 100 ns, '0' after 120  ns;
sig_A_in					<=	'1' after 15 ns, '0' after 47 ns;
sig_U_in					<= '1' after 47 ns;
sig_I_Pass				<= "0101010101010101", "0101010101011111" after 47 ns, "0101010101111111" after 82 ns;--, "0000000000000001" after 80 ns;
								--"0101010101011111" after 45 ns, "0111010101011111" after 60 ns, "0000000000000000" after 75 ns;
sig_Enter 				<= '1';
--sig_Show					<= '1' after 49 ns, '0' after 55 ns;
--sig_Unlkd				<= '1';
sig_Select0				<= '1', '0' after 56 ns;

end teste;