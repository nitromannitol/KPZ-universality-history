# Revisión a ciegas del artículo inglés, §§24–31

15 de diciembre de 2026, Santiago de Chile.

**Dictamen.** No encontré una implicación matemática sin justificar en el bloque examinado, tomando como insumos los resultados anteriores que se detallan abajo. En particular, la probabilidad positiva de §31 se obtiene para cada par de exteriores admisibles y el intercambio posterior vale simultáneamente para todas las modificaciones que pasan los dos tests. Detecté dos remisiones LaTeX rotas. Preciso también el alcance probabilístico del acoplamiento, que importa para sus aplicaciones.

Leí los ocho textos completos. Consulté los enunciados, convenciones y argumentos pertinentes de las secciones anteriores. No certifiqué todas las demostraciones anteriores ni ninguna inferencia posterior a §31. No usé otros dictámenes, simulaciones ni resultados de otros modelos.

## 1. Elección del centro y frecuencia

- En §24, líneas 41–89, la cota de corte de §8 admite el paso común $h=1/B_{s_k}(r)$ con horizonte $2s_k$ para los precios vecinos. La hipótesis espacial a orden $8p$ se sigue de §13 para cualquier orden fijo, también para la entrada estacionaria independiente del futuro. Con la dirección propia $c(z)$, §14 da una cota $C_p(h^{-2}+2s_k U(z,h))$. El cociente entre esta cota y la separación determinista de las características es a lo sumo $C_p b^{-\alpha\theta}2^{-k(\alpha\theta-\lambda)}$ una vez absorbido $L$. Esto paga cualquier potencia aumentando el orden. Al comparar dos edades se cortan ambos caminos a la edad más corta. El camino al destino derecho de precio mayor empieza a la izquierda y el intercambio da la desigualdad de incrementos con el signo indicado.
- Los fallos de orden contra el equilibrio sólo intervienen en Borel–Cantelli. Los testigos $G_k$ que se guardan leen exclusivamente relojes de líneas de edades finitas. De conservar el propio fallo contra el equilibrio dentro de $G_k$ se perdería la independencia necesaria para §24, líneas 175–218. El texto evita ese paso. Para intervalos asignados disjuntos las franjas de pasado son disjuntas. La extracción voraz pierde a lo sumo un factor tres en longitud entera.
- Para los caminos, §18 permite elegir $V_k$ a partir de su franja temporal y da todos los momentos. En la suma por escalas el exponente $\theta(1-2\xi-1/16)>3\theta/4$ alcanza para las dos colas geométricas. El descuento se transforma con el factor $B/B_{\sigma S}$ porque $R=B^2$. La prueba de un solo lado de §24, líneas 230–259, usa condicionamientos sucesivos en clases de residuos. La prueba hacia atrás requiere listas fijadas por el futuro. La que va hacia adelante admite el pasado. Se pagan por separado.
- Los centros enteros posibles y las ventanas se ensayan antes de seleccionar la separación. El redondeo $u_0=\lfloor u\rfloor$ deja margen temporal y la estimación de §24, líneas 263–280, es simultánea en los caminos de déficit acotado. El tiempo $u$ no necesita ser un tiempo de parada. La reflexión para la dirección contraria cambia precio, dirección y convención extrema.

## 2. Recompensas locales y puertas

En §25, líneas 15–38, el corte en la visita libre sólo requiere que alguna de las dos porciones alcance la mitad de la puntuación, por aditividad de $Z$ y subaditividad del diámetro. Los productos se toman sobre pasos deterministas. El exponencial de §18 deja parte del descuento para sumar la celda libre. Con $R_s\asymp R/k^2$ se obtiene el coste de excursión $\exp(-d a_* k^2)$, que domina la pérdida $\exp(Ck)$ porque $a_*k\to\infty$. El límite inferior para $p(h)$ usa §17 en pasos con extremos deterministas. La desviación por redondeo y por el eje aproximado entra en las ventanas para $S$ suficientemente grande después de fijar $\delta$.

