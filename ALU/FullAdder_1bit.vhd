-- Team Number (T-18)
-- Jared Barr   +   Armin Rejaie
-- jsb6393@psu.edu   +   amr8737@psu.edu
-- FullAdder_1bit.vhd
-- Version 3.0 , 11/19/2025

-- This file implements a design of 1-bit Full-Adder Unit
library IEEE;
use IEEE.std_logic_1164.all;

entity FullAdder_1bit is
port(
  
  A, B, Cin: in std_logic;
  
  SUM, Cout: out std_logic
  );
  
  
end FullAdder_1bit;

architecture rtl of FullAdder_1bit is
begin		
	
	SUM <= A XOR B XOR Cin ;
	
	Cout <= (A AND B) OR (Cin AND A) OR (Cin AND B) ; 
	
end rtl;

