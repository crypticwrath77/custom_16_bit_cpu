#############################################
#!!!! AUTO-GENERATED FILE. DO NOT EDIT!!!!!!
#############################################

#############################################
# Manifest
#############################################
dict set sc_cfg "arg" "index" "0"
dict set sc_cfg "arg" "step" "write.views"
dict set sc_cfg "asic" "asiclib" [list "sky130hd"]
dict set sc_cfg "asic" "delaymodel" "nldm"
dict set sc_cfg "asic" "mainlib" "sky130hd"
dict set sc_cfg "asic" "maxlayer" {}
dict set sc_cfg "asic" "minlayer" {}
dict set sc_cfg "asic" "pdk" "skywater130"
dict set sc_cfg "constraint" "area" "aspectratio" 1
dict set sc_cfg "constraint" "area" "corearea" [list ]
dict set sc_cfg "constraint" "area" "coremargin" 1
dict set sc_cfg "constraint" "area" "density" 40
dict set sc_cfg "constraint" "area" "diearea" [list ]
dict set sc_cfg "constraint" "timing" "scenario" "fast" "check" [list "hold"]
dict set sc_cfg "constraint" "timing" "scenario" "fast" "libcorner" [list "fast" "generic"]
dict set sc_cfg "constraint" "timing" "scenario" "fast" "mode" {}
dict set sc_cfg "constraint" "timing" "scenario" "fast" "opcond" {}
dict set sc_cfg "constraint" "timing" "scenario" "fast" "pexcorner" "typical"
dict set sc_cfg "constraint" "timing" "scenario" "fast" "temperature" {}
dict set sc_cfg "constraint" "timing" "scenario" "slow" "check" [list "setup"]
dict set sc_cfg "constraint" "timing" "scenario" "slow" "libcorner" [list "slow" "generic"]
dict set sc_cfg "constraint" "timing" "scenario" "slow" "mode" {}
dict set sc_cfg "constraint" "timing" "scenario" "slow" "opcond" {}
dict set sc_cfg "constraint" "timing" "scenario" "slow" "pexcorner" "typical"
dict set sc_cfg "constraint" "timing" "scenario" "slow" "temperature" {}
dict set sc_cfg "constraint" "timing" "scenario" "typical" "check" [list "power"]
dict set sc_cfg "constraint" "timing" "scenario" "typical" "libcorner" [list "typical" "generic"]
dict set sc_cfg "constraint" "timing" "scenario" "typical" "mode" {}
dict set sc_cfg "constraint" "timing" "scenario" "typical" "opcond" {}
dict set sc_cfg "constraint" "timing" "scenario" "typical" "pexcorner" "typical"
dict set sc_cfg "constraint" "timing" "scenario" "typical" "temperature" {}
dict set sc_cfg "flowgraph" "asicflow-verilog" "cleanup.clean" "0" "args" [list ]
dict set sc_cfg "flowgraph" "asicflow-verilog" "cleanup.clean" "0" "input" [list [list "synthesis" "0"]]
dict set sc_cfg "flowgraph" "asicflow-verilog" "cleanup.clean" "0" "task" "cleanup_synth"
dict set sc_cfg "flowgraph" "asicflow-verilog" "cleanup.clean" "0" "taskmodule" "siliconcompiler.tools.openroad.synth_cleanup/CleanupSynthTask"
dict set sc_cfg "flowgraph" "asicflow-verilog" "cleanup.clean" "0" "tool" "openroad"
dict set sc_cfg "flowgraph" "asicflow-verilog" "cts.clock_tree_synthesis" "0" "args" [list ]
dict set sc_cfg "flowgraph" "asicflow-verilog" "cts.clock_tree_synthesis" "0" "input" [list [list "place.detailed" "0"]]
dict set sc_cfg "flowgraph" "asicflow-verilog" "cts.clock_tree_synthesis" "0" "task" "clock_tree_synthesis"
dict set sc_cfg "flowgraph" "asicflow-verilog" "cts.clock_tree_synthesis" "0" "taskmodule" "siliconcompiler.tools.openroad.clock_tree_synthesis/CTSTask"
dict set sc_cfg "flowgraph" "asicflow-verilog" "cts.clock_tree_synthesis" "0" "tool" "openroad"
dict set sc_cfg "flowgraph" "asicflow-verilog" "cts.fillcell" "0" "args" [list ]
dict set sc_cfg "flowgraph" "asicflow-verilog" "cts.fillcell" "0" "input" [list [list "cts.repair_timing" "0"]]
dict set sc_cfg "flowgraph" "asicflow-verilog" "cts.fillcell" "0" "task" "fillercell_insertion"
dict set sc_cfg "flowgraph" "asicflow-verilog" "cts.fillcell" "0" "taskmodule" "siliconcompiler.tools.openroad.fillercell_insertion/FillCellTask"
dict set sc_cfg "flowgraph" "asicflow-verilog" "cts.fillcell" "0" "tool" "openroad"
dict set sc_cfg "flowgraph" "asicflow-verilog" "cts.repair_timing" "0" "args" [list ]
dict set sc_cfg "flowgraph" "asicflow-verilog" "cts.repair_timing" "0" "input" [list [list "cts.clock_tree_synthesis" "0"]]
dict set sc_cfg "flowgraph" "asicflow-verilog" "cts.repair_timing" "0" "task" "repair_timing"
dict set sc_cfg "flowgraph" "asicflow-verilog" "cts.repair_timing" "0" "taskmodule" "siliconcompiler.tools.openroad.repair_timing/RepairTimingTask"
dict set sc_cfg "flowgraph" "asicflow-verilog" "cts.repair_timing" "0" "tool" "openroad"
dict set sc_cfg "flowgraph" "asicflow-verilog" "dfm.metal_fill" "0" "args" [list ]
dict set sc_cfg "flowgraph" "asicflow-verilog" "dfm.metal_fill" "0" "input" [list [list "route.detailed_antenna_repair" "0"]]
dict set sc_cfg "flowgraph" "asicflow-verilog" "dfm.metal_fill" "0" "task" "fillmetal_insertion"
dict set sc_cfg "flowgraph" "asicflow-verilog" "dfm.metal_fill" "0" "taskmodule" "siliconcompiler.tools.openroad.fillmetal_insertion/FillMetalTask"
dict set sc_cfg "flowgraph" "asicflow-verilog" "dfm.metal_fill" "0" "tool" "openroad"
dict set sc_cfg "flowgraph" "asicflow-verilog" "elaborate" "0" "args" [list ]
dict set sc_cfg "flowgraph" "asicflow-verilog" "elaborate" "0" "input" [list ]
dict set sc_cfg "flowgraph" "asicflow-verilog" "elaborate" "0" "task" "elaborate"
dict set sc_cfg "flowgraph" "asicflow-verilog" "elaborate" "0" "taskmodule" "siliconcompiler.tools.slang.elaborate/Elaborate"
dict set sc_cfg "flowgraph" "asicflow-verilog" "elaborate" "0" "tool" "slang"
dict set sc_cfg "flowgraph" "asicflow-verilog" "floorplan.init" "0" "args" [list ]
dict set sc_cfg "flowgraph" "asicflow-verilog" "floorplan.init" "0" "input" [list [list "cleanup.clean" "0"]]
dict set sc_cfg "flowgraph" "asicflow-verilog" "floorplan.init" "0" "task" "init_floorplan"
dict set sc_cfg "flowgraph" "asicflow-verilog" "floorplan.init" "0" "taskmodule" "siliconcompiler.tools.openroad.init_floorplan/InitFloorplanTask"
dict set sc_cfg "flowgraph" "asicflow-verilog" "floorplan.init" "0" "tool" "openroad"
dict set sc_cfg "flowgraph" "asicflow-verilog" "floorplan.macro_placement" "0" "args" [list ]
dict set sc_cfg "flowgraph" "asicflow-verilog" "floorplan.macro_placement" "0" "input" [list [list "floorplan.init" "0"]]
dict set sc_cfg "flowgraph" "asicflow-verilog" "floorplan.macro_placement" "0" "task" "macro_placement"
dict set sc_cfg "flowgraph" "asicflow-verilog" "floorplan.macro_placement" "0" "taskmodule" "siliconcompiler.tools.openroad.macro_placement/MacroPlacementTask"
dict set sc_cfg "flowgraph" "asicflow-verilog" "floorplan.macro_placement" "0" "tool" "openroad"
dict set sc_cfg "flowgraph" "asicflow-verilog" "floorplan.pin_placement" "0" "args" [list ]
dict set sc_cfg "flowgraph" "asicflow-verilog" "floorplan.pin_placement" "0" "input" [list [list "floorplan.power_grid" "0"]]
dict set sc_cfg "flowgraph" "asicflow-verilog" "floorplan.pin_placement" "0" "task" "pin_placement"
dict set sc_cfg "flowgraph" "asicflow-verilog" "floorplan.pin_placement" "0" "taskmodule" "siliconcompiler.tools.openroad.pin_placement/PinPlacementTask"
dict set sc_cfg "flowgraph" "asicflow-verilog" "floorplan.pin_placement" "0" "tool" "openroad"
dict set sc_cfg "flowgraph" "asicflow-verilog" "floorplan.power_grid" "0" "args" [list ]
dict set sc_cfg "flowgraph" "asicflow-verilog" "floorplan.power_grid" "0" "input" [list [list "floorplan.tapcell" "0"]]
dict set sc_cfg "flowgraph" "asicflow-verilog" "floorplan.power_grid" "0" "task" "power_grid"
dict set sc_cfg "flowgraph" "asicflow-verilog" "floorplan.power_grid" "0" "taskmodule" "siliconcompiler.tools.openroad.power_grid/PowerGridTask"
dict set sc_cfg "flowgraph" "asicflow-verilog" "floorplan.power_grid" "0" "tool" "openroad"
dict set sc_cfg "flowgraph" "asicflow-verilog" "floorplan.tapcell" "0" "args" [list ]
dict set sc_cfg "flowgraph" "asicflow-verilog" "floorplan.tapcell" "0" "input" [list [list "floorplan.macro_placement" "0"]]
dict set sc_cfg "flowgraph" "asicflow-verilog" "floorplan.tapcell" "0" "task" "endcap_tapcell_insertion"
dict set sc_cfg "flowgraph" "asicflow-verilog" "floorplan.tapcell" "0" "taskmodule" "siliconcompiler.tools.openroad.endcap_tapcell_insertion/EndCapTapCellTask"
dict set sc_cfg "flowgraph" "asicflow-verilog" "floorplan.tapcell" "0" "tool" "openroad"
dict set sc_cfg "flowgraph" "asicflow-verilog" "place.detailed" "0" "args" [list ]
dict set sc_cfg "flowgraph" "asicflow-verilog" "place.detailed" "0" "input" [list [list "place.repair_design" "0"]]
dict set sc_cfg "flowgraph" "asicflow-verilog" "place.detailed" "0" "task" "detailed_placement"
dict set sc_cfg "flowgraph" "asicflow-verilog" "place.detailed" "0" "taskmodule" "siliconcompiler.tools.openroad.detailed_placement/DetailedPlacementTask"
dict set sc_cfg "flowgraph" "asicflow-verilog" "place.detailed" "0" "tool" "openroad"
dict set sc_cfg "flowgraph" "asicflow-verilog" "place.global" "0" "args" [list ]
dict set sc_cfg "flowgraph" "asicflow-verilog" "place.global" "0" "input" [list [list "floorplan.pin_placement" "0"]]
dict set sc_cfg "flowgraph" "asicflow-verilog" "place.global" "0" "task" "global_placement"
dict set sc_cfg "flowgraph" "asicflow-verilog" "place.global" "0" "taskmodule" "siliconcompiler.tools.openroad.global_placement/GlobalPlacementTask"
dict set sc_cfg "flowgraph" "asicflow-verilog" "place.global" "0" "tool" "openroad"
dict set sc_cfg "flowgraph" "asicflow-verilog" "place.repair_design" "0" "args" [list ]
dict set sc_cfg "flowgraph" "asicflow-verilog" "place.repair_design" "0" "input" [list [list "place.global" "0"]]
dict set sc_cfg "flowgraph" "asicflow-verilog" "place.repair_design" "0" "task" "repair_design"
dict set sc_cfg "flowgraph" "asicflow-verilog" "place.repair_design" "0" "taskmodule" "siliconcompiler.tools.openroad.repair_design/RepairDesignTask"
dict set sc_cfg "flowgraph" "asicflow-verilog" "place.repair_design" "0" "tool" "openroad"
dict set sc_cfg "flowgraph" "asicflow-verilog" "route.antenna_repair" "0" "args" [list ]
dict set sc_cfg "flowgraph" "asicflow-verilog" "route.antenna_repair" "0" "input" [list [list "route.repair_timing" "0"]]
dict set sc_cfg "flowgraph" "asicflow-verilog" "route.antenna_repair" "0" "task" "antenna_repair"
dict set sc_cfg "flowgraph" "asicflow-verilog" "route.antenna_repair" "0" "taskmodule" "siliconcompiler.tools.openroad.antenna_repair/AntennaRepairTask"
dict set sc_cfg "flowgraph" "asicflow-verilog" "route.antenna_repair" "0" "tool" "openroad"
dict set sc_cfg "flowgraph" "asicflow-verilog" "route.detailed" "0" "args" [list ]
dict set sc_cfg "flowgraph" "asicflow-verilog" "route.detailed" "0" "input" [list [list "route.antenna_repair" "0"]]
dict set sc_cfg "flowgraph" "asicflow-verilog" "route.detailed" "0" "task" "detailed_route"
dict set sc_cfg "flowgraph" "asicflow-verilog" "route.detailed" "0" "taskmodule" "siliconcompiler.tools.openroad.detailed_route/DetailedRouteTask"
dict set sc_cfg "flowgraph" "asicflow-verilog" "route.detailed" "0" "tool" "openroad"
dict set sc_cfg "flowgraph" "asicflow-verilog" "route.detailed_antenna_repair" "0" "args" [list ]
dict set sc_cfg "flowgraph" "asicflow-verilog" "route.detailed_antenna_repair" "0" "input" [list [list "route.detailed" "0"]]
dict set sc_cfg "flowgraph" "asicflow-verilog" "route.detailed_antenna_repair" "0" "task" "detailed_route_antenna_repair"
dict set sc_cfg "flowgraph" "asicflow-verilog" "route.detailed_antenna_repair" "0" "taskmodule" "siliconcompiler.tools.openroad.detailed_route/DetailedRouteAntennaRepairTask"
dict set sc_cfg "flowgraph" "asicflow-verilog" "route.detailed_antenna_repair" "0" "tool" "openroad"
dict set sc_cfg "flowgraph" "asicflow-verilog" "route.global" "0" "args" [list ]
dict set sc_cfg "flowgraph" "asicflow-verilog" "route.global" "0" "input" [list [list "cts.fillcell" "0"]]
dict set sc_cfg "flowgraph" "asicflow-verilog" "route.global" "0" "task" "global_route"
dict set sc_cfg "flowgraph" "asicflow-verilog" "route.global" "0" "taskmodule" "siliconcompiler.tools.openroad.global_route/GlobalRouteTask"
dict set sc_cfg "flowgraph" "asicflow-verilog" "route.global" "0" "tool" "openroad"
dict set sc_cfg "flowgraph" "asicflow-verilog" "route.repair_timing" "0" "args" [list ]
dict set sc_cfg "flowgraph" "asicflow-verilog" "route.repair_timing" "0" "input" [list [list "route.global" "0"]]
dict set sc_cfg "flowgraph" "asicflow-verilog" "route.repair_timing" "0" "task" "post_route_repair_timing"
dict set sc_cfg "flowgraph" "asicflow-verilog" "route.repair_timing" "0" "taskmodule" "siliconcompiler.tools.openroad.repair_timing/PostRouteRepairTimingTask"
dict set sc_cfg "flowgraph" "asicflow-verilog" "route.repair_timing" "0" "tool" "openroad"
dict set sc_cfg "flowgraph" "asicflow-verilog" "synthesis" "0" "args" [list ]
dict set sc_cfg "flowgraph" "asicflow-verilog" "synthesis" "0" "goal" "errors" 0
dict set sc_cfg "flowgraph" "asicflow-verilog" "synthesis" "0" "input" [list [list "elaborate" "0"]]
dict set sc_cfg "flowgraph" "asicflow-verilog" "synthesis" "0" "task" "syn_asic"
dict set sc_cfg "flowgraph" "asicflow-verilog" "synthesis" "0" "taskmodule" "siliconcompiler.tools.yosys.syn_asic/ASICSynthesis"
dict set sc_cfg "flowgraph" "asicflow-verilog" "synthesis" "0" "tool" "yosys"
dict set sc_cfg "flowgraph" "asicflow-verilog" "synthesis.timing" "0" "args" [list ]
dict set sc_cfg "flowgraph" "asicflow-verilog" "synthesis.timing" "0" "input" [list [list "synthesis" "0"]]
dict set sc_cfg "flowgraph" "asicflow-verilog" "synthesis.timing" "0" "task" "timing"
dict set sc_cfg "flowgraph" "asicflow-verilog" "synthesis.timing" "0" "taskmodule" "siliconcompiler.tools.opensta.timing/TimingTask"
dict set sc_cfg "flowgraph" "asicflow-verilog" "synthesis.timing" "0" "tool" "opensta"
dict set sc_cfg "flowgraph" "asicflow-verilog" "write.gds" "0" "args" [list ]
dict set sc_cfg "flowgraph" "asicflow-verilog" "write.gds" "0" "input" [list [list "dfm.metal_fill" "0"]]
dict set sc_cfg "flowgraph" "asicflow-verilog" "write.gds" "0" "task" "export"
dict set sc_cfg "flowgraph" "asicflow-verilog" "write.gds" "0" "taskmodule" "siliconcompiler.tools.klayout.export/ExportTask"
dict set sc_cfg "flowgraph" "asicflow-verilog" "write.gds" "0" "tool" "klayout"
dict set sc_cfg "flowgraph" "asicflow-verilog" "write.views" "0" "args" [list ]
dict set sc_cfg "flowgraph" "asicflow-verilog" "write.views" "0" "input" [list [list "dfm.metal_fill" "0"]]
dict set sc_cfg "flowgraph" "asicflow-verilog" "write.views" "0" "task" "write_data"
dict set sc_cfg "flowgraph" "asicflow-verilog" "write.views" "0" "taskmodule" "siliconcompiler.tools.openroad.write_data/WriteViewsTask"
dict set sc_cfg "flowgraph" "asicflow-verilog" "write.views" "0" "tool" "openroad"
dict set sc_cfg "flowgraph" "signoffflow" "drc" "0" "args" [list ]
dict set sc_cfg "flowgraph" "signoffflow" "drc" "0" "input" [list ]
dict set sc_cfg "flowgraph" "signoffflow" "drc" "0" "task" "drc"
dict set sc_cfg "flowgraph" "signoffflow" "drc" "0" "taskmodule" "siliconcompiler.tools.magic.drc/DRCTask"
dict set sc_cfg "flowgraph" "signoffflow" "drc" "0" "tool" "magic"
dict set sc_cfg "flowgraph" "signoffflow" "extspice" "0" "args" [list ]
dict set sc_cfg "flowgraph" "signoffflow" "extspice" "0" "input" [list ]
dict set sc_cfg "flowgraph" "signoffflow" "extspice" "0" "task" "extspice"
dict set sc_cfg "flowgraph" "signoffflow" "extspice" "0" "taskmodule" "siliconcompiler.tools.magic.extspice/ExtractTask"
dict set sc_cfg "flowgraph" "signoffflow" "extspice" "0" "tool" "magic"
dict set sc_cfg "flowgraph" "signoffflow" "lvs" "0" "args" [list ]
dict set sc_cfg "flowgraph" "signoffflow" "lvs" "0" "input" [list [list "extspice" "0"]]
dict set sc_cfg "flowgraph" "signoffflow" "lvs" "0" "task" "lvs"
dict set sc_cfg "flowgraph" "signoffflow" "lvs" "0" "taskmodule" "siliconcompiler.tools.netgen.lvs/LVSTask"
dict set sc_cfg "flowgraph" "signoffflow" "lvs" "0" "tool" "netgen"
dict set sc_cfg "flowgraph" "signoffflow" "signoff" "0" "args" [list ]
dict set sc_cfg "flowgraph" "signoffflow" "signoff" "0" "input" [list [list "drc" "0"] [list "lvs" "0"]]
dict set sc_cfg "flowgraph" "signoffflow" "signoff" "0" "task" "join"
dict set sc_cfg "flowgraph" "signoffflow" "signoff" "0" "taskmodule" "siliconcompiler.tools.builtin.join/JoinTask"
dict set sc_cfg "flowgraph" "signoffflow" "signoff" "0" "tool" "builtin"
dict set sc_cfg "flowgraph" "synflow-verilog" "elaborate" "0" "args" [list ]
dict set sc_cfg "flowgraph" "synflow-verilog" "elaborate" "0" "input" [list ]
dict set sc_cfg "flowgraph" "synflow-verilog" "elaborate" "0" "task" "elaborate"
dict set sc_cfg "flowgraph" "synflow-verilog" "elaborate" "0" "taskmodule" "siliconcompiler.tools.slang.elaborate/Elaborate"
dict set sc_cfg "flowgraph" "synflow-verilog" "elaborate" "0" "tool" "slang"
dict set sc_cfg "flowgraph" "synflow-verilog" "synthesis" "0" "args" [list ]
dict set sc_cfg "flowgraph" "synflow-verilog" "synthesis" "0" "goal" "errors" 0
dict set sc_cfg "flowgraph" "synflow-verilog" "synthesis" "0" "input" [list [list "elaborate" "0"]]
dict set sc_cfg "flowgraph" "synflow-verilog" "synthesis" "0" "task" "syn_asic"
dict set sc_cfg "flowgraph" "synflow-verilog" "synthesis" "0" "taskmodule" "siliconcompiler.tools.yosys.syn_asic/ASICSynthesis"
dict set sc_cfg "flowgraph" "synflow-verilog" "synthesis" "0" "tool" "yosys"
dict set sc_cfg "flowgraph" "synflow-verilog" "timing" "0" "args" [list ]
dict set sc_cfg "flowgraph" "synflow-verilog" "timing" "0" "input" [list [list "synthesis" "0"]]
dict set sc_cfg "flowgraph" "synflow-verilog" "timing" "0" "task" "timing"
dict set sc_cfg "flowgraph" "synflow-verilog" "timing" "0" "taskmodule" "siliconcompiler.tools.opensta.timing/TimingTask"
dict set sc_cfg "flowgraph" "synflow-verilog" "timing" "0" "tool" "opensta"
dict set sc_cfg "library" "custom_16_bit_cpu" "deps" [list ]
dict set sc_cfg "library" "custom_16_bit_cpu" "fileset" "rtl" "define" [list ]
dict set sc_cfg "library" "custom_16_bit_cpu" "fileset" "rtl" "depfileset" [list ]
dict set sc_cfg "library" "custom_16_bit_cpu" "fileset" "rtl" "file" "verilog" [list "/sc_work/rtl/cpu.v" "/sc_work/rtl/alu.v" "/sc_work/rtl/regfile.v" "/sc_work/rtl/dmem.v" "/sc_work/rtl/instruction_memory.v"]
dict set sc_cfg "library" "custom_16_bit_cpu" "fileset" "rtl" "idir" [list ]
dict set sc_cfg "library" "custom_16_bit_cpu" "fileset" "rtl" "lib" [list ]
dict set sc_cfg "library" "custom_16_bit_cpu" "fileset" "rtl" "libdir" [list ]
dict set sc_cfg "library" "custom_16_bit_cpu" "fileset" "rtl" "topmodule" "cpu"
dict set sc_cfg "library" "custom_16_bit_cpu" "fileset" "rtl" "undefine" [list ]
dict set sc_cfg "library" "custom_16_bit_cpu" "fileset" "sdc" "define" [list ]
dict set sc_cfg "library" "custom_16_bit_cpu" "fileset" "sdc" "depfileset" [list ]
dict set sc_cfg "library" "custom_16_bit_cpu" "fileset" "sdc" "file" "sdc" [list "/sc_work/cpu.sdc"]
dict set sc_cfg "library" "custom_16_bit_cpu" "fileset" "sdc" "idir" [list ]
dict set sc_cfg "library" "custom_16_bit_cpu" "fileset" "sdc" "lib" [list ]
dict set sc_cfg "library" "custom_16_bit_cpu" "fileset" "sdc" "libdir" [list ]
dict set sc_cfg "library" "custom_16_bit_cpu" "fileset" "sdc" "topmodule" {}
dict set sc_cfg "library" "custom_16_bit_cpu" "fileset" "sdc" "undefine" [list ]
dict set sc_cfg "library" "custom_16_bit_cpu" "package" "description" {}
dict set sc_cfg "library" "custom_16_bit_cpu" "package" "doc" "datasheet" [list ]
dict set sc_cfg "library" "custom_16_bit_cpu" "package" "doc" "quickstart" [list ]
dict set sc_cfg "library" "custom_16_bit_cpu" "package" "doc" "reference" [list ]
dict set sc_cfg "library" "custom_16_bit_cpu" "package" "doc" "releasenotes" [list ]
dict set sc_cfg "library" "custom_16_bit_cpu" "package" "doc" "signoff" [list ]
dict set sc_cfg "library" "custom_16_bit_cpu" "package" "doc" "testplan" [list ]
dict set sc_cfg "library" "custom_16_bit_cpu" "package" "doc" "tutorial" [list ]
dict set sc_cfg "library" "custom_16_bit_cpu" "package" "doc" "userguide" [list ]
dict set sc_cfg "library" "custom_16_bit_cpu" "package" "license" [list ]
dict set sc_cfg "library" "custom_16_bit_cpu" "package" "licensefile" [list ]
dict set sc_cfg "library" "custom_16_bit_cpu" "package" "vendor" {}
dict set sc_cfg "library" "custom_16_bit_cpu" "package" "version" {}
dict set sc_cfg "library" "sky130hd" "asic" "aprfileset" [list "models.physical" "models.lvs"]
dict set sc_cfg "library" "sky130hd" "asic" "cells" "antenna" [list "sky130_fd_sc_hd__diode_2"]
dict set sc_cfg "library" "sky130hd" "asic" "cells" "clkbuf" [list "sky130_fd_sc_hd__clkbuf_1" "sky130_fd_sc_hd__clkbuf_2" "sky130_fd_sc_hd__clkbuf_4" "sky130_fd_sc_hd__clkbuf_8" "sky130_fd_sc_hd__clkbuf_16"]
dict set sc_cfg "library" "sky130hd" "asic" "cells" "clkgate" [list ]
dict set sc_cfg "library" "sky130hd" "asic" "cells" "clklogic" [list ]
dict set sc_cfg "library" "sky130hd" "asic" "cells" "decap" [list ]
dict set sc_cfg "library" "sky130hd" "asic" "cells" "dontuse" [list "sky130_fd_sc_hd__probe_p_8" "sky130_fd_sc_hd__probec_p_8" "sky130_fd_sc_hd__lpflow_bleeder_1" "sky130_fd_sc_hd__lpflow_clkbufkapwr_1" "sky130_fd_sc_hd__lpflow_clkbufkapwr_16" "sky130_fd_sc_hd__lpflow_clkbufkapwr_2" "sky130_fd_sc_hd__lpflow_clkbufkapwr_4" "sky130_fd_sc_hd__lpflow_clkbufkapwr_8" "sky130_fd_sc_hd__lpflow_clkinvkapwr_1" "sky130_fd_sc_hd__lpflow_clkinvkapwr_16" "sky130_fd_sc_hd__lpflow_clkinvkapwr_2" "sky130_fd_sc_hd__lpflow_clkinvkapwr_4" "sky130_fd_sc_hd__lpflow_clkinvkapwr_8" "sky130_fd_sc_hd__lpflow_decapkapwr_12" "sky130_fd_sc_hd__lpflow_decapkapwr_3" "sky130_fd_sc_hd__lpflow_decapkapwr_4" "sky130_fd_sc_hd__lpflow_decapkapwr_6" "sky130_fd_sc_hd__lpflow_decapkapwr_8" "sky130_fd_sc_hd__lpflow_inputiso0n_1" "sky130_fd_sc_hd__lpflow_inputiso0p_1" "sky130_fd_sc_hd__lpflow_inputiso1n_1" "sky130_fd_sc_hd__lpflow_inputiso1p_1" "sky130_fd_sc_hd__lpflow_inputisolatch_1" "sky130_fd_sc_hd__lpflow_isobufsrc_1" "sky130_fd_sc_hd__lpflow_isobufsrc_16" "sky130_fd_sc_hd__lpflow_isobufsrc_2" "sky130_fd_sc_hd__lpflow_isobufsrc_4" "sky130_fd_sc_hd__lpflow_isobufsrc_8" "sky130_fd_sc_hd__lpflow_isobufsrckapwr_16" "sky130_fd_sc_hd__lpflow_lsbuf_lh_hl_isowell_tap_1" "sky130_fd_sc_hd__lpflow_lsbuf_lh_hl_isowell_tap_2" "sky130_fd_sc_hd__lpflow_lsbuf_lh_hl_isowell_tap_4" "sky130_fd_sc_hd__lpflow_lsbuf_lh_isowell_4" "sky130_fd_sc_hd__lpflow_lsbuf_lh_isowell_tap_1" "sky130_fd_sc_hd__lpflow_lsbuf_lh_isowell_tap_2" "sky130_fd_sc_hd__lpflow_lsbuf_lh_isowell_tap_4"]
dict set sc_cfg "library" "sky130hd" "asic" "cells" "endcap" [list "sky130_fd_sc_hd__decap_4"]
dict set sc_cfg "library" "sky130hd" "asic" "cells" "filler" [list "sky130_fd_sc_hd__fill_1" "sky130_fd_sc_hd__fill_2" "sky130_fd_sc_hd__fill_4" "sky130_fd_sc_hd__fill_8"]
dict set sc_cfg "library" "sky130hd" "asic" "cells" "hold" [list "sky130_fd_sc_hd__dlygate4sd1_1" "sky130_fd_sc_hd__dlygate4sd2_1" "sky130_fd_sc_hd__dlygate4sd3_1" "sky130_fd_sc_hd__dlymetal6s2s_1" "sky130_fd_sc_hd__dlymetal6s4s_1" "sky130_fd_sc_hd__dlymetal6s6s_1"]
dict set sc_cfg "library" "sky130hd" "asic" "cells" "physicalonly" [list ]
dict set sc_cfg "library" "sky130hd" "asic" "cells" "tap" [list "sky130_fd_sc_hd__tapvpwrvgnd_1"]
dict set sc_cfg "library" "sky130hd" "asic" "cells" "tie" [list "sky130_fd_sc_hd__conb_1"]
dict set sc_cfg "library" "sky130hd" "asic" "libcornerfileset" "fast" "nldm" [list "models.timing.fast.nldm"]
dict set sc_cfg "library" "sky130hd" "asic" "libcornerfileset" "slow" "nldm" [list "models.timing.slow.nldm"]
dict set sc_cfg "library" "sky130hd" "asic" "libcornerfileset" "typical" "nldm" [list "models.timing.typical.nldm"]
dict set sc_cfg "library" "sky130hd" "asic" "pdk" "skywater130"
dict set sc_cfg "library" "sky130hd" "asic" "site" [list "unithd" "unithddbl"]
dict set sc_cfg "library" "sky130hd" "asic" "stackup" [list "5M1LI"]
dict set sc_cfg "library" "sky130hd" "dataroot" "lambdapdk" "path" "python+https://github.com/siliconcompiler/lambdapdk/archive/?python=***"
dict set sc_cfg "library" "sky130hd" "dataroot" "lambdapdk" "tag" "v0.2.23"
dict set sc_cfg "library" "sky130hd" "deps" [list "skywater130"]
dict set sc_cfg "library" "sky130hd" "fileset" "models.lvs" "define" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.lvs" "depfileset" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.lvs" "file" "cdl" [list "/root/.sc/cache/dataroot/lambdapdk-v0.2.23-fe962cb43839c2dc/lambdapdk/sky130/libs/sky130hd/cdl/sky130_fd_sc_hd.cdl"]
dict set sc_cfg "library" "sky130hd" "fileset" "models.lvs" "idir" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.lvs" "lib" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.lvs" "libdir" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.lvs" "topmodule" {}
dict set sc_cfg "library" "sky130hd" "fileset" "models.lvs" "undefine" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.physical" "define" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.physical" "depfileset" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.physical" "file" "gds" [list "/root/.sc/cache/dataroot/lambdapdk-v0.2.23-fe962cb43839c2dc/lambdapdk/sky130/libs/sky130hd/gds/sky130_fd_sc_hd.gds"]
dict set sc_cfg "library" "sky130hd" "fileset" "models.physical" "file" "lef" [list "/root/.sc/cache/dataroot/lambdapdk-v0.2.23-fe962cb43839c2dc/lambdapdk/sky130/libs/sky130hd/lef/sky130_fd_sc_hd_merged.lef"]
dict set sc_cfg "library" "sky130hd" "fileset" "models.physical" "idir" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.physical" "lib" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.physical" "libdir" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.physical" "topmodule" {}
dict set sc_cfg "library" "sky130hd" "fileset" "models.physical" "undefine" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.sim" "define" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.sim" "depfileset" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.sim" "file" "verilog" [list "/root/.sc/cache/dataroot/lambdapdk-v0.2.23-fe962cb43839c2dc/lambdapdk/sky130/libs/sky130hd/verilog/sky130_fd_sc_hd.v" "/root/.sc/cache/dataroot/lambdapdk-v0.2.23-fe962cb43839c2dc/lambdapdk/sky130/libs/sky130hd/verilog/primitives.v"]
dict set sc_cfg "library" "sky130hd" "fileset" "models.sim" "idir" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.sim" "lib" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.sim" "libdir" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.sim" "topmodule" {}
dict set sc_cfg "library" "sky130hd" "fileset" "models.sim" "undefine" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.timing.fast.nldm" "define" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.timing.fast.nldm" "depfileset" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.timing.fast.nldm" "file" "liberty" [list "/root/.sc/cache/dataroot/lambdapdk-v0.2.23-fe962cb43839c2dc/lambdapdk/sky130/libs/sky130hd/nldm/sky130_fd_sc_hd__ff_100C_1v95.lib.gz"]
dict set sc_cfg "library" "sky130hd" "fileset" "models.timing.fast.nldm" "idir" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.timing.fast.nldm" "lib" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.timing.fast.nldm" "libdir" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.timing.fast.nldm" "topmodule" {}
dict set sc_cfg "library" "sky130hd" "fileset" "models.timing.fast.nldm" "undefine" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.timing.slow.nldm" "define" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.timing.slow.nldm" "depfileset" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.timing.slow.nldm" "file" "liberty" [list "/root/.sc/cache/dataroot/lambdapdk-v0.2.23-fe962cb43839c2dc/lambdapdk/sky130/libs/sky130hd/nldm/sky130_fd_sc_hd__ss_n40C_1v40.lib.gz"]
dict set sc_cfg "library" "sky130hd" "fileset" "models.timing.slow.nldm" "idir" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.timing.slow.nldm" "lib" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.timing.slow.nldm" "libdir" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.timing.slow.nldm" "topmodule" {}
dict set sc_cfg "library" "sky130hd" "fileset" "models.timing.slow.nldm" "undefine" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.timing.typical.nldm" "define" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.timing.typical.nldm" "depfileset" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.timing.typical.nldm" "file" "liberty" [list "/root/.sc/cache/dataroot/lambdapdk-v0.2.23-fe962cb43839c2dc/lambdapdk/sky130/libs/sky130hd/nldm/sky130_fd_sc_hd__tt_025C_1v80.lib.gz"]
dict set sc_cfg "library" "sky130hd" "fileset" "models.timing.typical.nldm" "idir" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.timing.typical.nldm" "lib" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.timing.typical.nldm" "libdir" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "models.timing.typical.nldm" "topmodule" {}
dict set sc_cfg "library" "sky130hd" "fileset" "models.timing.typical.nldm" "undefine" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "openroad.globalconnect" "define" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "openroad.globalconnect" "depfileset" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "openroad.globalconnect" "file" "tcl" [list "/root/.sc/cache/dataroot/lambdapdk-v0.2.23-fe962cb43839c2dc/lambdapdk/sky130/libs/sky130hd/apr/openroad/global_connect.tcl"]
dict set sc_cfg "library" "sky130hd" "fileset" "openroad.globalconnect" "idir" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "openroad.globalconnect" "lib" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "openroad.globalconnect" "libdir" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "openroad.globalconnect" "topmodule" {}
dict set sc_cfg "library" "sky130hd" "fileset" "openroad.globalconnect" "undefine" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "openroad.powergrid" "define" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "openroad.powergrid" "depfileset" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "openroad.powergrid" "file" "tcl" [list "/root/.sc/cache/dataroot/lambdapdk-v0.2.23-fe962cb43839c2dc/lambdapdk/sky130/libs/sky130hd/apr/openroad/pdngen.tcl"]
dict set sc_cfg "library" "sky130hd" "fileset" "openroad.powergrid" "idir" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "openroad.powergrid" "lib" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "openroad.powergrid" "libdir" [list ]
dict set sc_cfg "library" "sky130hd" "fileset" "openroad.powergrid" "topmodule" {}
dict set sc_cfg "library" "sky130hd" "fileset" "openroad.powergrid" "undefine" [list ]
dict set sc_cfg "library" "sky130hd" "package" "description" {}
dict set sc_cfg "library" "sky130hd" "package" "doc" "datasheet" [list ]
dict set sc_cfg "library" "sky130hd" "package" "doc" "quickstart" [list ]
dict set sc_cfg "library" "sky130hd" "package" "doc" "reference" [list ]
dict set sc_cfg "library" "sky130hd" "package" "doc" "releasenotes" [list ]
dict set sc_cfg "library" "sky130hd" "package" "doc" "signoff" [list ]
dict set sc_cfg "library" "sky130hd" "package" "doc" "testplan" [list ]
dict set sc_cfg "library" "sky130hd" "package" "doc" "tutorial" [list ]
dict set sc_cfg "library" "sky130hd" "package" "doc" "userguide" [list ]
dict set sc_cfg "library" "sky130hd" "package" "license" [list ]
dict set sc_cfg "library" "sky130hd" "package" "licensefile" [list ]
dict set sc_cfg "library" "sky130hd" "package" "vendor" {}
dict set sc_cfg "library" "sky130hd" "package" "version" "v0_0_2"
dict set sc_cfg "library" "sky130hd" "tool" "bambu" "clock_multiplier" 1
dict set sc_cfg "library" "sky130hd" "tool" "bambu" "device" {}
dict set sc_cfg "library" "sky130hd" "tool" "klayout" "allow_missing_cell" [list ]
dict set sc_cfg "library" "sky130hd" "tool" "openroad" "detailed_cell_padding" 0
dict set sc_cfg "library" "sky130hd" "tool" "openroad" "global_cell_padding" 0
dict set sc_cfg "library" "sky130hd" "tool" "openroad" "global_connect_fileset" [list "openroad.globalconnect"]
dict set sc_cfg "library" "sky130hd" "tool" "openroad" "macro_placement_halo" [list 40 40]
dict set sc_cfg "library" "sky130hd" "tool" "openroad" "multibit_ff_cells" [list ]
dict set sc_cfg "library" "sky130hd" "tool" "openroad" "place_density" 0.6
dict set sc_cfg "library" "sky130hd" "tool" "openroad" "power_grid_fileset" [list "openroad.powergrid"]
dict set sc_cfg "library" "sky130hd" "tool" "openroad" "scan_chain_cells" [list ]
dict set sc_cfg "library" "sky130hd" "tool" "openroad" "tapcells" "/root/.sc/cache/dataroot/lambdapdk-v0.2.23-fe962cb43839c2dc/lambdapdk/sky130/libs/sky130hd/apr/openroad/tapcell.tcl"
dict set sc_cfg "library" "sky130hd" "tool" "openroad" "tiehigh_cell" [list "sky130_fd_sc_hd__conb_1" "HI"]
dict set sc_cfg "library" "sky130hd" "tool" "openroad" "tielow_cell" [list "sky130_fd_sc_hd__conb_1" "LO"]
dict set sc_cfg "library" "sky130hd" "tool" "openroad" "tracks" {}
dict set sc_cfg "library" "sky130hd" "tool" "yosys" "abc_clock_multiplier" 1000
dict set sc_cfg "library" "sky130hd" "tool" "yosys" "abc_constraint_load" 11
dict set sc_cfg "library" "sky130hd" "tool" "yosys" "addermap" "/root/.sc/cache/dataroot/lambdapdk-v0.2.23-fe962cb43839c2dc/lambdapdk/sky130/libs/sky130hd/techmap/yosys/cells_adders.v"
dict set sc_cfg "library" "sky130hd" "tool" "yosys" "blackbox_fileset" [list ]
dict set sc_cfg "library" "sky130hd" "tool" "yosys" "buffer_cell" [list "sky130_fd_sc_hd__buf_4" "A" "X"]
dict set sc_cfg "library" "sky130hd" "tool" "yosys" "driver_cell" "sky130_fd_sc_hd__buf_4"
dict set sc_cfg "library" "sky130hd" "tool" "yosys" "synthesis_fileset" [list ]
dict set sc_cfg "library" "sky130hd" "tool" "yosys" "techmap" [list "/root/.sc/cache/dataroot/lambdapdk-v0.2.23-fe962cb43839c2dc/lambdapdk/sky130/libs/sky130hd/techmap/yosys/cells_latch.v"]
dict set sc_cfg "library" "sky130hd" "tool" "yosys" "tiehigh_cell" [list "sky130_fd_sc_hd__conb_1" "HI"]
dict set sc_cfg "library" "sky130hd" "tool" "yosys" "tielow_cell" [list "sky130_fd_sc_hd__conb_1" "LO"]
dict set sc_cfg "library" "sky130hd" "tool" "yosys" "tristatebuffermap" "/root/.sc/cache/dataroot/lambdapdk-v0.2.23-fe962cb43839c2dc/lambdapdk/sky130/libs/sky130hd/techmap/yosys/cells_tristatebuf.v"
dict set sc_cfg "library" "skywater130" "dataroot" "lambdapdk" "path" "python+https://github.com/siliconcompiler/lambdapdk/archive/?python=***"
dict set sc_cfg "library" "skywater130" "dataroot" "lambdapdk" "tag" "v0.2.23"
dict set sc_cfg "library" "skywater130" "deps" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "klayout.techmap" "define" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "klayout.techmap" "depfileset" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "klayout.techmap" "file" "display" [list "/root/.sc/cache/dataroot/lambdapdk-v0.2.23-fe962cb43839c2dc/lambdapdk/sky130/base/setup/klayout/sky130A.lyp"]
dict set sc_cfg "library" "skywater130" "fileset" "klayout.techmap" "file" "layermap" [list "/root/.sc/cache/dataroot/lambdapdk-v0.2.23-fe962cb43839c2dc/lambdapdk/sky130/base/setup/klayout/skywater130.lyt"]
dict set sc_cfg "library" "skywater130" "fileset" "klayout.techmap" "idir" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "klayout.techmap" "lib" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "klayout.techmap" "libdir" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "klayout.techmap" "topmodule" {}
dict set sc_cfg "library" "skywater130" "fileset" "klayout.techmap" "undefine" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "magic.drc" "define" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "magic.drc" "depfileset" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "magic.drc" "file" "tech" [list "/root/.sc/cache/dataroot/lambdapdk-v0.2.23-fe962cb43839c2dc/lambdapdk/sky130/base/setup/magic/sky130A.tech"]
dict set sc_cfg "library" "skywater130" "fileset" "magic.drc" "idir" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "magic.drc" "lib" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "magic.drc" "libdir" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "magic.drc" "topmodule" {}
dict set sc_cfg "library" "skywater130" "fileset" "magic.drc" "undefine" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "netgen.lvs" "define" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "netgen.lvs" "depfileset" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "netgen.lvs" "file" "tcl" [list "/root/.sc/cache/dataroot/lambdapdk-v0.2.23-fe962cb43839c2dc/lambdapdk/sky130/base/setup/netgen/lvs_setup.tcl"]
dict set sc_cfg "library" "skywater130" "fileset" "netgen.lvs" "idir" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "netgen.lvs" "lib" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "netgen.lvs" "libdir" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "netgen.lvs" "topmodule" {}
dict set sc_cfg "library" "skywater130" "fileset" "netgen.lvs" "undefine" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.fill" "define" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.fill" "depfileset" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.fill" "file" "fill" [list "/root/.sc/cache/dataroot/lambdapdk-v0.2.23-fe962cb43839c2dc/lambdapdk/sky130/base/dfm/fill.json"]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.fill" "idir" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.fill" "lib" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.fill" "libdir" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.fill" "topmodule" {}
dict set sc_cfg "library" "skywater130" "fileset" "openroad.fill" "undefine" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.pex.maximum" "define" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.pex.maximum" "depfileset" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.pex.maximum" "file" "openrcx" [list "/root/.sc/cache/dataroot/lambdapdk-v0.2.23-fe962cb43839c2dc/lambdapdk/sky130/base/pex/openroad/maximum.rules"]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.pex.maximum" "idir" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.pex.maximum" "lib" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.pex.maximum" "libdir" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.pex.maximum" "topmodule" {}
dict set sc_cfg "library" "skywater130" "fileset" "openroad.pex.maximum" "undefine" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.pex.minimum" "define" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.pex.minimum" "depfileset" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.pex.minimum" "file" "openrcx" [list "/root/.sc/cache/dataroot/lambdapdk-v0.2.23-fe962cb43839c2dc/lambdapdk/sky130/base/pex/openroad/minimum.rules"]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.pex.minimum" "idir" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.pex.minimum" "lib" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.pex.minimum" "libdir" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.pex.minimum" "topmodule" {}
dict set sc_cfg "library" "skywater130" "fileset" "openroad.pex.minimum" "undefine" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.pex.typical" "define" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.pex.typical" "depfileset" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.pex.typical" "file" "openrcx" [list "/root/.sc/cache/dataroot/lambdapdk-v0.2.23-fe962cb43839c2dc/lambdapdk/sky130/base/pex/openroad/typical.rules"]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.pex.typical" "idir" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.pex.typical" "lib" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.pex.typical" "libdir" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "openroad.pex.typical" "topmodule" {}
dict set sc_cfg "library" "skywater130" "fileset" "openroad.pex.typical" "undefine" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "views.lef" "define" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "views.lef" "depfileset" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "views.lef" "file" "lef" [list "/root/.sc/cache/dataroot/lambdapdk-v0.2.23-fe962cb43839c2dc/lambdapdk/sky130/base/apr/sky130_fd_sc.tlef"]
dict set sc_cfg "library" "skywater130" "fileset" "views.lef" "idir" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "views.lef" "lib" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "views.lef" "libdir" [list ]
dict set sc_cfg "library" "skywater130" "fileset" "views.lef" "topmodule" {}
dict set sc_cfg "library" "skywater130" "fileset" "views.lef" "undefine" [list ]
dict set sc_cfg "library" "skywater130" "package" "description" {}
dict set sc_cfg "library" "skywater130" "package" "doc" "datasheet" [list ]
dict set sc_cfg "library" "skywater130" "package" "doc" "quickstart" [list ]
dict set sc_cfg "library" "skywater130" "package" "doc" "reference" [list ]
dict set sc_cfg "library" "skywater130" "package" "doc" "releasenotes" [list ]
dict set sc_cfg "library" "skywater130" "package" "doc" "signoff" [list ]
dict set sc_cfg "library" "skywater130" "package" "doc" "testplan" [list ]
dict set sc_cfg "library" "skywater130" "package" "doc" "tutorial" [list ]
dict set sc_cfg "library" "skywater130" "package" "doc" "userguide" [list ]
dict set sc_cfg "library" "skywater130" "package" "license" [list ]
dict set sc_cfg "library" "skywater130" "package" "licensefile" [list ]
dict set sc_cfg "library" "skywater130" "package" "vendor" {}
dict set sc_cfg "library" "skywater130" "package" "version" "v0_0_2"
dict set sc_cfg "library" "skywater130" "pdk" "aprtechfileset" "klayout" [list "views.lef"]
dict set sc_cfg "library" "skywater130" "pdk" "aprtechfileset" "magic" [list "views.lef"]
dict set sc_cfg "library" "skywater130" "pdk" "aprtechfileset" "openroad" [list "views.lef"]
dict set sc_cfg "library" "skywater130" "pdk" "d0" {}
dict set sc_cfg "library" "skywater130" "pdk" "displayfileset" "klayout" [list "klayout.techmap"]
dict set sc_cfg "library" "skywater130" "pdk" "drc" "runsetfileset" "magic" "basic" [list "magic.drc"]
dict set sc_cfg "library" "skywater130" "pdk" "edgemargin" {}
dict set sc_cfg "library" "skywater130" "pdk" "fill" "runsetfileset" "openroad" "beol" [list "openroad.fill"]
dict set sc_cfg "library" "skywater130" "pdk" "foundry" "skywater"
dict set sc_cfg "library" "skywater130" "pdk" "layermapfileset" "klayout" "def" "klayout" [list "klayout.techmap"]
dict set sc_cfg "library" "skywater130" "pdk" "lvs" "runsetfileset" "netgen" "basic" [list "netgen.lvs"]
dict set sc_cfg "library" "skywater130" "pdk" "maxlayer" "met5"
dict set sc_cfg "library" "skywater130" "pdk" "minlayer" "met1"
dict set sc_cfg "library" "skywater130" "pdk" "node" 130
dict set sc_cfg "library" "skywater130" "pdk" "pexmodelfileset" "openroad" "maximum" [list "openroad.pex.maximum"]
dict set sc_cfg "library" "skywater130" "pdk" "pexmodelfileset" "openroad" "minimum" [list "openroad.pex.minimum"]
dict set sc_cfg "library" "skywater130" "pdk" "pexmodelfileset" "openroad" "typical" [list "openroad.pex.typical"]
dict set sc_cfg "library" "skywater130" "pdk" "scribe" [list ]
dict set sc_cfg "library" "skywater130" "pdk" "stackup" "5M1LI"
dict set sc_cfg "library" "skywater130" "pdk" "unitcost" {}
dict set sc_cfg "library" "skywater130" "pdk" "wafersize" {}
dict set sc_cfg "library" "skywater130" "tool" "klayout" "drc_params" [list ]
dict set sc_cfg "library" "skywater130" "tool" "klayout" "hide_layers" [list "areaid.standardc"]
dict set sc_cfg "library" "skywater130" "tool" "klayout" "units" {}
dict set sc_cfg "library" "skywater130" "tool" "openroad" "drt_disable_via_gen" false
dict set sc_cfg "library" "skywater130" "tool" "openroad" "drt_process_node" {}
dict set sc_cfg "library" "skywater130" "tool" "openroad" "drt_repair_pdn_vias" {}
dict set sc_cfg "library" "skywater130" "tool" "openroad" "drt_via_in_pin_layers" [list ]
dict set sc_cfg "library" "skywater130" "tool" "openroad" "globalroutingderating" [list [list "li1" 1] [list "met1" 0.4] [list "met2" 0.4] [list "met3" 0.3] [list "met4" 0.3] [list "met5" 0.3]]
dict set sc_cfg "library" "skywater130" "tool" "openroad" "pin_layer_horizontal" [list "met3"]
dict set sc_cfg "library" "skywater130" "tool" "openroad" "pin_layer_vertical" [list "met2"]
dict set sc_cfg "library" "skywater130" "tool" "openroad" "rccorrection" [list [list "minimum" "met1" {} 0.994] [list "minimum" "met2" {} 0.9971] [list "minimum" "met3" {} 0.9982] [list "minimum" "met4" {} 0.999] [list "minimum" "met5" {} 0.9996] [list "typical" "met1" {} 0.994] [list "typical" "met2" {} 0.9971] [list "typical" "met3" {} 0.9982] [list "typical" "met4" {} 0.999] [list "typical" "met5" {} 0.9996] [list "maximum" "met1" {} 0.994] [list "maximum" "met2" {} 0.9971] [list "maximum" "met3" {} 0.9982] [list "maximum" "met4" {} 0.999] [list "maximum" "met5" {} 0.9996]]
dict set sc_cfg "library" "skywater130" "tool" "openroad" "rclayer" [list [list "minimum" "routing" "li1" 54.1176 8.85038e-17] [list "minimum" "routing" "met1" 0.75 8.55626e-17] [list "minimum" "routing" "met2" 0.75 6.85688e-17] [list "minimum" "routing" "met3" 0.126667 7.82352e-17] [list "minimum" "routing" "met4" 0.126667 7.13804e-17] [list "minimum" "routing" "met5" 0.01325 8.39864e-17] [list "minimum" "via" "mcon" 1.6 {}] [list "minimum" "via" "via" 4 {}] [list "minimum" "via" "via2" 0.5 {}] [list "minimum" "via" "via3" 0.5 {}] [list "minimum" "via" "via4" 0.012 {}] [list "typical" "routing" "li1" 75.2941 8.85038e-17] [list "typical" "routing" "met1" 0.892857 8.55626e-17] [list "typical" "routing" "met2" 0.892857 6.85688e-17] [list "typical" "routing" "met3" 0.156667 7.82352e-17] [list "typical" "routing" "met4" 0.156667 7.13804e-17] [list "typical" "routing" "met5" 0.0178125 8.39864e-17] [list "typical" "via" "mcon" 9.3 {}] [list "typical" "via" "via" 9 {}] [list "typical" "via" "via2" 3.41 {}] [list "typical" "via" "via3" 3.41 {}] [list "typical" "via" "via4" 0.38 {}] [list "maximum" "routing" "li1" 100 8.85038e-17] [list "maximum" "routing" "met1" 1.03571 8.55626e-17] [list "maximum" "routing" "met2" 1.03571 6.85688e-17] [list "maximum" "routing" "met3" 0.186667 7.82352e-17] [list "maximum" "routing" "met4" 0.186667 7.13804e-17] [list "maximum" "routing" "met5" 0.022375 8.39864e-17] [list "maximum" "via" "mcon" 23 {}] [list "maximum" "via" "via" 30 {}] [list "maximum" "via" "via2" 8 {}] [list "maximum" "via" "via3" 8 {}] [list "maximum" "via" "via4" 0.891 {}]]
dict set sc_cfg "library" "skywater130" "tool" "openroad" "rclayer_clock" "met5"
dict set sc_cfg "library" "skywater130" "tool" "openroad" "rclayer_signal" "met3"
dict set sc_cfg "library" "skywater130" "tool" "openroad" "rcx_maxlayer" {}
dict set sc_cfg "metric" "averagepower" {}
dict set sc_cfg "metric" "buffers" {}
dict set sc_cfg "metric" "cellarea" {}
dict set sc_cfg "metric" "cells" {}
dict set sc_cfg "metric" "drcs" {}
dict set sc_cfg "metric" "drvs" {}
dict set sc_cfg "metric" "errors" {}
dict set sc_cfg "metric" "exetime" {}
dict set sc_cfg "metric" "fmax" {}
dict set sc_cfg "metric" "holdpaths" {}
dict set sc_cfg "metric" "holdskew" {}
dict set sc_cfg "metric" "holdslack" {}
dict set sc_cfg "metric" "holdtns" {}
dict set sc_cfg "metric" "holdwns" {}
dict set sc_cfg "metric" "inverters" {}
dict set sc_cfg "metric" "irdrop" {}
dict set sc_cfg "metric" "leakagepower" {}
dict set sc_cfg "metric" "logicdepth" {}
dict set sc_cfg "metric" "macroarea" {}
dict set sc_cfg "metric" "macros" {}
dict set sc_cfg "metric" "memory" {}
dict set sc_cfg "metric" "nets" {}
dict set sc_cfg "metric" "overflow" {}
dict set sc_cfg "metric" "padcellarea" {}
dict set sc_cfg "metric" "peakpower" {}
dict set sc_cfg "metric" "pins" {}
dict set sc_cfg "metric" "registers" {}
dict set sc_cfg "metric" "setuppaths" {}
dict set sc_cfg "metric" "setupskew" {}
dict set sc_cfg "metric" "setupslack" {}
dict set sc_cfg "metric" "setuptns" {}
dict set sc_cfg "metric" "setupwns" {}
dict set sc_cfg "metric" "stdcellarea" {}
dict set sc_cfg "metric" "tasktime" {}
dict set sc_cfg "metric" "totalarea" {}
dict set sc_cfg "metric" "totaltime" {}
dict set sc_cfg "metric" "transistors" {}
dict set sc_cfg "metric" "unconstrained" {}
dict set sc_cfg "metric" "utilization" {}
dict set sc_cfg "metric" "vias" {}
dict set sc_cfg "metric" "warnings" {}
dict set sc_cfg "metric" "wirelength" {}
dict set sc_cfg "option" "alias" [list ]
dict set sc_cfg "option" "autoissue" false
dict set sc_cfg "option" "breakpoint" false
dict set sc_cfg "option" "builddir" "/sc_work/build"
dict set sc_cfg "option" "cachedir" {}
dict set sc_cfg "option" "clean" false
dict set sc_cfg "option" "continue" false
dict set sc_cfg "option" "credentials" {}
dict set sc_cfg "option" "design" "custom_16_bit_cpu"
dict set sc_cfg "option" "fileset" [list "rtl" "sdc"]
dict set sc_cfg "option" "flow" "asicflow-verilog"
dict set sc_cfg "option" "from" [list ]
dict set sc_cfg "option" "hash" false
dict set sc_cfg "option" "jobincr" false
dict set sc_cfg "option" "jobname" "job0"
dict set sc_cfg "option" "nice" {}
dict set sc_cfg "option" "nodashboard" false
dict set sc_cfg "option" "nodisplay" true
dict set sc_cfg "option" "novercheck" false
dict set sc_cfg "option" "optmode" 0
dict set sc_cfg "option" "prune" [list ]
dict set sc_cfg "option" "quiet" false
dict set sc_cfg "option" "remote" false
dict set sc_cfg "option" "scheduler" "cores" {}
dict set sc_cfg "option" "scheduler" "defer" {}
dict set sc_cfg "option" "scheduler" "maxnodes" {}
dict set sc_cfg "option" "scheduler" "maxthreads" {}
dict set sc_cfg "option" "scheduler" "memory" {}
dict set sc_cfg "option" "scheduler" "msgcontact" [list ]
dict set sc_cfg "option" "scheduler" "msgevent" [list ]
dict set sc_cfg "option" "scheduler" "name" {}
dict set sc_cfg "option" "scheduler" "options" [list ]
dict set sc_cfg "option" "scheduler" "queue" {}
dict set sc_cfg "option" "timeout" {}
dict set sc_cfg "option" "to" [list ]
dict set sc_cfg "option" "track" false
dict set sc_cfg "record" "arch" {}
dict set sc_cfg "record" "distro" {}
dict set sc_cfg "record" "endtime" {}
dict set sc_cfg "record" "inputnode" [list [list "route.detailed_antenna_repair" "0"]]
dict set sc_cfg "record" "ipaddr" {}
dict set sc_cfg "record" "kernelversion" {}
dict set sc_cfg "record" "macaddr" {}
dict set sc_cfg "record" "machine" {}
dict set sc_cfg "record" "osversion" {}
dict set sc_cfg "record" "platform" {}
dict set sc_cfg "record" "publickey" {}
dict set sc_cfg "record" "pythonpackage" [list "backports.zstd==1.8.1" "certifi==2026.11.20" "cffi==2.1.1" "charset-normalizer==3.5.3" "cryptography==50.0.2" "distro==1.9.0" "docker==7.2.0" "fasteners==0.20" "gitdb==4.0.12" "GitPython==3.2.1" "graphviz==0.21" "idna==3.20" "Jinja2==3.1.6" "lambdalib==0.13.3" "lambdapdk==0.2.23" "markdown-it-py==4.3.0" "MarkupSafe==3.0.4" "mdurl==0.1.2" "nanobind-backend==1.0.0" "orjson==3.13.0" "packaging==26.4" "pillow==13.0.0" "pip==24.0" "psutil==7.2.2" "pycparser==3.12" "PyGithub==2.10.0" "Pygments==2.21.0" "PyJWT==2.15.1" "PyNaCl==1.6.2" "pyslang==12.2.0" "PyYAML==6.0.4" "requests==2.34.2" "rich==15.0.0" "siliconcompiler @ file:///sc_work/siliconcompiler" "smmap==5.0.3" "typing_extensions==4.16.0" "urllib3==2.8.0"]
dict set sc_cfg "record" "pythonversion" "3.12.3"
dict set sc_cfg "record" "region" {}
dict set sc_cfg "record" "remoteid" {}
dict set sc_cfg "record" "scversion" "0.39.1"
dict set sc_cfg "record" "starttime" "2026-12-06 13:32:28.551842"
dict set sc_cfg "record" "status" "running"
dict set sc_cfg "record" "toolargs" {}
dict set sc_cfg "record" "toolexitcode" {}
dict set sc_cfg "record" "toolpath" "/sc_tools/bin/openroad"
dict set sc_cfg "record" "toolversion" "26Q4-3009-gd0bead1168"
dict set sc_cfg "record" "userid" {}
dict set sc_cfg "schemaversion" "0.58.1"
dict set sc_cfg "tool" "builtin" "task" "join" "exe" {}
dict set sc_cfg "tool" "builtin" "task" "join" "format" {}
dict set sc_cfg "tool" "builtin" "task" "join" "input" [list ]
dict set sc_cfg "tool" "builtin" "task" "join" "option" [list ]
dict set sc_cfg "tool" "builtin" "task" "join" "output" [list ]
dict set sc_cfg "tool" "builtin" "task" "join" "path" {}
dict set sc_cfg "tool" "builtin" "task" "join" "postscript" [list ]
dict set sc_cfg "tool" "builtin" "task" "join" "prescript" [list ]
dict set sc_cfg "tool" "builtin" "task" "join" "refdir" [list ]
dict set sc_cfg "tool" "builtin" "task" "join" "require" [list ]
dict set sc_cfg "tool" "builtin" "task" "join" "script" [list ]
dict set sc_cfg "tool" "builtin" "task" "join" "stderr" "destination" "log"
dict set sc_cfg "tool" "builtin" "task" "join" "stderr" "suffix" "log"
dict set sc_cfg "tool" "builtin" "task" "join" "stdout" "destination" "log"
dict set sc_cfg "tool" "builtin" "task" "join" "stdout" "suffix" "log"
dict set sc_cfg "tool" "builtin" "task" "join" "threads" {}
dict set sc_cfg "tool" "builtin" "task" "join" "vendor" {}
dict set sc_cfg "tool" "builtin" "task" "join" "version" [list ]
dict set sc_cfg "tool" "builtin" "task" "join" "vswitch" [list ]
dict set sc_cfg "tool" "builtin" "task" "join" "warningoff" [list ]
dict set sc_cfg "tool" "klayout" "task" "export" "dataroot" "refdir" "path" "python://siliconcompiler/tools/klayout"
dict set sc_cfg "tool" "klayout" "task" "export" "dataroot" "refdir" "tag" {}
dict set sc_cfg "tool" "klayout" "task" "export" "env" "PYTHONUNBUFFERED" {}
dict set sc_cfg "tool" "klayout" "task" "export" "env" "QT_QPA_PLATFORM" {}
dict set sc_cfg "tool" "klayout" "task" "export" "exe" {}
dict set sc_cfg "tool" "klayout" "task" "export" "format" {}
dict set sc_cfg "tool" "klayout" "task" "export" "input" [list ]
dict set sc_cfg "tool" "klayout" "task" "export" "option" [list ]
dict set sc_cfg "tool" "klayout" "task" "export" "output" [list ]
dict set sc_cfg "tool" "klayout" "task" "export" "path" {}
dict set sc_cfg "tool" "klayout" "task" "export" "postscript" [list ]
dict set sc_cfg "tool" "klayout" "task" "export" "prescript" [list ]
dict set sc_cfg "tool" "klayout" "task" "export" "refdir" [list ]
dict set sc_cfg "tool" "klayout" "task" "export" "regex" "errors" [list ]
dict set sc_cfg "tool" "klayout" "task" "export" "regex" "warnings" [list ]
dict set sc_cfg "tool" "klayout" "task" "export" "report" "errors" [list ]
dict set sc_cfg "tool" "klayout" "task" "export" "report" "totalarea" [list ]
dict set sc_cfg "tool" "klayout" "task" "export" "report" "warnings" [list ]
dict set sc_cfg "tool" "klayout" "task" "export" "require" [list ]
dict set sc_cfg "tool" "klayout" "task" "export" "script" [list ]
dict set sc_cfg "tool" "klayout" "task" "export" "stderr" "destination" "log"
dict set sc_cfg "tool" "klayout" "task" "export" "stderr" "suffix" "log"
dict set sc_cfg "tool" "klayout" "task" "export" "stdout" "destination" "log"
dict set sc_cfg "tool" "klayout" "task" "export" "stdout" "suffix" "log"
dict set sc_cfg "tool" "klayout" "task" "export" "threads" {}
dict set sc_cfg "tool" "klayout" "task" "export" "var" "hide_layers" [list ]
dict set sc_cfg "tool" "klayout" "task" "export" "var" "screenshot" true
dict set sc_cfg "tool" "klayout" "task" "export" "var" "show_bins" [list 1 1]
dict set sc_cfg "tool" "klayout" "task" "export" "var" "show_linewidth" 0
dict set sc_cfg "tool" "klayout" "task" "export" "var" "show_margin" 1
dict set sc_cfg "tool" "klayout" "task" "export" "var" "show_oversampling" 2
dict set sc_cfg "tool" "klayout" "task" "export" "var" "show_resolution" [list 4096 4096]
dict set sc_cfg "tool" "klayout" "task" "export" "var" "stream" "gds"
dict set sc_cfg "tool" "klayout" "task" "export" "var" "timestamps" true
dict set sc_cfg "tool" "klayout" "task" "export" "vendor" {}
dict set sc_cfg "tool" "klayout" "task" "export" "version" [list ]
dict set sc_cfg "tool" "klayout" "task" "export" "vswitch" [list ]
dict set sc_cfg "tool" "klayout" "task" "export" "warningoff" [list ]
dict set sc_cfg "tool" "magic" "task" "drc" "exe" {}
dict set sc_cfg "tool" "magic" "task" "drc" "format" {}
dict set sc_cfg "tool" "magic" "task" "drc" "input" [list ]
dict set sc_cfg "tool" "magic" "task" "drc" "option" [list ]
dict set sc_cfg "tool" "magic" "task" "drc" "output" [list ]
dict set sc_cfg "tool" "magic" "task" "drc" "path" {}
dict set sc_cfg "tool" "magic" "task" "drc" "postscript" [list ]
dict set sc_cfg "tool" "magic" "task" "drc" "prescript" [list ]
dict set sc_cfg "tool" "magic" "task" "drc" "refdir" [list ]
dict set sc_cfg "tool" "magic" "task" "drc" "require" [list ]
dict set sc_cfg "tool" "magic" "task" "drc" "script" [list ]
dict set sc_cfg "tool" "magic" "task" "drc" "stderr" "destination" "log"
dict set sc_cfg "tool" "magic" "task" "drc" "stderr" "suffix" "log"
dict set sc_cfg "tool" "magic" "task" "drc" "stdout" "destination" "log"
dict set sc_cfg "tool" "magic" "task" "drc" "stdout" "suffix" "log"
dict set sc_cfg "tool" "magic" "task" "drc" "threads" {}
dict set sc_cfg "tool" "magic" "task" "drc" "var" "drc_margin" {}
dict set sc_cfg "tool" "magic" "task" "drc" "var" "read_lef" [list ]
dict set sc_cfg "tool" "magic" "task" "drc" "vendor" {}
dict set sc_cfg "tool" "magic" "task" "drc" "version" [list ]
dict set sc_cfg "tool" "magic" "task" "drc" "vswitch" [list ]
dict set sc_cfg "tool" "magic" "task" "drc" "warningoff" [list ]
dict set sc_cfg "tool" "magic" "task" "extspice" "exe" {}
dict set sc_cfg "tool" "magic" "task" "extspice" "format" {}
dict set sc_cfg "tool" "magic" "task" "extspice" "input" [list ]
dict set sc_cfg "tool" "magic" "task" "extspice" "option" [list ]
dict set sc_cfg "tool" "magic" "task" "extspice" "output" [list ]
dict set sc_cfg "tool" "magic" "task" "extspice" "path" {}
dict set sc_cfg "tool" "magic" "task" "extspice" "postscript" [list ]
dict set sc_cfg "tool" "magic" "task" "extspice" "prescript" [list ]
dict set sc_cfg "tool" "magic" "task" "extspice" "refdir" [list ]
dict set sc_cfg "tool" "magic" "task" "extspice" "require" [list ]
dict set sc_cfg "tool" "magic" "task" "extspice" "script" [list ]
dict set sc_cfg "tool" "magic" "task" "extspice" "stderr" "destination" "log"
dict set sc_cfg "tool" "magic" "task" "extspice" "stderr" "suffix" "log"
dict set sc_cfg "tool" "magic" "task" "extspice" "stdout" "destination" "log"
dict set sc_cfg "tool" "magic" "task" "extspice" "stdout" "suffix" "log"
dict set sc_cfg "tool" "magic" "task" "extspice" "threads" {}
dict set sc_cfg "tool" "magic" "task" "extspice" "var" "read_lef" [list ]
dict set sc_cfg "tool" "magic" "task" "extspice" "vendor" {}
dict set sc_cfg "tool" "magic" "task" "extspice" "version" [list ]
dict set sc_cfg "tool" "magic" "task" "extspice" "vswitch" [list ]
dict set sc_cfg "tool" "magic" "task" "extspice" "warningoff" [list ]
dict set sc_cfg "tool" "netgen" "task" "lvs" "exe" {}
dict set sc_cfg "tool" "netgen" "task" "lvs" "format" {}
dict set sc_cfg "tool" "netgen" "task" "lvs" "input" [list ]
dict set sc_cfg "tool" "netgen" "task" "lvs" "option" [list ]
dict set sc_cfg "tool" "netgen" "task" "lvs" "output" [list ]
dict set sc_cfg "tool" "netgen" "task" "lvs" "path" {}
dict set sc_cfg "tool" "netgen" "task" "lvs" "postscript" [list ]
dict set sc_cfg "tool" "netgen" "task" "lvs" "prescript" [list ]
dict set sc_cfg "tool" "netgen" "task" "lvs" "refdir" [list ]
dict set sc_cfg "tool" "netgen" "task" "lvs" "require" [list ]
dict set sc_cfg "tool" "netgen" "task" "lvs" "script" [list ]
dict set sc_cfg "tool" "netgen" "task" "lvs" "stderr" "destination" "log"
dict set sc_cfg "tool" "netgen" "task" "lvs" "stderr" "suffix" "log"
dict set sc_cfg "tool" "netgen" "task" "lvs" "stdout" "destination" "log"
dict set sc_cfg "tool" "netgen" "task" "lvs" "stdout" "suffix" "log"
dict set sc_cfg "tool" "netgen" "task" "lvs" "threads" {}
dict set sc_cfg "tool" "netgen" "task" "lvs" "vendor" {}
dict set sc_cfg "tool" "netgen" "task" "lvs" "version" [list ]
dict set sc_cfg "tool" "netgen" "task" "lvs" "vswitch" [list ]
dict set sc_cfg "tool" "netgen" "task" "lvs" "warningoff" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "dataroot" "openroad-ref" "path" "python://siliconcompiler/tools/openroad"
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "dataroot" "openroad-ref" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "dataroot" "siliconcompiler" "path" "python://siliconcompiler"
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "dataroot" "siliconcompiler" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "env" "QT_QPA_PLATFORM" {}
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "exe" {}
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "format" {}
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "input" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "option" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "output" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "path" {}
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "postscript" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "prescript" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "refdir" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "regex" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "regex" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "buffers" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "cellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "cells" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "drvs" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "fmax" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "holdpaths" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "holdskew" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "holdslack" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "holdtns" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "holdwns" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "inverters" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "leakagepower" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "logicdepth" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "macroarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "macros" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "nets" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "padcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "peakpower" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "pins" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "registers" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "setuppaths" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "setupskew" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "setupslack" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "setuptns" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "setupwns" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "stdcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "totalarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "unconstrained" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "utilization" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "report" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "require" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "script" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "stderr" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "stderr" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "stdout" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "stdout" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "threads" {}
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "ant_check" true
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "ant_iterations" 3
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "ant_margin" 0
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "ant_repair" true
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "apply_pex_correction" true
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "debug_level" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "dpl_use_decap_fillers" true
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "enablehier" false
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "global_connect_fileset" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "grt_allow_congestion" false
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "grt_clock_max_layer" {}
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "grt_clock_min_layer" {}
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "grt_macro_extension" 0
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "grt_overflow_iter" 100
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "grt_resistance_aware" false
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "grt_seed" {}
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "grt_signal_max_layer" {}
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "grt_signal_min_layer" {}
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "load_grt_setup" false
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "load_sdcs" true
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "opensta_generic_sdc" "/venv/lib/python3.12/site-packages/siliconcompiler/tools/_common/sdc/sc_constraints.sdc"
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "ord_enable_images" true
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "ord_heatmap_bins" [list 16 16]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "power_corner" {}
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "rsz_default_pex_corner" {}
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "rsz_parasitics" {}
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "skip_reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "sta_define_path_groups" true
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "sta_early_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "sta_late_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "sta_top_n_paths" 10
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "var" "sta_unique_path_groups_per_clock" false
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "vendor" {}
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "version" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "vswitch" [list ]
dict set sc_cfg "tool" "openroad" "task" "antenna_repair" "warningoff" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "dataroot" "openroad-ref" "path" "python://siliconcompiler/tools/openroad"
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "dataroot" "openroad-ref" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "dataroot" "siliconcompiler" "path" "python://siliconcompiler"
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "dataroot" "siliconcompiler" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "env" "QT_QPA_PLATFORM" {}
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "exe" {}
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "format" {}
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "input" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "option" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "output" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "path" {}
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "postscript" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "prescript" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "refdir" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "regex" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "regex" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "report" "buffers" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "report" "cellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "report" "cells" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "report" "drvs" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "report" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "report" "inverters" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "report" "leakagepower" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "report" "logicdepth" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "report" "macroarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "report" "macros" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "report" "nets" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "report" "padcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "report" "peakpower" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "report" "pins" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "report" "registers" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "report" "setupslack" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "report" "setuptns" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "report" "setupwns" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "report" "stdcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "report" "totalarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "report" "unconstrained" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "report" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "require" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "script" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "stderr" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "stderr" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "stdout" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "stdout" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "threads" {}
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "apply_pex_correction" true
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "debug_level" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "enablehier" false
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "global_connect_fileset" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "grt_resistance_aware" false
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "load_grt_setup" false
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "load_sdcs" true
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "opensta_generic_sdc" "/venv/lib/python3.12/site-packages/siliconcompiler/tools/_common/sdc/sc_constraints.sdc"
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "ord_enable_images" true
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "ord_heatmap_bins" [list 16 16]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "power_corner" {}
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "remove_dead_logic" true
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "remove_synth_buffers" true
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "repair_synth_timing" false
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "rsz_allow_setup_violations" false
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "rsz_cap_margin" 0
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "rsz_default_pex_corner" {}
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "rsz_hold_slack_margin" 0
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "rsz_match_cell_footprint" false
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "rsz_max_buffer_percent" {}
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "rsz_max_iterations" {}
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "rsz_max_passes" {}
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "rsz_max_repairs_per_pass" {}
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "rsz_max_utilization" {}
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "rsz_max_wire_length" {}
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "rsz_parasitics" {}
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "rsz_phases" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "rsz_recover_power" 100
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "rsz_repair_tns" 100
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "rsz_sequence" [list "unbuffer" "sizeup"]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "rsz_setup_slack_margin" 0
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "rsz_skip_buffer_removal" false
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "rsz_skip_buffering" false
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "rsz_skip_crit_vt_swap" false
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "rsz_skip_final_sizing" true
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "rsz_skip_gate_cloning" false
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "rsz_skip_pin_swap" false
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "rsz_skip_size_down" false
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "rsz_skip_vt_swap" false
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "rsz_slew_margin" 0
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "skip_reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "sta_define_path_groups" true
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "sta_early_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "sta_late_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "sta_top_n_paths" 10
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "var" "sta_unique_path_groups_per_clock" false
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "vendor" {}
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "version" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "vswitch" [list ]
dict set sc_cfg "tool" "openroad" "task" "cleanup_synth" "warningoff" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "dataroot" "openroad-ref" "path" "python://siliconcompiler/tools/openroad"
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "dataroot" "openroad-ref" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "dataroot" "siliconcompiler" "path" "python://siliconcompiler"
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "dataroot" "siliconcompiler" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "env" "QT_QPA_PLATFORM" {}
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "exe" {}
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "format" {}
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "input" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "option" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "output" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "path" {}
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "postscript" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "prescript" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "refdir" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "regex" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "regex" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "buffers" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "cellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "cells" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "drvs" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "fmax" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "holdpaths" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "holdskew" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "holdslack" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "holdtns" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "holdwns" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "inverters" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "leakagepower" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "logicdepth" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "macroarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "macros" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "nets" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "padcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "peakpower" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "pins" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "registers" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "setuppaths" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "setupskew" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "setupslack" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "setuptns" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "setupwns" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "stdcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "totalarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "unconstrained" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "utilization" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "report" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "require" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "script" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "stderr" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "stderr" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "stdout" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "stdout" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "threads" {}
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "apply_pex_correction" true
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "cts_balance_levels" true
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "cts_cluster_diameter" 100
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "cts_cluster_size" 30
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "cts_distance_between_buffers" 100
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "cts_obstruction_aware" true
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "debug_level" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "dpl_max_displacement" [list 0 0]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "dpl_use_diamond_legalizer" false
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "enablehier" false
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "global_connect_fileset" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "grt_resistance_aware" false
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "load_grt_setup" false
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "load_sdcs" true
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "opensta_generic_sdc" "/venv/lib/python3.12/site-packages/siliconcompiler/tools/_common/sdc/sc_constraints.sdc"
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "ord_enable_images" true
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "ord_heatmap_bins" [list 16 16]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "pad_detail_place" 0
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "power_corner" {}
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "rsz_default_pex_corner" {}
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "rsz_parasitics" {}
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "skip_reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "sta_define_path_groups" true
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "sta_early_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "sta_late_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "sta_top_n_paths" 10
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "var" "sta_unique_path_groups_per_clock" false
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "vendor" {}
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "version" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "vswitch" [list ]
dict set sc_cfg "tool" "openroad" "task" "clock_tree_synthesis" "warningoff" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "dataroot" "openroad-ref" "path" "python://siliconcompiler/tools/openroad"
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "dataroot" "openroad-ref" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "dataroot" "siliconcompiler" "path" "python://siliconcompiler"
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "dataroot" "siliconcompiler" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "env" "QT_QPA_PLATFORM" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "exe" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "format" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "input" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "option" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "output" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "path" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "postscript" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "prescript" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "refdir" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "regex" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "regex" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "report" "buffers" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "report" "cellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "report" "cells" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "report" "drvs" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "report" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "report" "fmax" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "report" "holdpaths" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "report" "inverters" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "report" "leakagepower" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "report" "logicdepth" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "report" "macroarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "report" "macros" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "report" "nets" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "report" "padcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "report" "peakpower" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "report" "pins" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "report" "registers" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "report" "setuppaths" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "report" "setupslack" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "report" "setuptns" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "report" "setupwns" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "report" "stdcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "report" "totalarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "report" "unconstrained" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "report" "utilization" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "report" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "require" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "script" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "stderr" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "stderr" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "stdout" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "stdout" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "threads" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "var" "apply_pex_correction" true
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "var" "debug_level" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "var" "dpl_max_displacement" [list 0 0]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "var" "dpl_use_diamond_legalizer" false
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "var" "dpo_enable" true
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "var" "dpo_max_displacement" [list 5 5]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "var" "enablehier" false
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "var" "global_connect_fileset" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "var" "grt_resistance_aware" false
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "var" "load_grt_setup" false
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "var" "load_sdcs" true
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "var" "opensta_generic_sdc" "/venv/lib/python3.12/site-packages/siliconcompiler/tools/_common/sdc/sc_constraints.sdc"
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "var" "ord_enable_images" true
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "var" "ord_heatmap_bins" [list 16 16]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "var" "pad_detail_place" 0
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "var" "power_corner" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "var" "reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "var" "rsz_default_pex_corner" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "var" "rsz_parasitics" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "var" "skip_reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "var" "sta_define_path_groups" true
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "var" "sta_early_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "var" "sta_late_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "var" "sta_top_n_paths" 10
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "var" "sta_unique_path_groups_per_clock" false
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "vendor" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "version" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "vswitch" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_placement" "warningoff" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "dataroot" "openroad-ref" "path" "python://siliconcompiler/tools/openroad"
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "dataroot" "openroad-ref" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "dataroot" "siliconcompiler" "path" "python://siliconcompiler"
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "dataroot" "siliconcompiler" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "env" "QT_QPA_PLATFORM" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "exe" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "format" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "input" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "option" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "output" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "path" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "postscript" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "prescript" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "refdir" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "regex" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "regex" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "buffers" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "cellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "cells" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "drcs" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "drvs" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "fmax" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "holdpaths" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "holdskew" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "holdslack" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "holdtns" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "holdwns" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "inverters" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "leakagepower" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "logicdepth" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "macroarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "macros" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "nets" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "padcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "peakpower" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "pins" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "registers" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "setuppaths" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "setupskew" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "setupslack" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "setuptns" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "setupwns" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "stdcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "totalarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "unconstrained" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "utilization" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "vias" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "report" "wirelength" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "require" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "script" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "stderr" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "stderr" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "stdout" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "stdout" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "threads" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "apply_pex_correction" true
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "debug_level" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "detailed_route_default_via" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "detailed_route_unidirectional_layer" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "drt_disable_via_gen" false
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "drt_end_iteration" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "drt_process_node" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "drt_repair_pdn_vias" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "drt_report_interval" 5
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "drt_via_in_pin_bottom_layer" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "drt_via_in_pin_top_layer" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "enablehier" false
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "global_connect_fileset" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "grt_resistance_aware" false
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "load_grt_setup" false
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "load_sdcs" true
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "opensta_generic_sdc" "/venv/lib/python3.12/site-packages/siliconcompiler/tools/_common/sdc/sc_constraints.sdc"
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "ord_enable_images" true
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "ord_heatmap_bins" [list 16 16]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "power_corner" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "rsz_default_pex_corner" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "rsz_parasitics" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "skip_reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "sta_define_path_groups" true
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "sta_early_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "sta_late_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "sta_top_n_paths" 10
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "var" "sta_unique_path_groups_per_clock" false
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "vendor" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "version" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "vswitch" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route" "warningoff" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "dataroot" "openroad-ref" "path" "python://siliconcompiler/tools/openroad"
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "dataroot" "openroad-ref" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "dataroot" "siliconcompiler" "path" "python://siliconcompiler"
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "dataroot" "siliconcompiler" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "env" "QT_QPA_PLATFORM" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "exe" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "format" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "input" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "option" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "output" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "path" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "postscript" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "prescript" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "refdir" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "regex" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "regex" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "buffers" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "cellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "cells" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "drcs" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "drvs" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "fmax" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "holdpaths" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "holdskew" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "holdslack" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "holdtns" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "holdwns" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "inverters" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "leakagepower" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "logicdepth" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "macroarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "macros" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "nets" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "padcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "peakpower" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "pins" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "registers" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "setuppaths" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "setupskew" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "setupslack" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "setuptns" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "setupwns" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "stdcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "totalarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "unconstrained" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "utilization" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "vias" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "report" "wirelength" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "require" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "script" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "stderr" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "stderr" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "stdout" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "stdout" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "threads" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "ant_check" true
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "ant_margin" 0
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "ant_repair" true
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "ant_reroute_iterations" 5
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "apply_pex_correction" true
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "debug_level" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "detailed_route_default_via" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "detailed_route_unidirectional_layer" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "dpl_use_decap_fillers" true
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "drt_disable_via_gen" false
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "drt_end_iteration" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "drt_process_node" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "drt_repair_pdn_vias" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "drt_report_interval" 5
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "drt_via_in_pin_bottom_layer" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "drt_via_in_pin_top_layer" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "enablehier" false
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "global_connect_fileset" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "grt_resistance_aware" false
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "load_grt_setup" false
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "load_sdcs" true
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "opensta_generic_sdc" "/venv/lib/python3.12/site-packages/siliconcompiler/tools/_common/sdc/sc_constraints.sdc"
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "ord_enable_images" true
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "ord_heatmap_bins" [list 16 16]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "power_corner" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "rsz_default_pex_corner" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "rsz_parasitics" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "skip_reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "sta_define_path_groups" true
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "sta_early_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "sta_late_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "sta_top_n_paths" 10
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "var" "sta_unique_path_groups_per_clock" false
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "vendor" {}
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "version" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "vswitch" [list ]
dict set sc_cfg "tool" "openroad" "task" "detailed_route_antenna_repair" "warningoff" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "dataroot" "openroad-ref" "path" "python://siliconcompiler/tools/openroad"
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "dataroot" "openroad-ref" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "dataroot" "siliconcompiler" "path" "python://siliconcompiler"
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "dataroot" "siliconcompiler" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "env" "QT_QPA_PLATFORM" {}
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "exe" {}
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "format" {}
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "input" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "option" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "output" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "path" {}
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "postscript" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "prescript" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "refdir" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "regex" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "regex" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "report" "buffers" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "report" "cellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "report" "cells" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "report" "drvs" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "report" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "report" "inverters" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "report" "macroarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "report" "macros" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "report" "nets" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "report" "padcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "report" "pins" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "report" "registers" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "report" "stdcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "report" "totalarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "report" "utilization" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "report" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "require" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "script" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "stderr" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "stderr" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "stdout" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "stdout" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "threads" {}
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "var" "apply_pex_correction" true
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "var" "debug_level" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "var" "enablehier" false
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "var" "global_connect_fileset" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "var" "grt_resistance_aware" false
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "var" "load_grt_setup" false
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "var" "load_sdcs" true
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "var" "opensta_generic_sdc" "/venv/lib/python3.12/site-packages/siliconcompiler/tools/_common/sdc/sc_constraints.sdc"
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "var" "ord_enable_images" true
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "var" "ord_heatmap_bins" [list 16 16]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "var" "power_corner" {}
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "var" "reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "var" "rsz_default_pex_corner" {}
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "var" "rsz_parasitics" {}
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "var" "skip_reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "var" "sta_define_path_groups" true
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "var" "sta_early_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "var" "sta_late_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "var" "sta_top_n_paths" 10
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "var" "sta_unique_path_groups_per_clock" false
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "vendor" {}
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "version" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "vswitch" [list ]
dict set sc_cfg "tool" "openroad" "task" "endcap_tapcell_insertion" "warningoff" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "dataroot" "openroad-ref" "path" "python://siliconcompiler/tools/openroad"
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "dataroot" "openroad-ref" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "dataroot" "siliconcompiler" "path" "python://siliconcompiler"
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "dataroot" "siliconcompiler" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "env" "QT_QPA_PLATFORM" {}
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "exe" {}
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "format" {}
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "input" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "option" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "output" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "path" {}
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "postscript" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "prescript" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "refdir" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "regex" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "regex" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "buffers" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "cellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "cells" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "drvs" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "fmax" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "holdpaths" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "holdslack" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "holdtns" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "holdwns" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "inverters" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "leakagepower" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "logicdepth" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "macroarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "macros" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "nets" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "padcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "peakpower" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "pins" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "registers" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "setuppaths" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "setupslack" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "setuptns" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "setupwns" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "stdcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "totalarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "unconstrained" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "utilization" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "report" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "require" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "script" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "stderr" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "stderr" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "stdout" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "stdout" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "threads" {}
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "var" "apply_pex_correction" true
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "var" "debug_level" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "var" "dpl_max_displacement" [list 0 0]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "var" "dpl_use_decap_fillers" true
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "var" "dpl_use_diamond_legalizer" false
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "var" "enablehier" false
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "var" "global_connect_fileset" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "var" "grt_resistance_aware" false
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "var" "load_grt_setup" false
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "var" "load_sdcs" true
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "var" "opensta_generic_sdc" "/venv/lib/python3.12/site-packages/siliconcompiler/tools/_common/sdc/sc_constraints.sdc"
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "var" "ord_enable_images" true
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "var" "ord_heatmap_bins" [list 16 16]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "var" "pad_detail_place" 0
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "var" "power_corner" {}
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "var" "reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "var" "rsz_default_pex_corner" {}
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "var" "rsz_parasitics" {}
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "var" "skip_reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "var" "sta_define_path_groups" true
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "var" "sta_early_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "var" "sta_late_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "var" "sta_top_n_paths" 10
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "var" "sta_unique_path_groups_per_clock" false
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "vendor" {}
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "version" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "vswitch" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillercell_insertion" "warningoff" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "dataroot" "openroad-ref" "path" "python://siliconcompiler/tools/openroad"
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "dataroot" "openroad-ref" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "dataroot" "siliconcompiler" "path" "python://siliconcompiler"
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "dataroot" "siliconcompiler" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "env" "QT_QPA_PLATFORM" {}
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "exe" {}
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "format" {}
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "input" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "option" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "output" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "path" {}
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "postscript" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "prescript" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "refdir" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "regex" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "regex" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "require" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "script" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "stderr" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "stderr" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "stdout" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "stdout" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "threads" {}
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "var" "apply_pex_correction" true
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "var" "debug_level" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "var" "enablehier" false
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "var" "fill_name" {}
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "var" "fin_add_fill" false
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "var" "global_connect_fileset" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "var" "grt_resistance_aware" false
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "var" "load_grt_setup" false
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "var" "load_sdcs" true
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "var" "opensta_generic_sdc" "/venv/lib/python3.12/site-packages/siliconcompiler/tools/_common/sdc/sc_constraints.sdc"
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "var" "ord_enable_images" true
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "var" "ord_heatmap_bins" [list 16 16]
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "var" "power_corner" {}
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "var" "reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "var" "rsz_default_pex_corner" {}
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "var" "rsz_parasitics" {}
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "var" "skip_reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "var" "sta_define_path_groups" true
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "var" "sta_early_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "var" "sta_late_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "var" "sta_top_n_paths" 10
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "var" "sta_unique_path_groups_per_clock" false
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "vendor" {}
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "version" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "vswitch" [list ]
dict set sc_cfg "tool" "openroad" "task" "fillmetal_insertion" "warningoff" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "dataroot" "openroad-ref" "path" "python://siliconcompiler/tools/openroad"
dict set sc_cfg "tool" "openroad" "task" "global_placement" "dataroot" "openroad-ref" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "global_placement" "dataroot" "siliconcompiler" "path" "python://siliconcompiler"
dict set sc_cfg "tool" "openroad" "task" "global_placement" "dataroot" "siliconcompiler" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "global_placement" "env" "QT_QPA_PLATFORM" {}
dict set sc_cfg "tool" "openroad" "task" "global_placement" "exe" {}
dict set sc_cfg "tool" "openroad" "task" "global_placement" "format" {}
dict set sc_cfg "tool" "openroad" "task" "global_placement" "input" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "option" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "output" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "path" {}
dict set sc_cfg "tool" "openroad" "task" "global_placement" "postscript" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "prescript" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "refdir" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "regex" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "regex" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "report" "buffers" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "report" "cellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "report" "cells" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "report" "drvs" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "report" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "report" "fmax" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "report" "inverters" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "report" "leakagepower" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "report" "logicdepth" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "report" "macroarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "report" "macros" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "report" "nets" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "report" "padcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "report" "peakpower" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "report" "pins" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "report" "registers" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "report" "setupslack" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "report" "setuptns" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "report" "setupwns" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "report" "stdcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "report" "totalarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "report" "unconstrained" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "report" "utilization" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "report" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "require" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "script" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "stderr" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "global_placement" "stderr" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "global_placement" "stdout" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "global_placement" "stdout" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "global_placement" "threads" {}
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "apply_pex_correction" true
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "debug_level" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "enable_multibit_clustering" false
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "enable_scan_chains" false
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "enablehier" false
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "global_connect_fileset" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "gpl_enable_skip_initial_place" false
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "gpl_enable_skip_io" true
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "gpl_routability_driven" true
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "gpl_timing_driven" true
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "gpl_uniform_placement_adjustment" 0
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "grt_clock_max_layer" {}
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "grt_clock_min_layer" {}
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "grt_macro_extension" 0
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "grt_resistance_aware" false
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "grt_signal_max_layer" {}
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "grt_signal_min_layer" {}
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "load_grt_setup" false
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "load_sdcs" true
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "opensta_generic_sdc" "/venv/lib/python3.12/site-packages/siliconcompiler/tools/_common/sdc/sc_constraints.sdc"
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "ord_enable_images" true
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "ord_heatmap_bins" [list 16 16]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "pad_global_place" 0
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "pin_layer_horizontal" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "pin_layer_vertical" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "place_density" {}
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "power_corner" {}
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "ppl_arguments" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "ppl_constraints" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "rsz_default_pex_corner" {}
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "rsz_parasitics" {}
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "scan_clock_mixing" "clock_mix"
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "scan_enable_port_pattern" {}
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "scan_in_port_pattern" {}
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "scan_max_chains" {}
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "scan_max_length" {}
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "scan_out_port_pattern" {}
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "skip_reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "sta_define_path_groups" true
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "sta_early_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "sta_late_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "sta_top_n_paths" 10
dict set sc_cfg "tool" "openroad" "task" "global_placement" "var" "sta_unique_path_groups_per_clock" false
dict set sc_cfg "tool" "openroad" "task" "global_placement" "vendor" {}
dict set sc_cfg "tool" "openroad" "task" "global_placement" "version" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "vswitch" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_placement" "warningoff" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "dataroot" "openroad-ref" "path" "python://siliconcompiler/tools/openroad"
dict set sc_cfg "tool" "openroad" "task" "global_route" "dataroot" "openroad-ref" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "global_route" "dataroot" "siliconcompiler" "path" "python://siliconcompiler"
dict set sc_cfg "tool" "openroad" "task" "global_route" "dataroot" "siliconcompiler" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "global_route" "env" "QT_QPA_PLATFORM" {}
dict set sc_cfg "tool" "openroad" "task" "global_route" "exe" {}
dict set sc_cfg "tool" "openroad" "task" "global_route" "format" {}
dict set sc_cfg "tool" "openroad" "task" "global_route" "input" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "option" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "output" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "path" {}
dict set sc_cfg "tool" "openroad" "task" "global_route" "postscript" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "prescript" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "refdir" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "regex" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "regex" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "buffers" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "cellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "cells" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "drvs" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "fmax" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "holdpaths" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "holdskew" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "holdslack" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "holdtns" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "holdwns" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "inverters" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "leakagepower" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "logicdepth" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "macroarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "macros" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "nets" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "padcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "peakpower" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "pins" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "registers" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "setuppaths" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "setupskew" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "setupslack" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "setuptns" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "setupwns" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "stdcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "totalarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "unconstrained" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "utilization" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "vias" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "report" "wirelength" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "require" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "script" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "stderr" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "global_route" "stderr" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "global_route" "stdout" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "global_route" "stdout" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "global_route" "threads" {}
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "apply_pex_correction" true
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "debug_level" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "detailed_route_default_via" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "detailed_route_unidirectional_layer" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "drt_process_node" {}
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "enablehier" false
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "global_connect_fileset" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "grt_allow_congestion" false
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "grt_clock_max_layer" {}
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "grt_clock_min_layer" {}
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "grt_macro_extension" 0
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "grt_overflow_iter" 100
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "grt_resistance_aware" false
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "grt_seed" {}
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "grt_signal_max_layer" {}
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "grt_signal_min_layer" {}
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "grt_use_pin_access" false
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "load_grt_setup" false
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "load_sdcs" true
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "opensta_generic_sdc" "/venv/lib/python3.12/site-packages/siliconcompiler/tools/_common/sdc/sc_constraints.sdc"
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "ord_enable_images" true
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "ord_heatmap_bins" [list 16 16]
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "power_corner" {}
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "rsz_default_pex_corner" {}
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "rsz_parasitics" {}
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "skip_reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "sta_define_path_groups" true
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "sta_early_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "sta_late_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "sta_top_n_paths" 10
dict set sc_cfg "tool" "openroad" "task" "global_route" "var" "sta_unique_path_groups_per_clock" false
dict set sc_cfg "tool" "openroad" "task" "global_route" "vendor" {}
dict set sc_cfg "tool" "openroad" "task" "global_route" "version" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "vswitch" [list ]
dict set sc_cfg "tool" "openroad" "task" "global_route" "warningoff" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "dataroot" "openroad-ref" "path" "python://siliconcompiler/tools/openroad"
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "dataroot" "openroad-ref" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "dataroot" "sc-common" "path" "python://siliconcompiler/tools/_common"
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "dataroot" "sc-common" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "dataroot" "siliconcompiler" "path" "python://siliconcompiler"
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "dataroot" "siliconcompiler" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "env" "QT_QPA_PLATFORM" {}
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "exe" {}
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "format" {}
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "input" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "option" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "output" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "path" {}
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "postscript" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "prescript" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "refdir" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "regex" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "regex" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "report" "buffers" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "report" "cellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "report" "cells" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "report" "drvs" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "report" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "report" "inverters" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "report" "leakagepower" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "report" "logicdepth" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "report" "macroarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "report" "macros" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "report" "nets" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "report" "padcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "report" "peakpower" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "report" "pins" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "report" "registers" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "report" "setupslack" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "report" "setuptns" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "report" "setupwns" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "report" "stdcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "report" "totalarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "report" "unconstrained" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "report" "utilization" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "report" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "require" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "script" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "stderr" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "stderr" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "stdout" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "stdout" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "threads" {}
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "apply_pex_correction" true
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "assert_all_pins_placed" false
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "bumpmapfileset" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "debug_level" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "enablehier" false
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "global_connect_fileset" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "grt_resistance_aware" false
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "ifp_snap_strategy" "site"
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "load_grt_setup" false
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "load_sdcs" true
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "opensta_generic_sdc" "/venv/lib/python3.12/site-packages/siliconcompiler/tools/_common/sdc/sc_constraints.sdc"
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "ord_enable_images" true
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "ord_heatmap_bins" [list 16 16]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "padringfileset" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "pin_layer_horizontal" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "pin_layer_vertical" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "placementblockage" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "power_corner" {}
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "ppl_arguments" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "ppl_constraints" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "routingblockage" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "rsz_default_pex_corner" {}
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "rsz_parasitics" {}
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "sc_pin_constraints_tcl" "/venv/lib/python3.12/site-packages/siliconcompiler/tools/_common/tcl/sc_pin_constraints.tcl"
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "skip_reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "sta_define_path_groups" true
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "sta_early_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "sta_late_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "sta_top_n_paths" 10
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "var" "sta_unique_path_groups_per_clock" false
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "vendor" {}
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "version" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "vswitch" [list ]
dict set sc_cfg "tool" "openroad" "task" "init_floorplan" "warningoff" [list ]
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "dataroot" "openroad-ref" "path" "python://siliconcompiler/tools/openroad"
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "dataroot" "openroad-ref" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "dataroot" "siliconcompiler" "path" "python://siliconcompiler"
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "dataroot" "siliconcompiler" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "env" "QT_QPA_PLATFORM" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "exe" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "format" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "input" [list ]
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "option" [list ]
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "output" [list ]
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "path" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "postscript" [list ]
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "prescript" [list ]
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "refdir" [list ]
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "regex" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "regex" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "require" [list ]
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "script" [list ]
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "stderr" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "stderr" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "stdout" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "stdout" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "threads" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "apply_pex_correction" true
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "debug_level" [list ]
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "enablehier" false
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "global_connect_fileset" [list ]
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "gpl_enable_skip_initial_place" false
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "gpl_enable_skip_io" true
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "gpl_routability_driven" true
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "gpl_timing_driven" true
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "gpl_uniform_placement_adjustment" 0
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "grt_resistance_aware" false
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "load_grt_setup" false
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "load_sdcs" true
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "macro_place_halo" [list ]
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "mpl_area_weight" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "mpl_blockage_weight" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "mpl_boundary_weight" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "mpl_bus_planning" false
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "mpl_constraints" [list ]
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "mpl_fence" [list ]
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "mpl_fence_weight" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "mpl_guidance_weight" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "mpl_macro_blockage_weight" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "mpl_makeblockages" false
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "mpl_max_instances" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "mpl_max_levels" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "mpl_max_macros" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "mpl_min_aspect_ratio" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "mpl_min_instances" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "mpl_min_macros" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "mpl_notch_weight" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "mpl_outline_weight" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "mpl_target_dead_space" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "mpl_wirelength_weight" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "opensta_generic_sdc" "/venv/lib/python3.12/site-packages/siliconcompiler/tools/_common/sdc/sc_constraints.sdc"
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "ord_enable_images" true
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "ord_heatmap_bins" [list 16 16]
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "pad_global_place" 0
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "place_density" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "power_corner" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "rsz_default_pex_corner" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "rsz_parasitics" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "skip_reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "sta_define_path_groups" true
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "sta_early_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "sta_late_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "sta_top_n_paths" 10
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "var" "sta_unique_path_groups_per_clock" false
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "vendor" {}
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "version" [list ]
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "vswitch" [list ]
dict set sc_cfg "tool" "openroad" "task" "macro_placement" "warningoff" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "dataroot" "openroad-ref" "path" "python://siliconcompiler/tools/openroad"
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "dataroot" "openroad-ref" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "dataroot" "siliconcompiler" "path" "python://siliconcompiler"
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "dataroot" "siliconcompiler" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "env" "QT_QPA_PLATFORM" {}
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "exe" {}
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "format" {}
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "input" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "option" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "output" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "path" {}
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "postscript" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "prescript" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "refdir" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "regex" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "regex" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "report" "buffers" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "report" "cellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "report" "cells" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "report" "drvs" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "report" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "report" "inverters" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "report" "logicdepth" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "report" "macroarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "report" "macros" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "report" "nets" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "report" "padcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "report" "pins" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "report" "registers" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "report" "setupslack" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "report" "setuptns" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "report" "setupwns" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "report" "stdcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "report" "totalarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "report" "unconstrained" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "report" "utilization" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "report" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "require" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "script" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "stderr" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "stderr" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "stdout" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "stdout" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "threads" {}
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "apply_pex_correction" true
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "debug_level" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "enablehier" false
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "global_connect_fileset" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "gpl_enable_skip_initial_place" false
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "gpl_enable_skip_io" true
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "gpl_routability_driven" true
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "gpl_timing_driven" true
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "gpl_uniform_placement_adjustment" 0
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "grt_resistance_aware" false
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "load_grt_setup" false
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "load_sdcs" true
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "opensta_generic_sdc" "/venv/lib/python3.12/site-packages/siliconcompiler/tools/_common/sdc/sc_constraints.sdc"
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "ord_enable_images" true
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "ord_heatmap_bins" [list 16 16]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "pad_global_place" 0
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "pin_layer_horizontal" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "pin_layer_vertical" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "place_density" {}
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "power_corner" {}
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "ppl_arguments" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "ppl_constraints" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "rsz_default_pex_corner" {}
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "rsz_parasitics" {}
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "skip_reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "sta_define_path_groups" true
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "sta_early_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "sta_late_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "sta_top_n_paths" 10
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "var" "sta_unique_path_groups_per_clock" false
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "vendor" {}
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "version" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "vswitch" [list ]
dict set sc_cfg "tool" "openroad" "task" "pin_placement" "warningoff" [list ]
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "dataroot" "siliconcompiler" "path" "python://siliconcompiler"
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "dataroot" "siliconcompiler" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "exe" {}
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "format" {}
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "input" [list ]
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "option" [list ]
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "output" [list ]
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "path" {}
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "postscript" [list ]
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "prescript" [list ]
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "refdir" [list ]
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "require" [list ]
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "script" [list ]
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "stderr" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "stderr" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "stdout" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "stdout" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "threads" {}
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "apply_pex_correction" true
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "debug_level" [list ]
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "dpl_max_displacement" [list 0 0]
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "dpl_use_decap_fillers" true
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "dpl_use_diamond_legalizer" false
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "enablehier" false
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "global_connect_fileset" [list ]
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "grt_clock_max_layer" {}
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "grt_clock_min_layer" {}
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "grt_macro_extension" 0
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "grt_resistance_aware" false
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "grt_signal_max_layer" {}
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "grt_signal_min_layer" {}
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "load_grt_setup" false
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "load_sdcs" true
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "opensta_generic_sdc" "/venv/lib/python3.12/site-packages/siliconcompiler/tools/_common/sdc/sc_constraints.sdc"
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "ord_enable_images" true
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "ord_heatmap_bins" [list 16 16]
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "pad_detail_place" 0
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "power_corner" {}
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_allow_setup_violations" false
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_cap_margin" 0
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_default_pex_corner" {}
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_enable" false
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_hold_slack_margin" 0
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_match_cell_footprint" true
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_max_buffer_percent" {}
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_max_iterations" {}
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_max_passes" {}
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_max_repairs_per_pass" {}
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_max_utilization" {}
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_max_wire_length" {}
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_parasitics" {}
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_phases" [list ]
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_recover_power" 100
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_repair_tns" 100
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_sequence" [list ]
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_setup_slack_margin" 0
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_skip_buffer_removal" false
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_skip_buffering" false
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_skip_crit_vt_swap" false
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_skip_drv_repair" false
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_skip_final_sizing" false
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_skip_gate_cloning" false
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_skip_hold_repair" false
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_skip_pin_swap" false
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_skip_recover_power" true
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_skip_setup_repair" false
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_skip_size_down" false
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_skip_vt_swap" false
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_skip_wns_repair" false
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_slew_margin" 0
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "rsz_wns_sequence" [list "vt_swap" "reroute"]
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "skip_reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "sta_define_path_groups" true
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "sta_early_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "sta_late_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "sta_top_n_paths" 10
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "var" "sta_unique_path_groups_per_clock" false
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "vendor" {}
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "version" [list ]
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "vswitch" [list ]
dict set sc_cfg "tool" "openroad" "task" "post_route_repair_timing" "warningoff" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "dataroot" "openroad-ref" "path" "python://siliconcompiler/tools/openroad"
dict set sc_cfg "tool" "openroad" "task" "power_grid" "dataroot" "openroad-ref" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "power_grid" "dataroot" "siliconcompiler" "path" "python://siliconcompiler"
dict set sc_cfg "tool" "openroad" "task" "power_grid" "dataroot" "siliconcompiler" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "power_grid" "env" "QT_QPA_PLATFORM" {}
dict set sc_cfg "tool" "openroad" "task" "power_grid" "exe" {}
dict set sc_cfg "tool" "openroad" "task" "power_grid" "format" {}
dict set sc_cfg "tool" "openroad" "task" "power_grid" "input" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "option" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "output" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "path" {}
dict set sc_cfg "tool" "openroad" "task" "power_grid" "postscript" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "prescript" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "refdir" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "regex" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "regex" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "report" "buffers" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "report" "cellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "report" "cells" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "report" "drvs" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "report" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "report" "inverters" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "report" "macroarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "report" "macros" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "report" "nets" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "report" "padcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "report" "pins" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "report" "registers" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "report" "stdcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "report" "totalarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "report" "utilization" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "report" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "require" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "script" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "stderr" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "power_grid" "stderr" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "power_grid" "stdout" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "power_grid" "stdout" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "power_grid" "threads" {}
dict set sc_cfg "tool" "openroad" "task" "power_grid" "var" "apply_pex_correction" true
dict set sc_cfg "tool" "openroad" "task" "power_grid" "var" "debug_level" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "var" "enablehier" false
dict set sc_cfg "tool" "openroad" "task" "power_grid" "var" "fixed_pin_keepout" 0
dict set sc_cfg "tool" "openroad" "task" "power_grid" "var" "global_connect_fileset" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "var" "grt_resistance_aware" false
dict set sc_cfg "tool" "openroad" "task" "power_grid" "var" "load_grt_setup" false
dict set sc_cfg "tool" "openroad" "task" "power_grid" "var" "load_sdcs" true
dict set sc_cfg "tool" "openroad" "task" "power_grid" "var" "opensta_generic_sdc" "/venv/lib/python3.12/site-packages/siliconcompiler/tools/_common/sdc/sc_constraints.sdc"
dict set sc_cfg "tool" "openroad" "task" "power_grid" "var" "ord_enable_images" true
dict set sc_cfg "tool" "openroad" "task" "power_grid" "var" "ord_heatmap_bins" [list 16 16]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "var" "pdn_dont_add_pins" false
dict set sc_cfg "tool" "openroad" "task" "power_grid" "var" "pdn_enable" true
dict set sc_cfg "tool" "openroad" "task" "power_grid" "var" "pdn_fileset" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "var" "power_corner" {}
dict set sc_cfg "tool" "openroad" "task" "power_grid" "var" "psm_allow_missing_terminal_nets" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "var" "psm_enable" true
dict set sc_cfg "tool" "openroad" "task" "power_grid" "var" "psm_skip_nets" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "var" "reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "var" "rsz_default_pex_corner" {}
dict set sc_cfg "tool" "openroad" "task" "power_grid" "var" "rsz_parasitics" {}
dict set sc_cfg "tool" "openroad" "task" "power_grid" "var" "skip_reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "var" "sta_define_path_groups" true
dict set sc_cfg "tool" "openroad" "task" "power_grid" "var" "sta_early_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "power_grid" "var" "sta_late_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "power_grid" "var" "sta_top_n_paths" 10
dict set sc_cfg "tool" "openroad" "task" "power_grid" "var" "sta_unique_path_groups_per_clock" false
dict set sc_cfg "tool" "openroad" "task" "power_grid" "vendor" {}
dict set sc_cfg "tool" "openroad" "task" "power_grid" "version" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "vswitch" [list ]
dict set sc_cfg "tool" "openroad" "task" "power_grid" "warningoff" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "dataroot" "openroad-ref" "path" "python://siliconcompiler/tools/openroad"
dict set sc_cfg "tool" "openroad" "task" "repair_design" "dataroot" "openroad-ref" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "repair_design" "dataroot" "siliconcompiler" "path" "python://siliconcompiler"
dict set sc_cfg "tool" "openroad" "task" "repair_design" "dataroot" "siliconcompiler" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "repair_design" "env" "QT_QPA_PLATFORM" {}
dict set sc_cfg "tool" "openroad" "task" "repair_design" "exe" {}
dict set sc_cfg "tool" "openroad" "task" "repair_design" "format" {}
dict set sc_cfg "tool" "openroad" "task" "repair_design" "input" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "option" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "output" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "path" {}
dict set sc_cfg "tool" "openroad" "task" "repair_design" "postscript" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "prescript" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "refdir" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "regex" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "regex" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "report" "buffers" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "report" "cellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "report" "cells" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "report" "drvs" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "report" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "report" "fmax" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "report" "holdpaths" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "report" "inverters" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "report" "leakagepower" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "report" "logicdepth" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "report" "macroarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "report" "macros" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "report" "nets" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "report" "padcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "report" "peakpower" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "report" "pins" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "report" "registers" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "report" "setuppaths" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "report" "setupslack" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "report" "setuptns" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "report" "setupwns" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "report" "stdcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "report" "totalarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "report" "unconstrained" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "report" "utilization" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "report" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "require" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "script" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "stderr" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "repair_design" "stderr" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "repair_design" "stdout" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "repair_design" "stdout" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "repair_design" "threads" {}
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "apply_pex_correction" true
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "debug_level" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "enablehier" false
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "global_connect_fileset" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "grt_resistance_aware" false
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "ifp_tie_separation" 0
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "load_grt_setup" false
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "load_sdcs" true
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "opensta_generic_sdc" "/venv/lib/python3.12/site-packages/siliconcompiler/tools/_common/sdc/sc_constraints.sdc"
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "ord_enable_images" true
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "ord_heatmap_bins" [list 16 16]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "power_corner" {}
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "rsz_buffer_inputs" false
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "rsz_buffer_outputs" false
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "rsz_cap_margin" 0
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "rsz_default_pex_corner" {}
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "rsz_match_cell_footprint" false
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "rsz_max_utilization" {}
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "rsz_max_wire_length" {}
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "rsz_parasitics" {}
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "rsz_slew_margin" 0
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "skip_reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "sta_define_path_groups" true
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "sta_early_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "sta_late_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "sta_top_n_paths" 10
dict set sc_cfg "tool" "openroad" "task" "repair_design" "var" "sta_unique_path_groups_per_clock" false
dict set sc_cfg "tool" "openroad" "task" "repair_design" "vendor" {}
dict set sc_cfg "tool" "openroad" "task" "repair_design" "version" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "vswitch" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_design" "warningoff" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "dataroot" "openroad-ref" "path" "python://siliconcompiler/tools/openroad"
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "dataroot" "openroad-ref" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "dataroot" "siliconcompiler" "path" "python://siliconcompiler"
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "dataroot" "siliconcompiler" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "env" "QT_QPA_PLATFORM" {}
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "exe" {}
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "format" {}
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "input" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "option" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "output" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "path" {}
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "postscript" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "prescript" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "refdir" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "regex" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "regex" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "buffers" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "cellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "cells" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "drvs" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "errors" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "fmax" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "holdpaths" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "holdskew" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "holdslack" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "holdtns" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "holdwns" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "inverters" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "leakagepower" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "logicdepth" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "macroarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "macros" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "nets" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "padcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "peakpower" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "pins" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "registers" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "setuppaths" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "setupskew" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "setupslack" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "setuptns" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "setupwns" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "stdcellarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "totalarea" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "unconstrained" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "utilization" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "report" "warnings" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "require" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "script" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "stderr" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "stderr" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "stdout" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "stdout" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "threads" {}
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "apply_pex_correction" true
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "debug_level" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "dpl_max_displacement" [list 0 0]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "dpl_use_decap_fillers" true
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "dpl_use_diamond_legalizer" false
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "enablehier" false
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "global_connect_fileset" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "grt_resistance_aware" false
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "load_grt_setup" false
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "load_sdcs" true
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "opensta_generic_sdc" "/venv/lib/python3.12/site-packages/siliconcompiler/tools/_common/sdc/sc_constraints.sdc"
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "ord_enable_images" true
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "ord_heatmap_bins" [list 16 16]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "pad_detail_place" 0
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "power_corner" {}
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_allow_setup_violations" false
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_cap_margin" 0
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_default_pex_corner" {}
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_hold_slack_margin" 0
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_match_cell_footprint" false
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_max_buffer_percent" {}
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_max_iterations" {}
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_max_passes" {}
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_max_repairs_per_pass" {}
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_max_utilization" {}
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_max_wire_length" {}
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_parasitics" {}
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_phases" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_recover_power" 100
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_repair_tns" 100
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_sequence" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_setup_slack_margin" 0
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_skip_buffer_removal" false
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_skip_buffering" false
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_skip_crit_vt_swap" false
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_skip_drv_repair" false
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_skip_final_sizing" false
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_skip_gate_cloning" false
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_skip_hold_repair" false
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_skip_pin_swap" false
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_skip_recover_power" false
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_skip_setup_repair" false
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_skip_size_down" false
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_skip_vt_swap" false
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_skip_wns_repair" true
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_slew_margin" 0
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "rsz_wns_sequence" [list "vt_swap" "reroute"]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "skip_reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "sta_define_path_groups" true
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "sta_early_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "sta_late_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "sta_top_n_paths" 10
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "var" "sta_unique_path_groups_per_clock" false
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "vendor" {}
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "version" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "vswitch" [list ]
dict set sc_cfg "tool" "openroad" "task" "repair_timing" "warningoff" [list ]
dict set sc_cfg "tool" "openroad" "task" "write_data" "dataroot" "openroad-ref" "path" "python://siliconcompiler/tools/openroad"
dict set sc_cfg "tool" "openroad" "task" "write_data" "dataroot" "openroad-ref" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "write_data" "dataroot" "siliconcompiler" "path" "python://siliconcompiler"
dict set sc_cfg "tool" "openroad" "task" "write_data" "dataroot" "siliconcompiler" "tag" {}
dict set sc_cfg "tool" "openroad" "task" "write_data" "env" "QT_QPA_PLATFORM" "offscreen"
dict set sc_cfg "tool" "openroad" "task" "write_data" "exe" "openroad"
dict set sc_cfg "tool" "openroad" "task" "write_data" "format" "tcl"
dict set sc_cfg "tool" "openroad" "task" "write_data" "input" [list "/sc_work/build/custom_16_bit_cpu/job0/write.views/0/inputs/cpu.sdc" "/sc_work/build/custom_16_bit_cpu/job0/write.views/0/inputs/cpu.odb.gz"]
dict set sc_cfg "tool" "openroad" "task" "write_data" "option" [list ]
dict set sc_cfg "tool" "openroad" "task" "write_data" "output" [list ]
dict set sc_cfg "tool" "openroad" "task" "write_data" "path" {}
dict set sc_cfg "tool" "openroad" "task" "write_data" "postscript" [list ]
dict set sc_cfg "tool" "openroad" "task" "write_data" "prescript" [list ]
dict set sc_cfg "tool" "openroad" "task" "write_data" "refdir" [list "/venv/lib/python3.12/site-packages/siliconcompiler/tools/openroad/scripts"]
dict set sc_cfg "tool" "openroad" "task" "write_data" "regex" "errors" [list "^\\\[ERROR"]
dict set sc_cfg "tool" "openroad" "task" "write_data" "regex" "warnings" [list "^\\\[WARNING|^Warning"]
dict set sc_cfg "tool" "openroad" "task" "write_data" "require" [list "tool,openroad,task,write_data,var,psm_enable" "tool,openroad,task,write_data,var,sta_early_timing_derate" "tool,openroad,task,write_data,var,sta_late_timing_derate" "tool,openroad,task,write_data,var,sta_top_n_paths" "tool,openroad,task,write_data,var,sta_define_path_groups" "tool,openroad,task,write_data,var,sta_unique_path_groups_per_clock" "tool,openroad,task,write_data,var,opensta_generic_sdc" "library,sky130hd,asic,cells,filler" "library,sky130hd,asic,cells,tap" "library,sky130hd,asic,cells,endcap" "library,sky130hd,asic,cells,antenna" "library,sky130hd,asic,cells,dontuse" "library,sky130hd,asic,cells,hold" "library,sky130hd,asic,cells,clkbuf" "library,sky130hd,tool,openroad,tiehigh_cell" "library,sky130hd,tool,openroad,tielow_cell" "tool,openroad,task,write_data,var,rsz_default_pex_corner" "library,skywater130,tool,openroad,rclayer" "library,skywater130,tool,openroad,rccorrection" "tool,openroad,task,write_data,var,enablehier" "tool,openroad,task,write_data,var,apply_pex_correction" "tool,openroad,task,write_data,var,ord_enable_images" "tool,openroad,task,write_data,var,ord_heatmap_bins" "tool,openroad,task,write_data,var,load_grt_setup" "tool,openroad,task,write_data,var,grt_resistance_aware" "tool,openroad,task,write_data,var,load_sdcs" "tool,openroad,task,write_data,var,global_connect_fileset" "library,sky130hd,fileset,openroad.globalconnect,file,tcl" "constraint,timing,scenario,fast,pexcorner" "constraint,timing,scenario,fast,libcorner" "constraint,timing,scenario,fast,check" "constraint,timing,scenario,slow,pexcorner" "constraint,timing,scenario,slow,libcorner" "constraint,timing,scenario,slow,check" "constraint,timing,scenario,typical,pexcorner" "constraint,timing,scenario,typical,libcorner" "constraint,timing,scenario,typical,check" "library,sky130hd,asic,libcornerfileset,slow,nldm" "library,sky130hd,fileset,models.timing.slow.nldm,file,liberty" "library,sky130hd,asic,libcornerfileset,typical,nldm" "library,sky130hd,fileset,models.timing.typical.nldm,file,liberty" "library,sky130hd,asic,libcornerfileset,fast,nldm" "library,sky130hd,fileset,models.timing.fast.nldm,file,liberty" "tool,openroad,task,write_data,var,power_corner" "tool,openroad,task,write_data,var,pex_corners" "tool,openroad,task,write_data,var,use_spef" "library,skywater130,pdk,pexmodelfileset,openroad,typical" "library,skywater130,fileset,openroad.pex.typical,file,openrcx" "tool,openroad,task,write_data,var,ord_abstract_lef_bloat_layers" "tool,openroad,task,write_data,var,ord_abstract_lef_bloat_factor" "tool,openroad,task,write_data,var,write_cdl" "tool,openroad,task,write_data,var,write_spef" "tool,openroad,task,write_data,var,write_liberty" "tool,openroad,task,write_data,var,write_sdf"]
dict set sc_cfg "tool" "openroad" "task" "write_data" "script" [list "/venv/lib/python3.12/site-packages/siliconcompiler/tools/openroad/scripts/apr/sc_write_data.tcl"]
dict set sc_cfg "tool" "openroad" "task" "write_data" "stderr" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "write_data" "stderr" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "write_data" "stdout" "destination" "log"
dict set sc_cfg "tool" "openroad" "task" "write_data" "stdout" "suffix" "log"
dict set sc_cfg "tool" "openroad" "task" "write_data" "threads" 10
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "apply_pex_correction" true
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "debug_level" [list ]
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "enablehier" false
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "global_connect_fileset" [list [list "sky130hd" "openroad.globalconnect"]]
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "grt_resistance_aware" false
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "load_grt_setup" false
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "load_sdcs" true
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "opensta_generic_sdc" "/venv/lib/python3.12/site-packages/siliconcompiler/tools/_common/sdc/sc_constraints.sdc"
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "ord_abstract_lef_bloat_factor" 10
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "ord_abstract_lef_bloat_layers" true
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "ord_enable_images" true
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "ord_heatmap_bins" [list 16 16]
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "pex_corners" [list "typical"]
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "power_corner" "typical"
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "psm_enable" true
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "psm_skip_nets" [list ]
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "reports" [list "setup" "hold" "unconstrained" "clock_skew" "power" "drv_violations" "fmax" "floating_nets" "overdriven_nets" "logicdepth" "design_stats" "scenarios" "snapshot" "placement_view" "routing_view" "markers_view" "placement_density" "routing_congestion" "power_density" "ir_drop" "clock_placement" "clock_trees" "optimization_placement"]
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "rsz_default_pex_corner" "typical"
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "rsz_parasitics" {}
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "skip_reports" [list ]
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "sta_define_path_groups" true
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "sta_early_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "sta_late_timing_derate" 0
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "sta_top_n_paths" 10
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "sta_unique_path_groups_per_clock" false
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "use_spef" true
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "write_cdl" false
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "write_liberty" true
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "write_sdf" true
dict set sc_cfg "tool" "openroad" "task" "write_data" "var" "write_spef" true
dict set sc_cfg "tool" "openroad" "task" "write_data" "vendor" {}
dict set sc_cfg "tool" "openroad" "task" "write_data" "version" [list ">=24Q3-2011"]
dict set sc_cfg "tool" "openroad" "task" "write_data" "vswitch" [list "-version"]
dict set sc_cfg "tool" "openroad" "task" "write_data" "warningoff" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "dataroot" "refdir-root" "path" "python://siliconcompiler/tools/opensta"
dict set sc_cfg "tool" "opensta" "task" "timing" "dataroot" "refdir-root" "tag" {}
dict set sc_cfg "tool" "opensta" "task" "timing" "dataroot" "siliconcompiler" "path" "python://siliconcompiler"
dict set sc_cfg "tool" "opensta" "task" "timing" "dataroot" "siliconcompiler" "tag" {}
dict set sc_cfg "tool" "opensta" "task" "timing" "exe" {}
dict set sc_cfg "tool" "opensta" "task" "timing" "format" {}
dict set sc_cfg "tool" "opensta" "task" "timing" "input" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "option" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "output" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "path" {}
dict set sc_cfg "tool" "opensta" "task" "timing" "postscript" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "prescript" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "refdir" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "regex" "errors" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "regex" "warnings" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "report" "buffers" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "report" "cellarea" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "report" "cells" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "report" "drvs" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "report" "errors" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "report" "fmax" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "report" "holdpaths" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "report" "holdskew" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "report" "holdslack" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "report" "holdtns" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "report" "inverters" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "report" "leakagepower" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "report" "logicdepth" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "report" "nets" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "report" "peakpower" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "report" "pins" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "report" "registers" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "report" "setuppaths" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "report" "setupskew" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "report" "setupslack" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "report" "setuptns" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "report" "unconstrained" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "report" "warnings" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "require" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "script" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "stderr" "destination" "log"
dict set sc_cfg "tool" "opensta" "task" "timing" "stderr" "suffix" "log"
dict set sc_cfg "tool" "opensta" "task" "timing" "stdout" "destination" "log"
dict set sc_cfg "tool" "opensta" "task" "timing" "stdout" "suffix" "log"
dict set sc_cfg "tool" "opensta" "task" "timing" "threads" {}
dict set sc_cfg "tool" "opensta" "task" "timing" "var" "opensta_generic_sdc" "/venv/lib/python3.12/site-packages/siliconcompiler/tools/_common/sdc/sc_constraints.sdc"
dict set sc_cfg "tool" "opensta" "task" "timing" "var" "power_activities" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "var" "reports" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "var" "skip_reports" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "var" "timing_mode" {}
dict set sc_cfg "tool" "opensta" "task" "timing" "var" "top_n_paths" 10
dict set sc_cfg "tool" "opensta" "task" "timing" "var" "unique_path_groups_per_clock" false
dict set sc_cfg "tool" "opensta" "task" "timing" "var" "write_liberty" false
dict set sc_cfg "tool" "opensta" "task" "timing" "var" "write_sdf" false
dict set sc_cfg "tool" "opensta" "task" "timing" "vendor" {}
dict set sc_cfg "tool" "opensta" "task" "timing" "version" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "vswitch" [list ]
dict set sc_cfg "tool" "opensta" "task" "timing" "warningoff" [list ]
dict set sc_cfg "tool" "slang" "task" "elaborate" "exe" {}
dict set sc_cfg "tool" "slang" "task" "elaborate" "format" {}
dict set sc_cfg "tool" "slang" "task" "elaborate" "input" [list ]
dict set sc_cfg "tool" "slang" "task" "elaborate" "option" [list ]
dict set sc_cfg "tool" "slang" "task" "elaborate" "output" [list ]
dict set sc_cfg "tool" "slang" "task" "elaborate" "path" {}
dict set sc_cfg "tool" "slang" "task" "elaborate" "postscript" [list ]
dict set sc_cfg "tool" "slang" "task" "elaborate" "prescript" [list ]
dict set sc_cfg "tool" "slang" "task" "elaborate" "refdir" [list ]
dict set sc_cfg "tool" "slang" "task" "elaborate" "report" "errors" [list ]
dict set sc_cfg "tool" "slang" "task" "elaborate" "report" "warnings" [list ]
dict set sc_cfg "tool" "slang" "task" "elaborate" "require" [list ]
dict set sc_cfg "tool" "slang" "task" "elaborate" "script" [list ]
dict set sc_cfg "tool" "slang" "task" "elaborate" "stderr" "destination" "log"
dict set sc_cfg "tool" "slang" "task" "elaborate" "stderr" "suffix" "log"
dict set sc_cfg "tool" "slang" "task" "elaborate" "stdout" "destination" "log"
dict set sc_cfg "tool" "slang" "task" "elaborate" "stdout" "suffix" "log"
dict set sc_cfg "tool" "slang" "task" "elaborate" "threads" {}
dict set sc_cfg "tool" "slang" "task" "elaborate" "var" "include_source_paths" true
dict set sc_cfg "tool" "slang" "task" "elaborate" "vendor" {}
dict set sc_cfg "tool" "slang" "task" "elaborate" "version" [list ]
dict set sc_cfg "tool" "slang" "task" "elaborate" "vswitch" [list ]
dict set sc_cfg "tool" "slang" "task" "elaborate" "warningoff" [list ]
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "dataroot" "siliconcompiler-yosys" "path" "python://siliconcompiler/tools/yosys"
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "dataroot" "siliconcompiler-yosys" "tag" {}
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "dataroot" "yosys-techmaps" "path" "python://siliconcompiler/tools/yosys"
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "dataroot" "yosys-techmaps" "tag" {}
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "exe" {}
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "format" {}
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "input" [list ]
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "option" [list ]
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "output" [list ]
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "path" {}
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "postscript" [list ]
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "prescript" [list ]
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "refdir" [list ]
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "regex" "errors" [list ]
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "regex" "warnings" [list ]
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "report" "cellarea" [list ]
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "report" "cells" [list ]
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "report" "errors" [list ]
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "report" "nets" [list ]
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "report" "pins" [list ]
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "report" "registers" [list ]
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "report" "warnings" [list ]
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "require" [list ]
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "script" [list ]
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "stderr" "destination" "log"
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "stderr" "suffix" "log"
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "stdout" "destination" "log"
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "stdout" "suffix" "log"
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "threads" {}
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "abc_clock_derating" 0
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "abc_clock_period" {}
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "abc_constraint_driver" {}
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "abc_constraint_file" {}
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "abc_constraint_load" {}
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "abc_script" {}
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "add_buffers" false
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "add_tieoffs" false
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "autoname" true
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "blackbox_modules" [list ]
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "flatten" "flatten"
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "hier_opt" true
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "hier_opt_max_rounds" 10
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "hier_opt_uniquify" false
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "hier_threshold" 1000
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "hierarchy_separator" "/"
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "lock_design" false
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "lock_design_key" {}
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "lock_design_port" {}
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "map_adders" false
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "map_clockgates" false
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "memory_libmap" {}
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "memory_techmap" {}
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "min_clockgate_fanout" 8
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "opt_dff_sat" false
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "opt_undriven" true
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "preserve_modules" [list ]
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "strategy" {}
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "synth_abc" true
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "synth_extra_map" [list ]
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "synthesis_corner" [list ]
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "synthesis_libraries" [list ]
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "tie_undef" "low"
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "var" "use_slang" true
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "vendor" {}
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "version" [list ]
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "vswitch" [list ]
dict set sc_cfg "tool" "yosys" "task" "syn_asic" "warningoff" [list ]

