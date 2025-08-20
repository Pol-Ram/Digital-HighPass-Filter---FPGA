----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02.06.2025 01:17:07
-- Design Name: 
-- Module Name: reg_8bit - Behavioral
-- Project Name: 
-- Dependencies: 
-- 
-- Revision:
-- 
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity reg_8bit is
    Port (
        clk      : in  STD_LOGIC;                          -- Reloj
        rst      : in  STD_LOGIC;                          -- Reset asíncrono
        load     : in  STD_LOGIC;                          -- Cargar datos cuando es '1'
        data_in  : in  STD_LOGIC_VECTOR(12 downto 0);      -- Datos de entrada
        data_out : out STD_LOGIC_VECTOR(7 downto 0)        -- Datos almacenados (8 bits)
    );
end reg_8bit;

architecture Behavioral of reg_8bit is
    signal reg_out : STD_LOGIC_VECTOR(7 downto 0);
begin

    process(clk, rst)
        variable sum_result : signed(7 downto 0);
    begin
        if rst = '1' then
            reg_out <= (others => '0');

        elsif rising_edge(clk) then
            if load = '1' then             
                sum_result := signed(data_in(12 downto 5))+ to_signed(128, 8);
                reg_out <= std_logic_vector(sum_result);
            end if;
        end if;
    end process;

    data_out <= reg_out;

end Behavioral;



--architecture Behavioral of reg_8bit is
--    signal reg_data : signed(8 downto 0);  -- Ahora es de 9 bits para que +128 quepa
--begin

--    process(clk, rst)
--    begin
--        if rst = '1' then
--            reg_data <= (others => '0');
--        elsif rising_edge(clk) then
--            if load = '1' then
--                reg_data <= resize(signed(data_in), 9) + to_signed(128, 9);  -- Sumar 128 (positivo)
--            end if;
--        end if;
--    end process;

--    data_out <= std_logic_vector(reg_data(8 downto 1));  -- Solo los 8 bits menos significativos

--end Behavioral;









