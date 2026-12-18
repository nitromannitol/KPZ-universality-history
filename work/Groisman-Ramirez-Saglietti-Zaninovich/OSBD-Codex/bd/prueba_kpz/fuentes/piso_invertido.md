# El primer encuentro en la lectura inversa del BD clásico

15 de diciembre de 2026, Santiago de Chile. Versión 1 propuesta para revisión adversarial. El modelo es la deposición balística bilateral ordinaria sobre $\mathbb Z$, con adhesión lateral de premio cero, permanencia de premio uno y relojes de Poisson unitarios independientes. Se puede omitir una marca. Los regresos y las dos clases de rutas se leen siempre en los mismos relojes. Todos los precios y tiempos de prueba se fijan antes de muestrear.

## Resultado y dependencias

Proponemos una demostración directa de los pisos espaciales de (7.9) y (13.2), y de la separación (13.4) con el núcleo adjunto clásico. Se conserva el mismo **signo** de la condición $1/8<F-G-z<1/4$. La dificultad de la lectura inversa es que la marca emite desde un solo sitio. Al abrir un hueco justo después del primer encuentro, el perdedor ya dispone allí de su valor, tanto si emitió como si esperó. El hueco se sigue dejando cuando no queda ningún ganador de la segunda clase. No se necesita factorizar la regla ni intercambiar los dos signos de la condición de precio.

Del capítulo [01](../capitulos/01_relojes.md) §§1–2, huella b51f213a0d4a, usamos las listas, el cono, la composición, el orden, la compensación y (1.5). El piso con logaritmo usa además [05](../capitulos/05_gradientes.md) §3, 1c6f73777765, sólo (5.6) para la recta. La versión sin logaritmo y (13.4) usan de [11](../capitulos/11_contactos.md) §§1–2 y 5, 809acbd10725, y [12](../capitulos/12_activacion.md), 8b521846c22b, el control de **contactos ordinarios de la regla clásica**, con peso uno, déficit cero y dos grupos en cualquiera de los dos órdenes. Para el pase al equilibrio basta [03](../capitulos/03_equilibrio.md) §3, 3c3828d219f3.

Son referencias a las demostraciones independientes en curso. La pregunta y el método de abrir una columna vienen de [07](../capitulos/07_parejas.md) §§2–5, 7fc4bca280d5, y [13](../capitulos/13_raiz.md) §§2–3, b38eb503128c. Aquí se rehace la prueba sin usar sus conclusiones. Para no confundir las orientaciones, los grupos iniciales en la lectura inversa son **destinos** en el BD físico. La adenda explica la sustitución también para los capítulos 15 y 16.

## 1. El adjunto

En cada marca $j$ procesamos el adjunto $U_j^\dagger$ de la actualización clásica. El valor en $j$ sube una unidad y se ofrece el valor anterior de $j$ a ambos vecinos, en cada uno tomando máximo con el valor local. Así una lista usa una marca sólo desde el sitio que suena, para permanecer con cobro uno o saltar a cualquier vecino sin coste ni cobro. El núcleo de esas listas en un intervalo de duración $T$ es $K_T(x,y)$, siempre $-\infty$ en falta de acceso. Para los relojes del intervalo leídos en el orden opuesto,
$$
                K_T(x,y)=H^{\mathrm{rev}}_{0,T}(y,x).
 \tag{I1}
$$
Basta invertir los movimientos y los cobros usados. Los cortes se invierten con sus caras correspondientes. El cono de (1.2) vale para el adjunto al intercambiar partida y llegada, con el factor tres correspondiente si la llegada es fija. Vale también (1.4). En particular dos listas que invierten el orden de sus posiciones se encuentran, pues a cada fecha de marca sólo un sitio puede emitir un salto. En cada horizonte finito y desde una familia finita de sitios hay casi seguramente sólo finitas marcas utilizables. No se ha afirmado igualdad de leyes entre $K$ y $H$ en la misma orientación.

Tomemos $T\ge2$, dos familias finitas no vacías $A,B\subset\mathbb Z$ con $\max A<\min B$, premios $\alpha_x$ en $A$ y $\beta_x$ en $B$ enteros salvo una constante en cada familia. El valor terminal común es
$$
                  f_y=qy-\psi_0(y)-b,\qquad
                  |\psi_0(y)-\psi_0(w)|\le\lambda|y-w|,
                       \quad 0\le\lambda\le1/4 .
