-- Team Number (T-18)
-- Jared Barr   +   Armin Rejaie
-- jsb6393@psu.edu   +   amr8737@psu.edu
-- SuperFancyALU_WithDisplay.vhd
-- Version 2.0 , 11/12/2025


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity SuperFancyALU_WithDisplay is
port (

    A_IN: in std_logic_vector (3 downto 0);
    B_IN: in std_logic_vector (3 downto 0);
    CIN: in std_logic;
    op_code: in std_logic_vector (2 downto 0);
    
    an: out std_logic_vector (3 downto 0);
    seg: out std_logic_vector (6 downto 0);
    dp: out std_logic
    );

end SuperFancyALU_WithDisplay;
-----------------------------------------------------------------------

architecture behavioral of SuperFancyALU_WithDisplay is

-- Port Declarations --
component CarryAdder_4bit
Port (

    A_in, B_in : in STD_LOGIC_VECTOR (3 downto 0);
    Carryin : in STD_LOGIC;

    S_out : out STD_LOGIC_VECTOR (3 downto 0);
    Carryout : out STD_LOGIC);

end component;
--------------------------------------------------------
component AND_Operation4bit
Port (

    A: in std_logic_vector (3 downto 0);
    B: in std_logic_vector (3 downto 0);
    F: out std_logic_vector (3 downto 0));

end component;
--------------------------------------------------------
component OR_Operation4bit
Port (
    
    A: in std_logic_vector (3 downto 0);
    B: in std_logic_vector (3 downto 0);
    F: out std_logic_vector (3 downto 0));
    
end component;
--------------------------------------------------------
component XOR_Operation4bit
Port (

    A: in std_logic_vector (3 downto 0);
    B: in std_logic_vector (3 downto 0);
    F: out std_logic_vector (3 downto 0));
    
end component;
--------------------------------------------------------

component Comparator_4bits
port (

      A,B: IN std_logic_vector(3 DOWNTO 0);
      gel : OUT STD_LOGIC_vector (2 downto 0));

end component;
--------------------------------------------------------
component IsPrime
port (

      A: in std_logic_vector (3 downto 0);
      F: out std_logic);
      
end component;
--------------------------------------------------------
component IsOdd 
port (

    A: in std_logic_vector (3 downto 0);
    F: out std_logic);
    
end component;
--------------------------------------------------------
component IsEven
port (

    A: in std_logic_vector (3 downto 0);
    F: out std_logic);

end component;
--------------------------------------------------------

component YourDataFlowController
Port (

    addIN: in std_logic_vector (3 downto 0);
    andIN: in std_logic_vector (3 downto 0);
    orIN: in std_logic_vector (3 downto 0);
    xorIN: in std_logic_vector (3 downto 0);
    compareIN: in std_logic_vector (3 downto 0);
    isPrimeIN: in std_logic_vector (3 downto 0);
    isOddIN: in std_logic_vector (3 downto 0);
    isEvenIN: in std_logic_vector (3 downto 0);
    sel: in std_logic_vector (2 downto 0);
    operation: out std_logic_vector (3 downto 0));
    
end component;
--------------------------------------------------------

component Special_deMUX 
 Port ( 
 
    op: in std_logic_vector(3 downto 0);
    sel: in std_logic;
    F0,F1: out std_logic_vector(3 downto 0));
    
 end component;
--------------------------------------------------------

component Segment7_Decoder 
Port (

    Value: in std_logic_vector(3 downto 0);
    SEG: out std_logic_vector(6 downto 0) ;  
    AN: out std_logic_vector(3 downto 0) ;
    DP: out std_logic );
    
end component;


component NEW_segment7_decoder
port (

    new_Value: in std_logic_vector (3 downto 0);
    new_SEG: out std_logic_vector (6 downto 0);
    new_AN: out std_logic_vector (3 downto 0);
    new_DP: out std_logic);
    
end component;

-- Signal Declarations --
signal add_F, and_F, or_F, xor_F, result, prime_F, odd_F, even_F, compare_F, f0, f1: std_logic_vector (3 downto 0);
signal comparator: std_logic_vector (2 downto 0);
signal prime, odd, even, dp_temp, COUT: std_logic;
signal newSel: std_logic;
signal seg_1, seg_2 : std_logic_vector(6 downto 0); 
signal an_1, an_2 : std_logic_vector(3 downto 0); 
signal dp_temp_1, dp_temp_2 : std_logic; 
--------------------------------------------------------

-- Implementation --
begin

Operation01: CarryAdder_4bit port map (A_IN, B_IN, CIN, add_F, COUT);
Operation02: AND_Operation4bit port map (A_IN, B_IN, and_F);
Operation03: OR_Operation4bit port map (A_IN, B_IN, or_F);
Operation04: XOR_Operation4bit port map (A_IN, B_IN, xor_F);
Operation05: Comparator_4bits port map(A_IN, B_IN, comparator);
Operation06: IsPrime port map(B_IN, prime);
Operation07: IsOdd port map(B_IN, odd);
Operation08: IsEven port map(B_IN, even);

compare_F <= '0' & comparator;
prime_F <= "000" & prime;
odd_F <= "000" & odd;
even_F <= "000" & even;


MUX: YourDataFlowController port map (add_F, and_F, or_F, xor_F, compare_F, prime_F, odd_F, even_F, op_code, result); 

-- statement checking if the op_code is for comparator
newSel <= op_code(2) and (not(op_code(1)) and not(op_code(0)));

deMUX: Special_deMUX port map (result, newSel, f0,f1);
 
-- added another special display module and incorporated logic to choose between the two being displayed
Display02: NEW_segment7_decoder port map (f0, seg_2, an_2, dp_temp_2);
Display01: Segment7_Decoder port map (f1, seg_1, an_1, dp_temp_1);

--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~--
-- Choose which decoder drives the display signals using the process
choose: process(newSel)
begin
    if (newSel = '1') then
        -- When newSel is '1', use the second decoder
        seg <= seg_2;
        an <= an_2;
        dp_temp <= dp_temp_2;
    else
        -- When newSel is '0', use the first decoder
        seg <= seg_1;
        an <= an_1;
        dp_temp <= dp_temp_1;
    end if;
end process;
--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~--
dp <= not(COUT) when (op_code = "000")
        else '1';

end behavioral;
