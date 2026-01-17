# ---------------------------------------------------------
# AUTO-MAGIC SIMULATION SCRIPT
# Usage: do run.do <value>
# Example: do run.do 32
# ---------------------------------------------------------

# 1. Parameter Set karein (Argument handling)
# Agar user ne koi number likha (e.g., do run.do 32) to wo set hoga
# Warna default 16 use hoga.
if { [info exists 1] } {
    set USER_PARAM $1
} else {
    set USER_PARAM 16
}

puts "----------------------------------------------------"
puts "Running Simulation with PARAMETER = $USER_PARAM"
puts "----------------------------------------------------"

# 2. Files aur Module Names Setup
set RTL_FILES [list \
    "sync_fifo.sv" \
]

set INTF_FILES [list \
    "fifo_intf.sv" \
]

set CLASS_FILES [list \
    "transaction.sv" \
    "generator.sv"   \
    "driver.sv"      \
    "monitor.sv"     \
    "scoreboard.sv"  \
    "coverage.sv"    \
    "environment.sv" \
]

set TB_FILE "tb_top.sv"
set TOP_MODULE "tb_top"

# 3. Purani Library Saaf
quit -sim
if {[file exists work]} {
    vdel -lib work -all
}
vlib work

# 4. Compilation (Loop use kiya taaki code clean rahe)
puts "--- Compiling RTL ---"
foreach file $RTL_FILES { vlog -sv $file }

puts "--- Compiling Interface ---"
foreach file $INTF_FILES { vlog -sv $file }

puts "--- Compiling Classes ---"
foreach file $CLASS_FILES { vlog -sv $file }

puts "--- Compiling Top ---"
vlog -sv $TB_FILE

# 5. Load Simulation with Parameter Override
# Note: "-GWIDTH=$USER_PARAM" ka matlab hai ke Top Module mein
# jo 'WIDTH' naam ka parameter hai, uski value change kardo.
vsim -voptargs="+acc" -GWIDTH=$USER_PARAM work.$TOP_MODULE

# 6. Waves Add karein
# Sirf wo signals add karein jo zaroori hain (recursive)
add wave -recursive /${TOP_MODULE}/*

# 7. Run aur Zoom
run -all
wave zoom full

puts "----------------------------------------------------"
puts "Simulation Complete with WIDTH: $USER_PARAM"
puts "----------------------------------------------------"