#############################################
# Helper functions
#############################################

proc sc_root {} {
    return "/venv/lib/python3.12/site-packages/siliconcompiler"
}

# Generic keyword/flag/positional argument parser for sc procs.
#
# A single entry point, sc::parse_args, drives parsing from a declarative spec.
# It fills a result dict (via upvar) and also returns it, so both styles work:
#
#     proc my_proc { args } {
#         sc::parse_args opts {
#             -name      {default "top"}
#             -threads   {default 1}
#             -mode      {default "fast" choices {fast slow}}
#             -outdir    {required}
#             -verbose   {flag}
#             positional {min 1 max -1 name files}
#         } $args
#
#         puts "name:    [dict get $opts name]"
#         puts "verbose: [dict get $opts verbose]"
#         foreach f [dict get $opts files] { puts "file: $f" }
#     }
#
# Spec format (a flat list of {key attrs} pairs):
#   Option keys start with "-". Their attrs list may contain:
#     default <value>   value used when the option is not supplied (else "")
#     flag              boolean option that consumes no value; present => 1,
#                       absent => its default (0 unless overridden)
#     required          error if the option is not supplied
#     choices {a b ...} error unless the supplied value is one of these
#
#   The reserved key "positional" configures leftover (non-option) arguments:
#     min  <n>          minimum required (default 0)
#     max  <n>          maximum allowed, -1 for unlimited (default -1)
#     name <key>        result key for the collected list (default "positional")
#
# Parsing notes:
#   - Result keys have the leading "-" stripped (dict get $opts name).
#   - "--" terminates option parsing; everything after it is positional.
#   - An unknown "-token" is an error; a bare token is treated as positional.
#   - A value option always consumes the next token as its value, even if that
#     token starts with "-" (so negative numbers work).

