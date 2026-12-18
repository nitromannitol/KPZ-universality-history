# 104 · Dos medidas con una arista y una fecha marcadas

15 de diciembre de 2026, versión 1. BD bilateral clásico con adhesión lateral, ley ordinaria de los relojes unitarios y equilibrio minimizante de pendiente $r$ en un compacto interior. Datos de 102 v1 §1 con precios físicos enteros. Usamos 001 v2 §§1–4, 013 v2 §1, 081 v1 §4, 085 v1 §§1–3, 086 v1 §2, 091 v1 §1, 097 v1 §1, 100 v1 §§1–4 y 8, 101 v1 §§1 y 6, 102 v1 §§1 y 3–5 y 103 v1 §§1–6. Desarrollamos las propuestas del 15 de diciembre en revisiones/browniano.md v1 §§8.1–8.2 y 9.1, revisiones/exteriores.md §7 y revisiones/tasa_browniana.md (TB1)–(TB4).

El argumento usará como medida de muestreo la separación efectiva de los dos óptimos inferiores. La masa que mide la respuesta al mover el grupo derecho se compara con ella al observar sólo el exterior de un recinto. La comparación requiere un recorte porque una celda puede tener probabilidad de separación nula para un exterior dado.

## 1. Un perfil para cobrar en el ambiente original

En un corte $u<0$ sin marca, escribamos $h_i=h_i(u)$, $F_1=F,F_2=G$ y $P^1=P,P^2=Q$ con los premios físicos de 102. Para el precio $z$ sea $k$ la interfaz y $j=k+1$, $e=P_k$, $f=Q_j-z$. En (554) tomemos como perfil de entrada $h_{i+b}$, con
$$
       b=-1\quad(e>f),\qquad b=0\quad(f\ge e).
$$
Denotemos la nueva densidad por $\widetilde\Gamma_k(u,z)$. Como antes se pone cero en caso de interfaz ausente o de fila siguiente vacía. Al ser $b$ función sólo del futuro y del precio, por traslación de los gradientes y cancelación de constantes
$$
             \mathbb E\widetilde\Gamma_k(u,z)=\mathbb E\Gamma_k(u,z).
 \tag{755}
$$
Vale a $u,z,k$ fijos, antes de imponer condiciones sobre el pasado. La ventaja de esta elección es que en los cuatro cobros de 085 §2 el perfil que recibe la inserción es exactamente $h$.

Pongamos $L=(\log n)^3$ para $n$ grande, $a=z-X$, $X=G-F$, y
$$
       A^d_{i,m}=h_{i+m}+P_i^d-F_d,\qquad d=1,2,\quad |m|\le4 .
$$
Son los registros físicos de (727). Conservamos $\widetilde\Gamma_k$ bajo las condiciones
$$
 \begin{gathered}
 |a|\le L,\qquad A^1_{k,0},A^2_{j,0}\ge-L,\\
          1+\max_{k-3\le i\le k+4}|h_i-h_{i-1}|\le L .
 \end{gathered}
 \tag{756}
$$
La densidad así filtrada se llama $\Gamma_k^\flat$ y su integral en $a$ se llama $H_k^\flat$. Se usa $da=dz$ a realización y corte fijos, pues $X$ no depende del precio relativo.

### 1.1. Lectura con registros recortados

Tanto $H_k^\flat$ como $\Pi_k$ de (750) se calculan únicamente con $\max(A^d_{i,m},-10L)$ para todas las filas y ambos grupos. Esto no requiere conocer $F,G$ por separado, ni siquiera $X$.

Primero se comprueban los dos umbrales centrales de (756). Si pasan y vale el control de gradientes, los nueve registros $A^1_{k,m}$ son $\ge-5L$. Un valor menor basta para descartar el filtro, y en otro caso las diferencias exactas dan los ocho gradientes. A $a$ fijo se pregunta si $k$ es izquierda y $j$ derecha mediante $A^1_{i,0}$ frente a $A^2_{i,0}-a$ allí. El valor central en cada comparación está por encima del recorte aun con $a$. Esto determina la interfaz por orden y adyacencia. Para conocer el signo de $e-f$ se comparan $A^1_{k,0}$ y $A^2_{j,-1}-a$, con la misma altura. Se omite un conjunto de precios de medida cero.

