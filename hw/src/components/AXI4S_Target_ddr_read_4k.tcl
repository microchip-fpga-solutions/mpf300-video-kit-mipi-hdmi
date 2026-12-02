# Exporting core AXI4S_Target_ddr_read_4k to TCL
# Exporting Create HDL core command for module AXI4S_Target_ddr_read_4k
create_hdl_core -file {hdl/AXI4Stream_Target_ddr_read_4k.vhd} -module {AXI4S_Target_ddr_read_4k} -library {work} -package {}
# Exporting BIF information of  HDL core command for module AXI4S_Target_ddr_read_4k
hdl_core_add_bif -hdl_core_name {AXI4S_Target_ddr_read_4k} -bif_definition {AXI4Stream:AMBA:AMBA4:slave} -bif_name {AXI4Stream_Target_IF} -signal_map {\
"TREADY:TREADY_O" \
"TUSER:TUSER_I" }
