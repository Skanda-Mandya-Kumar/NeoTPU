set root [file normalize [file join [file dirname [info script]] ..]]
foreach f {rtl/neotpu.v integration/neotpu_bridge.v integration/neotpu_external.vhd} {
 add_files -norecurse [file join $root $f]
}
update_compile_order -fileset sources_1
puts "NeoTPU sources added. Instantiate neotpu_external in the selected NEORV32 SoC top."
