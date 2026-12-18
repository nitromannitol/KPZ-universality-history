"""Comprueba la pérdida física y las quince pérdidas por pares en el mismo ejemplo."""
from itertools import combinations
from check_pair_savings import costs

WORD = (2,2,1,2,4,1,4,3,4,4,4,6,6,1,1,2,2,3,4,6,5,6)


def plano(word, k):
    heights = [float("-inf")] + [0]*k
    for r in word:
        heights[r] = 1 + max(heights[r - 1], heights[r])
    return heights[k]


def main():
    k = 6
    reflected = tuple(k + 1 - r for r in reversed(WORD))
    c, best, paths = costs(WORD, k, paths=True)
    L = max(best)
    single = [c[1 << r] for r in range(k)]
    pairs = {(r+1,s+1): max(0, single[r]+single[s]-c[(1 << r) | (1 << s)])
             for r,s in combinations(range(k),2)}
    h = plano(reflected,k)
    assert L == 12 and single == [1,0,1,0,1,0]
    assert best[-1] == h == plano(WORD,k) == 10
    assert len(pairs) == 15 and sum(pairs.values()) == 0
    assert sum(single)-(L-h) == 1
    print(f"L={L}, h_F={h}, E={L-h}, D_tot={c[-1]}, c={single}, S={sum(single)}")
    print("Posiciones de una cadena que visita las seis filas (desde 1):", paths[-1])
    print("Ahorro por pares:",pairs)
    print("Ahorro físico conjunto:",sum(single)-(L-h))


if __name__ == "__main__":
    main()
