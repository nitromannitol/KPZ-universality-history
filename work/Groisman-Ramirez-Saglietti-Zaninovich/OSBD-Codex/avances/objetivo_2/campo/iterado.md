# Máximos y mínimos a lo largo de la característica

## 1. Leyes simultáneas en el paisaje dirigido

Sea $X_j$ de [tiempo logarítmico](logaritmo.md). Casi seguramente, con $a_j,d_j$ de (ColasAmplitud),
$$
   \boxed{\displaystyle
   \begin{aligned}
      \limsup_{t\to\infty}\frac{X_j(t)}{(\log\log t)^{2/3}}
                                    &= a_j^{-2/3},\\
      \liminf_{t\to\infty}\frac{X_j(t)}{(\log\log t)^{1/3}}
                                    &=-d_j^{-1/3}.
   \end{aligned}}
 \tag{IteradoPaisaje}
$$
Las dos leyes valen a la vez para $j=*$ y para todos los $b\ge0$, en un mismo paisaje y un mismo browniano. También valen para $t\downarrow0$ con $\log\log(1/t)$ en el denominador.

Los [teoremas 1.3–1.4 de Das, Ghosal y Lin](https://arxiv.org/pdf/2207.04162#page=2) dan los máximos en tiempo grande para la semilla, el plano y el browniano estacionario. El artículo formula en (1.6) la correspondiente predicción para los mínimos en esos casos. Usamos aquí la escala exacta, las colas de la familia completa, incluida la amplitud no estacionaria, y una prueba común para los dos signos.

## 2. Un solo índice

Fijemos el índice y uno de los dos signos. Sea $p=3/2$ para los máximos y $p=3$ para los mínimos, y sea $a$ respectivamente $a_j$ o $d_j$. Llamamos $Z(t)$ a $X_j(t)$ o $-X_j(t)$ en el caso correspondiente. Entonces
$$
       \mathbb P\{Z(t)>u(\log n)^{1/p}\}=n^{-a u^p+o(1)}
$$
para $n\to\infty$ y $u>0$ fijo, independientemente de $t$, por las colas y (BandaLog).

Para $a u^p>1$ cubrimos $[e^n,e^{n+1}]$ en las coordenadas divididas por $e^n$ con malla de paso $\le D^{-12}$ y $O(D^{12})$ nodos, $D=C_1(\log n)^{1/3}$. La excepción de (ModuloLog) se suma por elección de $C_1$. Se aplica la cola en los nodos con un $u'<u$ todavía con $a(u')^p>1$. La suma de esas probabilidades es finita incluso con el factor polilogarítmico del número de nodos. Por el módulo y Borel–Cantelli, eventualmente no hay cruce del nivel $u(\log n)^{1/p}$ en esos intervalos.

Si $a u^p<1$, en los tiempos $t=e^n$ la esperanza del número de excedencias hasta $n\le L$ tiene orden $L^{1-a u^p+o(1)}$. Por (Visitas) se tiene el mismo orden casi seguro y de hecho equivalencia con la esperanza. Esto prueba los límites para cada índice al tomar un conjunto numerable de umbrales. Para tiempos pequeños usamos $e^{-n}$ y los intervalos entre $e^{-(n+1)}$ y $e^{-n}$, pues (DosTiemposLog) sólo usa la diferencia absoluta y el argumento de (Visitas) vale con $s$ sustituido por $-s$. Las equivalencias de conteo a índice y umbral fijos valen también con longitud en tiempo logarítmico por la versión continua de (Visitas).

## 3. Simultaneidad

Para los máximos basta un conjunto numerable denso de amplitudes. En efecto el módulo en $b$ al dividir por $(\log n)^{2/3}$ tiene constante Lipschitz eventualmente acotada en cada $[0,A]$ por (RecorteLog), con $D$ como arriba, simultáneamente en todos los tiempos del intervalo. El límite superior propuesto es continuo.

Para los mínimos separamos $b=0$ y tomamos $b\in[\eta,A]$ con $\eta>0$. El módulo en $b$ al dividir por $(\log n)^{1/3}$ ahora cuesta $C(\log n)^{1/3}|\Delta b|$. En las cotas para $u>12^{1/3}$ se puede unir sobre una malla de amplitudes de paso $\le1/\log n$ y $O_A(\log n)$ elementos, ya que la cola izquierda está dominada por $G$ de [colas](colas.md). Así se descartan simultáneamente los descensos de profundidad mayor que esa constante.

