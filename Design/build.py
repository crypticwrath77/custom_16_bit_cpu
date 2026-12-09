#!/usr/bin/env python3
from siliconcompiler import ASIC, Design
from siliconcompiler.targets import skywater130_demo

def main():
    design = Design("custom_16_bit_cpu")
    
    # Check rtl/cpu.v to confirm if the module is named "cpu" or something else
    design.set_topmodule("cpu", fileset="rtl")

    # Load ONLY the clean, synthesizable RTL files inside rtl/
    design.add_file("rtl/cpu.v", fileset="rtl")
    design.add_file("rtl/alu.v", fileset="rtl")
    design.add_file("rtl/regfile.v", fileset="rtl")
    design.add_file("rtl/dmem.v", fileset="rtl")
    design.add_file("rtl/instruction_memory.v", fileset="rtl")
    # Note: Add "rtl/imem.v" only if rtl/cpu.v instantiates it instead of instruction_memory.v

    design.add_file("cpu.sdc", fileset="sdc")

    proj = ASIC(design)
    proj.add_fileset(["rtl", "sdc"])
    skywater130_demo(proj)

    proj.run()
    proj.summary()

if __name__ == "__main__":
    main()

