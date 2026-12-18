# 077 · Coalescencia a edad finita y un incremento entero común

15 de diciembre de 2026, versión 1. BD lateral bilateral en $\mathbb Z$ con relojes ordinarios de Poisson de tasa uno. Usamos 001 v2 §§1–4,6, 002 v2 §§1,4, 007 v2 §§1–3, 009 v2, 010 v2 §§1–2, 013 v2 §1, 016 v1 §§1–4 y 068 v1 §4. Se quiere subir exactamente un nivel en una ventana sin cambiar excesivamente la ley de la losa que produce la subida. Trabajamos en la ley ordinaria, antes de seleccionar ninguna trayectoria.

## 1. Coalescencia uniforme en la edad de entrada

En este apartado y en §3 se admite cada una de estas leyes al tiempo cero para $r$ en un compacto $K\subset(-r_*,r_*)$.

- Una recta $h_i(0)=-ri$ o bien $\lfloor U-ri\rfloor$, con $U$ uniforme en $[0,1)$ independiente de los relojes. Esto incluye el plano a pendiente nula.
- El equilibrio de gradientes $\nu^r$ anclado en cero y con relojes frescos.

Se admite sumar una constante común, sin cambiar elecciones. Dados $a\ge0$ y $s\ge1$, para cada $y$ en $a+s$ tomemos el menor antepasado óptimo $I_y$ al corte $a$ en la evolución efectiva desde cero. Se tiene
$$
             \mathbb P(I_y\ne I_{y+1})\le C s^{-1/6},
                 \qquad C=C(K).
 \tag{485}
$$
También vale para los mayores con regla común. Para el equilibrio es (88). En la otra entrada falta la estacionariedad temporal usada en (91). Damos la modificación para ambas.


Escribamos $b=a+s$. Para $a\le u\le b$ y sobre los relojes de $(u,b]$, sea $p_i^y(u)$ la esperanza de la respuesta de $h_y(b)$ a una inserción inmediatamente en $u$ en el sitio $i$, promediando la entrada a ese corte. Es no negativa y domina la probabilidad condicional de que el antepasado de $y$ en $u$ sea $i$ por (1). Se tiene, a casi todo $u$,
$$
 \begin{aligned}
      \mathbb E\sum_i p_i^y(u)&\le C,\\
  \int_a^b \mathbb E\sum_i(p_i^0(u)-p_i^1(u))^2\,du&\le C .
 \end{aligned}
 \tag{486}
$$

En efecto, la masa es la actividad media terminal por el mismo semigrupo que en (3), o por el $V$ de 016 §2 en equilibrio. Para justificar la primera aplicación se agotan cajas con borde de vecinos omitidos. A $b$ fijo el módulo de la respuesta está dominado por la actividad en el sitio de inserción multiplicada por el indicador de acceso futuro. En caja la actividad para la recta, redondeada o no, tiene para ese horizonte momentos acotados uniformemente en el sitio y la caja por el cono, pues el dato inicial varía a lo sumo en $1+|r|$ por paso. El límite en la suma se toma como en 001 §4. La cota uniforme en $b$ es (5) para la recta, más a lo sumo dos tras redondear por contracción. Para el equilibrio se usa $v(r)$.

La segunda desigualdad se deduce de la isometría de (2) en sentido inverso sobre $(a,b]$, promediando también todo lo anterior. En detalle, en caja con entrada independiente al tiempo $a$ se toma como funcional de la palabra cronológica la diferencia terminal de las alturas, promediada en esa entrada. Al revelar la palabra desde el final, su esperanza condicional salta al aparecer una marca en $i$ en la diferencia de las dos respuestas promediadas. 
Esto se verifica integrando el prefijo de la palabra en la serie de Poisson, diferenciable entre marcas como en 001 §3. La isometría acota la integral por la varianza del gradiente terminal. Se usa en caja la restricción del perfil verdadero al corte $a$ restando una altura común. A $a,b$ fijos la estabilización por conos ocurre también para cada inserción fija, con convergencia en segunda media por los momentos del cono y de los gradientes al corte de entrada. En efecto las diferencias de entrada sobre un intervalo de radio aleatorio independiente están dominadas por sumas de tantos gradientes, de normas uniformes a cada orden por 010 §2 y (39), con cambio acotado para el redondeo. Pasamos a la cota integral por Fatou y a la varianza por convergencia en segunda media. La varianza límite es uniformemente acotada por esos mismos controles terminales.

Elegimos un $u$ determinista en $[a,a+s/2]$ para el cual la energía instantánea de (486) es $\le C'/s$ y vale también la primera cota. El perfil de gradientes a edad $u$ es invariante por traslación espacial, también tras el redondeo con fase uniforme. Para $S=\sup_y p_0^y(u)$, por 016 §3,
$$
       \|S\|_{3/2}^3
           \le4\left(\mathbb E\sum_y p_0^y(u)\right)
                  \mathbb E\sum_y(p_0^{y+1}(u)-p_0^y(u))^2
           \le C/s .