$$
Tomamos $q$ en un compacto interior, $b$ real y todos los datos deterministas. Con el mismo ambiente definimos
$$
 \begin{aligned}
   P_i(u)&=\max_{x\in A}(\alpha_x+K_{0,u}(x,i)),&
   Q_i(u)&=\max_{x\in B}(\beta_x+K_{0,u}(x,i)),\\
   F&=\max_y(P_y(T)+f_y),&
   G&=\max_y(Q_y(T)+f_y),\\
   \Delta&=F-G,& U_z&=\max(F,G+z).
 \end{aligned}
$$
Sea $U_z^*$ el máximo después de cambiar cada $x\in A$ por $x-1$ y su premio por $\alpha_x+q$, dejando $B$ y $f$ fijos. Sólo su esperanza será relevante. Definimos $\mathcal C$ por la existencia de un sitio terminal óptimo común a $F,G$. Una coincidencia de dos óptimas de los dos problemas en cualquier corte basta para $\mathcal C$, pues los dos sufijos son óptimos con la misma oferta terminal. Este argumento también permite elegir el mismo sufijo al continuar.

## 2. Abrir un hueco en el último sitio izquierdo

Fijamos $z$ fuera de la clase de residuos $\alpha_x-\beta_y+\mathbb Z$ con $x\in A$, $y\in B$. En cada corte entre los sitios viables llamamos izquierdos a los que cumplen $P_i>Q_i+z$ y derechos a los demás. La desigualdad es estricta en ambos casos. Todos los izquierdos preceden a todos los derechos por (1.4).

Si hay algún izquierdo inmediatamente antes de una marca, sea $k$ el último. En la segunda configuración enviamos la marca de índice $j$ al índice
$$
                     j-\mathbf 1_{\{j\le k\}} .
 \tag{I2}
$$
Al índice que queda libre, $k$, le damos un reloj auxiliar independiente de tasa uno. Se usa un solo reloj auxiliar durante toda la evolución, cambiando su destino por la regla anterior. Si no hay izquierdos, conservamos todos los índices antiguos y omitimos el auxiliar. **Si no hay derechos y sí izquierdos, mantenemos (I2)**. El último izquierdo está bien definido aun en este caso por el cono.

El nuevo campo tiene la ley ordinaria para cada $z$. En la filtración de todos los relojes originales y el auxiliar la asignación es predecible. Para cada índice de destino hay en cada instante exactamente una fuente de tasa uno, entre dos relojes viejos y el auxiliar, y no se repite una fuente entre dos destinos. Para cualquier conjunto finito $J$ de índices nuevos y $0<\theta_i\le1$, por compensación en las fuentes, con $N_i$ los nuevos conteos,
$$
     \exp\bigg((t-s)\sum_{i\in J}(1-\theta_i)\bigg)
                      \prod_{i\in J}\theta_i^{N_i(s,t]}
$$
es martingala en $t\ge s$ a horizonte acotado. La deriva del producto es el producto previo por $\sum_{i\in J}(\theta_i-1)$, pues no hay saltos simultáneos. Así la función generadora condicional en $s$ es la de los incrementos de Poisson independientes. Se concluye en todas las familias finitas.

Una ruta óptima que gana el máximo combinado $U_z$ desde A utiliza sólo sitios izquierdos hasta el final en ambas caras de toda marca, porque de lo contrario ganaría la oferta rival utilizando desde allí su continuación. Cada marca usada por la ruta suena en el sitio del que sale, de modo que la misma ruta trasladada en $-1$ es posible en el nuevo ambiente, con los mismos premios físicos. Las rutas de B que ganan se conservan sin traslación. Se omiten las marcas sobrantes.
El cambio terminal de la primera ruta se compensa salvo $\psi_0(y)-\psi_0(y-1)$. En el acoplamiento, denotando con prima la nueva configuración,
$$
                        (U_z^*)'\ge U_z-\lambda .
 \tag{I3}
$$
También se transfieren fragmentos de una ruta cuyas posiciones anteriores a las marcas usadas estén todas en la clase correspondiente. Esta última observación se aplicará al prefijo de una perdedora. No hace falta que la clase vencedora en la nueva realización coincida con la antigua.

## 3. En el primer encuentro el perdedor llega al hueco

Trabajamos en
$$
                    \mathcal C,\qquad 1/8<g_0=\Delta-z<1/4 .
 \tag{I4}
