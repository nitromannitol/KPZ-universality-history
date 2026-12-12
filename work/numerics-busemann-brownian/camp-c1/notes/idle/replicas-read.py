from math import sqrt
from statistics import mean,stdev
z=[[list(map(float,q.split())) for q in open(f'p4-{i}.tsv')] for i in range(1,7)]
def show(y): return f'{mean(y):.5f}({stdev(y)/sqrt(len(y)):.5f})'
print("n samples per seed / P(pin anti) / E d_a d_b / graph estimator / E |d_a d_b| / connected p / pos weighted n^-1 / neg weighted n^-1")
for p in zip(*z):
    n=int(p[0][0])
    print(n,int(p[0][1]),*[show([x[j] for x in p]) for j in range(2,6)],show([sum(x[6:14]) for x in p]),*[show([sum(x[14+i:22:2])/n for x in p]) for i in range(2)])
print("each n and pin/corner category, P(positive) P(negative) E positive/n E negative/n")
for p in zip(*z):
    n=int(p[0][0])
    for j in range(4):
        print(n,('opposite' if j//2 else 'free'),('touch' if j%2 else 'avoid'),*[show([x[6+2*j+k] for x in p]) for k in range(2)],*[show([x[14+2*j+k]/n for x in p]) for k in range(2)])