$$
Basta ahora el paso de 016 §4 aplicado en ese corte. Detallamos sus hipótesis. Los antepasados para una pareja vecina están en la banda interior $|y-i|\le d_0(b-u)$, donde $d_0<d_1<1$ se eligen como allí con $[-d_1,d_1]\subset\mathcal I$, salvo probabilidad exponencialmente pequeña en $s$. Esto sólo usa (72), (9) y (10). 
La envolvente (72) vale también con una variación acotada del dato, por contracción, y todas las constantes son uniformes en $u$. El salto entre antepasados al corte $u$ en dos destinos vecinos tiene media uno por orden y traslación. Si es positivo y a lo sumo $R$, en el buen evento interior y con todos los accesos de la banda hay una diferencia mixta estrictamente positiva del núcleo entre sus orígenes, por el desempate común. Con el indicador $a_{ky}$ de 016 §4 de que tal diferencia existe en $[k,k+R]$ para la pareja $y,y+1$, se tiene $\|\sum_y a_{0y}\|_3\le C R$ por (92). De aquí, por la dominación condicional del ganador, traslación y Hölder, la probabilidad de antepasados distintos es a lo sumo
$$
      Ce^{-ds}+1/R+\mathbb E S\sum_y a_{0y}
                 \le Ce^{-ds}+1/R+C R s^{-1/3}.
$$
La esperanza del primer miembro se entiende sobre el producto. Tomando $R=\lceil s^{1/6}\rceil$ y usando que la coincidencia en $u$ implica coincidencia en $a$ con la elección consistente de 016 §1, se obtiene (485).

## 2. Intervalos disponibles en listas largas

Sea un intervalo de tiempo de longitud $l\ge1$. Para cualquier $\alpha>0$ hay $\delta=\delta(\alpha)>0$, $C,D,d>0$ tales que, salvo probabilidad $\le C e^{-d l}$, se cumple la siguiente propiedad simultánea para toda lista utilizable que termina en un sitio $|z|\le 5l$. Su longitud es $\le Dl$. Si tiene al menos $\alpha l$ cobros, hay por lo menos $\alpha l/2$ de ellos con esta propiedad. Tras la marca en $(i,t)$ el intervalo de longitud $\delta$ cabe en la losa, no hay otra marca de la lista en él y tampoco hay marcas en $i-1,i,i+1$ en ese intervalo abierto. Estos intervalos son disjuntos en tiempo para una misma lista.

La cota de longitud es el cono de 001 §1. Para cada longitud $j\le Dl$ y un destino fijado hay a lo sumo $3^j$ palabras espaciales, contando el origen. Por la fórmula de Mecke iterada sobre puntos distintos, para acotar el número esperado de listas malas se integran sus tiempos ordenados y se añaden sus marcas a un fondo de Poisson ordinario. Es también consecuencia de separar $j$ puntos en la serie de una caja que contenga las palabras y sus vecinos, permitiendo repeticiones de columna.

Pongamos $m=\lceil\alpha l/4\rceil$. Para $j\ge m$, el volumen de tiempos ordenados con al menos $m$ huecos posteriores de longitud $<\delta$, incluyendo el hueco final, es a lo sumo
$$
                 {j\choose m}\delta^m l^{j-m}/(j-m)!.
$$
Se toman como variables los $j$ huecos posteriores con suma a lo sumo $l$. Con los tiempos fijados, los intervalos que caben en sus huecos están disjuntos en tiempo y sólo las marcas del fondo pueden estropearlos, ignorando extremos de medida cero. La probabilidad de estropear al menos $m$ es a lo sumo $2^j(3\delta)^m$ si $\delta<1/3$. Multiplicamos esta última cota por $l^j/j!$ y sumamos ambos mayorantes sobre las palabras y los destinos. La suma está acotada por $C(1+l)^2 e^{C_D l}(3\delta)^m$, exponencialmente pequeña al elegir $\delta$ después de $\alpha,D$. Al excluir esos fallos hay menos de $\alpha l/2$ marcas inutilizables, como se quería.

## 3. Dos realizaciones de una losa

Fijemos $s$ suficientemente grande, $0\le m\le s/4$ entero, una edad $a\ge0$ y una caja de sitios $[-R,R]$ con $R\ge 10s$. La entrada $f$ es ahora un vector finito real en esa caja. Evoluciona durante $s$ con vecinos exteriores omitidos. Denotamos por $P$ la ley ordinaria de los relojes en la caja y por $F(f,\omega)$ el vector terminal en $[-m,m]$.

