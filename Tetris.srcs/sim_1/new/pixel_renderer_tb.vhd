----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10/26/2026 09:02:29 PM
-- Design Name: 
-- Module Name: pixel_renderer_tb - Behavioral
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
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity pixel_renderer_tb is
--  Port ( );
end pixel_renderer_tb;

architecture Behavioral of pixel_renderer_tb is
signal pixel_x : std_logic_vector(9 downto 0) := "0000000000";
signal pixel_y : std_logic_vector(9 downto 0) := "0000000000";

signal video_on : std_logic := '0';

signal red : std_logic_vector(3 downto 0);
signal green : std_logic_vector(3 downto 0);
signal blue : std_logic_vector(3 downto 0);
begin
    uut: entity work.pixel_renderer
    port map(
        pixel_x => pixel_x,
        pixel_y => pixel_y,
        video_on => video_on,
        red => red,
        green => green,
        blue => blue
    );
    stimulus: process
    begin
        video_on <= '1';

        pixel_x <= std_logic_vector(to_unsigned(250, 10));
        pixel_y <= std_logic_vector(to_unsigned(180, 10));

        wait for 10 ns;

        pixel_x <= std_logic_vector(to_unsigned(100, 10));
        pixel_y <= std_logic_vector(to_unsigned(100, 10));

        wait;
    end process;
end Behavioral;
