# Exporting core AXI4S_Initiator_IF to TCL
# Exporting Create HDL core command for module AXI4S_Initiator_IF
create_hdl_core -file {hdl/AXI4S_Initiator_IF.vhd} -module {AXI4S_Initiator_IF} -library {work} -package {}
# Exporting BIF information of  HDL core command for module AXI4S_Initiator_IF
hdl_core_add_bif -hdl_core_name {AXI4S_Initiator_IF} -bif_definition {AXI4Stream:AMBA:AMBA4:master} -bif_name {AXI4S_Initiator_IF} -signal_map {\
"TVALID:TVALID_O" \
"TDATA:TDATA_O" \
"TSTRB:TSTRB_O" \
"TKEEP:TKEEP_O" \
"TLAST:TLAST_O" \
"TUSER:TUSER_O" }
