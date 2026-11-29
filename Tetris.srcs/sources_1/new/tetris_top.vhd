----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/29/2026 03:40:33 PM
-- Design Name: 
-- Module Name: tetris_top - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity tetris_top is
 Port (
        CLK100MHZ : in std_logic;
        reset     : in std_logic;

        VGA_HS    : out std_logic;
        VGA_VS    : out std_logic;

        VGA_R     : out std_logic_vector(3 downto 0);
        VGA_G     : out std_logic_vector(3 downto 0);
        VGA_B     : out std_logic_vector(3 downto 0)

  );
end tetris_top;

architecture Behavioral of tetris_top is
signal pixel_clk : std_logic;

signal pixel_x   : std_logic_vector(9 downto 0);
signal pixel_y   : std_logic_vector(9 downto 0);
signal video_on  : std_logic;

component clk_wiz_0
    port (
        clk_out1 : out std_logic;
        reset    : in std_logic;
        locked   : out std_logic;
        clk_in1  : in std_logic
    );
end component;

signal clk_locked : std_logic;
signal vga_reset  : std_logic;

begin
    clock_inst: clk_wiz_0
        port map (
            clk_in1  => CLK100MHZ,
            clk_out1 => pixel_clk,
            reset    => reset,
            locked   => clk_locked
        );

vga_reset <= reset or not clk_locked;

    vga_inst: entity work.vga_controller
    port map (
        clk_pixel => pixel_clk,
        reset     => vga_reset,
        hsync     => VGA_HS,
        vsync     => VGA_VS,
        video_on  => video_on,
        pixel_x   => pixel_x,
        pixel_y   => pixel_y
    );

    renderer_inst: entity work.pixel_renderer
        port map (
            pixel_x  => pixel_x,
            pixel_y  => pixel_y,
            video_on => video_on,
            red      => VGA_R,
            green    => VGA_G,
            blue     => VGA_B
        );

end Behavioral;
