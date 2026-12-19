"""Exact checks of the four-class formula, anchor inequality and counterexample."""
import random
from check_pair_savings import costs
rng=random.Random(192733)
count=anchors=positive=0
for _ in range(500):
 k=rng.randrange(4,8)
 word=tuple(rng.randrange(1,k+1) for _ in range(rng.randrange(8,35)))+tuple(range(1,k+1))
 c,best,paths=costs(word,k,True)
 free=max(range(1<<k),key=lambda z:best[z])
 omissions=[j for j in range(k) if not free&(1<<j)]
 if len(omissions)<2:continue
 r,s=sorted(rng.sample(omissions,2))
 weights=[rng.randrange(4) for _ in range(k)];weights[r]=weights[s]=0
 scores={z:best[z]+sum(weights[j] for j in range(k) if z&(1<<j))
         for z in range(1<<k) if z&free==free and best[z]>=0}
 F={(a,b):max(v for z,v in scores.items() if bool(z&(1<<r))==bool(a) and bool(z&(1<<s))==bool(b))
    for a in (0,1) for b in (0,1)}
 M=max(F.values());a=M-max(F[1,0],F[1,1]);b=M-max(F[0,1],F[1,1]);d=M-F[1,1]
 for J in range(1,5):
  assert (a>0 and b>0 and d<2*J)==(F[1,0]<F[0,0] and F[0,1]<F[0,0] and F[0,0]-2*J<F[1,1]<F[0,0])
 u,v=rng.randrange(1,5),rng.randrange(1,5)
 maxima={};represent={}
 for x in (0,1):
  for y in (0,1):
   z=max(scores,key=lambda z:scores[z]+x*u*bool(z&(1<<r))+y*v*bool(z&(1<<s)))
   maxima[x,y]=scores[z]+x*u*bool(z&(1<<r))+y*v*bool(z&(1<<s))
   represent[x,y]=paths[z]
 delta=maxima[1,1]-maxima[1,0]-maxima[0,1]+maxima[0,0]
 common=set(represent[0,0])&set(represent[1,1])
 if any(r+1<word[i-1]<s+1 for i in common):
  assert delta<=0
  anchors+=1
 positive+=delta>0;count+=1

for k in range(6,11):
 for M in (4,8):
  r,s=2,k-1
  for extra in range(M-2):
   word=(k,)*((k-3)*M+3)+(r,)*extra
   for j in range(1,k+1):word+=(j,)*(1 if j in (r,s) else M)
   c,best,_=costs(word,k,True)
   assert max(best)==(k-2)*M+3
   assert [c[1<<(j-1)] for j in range(1,k+1)]==[1]*(k-1)+[0]
   assert c[(1<<(r-1))|(1<<(s-1))]==1
print(f'Four-class identities checked on {count} weighted cases; {anchors} common-anchor certificates; {positive} positive interactions.')
print('Exterior counterexample checked for k=6,...,10, M=4,8 and extra insertion marks.')
