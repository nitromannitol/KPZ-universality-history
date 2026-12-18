# Comparar sólo respuestas de parejas. Una prueba más corta

2026-12-15 05:19:20 -0300, hora de Santiago, versión 1. Actualización a v2 el 15 de diciembre de 2026. Corregido el sentido del argumento del radio de §6.3 según [el dictamen, §7](control_parejas_simples.md), dejando copia de la v1 en prueba_kpz/historial/v1/revisiones/. Para la vía corta se usa §8. Trabajo en el BD bilateral de adhesión lateral con Poisson independientes unitarios, en equilibrio minimizante, pendiente $r$ en un compacto interior, velocidad $c=v'(r)$. Uso las alturas compensadas de [095 v1 §§1–6](../avances/095_coronas.md), las escalas adaptadas $B=B_S$, $R=B^2$ de [091 v1 §§1–4](../avances/091_tramos.md) y las opciones mínimas en los dos problemas. Las pérdidas de premio están en unidades físicas excepto cuando se indique la división por $B$. Todas las probabilidades son en la ley ordinaria, salvo las medidas marcadas especificadas. Indico expresamente las modificaciones de perfiles. Ninguna de ellas requiere invariancia del perfil modificado.

**Resultado propuesto.** Para obtener (763) se puede omitir íntegra [103 v1 §§1–6](../avances/103_transferencia.md), la aplicación de (751) que la precede y [102 v1 §4](../avances/102_respuesta.md). Se puede además reemplazar [094 v1 §§1–7](../avances/094_estabilidad.md) por una versión cualitativa breve. La primera simplificación es una prueba nueva de frecuencia simultánea para marcas en las que **dos ofertas próximas a ganar conservan clases estrictas distintas**. Sirve incluso para grupos con premios físicos enteros. La restricción a parejas simples permite concentrarse en (763) para $x<y$ sin premios en $[-n^2,n^2]$ con $y-x\ge n^{4/5}$, más (744) sin estimación uniforme para premios reales. Basta para (775), (920), (921) y (927). Es una comparación uniforme para datos deterministas, no una afirmación simultánea en todos los datos.

## 1. Un suceso ordinario para todas las imágenes

Fijemos $D_0$ suficientemente grande en [102] §5. Consideremos a la vez todas las marcas a fecha $u$ en $k$ o $k+1$ para
$$
             n^{2/3}\le -u\le n^{D_0}, \qquad |k|\le n^{D_0+2}.
$$
Ponemos $l=k+1$, $L=(\log n)^3$, $d=3L+3$. En la **cara posterior** usamos los máximos físicos $F,G$ y el perfil $h$ ordinarios, con continuaciones $P,Q$ de fecha estrictamente posterior. Retenemos la marca y la arista cuando
$$
\begin{gathered}
 J_k:\quad P_k,Q_l>-\infty,\qquad P_k+Q_l>P_l+Q_k,\\
 0\le F-h_k-P_k\le d,\qquad 0\le G-h_l-Q_l\le d .
 \tag{PS1}
\end{gathered}
$$
Para cada $\eta>0$ fijo, se pueden elegir los parámetros de [100 v1 §§1–4 y 8](../avances/100_empalme.md) de modo que, salvo un fallo de probabilidad $C n^{-\kappa}$, **cada** par retenido tenga a lo sumo $\eta |I|$ celdas inadmisibles en $I=[N/4,N/3]\cap\mathbb Z$, $N=\log_2 n$. Se usa la celda de $(k,u)$ a cada índice. Los datos de su exterior son los de [101 v1 §§1–6](../avances/101_exteriores.md) en la muestra ordinaria.

### 1.1. Dos alzas

Sea $\Delta=h_k-h_l$. Para (PS1) el intervalo
$$
                    (P_l-P_k,\ Q_l-Q_k)
$$
tiene extremos enteros o infinitos, orden estricto, extremo izquierdo $\le\Delta+d$ y derecho $\ge\Delta-d$. Contiene un semientero $s\in\mathbb Z+1/2$ a distancia $\le d+1$ de $\Delta$. En $u$ subimos $h_l$ en $3(d+2)$ y $h_k$ en $3(d+2)+s-\Delta$, dejando las demás alturas intactas. Entonces los dos nuevos ganadores parten forzosamente de $k,l$ respectivamente. En efecto cada uno supera su viejo máximo, y frente al otro sitio modificado la desigualdad es estricta por $s$. Los dos ganadores $X,Y$ para esta entrada excepcional no pueden encontrarse nunca desde la cara posterior de $u$. Al encontrarse podrían intercambiar continuaciones, contradiciendo $J_k$ por suma. Por pasos unitarios están estrictamente ordenados.

La evolución modificada y sus máximos se distinguen por un sombrero. En una misma ancla, para $t\ge u$,
$$
       0\le\widehat H(t,i)-H(t,i)\le A,\qquad
       0\le \widehat F-F,\ \widehat G-G\le A,\qquad A=6(d+2).
 \tag{PS2}
$$
En la segunda pareja de desigualdades ambas diferencias pertenecen a $[0,A]$. Es la contracción de la evolución común. También para cualquier problema con destino auxiliar. Todo tramo de los dos elegidos tiene déficit ordinario $\le A$ por resta en los extremos. En adelante los dos procesos tienen **los mismos relojes**.

### 1.2. Ensayos permitidos antes de conocer el corte

Usamos [097 v1 §§1–6](../avances/097_cambio.md) con $u$ en el volumen de §1 y el índice $h_*=\lfloor\log_2|u|\rfloor$ de edad. Su (705) se sustituye por las cotas deterministas del volumen. Desde $u$ en adelante, en la prueba de (703) se usa
$$
                D(t)=\widehat F-\widehat H(t,Y_t)-P_t^1(Y_t)
$$
con la convención de premios corregidos de [097] para $P_t^1$. La monotonía, el orden (704) y la separación estricta de $W(t)$ respecto de $Y$ tras un aumento de $D$ se prueban literalmente desde $u$. Basta la consistencia para la entrada indicada y la separación estricta de $X,Y$ ya demostrada.

No se condiciona el Poisson en (PS1) ni en $s$. Para cada centro entero $(k,u_0)$, $u_0=\lfloor u\rfloor$, enumeramos las primeras $\lceil n\rceil$ marcas en las dos columnas de la arista en $[u_0,u_0+1)$. La probabilidad de omitir alguna, aun sumando en todo el volumen polinómico, es menor que cualquier potencia de $1/n$. Para cada rango y para cada
$$
       s=\lfloor\Delta\rfloor+m+1/2,\qquad m\in\mathbb Z,\quad |m|\le d+3
$$
se ensaya el perfil modificado con esa regla. Si falta la marca se toma el ordinario. El rango y $m$ son etiquetas deterministas. A partir de $u_0+1$, el perfil modificado hasta cualquier fecha se conoce por la historia ordinaria hasta ella, sin mirar las ofertas terminales. El control (PS2) vale también para estos ensayos, aumentando $A$ si fuese necesario.

