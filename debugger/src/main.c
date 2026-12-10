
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

#define CMD_STEP      1
#define CMD_REGS      2
#define CMD_PIPELINE  4
#define CMD_RESET     5
#define CMD_QUIT      9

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
        ssize_t written = write(fd, buffer + total, length - total);

        if (written < 0) {
            if (errno == EINTR)
                continue;

            perror("simulator write");
            return -1;
        }

        if (written == 0)
            return -1;

        total += (size_t)written;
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
        /* Child: connect pipes to simulator stdin/stdout. */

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

    /* Parent process. */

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

    /*
     * The testbench emits DEBUGGER_READY and @@END
     * after reset. No startup ping is necessary.
     */

    printf("[debugger] Waiting for simulator startup...\n");
    fflush(stdout);

    if (simulator_read_response() < 0)
        return -1;

    return 0;
}

static int simulator_command(int command)
{
    char buffer[32];

    int length = snprintf(buffer, sizeof(buffer), "%d\n", command);

    if (length < 0 || (size_t)length >= sizeof(buffer))
        return -1;

    if (write_all(sim.input_fd, buffer, (size_t)length) < 0)
        return -1;

    return simulator_read_response();
}

static void simulator_stop(void)
{
    if (sim.input_fd >= 0) {
        /*
         * Send QUIT only while the simulator is running.
         */
        if (sim.pid > 0)
            simulator_command(CMD_QUIT);

        close(sim.input_fd);
        sim.input_fd = -1;
    }

    if (sim.output) {
        fclose(sim.output);
        sim.output = NULL;
    }

    if (sim.pid > 0) {
        int status;
        waitpid(sim.pid, &status, 0);
        sim.pid = 0;
    }
}

/* ============================================================
   COMMAND INTERFACE
   ============================================================ */

static void print_help(void)
{
    printf(
        "\n"
        "16-bit RISC CPU Debugger\n"
        "------------------------\n"
        "\n"
        "Execution:\n"
        "  step       Advance one clock cycle\n"
        "  s          Alias for step\n"
        "\n"
        "Inspection:\n"
        "  regs       Display registers\n"
        "  r          Alias for regs\n"
        "\n"
        "  pipeline   Display pipeline state\n"
        "  p          Alias for pipeline\n"
        "\n"
        "Control:\n"
        "  reset      Reset CPU\n"
        "  help       Display this help\n"
        "  quit       Exit debugger\n"
        "\n"
    );
}

static int execute_command(char *input)
{
    char *command = strtok(input, " \t\n");

    if (!command)
        return 1;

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

    if (strcmp(command, "step") == 0 ||
        strcmp(command, "s") == 0) {
        if (simulator_command(CMD_STEP) < 0)
            return 0;

        return 1;
    }

    if (strcmp(command, "regs") == 0 ||
        strcmp(command, "registers") == 0 ||
        strcmp(command, "r") == 0) {
        if (simulator_command(CMD_REGS) < 0)
            return 0;

        return 1;
    }

    if (strcmp(command, "pipeline") == 0 ||
        strcmp(command, "pipe") == 0 ||
        strcmp(command, "p") == 0) {
        if (simulator_command(CMD_PIPELINE) < 0)
            return 0;

        return 1;
    }

    if (strcmp(command, "reset") == 0) {
        if (simulator_command(CMD_RESET) < 0)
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

