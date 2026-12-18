# Sustitución en una celda y dos inserciones

**14 de diciembre de 2026. Objetivo B.** Nos situamos en las coordenadas de una celda madre $C$ de [318]. Estudiamos una losa interior en la que se querrá igualar el efecto de dos inserciones para dos ambientes. En esta nota se trabaja con un ambiente y se prueba que los premios óptimos entre sus caras se pueden controlar tras un reemplazo y esas inserciones.

## 1. Losa media y descendencia

En las unidades de la madre se fija una losa media
$$
                 [s_-,s_+]=[s_0-a,s_0+a],\qquad
                        |s_0|<1/8,\quad 0<a<1/20 .
$$
Consideramos una hija $C'$ de [318, (1)] a razón temporal $q$, que contiene un punto de $|x|<1/8$ a distancia temporal al menos $\beta>0$ de ambos bordes dentro de esa losa. Para $q$ suficientemente chico según $W,\beta$, $S$ grande y $qS$ suficientemente grande, su recinto $U_{C'}$ está en $|x|\le1/2$ y su losa de duración $4q$ dista al menos $\beta/2$ de ambos bordes. En efecto el centro se desplaza respecto del punto a lo sumo $q/2$ en tiempo y $R_{qS}/(2R)$ en posición, y $W R_{qS}/R\le C Wq^{2\theta}$ por [307, (1)]. Se deja margen para los dos sitios vecinos del ensayo.

Adaptamos `../avances/auditoria_kpz/prueba/45_sustitucion.md`, e0e49d39dfbf6225, líneas 26–98, leídas el 14 de diciembre, con revisión en `lecturas/hija.md`, 2f21842414f66c4a. Usamos [307], [313] y [318]. En particular el tamaño del salto de fila en el puntaje reducido es de orden uno aun cuando $M$ diverge.

El ambiente original satisface [318, (7)] y los enlaces allí en la losa media con constante fija $L$. Se admiten reemplazos de $U_{C'}$ que pasen las pruebas siguientes en el fondo reemplazado antes de hacer las inserciones. Trabajamos con configuraciones localmente finitas de evolución definida, sin coincidencias temporales ajenas al ensayo y sin marcas en los cortes deterministas de la losa reemplazada. Las inserciones pueden ser ninguna, una o las dos marcas vecinas en un punto de ensayo de $C'$, en cualquier orden y fuera de las épocas de marcas del fondo. Estas condiciones valen casi seguramente para los sorteos ordinarios y casi toda época de ensayo.

## 2. Dos pruebas locales

En la losa de largo $4q$ pedimos los dos requisitos siguientes en unidades de la madre, con $D'$ la oscilación transversal.

- Para todo camino de cualquier subintervalo que permanezca en $|x|\le2$,
$$
                    U\le q^{\theta/4}-k_2 q^{-\theta}D'.            \tag{1}
$$
- Hacia cada sitio de salida con $|x|\le1/2$ hay un camino en la losa completa, contenido en $|x|\le2$, con
$$
                      U\ge-q^{\theta/4},\qquad D'\le q^{\theta/2}.  \tag{2}
$$

Para una hija determinista en ambiente ordinario el costo de fallo es $\le C_h q^h$ para todo $h>0$ fijo y $M$ suficientemente grande según el orden, uniformemente en su ubicación. Por [313] en un intervalo de longitud comparable a $S$ que contenga la losa se puede exigir que el control sea $\le q^{-\theta/4}$ salvo ese costo elevando el momento. Como la duración relativa con redondeo es $\le C q$ por $qS\ge1$, en posiciones acotadas el término positivo cuesta $\le C q^{1/4-\theta/4}\le C q^{\theta/2}$ y el descuento es $\ge k_2 q^{-\theta}$ por unidad de oscilación. Para la conexión se suman las dos desigualdades de signos opuestos con la punta final prescrita y queda $D'\le C q^{3\theta/2}$. Se reduce $q$ para ambos umbrales y la contención. Estos ensayos sólo usan los relojes de la losa corta en $|x|\le2$. Su costo ordinario es para un recinto prefijado, sin condicionar en la elección de la hija o el éxito de una prueba anterior.

## 3. Tramos después del cambio

Bajo (1)–(2), para todo camino en la losa de la hija, permitiendo subintervalos y sin restricción de posición, incluso tras las inserciones,
$$
               U\le C_L q^{\theta/4}(1+|x|)^\xi
                                      -k_3 q^{-\theta}D'            \tag{3}
$$
con cualquiera de las dos puntas como $x$. Primero sin las marcas de ensayo comenzamos un tramo interior si $|x_{\rm inicial}|\le1$ y uno exterior en caso contrario. Se pasa de interior a exterior al alcanzar $|x|\ge3/2$ y de exterior a interior al alcanzar $|x|\le1$. Un salto de cruce se asigna al tramo que termina. Los saltos son de tamaño $1/R$ así que los tramos interiores se mantienen en $|x|\le2$ y los exteriores evitan $|x|\le1/2$, donde se hizo el cambio. En los primeros sirve (1) y en los segundos [318, (7)] del original con error $\le C_L q^{\theta/2}$ en una punta de cambio o el correspondiente peso de posición en la punta prescrita si no hay cambios. Salvo los dos tramos de borde cada tramo consume al menos $1/3$ de oscilación. Para $q$ suficientemente pequeño según $L$ la mitad del descuento absorbe los errores de todos esos tramos interiores a la partición. Los premios se suman y la suma de oscilaciones domina a la total.

Si se cobra una marca añadida se corta inmediatamente antes y después de ella. Los nuevos extremos son de posición acotada. Si no se cobra, la trayectoria sigue admitida sin ella. Cada nueva marca cobrada tiene contribución a premio más descuento de oscilación a lo sumo
$$
            (M^{-1}+|p|)/B+C q^{-\theta}/R\le C' q^\theta ,
$$
pues $B\ge d S^\theta$ y $qS\ge1$. Se incluyen permanencias y los dos pasos sucesivos al mismo tiempo. Aplicando la primera parte a lo sumo tres veces se obtiene (3). No se estimó la variación del máximo retirando un salto que podía ser necesario para el acceso.

En la losa media completa se aplica [318, (7)] en los dos complementos y (3) en la losa cambiada. Con $q^{\theta/4}\le a^{\theta/2}$ y $S$ grande, se obtiene
$$
               U\le C_L a^{\theta/2}(1+|x|)^\xi
                                      -k_4 a^{-\theta}D' .          \tag{4}
$$
Se usa que las posiciones intermedias tienen módulo $\le |x|+D'$ y se absorbe el término con $(D')^\xi$ con la mitad del descuento y un múltiplo del error. La misma estimación vale en el original.

