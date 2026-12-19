"""Chequeo exhaustivo de (LinK), (MaxDos) y (ColorK).

Se ejecuta con python3 OSBD_verificacion.py. Sólo usa la biblioteca estándar.
Cada palabra enumera, en orden de tiempo, las filas de las marcas.
Los tests comprueban las identidades finitas, sin inferir leyes asintóticas.
"""

from itertools import combinations


def verify(rows=5, max_steps=7):
    if rows < 2 or max_steps < 0:
        raise ValueError("Se necesitan al menos dos filas y una longitud no negativa")
    penalty = max_steps + 2
    positions = tuple(range(rows))
    subsets = [v for k in range(1, rows + 1) for v in combinations(positions, k)]
    windows = [v for v in subsets if v[-1] - v[0] == len(v) - 1]
    # Para cada lista de destinos, tabla de orígenes alcanzables y premios.
    initial = {v: {v: 0} for v in subsets}
    # x[k-1][i] es X_{k,i}. El pago inicial penaliza los orígenes desplazados.
    profiles = [[penalty * (k - i) for i in range(rows - k)] for k in positions]
    choices = {}
    for j in positions:
        choices[j] = []
        for v in subsets:
            if j not in v:
                continue
            pred = None
            if j and j - 1 not in v:
                pred = tuple(a - (a == j) for a in v)
            choices[j].append((v, pred))

    def visit(word, table, x, colors):
        for v in windows:
            i, k = v[0], len(v)
            h = sum(x[k - 1 - a][i + a] for a in range(k))
            direct = table[v].get(positions[:k])
            if (h if h >= 0 else None) != direct:
                raise AssertionError(("LinK", word, v, direct, h))
            s = tuple(sorted(colors[i:])[:k])
            if s not in table[v] or any(
                any(u > a for u, a in zip(s, w)) for w in table[v]
            ):
                raise AssertionError(("ColorK, orígenes", word, v, s))
            if h != table[v][s] - penalty * (sum(s) - k * (k - 1) // 2):
                raise AssertionError(("ColorK, premio", word, v, s))
            if k == 2 and direct is not None:
                loss = table[(i,)][(0,)] + table[(i + 1,)][(1,)] - direct
                r = [x[1][j] - x[0][j] for j in range(i + 1)]
                if loss != max(r) - r[-1]:
                    raise AssertionError(("MaxDos", word, i, loss, r))
        count = 1
        if len(word) == max_steps:
            return count
        for j in positions:
            # Programación dinámica sin regularización para todo par de listas.
            new_table = table.copy()
            for v, pred in choices[j]:
                scores = {s: h + 1 for s, h in table[v].items()}
                if pred is not None:
                    for s, h in table[pred].items():
                        scores[s] = max(scores.get(s, -1), h + 1)
                new_table[v] = scores
            # Actualización de líneas y de colores usando la misma marca.
            new_x = [level.copy() for level in x]
            running = 0
            for level, old in zip(new_x, x):
                if j and j - 1 < len(level):
                    level[j - 1] -= running
                if j < len(level):
                    if j:
                        running = max(running, old[j - 1] - old[j])
                    level[j] += 1 + running
            new_colors = colors.copy()
            if j and colors[j - 1] < colors[j]:
                new_colors[j - 1], new_colors[j] = colors[j], colors[j - 1]
            count += visit(word + (j,), new_table, new_x, new_colors)
        return count

    total = visit((), initial, profiles, list(positions))
    assert total == sum(rows**t for t in range(max_steps + 1))
    print(f"{total} palabras, {total * len(windows)} ventanas comprobadas. "
          "Coinciden (LinK), (MaxDos) y (ColorK).")


if __name__ == "__main__":
    verify()