namespace eval sc {
    namespace eval utils {
        # Best-effort name of the proc that called the proc invoking get_caller.
        # The optional level shifts further up the call stack (0 == direct
        # caller's caller). Returns "" when the stack is too shallow.
        proc get_caller { { level 0 } } {
            set frame [expr { -2 - $level }]
            if { [info level] >= -$frame } {
                return [lindex [info level $frame] 0]
            }
            return ""
        }
    }

    proc parse_args { result_var spec arglist } {
        upvar 1 $result_var result

        set caller [sc::utils::get_caller]
        if { $caller eq "" } {
            set caller "sc::parse_args"
        }

        # Split the spec into option definitions and the positional definition.
        set opt_spec [dict create]
        set pos_spec {}
        foreach { key attrs } $spec {
            if { $key eq "positional" } {
                set pos_spec $attrs
            } elseif { [string index $key 0] eq "-" } {
                dict set opt_spec $key $attrs
            } else {
                error "$caller: invalid spec key \"$key\", options must start with \"-\""
            }
        }

        # Seed the result with defaults.
        set result [dict create]
        dict for { opt attrs } $opt_spec {
            set name [string range $opt 1 end]
            if { [dict exists $attrs default] } {
                dict set result $name [dict get $attrs default]
            } elseif { "flag" in $attrs } {
                dict set result $name 0
            } else {
                dict set result $name ""
            }
        }

        set positional [list]
        set provided [list]

        # Walk the supplied arguments.
        set n [llength $arglist]
        for { set i 0 } { $i < $n } { incr i } {
            set token [lindex $arglist $i]

            if { $token eq "--" } {
                # Everything after "--" is positional.
                foreach val [lrange $arglist [expr { $i + 1 }] end] {
                    lappend positional $val
                }
                break
            }

            if { [string index $token 0] eq "-" && [dict exists $opt_spec $token] } {
                set attrs [dict get $opt_spec $token]
                set name [string range $token 1 end]
                lappend provided $token

                if { "flag" in $attrs } {
                    dict set result $name 1
                    continue
                }

                # Value option: consume the next token.
                incr i
                if { $i >= $n } {
                    error "$caller: option \"$token\" requires a value"
                }
                set value [lindex $arglist $i]

                if { [dict exists $attrs choices] } {
                    set choices [dict get $attrs choices]
                    if { $value ni $choices } {
                        error "$caller: invalid value \"$value\" for \"$token\",\
                            must be one of: [join $choices {, }]"
                    }
                }

                dict set result $name $value
            } elseif { [string index $token 0] eq "-" } {
                error "$caller: unknown option \"$token\""
            } else {
                lappend positional $token
            }
        }

        # Enforce required options.
        dict for { opt attrs } $opt_spec {
            if { "required" in $attrs && $opt ni $provided } {
                error "$caller: missing required option \"$opt\""
            }
        }

        # Validate and store positional arguments.
        set pos_min 0
        set pos_max -1
        set pos_name "positional"
        if { [dict exists $pos_spec min] } {
            set pos_min [dict get $pos_spec min]
        }
        if { [dict exists $pos_spec max] } {
            set pos_max [dict get $pos_spec max]
        }
        if { [dict exists $pos_spec name] } {
            set pos_name [dict get $pos_spec name]
        }

        set pos_count [llength $positional]
        if { $pos_count < $pos_min } {
            error "$caller: expected at least $pos_min positional argument(s),\
                got $pos_count"
        }
        if { $pos_max >= 0 && $pos_count > $pos_max } {
            error "$caller: expected at most $pos_max positional argument(s),\
                got $pos_count"
        }
        dict set result $pos_name $positional

        return $result
    }
}
# Shortcut to get values from configuration
proc sc_cfg_get { args } {
    # Refer to global sc_cfg dictionary
    global sc_cfg

    if { ![sc_cfg_exists {*}$args] } {
        throw {FLOW KEYERROR} "key \"$args\" is not in the siliconcompiler configuration"
    }

    return [dict get $sc_cfg {*}$args]
}

