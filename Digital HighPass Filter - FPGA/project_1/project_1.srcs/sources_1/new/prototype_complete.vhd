----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 01.06.2025 01:59:04
-- Design Name: 
-- Module Name: prototype_complete - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity prototype_complete is
    Port (clk          : in STD_LOGIC;
          rst          : in STD_LOGIC;
          vauxp3       : in STD_LOGIC;
          vauxn3       : in STD_LOGIC;
          data_out_f   : out STD_LOGIC_VECTOR(7 downto 0);
          pulse_out    : out STD_LOGIC   
          );
end prototype_complete;

architecture Behavioral of prototype_complete is

    signal en_1u_s           : STD_LOGIC := '0';
    signal data_out_s        : STD_LOGIC_VECTOR(15 downto 0) := (others => '0'); 
    signal data_out_reg      : STD_LOGIC_VECTOR(11 downto 0) := (others => '0');

    signal data_out_filtered : STD_LOGIC_VECTOR(12 downto 0) := (others => '0');
    signal data_for_DAC      : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
     


    component XADC_my is
    Port (
    daddr_in        : in  STD_LOGIC_VECTOR (6 downto 0);     -- Address bus for the dynamic reconfiguration port
    den_in          : in  STD_LOGIC;                         -- Enable Signal for the dynamic reconfiguration port
    di_in           : in  STD_LOGIC_VECTOR (15 downto 0);    -- Input data bus for the dynamic reconfiguration port
    dwe_in          : in  STD_LOGIC;                         -- Write Enable for the dynamic reconfiguration port
    do_out          : out  STD_LOGIC_VECTOR (15 downto 0);   -- Output data bus for dynamic reconfiguration port
    drdy_out        : out  STD_LOGIC;                        -- Data ready signal for the dynamic reconfiguration port
    dclk_in         : in  STD_LOGIC;                         -- Clock input for the dynamic reconfiguration port
    reset_in        : in  STD_LOGIC;                         -- Reset signal for the System Monitor control logic
    convst_in       : in  STD_LOGIC;                         -- Convert Start Input
    vauxp3          : in  STD_LOGIC;                         -- Auxiliary Channel 3
    vauxn3          : in  STD_LOGIC;
    busy_out        : out  STD_LOGIC;                        -- ADC Busy signal
    channel_out     : out  STD_LOGIC_VECTOR (4 downto 0);    -- Channel Selection Outputs
    eoc_out         : out  STD_LOGIC;                        -- End of Conversion Signal
    eos_out         : out  STD_LOGIC;                        -- End of Sequence Signal
    alarm_out       : out STD_LOGIC;                         -- OR'ed output of all the Alarms
    vp_in           : in  STD_LOGIC;                         -- Dedicated Analog Input Pair
    vn_in           : in  STD_LOGIC
          );
    end component;
    
    component tempo_1us is
    Port (
            clk         : in  STD_LOGIC;       -- Reloj de 100 MHz
            rst         : in  STD_LOGIC;       -- Reset asíncrono
            clk_1us     : out STD_LOGIC        -- Señal de salida: 1 MHz
          );
    end component;     

    component reg_12bit is
    Port (
        clk      : in  STD_LOGIC;                          -- Reloj
        rst      : in  STD_LOGIC;                          -- Reset asíncrono
        load     : in  STD_LOGIC;                          -- Cargar datos cuando es '1'
        data_in  : in  STD_LOGIC_VECTOR(15 downto 0);       -- Datos de entrada
        data_out : out STD_LOGIC_VECTOR(11 downto 0)        -- Datos almacenados
    );
    end component;

    component filter is
    Port (
        clk   : in  STD_LOGIC;
        rst   : in  STD_LOGIC;
        load  : in  STD_LOGIC;
        xk    : in  STD_LOGIC_VECTOR(11 downto 0);
        yk    : out STD_LOGIC_VECTOR(12 downto 0)
    );
    end component;    

    component reg_8bit is
    Port (
        clk      : in  STD_LOGIC;                          -- Reloj
        rst      : in  STD_LOGIC;                          -- Reset asíncrono
        load     : in  STD_LOGIC;                          -- Cargar datos cuando es '1'
        data_in  : in  STD_LOGIC_VECTOR(12 downto 0);      -- Datos de entrada
        data_out : out STD_LOGIC_VECTOR(7 downto 0)        -- Datos almacenados (8 bits)
    );
    end component; 

    component threshold is
    Port (
        clk        : in  STD_LOGIC;                          -- Reloj
        rst        : in  STD_LOGIC;                          -- Reset asíncrono
        load       : in  STD_LOGIC;                          -- Cargar datos cuando es '1'
        data_in    : in  STD_LOGIC_VECTOR(7 downto 0);       -- Datos de entrada
        data_out   : out STD_LOGIC_VECTOR(7 downto 0);       -- Datos almacenados (8 bits)
        pulse_out  : out STD_LOGIC                           -- Pulso si r1 > 70
    );
    end component; 

begin

    U1: XADC_my
        Port map(
            daddr_in   => "0010011",
            den_in     => '1',
            di_in      => (others => '0'),
            dwe_in     => '1',
            do_out     => data_out_s,   --///
            drdy_out   => open,
            
            dclk_in    => clk,
            reset_in   => rst,
            
            convst_in  => en_1u_s,
            vauxp3     => vauxp3,
            vauxn3     => vauxn3,
                
            busy_out      => open,
            channel_out   => open,
            eoc_out       => open,
            alarm_out     => open,
   
            vp_in    => '0',
            vn_in    => '0'
        ); 

    U2: tempo_1us
        Port map(
            clk      => clk,
            rst      => rst,
            clk_1us  => en_1u_s
        ); 

    U3: reg_12bit
        Port map(
            clk      => clk,
            rst      => rst,
            load     => en_1u_s,
            data_in  => data_out_s,
            data_out => data_out_reg
        ); 

    U4: filter
        Port map(
            clk    => clk,
            rst    => rst,
            load   => en_1u_s,
            xk     => data_out_reg,
            yk     => data_out_filtered
        ); 
        
    U5: reg_8bit
        Port map(
            clk         => clk,
            rst         => rst,
            load        => en_1u_s,
            data_in     => data_out_filtered,
            data_out    => data_for_DAC
        );    
  
    U6: threshold
        Port map(
            clk         => clk,
            rst         => rst,
            load        => en_1u_s,
            data_in     => data_for_DAC,
            data_out    => data_out_f,
            pulse_out   => pulse_out
        );     
             
end Behavioral;
