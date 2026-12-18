# Revisión independiente de [388] · Tasa del campo por cortes adaptativos

**15 de diciembre de 2026. Dictamen favorable.** Revisé [388, §§1–4](388_tasa_del_campo_por_cortes_adaptativos.md) `08ab770af0269c3f342953c91ffe4e54c55235c0e8e3c4fe3ff0669786785a0f`. Tomando [387, (1)–(2)] como entrada con auditoría separada, obtengo (1) con todo $0<\gamma<1/6$. Verifiqué la precisión incorporada en §2 sobre el parámetro temporal de [383]. No queda una reparación pendiente.

## 1. Composición y escalas

Fijemos un experimento determinista de [360], con relojes ordinarios bilaterales. Escribo $p_*=r/M$ para el precio reducido y reservo $p$ al momento. Con $B=K^{1/3}$, se tiene $T=M^2K$, $a_T=M\alpha B$ y $w_T=\omega B^2$. En altura reducida el numerador contiene el premio dividido por $M$, más $p_*(j-i)$ y menos $MK(t-s)v(r)$. Ambos términos del centro son aditivos por usar los índices efectivos. En un corte $u$, la misma función $z\mapsto\lfloor\theta+Ku+\omega B^2z\rfloor$ a ambos lados recorre todas las filas. Por tanto la composición por supremo de los crudos es exacta, también si alguna opción vale $-\infty$. El piso sólo interviene en las estimaciones o en acceso, donde coincide con el premio crudo.

En un paso desde $s$, después de sustraer $\lfloor\theta+Ks\rfloor$ a ambas filas, queda la fase $\{\theta+Ks\}$ con avance nominal $K/n$, aun si éste no es entero. Con $B'=B n^{-1/3}$, el término espacial $\omega (B')^2 n^{2/3}x$ reproduce exactamente el original. Se vuelve a la altura total multiplicando por $n^{-1/3}$. El paisaje tiene la misma conversión por escala y traslación temporal, y la composición simultánea por [289, §1] y [290, §3]. No hace falta redondear los cortes espaciales.

Elijo $m\ge2$ entero que cubra el compacto en espacio y tiempo, con duración mínima $1/m$. El parámetro temporal $8m$ añadido en §2 cubre toda la malla de $[-m-1,m+1]$, las consultas redondeadas de duración $\ge1/(2m)$ y los lados largos de duración $\ge1/(8m)$. Los radios espaciales respectivos son $m$ para las consultas y $n^\delta$ para lados largos. Para el paso en unidades propias sirven el parámetro temporal dos y el radio $n^{2/3+\delta}$. Por (2) de [388], aun este último radio es $o((K/n)^{1/3})$. Todos satisfacen los techos de [383].

## 2. Control exterior y localización

Para explicitar (3), sea $F=2m+2$. En [361] tomo horizonte $FK$, traslado temporal al inicio de la malla y resto la fila $\lfloor\theta-K(m+1)\rfloor$. El tiempo reducido inicial es $a=(s+m+1)K$. Las coordenadas del lema son
$$
 X=F^{-2/3}\omega x+O_m(K^{-2/3}),\quad
 Y=F^{-2/3}\omega y+O_m(K^{-2/3}),\qquad
 \delta'=(1+wK)/(FK)\asymp_m w .
$$
La última comparación usa $w\ge1/n$. La altura de [361, (1)] se multiplica por $F^{1/3}/\alpha$. Para $|x-y|\ge C_m K^{-2/3}$ el descuento conserva una fracción fija de ambos términos del mínimo de (3). Por debajo, el cuadrático pedido vale a lo sumo $C_m nK^{-4/3}$ y se absorbe. El peso con exponente $1/20$ queda cubierto. Todas las comparaciones son uniformes en la fase y $c$ por [381, (1)].

Para el paisaje se divide el espacio por $w^{2/3}$ y se aplica [289, (2)] en cada par de intervalos unitarios de índices $i,j$. Con $q>8$ converge la suma de $(1+|i|+|j|)^{-q/4}$. Por Markov el umbral ponderado $n^\xi$ falla con probabilidad $O_q(n^{-q\xi})$ por par de tiempos. La vuelta aporta $w^{1/3}$ en altura y como mucho $C_m w^{-1/6}$ por el peso. La parábola vuelve como $-(x-y)^2/w$. Se puede escoger $q$ tan grande como haga falta para los $O_m(n^2)$ pares. Para OSBD basta el momento del control de [361] en el marco único.

En la consulta completa, [383] da simultáneamente acceso y valor $\ge-C n^\xi$ salvo fallo rápido. Para un corte interior en $|z|>n^\delta$, ambas distancias a los extremos superan $|z|/2$ para $n$ grande. Al aplicar (3) en el prefijo y el sufijo completos, cada descuento es al menos $c_m|z|$. Frente a él los errores son $O_m(n^\xi |z|^{-3/4})$ en términos relativos. Esto excluye todas las cadenas de defecto $\le n^{-2}$ que violen (4). El uso de dos intervalos completos evita un factor $n$.

