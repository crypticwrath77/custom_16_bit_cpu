
#!/usr/bin/env bash

set -euo pipefail

# --------------------------------------------
# CPU-16 REGRESSION TEST RUNNER
# --------------------------------------------

mkdir -p build

RTL=(
    rtl/cpu.v
    rtl/alu.v
    rtl/regfile.v
    rtl/dmem.v
    rtl/instruction_memory.v
)

TOTAL=0
PASSED=0

run_test() {
    local name="$1"
    local top="$2"
    local testbench="$3"

    TOTAL=$((TOTAL + 1))

    echo
    echo "============================================"
    echo "Running: $name"
    echo "============================================"

    # Compile
    if ! iverilog -g2012 -Wall -s "$top" \
        -o "build/${top}_test" \
        "$testbench" \
        "${RTL[@]}"; then

        echo "COMPILE FAILED: $name"
        exit 1
    fi

    # Simulate
    if ! vvp "build/${top}_test"; then
        echo "SIMULATION FAILED: $name"
        exit 1
    fi

    PASSED=$((PASSED + 1))

    echo "RESULT: PASS - $name"
}

# --------------------------------------------
# TEST SUITE
# --------------------------------------------

run_test "Baseline CPU" \
    tb_cpu tb_cpu.v

run_test "PC Boundary and Reset Recovery" \
    tb_pc_boundary tests/tb_pc_boundary.v

run_test "Control Flow Boundary" \
    tb_control_boundary tests/tb_control_boundary.v

run_test "Invalid Write Protection" \
    tb_invalid_write tests/tb_invalid_write.v

run_test "ALU Edge Cases" \
    tb_alu_edge tests/tb_alu_edge.v

run_test "Register File" \
    tb_regfile tests/tb_regfile.v

run_test "Data Memory" \
    tb_dmem tests/tb_dmem.v

run_test "Branch Offsets" \
    tb_branch_offsets tests/tb_branch_offsets.v

run_test "LOAD Reset Behaviour" \
    tb_load_reset tests/tb_load_reset.v

# --------------------------------------------
# FINAL SUMMARY
# --------------------------------------------

echo
echo "============================================"
echo "         CPU-16 REGRESSION SUMMARY"
echo "============================================"

echo "Total tests : $TOTAL"
echo "Passed      : $PASSED"
echo "Failed      : $((TOTAL - PASSED))"

if [ "$PASSED" -eq "$TOTAL" ]; then
    echo
    echo "ALL REGRESSION TESTS PASSED!"
    echo "============================================"
else
    echo
    echo "REGRESSION FAILED!"
    exit 1
fi

