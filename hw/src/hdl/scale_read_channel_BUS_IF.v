//---------------------------------------------------------------------------------------------------------------------------
/*
File Name : scale_read_channel_BUS_IF.v
Description : Bus interface wrapper that connects the DDR read controller to an AXI arbiter read channel.
              It maps the read request, read start address, and beats to read to the arbiter, and returns the read acknowledge,
              read data, data valid, and read done signals.
Targeted device : Microchip FPGAs.
Author : Solutions Team.
© [2026] Microchip Technology Inc. and its subsidiaries
Subject to your compliance with the terms and conditions of the license agreement accompanying
this software, you may use this Microchip software and any derivatives exclusively with Microchip products.
You are responsible for complying with third party license terms applicable to your use of
third party software (including open source software) that may accompany this Microchip software.
SOFTWARE IS “AS IS.” NO WARRANTIES, WHETHER EXPRESS, IMPLIED OR STATUTORY, APPLY TO THIS SOFTWARE,
INCLUDING ANY IMPLIED WARRANTIES OF NON-INFRINGEMENT, MERCHANTABILITY, OR FITNESS FOR A PARTICULAR PURPOSE.
IN NO EVENT WILL MICROCHIP BE LIABLE FOR ANY INDIRECT, SPECIAL, PUNITIVE, INCIDENTAL OR CONSEQUENTIAL LOSS, DAMAGE,
COST OR EXPENSE OF ANY KIND WHATSOEVER RELATED TO THE SOFTWARE, HOWEVER CAUSED, EVEN IF MICROCHIP HAS BEEN ADVISED
OF THE POSSIBILITY OR THE DAMAGES ARE FORESEEABLE. TO THE FULLEST EXTENT ALLOWED BY LAW, MICROCHIP’S TOTAL LIABILITY
ON ALL CLAIMS RELATED TO THE SOFTWARE WILL NOT EXCEED AMOUNT OF FEES, IF ANY, YOU PAID DIRECTLY TO MICROCHIP FOR THIS
SOFTWARE.
****************************************************************************************************************************/

//`timescale <time_units> / <precision>

module scale_read_channel_BUS_IF#(
	parameter g_DDR_AXI_DWIDTH_I	= 512
  )
  ( 

input from_AXI_ARBT_ARREADY_I,
input [g_DDR_AXI_DWIDTH_I - 1 :0] from_AXI_ARBT_RDATA_I,
input from_AXI_ARBT_RVALID_I,
input from_AXI_ARBT_BUSER_I,


output [31:0] to_AXI_ARBT_ARADDR_I,
output  [7:0] to_AXI_ARBT_ARSIZE_I,
output        to_AXI_ARBT_ARVALID_I,  

output DDR_READ_SCALE_read_ackn,
output [g_DDR_AXI_DWIDTH_I - 1 :0] DDR_SCALE_READ_wdata,
output DDR_READ_SCALE_ddr_data_valid,
output DDR_READ_SCALE_read_done,

input [31:0] DDR_READ_SCALE_read_start_addr,
input  [7:0] DDR_READ_SCALE_beats_to_read,
input        DDR_READ_SCALE_read_req  

);



assign  DDR_READ_SCALE_read_ackn            =   from_AXI_ARBT_ARREADY_I              ;
assign  DDR_SCALE_READ_wdata              =       from_AXI_ARBT_RDATA_I          ;
assign  DDR_READ_SCALE_ddr_data_valid            =     from_AXI_ARBT_RVALID_I            ;
assign  DDR_READ_SCALE_read_done            =  from_AXI_ARBT_BUSER_I               ;
assign  to_AXI_ARBT_ARADDR_I           =  DDR_READ_SCALE_read_start_addr               ;
assign  to_AXI_ARBT_ARSIZE_I          =     DDR_READ_SCALE_beats_to_read           ;
assign  to_AXI_ARBT_ARVALID_I           =    DDR_READ_SCALE_read_req             ;

endmodule

