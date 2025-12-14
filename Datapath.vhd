library IEEE;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_signed.all;
use ieee.numeric_std.all;

entity Datapath is
	generic
	(
		data_width : natural :=16
	);
	port
	(
		--dp_teste									: out std_logic_vector (data_width-1 downto 0);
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
		dp_J_O									: out std_logic_vector(6 downto 0);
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
	
	);
end Datapath;

architecture arch of Datapath is

component Bcd_7seg is
port (
clk : in std_logic;
Cin_BCD: in std_logic_vector (3 downto 0);
Cout_BCD: out std_logic_vector (6 downto 0)
);
end component;

component Up_Counter is
	generic(
		up_bit_counter : integer := 4 
	);
   port ( up_clk: in std_logic;
           up_reset: in std_logic; 
			  up_count : in std_logic; 
           up_contador: out std_logic_vector(up_bit_counter-1 downto 0) 
     );
end component;

component Timer_10 is

	port(
	Clock_32768Hz : in std_logic;
	reset : in std_logic;
	timer : out std_logic := '0'
	);
end component;

component Reg_W is
	
	generic (
	W : integer:=4
	);
	
	port(
		LOAD_Reg_W: in std_logic;
	   reset_Reg_W: in std_logic;
	   clock_Reg_W: in std_logic;
		INPUT_Reg_W: in std_logic_vector(W-1 downto 0);
	   OUTPUT_Reg_W: out std_logic_vector(W-1 downto 0)
	    );
end component;

component Mux_2_1 is
  port (w0, w1 : in std_logic_vector(3 downto 0);
	  s : in std_logic;
     f : out std_logic_vector(3 downto 0)); 
end component;

component Comparador_de_Senha is
	generic
	(
		DATA_WIDTH : natural := 16
	);

	port 
	(
		cs_a	   	: in std_logic_vector	((DATA_WIDTH-1) downto 0);
		cs_b	   	: in std_logic_vector	((DATA_WIDTH-1) downto 0); 
		cs_c	   	: in std_logic_vector	((DATA_WIDTH-1) downto 0) := "0000000000000000"; 
		cs_a_eq_b 	: out std_logic;
		cs_a_eq_c 	: out std_logic
	);
end component;	

component Comparador_Magnitude is
	generic
	(
		DATA_WIDTH : natural := 16 
	);

	port 
	(
		cm_a	   	: in std_logic_vector	((DATA_WIDTH-1) downto 0); 
		cm_b	   	: in std_logic_vector	((DATA_WIDTH-1) downto 0); 
		cm_eq 	: out std_logic
	);
end component;	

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

