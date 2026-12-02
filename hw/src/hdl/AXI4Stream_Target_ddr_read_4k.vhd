---------------------------------------------------------------------------------------------------------------------------
-- File Name : AXI4Stream_Target_ddr_read_4k.vhd
-- Description : AXI4-Stream target interface for the 4K DDR read path.
--               It extracts the frame-end signal from TUSER(0) and the data trigger from TUSER(2), and holds TREADY high.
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
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;
USE IEEE.NUMERIC_STD.ALL;
--=================================================================================================
-- AXI4S_SLAVE entity declaration
--=================================================================================================
-- Takes AXI4S and converts to native video interface data
ENTITY AXI4S_Target_ddr_read_4k IS
PORT (
-- Port List     
	-- Specifies the valid control signal	
	-- End-of-Frame signal
	TUSER_I								: IN STD_LOGIC_VECTOR(3 DOWNTO 0);

    TREADY_O                            : OUT STD_LOGIC;
    
    FRAME_END_O                      	: OUT STD_LOGIC;
    -- Specifies the output data is valid or not
    DATA_TRIGGER_O                       : OUT STD_LOGIC
	
);
END AXI4S_Target_ddr_read_4k;
--=================================================================================================
-- Architecture body
--=================================================================================================
ARCHITECTURE AXI4S_Target_ddr_read_4k OF AXI4S_Target_ddr_read_4k IS
--=================================================================================================
-- Component declarations
--=================================================================================================
--=================================================================================================
-- Signal declarations
--=================================================================================================	
BEGIN
--=================================================================================================
-- Top level port assignments
--=================================================================================================
FRAME_END_O			<= TUSER_I(0);		
DATA_TRIGGER_O		<= TUSER_I(2);
TREADY_O            <= '1';
--=================================================================================================
-- Component Instantiations
--=================================================================================================

END AXI4S_Target_ddr_read_4k;