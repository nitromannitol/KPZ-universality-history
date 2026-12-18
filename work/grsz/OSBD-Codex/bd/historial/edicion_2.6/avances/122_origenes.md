# 122 · Todos los orígenes de la entrada afín, incluidos los empates

15 de diciembre de 2026, versión 1. BD bilateral clásico en la recta bajo relojes ordinarios de tasa uno, sin reiniciar un reloj al regresar. Se emplean 001 v2 §§1–4, 004 v1 §4, 005 v2 §1, 007 v2 §§1–3, 009 v2 §5, 010 v2 §§2–3, 085 v1 §4 con 086 v1 §13, 088 v1 §§1 y 6, 089 v1 §§1–2, 091 v1 §§1–4, 092 v1 §§3–5, 109 v1 §§2–3 y 111 v1. La cuestión parte de la propuesta (IG17) de revisiones/interior_geodesicas.md. Aquí se da una cota lineal para todos los empates en cualquier corte de entrada, mediante la masa de la inserción y un test monótono de dos lecturas. No se necesita la identificación del paisaje.

## 1. Enunciado

Usamos un precio $q$ en un compacto interior con margen, $c=v'(q)$, $B=\sigma_T(q)$ y $R=B^2$ como en (620), con extensión a tiempos pequeños como en 091. En particular $R\asymp T^{2/3}$ para $T\ge1$. En el corte cero tomamos una recta $-qi$, esa misma recta a cualquier edad determinista o el equilibrio minimizante de gradiente medio $q$, siempre independientes de los relojes de $(0,T]$. Sea
$$
       \mathcal A_y=
          \mathop{\rm argmax}_{i\in\mathbb Z}
              \{h_i(0)+H_{0,T}(i,y)\}
$$
el conjunto **completo** de orígenes ganadores, con $-\infty$ en falta de acceso. Para $A$ fijo y $J$ cualquier intervalo determinista de a lo sumo $1+AR$ destinos enteros,
$$
       \mathbb E\left|\bigcup_{y\in J}\mathcal A_y\right|\le C_A ,
 \tag{893}
$$
uniformemente en $T\ge1$, la edad previa y el precio. En particular para cada $i$ fijo,
$$
   d/R\le\mathbb P\{\exists y\in\mathbb Z:\ i\in\mathcal A_y\}
                                  \le C/R .
 \tag{894}
$$
La dificultad es que dos orígenes distintos pueden compartir una continuación antes de llegar a la fecha terminal. La prueba de (667) por disjunción sólo cuenta los elegidos mediante una misma regla extrema.

## 2. Igualdad entre una inserción al inicio y borrados en todo un intervalo

Fijemos primero una duración $s>0$, una entrada independiente anclada, y una función de las alturas en un número finito de sitios al final de la losa. Se permite fijar sus parámetros con la entrada y con información independiente de los relojes de la losa. Supongamos que la función es no decreciente y Lipschitz de constante uno en norma uniforme. Escribimos $\Phi$ para su valor, $\Delta_i\Phi$ para el aumento si se actualiza una vez $i$ al inicio antes de evolucionar, y $\nabla_a\Phi$ para la pérdida al omitir una marca $a$ de la losa. Entonces
$$
          \mathbb E\sum_i\Delta_i\Phi
             =\frac1s\mathbb E\sum_{a\ \mathrm{marca}}\nabla_a\Phi .
 \tag{895}
$$
Ambos lados admiten condicionamiento en los parámetros y la entrada.

En un volumen finito con las comparaciones exteriores suprimidas, derivamos la esperanza respecto de la duración en el valor $s$, sin cambiar la función. Anteponer una losa infinitesimal da el primer miembro por la serie de Poisson. También se puede variar por un factor común la intensidad de todos los relojes y conservar la duración, porque el observable utiliza sólo la lista temporal ordenada. Derivar en el factor uno da $s$ por la derivada en la duración, y por la serie es la esperanza de la suma de pérdidas por borrado. En efecto multiplicar cada término de orden $n$ por $n$ cuenta una marca distinguida. Al quitarla y sumar las posibilidades de su posición en el orden, su integral libre es el volumen espacio-temporal por la esperanza del observable sin esa marca, exactamente la contribución de la derivada del factor exponencial. La función crece a lo sumo linealmente en el número de marcas para la entrada fija en esa caja, lo que permite derivar la serie.

