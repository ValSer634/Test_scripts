#NAME_PROGECT
name="simpleuart"

#LEF_FOR_GENUS
export LEF_FOR_GENUS="/tools/PDK_DDK/PDK_v2.4/lef/DK_hcmos8d.techlef /tools/PDK_DDK/CORELIB8DLL_3.1.a/lef/CORELIB8DLL.lef"

#LIB
export LIBS="/home/valeryserkin/GEDUS/CORELIB8DLL.lib"

#HDL
export HDL="../hdl/${name}.v"

#SDC
export SDC="../sdc/${name}.sdc"

#REPORT_NETLIST
export NETLIST_FOR_INNOVUS="../outputs/out_netlist/${name}_netlist.v"

#REPORT_SDC
export SDC_FOR_INNOVUS="../outputs/out_sdc/${name}_out.sdc"
