# ModelSim / Questa script. Run from the sim/ folder:   vsim -c -do run_tb.do
# Change TB to the testbench module you want, e.g. testbench_DigitTimer, testbench_ScoringSystem, testbench_OneMSTmeout
set TB testbench_ButtonShaper
vlib work
# ROM init file is read from the simulation folder
file copy -force ../quartus/ROM_PSWD.hex .
vlog ../rtl/*.v ../quartus/ROM_PSWD.v ../quartus/RAM_PSWD.v ../tb/*.v
# altera_mf_ver provides altsyncram, used by the ROM and RAM IP
vsim -L altera_mf_ver work.$TB
add wave -r /*
run 10 us
