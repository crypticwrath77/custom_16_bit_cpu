
# ============================================================
# 16-bit RISC CPU Debugger
# ============================================================

CC       := clang
IVERILOG := iverilog
VVP      := vvp

CFLAGS   := -std=c11 -Wall -Wextra -Wpedantic -O2
IVFLAGS  := -g2012

# Directories
DEBUGGER_DIR := $(abspath $(dir $(lastword $(MAKEFILE_LIST))))
ROOT         := $(abspath $(DEBUGGER_DIR)/..)

SRC_DIR   := $(DEBUGGER_DIR)/src
BUILD_DIR := $(DEBUGGER_DIR)/build

# Executables
DEBUGGER  := $(BUILD_DIR)/cpu-debug
SIMULATOR := $(BUILD_DIR)/cpu_debug

# C source
C_SRC := $(SRC_DIR)/main.c

# Verilog testbench
TB := $(DEBUGGER_DIR)/debug_tb.v

# CPU RTL sources
RTL := \
	$(ROOT)/rtl/alu.v \
	$(ROOT)/rtl/regfile.v \
	$(ROOT)/rtl/imem.v \
	$(ROOT)/rtl/dmem_async.v \
	$(ROOT)/rtl/cpu_pipeline.v

# ============================================================
# Targets
# ============================================================

.PHONY: all build run clean rebuild help

all: build

build: $(SIMULATOR) $(DEBUGGER)
	@echo ""
	@echo "Build completed successfully."
	@echo "Debugger:  $(DEBUGGER)"
	@echo "Simulator: $(SIMULATOR)"

# ------------------------------------------------------------
# Build Verilog simulator
# ------------------------------------------------------------

$(SIMULATOR): $(RTL) $(TB) | $(BUILD_DIR)
	@echo "[IVERILOG] Compiling CPU RTL..."
	$(IVERILOG) $(IVFLAGS) -s debug_tb -o $@ $(RTL) $(TB)

# ------------------------------------------------------------
# Build C debugger
# ------------------------------------------------------------

$(DEBUGGER): $(C_SRC) | $(BUILD_DIR)
	@echo "[CLANG] Compiling C debugger..."
	$(CC) $(CFLAGS) -o $@ $(C_SRC)

# ------------------------------------------------------------
# Create build directory
# ------------------------------------------------------------

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

# ------------------------------------------------------------
# Run debugger
# ------------------------------------------------------------

run: build
	@echo ""
	@echo "Launching CPU debugger..."
	cd $(ROOT) && ./debugger/build/cpu-debug

# ------------------------------------------------------------
# Clean build artifacts
# ------------------------------------------------------------

clean:
	@echo "[CLEAN] Removing debugger build files..."
	rm -rf $(BUILD_DIR)

# ------------------------------------------------------------
# Rebuild everything
# ------------------------------------------------------------

rebuild: clean all

# ------------------------------------------------------------
# Help
# ------------------------------------------------------------

help:
	@echo "Available targets:"
	@echo "  make          Build debugger and simulator"
	@echo "  make build    Build debugger and simulator"
	@echo "  make run      Build and launch debugger"
	@echo "  make clean    Remove build artifacts"
	@echo "  make rebuild Clean and rebuild everything"

