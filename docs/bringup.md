# NEORV32 integration starter

The mixed-language adapter in integration/neotpu_external.vhd exposes a classic Wishbone slave with active-low reset input. Connect the selected NEORV32 release's external bus master to the adapter: address, write data, select, cycle, strobe, write enable, read data, ack and err. Check the release's port names and classic versus pipelined mode. This adapter assumes it owns the external aperture; use an upstream interconnect for additional slaves.

Verify BASE against the CPU memory map and compile firmware with the same NEOTPU_BASE. Use a common clock. Source fpga/add_sources.tcl in the existing NEORV32 Vivado project and instantiate the adapter in the board top. Build integration/firmware with NEORV32_HOME pointing to the upstream checkout. UART is configured at 19200 baud. The demo compares CPU and offloaded GEMM and prints the last tile cycle count.

Standalone synthesis: vivado -mode batch -source fpga/synth_accelerator.tcl. This does not generate a board bitstream. The wrapper and firmware are unverified against a pinned upstream release; board constraints and SoC elaboration remain required.
