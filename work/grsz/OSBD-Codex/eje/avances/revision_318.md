# Revisión adversarial independiente de [318] · Datos exteriores y cambio de ley

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [318](318_las_celdas_y_sus_datos_exteriores.md), SHA-256 `32f6ab8406b10f669ee202be123872fdd7788b427c31fed1102975d2f763f71f`, tomando [317, (1)](317_frecuencia_de_perdidas_pequenas_al_cambiar_de_destino.md), `2e3911dfb39be379`, como entrada con [dictamen separado](revision_317.md), `bbe3aff5272743a0`. Se sostienen (1)–(8). Verifiqué las tres precisiones incorporadas en las líneas 20 y 51. La información usada es exactamente la de los relojes exteriores. En (6) y (8) se integra Poisson ordinario incluso al evaluar esas funciones en el exterior de una celda marcada. Los controles valen para cada $n'$ y cada $W$ fijo. No encontré una brecha restante.

## 1. Fuentes y geometría

Cotejé [254, §§2,4](254_exceso_de_contacto_con_gradiente_y_cono_acotados.md), `5e8145f894c93269`, [285, (5)–(6)](285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md), `4357eff51d482a00`, [288, (1)–(2), §§3–4](288_compacidad_del_campo_con_escala_de_radio_finito.md), `3b68188679ed1aad`, [306, §§1–3](306_del_punto_marcado_a_la_ley_ordinaria_y_regreso.md), `0694ac8c487c7e4c`, [307, §1](307_exceso_de_tramos_y_cola_derecha_uniformes.md), `06e004084e229077`, [308, §2 y (6)](308_ramas_y_localizacion_uniforme_del_contacto.md), `f0e7c89fde017d84`, [312, §§2–4](312_reunion_y_premios_con_precision_prescrita.md), `dc5c2156690227fc`, [313, (1)–(2), §3](313_conexiones_desde_cualquiera_de_las_puntas.md), `30c2058adeddd99b`, [314, inicio](314_la_porcion_del_pasado_que_detecta_un_fallo.md), `02d39a8a2efe1004`, [315, §§1–2,4–5](315_controles_en_coronas_y_ventanas_laterales.md), `b4788655da85b2b3`, y [316, §§1–2](316_elegir_las_franjas_para_el_cambio_de_destino.md), `cd13a810d7e39ede`. Las huellas abreviadas son prefijos de SHA-256.

En sólo lectura contrasté [44, líneas 3–121](../../avances/auditoria_kpz/prueba/44_datos.md), `c91e178c0ed9616e`, y [su dictamen, §§1–4](../../avances/auditoria_kpz/lecturas/exterior.md), `25a62504664f21dc`. La segunda lectura es favorable bajo sus propias entradas. En [318] las constantes provienen de las estimaciones en unidades del eje. En particular la separación de escalas vecinas se sigue de [285, (6)] sin recurrir a curvatura absoluta. La transferencia final requiere el cono de [254], además de la palabra de [306]. No se usa la comparación entre masas que sigue pendiente en [305, (1)].

Con $c'=1$, la traslación de épocas por $aS$ y de transversales por $b d_j$ desplaza las filas por $aS+b d_j\in\mathbb Z$. El centro y los cortes enteros indicados tienen fila central entera por paridad. Para cada fila cada frontera da a lo sumo un conjunto finito de épocas deterministas. Se puede fijar un evento de ausencia de marcas en todas las fronteras de esta familia numerable a parámetros dados.

En [285, (6)] el límite del cociente de radios es $2^{2/3}>1$ al divergir $M,t$, uniformemente para los precios usados. La cota por $1+d_0$ inferior vale por tanto sobre un rectángulo $M\ge M_0$, $t\ge t_0$. El mínimo de $S$ es al menos $n^{1/4}$. Por [307, (1)] se tiene $R\ge c_* n^{4/25}$ y $R\le C S^{7/10}$. Los anchos diádicos son no decrecientes. El desplazamiento de centro y el nuevo radio suman a lo sumo $R(1/2+W/(1+d_0))$ en espacio y $3S/2$ en tiempo. La cuenta de hijas es exacta por divisibilidad y
$$
 2^k d_j/d_{j-k}\le 2^{k+1}(B_{2^j}/B_{2^{j-k}})^2
                 \le 2C^2 2^{k(1+2\Theta)} .
$$
La repetición de un ancho no altera el argumento. La inclusión de recintos sólo se usa en una línea de descendencia.

## 2. Pruebas ordinarias y punto de separación elegido

