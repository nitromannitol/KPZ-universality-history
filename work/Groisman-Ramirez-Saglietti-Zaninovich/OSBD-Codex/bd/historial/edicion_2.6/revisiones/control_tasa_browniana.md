# Control de la tasa de potencia en la ley de separación

**Dictamen favorable para (TB1)–(TB15) y la conclusión local de Hölder bajo los insumos indicados en la propuesta.** Santiago de Chile, 15 de diciembre de 2026, 03:17 −03. Revisé la versión de las 03:10 de *tasa_browniana.md*, SHA-256 52b3e2b1da1dbf15002dd0e2783bb60463f1ddb6a508ccd93b39e030d23f4468. No encontré sesgo por elegir la escala, la hija ni la modalidad según las observaciones previas. Son esenciales el recorte de (TB4), el descarte de los rellenos después de proyectar y la dominación desde un comienzo de intento en (TB8). La parte de respuesta puede cargar estados de probabilidad de separación cero. La prueba cubre esa eventualidad.

Examino aquí el paso de (BR7) a (BR17) y las consecuencias cuantitativas, tomando como insumos la transferencia (BR7) y las estimaciones de masa sin localizar y de recorte en *browniano.md* e841a324dc38. Uso [085] §§2–3, [087] (606), [088] (609), (619), [091] (654)–(655), [100] 0f1e2d4e717e, [101] 0dee79ed90ac y [102] 066ea65490b2. Había revisado [100] y [102]. Es independiente mi control de la vía de la ley de separación. Escribí los §§1–7 de *curvatura_browniana.md*, que cuentan con revisión separada en *control_curvatura.md*. Aquí compruebo la aplicación de esa implicación al nuevo error. En la adenda propongo una mejora.

## 1. Desintegración, volumen y frecuencia

La medida de separación cuenta las dos posibles inserciones de una marca en la frontera posterior $k,k+1$ del BD bilateral de tasa uno. Los dos grupos y sus premios físicos enteros se fijan antes de muestrear, con las separaciones y ventanas de §1. La entrada tiene ley de equilibrio minimizante a precio $r$, independiente de los relojes futuros. Todo es uniforme en el compacto interior de precios y en los grupos. No se restringe la magnitud de los premios. La pareja de experimentos comparte $r,n$.

Si $D$ es descendiente de $C$, conocer $D$ y $\mathcal O_D$ determina $C$ y $\mathcal O_C$ por (723)–(724). El volumen de prueba se eligió unión de madres enteras. Todas las marcas que testea el par en $D$ son interiores a $U_D$. El horizonte finito de entrada se fija anterior a todos los recintos. Mecke para la ley ordinaria del interior de $U_C$, dejando fijo el exterior incluido el estado de entrada, prueba exactamente que $p_C$ es la probabilidad de que la separación ocurra en $C$. La unicidad de [102] se usa en la imagen de la inserción. En particular $p_C\le1$ y (735) aplicado a dos copias del exterior da el piso de (TB1) para la madre admisible.

Si $\mu_{C,D}$ es la ley ordinaria de revelación del anillo $U_C\setminus U_D$, entonces para cada distancia de índices fija
$$
 p_C=\sum_{D\subset C}\int p_D\,d\mu_{C,D},
 \qquad m_C=\sum_{D\subset C}\int m_D\,d\mu_{C,D}.
$$
Son identidades de Tonelli. Rigen también con una restricción del fondo y del par incluida a ambos lados. Las transiciones bajo $P^\circ$ son por tanto $p_D\,d\mu_{C,D}/p_C$, con suma sobre hijas. Esto no afirma independencia de la revelación en la ley marcada.

El paso a (TB2) exige que el exponente de (736) esté fijado antes de exigir el error de redibujo en (BR7). El número de vecinos por cubrir en la imagen puede crecer como una potencia de $\log n$ con prefactor fijo. La vecindad del redibujo queda dentro de todos los $U_C$ de la rama original y (736) cubre la rama original entre las que se ensayan en la imagen. La frecuencia se transfiere con una potencia positiva después de las pérdidas de (BR7), reduciendo la fracción tolerada al principio para absorber bordes e índices enteros. Para $\Pi$ basta Mecke en esa misma imagen. Esta parte usa la masa completa filtrada una sola vez y sólo para medir la frecuencia. El denominador de las dos normalizaciones es de orden uno.

