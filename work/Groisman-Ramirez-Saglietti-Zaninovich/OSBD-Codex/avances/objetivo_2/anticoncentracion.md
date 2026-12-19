# Regularidad vertical de máximos en una losa a densidad fija

**Comparación con la línea del eje.** En [eje, 76, (1)](../../eje/avances/76_traslacion_de_la_hoja.md), del 13 de diciembre de 2026, se controla la variación al trasladar verticalmente la hoja browniana. [Eje, 77, (2)](../../eje/avances/77_cuenta_de_salidas.md) emplea una aproximación que mejora al crecer $\ell$ y sólo se enuncia hasta $\ell^\nu$. A densidad fija $\ell\to1/c$, por lo que ese error no tiende a cero y el horizonte escapa al rango. Aquí damos un sustituto para la probabilidad de intervalos en la salida de un máximo. Empleamos losas independientes, la cola [Derecha](presion.md) y una modificación de la **ley de una caja entera**. No se supone convergencia a una hoja de Airy. A escala discreta una traslación vertical no entera de un premio de extremos fijos incluso puede dar leyes mutuamente singulares.

## 1. Enunciado e insumos

Bajo (CU) en un intervalo abierto, tomamos $\rho$ en un compacto interior $K$, $c=v'(\rho)$ y $v=v(\rho)$. Usamos $B_t=t^{1/3}$, $R_t=t^{2/3}$, y para la altura de un camino desde $i$ a $j$ en tiempo $t$ incluimos el centrado $\rho(j-i)-tv$. Escribimos $\mathcal H_t(i,j)$ para el máximo centrado y mantenemos $-\infty$ si no hay acceso.

Para $D$ fijo se admiten pares deterministas
$$
                 |i|\le D R_T,\qquad |j-cT|\le D R_T,
$$
con precios $b_{ij}\in\mathbb R\cup\{-\infty\}$, al menos uno finito. La variable es
$$
                  M=\max_{i,j}\{\mathcal H_T(i,j)+b_{ij}\}.
$$
Se admiten restricciones de parejas, sin exigir separación de los precios en una suma. Para todo $0<\gamma\le1/2$ (el extremo se trata en §8),
$$
 \boxed{\quad
 \sup_{z\in\mathbb R}\mathbb P(M\in[z,z+h])
          \le C_{K,D,\gamma}\left(\frac{1+h}{T^{1/3}}\right)^\gamma
          \quad(T\ge1,\ h\ge0).
 \quad}
 \tag{Intervalo}
$$
Los precios también pueden ser independientes de los relojes de la losa, en cuyo caso vale condicionalmente en ellos. El máximo se puede trasladar horizontalmente de manera determinista junto con sus pares.

**Cotas de puente.** Usaremos (Sand), (PresionFinal), [F] (Pu), (ParPu) y [presión](presion.md) §§1–5. En toda ampliación interior fija, para duración $s$ grande y destino fijo, el máximo centrado desde orígenes libres tiene momento exponencial acotado a parámetro $a/B_s$, para cada $a>0$ fijo. También para un origen fijo y destinos libres, por la identidad de dos destinos vecinos en (Reflejar), que añade en el centrado a lo sumo $|\rho|$ y un factor dos en el momento. A distancia uno se admite la palabra vacía en el máximo de vecinos y a distancia cero basta el camino vertical reflejado. Para extremos de desplazamiento $cs+O(R_s)$, el déficit centrado con $H^+$ tiene todas las normas fijas $O(B_s)$, con fallo de acceso exponencial. Todas las constantes pueden depender del múltiplo fijo de $R_s$. En los argumentos siguientes se usa el máximo libre con un destino fijo, incluso si se ha seleccionado un camino hasta un punto intermedio.

Para un origen y un destino en esas ventanas, y $1\ll A\le k_0 T^{1/3}$ con $k_0$ suficientemente pequeño, salvo probabilidad $C_q A^{-q}$ para cada $q$ fijo, hay acceso y sus óptimos están en el tubo
$$
                   |x-cu|\le A R_T\qquad (0\le u\le T).
 \tag{Tubo}
