----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/04/2026 06:42:37 PM
-- Design Name: 
-- Module Name: fall_controller - Behavioral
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

entity fall_controller is
    Port ( 
        clk_pixel : in std_logic;
        reset : in std_logic;
        fall_tick : out std_logic
    );
end fall_controller;

architecture Behavioral of fall_controller is

    signal counter : integer range 0 to 12_499_999 := 0;

begin

    process(clk_pixel)
    begin
        if rising_edge(clk_pixel) then
            if reset = '1' then
                counter <= 0;
                fall_tick <= '0';
            else
                if counter = 12_499_999 then
                    counter <= 0;
                    fall_tick <= '1';
                else
                    counter <= counter + 1;
                    fall_tick <= '0';
                end if;
            end if;
        end if;
    end process;

end Behavioral;