Para formar (554) restamos $F$ en todas sus ofertas. Así una de izquierda en la fila $i$ con altura desplazada en $m$ usa $A^1_{i,m}$ y una de derecha $A^2_{i,m}-a$. En los dos máximos por clase se recorren respectivamente $i\le k$ e $i\ge j$, pudiendo incluir filas vacías recortadas. Los dos términos centrales siguen valiendo al menos $-4L$, y al omitir una fila queda al menos uno. Las variaciones locales de las ofertas en (554) usan $|m|\le4$ y se mantienen por encima de $-7L$, por los umbrales centrales y las distancias a $k,j$ en esas ofertas. Por tanto los registros que se cambiaron al recortar no afectan al cálculo. Por (555) se tiene $H_k^\flat\le C L^2$.

Para insertar en la columna $l=k$ o $j$, en cada grupo se consideran las opciones de espera $A^d_{i,0}$ y las tres de uso de la marca $A^d_{l,m}+\mathbf1_{\{m=0\}}$ con $|m|\le1$. Los máximos son no negativos, sin efecto del recorte. Se escoge la menor posición posterior óptima y para ella el menor predecesor óptimo. Se obtienen las dos caras de cada camino mínimo. Esto determina $\Pi_k$ sin el filtro (756).

### 1.2. Pérdida de masa y transferencia

En el volumen de 102 §5 sea $V$ dos más el máximo de los módulos de los gradientes en las filas viables ampliadas siete sitios. A $u$ fijo se tiene $\mathbb P(V>v)\le C n^C e^{-cv}$ por (72) y los conos. Si $V\le\log^2 n$, en toda contribución de $\widetilde\Gamma_k$ se cumplen (756). En efecto el perfil de (554) y el corrimiento de la clase derecha dejan cada oferta a distancia $\le V$ de la ordinaria. El máximo ordinario es $\max(F,G-z)$. Por (555) las dos ofertas centrales, descontando $z$ en la segunda, quedan a distancia $C V$ de él. Esto da $|a|\le C V$ y las dos cotas de déficit. Si falla la restricción sobre $V$, la integración en precio cuesta a lo sumo $C V^2$ por interfaz, nuevamente por (555). La pérdida de masa en el volumen es menor que cualquier potencia inversa de $n$ por integración y unión polinómica.

El mismo argumento con $V\le h/C$, $h=C_0\log n$ y $C$ fijo grande, da (751) con $H^\flat$ en vez de $H$ fuera de masa $\le C n^{-4}$ eligiendo $C_0$ suficientemente grande. La transferencia (752) sigue valiendo con $H^\flat$. En efecto 103 §§2–6 sólo requieren $J_k$, los déficits ordinarios, las condiciones del recorte y el techo $C h^2$ de la densidad. Para aplicarla no se identifica la ley del perfil trasladado dado el exterior con la del original.

## 2. Celdas, masas y proyecciones

Usamos exactamente (723) con $N=\log_2 n$, $j_-=\lceil N/4\rceil$, $j_+=\lfloor N/3\rfloor$ y $\bar c$ redondeado en múltiplos de $2^{1-j_-}$. Numeramos las escalas en el sentido de la revelación exterior, $a=0,\ldots,J=j_+-j_-$ corresponde a $j=j_+-a$. La letra $a$ para el precio de §1 sólo se usará dentro de su integral. El ancho $W$ y las condiciones de admisibilidad se fijan como en 101 §6 para una tolerancia pequeña que se especificará. El volumen $\mathcal V$ es la unión de las celdas completas de escala cero contenidas en los límites de 102 §5. Tirar las parciales cuesta $O(n^{-4})$ para las medidas de respuesta y separación. En efecto el alcance de una celda mayor en ambas coordenadas físicas es $O(n^{1/3})$, y 102 §5 admite multiplicar por dos el borde de edad reciente y dividir por dos los otros dos límites. Para la respuesta se emplea (755). Todos los recintos usados terminan antes de la fecha cero. Podemos anclar el equilibrio en un tiempo determinista anterior a todos ellos.

En el espacio del ambiente y el par marcado $(k,u)\in\mathcal V$, con suma en $k$, ponemos
$$
 \begin{aligned}
       d\mathsf P &=\Pi_k(u)\,du\,d\mathbb P,\\
       d\mathsf M &=(\Pi_k(u)+H_k^\flat(u))\,du\,d\mathbb P,\\
       \mathsf P(1)&=1+O(n^{-4}),\qquad
       \mathsf M(1)=1+M+O(n^{-4})\asymp1.
 \end{aligned}
 \tag{757}
