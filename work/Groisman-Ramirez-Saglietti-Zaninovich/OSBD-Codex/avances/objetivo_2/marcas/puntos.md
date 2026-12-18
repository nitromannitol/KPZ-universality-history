# Frecuencia de puntos sin multiplicidad

## 1. Poca masa en una ventana ocupada

Conservamos las hipótesis de [promedio](promedio.md), para $0<\delta\sqrt N\le A$. Para ambos cortes vale con $d>0$
$$
      \mathbb P(0<Z_N\le\theta\sqrt N)
                     \le C_A\delta\sqrt N\,\theta^d,\qquad 0<\theta\le1 .
 \tag{PocaMasa}
$$
En espacio es (PequenaPotencia) de [saltos](../saltos/pequena.md). En tiempo usamos [tiempo §§1,4](../unidades/tiempo.md), trasladando la fila observada a $N$, en una duración $N/c$, con $\epsilon=1/24$, $m=\lceil N^{2/3+\epsilon}\rceil+3$. Podemos tomar $N$ grande y $\theta\sqrt N\ge1$ por integralidad de la masa, aumentando la constante para $N$ acotado. En el éxito y con presencia en la ventana ampliada de entrada de (TransporteRaro),
$$
    Z^{\rm s}_{(m,N]}\le Z^{\rm t}_{(0,N]}
                                   \le Z^{\rm s}_{(-m,N]}.
$$
El costo fuera de ese caso cuando la masa temporal es positiva es $\le C_A\delta\sqrt N\,N^{-2}$ por la prueba con el cono allí. Si la masa menor es nula pero la mayor positiva la probabilidad es $\le C\delta m/\sqrt N$ por concavidad de la probabilidad espacial de presencia como en (MismaPresencia). En el resto se aplica (PequenaPotencia) a la menor, con umbral $\le2\theta$ en sus propias unidades, completando con (Corto) si $2\theta>1$. Como $N^{-1/2}\le\theta$ esto implica (PocaMasa).

## 2. Qué se ve desde un punto uniforme

Un punto es un sitio con masa positiva en espacio o una marca de la fila observada en que se envía masa positiva en tiempo. Escribimos $P_N$ para la cuenta sin multiplicidad, $P(y)$ para la cuenta hasta longitud $y$ y $Z(y)$ para la masa hasta esa longitud. Sean $\mathbb P_*$ y $\mathbb E_*$ la probabilidad y esperanza ordinarias condicionadas en $Z_N>0$. Para el test de módulo $\le1$ en radio $1\le n\le N$, con lecturas temporales de [historia](historia.md), al muestrear por punto omitimos el número de unidad. Ponemos
$$
   \alpha_s=\lambda_s(\rho),\qquad
   \alpha_t=\lambda_t(\rho)/c,\qquad c=v'(\rho).
$$
Para $\iota=s,t$ según el corte y $g$ test por punto, sea $g_\rho$ su media bajo la ley $P_{\iota,\rho}^\circ$ de [intensidad](../microscopico/intensidad.md) o su extensión de historia. Escribimos $g(x)$ para la lectura en el punto $x$ en unidades de longitud. Se tiene para cada $1\le p<\infty$ y algún $a_p>0$
$$
 \left\|\sup_{0\le y\le N}
          \left|\sum_{0<x\le y} g(x)-\alpha_\iota g_\rho\,Z(y)\right|
                              \right\|_{L^p(\mathbb P_*)}
                       \le C_{A,p}\sqrt N(n/N)^{a_p}.
 \tag{PorPunto}
$$
La suma es sobre puntos. En particular la misma cota dividida por $\sqrt N$ vale para el error de la cuenta total en esas unidades con $g=1$. Se tiene además reduciendo $a_p$ si hace falta
$$
 \left\|P_N/Z_N-\alpha_\iota\right\|_{L^p(\mathbb P_*)}
      +\left\|\frac1{P_N}\sum_{0<x\le N}g(x)-g_\rho\right\|_{L^p(\mathbb P_*)}
                            \le C_{A,p}(n/N)^{a_p}.
 \tag{FrecuenciaPunto}