La igualdad pasa a la recta por los conos finitos. Para precisarlo, sea $M$ el mayor largo de lista hacia alguno de los sitios de observación. Intervienen en ambos lados sólo sitios de esos conos. Una pérdida positiva por borrar una marca requiere una marca en un cono y una inserción inicial con efecto requiere una fila desde la cual se llega a una observación. Toda amplitud pertinente se acota por uno más $2M$ más la oscilación de la entrada en las filas a distancia $\le 2M+4$ de los sitios dados, por concatenación y posibilidad de esperar. El número de filas es a lo sumo el número de destinos por $2M+3$ y el de marcas por el conteo completo en ese recinto hasta tiempo $s$. Estos dominadores tienen momentos de todo orden a $s$ y sitios fijos por la cola factorial de 001 §1 y (559), sumando en recintos deterministas según $M$. La entrada se toma en cualquiera de las leyes de §1. Se obtiene convergencia dominada incluso al multiplicar por una prueba acotada de los datos exteriores. En particular (895) no deriva los pesos ni el centro de una lectura cuando éstos se definieron usando el valor numérico de $s$.

## 3. Suma de pérdidas sobre rutas elegidas

En adelante $s=T/4$. Para una lista de sitios finales de cardinal $\le C(1+T)$, sea $L_p$ el supremo, sobre todos los caminos hacia cualquiera de ellos, de la suma de las potencias $p$ de las amplitudes originales de las marcas que usa el camino, incluidos los saltos. La amplitud de una marca de $i$ en $u$ es $h_i(u)-h_i(u-)$. Para todo $p,r\ge1$ fijos
$$
                      \|L_p\|_r\le C_{p,r} T .
 \tag{896}
$$
En particular, dada cualquier lectura $F$ por máximo en esa lista con bonificaciones arbitrarias fijas, $\sum_a(\nabla_a F)^p\le L_p$. Se elige una sola trayectoria óptima antes de los borrados. Cada pérdida requiere una de sus marcas usadas y es a lo sumo la amplitud original, por contracción del máximo tras la marca.

Detallamos el alcance de (896). Por 010 §2 los testigos de (25) valen para todas las pendientes del compacto. Desde una recta de edad determinista arbitraria se usan las celdas de la malla original que cortan nuestra losa. Los sucesos pueden leer el pasado anterior a la losa, pero las cajas deterministas disjuntas siguen siendo independientes bajo la ley completa desde la recta. Cada amplitud es a lo sumo uno más el mayor módulo de los dos gradientes anteriores. El conteo de 005 §1 para $B_z=1+U_z+N_z$ con potencia $p+1$ cubre todas las marcas de una celda, y el criterio de sublistas allí sólo utiliza variación temporal y espacial de las celdas que intersectan al camino en la losa de longitud $s$. El número de bandas es $\le s+2$ y el cono es el de esta duración. Para cada destino se obtiene así $L_p\le C_p T$ salvo probabilidad menor que cualquier potencia inversa de $T$. La unión en la lista sigue teniendo esa propiedad. Para el complemento, la suma cruda de los pesos en las cajas de radio $O(T)$ de todos los destinos tiene momentos polinómicos por (25). Para listas más largas se suman las mismas cotas en radios enteros crecientes usando Cauchy con la cola factorial de los conos como en (26). Esto basta para la norma en (896) y tiempos acotados.

Para el equilibrio se pasa al límite desde edades deterministas por (39), primero a $s$ y lista fijos. En una realización con convergencia en cada intervalo finito de los gradientes iniciales y con los mismos relojes futuros, el supremo es continuo en esos gradientes una vez fijados los conos finitos. Basta la convergencia en probabilidad en las cajas y Fatou. La cota de (896) es promediada en la entrada. Sería incorrecto aplicarla uniformemente para toda entrada fijada de antemano.

## 4. Test monótono que sólo cobra en una cola

Se traslada el espacio para que el intervalo de destinos $J$ esté en $|y-cT|\le(A+2)R$ y se ancla la entrada en cero. A fecha $s=T/4$ ponemos $b_0=\lfloor cs\rfloor$ y
$$
 X_b=h_b(s)-h_0(0)+qb-sv(q),\qquad G=X_{b_0}.
$$
Para $l\in\mathbb Z$ sea $J_l$ la celda de enteros con $lR\le b-b_0<(l+1)R$. Fijemos una lista de precios $P_b\le0$ en $J_l$, máximo cero, admitiendo $-\infty$. Tomamos
$$
              F=\max_{b\in J_l}\{X_b+P_b\},
