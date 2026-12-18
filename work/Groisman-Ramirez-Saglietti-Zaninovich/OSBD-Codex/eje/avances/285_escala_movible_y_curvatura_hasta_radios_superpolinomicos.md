# Escala de la semilla y curvatura hasta radios superpolinómicos

**14 de diciembre de 2026. Objetivo B.** Obtenemos el valor de la curvatura media en un intervalo de radios que cubre todas las potencias fijas y más. Para pasos aún menores se conservan el cociente entre escalas vecinas y el límite cuadrático relativo. Utilizamos [282]–[284] a precios $p$ en compactos del semieje negativo con las correspondientes ampliaciones.

## 1. Comparación absoluta en un rango creciente

Para $M$ grande existen $b,d>0$ tales que si $0<h\le1/M$,
$$
 \left|\log\frac{D_h(p)}{2/|p|^3}\right|
    \le C\left(e^{-b\sqrt{\log M}}+
             (1+\log(1/h))e^{-d\log M/\log\log M}\right).            \tag{1}
$$
Por tanto, con $\zeta>0$ suficientemente pequeño y
$$
              R(M)=\exp\big(\zeta\log M/\log\log M\big),
$$
se tiene
$$
       \boxed{\displaystyle
       D_h(p)\sim 2/|p|^3
       \qquad(M\to\infty,\ h\downarrow0,\ \log(1/h)\le R(M)).}       \tag{2}
$$
En particular $R(M)/\log M\to\infty$. La estimación (2) se refiere a una diferencia de valores de $V_M$ y por [284, (2)] también a las secantes de $C_M$ en esa separación. No se ha efectuado el límite en $h$ a $M$ fijo.

En efecto $C_M(p)=p^{-2}+O(M^{-3})$ por [208, (4)–(5)] uniformemente, como en [271, §1]. Por integración en la diferencia simétrica,
$$
         D_h(p)=2/|p|^3+O(h^2+M^{-3}/h)
$$
para $h$ pequeño. Esto basta si $h\ge1/M$. Partiendo de $1/M$ comparamos diádicamente mediante [284, (1)], terminando con un paso entre la mitad y la unidad del radio actual. La cantidad de comparaciones es $O(1+\log(1/h))$ y
$$
    \sum_{j\ge0}\exp(-d\sqrt{\log M+j\log 2})
                                      \le C e^{-b\sqrt{\log M}}
$$
para $0<b<d$ por comparación con una integral. Se obtiene (1), y se toma $\zeta<d$.

## 2. Variación casi lineal y escalas temporales

En todo el régimen, para $\eta>0$ fijo, con $M$ grande y $h_0$ suficientemente pequeño según $\eta$,
$$
  c_\eta(H/h)^{1-\eta}\le w_H(p)/w_h(p)
                \le C_\eta(H/h)^{1+\eta},\qquad 0<h\le H\le h_0 .    \tag{3}
$$
Además para cualquier sucesión $M\to\infty$, $h\downarrow0$, localmente uniforme en $u\in\mathbb R$, $a>0$,
$$
              \frac{w_{a h}(p+uh)}{w_h(p)}\longrightarrow a .       \tag{4}
$$
En efecto, (4) es [284, (2)] evaluada en $u\pm a$ y en $\pm1$, con resta. Aplicamos (4) a $a=2,u=0$ eligiendo umbrales para que el cociente esté entre $2^{1-\eta}$ y $2^{1+\eta}$. Iteramos y usamos monotonía. Se puede fijar de una vez el $h_0$ de [283] y ampliar constantes en el intervalo restante, por la comparación de [283, (2)].

Definimos una escala para cada $p$, con $B_0=1/h_0$ fijo suficientemente grande,
$$
            t_p(B)=\frac{4B^2}{w_{1/B}(p)},\qquad B\ge B_0,\qquad
            B_p(t)=t_p^{-1}(t),\qquad R_p(t)=B_p(t)^2 ,
$$
tomando $B_p(t)=B_0$ antes de $t_p(B_0)$. La inversión es válida por continuidad y monotonía estricta de $t_p$, y $t_p(B_0)$ está acotado por [271]. Entonces para cada $0<\eta<1$, $M$ suficientemente grande según $\eta$ y $1\le s\le t$,
$$
 c_\eta(t/s)^{1/(3+\eta)}\le B_p(t)/B_p(s)
                         \le C_\eta(t/s)^{1/(3-\eta)}.              \tag{5}
$$
En efecto esto es (3) y el cociente de las duraciones, con el principio del intervalo absorbido en las constantes. En particular $B=B_p(t)=t^{1/3+o(1)}$ al divergir $M,t$ a cualquier ritmo. El factor 4 en la definición fija la normalización espacial que usaremos. Para todo $d_0>0$ y $u$ acotado,
$$
              B_{p+u/B}(d_0 t)/B\longrightarrow d_0^{1/3}          \tag{6}
$$
uniformemente en compactos de $d_0>0$ y en $u$ acotado. Para verlo, $t_{p+u/B}(aB)/t\to a^3$ por (4) para todo $a>0$ fijo, uniformemente en esos precios. Se encierra la inversa por monotonía en una malla finita de $a$.

