----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02.06.2025 01:16:16
-- Design Name: 
-- Module Name: Register_DAC - Behavioral
-- Project Name: 
-- Target Devices: 
-- 
-- Dependencies: 
-- 
-- Revision:

----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;  -- Necesario para operaciones con signed

entity Register_DAC is
    Port (
        clk      : in  STD_LOGIC;                          -- Reloj
        rst      : in  STD_LOGIC;                          -- Reset asíncrono
        load     : in  STD_LOGIC;                          -- Cargar datos cuando es '1'
        data_in  : in  STD_LOGIC_VECTOR(7 downto 0);      -- Datos de entrada (interpretados como signed)
        data_out : out STD_LOGIC_VECTOR(7 downto 0)        -- Datos almacenados (8 bits signed)
    );
end Register_DAC;

architecture Behavioral of Register_DAC is
    signal reg_data : signed(7 downto 0);  -- Registro interno como signed para la suma
begin
    process(clk, rst)
    begin
        if rst = '1' then
            reg_data <= (others => '0');  -- Reset a cero
        elsif rising_edge(clk) then
            if load = '1' then
                -- Convertir a signed, sumar 128, y mantener los 8 bits
                reg_data <= signed(data_in) + 128;
            end if;
        end if;
    end process;
    
    -- Convertir el resultado de vuelta a std_logic_vector
    data_out <= std_logic_vector(reg_data);
end Behavioral;
    
   
