# 07 · El primer encuentro de dos familias

Para ganar al separar dos destinos procesaremos la losa en orden temporal inverso. Interesa el primer encuentro de las óptimas de dos problemas distintos. El sitio de quien espera en ese encuentro quedará libre como índice de reloj, incluso si acaba de desaparecer una clase. La ganancia con pérdida logarítmica de este capítulo permitirá excluir las facetas. Después haremos uniforme el coste de la misma operación.

## 1. El adjunto

En cada marca $j$ procesamos el adjunto $U_j^\dagger$ de la actualización clásica. El valor en $j$ sube una unidad y se ofrece el valor anterior de $j$ a ambos vecinos, en cada uno tomando máximo con el valor local. Así una lista usa una marca sólo desde el sitio que suena, para permanecer con cobro uno o saltar a cualquier vecino sin coste ni cobro. Su núcleo en un intervalo $[s,t]$ es $K_{s,t}(x,y)$ y abreviamos $K_T=K_{0,T}$, siempre $-\infty$ en falta de acceso. Para los relojes del intervalo leídos en el orden opuesto,
$$
                K_T(x,y)=H^{\mathrm{rev}}_{0,T}(y,x).
 \tag{7.1}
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

## 2. Un reloj libre

Fijamos $z$ fuera de la clase de residuos $\alpha_x-\beta_y+\mathbb Z$ con $x\in A$, $y\in B$. En cada corte entre los sitios viables llamamos izquierdos a los que cumplen $P_i>Q_i+z$ y derechos a los demás. La desigualdad es estricta en ambos casos. Todos los izquierdos preceden a todos los derechos por (1.4).

Si hay algún izquierdo inmediatamente antes de una marca, sea $k$ el último. En la segunda configuración enviamos la marca de índice $j$ al índice
$$
                     j-\mathbf 1_{\{j\le k\}} .
 \tag{7.2}
$$
Al índice que queda libre, $k$, le damos un reloj auxiliar independiente de tasa uno. Se usa un solo reloj auxiliar durante toda la evolución, cambiando su destino por la regla anterior. Si no hay izquierdos, conservamos todos los índices antiguos y omitimos el auxiliar. **Si no hay derechos y sí izquierdos, mantenemos (7.2)**. El último izquierdo está bien definido aun en este caso por el cono.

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
 \tag{7.3}
$$
También se transfieren fragmentos de una ruta cuyas posiciones anteriores a las marcas usadas estén todas en la clase correspondiente. Esta última observación se aplicará al prefijo de una perdedora. No hace falta que la clase vencedora en la nueva realización coincida con la antigua.

## 3. En el primer encuentro el perdedor llega al hueco

Trabajamos en
$$
                    \mathcal C,\qquad 1/8<g_0=\Delta-z<1/4 .
 \tag{7.4}
$$
En $\mathcal C$ se tiene $\Delta\in\alpha_x-\beta_y+\mathbb Z$, por cancelación del precio terminal común. Para cada tiempo miramos el conjunto de todos los sitios que ocupan rutas óptimas del problema $F$ solo y el correspondiente a $G$ solo. Tomamos la **primera** fecha $u$ en que esos conjuntos se intersectan, contando la marca en el instante en que se aplica. Existe en (7.4) por la finitud de los conos. Es positiva, pues los grupos son disjuntos. Antes de ella cada posición de una óptima de A está estrictamente a la izquierda de cada posición de una óptima de B. En otro caso dos de esas rutas ya se habrían encontrado.

Sea $i$ una posición en que pasa una óptima de A. Usar para B el mismo sufijo da $P_i-Q_i\ge\Delta$, luego la posición es izquierda. En una posición de una óptima de B se tiene $P_i-Q_i\le\Delta$. Antes del primer encuentro la igualdad es imposible, pues permitiría a una óptima de A pasar por ese sitio también. Cuando ambos valores son finitos pertenecen por diferencia a la misma clase de residuos que $\Delta$. Por tanto antes de $u$ en esa ruta de B se tiene $P_i-Q_i\le\Delta-1<z$. Si $P_i=-\infty$ la conclusión es inmediata. Es aquí donde importa la hipótesis sobre los premios de los grupos.

El encuentro se produce por una marca de un emisor $j$. Sólo una ruta puede saltar de las dos que se encuentran, la otra espera en el sitio $d$ de llegada. El orden anterior determina el sentido del salto por la clase del emisor, así que $d$ es único en ese instante. Justo antes los dos sitios son $k,k+1$, con $k$ el último izquierdo. Escribamos $a=P_k(u-)$, $b_1=Q_{k+1}(u-)$. En $d$ después de la marca las dos rutas tienen valores respectivos $a,b_1$ sin el precio relativo. El salto y la espera son de premio cero. En particular $a-b_1=\Delta$ y $d$ queda a izquierda. Tenemos dos casos.

