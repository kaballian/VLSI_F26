library ieee;
USE ieee.std_logic_1164.all;

entity FULL_ADDER is
    port (
        A, B, Cin : IN std_logic;
        Sum, carry : out std_logic
    );
    END FULL_ADDER;
architecture structural of FULL_ADDER is
    -- internal signaling
    signal xor1_out : STD_LOGIC;
    signal and1_out : STD_LOGIC;
    signal and2_out : STD_LOGIC;

begin
    -- left side must always be a port of the instantiated entity
    -- A =>  must exist in 
    XOR_U1: entity work.XOR_2 
    port map(
        A => A,
        B => A,
        Y => xor1_out
    );

    XOR_U2: entity work.XOR_2 port map(
        A => xor1_out ,
        B => Cin,
        Y => Sum
    );


    AND_U1: entity work.AND_2 port map(
        A => Cin,
        B => xor1_out,
        Y = and1_out
    );

    AND_U2: entity work.AND_2 port map();

    OR_U1: entity work.OR_2 port map();


end structural;