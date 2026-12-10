
#define _POSIX_C_SOURCE 200809L

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <errno.h>
#include <signal.h>

#define MAX_LINE 512
#define DEFAULT_LIMIT 1000
#define DEFAULT_DISASM_COUNT 8

#define CMD_STEP        1
#define CMD_REGS        2
#define CMD_MEMORY      3
#define CMD_PIPELINE    4
#define CMD_RESET       5
#define CMD_RUN         6
#define CMD_CONTINUE    7
#define CMD_DISASM      8
#define CMD_QUIT        9
#define CMD_INSTRUCTION 10
#define CMD_BREAK_SET   11
#define CMD_BREAK_DEL   12
#define CMD_BREAK_LIST  13
#define CMD_BREAK_CLEAR 14
#define CMD_STEP_INST   15

typedef struct {
    pid_t pid;
    int input_fd;
    FILE *output;
} Simulator;

static Simulator sim = {0, -1, NULL};

/* ============================================================
   PIPE COMMUNICATION
   ============================================================ */

static int write_all(int fd, const char *buffer, size_t length)
{
    size_t total = 0;

    while (total < length) {
        ssize_t n = write(fd, buffer + total, length - total);

        if (n < 0) {
            if (errno == EINTR)
                continue;

            perror("simulator write");
            return -1;
        }

        if (n == 0)
            return -1;

        total += (size_t)n;
    }

    return 0;
}

static int simulator_read_response(void)
{
    char line[MAX_LINE];

    while (fgets(line, sizeof(line), sim.output)) {
        if (strcmp(line, "@@END\n") == 0 ||
            strcmp(line, "@@END") == 0) {
            return 0;
        }

        fputs(line, stdout);
        fflush(stdout);
    }

    fprintf(stderr, "\n[error] Simulator closed its output.\n");
    return -1;
}

/* ============================================================
   SIMULATOR PROCESS
   ============================================================ */

static int simulator_start(const char *sim_path)
{
    int to_child[2];
    int from_child[2];

    if (pipe(to_child) < 0) {
        perror("pipe to_child");
        return -1;
    }

    if (pipe(from_child) < 0) {
        perror("pipe from_child");
        close(to_child[0]);
        close(to_child[1]);
        return -1;
    }

    pid_t pid = fork();

    if (pid < 0) {
        perror("fork");
        close(to_child[0]);
        close(to_child[1]);
        close(from_child[0]);
        close(from_child[1]);
        return -1;
    }

    if (pid == 0) {
        close(to_child[1]);
        close(from_child[0]);

        if (dup2(to_child[0], STDIN_FILENO) < 0 ||
            dup2(from_child[1], STDOUT_FILENO) < 0) {
            perror("dup2");
            _exit(127);
        }

        close(to_child[0]);
        close(from_child[1]);

        execlp("vvp", "vvp", sim_path, (char *)NULL);

        perror("exec vvp");
        _exit(127);
    }

    close(to_child[0]);
    close(from_child[1]);

    sim.pid = pid;
    sim.input_fd = to_child[1];
    sim.output = fdopen(from_child[0], "r");

    if (!sim.output) {
        perror("fdopen");

        close(sim.input_fd);
        close(from_child[0]);

        kill(pid, SIGTERM);
        waitpid(pid, NULL, 0);

        sim.pid = 0;
        sim.input_fd = -1;

        return -1;
    }

    printf("[debugger] Waiting for simulator startup...\n");
    fflush(stdout);

    return simulator_read_response();
}

static int simulator_command(int command, int arg1, int arg2)
{
    char buffer[64];

    int length = snprintf(
        buffer,
        sizeof(buffer),
        "%d %d %d\n",
        command,
        arg1,
        arg2
    );

    if (length < 0 || (size_t)length >= sizeof(buffer))
        return -1;

    if (write_all(sim.input_fd, buffer, (size_t)length) < 0)
        return -1;

    return simulator_read_response();
}

static void simulator_stop(void)
{
    if (sim.input_fd >= 0) {
        if (sim.pid > 0)
            simulator_command(CMD_QUIT, 0, 0);

        close(sim.input_fd);
        sim.input_fd = -1;
    }

    if (sim.output) {
        fclose(sim.output);
        sim.output = NULL;
    }

    if (sim.pid > 0) {
        waitpid(sim.pid, NULL, 0);
        sim.pid = 0;
    }
}

/* ============================================================
   INPUT VALIDATION
   ============================================================ */

static int parse_integer(const char *input, long min, long max,
                         int *result)
{
    char *end;
    errno = 0;

    long value = strtol(input, &end, 0);

    if (input == end || *end != '\0' ||
        errno == ERANGE || value < min || value > max) {
        return -1;
    }

    *result = (int)value;
    return 0;
}