$$
En $\mathcal C$ se tiene $\Delta\in\alpha_x-\beta_y+\mathbb Z$, por cancelación del precio terminal común. Para cada tiempo miramos el conjunto de todos los sitios que ocupan rutas óptimas del problema $F$ solo y el correspondiente a $G$ solo. Tomamos la **primera** fecha $u$ en que esos conjuntos se intersectan, contando la marca en el instante en que se aplica. Existe en (I4) por la finitud de los conos. Es positiva, pues los grupos son disjuntos. Antes de ella cada posición de una óptima de A está estrictamente a la izquierda de cada posición de una óptima de B. En otro caso dos de esas rutas ya se habrían encontrado.

Sea $i$ una posición en que pasa una óptima de A. Usar para B el mismo sufijo da $P_i-Q_i\ge\Delta$, luego la posición es izquierda. En una posición de una óptima de B se tiene $P_i-Q_i\le\Delta$. Antes del primer encuentro la igualdad es imposible, pues permitiría a una óptima de A pasar por ese sitio también. Cuando ambos valores son finitos pertenecen por diferencia a la misma clase de residuos que $\Delta$. Por tanto antes de $u$ en esa ruta de B se tiene $P_i-Q_i\le\Delta-1<z$. Si $P_i=-\infty$ la conclusión es inmediata. Es aquí donde importa la hipótesis sobre los premios de los grupos.

El encuentro se produce por una marca de un emisor $j$. Sólo una ruta puede saltar de las dos que se encuentran, la otra espera en el sitio $d$ de llegada. El orden anterior determina el sentido del salto por la clase del emisor, así que $d$ es único en ese instante. Justo antes los dos sitios son $k,k+1$, con $k$ el último izquierdo. Escribamos $a=P_k(u-)$, $b_1=Q_{k+1}(u-)$. En $d$ después de la marca las dos rutas tienen valores respectivos $a,b_1$ sin el precio relativo. El salto y la espera son de premio cero. En particular $a-b_1=\Delta$ y $d$ queda a izquierda. Tenemos dos casos.

* Si $j=k+1$, B salta a $d=k$ al lado de la ruta A que espera. La marca se conserva en $k+1$ y envía el valor de B a $k$ en el ambiente nuevo. En el viejo, $k+1$ sigue a derecha porque las dos ofertas suben en uno allí. La oferta enviada por $k+1$ al otro vecino es de clase derecha. Por tanto el último izquierdo sigue siendo $k=d$.
* Si $j=k$, A salta a $d=k+1$ junto a B que espera. La marca se traslada a $k-1$. En el nuevo ambiente la ruta B **ya estaba** en $k+1$, conservada hasta ese corte por las desigualdades estrictas anteriores. En el viejo, $k+1$ pasa a ser el último izquierdo. Es posible que desaparezca la última posición derecha.

En ambos casos, inmediatamente después de la marca el nuevo hueco es $d$ y la ruta de B transferida alcanza $d$ con valor $b_1+z=a-g_0$. En el segundo caso la ruta de A trasladada llega a $d-1$ desde $k-1$, mientras la de B aún está en $d$. El hueco es un índice de reloj libre y puede contener un valor alcanzado por una ruta.

Supongamos silencio de los relojes **viejos** en $d-1,d,d+1$ durante $(u,u+\tau)$, con $0<\tau\le\min(1,T-u)$. La posición $d$ sigue siendo izquierda y ninguna oferta de izquierda puede avanzar más, así que el auxiliar sigue actuando en $d$. La continuación óptima de A desde $d$ espera durante todo ese intervalo. Con $m$ marcas auxiliares en él, la ruta de B transferida puede cobrar $m-1$ por permanencia en $d$ y en la última saltar a $d-1$. Desde ese sitio sigue la continuación de A trasladada una unidad a izquierda. En lugar del terminal $y$ de A llega a $y-1$ manteniendo el precio inicial de B. Su mejora frente a $U_z=F$ vale
$$
                 m-1-g_0-q+\psi_0(y)-\psi_0(y-1)\ge1/2
 \tag{I5}
$$
para $m=2+\lceil\sup |q|\rceil$ con el supremo en el compacto. Para $q\le0$ bastan dos marcas. La probabilidad condicional dados los relojes antiguos de por lo menos esas marcas es $\ge e^{-1}\tau^m/m!$.

## 4. Crear el silencio sin condicionar en una parada ficticia

Para un intervalo finito $I$ supongamos
$$
                   \int_I\Pr\{\mathcal C,\ 1/8<\Delta-z<1/4\}\,dz
                                    \ge\zeta>0 .
 \tag{I6}
