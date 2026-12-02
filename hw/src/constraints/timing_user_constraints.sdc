#Constrain TCK
create_clock -name {TCK} -period 33.33 [ get_ports { TCK } ]

create_generated_clock -name {Clocks_and_Resets_0/IN_27MHz_OUT_150MHz_50MHz/PF_CCC_C0_0/pll_inst_0/OUT0} -multiply_by 50 -divide_by 9 -source [ get_pins { Clocks_and_Resets_0/IN_27MHz_OUT_150MHz_50MHz/PF_CCC_C0_0/pll_inst_0/REF_CLK_0 } ] -phase 0 [ get_pins { Clocks_and_Resets_0/IN_27MHz_OUT_150MHz_50MHz/PF_CCC_C0_0/pll_inst_0/OUT0 } ]
create_generated_clock -name {Clocks_and_Resets_0/IN_27MHz_OUT_150MHz_50MHz/PF_CCC_C0_0/pll_inst_0/OUT1} -multiply_by 50 -divide_by 27 -source [ get_pins { Clocks_and_Resets_0/IN_27MHz_OUT_150MHz_50MHz/PF_CCC_C0_0/pll_inst_0/REF_CLK_0 } ] -phase 0 [ get_pins { Clocks_and_Resets_0/IN_27MHz_OUT_150MHz_50MHz/PF_CCC_C0_0/pll_inst_0/OUT1 } ]
create_generated_clock -name {Clocks_and_Resets_0/IN_27MHz_148p5MHz/PF_CCC_C1_0/pll_inst_0/OUT0} -multiply_by 297 -divide_by 400 -source [ get_pins { Clocks_and_Resets_0/IN_27MHz_148p5MHz/PF_CCC_C1_0/pll_inst_0/REF_CLK_0 } ] -phase 0 [ get_pins { Clocks_and_Resets_0/IN_27MHz_148p5MHz/PF_CCC_C1_0/pll_inst_0/OUT0 } ]
create_generated_clock -name {Clocks_and_Resets_0/IN_CAM_CLK_150MHz_OUT_PAL_CLK/PF_CCC_C2_0/pll_inst_0/OUT0} -multiply_by 4 -divide_by 5 -source [ get_pins { Clocks_and_Resets_0/IN_CAM_CLK_150MHz_OUT_PAL_CLK/PF_CCC_C2_0/pll_inst_0/REF_CLK_0 } ] -phase 0 [ get_pins { Clocks_and_Resets_0/IN_CAM_CLK_150MHz_OUT_PAL_CLK/PF_CCC_C2_0/pll_inst_0/OUT0 } ]
create_generated_clock -name {HDMI_CLK_clk} -divide_by 1 -source [ get_pins { Clocks_and_Resets_0/IN_27MHz_148p5MHz/PF_CCC_C1_0/pll_inst_0/OUT0 } ] -phase 0 [ get_ports { hdmi_clk } ]

