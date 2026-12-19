# Momentos con control del orden

Con la ley ordinaria de equilibrio, $S_l=h_0-h_l$ a tiempo fijo, $Y_t=J_0(t)-jt$, $j=v(r)$, probaremos, para todo $q\ge2$ y con $C$ localmente uniforme en $r$ e independiente de $q$,
$$
 \begin{aligned}
   \|Y_t\|_q&\le C q^4\sqrt{2+t}\log^{3/2}(2+t+q),\\
   \left\|\max_{0\le l\le n}|S_l-rl|\right\|_q
      &\le C q^4\sqrt n\log^{3/2}(2+n+q),\qquad n\ge1.
 \end{aligned}
 \tag{Orden}
$$
En esta parte aún no se usa una cota de curvatura. Damos una comparación que sólo requiere las actividades de la fila cero.

## Un promedio en el pasado

Para $p\ge2$ par, $t>0$, sean
$$
  n_*=2+t+p,\quad D=\lceil n_*^{1000(p+1)}\rceil,\quad T=D^{100},
  \quad b=\lceil C_*p\log T\rceil\le C p^2\log n_* .
$$
Para $-D\le z<0$, $f(s)=f_0(s)$, probaremos
$$
 |\mathbb E[(f(t)-f(z))Y_t^{p-1}]|
       \le C+C p b^3\,\mathbb E(|Y_t|+4b)^{p-2}.
 \tag{Pasado}
$$
Como en (Dos-actividades) tomamos $F=h_0(t)$, $G=h_0(0)$, ahora $R=h_0(z)$ y $\Phi=Y_t^{p-1}$. Se mueven los potenciales de $F,R$ desde $-T$ hasta sus respectivos tiempos terminales.

En $-T$ la media de $\sum_i |A_i^F-A_i^R|$ es $\le C(D+t)(1+T-D)^{-1/4}$ por (Respuesta) trasladada. El costo al integrar la diferencia de potenciales entre los dos extremos, restringiendo a amplitudes iniciales de los conos $\le b$ e $|Y_t|\le C(1+t)b^2$, es por tanto
$$
              [C(1+t)b^2]^{p-1} C D(1+T-D)^{-1/4}\le C' .
$$
En efecto $b\le Cn_*^3$, $T=D^{100}$. En el fallo usamos como en (Dos-actividades) la suma $L_*$ de las masas de los tres destinos. La probabilidad de fallo es $\le CT^{-50p}$ si $C_*$ es suficientemente grande. Se truncan las filas a $[-4T,0]$ por el cono, sus amplitudes en el corte y las de la fila cero en sus marcas en $[0,t]$ por (Gradiente) e (Inserción), y el conteo de éstas a $C(1+t)b$ por Chernoff. Por (Masa-cruda), (Cruda) y Hölder la norma segunda de $L_*(|Y_t|+2L_*)^{p-1}$ es $\le(Cp^2 T)^p$, suficiente para el fallo.


En los extremos terminales cobramos $f(t)$, $f(z)$, respectivamente, contra $Y_t^{p-1}$. Al hacerlo, y al cruzar cero con el potencial de $F$, el costo por borde en valor absoluto es
$$
                  \le C p\,\mathbb E[f^2(|Y_t|+2f)^{p-2}]
$$
con $f$ a la época del borde. En efecto sólo contribuye la inserción en la fila cero, el intervalo de cobro tiene longitud $\le f$ y las variaciones de las dos coordenadas del test son $\le f$ cada una. En particular en $z$ se contempla la variación de **ambas** por la inserción en $R$. Al cruzar $z$ el potencial de $F$ no tiene variación de borde porque su test no usa $R$.

Para el potencial de $F$ en $(0,t)$ no queda otra coordenada activa del test. Todas las áreas a pagar con (Peso-áreas) se cobran por tanto antes de cero y antes de ambos destinos del par respectivo. (Niveles-peso) con $m_i,K_i\le b$ da el segundo término de (Pasado). El costo truncado de los bordes, imponiendo $f\le b$, también cabe en él.

Finalmente la norma segunda de $m_i^2(|Y_t|+2m_i)^{p-2}$, y la análoga con $f$, son $\le[C p^2(1+t)]^p$ por (Cruda) y (Gradiente). La integral descartada con $i\in[-4T,0]$ y los errores de borde se acotan juntos por
$$
          C p T^2[Cp^2(1+t)]^p e^{-d b}
$$
por las colas exponenciales y Cauchy–Schwarz. Fuera de esas filas $X_a>0$ exige acceso en duración $\le T+t$ y se puede sustituir $e^{-d b}$ por $e^{-d T}$ al sumar. Todas las cotas de error son $\le C$ simultáneamente, incluso con un factor $p^2$ extra, pues $p\le n_*$ y en los casos con $e^{-d b}$ se puede elegir $C_*$ grande fijo. Así queda probado (Pasado).

## Inducción en el orden

Por (Var-tiempo) y la isometría de la suma compensada de las amplitudes en $[-D,0]$, de varianza $D\mathbb E f(0)^2$,
$$
 \left\|\frac1D\int_{-D}^0(f(z)-j)\,dz\right\|_2
                  \le C D^{-1/2}\log^{3/2}(2+D).