## 3. Reemplazar un paso por la diagonal

Basta escoger
$$
 0<\epsilon<\min\left\{1/4,\,3\delta,\,
                   \frac{\xi}{2(2/3+\delta)}\right\}.
$$
En cada paso la primera línea de [383, (1)] da costo en norma de orden $q$ a lo sumo $C_q n^{(2/3+\delta)\epsilon}$ respecto de la forma. Es $o(n^{\xi/2})$ en unidades propias. En unidades totales el descuento es al menos $d_2 n^{-1/3}n^{4/3}|z-z'|^2$ y la forma diagonal es cero. Esto da (5) por Markov, unión en los pasos y acceso. El fallo de acceso de un paso cuesta $C e^{-d M^2K/n}$, suficiente para el error rápido.

En lo que sigue $r$ denota una distancia espacial. Para (6) pongo $r_*=n^{-2/3+\delta}$. En una escala $r\le |z-z'|\le2r$ con $r\ge r_*$, tomo en [383] radio $n^\delta$, $a=2r$, $b=0$. La norma del módulo aleatorio dividida por $\sqrt r$ cuesta como máximo
$$
 C_q n^{\delta\epsilon}
 \left(K^{-(1-\epsilon)/3}r_*^{-1/2}+r_*^{-\epsilon/2}\right)
 =O_q(n^{(1/3+\delta/2)\epsilon})=o(n^{\xi/2}).
$$
La derivada de la forma cuesta $C n^\delta$ en todo el segmento de variación. Las $O(\log n)$ escalas hasta cubrir el diámetro y los pares de tiempos permiten la unión a orden alto, para variación en cualquiera de las dos puntas.

Sea $G$ el supremo global. Los intervalos a los lados del paso suman al menos $1/(2m)-1/n$, así que alguno es largo. Si lo es el sufijo, sea $V$ el valor completo desde la salida del paso al destino y $U$ la suma del prefijo elegido en la cadena. Se tiene
$$
 U+Q(z;z)+V(z)\le G\le U+Q(z;z')+V(z')+n^{-2}.
$$
Si lo es el prefijo, sea $W$ la suma del sufijo elegido y $F_0$ el prefijo completo. Entonces
$$
 F_0(z')+Q(z';z')+W\le G\le F_0(z)+Q(z;z')+W+n^{-2}.
$$
Las partes vacías conservadas aportan cero. El competidor puede usar todo el espacio a lo largo del tramo sustituido. Con $r=|z-z'|\ge r_*$, al dividir la desigualdad de §3 por $nr^2$, los cuatro costos son a lo sumo constantes por
$$
 n^{\xi-2\delta},\qquad n^{\xi-3\delta/2},\qquad
 n^{-1/3},\qquad n^{-5/3-2\delta}.
$$
Todos tienden a cero. Esto justifica incluso el coeficiente uno en (7). Las cadenas que se aproximan arbitrariamente al supremo satisfacen eventualmente ambos recortes. La inclusión recíproca de candidatos es inmediata. La igualdad de supremos resultante no requiere seleccionar optimizadores medibles.

## 4. Bandas, empalme y momentos

En unidades de cada paso, (4) y (7) dan exactamente $Y=n^{2/3+\delta}$ y $D=n^\delta$ en [387]. Sirven $b=1$, $\eta=\delta$ y $J>4+2p$ fijos. Se tiene $1\le D\le3Y$ y
$$
 \log\log(K/n)=\log\log K+\log(1-\log n/\log K)
 \ge n^{2+11\delta}-o(1)\ge n^{2+10\delta}=n^\eta Y^3D^6 .
$$
El acoplamiento de [387] cubre de una vez la banda continua. Por eso los cortes elegidos después de mirar los pasos están cubiertos sin aplicar [386] a una lista aleatoria ni condicionar el éxito en las decisiones de búsqueda.

Los $O_m(n)$ intervalos se fijan antes de observar los relojes. Los tiempos de la malla carecen de marcas casi seguramente en todas las filas por numerabilidad. Las restricciones de los relojes son conjuntamente independientes, y también las restricciones del paisaje en intervalos de interiores disjuntos por [289] aplicado mediante [290]. Por tanto el producto de los acoplamientos de [387] da la ley conjunta correcta en cada lado. Incluso basta conservar de cada pareja los relojes de la losa y la hoja de referencia entre sus tiempos extremos. Se restituye cada campo completo con la ley condicional dada su propia lista. Sirven el producto numerable de configuraciones localmente finitas y los espacios de funciones continuas con convergencia en compactos, todos borelianos estándar. Por composición, los núcleos entre tiempos de malla quedan determinados. Las estimaciones marginales conservan sus probabilidades sin independencia del suceso de acierto. Para los supremos sirven los mayorantes medibles de [383] y el convenio de [360]. En una banda a tiempos fijos también se puede usar una lista densa en cada intersección efectiva con las celdas de filas.

