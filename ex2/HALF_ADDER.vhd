library ieee;
USE ieee.std_logic_1164.ALL;


entity HALF_ADDER is
  port (
    A, B : in std_logic;
    Sum : out std_logic;
    carry : out std_logic
  );
end HALF_ADDER;

architecture structural of HALF_ADDER is
begin
    XOR_U: entity work.XOR_2
        port map(
            A => A,
            B => B,
            Y => Sum
        );

    AND_U: entity work.AND_2
        port map(
            A => A,
            B => B,
            Y => carry
        );

end structural; 