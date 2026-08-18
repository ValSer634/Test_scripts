if {![namespace exists ::IMEX]} { namespace eval ::IMEX {} }
set ::IMEX::dataVar [file dirname [file normalize [info script]]]
set ::IMEX::libVar ${::IMEX::dataVar}/libs

create_library_set -name MAX_TIME\
   -timing\
    [list ${::IMEX::libVar}/mmmc/CORELIB8DLL.lib]
create_library_set -name MIN_TIME\
   -timing\
    [list ${::IMEX::libVar}/mmmc/CORELIB8DLL.1.lib]
create_timing_condition -name FOR_HOLD\
   -library_sets [list MIN_TIME]
create_timing_condition -name FOR_SETUP\
   -library_sets [list MAX_TIME]
create_rc_corner -name rc_min\
   -pre_route_res 1\
   -post_route_res 1\
   -pre_route_cap 1\
   -post_route_cap 1\
   -post_route_cross_cap 1\
   -pre_route_clock_res 0\
   -pre_route_clock_cap 0\
   -qrc_tech ${::IMEX::libVar}/mmmc/rc_min/qrcTechFile
create_rc_corner -name rc_max\
   -pre_route_res 1\
   -post_route_res 1\
   -pre_route_cap 1\
   -post_route_cap 1\
   -post_route_cross_cap 1\
   -pre_route_clock_res 0\
   -pre_route_clock_cap 0\
   -qrc_tech ${::IMEX::libVar}/mmmc/rc_max/qrcTechFile
create_delay_corner -name MAX_DELAY\
   -timing_condition {FOR_SETUP}\
   -rc_corner rc_max
create_delay_corner -name MIN_DELAY\
   -timing_condition {FOR_HOLD}\
   -rc_corner rc_min
create_constraint_mode -name CON_HOLD\
   -sdc_files\
    [list ${::IMEX::dataVar}/mmmc/modes/CON_HOLD/CON_HOLD.sdc]
create_constraint_mode -name CON_SETUP\
   -sdc_files\
    [list ${::IMEX::dataVar}/mmmc/modes/CON_SETUP/CON_SETUP.sdc]
create_analysis_view -name FOR_HOLD -constraint_mode CON_HOLD -delay_corner MIN_DELAY -latency_file ${::IMEX::dataVar}/mmmc/views/FOR_HOLD/latency.sdc
create_analysis_view -name FOR_SETUP -constraint_mode CON_SETUP -delay_corner MAX_DELAY -latency_file ${::IMEX::dataVar}/mmmc/views/FOR_SETUP/latency.sdc
set_analysis_view -setup [list FOR_SETUP] -hold [list FOR_HOLD]