$$
Se recuerda la comprobación de [TuboBit](../bit_puente.md) a potencia tres. En un cruce por $i=\lfloor cu\rfloor+\sigma\lceil A R_T\rceil+O(1)$, $\sigma=\pm1$, el valor centrado del tramo final es a lo sumo el máximo centrado de entrada libre al destino a pendiente $\rho-\sigma\theta A R_T/T$, menos $4eA^2 B_T$ para $\theta$ pequeña y cierto $e>0$. Esto se sigue de (CU) y de que el destino está a distancia $\le D R_T$ de $cT$. La nueva pendiente entra en la ampliación. Para una lista finita de tiempos racionales se para hacia atrás al superar ese máximo libre centrado $2eA^2 B_T$. Se extiende desde el origen ganador hasta tiempo $-T$ con desplazamiento característico a la nueva pendiente redondeado y costo $\le C B_T$ con probabilidad condicional $\ge1/2$ por (Pu). El máximo libre en duración $2T$ a la nueva pendiente acota la probabilidad de parada por $C e^{-k A^2}$. Hacia adelante se para si el tramo inicial al cruce supera $eA^2 B_T$. Se prolonga hacia $2T$ a la fila $\lfloor2cT\rfloor+\sigma\lceil A R_T\rceil$, usando (Pu) a desplazamiento característico salvo redondeo y el máximo libre allí. La misma cota controla esa parada. Los horizontes de las dos extensiones son entre $T$ y $2T$ y sus relojes son independientes tras la parada respectiva. Se agotan los racionales. Cualquier salida del tubo visita alguna de las filas de cruce en un tiempo racional, ampliando la tolerancia entera fija por los saltos de a uno. El déficit mayor o igual que $eA^2 B_T$ se cubre por (Pu) a orden arbitrario y el fallo de acceso. Esto demuestra (Tubo).

Para conservar simultáneamente todos los valores de los pares del enunciado basta aplicar (Tubo) a dos pares extremos, del menor origen al menor destino y del mayor al mayor, incluyendo toda la ventana. En el éxito se pueden restringir los óptimos intermedios entre ambos caminos por intercambio en encuentros, eligiendo ordenados los extremos. En detalle, el mínimo y el máximo posición a posición de dos caminos tienen entre ambos el mismo premio total, ya que en cada marca se reordenan los dos pasos y sólo se puede cambiar de orden pasando por un sitio común. Para datos iniciales y finales ordenados los dos caminos reordenados conservan por optimalidad los premios individuales. Esto permite encajar cada óptimo entre los dos extremos sin unir fallos por los pares.


## 2. Una caja y un itinerario

En duración $s$ grande, para $a,b\in\mathbb Z$ usemos celdas de entrada y salida de ancho $R_s$ con coordenadas relativas a la característica en $[a,a+1)$, $[b,b+1)$, respectivamente. Se permite una traslación real común. Sea $U_{ab}$ el máximo de $\mathcal H_s/B_s$ entre ambas. Existen $\lambda,k>0$ uniformes con
$$
           \mathbb E e^{\lambda(U_{ab}+k|b-a|)}\le C.
 \tag{CeldaUna}
$$
En efecto tomamos $\rho'=\rho+\operatorname{sgn}(b-a)/B_s$ y $c'=v'(\rho')$. Cambiar a este centrado da la cota superior del centrado original por el nuevo más $[C-|b-a|]B_s$. Para el nuevo máximo se elige un ganador y se prolonga en una losa independiente de duración $s$ hacia una fila fija a desplazamiento $c's+O(R_s)$ desde toda la celda de salida. Por (Pu) y (ParPu) se pierde a lo sumo $C B_s$ con probabilidad condicional al menos $1/2$. En caso de inaccesibilidad en la primera parte su exponencial vale cero. Usando el momento del máximo libre a esa fila en duración $2s$ se prueba (CeldaUna).