$$
Queremos retener masa $\ge\zeta/2$ en esa integral con $u\le T-\rho$ y $N_\rho^+\le l$. Aquí $0<\rho\le1$ será fijo, $l\ge1$ entero y $N_\rho^+$ cuenta las marcas distintas de $(u,u+\rho)$ en cadenas crecientes que empiezan en la terna $d-1,d,d+1$ y cuyas columnas sucesivas son iguales o vecinas.
Bajo la condición de masa probaremos, con $\tau=\rho/(l+1)$,
$$
             \int_I \big(\mathbb E U_z^*-\mathbb E U_z+\lambda\big)\,dz
                   \ge \frac{\zeta}{4\mathrm e^2 m!}\tau^m.
 \tag{I7}
$$

En (I4) se distingue una sola marca $(j,u)$ y un único $d\in\{j-1,j+1\}$. Sumamos los indicadores de la condición retenida sobre marcas y sus dos opciones de $d$ y aplicamos (1.5). Quedan $j,u,d$ fijos con una marca impuesta. Dejamos esa marca donde está. En $(u,u+\rho)$ desplazamos sólo las marcas contadas en $N_\rho^+$, cada una desde $s$ a
$$
                   u+\tau+(1-\tau/\rho)(s-u).
$$
Toda marca posterior de índice igual o vecino a una que se mueve se mueve también si está dentro del intervalo. Por tanto se conserva el orden de las marcas en columnas iguales o vecinas. Dos adjuntos con índices a distancia al menos dos conmutan. Incluso a distancia dos, sólo ofrecen por máximo a un vecino común sin leerlo. El operador de toda la losa desde la cara posterior de $u$ hasta $T$ queda idéntico, para cualquier dato en esa cara.

Este argumento conserva la **primera** intersección de las óptimas, sin requerir que un desempate concreto de sus sufijos se conserve. En efecto para cada corte hasta la cara posterior de $u$ los valores de prefijo no varían y el máximo de continuación en cada sitio tampoco, por la igualdad del operador posterior aplicada a semillas. Para cada grupo sus sitios óptimos en ese corte son exactamente los que suman el valor final con esos dos datos. Esto conserva todos esos conjuntos, la marca distinguida, el sitio $d$, $\Delta$ y el suceso (I4). Ya no importa en qué sitio terminen los sufijos escogidos después del cambio.

La familia movida se identifica en la imagen por las mismas cadenas, porque se conservó todo orden necesario para reconocerlas. El costo de densidad sobre $N_\rho^+\le l$ no excede
$$
                (1-\tau/\rho)^{-l}=(1+1/l)^l\le\mathrm e .
$$
En efecto, condicionando en los conteos por columna en una caja finita basta el jacobiano inverso de la transformación y la inyectividad entre distintas familias recuperadas en la imagen. El evento $N_\rho^+\le l$ se decide ya en radio $l+2$ alrededor de $d$, pues una cadena que saliera de él contendría antes más de $l$ marcas. Podemos condicionar en todo lo demás. Para la igualdad de los operadores en la recta basta agotar cajas y usar los conos.

La imagen tiene el silencio pedido. Al reintegrar y deshacer (1.5), para cada realización y precio sigue contándose a lo sumo una marca con su sitio de encuentro. Así queda masa $\ge\zeta/(2\mathrm e)$ en (I4) con el silencio. Aplicamos (I5) en ella, (I3) en el resto y promediamos el auxiliar. Para cada $z$ se ha probado un hecho sobre diferencias de medias de leyes ordinarias. No se requiere un mismo acoplamiento en todos los precios. Esto da (I7).

## 5. El control después de retirar la marca

En la fórmula de compensación anterior $j,u,d$ quedan fijos, con $j$ el emisor y $d$ el que espera. En el ambiente **sin** la marca, usemos $P_x=P_x(u-)$ y $Q_x=Q_x(u-)$, y para la continuación desde la cara posterior de $u$ sea
$$
        h_x=\max_y\{K_{u,T}(x,y)+f_y\},\quad
        F^0=\max_x(P_x+h_x),\quad G^0=\max_x(Q_x+h_x).
$$
Por (I1), $h$ es un perfil de la regla clásica desde $f$, de edad $T-u$. En los mismos relojes invertidos $P,Q$ son ofertas hacia los dos grupos de destinos desde este corte.

