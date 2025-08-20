----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 01.06.2025 02:23:29
-- Design Name: 
-- Module Name: threshold - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------

library IEEE; 
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity threshold is
    Port (
        clk        : in  STD_LOGIC;                          -- Reloj
        rst        : in  STD_LOGIC;                          -- Reset asíncrono
        load       : in  STD_LOGIC;                          -- Cargar datos cuando es '1'
        data_in    : in  STD_LOGIC_VECTOR(7 downto 0);       -- Datos de entrada
        data_out   : out STD_LOGIC_VECTOR(7 downto 0);       -- Datos almacenados (8 bits)
        pulse_out  : out STD_LOGIC                           -- Pulso si r1 > 70
    );
end threshold;

architecture Behavioral of threshold is
    signal x_k     : SIGNED(7 downto 0);
    signal x_k_1   : SIGNED(7 downto 0);
    signal r1      : SIGNED(7 downto 0);
    signal load_d  : STD_LOGIC;
begin

    x_k <= signed(data_in);

    -- Delay Process: Almacenar x_k en x_k_1 en flanco de subida de load
    process(clk, rst)
    begin
        if rst = '1' then
            x_k_1  <= (others => '0');
            load_d <= '0';
        elsif rising_edge(clk) then
            load_d <= load;
            if load = '1' and load_d = '0' then  -- flanco de subida en load
                x_k_1 <= x_k;
            end if;
        end if;
    end process;

    -- Operations Process: r1 = x_k - x_k_1 y comparador con 70
    process(clk, rst)
    begin
        if rst = '1' then
            r1        <= (others => '0');
            pulse_out <= '0';
        elsif rising_edge(clk) then
            r1 <= x_k - x_k_1;
           
            if (r1) > to_signed(100
            , 8) then
                pulse_out <= '1';
            else
                pulse_out <= '0';
            end if;
        end if;
    end process;

    data_out <= std_logic_vector(r1);

end Behavioral;















