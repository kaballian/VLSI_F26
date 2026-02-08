library ieee;
USE ieee.std_logic_1164.ALL;

entity XOR_2 is
    port(A, B : in std_logic;
    Y : out std_logic);
    end XOR_2;

architecture dataflow of XOR_2 is

    begin
        Y <= A XOR B; 
    end dataflow;