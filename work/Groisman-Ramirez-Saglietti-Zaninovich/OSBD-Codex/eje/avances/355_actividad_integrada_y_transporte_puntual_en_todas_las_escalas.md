# Actividad integrada y transporte puntual en todas las escalas

**15 de diciembre de 2026. Objetivo B.** Para transportar el perfil hasta tiempos de orden $n/c$ no basta estimar la actividad instantánea con la cota difusiva de [304]. Aparece el factor $M$ en ese error. Aquí se usa el incremento sobre todo un intervalo de tiempo y se refina en el interior de una unidad de avance de la característica.

## 1. Planteo

Usamos [282, (1)] y [304, §§1–2] en el equilibrio ordinario bilateral a precio $r=Mp$ con $p$ en un compacto negativo con ampliaciones. Tenemos $c=v'(r)$, $c'=M^2 c$ entre constantes positivas, $j=v(r)=1+O(1/M)$, $\eta_i=h_{i-1}-h_i$, $f_i=1+\eta_i^+$ y para un intervalo de filas $A$,
$$
       X(A,t)=\sum_{i\in A}(f_i(t)-j),\qquad
       Y(A,t)=\sum_{i\in A}(\eta_i(t)-r).
$$
Las épocas $t$ son físicas. Escribimos $X(A),Y(A)$ en cero y $D_i(\tau)=h_i(\tau)-h_i(0)-j\tau$ para el incremento centrado de altura en la fila $i$. Para todo $\epsilon>0$ y $D>0$ fijos, $M$ suficientemente grande y $1\le\tau\le D M^2$ probaremos
$$
 \boxed{\displaystyle
   \left\|\sum_{i\in A}D_i(\tau)\right\|_2+
       \left\|\int_0^\tau X(A,t)\,dt\right\|_2
                \le C_{\epsilon,D}|A|^{1/2+\epsilon}\sqrt\tau .}  \tag{1}
$$

Sea $n\ge1$ entero, $|A|\le D n$, y sea $\Phi$ una función invariante por adición común sobre cualquier lista finita de alturas en la época cero, con costos Lipschitz $\Lambda_i$ por coordenada de altura física, sumando en una misma fila sus repeticiones. Admitimos funciones sobre alturas reales. La invariancia da segunda norma finita por [279]. Sea $\Theta=7/20$. Con los mismos márgenes,
$$
 \boxed{\begin{split}
   &\left|\mathbb E[(X(A)-cY(A))\Phi(h(0))]\right|\\
   &\qquad\le C_{\epsilon,D}
       \left[\frac{n^\Theta}{M}\|\Phi(h(0))\|_2
                      +n^{\Theta+1/2+\epsilon}\sum_i\Lambda_i\right].
 \end{split}}                                                       \tag{2}
$$
La uniformidad es simultánea en los tamaños $n,M$, con umbral para $M$ independiente de $n$. No se usa una posición inicial común de las filas de la lista respecto de $A$.

En `../avances/auditoria_kpz/` consultamos en modo de lectura el 15 de diciembre `lecturas/potencia.md`, b6560cef93dbce3f §6.1, propuesta de transporte, y la comprobación `lecturas/transporte_puntual.md`, a8d33bae0861f05e §1. Al adaptar la cuenta, el control del cambio de test por la actividad instantánea a cada época usando [304, (2)] daría $M n^{\Theta+1/2+\epsilon}$ en el segundo coeficiente de (2). Damos la prueba de (1) y rehacemos ese paso. No suponemos una tasa en las masas de contactos.

## 2. Incrementos temporales a distancia grande

Fijado $\tau$ en el rango de (1), por [278, (1)] y $c^{-1/2}\asymp M$ tenemos para cada orden fijo $q$
$$
                 \|D_i(\tau)\|_q\le C_q\sqrt\tau .                 \tag{3}
$$
Sea $d$ grande la distancia de dos filas. Tomemos los parámetros de [304, §2],
$$
     0<\gamma<1/8,\qquad B=d^{1/2-\gamma},\quad
        T=t_p(B),\quad a=B^\gamma,\quad z_\pm=p\pm a/B,
$$
y la información real $\mathcal F$ de gradientes y relojes hasta la época física $-M^2T$. Anclamos allí la entrada real en la fila cero. No se incluyen en $\mathcal F$ niveles absolutos fijados por un ancla futura. En ese corte se inicia para cada precio auxiliar $M z_\pm$ una entrada de equilibrio independiente de $\mathcal F$ y de los relojes futuros, y se usan los mismos relojes hasta $\tau$ en todas las evoluciones. Los anclajes iniciales no afectan los incrementos de cada proceso.

