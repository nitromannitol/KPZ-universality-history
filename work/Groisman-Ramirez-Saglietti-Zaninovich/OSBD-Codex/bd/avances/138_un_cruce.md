# 138 · Duplicación con una sola entrada aleatoria

15 de diciembre de 2026, versión 1. BD bilateral clásico en la recta, ley ordinaria de los relojes Poisson unitarios conservados en los retornos. Uniforme en compactos interiores de precio y con fechas y extremos deterministas. La fuente es prueba_kpz/fuentes/cruce.md v1, §§1–3, expresiones C1–C9. Usamos 001 v2 §§1–3, 002 v2 §§1–4, 007 v2 §§1–3, 085 v1 §6 con 086 v1, 087 v1 §4 y 135 v1 §§1–5. Damos una prueba de (619) de 088 que admite derivadas laterales y prescinde de la estimación espacial inferior a los precios que se mueven. No necesitamos 137 para los órdenes fijos.

## 1. Afirmación e insumos

Sea $\mu=v''$ en sentido de medidas. No hay intervalos afines de $v$ en los precios interiores porque el apoyo está en $(-1,1)$ y allí la derivada de $g$ determina el precio. Vamos a demostrar, para un entero fijo $M\ge2$ y todo $h>0$ suficientemente pequeño,
$$
           \mu([q-3Mh,q))>M^{-4}\mu([q,q+h)).
 \tag{1003}
$$
Esto excluye átomos por paso al límite. Se podrá usar también en una ruta que ya los excluyó.

Escribimos $W_T(r;y)=h_y^r(T)+ry$ desde la recta. Por (559), a todo orden $p$ fijo se aplica (978) con $A=C_p$. De (979) afinado y (982), para paso $d$ y velocidad auxiliar $|\chi|\le1$,
$$
 \begin{aligned}
  D&=\max_\pm\{v(r\pm d)-v(r)\mp d\chi\},\\
  \|W_T(r;y)-Tv(r)\|_p&\le C_p(1/d+\sqrt{TD/d}),\\
  \left\|\max_{i\ \mathrm{ganador}}|i-y+\chi T|\right\|_p
                      &\le C_p(d^{-2}+TD/d).
 \end{aligned}
 \tag{1004}
$$
En el equilibrio $e$ de precio $q$ anclado en $e_0(0)=0$ las diferencias espaciales compensadas tienen primera norma $\ge c\sqrt n$ en distancia $n$ grande por (606), y segunda norma $\le C\sqrt n$ por (559). Se lo toma independiente de las marcas de la losa futura.

Escribamos
$$
       \chi=v'_-(q),\qquad u=\mu([q,q+h))=v'_-(q+h)-\chi,\qquad Q=1/h .
$$
Supongamos que falla (1003) para $M$ grande, que se fijará al final. Tomemos
$$
       T=M^2Q^2/u,\quad n=\lfloor Q^2/M\rfloor,\quad
       y_0=\lfloor T\chi\rceil,\quad y_1=y_0+n ,
$$
con $\lfloor\cdot\rceil$ un entero más próximo. Reducimos $h$ según $M$ para tener los precios en el compacto ampliado, $Q\ge M$, $n$ en el rango de (606) y $n\ge Q^2/(2M)$. Las constantes $C$ son independientes de $q,h,M$.

## 2. Una entrada al precio central

Tomemos $r=q-2Mh$. Apliquemos (1004) a precio central $r$, velocidad $\chi$ y paso $Mh$. Integrando la derivada a la izquierda de $q$, por la supuesta cota sobre la masa,
$$
       D\le Mh\,u/M^4,\qquad
       0\le v(r)-v(q)-(r-q)\chi\le 2Mh\,u/M^4 .
$$
Así $B\le C Q/M$ en (979) de 135. Para el menor origen ganador $I$ de $W_T(r;y_0)$ resulta $\mathbb E|I|\le C Q^2/M^2$ por (1004).

Sea $e(T)$ la evolución del equilibrio en la misma losa. Usamos $H_T=H_{0,T}$ y
$$
 \begin{aligned}
      E_0&=e_I(0)+H_T(I,y_0)+q y_0-Tv(q),\\
      E_1&=e_{y_1}(T)-e_n(0)+q y_0-Tv(q).
 \end{aligned}
$$
La primera es una oferta, la segunda una lectura óptima. Afirmamos
$$
   \mathbb E|E_0|+\mathbb E|E_1|+
               \mathbb E(W_T(q;y_1)-Tv(q))^+\le C Q/M .
 \tag{1005}
$$
En efecto
$$
 \begin{aligned}
   E_0={}&e_I(0)+q I+W_T(r;y_0)-Tv(r)\\
         &+T[v(r)-v(q)-(r-q)\chi]+(q-r)(y_0-\chi T-I).
 \end{aligned}
$$
El incremento inicial cuesta $C\mathbb E\sqrt{|I|}$ por (559) e independencia. Los demás términos cuestan cada uno $C Q/M$ por las cotas anteriores. Por traslación $E_1$ domina una oferta de ley $E_0$ y tiene media cero por el flujo de 007 §1. Queda controlada su primera norma por el doble de la de $E_0$. Por último, la media de $E_1$ dada la losa domina $W_T(q;y_1)-Tv(q)$ probando el ganador de la recta y usando la media de los gradientes de la entrada. Esto prueba (1005).

