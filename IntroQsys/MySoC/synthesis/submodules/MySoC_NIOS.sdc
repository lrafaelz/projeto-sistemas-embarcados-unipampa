# Legal Notice: (C)2024 Altera Corporation. All rights reserved.  Your
# use of Altera Corporation's design tools, logic functions and other
# software and tools, and its AMPP partner logic functions, and any
# output files any of the foregoing (including device programming or
# simulation files), and any associated documentation or information are
# expressly subject to the terms and conditions of the Altera Program
# License Subscription Agreement or other applicable license agreement,
# including, without limitation, that your use is for the sole purpose
# of programming logic devices manufactured by Altera and sold by Altera
# or its authorized distributors.  Please refer to the applicable
# agreement for further details.

#**************************************************************
# Timequest JTAG clock definition
#   Uncommenting the following lines will define the JTAG
#   clock in TimeQuest Timing Analyzer
#**************************************************************

#create_clock -period 10MHz {altera_reserved_tck}
#set_clock_groups -asynchronous -group {altera_reserved_tck}

#**************************************************************
# Set TCL Path Variables 
#**************************************************************

set 	MySoC_NIOS 	MySoC_NIOS:*
set 	MySoC_NIOS_oci 	MySoC_NIOS_nios2_oci:the_MySoC_NIOS_nios2_oci
set 	MySoC_NIOS_oci_break 	MySoC_NIOS_nios2_oci_break:the_MySoC_NIOS_nios2_oci_break
set 	MySoC_NIOS_ocimem 	MySoC_NIOS_nios2_ocimem:the_MySoC_NIOS_nios2_ocimem
set 	MySoC_NIOS_oci_debug 	MySoC_NIOS_nios2_oci_debug:the_MySoC_NIOS_nios2_oci_debug
set 	MySoC_NIOS_wrapper 	MySoC_NIOS_jtag_debug_module_wrapper:the_MySoC_NIOS_jtag_debug_module_wrapper
set 	MySoC_NIOS_jtag_tck 	MySoC_NIOS_jtag_debug_module_tck:the_MySoC_NIOS_jtag_debug_module_tck
set 	MySoC_NIOS_jtag_sysclk 	MySoC_NIOS_jtag_debug_module_sysclk:the_MySoC_NIOS_jtag_debug_module_sysclk
set 	MySoC_NIOS_oci_path 	 [format "%s|%s" $MySoC_NIOS $MySoC_NIOS_oci]
set 	MySoC_NIOS_oci_break_path 	 [format "%s|%s" $MySoC_NIOS_oci_path $MySoC_NIOS_oci_break]
set 	MySoC_NIOS_ocimem_path 	 [format "%s|%s" $MySoC_NIOS_oci_path $MySoC_NIOS_ocimem]
set 	MySoC_NIOS_oci_debug_path 	 [format "%s|%s" $MySoC_NIOS_oci_path $MySoC_NIOS_oci_debug]
set 	MySoC_NIOS_jtag_tck_path 	 [format "%s|%s|%s" $MySoC_NIOS_oci_path $MySoC_NIOS_wrapper $MySoC_NIOS_jtag_tck]
set 	MySoC_NIOS_jtag_sysclk_path 	 [format "%s|%s|%s" $MySoC_NIOS_oci_path $MySoC_NIOS_wrapper $MySoC_NIOS_jtag_sysclk]
set 	MySoC_NIOS_jtag_sr 	 [format "%s|*sr" $MySoC_NIOS_jtag_tck_path]

#**************************************************************
# Set False Paths
#**************************************************************

set_false_path -from [get_keepers *$MySoC_NIOS_oci_break_path|break_readreg*] -to [get_keepers *$MySoC_NIOS_jtag_sr*]
set_false_path -from [get_keepers *$MySoC_NIOS_oci_debug_path|*resetlatch]     -to [get_keepers *$MySoC_NIOS_jtag_sr[33]]
set_false_path -from [get_keepers *$MySoC_NIOS_oci_debug_path|monitor_ready]  -to [get_keepers *$MySoC_NIOS_jtag_sr[0]]
set_false_path -from [get_keepers *$MySoC_NIOS_oci_debug_path|monitor_error]  -to [get_keepers *$MySoC_NIOS_jtag_sr[34]]
set_false_path -from [get_keepers *$MySoC_NIOS_ocimem_path|*MonDReg*] -to [get_keepers *$MySoC_NIOS_jtag_sr*]
set_false_path -from *$MySoC_NIOS_jtag_sr*    -to *$MySoC_NIOS_jtag_sysclk_path|*jdo*
set_false_path -from sld_hub:*|irf_reg* -to *$MySoC_NIOS_jtag_sysclk_path|ir*
set_false_path -from sld_hub:*|sld_shadow_jsm:shadow_jsm|state[1] -to *$MySoC_NIOS_oci_debug_path|monitor_go
