"""Máximos exactos en los extremos de los tramos afines de [350]."""
from fractions import Fraction as F

G = F(20,51)
x1, x2 = -F(1,5), F(2,5)
lo, hi = -3*G/2, 3*G
knots = [lo,x1,F(0),x2,hi]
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
    J = z+F(5,6)+G-a
    K = 2*z+F(5,6)+G
    w = G-F(1,3)+(u-p)/3
    E = G-F(1,3)+p-(x+y)/3
    v = F(5,6)+x/3-2*sm+F(1,5)
    c = {"z":z,"L+p-D":L+p-D,"L+12z":L+12*z,
         "J1":J-2*(1+x)/3+u,"J2":J-F(5,6)-x/3,
         "K1":K-2*(1+x)/3+u,"K2":K-F(5,6)-x/3}
    if x<=x1 or x>=x2:
        c["w"]=w
    if x1<=x<=x2:
        c.update({"w+z":w+z,"E-4a":E-4*a,"E-2/5":E-F(2,5),
                  "E+z":E+z,"E+v":E+v,"E2":G+F(5,6)+x-(1+x)+v,
                  "E3":G+F(5,6)+x-(1+x)/3-F(5,6)-x/3+v,
                  "E4":G+F(5,6)+x-2*(1+x)/3-F(5,6)-x/3})
    return c

def maxima():
    data={}
    for x in knots:
        for key,value in costs(x).items():
            data[key]=max(data.get(key,(value,x)),(value,x))
    return data

if __name__=="__main__":
    assert -2+F(1,50)+F(3,4)+F(5,6)+G == -F(23,5100)
    assert -2+F(1,25)+F(10,9)-F(1,2)+F(5,6)+G < 0
    assert 1+3*G < 2+F(2,9)-F(1,50)
    assert F(11,6)+G < F(9,4)
    for key,(value,x) in maxima().items():
        print(f"{key:10} {str(value):12} {str(x):10}")
        assert value<0 or (key=="J1" and x==value==0)
    assert F(11,6)+G == F(227,102)
    assert F(3,2)*(F(227,102)+F(1,2)) == F(139,34)
    assert F(139,34)/ (1+F(139,34)) == F(139,173)
