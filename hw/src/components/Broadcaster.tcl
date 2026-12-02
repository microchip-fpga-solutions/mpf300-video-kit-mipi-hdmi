# Exporting core Broadcaster to TCL
# Exporting Create HDL core command for module Broadcaster
create_hdl_core -file {hdl/Broadcaster.vhd} -module {Broadcaster} -library {work} -package {}
# Exporting BIF information of  HDL core command for module Broadcaster
hdl_core_add_bif -hdl_core_name {Broadcaster} -bif_definition {AXI4Stream:AMBA:AMBA4:slave} -bif_name {AXI4Stream_Target_IF} -signal_map {\
"TVALID:TVALID_I" \
"TREADY:TREADY_O" \
"TDATA:TDATA_I" \
"TUSER:TUSER_I" }
hdl_core_add_bif -hdl_core_name {Broadcaster} -bif_definition {AXI4Stream:AMBA:AMBA4:master} -bif_name {AXI4Stream_Initiator0_IF} -signal_map {\
"TVALID:TVALID_O_0" \
"TDATA:TDATA_O_0" \
"TSTRB:TSTRB_O_0" \
"TKEEP:TKEEP_O_0" \
"TLAST:TLAST_O_0" \
"TUSER:TUSER_O_0" }
hdl_core_add_bif -hdl_core_name {Broadcaster} -bif_definition {AXI4Stream:AMBA:AMBA4:master} -bif_name {AXI4Stream_Initiator1_IF} -signal_map {\
"TVALID:TVALID_O" \
"TDATA:TDATA_O" \
"TSTRB:TSTRB_O" \
"TKEEP:TKEEP_O" \
"TLAST:TLAST_O" \
"TUSER:TUSER_O" }
