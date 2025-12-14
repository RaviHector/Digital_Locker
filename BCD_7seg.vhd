--LIBRARY IEEE;
--use ieee.std_logic_1164.all;
--
--Entity Bcd_7seg is
--port (
--Cin_BCD: in std_logic_vector (3 downto 0);
--Cout_BCD: out std_logic_vector (6 downto 0)
--);
--end Bcd_7seg;
--
--architecture with_select_bcd7seg of Bcd_7seg is
--begin
--with Cin_BCD select
--Cout_BCD <= "1000000" when "0000", --0
--"1111001" when "0001", --1
--"0100100" when "0010", --2
--"0110000" when "0011", --3
--"0011001" when "0100", --4
--"0010010" when "0101", --5
--"0000010" when "0110", --6
--"1111000" when "0111", --7
--"0000000" when "1000", --8
--"0010000" when "1001", --9
--"0001000" when "1010", --A
--"0000011" when "1011", --b
--"1000110" when "1100", --C
--"0100001" when "1101", --d
--"0000110" when "1110", --E
--"0000001" when "1111", --U
--"0000000" when others;
--
--end with_select_bcd7seg;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity Bcd_7seg is
port (
      clk : in std_logic;
        Cin_BCD : in std_logic_vector(3 downto 0);  --BCD input
        Cout_BCD : out std_logic_vector(6 downto 0)  -- 7 bit decoded output.
    );
end Bcd_7seg;
--'a' corresponds to MSB of segment7 and g corresponds to LSB of segment7.
architecture Behavioral of Bcd_7seg is

begin
process (clk,Cin_BCD)
BEGIN
if (clk'event and clk='1') then
case  Cin_BCD is
when "0000"=> Cout_BCD <="0000001";  -- '0'
when "0001"=> Cout_BCD <="1001111";  -- '1'
when "0010"=> Cout_BCD <="0010010";  -- '2'
when "0011"=> Cout_BCD <="0000110";  -- '3'
when "0100"=> Cout_BCD <="1001100";  -- '4'
when "0101"=> Cout_BCD <="0100100";  -- '5'
when "0110"=> Cout_BCD <="0100000";  -- '6'
when "0111"=> Cout_BCD <="0001111";  -- '7'
when "1000"=> Cout_BCD <="0000000";  -- '8'
when "1001"=> Cout_BCD <="0000100";  -- '9'
when "1010" => Cout_BCD <= "0000010"; -- a
when "1011" => Cout_BCD <= "1100000"; -- b
when "1100" => Cout_BCD <= "0110001"; -- C
when "1101" => Cout_BCD <= "1000010"; -- d
when "1110" => Cout_BCD <= "0110000"; -- E
--when "1111" => Cout_BCD <= "0111000"; -- F
when "1111" => Cout_BCD <= "1000001"; -- U, valerá 15 em hexadecimal
when others=> Cout_BCD <="1111111";-- U
end case;
end if;

end process;

end Behavioral;
