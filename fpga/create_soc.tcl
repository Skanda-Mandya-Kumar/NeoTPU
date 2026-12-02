set root [file normalize [file join [file dirname [info script]] ..]]
if {![info exists ::env(NEORV32_HOME)]} {error "Set NEORV32_HOME to the v1.9.9 checkout"}
set upstream [file normalize $::env(NEORV32_HOME)]
create_project -force neotpu_soc [file join $root build soc] -part xc7a100tcsg324-1
set_property target_language VHDL [current_project]
set sources [glob [file join $upstream rtl core *.vhd]]
add_files -norecurse $sources
foreach f $sources {set_property library neorv32 [get_files $f];set_property file_type {VHDL 2008} [get_files $f]}
source [file join $root fpga add_sources.tcl]
add_files -norecurse [file join $root integration neotpu_soc.vhd]
set_property file_type {VHDL 2008} [get_files *neotpu_soc.vhd]
set_property top neotpu_soc [current_fileset]
update_compile_order -fileset sources_1
add_files -fileset constrs_1 [file join $root fpga nexys4ddr.xdc]
launch_runs synth_1
wait_on_run synth_1
open_run synth_1
report_utilization -file [file join $root build soc_utilization.rpt]
report_timing_summary -file [file join $root build soc_timing.rpt]
