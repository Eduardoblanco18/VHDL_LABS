library ieee;
use ieee.std_logic_1164.all;

entity lab06_tb is
end entity lab06_tb;

architecture tb of lab06_tb is
	signal vector_e: std_logic_vector (3 downto 0);
	signal vector_r: std_logic_vector (0 downto 0);
	signal vector_g: std_logic_vector (0 downto 0);
	
	begin
		uut: entity work.Lab06 port map( SW => vector_e, LEDR => vector_r, LEDG => vector_g);
		process 
			begin
				vector_e <= "0000";
				wait for 100 ps;
				vector_e <= "0001";
				wait for 100 ps;
				vector_e <= "0010";
				wait for 100 ps;
				vector_e <= "0011";
				wait for 100 ps;
				vector_e <= "0100";
				wait for 100 ps;
				vector_e <= "0101";
				wait for 100 ps;
				vector_e <= "0110";
				wait for 100 ps;
				vector_e <= "0111";
				wait for 100 ps;
				vector_e <= "1000";
				wait for 100 ps;
				vector_e <= "1001";
				wait for 100 ps;
				vector_e <= "1010";
				wait for 100 ps;
				vector_e <= "1011";
				wait for 100 ps;
				vector_e <= "1100";
				wait for 100 ps;
				vector_e <= "1101";
				wait for 100 ps;
				vector_e <= "1110";
				wait for 100 ps;
				vector_e <= "1111";
				wait for 100 ps;
			wait;
		end process;
	end architecture tb;