-- Team Number (T-ZERO)
-- Jared Barr   +   Armin Rejaie
-- jsb6393@psu.edu   +   amr8737@psu.edu
-- Compare_4bits.vhd
-- Version 1.0 , 11/12/2025

-- This file implements a design of 4-bits Comparator_4bits_UsingBuiltInOperators
LIBRARY ieee ;
USE ieee.std_logic_1164.all ;
USE ieee.std_logic_arith.all ;

ENTITY Comparator_4bits IS
PORT ( A,  B: IN std_logic_vector(3 DOWNTO 0) ;
       
      gel : OUT STD_LOGIC_vector (2 downto 0)
      ) ;
END Comparator_4bits;


ARCHITECTURE rtl OF Comparator_4bits IS

component Comparator_2bits is
PORT ( num1,  num2: IN std_logic_vector(1 DOWNTO 0) ;
       
       output : OUT STD_LOGIC_vector (2 downto 0)
      ) ;
END component;

signal r1, r2: std_logic_vector (2 downto 0);
signal a1, b1, a2, b2: std_logic_vector (1 downto 0);

begin
    a1 <= A(1) & A(0);
    b1 <= B(1) & B(0);
    a2 <= A(3) & A(2);
    b2 <= B(3) & B(2);

    comp1: Comparator_2bits port map(a1, b1, r1);
    
    comp2: Comparator_2bits port map(a2, b2, r2);

    gel <= "001" when ((r2 = "001") or ((r2 = "010") and (r1 = "001"))) else
           "010" when ((r2 = "010") and (r1 = "010")) else
           "100" when ((r2 = "100") or ((r1 = "100") and (r2 = "010"))) else
           "ZZZ";   
end rtl;
