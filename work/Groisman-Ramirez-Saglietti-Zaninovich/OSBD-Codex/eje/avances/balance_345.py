"""Verificación racional de los máximos por tramos afines de [345]."""

from fractions import Fraction as F

G = F(40,111)
x0 = -F(13,30)
x1, x2 = -F(1,10), F(9,50)
lo, hi = -3*G/2, 3*G
knots = [lo,x0,x1,F(0),x2,hi]
def costs(x):
    u = min(x,F(0))
    p = max(x,F(0))/2
    y = 3*(x-G)/5
    L = G+u-y/3
    a = L/4
    sm = F(5,6)+y/3
    D = sm-a
    z = p+F(5,6)+x/3-2*D
    assert D == F(5,6)+p/2-G/2 and z==x/3-F(5,6)+G
    J = z+F(5,6)+G-a/2
    w = G-F(1,3)+(u-p)/3
    E = G-F(1,3)+2*p-(x+y)/3
    v = F(5,6)+x/3-2*sm+F(1,10)
    c = {"z+a/2":z+a/2,"L+p-D":L+p-D}
    if x<=x0:
        c.update({"L+z":L+z,"m1":J-2*(1+y)/3+x/2,"m2":J-4*(1+y)/3,"m3":J-1,"m4":J-sm,"m5":w+(x-y)/3})
    if x>=x0:
        c.update({"L+5z":L+5*z,"H1":J-2*(1+x)/3+u/2,"H3":J-F(5,6)-x/3})
        if x<=0:
            c["H2"]=J-1-x
        if x<=x1 or x>=x2:
            c["w"]=w
        if x1<=x<=x2:
            c.update({"w+z":w+z,"E-4a":E-4*a,"E-1/5":E-F(1,5),"E+z":E+z,"E+v":E+v,"E2":G+F(5,6)+x-2*(1+x)/3+v})
    return c

def maxima():
    data={}
    for x in knots:
        for key,value in costs(x).items():
            data[key]=max(data.get(key,(value,x)),(value,x))
    return data

if __name__=="__main__":
    for key,(value,x) in maxima().items():
        print(f"{key:10} {str(value):12} {str(x):10}")
        assert value<0 or (key=="H1" and x==value==0)
    assert F(11,6)+G == F(487,222)
    assert F(3,2)*(F(487,222)+F(1,2)) == F(299,74)
    assert F(299,74)/ (1+F(299,74)) == F(299,373)
