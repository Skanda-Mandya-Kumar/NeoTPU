# Integration contract

Use the external bus of a pinned NEORV32 release. Verify its actual port names, bus mode and address map before wiring. Decode a nonoverlapping 4 KiB region and pass byte address bits 11:0. Connect write data, byte select, read data, cycle, strobe, write enable, acknowledge and error. The accelerator implements classic transactions, not pipelined bursts. Adapt the host if necessary. Invert an active-low host reset and synchronize reset release. Keep CPU and accelerator in the same clock domain initially.

Bring-up order: read tile dimension, write signed operands, launch GEMM, poll done, read output, compare to scalar reference. Capture bus signals and cycle counter in simulation before programming an FPGA. No board-specific wrapper or timing closure is claimed.
