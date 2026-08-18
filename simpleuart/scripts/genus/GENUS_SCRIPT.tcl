set_db lef_library $env(LEF_FOR_GENUS)

read_libs $env(LIBS)
read_hdl $env(HDL)
elaborate
read_sdc $env(SDC)


set_db syn_generic_effort high
set_db syn_map_effort high
set_db syn_opt_effort high

syn_generic
syn_map
syn_opt
gui_show

#Outputs
write_hdl > $env(NETLIST_FOR_INNOVUS)
write_sdc > $env(SDC_FOR_INNOVUS)