proc sc_cfg_exists { args } {
    # Refer to global sc_cfg dictionary
    global sc_cfg

    return [dict exists $sc_cfg {*}$args]
}

# Shortcut to get tool vars
proc sc_cfg_tool_task_get { args } {
    set sc_step [sc_cfg_get arg step]
    set sc_index [sc_cfg_get arg index]

    set sc_flow [sc_cfg_get option flow]

    set sc_task [sc_cfg_get flowgraph $sc_flow $sc_step $sc_index task]
    set sc_tool [sc_cfg_get flowgraph $sc_flow $sc_step $sc_index tool]

    return [sc_cfg_get tool $sc_tool task $sc_task {*}$args]
}

proc sc_cfg_tool_task_exists { args } {
    set sc_step [sc_cfg_get arg step]
    set sc_index [sc_cfg_get arg index]

    set sc_flow [sc_cfg_get option flow]

    set sc_task [sc_cfg_get flowgraph $sc_flow $sc_step $sc_index task]
    set sc_tool [sc_cfg_get flowgraph $sc_flow $sc_step $sc_index tool]

    return [sc_cfg_exists tool $sc_tool task $sc_task {*}$args]
}

# Check if an item is present in a list
proc sc_cfg_tool_task_check_in_list { item args } {
    set result [sc_cfg_tool_task_get {*}$args]

    if { [lsearch -exact $result $item] != -1 } {
        return 1
    } else {
        return 0
    }
}

