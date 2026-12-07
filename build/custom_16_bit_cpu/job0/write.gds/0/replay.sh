#!/usr/bin/env bash
if [ "${BASH_SOURCE[0]}" != "$0" ]; then
    echo "${BASH_SOURCE[0]} must be executed."
    return
fi

__print_help() {
    # Print help information for this file
    echo "Usage: $0"
    echo "  Options:"
    echo "    --which           print which executable would be used"
    echo "    --version         print the version of the executable, if supported"
    echo "    --directory       print the execution directory"
    echo "    --command         print the execution command"
    echo "    --skipcd          do not change directory into replay directory"
    echo "    --skipexports     do not export environmental variables"
    echo "    --cmdprefix <cmd> prefix to add to the replay command, such as gdb"
    echo "    --cmdarg <args>   arguments to append to the replay command"
    echo "    --node            execute entire node"
    echo "    -h,--help         print this help"
}

# Parse replay arguments
CD_WORK="/sc_work/build/custom_16_bit_cpu/job0/write.gds/0"
PRINT=""
CMDPREFIX=""
CMDARGS=""
MODE=""
SKIPEXPORT=0
DONODE=0
while [[ $# -gt 0 ]]; do
    case $1 in
        --which)
            PRINT="which"
            shift
            ;;
        --version)
            PRINT="version"
            shift
            ;;
        --directory)
            PRINT="directory"
            shift
            ;;
        --command)
            PRINT="command"
            shift
            ;;
        --skipcd)
            CD_WORK="."
            shift
            ;;
        --skipexports)
            SKIPEXPORT=1
            shift
            ;;
        --cmdprefix)
            CMDPREFIX="$2"
            shift
            shift
            ;;
        --cmdarg)
            CMDARGS="$2"
            shift
            shift
            ;;
        --node)
            DONODE=1
            shift
            ;;
        -h|--help)
            __print_help
            exit 0
            ;;
        *)
            echo "Unknown option $1"
            __print_help
            exit 1
            ;;
    esac
done

if [ $SKIPEXPORT == 0 ]; then
    # Environmental variables
    export PATH="/venv/bin:/sc_tools/bin:/sc_tools/sbin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
    export LD_LIBRARY_PATH="/sc_tools/lib:/sc_tools/lib64"
    export PYTHONUNBUFFERED="1"
    export QT_QPA_PLATFORM="offscreen"
fi

# Switch to the working directory
cd "$CD_WORK"

case $PRINT in
    "which")
        which klayout
        exit 0
        ;;
    "version")
        klayout -zz -v
        exit 0
        ;;
    "directory")
        echo "Working directory: $PWD"
        exit 0
        ;;
    "command")
        echo 'klayout -z -nc -rx -r /venv/lib/python3.12/site-packages/siliconcompiler/tools/klayout/scripts/klayout_export.py -rd SC_KLAYOUT_ROOT=/venv/lib/python3.12/site-packages/siliconcompiler/tools/klayout/scripts -rd SC_TOOLS_ROOT=/venv/lib/python3.12/site-packages/siliconcompiler/tools -rd SC_ROOT=/venv/lib/python3.12/site-packages/siliconcompiler'
        exit 0
        ;;
esac

if [ $DONODE == 1 ]; then
python3 -m siliconcompiler.scheduler.run_node \
    -cfg "inputs/custom_16_bit_cpu.pkg.json" \
    -builddir "${PWD}/../../../../" \
    -step "write.gds" \
    -index "0" \
    -cwd "$PWD" \
    -replay
else
# Command execution
$CMDPREFIX \
klayout \
  -z \
  -nc \
  -rx \
  -r \
  /venv/lib/python3.12/site-packages/siliconcompiler/tools/klayout/scripts/klayout_export.py \
  -rd SC_KLAYOUT_ROOT=/venv/lib/python3.12/site-packages/siliconcompiler/tools/klayout/scripts \
  -rd SC_TOOLS_ROOT=/venv/lib/python3.12/site-packages/siliconcompiler/tools \
  -rd SC_ROOT=/venv/lib/python3.12/site-packages/siliconcompiler \
  ${CMDARGS}
fi
