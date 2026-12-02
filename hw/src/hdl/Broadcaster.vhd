---------------------------------------------------------------------------------------------------------------------------
-- File Name : Broadcaster.vhd
-- Description : Broadcasts one AXI4-Stream video input to two identical AXI4-Stream outputs.
--               An AXI4S_TARGET instance converts the input to native video signals, and two AXI4S_INITIATOR instances
--               regenerate the two output streams.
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
-- Broadcaster entity declaration
--=================================================================================================
ENTITY Broadcaster IS
GENERIC(
-- Generic List
	-- Specifies the R, G, B pixel data width
	G_DATA_WIDTH         : INTEGER RANGE 8 To 96 := 8
);
PORT (
-- Port List      
    RESETN_I							: IN STD_LOGIC;
	
	SYS_CLK_I							: IN STD_LOGIC;

    TVALID_I                      		: IN STD_LOGIC;
	
	TUSER_I                         	: IN STD_LOGIC_VECTOR(3 DOWNTO 0);
	
	TDATA_I                             : IN STD_LOGIC_VECTOR(G_DATA_WIDTH-1 DOWNTO 0);
	
	TREADY_O                       		: OUT STD_LOGIC;
	
	TDATA_O                       		: OUT STD_LOGIC_VECTOR(G_DATA_WIDTH-1 DOWNTO 0);
	
	TDATA_O_0                      		: OUT STD_LOGIC_VECTOR(G_DATA_WIDTH-1 DOWNTO 0);
	    
	TLAST_O                       		: OUT STD_LOGIC;
	
	TLAST_O_0                     		: OUT STD_LOGIC;
	
	TSTRB_O								: OUT STD_LOGIC_VECTOR(G_DATA_WIDTH/8-1 DOWNTO 0);
	
	TSTRB_O_0							: OUT STD_LOGIC_VECTOR(G_DATA_WIDTH/8-1 DOWNTO 0);
	
	TKEEP_O								: OUT STD_LOGIC_VECTOR(G_DATA_WIDTH/8-1 DOWNTO 0);
	
	TKEEP_O_0							: OUT STD_LOGIC_VECTOR(G_DATA_WIDTH/8-1 DOWNTO 0);
	
	TUSER_O                       		: OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
	
	TUSER_O_0                         	: OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
	
	TVALID_O_0                      	: OUT STD_LOGIC;
	
    TVALID_O                       		: OUT STD_LOGIC
    
);
END Broadcaster;
--=================================================================================================
-- Architecture body
--=================================================================================================
ARCHITECTURE Broadcaster OF Broadcaster IS

--=================================================================================================
-- Component declarations
--=================================================================================================
COMPONENT AXI4S_TARGET
  GENERIC(
    G_DATA_WIDTH : INTEGER RANGE 8 to 96 := 8
    );
		PORT(
			TVALID_I                       		: IN STD_LOGIC;
			TDATA_I                       		: IN STD_LOGIC_VECTOR(G_DATA_WIDTH-1 DOWNTO 0);
			TUSER_I                       		: IN STD_LOGIC_VECTOR(3 DOWNTO 0);
			TREADY_O							: OUT STD_LOGIC;
            VSYNC_O                             : OUT STD_LOGIC;
	        HSYNC_O                             : OUT STD_LOGIC;
			EOF_O                               : OUT STD_LOGIC;
			DATA_VALID_O						: OUT STD_LOGIC;
			DATA_TRIGGER_O						: OUT STD_LOGIC;
			DATA_O                 			    : OUT STD_LOGIC_VECTOR(G_DATA_WIDTH-1 DOWNTO 0)
			);
END COMPONENT;

