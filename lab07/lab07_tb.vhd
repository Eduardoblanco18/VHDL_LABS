library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all; --conversão de inteiros para binário

entity lab07_tb is
end entity lab07_tb;

architecture tb of lab07_tb is
	signal vector_e: std_logic_vector (2 downto 0);
	signal vector_hex7: std_logic_vector (6 downto 0);
	signal vector_hex5: std_logic_vector (6 downto 0);
	signal vector_hex3: std_logic_vector (6 downto 0);
	signal vector_hex1: std_logic_vector (6 downto 0);
	
	begin
	uut: entity work.lab07 port map( SW => vector_e, HEX7 => vector_hex7, HEX5 => vector_hex5, HEX3 => vector_hex3, HEX1 => vector_hex1);
		
		process 
			begin
				for i in 0 to 7 loop 
					--converte inteiro para vetor binário
					vector_e <= std_logic_vector(to_unsigned(i,3));
					wait for 100 ps;
				end loop;
				wait;
		end process;
	end architecture tb;