En §25, líneas 127–222, el recubrimiento por traslaciones usa un número acotado de intervalos de la cara inicial, simultáneamente para todos los prefijos. La comparación de $q_4$ con $p$ permite elegir un nivel antes de mirar los relojes. Los dos testigos de la desigualdad de ocurrencia disjunta de §2 incluyen los saltos sin premio y pueden acabar en tiempos distintos. El primer índice aleatorio de exceso sirve para probar que existe un índice determinista $j_*$ con probabilidad suficiente. Se retienen sólo las tres condiciones del prefijo en ese índice. Esto deja libre el resto y permite imponer las conexiones con probabilidad al menos $1/2$.

El suceso local $E_i$ puede contener condiciones decrecientes. La asociación de §1 se usa con el mayorante creciente $A_i$ y la inclusión $E_i\subseteq A_i$. Para un suceso decreciente, el factor es
$$
\prod_i \frac{\mathbb P(A_i)}{\mathbb P(E_i)}\le (4 C_0 M)^{\#\{i\}} .
$$
Para sucesos de la configuración con las bandas interiores reemplazadas, la independencia de esa configuración respecto de los $A_i$ da el mismo cálculo. Uno o dos centros dejan una pérdida polinomial. Todo camino que evita esas bandas conserva sus usos originales. Los que las visitan y salen con diámetro al menos $a_*$ pagan la estimación de excursión, incluso con retornos.

En §26, líneas 35–62, el fallo de la conexión a cada salida es decreciente, pues se permiten marcas ignoradas. La estimación de §19 se aplica en unidades de $\sigma S$ y con parámetro $\sigma$, válido para $S$ grande a $\sigma$ fijo. Las condiciones (iii) y (iv) del original y (iii)–(v) del reemplazo bastan para el error uniforme $H+14C$. Los extremos fuera de $K^+$ se controlan mediante (iii). Dentro de $K^+$ se usa $11^{3/4}<7$. La contracción propaga el error de las modificaciones anteriores sin volver a muestrear relojes.

En §26, líneas 147–213, una trayectoria a un punto del nivel exigido necesita ambos intervalos cortos activos. Cada premio omitido cuesta al menos doce antes de los errores. La trayectoria alcanza $h_i^0-2$ en el primero, donde el umbral de encuentro usa margen cuatro. Para dos muestras con la misma prueba local, los dos prefijos son candidatos en los mismos relojes. La construcción inicial se fija independientemente del nivel final pedido. Para un camino inactivo que haya recogido algún premio, $D\ge r_0-3a_*$ y la suma de diámetros descontados es al menos $D-2a_*\ge3D/4$. Esto paga los premios de ambos intervalos aun si el camino cambia de centro. El corolario de encuentro usa independencia de franjas deterministas y el mismo argumento para cualquier par de extremos.

## 3. Cambio de grupo y reconstrucción

1. En §27, líneas 28–64, la consistencia se obtiene sustituyendo porciones óptimas con la misma convención extrema. El mínimo y el máximo conservan el par de pagos terminales para la misma lista. En listas distintas ordenadas, conservan la asignación a los grupos. Un aumento estricto de $D$ impide incluso un encuentro posterior de la continuación anterior con $Y$, pues seguir $Y$ hasta ese encuentro deja una oferta al menos tan buena. Una simple igualdad de costes no serviría.
2. La cota de edad de §27 aplica §21 a destinos deterministas antes de elegirlos con las alturas. Para el extremo joven, $2\Theta b'<\beta$. Para el viejo, $R_{n^K}\ge d n^{K/2}$ y $K$ se elige suficientemente grande. El cono de §1 controla el lugar. Con $D_j\le B_j$, el déficit hasta el terminal de cada continuación usada está acotado por $B_j$ al agregar el tramo inicial de $Y$. El coste de competir con el máximo del grupo incluye además la pérdida no negativa por elegir ese terminal. El confinamiento justifica las truncaciones deterministas en §27, líneas 130–173.
3. La exclusión del rival en §23 se aplica a la elección hacia el sitio de $Y$ en $0.9$, dentro de una ventana determinista. Cubre de una vez todos los rivales de premio suficiente. La estabilidad se aplica con entrada reanclada en $0.2$ para los prefijos y con ambas listas de continuación en $0.9$ para los sufijos. En la lectura inversa se mantiene el término físico $r(j-i)$ y cada marca sigue situada en su sitio físico de llegada. Las ventanas posibles son finitas con cota independiente de $\zeta$. Así se elige $\rho$ antes de reducir $\zeta$.
4. En §28, líneas 60–88, fijada la lista completa, la prohibición de las franjas posteriores elimina toda dependencia de sus rellenos en cada condición relajada anterior. $V_0$ es exterior a la franja examinada. Los pagos de las porciones externas para $V_1$ permiten toda conexión interior entre los extremos. El testigo central excede estrictamente $V_0-2^{-w_j}B_j$ por la unidad de holgura. El margen de §22 es válido incluso si $2^{-w_j}B_j=1$. La integración puede hacerse en orden decreciente con el indicador de exterior de probabilidad condicional positiva.
5. En la reconstrucción de §28, líneas 101–209, la separación entre índices paga el error total de entrada por una serie geométrica. El destino auxiliar empieza a la derecha de $Y$ en la cara inicial de la franja siguiente. La estabilidad de prefijos lo hace coincidir con $Y$ hasta después del corte $0.9$ de la escala actual. Desde la salida modificada, la comparación de continuaciones al destino auxiliar y al segundo grupo mantiene la primera débilmente a la derecha de $Y$ a partir de $0.8$. El primer camino sigue la continuación protegida a la izquierda. La marca común en la franja garantiza un encuentro en su cara de llegada. El aumento estricto asegura separación desde $\tau_j$. El supremo de encuentros, incluyendo límites izquierdos, localiza el inicio en $O(2^{l_j})$ puntos de la malla. La posición del primer camino deja a lo sumo 402 centros.
6. Condicionado el exterior de una lista fija, dos rellenos independientes dan $e q'\ge e p_*^k$. Sólo donde $e>0$ se divide. Al integrar cada $q'$ se recupera la misma ley ordinaria, pues el procedimiento de enumeración y el anclaje son comunes y no leen el centro original. La suma de las probabilidades de inclusión queda acotada por el número de propuestas. El agrupamiento final por valores constantes de $D_j$ cobra cada demora adicional a un índice irregular, con coste adicional máximo cinco en el grupo final. Suprimir las demoras largas y tomar una clase módulo $H_0$ conserva peso proporcional a $N$. El umbral $w_*$ se elige después de todas las constantes de reconstrucción.

## 4. Exteriores, referencias y muestreo por bandas

**Ley condicional de §29.** Para cada celda determinista se ancla en un pasado anterior y se exponen los relojes de fuera. La ley del interior es el producto ordinario. En el test oculto de §29, líneas 164–186, el condicional de fallo de $V_k$ se calcula integrando sólo la intersección con la región. Por tanto el resultado depende únicamente de los relojes exteriores en las franjas temporales de $k$. Al tomar para cada $k$ el máximo sobre las celdas candidatas y los índices $j$, se conserva la independencia entre $k$ en un centro fijo. Los candidatos se enumeran antes de observar el centro aleatorio. La estimación de frecuencia no permite por sí sola atribuir la ley ordinaria al interior de una celda seleccionada por contener la separación.

**Preferencias y saltos.** La variación de $P_1-P_2$ entre los sitios de los dos ganadores es exactamente la suma de las dos pérdidas cruzadas dividida por $B$. Los dos términos tienen el mismo signo. La monotonía permite pasar de $u+S$ al corte 2. Los módulos simultáneos de §19 y el confinamiento de §24 restringen el máximo de las continuaciones a una misma ventana en el corte 3. Se requieren ambos módulos en los dos puntos de malla. En el control del salto artificial de §29, líneas 269–303, basta registrar su orden entre las marcas y su desplazamiento. La corrección afín cancela al sustituir el prefijo por el óptimo hasta la cara receptora. El cono de §1, la cola de §5 y la fórmula de inserción de §1 antes de cada marca dan coste $O((\log n)^4/B)=o(1)$ en toda la caja polinómica. Finalmente sólo se guarda la propiedad exterior de los caminos que evitan la región.

**Relleno de referencia.** Cada auxiliar de §30 es ordinario, condicionalmente a los dos exteriores fijados, por la extensión independiente fuera de la región. Pueden compartir el centro. Las cuatro cotas de segmentos se pagan sumando sus probabilidades de fallo al coste del encuentro. En §31 los extremos de los conectores del mismo signo se desplazan en sus unidades a lo sumo en orden $m^{2\Theta-1}+o(1)$ con $m$ fijo al hacer crecer $S$. El momento de §15 y el acceso dan probabilidad total de fallo a lo sumo $C_p m^{1-p\theta}$ eligiendo primero $p\theta>1$. Los módulos para todos los prefijos de duración al menos $\beta_0/2$ proceden de §19. El descuento lineal y las cotas inferiores en compactos transfieren los máximos auxiliares a los relojes reales al tomar $W$ grande.

**Elección de premios.** La diferencia de valores $Z^\nu+P_e(T^\nu)$ da preferencia a signos opuestos con margen $d/2$. Las solicitudes restan $U_l^\nu$ y una vez $M^\nu$, y suman una vez $Z^\nu$. La cota inferior de §31, líneas 132–144, reserva al menos una unidad de $\varepsilon_0$ adicional al sumar los errores indicados. Para un camino que se pierde una puerta, el supremo sobre $Z_*$ en la cota superior es finito por el término lineal negativo y los exponentes sublineales. Esto permite elegir $H$ antes de $\pi,\sigma$. Al cambiar de signo, el conector rinde a lo sumo $-10-2A_0$ frente a $U_l^\nu\ge-1$. En el primer cambio posible quedan $2A_0$ para absorber la diferencia de los dos $M$. Como $2E_0+\delta_0<\min(1,d/2)$, los caminos relevantes usan todas las puertas con el signo de su grupo, ganan en cada una al menos lo pedido menos uno y atraviesan la zona central con premio al menos $-1$.

**Prueba de la probabilidad en §31, líneas 189–226.** Fijemos para una muestra, una puerta y una solicitud determinista $h$ la banda $B'$ y los relojes auxiliares $o$ del resto de esa puerta. Con $\mu$ la ley ordinaria de la banda, considérese
$$
g_h(o)=\frac{\int \mathbf 1_{E_h}(b)\mathbf 1_{G_{0,h}^c}(b,o)\,\mu(db)}
                  {\mu(E_h)} .
$$
Se tiene $\mathbb E g_h\le\pi$ bajo la referencia auxiliar ordinaria porque $E_h$ sólo lee $B'$. Markov y la unión sobre el menú finito dan coste $C_{\rm list}\sqrt\pi$ antes de condicionar en el éxito de la preparación o de seleccionar solicitudes. El tamaño se acota con $H,C_0,m,\varepsilon_0$ ya fijos. Después, con todas las referencias dadas, se regeneran las bandas con su ley ordinaria en **todos** los resultados. Se conserva así la marginal de cada región condicionada en su exterior. Las dos primeras puertas comparten geometría, niveles, redondeos, pruebas y relojes entre muestras. Cada una condiciona una sola variable de banda por un solo suceso. Los $2m$ rellenos restantes son independientes. Condicionar en los $2m+2$ sucesos locales deja para cada fallo el correspondiente $g_h(o)\le\sqrt\pi$. La unión sobre los $2(m+2)$ tests auxiliares cuesta a lo sumo $2(m+2)\sqrt\pi$. Se obtiene exactamente
$$
(p_c/4)p_\sigma^{2m+2}\bigl(1-2(m+2)\sqrt\pi\bigr)>0 .
$$
No hay división de un error incondicional por la probabilidad pequeña de todos los premios. Tampoco se precisa independencia de los fallos entre muestras.

## 5. Retornos, empalmes y coincidencia exacta

**Salida del entorno grande durante una puerta.** En §31, líneas 228–272, se conservan las componentes de $|x|\le W/2$ que visitan una banda. Si el camino sale de $W$, cada componente tiene al menos un extremo en el nivel de corte, salvo $1/R$, y diámetro al menos $W/4$. Las extensiones hasta las caras de la puerta cuestan a lo sumo uno cada una y tienen diámetro a lo sumo uno por ambas estimaciones de §18. Permanecen en los relojes comunes sin tocar las bandas. Cada pieza extendida es inactiva en el auxiliar por diámetro. El descuento ocho da $U_i\le-4D_i$ después de quitar los añadidos. Las piezas complementarias se leen en la referencia real, con extremo controlado y $U'_i\le1-4D'_i$. Para $M\ge1$ hay a lo sumo $M+1\le2M$ de ellas, absorbidas por $\sum D_i\ge MW/4$. Los cortes pueden hacerse antes o después de una marca, asignando su uso exactamente una vez. La suma de diámetros domina el global. La prueba permite cualquier número finito de retornos.

**Modificación profunda dentro del centro.** En §30, líneas 127–175, la alternancia de niveles $1,3/2$ mantiene las piezas interiores en radio dos, y las exteriores en relojes intactos porque el cambio está en radio $1/2$. Las piezas intermedias pagan al menos $1/3$ de diámetro cada una con el redondeo. El coste del salto, incluso su descuento, es
$$
O\bigl(R_0(B^{-1}+q^{-\theta}/R)\bigr)
\le C R_0 S^{-\theta}=o(q^\theta)
$$
por $B\ge d S^{1/4}$, $\theta\le1/4$ y $qS\ge n^{1/4}$. Las escalas descendientes son suficientemente pequeñas después de fijar $W$ y $\beta_0$. La cota central confina todo tramo relevante en radio $1/8$. Para comparar los máximos de §30, líneas 177–209, se mantiene el extremo final del trozo quitado, se conecta hacia él y se reajusta el prefijo. La longitud del prefijo es al menos $\beta_0/2$. En el sentido inverso se usa la conexión de referencia. Así basta un módulo sobre un intervalo macroscópico, sin exigir acceso entre dos extremos fijados en el intervalo corto.

**Coincidencia.** El encuentro del tercio medio y la separación final durante $2\beta_0$ localizan la marca de separación antes del cambio. Para un grupo dado, los dos ganadores usan una marca común en cada una de las dos primeras puertas. La igualdad física en cada marca se toma del lado de llegada, aunque las aproximaciones provengan de sitios distintos. Entre esos cortes las trayectorias permanecen en relojes compartidos. Los intercambios en ambos sentidos implican igualdad de premios y la convención inferior impone igualdad de segmentos, lo cual identifica la misma separación en ambas muestras. La desigualdad $d_j/(2R)>1/4$ da la pertenencia a la celda.

Tras un cambio permitido, un valor por encima del suelo da un camino cuya pérdida es menor que $\delta_0$ en unidades del padre. La corrección del salto desde $i+m$ hasta $i$ es $-rm$. Si $J_i$ es el máximo con salto prescrito en la muestra $i$ y $F_i$ el ordinario del mismo grupo, el intercambio con un óptimo ordinario de la segunda muestra da $J_1+F_2\le F_1+J_2$. Se mantienen los pagos exteriores de cada muestra. Repitiendo cuando el valor de la segunda supera el suelo se obtiene la igualdad truncada, incluidos los sitios lejanos y las ofertas inaccesibles. Esta comparación es determinista en el suceso de preparación y éxito de puertas. Permite consultar tiempos elegidos después del relleno, sin un condicionamiento en la hora aleatoria.

## 6. Correcciones y alcance

- En las versiones examinadas, `27_switching.tex` línea 248 y `28_recovery.tex` línea 103 remiten a `sub:replace`. El rótulo de las cinco condiciones es `sub:replacestrip` en `26_gates.tex` línea 10. Conviene corregir ambas remisiones. La identificación matemática es inequívoca.
- Para eliminar posibles lecturas débiles de §29, líneas 103–107, conviene escribir explícitamente $\max_{e,\nu}\operatorname{osc}_{|x-T^\nu|\le\zeta}P_e\le\lambda$. La prueba de §29 ya obtiene los cuatro controles. En §30 se entiende que los rellenos pertenecen al espacio de configuraciones de relojes del modelo y los tiempos consultados están libres de marca en ambas muestras.
- El éxito de §30(ii) es una implicación para cada modificación por separado. El enunciado deja abiertas la probabilidad de que pase los tests un relleno ulterior y la posición de la nueva separación. La frecuencia de §29 se refiere a la muestra original. Una aplicación a rellenos condicionados por la selección de una celda requiere justificar esa ley de selección.

## Huellas SHA-256

Las rutas son relativas a `bd/prueba_kpz/`. Para el preámbulo se toman los bytes anteriores a `\begin{document}`. Para cada sección se toma el archivo completo. El bloque de dependencias identifica los documentos de los que se consultaron los insumos.

### Textos revisados

```text
e9d905e36e77d283dd5f4a68528686b99f7771459396ca2921b234318dac0c38  sections/24_frequency.tex
0032123cbd8aa79e72918cd262f7fa73d75c5ea0a2cd863c3b6f6ff072437a79  sections/25_rewards.tex
089d4b798cd8427e6d932c3a8762aa83895d4698c7828a746a847e16cc1b92ce  sections/26_gates.tex
cb9b8a94d488ee90e7e1851fddae89acd5f9042925f3e6a083fc1b34e521a537  sections/27_switching.tex
af7eec0325804ffe2b9231c699d98f3e3e87cc2646f009e522890a795a8d4c37  sections/28_recovery.tex
0e54a580dee0208c07902b796f4e3ca43559935db3602a74bf0cedec9f430294  sections/29_exteriors.tex
454f0026ff1e51d2d4b832156cc29340e1ca88f362b81283ef5b3006a5de3313  sections/30_coupling.tex
bd012407f981ed98d67a52df6a9937cc160e551491d398e79a8fdfe1c4cdbc2d  sections/31_matching.tex
```

### Preámbulo y dependencias

```text
8d76ff5f12290345fbfa4b1c20dbfd112da62264f9b15a8259741e23bcb8f00d  BD_KPZ.tex (preámbulo)
4f77fde512fa32f9753c7c04fbc610aab74d3a684105dada803d0d6fd58dfc75  sections/01_clocks.tex
d2ad67d81b6c35ced7ef508079def9aaa912c8bb31403775964392cdfae658e3  sections/02_support.tex
92d90682b78a45c9a8d48252dc658dcb082864899d364210bad0791e7a66bc39  sections/03_stationarity.tex
dc15b579aae44f33248b8051d95554bdfac8c5f7cb92260d9f36116b9ff3089d  sections/05_origins.tex
58dbbbf9968aaacfcf3822bb3fcbbde1e821495ca632ddaa65c7c0cbad2dea79  sections/08_height.tex
43c458478da665c67c6c013f71ea330beb325fc432612de5881e166b184dce4f  sections/13_spatial.tex
cf63b20ac53572a4e5a7cfdcc3fbba20f0d259a582d9ca0dd90915aa05294e10  sections/14_scales.tex
4dd46a2d4b6e22e6f25a3f0c48f419984613b38ad75bd12c83e3e4fc5bfea382  sections/15_seeds.tex
c4d5d5ac24876327c86ce30fab5590302541476f0fb207c5c6e7c61f7573abe1  sections/17_variance.tex
be8e81b82094e74198456af977f68d9a947631f1483b1a5c74f8807c7fafc6c2  sections/18_segments.tex
ef5d73d3029833c60fdf74ed32daad5051229d28b66b31df1798ce83a152563d  sections/19_compactness.tex
beeebc3d55b716dde8da94e540d3e8e856993961e24a9354b6a4b9c22c37450e  sections/21_branches.tex
88c7187195fabbb78ceb27f35595375dcf57f7f0e191c853fdc4ba0403781f05  sections/22_ties.tex
d444179b299c516f2f1f8da6c65ba19f7ea50c8acfca89ab6b604f8c108ce6f3  sections/23_stability.tex
```
