#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <regex.h>
#include <stdbool.h>

#define MAX_LINE 4096
#define MAX_PATTERN 1024
#define MAX_PATTERNS 256

typedef struct {
    bool e, i, v, c, n, o, f, h, s;
    char patterns[MAX_PATTERNS][MAX_PATTERN];
    int pattern_count;
} Options;

void add_pattern(Options *opts, const char *pattern) {
    if (opts->pattern_count < MAX_PATTERNS) {
        strncpy(opts->patterns[opts->pattern_count++], pattern, MAX_PATTERN - 1);
    }
}
void parse_args(int argc, char *argv[], Options *opts, int *file_index) {
    int i = 1;
    while (i < argc) {
        if (argv[i][0] == '-') {
            for (size_t j = 1; argv[i][j]; j++) {
                switch (argv[i][j]) {
                    case 'e':
                        opts->e = true;
                        if (i + 1 < argc) {
                            add_pattern(opts, argv[++i]);
                        } else {
                            fprintf(stderr, "Option -e requires an argument\n");
                            exit(1);
                        }
                        break;
                    case 'f':
                        opts->f = true;
                        if (i + 1 < argc) {
                            FILE *pf = fopen(argv[++i], "r");
                            if (pf) {
                                char line[MAX_PATTERN];
                                while (fgets(line, MAX_PATTERN, pf)) {
                                    line[strcspn(line, "\n")] = '\0';
                                    add_pattern(opts, line);
                                }
                                fclose(pf);
                            } else if (!opts->s) {
                                perror(argv[i]);
                            }
                        } else {
                            fprintf(stderr, "Option -f requires an argument\n");
                            exit(1);
                        }
                        break;
                    case 'i': opts->i = true; break;
                    case 'v': opts->v = true; break;
                    case 'c': opts->c = true; break;
                    case 'n': opts->n = true; break;
                    case 'h': opts->h = true; break;
                    case 's': opts->s = true; break;
                    case 'o': opts->o = true; break;
                    default:
                        if (!opts->s)
                            fprintf(stderr, "Unknown flag: -%c\n", argv[i][j]);
                        exit(1);
                }
            }
            i++;
        } else {
            *file_index = i;
            if (!opts->e && !opts->f && opts->pattern_count == 0) {
                add_pattern(opts, argv[i]);
                *file_index = i + 1;
            }
            break;
        }
    }
}

bool match_line(const char *line, Options *opts) {
    regex_t regex;
    int cflags = opts->i ? REG_ICASE : 0;
    for (int i = 0; i < opts->pattern_count; i++) {
        if (regcomp(&regex, opts->patterns[i], cflags) == 0) {
            int result = regexec(&regex, line, 0, NULL, 0);
            regfree(&regex);
            if ((result == 0 && !opts->v) || (result != 0 && opts->v)) {
                return true;
            }
        }
    }
    return false;
}

void print_matches(const char *line, Options *opts) {
    regex_t regex;
    regmatch_t match;
    int cflags = opts->i ? REG_ICASE : 0;
    for (int i = 0; i < opts->pattern_count; i++) {
        if (regcomp(&regex, opts->patterns[i], cflags) == 0) {
            const char *cursor = line;
            while (regexec(&regex, cursor, 1, &match, 0) == 0) {
                printf("%.*s\n", (int)(match.rm_eo - match.rm_so), cursor + match.rm_so);
                cursor += match.rm_eo;
            }
            regfree(&regex);
        }
    }
}

void grep_file(const char *filename, Options *opts, bool multiple_files) {
    FILE *fp = fopen(filename, "r");
    if (!fp) {
        if (!opts->s) perror(filename);
        return;
    }

    char line[MAX_LINE];
    int line_num = 0;
    int match_count = 0;

    while (fgets(line, MAX_LINE, fp)) {
        line_num++;
        bool matched = match_line(line, opts);

        if (matched) {
            match_count++;
            if (!opts->c) {
                if (!opts->h && multiple_files) {
                    printf("%s:", filename);
                }
                if (opts->n) {
                    printf("%d:", line_num);
                }
                if (opts->o) {
                    print_matches(line, opts);
                } else {
                    printf("%s", line);
                }
            }
        }
    }

    if (opts->c) {
        if (!opts->h && multiple_files) {
            printf("%s:", filename);
        }
        printf("%d\n", match_count);
    }

    fclose(fp);
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        fprintf(stderr, "Usage: %s [OPTIONS] PATTERN FILE...\n", argv[0]);
        return 1;
    }

    Options opts = {0};
    int file_index = 1;
    parse_args(argc, argv, &opts, &file_index);

    int file_count = argc - file_index;
    bool multiple_files = file_count > 1;

    for (int i = file_index; i < argc; i++) {
        grep_file(argv[i], &opts, multiple_files);
    }

    return 0;
}