Aplicamos (688)–(689) al perfil ordinario antes de elegir las marcas. En la zona $t\ge u$, (689) pasa al modificado con una unidad adicional a la constante, pues
$$
         \sup_{j\ge N/4} A/B_j=o(1)
$$
por (654). En (691) el déficit ordinario de cada subtramo es a lo sumo el modificado más $A$, así que la localización y los puentes de [097] §4 valen con constantes fijas aumentadas. Las pruebas de [097] §5 en sentido directo usan el perfil **modificado** en la fracción $0.2$, un dato de la historia ya que esa fecha supera $u_0+1$. Por (690) se pueden imponer con potencia de fallo arbitrariamente alta, bastante para toda la familia polinómica anterior. Los ensayos en sentido inverso usan las mismas listas futuras ordinarias. Los de [097] §6 sólo usan relojes. Los presupuestos de excepciones son por etiqueta, con un número fijo de familias de (690) por etiqueta. La elección de etiqueta después de los ensayos es libre.

Así se obtienen (708) con sombreros, (709) y (710) en cada índice regular que lo requiere. En particular un destino auxiliar cuyo ganador modificado coincide con $Y$ en el tramo relevante de [097] §4 conserva la versión auxiliar de (708) en estas unidades. En los recortes de prefijos los cortes de referencia están todos después de $u$. No se prolonga hacia atrás el perfil modificado.


## 2. Quitar las alzas al sumar sobre las franjas

El punto crítico es [098 v1 §§2–4](../avances/098_frecuencia.md). No se puede multiplicar allí el coste por el número de centros ni de entradas. A índices, pesos, retrasos e índice de edad fijados, para cada lista absoluta $(K_j)$ definimos $E$ por la **existencia** de una marca y arista de (PS1), con una etiqueta del §1.2, que realizan esa lista según [098] §2 y pasan la preparación anterior. Cambiamos (713) únicamente en la condición de tamaño, ahora
$$
              1+2A+D_j\le 2^{-w_j}B_j,\qquad D_j=D(u+S_j).
 \tag{PS3}
$$
El aumento estricto hasta $\tau_j$ sigue siendo para $D$ con sombreros. Los candidatos son medibles por la enumeración de §1.2. Para cada éxito basta cualquiera de sus testigos. Las reglas usadas para definir las pruebas amortizadas y para enumerar las listas serán independientes de ese testigo.

### 2.1. El umbral exterior de (714)

En la muestra sin cambios de relojes se computan $V_0,V_1$ de [098] §2 con una sola entrada **ordinaria** desde una fecha determinista anterior a todo, con las prohibiciones de allí. Una ruta ordinaria hasta $k$ a tiempo $u$ seguida de $X$ evita todas las franjas actuales y posteriores. Su valor es $\ge F-A$. También es ordinaria la ruta hasta $l$ y luego por $Y$ hasta $t_+(j)$ y por $W(t_+(j))$ al primer destino. Ésta evita las franjas posteriores y cruza la actual con el mismo testigo central de pasos moderados. Su valor es al menos
$$
              \widehat F-D(t_+(j))-A\ge F-D_j-A .
$$

En particular $F-A\le V_0\le F$ y $V_1\le F\le V_0+A$. Se usa en (674) el umbral exterior $V_0+A$. La distancia del testigo a ese umbral es $\le D_j+2A<B_{s_{w_j}}$ por (PS3) y (710). El suceso relajado que se conserva tras esta deducción no usa la etiqueta, el perfil modificado ni el valor de $D_j$. Como las prohibiciones impiden leer las franjas posteriores, la integración de la última a la primera da exactamente (714) con $\widehat E=\{\mathbb P(E\mid\mathcal O)>0\}$.

### 2.2. Recuperación de (715)

Aplicamos [096 v1 §§5–6](../avances/096_relleno.md) en los reemplazos. Para cada franja se fijaron (699) en la muestra de partida, con la constante elegida para cubrir ambos perfiles, y los requisitos 3 y 4 originales de [096] §5. Los éxitos de los cinco requisitos en los reemplazos conservan la probabilidad condicional $\ge p_*^k$ para $k$ franjas. En el algoritmo de llegada se usa sólo la entrada ordinaria en la fecha común. Resolvemos los dos problemas de [098] §3 sin conocer la ubicación de la franja que se quiere recuperar. Hay dos maneras equivalentes de leer (700). La más directa es aplicar (699)–(701) a la muestra original **con sombreros**.

* En esa muestra el primer problema con prohibiciones sigue teniendo a $X$ como mínimo, por evitación y optimalidad. Desde la banda de salida la continuación mínima al primer grupo coincide desde la fracción $0.8$ con $W(t_+(j))$ por la estabilidad de [097] §5. Por tanto evita las prohibiciones posteriores. Para el segundo problema, el mínimo al destino auxiliar de [098] §3 coincide con $Y$ hasta $0.3$ del siguiente índice, por la estabilidad de prefijos de la entrada modificada. En el último índice se usa directamente $Y$. Así el máximo $F$ que aparece en (700) para cada una de las dos listas es el máximo con sombreros de su propio problema, y la cota inferior sale de (708) en la misma entrada. En particular no hay que pagar un error a escala de la franja siguiente.
* Los datos de continuación desde $t_+(j)$ coinciden en la muestra de llegada y en la original, por las prohibiciones del primer problema y el tiempo de terminación del segundo. El error de la entrada a $t_-(j)$ en la muestra de llegada **sin** alzas respecto de la original **con** alzas queda acotado por
$$
              A+(H_*+14C)\sum_{i'<j\ {\rm elegido}}B_{i'}\le B_j .
$$
Se usa (PS2) y (702) en la evolución ordinaria, eligiendo $H_0$ en (716) para pagar como máximo $B_j/2$ por la suma, y luego $n$ grande para el primer término. Es precisamente la libertad de una unidad de entrada de [096] §6. Así, por (701) los dos nuevos elegidos cobran una misma marca y las dos salidas están en la banda prevista.

Para el último encuentro sólo se usan las continuaciones ya comprobadas. La primera es $W(t_+(j))$ desde $0.8$, estrictamente a la izquierda de $Y$ desde $\tau_j$. El segundo elegido sigue a $Y$ allí en el caso del grupo final. En el caso auxiliar la continuación extrema al segundo grupo desde su salida habría coincidido con $Y$ desde $0.8$. Cortada a la fecha del auxiliar queda a izquierda del sitio auxiliar, de modo que la continuación a éste queda a su derecha por orden. Se conserva (717), con la misma observación del último encuentro en la muestra de llegada. Ni la lista propuesta hasta ese momento ni la observación requieren las alzas. En consecuencia el árbol de enumeración tiene el mismo límite $\prod C_2 2^{l_j}$ y la reintegración de los dos sorteos de [098] §3 da (715) para la existencia en cualquier centro.