$$
El primer término admite la cota con $n=1$. Si se suman tests por unidad, la media empírica dividida por $Z_N$ satisface la segunda cota con la media por unidad a $\rho$.

En efecto en cada punto de masa $k$ damos a cada unidad el test $g(x)/k$. La media por unidad del intervalo $I$ es exactamente $\lambda_s(I)g_I$ o $\lambda_t(I)g_I/c_I$, con $g_I$ la media por punto a ese intervalo. Por (PalmLocal), (HistoriaTV), (CU) y $\delta\sqrt n\le A\sqrt{n/N}$ el cambio en el coeficiente es $\le C_A(n/N)^a$. Por (MasaDosCortes) esto prueba (PorPunto) usando (PromedioUnidad). Para la suma por unidad se usa (UnidadTV) o (HistoriaTV) en lugar de la comparación por punto.

Para pasar a los cocientes, dividimos por $Z_N$ cuando $Z_N>\theta\sqrt N$. En el complemento los cocientes con denominador $Z_N$ están acotados por uno en módulo, y el costo en norma $p$ es $\le C_A\theta^{d/p}$ por (PocaMasa) y (MasaDosCortes). Tomando $\theta=(n/N)^{a_p/2}$ con el exponente de (PorPunto) se obtiene un error de potencia. Finalmente $P_N/Z_N$ se aproxima de ese modo a $\alpha_\iota$ separada de cero por (PalmLocal). Fuera de la excepción de que el cociente sea menor que la mitad de esa constante se divide por él, y en la excepción se usa el acotamiento de la media empírica y Markov. Esto demuestra (FrecuenciaPunto).

En particular, eligiendo un punto uniforme de la ventana **después** de condicionar en presencia, su observación en radio $n$ tiene distancia de variación total a la ley de Palm por punto en $\rho$ acotada por $C_A(n/N)^{a_1}$. Basta tomar esperanza antes de pasar al supremo en los tests. Lo mismo vale para elegir una unidad uniforme y la ley por unidad. Más aún, la observación se puede comparar en variación total con una independiente del **total** de la ventana cuando ese total se somete a una partición fija finita, con costo multiplicado por el número de partes. Basta ensayar cada parte por separado con su propio test sobre la observación y sumar. La comparación con toda la medida empírica condicional en variación total no se deduce de esta prueba.

## 3. Dos cuentas en el mismo ambiente

En las coordenadas de [Euler visible](../unidades/euler.md), tomamos el intervalo espacial $(0,N]$ y el temporal hasta $N/c$ en la fila $N$. Bajo cualquiera de los dos condicionamientos de presencia se pueden agregar las dos cuentas acumuladas sin multiplicidad a (SoporteVisible), dividiéndolas por $\sqrt{2\chi N}$. Con $D_P=P_2-P_1$ y $P\sim\mathcal C_l$, $l=\delta\sqrt{N/(2\chi)}$, sus respectivas referencias en $0\le u\le1$ son
$$
     \frac{\alpha_s}{2} D_P(u),\qquad
     \frac{\alpha_t}{2}\big(D_P(1)-D_P(1-u)\big).
 \tag{CuentaVisible}
$$
En efecto (PorPunto) con $g=1$ permite la sustitución simultánea salvo error y probabilidad de error de potencia en $N^{-1}$ por Markov. Para usar cada cota bajo el otro condicionamiento basta la distancia en variación total $O_A(N^{-1/3+1/24})$ de [tiempo §4](../unidades/tiempo.md). Finalmente $\sqrt{2\chi N}=2s_N$ en (EulerVisible) y el signo temporal corresponde a la primera corriente menos la segunda. Se conserva la precisión $C_A\Lambda_N^{-e}$ en distancia uniforme con probabilidad de fallo de ese orden, reduciendo $e$. El argumento vale conjuntamente para listas fijas de pesos $g$ de radio $n\le N^{1-\epsilon}$, $\epsilon>0$ fijo, multiplicando cada curva por la media de su test en la ley por punto.