## 2. Mecke local y la parte que vive en estados de separación nula

Para (TB3) se trabaja a exterior fijo, con precio físico $z$ anterior a la inserción. El paso desde la abscisa relativa $a=z-X$ a $z$ tiene jacobiano uno para cada fondo. En la rama $e>f$ se usa $h_i=H_{i-1}$ en (554), en la otra $h_i=H_i$. La correspondencia de los cuatro intervalos de pago con las marcas en $k$ o en $j=k+1$ es así la del perfil ordinario $H$ y el futuro ordinario en las mismas coordenadas. No hay que desplazar el exterior. Una inserción aumenta una sola altura en $\le1+L$. Los filtros de los dos máximos centrales y de sus vecinos y $|z-X|\le L$ implican que los extremos del intervalo cobrado están a distancia $O(1+L)$ por debajo de la lectura combinada de la imagen, y que $|z-X_{\rm nuevo}|\le C(1+L)$.

Para cada uno de los cuatro casos, a marca dada de la imagen le corresponde a lo sumo una arista y el pago es subintervalo de un salto de un mismo máximo de clase no decreciente. En la imagen y a precio fijo alcanza sumar las longitudes de esos saltos dentro de la banda terminal común. Dan $O(1+L)$ por caso, independientemente del tamaño del recinto. La banda para $z$ es también común en esa imagen y cuesta $O(1+L)$. La parte de separación paga a lo sumo una marca. Esto prueba las dos desigualdades de (TB3), admitiendo cualquier consecuencia conjunta en la imagen que valga para cada pago. La ley espacial del perfil después de condicionar no interviene.

En (TB4) sea $\sigma$ el primer índice admisible entre $b$ y $J$, con valor infinito si no hay ninguno. Sea $B$ el suceso $m_D>A_n p_D$ a índice $b$. A cada índice $s$ el suceso $B\cap\{\sigma=s\}$ es medible en ese estado y allí $m\le A_n p$. Por consiguiente
$$
 \sum_D\int (m_D-A_np_D)^+
       = M(B)-A_nP(B)
       \le M(\sigma=\infty)\le C n^{-\kappa_0}.
$$
En la última desigualdad se usaron (TB2) y $M(1)\asymp 1$. La integral de la izquierda incluye justamente las contribuciones sobre $p_D=0$, sin necesitar allí ninguna versión de la transición condicionada bajo $P^\circ$.

## 3. Pruebas de anillo y borrado

La duración del recinto en escala $q_h S$ es $4q_h S$. Los dos centros temporales consecutivos se desplazan $q_hS/4$ y los sobrantes son $3q_hS/4,5q_hS/4$. Los cortes son deterministas para cada rama posible, con uniones finitas a $n$ fijo. Los dos trozos de $I_h\setminus I_{h+1}$ en radio dos de la madre son exteriores a $U_{D_{h+1}}$. Están enteramente en $U_C$. De ahí la visibilidad reclamada para $h<H$. En la última escala se ensaya $I_H$ en el relleno, después de la llegada. Todos los radios de los ensayos se refieren al centro de la madre, aun en piezas muy pequeñas.

Al sumar techos por trozos hay a lo sumo dos por nivel más la pieza terminal. La suma de diámetros domina el diámetro total, por la coincidencia de las filas en cada corte, y el coeficiente de descuento de todos es al menos $k_3 q_l^{-\theta}$. Para un enlace con salida prescrita de radio $1/2$, concatenar en sentido inverso desplaza a lo sumo $Cq_l^\theta$, menor que $1/2$ y que $q_l^{\theta/2}$. Las sumas de errores de altura cuestan $Cq_l^{\theta/2}\le q_l^{\theta/4}$. Se obtienen los dos ensayos de [100 §4] para $D_l$. La reducción de $k_2$ a $k_3$ se puede hacer al principio y el ancho $W$ ya fijo admite $l$ grande.