## 4. Mover sólo uno de los extremos

Tomamos $e_a=d_2 a^{2\Theta}\le R_{2aS}/R$ con $d_2>0$ fijo pequeño por [307, (1)]. Consideramos las parejas de sitios entre entrada y salida de la losa media con $|x|,|y|\le2 e_a$. Para $a$ suficientemente pequeño según $L$, por (4) todo camino entre ellos con $U\ge-1$ queda en $|x|<1/8$. Basta
$$
       2e_a+k_4^{-1}a^\theta(1+C_La^{\theta/2}(1+2e_a)^\xi)<1/8.
$$

Supongamos que los máximos originales entre todos esos pares son no negativos y que un ambiente auxiliar coincide con el original en $|x|\le W$ en la losa media y tiene los mismos máximos. Supongamos también que para todo prefijo de la losa media de duración $\ge\beta/2$ en unidades de la madre, con puntas en $[-1,1]$, los máximos auxiliares son realizables en $|x|<W$, y cambiar una punta en un radio fijo $\rho_0>0$ dentro de ese compacto cambia el valor a lo sumo en $\varepsilon_0$, con $0<\varepsilon_0<1/10$. Entonces para $q$ suficientemente chico, simultáneamente entre todos los pares de radio $2e_a$ y en todas las versiones permitidas, los máximos en las unidades de la madre cumplen
$$
            \boxed{\displaystyle |U_{\rm nuevo}^*-U_{\rm original}^*|
                                          \le3\varepsilon_0 .}     \tag{5}
$$

Fijemos un óptimo original. Por confinamiento y [318, (7)] cada complemento de la losa corta tiene premio acotado por arriba. Por tanto en esa losa corta su premio está acotado por abajo por una constante. Por (7) de [318] de nuevo, su oscilación allí es $\le C_L q^\theta$ y su premio $\le C_L q^{\theta/2}$. Conservamos su punto superior en la losa corta y llegamos a él por (2). El nuevo punto inferior dista a lo sumo $C_Lq^\theta+q^{\theta/2}<\rho_0$ del original y permanece en $[-1,1]$. El prefijo original está en la zona común y vale a lo sumo el máximo auxiliar. Para llegar al nuevo sitio inferior se pierde a lo sumo $\varepsilon_0$ respecto de ese máximo, pues el prefijo auxiliar cambiado es realizable en los relojes compartidos y todavía no se ha iniciado el reemplazo. Se conserva el sufijo. Las marcas añadidas dejan siempre disponible el camino construido y no disminuyen su valor. La pérdida es $\le\varepsilon_0+q^{\theta/4}+C_L q^{\theta/2}$.

Así el máximo nuevo es $\ge-1$ y todo ganador nuevo queda en $|x|<1/8$. Su prefijo y sufijo fuera de la losa corta usan relojes comunes. A partir de uno de ellos, descontando los dos complementos y usando (3), la oscilación dentro de la losa de la hija es $\le C'_L q^\theta$ y el premio allí $\le C'_L q^{\theta/4}$. Se conserva otra vez el punto superior. En el ambiente original el enlace de [318, (7)] hacia ese punto tiene premio $\ge-C_L q^{\theta/2}$ y oscilación $\le C_L q^{3\theta/2}$ sumando los dos controles de signos opuestos. Se compara el prefijo con el auxiliar como antes y se mantiene el sufijo. La pérdida inversa es $\le\varepsilon_0+C'_L q^{\theta/4}+C_L q^{\theta/2}$. Reduciendo $q$ queda (5). En ambas direcciones bastó acceso con una punta prescrita en la losa corta. $\square$
