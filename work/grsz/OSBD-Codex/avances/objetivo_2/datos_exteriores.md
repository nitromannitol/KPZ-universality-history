# Datos exteriores en una sucesión de cajas anidadas

Se mantienen (CU), $\rho$ en un compacto interior, $c=v'(\rho)$, $v=v(\rho)$ y los destinos $0,n$ en el presente. Usaremos tanto la ley ordinaria como $\nu_n$ de [palabra marcada](palabra_marcada.md). En todo el argumento las constantes de las probabilidades son locales en la pendiente.

## 1. La partición y las condiciones

Con $N=\log_2 n$, usaremos por concreción los índices
$$
    \mathcal J=\{j\in\mathbb Z:N/4\le 3j\le N/2\}.
$$
A cada $j$ corresponden
$$
 S=8^j/c,\qquad R=S^{2/3},\qquad B=S^{1/3},\qquad w=c^{2/3}.
$$
La partición en $(t,x_{\text{físico}}-ct)$ tiene lados $S,4^j=wR$ con bordes en sus múltiplos enteros, intervalos cerrados a la izquierda y abiertos a la derecha. Se asigna al punto marcado la celda de $(u,i-cu)$. Si $C$ es una celda con centro $(t_C,x_C)$ usamos coordenadas
$$
       s=(t-t_C)/S,\qquad x=(x_{\text{físico}}-ct-x_C)/R.
$$
Los centros físicos $ct_C+x_C$ son enteros a $j\ge1$. Por eso el traslado entre dos celdas al mismo índice y la misma pendiente conserva exactamente la malla de sitios, las actualizaciones y las subdivisiones en celdas de cualquier índice inferior positivo. Hay $w\ge w_*>0$ uniformemente.

Para $W\ge2$ fijo, sea $U_C$ el dominio de relojes $|s|\le2,\ |x|\le W$. Esos dominios se anidan a lo largo de una descendencia, aunque los de celdas vecinas pueden intersectarse. Se revelan la celda y **todos los relojes fuera de $U_C$**. Para una celda determinista denotamos esa última información por $\mathcal O_C$. Los bordes a tiempos fijos no llevan marcas casi seguramente, y las fronteras inclinadas deterministas tampoco lo hacen en esta familia numerable. Los ensayos de visita o de evitación de un recinto se hacen con ambas posiciones en los saltos.

Cuando el corte superior $s=2$ es anterior al presente, usando el centrado de [coronas](coronas.md) en unidades de $B$, sean

* $f(x)$ la altura de entrada en $s=-2$, restándole su valor en $x=0$,
* $P(x),Q(x)$ los premios futuros hacia $0,n$ desde $s=2$, restándole a cada lista su valor en $x=0$ cuando esos valores sean finitos.

Los tres datos son exteriores. Los premios de parejas en la caja se suman con su centrado afín en las mismas unidades, con $-\infty$ sin acceso. Al comparar resultados de inserciones con el mismo exterior, las constantes restadas se mantienen.

Fijada una tolerancia $\eta>0$ suficientemente pequeña, diremos que se tiene la **frecuencia requerida** si bajo $\nu_n$ fuera de probabilidad $O_{K,q}((\log n)^{-q})$ para todo $q>0$, el requisito se cumple en las celdas del punto marcado para todos los índices de $\mathcal J$ con a lo sumo $\eta N$ excepciones. Para la ley ordinaria la formulación correspondiente usa el punto de separación y una probabilidad de fallo $O_K(n^{-\kappa})$, $\kappa>0$. El presupuesto de excepciones se puede dividir entre un número fijo de pruebas.

**Datos de entrada y salida.** Existen $D\ge2$ y $d>0$ pequeño con la siguiente propiedad. Fijada una precisión $\lambda>0$ suficientemente pequeña respecto de $d$, se puede fijar $\zeta>0$ y una malla finita de puntos en $[-D,D]$ para que con la frecuencia requerida se cumpla lo siguiente.

1. El corte superior es anterior al presente y los tres datos en cero están definidos. Para todo sitio
$$
            |f(x)|,\ P(x),\ Q(x)\ \le D(1+|x|)^{3/4}.
$$
Los caminos desde la entrada que evitan $U_C$ dan para ambos destinos, con sus respectivos precios, valor $\le D$.
2. Hay dos puntos de malla $p<q$ con $q-p\ge d$. En radios $\zeta$ de cada uno ambas listas de salida son finitas, tienen módulo $\le D$ y oscilación $\le\lambda$. Se usan como sitios centrales los más próximos a los puntos de malla, resolviendo redondeos por la izquierda. En ellos
$$
                P(p)-Q(p)-P(q)+Q(q)\ge d.
 \tag{Puertos}
$$

La malla y las constantes anteriores se pueden usar para **cualquier** $W\ge2$. Esto se entiende en cuanto a la cota para el camino que evita la caja, que sólo mejora con $W$.

## 2. Justificación de los datos

