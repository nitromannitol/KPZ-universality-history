# Puentes y oscilaciones en el espacio

A precios y unidades del capítulo anterior consideramos los extremos de dos ventanas,
$$
        |x|\le D R,\qquad |y-cT|\le D R,\qquad D\ge1
$$
con $x,y$ enteros, $D$ fijo y traslaciones comunes permitidas. Escribimos
$$
               \mathcal H_T(x,y)=H_{0,T}(x,y)+r(y-x)-jT
$$
con $-\infty$ sin acceso. Para los momentos finitos se reemplaza sólo $H$ por $H^+$.

## Comparadores en otra escala

Para $a$ suficientemente grande según $D$, $a\le B^\delta$, con $0<\delta<1/2$ fijo, tomemos
$$
       A=\frac{w_{a/B}(r)}{w_{1/B}(r)},\qquad
       z_\pm=r\pm a/B,\quad c_\pm=v'(z_\pm),\quad B_\pm=B_T(z_\pm).
$$
Para $T$ grande valen
$$
 \begin{gathered}
   d a^\alpha\le A\le C a^\beta,\qquad
   |c_\pm-c|T\asymp A R,\qquad B_\pm^2\le C a^{-\alpha}A R .
 \end{gathered}
 \tag{Radio-inclinado}
$$
Las dos primeras afirmaciones se siguen de (Radios) y (Cambiar-precio). Para la última, en $b=C_0(Aa^{-\alpha})^{1/2} B\ge B$ con $C_0$ grande, por (Vecino),
$$
 w_{1/b}(z_\pm)\le w_{1/B}(z_\pm)
      \le C a^{-\alpha}A w_{1/B}(r).
$$
Así $t_{z_\pm}(b)\ge T$. Es importante el ahorro $a^{-\alpha}$ respecto del desplazamiento de los centros.


Usamos un equilibrio ordinario de precio $z_-$ en el tiempo inicial, independiente de los relojes posteriores, simultáneamente para todas las salidas. En cada una elegimos el menor origen óptimo $x'(y)$. Estos orígenes son no decrecientes en $y$. En efecto, si estuvieran invertidos, intercambiar las colas daría otros dos óptimos por conservación de la suma con la entrada, contrariando la minimalidad en la salida menor. Por (Tránsito-propio) y el control de óptimos que lo acompaña a precio $z_-$, consultado en las dos salidas extremas, salvo probabilidad $\le C_{D,q}a^{-q}$ para cualquier $q$ fijo,
$$
              d' A R\le x'(y)\le C' A R
$$
para todas las salidas. En efecto las desviaciones admisibles respecto del centro $y-c_-T$ son una fracción fija pequeña de $AR$, cantidad al menos de orden $a^\alpha B_-^2$ por (Radio-inclinado). El mismo argumento para $z_+$ coloca los orígenes entre $-C' A R$ y $-d' A R$. Las cotas de los extremos valen aun para el origen mínimo de la primera salida y el máximo de la última, de modo que encierran también todos los demás orígenes óptimos.

En estas conexiones $Z_r\ge-C_Da^P B$ para $P=3+\beta$ salvo el mismo tipo de fallo. A su propio precio, el premio corregido es la diferencia de alturas corregidas en los extremos de la conexión. A una pareja de referencia con desplazamiento $\lfloor c_\pm T\rfloor$ se usa (Tránsito-propio) con normas $O_p(B_\pm)$. Se agregan las dos oscilaciones de los perfiles corregidos en radios $C_D A R+2$, con normas $O_{D,p}(\sqrt A B)$ por (Difusivo).


Para volver de $z=z_\pm$ a $r$ usamos
$$
 Z_r= Z_z-(z-r)(\Delta i-cT)+T(v(z)-j-(z-r)c).
$$
El último término es no negativo y el de desplazamiento cuesta a lo sumo $C_D a A B$. Como $A\le C a^\beta$, basta Markov a orden alto en los tres costos aleatorios para obtener el piso anunciado.

## Parejas simultáneas

Se cumple para $p\ge1$
$$
        \left\|\max_{x,y}
                   |H^+_{0,T}(x,y)+r(y-x)-jT|\right\|_p
                             \le C_{D,p} B .
 \tag{Puentes}
$$
La probabilidad de falta de acceso para alguna pareja es $\le C_D e^{-d_D T}$ para $T$ grande, pues $R=o(T)$ y $c$ recorre un compacto de $(0,1)$. Basta el cono y unión. Para todas las parejas con acceso se controla simultáneamente el exceso con (Celda), incluso si falla otra pareja. Para cada pareja sin acceso el valor absoluto con el piso es a lo sumo $C_D(1+T)$.

Para el minorante usamos los caminos de $x'(y)$ a $y$ obtenidos con $z_-$. A la vez hacemos el cálculo con $z_+$ en los relojes reflejados bajo $(l,s)\mapsto(-l,T-s)$, hacia todas las salidas $-x$. Las ventanas se trasladan por un entero próximo a $-cT$ y se amplían en dos filas. Se obtienen orígenes $i$ a la izquierda de $-cT$ a distancias entre $d''A R$ y $C''A R$. Reflejando las listas de cobros de nuevo, se obtienen caminos desde cada $x$ hacia algún $y'(x)$ igual a $-i$ o $-i-1$. En efecto la lista reflejada empieza en $i$ o $i+1$ y acaba en $-x$. Basta completar las permanencias en el regreso, con posible pérdida en precio a lo sumo $|r|$. Las listas en ese evento son no vacías. Se conserva el piso aumentando la constante. Los dos equilibrios auxiliares pueden elegirse independientes de los relojes de la losa y entre sí. La existencia de las dos familias de caminos con esos costos es un suceso de relojes.


