library ieee;
use ieee.std_logic_1164.all;
library neorv32;
entity neotpu_soc is
 generic(CLOCK_HZ:natural:=100000000; N:integer:=4; BOOTLOADER:boolean:=true);
 port(clk_i,rstn_i,uart_rx_i:in std_logic; uart_tx_o:out std_logic);
end;
architecture rtl of neotpu_soc is
 signal adr,wd,rd:std_logic_vector(31 downto 0);
 signal sel:std_logic_vector(3 downto 0);
 signal cyc,stb,we,ack,err:std_logic;
begin
 cpu: entity neorv32.neorv32_top
 generic map(CLOCK_FREQUENCY=>CLOCK_HZ, INT_BOOTLOADER_EN=>BOOTLOADER,
 CPU_EXTENSION_RISCV_M=>true, MEM_INT_IMEM_EN=>true,MEM_INT_IMEM_SIZE=>32768,
 MEM_INT_DMEM_EN=>true,MEM_INT_DMEM_SIZE=>16384,XBUS_EN=>true,
 XBUS_CACHE_EN=>false,DCACHE_EN=>false,IO_UART0_EN=>true)
 port map(clk_i=>clk_i,rstn_i=>rstn_i,xbus_adr_o=>adr,xbus_dat_o=>wd,
 xbus_sel_o=>sel,xbus_cyc_o=>cyc,xbus_stb_o=>stb,xbus_we_o=>we,
 xbus_dat_i=>rd,xbus_ack_i=>ack,xbus_err_i=>err,
 uart0_rxd_i=>uart_rx_i,uart0_txd_o=>uart_tx_o);
 accelerator: entity work.neotpu_external
 generic map(BASE=>x"F0000000",N=>N)
 port map(clk_i=>clk_i,rstn_i=>rstn_i,wb_adr_i=>adr,wb_dat_i=>wd,
 wb_sel_i=>sel,wb_cyc_i=>cyc,wb_stb_i=>stb,wb_we_i=>we,
 wb_dat_o=>rd,wb_ack_o=>ack,wb_err_o=>err);
end;
