# Comparación de masas de contacto

En (Sesgo) escribimos $Z_*=B_{0n}/(2I_{0n})$ con valor cero donde $I_{0n}=0$. Probaremos sin (CU) que, para $n\le n'\le2n$ y $N=\log_2 n$,
$$
 \begin{aligned}
         |M_n-M_{n'}|&\le C e^{-d N^{1/5}},\\
     \left|\int I_{0n}\Phi\,d\lambda-M_n\mathbb E\Phi\right|
                  &\le C' e^{-d' N^{1/5}} .
 \end{aligned}
 \tag{Comparar}
$$
La ley de la derecha es la ordinaria y $\lambda$ usa esa misma ley con suma en la fila e integración en la época. El test $\Phi$ es una función Lipschitz acotada de un número fijo de diferencias de alturas a tiempo cero en filas deterministas de radio $A n$, centradas y divididas por $\sqrt n$. Se admiten cotas fijas de $A$, del número de filas, de la norma y de la constante de Lipschitz. La uniformidad es local en el precio $r$, el mismo en las dos experiencias. La sumabilidad diádica de esta tasa permitirá pasar al límite en la masa. Para obtener la estimación escrita usaremos también el cambio de tiempos de (Niveles) en el control de los fallos de una hija.

## Los datos que se revelan

En un índice $j$ del rango considerado para (Hijas), sea
$$
 m_C=\int_{-\infty}^0\sum_{i:(t,i-ct)\in C}
          \mathbb E[I_{0n}(i,t)\mid\mathcal O_C]\,dt,\qquad
                  \sum_C\mathbb E m_C=M_n .
$$
Se integra con Poisson ordinario en el recinto determinista $U_C$. Sea $C_j$ la celda del punto marcado bajo $\nu_n$ y $G_j=(C_j,\mathcal O_{C_j})$, donde por información se entiende el registro de los relojes indicados. Al bajar el índice se revela más, porque la hija determina a la madre y su recinto está contenido en el de ésta. Ponemos
$$
                         g_j(G_j)=\mathbb E_{\nu_n}[Z_*\mid G_j] .
$$

Por Tonelli, en cada celda $C$ la ley del dato es la ley ordinaria del exterior con densidad $m_C/M_n$. Dado el dato, el interior con punto tiene densidad $I_{0n}/m_C$ respecto de Poisson ordinario en $U_C$, conteo de filas y Lebesgue en la parte de $C$ a tiempos negativos. En particular la transición desde una madre $C$ hacia sus hijas $D$ de un nivel inferior, conservando el exterior previo, es
$$
                  \Pi_C(D,d\omega)=
                       \frac{m_D}{m_C}\,d\mathbb P_{U_C\setminus U_D}(\omega).
 \tag{Transición-celdas}
$$
Se suma en $D$, con $m_D$ calculada en el exterior ampliado. Aquí y en adelante sólo importan los datos de masa positiva y finita. Estas fórmulas dan versiones por integración en espacios borelianos estándar de configuraciones, que se pueden representar en cada fila y cada intervalo de tiempo unitario por listas ordenadas finitas. Las identidades se pueden tomar simultáneas en la familia numerable de celdas, salvo conjuntos nulos de exteriores.

## Masa excesiva

Para $t$ suficientemente grande y hasta cualquier potencia fija de $N$ se tiene
$$
                      \nu_n\{m_{C_j}>t\}\le C e^{-d t^{1/3}}.
 \tag{Masa-excesiva}
$$
En efecto para $A_C=\{m_C>t\}$ se cumple
$$
 \mathbb P(\cup_C A_C)\le\frac1t\sum_C\mathbb E[m_C\mathbf1_{A_C}]
                =\frac{M_n}t\,\nu_n(A_{C_j}).
