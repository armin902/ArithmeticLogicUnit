-- Team Number (T-18)
-- Jared Barr   +   Armin Rejaie
-- jsb6393@psu.edu   +   amr8737@psu.edu
-- NEW_segment-7_decoder.vhd
-- Version 1.0 , 11/12/2025

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity NEW_segment7_decoder is
Port ( 
    
    new_Value: in std_logic_vector (3 downto 0);
    new_SEG: out std_logic_vector (6 downto 0);
    new_AN: out std_logic_vector (3 downto 0);
    new_DP: out std_logic);

end NEW_segment7_decoder;

architecture rtl of NEW_segment7_decoder is

begin

new_SEG <= "0000010" when (new_Value = "0100") else
      "0000110" when (new_Value = "0010") else
      "1000111" when (new_Value = "0001") else
      "1111111";
      
new_AN <= "1110";
new_DP <= '1';


end rtl;