$$
y $N$ el número de orígenes distintos de **todos** sus óptimos. La ley para las estimaciones siguientes es la de la entrada y la primera losa, con premios fijos arbitrarios. Para cada constante $\eta>0$ y todo $p$ fijo
$$
     \mathbb E N\le C,\qquad
     \mathbb E[N\mathbf1_{\{F-G\ge\eta |l|B\}}]
                               \le C_{\eta,p}(1+|l|)^{-p}.
 \tag{897}
$$

Para el primer control usamos (895) con $\Phi=F$. Al actualizar una fila inicial ganadora se añade al menos uno a su oferta, así que $N\le\sum_i\Delta_i F$. Basta (896). Para el segundo sea $a=\eta|l|B/2$ con $|l|\ge1$. Usamos la prueba
$$
                     \Phi=\max\{F,\min(G+2a,a)\}.
 \tag{898}
$$
Es monótona y de constante uno. Cuando $F\ge G+2a$, cada fila ganadora de $F$ provoca un aumento de al menos uno de $\Phi$. El truncamiento por arriba de la segunda oferta permite estimar los borrados en un suceso pequeño.

En efecto
$$
   \|G\|_r\le C_r B,\qquad
   \left\|\max_{b\in J_l}|X_b|\right\|_r\le C_r B\sqrt{1+|l|}.
 \tag{899}
$$
En $G$ sirve de competidor la fila cero, por (622), (654) y acceso, con la lectura vertical desde $b_0$ para pagar la excepción exponencial. En el techo se usa (655) a punta final fija, junto con la cota de todas las normas de
$$
           \sup_i\frac{|h_i(0)-h_0(0)+qi|}{B(1+|i|/R)^{3/4}}
$$
por (559) en coronas diádicas. Se absorbe el crecimiento de orden $3/4$ en el descuento lineal. La segunda cota de (899) se deduce de (559) a la edad de lectura.

En $\{F\ge a\}\cup\{G\le-a/2\}$, de probabilidad $\le C_{\eta,r}(1+|l|)^{-r}$ para todo $r$ por (899), el total de pérdidas de $\Phi$ es a lo sumo el de las dos lecturas. Se usa Cauchy con (896). En el complemento se tiene $\Phi=a$ y cualquier pérdida requiere que el borrado lleve $G$ por debajo de $-a$, con pérdida para $\Phi$ a lo sumo la de $G$. Luego para cualquier $k>0$ en ese complemento
$$
                \sum_w\nabla_w\Phi
                    \le(2/a)^k\sum_w(\nabla_w G)^{1+k}.
$$
La esperanza del último total es a lo sumo $C_k T$ por (896). Dividiendo por $s$ en (895) resulta la segunda estimación de (897).

## 5. Reducción a una lista de problemas en la primera losa

Sea $u=T/2$. Fijamos ahora los relojes posteriores a $s$, independientes de toda la entrada y de la losa inicial. Denotamos por $\mathcal S_l$ el conjunto de filas en $u$ de todas las geodésicas de parejas accesibles desde $J_l$ a fecha $s$ hasta $J$ a fecha $T$. Para una constante pequeña $\epsilon>0$ y $|l|\le\epsilon T/R$,
$$
                        \mathbb E|\mathcal S_l|\le C_A .
 \tag{900}
$$
En efecto, para $T$ grande la dirección entre los centros de las dos ventanas difiere de $c$ en $O_A(\epsilon+R/T)$ y pertenece a un compacto interior con margen. Tomamos su pendiente dual. Las ventanas tienen radios acotados en las nuevas unidades por (795) y la duración es $3T/4$. Se aplica (816) para un solo corte a las dos ventanas.

Pongamos para fechas físicas $t_1<t_2$
$$
    Z_{t_1,t_2}(b,y)=
          H_{t_1,t_2}(b,y)+q(y-b)-(t_2-t_1)v(q).
$$
Fijamos $\eta>0$ suficientemente pequeño según el descuento lineal en (655). Sea $E_l$ el fallo de alguna de las condiciones siguientes en la losa posterior
$$
 \begin{aligned}
  Z_{s,T}(b,y)&\le-2\eta |l|B\quad (b\in J_l,\ y\in J),\\
  Z_{s,T}(b_0,y)&\ge-\eta |l|B\quad (y\in J).
 \end{aligned}
