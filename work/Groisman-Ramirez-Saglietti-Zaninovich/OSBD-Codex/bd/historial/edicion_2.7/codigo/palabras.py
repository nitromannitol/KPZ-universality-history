"""Controles finitos reproducibles. Python 3, sin datos de simulación."""
from itertools import product
from math import inf

minus = -inf


def evolve(sites, word, heights=None, jump=0, allowed=lambda x, y: True):
    h = dict.fromkeys(sites, 0) if heights is None else dict(heights)
    for y in word:
        near = [h[x] + jump for x in (y-1, y+1) if x in h and allowed(x, y)]
        h[y] = max([h[y]+1] + near)
    return h


def seed(sites, word, x, *args):
    h = dict.fromkeys(sites, minus)
    h[x] = 0
    return evolve(sites, word, h, *args)


def kernel(sites, word, ends, *args):
    columns = [seed(sites, word, x, *args) for x in sites]
    return [[h[y] for h in columns] for y in ends]


def check_tables():
    w0, w1 = (tuple(map(int, word)) for word in ("2010101110210", "0211100011210"))
    sites, ends = range(-1, 4), range(3)
    for jump in (0, 1):
        for sign in (-1, 1):
            def allowed(x, y):
                return sign * (y-x) > 0
            assert kernel(sites, w0, ends, jump, allowed) == kernel(sites, w1, ends, jump, allowed)
        lo, hi = (kernel(sites, w, ends, jump) for w in (w0, w1))
        assert hi == [[h+1 for h in row] for row in lo]
        if jump == 0:
            assert hi == [[6, 7, 7, 7, 6], [6, 7, 7, 7, 6], [5, 6, 6, 6, 5]]
        else:
            assert hi == [[h]*5 for h in (12, 11, 10)]
        for outer in (False, True):
            def open_edge(x, y):
                return outer or (x, y) != (2, 1)

            def closed_edge(x, y):
                return open_edge(x, y) and (x, y) != (1, 0)
            args = range(-1, 3), tuple(map(int, "01110001")), range(2), jump
            closed, opened = kernel(*args, closed_edge), kernel(*args, open_edge)
            for old, new in zip(closed, opened):
                assert all(x == minus or x+1 <= y for x, y in zip(old, new))
    print("Palabras de ocho y trece anillos verificadas en las dos reglas.")


def reverse_kernel(sites, word, y):
    if y not in word:
        return {x: (0 if x == y else minus) for x in sites}
    r = word[::-1]
    h = seed(sites, r[r.index(y)+1:], y)
    return {x: max(h[z] + int(z == x) for z in sites if abs(x-z) <= 1) for x in sites}


def check_words(width, length):
    sites = range(width)
    words = 0
    additions = 0
    for k in range(length+1):
        for word in product(sites, repeat=k):
            words += 1
            matrix = kernel(sites, word, sites)
            assert matrix == [list(reverse_kernel(sites, word, y).values()) for y in sites]
            flat = evolve(sites, word)
            for q in range(k+1):
                h = evolve(sites, word[:q])
                u = kernel(sites, word[q:], sites)
                for i in sites:
                    additions += 1
                    hp = evolve(sites, [i], h)
                    alt = evolve(sites, word[q:], hp)
                    for y in sites:
                        gain = alt[y] - flat[y]
                        assert gain == max(0, hp[i]+u[y][i]-flat[y])
                        assert 0 <= gain <= hp[i]-h[i]
    print(f"En {width} sitios, {words} palabras hasta largo {length}, "
          f"{additions} inserciones. Composición e inversión verificadas.")


if __name__ == "__main__":
    check_tables()
    check_words(3, 7)
    check_words(5, 5)
