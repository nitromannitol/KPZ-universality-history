# Revisión independiente de las secciones 44 a 46

**Artículo examinado** · *KPZ Universality for Ballistic Deposition and Convergence to the Directed Landscape*, versión del 15 de diciembre de 2026 conservada en [articulo_20261215_1311](../../historial/articulo_20261215_1311/BD_KPZ.pdf), páginas impresas 152 a 160. Verifiqué todos los archivos con el manifiesto SHA-256. El hash del PDF empieza por `f28781231fdcb97f`. Trabajé sobre esta versión sin consultar dictámenes ni registros de investigación.

## Dictamen y alcance

**El Lema 44.1, la Proposición 45.1 y el Teorema 46.1 pasan la revisión bajo las hipótesis precisas de la Proposición 41.1.** No encontré una afirmación falsa ni una laguna que requiera modificar esos resultados. A continuación reconstruyo la prueba, incluidas las justificaciones de los pasos en que una independencia o una cota más fuerte de la disponible habría invalidado el argumento.

El resultado se refiere al campo continuo. Para cada duración determinista positiva identifica la medida del par de perfiles brownianos con nivel de Lebesgue, prueba su reversión con cambio de signo y determina la ley del perfil completo de salida para **una** entrada fija. En particular admite condicionar en una entrada independiente del intervalo de evolución. La identificación conjunta con varias entradas en un mismo medio necesita el argumento posterior de las secciones 47 y 48.

Leí las secciones 41 a 43 para comprobar los insumos efectivos y rastreé las estimaciones discretas que invocan. Para la aplicación a deposición tomo como insumos los resultados previos de estacionariedad, localización, regularidad, límite browniano y compacidad enumerados abajo. El dictamen no certifica por sí solo todas las demostraciones discretas anteriores ni prueba la identificación conjunta posterior.

## 1. Insumos y ausencia de circularidad

Los argumentos de estas tres secciones requieren las siguientes propiedades. Los campos son continuos, estacionarios por traslaciones comunes en espacio y tiempo, se componen por máximo y suma y tienen restricciones independientes en intervalos temporales deterministas con interiores disjuntos. Para cada duración $d$, en unidades $\lambda=d^{2/3}$ y $\sqrt\lambda=d^{1/3}$, el núcleo $\mathcal K$ tiene control parabólico en cuadrados unitarios, uniforme en el cuadrado y en $d$. Para una browniana bilateral $\beta$ de varianza dos por unidad espacial, anclada a cero e independiente del núcleo, el perfil $\mathcal K(\beta+2u\,\cdot)$ reanclado tiene ley $\beta+2u\,\cdot$ y su media en cero es $u^2$. Se necesita, además, el acoplamiento local exacto salvo error de orden arbitrario de (41.5) para $d\le1$.

### 1.1. Del modelo discreto a los insumos

* Los Teoremas 19.1 y 20.2 dan los primeros enunciados. En particular la independencia en cortes deterministas se deduce en los núcleos crudos antes de interpolar. La composición se pasa con confinamiento de los puntos intermedios. Ninguna de estas operaciones usa una ley de transición ya identificada.
* Para $T=dS$ y una diferencia $m$ entre las esquinas izquierdas de dos intervalos unitarios, escribo $\delta=y_0-x_0$. Al cambiar el precio en $\Delta=\ell m/(aT^{1/3})$, el cambio de centrado dividido por $\sigma T^{1/3}$ converge a
  \[
  \frac{\ell^2}{a\sigma}\left(\frac{m^2}{2}-m(m+\delta)\right)
  =-m^2-2m\delta .
  \]
  Al sumar la parábola queda $\delta^2\le1$. El nuevo desplazamiento característico absorbe $m$ y deja una ventana acotada donde se aplican (15.1) y el encadenamiento espacial. Se usan la curvatura de la sección 38 y las unidades de la sección 39. Es lícito que el umbral de $T$ dependa del cuadrado fijo y de $d$, porque la constante obtenida al pasar al límite es común. El suelo $H^+$ sólo sirve para las cotas de momentos. La optimización usa el valor crudo en el evento de acceso.
