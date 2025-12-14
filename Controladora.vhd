library IEEE;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_signed.all;
use ieee.numeric_std.all;

entity Controladora is 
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
end Controladora;

architecture comportamento of Controladora is

   type state_type is (s0, s1, s2, s3, s4, s5, s6, s7, s8, s9, s10, s11,
							  s12, s13, s14, s15, s16, s17, s18, s19, s20, s21);
	signal current_state : state_type := s0;
	
begin 
  
--    process (ct_Clock)--, ct_Reset)
--	 begin 
--	  -- if (ct_Reset = '1') then
--		 --  current_state <= s0;
--		--els
--		if (rising_edge(ct_Clock)) then
--		   current_state <= current_state;
--		end if;
--	 end process; 
	 
    process (ct_Clock, ct_Reset) is
	-- process(current_state, ct_Pass0, ct_Go, ct_Admin, ct_User, ct_Enter, ct_Confirmado,ct_N_Confirmado,ct_Clear,
	-- ct_Unlkd, ct_Show, ct_Select0, ct_Select1, ct_Select2, ct_Select3, ct_CA0_Eq, ct_CA_Eq,	
	-- ct_cs_A_eq_B, ct_cs_A_eq_C, ct_Timer_10,	ct_Cout_I,	ct_J_LT_3, ct_A_in, ct_U_in, ct_I_Pass_eq_Adm_Pass) is 
    begin 
	 