En el éxito se tiene $x<x'(y)$ e $y<y'(x)$ tomando $a$ grande según $D$. Por cruce simultáneamente en todas las parejas,
$$
            \mathcal H_T(x,y)\ge
              -2 C_D a^P B-\mathcal H_T(x'(y),y'(x)).
$$
Para el término que se resta basta el control superior en $O_D(1+A)$ celdas de salida, con origen libre. Por (Celda) es $\le a^P B$ salvo probabilidad $\le C_{D,q} a^{-q}$ para todo $q$ fijo. Se ha usado el control de los relojes en todas las celdas antes de seleccionar los extremos.

Así obtenemos la cola de la pérdida en los umbrales $C'_D a^P B$ hasta $a=B^\delta$. Al integrar se escoge $q$ mayor que $pP$. Por encima del último umbral se usa el tope determinista $C_D(1+T)$ para la parte negativa del valor con piso y el costo de fallo en ese umbral con $q$ suficientemente grande, usando $B\ge dT^\theta$. Los tiempos acotados se absorben por (Palabras) y la convención de piso. Esto prueba (Puentes). Además todos los óptimos de las parejas con acceso están confinados en radio $C_D lR$ de la característica salvo coste $C_{p,D}l^{-p}$ para $l\ge1$. Basta usar el piso ya probado para esas parejas junto con (Celda).

## Módulo espacial

En las dos ventanas, para $Z=\mathcal H_T/B$, escribimos $\omega_\lambda$ para la oscilación máxima al variar una de las dos filas en a lo sumo $\lambda R$ dejando fija la otra. Para $0<\lambda<1$ pequeña y cada $p>0$,
$$
    \limsup_{T\to\infty}
        \mathbb P\{\text{falta un acceso o }
                      \omega_\lambda>\lambda^{1/4}\}
                            \le C_{D,p}\lambda^p.
 \tag{Módulo-espacial}
$$
Se admiten múltiplos fijos positivos del umbral y del radio. También se pueden tomar duraciones entre dos múltiplos positivos fijos de $T$, en las unidades de $T$, por (Reloj) y centrando las ventanas al desplazamiento correspondiente.


Para variar la salida usemos los equilibrios con $a=\lambda^{-1/4}$, a $T$ grande según $\lambda$. Son válidos los dos encierros de orígenes salvo coste $C_{D,q}\lambda^{q/4}$. Para $y_1<y_2$ el incremento de $\mathcal H_T(x,\cdot)$ queda entre los de $h_y^{z_+}(T)+ry$ por abajo y $h_y^{z_-}(T)+ry$ por arriba. En efecto se suma el óptimo a precio $z_+$ hacia $y_2$ al camino desde $x$ hacia $y_1$. Tras intercambiar las colas se puede dar $y_1$ al equilibrio y $y_2$ a $x$, por lo que la diferencia del equilibrio no supera la del camino desde $x$. Para el otro signo se intercambian las filas de salida. El precio residual tras dividir por $B$ cuesta a lo sumo $a\lambda=\lambda^{3/4}$. Cada oscilación de equilibrio, centrada a su propia pendiente, se acota cubriendo por $O_D(1/\lambda)$ intervalos de longitud $2\lambda R+2$ y usando (Difusivo). La probabilidad de superar una fracción fija de $\lambda^{1/4}B$ tiene límite superior $\le C_{D,q}\lambda^{q/4-1}$. El orden $q$ es arbitrario.

Para variar la entrada, con primas para el campo reflejado, si $y>x+1$ vale
$$
 \begin{aligned}
   &\max(H_{0,T}(x,y),H_{0,T}(x,y-1))\\
   &\hspace{10mm}=\max(H'_{0,T}(-y,-x),H'_{0,T}(-y,-x-1)).
 \end{aligned}
 \tag{Lista-reflejada}
$$
Se maximiza el largo de listas con primera marca en $x$ o $x+1$, última en $y-1$ o $y$, pasos de fila cero o uno. Invertir la lista y negar los índices identifica exactamente las opciones. Si hay cobros verticales adicionales se pueden completar, de modo que los máximos de las listas y de los premios coinciden, incluido el caso vacío.


Aquí se exigen listas no vacías, con máximo $-\infty$ si no existen. Las ventanas cumplen $y>x+1$ a $T$ suficientemente grande. Al sustituir el valor por el máximo de dos vecinos se paga el módulo de la salida a una fila en la ventana ampliada y $|r|/B$ por el precio. Para $T$ grande según $\lambda$ se absorbe ese error con la misma estimación en ambos ambientes. El cambio de entrada se transforma en cambio de salida en el campo reflejado, en las ventanas trasladadas. Esto prueba (Módulo-espacial). En particular los campos interpolados espacialmente a fechas deterministas son ajustados en compactos, por (Puentes), módulo y desaparición del fallo de acceso.

