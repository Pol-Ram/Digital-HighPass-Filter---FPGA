library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_prototype_filter is
end tb_prototype_filter;

architecture Behavioral of tb_prototype_filter is
    -- Component Declaration for the Unit Under Test (UUT)
    component prototype_filter is
        Port (
            clk : in  STD_LOGIC;
            rst : in  STD_LOGIC;
            xk  : in  STD_LOGIC_VECTOR(11 downto 0);
            yk  : out STD_LOGIC_VECTOR(12 downto 0)
        );
    end component;

    -- Inputs
    signal clk : STD_LOGIC := '0';
    signal rst : STD_LOGIC := '1';
    signal xk  : STD_LOGIC_VECTOR(11 downto 0) := (others => '0');

    -- Outputs
    signal yk : STD_LOGIC_VECTOR(12 downto 0);

    -- Clock period definitions
    constant clk_period : time := 10 ns;  -- 100 MHz clock

begin
    -- Instantiate the Unit Under Test (UUT)
    uut: prototype_filter 
        port map (
            clk => clk,
            rst => rst,
            xk  => xk,
            yk  => yk
        );

    -- Clock process definitions
    clk_process: process
    begin
        clk <= '0';
        wait for clk_period/2;
        clk <= '1';
        wait for clk_period/2;
    end process;

    -- Stimulus process
    stim_proc: process
    begin
        -- Reset the system
        rst <= '1';
        wait for 100 ns;
        
        -- Release reset
        rst <= '0';
        wait for 100 ns;
        
        -- Keep xk at 0 for 100 us
        xk <= (others => '0');
        wait for 100 us;
        
        -- Step xk to maximum value (all bits to '1')
        xk <= (others => '1');
        
        -- Let the simulation run for a while longer
        wait for 200 us;
        
        -- End simulation
        wait;
    end process;

end Behavioral;