### 2.3. Conclusión de frecuencia

En [098] §4 reemplazamos $1+D_j$ por $1+2A+D_j$. La cantidad sumada es constante sobre todos los índices de la misma prueba y es $o(B_j)$ uniformemente desde $N/4$. La elección de grupos de índices consecutivos con $D_j$ constante, el peso ganado desde el primer índice regular del grupo, los retrasos hasta aumento estricto, (718) y la extracción de una clase de índices no cambian. En el extremo de edad se conserva $D(0)=+\infty$. Al sumar (714) y (715) se ha pagado una sola vez la potencia de fallo de la preparación y no se suma en los testigos de $E$. El resultado es (711) para todas las marcas de (PS1) a la vez, con $a=1/4,b=1/3$ y cualquier presupuesto fijo de excepciones. Se usa solamente el cambio de grupo desde $Y$ hacia el primero.

En [101] §3 se obtienen (739) y (740) **ordinarias** con una constante aumentada. Basta que $X,Y$ tengan déficit ordinario $\le A$ y que su oferta al respectivo terminal diste a lo sumo $A$ de la verdadera, por (PS2). Se conserva el módulo de las continuaciones en el compacto mediante la misma losa entre 2 y 3. Para (741) en cambio se usa la identidad exacta con sombreros, en el mismo corte de la cara 2. La diferencia de continuaciones de la izquierda de (741) no depende del perfil. Su cota inferior $\delta$ sigue siendo exacta por (711) y la no negatividad del déficit cruzado inverso para el perfil modificado. El resto de [101] §§2–6 son pruebas ordinarias sobre todos los centros enteros y sus candidatas. No se modifica el perfil en la prueba del salto artificial ni se condicionan los rellenos en (PS1). Se conserva el orden de parámetros, incluyendo la elección de $W$ antes de $H$ y de las listas finales. Esto demuestra la afirmación de §1.

## 3. De la frecuencia simultánea a (763)

En [104 v1 §§1–4](../avances/104_marcadas.md) se conservan el traslado (755), el filtro (756), la lectura de registros y el primer párrafo de §1.2. En §2 se usan las dos igualdades de (757), posponiendo el techo uniforme de $\mathsf M(1)$. Se conserva §3.


Para el fallo de frecuencia en [104] §4, las dos inserciones de $\Pi$ y las cuatro de [085 v1 §§1–2](../avances/085_exterior.md) para $H^\flat$ están en cada recinto del par, dejando sus exteriores intactos. Toda imagen está en (PS1).

* Para $\Pi$ las pérdidas allí son cero, y $J_k$ se sigue de los desempates mínimos, como en [102] §5.
* Para $H^\flat$, el futuro estricto no cambió. Se conserva $J_k$ porque ambas clases son estrictas en las contribuciones a precio genérico. Por (756) antes de insertar las pérdidas ordinarias son $\le L$ y la única altura modificada aumenta en $\le1+L$. Los máximos aumentan a lo sumo en eso y las ofertas antiguas no decrecen. Por tanto ambas pérdidas nuevas son $\le2L+1$.

Aplicamos **una sola vez en todo el volumen** la demostración de (760), sin condicionar, con $\widehat E$ el fallo simultáneo de §1. Para $\Pi$ sólo hay una separación en la imagen. Para $H^\flat$ a precio $z$ fijo se suman en la misma imagen todos los saltos de los dos máximos ordinarios de clase en la banda de largo $C(1+L)$ debajo de $\max(F',G'-z)$. Por caso hay una sola arista compatible por marca, los intervalos cobrados no se solapan para el mismo máximo y la misma historia, y $|z-(G'-F')|\le C(1+L)$. Integrar en precio da
$$
    \mathsf M\{\text{frecuencia mala}\}
       \le C(1+L)^2\,\mathbb P(\widehat E)
       \le C'n^{-\kappa'}
$$
en **masa absoluta**. Sumar simplemente los segundos miembros de (760) para celdas distintas podría perder un factor polinómico. Aquí se ha integrado la suma completa de los saltos mediante Mecke antes de retirar $\widehat E$.

Así valen (761) y (762), pues $\mathsf M\ge\mathsf P$ y $\mathsf P(1)=1+O(n^{-4})$. Aplicamos [105 v1 §§1–5](../avances/105_anillos.md) con $\lambda=\mathsf M(1)/\mathsf P(1)$ exacta como en [control de atajos, §4](control_atajos.md), omitiendo el paso 3 de ese control y usando la cota anterior en su paso 4. Tras la primera comparación de (763), el promedio telescópico por (747) da el techo uniforme de $M$ y la expansión de $\lambda$. Se recuperan las dos comparaciones con potencia, localmente uniforme en $r$. Este orden conserva el uso de (760) condicional en (765). La estimación de §1 no sustituye ese uso local.

Para pasar de aquí a las observables del perfil bastan [106 v1 §§1 y 3](../avances/106_compresibilidad.md) restringidos a distancias simples y [126 v1 §§1–6](../avances/126_vector.md), [127 v1 §§1–4](../avances/127_tasa.md). En [126] §2 **sí** se conserva (744) para premios reales, casi por doquier en precio, con [102] §§1–3 y la aclaración de [126]. Se conserva también el recorte de gradientes ordinarios de [102] §5 donde lo requieren las comparaciones de lecturas de [126] §6. En esta ruta no se necesita (773) para grupos. No estoy suprimiendo afirmaciones adicionales de [107] para quien desee probarlas por separado.


## 4. Segunda reducción independiente. Estabilidad a error arbitrario fijo

En la dependencia de [097] §5 sólo se necesita que el miembro izquierdo de (681) tienda uniformemente a cero al tomar primero $T\to\infty$ y luego $\rho\downarrow0$. Los exponentes positivos de (711) y (763) no requieren una tasa para esa elección de $\rho$. Ofrezco un texto de reemplazo para [094] §§2–7. Mantiene las ventanas fijas y las dos orientaciones de su §1. No afirma la tasa de (681) por esta demostración abreviada.

**Rival.** Para una lista como en (665) de [092 v1 §§2–3](../avances/092_ramas.md), un intervalo fijo interior $[a,b]$ y $C$ fijo, con probabilidad que se hace arbitrariamente próxima a uno no hay un camino de premio $\ge-CB$ en ese intervalo que quede siempre estrictamente de un lado de algún elegido y a distancia $\le dR$ de él, en ambas caras, si $d$ es suficientemente pequeño y luego $T$ grande. Para un rival derecho basta examinar el primer destino de cada grupo por posición en $b$, pues el prefijo es común. Para el izquierdo tomamos el último.

Fijado el destino, integramos por Mecke la lista del elegido, especificando fila inicial y todos sus cobros físicos, incluidos los saltos de pago cero. La tupla fija el camino y se exige en el fondo más la tupla que sea el elegido con esa lista exacta. La igualdad de la cuenta con el indicador se debe a la unicidad de la elección y de sus marcas usadas, integrando tiempos ordenados. Es un requisito decreciente en las marcas del fondo porque al retirarlas el candidato subsiste y se eliminan competidores.