$$
La última línea usa (749)–(750), (755) y §1.2, con $M$ la masa de respuesta de 102. Indicamos con un círculo la normalización de cada medida.

El estado a cada escala es la celda $C$ del par marcado y el exterior $\mathcal O_C$ de su recinto $U_C$ en el sentido de 100 §1. Sólo se conoce la entrada anclada y los relojes exteriores, excluyendo todo perfil posterior que requiera el relleno. La información $\mathcal G_a$ crece en $a$ por anidamiento. Para una celda determinista $C$ y un evento adicional $E$ del ambiente y el par ponemos
$$
 \begin{aligned}
       p_C(E)&=\mathbb E\left[\left.\int_C\Pi_k(u)\mathbf1_E\,du
                                      \right|\mathcal O_C\right],\\
       m_C(E)&=\mathbb E\left[\left.\int_C(\Pi_k(u)+H_k^\flat(u))\mathbf1_E\,du
                                      \right|\mathcal O_C\right].
 \end{aligned}
 \tag{758}
$$
Las integrales incluyen la suma en $k$. Omitimos $E$ para el total. Los rellenos al evaluar estas funciones son Poisson ordinarios. Las proyecciones de $\mathsf P,\mathsf M$ sobre los estados tienen densidades $p_C,m_C$ respecto de la suma de las leyes ordinarias de los exteriores en el índice considerado.


Desde un estado de masa $p_C>0$ la transición de $\mathsf P^\circ$ a una escala posterior suma sobre las subceldas $D\subset C$ de esa escala la ley ordinaria de los relojes revelados de $U_C\setminus U_D$ con peso $p_D/p_C$. Esto se ve partiendo la primera integral de (758) en las subceldas y usando la torre. El anidamiento garantiza que el estado nuevo contiene los datos de los anteriores. La misma fórmula vale con $m$ para $\mathsf M^\circ$.

## 3. Inserciones dentro del recinto

La suma sobre los dos lugares de inserción de $\Pi_k$ da exactamente, por Mecke dentro de $U_C$, la probabilidad condicional de separación efectiva en $C$. Se indexa por la fila inferior después de la marca, y ambos lugares posibles de la marca pertenecen al recinto. El empalme de 100 aplicado a dos copias de un mismo exterior admisible y (735) dan un número fijo $p_*>0$ tal que
$$
        0\le p_C\le1,\qquad p_C\ge p_* \ \text{si } C
                                  \text{ es admisible}.
 \tag{759}
$$
La separación en la parte central pertenece a la celda por $d_j/R_S>1/2$ y $|x|<1/8$ en esa fila. El piso no depende de la razón de tamaños entre madre e hija.

Sea $\widehat E$ un suceso del ambiente que se cumpla necesariamente en las imágenes de las inserciones siguientes desde $E$. Para $\Pi$ se trata de la marca de separación y para $H^\flat$ de los cuatro cobros de 085 §2 según la contribución que se esté integrando. Hay una constante $C_1$ uniforme tal que
$$
 \begin{aligned}
  p_C(E)&\le\mathbb P(\widehat E\mid\mathcal O_C),\\
  m_C(E)&\le C_1(1+L)^2\,\mathbb P(\widehat E\mid\mathcal O_C).
 \end{aligned}
 \tag{760}
$$
Para cada sumando se puede conservar sólo la hipótesis sobre sus propias imágenes. La primera cota es Mecke y unicidad de la separación.

Para la segunda volvemos de $a$ a $z$ en la integral del fondo sin punto. A $z$ fijo, en la imagen con punto, tomemos los dos máximos ordinarios de clase de 081 §4 con las dos listas, sin trasladar la entrada. Son no decrecientes al mover el corte hacia el terminal. Desde cada fila de una clase se puede seguir un óptimo que conserva su clase, y la altura en el siguiente corte domina el tramo usado. Ambos máximos están acotados por la lectura combinada $C'_z=\max(F',G'-z)$ en la imagen. Por §1 el perfil de cobro es $h$ en todos los casos. En la primera y segunda contribución de $e>f$ se pone una marca en $k$ o $j$, respectivamente, y se cobra en el máximo derecho. Para $f\ge e$ se inserta en $j$ o $k$ y se cobra en el izquierdo. El cálculo de los intervalos de salto de 085 §2 sólo usa la regla adjunta sobre las listas, así que vale para estos grupos enteros.

