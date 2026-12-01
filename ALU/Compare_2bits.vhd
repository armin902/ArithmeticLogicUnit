-- Team Number (T-18)
-- Jared Barr   +   Armin Rejaie
-- jsb6393@psu.edu   +   amr8737@psu.edu
-- Compare_2bits.vhd
-- Version 1.0 , 11/12/2025

LIBRARY ieee ;
USE ieee.std_logic_1164.all ;
USE ieee.std_logic_arith.all ;

ENTITY Comparator_2bits IS
PORT ( num1,  num2: IN std_logic_vector(1 DOWNTO 0) ;
       
       output: OUT STD_LOGIC_vector (2 downto 0) 
      ) ;
END Comparator_2bits;


ARCHITECTURE rtl OF Comparator_2bits is

begin

    output <= "001" when (num1 < num2) else
              "010" when (num1 = num2) else
              "100" when (num1 > num2) else
              "ZZZ";

end rtl;