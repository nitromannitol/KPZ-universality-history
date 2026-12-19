# Prolongar un empalme nivel a nivel

## 1. Enunciado y alcance

Sean $r$ determinista en un compacto interior, $n\le n'\le2n$, $N=\log_2 n$. Usamos los mismos destinos, celdas, datos $G_j$, áreas $I$, etiquetas $Z_*$ y leyes $\nu_n,\nu_{n'}$ de [34](../prueba/34_palabra.md), [44](../prueba/44_datos.md) y [49](../prueba/49_masas.md). Esta nota se apoya en (Contacto-local) de [masa local](masa_local.md), (Tres-filas) de [tres filas](tres_filas.md) y los insumos del empalme de 44–50. No se usan (CU), un límite de varianza, (IB) o presión.

Ponemos
$$
   j_0=\lfloor2N/5\rfloor,\quad j_b=\lfloor N/3\rfloor,\quad
   j_1=\lceil(N+1)/4\rceil .
$$
Para cualquier función medible $\varphi$ de $(I,B_{0n})$ a valores en $[0,1]$, usamos
$$
             g_j=\mathbb E_{\nu_n}[\varphi(I,B_{0n})\mid G_j].
$$
La misma función se aplica en el otro tamaño. Para datos iniciales independientes bajo sus respectivas leyes marcadas se tiene, con algún $\epsilon>0$,
$$
      \mathbb E |g_{j_0}^{(1)}-g_{j_0}^{(2)}|\le C n^{-\epsilon}.
      \tag{Etiqueta-potencia}
$$
Las constantes son uniformes en el compacto y en $\varphi$. También daremos la versión para la distancia en variación total de las leyes de las dos etiquetas completas, es decir del par $(I,B_{0n})$ a cada tamaño.

La diferencia con [50](../prueba/50_acoplar.md) es la construcción de **un intento**. Se baja inicialmente una distancia fija $K$. Si comienza el empalme se lo prolonga nivel a nivel mientras las dos muestras sigan compatibles y se controlen las partes exteriores ya reveladas. Si se rompe se puede reintentar desde el nivel de ruptura. Se cobra la longitud total de los intentos fallidos mediante una esperanza exponencial estrictamente menor que uno sobre el suceso de fallo.

## 2. Madres admisibles y frecuencia

Para cada celda $C$ de las escalas del enunciado, escribimos $\mathcal O_C$ por la información exterior a $U_C$, $m_C$ por la masa de 49 y
$$
  w_C=\int_{(u,i-cu)\in C,\ u<0}
     \mathbb E\big[\mathbf1_{\{X_0>0,\ d_n>d_0\}}
             e^{d(m_i+K_i)}\mid\mathcal O_C\big]\,d\#(i)\,du
$$
con $d$ de (Contacto-local) y la misma adaptación al otro tamaño. Se tiene $m_C\le C_0 w_C$ porque $I\le m_i^2$ en el contacto y vale cero fuera. Por (Contacto-local) con la geometría del §5 de esa nota, para todo suceso exterior $A$
$$
              \mathbb E[\mathbf1_A w_C]\le C_1\mathbb P(A)+C_p n^{-p}.
$$
Tomando $A=\{w_C>2C_1\}$ se absorbe el primer término. La suma marcada de estas excepciones en todos los niveles está acotada por $C_p' n^{-p}$ para todo $p>0$. En efecto la integral por celda es $\mathbb E[m_C\mathbf1_A]/M_n$, y como en (Masa-acotada) primero se recorta una ventana polinómica por (Zona-potencia) a la precisión deseada y luego se escoge el orden de la cota individual.

Un dato es admisible si $w_C\le2C_1$ y se satisfacen los requisitos exteriores de (Empalme) con presupuesto $\eta<1/1000$ ajustado al rango común. Para cada lista completa de datos entre $j_0$ y $j_1$, salvo costo $C n^{-\epsilon_0}$, hay a lo sumo $2\eta N$ índices no admisibles, para algún $\epsilon_0>0$.

