library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use work.Debouncer.all;

entity Lab10 is
	port ( 
			CLOCK_50: in std_logic;
			SW: in std_logic_vector (0 downto 0);
			KEY: in std_logic_vector (3 downto 0);
			
			LEDR: out std_logic_vector (3 downto 0);
			HEX0: out std_logic_vector (6 downto 0)
			);
	end entity Lab10;
	
architecture bhv of Lab10 is
	signal reset: std_logic;
	signal enable: std_logic;
	signal buton, clean_buton: std_logic;
	signal number: std_logic_vector (3 downto 0) := "0000";
	
	begin
		reset <= NOT KEY(0);
		buton <= NOT KEY (3);
		enable <= SW(0);
		
		debouncer: work.lab11 port map (Clock_in => CLOCK_50, reset_in => reset, botao_in => buton, botao_limpo => clean_buton); 
		
		process(reset, clean_buton)
			begin
				if reset = '1' then
					number <= "0000";
				elsif rising_edge(clean_buton) then
					if enable = '1' then
						if number = "1111" then
							number <= "0000";
						else 
							number <= number + 1;
						end if;	
					end if;
				end if;
			end process;
			
		with number select 
			HEX0 <=
				"1000000" when "0000", -- '0'
				"1111001" when "0001", -- '1'
				"0100100" when "0010", -- '2'
				"0110000" when "0011", -- '3'
				"0011001" when "0100", -- '4'
				"0010010" when "0101", -- '5'
				"0000010" when "0110", -- '6'
				"1111000" when "0111", -- '7'
				"0000000" when "1000", -- '8'
				"0011000" when "1001", -- '9'
				"0001000" when "1010", -- 'A'
				"0000011" when "1011", -- 'B'
				"1000110" when "1100", -- 'C'
				"0100001" when "1101", -- 'D'
				"0000110" when "1110", -- 'E'
				"0001110" when "1111", -- 'F'
				"1111111" when others;
				
		LEDR <= number;
		
		end architecture bhv;