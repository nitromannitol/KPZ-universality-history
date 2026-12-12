"""Exact finite enumeration for the unrestricted family of directed cuts."""
from itertools import product

# Scores in integer units of 1/4. Entry (7,4) is the marked weight.
data = [[1], [2, 1], [2, 1, 3], [0, 2, 4, 2], [2, 0, 4, 1, 3],
        [2, 0, 0, 3, 3, 0], [0, 0, 1, 2, 2, 0, 0], [0, 0, 0, 1, 0, 0, 0, 0],
        [0, 0, 3, 0, 2, 0, 0, 0, 0], [0, 0, 0, 3, 1, 0, 0, 0, 0, 0]]


def score(cut, right):
    row = [0] * 11
    initial = [0] * 10
    for t in range(9, -1, -1):
        for p in range(t + 1):
            if (p >= cut[t]) == right:
                row[p] = data[t][p] + max(row[p], row[p + 1])
            else:
                row[p] = -1000
        initial[t] = row[t]
    if right:
        return initial[2] - initial[3]
    return initial[1] - initial[0]


def cuts():
    for steps in product([0, 1], repeat=7):
        cut = [1, 2, 2]
        for step in steps:
            cut.append(cut[-1] + step)
        yield cut


for u in range(5):
    data[7][4] = u
    pairs = [(f[7] <= 4, score(f, True), score(f, False)) for f in cuts()]
    first = max(x for r, x, y in pairs if r and y >= -3)
    second = max(y for r, x, y in pairs if not r and x >= 4)
    print(u, first, second)
