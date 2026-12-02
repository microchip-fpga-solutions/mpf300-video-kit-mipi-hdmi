---------------------------------------------------------------------------------------------------------------------------
-- File Name : synchronizer_circuit.vhd
-- Description : Two-stage flip-flop synchronizer that transfers a single-bit signal into the sys_clk clock domain
--               and reduces the risk of metastability.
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

entity synchronizer_circuit is
  port (
    reset_n  : in  std_logic;
    sys_clk  : in  std_logic;
    data_in  : in  std_logic;
    sync_out : out std_logic
    );
end synchronizer_circuit;


architecture behaviour of synchronizer_circuit is
  signal s_data_in : std_logic;
begin

  process(sys_clk, reset_n)
  begin
    if reset_n = '0' then
      s_data_in <= '0';
      sync_out  <= '0';
    elsif(rising_edge (sys_clk)) then
      s_data_in <= data_in;
      sync_out  <= s_data_in;
    end if;
  end process;

end behaviour;