Trabajamos primero en la ley ordinaria, con punto $(i,u)$ de separación. Podemos usar (Zona) de [cambio de destino](cambio_destino.md) y centros deterministas $(i,\lfloor u\rfloor)$ en volumen polinómico. El mismo argumento cubre **todas** las celdas de un índice que contengan un punto de fila $i$ a tiempo entre $u$ y $u+1$. Para cada centro hay una cantidad acotada de tales candidatos a priori, tomando la fila fija y tiempo en $[\lfloor u\rfloor,\lfloor u\rfloor+2]$. Su centro está a distancia temporal $\le S/2+2$ y transversal $\le wR/2+2$ del centro determinista.

Aplicamos (Cambio) en el rango $[N/4,N/2]$. El tiempo del corte superior está al menos $8^j$ después de la separación, y queda más de $2S$ hasta el presente para todo $n$ suficientemente grande en (Zona). Por monotonía y la comparabilidad de unidades, salvo las excepciones permitidas el déficit de continuar a $0$ desde la posición de $Y$ en el corte superior es al menos $d_0 B$, $d_0>0$. Aquí $Y$ es la rama derecha. La rama izquierda $X$ tiene déficit cero hacia $0$ en ese corte. El déficit hacia $n$ desde $X$ es no negativo. La diferencia de $P-Q$ entre $X$ e $Y$ es la suma de esos dos déficits dividida por $B$, con margen $d_0=\delta\min_{\rho\in K}c^{1/3}$ por (Cambio), una vez comprobados los accesos.

Por [coronas §§2–3](coronas.md) se tienen (Entorno) en los cortes $s=-2,2,3$ y (ControlCamino) para las dos ramas desde la separación hasta $s=3$. Se puede usar el índice diádico $3j+k_0$ con $k_0$ fijo bastante grande según el mínimo de $c$ para incluir el intervalo, cambiando unidades por factores acotados. Así las posiciones de ambas ramas a las fracciones citadas posteriores a la separación están en un compacto determinista. Se elige una ventana $[-D_0,D_0]$ que las contenga con margen y también al cero.


En el tramo de $2$ a $3$ se pide la cota uniforme de premios sobre las parejas en la ventana, con acceso. Es una prueba en corona positiva como en [coronas §3.1](coronas.md) para cada uno de los candidatos de celda, pues el tramo queda entre dos fracciones positivas fijas de $8^j$ desde el centro determinista. Siguiendo a cada rama desde $s=3$ se obtiene que, en $[-D_0,D_0]$, toda altura de equilibrio al corte $2$ más el premio futuro a cada destino difiere en a lo sumo una constante del máximo respectivo. En efecto el costo de llegar a la posición de la rama en $3$ y las variaciones de las alturas en $2$ están acotados. En particular hay acceso. Restando el premio desde cero se obtienen las dos cotas globales superiores por (Entorno) en $2$, pues el puntaje en cualquier sitio está por debajo de su máximo. También se obtiene una cota absoluta en el compacto, y los dos máximos completos desde $f$ con los precios normalizados están acotados por arriba por (Entorno) entre los cortes $-2$ y $2$. Esto último da el requisito de evitación.

En la misma ventana todos los óptimos hacia los destinos desde $s=2$ tienen déficit acotado para la altura de equilibrio y por eso llegan a $s=3$ en un compacto más grande por (ControlCamino). Entonces los dos premios desde $s=2$ se pueden evaluar con esa restricción del extremo en $3$. Se pide el módulo espacial de [G] sobre esos puentes como otra prueba en corona positiva. Por máximo sobre la lista común, ambas funciones tienen en el compacto el mismo módulo superior. Primero se pide una oscilación menor que $d_0/8$ a un radio fijo pequeño. Esto separa las posiciones $X,Y$ en el corte en al menos ese radio. Luego se fijan $d$ y $D$, después la precisión $\lambda$, y se pide una oscilación $\le\min(\lambda,d_0/8)$ a otro radio fijo según esa precisión. Tomando una malla fija suficientemente fina y $\zeta$ suficientemente chico se obtienen las dos posiciones de malla y (Puertos), con holgura para el redondeo de fila.

Así el fallo de la frecuencia para los requisitos **exteriores** es de probabilidad de potencia en la ley ordinaria, permitiendo el intervalo de tiempos de una unidad. La palabra de (Palabra) va dentro de todas las cajas consideradas en el punto marcado. De no cumplirse algún requisito exterior allí, seguiría fallando para una de las celdas candidatas de la separación en la realización con la palabra. Esto prueba la frecuencia bajo $\nu_n$. En particular, el uso de las alturas en los cortes $2$ y $3$ y de las ramas fue sólo en la prueba de la probabilidad ordinaria. No se afirma que esas alturas o las elecciones globales se lean en $\mathcal O_C$.

## 3. Relleno ordinario de la caja

Para $p_0>0$ fijo se puede escoger $L$ sin depender de $W$ de modo que con la frecuencia requerida el siguiente evento tenga probabilidad condicional al menos $1-p_0$ cuando se completa $U_C$ con relojes ordinarios, dado $\mathcal O_C$.

