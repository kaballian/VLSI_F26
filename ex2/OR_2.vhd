library ieee;
USE ieee.std_logic_1164.ALL;


entity OR_2 is
  port (A, B : in std_logic;
  Y : OUT std_logic
  );
end OR_2;

architecture dataflow of OR_2 is
begin
    Y <= A OR B;
end dataflow ; 