## 3. Una recta a la derecha

Para $0\le z\le3$ sea
$$
                J(z)=\frac{v(q+zh)-v(q)-zh\chi}{hu}.
$$
Esta función es convexa, no decreciente y $J(2)\ge1$ porque en $[q+h,q+2h]$ la derivada a izquierda aumentó al menos $u$. Elijamos un máximo $s$ de $(3-z)J(z)$ en $[2,3]$. Con $R_0=J(s)$,
$$
           3-s\ge1/R_0,\qquad R_0\ge1,\qquad
                  J(s+1/(2R_0))\le2R_0 .
$$
Para la última cota el primer factor del producto ha disminuido como mucho a la mitad. Apliquemos ahora (1004) con precio $p=q+sh$, velocidad $\chi$ sin cambiar y paso $h/(2R_0)$. Así $D\le2huR_0$ y
$$
                  \mathbb E|W_T(p;y_1)-Tv(p)|\le C M Q R_0 .
$$

Si algún ganador de esta recta parte de $x\ge-Q^2$, su oferta da
$$
           W_T(p;y_1)\le W_T(q;y_1)+(p-q)(y_1+Q^2).
$$
Pero en los centros,
$$
 \begin{aligned}
      T[v(p)-v(q)]-(p-q)(y_1+Q^2)
       &=M^2 Q R_0-(p-q)(y_1-\chi T+Q^2)\\
       &\ge M^2 Q R_0-7Q .
 \end{aligned}
$$
Por Markov y (1005) la probabilidad de ese ganador es $\le C/M$. Además $\mathbb P\{I<-Q^2\}\le C/M^2$.

## 4. Un signo forzado por el cruce

Pongamos
$$
               Y=W_T(p;y_0)-W_T(p;y_1),\qquad
               Z=e_0(0)-e_n(0)-qn .
$$
Son centradas e independientes, la primera función de la losa y la segunda de la entrada. Por Jensen y (606),
$$
                        \mathbb E(Z-Y)^+\ge\mathbb E Z^+\ge d\sqrt n.
$$
Fuera de los dos fallos anteriores una ganadora a $p$ hacia $y_1$ empieza a la izquierda de $I$. Se encuentra con una óptima de $I$ a $y_0$. Por intercambio de sufijos, manteniendo en cada salida su entrada correspondiente,
$$
        W_T(p;y_0)-p y_0+e_{y_1}(T)
                \ge W_T(p;y_1)-p y_1+e_I(0)+H_T(I,y_0).
$$
Esto es $Z-Y\le(p-q)n+E_1-E_0$. En el fallo basta Cauchy con las segundas normas de (559), sin condicionar. Resulta
$$
              d\sqrt n\le3hn+C Q/M+C\sqrt{n/M}\le C'\sqrt{n/M}.
$$
Imposible al fijar primero $M$ grande y después $h$ pequeño. Queda (1003).

## 5. Consecuencias

Cuando $h\downarrow0$ la masa del lado izquierdo de (1003) tiende a cero y la del derecho conservaría cualquier átomo en $q$. Para comparar los dos lados de longitud igual dividimos $[q,q+h]$ en $3M$ partes iguales. En cada extremo inicial (1003) acota la masa de la parte por $M^4$ veces la suma de la de $[q-h,q]$ y las de las anteriores. Al iterar y reflejar resulta
$$
              \mu([q-h,q])\asymp\mu([q,q+h]).
 \tag{1006}
$$
Se obtienen (619)–(621) como en 088 §6, pues cada mitad de un intervalo pequeño recibe al menos una fracción fija de su masa, lo que permite iterar las mitades e integrar. En particular hay $\alpha>0$ con $U(q,h)=\mu([q-h,q+h])\le Ch^\alpha$. Con $c=v'(q)$ usamos (1004) en $q$ a paso $h=T^{-1/(2+\alpha)}$ y $D\le Ch^{1+\alpha}$. Queda
$$
              \|W_T(q;y)-Tv(q)\|_p\le C_p T^{1/(2+\alpha)}
 \tag{1007}
$$
para toda norma fija y $T\ge1$, usando el cono en el intervalo acotado restante. En particular la mejora de potencia para la varianza en la vertical se obtiene junto con la duplicación.

Incluso se puede omitir el equilibrio en esta comparación. Para una edad $S$ suficientemente grande según $n$, la recta a precio $q$ satisface el piso de signos por (605) y centrado, y se puede pedir $m_q(S+T)-m_q(S)\le Tv(q)+1$ tomando $S$ arbitrariamente grande, pues lo contrario violaría el límite de $m_q(s)/s$ al iterar por pasos $T$. Reanclando en cero se conserva la prueba de (1005) con el coste adicional de dos unidades, absorbible por $Q\ge M$. La edad se elige antes de tomar la muestra, independiente de la losa. El argumento exige sólo el piso de primera norma a $q$ y la cota superior espacial a los otros precios.
