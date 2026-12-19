"""Enumeración exacta para [193], independiente de los bloques auxiliares."""
from bisect import bisect_right
from functools import lru_cache
from itertools import combinations_with_replacement, product

ALFABETO = 3
LONGITUD = 6
K = 4


def longitudes(palabra):
    filas = []
    for valor in palabra:
        for fila in filas:
            pos = bisect_right(fila, valor)
            if pos == len(fila):
                fila.append(valor)
                break
            fila[pos], valor = valor, fila[pos]
        else:
            filas.append([valor])
    return tuple(map(len, filas)) + (0,) * K


@lru_cache(maxsize=None)
def topes(palabra, limites):
    if not palabra or not limites:
        return 0
    x = palabra[-1]
    mejor = topes(palabra[:-1], limites)
    for i, limite in enumerate(limites):
        if x <= limite:
            nuevos = limites[:i] + (x,) + limites[i+1:]
            mejor = max(mejor, 1 + topes(palabra[:-1], tuple(sorted(nuevos))))
    return mejor


def probar_salidas(palabra):
    formas = [longitudes(palabra[:j]) for j in range(len(palabra)+1)]

    @lru_cache(maxsize=None)
    def resolver(pos, restricciones):
        # Cada entrada indica el último índice permitido y la letra máxima.
        if pos == 0 or not restricciones:
            return 0
        x = palabra[pos-1]
        mejor = resolver(pos-1, restricciones)
        for i, (plazo, limite) in enumerate(restricciones):
            if pos <= plazo and x <= limite:
                r = restricciones[:i] + ((pos-1, x),) + restricciones[i+1:]
                mejor = max(mejor, 1 + resolver(pos-1, tuple(sorted(r))))
        return mejor

    def optimo(plazos):
        return resolver(len(palabra), tuple((j, ALFABETO) for j in plazos))

    casos = 0
    for k in range(1, K+1):
        for plazos in combinations_with_replacement(range(len(palabra)+1), k):
            base = optimo(plazos[1:])
            valor = optimo(plazos)
            agregado = formas[plazos[0]][k-1]
            suma = sum(formas[u][k-i-1] for i, u in enumerate(plazos))
            if not valor >= base + agregado >= suma:
                raise AssertionError((palabra, plazos, valor, base, agregado, suma))
            casos += 1
    resolver.cache_clear()
    return casos


def principal():
    n = a = b = 0
    for largo in range(LONGITUD+1):
        for palabra in product(range(1, ALFABETO+1), repeat=largo):
            n += 1
            forma = longitudes(palabra)
            for k in range(1, K+1):
                for c in combinations_with_replacement(range(ALFABETO+1), k-1):
                    incremento = topes(palabra, c+(ALFABETO,)) - topes(palabra, c)
                    if incremento < forma[k-1]:
                        raise AssertionError((palabra, c, incremento, forma))
                    a += 1
            b += probar_salidas(palabra)
    print(f"{n} palabras, {a} configuraciones de topes y {b} plazos verificados.")


if __name__ == "__main__":
    principal()