* Si $j=k+1$, B salta a $d=k$ al lado de la ruta A que espera. La marca se conserva en $k+1$ y envía el valor de B a $k$ en el ambiente nuevo. En el viejo, $k+1$ sigue a derecha porque las dos ofertas suben en uno allí. La oferta enviada por $k+1$ al otro vecino es de clase derecha. Por tanto el último izquierdo sigue siendo $k=d$.
* Si $j=k$, A salta a $d=k+1$ junto a B que espera. La marca se traslada a $k-1$. En el nuevo ambiente la ruta B **ya estaba** en $k+1$, conservada hasta ese corte por las desigualdades estrictas anteriores. En el viejo, $k+1$ pasa a ser el último izquierdo. Es posible que desaparezca la última posición derecha.

En ambos casos, inmediatamente después de la marca el nuevo hueco es $d$ y la ruta de B transferida alcanza $d$ con valor $b_1+z=a-g_0$. En el segundo caso la ruta de A trasladada llega a $d-1$ desde $k-1$, mientras la de B aún está en $d$. El hueco es un índice de reloj libre y puede contener un valor alcanzado por una ruta.

Supongamos silencio de los relojes **viejos** en $d-1,d,d+1$ durante $(u,u+\tau)$, con $0<\tau\le\min(1,T-u)$. La posición $d$ sigue siendo izquierda y ninguna oferta de izquierda puede avanzar más, así que el auxiliar sigue actuando en $d$. La continuación óptima de A desde $d$ espera durante todo ese intervalo. Con $m$ marcas auxiliares en él, la ruta de B transferida puede cobrar $m-1$ por permanencia en $d$ y en la última saltar a $d-1$. Desde ese sitio sigue la continuación de A trasladada una unidad a izquierda. En lugar del terminal $y$ de A llega a $y-1$ manteniendo el precio inicial de B. Su mejora frente a $U_z=F$ vale
$$
                 m-1-g_0-q+\psi_0(y)-\psi_0(y-1)\ge1/2
 \tag{7.5}
$$
para $m=2+\lceil\sup |q|\rceil$ con el supremo en el compacto. Para $q\le0$ bastan dos marcas. La probabilidad condicional dados los relojes antiguos de por lo menos esas marcas es $\ge e^{-1}\tau^m/m!$.

## 4. Crear el silencio sin condicionar en una parada ficticia

**Lema 12.** Para un intervalo finito $I$ supongamos
$$
                   \int_I\Pr\{\mathcal C,\ 1/8<\Delta-z<1/4\}\,dz
                                    \ge\zeta>0 .
 \tag{7.6}
$$
Supongamos además que se retiene masa $\ge\zeta/2$ en esa integral con $u\le T-\rho$ y $N_\rho^+\le l$. Aquí $0<\rho\le1$ será fijo, $l\ge1$ entero y $N_\rho^+$ cuenta las marcas distintas de $(u,u+\rho)$ en cadenas crecientes que empiezan en la terna $d-1,d,d+1$ y cuyas columnas sucesivas son iguales o vecinas.
Entonces, con $\tau=\rho/(l+1)$,
$$
             \int_I \big(\mathbb E U_z^*-\mathbb E U_z+\lambda\big)\,dz
                   \ge \frac{\zeta}{4\mathrm e^2 m!}\tau^m.
 \tag{7.7}
$$

**Demostración.** En (7.4) se distingue una sola marca $(j,u)$ y un único $d\in\{j-1,j+1\}$. Sumamos los indicadores de la condición retenida sobre marcas y sus dos opciones de $d$ y aplicamos (1.5). Quedan $j,u,d$ fijos con una marca impuesta. Dejamos esa marca donde está. En $(u,u+\rho)$ desplazamos sólo las marcas contadas en $N_\rho^+$, cada una desde $s$ a
$$
                   u+\tau+(1-\tau/\rho)(s-u).
$$
Toda marca posterior de índice igual o vecino a una que se mueve se mueve también si está dentro del intervalo. Por tanto se conserva el orden de las marcas en columnas iguales o vecinas. Dos adjuntos con índices a distancia al menos dos conmutan. Incluso a distancia dos, sólo ofrecen por máximo a un vecino común sin leerlo. El operador de toda la losa desde la cara posterior de $u$ hasta $T$ queda idéntico, para cualquier dato en esa cara.