Comprobamos el último cambio de tasa en [44](../prueba/44_datos.md) siguiendo [la segunda lectura de tres filas, §6.1](../lecturas/tres_filas.md). En las pruebas ordinarias se amplía la lista de celdas de la fila de la separación $(b,s)$ a todas las que esa fila pueda visitar entre $\lfloor s\rfloor$ y $\lfloor s\rfloor+l+1$, $2\le l\le\log n$. A centro entero fijado hay a lo sumo cuatro por índice porque $l+1<S$ y $c(l+1)<d_j$. Sus centros distan a lo sumo $S/2+l+1$ en tiempo y $R/2+l+1$ en transversal. El corte superior $2$ queda todavía al menos $3S/2-1\ge2^j$ después de la separación y el corte $3$ antes de $s+4S$. El margen al presente sigue por (Volumen). En (Cambio-destino) se usa la misma cota inferior de tiempo y los radios se amplían por una constante. Las pruebas de fondo en coronas usan las mismas familias independientes, con un número acotado de candidatas por centro y escala. Para los premios locales por candidata hay aún a lo sumo una opción cerca del centro entero y las dos alejadas usan las mismas bandas de tiempos a distancias comparables a $S$. La unión de los fallos de frecuencia para las candidatas del centro queda por ello de costo $C n^{-\kappa}$ para algún $\kappa>0$ uniforme en $l$.

