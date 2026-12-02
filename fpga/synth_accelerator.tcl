set root [file normalize [file join [file dirname [info script]] ..]]
file mkdir [file join $root build]
read_verilog [file join $root rtl/neotpu.v]
synth_design -top neotpu -part xc7a100tcsg324-1 -generic N=4
create_clock -period 20 [get_ports clk]
report_utilization -file [file join $root build utilization.rpt]
report_timing_summary -file [file join $root build timing.rpt]
write_checkpoint -force [file join $root build neotpu_synth.dcp]
