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
    echo "    --gui             run the command in the tool's gui mode"
    echo "    --web             run the command in the tool's web mode"
    echo "    --shell           run the command in the tool's shell mode"
    echo "    --node            execute entire node"
    echo "    -h,--help         print this help"
}

# Parse replay arguments
CD_WORK="/sc_work/build/custom_16_bit_cpu/job0/route.detailed_antenna_repair/0"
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
        --gui)
            MODE="gui"
            shift
            ;;
        --web)
            MODE="web"
            shift
            ;;
        --shell)
            MODE="shell"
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
    export QT_QPA_PLATFORM="offscreen"
fi

# Switch to the working directory
cd "$CD_WORK"

case $PRINT in
    "which")
        which openroad
        exit 0
        ;;
    "version")
        openroad -version
        exit 0
        ;;
    "directory")
        echo "Working directory: $PWD"
        exit 0
        ;;
    "command")
        [ "$MODE" == "gui" ] && echo 'openroad /venv/lib/python3.12/site-packages/siliconcompiler/tools/openroad/scripts/apr/sc_detailed_route_antenna_repair.tcl -no_init -threads 10 -metrics reports/metrics.json -gui' && exit 0
        [ "$MODE" == "web" ] && echo 'openroad /venv/lib/python3.12/site-packages/siliconcompiler/tools/openroad/scripts/apr/sc_detailed_route_antenna_repair.tcl -no_init -threads 10 -metrics reports/metrics.json -web' && exit 0
        [ "$MODE" == "shell" ] && echo 'openroad /venv/lib/python3.12/site-packages/siliconcompiler/tools/openroad/scripts/apr/sc_detailed_route_antenna_repair.tcl -no_init -threads 10 -metrics reports/metrics.json' && exit 0
        echo 'openroad /venv/lib/python3.12/site-packages/siliconcompiler/tools/openroad/scripts/apr/sc_detailed_route_antenna_repair.tcl -no_init -threads 10 -metrics reports/metrics.json -exit'
        exit 0
        ;;
esac

if [ $DONODE == 1 ]; then
python3 -m siliconcompiler.scheduler.run_node \
    -cfg "inputs/custom_16_bit_cpu.pkg.json" \
    -builddir "${PWD}/../../../../" \
    -step "route.detailed_antenna_repair" \
    -index "0" \
    -cwd "$PWD" \
    -replay
elif [ "$MODE" == "gui" ]; then
$CMDPREFIX \
openroad \
  /venv/lib/python3.12/site-packages/siliconcompiler/tools/openroad/scripts/apr/sc_detailed_route_antenna_repair.tcl \
  -no_init \
  -threads 10 \
  -metrics reports/metrics.json \
  -gui \
  ${CMDARGS}
elif [ "$MODE" == "web" ]; then
$CMDPREFIX \
openroad \
  /venv/lib/python3.12/site-packages/siliconcompiler/tools/openroad/scripts/apr/sc_detailed_route_antenna_repair.tcl \
  -no_init \
  -threads 10 \
  -metrics reports/metrics.json \
  -web \
  ${CMDARGS}
elif [ "$MODE" == "shell" ]; then
$CMDPREFIX \
openroad \
  /venv/lib/python3.12/site-packages/siliconcompiler/tools/openroad/scripts/apr/sc_detailed_route_antenna_repair.tcl \
  -no_init \
  -threads 10 \
  -metrics reports/metrics.json \
  ${CMDARGS}
else
# Command execution
$CMDPREFIX \
openroad \
  /venv/lib/python3.12/site-packages/siliconcompiler/tools/openroad/scripts/apr/sc_detailed_route_antenna_repair.tcl \
  -no_init \
  -threads 10 \
  -metrics reports/metrics.json \
  -exit \
  ${CMDARGS}
fi