proc sc_section_banner { text { method puts } } {
    $method "============================================================"
    $method "| $text"
    $method "============================================================"
}

# Get list of soft libraries
proc sc_get_libraries { { library {} } { libraries {} } } {
    set key []
    if { [llength $library] != 0 } {
        lappend key library $library
    }
    lappend key option library

    set libs []
    foreach lib [sc_cfg_get {*}$key] {
        if { [lsearch -exact $libs $lib] != -1 || [lsearch -exact $libraries $lib] != -1 } {
            continue
        }

        lappend libs $lib

        foreach sublib [sc_get_libraries $lib $libs] {
            lappend libs $sublib
        }
    }

    return [lsort -unique $libs]
}

# Get list of asic libraries
proc sc_get_asic_libraries { type } {
    set libs []

    foreach lib [sc_cfg_get asic ${type}lib] {
        if { [lsearch -exact $libs $lib] != -1 } {
            continue
        }
        lappend libs $lib
    }

    foreach lib [sc_get_libraries] {
        if { ![sc_cfg_exists library $lib asic ${type}lib] } {
            continue
        }

        foreach sublib [sc_cfg_get library $lib asic ${type}lib] {
            if { [lsearch -exact $libs $sublib] != -1 } {
                continue
            }

            lappend libs $sublib
        }
    }

    return $libs
}

