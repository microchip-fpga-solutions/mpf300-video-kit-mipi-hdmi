---------------------------------------------------------------------------------------------------------------------------
-- File Name : axi_inf_map.vhd
-- Description : Maps an AXI4-Stream interface between blocks that use different TUSER bit assignments.
--               TDATA, TVALID, TKEEP, TLAST, and TSTRB are passed through and the TUSER bits are reordered. Data valid, HSYNC,
--               VSYNC, frame end, and data trigger are also provided as native video signals.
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
ENTITY axi_inf_map IS
GENERIC(
-- Generic List
	-- Specifies the R, G, B pixel data width * G_NUM_CHANNELS
	G_AXIBUS_WIDTH       : INTEGER RANGE 8 To 96 := 24
);
PORT (
    TDATA_I                       		: IN STD_LOGIC_VECTOR(G_AXIBUS_WIDTH-1 DOWNTO 0);
    
    TVALID_I                       		: IN STD_LOGIC;
	
	TUSER_I								: IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    
 	TKEEP_I								: IN STD_LOGIC_VECTOR(2 DOWNTO 0);
   
    TLAST_I                       		: IN STD_LOGIC;

 	TSTRB_I								: IN STD_LOGIC_VECTOR(2 DOWNTO 0);

    TREADY_O                            : OUT STD_LOGIC;
	
    DATA_TRIGGER_O                       : OUT STD_LOGIC;
    
    DATA_VALID_O                       : OUT STD_LOGIC;

    HSYNC                       : OUT STD_LOGIC;

    VSYNC                       : OUT STD_LOGIC;

    FRAME_END_O                          : OUT STD_LOGIC;
    
    TDATA_O                       		: OUT STD_LOGIC_VECTOR(G_AXIBUS_WIDTH-1 DOWNTO 0);
    
    TVALID_O                       		: OUT STD_LOGIC;
	
	TUSER_O								: OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    
 	TKEEP_O								: OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
   
    TLAST_O                       		: OUT STD_LOGIC;

 	TSTRB_O								: OUT STD_LOGIC_VECTOR(2 DOWNTO 0)
	
);
END axi_inf_map;
--=================================================================================================
-- Architecture body
--=================================================================================================
ARCHITECTURE axi_inf_map OF axi_inf_map IS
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
DATA_TRIGGER_O	  <= TUSER_I(2);
FRAME_END_O       <= TUSER_I(0);
TDATA_O           <= TDATA_I;
TVALID_O          <= TVALID_I;
TUSER_O(3)        <= TUSER_I(0);
TUSER_O(2)        <= TUSER_I(1);  
TUSER_O(1)        <= TUSER_I(3);
TUSER_O(0)        <= TUSER_I(2);
TKEEP_O	          <= TKEEP_I;
TLAST_O           <= TLAST_I;
TSTRB_O	          <= TSTRB_I;
DATA_VALID_O      <= TVALID_I;
HSYNC             <= TUSER_I(1);
VSYNC             <= TUSER_I(3);

--=================================================================================================
-- Component Instantiations
--=================================================================================================

END axi_inf_map;