Por [316, (2)] y [307, (1)], fuera de una excepción de probabilidad de orden $n^{-\kappa_0}$,
$$
 |u|\ge c_* n^{10/7-\epsilon/2},\qquad
 |u|\le C n^{25/16+\epsilon},\qquad |i-u|\le n^{1+\epsilon}.
$$
Tomando $\epsilon$ pequeño se obtiene $|u|\gg S$ en todo el rango. El centro $(i,u_0)$ con $u_0=\lfloor u\rfloor$ pertenece a una familia determinista de tamaño $O(n^{41/16+2\epsilon})$. Para cada centro e índice basta considerar hasta cuatro celdas. Al recorrer la fila $i$ en $[u_0,u_0+2]$ se cruzan a lo sumo dos intervalos de cada partición. Esto incluye las esquinas y cubre simultáneamente $[u,u+1]$.

Sea $t_s=t_C+sS$. Para toda candidata se tiene $t_2-u\ge3S/2-1\ge S$ y $[t_2,t_3]\subset[u_0+S,u_0+4S]$ para $n$ grande. También $t_2+2S<0$. Por [317, (1)] con presupuesto parcial y [316, §1], $D(t_2)\ge\delta B$ fuera de los índices exceptuados, aún admitiendo pérdida infinita en este paso. La indicación para $u$ usa la separación ordinaria verdadera. Los ensayos de caja y de puentes en cambio se hacen sobre **todos** los centros deterministas antes de elegirlo. Se cruza después el éxito con [316] y [317]. No se condiciona en la selección.

Se puede usar $J=j+k_0$ con $k_0$ fijo, incluso $k_0=0$ para los cortes anteriores cuando $S$ es grande. El eje se desplaza transversalmente a lo sumo $R/2+2$. Desde la cara posterior de la separación las ramas parten de $i,i+1$ y tienen déficit cero. [315, (2),(4)] da las cotas de alturas con una sola ancla y un compacto determinista $K$ que contiene los dos recorridos hasta $3$ y el cero con margen. Para aplicar [288] en $[t_2,t_3]$ se traslada la fila central inicial a cero y se usa $x/2$ como coordenada espacial del campo para un sitio $x$ de la caja. En ambos cortes el piso de fila así aplicado recupera el entero. La falta de acceso se excluye por separado con costo $\le C_K e^{-d_K M^2 S}$. En el éxito se puede quitar el piso de altura. Los ensayos laterales de acceso, cota absoluta y módulo son sobre los puentes **crudos** de la losa. El ajuste de las interpolaciones y su error en [288] estiman su ley sin que el ensayo consulte épocas adicionales.

## 3. Déficits, signo, redondeo y datos exteriores

Para $e=0,n$ escribo $P_e^0$ para el precio sin reanclar, $F_e^0$ para la altura del destino con el ancla común y $z_e$ para la posición de la rama correspondiente en $3$. Con todos estos valores en unidades de $B$,
$$
 0\le F_e^0-h_2(x)-P_e^0(x)
 \le h_3(z_e)-h_2(x)-U_{2,3}(x,z_e)\le C_K,\qquad x\in K .
$$
El segundo paso sigue de concatenar con la continuación exacta desde $z_e$. Así ambas opciones cruzadas son accesibles, incluida la de la definición de $D(t_2)$. Evaluar en cero y usar la primera desigualdad en todas las filas da $|F_e^0-P_e^0(0)|\le C'$ y el techo global $P_e^0(x)-P_e^0(0)\le C'-h_2(x)$. Éste permite $-\infty$ fuera de $K$. El valor de un camino con listas reancladas se acota por $F_e^0-P_e^0(0)-h_{-2}(0)$. El centrado $H/M+p\Delta i-Mv(r)\Delta t$ se suma exactamente al cortar.

El orden y la consistencia de prefijos dan $X<Y$ en el corte posterior a la separación. En la diferencia de precios desaparecen ambas anclas y
$$
 (P-Q)(X)-(P-Q)(Y)
   =D(t_2)/B+F_n^0-h_2(X)-Q^0(X)\ge\delta .
$$
Para cada $x\in K$ y destino, el tramo hasta $3$ de cualquier continuación óptima tiene déficit a lo sumo $C_K B$ por aditividad. [315, §5] da un mismo compacto mayor $K'$ de llegadas. Sobre la lista fija de filas en $K'$ se maximiza el puente más el precio posterior, permitiendo $-\infty$. Al exigir acceso y módulo de puentes en $K\times K'$ el máximo hereda el módulo en $x$, sin imponer regularidad a los precios posteriores. El ensayo se formula sólo con esos puentes.

