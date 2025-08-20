----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 17.05.2025 00:54:39
-- Design Name: 
-- Module Name: prototype_filter - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity prototype_filter is
    Port (
        clk      : in  STD_LOGIC;                          -- Reloj
        rst      : in  STD_LOGIC;                          -- Reset asíncrono  
        xk       : in  STD_LOGIC_VECTOR(11 downto 0);      -- Datos de entrada
        yk       : out STD_LOGIC_VECTOR(12 downto 0)        -- Datos almacenados (8 bits)
    );
end prototype_filter;



architecture Behavioral of prototype_filter is

    signal en_1u_s         : STD_LOGIC := '0';
    
    component filter is
    Port (
        clk   : in  STD_LOGIC;
        rst   : in  STD_LOGIC;
        load  : in  STD_LOGIC;
        xk    : in  STD_LOGIC_VECTOR(11 downto 0);
        yk    : out STD_LOGIC_VECTOR(12 downto 0)
    );
    end component; 
    
    component tempo_1us is
    Port (
            clk         : in  STD_LOGIC;       -- Reloj de 100 MHz
            rst         : in  STD_LOGIC;       -- Reset asíncrono
            clk_1us     : out STD_LOGIC        -- Señal de salida: 1 MHz
          );
    end component;   
    
    
begin

    U1: filter
        Port map(
            clk    => clk,
            rst    => rst,
            load   => en_1u_s,
            xk     => xk,
            yk     => yk
        );

    U2: tempo_1us
        Port map(
            clk      => clk,
            rst      => rst,
            clk_1us   => en_1u_s
        ); 
end Behavioral;