Este argumento conserva la **primera** intersección de las óptimas, sin requerir que un desempate concreto de sus sufijos se conserve. En efecto para cada corte hasta la cara posterior de $u$ los valores de prefijo no varían y el máximo de continuación en cada sitio tampoco, por la igualdad del operador posterior aplicada a semillas. Para cada grupo sus sitios óptimos en ese corte son exactamente los que suman el valor final con esos dos datos. Esto conserva todos esos conjuntos, la marca distinguida, el sitio $d$, $\Delta$ y el suceso (7.4). Ya no importa en qué sitio terminen los sufijos escogidos después del cambio.

La familia movida se identifica en la imagen por las mismas cadenas, porque se conservó todo orden necesario para reconocerlas. El costo de densidad sobre $N_\rho^+\le l$ no excede
$$
                (1-\tau/\rho)^{-l}=(1+1/l)^l\le\mathrm e .
$$
En efecto, condicionando en los conteos por columna en una caja finita basta el jacobiano inverso de la transformación y la inyectividad entre distintas familias recuperadas en la imagen. El evento $N_\rho^+\le l$ se decide ya en radio $l+2$ alrededor de $d$, pues una cadena que saliera de él contendría antes más de $l$ marcas. Podemos condicionar en todo lo demás. Para la igualdad de los operadores en la recta basta agotar cajas y usar los conos.

La imagen tiene el silencio pedido. Al reintegrar y deshacer (1.5), para cada realización y precio sigue contándose a lo sumo una marca con su sitio de encuentro. Así queda masa $\ge\zeta/(2\mathrm e)$ en (7.4) con el silencio. Aplicamos (7.5) en ella, (7.3) en el resto y promediamos el auxiliar. Para cada $z$ se ha probado un hecho sobre diferencias de medias de leyes ordinarias. No se requiere un mismo acoplamiento en todos los precios. Esto da (7.7).

## 5. El control después de retirar la marca

En la fórmula de compensación anterior $j,u,d$ quedan fijos, con $j$ el emisor y $d$ el que espera. En el ambiente **sin** la marca, usemos $P_x=P_x(u-)$ y $Q_x=Q_x(u-)$, y para la continuación desde la cara posterior de $u$ sea
$$
        h_x=\max_y\{K_{u,T}(x,y)+f_y\},\quad
        F^0=\max_x(P_x+h_x),\quad G^0=\max_x(Q_x+h_x).
$$
Por (7.1), $h$ es un perfil de la regla clásica desde $f$, de edad $T-u$. En los mismos relojes invertidos $P,Q$ son ofertas hacia los dos grupos de destinos desde este corte.

En el evento de marca distinguida en el ambiente **con** el punto se cumple, poniendo $k=\min(d,j)$,
$$
 \begin{aligned}
      &P_k,Q_{k+1}>-\infty,\qquad P_k+Q_{k+1}>P_{k+1}+Q_k,\\
      &\max(F^0-P_k,G^0-Q_{k+1})-h_d=0 .
 \end{aligned}
 \tag{7.8}
$$
La primera línea suma las dos prioridades estrictas justo antes de la marca. Para la segunda, las óptimas de (7.4) que se encuentran en $d$ dan
$$
                  F=P_k+h_d,\qquad G=Q_{k+1}+h_d .
$$
La omisión de una marca está permitida, por lo que $F^0\le F$ y $G^0\le G$. Para el grupo que espera en $d$ hay igualdad. Resulta (7.8). No se pierde un gradiente, tampoco una unidad, porque el salto y la espera en la marca del encuentro sólo cobran cero.

En la cuenta con el punto impuesto la longitud de precios de (7.4) no excede $1/8$. Después de retirar el punto las condiciones (7.8) no dependen del precio $z$. Usaremos esto para eliminar la pérdida en el capítulo 13.

A sitio y hora fijos, para $0<\rho\le1$ la probabilidad de $N_\rho^+>l$ es $\le C e^{-cl}$. Salir del radio $\lfloor l/10\rfloor$ requiere una cadena de ese orden por (1.2). Dentro del radio basta la cola de un conteo de Poisson de media $\le l/5+3$.

## 6. Un piso a edad finita

**Proposición 13.** Para el modelo clásico con recta de precio $r$ interior, uniformemente en compactos, $T$ grande y $n\ge1$ entero,
$$
 \mathbb E|W_T(r;-n)-W_T(r;0)|
           \ge c\max\{1,\ell(T)^{-1}\min(\sqrt n,T^{1/6})\}.
 \tag{7.9}