COMPONENT AXI4S_INITIATOR
	GENERIC(
		G_DATA_WIDTH : INTEGER RANGE 8 To 96 := 8
		);
		PORT(
			RESETN_I 			: IN STD_LOGIC;
			SYS_CLK_I 			: IN STD_LOGIC;
			DATA_I    			: IN STD_LOGIC_VECTOR(G_DATA_WIDTH-1 DOWNTO 0);
			DATA_VALID_I 		: IN STD_LOGIC;
			DATA_TRIGGER_I 		: IN STD_LOGIC;
			EOF_I 				: IN STD_LOGIC;
            VSYNC_I            	: IN STD_LOGIC;
	        HSYNC_I            	: IN STD_LOGIC;
			TUSER_O 			: OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
			TDATA_O 			: OUT STD_LOGIC_VECTOR(G_DATA_WIDTH-1 DOWNTO 0);
			TSTRB_O 			: OUT STD_LOGIC_VECTOR(G_DATA_WIDTH/8 - 1 DOWNTO 0);
			TKEEP_O 			: OUT STD_LOGIC_VECTOR(G_DATA_WIDTH/8 - 1 DOWNTO 0);
			TLAST_O  			: OUT STD_LOGIC;
			TVALID_O 			: OUT STD_LOGIC
			);
END COMPONENT;
--=================================================================================================
-- Signal declarations
--=================================================================================================	
SIGNAL s_data		: STD_LOGIC_VECTOR(G_DATA_WIDTH-1 DOWNTO 0);
SIGNAL s_data_valid : STD_LOGIC;
SIGNAL s_eof		: STD_LOGIC;
SIGNAL s_vsync		: STD_LOGIC;
SIGNAL s_hsync		: STD_LOGIC;
SIGNAL s_data_trigger : STD_LOGIC;


BEGIN
--=================================================================================================
-- Top level output port assignments
--=================================================================================================
--NA--
--=================================================================================================
-- Generate blocks
--=================================================================================================
--NA--
--=================================================================================================
-- Asynchronous blocks
--=================================================================================================
--NA--
--=================================================================================================
-- Synchronous blocks
--=================================================================================================
--NA--	
--=================================================================================================
-- Component Instantiations
--=================================================================================================
--=============================================
-- Instance TARGET
--=============================================
Target_INST: AXI4S_TARGET
GENERIC MAP(
	G_DATA_WIDTH => G_DATA_WIDTH
)
PORT MAP(
	TDATA_I			=>	TDATA_I,
	TVALID_I    	=>	TVALID_I,
    TUSER_I     	=>	TUSER_I,
	TREADY_O    	=>  TREADY_O,
    VSYNC_O         =>  s_vsync,
    HSYNC_O         =>  s_hsync,
    DATA_O			=>	s_data,
    EOF_O       	=>	s_eof,
    DATA_TRIGGER_O	=>	s_data_trigger,
    DATA_VALID_O 	=>	s_data_valid
	);

--=============================================
-- Instance INITIATOR0
--=============================================
INITIATOR0_INST: AXI4S_INITIATOR
GENERIC MAP(
	G_DATA_WIDTH => G_DATA_WIDTH
)
PORT MAP(
    RESETN_I		=>  RESETN_I,
	SYS_CLK_I		=>  SYS_CLK_I,
	DATA_VALID_I	=>	s_data_valid,
	DATA_TRIGGER_I	=>	s_data_trigger,
    EOF_I 	     	=>	s_eof,
    DATA_I       	=>	s_data,
    VSYNC_I         =>  s_vsync,
    HSYNC_I         =>  s_hsync,
    TDATA_O      	=>	TDATA_O_0,
    TLAST_O      	=>	TLAST_O_0,
    TSTRB_O			=>	TSTRB_O_0,
    TKEEP_O			=>	TKEEP_O_0,
    TUSER_O      	=>	TUSER_O_0,
    TVALID_O     	=>	TVALID_O_0
	);

--=============================================
-- Instance INITIATOR1
--=============================================
INITIATOR1_INST: AXI4S_INITIATOR
GENERIC MAP(
	G_DATA_WIDTH => G_DATA_WIDTH
)
PORT MAP(
    RESETN_I		=>  RESETN_I,
	SYS_CLK_I		=>  SYS_CLK_I,
	DATA_VALID_I	=>	s_data_valid,
    EOF_I 	     	=>	s_eof,
	DATA_TRIGGER_I	=>	s_data_trigger,
    DATA_I       	=>	s_data,
    VSYNC_I         =>  s_vsync,
    HSYNC_I         =>  s_hsync,
    TDATA_O      	=>	TDATA_O,
    TLAST_O      	=>	TLAST_O,
    TSTRB_O			=>	TSTRB_O,
    TKEEP_O			=>	TKEEP_O,
    TUSER_O      	=>	TUSER_O,
    TVALID_O     	=>	TVALID_O
	);
END Broadcaster;