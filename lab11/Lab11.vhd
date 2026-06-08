library ieee;
use ieee.std_logic_1164.all;

entity Lab11 is
	port (
			Clock_in: in std_logic;
			reset: in std_logic;
			botao: in std_logic;
			botao_limpo: out std_logic
			);
	end entity Lab11;
	
architecture BHV of Lab11 is
	type state is (Solto, Pressionado);
	signal current_state :state := Solto;
	signal contador: integer range 0 to 999999 := 0;
	
	begin
		process(Clock_in)
			begin
				case current_state is
					when Solto =>
						if botao = '1' then
							if contador > 999999 then
								current_state <= Pressionado;
							else
								contador <= contador + 1;
							end if;
						end if;
					
					when Pressionado =>
						botao_limpo <= '1';
						
						if botao = '0' then
							if contador > 999999 then
								current_state <= Solto;
							else
								contador <= contador + 1;
							end if;
						end if;
					
					when others =>
						current_state <= Solto;
					end case;
				end process;
				
			end architecture;