$$
Aquí $\ell(T)=\log(2+T)$. Si en el lema 12 con $\lambda=0$ se puede tomar $\tau$ fijo según el compacto y $\zeta$, la misma prueba elimina $\ell(T)^{-1}$.

**Demostración.** Sea $r$ de un compacto interior y $q=-r$. Tomemos $A=\{-j\}$, $B=\{0\}$ con $j\ge1$, $\alpha_{-j}=-rj$, $\beta_0=0$ y $f_y=-ry$. Entonces por (7.1)
$$
        (F,G)\ \stackrel{\rm ley}{=}\ (W_T(r;-j), W_T(r;0))
$$
sin correcciones locales. Al sustituir $-j$ por $-j-1$ se suma exactamente $q$ a la oferta. Escribamos
$$
      X_j=W_T(r;-j)-W_T(r;0),\qquad
      G_j(z)=\mathbb E(X_j-z)^+,\qquad M_j=\mathbb E|X_j|.
$$
Extendemos estas definiciones a $j=0$ con $X_0=0$. El campo de las lecturas compensadas es estacionario en el espacio, luego $\mathbb E X_j=0$. Por (7.3) y continuidad en $z$, $G_{j+1}(z)-G_j(z)\ge0$ para todo precio, con la misma cota en $j=0$ por Jensen. En consecuencia $M_j=2G_j(0)$ es no decreciente. La diferencia de medias en (7.7) es exactamente $G_{j+1}-G_j$.

Para $n\le c_0 T^{1/3}$ y $1\le j<n$ tenemos, por (5.6) para los menores antepasados en el corte físico de edad $T/2$ y unión en $j$ aristas, probabilidad $\ge1-Cj T^{-1/3}\ge3/4$ de un antepasado común. Basta tomar $T$ grande y $c_0$ pequeño. Por (7.1) esa coincidencia implica un encuentro de óptimas en la lectura inversa a más tardar en $T/2$, luego $\mathcal C$. Las dos óptimas completas resultan de anteponer a las dos continuaciones desde ese antepasado cualquier óptima de la recta hasta él.

La condición adicional $|X_j|\le4M_n$ mantiene probabilidad $\ge1/2$ por Markov, incluyendo el caso $M_n=0$ directamente. En ella el intervalo entero de precios de (7.4) cabe en $I=[-4M_n-1,4M_n+1]$. Tenemos (7.6) con $\zeta=1/16$, aun exigiendo $u\le T/2$.

Tomamos $\rho=1$. Basta retener marcas distinguidas en columnas $[-C_0T,C_0T]$ por el cono desde las dos partidas, con error exponencial usando la longitud de precios $\le1/8$. Por (1.5) y la cola del conteo de sucesoras a punto fijo de §5, la masa restante con $N_\rho^+>l$ es $\le C T^2 e^{-cl}$. Se integra la longitud en precio y se descartan todas las demás condiciones. Por tanto con $l=\lceil C_1\log(2+T)\rceil$ basta (7.7) con $\tau=1/(l+1)$. Los descartes sólo se usan para verificar la hipótesis de masa de §4. La compresión requiere preservar (7.4), sin imponer otra vez al salir la coincidencia al corte de media edad.

Podemos tomar $r\ge0$ y recuperar el otro signo por reflexión del BD original y traslación. Así $q\le0$ y $m=2$ en (7.5). Sumando (7.7) en $j=1,\dots,n-1$,
$$
     c(n-1)\tau^2\le\int_I(G_n-G_0)(z)\,dz
                    \le 2(4M_n+1)M_n .
$$
En el último paso basta que la parte positiva es de Lipschitz uno.

Además $M_n\ge \mathrm e^{-3}/2$ para $n\ge1$. Pidamos silencio en las columnas $-1,1$ en la última unidad. Fijados todos los relojes salvo el de cero en esa unidad, los otros sitios ya no dependen de él. Exactamente dos marcas en cero elevan su altura final en uno respecto de exactamente una, pues los dos vecinos quedan fijos. Ambas posibilidades tienen probabilidad al menos $\mathrm e^{-1}/2$. Basta la desigualdad triangular e integrar el silencio. Podemos pues absorber el término lineal en $M_n$ por el cuadrático y queda $M_n\ge c'\tau\sqrt n$ en el rango probado. Para $n$ mayores usamos la monotonía en $n$ y el entero inferior de $c_0 T^{1/3}$. Esto prueba (7.9) y su variante.
