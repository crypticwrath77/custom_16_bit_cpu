
#!/usr/bin/env bash

set -euo pipefail

mkdir -p build

echo "============================================"
echo "       CPU-16 PIPELINE REGRESSION"
echo "============================================"

iverilog -g2012 -Wall \
    -s cpu_pipeline_tb \
    -o build/pipeline_test \
    cpu_pipeline.v \
    cpu_pipeline_tb.v \
    rtl/alu.v \
    rtl/regfile.v \
    rtl/dmem.v \
    rtl/imem.v

vvp build/pipeline_test

