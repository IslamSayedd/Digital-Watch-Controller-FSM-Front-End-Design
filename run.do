vlib work
vlog *.*v
vsim -voptargs=+acc work.Smart_Clock_tb
do wave.do
run -all