--	 	ct_E										 <= '0';
--		ct_Unlkd_o								 <= '0';
--		ct_br_Clear								 <= '0';
--		ct_br_R_En								 <= '0';
--		ct_br_W_En								 <= '0';
--		ct_MUX_S									 <= 'U';
--		ct_J_cnt									 <= '0';
--		ct_J_rst									 <= '0';
--		ct_Adm_rst								 <= '1';
--		ct_Adm_ld								 <= '0';
--		ct_U_Addr_ld							 <= '0';
--		ct_U_Addr_rst							 <= '1';
--		ct_A_U_rst								 <= '1';
--		ct_A_U_ld								 <= '0';
--		ct_Timer_rst							 <= '1';
--		ct_I_cnt									 <= '0';
--		ct_U										 <= "0000";
--		ct_A										 <= "0000";
--		ct_User_addr_o							 <= "UUUU";
--		ct_I_Pass_rst							 <= '1';
--		ct_I_Pass_ld							 <= '0';
--		ct_I_rst									 <= '1';
	 if(ct_Reset = '1') then
		current_state <= s0;
	 elsif(rising_edge(ct_Clock)) then
	 --current_state <= current_state;
	 case current_state is
		when s0 => -- inicial
		ct_E										 <= '0';
		ct_Unlkd_o								 <= '0';
		ct_br_Clear								 <= '1';
		ct_br_R_En								 <= '0';
		ct_br_W_En								 <= '0';
		ct_MUX_S									 <= 'U';
		ct_J_cnt									 <= '0';
		ct_J_rst									 <= '1';
		ct_Adm_rst								 <= '0';
		ct_Adm_ld								 <= '0';
		ct_S_Adm_rst							 <= '0';
		ct_S_Adm_ld								 <= '0';
		ct_U_Addr_ld							 <= '0';
		ct_U_Addr_rst							 <= '0';
		ct_A_U_rst								 <= '0';
		ct_A_U_ld								 <= '0';
		ct_Timer_rst							 <= '1';
		ct_I_cnt									 <= '0';
		ct_U										 <= "0000";
		ct_A										 <= "0000";
		ct_User_addr_o							 <= "UUUU";
		ct_I_Pass_rst							 <= '0';
		ct_I_Pass_ld							 <= '0';
		ct_I_rst									 <= '1';
		if(ct_Pass0 = '1') then
			current_state <= s1;
		elsif(ct_Pass0 = '0') then
			current_state <= s0;
		end if;
		
		when s1 => --definir senha adm
		ct_E										 <= '0';
		ct_Unlkd_o								 <= '0';
		ct_br_Clear								 <= '0';
		ct_br_R_En								 <= '0';
		ct_br_W_En								 <= '0';
		ct_MUX_S									 <= 'U';
		ct_J_cnt									 <= '0';
		ct_J_rst									 <= '0';
		ct_Adm_rst								 <= '0';
		ct_Adm_ld								 <= '1';
		ct_S_Adm_rst							 <= '0';
		ct_S_Adm_ld								 <= '1';
		ct_U_Addr_ld							 <= '0';
		ct_U_Addr_rst							 <= '0';
		ct_A_U_rst								 <= '0';
		ct_A_U_ld								 <= '0';
		ct_Timer_rst							 <= '1';
		ct_I_cnt									 <= '0';
		ct_U										 <= "0000";
		ct_A										 <= "0000";
		ct_User_addr_o							 <= "UUUU";
		ct_I_Pass_rst							 <= '0';
		ct_I_Pass_ld							 <= '0';
		ct_I_rst									 <= '0';
		if(ct_Confirmado = '1' and ct_N_Confirmado = '0') then
			current_state <= s2;
		elsif(ct_Confirmado = '0' and ct_N_Confirmado = '1') then
			current_state <= s1;
		end if;
		
		when s2 => --comparar a senha setada
		ct_E										 <= '0';
		ct_Unlkd_o								 <= '0';
		ct_br_Clear								 <= '0';
		ct_br_R_En								 <= '0';
		ct_br_W_En								 <= '0';
		ct_MUX_S									 <= 'U';
		ct_J_cnt									 <= '0';
		ct_J_rst									 <= '0';
		ct_Adm_rst								 <= '0';
		ct_Adm_ld								 <= '0';
		ct_S_Adm_rst							 <= '0';
		ct_S_Adm_ld								 <= '1';
		ct_U_Addr_ld							 <= '0';
		ct_U_Addr_rst							 <= '0';
		ct_A_U_rst								 <= '0';
		ct_A_U_ld								 <= '0';
		ct_Timer_rst							 <= '1';
		ct_I_cnt									 <= '0';
		ct_U										 <= "0000";
		ct_A										 <= "0000";
		ct_User_addr_o							 <= "UUUU";
		ct_I_Pass_rst							 <= '0';
		ct_I_Pass_ld							 <= '0';
		ct_I_rst									 <= '0';
		
		if(ct_CA0_Eq = '0') then
			current_state <= s3;
		elsif(ct_CA0_Eq = '1') then
			current_state <= s0;
		end if;
			
		when s3 => --Ligar
		ct_E										 <= '0';
		ct_Unlkd_o								 <= '0';
		ct_br_Clear								 <= '0';
		ct_br_R_En								 <= '0';
		ct_br_W_En								 <= '0';
		ct_MUX_S									 <= 'U';
		ct_J_cnt									 <= '0';
		ct_J_rst									 <= '1';
		ct_Adm_rst								 <= '0';
		ct_Adm_ld								 <= '0';
		ct_S_Adm_rst							 <= '1';
		ct_S_Adm_ld								 <= '0';
		ct_U_Addr_ld							 <= '0';
		ct_U_Addr_rst							 <= '0';
		ct_A_U_rst								 <= '1';
		ct_A_U_ld								 <= '0';
		ct_Timer_rst							 <= '1';
		ct_I_cnt									 <= '0';
		ct_U										 <= "0000";
		ct_A										 <= "0000";
		ct_User_addr_o							 <= "UUUU";
		ct_I_Pass_rst							 <= '1';
		ct_I_Pass_ld							 <= '0';
		ct_I_rst									 <= '1';
		
		if(ct_Go = '1') then
			current_state <= s4;
		elsif(ct_Go = '0') then
			current_state <= s3;
		end if;
		
		when s4 => -- Escolher forma de entrada
		ct_E										 <= '0';
		ct_Unlkd_o								 <= '0';
		ct_br_Clear								 <= '0';
		ct_br_R_En								 <= '0';
		ct_br_W_En								 <= '0';
		ct_MUX_S									 <= 'U';
		ct_J_cnt									 <= '0';
		ct_J_rst									 <= '0';
		ct_Adm_rst								 <= '0';
		ct_Adm_ld								 <= '0';
		ct_S_Adm_rst							 <= '0';
		ct_S_Adm_ld								 <= '0';
		ct_U_Addr_ld							 <= '0';
		ct_U_Addr_rst							 <= '0';
		ct_A_U_rst								 <= '0';
		ct_A_U_ld								 <= '0';
		ct_Timer_rst							 <= '1';
		ct_I_cnt									 <= '0';
		ct_U										 <= "0000";
		ct_A										 <= "0000";
		ct_User_addr_o							 <= "UUUU";
		ct_I_Pass_rst							 <= '0';
		ct_I_Pass_ld							 <= '0';
		ct_I_rst									 <= '0';
		
		if(ct_A_in = '1' and ct_U_in = '0') then
			current_state <= s5;
		elsif(ct_A_in = '0' and ct_U_in = '1') then
			current_state <= s6;
		else 
			current_state <= s4;
		end if;
		
		when s5 => -- entrada como administrador
		ct_E										 <= '0';
		ct_Unlkd_o								 <= '0';
		ct_br_Clear								 <= '0';
		ct_br_R_En								 <= '0';
		ct_br_W_En								 <= '0';
		ct_MUX_S									 <= 'U';
		ct_J_cnt									 <= '0';
		ct_J_rst									 <= '0';
		ct_Adm_rst								 <= '0';
		ct_Adm_ld								 <= '0';
		ct_S_Adm_rst							 <= '0';
		ct_S_Adm_ld								 <= '0';
		ct_U_Addr_ld							 <= '0';
		ct_U_Addr_rst							 <= '0';
		ct_A_U_rst								 <= '0';
		ct_A_U_ld								 <= '1';
		ct_Timer_rst							 <= '1';
		ct_I_cnt									 <= '0';
		ct_U										 <= "0000";
		ct_A										 <= "1010";
		ct_User_addr_o							 <= "UUUU";
		ct_I_Pass_rst							 <= '0';
		ct_I_Pass_ld							 <= '0';
		ct_I_rst									 <= '0';
		current_state <= s7;
		
		when s6 => -- entrada como usuario
		ct_E										 <= '0';
		ct_Unlkd_o								 <= '0';
		ct_br_Clear								 <= '0';
		ct_br_R_En								 <= '0';
		ct_br_W_En								 <= '0';
		ct_MUX_S									 <= 'U';
		ct_J_cnt									 <= '0';
		ct_J_rst									 <= '0';
		ct_Adm_rst								 <= '0';
		ct_Adm_ld								 <= '0';
		ct_S_Adm_rst							 <= '0';
		ct_S_Adm_ld								 <= '0';
		ct_U_Addr_ld							 <= '0';
		ct_U_Addr_rst							 <= '0';
		ct_A_U_rst								 <= '0';
		ct_A_U_ld								 <= '1';
		ct_Timer_rst							 <= '1';
		ct_I_cnt									 <= '0';
		ct_U										 <= "1111";
		ct_A										 <= "0000";
		ct_User_addr_o							 <= "UUUU";
		ct_I_Pass_rst							 <= '0';
		ct_I_Pass_ld							 <= '0';
		ct_I_rst									 <= '0';
		current_state <=s7;
		
		when s7 => --inserir senha
		ct_E										 <= '0';
		ct_Unlkd_o								 <= '0';
		ct_br_Clear								 <= '0';
		ct_br_R_En								 <= '0';
		ct_br_W_En								 <= '0';
		ct_MUX_S									 <= 'U';
		ct_J_cnt									 <= '0';
		ct_J_rst									 <= '0';
		ct_Adm_rst								 <= '0';
		ct_Adm_ld								 <= '0';
		ct_S_Adm_rst							 <= '0';
		ct_S_Adm_ld								 <= '0';
		ct_U_Addr_ld							 <= '0';
		ct_U_Addr_rst							 <= '0';
		ct_A_U_rst								 <= '0';
		ct_A_U_ld								 <= '0';
		ct_Timer_rst							 <= '1';
		ct_I_cnt									 <= '0';
		ct_U										 <= "0000";
		ct_A										 <= "0000";
		ct_User_addr_o							 <= "UUUU";
		ct_I_Pass_rst							 <= '1';
		ct_I_Pass_ld							 <= '0';
		ct_I_rst									 <= '0';
		
		if(ct_confirmado = '1' and ct_N_Confirmado = '0' and ct_Show = '0') then
			current_state <= s9;
		elsif((ct_Confirmado = ct_N_Confirmado) and ct_Show = '1') then
			current_state <= s8;
		--elsif((ct_cs_A_eq_B = ct_cs_A_eq_B) and ct_Show = '0') then
		--	current_state <= s7;
		else 
			current_state <= s7;
		end if;
		when s8 => -- mostrar senha
		ct_E										 <= '0';
		ct_Unlkd_o								 <= '0';
		ct_br_Clear								 <= '0';
		ct_br_R_En								 <= '0';
		ct_br_W_En								 <= '0';
		ct_MUX_S									 <= 'U';
		ct_J_cnt									 <= '0';
		ct_J_rst									 <= '0';
		ct_Adm_rst								 <= '0';
		ct_Adm_ld								 <= '0';
		ct_S_Adm_rst							 <= '0';
		ct_S_Adm_ld								 <= '0';
		ct_U_Addr_ld							 <= '0';
		ct_U_Addr_rst							 <= '0';
		ct_A_U_rst								 <= '0';
		ct_A_U_ld								 <= '0';
		ct_Timer_rst							 <= '1';
		ct_I_cnt									 <= '0';
		ct_U										 <= "0000";
		ct_A										 <= "0000";
		ct_User_addr_o							 <= "UUUU";
		ct_I_Pass_rst							 <= '0';
		ct_I_Pass_ld							 <= '1';
		ct_I_rst									 <= '0';
		
		if(ct_Show = '1') then
			current_state <= s8;
		elsif(ct_Show = '0') then
			current_state <= s7;
		end if;
		
		when s9 => -- comparar as senhas
		ct_E										 <= '0';
		ct_Unlkd_o								 <= '0';
		ct_br_Clear								 <= '0';
		ct_br_R_En								 <= '1';
		ct_br_W_En								 <= '0';
		ct_MUX_S									 <= '0';
		ct_J_cnt									 <= '0';
		ct_J_rst									 <= '0';
		ct_Adm_rst								 <= '0';
		ct_Adm_ld								 <= '0';
		ct_S_Adm_rst							 <= '0';
		ct_S_Adm_ld								 <= '0';
		ct_U_Addr_ld							 <= '0';
		ct_U_Addr_rst							 <= '0';
		ct_A_U_rst								 <= '0';
		ct_A_U_ld								 <= '0';
		ct_Timer_rst							 <= '1';
		ct_I_cnt									 <= '0';
		ct_U										 <= "0000";
		ct_A										 <= "0000";
		ct_User_addr_o							 <= "UUUU";
		ct_I_Pass_rst							 <= '1';
		ct_I_Pass_ld							 <= '0';
		ct_I_rst									 <= '0';
		
		if(ct_U_in = '1' and ct_J_LT_3 = '1' and ct_A_in = '0') then
			if(ct_cs_A_eq_B = '1' and ct_cs_A_eq_C = '0') then
				current_state <= s10;
			else 
				ct_J_cnt									 <= '1';
				current_state <= s9;
			end if;
		elsif(ct_U_in = '1' and ct_J_LT_3 = '0') then
				current_state <= s19;
		elsif(ct_A_in = '1') then
			if(ct_I_Pass_eq_Adm_Pass = '1') then
				current_state <= s11;
			else 
				current_state <= s19;
			end if;
		else
			current_state <= s9;
		end if;
