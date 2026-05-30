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
VCS= bsub -Ip -q priority -R "select[type==LINUX64 && mem>=2000] rusage[mem=2000]" -M 4000000 Vcs +cm+lic+wait -full64 -sverilog -debug_access+all -kdb -lca
help:
	@echo =================================================================================
	@echo "! USAGE   	--  make target                             				!"
	@echo "! clean   	=>  clean the earlier log and intermediate files.       	!"
	@echo "! comp    	=>  Create library and compile the code.                   	!"
	@echo "! run	=>  clean, compile & run the simulation in batch mode.		!" 
	@echo =================================================================================

clean : clean_$(SIMULATOR)
comp : compile_$(SIMULATOR)
run : run_$(SIMULATOR)


# ----------------------------- Start of Definitions for Synopsys's VCS Specific Tagets -------------------------------#

compile_%:
	 $(VCS) $(SVTB1) -top $* -o simv_$* -l comp_$*
	      
run_%:	clean 
	 $(VCS) $(SVTB1) -top $* -o simv_$* -l comp_$*
	./simv_$* -l vcs_$*.log -no_save
	
frun_%:	clean 
	 $(VCS) $(SVTB1) -top $* -o simv_$* -l comp_$*
	./simv_$* +FSDB_DUMP +fsdb+all -l vcs_$*.log -no_save +fsdbfile+$*.fsdb -kdb simv_$*.daidir
verdi_%:
	Verdi -ssf $*.fsdb -kdb simv_$*.daidir
clean_vcs:
	rm -rf simv* csrc* *.tmp *.vpd *.vdb *.key *.log *hdrs.h
	clear

# ----------------------------- END of Definitions for Synopsys's VCS Specific Tagets -------------------------------#