Dividimos $T$ en $m$ losas independientes de duración $s=T/m$ y en cada corte usamos la malla anterior respecto de la misma recta de velocidad $c$. A cada itinerario $a_0,\ldots,a_m$ le corresponden los $U_l=U^{(l)}_{a_{l-1},a_l}$ en sus losas. Con $k$ disminuido, existen $C_0,\lambda_0>0$ tales que salvo probabilidad $C_D e^{-\lambda_0 m}$ para **todo** itinerario que comienza en la ventana inicial
$$
             U_l\le V_l-2k|a_l-a_{l-1}|,\qquad
             \sum_{l=1}^m (V_l-k|a_l-a_{l-1}|)\le C_0m,\qquad
 V_l=(U_l+2k|a_l-a_{l-1}|)^+ .
 \tag{Itinerario}
$$
Por (CeldaUna) las exponenciales de $\lambda V_l$ tienen media uniforme y para cada itinerario son independientes. Se aplica Chernoff y se suman por los $O_D(1+m^{2/3})$ índices iniciales y los incrementos enteros con factor $e^{-\lambda k|a_l-a_{l-1}|}$ por paso. La serie por incremento es finita y se elige $C_0$ grande. Se conserva la penalización en el sumando para que la unión valga incluso con incrementos arbitrarios.


Por (Itinerario), todo camino con premio centrado sin precios $\ge-mB_s$ tiene $\sum_l |a_l-a_{l-1}|\le (C_0+1)m/k$ y después $\sum_l V_l\le (2C_0+1)m$. Para cierto $J$ fijo uniforme en la pendiente al menos $m/2$ de sus pasos satisfacen
$$
                 |a_l-a_{l-1}|\le J,\qquad U_l\le J .
 \tag{Moderado}
$$

Por otra parte, en cada losa y alrededor de cada celda inicial $a$, existe una caja de radio $D_0 R_s$ sobre la recta característica de esa celda tal que con probabilidad al menos $p>0$ se pueden unir **todas** las entradas de la celda a **todas** las salidas con $|b-a|\le J$, con ganancia centrada $\ge(J+1) B_s$ en cada pareja dentro de la caja. Denotamos el suceso creciente por $E_a$. Los caminos no necesitan ser simultáneamente disjuntos. Para verlo sin la restricción a la caja, si fallara la cota positiva uniforme tomaríamos una subsucesión con probabilidad tendiendo a cero. Por traslación y ampliando un margen fijo en ambas puntas, basta cubrir un compacto fijo en las dos coordenadas centradas. En la losa límite cada punto tiene probabilidad positiva de superar $J+3$ por (Derecha) a direcciones próximas. Por continuidad existe un entorno abierto de ese punto en que el ínfimo supera $J+2$ con probabilidad positiva. Se toman entornos con cierres compactos donde valga lo mismo, una subcubierta finita y asociación para imponerlos a la vez. El paso a la malla se hace por convergencia en compactos y acceso simultáneo con fallo exponencial multiplicado por un polinomio. Esto contradice la subsucesión. Finalmente (Tubo) en los extremos, a $D_0$ fijo grande, conserva esta cota reducida por un factor dos dentro de la caja. Todas las afirmaciones valen para $s\ge s_0(K,J)$ suficientemente grande.

## 3. Acoplamiento creciente

Para un evento creciente $E$ de probabilidad $p_E>0$ de una caja acotada de Poisson, la ley $\mathbb P(\cdot\mid E)$ se acopla por encima de la ordinaria, en el orden de inclusión de marcas. Damos una justificación para no exigir continuidad del evento. Por asociación, la ley condicional domina a la original sobre conjuntos crecientes. Para una partición finita en intervalos de las filas, los vectores de conteos recortados a un nivel finito admiten un acoplamiento ordenado por el teorema de flujo máximo o el criterio de Hall con masas. En efecto el vecindario de un conjunto de valores inferiores es su clausura superior y la masa disponible arriba es al menos la masa del conjunto original. Se completan las dos configuraciones con sus leyes condicionales dadas las cuentas. En particiones encajadas de malla tendiendo a cero y recortes tendiendo a infinito se toma un límite de los acoplamientos por tensión de ambas marginales de medidas puntuales en la caja cerrada. Para toda partición fija, las fronteras tienen masa cero bajo ambas leyes, y la desigualdad de los conteos a nivel fijo se preserva al pasar al límite. Así se obtiene la inclusión casi segura.

