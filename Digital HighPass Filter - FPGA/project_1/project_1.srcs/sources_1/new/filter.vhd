--------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
 
-- Create Date: 16.05.2025 07:04:07
-- Design Name: 
-- Module Name: filter - Behavioral

-- Dependencies: 
--------------------------------------------------------------------------------

library IEEE; 
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;  -- Para operaciones con signed/unsigned


entity filter is
    Port (
        clk   : in  STD_LOGIC;
        rst   : in  STD_LOGIC;
        load  : in  STD_LOGIC;
        xk    : in  STD_LOGIC_VECTOR(11 downto 0);
        yk    : out STD_LOGIC_VECTOR(12 downto 0)
    );
end filter;

architecture Behavioral of filter is
    signal x_k        : SIGNED(32 downto 0);
    signal x_k_1      : SIGNED(32 downto 0);
    signal y_k        : SIGNED(32 downto 0);
    signal y_k_1      : SIGNED(32 downto 0);
            
    signal r1     : SIGNED(32 downto 0);
    signal r2     : SIGNED(32 downto 0);
    signal r3     : SIGNED(65 downto 0);
    
    signal load_d : STD_LOGIC;
    
    constant C0_99375 : SIGNED (32 downto 0) := "000000000000011111110011001101101";  
    --constant C0_99375 : signed(29 downto 0) := to_signed(13005031, 30);
begin

    x_k <= signed ('0' & xk & "00000000000000000000");
    yk <= std_logic_vector(y_k (32 downto 20));
    
    --Delay Process
    process(clk,rst)
    begin
        if rst = '1' then
            x_k_1  <= (others => '0');
            y_k_1  <= (others => '0');
            load_d <= '0';
        elsif rising_edge(clk) then
            load_d <= load;       
            if load = '1' and load_d = '0' then  -- flanco de subida en load
                x_k_1 <= x_k;
                y_k_1 <= y_k;
            else
                x_k_1 <= x_k_1;
                y_k_1 <= y_k_1;            
            end if;
        end if;
    end process;


    --Operations Process
    process(clk,rst)
    begin
        if rst = '1' then
            r1  <= (others => '0');
            r2  <= (others => '0');
            r3  <= (others => '0');
            y_k <= (others => '0');
        elsif rising_edge(clk) then
            r1 <= x_k - x_k_1;
            r2 <= r1 + y_k_1;
            r3 <= r2 * C0_99375;
            y_k <= r3(65) & r3(51 downto 20);
        end if;
    end process;

end Behavioral;