Para el ensayo reforzado sobre un trozo determinista, en (655) con $\Delta\le 5q_h$ y $V\le q_h^{-\theta/8}$ los exponentes de error y diámetro son $5\theta/8$ y $13\theta/8$. Los márgenes de un décimo y del radio $3/2$ quedan cubiertos a partir de un umbral fijo. Basta un relleno auxiliar ordinario completo para estimar la probabilidad y luego usar la medibilidad de los ensayos en los relojes de radio dos. Así se conserva la cota a exterior cualquiera de la madre. No se afirma la misma cota dado el exterior de una hija seleccionada.

Borrar una marca restringe las listas del techo, con espera permitida a ambos lados de la marca. Para el enlace desde una salida hacia atrás se usan las dos caras de la marca. Primero se llega a su cara posterior y desde la misma fila en la anterior se obtiene el otro enlace. El origen de la parte posterior está en radio $3/2$, y el costo de los dos enlaces reforzados cabe en el ensayo simple. Funciona con un extremo coincidente y trozos de longitud cero. Luego el fallo tras borrar una marca implica el fallo reforzado para la misma pieza en la imagen. En (TB3) se puede tomar la unión sobre todas las posibles piezas a partir de $h$, con $\le C2^{(1+2\Theta)(s+1)}$ a nivel $s$ según (724). Antes de sumar se escoge el orden del fallo mayor que $A+1+2\Theta$. Los factores de (TB6) valen con constantes independientes de $l$ suficientemente grande, del estado exterior, de $a$ y del número de niveles restantes.

## 4. Selección de escalas, relleno y sesgo de continuación

Sea $K^i_{a,s}$ la transición exacta de la marginal $i$ entre índices $a,s$. Si $Z_i$ es una función acotada del estado al índice $J$, su esperanza condicionada a cada estado se calcula por $K^i_{a,J}Z_i$. En la historia conjunta el índice y la longitud del próximo paso se eligen antes del sorteo. Al integrar el acoplamiento completo de ese paso, la esperanza de la función condicionada siguiente es $K^i_{a,J}Z_i$ por composición de las transiciones. Se itera una cantidad acotada de veces. El dato en $J$ determina los índices saltados. Argumento idéntico para terminar en $b$. En particular las dos marginales conservan sus leyes verdaderas incluso condicionalmente en la pareja de datos iniciales, cada una desde su propio dato inicial. La frecuencia se aplica a las ramas marginales completas.

Al iniciar un intento con exterior admisible, la pareja de [100] produce una submedida de éxito proyectada a las hijas $D_l$. Para una marginal el suceso de éxito está contenido en el de separación en esa hija y por tanto pesa a lo sumo $p_{D_l}\,d\mu_{C,D_l}$ en cada revelación. Como $p_C\le1$, esto es dominado por $K^i_{a,a+l}$. Se puede acoplar el resto mediante producto dividido por su masa común si es positiva. El testigo de [100] se retiene sólo para justificar la propiedad determinista de sustitución.

A edad $h$ activa desde $a$, los relojes en $I_l$ y radio dos fuera de $U_{D_l}$ eran comunes desde el primer empalme, y los anillos entre $U_{D_l}$ y $U_{D_h}$ se revelaron en común. La traslación de [100] es compatible con toda la jerarquía de las hijas, incluido el redondeo. Las pruebas $F_s^c$ ya visibles para $l\le s<h$ siguen ciertas. Para un par correspondiente y un nuevo relleno común de $U_{D_h}$ el resto de los ensayos se lee en los mismos relojes. Si pasa, se puede aplicar (727) al reemplazo completo de $U_{D_l}$ aun si una parte de éste se fijó en pasos anteriores. La identificación es puntual de los datos recortados, incluidos los necesarios para comprobar cada filtro. Para $H^\flat$ se compara el precio relativo y se integra, sin exigir igualdad de los dos valores absolutos del precio de prueba. La separación del relleno usado como testigo inicial no se necesita en la nueva muestra.

La proyección de la medida común restringida a $F_{\ge h}^c$ se divide por el máximo de las masas de separación actuales. Queda una subtransición dominada en cada margen por $K^i_{a+h,a+h+1}$ y que deja $F_h^c$ visible. Su masa da (TB7). Se descarta todo el relleno interior no proyectado. Si se conservara la condición $F_{>h}^c$ para el próximo interior se distorsionaría el núcleo de transición. La definición revisada rehace el test desde cada estado nuevo y no incurre en ello.

