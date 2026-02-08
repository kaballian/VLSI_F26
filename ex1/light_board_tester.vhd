LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY light_board_tester IS
   PORT
   (-- here we use names from the DE10-lite.qsf, see assignement editor under assignments menu
      SW : IN STD_LOGIC_vector(1 downto 0);
     LEDR     : OUT STD_LOGIC_vector(0 downto 0) -- En 1-bits vektor
	 ); 
END light_board_tester;

ARCHITECTURE tester OF light_board_tester IS
BEGIN

UUT: entity work.light
	
	port map 
	(
		x1 => SW(0), --Here we "map" or connect ports in
		x2 => SW(1), -- our design with ports in the wrapper/tester
		f => LEDR(0) -- The pin names in the wrapper/tester entity refer to names that
					--	appear looking at the FPGA board, and the user manual of the board
	);

END tester;