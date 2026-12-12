"""Finite consistency test for the coefficients in 97. The proof is symbolic."""
from itertools import combinations

tests = 0
zero = 0
for m in range(1, 12):
    def weight(delta):
        return (1 <= delta <= m) - (-m <= delta <= -1)
    for a in range(1, 12):
        left = range(-a, 0)
        for b in range(1, 12):
            right = range(b)
            for s, t in combinations(range(-a-4, b+4), 2):
                def difference(j):
                    return weight(t-j) - weight(s-j)
                c = ((t in right)-(s in right))*sum(difference(j) for j in left)
                c -= ((t in left)-(s in left))*sum(difference(j) for j in right)
                assert c >= 0, (a, b, m, s, t, c)
                assert sum(difference(j) for j in range(s+1, t+1)) == min(t-s,m)+min(t-s-1,m)
                tests += 1
                zero += c == 0
print(f"{tests} adjacent-interval tests passed with {zero} vanishing coefficients")
