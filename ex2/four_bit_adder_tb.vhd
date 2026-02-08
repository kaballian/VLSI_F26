LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY four_bit_adder_tb IS -- four_bit_adder_tb entity has no ports
END four_bit_adder_tb;

ARCHITECTURE testbench OF four_bit_adder_tb IS

    -- Stimulus signals - to connect four_bit_adder_tb to UUT input ports
    SIGNAL a_tb, b_tb : STD_LOGIC_VECTOR(3 DOWNTO 0);
    SIGNAL cin_tb : STD_LOGIC;

    -- Observed signals - to connect four_bit_adder_tb to UUT output ports
    SIGNAL sum_tb_u, sum_tb_s : STD_LOGIC_VECTOR(3 DOWNTO 0);
    SIGNAL cout_tb_u, cout_tb_s : STD_LOGIC;

BEGIN

    -- Unit Under Test port map
    UUT_u : ENTITY work.four_bit_adder(unsigned_impl_w_carry) PORT MAP
        (a => a_tb, b => b_tb, cin => cin_tb, result => sum_tb_u,cout =>cout_tb_u);

    -- Unit Under Test port map
    UUT_s : ENTITY work.four_bit_adder(signed_impl_w_carry) PORT
        MAP
        (a => a_tb, b => b_tb, cin => cin_tb, result => sum_tb_s,cout =>cout_tb_s);

    -- Define a process to apply input stimulus 
    tb : PROCESS
        CONSTANT period : TIME := 20 ns;

    BEGIN -- Apply  input combinations

        cin_tb <= '0'; --apply input combination
        b_tb <= "0100";
        a_tb <= "0100";
        WAIT FOR period;

        cin_tb <= '0'; --apply input combination
        b_tb <= "0111";
        a_tb <= "1000";
        WAIT FOR period;

        cin_tb <= '0'; --apply input combination 
        b_tb <= "0001";
        a_tb <= "1111";
        WAIT FOR period;

        WAIT; -- indefinitely suspend process

    END PROCESS;

END testbench;