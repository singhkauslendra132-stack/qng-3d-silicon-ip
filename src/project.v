# Tiny Tapeout Project Configuration (IHP SG13G2 / Sky130 Compatible)
yaml_version: 6

project:
  title:        "QNG-3D: Quantum-to-Neuro-Geometric 5D Perception Core"
  author:       "Varanasi Deep-Tech Researcher"
  discord:      ""
  description:  "Zero-training Q7 fixed-point sub-Riemannian Gabor & 5D surface normal silicon IP core"
  language:     "Verilog"
  clock_hz:     50000000

  # How many tiles your design occupies (1x1 = standard tile)
  tiles:        "1x1"

  # Top module name MUST start with tt_um_
  top_module:   "tt_um_qng_3d_core"

  # List all Verilog source files inside src/
  source_files:
    - "project.v"

pinout:
  # Inputs (8-bit streaming pixel & depth bus)
  ui[0]: "pixel_bit0"
  ui[1]: "pixel_bit1"
  ui[2]: "pixel_bit2"
  ui[3]: "pixel_bit3"
  ui[4]: "pixel_bit4"
  ui[5]: "pixel_bit5"
  ui[6]: "pixel_bit6"
  ui[7]: "pixel_bit7"

  # Outputs (8-bit quantized 5D normal & phase energy stream)
  uo[0]: "out_bit0"
  uo[1]: "out_bit1"
  uo[2]: "out_bit2"
  uo[3]: "out_bit3"
  uo[4]: "out_bit4"
  uo[5]: "out_bit5"
  uo[6]: "out_bit6"
  uo[7]: "out_bit7"

  # Bidirectional pins (Channel select & control)
  uio[0]: "mode_sel0"
  uio[1]: "mode_sel1"
  uio[2]: "valid_in"
  uio[3]: "valid_out"
  uio[4]: "res_flag"
  uio[5]: "unused5"
  uio[6]: "unused6"
  uio[7]: "unused7"

# Do not change!
yaml_version: 6
