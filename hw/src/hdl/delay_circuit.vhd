---------------------------------------------------------------------------------------------------------------------------
-- File Name : delay_circuit.vhd
-- Description : Delays the image data and image valid signals by one clock and the alpha valid signal by five clocks,
--               aligning the alpha blending control with the image data path.
-- Targeted device : Microchip FPGAs.
-- Author : Solutions Team.
-- © [2026] Microchip Technology Inc. and its subsidiaries
-- Subject to your compliance with the terms and conditions of the license agreement accompanying
-- this software, you may use this Microchip software and any derivatives exclusively with Microchip products.
-- You are responsible for complying with third party license terms applicable to your use of
-- third party software (including open source software) that may accompany this Microchip software.
-- SOFTWARE IS “AS IS.” NO WARRANTIES, WHETHER EXPRESS, IMPLIED OR STATUTORY, APPLY TO THIS SOFTWARE,
-- INCLUDING ANY IMPLIED WARRANTIES OF NON-INFRINGEMENT, MERCHANTABILITY, OR FITNESS FOR A PARTICULAR PURPOSE.
-- IN NO EVENT WILL MICROCHIP BE LIABLE FOR ANY INDIRECT, SPECIAL, PUNITIVE, INCIDENTAL OR CONSEQUENTIAL LOSS, DAMAGE,
-- COST OR EXPENSE OF ANY KIND WHATSOEVER RELATED TO THE SOFTWARE, HOWEVER CAUSED, EVEN IF MICROCHIP HAS BEEN ADVISED
-- OF THE POSSIBILITY OR THE DAMAGES ARE FORESEEABLE. TO THE FULLEST EXTENT ALLOWED BY LAW, MICROCHIP’S TOTAL LIABILITY
-- ON ALL CLAIMS RELATED TO THE SOFTWARE WILL NOT EXCEED AMOUNT OF FEES, IF ANY, YOU PAID DIRECTLY TO MICROCHIP FOR THIS
-- SOFTWARE.
--***************************************************************************************************************************

--=================================================================================================
-- Libraries
--=================================================================================================
library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.NUMERIC_STD.all;
use IEEE.STD_LOGIC_UNSIGNED.all;
--=================================================================================================

entity delay_circuit is
  port (
    reset_n      : in  std_logic;
    sys_clk      : in  std_logic;
    img_valid_i  : in  std_logic;
    img_data_i   : in  std_logic_vector(23 downto 0);
    alpha_valid_i : in  std_logic;
    img_valid_o  : out std_logic;
    img_data_o   : out std_logic_vector(23 downto 0);
    alpha_valid_o : out std_logic
    );
end delay_circuit;


architecture behaviour of delay_circuit is
  signal s_alpha_valid1 : std_logic;
  signal s_alpha_valid2 : std_logic;
  signal s_alpha_valid3 : std_logic;
  signal s_alpha_valid4 : std_logic;
begin

  process(sys_clk, reset_n)
  begin
    if reset_n = '0' then
      s_alpha_valid1 <= '0';
      s_alpha_valid2 <= '0';
      s_alpha_valid3 <= '0';
      s_alpha_valid4 <= '0';
      img_valid_o   <= '0';
      img_data_o    <= (others => '0');
      alpha_valid_o  <= '0';
    elsif(rising_edge (sys_clk)) then
      s_alpha_valid1 <= alpha_valid_i;
      s_alpha_valid2 <= s_alpha_valid1;
      s_alpha_valid3 <= s_alpha_valid2;
      s_alpha_valid4 <= s_alpha_valid3;
      img_valid_o   <= img_valid_i;
      img_data_o    <= img_data_i;
      alpha_valid_o  <= s_alpha_valid4;
    end if;
  end process;

end behaviour;