$$
Usaremos la cota ponderada
$$
   \mathbb E[|\mathcal S_l|\mathbf1_{E_l}]
                  \le C_{p,A}(1+|l|)^{-p}
                     \qquad (|l|\le\epsilon T/R).
 \tag{901}
$$
No se presupone independencia entre los dos factores ni un segundo momento de la cantidad de sitios empatados en una fecha.

**Prueba de (901).** Consideremos una copia de relojes en $[s,T+\delta T]$ con $\delta=1/32$, y leamos la losa de $s$ a $T$ trasladando cada consulta por $(a,\lfloor ca\rfloor)$ con $0\le a\le\delta T$. Para cada entero $z$ trasladamos en particular el corte $(u,z)$. A parámetros fijos el fondo tiene la ley original. Insertamos una marca en el corte trasladado. La aplicación de $(a,z)$ a esa marca es inyectiva y preserva la medida de Lebesgue por conteo. Basta integrar en $a$ y **sumar directamente en $z$**, pues ahora se pide una esperanza de conteo.

En la imagen de la inserción usamos dos familias de controles bajo la ley ordinaria. Las unidades $B,R$ y la dirección $c$ originales se utilizan para el techo (655) y los pisos en las consultas acotadas alrededor de ese eje. Para la segunda familia sólo necesitamos cotas polinómicas en $1+|l|$ para contar las marcas usadas por inferiores entre las ventanas trasladadas. Obtenemos las siguientes propiedades precisas.

* Sea $G_*$ el acceso entre todas las filas en radio transversal fijo suficientemente grande según $A$ alrededor del eje $ct$, para duraciones $\ge T/8$ en la copia. Por (657), $\mathbb P(G_*^c)\le C_jT^{-j}$ para todo $j$. En $G_*$ sea $V$ una cota simultánea para el módulo de esos $Z/B$ y para la constante de (655). Tiene todas las normas uniformes, asignándole uno fuera de $G_*$, por integración de (657) como en 111 §3.
* Al retirar la marca, todos los techos siguen valiendo. Desde el traslado de $b_0$ a cualquier llegada trasladada de $J$ se dispone de una ruta de premio al menos $-2VB$ usando en la fecha de inserción una fila a distancia a lo sumo dos del eje, distinta de la insertada. El primer enlace llega a esa otra fila sin poder usar la marca y el segundo empieza después. El techo para cualquier $b\in J_l$ hacia $J$ en el fondo es $\le B(CV-k|l|)$ por (655) desde la punta final. Por tanto en $G_*$ el fallo $E_l$ del fondo exige $V\ge c_1|l|$ para $|l|$ grande y $\eta$ pequeño. El coste de las unidades de redondeo y de los radios fijos se absorbió en $CV$.

Para el conteo en la imagen se necesita además un piso entre las dos ventanas trasladadas, que ahora pueden estar alejadas del eje dado. Sea $c_l$ la dirección entre sus centros sin trasladar y usemos la pendiente dual $q_l$. En las unidades de la duración $T$ su eje pasa por el centro de $J_l$ en $s$ y por el de $J$ en $T$. Dividimos el intervalo de traslación en a lo sumo $C(1+|l|)$ piezas de largo $\le\delta T/(1+|l|)$. Para cada pieza se traslada el nuevo eje por la traslación de su comienzo. Todas las ventanas trasladadas en la pieza están a distancia transversal acotada de ese eje en las nuevas unidades, ya que $|c_l-c|\le C(1+|l|)R/T$ y (795) vale uniformemente. Los posibles cortes caen en $[u,u+\delta T]$.