En (756) las dos ofertas centrales sin trasladar, descontando $z$ en la segunda, están a distancia $\le 2L$ del máximo combinado sin marca. La altura que se actualiza al insertar cambia en a lo sumo $1+L$, y así también las dos lecturas. Por tanto $|z-(G'-F')|\le C(1+L)$. El intervalo cobrado está en $[C'_z-C(1+L),C'_z]$. En efecto termina en $R$ o en la altura central omitida más $\min(e,f)$ por (554) y 085 §2. Estas puntas quedan por encima de las ofertas centrales menos $C(1+L)$ por los gradientes del filtro, y la longitud misma es $\le C(1+L)$ por (555).

Después de Mecke a precio fijo y por cada caso hay a lo sumo una arista posible por columna de inserción. Se suman saltos del mismo máximo recortados a la banda indicada, de longitud total $\le C(1+L)$, incluso si el máximo arrancaba en $-\infty$. En una sola imagen el intervalo de precios permitido tiene longitud $\le C(1+L)$. El exterior no fue tocado, y podemos retener $\widehat E$ en esa imagen. Se obtiene (760). En particular $m_C\le C_1(1+L)^2$ casi seguramente para cada celda.

## 4. Frecuencia en las dos leyes y proyección intermedia

Sea $0<\eta<1/100$ fijo. Para los datos de 101 elegimos allí tolerancia $\eta/2$. Tanto en $\mathsf P^\circ$ como en $\mathsf M^\circ$ vale, para algún $\kappa_0>0$,
$$
 \Pr\left\{\#\{0\le a\le J:\ C_a
                  \text{ inadmisible}\}>\eta J\right\}
                  \le C n^{-\kappa_0}.
 \tag{761}
$$
El fallo para un ensayo $(k,u)$ es un evento de los exteriores de los recintos de las celdas de ese ensayo. Todas las inserciones de $\Pi$ y todas las sustituciones de 103 para $\tau>0$ fijo quedan dentro de esos recintos, pues los márgenes son al menos $3S/2$ en tiempo y $(W-1/2)R_S$ en posición transversal. Ambas longitudes crecen como mínimo como una potencia de $n$ por (654), frente a $O_\tau(\log n)$ incluyendo la inclinación en la sustitución. Las funciones condicionales de la admisibilidad se toman en versiones fijas para las celdas deterministas.

Para $\Pi$ se aplica directamente Mecke y (736) al fallo. Para $H^\flat$ aplicamos (752) en la versión de §1.2. En la imagen el tiempo de separación puede ser hasta $h$ anterior al del ensayo, y la fila de referencia sigue siendo $k$. En (736) usamos $A>C_0$, cubriendo todas las celdas de ensayo incluso si se cruzó un borde de celda. Fijamos primero la potencia $\kappa$ de (736) y después $\tau$ con $\tau C_0<\kappa/2$. Las dos masas de fallo son así de orden inverso de potencia y las normalizaciones están acotadas por (757). Esto prueba (761) sin transferir ninguna prueba interior.

Fijemos el índice $b_0=\lfloor J/2\rfloor$. En las celdas $D$ de ese índice pongamos
$$
       A_n=C_1(1+L)^2/p_*,\qquad
       f_D=\min(A_n,m_D/p_D)\quad(p_D>0),\qquad f_D=0\quad(p_D=0).
$$
Entonces
$$
       \sum_D\int(m_D-f_Dp_D)\,d\mathbb P_{\mathcal O_D}
                  \le C n^{-\kappa_0}.
 \tag{762}
$$
Para probarlo, paramos en el primer índice $\ge b_0$ con celda admisible. En todo estado alcanzado en la parada se tiene $m_C\le A_n p_C$ por (759)–(760). Que sea la primera tal celda se sabe en el propio estado. Proyectando y sumando los sucesos disjuntos de parada, la parte de $\mathsf M$ que llega a parar tiene proyección en $b_0$ dominada por $A_n$ veces la de $\mathsf P$. La que no para cuesta $\le C n^{-\kappa_0}$ por (761) para $\mathsf M^\circ$. El integrando de (762) es exactamente $(m_D-A_n p_D)^+$, incluso en $p_D=0$, lo que prueba la cota. En particular no se ha supuesto que la medida de respuesta sea absolutamente continua con respecto a la de separación.

