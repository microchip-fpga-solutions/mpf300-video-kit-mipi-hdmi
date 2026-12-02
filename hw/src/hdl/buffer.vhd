---------------------------------------------------------------------------------------------------------------------------
-- File Name : buffer.vhd
-- Description : Latches the PIP horizontal and vertical shift values at the end of each frame, so that the PIP window position
--               changes only on frame boundaries. The horizontal shift is reduced by 20 (0x14) when it is greater than 20.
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
use IEEE.STD_LOGIC_SIGNED.all;
use IEEE.STD_LOGIC_ARITH.all;

--=================================================================================================
-- delay_buffer entity declaration
--=================================================================================================
entity delay_buffer is
  port(
-- Port list
    -- System reset
    reset_i : in std_logic;

    -- System reset
    sys_clk_i : in std_logic;

    -- End of frame
    eof_i : in std_logic;

    --Vertical shift input
    v_shift_i : in std_logic_vector(15 downto 0);

    --Horizontal shift input
    h_shift_i : in std_logic_vector(15 downto 0);

    --Vertical shift output
    v_shift_o : out std_logic_vector(15 downto 0);

    --Horizontal shift output
    h_shift_o : out std_logic_vector(15 downto 0)

    );
end delay_buffer;


--=================================================================================================
-- delay_buffer architecture body
--=================================================================================================

architecture delay_buffer of delay_buffer is

--=================================================================================================
-- Component declarations
--=================================================================================================
--NA--
--=================================================================================================
-- Synthesis Attributes
--=================================================================================================
--NA--
--=================================================================================================
-- Signal declarations
--=================================================================================================

begin
--------------------------------------------------------------------------
-- Name       : SIGNAL_ASSIGHMENT
-- Description: Assigns the input to output when frame end occurs
--------------------------------------------------------------------------                              
  SIGNAL_ASSIGHMENT :
  process(sys_clk_i, reset_i)
  begin
    if(reset_i = '0') then
      v_shift_o <= (others => '0');
      h_shift_o <= (others => '0');
    elsif RISING_EDGE(sys_clk_i) then
      if(eof_i = '1') then
        v_shift_o <= v_shift_i;
        if h_shift_i > x"14" then
          h_shift_o <= h_shift_i - x"0014";
        else
          h_shift_o <= h_shift_i;
        end if;

      end if;
    end if;
  end process;

--=================================================================================================
-- Component Instantiations
--=================================================================================================
--NA--
end delay_buffer;
