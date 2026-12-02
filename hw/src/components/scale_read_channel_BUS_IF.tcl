# Exporting core scale_read_channel_BUS_IF to TCL
# Exporting Create HDL core command for module scale_read_channel_BUS_IF
create_hdl_core -file {hdl/scale_read_channel_BUS_IF.v} -module {scale_read_channel_BUS_IF} -library {work} -package {}
# Exporting BIF information of  HDL core command for module scale_read_channel_BUS_IF
hdl_core_add_bif -hdl_core_name {scale_read_channel_BUS_IF} -bif_definition {AXI4:AMBA:AMBA4:mirroredSlave} -bif_name {Scale_read_channel} -signal_map {\
"BUSER:from_AXI_ARBT_BUSER_I" \
"RVALID:from_AXI_ARBT_RVALID_I" \
"RDATA:from_AXI_ARBT_RDATA_I" \
"ARREADY:from_AXI_ARBT_ARREADY_I" \
"ARVALID:to_AXI_ARBT_ARVALID_I" \
"ARADDR:to_AXI_ARBT_ARADDR_I" \
"ARSIZE:to_AXI_ARBT_ARSIZE_I" }
