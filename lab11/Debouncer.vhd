library ieee;
use ieee.std_logic_1164.all;

package Debouncer is
	component Lab11 is
		port (
				Clock_in: in std_logic;
				reset_in: in std_logic;
				botao_in: in std_logic;
				botao_limpo: out std_logic
				);
		end component Lab11;
	end package Debouncer;