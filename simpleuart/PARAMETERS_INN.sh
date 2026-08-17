#NAME_PROGECT
name="simpleuart"

#Global_power
export GLOBAL_VDD="VDD"
export GLOBAL_VSS="VSS"
export GLOBAL_VDD_NAME="vdd"
export GLOBAL_VSS_NAME="gnd"

#Floorplan
export H_OVER_V="1"
export DENSITY="0.3"
export DIE_BOUNDARY_SIZE="20"

#LEF
export TECH_LEF="/tools/PDK_DDK/PDK_v2.4/lef/DK_hcmos8d.techlef"

export LEF="/tools/PDK_DDK/CORELIB8DLL_3.1.a/lef/CORELIB8DLL.lef"
export LEF_BLOCK="/home/valeryserkin/For_rtl_to_gds/IERARH/lef/FOR_IERARH_DELIT_128.lef \
/home/valeryserkin/For_rtl_to_gds/IERARH/lef/shet_228.lef"

#RTL
export NETLIST="../outputs/out_netlist/${name}_netlist.v"

#ILM
export CELL="shet_128 shet_228"
export DIR="../128_BLOCK/ ../228_BLOCK/"


#pins
export IO="../io/pins.io"

#HALO
export HALO="8"

#RING
export HICH_METAL="metal6"
export LOW_METAL="metal5"
export WIDTH_RING="3"
export SPACING_RING="1"
export OFFSET="0"

#RING_FOR_BLOCK
export HICH_METAL_BLOCK="metal6"
export LOW_METAL_BLOCK="metal5"
export WIDTH_RING_BLOCK="1"
export SPACING_RING_BLOCK="1"
export OFFSET_BLOCK="5"

#ROUTE_SPECIAL
export RANGE="metal1(1) metal6(6)"

#STRIPES
export TOP_METAL_STR="metal6"
export WIDTH_STRIPES="2"
export SPACING_STRIPES="1"
export DISTANT_STRIPES="10"

#PLACE_DES
export ITERATION="10"
export HICH_LAYER="6"
export LOW_LAYER="1"

#SDC
export READ_SDC="../mmmc/${name}.mmmc"
export SDC="../outputs/out_sdc/${name}_out.sdc"

#FILLER
export FILLER="FILLERCELL FILLERCELL2 FILLERCELL4 FILLERCELL8 FILLERCELL16"


