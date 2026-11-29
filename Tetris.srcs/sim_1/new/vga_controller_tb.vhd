----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10/26/2026 08:29:26 PM
-- Design Name: 
-- Module Name: vga_controller_tb - Behavioral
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

entity vga_controller_tb is
--  Port ( );
end vga_controller_tb;

architecture Behavioral of vga_controller_tb is
signal clk_pixel : std_logic  := '0';
signal reset : std_logic := '0';
signal hsync : std_logic := '0';
signal vsync : std_logic := '0';
signal video_on : std_logic := '0';
signal pixel_x : std_logic_vector(9 downto 0) := "0000000000";
signal pixel_y : std_logic_vector(9 downto 0) := "0000000000";


begin
    clk_pixel <= not clk_pixel after 20 ns;
    uut: entity work.vga_controller
    port map(
        clk_pixel => clk_pixel,
        reset => reset,
        hsync => hsync,
        vsync => vsync,
        video_on => video_on,
        pixel_x => pixel_x,
        pixel_y => pixel_y
    );

    stimulus: process
    begin
        reset <= '1';
        wait for 100 ns;

        reset <= '0';
        wait;
    end process;


end Behavioral;
