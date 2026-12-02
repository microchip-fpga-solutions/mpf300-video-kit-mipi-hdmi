---------------------------------------------------------------------------------------------------------------------------
-- File Name : AXI4Stream_Initiator_Broadcaster.vhd
-- Description : AXI4-Stream initiator used by the broadcaster to convert native video signals into an AXI4-Stream interface.
--               Data, data valid, end-of-frame, HSYNC, data trigger, and VSYNC are registered by one clock and packed into TUSER(3:0),
--               and TLAST is generated on the falling edge of data valid.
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
-- AXI4S_INITIATOR entity declaration
--=================================================================================================
-- Takes native video interface data and converts to AXI4S
ENTITY AXI4S_INITIATOR IS
  GENERIC(
    -- Specifies the R, G, B pixel data width
    G_DATA_WIDTH : integer range 8 to 96 := 8
    );
  PORT (
-- Port List 
-- System reset 
    RESETN_I     : IN STD_LOGIC;

    -- System clock
    SYS_CLK_I    : IN STD_LOGIC;
    
    -- R, G, B Data Input
    DATA_I       : IN STD_LOGIC_VECTOR(G_DATA_WIDTH-1 DOWNTO 0);

    -- Specifies the input data is valid or not
    DATA_VALID_I : IN STD_LOGIC;

    -- Specifies the input data is valid or not
    DATA_TRIGGER_I : IN STD_LOGIC;

    -- Specifies the EOF signal
    EOF_I        : IN STD_LOGIC;
    
    VSYNC_I      : IN STD_LOGIC;
	
	HSYNC_I      : IN STD_LOGIC;

    TUSER_O      : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);

    -- Data input
    TDATA_O      : OUT STD_LOGIC_VECTOR(G_DATA_WIDTH-1 DOWNTO 0);

    TSTRB_O      : OUT STD_LOGIC_VECTOR(G_DATA_WIDTH/8 - 1 DOWNTO 0);

    TKEEP_O      : OUT STD_LOGIC_VECTOR(G_DATA_WIDTH/8 - 1 DOWNTO 0);

    TLAST_O      : OUT STD_LOGIC;
    -- Specifies the valid control signal
    TVALID_O     : OUT STD_LOGIC

    );
END AXI4S_INITIATOR;
--=================================================================================================
-- Architecture body
--=================================================================================================
ARCHITECTURE AXI4S_INITIATOR OF AXI4S_INITIATOR IS
--=================================================================================================
-- Component declarations
--=================================================================================================
--NA--
--=================================================================================================
-- Signal declarations
--=================================================================================================
  SIGNAL s_tvalid_fe       : STD_LOGIC;
  SIGNAL s_data_valid_dly1 : STD_LOGIC;
  SIGNAL s_eof_dly1        : STD_LOGIC;
  SIGNAL s_vsync_dly1      : STD_LOGIC;
  SIGNAL s_hsync_dly1      : STD_LOGIC;
  SIGNAL s_data_dly1       : STD_LOGIC_VECTOR(G_DATA_WIDTH-1 DOWNTO 0);
  SIGNAL s_data_trigger_dly1 : STD_LOGIC;

  BEGIN
--=================================================================================================
-- Top level port assignments
--=================================================================================================
  TDATA_O             <= s_data_dly1;
  TVALID_O            <= s_data_valid_dly1;
  TLAST_O             <= s_tvalid_fe;
  TUSER_O(0)          <= s_eof_dly1;
  TUSER_O(1)		  <= s_hsync_dly1;
  TUSER_O(2)		  <= s_data_trigger_dly1;
  TUSER_O(3)          <= s_vsync_dly1;
  TSTRB_O             <= (OTHERS => '1');
  TKEEP_O             <= (OTHERS => '1');

--=================================================================================================
-- Asynchronous blocks
--=================================================================================================
  s_tvalid_fe <= s_data_valid_dly1 AND NOT(DATA_VALID_I);
--=================================================================================================
-- Synchronous blocks
--=================================================================================================
--------------------------------------------------------------------------
-- Name       : SIGNAL_DELAY
-- Description: Process to delay signal and find rising edge
--------------------------------------------------------------------------
  SIGNAL_DELAY :
  PROCESS(SYS_CLK_I, RESETN_I)
  BEGIN
    IF (RESETN_I = '0') THEN
      s_eof_dly1        <= '0';
      s_vsync_dly1      <= '0';
      s_hsync_dly1      <= '0';
      s_data_valid_dly1 <= '0';
      s_data_dly1       <= (OTHERS => '0');
      s_data_trigger_dly1 <= '0';

    ELSIF rising_edge(SYS_CLK_I) THEN
      s_data_dly1       <= DATA_I;
      s_data_valid_dly1 <= DATA_VALID_I;
      s_eof_dly1        <= EOF_I;
      s_vsync_dly1      <= VSYNC_I;
	  s_hsync_dly1      <= HSYNC_I;
      s_data_trigger_dly1 <= DATA_TRIGGER_I;
    END IF;
  END PROCESS;
--=================================================================================================
-- Component Instantiations
--=================================================================================================
--NA--
END AXI4S_INITIATOR;
