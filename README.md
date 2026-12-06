# NeoTPU — RISC-V AI Accelerator

A TPU-inspired experimental INT8 inference coprocessor for the NEORV32 softcore. This starter implements an output-stationary systolic array, MMIO control and a tiled C GEMM runtime. FPGA integration is not yet validated.

## Motivation

Exploring transformer prefill made me curious about what happens beneath matrix multiplication. I wanted to see how a RISC-V CPU could hand off arithmetic to an array of cooperating processing elements.

## Problem Statement

Offloading computation only helps when arithmetic reuse outweighs data movement and control overhead.

## Project Objectives

Explore INT8 systolic arrays, scratchpads, MMIO and tiled workload partitioning.

## Architecture

```mermaid
flowchart TD
 CPU[NEORV32 RISC-V CPU] --> RT[C workload partitioner]
 RT -->|Small GEMM| CPU
 RT -->|Large GEMM| WB[Classic Wishbone MMIO]
 WB --> CTRL[Command controller and cycle counter]
 CTRL --> A[Activation scratchpad]
 CTRL --> B[Weight scratchpad]
 A --> PE[INT8 systolic array]
 B --> PE
 PE --> C[INT32 output scratchpad]
 C --> WB
```

Activations propagate east and weights south through registered links. Each PE accumulates a local output. Row and column injection is skewed to align matching operands. The array computes square tiles; the host zero-pads edge tiles and accumulates partial results across K. Elementwise addition, multiplication and ReLU are also exposed through commands.

## Run locally

Requirements: Python 3, GCC or Clang, optionally Icarus Verilog.

```sh
git clone https://github.com/Skanda-Mandya-Kumar/NeoTPU.git
cd NeoTPU
python3 tests/model.py
gcc -Wall -Wextra -Werror -c sw/neotpu.c -o /tmp/neotpu.o
iverilog -g2012 -s neotpu -o /tmp/neotpu rtl/neotpu.v
```

The Python model checks 300 random cases. C compilation and RTL elaboration are not end-to-end hardware tests. Do not invoke the MMIO hardware path on a desktop.

## Register map

| Offset | Function |
|---|---|
| 0x000 | Write opcode: 0 GEMM, 1 add, 2 ReLU on C, 3 multiply |
| 0x004 | Busy bit 0, done bit 1 |
| 0x008 | Compute cycles |
| 0x00c | Tile dimension |
| 0x100 | A: signed INT8 per word |
| 0x400 | B: signed INT8 per word |
| 0x700 | C: signed INT32 per word |

Aligned full-word accesses; row-major matrices. Supported design sizes 2, 4, 8. The C API requires valid nonoverlapping buffers and exclusive access.

## NEORV32 / Vivado integration

1. Obtain a NEORV32 release and enable its external bus interface.
2. Add rtl/neotpu.v to a mixed-language Vivado project alongside the VHDL CPU.
3. Decode a free 4 KiB aperture; verify the address against the selected release. The example C base is 0xF0000000, not a guaranteed free address.
4. Connect classic Wishbone cycle, strobe, write, byte select, address, data, ack and error. Route low 12 address bits and adapt pipelined transactions if needed.
5. Use a shared clock and synchronous active-high accelerator reset.
6. Compile the C driver with the NEORV32 firmware toolchain and matching NEOTPU_BASE. Call neotpu_gemm with valid matrices and compare against CPU execution.
7. Add board constraints, synthesize, implement and verify timing before programming.

A v1.9.9-specific SoC top is now supplied in integration/neotpu_soc.vhd. No verified bitstream is supplied.

## Performance

Peak N² MAC/cycle; two operations per MAC. Compute tile latency is 3N−1 cycles. At an assumed 50 MHz, 4×4 peaks at 1.6 GOPS and 8×8 at 6.4 GOPS. These are analytical estimates, not measured results. MMIO transfers and partial tiles reduce utilization.

## Roadmap

RTL bus verification, NEORV32 wrapper, FPGA timing/resource measurements, DMA, banked BRAM, interrupts, quantization, transformer prefill kernels and measured CPU/accelerator partitioning. Current scratchpads are register-based; no full transformer, KV cache or DMA is implemented.

## Integrated SoC quickstart

See [pinned SoC guide](docs/pinned_soc.md) and [bring-up](docs/bringup.md). Run `make test` for the model, C fallback, RTL and bridge tests (requires Icarus Verilog). Run `python3 tools/workloads.py` for transformer shape estimates. The new tests have not been executed in the authoring environment.

```sh
git clone --branch v1.9.9 --depth 1 https://github.com/stnolting/neorv32.git
export NEORV32_HOME="$PWD/neorv32"
cd NeoTPU
vivado -mode batch -source fpga/create_soc.tcl
make -C integration/firmware NEORV32_HOME="$NEORV32_HOME" exe
```

The Vivado script attempts synthesis only. Board implementation, timing closure, bootloader upload and UART correctness checks remain unverified. Standalone extension modules are described in [extensions](docs/extensions.md).