$$
Tomamos $l=\lfloor\alpha t^{1/3}\rfloor$ con $\alpha>0$ pequeña. Incluso para un punto en el borde de la celda, el recinto contiene todas las filas a distancia $\le l+2$ durante la unidad anterior, ya que $S\ge n^{1/4}$ y $R\ge d n^{\theta/2}$. Por (Exterior-directo)
$$
     M_n\nu_n(A_{C_j})\le C l^3 t^{-1}M_n\nu_n(A_{C_j})+C e^{-d l}.
$$
Se absorbe el primer término con $\alpha$ suficientemente pequeña y se usa $M_n\ge1/2$.

## Una hija irregular en la ley marcada

Sean $k$ un número de niveles suficientemente grande, $j,j-k$ en el rango y $q=2^{-k}$. Sea $F_j$ el fallo de (Techo-hija) o (Enlace-hija) para la hija del punto marcado a nivel $j-k$, en unidades de la madre de índice $j$. Se ensaya la **configuración de fondo** sin las inserciones de prueba. Esta condición se define para toda hija, independientemente de que contenga o no una separación. Para $b_0>0$ fijo probaremos
$$
          \nu_n\{m_{C_j}\ge b_0,\ F_j\}
                         \le C_{b_0} e^{-d k}.
 \tag{Hija-marcada}
$$

Para cada madre e hija deterministas reforzamos la prueba superior pidiéndola para caminos en $|x|\le3$, con el mismo coeficiente de descuento y el término positivo dividido por diez. En la inferior pedimos un enlace con ambas tolerancias divididas por diez en **cada subintervalo** hacia todo sitio de salida en $|x|\le1$, contenido en $|x|\le2$. Incluimos los cortes a ambos lados de las marcas. El cálculo de (Techo-hija) y (Enlace-hija) vale con este refuerzo, con $k_2$ inicialmente suficientemente chico. El error en posición acotada era $\le Cq^{\theta/2}$ y la oscilación del enlace $\le C q^{3\theta/2}$. El fallo cuesta $\le C_h q^h$ para todo $h>0$ y el ensayo sólo lee relojes del recinto materno, aun si para probar su probabilidad se empleó una extensión auxiliar.

Denotemos por $A$ la unión ordinaria de los fallos reforzados en alguna hija de alguna madre con $m_C\ge b_0$. La prueba reforzada de cada hija fija es independiente de $\mathcal O_C$. Por (Hijas),
$$
     \mathbb P(A)\le C_h q^{h-1-2\Theta}\sum_C\mathbb P(m_C\ge b_0)
                    \le C_h q^{h-1-2\Theta} M_n/b_0 .
 \tag{Unión-hijas}
$$


## Cambiar los tiempos sin perder la estimación superior

Para pasar a la ley marcada usemos la siguiente variante de (Exterior-directo). Sea $E$ un suceso marcado que con $I_{0n}>0$, $m_i+K_i\le l$, implica un único suceso ordinario $A$ **después** de la contracción y las dos inserciones de (Niveles). Aquí $m_i$ es la suma de amplitudes en las dos filas y $K_i$ el número de antecesoras de $(i,u)$ durante la unidad previa. Basta que la implicación valga casi seguramente para las elecciones de tiempos. Entonces
$$
                 M_n\nu_n(E)\le C l^3\mathbb P(A)+C e^{-d l}.
 \tag{Niveles-evento}
$$
En efecto se descarta la cola de $m_i+K_i$ por (Contacto) usando $I_{0n}\le m_i^2$. En el resto el salto de (Máximo-estricto) se mantiene con las restricciones de partida y, en la suma por niveles de la configuración de llegada, todos los pares se mayoran con el mismo factor $\mathbf1_A$. Antes de soltar las restricciones se impone en la llegada que la primera marca sea la última de la fila $i$ anterior a la segunda. Se conserva esta condición al aplicar (Inserción) a pares, de modo que cada segunda marca real sigue teniendo a lo sumo una primera posible. La cota de densidad $\mathrm e$, el costo $l+1$ de la primera época, la desigualdad $I_{0n}\le l X_0$ y el tope de $2l+1$ niveles son los mismos de (Niveles). No se requiere recuperar el suceso $E$ en la configuración de llegada. Se trabaja primero en horizonte finito y luego por monotonía.

