import numpy as np
z=np.loadtxt('marks.tsv')
for law in [0,1]:
  for n in [1024,32,8]:
    a=z[(z[:,0]==law)&(z[:,4]==n)]
    if len(a)==0: continue
    m=len(a)//513
    u=a[:m*513,5:].reshape(m,513,3)
    print('law',law,'n',n,'seeds',m)
    print('r  A  H  growth  integralH  Cdiff  temporal  ratioTem/H')
    for r in [1,2,4,8,16,32,64,128,256]:
        g=u[:,2*r,0]-u[:,r,0]
        h=u[:,r:2*r,2].sum(axis=1)
        q=(u[:,r:2*r,0]-u[:,r:2*r,1]).sum(axis=1)
        e=g+q
        def stat(x):
            return ('%.5g'%x.mean()) + (('(%0.2g)'%(x.std(ddof=1)/np.sqrt(m))) if m>1 else '')
        print(r,*[stat(t) for t in [u[:,r,0],u[:,r,2],g,h,q,e,e/h]])

