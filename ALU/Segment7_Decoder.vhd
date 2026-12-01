-- Team Number (T-18)
-- Jared Barr   +   Armin Rejaie
-- jsb6393@psu.edu   +   amr8737@psu.edu
-- Segment7_Decoder.vhd
-- Version 3.0 , 10/15/2025

-- This file implements a design of a 7-Segment decoder 
library IEEE;
use IEEE.std_logic_1164.all;

entity Segment7_Decoder is
port(
-- Value is the 4-bits binary number we are passing to the decoder
  Value: in std_logic_vector(3 downto 0);
  
  
  seg: out std_logic_vector(6 downto 0) ;
  
  	-- an is the Anodes common signals between all four modules found on the board (GFEDCBA)

  an: out std_logic_vector(3 downto 0) ;
  
  	-- dp  is the decimal point signal

  dp: out std_logic );
end Segment7_Decoder;

architecture rtl of Segment7_Decoder is
begin
  -- out put 0
      seg <= "1000000" when (Value = "0000")
      -- out put 1
	else "1111001" when (Value = "0001")
	  -- out put 2
	else "0100100" when (Value = "0010")
	  -- out put 3
	else "0110000" when (Value = "0011")
	  -- out put 4
	else "0011001" when (Value = "0100")
	  -- out put 5
	else "0010010" when (Value = "0101")
	  -- out put 6
	else "0000010" when (Value = "0110")
	  -- out put 7
	else "1111000" when (Value = "0111")
	  -- out put 8
	else "0000000" when (Value = "1000")
	  -- out put 9
	else "0011000" when (Value = "1001")
	  -- out put A
	else "0001000" when (Value = "1010")
	  -- out put b
	else "0000011" when (Value = "1011")
	  -- out put C
	else "1000110" when (Value = "1100")
	  -- out put d
	else "0100001" when (Value = "1101")
	  -- out put E
	else "0000110" when (Value = "1110")
	  -- out put F
	else "0001110" when (Value = "1111");
-- anode should always be driven high to be on
   an <= "1110";     
-- decimal point always driven high to be off
   dp <= '1';        
  
end rtl;



