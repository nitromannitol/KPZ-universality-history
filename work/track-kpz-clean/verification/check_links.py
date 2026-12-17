"""Finite checks for Section 5. These tests do not establish probabilistic estimates."""
from fractions import Fraction as F
from itertools import product


def check_powers():
    assert F(1, 3) - 6 * F(1, 36) == F(1, 6)
    assert F(1, 3) - 5 * F(1, 30) == F(1, 6)
    assert F(3, 2) * (8 + 6 * F(2, 3) + F(1, 3)) == F(37, 2)
    assert F(37, 2) - 21 < 0
    h = F(1, 32**3)
    # Cube the outer coefficient so all arithmetic is rational.
    assert 16**3 * (4**3 * h)**5 * 2 / h < F(1, 27)
    count = 0
    for j in range(1, 100):
        rho = 3 + F(j, 100)
        sigma = 1 + rho / 3
        theta = F(1, 3) + 1 - sigma / rho
        gamma = F(1, 6)
        assert 2 < sigma < F(2, 3) * rho
        assert F(2, 3) < theta < 1
        assert rho * (1 - theta / 2) > sigma
        assert 3 * theta / 2 > 1
        assert sigma * (1 - 2 * gamma) > 1
        assert sigma * (1 - 3 * gamma / 2) > 1
        count += 1
    return count


def check_rectangles():
    # Cubic choices keep the widths and times rational. Allow a station
    # rounding error of two throughout, including in the smallest boxes.
    count = 0
    for b, r in product([4, 5, 8, 12], [2, 3, 4, 10]):
        h = F(1, 32**3)
        B = b**2
        J = (512 * b)**3
        m = (32 * J * r)**3
        W = (32 * J * r)**2
        k = int(h * m)
        ell = (m - 2 * k) // J
        sep = F(W, 10 * 32**2)
        for length in [ell, ell + 1]:
            assert F(m, 2 * J) <= length <= F(2 * m, J)
            assert (F(2 * W * length, m) + 2)**3 <= 8 * length**2
            room = sep / 3 - F(10 * W * length, m) - 2
            assert room > 0 and B**3 * length**2 < room**3
            assert 5 * length < m
        assert (2 * h * W + F(7, 2) * sep + 2)**3 <= 8 * k**2
        assert 3 + B / 32**2 < B
        count += 1
    return count


def check_polymer():
    # Exact partition weights. For each vertex, check both calibrated
    # visit probabilities and their versions restricted on just one side.
    vertices = [(i, t) for t in range(4) for i in range(4)]
    paths = [tuple(sum(bits[:t]) for t in range(4))
             for bits in product([0, 1], repeat=3)]
    count = 0
    for seed in range(120):
        def value(i, t):
            return 1 + ((seed + 3 * i + t) ** 2 + i * t + seed * t) % 11

        def edge_product(p, a, b):
            w = 1
            for t in range(a + 1, b + 1):
                w *= value(p[t], t)
            return w

        left = [1 + (seed + i) % 7 for i in range(4)]
        right = [1 + (seed + 2 * i) % 5 for i in range(4)]
        forward = [left]
        for t in range(1, 4):
            row = forward[-1]
            forward.append([value(i, t) * (row[i] + (row[i-1] if i else 0))
                            for i in range(4)])
        backward = [None, None, None, right]
        for t in reversed(range(3)):
            row = backward[t + 1]
            backward[t] = [value(i, t+1) * row[i] +
                           (value(i+1, t+1) * row[i+1] if i < 3 else 0)
                           for i in range(4)]
        for terminal in range(4):
            arriving = [tuple(terminal - p[3] + x for x in p)
                        for p in paths if p[3] <= terminal]
            for i, t in vertices:
                for omit in [None, (0, 1), (1, 2), (2, 3)]:
                    def inside(p, a, b):
                        return all((p[j], j) != omit for j in range(a, b + 1))

                    plus = [p for p in paths if p[t] == i and inside(p, 0, t)]
                    minus = [p for p in arriving if p[t] == i and inside(p, t, 3)]
                    plus_mass = sum(edge_product(p, 0, 3) * right[p[3]] for p in plus)
                    minus_mass = sum(edge_product(p, 0, 3) * left[p[0]] for p in minus)
                    prefix = sum(edge_product(p, 0, t) for p in {q[:t+1] for q in plus})
                    suffix = sum(edge_product(p, t, 3) for p in
                                 {(0,) * t + q[t:] for q in minus})
                    assert plus_mass == prefix * backward[t][i]
                    assert minus_mass == suffix * forward[t][i]
                    assert prefix * suffix <= sum(edge_product(p, 0, 3) for p in paths
                                                  if p[-1] == terminal and inside(p, 0, 3))
                    count += 1
    return count


if __name__ == "__main__":
    print(check_powers(), "moment choices")
    print(check_rectangles(), "sets of chord and box parameters")
    print(check_polymer(), "exact pairs of restricted polymer tests")
