<!-- markdownlint-disable-file MD033 -->
# RGBtoHDMI Hardware Variations & Replicas

[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](https://www.gnu.org/licenses/gpl-3.0)
[![KiCad](https://img.shields.io/badge/Made%20with-KiCad-5C2D91?logo=kicad)](https://www.kicad.org/)
[![Open Source Hardware](https://img.shields.io/badge/Open%20Hardware-OSHW-orange.svg)](https://www.oshwa.org/)

This repository contains fully open-source hardware designs, KiCad schematics, PCB layouts, manufacturing files, and Bills of Materials (BOM) for the **RGBtoHDMI** ecosystem.

**RGBtoHDMI** converts pixel-synchronous digital and analog video from vintage computers (Commodore Amiga, Atari ST, BBC Micro, Commodore 64/128, Sinclair ZX Spectrum, IBM PC MDA/CGA/EGA, Apple II, etc.) to clean HDMI using a Raspberry Pi Zero, custom bare-metal firmware, and a CPLD.

---

## 📋 Included Board Designs

### 1. CPLD Hat V6a (12-Bit Digital RGB Interface)

- **Hybrid V4/V6 Architecture:** Combines the compact design of V6 with enhanced physical durability.
- **SMD Resistor Arrays:** Uses compact `0603 x 4` convex resistor arrays (RN1–RN8) instead of the bulky through-hole arrays from the upstream V4 design.
- **Through-Hole Tactile Switches:** Uses standard, readily available 6 mm through-hole tactile pushbuttons (**Alps Alpine SKHHBVA010**) instead of SMD buttons. This change was directly motivated by real-world repair experience: when the buttons on a commercial V6 board failed, several delicate surface-mount pads tore off during desoldering, and finding identical replacement SMD switches proved difficult. THT switches make soldering, future replacements, and long-term maintenance significantly easier and more robust.
- **Quick Links:** [Schematic (PDF)](Kicad_6Bit/v6a/rgb-to-hdmi.pdf) · [Interactive BOM](Kicad_6Bit/v6a/bom/ibom.html) · [Fabrication Files](Kicad_6Bit/v6a/manufacturing/)

### 2. CPLD Hat V7a (12-Bit Digital RGB Interface, Soft Reset Option)

Based on V6a (same functionality, through-hole switches, SMD resistor arrays, same BOM) with a choice of reset wiring. Assemble **one** of the two variants:

| Variant | P4 | D3 | Reset button behavior |
| :--- | :---: | :---: | :--- |
| **A – V7 replica** | fitted | not fitted | Same as V6a: needs the Raspberry Pi reset mod (via `P4`) |
| **B – Soft reset** | not fitted | fitted | Soft reset on reset button press; no modifications to the Pi required |

- **Context:** In the upstream project, issues 5–7 are SMD-only and sold assembled; issue 6 adds series resistors on the inputs for minimal CPLD protection, and issue 7 adds the soft reset. Software reset is also possible on earlier issues by pressing SW1 & SW3.
- **Quick Links:** [Schematic (PDF)](Kicad_6Bit/v7a/rgb-to-hdmi.pdf) · [Interactive BOM](Kicad_6Bit/v7a/bom/ibom.html) · [Fabrication Files](Kicad_6Bit/v7a/manufacturing/)

### 3. HDMI Audio Adapter V2a (Audio Add-on Replica)

- **100% Open Hardware Clean-Room Reverse Engineering:** The audio add-on was previously only distributed as closed commercial hardware without public schematics or Gerber files. This replica brings the hardware back into the open-source community. See also the related [RGBtoHDMI Open Audio project](https://github.com/drdpj/RGBtoHDMI-Open-Audio).
- **Plug-and-Play:** Stacks directly onto header `P2` of the CPLD Hat to feed digital I2S audio into the Raspberry Pi Zero for embedding into the HDMI stream.
- **Quick Links:** [Schematic (PDF)](Kicad_Audio_Adapter/v2a/rgbtohdmi-audio.pdf) · [Interactive BOM](Kicad_Audio_Adapter/v2a/bom/ibom.html) · [Fabrication Files](Kicad_Audio_Adapter/v2a/manufacturing/)

### 4. Analog Board V3a (Analog RGB/YUV Add-on)

- **Cost-Optimized Design:** Compared with the upstream [V3 analog board](https://github.com/IanSB/RGBtoHDMI/tree/master/kicad_analog_6bit/V3), this revision replaces the expensive and hard-to-source `MAX9144` quad comparators with accessible, cost-effective `TLV3512DGKR` dual comparators.
- **Built and tested:** The V3a board has been assembled and tested, and works flawlessly.
- **Quick Links:** [Schematic (PDF)](Kicad_Analog_6bit/V3a/analog.pdf) · [Interactive BOM](Kicad_Analog_6bit/V3a/bom/ibom.html) · [Fabrication Files](Kicad_Analog_6bit/V3a/manufacturing/)

### 5. Analog Board V4a (Analog RGB/YUV Add-on)

- **Updated DAC:** Uses the `BH2226FV-E2` DAC instead of the `MAX5259EEE+` used on V3a.
- **Firmware Requirement:** V4a requires an updated RGBtoHDMI firmware version with support for the `BH2226FV` DAC.
- **Built and tested:** The V4a board has been assembled and tested, and works flawlessly.
- **Quick Links:** [Schematic (PDF)](Kicad_Analog_6bit/V4a/analog.pdf) · [Interactive BOM](Kicad_Analog_6bit/V4a/bom/ibom.html) · [Fabrication Files](Kicad_Analog_6bit/V4a/manufacturing/)

---

## 🏭 PCB Fabrication Guide (JLCPCB / PCBWay)

Pre-generated, verified manufacturing files (Gerbers and Excellon drill files) are available in each board's `manufacturing/` directory.

To order:

1. Zip the files in the respective board's `manufacturing/` directory.
2. Upload the `.zip` archive to your preferred PCB fabricator (e.g., JLCPCB, PCBWay, OSH Park).
3. Recommended fabrication settings:

| Parameter | Recommended Specification |
| :--- | :--- |
| **Layers** | 2 Layers |
| **Base Material** | Standard FR4 |
| **PCB Thickness** | **1.6 mm** for CPLD Hat V6a/V7a & Analog Board V3a<br>**0.8 mm** for HDMI Audio Adapter V2a |
| **Copper Weight** | 1 oz (35 µm) |
| **Surface Finish** | **ENIG** (recommended for fine-pitch packages: PCM1808 TSSOP-14, XC9572XL VQFP-44) or **Lead-Free HASL** |
| **Solder Mask** | Green (or preferred color) |
| **Silkscreen** | White |

---

## 📖 Software & Documentation

- **Firmware & Releases:** Download pre-built SD card images from the [RGBtoHDMI GitHub Releases](https://github.com/osemenyuk-114/RGBtoHDMI/releases).
- **User Guide & Wiki:** Comprehensive documentation, configuration instructions, cabling guides, and supported computer profiles can be found on the [official upstream RGBtoHDMI Wiki](https://github.com/IanSB/RGBtoHDMI/wiki).
- **Audio Configuration:** In the RGBtoHDMI on-screen menu, navigate to the audio settings menu to enable HDMI audio embedding.
- **Upstream Sourcing Info:** See upstream [12-bit board BOM](https://github.com/IanSB/RGBtoHDMI/wiki/Bill-of-Materials-%2812-Bit-Board) and [HDMI Audio documentation](https://github.com/IanSB/RGBtoHDMI/wiki/Audio).

---

## 🔍 Interactive BOMs

Interactive HTML assembly guides allow you to easily highlight component placements and trace pads in your web browser:

- 🔗 **CPLD Hat V6a:** [Kicad_6Bit/v6a/bom/ibom.html](Kicad_6Bit/v6a/bom/ibom.html)
- 🔗 **CPLD Hat V7a:** [Kicad_6Bit/v7a/bom/ibom.html](Kicad_6Bit/v7a/bom/ibom.html)
- 🔗 **HDMI Audio Adapter V2a:** [Kicad_Audio_Adapter/v2a/bom/ibom.html](Kicad_Audio_Adapter/v2a/bom/ibom.html)
- 🔗 **Analog Board V3a:** [Kicad_Analog_6bit/V3a/bom/ibom.html](Kicad_Analog_6bit/V3a/bom/ibom.html)
- 🔗 **Analog Board V4a:** [Kicad_Analog_6bit/V4a/bom/ibom.html](Kicad_Analog_6bit/V4a/bom/ibom.html)

---

## 📊 Detailed Bills of Materials (BOM)

Full component lists for each board are in the [BOM document](docs/BOM.md), including the Analog Board V4a.

---

## 📜 License & Acknowledgments

- This project is distributed under the **GNU General Public License v3.0 (GPL-3.0)**. See the [LICENSE](LICENSE) file for details.
- Original RGBtoHDMI design by David Banks ([hoglet67](https://github.com/hoglet67/RGBtoHDMI)).
- Extended development and maintenance by [IanSB](https://github.com/IanSB/RGBtoHDMI).
- Audio reverse-engineering inspiration and insights from [drdpj/RGBtoHDMI-Open-Audio](https://github.com/drdpj/RGBtoHDMI-Open-Audio).
