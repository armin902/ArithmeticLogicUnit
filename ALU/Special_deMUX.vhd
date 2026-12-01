-- Team Number (T-18)
-- Jared Barr   +   Armin Rejaie
-- jsb6393@psu.edu   +   amr8737@psu.edu
-- Special_deMUX.vhd
-- Version 1.0 , 11/12/2025

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Special_deMUX is
 Port ( 
    op: in std_logic_vector(3 downto 0);
    sel: in std_logic;
    F0,F1: out std_logic_vector(3 downto 0)
 );
 
end Special_deMUX;

architecture rtl of Special_deMUX is

begin

    F0 <= op when (sel = '1') else "ZZZZ";
    F1 <= op when (sel = '0') else "ZZZZ";

end rtl;