Para una fila $i$ y los dos tiempos $0,\tau$, los orígenes óptimos del precio mayor en el corte inicial están a la izquierda de todos los del precio real, y los del menor a su derecha, salvo probabilidad $\le C_{D,H}d^{-H}$ para cada $H$ fijo. En efecto, para puntos al mismo tiempo la distancia entre centros es al menos $d_0 a^{1-\eta} B^2$ con $\eta=1/12$ por [286, (2)]. El corrimiento adicional al variar el tiempo es acotado por $C D$ en filas. El radio de las fluctuaciones en los dos horizontes $T$ y $T+\tau/M^2$ es a lo sumo $C a^{2\eta}B^2$ con momentos de todo orden fijo por [282, (4)] y [286, §2]. La comparabilidad de los dos relojes de un mismo precio a esas duraciones viene de [285, (5)]. Se usa $1-3\eta>0$.

En el acierto se encierran los incrementos **sin centrar** en la fila $i$. Para la cota superior se cruza el óptimo del precio mayor hacia $(i,0)$ con el real hacia $(i,\tau)$. Al tiempo cero el segundo está en fila $\le i$ por unilateralidad y el orden en la entrada era el inverso. Al intercambiar tramos después del encuentro se obtiene
$$
           h_i^{z_+}(0)+h_i(\tau)
                         \le h_i^{z_+}(\tau)+h_i(0).
$$
Para la inferior se cruza el real hacia $(i,0)$ con el del precio menor hacia $(i,\tau)$. La comparación vale para todas las trayectorias que satisfacen ese orden, aun si el encuentro es en el corte final de la más corta.

La media condicional de los incrementos auxiliares sin centrar es $v(Mz_\pm)\tau$, a distancia de $j\tau$ a lo sumo
$$
        C\tau\, a/(M B)\le C_D \sqrt\tau\,a/B
$$
por $C_M$ acotado. En el fallo se pagan (3) y la misma cota para ambos incrementos auxiliares centrados por sus medias. Por Jensen condicional y Hölder a orden cuatro, eligiendo el exponente de fallo suficientemente grande, se obtiene
$$
    \|\mathbb E[D_i(\tau)\mid\mathcal F]\|_2
                       \le C_{D,\gamma}\sqrt\tau\, d^{-1/2+3\gamma/2}.
                                                                    \tag{4}
$$

Para las dos filas a distancia $d$, en el cálculo real de cada una conservamos los relojes de la losa de épocas $t\in[-M^2 T,\tau]$ en
$$
                      |k-i-ct|\le d/4
$$
y reponemos los demás con una copia privada independiente. Condicionalmente en $\mathcal F$ los dos cálculos tienen las leyes originales respectivas y son independientes. Por [282, (4)] hacia cada una de las dos épocas de llegada, tanto en la versión real como en la repuesta, los óptimos permanecen dentro de ese tubo salvo fallo $C_{D,H}d^{-H}$. El corrimiento al extremo temporal es a lo sumo $c\tau\le C D$ y $d/B^2=d^{2\gamma}$. Para $d$ grande el margen permite incluir los dos lados de cada salto. En el acierto los valores en ambas épocas son los mismos por comparación en los dos sentidos, manteniendo la entrada real. Los productos se comparan por (3) y Hölder en el fallo. Por (4) y la independencia condicional resulta
$$
           |\mathbb E[D_i(\tau)D_{i+d}(\tau)]|
                   \le C_{D,\gamma}\tau(1+d)^{-1+3\gamma}.
$$
Se cubren también las distancias acotadas por (3). Sumando con $3\gamma<2\epsilon$ se obtiene la cota de la primera norma de (1). La diferencia con la integral de (1) es una martingala de segunda norma $(\tau |A|\mathbb E f_0^2)^{1/2}$, por compensación de los saltos y ortogonalidad entre filas. Los segundos momentos están acotados en [304, §1]. Esto prueba (1).

## 3. Trasladar un intervalo y una función de las alturas

Sea $A=(a,b]\cap\mathbb Z$. Para $0\le t\le T_0=n/c$ ponemos
$$
 \begin{gathered}
    q(t)=\lfloor ct\rfloor,\quad t_k=k/c,\qquad
    U_i(t)=h_{i+q(t)}(t)+r q(t)-jt,\quad Z_i(t)=U_i(t)-h_i(0),\\
    \Phi_t=\Phi(U(t)),\qquad X_t=X(A+q(t),t).
 \end{gathered}
$$
Por [286, (3)] y [285, (5)] se tiene $\|Z_i(t)\|_2\le C M n^\Theta$ para cada $t$ determinista. Por telescopado,
$$
    Y(A+q(t),t)-Y(A,0)=Z_a(t)-Z_b(t).
$$
Entre dos épocas $t_k$ consecutivas se actualiza cada altura por saltos de tamaño $f_{i+k}$. En el cambio de fila en $t_k$ el incremento de $U_i$ es $r-\eta_{i+k}(t_k)$. Luego
$$
       \sum_{i\in A}Z_i(T_0)=
        \int_0^{T_0} X_t\,dt+\mathcal M(T_0)
                         -\sum_{k=1}^n Y(A+k,t_k).                 \tag{5}
