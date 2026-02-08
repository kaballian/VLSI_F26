library ieee;
USE ieee.std_logic_1164.ALL;

entity AND_2 is  -- 2 gate AND 
    port (A, B : in std_logic;
    Y : out std_logic);
    end AND_2;


architecture dataflow of AND_2 is
    begin 
    Y <= A and B;
    end dataflow;

    