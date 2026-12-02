---------------------------------------------------------------------------------------------------------------------------
-- File Name : ram2port.vhd
-- Description : Simple dual-port RAM with separate write and read clocks and configurable address and data widths.
--               Data is written on the write clock when write enable is high and read using a registered read address.
--               The memory is mapped to LSRAM.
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
USE IEEE.NUMERIC_STD.ALL;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;
--USE IEEE.STD_LOGIC_ARITH.ALL;

--=================================================================================================
-- ram2port entity declaration
--=================================================================================================
ENTITY ram2port IS
GENERIC(
-- Generic list
    -- Video format selection
    g_BUFF_AWIDTH   : INTEGER := 10;
    g_DWIDTH       	: INTEGER := 64
);
PORT(
-- Port list
    -- Read and Write clocks
    wclock_i                            : IN STD_LOGIC;
	rclock_i							: IN STD_LOGIC;
	--Write Enable
	we_i                           		: IN STD_LOGIC;
	--Read and Write Addresses
	rd_addr_i							: IN STD_LOGIC_VECTOR(g_BUFF_AWIDTH-1 DOWNTO 0);
	wr_addr_i							: IN STD_LOGIC_VECTOR(g_BUFF_AWIDTH-1 DOWNTO 0);
	--Write data input
    wr_data_i                           : IN STD_LOGIC_VECTOR(g_DWIDTH-1 DOWNTO 0);
	--Read data outputs
	rd_data_o							: OUT STD_LOGIC_VECTOR(g_DWIDTH-1 DOWNTO 0)
	
);
END ram2port;

--=================================================================================================
-- ram2port architecture body
--=================================================================================================

ARCHITECTURE ram2port OF ram2port IS

--=================================================================================================
-- Component declarations
--=================================================================================================
--NA

--=================================================================================================
-- Signal declarations
--=================================================================================================
type mem_type is array ((2**g_BUFF_AWIDTH)-1 downto 0) of std_logic_vector (g_DWIDTH-1 downto 0);
SIGNAL rd_addr_reg		: STD_LOGIC_VECTOR(g_BUFF_AWIDTH-1 DOWNTO 0);
SIGNAL ram				: mem_type;
--=================================================================================================
-- Synthesis Attributes
--=================================================================================================
attribute syn_ramstyle : string;
attribute syn_ramstyle of  ram : signal is "lsram";
BEGIN
--=================================================================================================
-- Top level output port assignments
--=================================================================================================
rd_data_o	<= ram(to_integer(unsigned(rd_addr_reg)));
--=================================================================================================
-- Synchronous blocks
--=================================================================================================
--------------------------------------------------------------------------
-- Name       : WRITE_PROC
-- Description: Process writes data into RAM
--------------------------------------------------------------------------
WRITE_PROC:
	PROCESS(wclock_i)
	BEGIN
		IF(rising_edge(wclock_i))THEN
			IF (we_i = '1') THEN
				ram(to_integer(unsigned(wr_addr_i))) <= wr_data_i;
			END IF;
		END IF;
	END PROCESS;
	
--------------------------------------------------------------------------
-- Name       : READ_PROC
-- Description: Process reads data from RAM
--------------------------------------------------------------------------
READ_PROC:
	PROCESS(rclock_i)
	BEGIN
		IF(rising_edge(rclock_i))THEN
			rd_addr_reg	<= rd_addr_i;
		END IF;
	END PROCESS;

--=================================================================================================
-- Component Instantiations
--==========================================================
--NA	
END ram2port;
