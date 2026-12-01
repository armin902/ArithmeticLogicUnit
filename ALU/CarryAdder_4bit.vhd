-- Team Number (T-18)
-- Jared Barr   +   Armin Rejaie
-- jsb6393@psu.edu   +   amr8737@psu.edu
-- RippleCarryAdder_4bit.vhd
-- Version 2.0 , 11/19/2025

-- This file implements a design of 4-bits Ripple Carry Adder
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
 
entity CarryAdder_4bit is
Port (

A_in, B_in : in STD_LOGIC_VECTOR (3 downto 0);
Carryin : in STD_LOGIC;

S_out : out STD_LOGIC_VECTOR (3 downto 0);
Carryout : out STD_LOGIC);
end CarryAdder_4bit;

---------------------------------------------------------------------------------
architecture rtl of CarryAdder_4bit is
--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~--
component FullAdder_1bit
Port ( 
  A, B, Cin: in std_logic;
  
  SUM, Cout: out std_logic 
  );
end component;
--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~--

signal c1, c2, c3: STD_LOGIC;

begin
 
    FA0: FullAdder_1bit port map(Carryin, A_in(0), B_in(0),  S_out(0), c1);
    FA1: FullAdder_1bit port map(c1,  A_in(1),  B_in(1),   S_out(1),   c2 );
    FA2: FullAdder_1bit port map(c2,  A_in(2),  B_in(2),   S_out(2),   c3 );
    FA3: FullAdder_1bit port map(c3,  A_in(3), B_in(3),   S_out(3),   Carryout );

end rtl;
---------------------------------------------------------------------------------

