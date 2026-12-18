# Dos diagonales logarítmicas y evaluación individual

**14 de diciembre de 2026. Objetivo A.** Usamos `individual_forma.py` con el motor de intervalos de [280]. Las conclusiones conciernen sólo al costo individual calibrado de [264]. Para $g$ queda el problema de los otros grupos de [265, (5)].

## 1. Los dos primeros órdenes de cada logaritmo

Sean $x=\ell^{-1/2}$, $s=x/(1+x)$, $d=3-s$, $y=s^2(9-s)/d^3$, $c=\sqrt3/(2\pi)$, y $I=\kappa_D p(\ell)$ de [264]. Se usan $\kappa,A$ de [143, §1]. En la expansión convergente de [266, §4] escribimos $\mathcal L=\log\ell$. El coeficiente completo de la potencia $\mathcal L^k$, con $k\ge1$ entero fijo, satisface
$$
 \boxed{\displaystyle
 [\mathcal L^k]I=\kappa^{k+1}(c/9)^k x^{3k+2}
    \left[1+\left((k+1)\kappa A-\tfrac83 k-2\right)x+O_k(x^2)\right].}
                                                                    \tag{1}
$$
Los primeros coeficientes son estrictamente positivos y los segundos estrictamente negativos. En particular el logaritmo simple tiene coeficiente $L_*=\kappa^2 c/9$ al orden $5/2$ y $L_*(2\kappa A-14/3)$ al orden tres. El primer logaritmo cuadrado es $\kappa^3 c^2/81$ al orden cuatro.

