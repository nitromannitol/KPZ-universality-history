"""Saltos tipográficos en expresiones extensas, sin cambiar símbolos."""
import re
SEPARAR={
    'eZ10-23':r'\le (1-', 'e252-5':r'\le C H', 'eU19-6':r'\le C(1+',
    'eU37-15':r'\le W_', 'eU50-56':r'+W_{u,T}'
}
QUADS=set('eQ148-9 eQ162-29 e3-5 e53-1 eS2-106 eS3-32 eS6-55 eS6-59 eS7-68 eU05-19 eU16-14 eU33-17 eU36-1 eU45-1 eU46-1 eU55-8 eU55-45 eU59-66 eU59-175 eU60-1 eU60-7 eU62-1 eU63-3 eU71-1'.split())
def salto(k,t):
    if k in QUADS:
        m=min(re.finditer(r'\\qquad\b|\\quad\b',t),key=lambda a:abs(a.start()-len(t)/2))
        a=t[:m.start()].strip()
        b=t[m.end():].strip()
        return r'\begin{gathered}'+'\n'+a+r'\\'+'\n'+b+'\n'+r'\end{gathered}'
    if k in SEPARAR:
        n=t.rfind(SEPARAR[k])
        assert n>0,(k,t)
        return r'\begin{aligned}'+'\n&'+t[:n].strip()+r'\\'+'\n'+r'&\qquad{}'+t[n:].strip()+'\n'+r'\end{aligned}'
    return t