En el evento de marca distinguida en el ambiente **con** el punto se cumple, poniendo $k=\min(d,j)$,
$$
 \begin{aligned}
      &P_k,Q_{k+1}>-\infty,\qquad P_k+Q_{k+1}>P_{k+1}+Q_k,\\
      &\max(F^0-P_k,G^0-Q_{k+1})-h_d=0 .
 \end{aligned}
 \tag{I8}
$$
La primera línea suma las dos prioridades estrictas justo antes de la marca. Para la segunda, las óptimas de (I4) que se encuentran en $d$ dan
$$
                  F=P_k+h_d,\qquad G=Q_{k+1}+h_d .
$$
La omisión de una marca está permitida, por lo que $F^0\le F$ y $G^0\le G$. Para el grupo que espera en $d$ hay igualdad. Resulta (I8). No se pierde un gradiente, tampoco una unidad, porque el salto y la espera en la marca del encuentro sólo cobran cero.

Con $d=k$ esto es $J_i,D_i=0$ de (11.1) para $i=d$, segundo sitio $j=d+1$. Con $d=k+1$ se permutan los grupos y se usa $i=d$, segundo sitio $j=d-1$. En ambos casos la evolución del perfil tras invertir es **la clásica directa**. La entrada tiene $|f_{x-1}-f_x-(-q)|\le\lambda$. La referencia es el precio $-q$ y se usa su compacto con margen.

### 5.1. Coste del borde y de las muchas sucesoras

Para $j,u,d$ fijos, antes de retirar la condición de elección de la marca, la longitud en $z$ admisible en (I4) es a lo sumo $1/8$. Las condiciones de (I8) para el ambiente sin el punto son independientes de $z$. Al acotar los descartes se integra primero esa longitud y se retiene sólo (I8) y el descarte. Cada índice $i=d$ tiene un único $j$ por orientación. Así se dispone de la suma de contactos ordinarios, integrada en el corte físico $-u$ con fecha inicial $-T$.

Para $T-u<\rho$ esa suma cuesta $C\rho$ por §11.5 con peso uno. Para $T-u\ge\rho$ y $N_\rho^+>l$, la probabilidad de la última prueba a sitio y corte fijos es $\le C e^{-cl}$ para $\rho\le1$. Para verlo, salir de radio $\lfloor l/10\rfloor$ exige una cadena de largo de ese orden en una unidad, cuya probabilidad es factorialmente pequeña por (1.2) y la unión sobre las tres partidas. Dentro basta la cola de un conteo de Poisson de media $\le l/5+3$. Esta prueba usa sólo las últimas $\rho$ unidades del perfil $h$ en el sentido físico. Tiene la misma cota condicional dados el futuro de ese corte y el pasado anterior a la última unidad, o sólo el futuro y la entrada si la edad disponible es menor que uno.

Si $\lambda\le\delta_0$ de la proposición 19, usándola en (11.3) con $L=1$, $\Omega=1$ y nivel de déficit cero se obtiene coste integrado $\le C'e^{-c'l}$. Se toman primero $\rho$ pequeño y después $l$ grande, ambos fijos según $\zeta$ y el compacto, para que lo descartado cueste $\le\zeta/2$. Queda de (I6)–(I7) la implicación
$$
    \int_I\Pr\{\mathcal C,\ 1/8<F-G-z<1/4\}\,dz\ge\zeta
     \quad\Longrightarrow\quad
    \int_I(\mathbb E U_z^*-\mathbb E U_z+\lambda)\,dz\ge d_\zeta>0.
 \tag{I9}
$$
Ésta es la forma de (13.4) para $K$. El resultado conserva la uniformidad en cardinales, premios, términos constantes de cada grupo, separación y longitud de $I$. Se usó la activación solamente en el orden de lectura física para $D_i$ ordinario. En particular no hay que activar el adjunto.

## 6. El piso para una recta, antes y después de activar

Sea $r$ de un compacto interior y $q=-r$. Tomemos $A=\{-j\}$, $B=\{0\}$ con $j\ge1$, $\alpha_{-j}=-rj$, $\beta_0=0$ y $f_y=-ry$. Entonces por (I1)
$$
        (F,G)\ \stackrel{\rm ley}{=}\ (W_T(r;-j), W_T(r;0))
$$
sin correcciones locales. Al sustituir $-j$ por $-j-1$ se suma exactamente $q$ a la oferta. Escribamos
$$
      X_j=W_T(r;-j)-W_T(r;0),\qquad
      G_j(z)=\mathbb E(X_j-z)^+,\qquad M_j=\mathbb E|X_j|.