proc sc_cfg_get_fileset { libraries filesets filetype } {
    set files []
    foreach library $libraries {
        foreach fileset $filesets {
            if { [sc_cfg_exists library $library fileset $fileset file $filetype] } {
                lappend files {*}[sc_cfg_get library $library fileset $fileset file $filetype]
            }
        }
    }
    return $files
}

# Build the alias lookup used when resolving fileset dependencies.
#
# Returns a dict mapping a {src_library src_fileset} pair to its
# {dst_library dst_fileset} replacement, derived from option,alias. An empty
# dst_library means the dependency is dropped; an empty dst_fileset means the
# original fileset name is preserved. Mirrors Project.get_filesets.
proc sc_get_fileset_aliases { } {
    set aliases [dict create]
    if { ![sc_cfg_exists option alias] } {
        return $aliases
    }

    foreach entry [sc_cfg_get option alias] {
        lassign $entry src_library src_fileset dst_library dst_fileset
        if { $src_library eq $dst_library && $src_fileset eq $dst_fileset } {
            continue
        }
        dict set aliases \
            [list $src_library $src_fileset] [list $dst_library $dst_fileset]
    }

    return $aliases
}

# Recursive helper for sc_get_filesets. Performs a post-order traversal of the
# dependency graph, appending each {library fileset} pair to filelist after its
# dependencies. visited tracks already-processed pairs so each appears once.
# aliases substitutes dependency edges (see sc_get_fileset_aliases).
proc sc_get_filesets_recurse { library filesets aliases visited_var filelist_var } {
    upvar 1 $visited_var visited
    upvar 1 $filelist_var filelist

    foreach fileset $filesets {
        set key [list $library $fileset]
        if { [dict exists $visited $key] } {
            continue
        }
        dict set visited $key 1

        if { [sc_cfg_exists library $library fileset $fileset depfileset] } {
            foreach dep [sc_cfg_get library $library fileset $fileset depfileset] {
                set depname [lindex $dep 0]
                set depfileset [lindex $dep 1]

                if { [dict exists $aliases $dep] } {
                    lassign [dict get $aliases $dep] alias_library alias_fileset
                    if { [llength $alias_library] == 0 } {
                        # Aliased to nothing, drop the dependency.
                        continue
                    }
                    set depname $alias_library
                    if { [llength $alias_fileset] != 0 } {
                        set depfileset $alias_fileset
                    }
                }

                sc_get_filesets_recurse \
                    $depname $depfileset $aliases visited filelist
            }
        }

        lappend filelist $key
    }
}