En todo subintervalo de $[-2,2]$ de longitud normalizada $\Delta$, con $\Delta'=\Delta+S^{-1}$, valen (Trayecto) y (Enlace) de [coronas §1](coronas.md) en las coordenadas de la caja, con constantes uniformes en las escalas. En particular todo camino de oscilación transversal $D'$ y premio centrado $U$ en esas unidades satisface
$$
          U\le L(\Delta')^{1/4}(1+|x|)^\xi
                            -k(\Delta')^{-1/3}D',
 \qquad \xi=1/20 ,
 \tag{FondoCaja}
$$
para cualquiera de sus extremos $x$. No se restringe al camino a permanecer en el recinto.

**Prueba.** Para los centros deterministas de §2 y cada celda candidata se usa (Interior) de [coronas §2](coronas.md) al índice $J=3j+k_0$. Ese evento implica las cotas pedidas, con constantes aumentadas por las traslaciones y la comparabilidad de las unidades. Para cada corona $k\le J+1$ de aquella prueba, pedimos
$$
 \mathbb P\{W_k>L_0 2^{(J+2-k)/100}\mid\mathcal O_C\}
                     \le p_0\,2^{-(J+2-k)} .
$$
La suma de los miembros derechos no supera $p_0$. La probabilidad de que falle la desigualdad, por Markov y los momentos de $W_k$, es a lo sumo
$$
             C_m p_0^{-1} L_0^{-m}
                        2^{-(m/100-1)(J+2-k)}
$$
para todo $m$ grande fijo. Para $k$ fijo, cada una de esas probabilidades condicionales, como variable aleatoria, sólo depende de los relojes de la corona $k$ que son exteriores a la caja correspondiente. Es consecuencia de que la partición del Poisson en recintos deterministas da procesos independientes. Se incluye la parte central en $k=0$ como en la prueba citada. Agrupamos para ese $k$ sobre $j$ y las opciones de celda, tomando el mayor $J+2-k$ cuando haya fallo y cero si no. Esta variable mayoriza el número de índices que pueden fallar por $k$. La cota anterior sumada implica que sus momentos exponenciales a cada parámetro prefijado tienden a uno uniformemente al tomar $L_0$ grande, eligiendo antes $m$ suficientemente grande. Estas variables son independientes en $k$ a centro determinista fijo. Con Chernoff y unión sobre centros como en [coronas §2](coronas.md) se obtiene el resultado ordinario y se transfiere por (Palabra). Se usa para cada probabilidad condicional la versión por integración del interior determinista con ley de Poisson ordinaria. La elección de $L$ es uniforme en $W$ fijo, sin imponer simultaneidad para todos los $W$. El requisito transferido es el valor de la probabilidad condicional de (FondoCaja) y (Enlace), medible en el exterior.

## 4. Pruebas exteriores en las franjas de sustitución

Se consideran tres opciones deterministas de fechas de una cantidad fija de losas breves de [premios locales](premios_locales.md) dentro de $[-2,2]$. Los tiempos en opciones diferentes están separados por una distancia fija $\sigma_0>0$ en las unidades de la caja, aun incluyendo las breves duraciones. En cada losa se pueden indicar una cantidad fija de eventos locales $E,G$ de (Premios) con las regiones de los $E$ contenidas en $U_C$. Las listas de geometrías y alturas a probar son deterministas una vez dados $C,S,\rho$. Para consultar las mismas pruebas entre celdas se eligen primero en una celda canónica y se transportan por la traslación del §1. Para una colección finita de alturas se toma la unión, o se redondea antes en una malla finita. En particular la cantidad de pruebas se puede mantener fija al reducir el parámetro $\pi$ de (Premios) y la duración de las losas. Las fechas centrales se pueden fijar antes de esa reducción.

Con la frecuencia requerida, para **al menos dos** de las tres opciones, todas sus pruebas satisfacen
$$
                       \mathbb P(G^c\mid E,\mathcal O_C)\le\sqrt\pi .
 \tag{ExteriorPremio}
$$
Aquí $\pi$ se toma suficientemente pequeño según las fechas y el presupuesto de índices excepcionales. En efecto, para cada centro determinista inicial y candidata de celda, al menos dos opciones tienen todas sus losas a distancia al menos $\sigma_0 S/3$ del tiempo del centro determinista. Para cada prueba en tales opciones la probabilidad ordinaria de fallar (ExteriorPremio) es $\le\sqrt\pi$ por [premios locales §5](premios_locales.md). El evento de fallo sólo requiere el exterior en esa losa. Se usa [coronas §3](coronas.md) para las losas a tiempos positivos y negativos por separado, con márgenes fijos y uniendo sobre el número prefijado de pruebas por índice del centro determinista. Se elige $\pi$ al final para que el costo permita la unión sobre los centros. Se vuelve a transferir sólo la frecuencia del requisito exterior por (Palabra).

La posibilidad de elegir una opción común entre dos cajas se sigue de $2+2>3$. No se requiere unir sobre la posición desconocida de la bifurcación en ningún ensayo condicionado en sus propios relojes.

