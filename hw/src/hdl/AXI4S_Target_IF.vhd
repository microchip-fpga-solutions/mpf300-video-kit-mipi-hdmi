---------------------------------------------------------------------------------------------------------------------------
-- File Name : AXI4S_Target_IF.vhd
-- Description : AXI4-Stream target interface that converts AXI4-Stream video into native video interface signals.
--               TDATA and TVALID drive the data and data valid outputs, end-of-frame is taken from TUSER(0), and TREADY is held high.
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
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;
USE IEEE.NUMERIC_STD.ALL;
--=================================================================================================
-- AXI4S_SLAVE entity declaration
--=================================================================================================
-- Takes AXI4S and converts to native video interface data
ENTITY AXI4S_Target_IF IS
GENERIC(
-- Generic List
	-- Specifies the R, G, B pixel data width * G_NUM_CHANNELS
	G_AXIBUS_WIDTH       : INTEGER RANGE 8 To 96 := 24
);
PORT (
-- Port List 
    -- Data input
    TDATA_I                       		: IN STD_LOGIC_VECTOR(G_AXIBUS_WIDTH-1 DOWNTO 0);
    
	-- Specifies the valid control signal
    TVALID_I                       		: IN STD_LOGIC;
	
	-- End-of-Frame signal
	TUSER_I								: IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    
    -- Ready signal foe target
    TREADY_O                            : OUT STD_LOGIC;
	
	-- R, G, B Data Output
	DATA_O                           	: OUT STD_LOGIC_VECTOR(G_AXIBUS_WIDTH-1 DOWNTO 0);
   
    -- Specifies the output data is valid or not
    DATA_VALID_O                       	: OUT STD_LOGIC;
    
	-- Specifies the EOF signal
	EOF_O								: OUT STD_LOGIC
	
);
END AXI4S_Target_IF;
--=================================================================================================
-- Architecture body
--=================================================================================================
ARCHITECTURE AXI4S_TAR OF AXI4S_Target_IF IS
--=================================================================================================
-- Component declarations
--=================================================================================================
--NA--
--=================================================================================================
-- Signal declarations
--=================================================================================================
--NA--	
BEGIN
--=================================================================================================
-- Top level port assignments
--=================================================================================================
DATA_O				<= TDATA_I;
DATA_VALID_O		<= TVALID_I;
EOF_O				<= TUSER_I(0);
TREADY_O            <= '1';
--=================================================================================================
-- Component Instantiations
--=================================================================================================
--NA--
END AXI4S_TAR;