Para precisar (TB8), dado el historial hasta el inicio, sea $S_h$ llegar activo con ese mismo intento hasta $a+h$. Para cada función no negativa $u$ de la marginal de llegada se tiene
$$
  \mathbb E[\mathbf1_{S_h}u(D_h,\mathcal O_{D_h})\mid
       \text{historia de inicio}]
       \le K^i_{a,a+h}u(C,\mathcal O_C).
$$
La inducción comienza con la subtransición inicial. En un paso se integra su sucesora compartida dominada por el núcleo verdadero y se usa la desigualdad previa con la función ya integrada. Es válida para funciones no acotadas por truncación. En (TB7) se elige $u=p_D(F_{\ge h})/p_D$ en $p_D>0$. Conocer $a,b$ y la marginal de llegada basta para evaluar la función. Al multiplicar por $p_D/p_C$ y sumar se obtiene $p_C(F_{\ge h})/p_C$. La cota de (TB6) y el piso en la madre dan el segundo renglón de (TB8). Esta estimación es desde la fecha de inicio y retiene el indicador de llegar activo. No se puede quitar ese indicador interpretando que se condicionó en llegar activo.

## 5. Llegada y recuperación de la masa

El orden de constantes es consistente. Se fijan frecuencia, geometría y $p_*$, luego $A$ y por último $l$ grande fijo, gracias a la uniformidad de (735). Para $t>0$ pequeño
$$
 e^{tl}(1-p_*)+\frac{2 C_A}{p_*}\sum_{h\ge l}2^{-Ah}e^{t(h+1)}
 \le 1-p_*/2.
$$
Esto cubre también $H=l$, cuando sólo puede fallar el comienzo. Las esperanzas exponenciales de los primeros $k$ intentos restringidas a su existencia y fracaso se acotan por la potencia $k$ de este factor, aplicando la torre en cada comienzo. No se condiciona en que la frecuencia futura sea buena. Fuera de los dos errores de (TB2) la longitud total de pasos sin intento es $\le 2\eta J+l$, con $\eta<1/100$. Si no queda intento activo de edad $\ge J/8$, los fallidos consumieron al menos $\lfloor J/2\rfloor-2\eta J-l-J/8\ge J/4$. Sumar en $k$ y usar Markov da (TB10).

En el índice $b$ se integra ahora el relleno completo de la pieza terminal. En el éxito del último ensayo coinciden ambas densidades sin normalizar. Para $p_1\ge p_2>0$,
$$
  0\le \min(A_n,m_2/p_2)-\min(A_n,m_2/p_1)
                   \le A_n(1-p_2/p_1).
$$
Junto con la constante de Lipschitz $1/p_1$ en el numerador, esto prueba (TB11). Se vuelve a usar la dominación con indicador $S_h$, ahora para $u=m_D(F_h)/p_D$. En los estados de $p_D=0$ se toma $u=0$, y la estimación por $m_C(F_h)/p_C$ sigue siendo superior. El coste es $C_A(1+A_n)(1+L)^2 2^{-Ah}/p_*$ desde cada posible comienzo $a$, con $h=b-a\ge J/8$. La suma de a lo sumo $J$ términos sigue siendo de potencia inversa. Se suma el coste $A_n$ por la probabilidad de (TB10). De aquí (TB12).

La medida de densidad $f_D$ con respecto a $P$ está dominada por $M$ en el índice $b$. La masa residual total está acotada por (TB4). La misma dominación y cota de masa residual rigen en la proyección inicial. Para dos grupos distintos se comparan las medias de $f_D$ mediante (TB12). Para dos copias del mismo grupo, Jensen condicional en la pareja inicial y la independencia de esos dos datos dan
$$
 \mathbb E_{P^\circ}|\bar f_C-\mathbb E_{P^\circ} f_D|
 \le \mathbb E|\bar f_C^{(1)}-\bar f_C^{(2)}|
 \le \mathbb E|f_D^{(1)}-f_D^{(2)}|.
$$
Integrando la desigualdad triangular para $m_C-\lambda p_C$ resulta (TB13), incluidos los estados nulos de $P$. Dividir esa integral por $\lambda M(1)$ da exactamente la esperanza en $M^\circ$ escrita tras (TB13). Las dos $\lambda$ son comparables a uno y difieren con el mismo error de potencia. Se recupera (BR17) para cualesquiera experimentos admisibles al mismo $n,r$.