# Resolve the filesets selected for the build and all of their dependencies.
#
# Traverses the depfileset dependency graph starting from the given filesets
# and returns a flattened, unique list of {library fileset} pairs in dependency
# order (a dependency always precedes the fileset that requires it). Aliases
# from option,alias are applied to dependency edges. Mirrors
# Project.get_filesets / Design.get_fileset. Cycles are assumed to have already
# been resolved, so no cycle detection is performed.
#
# With no arguments the top-level design (option,design) and its selected
# filesets (option,fileset) are used. -library may name one or more libraries
# (e.g. -library "lib_a lib_b"), all of which are traversed with the same
# -filesets and share a single visited set so dependencies dedup across them.
# If -library is given, -filesets must also be given.
proc sc_get_filesets { args } {
    sc::parse_args opts {
        -library  {default {}}
        -filesets {default {}}
    } $args
    set libraries [dict get $opts library]
    set filesets [dict get $opts filesets]

    if { [llength $libraries] == 0 } {
        set libraries [sc_cfg_get option design]
        if { [llength $filesets] == 0 } {
            set filesets [sc_cfg_get option fileset]
        }
    } elseif { [llength $filesets] == 0 } {
        error "sc_get_filesets: -filesets must be given when -library is given"
    }

    set aliases [sc_get_fileset_aliases]
    set visited [dict create]
    set filelist []
    foreach library $libraries {
        sc_get_filesets_recurse $library $filesets $aliases visited filelist
    }
    return $filelist
}

#############################################
# Tool variables
#############################################

set sc_tool "openroad"
set sc_task "write_data"
set sc_topmodule "cpu"
set sc_designlib "custom_16_bit_cpu"
set sc_refdir [list "/venv/lib/python3.12/site-packages/siliconcompiler/tools/openroad/scripts"]
