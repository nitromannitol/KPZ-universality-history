"""A numerical search for counterexamples to a monotonicity conjecture, no theorem."""
import cmath
import math
import random
import sys

def admissible(x):
    return 0 < abs(x) < 1 and abs(q+p/x)*(q+p*abs(x)) >= 1

def draw():
    while True:
        x = random.random()*cmath.exp(random.uniform(-math.pi,math.pi)*1j)
        if admissible(x):
            return x

def k(x,alpha):
    return math.log(abs(q+p/x))+alpha*math.log(abs(x))

random.seed(44467)
p = float(sys.argv[1]) if len(sys.argv)>1 else 0.5
q = 1-p
levels = [p*j/16 for j in range(17)]
worst = {t:(float("inf"),None) for t in levels}
for _ in range(50000):
    b,c = draw(),draw()
    a = b*c*(1+1/(b/(1-b)+c/(1-c)+p))
    if not admissible(a):
        continue
    for t in levels:
        margin = k(a,t)-min(k(b,t),k(c,t))
        if margin < worst[t][0]:
            worst[t] = (margin,(a,b,c))
for t,(m,triple) in worst.items():
    print(f"{t:.5f} {m:.6f} ", " ".join(f"{x:.3f}" for x in triple))