En cada una de las $m$ losas tomamos al azar una clase de residuos de celdas iniciales, uniforme módulo $b_0>2D_0+4$ fijo e independiente entre losas. En esa clase conservamos las cajas centradas en celdas que tocan el tubo global de radio $A R_T$ del §1, con
$$
              A=C_D m^\epsilon,\qquad 0<\epsilon<1/3.
$$
Condicionalmente en las clases son cajas disjuntas. Se cuenta a lo sumo $C_D m^{5/3+\epsilon}$ cajas en total. En cada una con probabilidad $\tau$ realizamos el acoplamiento anterior con el evento $E_a$ de la caja y en caso contrario dejamos todo igual, de manera independiente entre cajas. La configuración original se puede muestrear antes de las clases, los indicadores de cambio y las variables auxiliares de los acoplamientos. La configuración nueva contiene a la original y su ley condicional en las clases tiene densidad
$$
                     \prod_a(1-\tau+\tau\mathbf1_{E_a}/p_{E_a})
$$
respecto de la original, recorriendo todas las cajas utilizadas, con sus losas respectivas. La segunda norma al cuadrado es a lo sumo $\exp(C m^{5/3+\epsilon}\tau^2)$. Por tanto para $\tau=\tau_0 m^{-5/6-\epsilon/2}$, $0<\tau_0\le1$ fijo, esa ley tiene segunda norma acotada uniformemente.


Para (Intervalo) basta la elección menor $\tau=1/m$. Por Cauchy–Schwarz la distancia en variación a la ley original es entonces $\le C m^{-1/6+\epsilon/2}$, también después de promediar las clases. Para $s\ge s_0$ aumentando $s_0$ si hace falta, $A\le k_0 T^{1/3}$.

## 4. Ganar con una sola sustitución

Restamos el máximo de los precios de todos ellos. Para una pareja que lo alcanza la parte de puente es $\ge-m B_s$ salvo probabilidad $O_{K,D,q}(m^{-q})$ para cada $q$, por (Pu), (ParPu) y acceso. Aquí $m B_s=m^{2/3}B_T$. Por tanto el óptimo global también tiene un premio sin precios $\ge-mB_s$. Por (Tubo) se puede seleccionar en el tubo global y por (Itinerario) tiene al menos $m/2$ pasos moderados, todo salvo probabilidad $O_{K,D,q,\epsilon}(m^{-q})$. La selección es anterior a la elección de clases y cajas. Se fijan los dos extremos de cada uno de esos pasos en su losa.

Condicionalmente en la configuración inicial, en cada paso moderado con probabilidad al menos $1/(b_0m)$ se selecciona su caja de entrada para el acoplamiento con $E_a$, independientemente entre pasos porque pertenecen a losas distintas. En ese caso se asegura una trayectoria mejor por al menos $B_s$ entre los mismos extremos. Se puede conservar el resto del camino, pues se añaden marcas. En consecuencia, con probabilidad condicional al menos $p_0=1-\exp(-1/(2b_0))$, el nuevo máximo $M'$ excede al original en al menos $B_s$. Siempre $M'\ge M$.

