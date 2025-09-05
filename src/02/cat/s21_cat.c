#include <stdio.h>
#include <string.h>
#include <stdbool.h>

typedef struct {
    bool b;  // non-blank lines number
    bool e;  // show $ at end of line + -v
    bool n;  // number all lines
    bool s;  // squeeze blank lines
    bool t;  // show tabs as ^I + -v
    bool v;  // show non-printing chars
} Options;

void parse_flags(int argc, char *argv[], Options *opts, int *file_start) {
    for (int i = 1; i < argc; i++) {
        if (argv[i][0] == '-') {
            for (int j = 1; argv[i][j]; j++) {
                switch (argv[i][j]) {
                    case 'b': opts->b = true; break;
                    case 'e': opts->e = opts->v = true; break;
                    case 'n': opts->n = true; break;
                    case 's': opts->s = true; break;
                    case 't': opts->t = opts->v = true; break;
                    case 'v': opts->v = true; break;
                    default:
                        fprintf(stderr, "Unknown option: -%c\n", argv[i][j]);
                        break;
                }
            }
        } else {
            *file_start = i;
            break;
        }
    }
}

void print_char(char c, Options *opts) {
    if (opts->t && c == '\t') {
        printf("^I");
    } else if (opts->v) {
        if ((c >= 0 && c < 32 && c != '\n' && c != '\t') || c == 127) {
            if (c == 127)
                printf("^?");
            else
                printf("^%c", c + 64);
        } else {
            putchar(c);
        }
    } else {
        putchar(c);
    }
}

void process_file(const char *filename, Options *opts) {
    FILE *fp = fopen(filename, "r");
    if (!fp) {
        perror(filename);
        return;
    }

    char c;
    int line_num = 1;
    int prev = '\n';
    int blank_count = 0;

    while ((c = fgetc(fp)) != EOF) {
        // Squeeze blank lines
        if (opts->s && prev == '\n' && c == '\n') {
            if (++blank_count > 1) continue;
        } else {
            blank_count = 0;
        }

        // Number lines
        if (prev == '\n') {
            if (opts->b && c != '\n') {
                printf("%6d\t", line_num++);
            } else if (opts->n) {
                printf("%6d\t", line_num++);
            }
        }

        // Show $ at the end of the line if -e is set
        if (c == '\n' && opts->e) {
            putchar('$');
        }

        // Print character
        print_char(c, opts);
        prev = c;
    }

    fclose(fp);
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        fprintf(stderr, "Usage: %s [OPTIONS] FILE...\n", argv[0]);
        return 1;
    }

    Options opts = {0};
    int file_start = 1;
    parse_flags(argc, argv, &opts, &file_start);

    // Process each file passed as argument
    for (int i = file_start; i < argc; i++) {
        process_file(argv[i], &opts);
    }

    return 0;
}
