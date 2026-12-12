from math import sqrt
from statistics import mean, stdev
z=[[list(map(float,q.split())) for q in open(f'p3-{i}.tsv')] for i in range(1,7)]
def show(y): return f'{mean(y):.6f}({stdev(y)/sqrt(len(y)):.6f})'
print("d   raw   integrated   P(nonconstant)  P(2|nc)   max#")
for p in zip(*z):
    print(int(p[0][0]),show([x[1] for x in p]),show([x[2] for x in p]),show([1-x[4] for x in p]),show([x[5]/(1-x[4]) for x in p]),int(max(x[3] for x in p)))
def K(x,i,j):
    k=9+8*i+2*j
    return .5*(x[k]+x[k+1])
for p in zip(*z):
    print(f'd={int(p[0][0])} sine-diagonal')
    print(*[show([K(x,i,i) for x in p]) for i in range(4)])
    print("scaled mn K_mn / K_11")
    for i in range(4): print(*[show([(i+1)*(j+1)*K(x,i,j)/K(x,0,0) for x in p]) for j in range(4)])
    print("scaled diagonal split m^2 (Gamma_mm^+ - K_mm) / K_11")
    print(*[show([(i+1)**2*(x[9+10*i]-K(x,i,i))/K(x,0,0) for x in p]) for i in range(4)])
