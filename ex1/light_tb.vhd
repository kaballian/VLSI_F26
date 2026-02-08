LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY light_tb IS -- light_tb entity has no ports
END light_tb;

ARCHITECTURE any_name OF light_tb IS

    -- Stimulus signals - to connect light_tb to UUT input ports
    SIGNAL x1_tb, x2_tb : STD_LOGIC;

    -- Observed signals - to connect light_tb to UUT output ports
    SIGNAL f_tb : STD_LOGIC;

BEGIN

    -- Unit Under Test port map
    UUT : ENTITY work.light PORT MAP
        (x1 => x1_tb, x2 => x2_tb,
        f => f_tb);

    -- Signal assignment statements generating stimulus values
    x1_tb <= '0', '1' AFTER 40 ns, '0' AFTER 80 ns;
    x2_tb <= '0', '1' AFTER 20 ns, '0' AFTER 40 ns, '1' AFTER 60 ns, '0' AFTER 80 ns;

END any_name;