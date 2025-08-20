library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_threshold is
end tb_threshold;

architecture Behavioral of tb_threshold is

    -- Component under test (CUT)
    component threshold
        Port (
            clk       : in  STD_LOGIC;
            rst       : in  STD_LOGIC;
            load      : in  STD_LOGIC;
            data_in   : in  STD_LOGIC_VECTOR(7 downto 0);
            data_out  : out STD_LOGIC_VECTOR(7 downto 0)
        );
    end component;

    -- Señales internas
    signal clk      : STD_LOGIC := '0';
    signal rst      : STD_LOGIC := '1';
    signal load     : STD_LOGIC := '0';
    signal data_in  : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal data_out : STD_LOGIC_VECTOR(7 downto 0);

    -- Constantes
    constant CLK_PERIOD : time := 10 ns;

begin

    -- Instanciación del DUT
    uut: threshold
        port map (
            clk      => clk,
            rst      => rst,
            load     => load,
            data_in  => data_in,
            data_out => data_out
        );

    -- Generación de reloj (100 MHz)
    clk_process: process
    begin
        while true loop
            clk <= '0';
            wait for CLK_PERIOD / 2;
            clk <= '1';
            wait for CLK_PERIOD / 2;
        end loop;
    end process;

    -- Pulso de reset inicial
    stim_reset: process
    begin
        rst <= '1';
        wait for 100 ns;
        rst <= '0';
        wait;
    end process;

    -- Generación del pulso `load` cada 1 µs (cada 100 ciclos de reloj)
    load_process: process
    begin
        wait for 100 ns;
        while true loop
            load <= '1';
            wait for 1 us;
            load <= '0';
            wait for 1 us;
        end loop;
    end process;

    -- Entrada tipo step (threshold)
    stim_data: process
    begin
        -- Inicio con 0x10
        data_in <= "00000000";
        wait for 100 us;

        -- Cambio a 0x80 (step)
        data_in <= "11111111";
        wait for 1 ms;

        -- Fin de la simulación
        wait;
    end process;

end Behavioral;
