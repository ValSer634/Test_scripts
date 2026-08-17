create_clock -name clk -period 5 [get_ports "clk"]

set_input_delay 0.1 -clock clk [get_ports *]
set_output_delay 0.1 -clock clk [get_ports *]
