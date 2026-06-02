vlib work
vlog traffic_light_controller.v traffic_light_controller_tb.sv   +cover -covercells
vsim -voptargs=+acc work.traffic_light_controller_tb -cover
add wave *
coverage save traffic_light_controller_tb.ucdb -onexit
run -all


