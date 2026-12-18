# Tasa de potencia por comparación en la ley de separación

2026-12-15 03:10:34 -0300, Santiago de Chile. **Propuesta para revisión independiente.** Se puede intentar y mantener el empalme de [100] con un salto inicial **fijo** de índices. La propuesta cambia la ley usada en las transiciones a la parte $\Pi$ de (BR12). Con esa ley el coste de que falle la continuación a edad $h$ del empalme es exponencial en $h$ sin factores logarítmicos en $n$. El peso $H^\flat$ se compara una sola vez al final, cuando se ha mantenido el empalme una fracción del número de índices. El factor $(1+L)^2$ de la cuenta de Mecke es entonces admisible.

El resultado propuesto es (BR17) con error $C n^{-\kappa}$ para algún $\kappa>0$, y por consiguiente la comparación de (BR25) con $C\sqrt n\,n^{-\kappa'}$ para algún $\kappa'>0$. Esta ruta no usa (BR8)–(BR11), (BR13)–(BR15) ni (BR22)–(BR24). Se conservan las estimaciones **no localizadas** de masa y filtros de los primeros apartados de `revisiones/browniano.md`. Se presupone el paso de la frecuencia ordinaria a la marcada para la masa total, que requiere (BR7). La conclusión de curvatura por `revisiones/curvatura_browniana.md` §§1–7 sería entonces Hölder en cada compacto interior.

## Datos, leyes y cuantificadores

BD de adhesión lateral clásico, tasa uno en cada sitio de $\mathbb Z$, gradientes de equilibrio minimizante a precio $r$ en un compacto interior, independientes de los relojes posteriores a la entrada. Los grupos de destinos $A,B$ con premios físicos deterministas enteros son los de `revisiones/browniano.md` v1 §1, en $[-n^2,n^2]$ con separación $\ge n^{4/5}$. Se comparan dos experimentos con el mismo $r,n$, permitiendo grupos y premios distintos. Usamos [085 v1 §§2–3], [091 v1 §§1–2], [100 v1 §§1–8], [101 v1 §§1–6], `revisiones/browniano.md` v1 §§1–6, §§8.1–8.2, 9.1, 9.3, 10 y 13, SHA-256 corto `e841a324dc38`. Las fórmulas BR corresponden a dicha copia. El redondeo del eje, la jerarquía de celdas, los recintos de ancho fijo $W$ y el índice $I$ son los de (723)–(724), con la regla común $2^{1-j_-}$ de [100]. Denotamos $N=\log_2 n$ y numeramos los índices de mayor a menor por $0,\ldots,J$, de forma que $J\asymp N$. El volumen $\mathcal V$ es unión de celdas enteras de índice inicial como en (BR12). Escribimos $L=(\log n)^3$.

En el espacio del ambiente y un par marcado $(k,v)$ en $\mathcal V$ tomamos dos medidas **sin normalizar**, con suma en $k$ e integración en $v$,
$$
        dP=\Pi_k(v)\,dv\,d\mathbb P,\qquad
        dM=(\Pi_k(v)+H^\flat_k(v))\,dv\,d\mathbb P.
$$
En esta nota $P$ es una medida, no el precio de una continuación. $M$ es la $\nu$ de (BR12). Denotamos $P^\circ,M^\circ$ sus normalizaciones. Las masas son $P(1)=1+O(n^{-4})$, $M(1)=1+M_{\rm resp}+O(n^{-4})\asymp1$, donde $M_{\rm resp}$ es la masa de respuesta de (BR1)–(BR3). Se usa la variante de cobro ordinaria de §8.1 para $H^\flat$. Se mantienen todos sus filtros, incluida la cota de los gradientes locales. En todo corte de prueba ambas densidades se leen en los datos recortados (727).

El estado en el índice $a$ es $(C,\mathcal O_C)$, celda del ensayo marcado y su exterior. Su información $\mathcal G_a$ aumenta en $a$. Dada la celda determinista $C$, se integra en ella la densidad y se promedian los relojes de $U_C$ con ley ordinaria dado el exterior. Denotamos por $p_C,m_C$ los resultados para $P,M$, respectivamente. Son las densidades de las dos proyecciones de índice $a$ respecto de la suma de las leyes ordinarias de exteriores sobre las celdas de ese índice. Para una restricción adicional $E$ sobre el ambiente o el par escribimos $p_C(E),m_C(E)$. Por Mecke dentro de $U_C$, $p_C$ es la probabilidad ordinaria de separación en $C$ dados los exteriores. En particular
$$
       0\le p_C\le1,\qquad
       p_C\ge p_* \quad \text{si } C\text{ es admisible}.             \tag{TB1}
$$
Para la segunda cota se aplica [100] con dos copias del propio exterior. El ensayo incluye que las separaciones ocurran en las madres. Las marcas en la fila inferior o la siguiente de la separación están dentro de $U_C$.

Con la ley $P^\circ$, desde un estado de masa positiva, la transición a una descendiente $D$ de cualquier nivel menor de escala pondera la revelación ordinaria de $U_C\setminus U_D$ por $p_D/p_C$, sumando sobre $D\subset C$. En efecto se desintegra la integral de $\Pi$ en el par marcado. El nuevo estado conserva el antiguo por anidamiento. Las identidades de transición son las mismas para $M^\circ$ con $m$ en vez de $p$, pero todas las transiciones que acoplaremos son las de $P^\circ$.

Por (736), Mecke para $\Pi$ y (BR7) para $H^\flat$, en ambas leyes normalizadas se tiene para cualquier $\eta>0$ fija pequeña, con las elecciones de [101 §6],
$$
      \Pr\{\#\{a:\ C_a\text{ inadmisible}\}>\eta J\}
                              \le C n^{-\kappa_0}.                  \tag{TB2}
$$
Se reduce la tolerancia inicial para pasar de $J+1$ a $J$. Basta el argumento de `revisiones/exteriores.md` v1 §7, comprobado en `revisiones/control_exteriores.md`. Los cambios de relojes de (BR7) quedan dentro de todos los recintos del ensayo y se usa (736) para todas las candidatas cercanas a la nueva separación. El exponente positivo se escoge antes de la tolerancia del redibujo. En adelante dejamos $\eta<1/100$ fija.

## Una cota condicional con coste logarítmico

Sea $E$ un suceso en el fondo del ensayo y el par de $C$. Si al insertar una de las marcas de pago de $\Pi$ o $H^\flat$ en un ensayo de $E$ se cumple necesariamente $\widehat E$ en la imagen ordinaria, entonces
$$
 \begin{aligned}
       p_C(E)&\le \mathbb P(\widehat E\mid\mathcal O_C),\\
       m_C(E)&\le C_0(1+L)^2\mathbb P(\widehat E\mid\mathcal O_C).
 \end{aligned}                                                       \tag{TB3}
$$
La imagen puede olvidar el par marcado. En particular $m_C\le C_0(1+L)^2$. Es la cuenta de (BR16) hecha **dentro de una celda a exterior fijo**. Todas las inserciones en filas $k$ o $k+1$ a tiempo $v$ dentro de la celda son interiores al recinto y no cambian el exterior ni su entrada inicial. En una única imagen ordinaria los cobros de $\Pi$ corresponden a la separación única, de modo que su número es a lo sumo uno.

En $H^\flat$ las cuatro contribuciones son longitudes de saltos de máximos de clase por [085 §§2–3] con la orientación de (BR12). La elección del precio $z$ se recupera de la integral en $a=z-X$, con jacobiano uno para cada fondo. Al insertar se cambia una fila en $\le1+L$ y los filtros sitúan las ofertas centrales sin traslado a distancia $\le L$ de sus lecturas. Los extremos de los intervalos cobrados quedan, en la imagen, dentro de la banda de ancho $C(1+L)$ bajo la lectura combinada, y $|z-X_{\rm nuevo}|\le C(1+L)$, como en la prueba de (BR16). Para cada uno de los cuatro casos la columna de inserción determina una sola arista. A $z$ fijo se suman por monotonía a lo sumo $C(1+L)$ unidades de longitud en una misma realización de la imagen. Queda un intervalo de precios de longitud $O(1+L)$ en esa misma imagen. Esto da (TB3), punto por punto en los exteriores salvo nulos, sin hacer uso de la ley espacial condicionada de ningún perfil.

Fijemos un índice de observación $b=\lfloor J/2\rfloor$. Para $D$ de índice $b$ definamos
$$
        A_n=C_0(1+L)^2/p_*,\qquad
        f_D=\min(A_n,m_D/p_D)
$$
con función cero en $p_D=0$. Entonces
$$
   \sum_D\int (m_D-f_D p_D)\,d\mathbb P_{\mathcal O_D}
                                   \le C n^{-\kappa_0}.           \tag{TB4}
$$
En efecto, detener en la primera celda admisible a índice $\ge b$. En cada una de esas celdas $m\le A_n p$ por (TB1) y (TB3). La selección de esa primera celda es un suceso de su propio estado, por anidamiento. Al sumar las proyecciones a $b$, la parte de $M$ que alcanza esa parada está dominada por $A_n$ veces la de $P$ sin restringir. La parte restante cuesta $\le C n^{-\kappa_0}$ por (TB2) en $M^\circ$. Es exactamente la cota que basta para (TB4), pues el integrando vale $(m_D-A_n p_D)^+$. Esto cubre también las celdas de $p_D=0$. No se reclama una equivalencia global de las medidas.

## Anillos sucesivos de una hija

Desde una madre $C$ de índice $a$ escribimos $q_h=2^{-h}$ y $D_h$ para la celda de índice $a+h$ del par de ensayo. Sea $H=b-a$. Fijaremos $l$ grande constante, y aquí $H\ge l$. Los intervalos temporales $I_h$ de $U_{D_h}$ son anidados. Para $l\le h<H$ la diferencia $I_h\setminus I_{h+1}$ consta de dos intervalos de longitud entre $3q_h S/4$ y $5q_h S/4$. Se añade como pieza final $I_H$ de longitud $4q_HS$. Los anillos se indexan por la diferencia de índices desde la madre y sus pruebas se miden **siempre en unidades de la madre**, con su centro transversal.

En cada una de las piezas de nivel $h$ se exige en todos sus subintervalos
$$
 U+k_3 q_h^{-\theta}D_{\rm osc}\le q_h^{\theta/2}
       \quad\text{si toda la ruta queda en }|x|\le 2,
                                                                    \tag{TB5}
$$
y hacia cada salida de radio uno un enlace en radio dos con $U\ge-q_h^{\theta/2}$ y $D_{\rm osc}\le q_h^\theta$. Se toman las dos caras de las marcas y $k_3>0$ fijo pequeño. Se puede reducir a $k_3$ la constante $k_2$ de [100 §4] desde el principio. Las pruebas sólo usan los relojes de los intervalos respectivos en radio dos, dentro de $U_C$. Se denota por $F_h$ su fallo. Hasta $h<H$ ese fallo se conoce en el estado de índice $a+h+1$, pues los relojes usados quedaron fuera de $U_{D_{h+1}}$ y la nueva celda identifica todos sus antecesores. Las fechas de fin de piezas son deterministas para cada descendencia posible. No se usa esta visibilidad para la pieza final.

Si ningún $F_h$ ocurre, el techo de cualquier subintervalo de $I_l$ se obtiene partiendo entre piezas. Los diámetros de los trozos cubren el total y los descuentos son al menos $k_3 q_l^{-\theta}$. Para los enlaces se concatena hacia atrás hasta la salida prescrita en radio $1/2$, ya que la suma de oscilaciones es $\le C q_l^\theta\le q_l^{\theta/2}<1/2$ con $l$ grande. El error de premio en ambos cálculos es $\le C q_l^{\theta/2}\le q_l^{\theta/4}$. Son precisamente las dos pruebas de la hija $D_l$ de [100 §4]. La elección de $l$ respeta además $W R_{q_lS}/R$ y el margen de la losa media de [100]. El umbral de $q_h S$ requerido se cumple incluso en la pieza final pues quedan al menos $J-b$ índices hacia escalas menores.

Sea $F_{\ge h}=\bigcup_{s=h}^H F_s$. Dado el exterior de cualquier madre de partida,
$$
       p_C(F_{\ge h})\le C_A 2^{-Ah},\qquad
       m_C(F_{\ge h})\le C_A(1+L)^2 2^{-Ah}                        \tag{TB6}
$$
para cada $A>0$ fijo. En esta estimación se forma $D_s$ a partir de cada par marcado dentro de $C$, incluso si no hay éxito de empalme.

Para verificar (TB6), reforzar (TB5) pidiendo los tres errores divididos por diez y enlaces para salidas de radio $3/2$, aún en radio dos. Para una pieza determinista el fallo cuesta $C_p q_s^p$ a cualquier orden. En (655) de la madre basta $V\le q_s^{-\theta/8}$, $\Delta\le 5 q_s$. El error entonces es $O(q_s^{5\theta/8})$ y, por ambos signos, la oscilación de los enlaces es $O(q_s^{13\theta/8})$. En particular éstos quedan en radio dos para $s$ grande. La estimación ordinaria se mantiene dado el exterior de la madre porque las pruebas están formuladas sólo con los relojes del radio dos, no pidiendo controlar el $V$ de una completación particular.

Los ensayos reforzados implican los ordinarios después de borrar una marca cualquiera. El techo es inmediato por inclusión de listas. Para un enlace que deba cubrir la fecha borrada se enlaza primero desde su cara posterior a la punta de salida y luego hasta ese origen desde el comienzo, terminando en la cara anterior sin usar la marca. La salida intermedia entra en el radio $3/2$ y la suma de los dos errores cabe holgadamente. Esto vale también para una marca en un extremo. Se puede por tanto usar en (TB3) la unión de los fallos reforzados para todas las piezas posibles a niveles $s\ge h$. A nivel $s$ el índice y posición de $D_{s+1}$ determinan las dos piezas, y $D_H$ la última. Por (724) hay $\le C 2^{(1+2\Theta)(s+1)}$ posibilidades. La suma geométrica a $p>A+1+2\Theta$ prueba (TB6).

## Intentos de empalme y conservación de la ley

Partimos de los datos iniciales independientes de las dos leyes $P^\circ$. Hasta el índice $b$ se recorre una historia conjunta de estados con dos modalidades. En todo paso el número de niveles a descender se decide antes del sorteo. Cada marginal de la transición condicionada en la historia conjunta debe ser la transición verdadera en $P^\circ$, sumando los casos de éxito y fracaso. En particular se puede terminar siempre en $b$, completar luego hasta $J$ y recuperar de ese último estado todos los anteriores de una marginal, incluidos los saltados, con su ley correcta. Esto se comprueba aplicando la torre a la esperanza condicionada de cualquier función acotada del estado final de una marginal.

**Inicio de un intento.** En modalidad libre, si falta margen de $l$ índices hasta $b$ o falla la admisibilidad de una de las madres, se desciende un índice con las dos transiciones independientes. Si hay margen y ambas son admisibles, en el índice $a$ se ensaya el empalme de [100]. Se descienden $l$ índices. En su porción de éxito se toma el par de estados de las hijas de la separación común. Esta submedida tiene masa $\ge p_*$ y cada marginal está dominada por la transición de $P^\circ$. En efecto, para una hija determinista, la revelación ordinaria del anillo exterior y el suceso de separación en la hija tienen peso $p_{D_l}$. El peso en la transición verdadera es $p_{D_l}/p_C\ge p_{D_l}$. Se conservan en éxito los datos comunes y se puede guardar un testigo de la preparación de [100]. El resto se completa con el producto normalizado de los dos residuos de igual masa si son no nulos. En esa parte se considera el intento fallido y se vuelve al modo libre.

**Modalidad compartida.** Si el intento sigue activo a edad $h\ge l$, los estados tienen descendientes $D_h$ correspondientes por traslación. Desde el estado de éxito en $D_l$ se revelaron los mismos relojes en $U_{D_l}\setminus U_{D_h}$, y pasaron las pruebas de los anillos $l,\ldots,h-1$. Las dos realizaciones comparten además los relojes de $I_l$ en radio dos de la madre fuera de $U_{D_l}$. En efecto $I_l$ queda en la losa media y esa zona en el recinto compartido de la madre por [100 §4]. Por ello al rellenar $U_{D_h}$ con un Poisson común el evento $F_{\ge h}$ es el mismo en ambas muestras para un mismo par marcado de ensayo. En su complemento pasan las dos pruebas de la hija **original** $D_l$. La sustitución total de $U_{D_l}$ está permitida en [100], ya que una parte fue fijada por los sorteos compartidos y el resto acaba de completarse. La conclusión de (727) da, punto por punto, las mismas dos densidades $\Pi$ y $H^\flat$ para todo ensayo compatible en $D_h$. Los ensayos se entienden sin marca de fondo a su hora, lo cual basta para las integrales.

Si $h<H$ se hace un paso más de descenso. En cada muestra partimos de la medida ordinaria de relleno completo de $U_{D_h}$ y de la suma e integral sobre el par en $D_h$. Se pondera con $\Pi$ y se restringe al complemento de $F_{\ge h}$. Las dos medidas resultantes son **idénticas antes de dividir por la masa**. Denotemos por $b_h$ su masa. Se proyectan a las celdas hijas de un paso y a los relojes en el nuevo anillo, usando el mismo sorteo. Se divide por $\max_i p_{D_h}^{(i)}$. Esta submedida conjunta queda dominada en cada margen por la transición requerida. 
Sólo se conserva la proyección. No se revela un relleno oculto ni se exige en los pasos posteriores que sigan valiendo pruebas distintas de las ya decididas por anillos revelados. En la parte común pasa $F_h^c$ y sigue la modalidad compartida. En el producto normalizado de los restos se registra un intento fallido, de duración $h+1$ desde su inicio, y se vuelve al modo libre. La probabilidad condicional de este fracaso es
$$
       1-\frac{b_h}{\max_i p_{D_h}^{(i)}}
           \le\sum_{i=1,2}
             \frac{p_{D_h}^{(i)}(F_{\ge h})}{p_{D_h}^{(i)}} .        \tag{TB7}
$$
No se requiere que los datos en este paso sean admisibles, ni una cota sobre sus denominadores. Los estados de $p=0$ se descartan por nulidad en ambas marginales.

Para integrar (TB7) desde el comienzo de un intento a índice $a$, se conserva sólo que ha llegado activo a $a+h$. La subley de esos estados en cada marginal queda dominada por la transición de $P^\circ$ desde su madre en $a$. Para comprobarlo se empieza con la subtransición del inicio a $l$ y se itera en los éxitos de un índice, cada una dominada en cada historia por la transición de esa marginal. También se puede integrar la función en (TB7) completando tras el primer fallo por transiciones verdaderas hasta $a+h$ y descartando la contribución de los fallos precedentes. Los anillos se definen por las celdas del par y la madre de inicio, por lo que la función $p_{D_h}(F_{\ge h})$ no necesita conocer el testigo de preparación ni la otra muestra. Es crucial que los eventos se hayan definido para cualquier descendencia en (TB6).

El peso $p_{D_h}/p_C$ de cada estado cancela el denominador de (TB7) y la suma de numeradores integrados da $p_C(F_{\ge h})$. Por (TB1) y (TB6), dado el historial hasta el inicio de un intento, uniformemente en las madres ensayadas,
$$
 \begin{aligned}
   \Pr(\text{fracaso de duración }l)&\le 1-p_*,\\
   \Pr(\text{fracaso de duración }h+1)&\le 2 C_A p_*^{-1}2^{-Ah}
                                          \quad (l\le h<H).
 \end{aligned}                                                       \tag{TB8}
$$
Es una estimación desde el **inicio**, no una afirmación de probabilidad condicional pequeña en cualquier estado intermedio. Cada vez que se desciende compartiendo un anillo se vuelve a realizar la prueba de cola sobre el futuro no revelado. Sólo se necesita que los anillos anteriores hayan pasado en la muestra proyectada.

## Iteración de los intentos

Con los parámetros de [101] y el ancho elegidos, el piso $p_*$ de (735) es independiente de $l$ a partir del umbral fijo de [100]. También lo son las constantes de (TB6) para $l$ suficientemente grande. Se fija $A$ por ejemplo en dos, luego $l$ grande para que la suma de la segunda cota de (TB8) sobre $h\ge l$ sea menor que $p_*/4$. Por continuidad se puede fijar $t>0$ pequeño de manera que
$$
 \mathbb E[\mathbf1_{\{\text{fracaso}\}} e^{t\,\text{duración}}
               \mid\text{historia de inicio}]\le 1-p_*/2 .       \tag{TB9}
$$
Al alcanzar $b$ con intento activo se lo considera no fallido. La estimación usa la rama de fracaso inicial de duración $l$ y la serie convergente de las duraciones posteriores.

Si en $b$ no hay un intento activo de edad al menos $J/8$, fuera de los fallos de frecuencia de (TB2) en las dos marginales hubo a lo sumo $2\eta J+l$ pasos libres sin ensayo, por inadmisibilidad o por falta de margen. Hubo a lo sumo $J/8$ niveles consumidos por el último intento que siga activo. Por tanto la suma de duraciones de los fracasos es $\ge J/4$ para $n$ grande. Para cada $k$ la esperanza del exponencial de $t$ veces la suma de duraciones de los $k$ primeros intentos, restringida a que existan y fracasen los $k$, es $\le(1-p_*/2)^k$ por la torre en las fechas de inicio. No se condiciona para ello en la frecuencia. Sumando en $k$ y aplicando Markov resulta
$$
      \Pr\{\text{no hay intento activo en } b
                   \text{ de edad }\ge J/8\}
                \le C n^{-\kappa_0}+C e^{-tJ/4}.                  \tag{TB10}
$$

## Comparar el peso una sola vez

Al llegar a $b$ con un intento activo desde $a$, sea $h=b-a$. El último anillo a comprobar es la pieza final $I_h$. Si pasa, las dos densidades coinciden en la realización común de los relojes ocultos y del par de ensayo. Así
$$
 \begin{aligned}
  |m_1-m_2|&\le m_1(F_h)+m_2(F_h),\\
  |p_1-p_2|&\le p_1(F_h)+p_2(F_h),
 \end{aligned}
$$
donde los subíndices numeran los dos estados de llegada. Puesto que $m_i(F_h)\ge p_i(F_h)$ y $f_i=\min(A_n,m_i/p_i)$,
$$
 |f_1-f_2|
  \le \frac{|m_1-m_2|+A_n|p_1-p_2|}{\max(p_1,p_2)}
  \le (1+A_n)\sum_{i=1,2}\frac{m_i(F_h)}{p_i}.                    \tag{TB11}
$$
Para la primera desigualdad se cambia el numerador a denominador igual al mayor y luego el denominador. Con $p_1\ge p_2$ el segundo cambio cuesta a lo sumo $A_n(1-p_2/p_1)$ incluso con el recorte.

Para cada posible origen $a$ del intento de edad $h\ge J/8$ se repite la dominación desde su inicio usada en (TB8), ahora en el último índice y con el cociente de (TB11). Si $p_i=0$ en algún dato de la revelación ordinaria, su contribución no se visita, por lo que basta acotar por arriba con el numerador integrado sin esa restricción. El coste resulta $\le C_A(1+A_n)(1+L)^2 2^{-Ah}/p_*$ por (TB6). Se suma sobre $a$. En el resto de las historias se aplica (TB10) y el coste $A_n$. Se obtiene para algún $\kappa_1>0$
$$
             \mathbb E|f_{D_b}^{(1)}-f_{D_b}^{(2)}|
                          \le C n^{-\kappa_1}.                    \tag{TB12}
$$
A diferencia de (TB8), aquí el coste logarítmico sólo se ha pagado al concluir y se absorbe en el fallo de potencia.

## Del acoplamiento a (BR17)

Por (TB4),
$$
       \mathbb E_{P^\circ} f_{D_b}
                   =\lambda+O(n^{-\kappa_0}),\qquad
                 \lambda=M(1)/P(1)\asymp1 .
$$
Se deduce $|\lambda_1-\lambda_2|\le C n^{-\kappa}$ por (TB12) y Jensen, disminuyendo el exponente positivo. Para dos copias de los mismos datos, condicionamos en sus dos estados iniciales, que son independientes y desde los que se conservaron las transiciones marginales de $P^\circ$. Escribimos $\bar f_C=\mathbb E_{P^\circ}(f_{D_b}\mid\mathcal G_0)$. Entonces por dos aplicaciones de Jensen,
$$
       \mathbb E_{P^\circ}|\bar f_C-\lambda|
             \le C n^{-\kappa}.
$$
La proyección de la medida de densidad $f_{D_b}$ respecto de $P$ tiene a índice cero densidad $\bar f_C p_C$ respecto de la suma de las leyes ordinarias de los exteriores. Proyectando (TB4),
$$
     \sum_C\int |m_C-\lambda p_C|\,d\mathbb P_{\mathcal O_C}
             \le C n^{-\kappa}.                                  \tag{TB13}
$$
Es válida incluso en las madres de $p_C=0$. En la ley $M^\circ$ equivale, salvo factores acotados, a
$$
        \mathbb E_{M^\circ}
           |p_C/m_C-\lambda^{-1}|\le C n^{-\kappa}.
$$
En todo estado de masa $m_C=0$ también $p_C=0$. Junto al control de las dos $\lambda$ da (BR17) con la tasa de potencia, para grupos cualesquiera con los mismos parámetros y muestras iniciales independientes. Nunca se usa la martingala de $m_C/p_C$ en la ley $P^\circ$, que podría perder masa en celdas de $p_C=0$.

La comparación de pendientes no interviene en este paso. Se usa el mismo $r$ en las dos listas y las constantes son uniformes en el compacto. Los anillos se someten a pruebas sobre las trayectorias de la regla bilateral y no se precisa que un camino que sale de un recinto no vuelva.

## Respuesta, precios y curvatura

Como $\lambda=1+M_{\rm resp}+O(n^{-4})$, comparando grupos simples a distancias $s,2s$ con $n=s$ y sumando las potencias inversas en los múltiplos diádicos, resulta el límite común $M_\infty(r)$ con error $O(s^{-\kappa})$. El paso desde tamaños arbitrarios se hace comparando con la potencia de dos siguiente, dentro de las mismas restricciones de listas. Los grupos generales se comparan con distancias simples $n$ a parámetro común. Para el resto de (BR18) basta `browniano.md` §9.3, pues los errores ajenos a (BR17) ya eran de potencia. En efecto quitar la losa superior para hacer medible la lectura en $\mathcal G_0$ cuesta $O(2^{j_+}/\sqrt n)$ fuera de colas menores que toda potencia. Se usa (TB13) en la lectura así aproximada. La inserción de la marca de $\Pi$ y el cambio desde el precio de prueba a la oferta de la imagen cuestan $O((1+\log n)/\sqrt n)$ tras (BR4). Por ello (BR18) tiene error
$$
        C(\|\phi\|_\infty+\operatorname{Lip}(\phi))n^{-d_0}
                                                                    \tag{TB14}
$$
para algún $0<d_0<1/4$. El coeficiente es $\chi(r)=2M_\infty(r)-r^2$ en la notación de aquella prueba. Tomando $\phi=1$ y sumando desde uno hasta $n$ en los grupos simples se obtiene la aproximación de la varianza espacial por sitio con error $O(n^{-d_0})$, y $0<\chi_*\le\chi\le\chi^*$ por (559), (606) de [085]–[087] v1.

En la comparación de máximos de `browniano.md` §10 elijamos
$$
     \tau=\min(d_0/20,1/100),\qquad
     |x|\le n^{1+\tau},\qquad b_n=\lceil n^{1-\tau}\rceil,\qquad
     \epsilon=n^{-3\tau}.
$$
Quedan $m\le C n^{2\tau}$ representantes, a distancia entre sí $\gg n^{4/5}$ y sus ubicaciones durante los cambios siguen dentro de $[-n^2,n^2]$. La octava norma en la agrupación da coste normalizado $\le C n^{-\tau/2+2\tau/8}$. La apertura inversa de intervalos de paso fijo y el cambio de ley gaussianos se hacen con los mismos redondeos aleatorios y precios intermedios enteros de §10. Las normas de la densidad normal en la aplicación de (TB14) cuestan $C\epsilon^{-2}n^{-1/2}$, y el cambio de variable de segundo orden cuesta $C\epsilon^{-2}n^{-1}\log n$ por paso en unidades físicas. El número de pasos es $\le Cn^{1+\tau}$. Así la suma normalizada de los costes de (BR21), incluido el cambio de ley de §10.3, es
$$
         C\big(n^{7\tau-d_0}+n^{7\tau-1/2}\log n\big).
$$
Los suavizados y sus redondeos cuestan $C(n^{-\tau}+n^{2\tau-1/2})$, y conservar el tramo residual y reponerlo con normales $C n^{\tau-1/10}$ por (559) y la desigualdad maximal. En consecuencia, uniformemente en premios reales deterministas arbitrarios y listas finitas no vacías del rango indicado,
$$
 \left|\mathbb E\max_x(h_x-h_0+rx+u_x)
       -\mathbb E\max_x(\sqrt{\chi(r)}\,\mathcal W(x)+u_x)\right|
                      \le C\sqrt n\, n^{-\tau/4}.                 \tag{TB15}
$$
$\mathcal W$ es un browniano bilateral estándar anclado en cero. La comparación es también válida para listas y premios independientes con máximos integrables por condicionamiento. Es exactamente (M) de `revisiones/curvatura_browniana.md` §2 en el régimen de potencia con $\omega=\tau/4$ y cualquier $\beta\in(0,1)$. Por los §§3–7 de esa nota, revisados en `revisiones/control_curvatura.md`, se obtendría un módulo Hölder de exponente positivo en cada compacto para $\chi$, $v''$ y $g''$. No se afirma un error de potencia para distancia de Wasserstein de la ley entera en norma uniforme.

## Puntos para la revisión

* El cambio a $P^\circ$ evita que la probabilidad de empalme de un intento se divida por $m_C$. La masa de respuesta interviene en la frecuencia (TB2), en la truncación de la proyección (TB4) y en el coste terminal (TB11).
* En cada paso compartido se vuelve a condicionar en el estado de cada marginal. La porción de éxito se obtiene proyectando una restricción de la ley completa y **se descarta el relleno no observado**. Si se conservara el indicador de éxito como una condición impuesta al futuro real, cambiaría la ley de los pasos siguientes.
* La exponencial de la duración en (TB9) se paga desde el inicio de cada intento con (TB6), usando la visibilidad de un anillo a la vez. Los ensayos de un anillo no requieren independencia de los de otro en la cadena sesgada. La estimación local de Mecke en (TB3) vale antes de seleccionar la descendencia, y la unión de (TB6) paga todas las descendencias posibles del nivel involucrado.

