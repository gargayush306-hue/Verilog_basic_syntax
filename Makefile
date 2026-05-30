#Makefile for UVM Testbench

# SIMULATOR = Questa for Mentor's Questasim
# SIMULATOR = VCS for Synopsys's VCS

SIMULATOR = vcs


INC = +incdir+./* 
work= work #library name
SVTB1 =  basic_questions.sv
COVOP = -coveropt 3 +cover=bcft 
VSIMOPT= -vopt -voptargs=+acc  
VSIMBATCH= -c -do  " log -r /* ;run -all; exit"

help:
	@echo =================================================================================
	@echo "! USAGE   	--  make target                             				!"
	@echo "! clean   	=>  clean the earlier log and intermediate files.       	!"
	@echo "! comp    	=>  Create library and compile the code.                   	!"
	@echo "! run	=>  clean, compile & run the simulation in batch mode.		!" 
	@echo =================================================================================

clean : clean_$(SIMULATOR)
comp : sv_cmp_$(SIMULATOR)
run : run_test_$(SIMULATOR)


# ----------------------------- Start of Definitions for Synopsys's VCS Specific Tagets -------------------------------#

sv_cmp_vcs:
	bsub -Ip -q priority -R "select[type==LINUX64 && mem>=2000] rusage[mem=2000]" -M 4000000 Vcs +cm+lic+wait -full64 -l comp.log -sverilog -debug_access+all $(SVTB1)
	      
run_test_vcs:	clean  sv_cmp_vcs
	./simv -l vcs.log -no_save 
	
clean_vcs:
	rm -rf simv* csrc* *.tmp *.vpd *.vdb *.key *.log *hdrs.h
	clear

# ----------------------------- END of Definitions for Synopsys's VCS Specific Tagets -------------------------------#