En una pieza, si $z\in\mathcal S_l$ en el fondo, la marca insertada sube el premio entre las puntas testigo al menos en uno. Toda óptima de esas puntas en la imagen usa la marca, incluida la inferior. Para contar las marcas así posibles bajo la ley ordinaria, aplicamos el acceso uniforme y los pisos en el nuevo eje por (657) y (655) como en el primer punto, con fallo de probabilidad $\le C_jT^{-j}$. En éxito todas las geodésicas inferiores entre las ventanas de la pieza quedan en radio $W$ y tienen en cada subtramo premio corregido con $q_l$ al menos $-W B_T(q_l)$, con $W$ de todas las normas uniformes. Se obtiene por el piso pleno y los techos desde ambas puntas. Por el conteo de 111 §4 en las dos ventanas fijas $[s+2\delta T,s+3\delta T]$ y $[T-2\delta T,T-\delta T]$, el número $M$ de sus marcas distintas en $[u,u+\delta T]$ tiene norma segunda $\le CT$. En efecto el número de trazas intermedias es a lo sumo el producto de los dos máximos de disjuntos con todas las normas acotadas por (664). El largo de cada lista se acota por el máximo de las listas hasta una fila dentro del tubo al terminar el intervalo intermedio, de norma cuarta $O(T)$ como en (814). En cualquier fallo de acceso de cualquiera de los dos ejes basta el conteo crudo de marcas en conos hacia los $O_A(T+1)$ sitios finales posibles, prolongando por espera hasta el borde. Tiene momentos polinómicos en $T$ por la cola factorial y los conteos en cajas crecientes.

Por Mecke, al integrar el suceso $z\in\mathcal S_l$ junto con $E_l$ del fondo, el número de marcas distinguidas de la pieza se acota en éxito por $M\mathbf1_{\{V\ge c_1|l|\}}$. Su esperanza es $\le C_j T(1+|l|)^{-j}$ para cualquier $j$ por Cauchy. En el fallo, la esperanza es menor que toda potencia inversa de $T$ por la cota cruda. Se suman las piezas y se divide por $\delta T$, aumentando $j$ antes de sumar. Esto prueba (901), usando (900) para $l$ acotado. En toda la cuenta se usan las estimaciones de cada eje bajo la ley ordinaria después de Mecke.

## 6. Cobro de los orígenes

Aún con el futuro de $s$ en adelante fijo, para cada $z\in\mathcal S_l$ tomamos en §4
$$
          P_b= Z_{s,u}(b,z)-\max_{d\in J_l}Z_{s,u}(d,z)
                                    \qquad (b\in J_l).
$$
El máximo sustraído es finito. Si una óptima hacia algún $y\in J$ pasa por $J_l$ en $s$ y por $z$ en $u$, su origen está contado en $N$ de esta consulta. De lo contrario se mejoraría la oferta por sustitución. Fuera de $E_l$ tenemos además $F\ge G+\eta |l| B$. En efecto el premio corregido de la ruta completa con ancla inicial en cero es
$$
               F+\max_{d\in J_l}Z_{s,u}(d,z)+Z_{u,T}(z,y)
                          \le F-2\eta |l|B
$$
y la oferta a través de $b_0$ lo acota por abajo por $G-\eta|l|B$. Esto vale también para empates. Luego por (897), condicionando sólo en los relojes posteriores a $s$, el coste en esperanza de los orígenes que usan $J_l$ es a lo sumo
$$
          C_p(1+|l|)^{-p}\mathbb E|\mathcal S_l|
                           + C\mathbb E[|\mathcal S_l|\mathbf1_{E_l}].
$$
Al sumar para $|l|\le\epsilon T/R$ se obtiene una constante por (900)–(901).

Fuera de ese rango, alguna óptima hacia uno de los $O_A(1+R)$ destinos tendría diámetro transversal al menos $d T/R$ en las unidades de 091 para $T$ grande. Esto tiene probabilidad menor que toda potencia inversa de $T$ por (668) y (795). El cardinal total de los posibles orígenes tiene momentos polinómicos en $T$ por los conos. Se concluye (893) por Cauchy, incluyendo los tiempos acotados directamente por los mismos conos.

Finalmente cada sitio que gana para algún destino le envía una unidad al menor de esos destinos, que existe por el cono hacia adelante. Por traslación y Tonelli, la intensidad de los enviados coincide con la de los recibidos. Para una ventana de $1+\lfloor R\rfloor$ destinos, la esperanza del total recibido es a lo sumo (893). Dividiendo por el largo se obtiene el techo de (894). El piso se sigue de la elección inferior en 092 §4. Para cualquier conjunto determinista de orígenes $I$, en particular
$$
   \mathbb P\{\exists y:\ \mathcal A_y\cap I\ne\varnothing\}
                       \le \min(1,C|I|/R).
 \tag{902}
$$
La prueba muestra el papel de cada escala. El coste inicial de escoger cualquier ganador se mide por (895), mientras que (901) sólo inserta una vez en un corte interior. Hacer una sola inserción sobre la fecha inicial determinista no permitiría aplicar allí directamente Mecke.