$$
El campo de las lecturas compensadas es estacionario en el espacio, luego $\mathbb E X_j=0$. Por (I3) y continuidad en $z$, $G_{j+1}(z)-G_j(z)\ge0$ para todo precio, con la misma cota en $j=0$ por Jensen. En consecuencia $M_j=2G_j(0)$ es no decreciente. La diferencia de medias en (I7) es exactamente $G_{j+1}-G_j$.

Para $n\le c_0 T^{1/3}$ y $1\le j<n$ tenemos, por (5.6) para los menores antepasados en el corte físico de edad $T/2$ y unión en $j$ aristas, probabilidad $\ge1-Cj T^{-1/3}\ge3/4$ de un antepasado común. Basta tomar $T$ grande y $c_0$ pequeño. Por (I1) esa coincidencia implica un encuentro de óptimas en la lectura inversa a más tardar en $T/2$, luego $\mathcal C$. Las dos óptimas completas resultan de anteponer a las dos continuaciones desde ese antepasado cualquier óptima de la recta hasta él.

La condición adicional $|X_j|\le4M_n$ mantiene probabilidad $\ge1/2$ por Markov, incluyendo el caso $M_n=0$ directamente. En ella el intervalo entero de precios de (I4) cabe en $I=[-4M_n-1,4M_n+1]$. Tenemos (I6) con $\zeta=1/16$, aun exigiendo $u\le T/2$.

**Antes de la activación.** Tomamos $\rho=1$. Basta retener marcas distinguidas en columnas $[-C_0T,C_0T]$ por el cono desde las dos partidas, con error exponencial usando la longitud de precios $\le1/8$. Por (1.5) y la cola del conteo de sucesoras a punto fijo de §5.1, la masa restante con $N_\rho^+>l$ es $\le C T^2 e^{-cl}$. Se integra la longitud en precio y se descartan todas las demás condiciones. Por tanto con $l=\lceil C_1\log(2+T)\rceil$ basta (I7) con $\tau=1/(l+1)$. Los descartes sólo se usan para verificar la hipótesis de masa de §4. La compresión requiere preservar (I4), sin imponer otra vez al salir la coincidencia al corte de media edad.

Podemos tomar $r\ge0$ y recuperar el otro signo por reflexión del BD original y traslación. Así $q\le0$ y $m=2$ en (I5). Sumando (I7) en $j=1,\dots,n-1$,
$$
     c(n-1)\tau^2\le\int_I(G_n-G_0)(z)\,dz
                    \le 2(4M_n+1)M_n .
$$
La última cota es la propiedad de Lipschitz de la parte positiva. Si $n\tau^2$ es suficientemente grande resulta $M_n\ge c\sqrt n\,\tau$. Por tanto uniformemente en $r$ del compacto, para $T$ suficientemente grande,
$$
 \mathbb E|W_T(r;-n)-W_T(r;0)|
      \ge \frac{c\sqrt n}{\log(2+T)}
   \quad\text{si}\quad \log^3(2+T)\le n\le c_0 T^{1/3}.
 \tag{I10}
$$
En particular la varianza de $W_T$ en un sitio es $\ge c T^{1/3}/\log^2(2+T)$ por triangularidad. La escala de (I10) basta para (9.5) y el argumento de la [adenda a la revisión de 143](../../revisiones/143.md), sin ninguna hipótesis de varianza grande. Si se usa (485) de [077 v1](../../avances/077_losas.md) §1 en vez de (5.6), se reemplaza $T^{1/3}$ por $T^{1/6}$ en el rango y en este piso de varianza. El enlace con (9.5) y el cruce angular aún funciona.

**Después de la activación.** Por (I9), en la misma suma se puede tomar $\tau$ fijo según el compacto, con lo que
$$
             M_n\ge c\sqrt n
             \qquad(n_0\le n\le c_0T^{1/3}).
 \tag{I11}
$$
Para los dos destinos solos hace falta sólo el control de contactos ordinarios con dos destinos simples, perfil inicial afín y peso uno. A $n$ fijo pasamos a $T\to\infty$ en primera media por (3.3) sumando los errores en esas $n$ aristas. El incremento corregido en equilibrio está centrado, de modo que ambas partes tienen la misma esperanza, al menos $c\sqrt n/2$. Queda (13.2) sin usar la cota espacial de (13.1) para retirar la edad.

