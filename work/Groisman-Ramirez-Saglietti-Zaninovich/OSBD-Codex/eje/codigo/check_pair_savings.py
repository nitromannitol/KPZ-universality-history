import random,itertools,json

def costs(w,k,paths=False):
 z=1<<k;best=[-100000]*z;best[0]=0
 rep=[None]*z;rep[0]=()
 for pos,r in enumerate(w):
  bit=1<<(r-1);nxt=best[:];nr=rep[:]
  for mask in range(bit*2):
   if best[mask]<0:continue
   new=mask|bit
   if best[mask]+1>nxt[new]:nxt[new]=best[mask]+1;nr[new]=rep[mask]+(pos+1,)
  best=nxt;rep=nr
 sup=best[:]
 for j in range(k):
  for m in range(z):
   if not m&(1<<j):sup[m]=max(sup[m],sup[m|(1<<j)])
 L=sup[0];cc=[L-s for s in sup]
 return (cc, best, rep) if paths else cc

def test(w,k):
 c=costs(w,k)
 if c[-1]>=100000:return
 single=[c[1<<i]for i in range(k)]
 gain=sum(single)-c[-1]
 if gain<=0:return
 pairs={(i+1,j+1):max(0,single[i]+single[j]-c[(1<<i)|(1<<j)])for i in range(k)for j in range(i+1,k)}
 if gain>sum(pairs.values()):
  cc,best,rep=costs(w,k,True)
  return dict(word=w,k=k,L=max(best),single=single,fullcost=c[-1],gain=gain,pairs=[(i,j,v)for(i,j),v in pairs.items()],fullpath=rep[-1])

if __name__=='__main__':
 rng=random.Random(132726)
 for it in range(1000000):
  k=rng.randrange(3,9);n=rng.randrange(k+3,6*k+8)
  w=tuple(rng.randrange(1,k+1)for _ in range(n))
  ans=test(w,k)
  if ans:
   print(json.dumps(ans,indent=2));print('iteration',it);break
 else:print('none')