Por [284, (2)], con $t\to\infty,M\to\infty$, y $B=B_p(t)$,
$$
 \begin{aligned}
         \frac{B^3}t &=\frac{D_{1/B}(p)}2(1+o(1)),\\
  \frac{t}{2 B^2}\big(C_M(p+u/B)-C_M(p)\big)&=u+o(1),\\
  \frac{t}B\big(V_M(p+u/B)-V_M(p)-u C_M(p)/B\big)&=u^2+o(1).
 \end{aligned}                                                     \tag{7}
$$
Todas las afirmaciones con $u$ valen en compactos. En particular para $p=p_M=r(M^{-2})/M\to-1$ tenemos $C_M(p_M)=1$ y
$$
         B_{p_M}(t)\sim t^{1/3}\qquad\text{si }\log t\le R(M).      \tag{8}
$$
Basta (5), que garantiza $\log B\le R(M)$, y (2). El supuesto en (8) permite $t$ mayor que cualquier potencia fija de $M$. Por ejemplo admite $\log t=(\log M)^A$ para cada $A>1$ fijo. Todavía no abarca $\log t$ del orden de $M^2$.

## 3. Un criterio para las escalas que faltan

Precisamos la fuerza suficiente del control de perfil para retirar la última condición de (2). Sea $\beta$ de [283] en el compacto ampliado, o la cota superior de (3), por ejemplo $\beta=3/2$. Por la prueba de [284] se admite este último exponente junto con una cota inferior de potencia en (3). Suponemos que para algún $A>2(\beta+8)$ y $M$ grande se tiene para todo entero $N$ con $\log N\ge R(M)$ y para cada $p$ del compacto una amplitud $\gamma=\gamma_{M,p,N}$ acotada y separada de cero tal que
$$
 \sup_{|z-p|\le N^{-1/4}}
 W_1\left(\mathcal L\left(S_z(N\,\cdot,0)/\sqrt N\right),
                                      \mathcal L(\gamma\mathcal B)\right)
                            \le C(\log N)^{-A}                       \tag{9}
$$
sobre $[-1,1]$. Aquí $S_z$ tiene ya la división por $M$ de [282] y $\mathcal B$ es estándar bilateral. La amplitud puede cambiar de una caja a otra. La afirmación (9) queda como hipótesis.

Entonces (2) y (8) valen **sin la condición sobre los logaritmos**. Más aún, $V_M$ es de clase $C^2$ en el interior del compacto y
$$
        V_M''(p)=2/|p|^3+o(1)
$$
localmente uniformemente. Para comprobarlo, tomamos $l=\log(1/h)\ge R(M)$, $2<q<A/(\beta+8)$ y $\rho=l^{-q}$ en [284, §2]. Allí $n=\lfloor\rho^2/h^2\rfloor$ y $L=\lceil\rho^{-1/4}\rceil$, de modo que $\log(nL)\sim2l$, $H=n^{-1/2}\le(nL)^{-1/4}$. Todas las restricciones de [284, §5] están satisfechas, pues $n^{-1}$ y $h^{1/4}$ tienen decrecimiento exponencial en $l$. La hipótesis (9) con $N=nL$ da [284, (4)] incluso con un intervalo de precios más amplio del necesario. La suma de los costos de las comparaciones consecutivas en el logaritmo de $D_h$ está acotada desde el radio $\exp(-R(M))$ por
$$
                  C\sum_{j\ge0}(R(M)+j\log 2)^{-q/2}
                              \le C' R(M)^{1-q/2}\to0 .
$$
Esto prueba la extensión de (2) y por (7) la de (8). A $M$ fijo suficientemente grande da convergencia uniforme de las diferencias simétricas, incluyendo pasos intermedios por el mismo criterio. Su límite es continuo y representa la derivada segunda de $V_M$ en distribuciones, trasladando las diferencias al test suave de soporte compacto. Integrando dos veces se obtiene la afirmación clásica.

Para $c=M^{-2}$ y $p=p_M$, dado (9) en una ampliación de $-1$, se sigue
$$
         v''(r(c))\sim 2/M^3,\qquad G''(c)\sim -M^3/2 .
$$
Usamos $V_M''=M^3 v''(Mp)$ y la inversión de [208, (3)]. Si existe además la varianza por sitio $\chi$ de [279], las escalas de la línea interior satisfacen
$$
        \sigma(c)=\big(v''(r(c))\chi(r(c))^2/2\big)^{1/3}\sim M^{1/3},
        \qquad \tau(c)=2\sigma(c)^2/\chi(r(c))\sim 2M^{-4/3}.
$$
Se usa solamente la definición de los factores en `../avances/auditoria_kpz/prueba/74_osbd.md`, líneas 5–10, 408431ab65a73087, consultada el 14 de diciembre, y la corrección de varianza de [279]. El informe `lecturas/osbd.md`, 78ce06ab8ee387bf, verifica las implicaciones de II.31 con sus entradas a densidad fija. No se invoca aquí esa identificación. Estas deducciones puntuales son condicionales. Las estimaciones (1)–(8) no usan (9) ni la existencia de $\chi$. $\square$