/* ============================================================
   HELP
   ============================================================ */

static void print_help(void)
{
    printf(
        "\n"
        "16-bit RISC CPU Debugger\n"
        "------------------------\n"
        "\n"
        "Execution:\n"
        "  step [N]       Advance N clock cycles\n"
        "  stepi          Execute one instruction\n"
        "  si             Alias for stepi\n"
        "  run [N]        Execute until HALT, breakpoint or limit\n"
        "  continue [N]   Resume execution\n"
        "  c [N]          Alias for continue\n"
        "\n"
        "Inspection:\n"
        "  regs           Display registers\n"
        "  r              Alias for regs\n"
        "  pipeline       Display pipeline state\n"
        "  p              Alias for pipeline\n"
        "  mem A N        Display N data-memory words\n"
        "  disasm [A] [N] Disassemble instructions\n"
        "  instruction    Disassemble instruction at current PC\n"
        "\n"
        "Breakpoints:\n"
        "  break A        Set breakpoint at address A\n"
        "  delete A       Delete breakpoint at address A\n"
        "  breakpoints    List active breakpoints\n"
        "  clear          Remove all breakpoints\n"
        "\n"
        "Control:\n"
        "  reset          Reset CPU\n"
        "  help           Display help\n"
        "  quit           Exit debugger\n"
        "\n"
        "Numeric arguments support decimal and hexadecimal.\n"
        "Default execution limit: 1000 cycles.\n\n"
    );
}

/* ============================================================
   COMMAND EXECUTION
   ============================================================ */

