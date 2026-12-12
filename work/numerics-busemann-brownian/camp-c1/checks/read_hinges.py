import numpy as np,json
for row in open('hinges.jsonl'):
    z=json.loads(row); t=np.array(z['thresholds'])
    print('Law',z['law'],z['mean'])
    for m,b in z['est'].items():
        a=np.array(b); s=np.array(z['se'][m])
        print(m,'linear %.5g (%.3g)'%(a[2,0],s[2,0]),end=' ')
        for e,f in enumerate(('U','C')):
            print(f,end=' ')
            for i in (a[e].argmin(),a[e].argmax()):
                print('%.5g (%.2g) at %.3g'%(a[e,i],s[e,i],t[i]),end=' ')
        print()
        if m=='(1, 1)':
            print('  t, U, C',np.array([t,a[0],a[1]]).T.round(5).tolist())

