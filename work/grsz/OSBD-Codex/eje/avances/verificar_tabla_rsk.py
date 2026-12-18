"""Prueba finita de [202, (2)] con programación dinámica y plazos repetidos."""
from functools import lru_cache
from itertools import combinations_with_replacement, product
from verificar_prolongacion import longitudes


def verificar(palabra, n, kmax):
    formas = [longitudes(palabra[:p])+(0,)*kmax for p in range(len(palabra)+1)]

    @lru_cache(maxsize=None)
    def minimo(base, plazos):
        if len(plazos) < 2:
            return 0
        intervalos = [range(a,b+1) for a,b in zip(plazos, plazos[1:])]
        return min(
            sum(formas[t][base]-formas[t][base+1] for t in elegidos)
            + minimo(base+1, elegidos)
            for elegidos in product(*intervalos)
        )

    @lru_cache(maxsize=None)
    def cadenas(longitud, datos):
        if longitud == 0:
            return 0
        x = palabra[longitud-1]
        mejor = cadenas(longitud-1, datos)
        for j, (fin, cota) in enumerate(datos):
            if j and datos[j] == datos[j-1]:
                continue
            if fin >= longitud and x <= cota:
                resto = datos[:j] + ((longitud-1, x),) + datos[j+1:]
                mejor = max(mejor, 1+cadenas(longitud-1, tuple(sorted(resto))))
        return mejor

    casos = 0
    for k in range(1,kmax+1):
        for plazos in combinations_with_replacement(range(len(palabra)+1), k):
            etiquetas = tuple((fin,n) for fin in plazos)
            total = sum(formas[t][0] for t in plazos)
            d = total - cadenas(plazos[-1], etiquetas)
            m = minimo(0,plazos)
            if m != d:
                raise AssertionError((palabra, plazos, m, d))
            casos += 1
    cadenas.cache_clear()
    minimo.cache_clear()
    return casos


def principal():
    palabras = pruebas = 0
    for longitud in range(6):
        for palabra in product(range(1,5), repeat=longitud):
            pruebas += verificar(palabra,4,4)
            palabras += 1
    print(f"{palabras} palabras sobre cuatro letras, {pruebas} listas con k hasta 4.")
    extra = [(6,5,4,3,2,1), (1,2,3,4,5,6), (4,1,5,1,3,2), (6,5,2,1,4,3),
             (2,1,5,4,3,1), (4,3,2,1,6,6), (5,3,6,2,1,4), (4,4,4,4,4,4)]
    print(sum(verificar(p,6,6) for p in extra), "listas adicionales con k hasta 6.")


if __name__ == "__main__":
    principal()
