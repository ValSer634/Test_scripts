read_mmmc $env(READ_SDC)
set_db init_power_nets $env(GLOBAL_VDD)
set_db init_ground_nets $env(GLOBAL_VSS)
read_physical -lef "$env(TECH_LEF) $env(LEF) $env(LEF_BLOCK)"
read_netlist $env(NETLIST)
init_design


set_db ilm_keep_flatten true 
set_ilm_type -model timing

set cell_list [regexp -all -inline {\S+} $env(CELL)]
set dir_list  [regexp -all -inline {\S+} $env(DIR)]


foreach cell $cell_list dir $dir_list {
    read_ilm -cell $cell -directory $dir
}

foreach cons_md [get_db constraint_modes] {
	update_constraint_mode -name [get_db $cons_md .name] -ilm_sdc_files [get_db $cons_md .sdc_files]
}

set_db place_global_ignore_scan true

#FLOOR
create_floorplan -site CORE -core_density_size $env(H_OVER_V) $env(DENSITY) $env(DIE_BOUNDARY_SIZE) $env(DIE_BOUNDARY_SIZE) $env(DIE_BOUNDARY_SIZE) $env(DIE_BOUNDARY_SIZE)
read_io_file $env(IO) 
gui_show

create_place_halo -halo_deltas $env(HALO) $env(HALO) $env(HALO) $env(HALO) -all_macros 

suspend



flatten_ilm 

set_db cts_buffer_cells [get_db [get_db base_cells {CTBUF*}] .name]
set_db timing_analysis_type ocv


delete_global_net_connections
connect_global_net $env(GLOBAL_VDD) -type pg_pin -pin_base_name $env(GLOBAL_VDD) -inst_base_name *
connect_global_net $env(GLOBAL_VDD) -type pg_pin -pin_base_name $env(GLOBAL_VDD_NAME) -inst_base_name *
connect_global_net $env(GLOBAL_VSS) -type pg_pin -pin_base_name $env(GLOBAL_VSS) -inst_base_name *
connect_global_net $env(GLOBAL_VSS) -type pg_pin -pin_base_name $env(GLOBAL_VSS_NAME) -inst_base_name *

#RING
set_db add_rings_target default
set_db add_rings_extend_over_row 0
set_db add_rings_ignore_rows 0
set_db add_rings_avoid_short 0
set_db add_rings_skip_shared_inner_ring none
set_db add_rings_stacked_via_top_layer metal6
set_db add_rings_stacked_via_bottom_layer metal1
set_db add_rings_via_using_exact_crossover_size 1
set_db add_rings_orthogonal_only true
set_db add_rings_skip_via_on_pin {  standardcell }
set_db add_rings_skip_via_on_wire_shape {  noshape }

add_rings -nets "$env(GLOBAL_VDD) $env(GLOBAL_VSS)" -type core_rings -follow core \
-layer "top $env(LOW_METAL) bottom $env(LOW_METAL) left $env(HICH_METAL) right $env(HICH_METAL)" \
-width "top $env(WIDTH_RING) bottom $env(WIDTH_RING) left $env(WIDTH_RING) right $env(WIDTH_RING)" \
-spacing "top $env(SPACING_RING) bottom $env(SPACING_RING) left $env(SPACING_RING) right $env(SPACING_RING)" \
-offset "top $env(OFFSET) bottom $env(OFFSET) left $env(OFFSET) right $env(OFFSET)" \
-center 0 \
-threshold 0 \
-jog_distance 0 \
-snap_wire_center_to_grid none \
-use_wire_group 1 \
-use_wire_group_bits 2

#RING_FOR_BLOCK
set_db add_rings_target default
set_db add_rings_extend_over_row 0
set_db add_rings_ignore_rows 0
set_db add_rings_avoid_short 0
set_db add_rings_skip_shared_inner_ring none
set_db add_rings_stacked_via_top_layer metal6
set_db add_rings_stacked_via_bottom_layer metal1
set_db add_rings_via_using_exact_crossover_size 1
set_db add_rings_orthogonal_only true
set_db add_rings_skip_via_on_pin {  standardcell }
set_db add_rings_skip_via_on_wire_shape {  noshape }