* El precio de entrada $p=r-2u\sigma/(\ell T^{1/3})$ produce la deriva $+2u$ en el perfil corregido. La varianza límite es $\ell\chi/\sigma^2=2$ por las secciones 36 y 37. El control de todos los orígenes en el tubo de la sección 21 permite aumentar la ventana de optimización, pues $T|c(p)-c(r)|=O_u(T^{2/3})$. Para $j$ más próximo a $c(r)T$ la media corregida es
  \[
  \frac{T[v(p)-v(r)]-(p-r)j}{\sigma T^{1/3}}
  \longrightarrow \frac{2a\sigma}{\ell^2}u^2=u^2 .
  \]
  La integrabilidad uniforme se obtiene de la sección 39 para el ancla de entrada más próxima a $j-Tc(p)$ y de la sección 13 para devolverla a cero. La ley estacionaria de la sección 3 da la igualdad de los incrementos de salida con los de entrada. Un precio por vez basta.
* En la sección 42 el coste de salir de la franja de radio $D$ en la escala $\ell T^{2/3}$ es lineal en $D$ por la estimación simultánea de segmentos de la sección 18, tomando el extremo final como referencia. El peor valor parabólico en la ventana de consulta de radio $D^{1/3}$ es $-D^{2/3}$. Este margen permite exigir que todos los caminos óptimos de la ventana permanezcan en la franja, tanto en el original como en la copia. Una visita de retorno sólo usa las marcas conservadas. Las franjas disjuntas y las extensiones privadas dan independencia conjunta entre grupos. La igualdad sobre las parejas registradas es una condición cerrada en el producto numerable, de modo que la probabilidad límite de acuerdo es al menos el límite superior de las probabilidades discretas. La continuidad completa la ventana. Se agrega la browniana independientemente de todo el acoplamiento.

### 1.2. Cotejo externo del campo de referencia

Verifiqué la [versión 7 de Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309v7). La Definición 10.1, el Lema 10.2 y el Teorema 10.9 dan las propiedades del paisaje usadas aquí. A duración uno, la traslación común y la transformación oblicua dan las traslaciones separadas del núcleo tras sumarle la parábola. La Proposición 10.6 da la potencia $4/3$ del logaritmo y la cola con prefactor de orden $m^{12}$ de la sección 41. Los Teoremas 1.5 y 11.1 y (112)–(113) concuerdan en fila $-\lfloor nt\rfloor$, abscisa $t+2xn^{-1/3}$, centrado y escala con la sección 42.

En la construcción local de esa sección verifiqué la pérdida al extender el camino a tiempos $-1$ y $2$. Una salida pasa por $D\le |z-y|\le D+1$ y ambas duraciones a ese punto están entre uno y dos. Para $|x-y|\le D/4$ se pierde al menos
\[
\tfrac12[(3D/4)^2+D^2]-(D/4)^2=23D^2/32 .
\]
La cola de la Proposición 10.6 domina cualquier potencia inversa de $D$. El pegado por incrementos de cada fila conserva la recompensa en la franja aunque cambie la altura absoluta de la fila.