**Orden lógico.** La parte con logaritmo usa sólo §§1–4 y el conteo elemental de cadenas de §5.1, seguido de (5.6). Está disponible antes de activar. El retiro del logaritmo y los grupos de (I9) usan la proposición 19 sólo para la regla clásica. En la demostración de esa proposición la estimación geométrica previa puede proceder de (I10). No hay vuelta a (I11) en su prueba.

---

## Adenda. Dos desigualdades para sustituir también el núcleo de pares en los capítulos 15 y 16

Para estos usos posteriores doy una propuesta aparte. Tomamos [08](../capitulos/08_origenes.md) §§1–5, f23d729d1219, [13](../capitulos/13_raiz.md) §1 y [14](../capitulos/14_cruce.md), 1ee0a1d3db66, en las unidades de (14.6). Las referencias que se sustituyen son [15](../capitulos/15_semilla.md) §§1–6, 8682ac78f44e, y [16](../capitulos/16_ceros.md) §§1–3, 2eb24433854c. El objetivo de esta adenda es asegurar que el cambio de orientación de (I9) sea utilizable para la prueba de (16.3). En lo que sigue $q$ es el precio del campo a escala, $B=1/h$, $L=B^2$, $c=c(q)$.

### A. Comparación en los mismos relojes

Leamos $K$ y $H$ en el mismo **orden cronológico**. Sin pisos, para todas las parejas,
$$
            K(x,y)\le\max_{|j-y|\le1} H(x,j),\qquad
            H(x,y)\le\max_{|i-x|\le1} K(i,y).
 \tag{I12}
$$
Una lista de $K$ con marcas de columnas $j_1,\dots,j_m$ tiene $j_1=x$ y $|j_m-y|\le1$. En $H$ usamos las mismas marcas desde $x$, ahora hasta $j_m$. Los cobros intermedios son las coincidencias de columnas sucesivas y el cobro posible al final se reemplaza por uno al principio. En una lista de $H$ con $j_m=y$ y $|j_1-x|\le1$, la misma palabra sirve en $K$ desde $j_1$ hasta $y$, reemplazando el posible cobro inicial por uno al final. La lista vacía se conserva directamente. Esto prueba (I12), también con piso tras tomar máximos con cero.

En un compacto interior de velocidades, a orden fijo $p\ge1$ resulta
$$
        \|H_T^+(x,y)-K_T^+(x,y)\|_p\le C_p .
 \tag{I13}
$$
En efecto (I12) acota una parte por los incrementos unitarios de llegada para $H^+$ y la otra por los de partida para $K^+$. Éstos vuelven a ser de llegada para $H^+$ por (I1). En ambos sentidos bastan (5.3) y (5.1) a dos precios exteriores fijos en compactos, con Cauchy y (1.2) en el fallo exponencial de la comparación y del acceso. En una ventana de $O(L^2)$ parejas el máximo de la diferencia dividido por $B$ tiende a cero en todas las normas fijas. Se toma la unión a un orden auxiliar mayor que cuatro y que el orden pedido.

### B. Cerrar (15.1) directamente

