-- Team Number (T-18)
-- Jared Barr   +   Armin Rejaie
-- jsb6393@psu.edu   +   amr8737@psu.edu
-- DataFlowController.vhd
-- Version 2.0 , 11/12/2025

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity YourDataFlowController is
port (

    addIN: in std_logic_vector (3 downto 0);
    andIN: in std_logic_vector (3 downto 0);
    orIN: in std_logic_vector (3 downto 0);
    xorIN: in std_logic_vector (3 downto 0);
    compareIN: in std_logic_vector (3 downto 0);
    isPrimeIN: in std_logic_vector (3 downto 0);
    isOddIN: in std_logic_vector (3 downto 0);
    isEvenIN: in std_logic_vector (3 downto 0);
    sel: in std_logic_vector (2 downto 0);
    operation: out std_logic_vector (3 downto 0)
 );
 
end YourDataFlowController;

architecture rtl of YourDataFlowController is

begin

    operation <= addIN when sel = "000" else 
                 andIN when sel = "001" else
                 orIN when sel = "010" else
                 xorIN when sel = "011" else
                 compareIN when sel = "100" else
                 isPrimeIN when sel = "101" else
                 isOddIN when sel = "110" else
                 isEvenIN when sel = "111" else
                 "ZZZZ";

end rtl;
