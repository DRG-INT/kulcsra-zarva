#include <lean/lean.h>
#include <math.h>

// #resz c
LEAN_EXPORT uint64_t konyv_egesz_gyok(uint64_t n) {
    uint64_t g = (uint64_t)sqrt((double)n);
    while (g > 0 && g > n / g) g--;
    while (g + 1 <= n / (g + 1)) g++;
    return g;
}
// #vege