En efecto, $I=s^2/(z_+(1+x)-Y(s)/2)$, con $Y$ de [266]. El coeficiente del logaritmo en $F(1-y)$ es $-c+O(y)$ para $\log y$ por la recurrencia de esa nota y en $H(1-y)$ es $O(y)$ por $H(t)=(9/2)(1-t)F'(t)$. Entonces, por [266, (1)],
$$
          [\log s]Y'''(s)=\frac4{(1-s)(3-s)}(-2c+O(s^2))
                      =-\frac{8c}{3}\left(1+\frac43s+O(s^2)\right).
$$
Tres integraciones dan
$$
       [\log s](Y(s)/2)=-\frac{2c}{9}s^3(1+s/3+O(s^2)).
$$
Se tiene $\log s=-\mathcal L/2-\log(1+x)$ y en consecuencia el denominador de $I$ es de la forma $P(s)-\mathcal L Q(s)$ con $P,Q$ analíticas en cero,
$$
            P(s)=\kappa^{-1}-As+O(s^2),\qquad
            Q(s)=\frac c9 s^3(1+s/3+O(s^2)).
$$
El primer desarrollo usa [266, §3] y $x=s+O(s^2)$. Por convergencia absoluta cerca de cero el coeficiente buscado es $s^2 Q(s)^k/P(s)^{k+1}$. Al sustituir $s=x/(1+x)$ el monomio principal aporta la corrección relativa $-(3k+2)x$. Esto prueba (1). Además $A=s_*+1/6+3/(2\sqrt5)<s_*+(1+\sqrt5)/2=\kappa^{-1}$, lo que prueba el signo.

## 2. Evaluación cerca de la singularidad

La identidad (R1) de la [revisión de 266, §5](revision_266.md), con [segundo dictamen](revision_266_variante.md), da
$$
 \frac{Y(s)}2=\frac{s^2-3s+5}3-(1-s)
   \left[\left(1-\frac{4s^2}{3d^2}\right)H(1-y)
                      +\frac{s^2(9-s)}{3d^2}F(1-y)\right].        \tag{2}
$$
En los ejemplos usamos [03, (7)] hasta $\mu=2$. Para comprobar ese alcance, por [266, §1], $h_m(N_q)\le(m+1)(m+2)$ da $\mu G_\mu=Y(s)/2\le\frac12\sum_m B_m/(m+1)=1$. Para $m=0$ el sumando de la cota es $1/2$ y el real es $1/(2(1+\theta))$ con $\theta=(1-s)/2\ge1/4$, así que $\mu G_\mu\le9/10$. La masa de retorno de [03, (3)] queda bajo uno y la telescopía de [03, §2] es válida, con $z_+(\mu)\ge2$.

Para toda $\ell\ge1$ finita se tiene $0<s\le1/2$, $0<y\le17/125<1/4$ por monotonía. Usando $C_n$ de [266], $r_n=C_{n+1}/C_n$ y $D_n=b_n/(c C_n)$ para los coeficientes regulares de esa nota,
$$
 \begin{aligned}
 D_0&=3\log3,\qquad D_{n+1}=D_n+\frac2{n+1}-
                                \frac{2n+1}{(n+1)^2 r_n},\\
 E_n&=D_n-\log y,\\
 F(1-y)&=c\sum_{n\ge0} C_n E_n y^n,\qquad
 H(1-y)=\frac{9c}2 \sum_{n\ge0} C_n(1-n E_n)y^n .
 \end{aligned}
$$
La última fórmula incluye la derivada de $\log y$. El programa usa esta expansión convergente y encierra a la vez las dos series.

Para $K=6+|\log y|$ se tiene $|E_n|\le K(n+1)$. En efecto $D_{n+1}-D_n=(-1+4/(9(n+1)))/((n+1/3)(n+2/3))$ tiene módulo menor que 5, y $3\log 3<4$. Como $C_n\le1$ y $c<1$, el resto desde $n=N$ inclusive, en cada serie, se acota en módulo por
$$
                        5(K+1)(N+1)^2 y^N/(1-4y).                  \tag{3}
$$
Basta sumar por cocientes usando $(n+2)^2/(n+1)^2\le4$. Se usan en (3) los extremos superiores de $K,y$. La potencia empleada en ese mayorante es racional exacta, independiente de los redondeos intermedios en los sumandos. El cálculo se corta cuando la cota está bajo la resolución diádica de trabajo. El error de la evaluación final, incluidas todas las operaciones con cancelación, se lee en el intervalo de salida.

Para $\pi$ usamos $16\arctan(1/5)-4\arctan(1/239)$ con el error alternado del primer término omitido. En efecto $4\arctan(1/5)\in(0,4/5)$ tiene tangente $120/119$ y al restar $\arctan(1/239)$ la tangente es uno en el primer cuadrante. Las constantes se forman con [114, §1], [143, §1], [266, (3)–(4)] y (1).

## 3. Ejemplos y control alternativo

Desde el directorio del eje,

```text
python3 -B avances/individual_forma.py 1 4 --control
python3 -B avances/individual_forma.py 100 1000000 1000000000000000000000000
```

El control calcula también $F,H$ por las sumas en $t=1-y$ con términos positivos. Desde el primer omitido, el cociente entre términos es a lo sumo $t$, de modo que basta su extremo superior dividido por $1-\sup t$. Se verificó el cruce de intervalos de ambas funciones con 64 y 45 términos de la serie en $y$ respectivamente frente a 270 y 757 de la positiva, con las precisiones de trabajo distintas del programa. El control positivo se limita a casos chicos y no se usa en la certificación por (3).

En el orden tres se obtiene el intervalo $[-0.0215420906314915,-0.0215420906314914]$ para el coeficiente del logaritmo. En el orden cuatro se obtiene $[0.0000890921929113,0.0000890921929114]$ para el del logaritmo cuadrado. En la salida se calcula también
$$
  R(\ell)=\ell^{5/2}\big(I-\kappa/\ell+b_P/\ell^{3/2}
                      -c_{\rm ind}/\ell^2\big)-L_*\log\ell-d_*.
$$

| $\ell$ | Términos en $y$ | Intervalo de $R(\ell)$ |
|---|---|---|
| $10^2$ | 26 | $[0.0727558494905872,0.0727558494905873]$ |
| $10^6$ | 13 | $[0.0005966918766985,0.0005966918766986]$ |
| $10^{24}$ | 8 | $[-0.0000000000002959,-0.0000000000002958]$ |

Por (1) y la convergencia de [266], $R(\ell)\sqrt\ell/\log\ell\to L_*(2\kappa A-14/3)<0$. En efecto, después de quitar los órdenes menores o iguales a $5/2$ y el primer logaritmo de orden tres, queda en $I$ un resto $O(x^6)$ por el desarrollo en $x,x^3\log x$. El signo final para el residual individual es así un resultado analítico. El signo del residual total de la forma exige el control de pares y grupos mayores. $\square$