En el acierto común las sumas en toda cadena admisible difieren en a lo sumo $C_m n\cdot n^{-1/3-J}$. En el fallo de probabilidad $O_m(n^{1-J})$, incluido el geométrico, se usa el momento de orden $2p$ de los supremos de $A^+$ y $\mathcal L$ sobre el compacto fijo ampliado de las consultas. Es uniformemente acotado por [383, (1)–(2)], sin crecimiento de los radios. Hölder añade $O(n^{(1-J)/(2p)})$ en norma $p$.

Redondeando cada tiempo a distancia $\le1/n$ se mantienen las abscisas reales y la duración queda $\ge1/(2m)$. En [383] con $a=0,b=1/n,L=m$, el costo en norma es
$$
 C_{m,p,\epsilon}\left(K^{-(1-\epsilon)/3}+n^{-(1-\epsilon)/3}+n^{-1}\right)
 =O(n^{-1/3+\delta}),
$$
incluida la derivada temporal de la forma. Esto cubre ambas convenciones de marcas aunque las filas varíen. El crudo en acceso simultáneo coincide con el campo con piso. El costo $C e^{-d M^2K}$ del fallo de ese acceso se obtiene directamente en el compacto original por [383], independientemente del costo de acceso de las losas cortas.

## 5. Exponente, cuantificadores y versiones

Para $\gamma<1/6$ positivo basta tomar
$$
 0<\delta<\min\{1/20,(1/3-2\gamma)/(1+11\gamma)\}.
$$
El entero de §4 satisface (2) y es comparable con $(\log\log K)^{1/(2+11\delta)}$. Se obtiene el exponente $(1/3-\delta)/(2+11\delta)>\gamma$. El extremo $1/6$ queda abierto. La prueba usa unidades exactas y centro afín, con constantes uniformes para parámetros deterministas $0<c\le c_0<1$ y fase común.

En la diagonalización, para cada $j$ se absorbe la constante mediante un exponente entre $\gamma_j$ y $1/6$ antes de fijar el umbral $K_j$. Las cajas con ambos parámetros iguales a $j+2$ son crecientes y agotan los compactos. El último índice admisible tiende a infinito. Desintegrando cada ley de pareja respecto del paisaje común y tomando el producto condicional numerable se preserva cada ley de pareja. La inclusión de compactos y la monotonía de normas dan los órdenes fijos pedidos. No se requiere independencia entre experimentos ni acoplamiento simultáneo sobre el continuo de direcciones.

Versiones de las entradas por prefijos SHA-256.

* [360, (1)](360_teorema_de_semilla_unificado_con_la_auditoria_interior.md) `b4cedc222cc6b988`, [381, (1) y §5](381_equilibrio_aproximado_y_tubos_en_tiempo_reducido.md) `83d506387d026a6a`, [361, (1)](361_descuento_cuadratico_y_lineal_en_toda_la_region_del_eje.md) `d9cb2f87a2dffe77`, [383, (1)–(2)](383_modulo_en_ventanas_crecientes_y_cartas_inclinadas.md) `e0e5a99d5e110c98` y [revisión de 383](revision_383.md) `47ddba094d8cb2b6`.
* [289, §1](289_leyes_limites_y_equilibrio_en_las_unidades_del_reloj.md) `9b4c417df89128ae` y [290, §3](290_identificacion_del_paisaje_con_reloj_a_radio_finito.md) `4fbb368284592d60` para la referencia.
* [387, (1)–(2)](387_busqueda_adaptativa_en_una_lamina_de_ancho_creciente.md) `66e0af13ec2a290d` y [revisión de 387](revision_387.md) `b4b866284b7e057f`. Los insumos [385](385_cortes_casi_optimos_simultaneos_por_dos_horizontes.md) `3eba4c4c3c0e254f` y [386](386_consultas_repetidas_con_precision_y_probabilidad_separadas.md) `a7c3b5e01ffe59ae` intervienen por esa nota.
* Cotejé [N322, §7.1](../../avances/auditoria_kpz/lecturas/revisar_campo.md) `1177801fe4d62fb2`, en particular líneas 218–225, [N319, §§1, 3 y 5](../../avances/auditoria_kpz/alternativas/finito_campo.md) `05e64be471630296` y [DEPENDENCIAS, LM12 y LC1–4](../../avances/auditoria_kpz/DEPENDENCIAS.md) `dddb292947183643`. Coincide también la versión de [N323](../../avances/auditoria_kpz/alternativas/cuspides.md) `4ed9301e1474127a`. El uso directo de N322 en [388] es geométrico. La tasa se deduce de los costos propios de [383] y [387], sin importar una estimación cuantitativa interior para las direcciones próximas al eje.