Apliquemos esto con $l=k$ al suceso de (Hija-marcada) y con $A$ de (Unión-hijas). Todas las operaciones de la transformación quedan en el recinto materno, pues $k=O(N)$, y en el intervalo físico $[u-1,u]$ dentro de la losa temporal de la hija, porque $u$ está en la celda hija y $qS$ es grande. La condición $m_C\ge b_0$ no cambia. Mostremos que si la hija pasa el refuerzo después de las operaciones, pasaba las dos pruebas requeridas antes de ellas.

**Techo.** Dada en el fondo de partida una trayectoria de un subintervalo en $|x|\le2$, trasladamos cada uno de sus cobros al tiempo que le corresponde tras contraer. Los cobros consecutivos son en filas iguales o contiguas. Por eso conservan su orden, aunque otras parejas de relojes puedan haberlo invertido. Realizamos los mismos saltos en los nuevos tiempos y mantenemos las permanencias. Se puede extender el comienzo del subintervalo hacia atrás en una unidad física, deteniéndose en el borde de la losa. Se mantiene la época final, pues las marcas sólo se adelantan. Así caben todos los cobros originales, incluidos los de borde, y se admiten los adicionales por permanencia. Los cortes se leen en la cara necesaria para incluir el cobro, con la misma convención en ambas realizaciones.

Las posiciones transversales en los dos extremos y a cada lado de cada salto cambian a lo sumo $c/R$ respecto de sus valores correspondientes. Entre ellos varían linealmente, de modo que el camino nuevo queda en $|x|\le3$ y su oscilación es al menos $D'-2c/R$ si la original era $D'$. El premio centrado nuevo es al menos el original menos $v(r)/B$ por la extensión temporal. Las inserciones adicionales no disminuyen ese premio. Por el techo reforzado, en el fondo de partida
$$
              U\le q^{\theta/4}/10-k_2 q^{-\theta}D'
                       +v(r)/B+2k_2 c q^{-\theta}/R .
$$
Los dos últimos términos son $O_K(q^\theta)$ por $qS\ge1$, y se obtiene (Techo-hija). Este transporte usa la lista de cobros de cada camino. Conservar sólo las alturas al final de la unidad no bastaría para controlar subintervalos.

**Enlace.** Retrocediendo desde una salida en $|x|\le1/2$, se usa el enlace reforzado en la porción posterior a la unidad afectada, se permanece en la fila durante la unidad y se usa el enlace reforzado en la porción anterior hacia la posición así obtenida. Se corta justo después de las marcas de la unidad en su borde superior y antes de ellas en el inferior. En las porciones exteriores los relojes no han cambiado. La posición para pedir el segundo enlace tiene módulo a lo sumo $1/2+q^{\theta/2}/10+c/R<1$. La pérdida es a lo sumo $q^{\theta/4}/5+v(r)/B$ y la oscilación a lo sumo $q^{\theta/2}/5+c/R$. Se cumplen (Enlace-hija) y la contención.

Queda probada la implicación hacia $A$. Por (Niveles-evento) y (Unión-hijas) con $h>1+2\Theta$, el costo es $\le C_{b_0} k^3 2^{-k(h-1-2\Theta)}+C e^{-d k}$, lo que prueba (Hija-marcada). Incluso se obtiene $C_{p,b_0} q^p$ para cada $p>0$ fijo. Basta tomar $h>p+1+2\Theta$ y $l=\lceil C_p' k\rceil$ con $d C_p'>p\log 2$. Los márgenes siguen bastando pues $l=O_p(N)$ con constante determinista dependiente de $p$.