$$
Al promediar (Pasado) podemos reemplazar esa actividad media por $j$ con costo adicional a lo sumo $C D^{-1/2}\log^{3/2}(2+D)[Cp^2(1+t)]^{p-1}\le C$ por (Cruda).


Sea $m_p(t)=\mathbb E Y_t^p$. Por compensación la derivada es $p\mathbb E[(f(t)-j)Y_t^{p-1}]$ más el resto de Taylor al saltar, acotado en módulo por $C p^2\mathbb E[f(t)^2(|Y_t|+f(t))^{p-2}]$. Vale en forma integrada por los mismos momentos crudos. Truncamos ese resto como en los bordes y aplicamos
$$
            (x+4b)^{p-2}\le \mathrm e\, x^{p-2}+(8pb)^{p-2}
                  \qquad(x\ge0),
$$
que resulta de separar en $x\ge4pb$ y su complemento, con $x^0=1$. Obtenemos
$$
             m_p'(t)\le C p^2 b^3[m_{p-2}(t)+(8pb)^{p-2}].
$$
Para $C_0$ grande, $R=C_0p^4\log^{3/2} n_*$ domina a $8pb$ y a $(2 C p^2 b^3)^{1/2}$. Estas cotas sirven asimismo para $s\le t$ y órdenes pares menores. Por inducción desde $m_0=1$ usamos $m_{p-2}(s)\le R^{p-2}(2+t)^{(p-2)/2}$ e integramos para obtener $m_p(t)\le R^p(2+t)^{p/2}$. Redondeando el orden hacia el siguiente par obtenemos la primera desigualdad de (Orden).

## Los dos signos en espacio

Usaremos dos observaciones. Si
$\mathbb P\{X>x\}\le C(2+n)^A\exp[-d\min(x^2/n,x)]$
para $x\ge0$, entonces
$$
 \|X^+\|_q\le C_A\left(\sqrt{n(q+\log(2+n))}+q+\log(2+n)\right).
$$
Se compara con $C_A(\sqrt{n(E+\log(2+n))}+E+\log(2+n))$ para $E$ exponencial de media uno y se integra. Además, si los incrementos a tiempos enteros de un proceso satisfacen la primera cota de (Orden) en función de la longitud, el máximo del módulo de su variación desde cero hasta $n$ satisface la segunda. En efecto para $q\ge4$, redondeamos $n$ a $2^s$ hacia arriba. Al nivel $k=0,\ldots,s$ el máximo sobre $2^k$ incrementos de longitud $2^{s-k}$ tiene norma $q$ acotada por
$$
           C q^4\sqrt n\log^{3/2}(2+n+q)\, 2^{-k(1/2-1/q)} .
$$
Se usa la expansión binaria de cada longitud y se suman esas normas. Para $2\le q<4$ basta el caso $4$.

Para $S_n-rn$ usamos la comparación con la semilla que dio (Primera-espacial), ahora con los momentos temporales ya obtenidos y (Puntual) con $H^+$. Para el signo opuesto, por (Origen) con $\delta$ pequeña fija y $D_0$ entero fijo tal que $D_0(c-2\delta)>1$ uniformemente, todo óptimo del equilibrio a $(n,0)$ parte en $-D_0 n$ de una fila negativa, salvo probabilidad $\le C e^{-d n^{1/4}}$. En ambos fallos, de acceso y de origen, pagamos por (Gradiente) y Hölder a lo sumo
$$
            C q n\exp(-d n^{1/4}/q)\le C' q^3\sqrt n
$$
en norma $q$, usando la acotación de $x^2 e^{-dx}$.

En el éxito, un óptimo de esa clase pasa de la fila cero a la uno en una marca a tiempo $-u$ con $0\le u<D_0n$. El puntaje previo es a lo sumo $h_0(-\lfloor u\rfloor)$ por monotonía temporal. Con $m=\lfloor u\rfloor+1$, el premio desde esa marca inclusive se acota por $W_m^{(n)}(r)-rn$ donde el máximo afín es hacia $(n,0)$ desde el corte $-m$. En efecto se puede esperar en cero desde $-m$ hasta la transición. Por tanto
$$
 rn-S_n\le j+
   \max_{0\le l\le D_0n}|h_0(-l)-h_0(0)+jl|
       +\max_{1\le m\le D_0n}(W_m^{(n)}(r)-jm)^+ ,
 \tag{Entrada}
$$
con ambos máximos sobre enteros. Usamos el encadenamiento para el primero, y (Afín), unión y la observación sobre colas para el segundo. Esto prueba la cota espacial en el extremo, sin independencia entre los dos términos. Encadenando ahora los incrementos espaciales, por traslación, se obtiene (Orden). Sirve en cualquiera de las dos orientaciones de un bloque.

En particular, para cualesquiera $A,B>0$ fijos, en una lista de a lo sumo $N^A$ incrementos espaciales o temporales ordinarios de longitudes $l\le N^A$, salvo probabilidad $\le\exp[-(\log N)^B]$ a $N$ grande se tiene
$$
              |\text{incremento centrado}|
                     \le\sqrt{1+l}\,(\log N)^{C(A,B)} .
 \tag{Lista}
$$
Basta tomar $q=\lceil(\log N)^{B+2}\rceil$, usar Markov y la unión. La lista es determinista o se fija por condicionamiento independiente de los perfiles y relojes que se examinan.