En la [versión 8 de Busani, Seppäläinen y Sorensen](https://arxiv.org/pdf/2203.13242v8), secciones 2.3 y 2.4, Teorema 2.1, Definición D.1 y Observación D.2, el parámetro $u$ tiene deriva $2u$ y coeficiente de difusión $\sqrt2$. La invariancia se afirma después de reanclar y requiere independencia del horizonte y el paisaje futuro. Para obtener la media absoluta se suma el nivel anterior y se usa independencia del segundo intervalo. Así $m_t(u)$ es aditiva. Completar el cuadrado en $x=ut+t^{2/3}z$ da $|m_t(u)-tu^2|\le C t^{1/3}$. Aplicar esta cota en $nt$ y dividir por $n$ da la igualdad exacta. La posible correlación entre el nivel a cero y el perfil reanclado no afecta esa suma.

### 1.3. La comparación en variación total de la sección 43

Contrasté la atribución del factor cúbico con la subsección *The cubic factor* de la [fuente TeX archivada el 13 de diciembre a las 17:51 UTC](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T175129Z/landscape.tex). Allí se obtiene una primitiva cúbica de una corriente cuadrática. Pude consultar el TeX de esa versión, mientras que el enlace directo al PDF no respondió. El artículo examinado demuestra por separado el resultado de variación total que necesita.

Rehice el argumento con un radio auxiliar $B$ para evitar confundirlo con el $L$ de (44.1). Para cada grado fijo, reemplazar la corriente en cero por la restringida a $[-B,B]$ y recortada a $[-B,B]$ cuesta una cantidad rápida en $B$. El control parabólico y la cota browniana con deriva Lipschitz mantienen esa estimación bajo la inclinación real de parámetro $|u|\le1$. La inclinación de ambos lados tiene densidad
\[
e^{u(\beta(B)-\beta(-B))-2Bu^2}.
\]
Sus derivadas divididas por la densidad son polinomios en $B$ y una gaussiana centrada de varianza $4B$ bajo la ley inclinada. Al comparar $B$ con un radio entre $B$ y $2B$, la media de la misma corriente restringida es idéntica como función de $u$. Quedan errores rápidos también para cada derivada. La suma diádica justifica derivar en cero el límite $u^2$ sin hipótesis de analiticidad de la corriente.

Para uno y dos intervalos la independencia local de los extremos, tras integrar las partes interiores de las inclinaciones normalizadas, da
\[
F(0,p)F(p,0)=1,\qquad F(0,p)F(p,q)F(q,0)=1.
\]
Con $J(p)=F(p,0)$ queda $F(p,q)=J(p)/J(q)$. Como $H(p,q;0)=1$, la derivada respecto del primer parámetro en $p=q=u$ sólo recibe la derivada en la tercera variable de $H(p,q;p-q)$. Resulta $J'/J=u^2$, luego $F(p,q)=\exp((p^3-q^3)/3)$ como serie formal.

Para una prueba boreliana acotada de los incrementos intermedios, los extremos externos aportan $F(0,u)F(v,0)=\exp((-u^3+v^3)/3)$. Dividir por ellos y deshacer la normalización gaussiana produce
\[
\exp\{B(u^2+v^2)+(u^3-v^3)/3\}\,\mathbb E\psi(W(\beta)).
\]
La longitud $b-a$ sólo interviene dentro de la prueba acotada. El cambio de $\psi$ se paga en el fallo de igualdad exacta sobre la lista, por unión y Cauchy–Schwarz. Los coeficientes restantes tienen cotas polinómicas en $B$, uniformes en la longitud y los sitios. En $a=b$ la corriente única lleva coeficiente $u-v$.

Tomando $B=\sqrt Q$, los dos incrementos exteriores de longitud $Q-B$ son independientes entre sí y de la terna localizada, pues esta última usa incrementos en $[a-B,b+B]$ y auxiliares independientes de la entrada. Las variables laterales antes de suavizar tienen normas de orden $O_p(\sqrt B)$, donde $p$ es el orden de la norma. La integral del resto de Taylor de grado $m-1$ de la densidad gaussiana es a lo sumo $C_mQ^{-m/2}|v|^m$ para desplazamiento lateral $v$. El coste medio es $O_m(Q^{-m/4})$. Los demás términos se comparan con los momentos mixtos anteriores y una función boreliana acotada del centro. Elegir $m\ge4j$ y precisión $B^{-2j}$ da (43.2). El suavizado es esencial para pasar de momentos a variación total. La ley lateral $\rho$ se elige una vez por $d,Q$, válida para los dos medios y para cualquier visita.

## 2. Lema 44.1 y cronología de las lecturas

En (44.2) el cambio de variable $z\mapsto w=h(x_0)$ tiene derivada de valor absoluto uno con entrada y núcleo fijos. Tras restringir $w$ y normalizar, $w$ es uniforme e independiente del par completo. Incluso en la presentación negativa no se ha revelado $Y(x_0)$ por separado. Sustituir simultáneamente la salida en la malla, incluido $x_0$, deja $w$ fijo y cambia la historia sólo si falla una de las igualdades de la localización. La probabilidad se acota antes de mirar la trayectoria de decisiones.

Comprobé los signos de una visita con entrada en $a$, final en $b$ y distancias ya divididas por $\lambda$. Escribo $U=\widehat Y(a)-\beta(a-Q)$ y $V=\beta(b+Q)-\widehat Y(b)$. La tabla da los incrementos en unidades de $\sqrt\lambda$.

| Presentación | Entrada a la columna de salida | Lectura interna | Regreso a la columna de entrada |
| --- | --- | --- | --- |
| Positiva | $U$ de ley aproximada $\rho$ | $W(\widehat Y)$ | $V$ de ley aproximada $\check\rho$ |
| Negativa | $-U$ de ley aproximada $\check\rho$ | $-W(\widehat Y)$ | $-V$ de ley aproximada $\rho$ |

En la negativa la columna de salida es la primera. El primer cambio inmediato observa $-V$ con $a=b$, por lo que sigue la regla común de primera a segunda columna. Un último cambio sin regreso sólo proyecta la terna. La simetría de la ley browniana cubre el signo del centro.

Para un itinerario fijado antes de imponer sus decisiones, cada visita con cambios en ambos extremos usa incrementos de entrada en $[a_0-q,b_0+q]$ y auxiliares con centros en $[a_0,b_0]$. Una visita inicial o terminal puede necesitar $\lambda D$ adicionales hacia el lado sin operaciones. Dos visitas sucesivas a la salida requieren un cambio de regreso y uno de reingreso, aun si no se lee ninguna celda intermedia. Por eso los centros quedan separados al menos $2q>2\lambda D$. Los intervalos de incrementos sólo se tocan en sus extremos. Los niveles absolutos podrían compartir ruido incluso al cruzar cero. En la terna se cancelan y sólo quedan incrementos disjuntos y los auxiliares independientes por grupos.

El paso delicado es el uso de un final de visita elegido a partir de lo ya visto. Para un prefijo numérico $p$ y un final posible $e$, sean $\pi_e$ la ley de la terna proyectada, $I_e(p,z)$ el indicador de las decisiones y $T_e(p,z)$ la historia prolongada. El núcleo exacto es
\[
K(p,C)=\sum_e\int I_e(p,z)\,\mathbf 1_{\{T_e(p,z)\in C\}}\,\pi_e(dz).
\]
Las leyes de todos los finales se realizan en un único experimento localizado sobre la malla completa. Los indicadores allí particionan los casos y el núcleo tiene masa uno. La decisión de volver se toma antes de ver el incremento de regreso. Para cualquier itinerario completo el producto de las leyes previas a los indicadores es exacto por las separaciones anteriores. Al multiplicar por los indicadores y sumar se obtiene la iteración de estos núcleos. Esta identidad evita condicionar en una visita de probabilidad posiblemente minúscula.

Cada final cuesta a lo sumo $C_j(1+H)Q^{-j}$ al restringir y proyectar. Hay a lo sumo $2(N+1)$ finales y $N+2$ operaciones agrupadas. Desagrupar da la misma historia de referencia en ambas presentaciones. Con $H=O(\lambda^{-6.01})$, $N=O(\lambda^{-1})$ y $D=\lambda^{-0.005}/8$, los dos errores de (44.3) son de órdenes
\[
O_j(\lambda^{0.005j-6.01}),\qquad O_j(\lambda^{0.01j-8.01}).
\]
Se elige $j$ después de fijar la precisión deseada. Esta cota uniforme permite reglas borelianas con datos fijos, incluso barreras independientes condicionadas. Revelar la otra columna dentro de una celda saltada o elegir la regla con información oculta del núcleo quedaría fuera del lema.

## 3. Proposición 45.1 y barreras opuestas

### 3.1. Dos casi contactos en un único perfil

En ambas presentaciones, los incrementos de la primera columna en las dos ramas orientadas desde un sitio fijo $x$ son brownianos independientes de varianza dos. Esto vale bajo la ley que ya restringió el nivel a $[-M,M]$, por el cambio a $w$. Para la primera desigualdad de (45.2) integro en $z=x-a$ y uso una misma trayectoria browniana en coordenadas de $f$. Es una identidad de integrales de marginales por Fubini. Para cada $z$ fijo, el fallo de la cota de oscilación desde $z$ en $[z,z+2q]$ cuesta a lo sumo $4\exp(-\alpha^2/(8q))=4e^{-Q/8}$.

Si $S$ es el supremo local finito de $f$, en el suceso $E_x$ el máximo global de $f-\beta$ está acotado por $S-\beta(z)+4\alpha$. Un maximizador local de $f$ ofrece al menos $S-\beta(z)-\alpha$ en el suceso de buena oscilación. Hay, por tanto, un punto a distancia vertical a lo sumo $5\alpha$ del máximo global.

Para una celda $I$ de longitud $\alpha^2$ que contenga tal punto, quitar a la browniana una función de altura $6\alpha$ sobre $I$ y rampas lineales en sus dos vecinas obliga a que todos los nuevos máximos estén en $I^+$. El reanclaje sólo agrega una constante. Para el cambio $\psi$ resulta
\[
\int(\psi')^2=2\alpha^2(6/\alpha)^2=72,\qquad
\left\|\exp\left(\tfrac12\int\psi'\,d\beta-\tfrac14\int(\psi')^2\right)\right\|_p=e^{18(p-1)} .
\]
La misma fórmula vale si el soporte cruza cero al separar allí los incrementos. Sea $Z_0$ el primer maximizador de $f-\beta$. Por Hölder, la probabilidad de contener el casi máximo está acotada por $C_p\mathbb P(Z_0\in I^+)^{1-1/p}$. El solapamiento de las ampliaciones es acotado incluso con extremos cerrados. Otra aplicación de Hölder da un número medio de celdas a lo sumo $C_p(1+L/\alpha^2)^{1/p}$. Cada una contribuye longitud a lo sumo $\alpha^2+2q\le3\alpha^2$ al conjunto de $z$. La densidad del traslado horizontal es fija y acotada. La primera cota se obtiene para $E_x$ y, cambiando signos, para $F_x$.

A $a,b$ fijos, al ordenar cada rama hacia afuera, los valores relativos son sumas parciales de incrementos independientes. La primera restricción es creciente en cada incremento y la segunda decreciente. Para una coordenada, comparar dos copias independientes da covarianza no positiva. Condicionar y repetir prueba la desigualdad para cualquier lista finita. En barreras semicontinuas con picos aislados una lista de racionales podría perder una restricción. Los máximos de $f_a$ y $-g_b$ sobre las celdas cerradas de mallas sucesivas, tal como propone el artículo, aproximan cada punto activo con exigencias al menos iguales. La continuidad de $h$ permite el paso a la lista numerable.

Así
\[
\mathbb P(E_x\cap F_x\mid a,b)
\le \mathbb P(E_x\mid a)\mathbb P(F_x\mid b).
\]
Al promediar aparece el factor $\alpha^4(1+L/\alpha^2)^{2/p}$. La independencia de $a$ y $b$ es indispensable para esta factorización. Para la medibilidad, el máximo de una barrera superiormente semicontinua en una ventana cerrada trasladada es superiormente semicontinuo en el traslado. El máximo global contra la función continua trasladada es Lipschitz en norma uniforme en el compacto de soporte. El primer maximizador se determina por comparación de máximos sobre subintervalos cerrados. Todo esto permite barreras de altura arbitraria o activas en un solo punto.

### 3.2. Ensayo de las decisiones y coste de perder una celda

La buena oscilación conjunta en dos celdas consecutivas se sigue de oscilaciones marginales a lo sumo $\alpha/4$ y una diferencia entre columnas a lo sumo $\alpha/2$ en el extremo izquierdo. El cociente $\alpha/\sqrt q=\sqrt Q$ da cola gaussiana rápida y la diferencia de niveles tiene todas sus normas de orden $O_p(\sqrt\lambda)$ por la sección 41. En la malla fina el cociente es al menos $\lambda^{-1}$. Los recuentos son polinómicos y todas las cotas se imponen antes de decidir.

La condición continua en los desplazamientos verticales es
\[
u\le \inf_x(h(x)-f_a(x)),\qquad
v\ge \sup_x(h'(x)-g_b(x)).
\]
Al usar el valor izquierdo del perfil y el extremo de cada barrera en los subintervalos cerrados, **cada uno de los dos umbrales globales** cambia a lo sumo $\lambda^2$. Las densidades acotadas de $u,v$ dan coste $C\lambda^2$, sin multiplicar por el número de subintervalos.

La regla conserva un certificado para la columna omitida en la celda actual. Al continuar, lo expide para la otra columna en la próxima celda. Al cambiar, certifica la columna actual en esta celda y en la próxima, donde pasará a ser la omitida. Todas las verificaciones usan el mismo valor observado $w_x$ en el extremo izquierdo. La oscilación conjunta de dos celdas cubre esos certificados, incluido el caso de cambios consecutivos. El primer certificado es gratuito porque los soportes trasladados dejan celdas vacías en los bordes para $d$ pequeño. El último paso usa la celda ficticia segura. En buena oscilación, aceptar implica cumplir la prueba de malla.

Si se satisfacen prueba continua y prueba de malla, un rechazo exige que ambas restricciones sean inseguras en la unión $J_x$ de dos celdas. En cualquiera de los dos órdenes de columnas, esto implica
\[
I_x+v-2\alpha\le w_x\le S_x+u+2\alpha,\qquad |w_x-h(x)|\le\alpha.
\]
El máximo de $f_a$ y el mínimo de $g_b$ en $J_x$, evaluados en las restricciones verdaderas, proporcionan los extremos faltantes. Así
\[
u\in h(x)-S_x+[-3\alpha,\alpha],\qquad
v\in h(x)-I_x+[-\alpha,3\alpha].
\]
Por $h\ge f_a+u$ y $h\le g_b+v+\alpha$ en los respectivos soportes se deducen $E_x,F_x$. Estas ventanas y los dos sucesos sólo usan $a,b,h$. Al quitar la información de la ruta y de la segunda columna se puede integrar exactamente con los desplazamientos verticales independientes. Las dos ventanas de longitud $4\alpha$ dan un coste adicional $C\alpha^2$. La probabilidad de rechazo indebido por celda queda acotada por $C_p\alpha^6(1+L/\alpha^2)^{2/p}$.

El Lema 44.1 compara las probabilidades de aceptación a barreras fijadas. El error total de ambas presentaciones, con el factor de masa $2M$, se acota salvo términos rápidos por
\[
C_p M\left[\lambda^2+N\alpha^6(1+L/\alpha^2)^{2/p}\right].
\]
Aquí $M=\lambda^{-0.02}$, $N=O(\lambda^{-1})$, $\alpha=\lambda^{0.49}$ y $L/\alpha^2=\lambda^{-0.99}$. Para $p=50$ los exponentes son $1.98$ y $2.94-1-0.02-0.0396=1.8804$. Ambos superan $9/5$, que da $d^{6/5}$. La uniformidad es en las formas de las barreras **promediando** los cuatro traslados independientes sobre intervalos de longitud positiva fija.

## 4. Teorema 46.1 y sustitución de un intervalo

### 4.1. Niveles, transpuestas y sentido temporal

Para $h=z+\beta$ y $k=z+P_T\beta$ la longitud admisible en $z$ es
\[
\left(\min_j[g_j-(P_T\beta)(y_j)]-\max_i[f_i-\beta(x_i)]\right)_+.
\]
Se integra la parte positiva de esa variable. En la presentación negativa la condición equivale a la positiva con listas $-g,-f$. Para barreras generales, $P_T h\le G$ equivale a $h\le-P_T^\top(-G)$ al exigir cada oferta por separado. En el caso negativo, escribiendo ahora $h=-z-\beta$, la primera columna presentada es $-P_T(-h)$. Su condición inferior equivale a $h\ge P_T^\top F$, y la segunda columna exige $h\le G$. Esto demuestra las dos identidades de (46.4) por álgebra y simetría de la entrada browniana.

La interpolación $J(s)$ tiene barrera inferior $R_s^\top f$ y superior $-A_{T-s}^\top(-g)$. Para pasar de $s$ a $s+d$ fijo las formas exteriores
\[
F=R_s^\top f,\qquad G=-A_{T-s-d}^\top(-g).
\]
La transpuesta actúa primero con el tramo final. En $J(s)$ se puede generar la cota superior como $-A_d^\top(-G)$ con una hoja inicial fresca. En $J(s+d)$ se puede generar la inferior como $R_d^\top F$ con otra hoja inicial fresca. Las dos formas exteriores son independientes porque proceden de campos independientes. La independencia temporal y la estacionariedad dan las leyes requeridas para cada término de la diferencia. Sería incorrecto identificar, trayectoria por trayectoria, $R_s$ con el tramo final de $R_{s+d}$ en la realización original. En (46.5) basta identificar las dos esperanzas, lo que sí queda justificado.

Para desplazamientos fijos de las listas, la traslación espacial común aplicada por separado a cada campo exterior y la adición de constantes dan la ley de $F(x-a)+u,G(x-b)+v$. Se puede generar primero el par original y luego trasladar. No se requiere igualdad de procesos conjuntos en el parámetro de traslado.

### 4.2. Dos recortes en medida infinita

Para listas fijas y desplazamientos acotados tomo $C$ mayor que todas las posiciones trasladadas en valor absoluto. Para cada $s$ determinista, incluso en los dos extremos $0,T-d$, se puede elegir $V\ge1$ independiente del nivel $z$, con momentos de todo orden uniformes en $s,d$, tal que
\[
F_*(x),-G_*(x)\le V(1+|x|)^{1/4}-T^{-1}(|x|-C)_+^2,\qquad
|\beta(x)|+|Y(x)|\le V(1+|x|)^{3/4}.
\]
La primera desigualdad usa (41.7) para cada duración exterior positiva. Si alguna es cero vale directamente para picos. La segunda se obtiene de la ley browniana de los incrementos del resultado reanclado y del control de su nivel a cero. En un punto $x_f$ de la primera lista y otro $x_g$ de la segunda se cumple $F_*(x_f)\ge -V$ y $G_*(x_g)\le V$, usando las ofertas diagonales. Ambos puntos sobreviven al recorte a $[-L/2,L/2]$ hecho **antes** de trasladar.

Incluso tras quitar restricciones lejanas, en la presentación positiva se necesita
\[
F_*(x_f)-\beta(x_f)\le z\le G_*(x_g)-Y(x_g).
\]
En la negativa se necesita
\[
-G_*(x_g)-\beta(x_g)\le z\le -F_*(x_f)-Y(x_f).
\]
En ambos casos $|z|\le C'V$. Esto prueba finitud, también para $J(s)$ usando una sola browniana. En $V\le L^{1/2}$ y $|x|\ge L/2-C$, el término cuadrático domina $C'L^{1/2}(1+|x|)^{3/4}$ por un factor que tiende a infinito. Toda restricción omitida se cumple. Además la primera columna en $x_0$ tiene módulo a lo sumo $C''L^{5/4}<M=L^2$, incluso cuando esa columna usa $-Y$. Así, los dos recortes son inocuos en ese suceso.

En el complemento la diferencia simétrica de los niveles admisibles queda dentro del mismo intervalo $[-C'V,C'V]$. Para cualquier $m>1$ el coste medio es a lo sumo
\[
2C'\mathbb E[V\mathbf 1_{\{V>L^{1/2}\}}]\le C_m L^{-(m-1)/2}=C_m\lambda^{(m-1)/200}.
\]
Se controla la masa de Lebesgue perdida o ganada, incluso si el primer recorte agranda el conjunto y el segundo lo achica. Basta uniformidad para cada tiempo determinista. No se toma el supremo aleatorio del control sobre tiempos arbitrariamente breves.

### 4.3. Suma y reversión

Por (46.5), la desigualdad triangular dentro de la esperanza de las formas y (45.1) aplicada después de condicionarlas, se obtiene $\sup_s\mathbb E_*|J_*(s)-J_*(s+d)|\le C d^{6/5}$. Con los mismos cuatro desplazamientos en todas las diferencias y $d=T/n$ el coste es $CTd^{1/5}$. La masa en los extremos es independiente de $n$. La esperanza del valor absoluto de su diferencia debe ser cero. Para listas finitas la fórmula de longitud de niveles es continua en los cuatro desplazamientos por continuidad de los perfiles y dominación integrable en compactos. Tomar los intervalos con cero interior da la igualdad exacta sin desplazamientos. No se hace tender a cero la longitud de los intervalos de muestreo en una cota que depende de ella.

En $D_n=\{h(0)\ge-n,\ k(0)\le n\}$ ambas medidas del par tienen masa finita por la fórmula anterior con un pico por lista. Los rectángulos racionales de (46.7) intersectados con $D_n$ forman un sistema cerrado bajo intersecciones, pues se conserva la exigencia más fuerte en sitios repetidos. Las restricciones ya presentes en $D_n$ permiten probar una sola columna. Las evaluaciones racionales generan la sigma-álgebra boreliana del producto de espacios de funciones continuas. Unicidad de medidas finitas en cada $D_n$ y agotamiento dan $\nu_{A,T}=\iota_\#\nu_{R,T}$. Repetir el argumento con dos copias independientes de $R$ prueba $\nu_{R,T}=\iota_\#\nu_{R,T}$ y completa (46.1).

## 5. Del par a un perfil determinista

La medida de la primera coordenada está soportada en $\mathcal C_*=\{h\in C(\mathbb R)\mid h(x)/(1+|x|)\to0\}$, con norma uniforme del cociente. Es un espacio separable por identificación con $C_0(\mathbb R)$. El requisito en las colas y las bolas se verifican con evaluaciones racionales y márgenes numerables. Por eso las restricciones usadas en (46.1) son borelianas en la topología local uniforme.

Cada bola abierta de radio $\varepsilon$ tiene masa finita por la coordenada en cero. Para ver positividad, elijo $D$ grande de modo que el centro $h_*$ tenga módulo a lo sumo $\varepsilon(1+|x|)/8$ en las colas. Dentro de $[-D,D]$ la aproximación uniforme con error $\varepsilon/8$ tiene masa positiva por aproximación poligonal, intervalos abiertos para nivel e incrementos y puentes próximos a sus cuerdas en una partición suficientemente fina. Los incrementos exteriores son independientes de esta aproximación. La probabilidad de que en alguna de las dos ramas superen en módulo $\varepsilon(1+|x|)/4$ desde su extremo se acota por
\[
C\sum_{j\ge0}\exp(-c\varepsilon^2 2^jD).
\]
Se puede hacer menor que uno sin perder positividad en el compacto. En las colas la suma de los errores de borde, del centro y de dichos incrementos queda estrictamente por debajo de $\varepsilon(1+|x|)$.

Para una bola acotada de $\mathcal C_*$ existe una cota común $|h(x)|\le C(1+|x|)$. En destinos compactos la parábola de (41.7) y la oferta en cero confinan todas las optimizaciones a un mismo intervalo $[-K,K]$ para casi toda realización. En ese compacto de destinos,
\[
\|P_T h-P_T h'\|_\infty\le(1+K)\|h-h'\|_*.
\]
Para cada prueba continua acotada $\phi$ de la salida, $h\mapsto\mathbb E\phi(P_T h)$ es continua por convergencia dominada. Sus medias sobre bolas coinciden para $A$ y $R$ por (46.1). Encoger una bola en torno a cualquier centro da igualdad en ese centro. Esto evita tener que escoger versiones de probabilidades condicionadas en perfiles individuales de masa cero.

Para picos finitos, los $h_m$ de las líneas 193 a 197 de la sección 46 pertenecen a $\mathcal C_*$ y decrecen al perfil singular. La cota superior $h_1$ y una oferta activa fija confinan los maximizadores. Si $x_{m_k}\to x_\infty$ a destino $y$ fijo, para todo $j$ se tiene
\[
\limsup_k (P_T h_{m_k})(y)\le h_j(x_\infty)+P_T(x_\infty;y).
\]
Hacer $j\to\infty$ obliga a $x_\infty$ a ser activo y da la cota superior correcta. La inferior es inmediata. La salida límite es un máximo finito de funciones continuas y la convergencia monótona es uniforme en compactos. Para entradas continuas de crecimiento a lo sumo lineal o continuas en un intervalo compacto e inactivas fuera de él, las listas crecientes densas en el dominio activo recuperan el supremo por continuidad. La coercividad o la compacidad aseguran continuidad de la salida. Esto incluye el intervalo reducido a un punto.

La aplicación a entradas aleatorias independientes se justifica por las mismas aproximaciones. Para perfiles continuos en la recta o en un intervalo compacto determinista, la salida en cada destino se escribe como supremo sobre una lista densa fija, agregando los extremos finitos. Es una función medible del perfil y del núcleo. Integrar primero respecto de la hoja independiente da la igualdad condicional para cualquier dato exterior que determine la entrada. Este es el caso tanto de los $H_i$ por separado como del único perfil pegado $F$ en la sección 48.

## 6. Intentos de refutación y precisiones editoriales

| Posible fallo | Comprobación |
| --- | --- |
| Una visita con regreso inmediato reutiliza una variable de la lectura anterior. | Con $a=b$ la terna sigue incluyendo ambos incrementos laterales. Se proyecta el faltante al iniciar o terminar. Dos visitas a la salida quedan separadas por dos celdas de cambio. |
| Las decisiones raras amplifican los errores de comparación. | Las masas restringidas se suman sin dividir por probabilidades de decisión. El núcleo por prefijo escrito en el apartado 2 es una posible ampliación de las líneas 127 a 146 de la sección 44. |
| Un pico aislado se pierde en los ensayos de malla. | Los extremos de las barreras se computan sobre subintervalos cerrados completos. Aproximar la barrera sólo por valores racionales fallaría, por ejemplo, en un único pico de posición irracional. |
| La correlación de ambas columnas invalida multiplicar probabilidades de contacto. | Se pasa a dos restricciones opuestas sobre los incrementos de la primera columna. La independencia que se usa después es la de los cuatro desplazamientos. |
| Un recorte con probabilidad de fallo pequeña tiene coste de Lebesgue no controlado. | Las dos ofertas retenidas dan las ventanas explícitas para $z$ del apartado 4.2. Sería útil imprimirlas para evitar confundir ambos niveles de la presentación negativa. |
| Al pasar al tiempo total se necesita invariancia por inversión del campo candidato. | (46.4) es una identidad de ofertas. La inversión de la medida del par se deduce al final por comparación de dos copias independientes. |
| Igualar la ley de cada salida determina automáticamente su acoplamiento. | En la sección 47 una lista de umbrales para una única columna se codifica como una sola entrada de picos. En la sección 48 las cancelaciones lineales sólo usan expectativas condicionales individuales y el caso compatible usa un único perfil. Los términos mixtos necesitan el control adicional de esa sección. |

**Clasificación final.** Sin contraejemplo al enunciado ni paso sustantivo pendiente de reparación en las tres secciones examinadas. Las dos ampliaciones indicadas son sugerencias de exposición. La ganancia de orden $d^{6/5}$ es una cota promediada para un intervalo corto. La ley de transición para cada entrada determinista admitida es una igualdad exacta al tiempo fijo $T>0$.

