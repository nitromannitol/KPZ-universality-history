# La raíz de la longitud en el exponente crítico

## 1. Un resto de orden uno para la suma aleatoria

Usamos [cuenta](cuenta.md), con los dos tipos de intervalo y con la unidad de tiempo que convierte una duración física $b$ en longitud $cb$. Tomemos el condicionamiento $Z_n>0$ con $0<l_n\le A$. Para las longitudes $G_j$ entre puntos consecutivos del intervalo, sin contar las dos fracciones de las puntas, se tiene
$$
       \mathbb E\left[
        \sup_{1\le L\le H\le n}
        \left|
         \frac1{\sqrt n}\sum_{L<G_j\le H}\sqrt{G_j}
                    -\frac{M_n}{\sqrt{2\pi}}\log(H/L)
                    \right|\,\middle|\, Z_n>0\right]\le C_A .
 \tag{RaicesUniformes}
$$
El caso que toma **todas** las brechas internas también vale con el término principal $(M_n/\sqrt{2\pi})\log n$. Las constantes son locales uniformes en $\rho$. El mismo resultado con cualquiera de los dos condicionamientos de [Euler visible](euler.md) vale para **ambas** listas de esa nota, usando la masa $M_n$ de cada una.

Para la prueba ponemos $D_n=\sqrt{2/\pi}\,M_n$, $R_n(u)=\sqrt{u/n} C_n(u)-D_n$. Por (CuentaIntermedia)
$$
       \mathbb E\left[\int_1^n |R_n(u)|\frac{du}u
                             \ \middle|\ Z_n>0\right]\le C_A .
$$
Se usó que $\int_1^\infty\Lambda_u^{-e}du/u<\infty$ y $\int_1^n(u/n)^e du/u\le1/e$. Además
$$
     \mathbb E\big[\sup_{1\le u\le n}|R_n(u)|\mid Z_n>0\big]\le C_A.
$$
En efecto $\sqrt{u/n} C_n(u)$ se acota por $\sqrt2$ veces su valor en el diádico inmediatamente anterior o igual. Por (MasaDosCortes) la esperanza condicionada de $D_n$ es acotada y con el mismo argumento de suma diádica se controlan todos los $|R_n(2^k)|$. Finalmente,
$$
    \frac{1}{\sqrt n}\sum_{L<G_j\le H}\sqrt{G_j}
     = R_n(L)-R_n(H)
           +\frac12\int_L^H R_n(u)\frac{du}u
           +\frac{D_n}{2}\log(H/L).
$$
Se obtiene integrando la cuenta de excedencias estrictas. Las brechas de longitud $\le1$ aportan en esperanza condicionada una cantidad acotada tras dividir por $\sqrt n$, pues su número es a lo sumo la masa entera $Z_n$. El error para cada lista es no negativo tras tomar el supremo y vale cero si su propia ventana está vacía. Por (MasaDosCortes) cambiar a la otra condición de presencia sólo puede aumentar su esperanza por un factor acotado. Así queda probada (RaicesUniformes).

Una consecuencia es que, con probabilidad tendiendo a uno, la medida que en cada $\log G_j/\log n$ pone peso proporcional a $\sqrt{G_j}$ tiene función de distribución uniformemente cercana a la de la ley uniforme en $[0,1]$. Se admite cualquier convención para la medida vacía. En efecto el error en §1 dividido por $\log n$ converge a cero en primera media, incluidos los términos de tamaño $\le1$. La variable $M_n$ está separada de cero en probabilidad en el sentido de
$$
       \lim_{\eta\downarrow0}\limsup_{n\to\infty}
                             \mathbb P(M_n<\eta\mid Z_n>0)=0
$$
uniformemente en $0<l_n\le A$. Por (SoporteVisible) se aproxima por $M$ de (ExtremosVisibles), cuya ley no tiene átomo en cero y es continua en variación total en $l\in[0,A]$ por las densidades. Basta extraer un límite de $l_n$ de cualquier sucesión. Lo mismo vale bajo la otra condición por (MismaPresencia). Luego se divide por la suma total, restringiendo primero a $M_n\ge\eta$ y dejando después bajar $\eta$.

## 2. Cuenta simultánea a umbrales intermedios

Se puede pedir una versión simultánea de (CuentaIntermedia). Para $m_0\ge2$, $0<b_0\le1/2$ y el mismo condicionamiento, existe $d>0$ tal que
$$
      \mathbb E\big[\sup_{m_0\le u\le b_0 n}|R_n(u)|\mid Z_n>0\big]
                        \le C_A(\Lambda_{m_0}^{-d}+b_0^d),
 \tag{DiversidadDiscreta}
$$
con valor cero en rango vacío. En cada intervalo diádico $[m,2m]$ con $m=2^k$ que toca el rango, ponemos
$$
                    a_m=\Lambda_m^{-e}+(2m/n)^e.
