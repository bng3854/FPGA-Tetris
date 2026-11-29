----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10/26/2026 08:49:00 PM
-- Design Name: 
-- Module Name: pixel_renderer - Behavioral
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

entity pixel_renderer is
  Port ( 
    pixel_x : in std_logic_vector(9 downto 0);
    pixel_y : in std_logic_vector(9 downto 0);

    video_on : in std_logic;

    red : out std_logic_vector(3 downto 0);
    green : out std_logic_vector(3 downto 0);
    blue : out std_logic_vector(3 downto 0)
  );
end pixel_renderer;

architecture Behavioral of pixel_renderer is

begin
    process(pixel_x, pixel_y, video_on)
        variable x : integer;
        variable y : integer;
    begin

        x := to_integer(unsigned(pixel_x));
        y := to_integer(unsigned(pixel_y));

        red   <= "0000";
        green <= "0000";
        blue  <= "0000";

        if x >= 220 and x < 420 and
           y >= 40  and y < 440 and
           video_on = '1' then

            red   <= "0010";
            green <= "0010";
            blue  <= "0100";

            if ((x - 220) mod 20 = 0) or
               ((y - 40) mod 20 = 0) then

                red   <= "0100";
                green <= "0100";
                blue  <= "0110";
            end if;
        end if;
    end process;
end Behavioral;