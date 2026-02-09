library ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;


entity four_bit_adder is
  port (
    Cin : IN std_logic;   -- carry in 
    A : IN Std_logic_vector(3 downto 0);
    B : IN Std_logic_vector(3 downto 0);
    Cout : OUT std_logic;
    Sum : OUT Std_logic_vector(3 downto 0)  -- carry out
  ) ;
end four_bit_adder;


architecture structural of four_bit_adder is

signal C : Std_logic_vector(4 downto 0); --internal carry signaling
-- must carry the input signal aswell as signal between each stage and the output
-- thus 5 values are needed 

begin
  C(0) <= Cin;
  Cout <= C(4);

  GEN : for i in 0 to 3 generate
  begin 
    FA_i : entity work.HALF_ADDER
      port map(
        A => A(i),
        B => B(i),
        Cin => Cin(i),
        Sum => Sum(i),
        Cout => C(i+1)
      );
  end generate ; -- GEN
end structural; -- structural


