# build_synth.tcl - run prologue + run.tcl in one batch session
# Used for verification runs:  BOARD=vck190 SYNTH_ONLY=1 vivado -source scripts/build_synth.tcl
source scripts/prologue.tcl
source scripts/run.tcl
