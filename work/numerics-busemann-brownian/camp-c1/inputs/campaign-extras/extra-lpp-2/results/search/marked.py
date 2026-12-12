"""Exact one-step physical front test. No external packages."""
from itertools import product
from collections import defaultdict
from fractions import Fraction as F

def mul(A, B):
    return [[sum(a*b for a, b in zip(row, col)) for col in zip(*B)] for row in A]

def add(A, B):
    return [[a+b for a,b in zip(row, col)] for row,col in zip(A,B)]

def scale(r, A):
    return [[r*val for val in row] for row in A]

def block(A,B,C,D):
    return [a+b for a,b in zip(A+C,B+D)]

def update(m,q,r):
    D,E,P,S=m
    k=len(D)
    I=[[int(i==j) for j in range(k)] for i in range(k)]
    Z=scale(0,I)
    def X(q1,r1):
        return block(scale(r1,P),scale(q1,mul(D,S)),scale(q1,E),scale(q1,S))
    return (block(D,Z,I,Z),block(E,S,Z,Z),X(1-q,1-r),X(q,r))

def active(w):
    return [j for j in range(len(w)) if w[j]==1 and w[(j+1)%len(w)]==0]

def allmarks(w):
    a=active(w)
    for mask in product((0,1), repeat=len(a)):
        yield tuple(j for j,bit in zip(a,mask) if bit)

def get_weight(w,t,m):
    D,E,P,S=m
    k=len(D)
    M=[[int(i==j) for j in range(k)] for i in range(k)]
    for j,c in enumerate(w):
        if c==0 and w[j-1]==1: continue
        if c==1 and w[(j+1)%len(w)]==0:
            letter=S if j in t else P
        else:
            letter=D if c else E
        M=mul(M,letter)
    return sum(row[i] for i,row in enumerate(M))

def check(n,m,q,r):
    nxt=update(m,q,r)
    output=defaultdict(int)
    for w in product((0,1),repeat=n):
        a=active(w)
        for t in allmarks(w):
            v=list(w)
            for j in t: v[j]=0; v[(j+1)%n]=1
            v=tuple(v)
            u=get_weight(w,t,m)
            for mark in allmarks(v):
                weight=u
                for i in active(v):
                    rate=r if i in a else q
                    weight*=rate if i in mark else 1-rate
                output[v,mark]+=weight
    for w in product((0,1),repeat=n):
        for t in allmarks(w):
            assert get_weight(w,t,nxt)==output[w,t]
    D,E,P,S=m
    R=add(add(P,S),add(mul(E,D),scale(-1,mul(D,E))))
    Z=scale(0,R)
    D,E,P,S=nxt
    assert add(add(P,S),add(mul(E,D),scale(-1,mul(D,E))))==block(R,Z,Z,Z)
    return len(output)

if __name__=="__main__":
    m=([[1,2],[3,4]],[[7,6],[0,1]],[[2,0],[5,6]],[[6,3],[1,2]])
    for q,r in ((F(1,3),F(4,5)),(F(3,5),F(1))):
        print("q,r",q,r,"states",[(n,check(n,m,q,r)) for n in range(3,11)])
