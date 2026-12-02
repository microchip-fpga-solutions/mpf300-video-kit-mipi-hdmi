# Exporting Component Description of Display_Controller_C2 to TCL
# Family: PolarFire
# Part Number: MPF300T-1FCG1152E
# Create and Configure the core component Display_Controller_C2
create_and_configure_core -core_vlnv Microchip:SolutionCore:Display_Controller:$Display_Controllerver -component_name {Display_Controller_C2} -params {\
"g_ENABLE_EXT_SYNC:1"  \
"g_AXI4STREAM_INTERFACE:1"  \
"g_CONFIGURATION_INTERFACE:0"  \
"g_HSYNC_POLARITY:0"  \
"g_PIXELS_DATA_WIDTH:96"  \
"g_PIXELS_PER_CLK:4"  \
"g_STROBE_EN:0"  \
"g_VIDEO_DISPLAY_METHOD:0"  \
"g_VIDEO_RESOLUTION:2"  \
"g_VIDEO_TIMINGS:0"  \
"g_VSYNC_POLARITY:0"   }

# Exporting Component Description of Display_Controller_C2 to TCL done
