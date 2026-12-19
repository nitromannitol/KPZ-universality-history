/* Bucle opcional del cálculo de [331]. No genera azar ni hace E/S. */
#include <stdint.h>
#include <stddef.h>
#include <limits.h>

int avanzar_lista(int64_t *lista, uint64_t d, const unsigned char *datos,
                  size_t bytes, int ancho)
{
    if (!lista || !datos || !d || (d & (d-1)) || ancho<1 || ancho>4 ||
        bytes % (size_t)ancho || d > (UINT64_C(1) << (8*ancho)))
        return 1;
    for (size_t j=0; j<bytes; j+=(size_t)ancho) {
        uint32_t u = datos[j];
        for (int k=1; k<ancho; ++k)
            u |= (uint32_t)datos[j+(size_t)k] << (8*k);
        uint64_t i = u & (d-1);
        if (lista[i] >= 0) {
            if (lista[i] == INT64_MAX) return 2;
            int64_t v = ++lista[i];
            if (i+1 < d && lista[i+1] < v) lista[i+1] = v;
        }
    }
    return 0;
}
