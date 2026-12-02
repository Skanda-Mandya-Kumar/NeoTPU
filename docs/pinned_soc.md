# NEORV32 v1.9.9 SoC

The top integration/neotpu_soc.vhd instantiates the upstream processor using the v1.9.9 XBUS port names. It enables RV32M, 32 KiB IMEM, 16 KiB DMEM, UART0 and uncached external bus access. The accelerator occupies a 4 KiB window at 0xF0000000. The default uses the upstream UART bootloader.

Clone upstream alongside NeoTPU:
    git clone --branch v1.9.9 --depth 1 https://github.com/stnolting/neorv32.git
    export NEORV32_HOME="$PWD/neorv32"
    cd NeoTPU
    vivado -mode batch -source fpga/create_soc.tcl

The script attempts synthesis; verify source library order, board pinout and timing in Vivado. For firmware, use the upstream RISC-V toolchain and common.mk targets:
    make -C integration/firmware NEORV32_HOME="$NEORV32_HOME" exe

Load the resulting executable via the upstream bootloader procedure. The application uses 19200 baud; the bootloader may use a different baud rate. No synthesis or firmware build has been executed here. The default board clock is 100 MHz, not a measured achievable frequency. Reduce it with a proper clocking primitive if timing fails.