En el caso derecho revelamos el fondo a izquierda y sobre el camino. En la elección, que el destino sea el primero de su grupo se comprueba en lo revelado restringiendo a ese lado las elecciones de destinos menores. Por orden, las accesibles se preservan con sus mínimos o máximos. El rival requiere sólo el fondo derecho, allí es creciente y no usa las marcas de la tupla. Por asociación, el coste adicional es como máximo el de un rival en un fondo fresco. Para estimarlo completamos a la losa entera y usamos $m$ pasos iguales en $[a,b]$, $m$ primero grande fijo. A cada corte la ventana permitida es determinista y tiene diámetro $\le\delta_0 R_{(b-a)T/m}$ para $d$ pequeño por (654). La suma de máximos debe alcanzar $-CB$. Por (663) e independencia esto cuesta $\exp(C'm^\Theta-\kappa m)$. Reintegrando y sumando se multiplica sólo por el número medio de representantes, acotado por (665). Vale lo mismo revelando el lado opuesto para el rival izquierdo.

**Estabilidad.** En la notación de [094] §1 usemos (665)–(666) y su prueba, primero para $f$ y después para $g$ hasta $\beta$ en la ventana de posiciones posibles de $p_z$ ampliada en $R$. Salvo error previo arbitrario, hay acceso, tubos fijos, pisos $-CB$ en todo subtramo y módulo (666) con constante fija, simultáneos para todos los elegidos. Si $q_w\ne q_{w'}$, los dos elegidos de $g$ no se tocan entre $\beta'$ y $\beta$. Por el paso anterior salvo otro error arbitrario se separan por más de $dR$ en el tercio medio, luego uno dista más de $dR/2$ del de $f$.

Por (666), una de una cantidad fija de franjas deterministas de radio $dR/10$ y duración $\zeta T$ fija en unidades macroscópicas, con margen hasta $\beta',\beta$, aísla ese elegido de $g$ en su tercio central, mientras los otros dos la evitan. Basta una malla espacial de paso $dR/100$ y temporal de paso $\zeta T$ suficientemente pequeño.

Para cada franja elegimos desde $f$ imponiendo evitación y retenemos las posiciones $y$ en $\beta$ para las que algún elegido tiene tubo y piso anteriores de allí hasta su destino. La lista es exterior a la franja, contiene $y=p_z$ en el caso aislado y tiene longitud media acotada por la versión con prohibiciones de (665). Llamemos $V_0$ al máximo desde $g$ hasta $y$ evitando la franja y $V_1$ al que permanece en ella durante su losa. El primero es exterior. Redirigimos los dos elegidos de $g$ hasta $y$ desde un corte fijo intermedio entre el fin de la franja y $\beta$. Por (657) para los núcleos desde ese corte y desde la entrada de $g$, salvo otro error arbitrario al reducir $\rho$, las dos rutas redirigidas distan del máximo irrestricto a $y$ a lo sumo $bB/4$, para $b>0$ fijo tan pequeño como se desee. Se usaron sólo los compactos fijos y que $|w-y|,|w'-y|\le\rho R$.

Luego $V_0$ es finito, $V_1\le V_0+bB/4$ y el testigo central alcanza $V_0-bB/4$. El tramo en la franja conserva el piso. Usamos (675) de [093 v1 §§1–3](../avances/093_franja.md) con margen $b$. El fallo de (672) sumado sobre las franjas y las celdas iniciales del tercio central tiende a cero con $b$ por (675), pues $mB_s\ge CB$ y el número de celdas es $O(1+b^{-2})$ por franja. En el resto se aplica (676) dado sólo el exterior, con umbral $V_0+bB/4$, sumando en $y$ y en las franjas. Cuesta $O(b^\gamma)$ a constantes previas fijas por la cota de la longitud media. Se elige primero $d$, luego la malla, después $b$, al final $\rho$ y el umbral de $T$. Todos los errores se hacen arbitrariamente pequeños. Las fracciones en compactos admisibles permiten las mismas elecciones por márgenes uniformes.


## 5. Tercera reducción independiente. Una sola fecha por puerta

**Propuesta.** En el acoplamiento de [100] basta una sola opción determinista de fechas. Se puede suprimir (726), el inciso 4 de admisibilidad, todo [101] §5 con (742) y la separación entre opciones de [100] §§6–8. Se conservan el control condicional (738) y el orden $V_0,W,H$. Para conseguirlo propongo renovar sólo las bandas de radio $r_0$ de las puertas durante sus losas. En las primeras dos puertas se comparten esas bandas entre las dos muestras. En la losa media sigue compartido el recinto entero. Uso [099 v1 §§1–6](../avances/099_premios.md).

### 5.1. Cómo se elige la muestra

Se fijan $s_0,b$ una sola vez dentro de los márgenes de [100] §6, con (730). Se generan las dos referencias ordinarias condicionadas en sus exteriores y las completaciones auxiliares de [100] §6. En particular, en cada completación los relojes dentro del recinto son los de la referencia, y los de fuera son frescos independientes. Cada auxiliar tiene ley ordinaria completa dado el exterior original. Se exigen los éxitos de referencia con las mismas cotas de [100], incluido (655) en la **referencia efectiva** con el $V_0$ del inciso 3, antes de cambiar las puertas. El coste de esas exigencias sigue dando probabilidad de éxito $\ge p_c/2$.

Para cada puerta los radios $r_0$ en las posiciones elegidas están fijados dado el exterior y a distancia macroscópica del borde del recinto. Tomamos $W$ suficientemente grande para que todos estén en $|x|<W/8$, con $W\ge 100$. Se mantiene una lista finita de niveles como en (731). Su tamaño se fija antes de tomar $\pi$ y $\sigma$ pequeños.

Para **cada** pedido prefijado, sobre el auxiliar calculamos la probabilidad de fallo de $G_0$ tras renovar esos radios con Poisson fresco condicionado al éxito de $E$, dados los relojes auxiliares en el resto de la losa. En (719) pedimos $L_1=8$ y la misma tolerancia $\varepsilon_0$. En promedio sobre el auxiliar la probabilidad de fallo es $\le\pi$ porque $E$ usa solamente los radios y el auxiliar es Poisson ordinario. Por Markov y unión finita, salvo probabilidad $C_{\rm lista}\sqrt\pi$ todos los pedidos en las dos muestras tienen esta probabilidad de fallo $\le\sqrt\pi$. Al intersectar con lo anterior queda probabilidad $\ge p_c/4$ para $\pi$ pequeño. Esta operación no exige que el exterior efectivo sea típico para ninguna opción. Se promedia sobre referencias y auxiliares **antes** de condicionar en la selección del pedido o en los éxitos de referencia.

Se sustituyen en todas las referencias efectivas los radios prescritos por relojes ordinarios frescos, sea cual sea el resultado previo. En la verificación del éxito se ponen esos mismos relojes en la completación auxiliar. Las dos primeras puertas comparten los radios, los centros y niveles requeridos por (731) en ambas copias, con las mismas pruebas locales por traslación. Los demás sorteos son independientes. Se conservan las marginales ordinarias. Condicionalmente en los éxitos previos, la probabilidad de los $E$ y $G_0$ pedidos en los auxiliares da en (735) el piso
$$
                 (p_c/4)p_\sigma^{2m+2}
                            (1-2(m+2)\sqrt\pi)>0.
$$
Aquí se condiciona en el mismo $E$ para ambas muestras en una puerta compartida.

### 5.2. Transferir la clasificación al ambiente efectivo

En una losa de puerta, todo camino que queda en $|x|\le W$ pertenece también al auxiliar tras la sustitución. Valen así todas las conclusiones sobre activos, incluida la existencia y la coincidencia de marcas, y el techo (720) para inactivos. Un camino que sale y nunca visita las bandas renovadas subsiste en la referencia efectiva anterior y satisface (720) con $L_1=1$ por (655), pues $\Delta\le2\sigma$ para $S$ grande.

Consideremos entonces un camino que sale de $|x|\le W$ y visita alguna banda. Lo declaramos inactivo. Usamos el nivel $W/2$ de $|x|$ para aislar los tramos interiores que visitan las bandas. Por cada visita retenemos desde el último cruce hacia dentro antes de ella hasta el primero hacia fuera después de ella, usando el borde temporal cuando falta el respectivo cruce. Se cuentan una sola vez los tramos coincidentes. Con trayectoria constante por partes y coordenada afín entre marcas se puede hacer esta partición con finitos tramos. En los saltos se toma la cara apropiada a distancia $\le 1/R$ del nivel asignando el salto de cruce a un tramo contiguo, una sola vez. También se pueden incluir en la parte interior los intervalos sobre el nivel. Cada tramo retenido queda en $|x|\le W/2+1$ y tiene al menos una punta junto a $W/2$ en módulo, pues el camino salió de la caja. Su diámetro $D_i$ es $\ge W/4$. Cada uno de los a lo sumo $M+1$ tramos complementarios, si se retuvieron $M\ge1$, es realizable en la referencia efectiva sin cambios y tiene al menos una punta en módulo $\le W/2+1$.

Prolongamos cada tramo retenido por ambos lados hasta completar su puerta, sólo donde falte duración. En cada punta de prolongación, de módulo $W/2+O(1/R)$, usamos el enlace de (655) en la referencia efectiva, hacia la punta dada para el prefijo y desde ella para el sufijo. Para $\sigma$ suficientemente pequeño con $W,V_0$ fijos, cada enlace tiene premio $\ge-1$ y diámetro $\le1$, por los dos signos de (655). Esto vale incluso para cortes de marca. Los enlaces quedan dentro de $W$, lejos de la intervención. Se obtiene así una ruta completa en el auxiliar **después** del cambio con diámetro $\ge D_i$. Es inactiva por ese diámetro. Por (720) el premio original del tramo satisface
$$
          U_i\le 2+\varepsilon_0(1+W)^\xi-8D_i\le-4D_i .
$$
Es suficiente aumentar $W$ de antemano. Cada tramo complementario en la referencia tiene premio $\le1-4D_i'$ con su propio diámetro por (655) para $\sigma$ pequeño, usando la punta en el compacto. Sumando, $M+1\le 2M$ se absorbe con el descuento de los retenidos. Queda $U\le-D$ porque la suma de diámetros domina el diámetro total. Se obtuvo (720) con $L_1=1$ también en este caso, con ambas puntas exteriores posibles.

La clasificación efectiva satisface por tanto exactamente las cotas que usa [100] §7. En §8 los intercambios entre las marcas comunes se realizan en las bandas de los dos activos y en la losa media compartida. El cambio de una hija y el salto de ensayo están dentro de la media y no alteran ninguna puerta. En [105] §3 sigue compartido el radio dos en la media. No se usa un empalme gratuito de relojes independientes en una franja de solapamiento. La región empleada para las prolongaciones es de la misma referencia efectiva y del mismo auxiliar y nunca se resortea.


## 6. Adenda opcional. Alineación exacta hasta una pérdida de potencia

No hace falta esta adenda para los atajos de §§1–5. Da una consecuencia geométrica más fuerte que el uso de las escaleras en [102] §2 y una prueba alternativa de (744)–(746) con el mismo tipo de potencia. No propongo incluir ambas pruebas en un texto abreviado.

**Enunciado.** Con las alturas físicas de equilibrio $h_i=h_i(-T)$, escribamos $K_i(x)$ para el núcleo físico de $(i,-T)$ a $(x,0)$ y $h_x(0)=\max_i(h_i+K_i(x))$. Hay $\delta,\kappa>0$ y $D,C$ fijos tales que para $T\ge(2+n)^D$, salvo probabilidad $\le CT^{-\kappa}$, ocurre simultáneamente lo siguiente. Si para algún $|x|\le n^2$
$$
                  h_i+K_i(x)\ge h_x(0)-T^\delta ,
$$
entonces para todo $|y|\le n^2$ hay acceso y
$$
                  K_i(y)-K_i(x)=h_y(0)-h_x(0).
 \tag{PS4}
$$
Las constantes son locales uniformes en $r$. Se usa el mismo perfil y las mismas marcas para todos los $i,x,y$. No se introduce una conjetura de curvatura.

### 6.1. Todos los orígenes próximos están en una misma ventana pequeña

Sea $a_0>0$ el de (679) de [093] §§4–5, $b_0=T^{-1/8}$, $\xi_0=a_0/8$, $l=T^{\xi_0}=b_0^{-a_0}$ y $M=T^\nu$ con $0<\nu<\xi_0$ pequeño a determinar. Usamos $0<\delta<1/8$. Fijemos primero $x$.

Por la demostración de (668) en [092] §4, todos los caminos a déficit $\le T^\delta$ desde la entrada de equilibrio comienzan en
$$
              |i-x+cT|\le M R_T
$$
salvo una probabilidad $\le C_p M^{-p}$ para cada $p$ fijo. En esa prueba se compara con el origen más próximo a $x-cT$. Allí sólo se añade $T^\delta/B_T\le1$ al coste en unidades adaptadas, absorbido al sumar desde el primer anillo. Por (559) de [085] §6 con [086 v1 §13](../avances/086_activacion.md), la oscilación de la entrada corregida en dicha ventana cuesta $C_p\sqrt M B_T$ en norma $p$. La oferta del origen de comparación se controla por (622) de [089 v1 §§1–2](../avances/089_fijacion.md) y acceso. Así salvo error menor que cualquier potencia dada de $1/T$ todos los candidatos de interés tienen $Z\ge-C l B_T$.

Aplicamos la prueba de (679) con la entrada de equilibrio restringida a esa ventana, dado $x$. Justifico por qué funciona para el radio creciente. La localización anterior ya dio la cota de premio necesaria en la ley conjunta. Los techos (656) desde la punta terminal fija y desde las $O(M)$ celdas posibles de partida, con umbral $l$ y coste $C(1+M)e^{-c l}$, dan tubo de radio $Cl$ y piso $-Cl B_T$ en todo subtramo. Con $V\le l$ en (655) se obtiene (678) con el mismo $Cl^2$. Los fallos ordinarios se pagan antes de condicionar. Si dos orígenes de interés distaran más de $R_T/l$, con sus óptimos tendríamos los dos testigos de [093] §5 a distancia de premio $b_0$, pues $b_0 B_T\gg T^\delta$. La cantidad de franjas a ensayar en radio $Cl$ y los parámetros del ensayo son exactamente los de ese apartado. Se condiciona sólo en el exterior de cada franja y la entrada, independiente de la losa. Por (672) y (676), como allí, el coste es $\le C b_0^\tau$. En particular hay una potencia de fallo a $x$ fijo.

Finalmente por (667) los mínimos en toda la ventana terminal tienen un mismo origen $i_*$ salvo probabilidad $C n^2/R_T$. Por unión en $x$, para $D$ grande queda salvo fallo de potencia
$$
              |i-i_*|\le T^{-\xi_0}R_T
$$
para toda fila de (PS4).

### 6.2. Una discrepancia generaría dos ofertas estrictas

Fijemos dos sitios terminales $x<y$ de la ventana. Si una fila próxima en cualquiera de ellos no tiene la diferencia de núcleos correcta, favorece estrictamente a uno de ellos al descontar las respectivas alturas finales. Su pérdida al favorecido es $\le T^\delta$, también si el otro es inaccesible. Por cruce con $i_*$ la fila está a izquierda de éste si favorece a $x$, a derecha si favorece a $y$. Junto a $i_*$ da, en el orden espacial, un par $k<l$ con
$$
          K_k(x)+K_l(y)>K_k(y)+K_l(x)
$$
y las dos pérdidas propias $\le T^\delta$. El corte es ahora determinista, $u=-T$, y no se exige una marca.

Apliquemos la prueba de §§1–2 con $N=\log_2 T$, $d=T^\delta$ y $A=6(d+2)$, a índices $aN\le j\le bN$ con
$$
        \max\{3/4,1-\xi_0/(4\Theta)\}<a<b<1.
$$
El rango de preparación llega hasta $\lfloor\log_2 T\rfloor-4$ como antes. En vez de la consulta adyacente ensayamos todos los pares de la caja polinómica con $l-k\le T^{-\xi_0}R_T$. El coste de la preparación por (690) sigue siendo de potencia arbitraria porque se enumeran sólo dos sitios y una diferencia semientera en una lista polinómica. La segunda fila sigue en radio uno del primer centro para todas las escalas, pues
$$
             (l-k)/R_{2^j}\le C T^{-\xi_0+2\Theta(1-a)}=o(1).
$$
Los pasos posteriores sólo usan que ambas filas comienzan en un compacto fijo, la disjunción estricta de sus ramas y $A=o(B_j)$ uniforme. En particular (714), (715) y (718) permanecen iguales. La separación terminal de (705) se usaba para localizar la edad de una marca. Aquí la edad es conocida y $x<y$ da el aumento final $D(0)=+\infty$. Se obtiene (711) salvo probabilidad $O(T^{-\kappa_1})$ para el par terminal dado, simultáneamente para todos los pares iniciales, pidiendo menos de un cuarto de los índices como excepciones.

### 6.3. Una cota incompatible para el cambio de grupo

Sea $t=-T+2^j$ y $s=-t\asymp T$. En cada índice regular el ganador $Y$ de la entrada modificada al segundo terminal tiene déficit ordinario $\le A$. Por (691) con punta en la fila $l$ queda en un compacto de ese centro, de modo que
$$
                  |Y_t-x+cs|\le C M R_T
$$
por §6.1 y $|y-x|\le2n^2$. No se exige $D(t)\le B_j$ para localizar $Y$.

Para cada sitio determinista $z$ en ese último rango tomamos $r'$ con $c(r')=(x-z)/s$. Explicito las comparaciones de [088 v1 §6](../avances/088_duplicacion.md). Puesto que la variación de velocidad es $\le CM U(r,1/B_T)$, por (619)
$$
         |r'-r|\le C M^{1/\alpha}/B_T,\qquad
         B_s(r')\ge c_1 M^{-P}B_T .
$$
En efecto el primer radio multiplicado por una constante grande da suficiente variación en ambas direcciones y tiende a cero para $\nu$ pequeño. Para obtener la segunda desigualdad **ampliamos** el radio. Sea $h_+=(2+2CM^{1/\alpha})/B_T$. El intervalo de centro $r'$ y radio $h_+$ contiene el de centro $r$ y radio $1/B_T$. Los precios están en un compacto ampliado y $h_+\to0$ al elegir $\nu$ pequeño. Dado que $s\ge T/2$,
$$
           s h_+^2 U(r',h_+)\ge (s/T)(2+2CM^{1/\alpha})^2\ge2.
$$
Por monotonía en el radio, $h_s(r')\le h_+$ y $B_s(r')\ge B_T/(2+2CM^{1/\alpha})$. Tomamos $\nu$ tan pequeño, y después $D$ tan grande, que $2n^2\le B_s(r')^2$ y $2n^2|r'-r|\le1$.

Por (625) en $r'$, acceso interior y unión sobre la caja polinómica, salvo error menor que cualquier potencia prefijada se tiene
$$
 \left|K_{t,0}(z,y)-K_{t,0}(z,x)+r(y-x)\right|
         \le 1+C n T^{1/20}
$$
en todos esos $z,t,x,y$. Cada estimación en norma de orden $p$ para la diferencia corregida al precio móvil cuesta $C_p n$ antes de la unión. La misma cota para $|h_y(0)-h_x(0)+r(y-x)|$ resulta de (559). Por tanto en cada índice regular
$$
 \begin{aligned}
       D(t)&=\widehat F-\widehat G+
               K_{t,0}(Y_t,y)-K_{t,0}(Y_t,x)\\
            &\le 2A+2+C n T^{1/20}=o(B_j)
 \end{aligned}
$$
por $B_j\ge c_2 T^{a/4}$ y $D$ grande. Las alturas $\widehat F,\widehat G$ son los máximos físicos, por lo que las correcciones de los dos términos se cancelan. Los índices regulares se pidieron con menos de un cuarto de excepciones en el intervalo. Esto contradice §6.2. Las constantes de la potencia a pareja terminal fija se eligieron con una caja polinómica fija en $T$ antes de exigir $n\le T^{1/D}$. Podemos sumar en las $O(n^4)$ parejas tomando $D$ mayor. Queda demostrado (PS4) con algún $\kappa>0$.


### 6.4. Centrado por traslaciones, sin segunda entrada

Como en [102] §§1–3 sean $F,G$ dos máximos terminales con premios físicos deterministas reales en la ventana. Escribimos $F_m,G_m,X_m=G_m-F_m$ para la misma consulta sobre idénticos relojes desde la entrada $h_{i+m}$ a edad $T$. Así $X=X_0$ y $D$ de (745) corresponde ahora a $D_0$ en $D_m=G_{m+1}-G_m$. Fijemos $p_T=\lfloor T^\delta\rfloor$. Sea
$$
         U=\max_{i,\ 0\le m\le p_T}|h_{i+m}-h_i+rm|
$$
en las filas $i$ con algún acceso. Para toda norma fija $\|U\|_p\le C_p\sqrt{p_T}\log T$. Se condiciona en los conos de los terminales, independientes del perfil. Por (559) hay cola exponencial para cada oscilación dividida por $\sqrt{p_T}$ y el número medio de filas es polinómico por los conos. La misma unión da una excepción menor que cualquier potencia prefijada al pedir $4U\le T^\delta$. Para
$$
              V=1+\max_{i,\ 0\le m<p_T}|h_{i+m+1}-h_{i+m}|
$$
se obtiene $\|V\|_p\le C_p\log T$ y también $4V\le T^\delta$ fuera de tal excepción.

Un ganador trasladado al destino que realiza su grupo tiene déficit en la lectura original de ese destino $\le2U$ por comparación, pues $-rm$ es común a todas sus ofertas. Por (PS4) su fila realiza las diferencias correctas en **todas** las consultas individuales. Luego $X_m=X$ simultáneamente para todo $m\le p_T$ en el éxito.
 En efecto la ganancia del cambio de entrada en una fila ganadora para un destino es realizable en todos los demás con exactamente esa misma ganancia respecto de sus alturas originales. Tomando máximos, todas las alturas finales cambian en una constante común. Las hipótesis suficientes para la anulación del primer miembro de (745) se tienen igualmente por (PS4) cuando $4V\le T^\delta$. Fuera del éxito la integral del error de (745) se domina por $8V^2$.

Por estacionariedad espacial de los gradientes a $-T$, a precio fijo se tiene
$$
 \mathbb E[(D_0+r)\mathbf1_{\{X>z\}}]
      =\frac1{p_T}\sum_{m=0}^{p_T-1}
                \mathbb E[(D_m+r)\mathbf1_{\{X_m>z\}}].
$$
En la derecha reemplacemos $X_m$ por $X$. El error integrado en $z$ está acotado por
$$
       \frac1{p_T}\sum_m
       \mathbb E[(V+|r|)|X_m-X|\mathbf1_{\rm fallo}]
                       \le C n(\log T) T^{-\kappa/2}
$$
por Hölder, usando las normas cuartas y reduciendo $\kappa$ si hace falta. En efecto todos los $X_m$ tienen la misma ley que $X$, y tras restar
$$
           a=\max_{y\in B}(b_y-ry)-\max_{x\in A}(a_x-rx)
$$
sus normas cuartas son $O(n)$ por (559).
 Hecho el reemplazo queda el producto del indicador de $X>z$ por $(G_{p_T}-G+rp_T)/p_T$ en esperanza. Este último factor tiene media cero, de nuevo por estacionariedad espacial en el corte y $\mathbb E[h_{p_T}-h_0]=-rp_T$. Podemos restar al indicador el de $a>z$ y acotar la norma en $L^1(dz)$ de la esperanza resultante por
$$
          p_T^{-1}\mathbb E[U |X-a|]
                    \le C n (\log T)/\sqrt{p_T}.
$$
Con el error de (745), cuyo promedio es $O((\log T)^2 T^{-\kappa/2})$, esto da el envío a edad infinita y (746) con potencia, uniformemente en los premios aun si son reales. El paso a casi todo precio y el término triangular de (747) se conservan como en [102] §3.

**Alcance editorial.** La demostración de §6 no necesita la tasa cuantitativa de (681). Sigue usando (679) de [093] para la regularidad a distancia de premio pequeña. El orden lógico si se la incluye es [093]–[098] con los cambios de §§1–2, luego §6, después las partes restantes de [102] y finalmente §§3 y [105]. No se realimentan (744) o (763) en (PS4). En particular [087] sigue presente en los insumos de escalas adaptadas aun cuando esta ruta quite el uso directo de (604) en la alineación.


## 7. Inserciones mínimas en el texto si se prioriza la longitud

Para reducir páginas usaría sólo el bloque que sigue en lugar de §§1–3 de este informe, el §4 como reemplazo del argumento cuantitativo de [094], y la eliminación de [102] §4 de [control de atajos](control_atajos.md). Dejaría §§5–6 como alternativas. Las secciones sustituidas de [094] y [102] y la nota [103] miden juntas unos 35,6 kB en las fuentes v1. Al integrar unos 5 kB de §4 y unos 4 kB de modificaciones, el ahorro directo ronda 26 kB sobre 216 kB de [093]–[105], antes de acortar introducciones y formularios. El ahorro se logra sobre todo al agrupar los dos muestreos, no por escribir dos máximos con un único destino cada uno.

**[097], antes de la preparación.** En lugar de la sola separación verdadera, exigiremos simultáneamente la conclusión para toda marca de $k$ o $l=k+1$ en el volumen polinómico de edades $[n^{2/3},n^{D_0}]$, $|k|\le n^{D_0+2}$, que en su cara posterior tenga $P_k+Q_l>P_l+Q_k$ y pérdidas propias de $k,l$ a lo sumo $d=3(\log n)^3+3$. Con $\Delta=h_k-h_l$, el intervalo $(P_l-P_k,Q_l-Q_k)$ de extremos enteros o infinitos contiene un semientero $s$ con $|s-\Delta|\le d+1$ por las pérdidas. En esa cara subamos $h_l$ en $3(d+2)$ y $h_k$ en $3(d+2)+s-\Delta$. Los ganadores desde esta entrada parten forzosamente de $k,l$ y nunca se encuentran por la desigualdad estricta. 
Se usan en (703) y en adelante el perfil y máximos modificados, distintos de los reales en $[0,A]$, $A=6(d+2)$ por contracción. El volumen reemplaza (705). En cada centro entero ensayamos las primeras $\lceil n\rceil$ marcas de esas dos columnas en la unidad siguiente y $s=\lfloor\Delta\rfloor+m+1/2$, $|m|\le d+3$, con $m$ entero. La probabilidad de omitir alguna es superpolinómicamente pequeña. Cada entrada modificada a fracción $0.2$ se conoce por la historia hasta allí, por lo que (690) permite la unión sobre las etiquetas polinómicas para las pruebas directas. Las inversas y las de relojes no cambian. (689) y los déficits para (691) sólo varían en $\le A=o(B_j)$.

**[098].** Para $E$ de cada lista absoluta pedimos la existencia de uno de esos testigos y sustituimos $1+D_j$ por $1+2A+D_j$ en (713) y §4. En (714) se computan $V_0,V_1$ con entrada ordinaria. Si $F$ es el máximo ordinario al primer destino, las rutas por $X$ y por $Y$ seguido de $W$ pierden al retirar las alzas a lo sumo $A$, pudiendo anteponer el acceso ordinario a su fila en la marca. Luego $F-A\le V_0\le F$, $V_1\le F\le V_0+A$ y el testigo central alcanza $F-D_j-A$. Se usa el umbral exterior $V_0+A$ en (674). La prueba relajada ya no requiere conocer el testigo.

En (715) la enumeración usa la entrada ordinaria en la muestra de llegada. Se verifican (699) y (700) en la muestra de partida modificada, incluido el destino auxiliar por la estabilidad de prefijos de esa misma entrada. Las continuaciones no dependen de las alzas. En (716) se toma $H_0$ para que la suma cueste $B_j/2$ y se añade $A\le B_j/2$ por retirar las alzas. Luego (701) y el último encuentro dan la misma enumeración sin preguntar qué entrada se utilizó. El cambio en el sumando constante de (713) no afecta (718) ni la selección, pues $1+2A=o(B_j)$.

**[101] y [104].** Se deducen (739) y (740) para el perfil ordinario con las dos rutas de pérdida $\le A$. Usar en (741) la identidad exacta para el modificado, pues el miembro izquierdo sólo lee continuaciones. Los demás ensayos son ordinarios. La frecuencia obtenida es simultánea para todas las marcas indicadas. Toda imagen de las inserciones de (760) es tal marca. Para la separación es inmediato por el desempate mínimo. Para la respuesta las clases estrictas dan la desigualdad de núcleos y (756) deja pérdidas posteriores $\le2L+1$ porque la altura aumenta en $\le L+1$. Se mantienen los exteriores de la arista a todas las escalas. Para (761) aplicamos la demostración de (760) **en el volumen entero de una vez**, sin condicionar, reteniendo como evento de imagen el fallo de frecuencia simultánea. La unicidad de la separación y la suma de saltos de los dos máximos en la banda de altura y precio en la misma muestra dan un coste absoluto $\le C(1+L)^2 n^{-\kappa}$. Se continúa por (762) y [105] con la razón exacta, posponiendo su techo uniforme al promedio telescópico posterior a (763).


## 8. Corrección de prioridad. Escaleras breves con tasa lineal

La adenda de §6 no es necesaria siquiera para obtener (PS4). Al reexaminar [102] §2, basta en sus propias cotas sustituir $m$ por $\lceil T^\delta\rceil$ con $0<\delta<1/10$. Más útil aún, la prueba siguiente mejora esas cotas y acorta el texto. Es la versión que propongo integrar, conservando la comparación por cruces al final de [102] §2 y su §3.

Sea $K'$ un compacto interior ampliado con margen sobre el compacto de pendientes iniciales. Pongamos $b=\inf_{r'\in K'} B_T(r')$, de modo que $b\ge c_0 T^{1/4}$ para $T$ grande. Para cualquier intervalo terminal de $m+1$ sitios y $z\ge0$, la probabilidad de que falle (PS4) a déficit $z$ para alguna fila y alguna pareja de ese intervalo está acotada por
$$
                   C m (1+z)/b,\qquad m\ge1 .
 \tag{PS5}
$$
Después de (782) de [108 v1 §1](../avances/108_curvatura.md) vale $b\asymp T^{1/3}$ por (620), sin precisar ese insumo para (PS5).

**Prueba.** Tomamos $a=\lceil z\rceil+2$, $L=\lfloor b\rfloor$. Si $a/L$ supera el margen entre los compactos la cota es trivial aumentando $C$. Con un signo por vez, a edad $T$ comparamos en la misma losa
$$
       H_i,\qquad H_i^*=H_i\pm ai/L,\qquad
       H_i^U=H_i\pm a\lfloor(i-U)/L\rfloor,\quad U=0,\ldots,L-1.
$$
Los gradientes de la segunda lectura y de la base conservan su orden, pues en una actualización la diferencia nueva queda entre las diferencias vecinas incluyendo la del sitio. Cada lectura conserva su gradiente medio por estacionariedad espacial, ya que los aumentos en cada sitio tienen igual media finita por traslación, (559) y conos de [001 v2 §1](../avances/001_insercion.md). Así el coste en primera media por gradiente entre ambas es $a/L$.

La entrada inclinada tiene precio $r'=r\mp a/L$ y sus incrementos centrados son exactamente los de la primera. La prueba de (667) de [092] §4 se aplica a ella a precio $r'$. En efecto (668) sólo usa la cota de máximos centrados en norma $p$ que da (559), la independencia de la losa y las estimaciones del núcleo a $r'$. La cuenta de ramas usa después estos mismos controles y la traslación de los gradientes. Por tanto la probabilidad de que dos destinos vecinos tengan distinto origen mínimo en la segunda lectura es $\le C/B_T(r')^2$.

Para cada $U$, la diferencia inicial de la escalera y la inclinada tiene oscilación $\le a$. La diferencia a la salida queda en el mismo intervalo. En cada tramo de destinos con un mismo origen mínimo $i$ en la inclinada, esa diferencia es máximo de una rama no creciente y otra no decreciente, separando en la escalera los orígenes $\le i$ y $\ge i$ y usando cruce con el origen $i$ de la inclinada, como en [083 v2 §4](../avances/083_energia.md). Por tanto la variación cuesta a lo sumo $2a$ en el tramo y $a$ entre tramos.

Promediando en la fase $U$ hay estacionariedad espacial conjunta en gradientes. Sumamos sobre un intervalo de $M$ aristas, dividimos por $M$ y enviamos $M\to\infty$. La primera media por arista de la diferencia absoluta de gradientes entre la escalera y la inclinada, **sumada** en fases, es $\le C L a/b^2$. Para el máximo en fases de la discrepancia frente a la base se añade $a/L$ una sola vez. Por integralidad de la escalera y la base, salvo probabilidad $C m a/b$, todas las escaleras dan los mismos gradientes finales que la base en el intervalo, para ambos signos. La inclinada intermedia no necesita ser entera. La existencia de un mínimo común en la base cuesta adicionalmente $C m/b^2$ por (667). Se concluye (PS5) por el cruce de [102] §2, eligiendo la fase que pone el salto entre la fila cercana y su vecina del lado del origen común. Para aplicar (745) basta $z=C_2\log(2+n+T)$ y la cota de $V$ de [102] §2.

**Recomendación final.** Incluir el §7, §4 y esta comparación de §8. La alineación por dos alzas del §6 y la alternativa de §5 se pueden conservar como resultados auxiliares. Para una versión breve de (744) basta el centrado original por [087 v1 §4](../avances/087_pares.md). Para los usos de acceso interior en este informe se invoca (10) de [002 v2 §4](../avances/002_afin.md).
