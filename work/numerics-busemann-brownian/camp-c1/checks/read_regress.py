import numpy as np,json
for raw in open('regress.jsonl'):
    v=json.loads(raw);h=np.array(v['hist']).sum(0);n=h[0].sum(1)
    print('law',v['law'],'upper endpoints, count, J_above cdf at t=0,.35,1,2, H_right sf at t=0,.35,1,2')
    z=h.cumsum(2)[:,:,[0,3,6,8]]/np.maximum(n[None,:,None],1)
    for i,e in enumerate(v['edges']+[1e5]):
        if n[i]>100: print('%7g %9d'%(e,n[i]),z[0,i].round(4), (1-z[1,i]).round(4))

