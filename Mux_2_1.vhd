library ieee;
use ieee.std_logic_1164.all; 

entity Mux_2_1 is
  port (w0, w1 : in std_logic_vector(3 downto 0);
	  s : in std_logic;
     f : out std_logic_vector(3 downto 0)); 
end Mux_2_1;

architecture behaviour of Mux_2_1 is 
begin
  process (w0, w1, s)
  begin
    if s = '0' then
      f <= w0;
    else
      f <= w1;
    end if;
  end process;
end behaviour;