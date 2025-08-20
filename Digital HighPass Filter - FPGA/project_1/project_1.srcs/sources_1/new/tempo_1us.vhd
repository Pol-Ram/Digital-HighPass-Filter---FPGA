----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 13.05.2025 01:42:27
-- Design Name: 
-- Module Name: tempo_1us - Behavioral
-- Project Name: 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tempo_1us is
    Port (
        clk         : in  STD_LOGIC;       -- Reloj de 100 MHz
        rst         : in  STD_LOGIC;       -- Reset asíncrono
        clk_1us     : out STD_LOGIC        -- Señal de salida: 1 MHz
    );
end tempo_1us;

architecture Behavioral of tempo_1us is
    signal counter     : unsigned(6 downto 0) := (others => '0');  -- Suficiente para contar hasta 99
    signal clk_1us_int : STD_LOGIC := '0';
begin

    process(clk, rst)
    begin
        if rst = '1' then
            counter      <= (others => '0');
            clk_1us_int  <= '0';
        elsif rising_edge(clk) then
            if counter = 99 then
                counter      <= (others => '0');
                clk_1us_int  <= '1';  -- Conmuta cada 1 µs
            else
                clk_1us_int  <= '0';
                counter <= counter + 1;
            end if;
        end if;
    end process;

    clk_1us <= clk_1us_int;

end Behavioral;

