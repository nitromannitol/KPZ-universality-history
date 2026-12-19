from fractions import Fraction as F
import math as m
for N,Q,T,J in [(60,40,15,24),(110,1676,607,1000),(110,1644,623,1000)]:
 q=F(Q,J);t=F(T,J);S=Q+T+2*J
 a=[[0]*(N+2) for j in range(N+2)]
 a[1]=[1]*(N+2)
 G=F(0)
 for i in range(N):
  G+=F(sum(row[0] for row in a),S**i)
  b=[[0]*(N+2) for j in range(N+2)]
  for j in range(N+2):
   for k,w in enumerate(a[j]):
    if j>0:b[j-1][k]+=J*w
    if k<N+1:b[j][k+1]+=J*w
    if k>0 and j<N+1:b[j+1][k-1]+=Q*w
  a=b
 U=F(Q,S-J)*(1+F(Q,S)*(G+F(S-T,S)**N*F(S,T)))
 Umax=F(m.ceil(U*10**7),10**7)
 print(N,Q,T,J,S,'G',float(G),'K',float(U),float(Umax),float(q-1+t))
 for v in [.96171,.9618,.962,.963,.97,1]:
  a=(float(q-1+t)+v*m.log(float(Umax)))/m.log(float(q))
  print(v,a,1+2*m.sqrt(v),1+2*m.sqrt(v)-a)
