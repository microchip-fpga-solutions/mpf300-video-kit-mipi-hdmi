# Microchip PolarFire® FPGA 4K Dual Camera Video Kit Design

## Introduction

This repository contains the reference design for the PolarFire Video Kit’s 4K dual-camera demonstration. It captures and displays live video from two cameras at up to 4K resolution and 30 fps. 
The design supports Picture-in-Picture, HDMI video pass-through, and Full HD and 4K display outputs - Image-processing features include Bayer-to-RGB conversion, gamma correction, defective-pixel correction, edge detection, and histogram viewing. A graphical user interface lets users control video settings such as contrast, brightness, color balance, and PIP transparency.

The solution is implemented using Microchip's Libero® SoC Design Suite, providing a robust environment for hardware design, integration and customization.

## Table of Contents

- [Introduction](#introduction)
- [Table of Contents](#table-of-contents)
- [Features](#features)
- [Design Architecture](#design-architecture)
- [Demo Requirements](#demo-requirements)
- [Demo Prerequisites](#demo-prerequisites)
- [Installing the Demo GUI](#installing-the-demo-gui)
- [Setting Up the Demo](#setting-up-the-demo)
  - [Setting up the Hardware Demo](#setting-up-the-hardware-demo)
- [Running the Demo](#running-the-demo)
  - [Checking HDMI Passthrough](#checking-hdmi-passthrough)
- [Functional Description](#functional-description)
  - [IP Configurations](#ip-configurations)
  - [I/O Ports](#io-ports)
  - [Clocking Structure](#clocking-structure)
  - [Reset Structure](#reset-structure)
- [Resource Utilization](#resource-utilization)  
- [Appendix A: Running the Tcl Script](#appendix-a-running-the-tcl-script)
- [Appendix B: Programming with FlashPro Express](#appendix-b-programming-with-flashpro-express)
- [Appendix C: Troubleshooting Guide](#appendix-c-troubleshooting-guide)
- [Documentation and Support](#documentation-and-support)
- [Glossary](#glossary)

---

## Features

  - Live video capture from two 4K camera sensors at **30 fps** through MIPI CSI-2 RX
  - Color Filter Array (CFA) to Red, Green, Blue (RGB) conversion
  - Dual display controllers with **1920 × 1080 at 60 Hz** and **3840 × 2160 at 30 Hz** outputs
  - Picture-in-Picture (PIP) with alpha blending
  - 4K image panning through the 1920 × 1080 output on the HDMI 1.4 TX port
  - **1080p** video input through the HDMI 2.0 RX port
  - **4K** video output through the HDMI 2.0 TX port
  - Defective pixel correction and edge detection
  - Image enhancements such as contrast, brightness, color balance, and gamma correction
  - Histogram plot of live video

---

## Design Architecture

Dual 4K cameras send video through MIPI CSI-2 RX decoders into the image-processing pipeline.
The pipeline performs Bayer interpolation, gamma correction, histogram equalization, and image enhancement. Processed frames are stored in DDR and read by display controllers for output. Full HD HDMI provides pip at 1080p60; HDMI 2.0 outputs 4K at 30 fps 


<p align="center">
<img src="Images/Camera_4K_PIP-Diagram.png" alt="High-Level PolarFire 4K Dual Camera Block Diagram" width="700">
</p>
<p align="center"><b>Figure 1: High-Level PolarFire 4K Dual Camera Block Diagram</b></p>

## Demo Requirements

The following table lists the hardware and software requirements for running the demo:

<div align="center">
<p><b>Table 1: Demo Requirements</b></p>

| Category | Requirement | Description |
|----------|-------------|-------------|
| Hardware | PolarFire FPGA Video Kit | [MPF300-VIDEO-KIT-NS](https://www.microchip.com/en-us/development-tool/MPF300-VIDEO-KIT-NS): PolarFire Video and Imaging board with MPF300T-1FCG1152E device |
| Hardware | Dual Camera Sensor Board | VIDEO-DC-DUALCAM, included in the kit |
| Hardware | USB Cable | USB 2.0 A male to mini-B cable used for FPGA programming and GUI connection |
| Hardware | HDMI Monitor (Full HD) | 1920 × 1080 resolution at 60 Hz, for the HDMI 1.4 TX port |
| Hardware | HDMI Monitor (4K) | 4K resolution monitor, for the HDMI 2.0 TX port |
| Hardware | HDMI Cables | Two HDMI cables for the monitors, plus one additional HDMI male-to-male cable for HDMI passthrough |
| Hardware | HDMI Video Source (optional) | HDMI output device, such as a laptop, set to 1920 × 1080 at 60 Hz, for HDMI passthrough |
| Hardware | Power Adapter | 12 V power pack/AC adapter, included in the kit |
| Software | FlashPro Express | [FlashPro Express](https://www.microchip.com/en-us/products/fpgas-and-plds/fpga-and-soc-design-tools/programming-and-debug/lab) (installed with `Program_Debug_vxx.x_win.exe`) used to program the supplied job file. |
| Software | Microchip FPGA_GUI_Pack | Includes the run-time engine and drivers required to run the Microchip FPGA demo GUIs. |
| Software | Libero® SoC Design Suite | [Libero® SoC Design Suite](https://www.microchip.com/en-us/products/fpgas-and-plds/fpga-and-soc-design-tools/fpga/libero-software-later-versions) used to open, modify, and rebuild the design. |

</div>

---

## Demo Prerequisites

Before you start the demo, ensure that the following components are installed:

1. Download the packaged archive `mpf300-video-kit-mipi-hdmi_vxxxx.x_job.zip` for this release from the release assets of this repo. It contains the .job file, which includes the FPGA bitstream used with FlashPro Express. See [Appendix B: Programming with FlashPro Express](#appendix-b-programming-with-flashpro-express).
2. To rebuild the design from source, use the Tcl scripts provided in the [hw/](hw/) folder. See [Appendix A: Running the Tcl Script](#appendix-a-running-the-tcl-script).
3. Download and install FlashPro Express to program the device from the [Lab Programming and Debug Tools](https://www.microchip.com/en-us/products/fpgas-and-plds/fpga-and-soc-design-tools/programming-and-debug/lab) webpage.
4. Download and install the Libero® SoC Design Suite from [Libero SoC Software Downloads](https://www.microchip.com/en-us/products/fpgas-and-plds/fpga-and-soc-design-tools/fpga/libero-software-later-versions).
5. Download the packaged archive `mpf300-video-kit-mipi-hdmi_vxxxx.x_gui.zip` . This pack includes the necessary run-time engine and drivers for the operation of the Microchip
6. Install the Microchip FPGA_GUI_Pack (`mpf300-video-kit-mipi-hdmi_vxxxx.x_gui\setup`)

> **Important:** The Libero SoC version and complete IP-core version list validated for each release are documented in the release notes on the GitHub Releases page.

---

## Installing the Demo GUI

To install the GUI, perform the following steps:

1. Extract the contents of the `mpf300-video-kit-mipi-hdmi_vxxxx.x_gui.zip` file.
2. Run the `setup.exe` file with admin rights and follow the on-screen instructions.

The Video Control GUI is now ready for use.

> **Important:** At the end of the installation, you may be prompted to download and install the FPGA_GUI_Pack, if it is not already available on your system. For any queries encountered while running the installer, contact [Microchip Technical Support](https://www.microchip.com/en-us/support).

---

## Setting Up the Demo

Setting up the demo involves the following steps:
- Setting up the Hardware
- Programming the FPGA Device - see [Appendix B: Programming with FlashPro Express](#appendix-b-programming-with-flashpro-express)

### Setting up the Hardware

The following figure shows the PolarFire FPGA Video Kit hardware setup:

<p align="center">
<img src="Images/PolarFire_Video_Kit.png" alt="PolarFire FPGA Video Kit Hardware Setup" width="700">
</p>
<p align="center"><b>Figure 2: Hardware Setup</b></p>

For setting up the hardware, perform the following steps:

1. Gently insert the **dual camera sensor module** into the **J38** interface on the video kit.
2. Connect the **Full HD HDMI monitor** to **J2**, the HDMI 1.4 TX port.
3. Connect the **4K HDMI monitor** to **J1**, the HDMI 2.0 TX port.
4. Connect the host PC to the video kit at **J12** using the **USB mini cable**.
5. Connect the **12 V power supply** to **J20**.
6. Ensure that the jumpers are set as listed in [Table 2](#jumper-and-switch-settings). For more details, see the "Jumper Settings" section of the [UG0856: PolarFire FPGA Video Kit User Guide](https://ww1.microchip.com/downloads/aemDocuments/documents/FPGA/ProductDocuments/UserGuides/PolarFire_FPGA_Video_Kit_UG0856_V2.pdf).
7. Turn on both HDMI monitors.
8. Power on the board using the **SW4** slide switch.
9. Program the FPGA device. See [Appendix B: Programming with FlashPro Express](#appendix-b-programming-with-flashpro-express).

#### Jumper and Switch Settings

The following table lists the jumper and switch settings for the PolarFire FPGA Video Kit:

<div align="center">
<p><b>Table 2: Jumper and Switch Settings</b></p>

| Jumper | Default Position | Functionality |
|--------|------------------|---------------|
| J15 | Open | SPI Target and Initiator mode selection. Default: SPI Initiator |
| J17 | Open | 100K PD for TRSTn. Default: 1K PD is connected |
| J19 | Pin 1 and 2 | Default: XCVR_VREF is connected to GND |
| J28 | Pin 1 and 2 | Default: Programming through the FTDI |
| J24 | Pin 2 and 4 | Default: VDDAUX4 voltage is set to 3V3 |
| J25 | Pin 5 and 6 | Default: Bank4 voltage is set to 1V8 |
| J36 | Pin 1 and 2 | Default: Board power-up through SW4 |
| SW6 | ON | User DIP switch |
| SW4 | OFF | Power ON/OFF switch |
| J20 | 12V input | 12V input to the board |

</div>

---

## Running the Demo

The demo processes MIPI RX data from two 4K cameras running at 30 fps. The captured frames are stored in DDR memory and then sent to the display according to the display controller's timing. The display path uses an image processing pipeline that includes Bayer interpolation, gamma correction, histogram equalization, and image enhancement IPs to improve the raw camera output. The demo also includes automatic exposure control for the cameras, which adjusts to the ambient light conditions.

The design uses two display controllers to deliver dual video outputs:

- A **Full HD** output at 1920 × 1080, 60 Hz, with PIP, panning, edge detection, and image enhancements including contrast, brightness, color balance, and alpha blending
- A **4K** output at 3840 × 2160, 30 Hz, with image enhancements

A single GUI controls the image enhancement settings for both video outputs.

After power cycling, observe the following on the two monitors:

1. The **Full HD** HDMI monitor displays the feeds from the two cameras as Picture-in-Picture.
2. The **4K** HDMI monitor displays the feed from one of the cameras in 4K mode.

### Checking HDMI Passthrough

To check the HDMI passthrough, perform the following steps:

1. Connect the **HDMI video source** (such as a laptop) to **J35**, the HDMI 2.0 RX port, using an additional HDMI male-to-male cable. Make sure the HDMI video source uses a resolution of **1920 × 1080p at 60 Hz**.

   The HDMI monitor automatically switches to the video from the HDMI input source.

2. To switch back to camera video, disconnect the HDMI RX cable.

### Using the Video Control GUI

To use the demo GUI, perform the following steps:

1. Start the **Video Control GUI** from the programs.

   <p align="center">
   <img src="Images/Video_Control_GUI.png" alt="Video Control GUI" width="700">
   </p>
   <p align="center"><b>Figure 3: Video Control GUI</b></p>

2. From the I/O list, click the second largest COM port, and then click the **Connect** button.

   <p align="center">
   <img src="Images/GUI_VIDEO_Kit.png" alt="Connecting the GUI and Video Kit" width="700">
   </p>
   <p align="center"><b>Figure 4: Connecting the GUI and Video Kit</b></p>

   The **Connect** button turns green to indicate a successful connection.

   <p align="center">
   <img src="Images/Connection_Successful.png" alt="Connection Successful" width="700">
   </p>
   <p align="center"><b>Figure 5: Connection Successful</b></p>

3. Move the corresponding sliders to adjust the **Contrast** and **Brightness**, and observe the change on the HDMI monitor.

   <p align="center">
   <img src="Images/Adusting_Brightness.png" alt="Adjusting Contrast and Brightness" width="700">
   </p>
   <p align="center"><b>Figure 6: Adjusting Contrast and Brightness</b></p>

4. Similarly, use the **Color Balance** sliders to adjust the color balance of the image.

5. Adjust the **Alpha** slider. The alpha blending feature adjusts the transparency of the PIP image. When the alpha value is set to the minimum (0), the image disappears.

   > **Note:** Default image settings can be restored using the **Reset** option.

6. Switch to Edge Detection mode using the **Edge** option. In Edge Detection mode, the system highlights the edges in the live feed and switches the Full HD monitor to black and white to improve edge visualization, while the 4K display continues to show a 4Kp30 live feed.

7. Select the **PIP Menu** to change the PIP settings.

8. Select the source of the PIP window, Camera 1 or Camera 2, using **PIP: Source Select**.

   You can move the PIP window anywhere on the screen by dragging the pink **Picture In Picture** box. The **Auto Mode Start** option moves the PIP window automatically, and the **Auto Mode Step** slider controls the speed of this movement.

   <p align="center">
   <img src="Images/PIP_menu.png" alt="PIP Menu" width="700">
   </p>
   <p align="center"><b>Figure 7: PIP Menu</b></p>

9. Close the **PIP Menu**.

10. To enable or disable defective pixel correction, open the **Defective Pixel** menu and set the threshold values:
    - **Threshold 1:** The first detection threshold sets the minimum absolute difference between a pixel and its adjacent pixels of the same color.
    - **Threshold 2:** The second detection threshold determines how the difference in pixels compares to the differences in pixels of other colors.

    <p align="center">
    <img src="Images/Defective_pixel_menu.png" alt="Defective Pixel Menu" width="700">
    </p>
    <p align="center"><b>Figure 8: Defective Pixel Menu</b></p>

    > **Note:** When enabled and configured with the specified thresholds, defective pixel correction adjusts the output video to reduce the impact of dead or stuck pixels on the screen. Each pixel is compared to the threshold values. If a pixel's value falls below the threshold, it is identified as a dead pixel and removed.

    <p align="center">
    <img src="Images/Defective_pixel_correction.png" alt="Defective Pixel Correction" width="700">
    </p>
    <p align="center"><b>Figure 9: Defective Pixel Correction</b></p>

11. To return to the main GUI, close the **Defective Pixel** menu.

12. To view the histogram plot of the live video, go to the main Video Control GUI window and select the **Histogram** option. The plot on the right side is the intensity curve, which can be modified to adjust the intensity of various pixel values.

    <p align="center">
    <img src="Images/Histogram_plot.png" alt="Histogram Plot" width="700">
    </p>
    <p align="center"><b>Figure 10: Histogram Plot</b></p>

13. To return to the main GUI, close the **Histogram** window.

14. To exit the demo, close the GUI.

This concludes the demo.

---

## Functional Description

The design captures video from two camera sensors on the PolarFire Video Kit, processes the image data, stores video frames in DDR memory, and drives two HDMI displays. It supports simultaneous camera viewing, image processing and enhancement, and HDMI input pass-through.

### Video data flow
Camera capture: Two 4K camera streams enter through the MIPI CSI-2 receiver path. The design supports camera operation at up to 4K, 30 frames per second. 

Image processing: The camera data is processed through an imaging pipeline that includes Bayer interpolation (CFA-to-RGB conversion), gamma correction, histogram equalization, and image-enhancement functions. Automatic exposure control adjusts the cameras to ambient lighting. 

Frame storage and display: Captured frames are stored in DDR memory, then read out for display according to the display controllers’ timing requirements. 

### Video outputs and viewing modes

The design provides two display outputs:

Full HD: 1920 × 1080 at 60 Hz. This output supports Picture-in-Picture (PIP) to show both camera streams, as well as image panning, edge detection, alpha blending, and image adjustments.
4K: 3840 × 2160 at 30 Hz. This output displays a camera feed in 4K and supports image enhancement. 

In PIP mode, the GUI lets the user select which camera appears in the PIP window, move the window, and adjust its transparency. The Full HD output can also display a panned portion of a 4K image.

### Processing and controls

The Video Control GUI lets the user adjust contrast, brightness, color balance, and PIP alpha; select edge-detection mode; configure defective-pixel correction thresholds; and view a live-video histogram. Edge-detection mode presents a black-and-white edge view on the Full HD display while the 4K display continues to show a live 4K feed.

### Hardware Implementation

The following figure shows the Libero SoC implementation of the top-level SmartDesign:

<p align="center">
<img src="Images/Hardware-Implementation.png" alt="Top-Level 4K Dual Camera PIP SmartDesign" width="1000">
</p>
<p align="center"><b>Figure 11: Top-Level 4K Dual Camera PIP SmartDesign Schematic</b></p>

### IP Configurations

#### Transceiver Configuration

The XCVR operates in full-duplex mode. Lane 3 is used as the clock lane, while lanes 0, 1, and 2 carry the video data channels. The XCVR serializes or deserializes 40-bit data containing four pixels; the most significant 10 bits represent the latest pixel.

<p align="center">
<img src="Images/xcvr_configuration.png" alt="XCVR Configurator" width="700">
</p>
<p align="center"><b>Figure 12: XCVR Configurator</b></p>

> **Note:** The XCVR Dynamic Reconfiguration Interface (DRI) is used in this design to reconfigure the transceiver for different HDMI data rates.

#### HDMI RX IP Configuration

The HDMI RX IP decodes TMDS data into video and audio. It can operate with one pixel per clock or four pixels per clock, using the Native or AXI4 interface.

<p align="center">
<img src="Images/HDMI_RX.png" alt="HDMI RX IP Configurator" width="700">
</p>
<p align="center"><b>Figure 13: HDMI RX IP Configurator</b></p>

#### HDMI TX IP Configuration

The FIFO passes the decoded signals to the HDMI TX IP, which is configured to encode audio along with video.

<p align="center">
<img src="Images/HDMI_TX.png" alt="HDMI TX IP Configurator" width="700">
</p>
<p align="center"><b>Figure 14: HDMI TX IP Configurator</b></p>

#### Alpha Blending IP Configuration

 In this design, it is used to blend the Picture-in-Picture (PIP) camera image over the background video. The Video Control GUI’s Alpha slider adjusts the PIP transparency.

<p align="center">
<img src="Images/Alpha_Blending.png" alt="Alpha Blending IP Configurator" width="700">
</p>
<p align="center"><b>Figure 15: Alpha Blending IP Configurator</b></p>

#### Bayer Interpolation IP Configuration

Bayer interpolation is part of the image-processing pipeline applied to camera frames before display.

<p align="center">
<img src="Images/Bayer_Interpolation.png" alt="Bayer Interpolation IP Configurator" width="700">
</p>
<p align="center"><b>Figure 16: Bayer Interpolation IP Configurator</b></p>

#### Defective Pixel IP Configuration

Defective-pixel correction detects abnormal pixels using two thresholds: one compares same-color neighboring pixels, the other compares differences across colors. When enabled, pixels identified as dead or stuck are corrected to reduce visible image defects.

<p align="center">
<img src="Images/Defective_Pixel.png" alt="Defective Pixel IP Configurator" width="700">
</p>
<p align="center"><b>Figure 17: Defective Pixel IP Configurator</b></p>

#### Display Controller IP Configuration

The Display Controller IP reads video frames from DDR memory and outputs them according to the required display timing.
In this design, two controllers drive Full HD 1080p60 and 4K 2160p30 displays

<p align="center">
<img src="Images/Display_Controller.png" alt="Display Controller IP Configurator" width="700">
</p>
<p align="center"><b>Figure 18: Display Controller IP Configurator</b></p>

#### Gamma Correction IP Configuration

Gamma Correction IP applies a nonlinear mapping to pixel intensities, adjusting image brightness and tonal levels for improved visual appearance. In this design, it is part of the image-processing pipeline that enhances raw camera video

<p align="center">
<img src="Images/Gamma_Correction.png" alt="Gamma Correction IP Configurator" width="700">
</p>
<p align="center"><b>Figure 19: Gamma Correction IP Configurator</b></p>

#### Histogram IP Configuration

The Histogram IP plots the live video’s intensity distribution, open Histogram in the Video Control GUI to view it.
The intensity curve can be modified to adjust the intensity of different pixel values, the note does not specify internal IP parameters.

<p align="center">
<img src="Images/Histogram.png" alt="Histogram IP Configurator" width="700">
</p>
<p align="center"><b>Figure 20: Histogram IP Configurator</b></p>

#### MIPI Training IP Configuration

MIPI link training or initialization prepares and checks the camera lanes before video data is received

<p align="center">
<img src="Images/MIPI_training.png" alt="MIPI Training IP Configurator" width="700">
</p>
<p align="center"><b>Figure 21: MIPI Training IP Configurator</b></p>

#### MIPI CSI-2 RX Decoder IP Configuration

The MIPI CSI-2 RX Decoder IP receives and decodes the two camera streams, converting CSI-2 data into video data for the image-processing pipeline. In this design, the decoder uses a 120 MHz clock and supports camera capture up to 4K at 30 fps

<p align="center">
<img src="Images/MIPIcsi_rx_decoder.png" alt="MIPI CSI_2 RX Decoder IP Configurator" width="700">
</p>
<p align="center"><b>Figure 22: MIPI CSI-2 RX Decoder IP Configurator</b></p>

#### RGB to YCb colour IP Configuration

The RGB-to-YCbCr IP converts RGB pixel data into Y (luma), Cb (blue-difference chroma), and Cr (red-difference chroma) components.

<p align="center">
<img src="Images/RGBtoYcb.png" alt="RGB to YCB colour IP Configurator" width="700">
</p>
<p align="center"><b>Figure 23: RGB to YCb colour IP Configurator</b></p>

#### YCb to RGB colour IP Configuration

YCbCr-to-RGB conversion transforms luma (Y) and chroma (Cb, Cr) components into red, green, and blue pixel values.
The reference design includes a color-space conversion block, but does not specify its exact configuration.

<p align="center">
<img src="Images/YcbtoRGB.png" alt="Ycb to RGB colour IP Configurator" width="700">
</p>
<p align="center"><b>Figure 24: Ycb to RGB colour IP Configurator</b></p>


### Clocking Structure

The design uses the following on-board clocks:

- **27 MHz oscillator:** Provides the reference clock to `PF_CCC_C0`
- **148.5 MHz oscillator:** Provides the reference clock to `PF_XCVR_REF_CLK`, which generates a 148.5 MHz clock (`LANE0_TX_CLK_R`) for the 4K user logic

The design uses the following generated clocks inside the FPGA:

- **150 MHz clock:** Generated by `PF_CCC_C0` for `HDMI_RX`
- **50 MHz clock:** Generated by `PF_CCC_C0` for the Mi-V processor subsystem and DDR controller
- **148.5 MHz clock:** Generated by `PF_CCC_C1` from the 200 MHz DDR system clock, for `XCVR_ERM_C0` (HDMI) and the display controller
- **120 MHz clock:** Generated by `PF_CCC` from the 150 MHz camera clock, for `MIPI_RX_DECODER`

<p align="center">
<img src="Images/Clock_Structure.png" alt="Clocking Structure" width="700">
</p>
<p align="center"><b>Figure 25: Clocking Structure</b></p>

### Reset Structure

The Mi-V processor subsystem, XCVR, UART, ISP, and all other blocks are reset when the following signals are asserted:

- `DEVICE_INIT_DONE` from `PF_INIT_MONITOR`
- `DDR_CTRL_RDY` from the DDR controller
- DDR `PLL_LOCK`
- `PLL_LOCK` of `PF_CCC_C0`

<p align="center">
<img src="Images/Reset_Structure.png" alt="Reset Structure" width="700">
</p>
<p align="center"><b>Figure 26: Reset Structure</b></p>

---

## Resource Utilization

   The following table shows the resource utilization of the complete design:


<div align="center">
<p><b>Table 3. Resource Utilization</b></p>

| Elements | Usage in Numbers |
|---|---:|
| Fabric 4LUTs | 75,814 |
| Fabric DFFs | 62,980 |
| Interface LUTs | 15,456 |
| Interface DFFs | 15,456 |
| Single-Ended I/Os | 158 |
| uSRAMs | 175 |
| LSRAMs | 325 |

</div>

## Appendix A: Running the Tcl Script

Tcl scripts are provided in the [hw/](hw/) folder to regenerate the Libero project for the 4K dual camera reference design.

To run the Tcl flow, perform the following steps:

1. Launch the Libero® SoC software.
2. Click **Project > Execute Script**.
3. Browse to the [hw/](hw/) folder in this repository and select `script.tcl`.
4. Click **Run**.

After successful execution, the Libero project is created inside the [hw/](hw/) directory.

The full Tcl folder structure, per-file description, validated Libero version, and IP-core version list are documented in [hw/README.md](hw/README.md). For Tcl command syntax, see the [Libero SoC Tcl Command Reference Guide](https://coredocs.s3.amazonaws.com/Libero/2025_1/Tool/libero_soc_tcl_cmd_ref_ug.pdf). For any queries about running the Tcl script, contact [Microchip Technical Support](https://www.microchip.com/en-us/support).

## Appendix B: Programming with FlashPro Express

1. Extract the programming .job file, `mpf300-video-kit-mipi-hdmi.job`, from the packaged archive `mpf300-video-kit-mipi-hdmi_vxxxx_job.zip` downloaded from the [GitHub Releases](https://github.com/microchip-fpga-solutions/mpf300-video-kit-mipi-hdmi/releases) page.
2. Connect the USB cable from J12 on the PolarFire Video Kit board to the host PC.
3. Connect the power adapter to J20 on the board and switch on the board using the SW4 power switch. Verify that the host PC detects the USB UART device through Device Manager.
4. From the Windows Start menu, launch FlashPro Express.
5. In the Task Bar, click New or Project, and then select New Job Project.
6. In the Create New Job Project dialog box, configure the following:
   - Under Import FlashPro Express job file, click Browse and select the extracted `mpf300-video-kit-mipi-hdmi.job` file.
   - Under FlashPro Express job project location, click Browse and select the desired location for saving the project.
7. Click OK. The required programming file will be loaded and selected for device programming.
8. In the FlashPro Express window, verify that a programmer number is displayed in the Programmer field. If no programmer is detected, check the board connections and click Refresh/Rescan Programmers.
9. Click Run to start programming the device. After successful programming, the status Run PASSED is displayed.
10. Close FlashPro Express, or select Exit from the Project tab. The PolarFire device is now successfully programmed.


## Appendix C: Troubleshooting Guide

<div align="center">
<p><b>Table 4: Glossary of Terms</b></p>

| Symptoms | Likely cause | Fix |
|---|---|---|
| No video appears on either display | The FPGA may not be programmed, or the camera, monitor, or board connections may be incorrect. | Confirm FlashPro Express reports **RUN PASSED**. Check board power, camera connection at **J38**, Full HD monitor connection at **J2**, and 4K monitor connection at **J1** |
| Camera video is missing | The dual-camera module may be disconnected or incorrectly seated. | Check the camera module connection at **J38**, then power-cycle the board.  |
| No video appears on one monitor | The monitor may be connected to the wrong HDMI output or may not support the expected display mode. | Connect the Full HD monitor to **J2** and the 4K monitor to **J1**. The design outputs 1080p60 and 4K30, respectively.   |
| Video Control GUI does not connect | The board’s USB connection may be unavailable, or the wrong COM port may be selected. | Connect USB to **J12**. In the GUI, select the second-largest COM port and click **Connect**. A green Connect button indicates a successful connection.   |
| PIP shows the wrong camera | The PIP source selection is set to the other camera. | Open **PIP Menu** and select **Camera 1** or **Camera 2** under **PIP: Source Select**.   |
| PIP window does not move as expected | Automatic movement may not have been started, or the movement step may need adjustment. | Select **Auto Mode Start** and adjust **Auto Mode Step** to change the movement speed.   |
| Image appears too dark, too bright, or has incorrect colors | Brightness, contrast, or color-balance settings may need adjustment. | Adjust the **Brightness**, **Contrast**, and **Color Balance** controls. Select **Reset** to restore the default settings.   |
| Full HD display shows a black-and-white edge image | **Edge Detection** mode is selected. | Select **Bayer** to return to the normal camera image. Edge Detection displays edges in black and white on the Full HD monitor.   |
| External HDMI video is not displayed | The HDMI source may be disconnected or using an unsupported input mode. | Connect the source to HDMI 2.0 RX **J35** and set it to **1920 × 1080p at 60 Hz**. Disconnect the HDMI RX cable to return to camera video.   |

</div>

---

## Documentation and Support

- **Microchip FPGA Support:** Contact the Technical Support Center at [www.microchip.com/support](https://www.microchip.com/support). Mention the FPGA Device Part number, select an appropriate case category, and upload design files while creating a technical support case.
- **Customer Service (non-technical product support):** From North America, call 800.262.1060. From the rest of the world, call 650.318.4460. Fax, from anywhere in the world, 650.318.8044.
- **Referenced documents:**
   - [HDMI RX IP User guide](https://ww1.microchip.com/downloads/aemDocuments/documents/FPGA/ProductDocuments/UserGuides/ip_cores/directcores/Microchip_UG0863_HDMI_RX_IP_User_Guide.pdf)
   -  [UG0856: PolarFire FPGA Video Kit User Guide](https://ww1.microchip.com/downloads/aemDocuments/documents/FPGA/ProductDocuments/UserGuides/PolarFire_FPGA_Video_Kit_UG0856_V2.pdf)
   - [HDMI TX IP User guide](https://ww1.microchip.com/downloads/aemDocuments/documents/FPGA/ProductDocuments/UserGuides/ip_cores/directcores/HDMI_TX_IP_UG.pdf)
   - [Libero SoC Tcl Command Reference Guide](https://www.microchip.com/en-us/products/fpgas-and-plds/fpga-and-soc-design-tools/fpga/libero-software-later-versions)

## Glossary

<div align="center">
<p><b>Table 5: Glossary of Terms</b></p>

| Term | Definition |
|------|------------|
| Alpha blending | Adjusts the transparency of the PIP image over the main image |
| Bayer interpolation | Reconstructs a full RGB image from the raw color-filter-array output of the camera sensor |
| CCC | Clock Conditioning Circuit — device clocking block used to generate or condition clocks for the design |
| CFA | Color Filter Array — the color filter pattern on the camera sensor, converted to RGB by the design |
| CSI-2 | Camera Serial Interface 2 — MIPI standard interface between camera sensors and processors |
| DDR | Double Data Rate memory, used in this design to store captured video frames |
| Defective pixel correction | Image processing that reduces the impact of dead or stuck pixels on the output video |
| Edge detection | Image processing mode that highlights edges in the live feed |
| FPGA | Field Programmable Gate Array |
| Gamma correction | Non-linear adjustment of pixel intensity to match display or perception characteristics |
| HDMI | High-Definition Multimedia Interface |
| Histogram | Plot of the distribution of pixel intensity values in the live video |
| IP core | Reusable pre-verified logic block instantiated in the design |
| ISP | Image Signal Processing — the pipeline of image processing blocks applied to the camera output |
| Mi-V | Microchip's RISC-V soft-processor implementation used as the design's control processor |
| MIPI | Mobile Industry Processor Interface |
| Panning | Moving a 1920 × 1080 viewing window across the 4K image |
| PIP | Picture-in-Picture — displays a second video stream in a window on top of the main video |
| PLL | Phase-Locked Loop — a clock-generation block. PLL lock status indicates that a generated clock is stable |
| RGB | A color representation using red, green, and blue channels |
| TX / RX | Transmit / Receive |
| XCVR | Transceiver — high-speed serial I/O block |

</div>

---