Para $u<12^{1/3}$ positivo tomemos $u'$ entre ambos. En $L\le n\le2L$ enteros, para toda amplitud en el compacto indicado, el número esperado de descensos a nivel $u'(\log n)^{1/3}$ es $\ge L^\alpha$ para algún $\alpha>0$ uniforme desde un $L$ determinista, por la uniformidad de [colas §4](colas.md). Por la misma cota de varianza de [tiempo logarítmico §3](logaritmo.md), la probabilidad de que no haya ninguno es $\le C L^{-\alpha}\log L$. Tomamos amplitudes de una malla de paso $\le1/\log L$ y $O_A(\log L)$ elementos en $[\eta,A]$. La suma de los fallos es finita en $L$ diádico. Una vez más, el módulo en amplitud permite bajar a $u$ para todas ellas a la vez. Se agota en compactos y se aplica lo mismo en el extremo de tiempos pequeños. Esto establece la simultaneidad y no requiere una cota uniforme sobre $b$ positivos arbitrariamente próximos a cero para ese último paso.

## 4. Amplitud que depende del tamaño

En el mismo acoplamiento podemos evaluar, para $t$ grande,
$$
              b(t)=q(\log\log t)^{-\lambda}
                           \qquad(q>0,\ \lambda>0).
$$
Se hace una lectura de la evolución completa desde amplitud $b(t)$ para cada $t$, sin cambiar el dato en el transcurso de la evolución. Para cada $q,\lambda$ fijos el límite superior normalizado en (IteradoPaisaje) es $(3/4)^{2/3}$ por el módulo en amplitud del §3 y $b(t)\to0$. Para la profundidad máxima escribamos
$$
                   D=\limsup_{t\to\infty}
                         \frac{-X_{b(t)}(t)}{(\log\log t)^{1/3}}.
$$
Entonces casi seguramente
$$
             D=\begin{cases}
                   12^{1/3},&0<\lambda<1/4,\\
                    6^{1/3},&\lambda>1/4,
                \end{cases}
 \qquad
             6^{1/3}<D<12^{1/3}\quad(\lambda=1/4).
 \tag{IteradoVariable}
$$
En efecto a nivel $s=u(\log\log t)^{1/3}$ se tiene
$$
         b(t)s^{3/4}=q u^{3/4}(\log\log t)^{1/4-\lambda}.
$$
Para los dos regímenes abiertos usamos (UmbralRuido) de [ruido](ruido.md). Las colas de §2 entonces tienen el exponente $a u^3$ correspondiente, uniformemente para $t\in[e^n,e^{n+1}]$ pues se cumple la afirmación a lo largo de cualquier sucesión de esos tiempos. En la malla usamos la amplitud que corresponda a cada nodo y (Visitas) permite amplitudes deterministas variables. La variación de $b(t)$ en ese intervalo es $O_{q,\lambda}(1/n)$, absorbible por el módulo en amplitud.

Si $\lambda=1/4$, llamemos $d_-(k),d_+(k)$ a los dos extremos de (VentanaRuido) en $k>0$. Son continuos, pues ambos dominios de infimización son compactos. Tomando $u$ algo menor que $12^{1/3}$ aún se tiene $u^3 d_-(q u^{3/4})>1$. Por el argumento de la malla para los descensos se deduce $D\le u$ usando un umbral ligeramente menor que $u$ donde aún vale esa desigualdad. Del mismo modo con $v$ algo mayor que $6^{1/3}$ se tiene $v^3 d_+(q v^{3/4})<1$ y (Visitas) da $D\ge v$. En particular la afirmación de ventana crítica no presupone la existencia del límite de la tasa intermedia.

El valor de $D$ en la ventana crítica es determinista, aun sin determinarlo numéricamente. Para verlo fijemos $t_0>0$ entero, usemos el paisaje sólo desde $t_0$, manteniendo el punto de llegada en $t$, y quitemos al browniano los incrementos hasta radio $t_0$ como en [tiempo logarítmico §2](logaritmo.md). En la banda de tamaños $t\in[e^n,e^{n+1}]$ el tiempo cambiado en las unidades de la banda es $\eta=t_0e^{-n}$. Por escala aplicamos (RecorteLog) y el módulo de §1 de esa nota en radio $3n$ con $C_n\le n^2$, con fallos sumables. El cambio en el precio normalizado por el tiempo inicial es uniformemente $O(n^2(\eta^{1/3}\log^{2/3}(1/\eta)+\eta))$. El costo de quitar los incrementos iniciales del browniano es $O(e^{-n/3}\sup_{|x|\le t_0}|B(x)|)$ casi seguramente. Así se preserva el límite superior. Para cada $t_0$, la nueva variable depende sólo de los incrementos de ambos objetos más allá de $t_0$. El límite superior es medible por continuidad en todo intervalo de tiempos grandes y los supremos en compactos. La cola de los incrementos en las franjas unitarias temporales y los anillos espaciales unitarios es trivial por independencia. Se usa que el paisaje en un intervalo finito se recompone por los cortes enteros, primero en un denso y luego por continuidad. Esto prueba la afirmación.
