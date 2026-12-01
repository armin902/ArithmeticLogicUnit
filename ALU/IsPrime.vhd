-- Team Number (T-18)
-- Jared Barr   +   Armin Rejaie
-- jsb6393@psu.edu   +   amr8737@psu.edu
-- IsPrime.vhd
-- Version 1.0 , 11/12/2025

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity IsPrime is
 Port ( 
 
    A: in std_logic_vector (3 downto 0);
    F: out std_logic
 
 );
end IsPrime;

architecture rtl of IsPrime is

begin

    F <= (not(A(2))and A(1) and A(0)) or (not(A(3)) and not(A(2)) and A(1)) or (not(A(3)) and A(2) and A(0)) or (A(2) and not(A(1)) and A(0));

end rtl;