--		if(ct_cs_A_eq_B = '1' and ct_cs_A_eq_C = '0' and ct_I_Pass_eq_Adm_Pass = '0') then
--			current_state <= s10;
--		elsif(ct_cs_A_eq_B = '0' and ct_cs_A_eq_C = '0' and ct_I_Pass_eq_Adm_Pass = '1') then
--			current_state <= s11;
--		elsif((ct_cs_A_eq_B = ct_cs_A_eq_B) and ct_Show = '1') then
--			current_state <= s8;
--		else 
--			current_state <= s9;
--		end if;
		when s10 => -- desbloquear a porta
		ct_E										 <= '0';
		ct_Unlkd_o								 <= '1';
		ct_br_Clear								 <= '0';
		ct_br_R_En								 <= '0';
		ct_br_W_En								 <= '0';
		ct_MUX_S									 <= 'U';
		ct_J_cnt									 <= '0';
		ct_J_rst									 <= '0';
		ct_Adm_rst								 <= '0';
		ct_Adm_ld								 <= '0';
		ct_S_Adm_rst							 <= '0';
		ct_S_Adm_ld								 <= '0';
		ct_U_Addr_ld							 <= '0';
		ct_U_Addr_rst							 <= '0';
		ct_A_U_rst								 <= '0';
		ct_A_U_ld								 <= '0';
		ct_Timer_rst							 <= '1';
		ct_I_cnt									 <= '0';
		ct_U										 <= "0000";
		ct_A										 <= "0000";
		ct_User_addr_o							 <= "UUUU";
		ct_I_Pass_rst							 <= '0';
		ct_I_Pass_ld							 <= '0';
		ct_I_rst									 <= '0';
	
		current_state <= s3;
		
		when s11 => -- redefinir senhas
		ct_E										 <= '0';
		ct_Unlkd_o								 <= '0';
		ct_br_Clear								 <= '0';
		ct_br_R_En								 <= '0';
		ct_br_W_En								 <= '0';
		ct_MUX_S									 <= 'U';
		ct_J_cnt									 <= '0';
		ct_J_rst									 <= '0';
		ct_Adm_rst								 <= '0';
		ct_Adm_ld								 <= '0';
		ct_S_Adm_rst							 <= '0';
		ct_S_Adm_ld								 <= '0';
		ct_U_Addr_ld							 <= '0';
		ct_U_Addr_rst							 <= '0';
		ct_A_U_rst								 <= '0';
		ct_A_U_ld								 <= '0';
		ct_Timer_rst							 <= '1';
		ct_I_cnt									 <= '0';
		ct_U										 <= "0000";
		ct_A										 <= "0000";
		ct_User_addr_o							 <= "UUUU";
		ct_I_Pass_rst							 <= '0';
		ct_I_Pass_ld							 <= '0';
		ct_I_rst									 <= '0';
		
		
		if(ct_Unlkd = '1' and ct_Clear  = '0') then
			current_state <= s10;
		elsif(ct_Clear = '1' and ct_Unlkd = '0') then
			current_state <= s21;
		elsif(ct_Clear = '1' and ct_Unlkd = '1') then
			current_state <= s11;
		elsif(ct_Clear = '0' and ct_Unlkd = '0') then
			if(ct_Select0 = '1' and ct_Select1 = '0' and ct_Select2 = '0' and ct_Select3 = '0') then
				current_state <= s12;
			elsif(ct_Select0 = '0' and ct_Select1 = '1' and ct_Select2 = '0' and ct_Select3 = '0') then
				current_state <= s13;
			elsif(ct_Select0 = '0' and ct_Select1 = '0' and ct_Select2 = '1' and ct_Select3 = '0') then
				current_state <= s14;
			elsif(ct_Select0 = '0' and ct_Select1 = '0' and ct_Select2 = '0' and ct_Select3 = '1') then
				current_state <= s15;
			else
				current_state <= s11;
			end if;
		end if;	
		when s12 => -- usuario 1
		ct_E										 <= '0';
		ct_Unlkd_o								 <= '0';
		ct_br_Clear								 <= '0';
		ct_br_R_En								 <= '0';
		ct_br_W_En								 <= '0';
		ct_MUX_S									 <= 'U';
		ct_J_cnt									 <= '0';
		ct_J_rst									 <= '0';
		ct_Adm_rst								 <= '0';
		ct_Adm_ld								 <= '0';
		ct_S_Adm_rst							 <= '0';
		ct_S_Adm_ld								 <= '0';
		ct_U_Addr_ld							 <= '1';
		ct_U_Addr_rst							 <= '0';
		ct_A_U_rst								 <= '0';
		ct_A_U_ld								 <= '0';
		ct_Timer_rst							 <= '1';
		ct_I_cnt									 <= '0';
		ct_U										 <= "0000";
		ct_A										 <= "0000";
		ct_User_addr_o							 <= "0000";
		ct_I_Pass_rst							 <= '0';
		ct_I_Pass_ld							 <= '0';
		ct_I_rst									 <= '0';
		
		if(ct_Enter = '1') then
			current_state <= s16;
		elsif(ct_Enter = '0') then
			current_state <= s12;
		end if;
		when s13 => --usuario 2
		ct_E										 <= '0';
		ct_Unlkd_o								 <= '0';
		ct_br_Clear								 <= '0';
		ct_br_R_En								 <= '0';
		ct_br_W_En								 <= '0';
		ct_MUX_S									 <= 'U';
		ct_J_cnt									 <= '0';
		ct_J_rst									 <= '0';
		ct_Adm_rst								 <= '0';
		ct_Adm_ld								 <= '0';
		ct_S_Adm_rst							 <= '0';
		ct_S_Adm_ld								 <= '0';
		ct_U_Addr_ld							 <= '1';
		ct_U_Addr_rst							 <= '0';
		ct_A_U_rst								 <= '0';
		ct_A_U_ld								 <= '0';
		ct_Timer_rst							 <= '1';
		ct_I_cnt									 <= '0';
		ct_U										 <= "0000";
		ct_A										 <= "0000";
		ct_User_addr_o							 <= "0001";
		ct_I_Pass_rst							 <= '0';
		ct_I_Pass_ld							 <= '0';
		ct_I_rst									 <= '0';
		
		if(ct_Enter = '1') then
			current_state <= s16;
		elsif(ct_Enter = '0') then
			current_state <= s13;
		end if;
			
		when s14 => --usuario 3
		ct_E										 <= '0';
		ct_Unlkd_o								 <= '0';
		ct_br_Clear								 <= '0';
		ct_br_R_En								 <= '0';
		ct_br_W_En								 <= '0';
		ct_MUX_S									 <= 'U';
		ct_J_cnt									 <= '0';
		ct_J_rst									 <= '0';
		ct_Adm_rst								 <= '0';
		ct_Adm_ld								 <= '0';
		ct_S_Adm_rst							 <= '0';
		ct_S_Adm_ld								 <= '0';
		ct_U_Addr_ld							 <= '1';
		ct_U_Addr_rst							 <= '0';
		ct_A_U_rst								 <= '0';
		ct_A_U_ld								 <= '0';
		ct_Timer_rst							 <= '1';
		ct_I_cnt									 <= '0';
		ct_U										 <= "0000";
		ct_A										 <= "0000";
		ct_User_addr_o							 <= "0010";
		ct_I_Pass_rst							 <= '0';
		ct_I_Pass_ld							 <= '0';
		ct_I_rst									 <= '0';
		
		if(ct_Enter = '1') then
			current_state <= s16;
		elsif(ct_Enter = '0') then
			current_state <= s14;
		end if;
			
		when s15 => --usuario 4
		ct_E										 <= '0';
		ct_Unlkd_o								 <= '0';
		ct_br_Clear								 <= '0';
		ct_br_R_En								 <= '0';
		ct_br_W_En								 <= '0';
		ct_MUX_S									 <= 'U';
		ct_J_cnt									 <= '0';
		ct_J_rst									 <= '0';
		ct_Adm_rst								 <= '0';
		ct_Adm_ld								 <= '1';
		ct_S_Adm_rst							 <= '0';
		ct_S_Adm_ld								 <= '0';
		ct_U_Addr_ld							 <= '0';
		ct_U_Addr_rst							 <= '0';
		ct_A_U_rst								 <= '0';
		ct_A_U_ld								 <= '0';
		ct_Timer_rst							 <= '1';
		ct_I_cnt									 <= '0';
		ct_U										 <= "0000";
		ct_A										 <= "0000";
		ct_User_addr_o							 <= "0011";
		ct_I_Pass_rst							 <= '0';
		ct_I_Pass_ld							 <= '0';
		ct_I_rst									 <= '0';
		
		if(ct_Enter = '1') then
			current_state <= s16;
		elsif(ct_Enter = '0') then
			current_state <= s15;
		end if;
			
		when s16 => -- confirmar a senha
		ct_E										 <= '0';
		ct_Unlkd_o								 <= '0';
		ct_br_Clear								 <= '0';
		ct_br_R_En								 <= '0';
		ct_br_W_En								 <= '0';
		ct_MUX_S									 <= 'U';
		ct_J_cnt									 <= '0';
		ct_J_rst									 <= '0';
		ct_Adm_rst								 <= '0';
		ct_Adm_ld								 <= '0';
		ct_S_Adm_rst							 <= '0';
		ct_S_Adm_ld								 <= '0';
		ct_U_Addr_ld							 <= '0';
		ct_U_Addr_rst							 <= '0';
		ct_A_U_rst								 <= '0';
		ct_A_U_ld								 <= '0';
		ct_Timer_rst							 <= '1';
		ct_I_cnt									 <= '0';
		ct_U										 <= "0000";
		ct_A										 <= "0000";
		ct_User_addr_o							 <= "UUUU";
		ct_I_Pass_rst							 <= '0';
		ct_I_Pass_ld							 <= '1';
		ct_I_rst									 <= '0';
		
		if(ct_Confirmado = ct_N_Confirmado) then
			current_state <= s16;
		elsif(ct_Confirmado = '0' and ct_N_Confirmado = '1') then
				current_state <= s11;
		elsif(ct_Confirmado = '1' and ct_N_Confirmado = '0') then
			current_state <= s17;
		end if;
		when s17 => -- Comparar senha nova
		ct_E										 <= '0';
		ct_Unlkd_o								 <= '0';
		ct_br_Clear								 <= '0';
		ct_br_R_En								 <= '1';
		ct_br_W_En								 <= '0';
		ct_MUX_S									 <= '1';
		ct_J_cnt									 <= '0';
		ct_J_rst									 <= '0';
		ct_Adm_rst								 <= '0';
		ct_Adm_ld								 <= '0';
		ct_S_Adm_rst							 <= '0';
		ct_S_Adm_ld								 <= '0';
		ct_U_Addr_ld							 <= '0';
		ct_U_Addr_rst							 <= '0';
		ct_A_U_rst								 <= '0';
		ct_A_U_ld								 <= '0';
		ct_Timer_rst							 <= '1';
		ct_I_cnt									 <= '0';
		ct_U										 <= "0000";
		ct_A										 <= "0000";
		ct_User_addr_o							 <= "UUUU";
		ct_I_Pass_rst							 <= '0';
		ct_I_Pass_ld							 <= '0';
		ct_I_rst									 <= '0';
		
		if(ct_cs_A_eq_B = '0' and ct_cs_A_eq_C = '0' and ct_I_Pass_eq_Adm_Pass = '0') then
			current_state <= s18;
		else 
			current_state <= s11;
		end if;
		when s18 => --trocar senha
		ct_E										 <= '0';
		ct_Unlkd_o								 <= '0';
		ct_br_Clear								 <= '0';
		ct_br_R_En								 <= '0';
		ct_br_W_En								 <= '1';
		ct_MUX_S									 <= 'U';
		ct_J_cnt									 <= '0';
		ct_J_rst									 <= '0';
		ct_Adm_rst								 <= '0';
		ct_Adm_ld								 <= '0';
		ct_S_Adm_rst							 <= '0';
		ct_S_Adm_ld								 <= '0';
		ct_U_Addr_ld							 <= '0';
		ct_U_Addr_rst							 <= '0';
		ct_A_U_rst								 <= '0';
		ct_A_U_ld								 <= '0';
		ct_Timer_rst							 <= '1';
		ct_I_cnt									 <= '0';
		ct_U										 <= "0000";
		ct_A										 <= "0000";
		ct_User_addr_o							 <= "UUUU";
		ct_I_Pass_rst							 <= '1';
		ct_I_Pass_ld							 <= '0';
		ct_I_rst									 <= '0';
		
		current_state <= s3;
		
		when s19 => -- contas as senhas incorretas
		ct_E										 <= '0';
		ct_Unlkd_o								 <= '0';
		ct_br_Clear								 <= '0';
		ct_br_R_En								 <= '0';
		ct_br_W_En								 <= '0';
		ct_MUX_S									 <= 'U';
		ct_J_cnt									 <= '0';
		ct_J_rst									 <= '0';
		ct_Adm_rst								 <= '0';
		ct_Adm_ld								 <= '0';
		ct_S_Adm_rst							 <= '0';
		ct_S_Adm_ld								 <= '0';
		ct_U_Addr_ld							 <= '0';
		ct_U_Addr_rst							 <= '0';
		ct_A_U_rst								 <= '0';
		ct_A_U_ld								 <= '0';
		ct_Timer_rst							 <= '1';
		ct_I_cnt									 <= '1';
		ct_U										 <= "0000";
		ct_A										 <= "0000";
		ct_User_addr_o							 <= "UUUU";
		ct_I_Pass_rst							 <= '0';
		ct_I_Pass_ld							 <= '0';
		ct_I_rst									 <= '0';
		
		if(conv_integer(ct_Cout_I) <= 2) then
			current_state <= s4;
		elsif(not (conv_integer(ct_Cout_I) <= 2)) then
			current_state <= s20;
		end if;
		
		when s20 =>
		ct_E										 <= '1';
		ct_Unlkd_o								 <= '0';
		ct_br_Clear								 <= '0';
		ct_br_R_En								 <= '0';
		ct_br_W_En								 <= '0';
		ct_MUX_S									 <= 'U';
		ct_J_cnt									 <= '0';
		ct_J_rst									 <= '0';
		ct_Adm_rst								 <= '0';
		ct_Adm_ld								 <= '0';
		ct_S_Adm_rst							 <= '0';
		ct_S_Adm_ld								 <= '0';
		ct_U_Addr_ld							 <= '0';
		ct_U_Addr_rst							 <= '0';
		ct_A_U_rst								 <= '0';
		ct_A_U_ld								 <= '0';
		ct_Timer_rst							 <= '0';
		ct_I_cnt									 <= '0';
		ct_U										 <= "0000";
		ct_A										 <= "0000";
		ct_User_addr_o							 <= "UUUU";
		ct_I_Pass_rst							 <= '0';
		ct_I_Pass_ld							 <= '0';
		ct_I_rst									 <= '0';
		
		if(ct_Timer_10 = '1') then
			current_state <= s3;
		elsif(ct_Timer_10 = '0') then
			current_state <= s20;
		end if;
		
		when s21 => -- resetar senhas
		ct_E										 <= '0';
		ct_Unlkd_o								 <= '0';
		ct_br_Clear								 <= '1';
		ct_br_R_En								 <= '0';
		ct_br_W_En								 <= '0';
		ct_MUX_S									 <= 'U';
		ct_J_cnt									 <= '0';
		ct_J_rst									 <= '0';
		ct_Adm_rst								 <= '0';
		ct_Adm_ld								 <= '0';
		ct_S_Adm_rst							 <= '0';
		ct_S_Adm_ld								 <= '0';
		ct_U_Addr_ld							 <= '0';
		ct_U_Addr_rst							 <= '0';
		ct_A_U_rst								 <= '0';
		ct_A_U_ld								 <= '0';
		ct_Timer_rst							 <= '1';
		ct_I_cnt									 <= '0';
		ct_U										 <= "0000";
		ct_A										 <= "0000";
		ct_User_addr_o							 <= "UUUU";
		ct_I_Pass_rst							 <= '0';
		ct_I_Pass_ld							 <= '0';
		ct_I_rst									 <= '0';
		
		current_state <= s9;
		
		when others => current_state <= s0;
		
	 end case;
	 end if;
	 end process;
end comportamento;