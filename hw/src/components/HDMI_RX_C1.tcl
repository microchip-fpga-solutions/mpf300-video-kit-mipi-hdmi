# Exporting Component Description of HDMI_RX_C1 to TCL
# Family: PolarFire
# Part Number: MPF300T-1FCG1152E
# Create and Configure the core component HDMI_RX_C1
create_and_configure_core -core_vlnv Microchip:SolutionCore:HDMI_RX:$HDMI_RXver -component_name {HDMI_RX_C1} -params {\
"G_4K60_SUPPORT:0"  \
"G_AUDIO_CHANNEL:2"  \
"g_bits_per_component:8"  \
"g_COLOR_FORMAT:0"  \
"G_FORMAT_AUDIO:1"  \
"G_FORMAT_VIDEO:1"  \
"g_PIXELS_PER_CLK:1"   }
# Exporting Component Description of HDMI_RX_C1 to TCL done
