"""Cotas racionales para las comparaciones de las secciones 8 y 10."""
from fractions import Fraction as F

def logarithm(u):
    x = (u-1)/(u+1)
    assert 0 < x < 1
    a = 2*sum(x**(2*j+1)/(2*j+1) for j in range(15))
    return a, a + 2*x**31/(31*(1-x*x))

def bound(q, theta, radius, c):
    log_q = logarithm(q)[0]
    slope = logarithm(radius)[1] / log_q
    return (q-1+theta)/log_q+c*slope, slope

for q, theta in [(F(160,100),F(41,100)), (F(154,100),F(55,100))]:
    assert q/theta*((q+4)/(q+4+theta))**260 < F(1,10**7)

for q, theta, radius, c, upper, lower, slope in [
    (F('1.676'), F('.607'), F('1.2918381'), F('.96171'), F('2.961332'), F('2.961336'), F(1,2)),
    (F('1.6'), F('.41'), F('1.4407524'), F('.749'), F('2.730850'), F('2.730895'), F(1))]:
    val, derivative = bound(q,theta,radius,c)
    assert val < upper < lower and (lower-1)**2 < 4*c
    assert derivative < slope
assert bound(F(5,3), F(5,8), F('1.2589426'), 1)[0] < F('2.9794')
assert bound(F('1.54'), F('.55'), F('1.1600737'), 1)[0] < F('2.86831')
print("Se verificaron todas las comparaciones racionales.")