add_rings -nets "$env(GLOBAL_VDD) $env(GLOBAL_VSS)" \
-type block_rings -around each_block \
-layer "top $env(LOW_METAL_BLOCK) bottom $env(LOW_METAL_BLOCK) left $env(HICH_METAL_BLOCK) right $env(HICH_METAL_BLOCK)" \
-width "top $env(WIDTH_RING_BLOCK) bottom $env(WIDTH_RING_BLOCK) left $env(WIDTH_RING_BLOCK) right $env(WIDTH_RING_BLOCK)" \
-spacing "top $env(SPACING_RING_BLOCK) bottom $env(SPACING_RING_BLOCK) left $env(SPACING_RING_BLOCK) right $env(SPACING_RING_BLOCK)" \
-offset "top $env(OFFSET_BLOCK) bottom $env(OFFSET_BLOCK) left $env(OFFSET_BLOCK) right $env(OFFSET_BLOCK)" \
-center 0 \
-threshold 0 \
-jog_distance 0 \
-snap_wire_center_to_grid none


#STRIPES_VERTICAL
set_db add_stripes_ignore_block_check false
set_db add_stripes_break_at none
set_db add_stripes_route_over_rows_only false
set_db add_stripes_rows_without_stripes_only false
set_db add_stripes_extend_to_closest_target none
set_db add_stripes_stop_at_last_wire_for_area false
set_db add_stripes_partial_set_through_domain false
set_db add_stripes_ignore_non_default_domains false
set_db add_stripes_trim_antenna_back_to_shape none
set_db add_stripes_spacing_type edge_to_edge
set_db add_stripes_spacing_from_block 0
set_db add_stripes_stripe_min_length stripe_width
set_db add_stripes_stacked_via_top_layer metal6
set_db add_stripes_stacked_via_bottom_layer metal1
set_db add_stripes_via_using_exact_crossover_size false
set_db add_stripes_split_vias false
set_db add_stripes_orthogonal_only true
set_db add_stripes_allow_jog { padcore_ring  block_ring }
set_db add_stripes_skip_via_on_pin {  standardcell }
set_db add_stripes_skip_via_on_wire_shape {  noshape   }
add_stripes -nets "$env(GLOBAL_VDD) $env(GLOBAL_VSS)" \
-layer $env(TOP_METAL_STR) -direction vertical \
-width $env(WIDTH_STRIPES) \
-spacing $env(SPACING_STRIPES) \
-set_to_set_distance $env(DISTANT_STRIPES) \
-start_from left \
-switch_layer_over_obs false \
-max_same_layer_jog_length 2 \
-pad_core_ring_top_layer_limit metal6 \
-pad_core_ring_bottom_layer_limit metal1 \
-block_ring_top_layer_limit metal6 \
-block_ring_bottom_layer_limit metal1 \
-use_wire_group 0 -snap_wire_center_to_grid none

set_db route_special_via_connect_to_shape { stripe }
route_special -connect {block_pin pad_pin pad_ring core_pin floating_stripe} -layer_change_range "$env(RANGE)" -block_pin_target nearest_target -pad_pin_port_connect {all_port one_geom} -pad_pin_target nearest_target -core_pin_target first_after_row_end -floating_stripe_target {block_ring pad_ring ring stripe ring_pin block_pin followpin} -allow_jogging 1 -crossover_via_layer_range "$env(RANGE)" -nets "$env(GLOBAL_VDD) $env(GLOBAL_VSS)" -allow_layer_change 1 -block_pin use_lef -target_via_layer_range "$env(RANGE)"



place_opt_design
set_db route_design_top_routing_layer $env(HICH_LAYER)
set_db route_design_bottom_routing_layer $env(LOW_LAYER)
set_db route_design_detail_end_iteration $env(ITERATION)
set_db route_design_with_timing_driven false
set_db route_design_with_si_driven false


#create_clock_tree_spec 
clock_opt_design
route_opt_design 




add_fillers -base_cells $env(FILLER) -prefix FILLER
delete_place_halo -all_macros
unflatten_ilm 
#write_stream ../for_virtuoso/IERARSH.gds -map_file /tools/PDK_DDK/PDK_v2.4/physical/encounter/gds_encounter.map -lib_name DesignLib -unit 100 -mode all
#write_netlist ../out_innovus/FUNC_shet_128.v
#write_netlist -include_pg ../out_innovus/PG_shet_128.v