$$
Se ha incluido el cambio de fila en $T_0$. La martingala compensada es de cuadrado integrable por [304, §1] y tiene media cero contra $\Phi_0$. No hay saltos de relojes en estas épocas deterministas casi seguramente. Multiplicando (5) por $\Phi_0$, promediando y dividiendo por $T_0$, el error en sustituir los $Y$ por $Y(A)$ y retirar la suma de $Z$ es a lo sumo
$$
           C_D (|A|+2n) M n^\Theta T_0^{-1}\|\Phi_0\|_2
              \le C'_D n^\Theta M^{-1}\|\Phi_0\|_2 .
$$
El coeficiente de $Y(A)$ es $n/T_0=c$. Por estacionariedad en espacio y tiempo e invariancia de $\Phi$, $\mathbb E X_t\Phi_t=\mathbb E X(A)\Phi_0$. Sólo queda controlar el cambio de $\Phi_0$ a $\Phi_t$ contra $X_t$.


## 4. Refinamiento en tiempo físico

Escribimos $\Lambda=\sum_i\Lambda_i$. Partimos en los $n$ intervalos semiabiertos de base $[t_k,t_{k+1})$ de ancho $H_0=1/c\asymp M^2$. En cada uno reemplazamos primero el test por $\Phi_{t_k}$. Su diferencia con $\Phi_0$ tiene segunda norma $\le C M n^\Theta\Lambda$ por §3. Para el cambio de $\Phi_0$ a los tests de base, Cauchy y (1) con $\tau=H_0$ dan
$$
  \frac1{T_0}\sum_{k=0}^{n-1}
    \left|\mathbb E\left[(\Phi_{t_k}-\Phi_0)
                         \int_{t_k}^{t_{k+1}}X_t\,dt\right]\right|
       \le C_{\epsilon,D}n^{1/2+\epsilon}H_0^{-1/2}
                                M n^\Theta\Lambda .
$$
En lo que sigue no se cambia de fila dentro del intervalo. Para $[s,s+w)$ contenido en una base, $w\ge1$, vale
$$
           \left\|\sup_{s\le t<s+w}|\Phi_t-\Phi_s|\right\|_2
                                   \le C \sqrt w\,\Lambda .        \tag{6}
$$
En efecto para cada fila se interpolan las alturas centradas en las unidades físicas contadas desde $s$. Por [278, (1)] la norma cuarta de cada incremento interpolado de duración $v$ es $\le C\sqrt v$, para $v<1$ partiendo a lo sumo en dos incrementos lineales. El máximo de los incrementos de una malla diádica de paso $2^{-l}w$ tiene norma cuarta $\le C 2^{-l/4}\sqrt w$. Se suma en $l\ge0$ y se pasa al continuo por continuidad de la interpolación. La diferencia con el original se paga por el mayor incremento bruto entre las $\lceil w\rceil$ unidades, por monotonía de la altura sin centrar. Su norma cuarta es $\le C w^{1/4}$ por [278, (1)] y $j$ acotado. Se suman los costos de las coordenadas.

En cada base pasamos sucesivamente del test del extremo izquierdo a los de los extremos izquierdos de las dos mitades, hasta profundidad
$$
           J=\lfloor\log_2\min(H_0,n)\rfloor.
$$
En una hija de ancho $w$ se usa (6) en la madre y (1) en la hija, pues $w\ge1$. La contribución de esa diferencia por unidad de tiempo, en valor absoluto después de integrar y tomar esperanza, es a lo sumo
$$
   C_{\epsilon,D} w^{-1}\sqrt w\,\Lambda\, n^{1/2+\epsilon}\sqrt w.
$$
La suma sobre las profundidades cuesta $O_{\epsilon,D}(n^{1/2+\epsilon}(1+\log n)\Lambda)$, admisible en (2).

El ancho final $w$ está entre $\max(1,H_0/n)$ y su doble. Si $w\le2$, se vuelve al test de cada tiempo por (6), Cauchy y [304, (2)] a cada tiempo, a precio medio $C_{\epsilon,D}n^{1/2+\epsilon}\Lambda$. Si $w>2$ se usa en cada intervalo final $I=[s,s+w)$ que $f_i\ge1$ y $0\le j-1\le C/M$, de modo que
$$
         \int_I|X_t|\,dt
                \le \left|\int_I X_t\,dt\right|+2|A|(j-1)w.
$$
Por (1), (6) y $w\le2H_0/n$ resulta
$$
  w^{-1}\left|\mathbb E\int_I X_t(\Phi_t-\Phi_s)\,dt\right|
       \le C_{\epsilon,D}\Lambda\left(n^{1/2+\epsilon}
                                         +n\frac{\sqrt w}M\right)
       \le C'_{\epsilon,D}n^{1/2+\epsilon}\Lambda .
$$
Así se corta el refinamiento sin sumar un número de términos del orden de $\log M$. Sumando los tres cambios se concluye (2). $\square$
