
#!/usr/bin/env bash

set -euo pipefail

mkdir -p build

echo "============================================"
echo "       CPU-16 PIPELINE REGRESSION"
echo "============================================"

iverilog -g2012 -Wall \
    -s cpu_pipeline_tb \
    -o build/pipeline_test \
    rtl/cpu_pipeline.v \
    rtl/cpu_pipeline_tb.v \
    rtl/alu.v \
    rtl/regfile.v \
    rtl/slow_dmem.v \
    rtl/dcache.v\
    rtl/imem.v

vvp build/pipeline_test
