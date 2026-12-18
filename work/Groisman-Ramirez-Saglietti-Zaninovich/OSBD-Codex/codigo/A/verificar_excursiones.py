import itertools
def val(w,n,a):
 i=0;s=0;X=[]
 for l,b in enumerate(w):
  if i<n and l==a[i]:i+=1
  s+=int(i==b)
  X.append(i)
 return s,X
def passm(w,n,a,m):
 b=-1000
 D=[0]+[b]*(m+1)
 i=0
 for l,r in enumerate(w):
  if i<n and l==a[i]:
   if D[1]>=0:return False
   D=[0]+[x-1 for x in D[2:]]+[b]
   i+=1
  elif r==i: D=[0]+[x-1 for x in D[1:]]
  elif 1<=r-i<=m: D[r-i]=1+max(D[r-i],D[r-i-1])
 C=[0]+[b]*(m+1)
 for l in range(len(w)-1,-1,-1):
  r=w[l]
  if i>0 and l==a[i-1]:
   if C[1]>1:return False
   C=[0]+[x-1 for x in C[2:]]+[b]
   i-=1
  elif r==i: C=[0,max(0,C[1]-1) if i else b]+[x-1 for x in C[2:]]
  elif 1<=i-r<=m:
   j=i-r
   if r>0 and j+1<=m:C[j+1]=max(C[j+1],1+C[j])
   C[j]+=1
 return True
cnt=0
for n in range(1,5):
 for w in itertools.product(range(n+1),repeat=7):
  q=[[j for j,x in enumerate(w) if x==i] for i in range(1,n+1)]
  words={a:val(w,n,a) for a in itertools.product(*q) if a==tuple(sorted(a))}
  for a,(s,X) in words.items():
   for m in range(1,n+1):
    cnt+=1
    alt=any((r>s or (r==s and b<a)) and max(abs(x-y) for x,y in zip(X,Y))<=m for b,(r,Y) in words.items())
    assert passm(w,n,a,m)!=alt,(w,n,a,m)
 print(n,cnt)
