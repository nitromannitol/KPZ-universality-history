"""Finite consistency checks for Local growth and the KPZ fixed point.

No simulation or finite enumeration certifies the convergence arguments.
Run with python3 verification/check_unified.py from this track's root.
"""
from fractions import Fraction as Q
from itertools import product
import math


def check_entrance_slopes():
    # Worst rounded target in the interval enlargement, including the
    # stationary envelope and the perturbation of an outer slant.
    e = Q(1, 64)
    kappa = e / 10000
    zeta = kappa / 2
    count = 0
    for h in [Q(8 + i, 8) for i in range(57)]:
        for index in range(-144, 145):
            x = Q(index, 64)
            p = Q(round(-x * 512 / (2 * h)), 512)
            assert abs(p) <= Q(3, 2) and abs(x + 2 * h * p) <= Q(1, 32)
            for sign in (-1, 1):
                q = p + sign * e
                excess = (q - p) * x + h * (q * q - p * p) - e / 2
                assert excess <= -e / 4
                for polarity in (-1, 1):
                    slope = q + 2 * polarity * kappa
                    growth = 10 * abs(slope**2 - q**2)
                    assert growth <= 100 * kappa
                    error = (201 + 2 * abs(x)) * kappa + growth + 2 * zeta * (1 + abs(x))
                    assert excess + error <= -e / 8
                    count += 1
    return count


def check_coupled_label_rates():
    # The target discrepancy moves when the selected label moves, with
    # its remaining rate filled from events moving neither it nor C.
    count = 0
    for g in [lambda j: Q(j, j+1), lambda j: 1 - Q(3, 4)**j,
              lambda j: Q(int(j > 0))]:
        for c in range(16):
            for base in range(c, 16):
                for labels in range(1, 18):
                    move = (g(base + labels) - g(base)) / labels
                    target = g(c+1) - g(c)
                    remaining = 1 - g(c) - move
                    assert 0 <= move <= target <= 1 - g(c)
                    ratio = (target - move) / remaining if remaining else 0
                    assert 0 <= ratio <= 1
                    assert move + ratio * remaining == target
                    count += 1
    return count


def check_order_at_a_cut():
    # In a slab, a positive V-U and a negative V-U must be separated.
    # '2' denotes the first witness, '-2' a possible second witness.
    count = 0
    for differences in product(range(-2, 3), repeat=7):
        if max(abs(a-b) for a,b in zip(differences,differences[1:])) > 1:
            continue
        for i, a in enumerate(differences):
            for j in range(i+1, len(differences)):
                if a != 2 or differences[j] != -2:
                    continue
                cut = next(k for k in range(i+1, j) if differences[k] == 0)
                assert i < cut - 1 and j > cut + 1
                assert max(map(abs, differences[cut-1:cut+2])) <= 1
                count += 1
    assert count > 0
    return count


def check_brownian_heights():
    # Local Jensen comparison for (-x)_+^p when tau >= R/(p-1).
    count = 0
    for power, radius in product([1.25, 1.5, 2, 3], [1., 3., 8.]):
        tau = radius / (power - 1)
        for i, j, q in product(range(-6, 7), range(-6, 7), range(11)):
            w = q / 10
            x, y = i * radius/6, j * radius/6
            gap = -tau * math.log(w * math.exp(-x/tau) + (1-w) * math.exp(-y/tau))
            g = lambda z: max(0., -z)**power
            assert g(gap) <= w * g(x) + (1-w) * g(y) + 1.e-10
            count += 1
    return count


def check_heat_equation():
    # Ordered integral after differentiating a log-homogeneous test.
    assert (Q(1, 4) - 1 + Q(2, 3)) / 2 == -Q(1, 24)
    count = 0
    for diffusivity, noise, temperature, slope, time in product(
            map(Q, [1, 2, 5]), map(Q, [-3, 1, 2]), map(Q, [1, 3]),
            map(Q, [-2, 0, 4]), map(Q, [1, 7])):
        variance = temperature**2 * noise**2 / diffusivity
        rate = noise**4 / diffusivity
        drift = -diffusivity * slope / temperature
        scale_cubed = variance**2 * diffusivity / temperature * time / 2
        assert scale_cubed == temperature**3 * rate * time / 2
        assert -temperature * drift / diffusivity == slope
        assert 2 * temperature * scale_cubed / (variance**2 * diffusivity * time) == 1
        count += 1
    return count


def check_log_sum_and_coupling():
    # A single-site change on a three-value law and the likelihood
    # bound for a frozen path through that site.
    count = 0
    for low, high in [(Q(1, 5), Q(1, 3)), (Q(1, 3), Q(2, 3)), (Q(7, 8), Q(1, 16))]:
        for i in range(21):
            step = Q(i, 20)
            changed = [(low, 1-step), (1-low-high, 1), (high, 1+step*low/high)]
            assert sum(m*d for m,d in changed) == 1
            assert sum(m*d*d for m,d in changed) == 1 + step**2 * (low + low**2/high)
            for mass in range(10):
                weight = lambda x: x / (x + mass)
                assert weight(Q(1)) >= weight(Q(9)) / 9
                count += 1
    return count


if __name__ == "__main__":
    for check in (check_entrance_slopes, check_coupled_label_rates, check_order_at_a_cut,
                  check_brownian_heights, check_heat_equation, check_log_sum_and_coupling):
        print(check.__name__, check(), "passed")
