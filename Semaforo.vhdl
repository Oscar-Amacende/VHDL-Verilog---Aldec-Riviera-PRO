library IEEE;
use IEEE.STD_LOGIC_1164.all;

entity semaforo is
	port (
	a,b,c,d : in STD_LOGIC;
	);
end semaforo

architecture behavioral of semaforo is
--comentarios en vhdl
begin 
	signal state : STD_LOGIC_VECTOR(3 downto 0)  --4 bits del estado (XXXX)
	process(clk,reset)
	begin
		if reset = '1' then
			state <= "0000"; --Estado inicial reset
		elsif rising_edge(clk) then
			case state is --Transciones de estado

				when "0000" => state <= "0001";
				when "0001" => state <= "0011";
				when "0011" => state <= "0010";
				when "0010" => state <= "0110";
				when "0110" => state <= "0111";
				when "0111" => state <= "0101";
				when "0101" => state <= "0100";
				when "0100" => state <= "1100";
				when "1100" => state <= "1101";
				when "1101" => state <= "1111";
				when "1111" => state <= "1110";
				when "1110" => state <= "1010";
				when "1010" => state <= "1011";
				when "1011" => state <= "1001";
				when "1001" => state <= "1000";
				when others => state <= "0000";
			end case;
		end if;
	end process
	
	a=>state(3);
	b=>state(2);
	c=>state(1);
	d=>state(0);
