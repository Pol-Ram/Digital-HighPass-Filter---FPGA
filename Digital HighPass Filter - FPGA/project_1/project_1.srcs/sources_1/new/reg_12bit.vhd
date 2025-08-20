----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 13.05.2025 02:36:57
-- Design Name: 3
-- Module Name: reg_8bit - Behavioral

----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity reg_12bit is
    Port (
        clk      : in  STD_LOGIC;                          -- Reloj
        rst      : in  STD_LOGIC;                          -- Reset asíncrono
        load     : in  STD_LOGIC;                          -- Cargar datos cuando es '1'
        data_in  : in  STD_LOGIC_VECTOR(15 downto 0);      -- Datos de entrada
        data_out : out STD_LOGIC_VECTOR(11 downto 0)        -- Datos almacenados (8 bits)
    );
end reg_12bit;

architecture Behavioral of reg_12bit is
    signal reg_data : STD_LOGIC_VECTOR(11 downto 0) := (others => '0');
begin


    process(clk, rst)
    begin
        if rst = '1' then
            reg_data <= (others => '0');
        elsif rising_edge(clk) then
            if load = '1' then
                -- Solo tomar los bits del 15 al 8
                reg_data <= data_in(15 downto 4);
            end if;
        end if;
    end process;

    data_out <= reg_data;

end Behavioral;
