-- Team Number (T-18)
-- Jared Barr   +   Armin Rejaie
-- jsb6393@psu.edu   +   amr8737@psu.edu
-- AND_Operation4bit.vhd
-- Version 1.0 , 10/29/2025


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity AND_Operation4bit is
port (

    A: in std_logic_vector (3 downto 0);
    B: in std_logic_vector (3 downto 0);
    F: out std_logic_vector (3 downto 0)
    
 );
end AND_Operation4bit;


architecture rtl of AND_Operation4bit is

begin

    F <= A AND B;

end rtl;
