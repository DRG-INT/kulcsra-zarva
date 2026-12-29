#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(int argc, char **argv) {
    size_t n = argc > 1 ? strtoull(argv[1], 0, 10) : 1000, db = 0;
    unsigned char *t = malloc(n);
    memset(t, 1, n);
    for (size_t i = 2; i < n; i++)
        if (t[i]) {
            db++;
            for (size_t j = i * i; j < n; j += i) t[j] = 0;
        }
    printf("%zu\n", db);
    free(t);
    return 0;
}
