-- Team Number (T-18)
-- Jared Barr   +   Armin Rejaie
-- jsb6393@psu.edu   +   amr8737@psu.edu
-- IsOdd.vhd
-- Version 1.0, 11/12/2025

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity IsOdd is
Port (
    A: in std_logic_vector (3 downto 0);
    F: out std_logic
 );
end IsOdd;

architecture rtl of IsOdd is

begin

    F <= A(0);

end rtl;