## 6. De la masa al máximo esperado

Se comparan primero masas sin recorte a distancias $s,2s$ con $n=s$, después con la potencia de dos inmediata superior. Las restricciones de los grupos permiten ambas comparaciones y las pérdidas se suman geométricamente. Para grupos generales se compara con la distancia $n$. La lectura exterior se obtiene quitando todos los relojes de la losa superior en toda la recta. El precio resultante se puede leer desde el exterior incluso si las dos clases tienen orígenes comunes. El cambio es $O(2^{j_+})$ fuera de los errores superpolinómicos de conos y gradientes de *browniano.md* §9.3. La masa filtrada está acotada por una potencia de $\log n$ por ensayo y el volumen tiene crecimiento polinómico. Dividido por $\sqrt n$ el coste es $O(n^{-1/6})$.

Se aplica (TB13) a esa función exterior. Al volver a la imagen insertada para $\Pi$, (751) y unicidad cuestan $O((1+\log n)/\sqrt n)$ para una prueba de norma y Lipschitz a lo sumo uno. Para la respuesta se usa primero la igualdad de esperanzas con la versión reorientada a precio determinista, luego el recorte y sólo entonces el cambio de argumento del test a $X/\sqrt n$. El triángulo de (747) aporta $-r^2/2$ a la respuesta probada. Por tanto (TB14) vale con $\chi=2M_\infty-r^2$ para $0<d_0<\min(\kappa,1/6)$. En los grupos simples el test uno compara el incremento de varianza con $\chi$ y sumar da error $O(n^{-d_0})$ en la varianza por sitio. Las cotas uniforme superior y positiva inferior provienen de (559) y (606).