La primera oscilación $\le\delta/8$ de cada precio en intervalos de longitud $\rho$ fuerza $Y-X>\rho$. Se eligen $d<\min(\rho/2,\delta/2)$ y $D$ antes de $\lambda$. Con un segundo módulo $\le\min(\lambda,\delta/8)$ a longitud $\rho'\le\rho$, se puede tomar paso de malla y $\zeta$ menores que $\min(\rho',1)/8$ y después $1/(2R)$ menor que esos márgenes. Se pierden a lo sumo cuatro veces $\delta/8$ al evaluar (4). Los sitios usados y sus vecindades quedan dentro de $K$. La cantidad de puntos de la malla no incrementa el costo de los puentes simultáneos.

Por [306, §1], $f$ reanclada sólo lee el pasado del corte $-2$. Los precios reanclados sólo leen el futuro de $2$. En los caminos que evitan el recinto, ambas caras deben estar afuera en cada salto. La admisibilidad y los cobros dependen entonces sólo de esos relojes exteriores. Se puede verificar el techo por filas y listas finitas de marcas en cada par de filas extremas. Se guarda la existencia de posiciones de malla que satisfacen (4), sin guardar $X,Y,h_2,h_3$ ni el máximo irrestricto. Este último podría aumentar arbitrariamente al renovar el recinto.

## 4. Integración dada la información exterior

Para cada celda determinista fijo el núcleo
$$
 K_C(o,A)=\int {\bf1}_A(o,\omega)\,\mathbb P^{\rm Pois}_{U_C}(d\omega)
$$
con intensidad $M^2$ por fila en tiempo reducido. La medibilidad del fondo simultáneo se obtiene como en [313, §3] por aproximación lateral para puntos fijos y agotamiento en filas. Los caminos y conexiones pueden salir del recinto. Las estimaciones se aplican en la losa de todas las filas.