component BancoReg is
	generic(
	br_n_user: integer := 4; 
	br_tamanho: integer := 16 
	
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

signal sig_reg_adm_output, sig_reg_S_adm_output : std_logic_vector(15 downto 0);
signal sig_it_addr, sig_user_addr, sig_R_addr, sig_U, sig_A : std_logic_vector(3 downto 0);
signal sig_BancoReg_output, sig_I_Pass_Reg_output : std_logic_vector(15 downto 0);
signal aux: std_logic;

begin

inst_Reg_Show_Adm   : Reg_W
generic map(
	W => 16
)
port map(
	LOAD_Reg_W   => dp_Adm_S_ld,
	reset_Reg_W  => dp_Adm_S_rst,
	clock_Reg_W  => dp_Clock,
	INPUT_Reg_W  => dp_Adm_Pass,--sig_reg_adm_output,
	OUTPUT_Reg_W => sig_reg_S_adm_output
);	

inst_BCD_Adm_Pass_0 : Bcd_7seg
port map(
	clk 		=> dp_Clock,
	Cin_BCD  => sig_reg_S_adm_output(3 downto 0),
	Cout_BCD => dp_Adm_Pass_O(6 downto 0)
);

inst_BCD_Adm_Pass_1 : Bcd_7seg
port map(
	clk 		=> dp_Clock,
	Cin_BCD  => sig_reg_S_adm_output(7 downto 4),
	Cout_BCD => dp_Adm_Pass_O(13 downto 7)
);

inst_BCD_Adm_Pass_2 : Bcd_7seg
port map(
	clk 		=> dp_Clock,
	Cin_BCD  => sig_reg_S_adm_output(11 downto 8),
	Cout_BCD => dp_Adm_Pass_O(20 downto 14)
);

inst_BCD_Adm_Pass_3 : Bcd_7seg
port map(
	clk 		=> dp_Clock,
	Cin_BCD  => sig_reg_S_adm_output(15 downto 12),
	Cout_BCD => dp_Adm_Pass_O(27 downto 21)
);

--inst_BCD_Adm_Pass_4 : Bcd_7seg
--port map(
--	clk 		=> dp_Clock,
--	Cin_BCD  => sig_reg_S_adm_output(19 downto 16),
--	Cout_BCD => dp_Adm_Pass_O(34 downto 28)
--);

inst_BCD_U_Pass_0 : Bcd_7seg
port map(
	clk 		=> dp_Clock,
	Cin_BCD  => sig_BancoReg_output(3 downto 0),
	Cout_BCD => dp_User_Pass_O(6 downto 0)
);

inst_BCD_U_Pass_1 : Bcd_7seg
port map(
	clk 		=> dp_Clock,
	Cin_BCD  => sig_BancoReg_output(7 downto 4),
	Cout_BCD => dp_User_Pass_O(13 downto 7)
);

inst_BCD_U_Pass_2 : Bcd_7seg
port map(
	clk 		=> dp_Clock,
	Cin_BCD  => sig_BancoReg_output(11 downto 8),
	Cout_BCD => dp_User_Pass_O(20 downto 14)
);

inst_BCD_U_Pass_3 : Bcd_7seg
port map(
	clk 		=> dp_Clock,
	Cin_BCD  => sig_BancoReg_output(15 downto 12),
	Cout_BCD => dp_User_Pass_O(27 downto 21)
);

inst_BCD_I_Pass_0 : Bcd_7seg
port map(
	clk 		=> dp_Clock,
	Cin_BCD  => sig_I_Pass_Reg_output(3 downto 0),
	Cout_BCD => dp_I_Pass_O(6 downto 0)
);

inst_BCD_I_Pass_1 : Bcd_7seg
port map(
	clk 		=> dp_Clock,
	Cin_BCD  => sig_I_Pass_Reg_output(7 downto 4),
	Cout_BCD => dp_I_Pass_O(13 downto 7)
);

inst_BCD_I_Pass_2 : Bcd_7seg
port map(
	clk 		=> dp_Clock,
	Cin_BCD  => sig_I_Pass_Reg_output(11 downto 8),
	Cout_BCD => dp_I_Pass_O(20 downto 14)
);

inst_BCD_I_Pass_3 : Bcd_7seg
port map(
	clk 		=> dp_Clock,
	Cin_BCD  => sig_I_Pass_Reg_output(15 downto 12),
	Cout_BCD => dp_I_Pass_O(27 downto 21)
);

inst_BCD_U_Addr : Bcd_7seg
port map(
	clk 		=> dp_Clock,
	Cin_BCD  => sig_user_addr,
	Cout_BCD => dp_User_addr_O
);

inst_BCD_U : Bcd_7seg
port map(
	clk 		=> dp_Clock,
	Cin_BCD  => sig_U,
	Cout_BCD => dp_U_O
);

inst_BCD_A : Bcd_7seg
port map(
	clk 		=> dp_Clock,
	Cin_BCD  => sig_A,
	Cout_BCD => dp_A_O
);

inst_BCD_J : Bcd_7seg
port map(
	clk 		=> dp_Clock,
	Cin_BCD  => sig_it_addr,
	Cout_BCD => dp_J_O
);

inst_Count_J : Up_Counter
port map(
	up_clk 		=> dp_Clock,
	up_reset 	=> dp_J_rst,
	up_count 	=> dp_J_cnt,
	up_contador => sig_it_addr
);

inst_Count_I : Up_Counter
port map(
	up_clk 		=> dp_Clock,
	up_reset 	=> dp_I_rst,
	up_count 	=> dp_I_cnt,
	up_contador => dp_Cout_I
);

inst_Comp_J : Comparador
port map(
	a_comparador 		=> sig_it_addr,
	b_comparador 		=> x"2",
	menor_comparador  => dp_J_LT_3,
	igual_comparador  => aux,
	maior_comparador  => aux
);

inst_Comp_Adm_0 : Comparador_Magnitude
generic map(
	DATA_WIDTH => 16
)
port map(
	cm_a	=> dp_Adm_Pass,
	cm_b	=> "0000000000000000",
	cm_eq => dp_CA0_Eq
);

inst_Comp_I_Pass_eq_Adm : Comparador_Magnitude
generic map(
	DATA_WIDTH => 16
)
port map(
	cm_a	=> sig_reg_adm_output,
	cm_b	=> dp_I_Pass,
	cm_eq => dp_I_Pass_eq_Adm_Pass
);

inst_Comp_Adm: Comparador_Magnitude
generic map(
	DATA_WIDTH => 16
)
port map(
	cm_a	=> sig_reg_adm_output,
	cm_b	=> dp_Adm_Pass,
	cm_eq => dp_CA_Eq
);

inst_Comp_Senha : Comparador_de_Senha
port map(
	cs_a 		 => dp_I_Pass,
	cs_b 		 => sig_BancoReg_output,
	cs_c 		 => "0000000000000000",
	cs_a_eq_b => dp_cs_A_eq_B,
	cs_a_eq_c => dp_cs_A_eq_C
);

inst_Timer_10 : Timer_10
port map(
	Clock_32768Hz => dp_Clock,
	reset 		  => dp_Timer_rst,
	timer			  => dp_Timer_10
);

inst_Bango_Reg : BancoReg
port map(
	br_clear	=> dp_br_Clear,
	br_clk	=> dp_Clock,
	br_R_en	=> dp_br_R_En,
	br_W_en	=> dp_br_W_En,
	br_R_add => conv_integer(sig_R_addr),
	br_W_add => conv_integer(sig_user_addr),
	br_W_dt 	=> dp_I_Pass,
	br_R_dt	=> sig_BancoReg_output--dp_teste_I_Pass_O--sig_BancoReg_output
);

inst_Reg_Adm : Reg_W
generic map(
	W => 16
)
port map(
	LOAD_Reg_W   => dp_Adm_ld,
	reset_Reg_W  => dp_Adm_rst,
	clock_Reg_W  => dp_Clock,
	INPUT_Reg_W  => dp_Adm_Pass,
	OUTPUT_Reg_W => sig_reg_adm_output
);

inst_Reg_I_Pass : Reg_W
generic map(
	W => 16
)
port map(
	LOAD_Reg_W   => dp_I_Pass_ld,
	reset_Reg_W  => dp_I_Pass_rst,
	clock_Reg_W  => dp_Clock,
	INPUT_Reg_W  => dp_I_Pass,
	OUTPUT_Reg_W => sig_I_Pass_Reg_output--dp_teste_User_Pass_O--sig_I_Pass_Reg_output
);
inst_Reg_User_Addr: Reg_W
port map(
	LOAD_Reg_W   => dp_U_Addr_ld,
	reset_Reg_W  => dp_U_Addr_rst,
	clock_Reg_W  => dp_Clock,
	INPUT_Reg_W  => dp_User_addr,
	OUTPUT_Reg_W => sig_user_addr--dp_teste_User_addr_O--sig_user_addr
);
inst_Reg_A: Reg_W
port map(
	LOAD_Reg_W   => dp_A_U_ld,
	reset_Reg_W  => dp_A_U_rst,
	clock_Reg_W  => dp_Clock,
	INPUT_Reg_W  => dp_A,
	OUTPUT_Reg_W => sig_A--dp_teste_A_O--sig_A
);
inst_Reg_U: Reg_W
port map(

	LOAD_Reg_W   => dp_A_U_ld,
	reset_Reg_W  => dp_A_U_rst,
	clock_Reg_W  => dp_Clock,
	INPUT_Reg_W  => dp_U,
	OUTPUT_Reg_W => sig_U--dp_teste_U_O--sig_U
);

inst_MUX : Mux_2_1
port map(
 w0 => sig_it_addr,
 w1 => sig_user_addr,
 s  => dp_MUX_S,
 f  => sig_R_addr
);

end arch;