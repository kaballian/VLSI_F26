LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

entity FBA_TEST is 
    port(
        -- SW INPUT PORTS
        GPIO_0 : in Std_logic_vector(8 downto 0);
        -- LED OUTPUT PORTS
        GPIO_1 : in Std_logic_vector(4 downto 0)
    );
end FBA_TEST;

architecture structural of FBA_TEST is
begin

    UUT : entity work.four_bit_adder port map(
        Cin     => GPIO_0(0),
        A       => GPIO_0(4 downto 1),
        B       => GPIO_0(8 downto 5),
        SUM     => GPIO_1(3 downto 0),
        Cout    => GPIO_1(4)
    );
end structural;