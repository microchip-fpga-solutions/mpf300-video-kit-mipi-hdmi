# PolarFire® 4K Dual Camera Video Kit — Tcl Scripts

## Introduction

This folder contains the Tcl scripts that generate and implement the PolarFire® 4K Dual Camera Video Kit reference design in Libero® SoC. The Tcl flow creates the design, applies the constraints, runs implementation, and generates the programming job file.

## Directory Structure

The Tcl scripts are organized in the following folder structure:

```text
mpf300-video-kit-mipi-hdmi/hw
├── src/
│   ├── cfg/                     # RAM, SNVM, and SPI Flash configuration files
│   ├── components/              # IP core configuration Tcl files
│   ├── constraints/             # I/O, timing, and floorplanning constraints
│   ├── hdl/                     # HDL files, if applicable
│   ├── softconsole/             # Application HEX file
│   ├── 1_create_design.tcl
│   ├── 2_constrain_design.tcl
│   ├── 4_implement_design.tcl
│   └── 5_program_design.tcl
├── common/
│   └── common.tcl               # IP versions, tool profiles, and device information
├── script.tcl                   # Top-level Libero flow script
└── README.md
```

---

## Tcl Scripts

The following table describes each Tcl script:

<div align="center">
<p><b>Table 1: Tcl Scripts</b></p>

| Script | Purpose |
|--------|---------|
| `script.tcl` | Top-level script that sets the project and device options and invokes the design-flow scripts |
| `1_create_design.tcl` | Configures the required IP cores and adds the HDL files |
| `2_constrain_design.tcl` | Imports the design constraints |
| `4_implement_design.tcl` | Runs synthesis, place-and-route, and timing verification |
| `5_program_design.tcl` | Creates the programming job file |
| `common.tcl` | Defines the IP core versions, tool profiles, and device information |

</div>

---

## Requirements

- [Libero® SoC Design Suite](https://www.microchip.com/en-us/products/fpgas-and-plds/fpga-and-soc-design-tools/fpga/libero-software-later-versions). The supplied scripts were validated with **Libero SoC v2026.1** and the IP versions specified in `common.tcl`.
- The PolarFire Video Kit reference design files and their dependencies.

---

## Generating the Libero Project

To generate the Libero project, perform the following steps:

1. Launch the Libero® SoC software.
2. Click **Project > Execute Script**.
3. Browse to the `mpf300-video-kit-mipi-hdmi/hw` folder and select `script.tcl`.
4. Click **Run**.

After successful execution, the Libero project is created in the hw directory.

---

## Updating for Newer Libero or IP Versions

By default, the supplied Tcl scripts are expected to run with newer Libero and IP releases. To update the flow, perform the following steps:

1. Update the IP core versions in `common.tcl`.
2. Run the Tcl flow in the target Libero version.
3. If errors occur, check the following:
   - For Libero-related errors, check the Libero release notes for changes to design components, tools, or Tcl commands.
   - For IP core-related errors, check the IP handbook and release notes for changes to IP configuration parameters, ports, and their functionality.
4. Update the affected IP parameters, ports, connections, or Tcl commands as needed.

For Tcl command syntax, see the [Libero SoC Tcl Command Reference Guide](https://coredocs.s3.amazonaws.com/Libero/2025_1/Tool/libero_soc_tcl_cmd_ref_ug.pdf).

---

## Documentation and Support

- **Microchip FPGA Support:** For any queries about running the Tcl scripts, contact [Microchip Technical Support](https://www.microchip.com/en-us/support). Mention the FPGA Device Part number, select an appropriate case category, and upload design files while creating a technical support case.

---
