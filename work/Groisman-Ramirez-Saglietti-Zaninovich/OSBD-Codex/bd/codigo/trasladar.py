"""Busca y comprueba signos en el intercambio del perfil con una marca."""
from palabras import evolve

sites = tuple(range(-6, 9))


def trial(past, future, a=0, b=1, show=False):
    h = evolve(sites, past)
    h2 = {i: h.get(i-1, 0) for i in sites}
    def effects(v):
        base = evolve(sites, future, v)
        def pair(i):
            g = evolve(sites, (i,)+future, v)
            return g[a]-base[a], g[b]-base[b]
        return {i: pair(i) for i in range(-5,8)}
    left, right = effects(h), effects(h2)
    area = lambda x,y: x[0]*y[1]-x[1]*y[0]
    J = sum(area(left[i],right[i+1])-area(left[i],right[i])
            for i in range(-5,7))
    if show:
        nonzero = lambda v: {k:x for k,x in v.items() if x and x!=(0,0)}
        print(past, future, (a,b), nonzero(h), nonzero(left), nonzero(right), J)
    return J

if __name__ == "__main__":
    assert trial((), (), show=True) == 1
    assert trial((-2, -2, -2), (1,), show=True) == -1
    print("Ambos signos comprobados.")
