vlib work
vlog parallel_sub_tb.v
vsim -voptargs="+acc" work.tb
add wave -r *
run -all


