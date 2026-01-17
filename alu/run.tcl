quit -sim
if {[file exists work]} { vdel -all }
vlib work

vlog alu_pkg.sv
vlog alu_16bit_optimized.sv
vlog alu_intf.sv
vlog transaction.sv
vlog generator.sv
vlog driver.sv
vlog monitor.sv
vlog scoreboard.sv
vlog environment.sv
vlog tb_top.sv

# Simulation start
vsim -voptargs="+acc" work.tb_top

# Signals ko wave window mein add karein
add wave -r sim:/tb_top/pif/*

# Phir run karein
run -all

# Waves ko zoom fit karein
wave zoom full