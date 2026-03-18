#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <libgen.h>
#include <limits.h>

int main(int argc, char *argv[]) {
    srand((unsigned)time(NULL));
    const char *letters[] = {
        "A","B","C","D","E","F","G","H","I","J","K","L","M",
        "N","Ñ","O","P","Q","R","S","T","U","V","W","X","Y","Z"
    };
    int idx = rand() % 27;
    const char *letter = letters[idx];

    char exe_path[PATH_MAX];
    realpath(argv[0], exe_path);
    char *dir = dirname(exe_path);

    char path[PATH_MAX];
    snprintf(path, sizeof(path), "%s/../haikus/%s.txt", dir, letter);

    FILE *f = fopen(path, "r");
    if (!f) {
        perror(path);
        return 1;
    }

    printf("--- %s ---\n", letter);
    char buf[256];
    while (fgets(buf, sizeof(buf), f))
        fputs(buf, stdout);
    putchar('\n');

    fclose(f);
    return 0;
}