$$
Lo dividimos en $\lceil a_m^{-1/2}\rceil$ tramos iguales. La suma de los costos de (CuentaIntermedia) en los nodos es $\le C_A\sqrt{a_m}$. Por monotonía de la cuenta entre sus valores en las puntas y cambio relativo de la raíz de a lo sumo $C\sqrt{a_m}$, el costo del supremo en ese intervalo queda acotado por la misma expresión, usando el primer momento de $D_n$. Sumamos en $k$ desde $2^k\ge m_0/2$ hasta $2^k\le b_0 n$. La cola de la suma de $\exp(-e(\log(2+2^k))^{1/40}/2)$ está acotada por $C\Lambda_{m_0}^{-e/4}$. Así basta $d=e/4$.

## 3. La ley de Palm y la constante del logaritmo

Volvemos a las unidades físicas de [espera §2](../saltos/espera.md). Ponemos $d_0=1$ en espacio y $d_0=c$ en tiempo. Ahora $p$ es la intensidad por sitio o por tiempo físico, $P^\circ$ es Palm por sitio o por evento de discrepancia y $G$ es la correspondiente brecha siguiente en esas unidades. Definimos
$$
      H=N/d_0,\quad K=\delta\sqrt H=\sqrt{2\chi/d_0},\quad
      B=\sqrt{d_0/(\pi\chi)},\qquad
      \psi(v)=e^{-v/2}-\sqrt{2\pi v}\,\Phi(-\sqrt v).
$$
La letra $B$ es una constante en esta sección. Para algún $e>0$, localmente uniforme en la pendiente, se obtiene para $s\ge1$
$$
 \left|\frac p\delta P^\circ(G>s)-
                    \frac B{\sqrt s}\,\psi(s/H)\right|
              \le C s^{-1/2}\Lambda_s^{-e}.
 \tag{ColaPalmRelativa}
$$
En particular
$$
            \boxed{\quad \frac p\delta\,\mathbb E^\circ\sqrt G
                          = B\log(1/\delta)+O(1) .\quad}
 \tag{LogPalm}
$$
Los dos enunciados se refieren a $\delta$ suficientemente pequeña según el compacto.

En efecto escribamos
$$
       F_\delta(s)=\frac p\delta\mathbb E^\circ\min(G,s),
                 \qquad f_\delta(s)=\frac{1-S_0(s/H)}{\delta}.
$$
En tiempo, $\delta F_\delta$ es la probabilidad de presencia en duración $s$ a sitio ordinario. En espacio es la interpolación lineal de la misma probabilidad en intervalos enteros. Por (TiempoRelativo) de [tiempo](tiempo.md) y (AtomoRelativo) de [uniforme](uniforme.md), para $1\le s\le 2H$,
$$
               |F_\delta(s)-f_\delta(s)|\le C\sqrt s\,\Lambda_s^{-a}
$$
para algún $a>0$. En la interpolación basta la derivada de $f_\delta$ para pagar a lo sumo $C s^{-1/2}$ adicional. Directamente por (Cola),
$$
       f_\delta'(s)= B s^{-1/2}\psi(s/H),
                         \qquad |f_\delta''(s)|\le C s^{-3/2}.
$$
La derivada derecha de $F_\delta$ es $(p/\delta) P^\circ(G>s)$ incluso para $s$ entero. Para $2\le s\le H$ usamos la concavidad y las dos secantes a distancia $s\Lambda_s^{-a/2}/2$. El error de comparación dividido por esa distancia y el error por la segunda derivada son ambos $\le C s^{-1/2}\Lambda_s^{-a/2}$. El rango acotado se ajusta usando $p\le C\delta$, consecuencia de la masa media por sitio $\delta$ o por tiempo $v(\rho+\delta)-v(\rho)$.

Para $s>H$ usamos (BrechaConTasa) y la cota uniforme de la espera del mismo [§2](../saltos/espera.md). Por la identidad exacta que resta la probabilidad de espera a la cola sesgada, con $x=s/H$, obtenemos
$$
             |F'_{\delta,+}(s)-f_\delta'(s)|
                         \le C\,\Lambda_H^{-a'}/(\delta s)
$$
para algún $a'>0$. Aquí $T=(N/\tau)^{3/2}$, por lo que toda potencia negativa fija de $S_T$ se acota por una potencia negativa de $\Lambda_H$. Como $K$ está acotada por arriba y por abajo, el costo es $\le C s^{-1/2}\Lambda_H^{-a'}\sqrt{H/s}$, suficiente para (ColaPalmRelativa). Para $H<s\le H^2$ se comparan los logaritmos, y para $s>H^2$ la raíz es $\le s^{-1/4}$. Esto prueba también, para $s\ge1$,
$$
               |F_\delta(s)-f_\delta(s)|
                             \le C\sqrt s\,\Lambda_s^{-e}
 \tag{PrimitivaRelativa}
$$
por integración, reduciendo $e$ si hace falta y usando el control en $s=1$.

Finalmente $(p/\delta)\mathbb E^\circ\sqrt G$ se calcula integrando la cola contra $ds/(2\sqrt s)$. Hasta uno el costo es acotado y el error desde uno también, por la integrabilidad usada en §1. En el término principal se puede reemplazar $\psi(s/H)$ por $\mathbf1_{\{s\le H\}}$ a costo acotado, pues $\psi(v)=1+O(\sqrt v)$ en cero y $0\le\psi(v)\le e^{-v/2}$ en infinito, por la representación como derivada de la probabilidad de presencia. Queda $(B/2)\log H=B\log(1/\delta)+O(1)$, como se afirmó.