Para el control de los **destinos** en $H$ aplicamos §15.2 con $H$ y la recta ordinaria $W_r$ en lugar de $P$ y $V_r$. No se usa (15.2). En la ventana $|y-x-cT|\le A_0 L$, por (14.4)–(14.6), para $b_0\le b'\le s_0'/h$ y $r_\pm=q\pm b'h$, la separación de los centros de origen a $y$ respecto de $x$ es al menos $d T U(q,b'h)-A_0 L$, de un lado para cada signo. La distancia de cada origen extremo a su centro tiene norma de orden fijo $p$ $\le C_p (b')^{-\alpha}T U(q,b'h)$ por la proposición 14 y (13.1). El término $L$ también queda bajo $C(b')^{-\alpha}T U(q,b'h)$. Como en (15.3), salvo fallo $\le C_m (b')^{-m}$ para cada $m$ fijo, con acceso a $(x,y)$, a todo $z$ accesible desde $x$ se tiene
$$
 H(x,z)-H(x,y)+q(z-y)
         \le W_{r_\pm}(z)-W_{r_\pm}(y)+b'h|z-y| ,
 \tag{I14}
$$
usando el signo positivo si $z<y$, el negativo si $z>y$. Es (1.4) con un ganador de la recta correspondiente. Cambiando el destino de referencia, y por (13.1) con $b'h|z-y|\le b'\sqrt{|z-y|}$ a distancia a lo sumo $L$, se integran las dos colas de incrementos como en §15.3. En el extremo $b'=s_0'/h$ el coste crudo en norma $p$ sobre el fallo es $\le C_{p,m}T B^{-m/(2p)}$ por Cauchy, absorbible por $B\ge d T^{1/4}$ y la elección de $m$.

La cota de máximos sobre un intervalo de radio $l\le L$ sigue por suma en niveles diádicos a orden auxiliar $m>\max(2,p)$, cuyo coste en cada lado en el nivel $j$ es $\le C_m 2^{j/m-j/2}\sqrt l$. Por (I1) obtenemos la misma estimación en la partida de $K$, con precio $-q$ en la mirada traspuesta, misma escala y centro $-c$. Así (I13) permite pasar a la partida de $H$ y a la llegada de $K$ por unión en $O(l)$ sitios a orden auxiliar al menos dos. Queda la segunda línea de (15.1).

Para la primera línea tomemos un origen ganador $I$ de $W_q(y)$. Tiene $\|I-x\|_p\le C_pL$ y $\|W_q(y)-Tv(q)\|_p\le C_p B$. En acceso $H(x,y)+q(y-x)\le W_q(y)$. Para el piso, por (I12) hay un sitio $J$ con $|J-I|\le1$ y $K(J,y)\ge H(I,y)$. No se estima el error de (I13) en el sitio aleatorio $I$.
Aplicamos (I14) al núcleo ordinario de (I1), desde $y$ con llegada de referencia $x$ y precio $-q$. Es simultánea en $J$. Salvo fallo $\le C_m (b')^{-m}$ tenemos $|J-x|\le 2b'L$, acceso en ambas reglas a $(x,y)$ y, por (13.1), oscilación de las dos rectas comparadoras en ese radio $\le C (b')^{3/2} B$. Entonces
$$
 \begin{aligned}
 W_q(y)-H(x,y)-q(y-x)
   &\le K(J,y)-K(x,y)-q(J-x)+|q|+|K(x,y)-H(x,y)|\\
   &\le C (b')^{3/2} B+2 (b')^2B+|q|+|K^+(x,y)-H^+(x,y)|.
 \end{aligned}
$$
Integramos tomando órdenes auxiliares suficientemente grandes para la potencia dos de $b'$ y el extremo del rango. El término final se paga por (I13) a sitio fijo. Resulta (15.1) para $H$ y de nuevo (I13) lo da para $K$.

### C. Los ceros en el límite

Para (15.5) primero se usa el techo con recta inclinada de §15.5 en $H$ y después la primera desigualdad de (I12) para $K$, ampliando la celda de llegada un sitio y pagando $|q|$ en premio. Para (15.6) la prueba de §15.6 sólo precisa el modelo clásico y después se aplica (I13). Para la simetría de §16.2 se pasa al campo de $K$ por (I13) en la ventana y se aplica la trasposición (I1) seguida de reflexión del BD clásico. Al trasladar ambos sitios en $m_T$ se obtiene la misma transformación de las coordenadas de malla $(i,j)\mapsto(m_T-j,m_T-i)$, sin error en $q(j-i)$.

En §16.3 usamos **el núcleo $K$** para ambos grupos con los premios $\lfloor-qi\rfloor+ql$ en los sitios $i-l$ del primero y $\lfloor-qi\rfloor$ en los del segundo, y $f_y=qy-Tv(q)$. Por (I13), (15.1) y (15.5) recién obtenidas, (16.4) y el techo de primera norma se conservan. A cada paso $l$ la hipótesis sobre los residuos de premios vale y se cumple exactamente la sustitución que define $U_z^*$ al pasar a $l+1$. En $|F_l|,|G|\le\delta B$ todo el intervalo de (I4) queda en $[-3\delta B,3\delta B]$ para $T$ grande a $\delta$ fijo. Así (I9) es el piso de la telescopía y da (16.5) como allí. Sin destino común las dos óptimas en $K$ no pueden usar una misma marca, pues estarían juntas en su emisor antes de ella y podrían compartir un mismo sufijo. El producto de certificados disjuntos de [02](../capitulos/02_diferenciabilidad.md) §5, d18150afa82c, se aplica por (I1), o directamente a las listas de $K$. Esto restituye (16.3) y deja sin cambios la prueba posterior con los campos límite.

La adenda trata las aplicaciones indicadas. No postula una simetría en ley del modelo clásico a escala finita ni transfiere a $K$ las estimaciones de contacto que requieran otro orden temporal.
