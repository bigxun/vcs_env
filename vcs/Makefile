###############################Environment Check
ifndef VCS_HOME
  $(error VCS_HOME variable not set. Please set VCS_HOME environnment variable)
endif

ifndef VERDI_HOME
  $(error VERDI_ROOT variable not set. Please set VERDI_ROOT environnment variable)
endif

##############################get current time
seed =  $(shell  date +%Y%m%d%H%M%S)
##############################Set RTL_PATH
WORK_PATH = $(CURDIR)
##############################Phony Target
.PHONY:comp simu verdi clean run_all

##############################Local Variable
SIMU_DIR    	?= $(WORK_PATH)/vcs
SCRIPTS_DIR 	?= $(WORK_PATH)/scripts
SIM_PATH    	?= $(SIMU_DIR)/sim_dir
##############################Case Selection
case        	?= 1

##############################create sim directory
$(SIM_PATH):
	mkdir -p $(SIM_PATH)

########################run compile
comp: $(SIM_PATH)
	cd $(SIM_PATH) && bsub -Is -q verify_r8 -R "rusage [mem=20G]" $(SIMU_DIR)/vcs_sim.sh

########################run simulation
simu:
	cd $(SIM_PATH) && bsub -Is -q verify_r8 -R "rusage [mem=20G]" $(SIM_PATH)/tb_top_simv -ucli -do $(SCRIPTS_DIR)/tb_dut_top_test.tcl | tee tb_dut_top_sim.log 2>&1

verdi:
	cd $(SIM_PATH) && bsub -Is -q verify_r8 -R "rusage [mem=20G]" verdi -64 -dbdir tb_top_simv.daidir -ssf tb_top_sim.fsdb &

verdi_hir:
	cd $(SIM_PATH) && bsub -Is -q verify_r8 -R "rusage [mem=20G]" verdi -64 -dbdir tb_top_simv.daidir &

############################## run all
run_all: comp simu verdi

############################## run clean
clean:
	rm -rf $(SIM_PATH)