Para (TB15) el agrupamiento deja $\le C n^{2\tau}$ representantes, separados por al menos $\lceil n^{1-\tau}\rceil$. La octava norma de oscilación cuesta en las unidades normalizadas $C n^{-\tau/2+2\tau/8}=C n^{-\tau/4}$. Se redondean los premios $u_i+r x_i$ una vez. Para paso fijo $d$ con $d\chi_*\ge1$ existe una ley entera acotada de media $-rd$ y varianza $d\chi$ por mezcla como en *browniano.md* §10.1. Se añade una copia independiente a los premios derechos al acortar un intervalo en $d$. La corrección media es $-r(x_i-x_i')$, de modo que se conserva el centrado físico correcto.

En la comparación de un paso se condiciona en los premios acumulados y los demás suavizados. El del intervalo actual se deja libre. El redondeo de la normal que preserva la media condicional integra exactamente la diferencia de máximos, por afinidad entre enteros. Se puede usar el mismo suavizado durante todo el intervalo al telescopar diferencias de esperanzas. Con $\rho$ de desviación $\epsilon\sqrt n$ la prueba $\phi(v)=\rho(\sqrt n\,v+ra-rd)$ tiene norma más Lipschitz $\le C/(\epsilon^2\sqrt n)$, y la tercera derivada del promedio de la parte positiva tiene norma $\le C/(\epsilon^2 n)$. Al variar $a$ en $0,\ldots,d$ se paga $C\log n$ en primera norma por el máximo de gradientes. El reemplazo de la ley entera por la normal tras acortar usa las mismas dos primeras potencias y la cota de la tercera derivada. Los $O(n^{1+\tau})$ pasos dan, al normalizar, $C(n^{7\tau-d_0}+n^{7\tau-1/2}\log n)$.

Los suavizados y redondeos cuestan $O(n^{-\tau}+n^{2\tau-1/2})$. Los tramos restantes tienen longitud total $O(n^{2\tau+4/5})$ y cuesta $O(n^{\tau-1/10})$ retirarlos y reponerlos con normales. Las anclas comunes de los dos perfiles tienen media cero incluso con incrementos correlacionados con el ancla. Todas las pérdidas caben en (TB15) al tomar $\tau=\min(d_0/20,1/100)$. Las listas y premios independientes se admiten por condicionamiento, con la integrabilidad enunciada.

## 7. Aplicación a la curvatura

En *curvatura_browniana.md* se puede tomar (M) sobre un compacto ligeramente ampliado con $\omega=\tau/4$, por ejemplo $\beta=1/2$, y amplitud $\gamma_N(p)=\sqrt{\chi(p)}$ independiente de $N$. El signo del perfil centrado coincide con el de (B5). Por (B4) y la aproximación a dos puntos se obtiene Hölder para $\gamma$ y $\chi$ de exponente $2\omega/(1+2\omega)$. Para (B8) se puede tomar $\rho=\tfrac12\min(1/16,\omega/(1+2\omega))$. La losa y sus ofertas son independientes del perfil de entrada y del browniano. En particular hay un solo promedio suave $f$ para todas las inclinaciones $|z|\le1$ del mismo $q,n$.

La positividad uniforme de (B9) permite comparar en (B11) las diferencias a radios $h,lh$ con $1/2\le l\le1$ antes de pasar a los logaritmos. Con $b=\rho/(2+\rho)$, se tiene $2(1-b)\rho=4b$, luego el error relativo es $O(h^{2b})$. La convergencia uniforme por duplicación, la identificación distribucional y la estimación de la oscilación por el núcleo triangular de §7.3 dan $v'',g''$ localmente Hölder de exponente $2b>0$. La inversa de $v'$ es localmente Lipschitz por (B13). No se deduce una aproximación de la ley funcional con distancia uniforme de orden potencia.

## Adenda independiente · Recuperar todo el exponente del máximo

Se puede conservar el exponente $\omega=\tau/4$ en (B8). En efecto, para $0<d_0<1/6$ como antes, $\delta=|p-q|$ pequeña y $m=\lfloor \delta^{-1}\rfloor$, sean $V_m^p,V_m^q$ los incrementos espaciales centrados de los equilibrios, divididos por $\sqrt m$. El acoplamiento ordenado de [007] y (559) dan
$$
  \|V_m^p-V_m^q\|_1\le 2\sqrt m\,\delta,\qquad
  \|V_m^p\|_4+\|V_m^q\|_4\le C.
$$
Interpolar hasta norma dos y usar Cauchy da diferencia de segundos momentos $\le C(\sqrt m\,\delta)^{1/3}$. Por la tasa de la varianza por sitio de (TB14),
$$
      |\chi(p)-\chi(q)|+|\gamma(p)-\gamma(q)|
               \le C(m^{-d_0}+\delta^{1/6})\le C\delta^{d_0}.
$$
Para $p=q+z/\sqrt n$ y $R=\lfloor n^\tau\rfloor$ se trunca a $[-nR,nR]$ como en (B6), con un piso incluido en el sitio cero. Las ofertas de la losa en la lista viable se incorporan como premios multiplicados por $\sqrt n$. Se aplica directamente (TB15) a escala $n$, sin agrupar ni pagar el factor $\sqrt R$ en ese error. Sólo al cambiar la amplitud browniana de $\gamma(p)$ a $\gamma(q)$ se paga $C\sqrt R\, n^{-d_0/2}=O(n^{-\omega})$. El error de recorte se absorbe por (B6). Así (B8) vale con $\rho=\omega$.

Además puede aplicarse a la potencia la interpolación de (B12). Para un entero fijo $k\ge1$ se usan los mismos pesos de interpolación en cero con nodos $1^2,\ldots,k^2$. Sean
$$
 b=\omega/(k+1+\omega),\qquad n=\lfloor h^{-2(1-b)}\rfloor,
 \qquad r=h\sqrt n .
$$
Para $kr<1$ y $1/2\le l\le1$, el error en $(H/u)L_{lh}$ respecto de $f''(0)$ es
$$
 O_k(r^{2k}+n^{-\omega}/r^2)
       = O_k(h^{2k\omega/(k+1+\omega)}).
$$
La positividad viene de (B9) antes de tomar logaritmos, aunque haya pesos negativos. La comparación de radios e identificación de (B13) siguen siendo válidas y la iteración de oscilación funciona para este exponente menor que uno, con $k$ fijo. Se obtendría así para $v'',g''$ todo exponente de Hölder estrictamente menor que $2\omega=\tau/2$. Esta mejora no se necesita para el dictamen.