Hay un núcleo medible $Q_f$ de subprobabilidad sobre pares de campos de relojes, sin cambio al sumar una constante a $f$, tal que
$$
 \begin{aligned}
     (Q_f)_1&\le P,\qquad (Q_f)_2\le C P,\qquad
             q(f)=\|Q_f\|\le1,\\
   F(f,\omega')&=F(f,\omega)+\mathbf1
                    \quad Q_f\text{-casi siempre},\\
    \mathbb E[1-q(f)]&\le C(1+m)s^{-1/6}.
 \end{aligned}
 \tag{487}
$$
Sólo la última línea exige que $f$ sea la restricción de la entrada efectiva a edad $a$ de §1. En $\|Q_f\|$ se mide la masa total. Se pueden trasladar todas las cajas.

Veamos primero por qué se encuentran muchos cobros en el primer medio intervalo de longitud $l=s/2$. Bajo las leyes de §1, simultáneamente en $|z|\le 5l$, todo óptimo hasta $z$ desde la entrada a edad $a$ tiene al menos $\alpha l$ cobros, para una $\alpha>0$ uniforme, salvo fallo $\le C e^{-d s}$. En efecto, dado $\epsilon>0$, para cada $z$ la altura final de ese tramo es al menos
$$
             h_z(a)+l(v(r)-\epsilon)
$$
con ese control, por (10), (72) y el desplazamiento entero más próximo a $c l$ para $c\in\partial v(r)$, que se mantiene en un compacto interior. El redondeo cuesta una constante. Por los alcances de Poisson y (72) se puede exigir que la altura de entrada de cada origen accesible sea a lo sumo $h_z(a)+l(|r|(1+\epsilon)+\epsilon)$. La diferencia es lineal uniforme al tomar $\epsilon$ pequeño, pues $v(r)\ge |r|+g(1)$ y $g(1)\ge19/18$ por (415). Sumamos sobre los $z$. Para los criterios de longitud e intervalos se usa §2. Se exige también longitud $\le D s$ para todas las listas que acaban en cero al tiempo final por el cono.

En la caja, tomamos la realización original $\omega$ según $P$ y le exigimos un certificado. Las rutas de desempate mínimo desde todos los destinos en $[-m,m]$ deben tener un antepasado común $z$ a media duración, $|z|\le 5l$. Se pide que el prefijo elegido hasta él tenga al menos $\alpha l/2$ cobros con intervalos útiles de §2 y que la ruta completa a cero tenga longitud $\le D s$. Se pueden exigir los sitios de esos cobros en el interior de la caja. Si esto falla se descarta la realización. Para la entrada efectiva, el fallo cuesta a lo sumo el error de (487). En efecto, por (485) a edad $a+l$ con duración $l$ y unión sobre aristas, la primera coincidencia falla con probabilidad $\le C m s^{-1/6}$ en la recta. Para los caminos que terminan en la ventana y los que terminan en $|z|\le 5l$ al corte intermedio, basta el cono hacia atrás por los alcances de Poisson, con coste exponencial tras unión, para tener las restricciones de radio y coincidencia con la evolución en caja. Los demás fallos se estimaron arriba.

En caso de certificado elegimos un solo punto $(i,t')$ con medida de conteo por Lebesgue normalizada en la unión de los intervalos útiles con sus sitios de cobro y lo añadimos a $\omega$, obteniendo $\omega'$. Esto define $Q_f$. Tras la marca de cobro en $i$, esa altura domina a sus dos vecinas, y las tres no cambian hasta $t'$. La actualización adicional la sube exactamente uno. Las rutas elegidas comparten el prefijo, pueden cobrar también esta unidad y continuar con el resto de sus listas. Por contracción ningún destino gana más de uno. Se obtiene la segunda línea de (487).

La densidad de selección del lugar añadido es $\le C/s$. Por Mecke, para acotar la densidad de la segunda marginal basta sumar ese mayorante sobre los posibles puntos de borrado en la realización obtenida. Borrar tal punto baja la lectura en cero, luego debe pertenecer a toda lista óptima a cero allí, por 001 §6. 
Si hay al menos un punto posible existe en la realización obtenida una lista óptima de longitud $\le D s+1$, pues sirve la original extendida por ese punto. Así el número de puntos posibles es $\le D s+1$ incluso si cada cual proviene de un original distinto. Esto prueba la dominación uniforme en $f$. La primera marginal es la restricción al certificado. Todas las elecciones involucran comparaciones y listas finitas casi seguramente, invariantes al sumar una constante, lo que concluye (487).

En particular la segunda marginal tiene densidad acotada, con independencia de lo grande que sea el radio de entrada. La condición sólo en media para la tercera línea impide a priori tratar los aciertos de varias losas como independientes. La elección de intervalos disjuntos y la invariancia de las decisiones al desplazar el perfil permiten separar monedas en el paso siguiente.
