#########################set file path
set cur_dir [pwd]
set file_path $cur_dir/../..

#########################run sim_ctrl.tcl scripts
source ${file_path}/scripts/tb_top_sim_ctrl.tcl

#########################mem init 
puts ${file_path}/data
#mem_read ${file_path}/data/red_1080p.txt 0 51199
#mem_read ${file_path}/data/red_1080p.txt 0 51199

#########################free run 5us
run 25 us
run 100 us

#########################set baseaddr
#set DP_CFG_BASE         0x51772000

#########################sim flow ctrl

#force tb_top.u_vo_sys_top_wrapper.u0_dp_channel_wrapper.u0_dptx_2x_top.u0_dp_phy_2x_wrapper.u0_dp_phy_wrapper.phy_wrapper_inst.phy_inst.byte_invert_vio 1
#force tb_top.u_vo_sys_top_wrapper.u0_dp_channel_wrapper.u0_dptx_2x_top.u0_dp_phy_2x_wrapper.u0_dp_phy_wrapper.phy_wrapper_inst.phy_inst.bit_invert_vio 1


run 1 ms


quit