set_input_delay 2 -max  -clock { CLK_IN } [ get_ports { HDMI_SCL HDMI_SDA RX CAM1_SCL CAM1_SDA CAM2_SCL CAM2_SDA } ]
set_input_delay 1 -min  -clock { CLK_IN } [ get_ports { HDMI_SCL HDMI_SDA RX CAM1_SCL CAM1_SDA CAM2_SCL CAM2_SDA } ]
set_output_delay 2 -max  -clock { CLK_IN } [ get_ports { TX CAMERA_CLK CAM1_RST CAM1_SCL CAM1_SDA CAM2_RST CAM2_SCL CAM2_SDA CAM_CLK_EN GPIO_OUT_0[0] GPIO_OUT_0[1] GPIO_OUT_0[2] GPIO_OUT_0[3] HDMI_SCL HDMI_SDA } ]
set_output_delay 1 -min  -clock { CLK_IN } [ get_ports { TX CAMERA_CLK CAM1_RST CAM1_SCL CAM1_SDA CAM2_RST CAM2_SCL CAM2_SDA CAM_CLK_EN GPIO_OUT_0[0] GPIO_OUT_0[1] GPIO_OUT_0[2] GPIO_OUT_0[3] HDMI_SCL HDMI_SDA } ]
#Setup time of 1ns and hold time of 0.7ns for HDMI signals to ADV7511 with respect to HDMI_CLK
set_output_delay 1 -max  -clock { HDMI_CLK_clk } [ get_ports { data_enable_o horz_sync_o line_valid_o vert_sync_o B_out_o[0] B_out_o[1] B_out_o[2] B_out_o[3] B_out_o[4] B_out_o[5] B_out_o[6] B_out_o[7] G_out_o[0] G_out_o[1] G_out_o[2] G_out_o[3] G_out_o[4] G_out_o[5] G_out_o[6] G_out_o[7] R_out_o[0] R_out_o[1] R_out_o[2] R_out_o[3] R_out_o[4] R_out_o[5] R_out_o[6] R_out_o[7] data_enable_o horz_sync_o vert_sync_o } ]
set_output_delay 0.7 -min  -clock { HDMI_CLK_clk } [ get_ports { data_enable_o horz_sync_o line_valid_o vert_sync_o B_out_o[0] B_out_o[1] B_out_o[2] B_out_o[3] B_out_o[4] B_out_o[5] B_out_o[6] B_out_o[7] G_out_o[0] G_out_o[1] G_out_o[2] G_out_o[3] G_out_o[4] G_out_o[5] G_out_o[6] G_out_o[7] R_out_o[0] R_out_o[1] R_out_o[2] R_out_o[3] R_out_o[4] R_out_o[5] R_out_o[6] R_out_o[7] data_enable_o horz_sync_o vert_sync_o } ]
#Manually setting clock uncertainty for global clocks; 150ps for -1.
set_clock_uncertainty -setup 0.15 [ get_clocks { Clocks_and_Resets_0/IN_CAM_CLK_150MHz_OUT_PAL_CLK/PF_CCC_C2_0/pll_inst_0/OUT0 } ]
set_clock_uncertainty -setup 0.15 [ get_clocks { IMX334_IF_TOP_0/CAM_IOD_TIP_TOP_0/PF_IOD_0/PF_CLK_DIV_FIFO/I_CDD/Y_DIV } ]
# CCC_C4_Out0
set_clock_uncertainty -setup 0.15 [ get_clocks { Clocks_and_Resets_0/IN_27MHz_OUT_150MHz_50MHz/PF_CCC_C0_0/pll_inst_0/OUT0 } ]
# CCC_C4_Out1
set_clock_uncertainty -setup 0.15 [ get_clocks { Clocks_and_Resets_0/IN_27MHz_OUT_150MHz_50MHz/PF_CCC_C0_0/pll_inst_0/OUT1 } ]
# CCC_C3_Out0
set_clock_uncertainty -setup 0.15 [ get_clocks { Clocks_and_Resets_0/IN_27MHz_148p5MHz/PF_CCC_C1_0/pll_inst_0/OUT0 } ]
set_clock_uncertainty -setup 0.15 [ get_clocks { PF_DDR4_C0_0/CCC_0/pll_inst_0/OUT0 } ]
set_clock_uncertainty -setup 0.15 [ get_clocks { PF_DDR4_C0_0/CCC_0/pll_inst_0/OUT1 } ]
set_clock_uncertainty -setup 0.15 [ get_clocks { PF_DDR4_C0_0/CCC_0/pll_inst_0/OUT2 } ]
set_clock_uncertainty -setup 0.15 [ get_clocks { PF_DDR4_C0_0/CCC_0/pll_inst_0/OUT3 } ]
# IMX CAM_IOD_TIP_TOP_1
set_clock_uncertainty -setup 0.15 [ get_clocks { IMX334_IF_TOP_0/CAM_IOD_TIP_TOP_1/PF_IOD_0/PF_CLK_DIV_FIFO/I_CDD/Y_DIV } ]
# Adding interclock uncertainity 
set_clock_uncertainty -hold 0.15 -from [ get_clocks { Clocks_and_Resets_0/IN_27MHz_OUT_150MHz_50MHz/PF_CCC_C0_0/pll_inst_0/OUT0 } ] -to [ get_clocks { Clocks_and_Resets_0/IN_27MHz_OUT_150MHz_50MHz/PF_CCC_C0_0/pll_inst_0/OUT1 } ]
set_clock_uncertainty -hold 0.15 -from [ get_clocks { Clocks_and_Resets_0/IN_27MHz_OUT_150MHz_50MHz/PF_CCC_C0_0/pll_inst_0/OUT1 } ] -to [ get_clocks { Clocks_and_Resets_0/IN_27MHz_OUT_150MHz_50MHz/PF_CCC_C0_0/pll_inst_0/OUT0 } ]
set_clock_groups -name {clk_grp_cam_ccc_c1o0} -asynchronous -group [ get_clocks { Clocks_and_Resets_0/IN_27MHz_148p5MHz/PF_CCC_C1_0/pll_inst_0/OUT0 } ] -group [ get_clocks { PF_DDR4_C0_0/CCC_0/pll_inst_0/OUT1 } ]
#27MHZ On-board CLK_IN is an independent clock domain and does not have any CDC path
set_clock_groups -name {clk_grp_clk_in} -asynchronous -group [ get_clocks { CLK_IN } ]
set_clock_groups -name {clk_grp_cam1_clk} -asynchronous -group [ get_clocks { CAM1_RX_CLK_P } ]
set_clock_groups -name {clk_grp_cam2_clk} -asynchronous -group [ get_clocks { CAM2_RX_CLK_P } ]
set_clock_groups -name {clk_grp_jtag_tck} -asynchronous -group [ get_clocks { TCK } ]
set_clock_groups -name {clk_grp_miv_ddr4_uart} -asynchronous -group [ get_clocks { Clocks_and_Resets_0/IN_27MHz_OUT_150MHz_50MHz/PF_CCC_C0_0/pll_inst_0/OUT1 } ]
set_clock_groups -name {hdmi_rx_clk_grp_r} -asynchronous -group [ get_clocks { HDMI/PF_XCVR_ERM_C0_0/I_XCVR/LANE3/RX_CLK_R } ]
set_clock_groups -name {hdmi_rx_clk_grp_g} -asynchronous -group [ get_clocks { HDMI/PF_XCVR_ERM_C0_0/I_XCVR/LANE2/RX_CLK_R } ]
set_clock_groups -name {hdmi_rx_clk_grp_b} -asynchronous -group [ get_clocks { HDMI/PF_XCVR_ERM_C0_0/I_XCVR/LANE1/RX_CLK_R } ]
set_clock_groups -name {hdmi_rx_clk_grp_new} -asynchronous -group [ get_clocks { HDMI/PF_XCVR_ERM_C0_0/I_XCVR/LANE0/RX_CLK_R } ]
##IMX
set_clock_groups -name {clk_grp_imx_ccc} -asynchronous -group [ get_clocks { Clocks_and_Resets_0/IN_CAM_CLK_150MHz_OUT_PAL_CLK/PF_CCC_C2_0/pll_inst_0/OUT0 } ]
set_clock_groups -name {clk_grp_cam_ccc_ydiv0} -asynchronous -group [ get_clocks { IMX334_IF_TOP_0/CAM_IOD_TIP_TOP_0/PF_IOD_0/PF_CLK_DIV_FIFO/I_CDD/Y_DIV } ]
set_clock_groups -name {clk_grp_cam_ccc_ydiv1} -asynchronous -group [ get_clocks { IMX334_IF_TOP_0/CAM_IOD_TIP_TOP_1/PF_IOD_0/PF_CLK_DIV_FIFO/I_CDD/Y_DIV } ]
##CCC
set_clock_groups -name {clk_grp_edid_ccc_c0o0} -asynchronous -group [ get_clocks { Clocks_and_Resets_0/IN_27MHz_OUT_150MHz_50MHz/PF_CCC_C0_0/pll_inst_0/OUT0 } ]
##DDR
set_clock_groups -name {clk_grp_cam_ddr_o1} -asynchronous -group [ get_clocks { PF_DDR4_C0_0/CCC_0/pll_inst_0/OUT1 } ]
set_clock_groups -name {clk_grp_cam_ddr_o2} -asynchronous -group [ get_clocks { PF_DDR4_C0_0/CCC_0/pll_inst_0/OUT2 } ]
set_clock_groups -name {clk_grp_cam_ddr_o0} -asynchronous -group [ get_clocks { PF_DDR4_C0_0/CCC_0/pll_inst_0/OUT0 } ]
set_clock_groups -name {clk_grp_cam_ddr_o3} -asynchronous -group [ get_clocks { PF_DDR4_C0_0/CCC_0/pll_inst_0/OUT3 } ]
set_clock_groups -name {HDMI_TX_R} -asynchronous -group [ get_clocks { HDMI/PF_XCVR_ERM_C0_0/I_XCVR/LANE1/TX_CLK_R } ]
set_clock_groups -name {HDMI_TX_G} -asynchronous -group [ get_clocks { HDMI/PF_XCVR_ERM_C0_0/I_XCVR/LANE2/TX_CLK_R } ]
set_clock_groups -name {HDMI_TX_B} -asynchronous -group [ get_clocks { HDMI/PF_XCVR_ERM_C0_0/I_XCVR/LANE3/TX_CLK_R } ]
set_clock_groups -name {HDMI_CLK} -asynchronous -group [ get_clocks { HDMI/PF_XCVR_ERM_C0_0/I_XCVR/LANE0/TX_CLK_R } ]
