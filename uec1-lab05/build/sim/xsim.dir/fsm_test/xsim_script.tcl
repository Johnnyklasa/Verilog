set_param project.enableReportConfiguration 0
load_feature core
current_fileset
xsim {fsm_test} -autoloadwcfg -tclbatch {/student/jrutkowski/code/uec1-lab04/sim/fsm/commands.tcl}