La ventana de renovación de (Tres-filas) para la marca $(i,u)$ está en cada $U_{C_j}$, pues $l\le\log n$ y los márgenes espaciales y temporales crecen como potencias positivas de $n$. Conserva simultáneamente todos los exteriores y produce $b=i$, $s<u<s+l$. Un fallo de frecuencia bajo el área implica así un mismo evento de llegada ordinaria. En (Tres-filas) tomamos $l=\lfloor a\log n\rfloor$ con $0<a<1$ tan chico que el costo de transferencia $C e^{C'l} n^{-\kappa}$ siga siendo de potencia inversa. El descarte $C e^{-d l}$ también lo es. Se obtuvo la frecuencia indicada.


## 3. Costo del fallo en una descendiente dado el exterior materno

Tomemos una madre $C$ de índice $j$ y una descendiente $D$ de índice $j-l\ge j_1$, $l\ge K$, $q_l=2^{-l}$. Se mide todo en unidades de la madre. Sea $L_D$ la losa temporal de $U_D$, de largo $4q_l$. En el fondo sin inserciones llamemos $\mathcal H_l(D)$ a las dos condiciones siguientes, en **todo subintervalo** de $L_D$.

- Para cualquier camino contenido en $|x|\le2$, con premio centrado $U$ y oscilación $D'$,
$$
                  U+k_2 q_l^{-\theta}D'\le q_l^{\theta/3}.
$$
- Hacia cada fila de salida en $|x|\le1$ hay un camino contenido en $|x|\le2$ con
$$
                   U\ge-q_l^{\theta/3},\qquad D'\le q_l^\theta.
$$

Se usan las dos caras de las marcas y un $k_2>0$ suficientemente chico desde la afirmación de (Techo-hija) en [45](../prueba/45_sustitucion.md). Los ensayos sólo usan relojes en $|x|\le2$ durante $L_D$, dentro de $U_C$. Son medibles por los conos finitos, o usando los tiempos de marcas, sus dos caras y aproximación unilateral por tiempos racionales en los tramos sin marcas. Para el enlace se pueden añadir los tiempos de cruce de las paredes por las filas, deterministas y finitos en el recinto y el intervalo.

En la ley marcada dado $G_j=(C,\mathcal O_C)$, sea $D_l$ la celda del punto a esa profundidad. Para casi todo exterior materno con $w_C\le2C_1$ y $m_C\ge b_0>0$ probaremos
$$
           \nu_n\{\mathcal H_l(D_l)^c\mid G_j\}
                       \le C_{b_0} e^{-d_1 l}.
 \tag{Fallo-condicional}
$$
Los $l$ de esta fórmula están en el rango $K\le l\le j-j_1$ y $K$ puede aumentarse en los argumentos siguientes. La cota vale para cada exterior salvo un nulo y no sólo tras integrar los datos maternos. No se pide una cota tras revelar también el exterior de la hija.

**Costo ordinario.** En el techo pedimos radio tres y el mismo descuento, con término positivo dividido por diez. En el enlace ampliamos el radio de salida a $3/2$, mantenemos la contención en radio dos y dividimos ambas tolerancias por diez. Por (Todos-tramos) y (Conexión) de [24](../prueba/24_tramos.md), salvo costo $C_h q_l^h$ de cada orden fijo, valen esos refuerzos para $D$ fija. En efecto, a duración relativa con redondeo $\le5q_l$ y en posiciones acotadas, pedir el control aleatorio $\le q_l^{-\theta/4}$ da error $O(q_l^{\theta/2})$ y descuento de orden $q_l^{-\theta}$. Para el enlace da oscilación $O(q_l^{3\theta/2})$ sumando las cotas de ambos signos en la salida. La unión $A_l$ de fallos reforzados en cualquier descendiente de esa profundidad es un evento del recinto materno, independiente de $\mathcal O_C$, y por (Hijas) cuesta
$$
                      \mathbb P(A_l)\le C_h q_l^{h-1-2\Theta}.
$$

**Transferencia con los datos maternos fijos.** Descartamos $m_i+K_i>l$ en la masa interior sin normalizar. Por definición de $w_C$ esto cuesta $\le C e^{-d l/2}w_C$. En el resto usamos la contracción y las dos inserciones de [09](../prueba/09_intercambio.md) como en (Niveles-evento) de [49](../prueba/49_masas.md). Los cambios sólo afectan la unidad anterior y el instante del punto, en radio $l+2$ en filas. Todo cae dentro de $U_C$ y en $L_{D_l}$, ya que $l=O(N)$ y las dimensiones de los recintos crecen al menos como una potencia positiva de $n$.

Si tras la operación vale el refuerzo para la misma descendiente, en el original vale $\mathcal H_l(D_l)$. En el techo, el traslado de cobros ordenados de 49, líneas 81–90, a lo sumo extiende una unidad el inicio del subintervalo, mejora el premio salvo $v(r)/B$ y pierde a lo sumo $2c/R$ en la oscilación. Los extras $v(r)/B+2k_2c q_l^{-\theta}/R$ son $O(q_l^\theta)$ porque $B\gtrsim q_l^{-\theta}$ y $R=B^2$. Para el enlace se atraviesa por permanencia la intersección del subintervalo con la unidad modificada, usando los enlaces reforzados en los dos complementos no vacíos. La segunda salida está dentro de radio $1+q_l^\theta/10+c/R<3/2$, y el tramo de permanencia en radio dos. El costo adicional es $\le v(r)/B$ en pérdida y $\le c/R=O(q_l^{2\theta})$ en oscilación. Esto sirve también si un extremo cae en la unidad. En las fronteras se deja toda operación modificada del lado omitido, incluyendo las inserciones. En el original esos bordes son casi seguramente libres de marcas para el punto integrado. Quedan las dos tolerancias pedidas.

Multiplicamos ahora el argumento de (Niveles-evento) en la parte no descartada por cualquier indicador exterior $\mathbf1_E$ de **esta madre fija**. El fallo original implica $E\cap A_l$ en la llegada cuando se tenía $E$. Al sumar los niveles del máximo estricto se puede soltar la restricción al punto dentro de $C$ conservando ese mismo evento de llegada. Así
$$
 \begin{aligned}
 \mathbb E\!\left[\mathbf1_E m_C\,
             \nu_n(\mathcal H_l(D_l)^c\mid G_j=(C,\mathcal O_C))\right]
 &\le C l^3\mathbb P(E)\mathbb P(A_l)
       +C e^{-d l/2}\mathbb E[\mathbf1_E w_C].
 \end{aligned}
$$
La esperanza exterior de la izquierda es ordinaria, con el factor $m_C$ que convierte la probabilidad condicional en masa sin normalizar. La libertad de $E$ prueba la desigualdad puntual entre sus integrandos exteriores. Tomando $h>1+2\Theta$ y usando los dos cortes sobre las masas se obtiene (Fallo-condicional).


## 4. Continuación de una pareja

Dados dos datos admisibles en el índice $j\ge j_b$, se intenta primero la transición a profundidad $K$, que elegiremos grande pero **fija**. Para $n$ grande $j-K\ge j_1$. Por (Porción) de [50](../prueba/50_acoplar.md) podemos elegir un indicador de éxito inicial tal que

- al promediar el indicador cada transición marginal es la verdadera transición marcada,
- la probabilidad de éxito inicial es al menos $p=p_*/(4 C_0 C_1)>0$, reduciendo $p$ si es preciso,
- en ese éxito las dos hijas se corresponden por la traslación de las madres y son las de la separación de una realización exitosa de (Empalme).

En particular $m_C\ge p_*/2$ en ambas madres, por (Separación-interior) con test uno, como en 50. Se retiene la realización exitosa como información auxiliar. Las transiciones verdaderas en pasos sucesivos se calculan únicamente con los datos actuales de cada lista. Si falla el inicio se termina el intento sin éxito.

### Condición que se conserva

Tras el éxito inicial se tiene una pareja a profundidad $l=K$. Para continuar desde una profundidad $l$ se requiere lo siguiente.

1. Las descendientes sucesivas $D_K,\ldots,D_l$ son las mismas por traslación. En el exterior de $U_{D_l}$ los relojes en el intervalo de $D_K$ y radio $W$ de la madre son comunes. Fuera de $U_{D_K}$ cada realización conserva los datos de la realización exitosa original.
2. En los dos intervalos que forman $L_{D_t}\setminus L_{D_{t+1}}$, para cada $K\le t<l$, valen las pruebas de $\mathcal H_t$ restringidas a cada intervalo. Se pide esto sólo en el radio de las pruebas. Toda esa información se halla ya fuera de $U_{D_l}$.

El intervalo de $D_K$ aquí es $L_{D_K}$. Las condiciones valen a profundidad $K$ por (Empalme) y vacío de la segunda lista. Las inclusiones de recintos y de losas son las de (Hijas). En las fronteras temporales deterministas de esas losas no hay marcas, simultáneamente para las celdas numerables, en las leyes ordinarias y en las marcadas.

Dada una pareja así, consideremos cualquier relleno común actual de $U_{D_l}$ en que valga $\mathcal H_l(D_l)$. Las dos pruebas de la **primera hija** $D_K$ de (Empalme) valen en la realización completada. Para el techo cortamos el camino en las porciones anteriores y en el intervalo central. Los premios se suman y la suma de las oscilaciones domina la oscilación total. Los descuentos son al menos $k_2 q_K^{-\theta}$. Para el enlace se atraviesan esas porciones en orden inverso, desde una salida en radio $1/2$. Cada nueva salida está en radio uno y la oscilación total cabe en la tolerancia, pues para $K$ suficientemente grande
$$
          2\sum_{t\ge K} q_t^{\theta/3}\le q_K^{\theta/4},
          \qquad
          2\sum_{t\ge K} q_t^\theta\le q_K^{\theta/2}<1/2 .
$$
Hay a lo sumo dos porciones por profundidad y en cada una se dispuso de la cota para subintervalos. El cambio completo respecto de la realización exitosa original es un único reemplazo común de $U_{D_K}$. Por (Empalme), para todos los puntos de $D_l\subseteq D_K$ se tienen las mismas áreas y los mismos $B_{ab}$, salvo los tiempos nulos. **No** se requiere que la separación de ninguna versión ulterior pase por $D_l$.

### Proyectar sólo un nivel

Denotemos los datos presentes por $G^{(i)}_{j-l}$, sus masas por $m_i'$ y pongamos
$$
        r_i(l)=\nu^{(i)}(\mathcal H_l(D_l)^c\mid G^{(i)}_{j-l}) .
$$
La madre inicial se recupera en cada marginal por la restricción de datos y el índice $j$ del intento. Casi seguramente $0<m_i'<\infty$. Sobre el espacio común de rellenos y puntos en la descendiente, la medida con densidad
$$
                  I^{(i)}\mathbf1_{\mathcal H_l(D_l)}
$$
respecto del relleno ordinario, conteo y tiempo es la misma en las dos marginales, por la condición que se conserva. Su masa es $m'_i(1-r_i(l))$ para ambos $i$. Esta identidad usa que la hija inicial exitosa está antes del presente, dentro de la losa media, por lo que no hay discrepancia en el recorte de tiempo al trasladar. En esta medida coinciden también las etiquetas completas.

Si $j-l>j_1$, dividimos la medida común por $\max(m'_1,m'_2)$ y proyectamos en los **dos** datos de nivel $j-l-1$ que induce el mismo relleno con punto. Sus marginales son dominadas por las verdaderas transiciones de un nivel, y la masa de la submedida es exactamente $1-\max_i r_i(l)$. Completamos con el producto normalizado de los restos cuando se necesite. Si se usa la parte común continuamos, olvidando el interior no revelado. La pareja nueva cumple la primera condición por construcción. También cumple la segunda porque los dos intervalos nuevos están enteramente fuera del recinto que se olvida y las pruebas impuestas en la muestra común incluían todos los subintervalos. Esto explica el uso de la segunda condición. Ninguna regla exige regenerar en el siguiente paso el mismo relleno oculto.

Si se usa el resto finaliza el intento sin éxito, en el nivel ya alcanzado. Si se llega en pareja al nivel $j_1$ el intento tiene éxito definitivo. En este último caso no se hace otra transición. Por la misma submedida común aplicada a las etiquetas completas,
$$
 \big\|\mathcal L_1((I,B_{ab})\mid G^{(1)}_{j_1})
  -\mathcal L_2((I,B_{ab})\mid G^{(2)}_{j_1})\big\|_{\rm TV}
             \le r_1(j-j_1)+r_2(j-j_1),
$$
con la convención de supremo sobre eventos. Los núcleos se definen por integración de densidades y restricciones en espacios borelianos estándar como en 49–50. En el empalme inicial se puede conservar la muestra exitosa simplemente arrastrándola en la submedida de (Porción) antes de proyectar.


## 5. Tiempo gastado sin éxito

**Conservación de las leyes.** En cada paso, dada toda la historia conjunta previa, su longitud está determinada. Es $K$ para un inicio y uno para prolongar o pasar un índice sin intento. Cada nueva marginal tiene la transición verdadera al integrar el indicador de ese paso, incluso al haber retenido los testigos del éxito inicial. Para una función acotada del dato en $j_1$ sus esperanzas condicionales en los datos actuales son martingalas en la historia conjunta, por la torre. Los datos efectivamente visitados no cargan excepciones marginales, por inducción desde los datos de partida usando los núcleos verdaderos y la lista finita de longitudes posibles. Completando siempre hasta $j_1$ se ve que cada marginal final tiene la ley marcada y que su lista reconstruida por restricción tiene la ley de la lista completa, incluidos los índices saltados.

La misma conclusión vale **desde el comienzo de un intento, dada la historia conjunta hasta ese momento**, para cada marginal con su ley condicional original desde la madre. Para comprobarla basta completar con transiciones verdaderas hasta $j_1$ si el intento se rompe, y aplicar la misma martingala con un número de pasos acotado por $j-j_1$. No se condiciona en el éxito inicial, la llegada a una profundidad dada ni el fracaso en ningún indicador futuro.

**Cola de cada intento.** Fijemos esa historia previa a un inicio admisible. La probabilidad de que se rompa en la prolongación de profundidad $l$ a $l+1$ está acotada por la esperanza de $\sum_i r_i(l)$ en las listas completadas. En efecto en caso de llegar siendo pareja el costo condicional es $\max_i r_i(l)$ y el resto de la restricción se descarta. En cada lista completada la torre y (Fallo-condicional) dan
$$
                  \mathbb E\sum_i r_i(l)\le C e^{-d_1 l}
                  \qquad(K\le l\le j-j_1)
$$
desde las madres fijas, usando $b_0=p_*/2$. Con $l=j-j_1$ se obtiene a la vez la cota para el costo en variación total en un éxito definitivo, multiplicado por su indicador.

Sea $L$ el número de niveles consumidos en el intento. En el fallo inicial $L=K$ y al romperse tras una prolongación $L=l+1$. Para $\alpha>0$,
$$
 \mathbb E\left[\mathbf1_{\{\text{intento fallido}\}}e^{\alpha L}
                        \mid\text{historia al comenzar}\right]
   \le (1-p)e^{\alpha K}
                  +C\sum_{l\ge K}e^{-d_1 l}e^{\alpha(l+1)} .
$$
Las constantes $p,C,d_1$ son independientes de $K$ grande. Primero lo fijamos tan grande que el segundo término en $\alpha=0$ sea $\le p/4$. Luego tomamos $0<\alpha<d_1/2$ suficientemente pequeño para que el lado derecho sea $\le1-p/2$. El umbral para $n$ se toma al final. No se ha empleado ninguna esperanza exponencial de la longitud en un éxito.

**Iteración.** Partimos en $j_0$ de datos independientes. Mientras el índice sea $\ge j_b$ iniciamos un intento si ambos datos son admisibles. Si no lo son descendemos una unidad usando transiciones independientes. Después de un intento fallido se vuelve a esta regla en el nivel de llegada. Se deja de intentar al pasar por debajo de $j_b$ y se completa hasta $j_1$. Un intento ya en marcha se prolonga aun después del paso de $j_b$. Un éxito definitivo detiene la construcción en $j_1$.

El producto de los factores $\mathbf1_{\{\text{fallo}\}}e^{\alpha L}$ por intento, con factor uno al pasar un índice sin intentar y después de terminar, tiene esperanza $\le1$ por la torre en cada decisión de inicio. Hay a lo sumo $j_0-j_1+1$ decisiones. Si no hubo éxito y valen las dos frecuencias, los pasos sin intentar previos al cruce de $j_b$ suman a lo sumo $4\eta N$. Así las longitudes de los intentos fallidos suman al menos $j_0-j_b-4\eta N\ge c_0 N$ para algún $c_0>0$. El costo de no tener éxito es por consiguiente
$$
                 C n^{-\epsilon_0}+e^{-\alpha c_0 N}.
$$
No se condicionó la cuenta exponencial en la frecuencia. En éxito definitivo el error esperado en variación total de las leyes de etiquetas en $j_1$, con el indicador correspondiente, cuesta a lo sumo
$$
        \sum_{j=j_b}^{j_0} C e^{-d_1(j-j_1)}\le C' n^{-\epsilon_1}
$$
porque cada nivel es principio de intento a lo sumo una vez. Se paga uno en cualquier falta de éxito.

Para cada dato inicial conjunto las leyes condicionales de las etiquetas por separado se obtienen promediando las leyes condicionales de llegada en $j_1$, por la conservación ya comprobada. La variación total es convexa en el par, y los valores de $(I,B_{ab})$ forman un espacio numerable por la integralidad de las alturas y la fórmula del área. Podemos usar la semisuma de diferencias absolutas. Se concluye
$$
 \mathbb E\big\|\mathcal L_1((I,B_{ab})\mid G^{(1)}_{j_0})
          -\mathcal L_2((I,B_{ab})\mid G^{(2)}_{j_0})\big\|_{\rm TV}
                       \le C n^{-\epsilon}
 \tag{Par-potencia}
$$
y en particular (Etiqueta-potencia).


## 6. Comparación de masas y factorización

Tomando la prueba $Z_*=B_{0n}/(2I)$ de media $v(r)/(2M_n)$ y usando $1\le v(r)$, $1/2\le M_n,M_{n'}\le C$, (Etiqueta-potencia) da
$$
                 |M_n(r)-M_{n'}(r)|\le C n^{-\epsilon}.
$$
Al tomar $n'=n$ y promediar en la segunda muestra inicial independiente se obtiene también
$$
      \mathbb E_{\nu_n}|g_{j_0}-\mathbb E_{\nu_n}Z_*|
                          \le C n^{-\epsilon}.
$$
Para $\Phi$ de [51](../prueba/51_factorizar.md), función Lipschitz acotada de una lista acotada de diferencias centradas de alturas a escala $\sqrt n$ y en radio $A n$, el costo de (Test-exterior) se reduce a $C n^{-\epsilon'}$ con algún $\epsilon'>0$. En efecto, en la misma ventana de 51 el descarte por (Zona-potencia) es de este orden. La unión ordinaria de fallos de alcance y aumentos tiene costo de toda potencia inversa por los momentos allí calculados. En la ventana determinista de volumen $O(n^{A'+3/2})$, basta Cauchy–Schwarz a punto fijo en la integral con peso $I\le m_i^2$, usando (Gradiente), para conservar tal costo. La omisión de la losa en las diferencias divididas por $\sqrt n$ cuesta $O(n^{-1/20})$ en el resto.

La covarianza de $Z_*$ y $\Phi$ bajo $\nu_n$ tiene así una cota de potencia inversa, reemplazando primero $\Phi$ por la prueba exterior y después $Z_*$ por $g_{j_0}$ en la esperanza. Por (Unidad) de [17](../prueba/17_contactos.md), $2M_n\mathbb E_{\nu_n}[Z_*\Phi]=v(r)\mathbb E\Phi+O(n^{-1/2})$. En conclusión, disminuyendo $\epsilon$ si hace falta, se tiene la mejora de (Comparar)
$$
 \begin{aligned}
  |M_n(r)-M_{n'}(r)|&\le C n^{-\epsilon},\\
  \left|\int I_{0n}\Phi\,d\lambda-M_n(r)\mathbb E\Phi\right|
                   &\le C' n^{-\epsilon}.
 \end{aligned}
 \tag{Comparar-potencia}
$$
El argumento de la ley completa en (Par-potencia) retoma la propuesta de [N195 §7](../lecturas/integral_factorizar.md). La prueba de las dos desigualdades de (Comparar-potencia) sólo requiere la etiqueta escalar.