En unidades $T=2^J$, $\delta_{\rm caja}=(S/T)\Delta'$ y la oscilación es $D'R/R_T$. Al multiplicar [315, (1)] por $B_T/B$ queda como coeficiente de $(\Delta')^{-\theta}D'$
$$
 k_* (B_T/B)(T/S)^\theta R/R_T
       = k_*(B/B_T)(T/S)^\theta\ge c_{k_0}>0 .
$$
El peso espacial cambia por un factor acotado en todo el eje. El mismo cálculo vale para las conexiones con $-U$ en ambas orientaciones. En esta implicación se usa la suma determinista de [315, §2], sin necesidad de su evento de alturas. Las constantes no dependen de $W$.

Fijado un centro entero, $W_k$ se toma una sola vez para todos los índices y candidatas y sólo usa la corona temporal $k$. Condicionar en $\mathcal O_C$ su exceso sobre $L_0 2^{l\theta/16}$ equivale a integrar la intersección de esa corona con $U_C$. La función obtenida sólo lee la parte exterior de la misma corona. Si cada exceso cuesta condicionalmente $\le p_0 2^{-l}$, sumar sobre $l=J+2-k\ge1$ da (6).

Por Markov dos veces, la probabilidad de incumplir cada exigencia es $\le C_m p_0^{-1}L_0^{-m}2^{-l(m\theta/16-1)}$. Sea $Z_k$ el mayor $l$ incumplido para ese centro, o cero. Los $Z_k$ son independientes por disjunción temporal, también para $k=0$ incluida su parte central. A $k,l$ fijos hay un índice y a lo sumo cuatro celdas. El número de índices incumplidos se acota por $\sum_k Z_k$, y
$$
 \mathbb E e^{aZ_k}\le 1+4C_m p_0^{-1}L_0^{-m}
             \sum_{l\ge1} e^{al}2^{-l(m\theta/16-1)} .
$$
Para una tolerancia parcial $\eta_1 N$ se elige $a$ tal que $a\eta_1/\log 2$ supere la potencia de fallo pretendida más el grado del volumen de centros y un margen. Luego $m$ satisface $(m\theta/16-1)\log 2>a$. Al final $L_0$ grande absorbe el producto de $O(N)$ momentos exponenciales. El umbral de $M$ puede depender de $m$. El argumento no pide independencia entre celdas ni entre los eventos condicionados a distintos exteriores.

## 5. Opciones de premios

Por [312, (2)] el ensayo determinista tiene $E$ local en el recinto y $G$ medible en su losa. El costo exterior es
$$
 g_C(o)=\frac{K_C(o,E\cap G^c)}{\mathbb P(E)},\qquad
 \mathbb E_{\mathbb P}g_C=\mathbb P(G^c\mid E)\le\pi .
$$
El denominador es estrictamente positivo y constante, aun si muy pequeño. La cota $\mathbb P(g_C>\sqrt\pi)\le\sqrt\pi$ no pierde un factor inverso del minorante. El fallo sólo usa los relojes de esa losa fuera del recinto.

En cada candidata dos opciones distintas con intervalos a distancia $<\sigma_0S/3$ de $u_0$ contradirían la separación entre opciones. Para todas las candidatas se unen por separado los ensayos alejados de cada lado, a distancias entre $\sigma_0 S/3$ y $4S$. Su costo por lado e índice es $\le C_{\rm lista}\sqrt\pi$ incluso condicionando fuera de la ventana temporal, por independencia ordinaria. Se aplica [315, §4] por lado eligiendo $\pi$ pequeña después del número de ensayos y la separación, luego las duraciones según [312] y finalmente los umbrales de $M,n$. Una opción puede tener losas en los dos lados. Dos listas de al menos dos opciones entre tres comparten al menos una. Para usar luego la estimación en dos exteriores se necesita que cada interior fresco tenga marginal ordinaria dado el par de exteriores. (8) en sí sólo controla los ensayos de la lista prefijada.

## 6. Cono, suceso ordinario único y potencia marcada

Sea $b_j(C,o)$ el indicador de fallo de los requisitos exteriores reunidos con tolerancias parciales, incluyendo como fallo de datos un corte $t_2\ge0$ o un ancla sin acceso. Para una separación ordinaria $(i,u)$ sea $\mathcal C_j(i,u)$ la lista de celdas de índice $j$ que contienen $(t,i-t)$ para algún $t\in[u,u+1]$. La prueba anterior acota la probabilidad del único suceso
$$
 \mathcal A=\left\{
 \sum_{j\in\mathcal J_n}
 \max_{C\in\mathcal C_j(i,u)} b_j(C,\omega|_{U_C^c})>\eta N
 \right\}.
$$
Cada lista es finita y está determinada por la separación. La prueba ordinaria da este control con los mismos índices buenos para todas las épocas.

En la ley marcada, con punto $(i,v)$ en tiempo reducido, [306, (2)] paga el fallo del corte $m_i+k_i\le l$ por $Ce^{-dl}$. En el éxito, para cada celda del punto y para toda marca original o nueva de la modificación,
$$
 |s|\le 1/2+M^{-2}/S,\qquad
 |x|\le w/2+(l+2+M^{-2})/R .
$$
En efecto las cadenas hacia las dos puntas en [254, §§2,4] tienen a lo sumo $l$ marcas reales y pasos de módulo uno como máximo. Incluso la exploración de la siguiente marca cabe en el margen de $l+2$ filas contado desde $i$. Se preservan así los exteriores de **todos** los índices del punto, uniformemente desde $R\ge c_* n^{4/25}$. La contracción ocurre en la última unidad física, esto es $M^{-2}$ en tiempo reducido. La causalidad se aplica simultáneamente a los cortes deterministas de la familia numerable. Los nulos ordinarios se descartan en partida por la densidad de la marginal marcada y en llegada por la fórmula de inserción de [306].

La segunda letra de [306, (4)] fuerza la separación en la fila inferior $i$ a una época $u$ con $u<v\le u+M^{-2}$. El punto marcado pertenece por tanto a las candidatas del máximo anterior en cada índice, y los indicadores exteriores que fallaban siguen fallando. [306, (5)] se aplica directamente con $\mathcal A$ sin contar de nuevo tiempos ni filas. El factor $M^2$ de los puntos ya está incluido en ese cambio de unidades. Con $l=\lfloor c_0\log n/\log\log n\rfloor$ y $\mathbb P(\mathcal A)\le Cn^{-\kappa}$,
$$
 \exp\{Cl\log(2+l)\}\mathbb P(\mathcal A)
       \le C n^{-\kappa+C c_0+o(1)}\le C n^{-\kappa/2}
$$
para $C c_0<\kappa/2$. El término $Ce^{-dl}$ da (2). Ningún momento exponencial de las coronas se calculó bajo sesgo. Para $n'\in[n,2n]$ se conservan precio y unidades. Se puede usar tolerancia inicial $\eta/2$ y restringir a los índices comunes, pues $N'\le N+1$. Esto no requiere unir excepciones sobre los $n+1$ destinos posibles.