Para $h<B_s$, esto implica
$$
 p_0\big[\mathbb P(M\in[z,z+h])-O(m^{-q})\big]
   \le\mathbb P(M\le z+h)-\mathbb P(M'\le z+h)
   \le C m^{-1/6+\epsilon/2} .
$$
Tomamos $m=\lfloor T/(s_1(1+h)^3)\rfloor$, con $s_1>s_0+1$ fijo. Cuando $m<2$ basta la cota trivial. En el resto del rango $s\ge s_0$ y $h<B_s$. Se obtiene (Intervalo) con $\gamma=1/2-3\epsilon/2$. En particular el valor en cualquier punto de una losa límite de [presión](presion.md) §1 tiene ley sin átomos. Para precios continuos fijos de las coordenadas reescaladas en un compacto de pares se aproxima por redes finitas fijas, sin error dependiente de su cardinal en (Intervalo), y se pasa al máximo en el compacto por continuidad. La misma conclusión vale para precios semicontinuos superiores acotados por arriba con algún valor finito, tomando una lista densa en el hipógrafo de valores finitos. El paso a intervalos de la ley límite usa intervalos abiertos algo mayores.


## 5. Módulo común para trayectorias casi óptimas

Usamos coordenada transversal $(x-cu)/R_T$ en tiempo físico $u$. Para $T\ge1$, $\lambda\ge1$, salvo probabilidad $C_D e^{-d\lambda}$, **todo camino** que comience en la ventana de §1 y tenga premio centrado sin precios al menos $-\lambda B_T$ satisface
$$
 |x(u)-x(v)-c(u-v)|\le C_D\lambda R_T
              \left((|u-v|+1)/T\right)^{1/3}\qquad(0\le u,v\le T).
 \tag{ModuloCamino}
$$
Se admite cualquiera de las dos posiciones en un salto, aumentando la constante.

En efecto usamos los niveles diádicos $m=2^l$ hasta que $s=T/m$ queda en $[s_0,2s_0)$. Aumentamos el umbral de (Itinerario) a $C_0(m+\lambda)$, con fallo $\le C_D e^{-k_1(m+\lambda)}$ por la misma suma. En un camino del enunciado se deduce
$$
        \sum |a_j-a_{j-1}|\le C_D(m+\lambda m^{1/3}),
$$
pues su premio total en unidades de $B_s$ es al menos $-\lambda m^{1/3}$. Así los índices están acotados por $C_D(1+\lambda)m$. Por (CeldaUna) y unión sobre los $m$ pasos, los pares en ese rango y los niveles, con fallo $\le C_D e^{-k_2\lambda}$ todos esos premios de celda satisfacen
$$
                U_{ab}\le C_D(\lambda+l)-k|b-a|.
$$
El complemento temporal de cualquier intervalo diádico es unión de a lo sumo dos intervalos por nivel. Sumando sus cotas superiores sin el término negativo se obtiene a lo sumo $C'_D\lambda B_T$ porque $\sum_l (1+l)2^{-l/3}<\infty$. Por tanto en cada intervalo diádico del nivel $l$ recorrido por el camino, el desplazamiento centrado tiene módulo a lo sumo $C_D\lambda 2^{-l/3}R_T$, usando la penalización y $B_s=B_T2^{-l/3}$. En los intervalos más finos la monotonía espacial acota también la oscilación interna por el desplazamiento de las puntas más dos veces su duración. La descomposición de un intervalo arbitrario en diádicos, dejando a lo sumo dos fragmentos del nivel más fino, demuestra (ModuloCamino). Para $T$ acotado se agranda la constante si los extremos están en las dos ventanas. Con sólo la restricción inicial se puede usar la cola de Poisson de la primera llegada a desplazamientos $\gg T$ desde el origen inicial más avanzado, por lo que se mantiene el enunciado de probabilidad.

## 6. Separar varios aspirantes

Este paso adapta el uso de intervalos separados de [eje, 78, §§2–3](../../eje/avances/78_separacion_de_salidas.md), 13 de diciembre de 2026. En lugar de emplear una referencia browniana y una comparación de las leyes de máximos se usa la sustitución de §3, exclusivamente dentro de cada región. La estimación incluye a los casi óptimos del premio con precios a ambos extremos. Las dos puntas de la trayectoria se pueden imponer fijas si se desea observarla en un corte interior.

Fijamos un entero $k\ge2$, un tiempo relativo $a\in[0,1]$, $h\ge0$, $\theta=(1+h)/B_T$, $0<r<r_0$, y pedimos $r^4 T\ge C_1(1+h)^3$ para una constante suficientemente grande. Sea $E_k$ el suceso de que haya $k$ caminos con acceso, de premio con precios al menos $M-h$, que en el corte $aT$ estén a distancias dos a dos $\ge r R_T$. Entonces para cada $q>0$,
$$
 \mathbb P(E_k)\le C_{K,D,k,q} r^q+
      C_{K,D,k}\, r^{-11k/10}
           \left(C_{K,D}\theta^{1/2}r^{-3/2}\right)^{k-1} .
 \tag{Varios}
$$

**Localización.** Normalizamos de nuevo el mejor precio a cero. Con $\lambda=r^{-1/10}$, (Pu) en esa pareja y (ModuloCamino) con $2\lambda$ aseguran, fuera de una probabilidad $O_q(r^q)$, que los candidatos quedan en un compacto transversal de radio $C_D\lambda$ y su coordenada varía en menos de $r/100$ durante la losa de duración $t=r^4T$ a un lado del corte. Elegimos el lado de mayor longitud disponible. Se usa $r^{-1/10}r^{4/3}=o(r)$ y $\theta\le C_1^{-1/3}r^{4/3}$. Partimos el compacto en intervalos de ancho $r/50$, en número $O_D(r^{-11/10})$. Alrededor de cada uno consideramos la franja espacio-temporal de la losa de radio transversal $r/5$ respecto de su centro. Para los $k$ intervalos de $E_k$ las franjas son disjuntas. Cada camino en consideración está en el tercio central de su franja durante toda la losa.

Dividimos ésta a su vez en $m=\lfloor t/[s_2(1+h)^3]\rfloor$ sublosas de duración $s=t/m$, con $s_2$ fijo suficientemente grande, $B_s>3h$, y $C_1\ge2s_2$. Utilizamos de nuevo la malla de ancho $R_s$ respecto de la recta global. Todo candidato tiene premio centrado **sin precios en la losa de duración $t$** al menos $-m B_s$, salvo error rápido en $r$, en el régimen en que el lado derecho de (Varios) es pequeño. Precisamos esto y (Itinerario) sin condicionar en la selección.


Es suficiente considerar $\theta\le r^3$, disminuyendo $r_0$ si hace falta, pues en el otro caso basta la cota trivial. Entonces $m\ge c r^{-5}$ y $m B_s/B_T=m^{2/3}r^{4/3}\ge c r^{-2}$. En la prueba del §5 el premio de cualquier prefijo o sufijo del camino se mayora por $C_D\lambda B_T$ sumando los tramos diádicos completos sin las penalizaciones. Para cubrir también los fragmentos de la última malla se usa que, en cada intervalo final de duración entre $s_0$ y $2s_0$, cualquier segmento en el rango de posiciones del tubo global cobra y avanza a lo sumo $C_D(\lambda+\log(2+T))$ salvo probabilidad $C_D e^{-d\lambda}$. Basta extender verticalmente el segmento dentro de esa celda temporal y usar la cuenta de palabras hacia atrás desde todas las posibles filas terminales. Para una palabra con $j$ decisiones de predecesor la probabilidad de cobrarla en tiempo $2s_0$ es $\mathbb P(\operatorname{Pois}(2s_0)\ge j)$, y hay $2^j$ palabras. El número de sitios y de intervalos es polinómico en $T,\lambda$. Como $\log(2+T)\le C B_T$, se obtiene el mayorante. Restar el prefijo y sufijo al premio del candidato demuestra la cota de la losa.

En (Itinerario) sobre las $m$ sublosas se permite el rango de índices iniciales $|a_0|\le C_D \lambda R_T/R_s+2$. La unión cuesta un factor polinómico en $r^{-1},m$, absorbido por $e^{-\lambda_0m}$. Por tanto todos los candidatos tienen al menos $m/2$ pasos (Moderado). Sólo se necesita que su premio efectivo en cada uno de esos pasos sea $\le J B_s$ y sus celdas estén a distancia de índices $\le J$. Ambas propiedades se pueden leer en el propio camino dentro de la franja.

**Estimación condicional.** Para una lista prefijada de $k$ intervalos separados, revelamos todo excepto los relojes interiores de sus franjas en la losa. Definimos el máximo de cada franja permitiendo todos los caminos que en la losa se mantienen dentro de ella, sin restricciones adicionales antes o después. Estos máximos son independientes condicionalmente en lo revelado. Se puede exigir permanencia en el intervalo en ambos lados de cada salto, con las fronteras incluidas, pues las franjas están separadas. Se revela también la primera franja. Denotamos por $z$ su máximo, que debe ser finito para el evento buscado.

En cada una de las otras franjas es necesario que su máximo sea $\le z+h$ y que haya una trayectoria confinada al tercio central durante la losa, de valor total $\ge z-h$, con al menos $m/2$ pasos de las características indicadas. Es una prueba sólo de esa franja, dados los datos exteriores y $z$. No se condiciona en los éxitos de localización. En el suceso de la prueba se elige tal trayectoria antes de los cambios. Aplicamos §3 sólo a las cajas de la franja que tocan su tercio central por la celda de entrada, ampliando el rango de celdas en dos por los redondeos. Las cajas están íntegramente dentro de la franja porque $R_s/R_T=r^{8/3}m^{-2/3}=o(r)$. En total son a lo sumo $C m (1+r R_T/R_s)\le C m^{5/3}r^{-5/3}$. Con $\tau=1/m$ el producto de densidades da distancia en variación a lo sumo
$$
 C m^{-1/6}r^{-5/6}\le C\theta^{1/2} r^{-3/2}.
$$
Si la suma de los costos cuadráticos excede uno, la misma desigualdad se entiende aumentando $C$ y usando la cota trivial. Con probabilidad condicional al menos $p_0$ la trayectoria elegida mejora por $B_s>2h$, lo cual lleva el máximo de la franja de $\le z+h$ a $>z+h$. El máximo es siempre no decreciente. Así la probabilidad de la prueba está acotada por la distancia de variación dividida por $p_0$, uniformemente en lo revelado. Multiplicamos las $k-1$ cotas condicionales y unimos sobre las listas. Junto con los fallos ya estimados esto prueba (Varios).


## 7. Consecuencias para ganadores y contactos

1. A tiempo prescrito se puede tomar $k=2$, $r=\theta^{1/8}$ cuando $\theta$ es pequeña, con probabilidad de fallo $O(\theta^{3/80})$. En toda la duración se compara con una malla temporal de paso $r^4$ en coordenadas reescaladas y se usa (ModuloCamino) como en §6 para transferir separaciones a mitad de umbral. Ahora basta por ejemplo $r=\theta^{1/16}$, con probabilidad de fallo $O(\theta^{3/160})$. En ambos casos $r^4 T/(1+h)^3$ tiende a infinito. Las elecciones de constantes se modifican si se compara con $r/2$. Así todos los casi óptimos de tolerancia $o(B_T)$ coinciden entre sí a escala transversal macroscópica, en probabilidad, con precios deterministas arbitrarios en las dos ventanas.
2. Para $0<\alpha<5/26$, $r=\theta^\alpha$ y $p$ prefijado, se puede tomar $k=k(\alpha,p)$ de modo que aun sumando la malla temporal el fallo cueste $O(\theta^p)$. En efecto el exponente de $\theta$ crece con $k$ a razón $1/2-(13/5)\alpha>0$. Se toma $q$ grande para el primer término. En particular a cada corte bastan $k$ intervalos de largo $2rR_T$ para cubrir todas las posiciones, con la probabilidad indicada.
3. En toda losa límite, para un precio determinista semicontinuo superior, acotado superiormente y finito en algún punto de un compacto de pares, el par que maximiza el premio con ese precio es casi seguramente único. Para ver esto se toma una lista numerable de puntos de la gráfica cuyos supremos sobre abiertos recuperan los del precio. Se obtiene por una lista densa en el hipógrafo finito y levantando cada precio a su valor real sobre la misma abscisa. En una lista finita se aproxima en la malla, conservando sus precios en unidades de $B_T$. El suceso de dos candidatos a distancia estrictamente mayor que $\epsilon$ en una de las puntas y déficit estrictamente menor que $\delta$ respecto del máximo de esa lista es abierto en los premios, para puntos prefijados. Por Portmanteau y la primera cota, a $\delta$ suficientemente chico según $\epsilon$, su probabilidad en el límite es $\le C\delta^{3/80}$, independiente de la lista. Si hubiera dos máximos separados por más de $\epsilon$, para toda $\delta>0$ el suceso se daría eventualmente en las listas crecientes. Se concluye por Fatou y $\delta\downarrow0$. Se permite precio aleatorio independiente condicionando en él con la medibilidad usual del hipógrafo.
4. Por composición, (Celda) de [presión](presion.md) y losas independientes, para un par fijo de puntas y un corte determinista interior en todo campo límite, el punto de corte óptimo es único casi seguramente. Al fijar la segunda losa se usa su premio al destino como precio sobre los extremos de la primera en cada compacto, reescalando la duración fija de ésta. Los pesos parabólicos permiten unión numerable de los compactos. Se aplica simultáneamente en cortes racionales para ese par. Análogamente para la entrada $X$ de (Evol) y destino fijo hay un solo origen óptimo. Estas pruebas no implican unicidad simultánea para todas las parejas aleatorias de un mismo campo.


## 8. El exponente extremo

Se puede tomar $\gamma=1/2$ en (Intervalo). Volvemos al §4, con las mismas $m,s$, suponiendo $m$ grande y los precios normalizados. El costo del fallo de (Itinerario) o $M<-m B_s$ se descuenta una vez. Elegimos un ganador medible antes de las clases. Por (ModuloCamino) existen $a_0,d_0>0$ tales que
$$
 \mathbb P\left\{\begin{aligned}
 &\text{algún camino desde la ventana sale de }|x-cu|\le A R_T\\
 &\text{y tiene premio centrado sin precios }\ge -a_0 A B_T
 \end{aligned}\right\}
       \le C e^{-d_0 A}
$$
para $A$ suficientemente grande. Basta tomar $\lambda=a_0 A$ en §5. Por (Pu) en la pareja de mejor precio, $\mathbb P(M\le -a_0 A B_T)\le C_q A^{-q}$ para todo $q$ fijo y $A\le 2m^{1/3}$, incluyendo el fallo exponencial de acceso.

En el tubo central de radio $A_0 R_T$ con $A_0$ fijo grande se hace el acoplamiento de §3 con $\tau=1/m$, sin el factor $m^\epsilon$. El argumento de §4 acota por $C m^{-1/6}$ la probabilidad del intervalo pedido en el suceso de que el ganador elegido se quede ahí y se verifiquen los éxitos comunes. Para los demás ganadores separamos coronas según el máximo transversal en unidades de $R_T$, con rangos $(A,2A]$, $A=A_0 2^l\le m^{1/3}$. Lo que queda cuesta $O_q(m^{-q})$ por las dos estimaciones anteriores en $A=m^{1/3}$.

Para cada corona aplicamos el acoplamiento en radio $2A R_T$. La densidad promediada sobre las clases satisface $\|Z_A-1\|_2^2\le \exp(C A m^{-1/3})-1\le C' A m^{-1/3}$. Se conserva una visita a distancia $>A R_T$ excluyendo de las mejoras el paso que contiene un instante de esa visita y los pasos vecinos necesarios si cae en una frontera. Quedan al menos $m/4$ pasos moderados para $m$ grande. Por tanto con probabilidad condicional positiva uniforme se gana más de $h$ conservando una trayectoria que sale del tubo de radio $A R_T$. Las adiciones en otras cajas no invalidan el resto de esa trayectoria.

Sea $w=z+h$. Si $w\ge-a_0 A B_T$, tomamos el evento creciente $F$ de que alguna trayectoria salga de ese tubo y tenga valor con precios $>w$. Si $w<-a_0 A B_T$, tomamos el evento decreciente $F=\{M\le w\}$. En ambos casos, en el evento estudiado de la corona y del intervalo $[z,w]$, el éxito del acoplamiento cambia el indicador. En el resto nunca puede cambiar en sentido contrario. La diferencia de probabilidades en módulo es a lo sumo
$$
        \|Z_A-1\|_2\sqrt{\mathbb P(F)}
                       \le C_q m^{-1/6} A^{1/2-q}.
$$
La suma diádica y la elección de $m$ de §4 demuestran el refuerzo.

