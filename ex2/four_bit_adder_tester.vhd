LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY four_bit_adder_tester IS
    PORT (
        -- Input ports
        --SW	: in  STD_LOGIC_VECTOR(9 downto 0);
        GPIO_0 : IN Std_logic_vector(8 DOWNTO 0);

        -- Output ports
        --LEDR	: out STD_LOGIC_VECTOR(9 downto 0)
        GPIO_1 : OUT Std_logic_vector(4 DOWNTO 0)

    );
END four_bit_adder_tester;
ARCHITECTURE four_bit_adder_tester_impl OF four_bit_adder_tester IS

    -- Declarations (optional)

BEGIN

    --uut: entity work.four_bit_adder(signed_impl_w_carry) port map (
    --	cin => SW(0),
    --	a => SW(4 downto 1),
    --	b => SW(8 downto 5),
    --	result => LEDR(3 downto 0),
    --	cout => LEDR(4)
    --);

    uut : ENTITY work.four_bit_adder(signed_impl_w_carry) PORT MAP (
        cin    => GPIO_0(0),
        a      => GPIO_0(4 DOWNTO 1),
        b      => GPIO_0(8 DOWNTO 5),
        result => GPIO_1(3 DOWNTO 0),
        cout   => GPIO_1(4)
        );
END four_bit_adder_tester_impl;