static int execute_command(char *input)
{
    char *command = strtok(input, " \t\n");

    if (!command)
        return 1;

    char *arg1 = strtok(NULL, " \t\n");
    char *arg2 = strtok(NULL, " \t\n");
    char *extra = strtok(NULL, " \t\n");

    if (extra) {
        printf("Too many arguments.\n");
        return 1;
    }

    if (strcmp(command, "quit") == 0 ||
        strcmp(command, "exit") == 0 ||
        strcmp(command, "q") == 0) {
        return 0;
    }

    if (strcmp(command, "help") == 0 ||
        strcmp(command, "h") == 0 ||
        strcmp(command, "?") == 0) {
        print_help();
        return 1;
    }

    /* STEP BY CLOCK CYCLES */

    if (strcmp(command, "step") == 0 ||
        strcmp(command, "s") == 0) {

        int cycles = 1;

        if (arg1 && parse_integer(arg1, 1, 1000000, &cycles) < 0) {
            printf("Invalid cycle count.\n");
            return 1;
        }

        if (simulator_command(CMD_STEP, cycles, 0) < 0)
            return 0;

        return 1;
    }

    /* STEP BY INSTRUCTION */

    if (strcmp(command, "stepi") == 0 ||
        strcmp(command, "si") == 0) {

        if (arg1 || arg2) {
            printf("Usage: stepi\n");
            return 1;
        }

        if (simulator_command(CMD_STEP_INST, 0, 0) < 0)
            return 0;

        return 1;
    }

    /* RUN */

    if (strcmp(command, "run") == 0) {

        int limit = DEFAULT_LIMIT;

        if (arg1 && parse_integer(arg1, 1, 1000000, &limit) < 0) {
            printf("Invalid execution limit.\n");
            return 1;
        }

        if (simulator_command(CMD_RUN, limit, 0) < 0)
            return 0;

        return 1;
    }

    /* CONTINUE */

    if (strcmp(command, "continue") == 0 ||
        strcmp(command, "c") == 0) {

        int limit = DEFAULT_LIMIT;

        if (arg1 && parse_integer(arg1, 1, 1000000, &limit) < 0) {
            printf("Invalid execution limit.\n");
            return 1;
        }

        if (simulator_command(CMD_CONTINUE, limit, 0) < 0)
            return 0;

        return 1;
    }

    /* REGISTERS */

    if (strcmp(command, "regs") == 0 ||
        strcmp(command, "registers") == 0 ||
        strcmp(command, "r") == 0) {

        if (arg1 || arg2) {
            printf("Usage: regs\n");
            return 1;
        }

        if (simulator_command(CMD_REGS, 0, 0) < 0)
            return 0;

        return 1;
    }

    /* PIPELINE */

    if (strcmp(command, "pipeline") == 0 ||
        strcmp(command, "pipe") == 0 ||
        strcmp(command, "p") == 0) {

        if (arg1 || arg2) {
            printf("Usage: pipeline\n");
            return 1;
        }

        if (simulator_command(CMD_PIPELINE, 0, 0) < 0)
            return 0;

        return 1;
    }

    /* MEMORY */

    if (strcmp(command, "mem") == 0) {

        int address;
        int words;

        if (!arg1 || !arg2) {
            printf("Usage: mem <address> <word_count>\n");
            return 1;
        }

        if (parse_integer(arg1, 0, 255, &address) < 0 ||
            parse_integer(arg2, 1, 256, &words) < 0) {
            printf("Invalid memory range. Addresses: 0-255.\n");
            return 1;
        }

        if (address + words > 256) {
            printf("Memory range exceeds 256 words.\n");
            return 1;
        }

        if (simulator_command(CMD_MEMORY, address, words) < 0)
            return 0;

        return 1;
    }

    /* DISASSEMBLY */

    if (strcmp(command, "disasm") == 0) {

        int address = -1;
        int words = DEFAULT_DISASM_COUNT;

        if (arg1 && parse_integer(arg1, 0, 255, &address) < 0) {
            printf("Invalid instruction address.\n");
            return 1;
        }

        if (arg2 && parse_integer(arg2, 1, 256, &words) < 0) {
            printf("Invalid instruction count.\n");
            return 1;
        }

        if (address >= 0 && address + words > 256) {
            printf("Disassembly range exceeds instruction memory.\n");
            return 1;
        }

        if (simulator_command(CMD_DISASM, address, words) < 0)
            return 0;

        return 1;
    }

    if (strcmp(command, "instruction") == 0) {

        if (arg1 || arg2) {
            printf("Usage: instruction\n");
            return 1;
        }

        if (simulator_command(CMD_INSTRUCTION, 0, 0) < 0)
            return 0;

        return 1;
    }

    /* SET BREAKPOINT */

    if (strcmp(command, "break") == 0 ||
        strcmp(command, "b") == 0) {

        int address;

        if (!arg1 || arg2) {
            printf("Usage: break <address>\n");
            return 1;
        }

        if (parse_integer(arg1, 0, 255, &address) < 0) {
            printf("Invalid breakpoint address. Use 0-255.\n");
            return 1;
        }

        if (simulator_command(CMD_BREAK_SET, address, 0) < 0)
            return 0;

        return 1;
    }

    /* DELETE BREAKPOINT */

    if (strcmp(command, "delete") == 0 ||
        strcmp(command, "d") == 0) {

        int address;

        if (!arg1 || arg2) {
            printf("Usage: delete <address>\n");
            return 1;
        }

        if (parse_integer(arg1, 0, 255, &address) < 0) {
            printf("Invalid breakpoint address. Use 0-255.\n");
            return 1;
        }

        if (simulator_command(CMD_BREAK_DEL, address, 0) < 0)
            return 0;

        return 1;
    }

    /* LIST BREAKPOINTS */

    if (strcmp(command, "breakpoints") == 0 ||
        strcmp(command, "bl") == 0) {

        if (arg1 || arg2) {
            printf("Usage: breakpoints\n");
            return 1;
        }

        if (simulator_command(CMD_BREAK_LIST, 0, 0) < 0)
            return 0;

        return 1;
    }

    /* CLEAR BREAKPOINTS */

    if (strcmp(command, "clear") == 0) {

        if (arg1 || arg2) {
            printf("Usage: clear\n");
            return 1;
        }

        if (simulator_command(CMD_BREAK_CLEAR, 0, 0) < 0)
            return 0;

        return 1;
    }

    /* RESET */

    if (strcmp(command, "reset") == 0) {

        if (arg1 || arg2) {
            printf("Usage: reset\n");
            return 1;
        }

        if (simulator_command(CMD_RESET, 0, 0) < 0)
            return 0;

        return 1;
    }

    printf("Unknown command: %s\n", command);
    printf("Type 'help' for available commands.\n");

    return 1;
}

/* ============================================================
   MAIN
   ============================================================ */

int main(void)
{
    const char *sim_path = "debugger/build/cpu_debug";

    printf("\n");
    printf("===================================\n");
    printf("       16-bit RISC CPU DEBUGGER\n");
    printf("===================================\n\n");

    printf("[debugger] Starting Icarus simulator...\n");
    fflush(stdout);

    if (simulator_start(sim_path) < 0) {
        fprintf(stderr, "[error] Failed to start simulator.\n");
        simulator_stop();
        return EXIT_FAILURE;
    }

    printf("\n[debugger] Simulator connected successfully.\n");
    printf("Type 'help' to see available commands.\n\n");

    char input[MAX_LINE];

    while (1) {
        printf("cpu> ");
        fflush(stdout);

        if (!fgets(input, sizeof(input), stdin)) {
            printf("\n");
            break;
        }

        if (!execute_command(input))
            break;
    }

    printf("[debugger] Shutting down...\n");

    simulator_stop();

    printf("[debugger] Exited.\n");

    return EXIT_SUCCESS;
}
