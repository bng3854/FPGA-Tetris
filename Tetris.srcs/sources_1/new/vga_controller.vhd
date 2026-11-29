----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10/26/2026 07:16:13 PM
-- Design Name: 
-- Module Name: vga_controller - Behavioral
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

entity vga_controller is
  Port (
    clk_pixel : in std_logic;
    reset     : in std_logic;

    -- sync values are active low, so 1 is off and 0 is on
    hsync     : out std_logic; 
    vsync     : out std_logic;
    video_on  : out std_logic;

    pixel_x   : out std_logic_vector(9 downto 0);
    pixel_y   : out std_logic_vector(9 downto 0)
   );
end vga_controller;

architecture Behavioral of vga_controller is
signal h_count : integer range 0 to 799 := 0; -- only 640 are used to display pixels, the rest is for synchronizaiton
signal v_count : integer range 0 to 524 := 0;
begin
    process(clk_pixel)
    begin
        if rising_edge(clk_pixel) then
            if reset = '1' then
                h_count <= 0;
                v_count <= 0;
            else
                if h_count = 799 then
                    h_count <= 0;
                    if v_count = 524 then
                        v_count <= 0;
                    else
                        v_count <= v_count + 1;
                    end if;
                else
                    h_count <= h_count + 1;
                end if;
            end if;  
        end if;
    end process;

    video_on <= '1' when (h_count < 640 and v_count < 480)
        else '0';
    hsync <= '0' when (h_count < 752 and h_count >= 656)
        else '1';
    vsync <= '0' when (v_count < 492 and v_count >= 490)
        else '1';

-- pixels don't know the values of the counters, this lets us do that
pixel_x <= std_logic_vector(to_unsigned(h_count, 10));
pixel_y <= std_logic_vector(to_unsigned(v_count, 10));

end Behavioral;
