onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /sqrt_tb/clk_tb
add wave -noupdate /sqrt_tb/t_tb
add wave -noupdate /sqrt_tb/x_tb
add wave -noupdate /sqrt_tb/r_tb
add wave -noupdate /sqrt_tb/dut/PC_inst/state
add wave -noupdate /sqrt_tb/dut/PO_inst/en_r
add wave -noupdate /sqrt_tb/dut/PO_inst/en_d
add wave -noupdate /sqrt_tb/dut/PO_inst/en_s
add wave -noupdate /sqrt_tb/dut/PO_inst/M1ctrl
add wave -noupdate /sqrt_tb/dut/PO_inst/M2ctrl
add wave -noupdate /sqrt_tb/dut/PO_inst/r
add wave -noupdate /sqrt_tb/dut/PO_inst/d
add wave -noupdate /sqrt_tb/dut/PO_inst/s
add wave -noupdate /sqrt_tb/dut/PO_inst/outAdder
add wave -noupdate /sqrt_tb/dut/PO_inst/outSub
add wave -noupdate /sqrt_tb/dut/PO_inst/mux1Out
add wave -noupdate /sqrt_tb/dut/PO_inst/mux2Out
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {294 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 242
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ps} {943 ps}
