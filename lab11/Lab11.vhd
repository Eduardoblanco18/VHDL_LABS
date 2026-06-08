library ieee;
use ieee.std_logic_1164.all;

entity Lab11 is
	port (
			Clock_in: in std_logic;
			reset_in: in std_logic;
			botao_in: in std_logic;
			botao_limpo: out std_logic
			);
	end entity Lab11;
	
architecture BHV of Lab11 is
	type state is (Solto, Pressionado);
	signal current_state :state := Solto;
	signal contador: integer range 0 to 999999 := 0;
	
	begin
		process(Clock_in, reset_in)
			begin
				if reset_in = '1' then
					current_state <= Solto;
					contador <= 0;
				elsif rising_edge(Clock_in) then	
					
					case current_state is
						when Solto =>
							
							if botao_in = '1' then
								if contador < 999999 then
									contador <= contador + 1;									
								else
									contador <= 0;
									current_state <= Pressionado;
								end if;
							else 
								contador <= 0;
							end if;
						
						when Pressionado =>
							
							if botao_in = '0' then
								if contador < 999999 then
									contador <= contador + 1;
								else
									contador <= 0;
									current_state <= Solto;
								end if;
							else 
								contador <= 0;
							end if;
						
						when others =>
							current_state <= Solto;
						end case;
						end if;
				end process;
				
				botao_limpo <= '1' when current_state = Pressionado else '0';
				
			end architecture;