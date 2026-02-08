library ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;


entity four_bit_adder is
  port (
    Cin : IN std_logic;
    A : IN Std_logic_vector(3 downto 0);
    B : IN Std_logic_vector(3 downto 0)
  ) ;
end four_bit_adder;


Cin : IN std_logic;
A : IN Std_logic_vector(3 downto 0);
B : IN Std_logic_vector(3 downto 0) four_bit_adder