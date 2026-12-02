---------------------------------------------------------------------------------------------------------------------------
-- File Name : AXI4Stream_Target_Broadcaster.vhd
-- Description : AXI4-Stream target used by the broadcaster to convert an AXI4-Stream interface into native video signals.
--               It unpacks end-of-frame, HSYNC, data trigger, and VSYNC from TUSER(3:0), passes data and data valid through,
--               and holds TREADY high.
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
-- AXI4S_TARGET entity declaration
--=================================================================================================
ENTITY AXI4S_TARGET IS
  GENERIC(
    -- Specifies the R, G, B pixel data width
    G_DATA_WIDTH : INTEGER RANGE 8 to 96 := 8
    );
  PORT (
-- Port List 
    -- Data input
    TDATA_I      : IN STD_LOGIC_VECTOR(G_DATA_WIDTH-1 DOWNTO 0);

    -- Specifies the valid control signal
    TVALID_I     : IN STD_LOGIC;
    
    -- Specifies Ready signal
    TREADY_O     : OUT STD_LOGIC;
    
    --Specifies User defined signals
    TUSER_I      : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    
    -- vsync signal
    VSYNC_O      : OUT STD_LOGIC;
	
    -- hsync signal
	HSYNC_O      : OUT STD_LOGIC; 
    
    -- R, G, B Data Output
    DATA_O       : OUT STD_LOGIC_VECTOR(G_DATA_WIDTH-1 DOWNTO 0);

    -- Specifies the output data is valid or not
    DATA_TRIGGER_O : OUT STD_LOGIC;

    -- Specifies the output data is valid or not
    DATA_VALID_O : OUT STD_LOGIC;

    -- Specifies the EOF signal
    EOF_O        : OUT STD_LOGIC

    );
END AXI4S_TARGET;
--=================================================================================================
-- Architecture body
--=================================================================================================
ARCHITECTURE AXI4S_TARGET OF AXI4S_TARGET IS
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
  DATA_O         <= TDATA_I;
  DATA_VALID_O   <= TVALID_I;
  EOF_O          <= TUSER_I(0);
  HSYNC_O        <= TUSER_I(1);
  DATA_TRIGGER_O <= TUSER_I(2); 
  VSYNC_O        <= TUSER_I(3);
  TREADY_O       <= '1';
--=================================================================================================
-- Component Instantiations
--=================================================================================================
--NA--
END AXI4S_TARGET;
