# Un paisaje para todos los tamaños de una misma muestra de OSBD

## 1. El enunciado casi seguro

Fijada $\rho$ y en las convenciones de [campo](campo.md) con $r_0=\rho$, usaremos el campo de precios $A_T$ de allí y escribiremos
$$
       \mathcal L^{(T)}(x,s;y,t)
          =T^{-1/3}\mathcal L(T^{2/3}x,Ts;T^{2/3}y,Tt).
$$
Hay un acoplamiento de todos los relojes de OSBD en la recta temporal con un paisaje dirigido $\mathcal L$, tal que para $\xi>0$ suficientemente pequeño y
$$
                    S_T=\exp\big(\xi(\log T)^{1/40}\big)
$$
vale, fuera de un evento de probabilidad $\le C S_U^{-20}$, **para todo $T\ge U$ a la vez**,
$$
         \sup_{\mathcal K_{S_T}}|A_T-\mathcal L^{(T)}|
                         \le S_T^{-4},
           \qquad\text{con acceso en todo el dominio}.
 \tag{PaisajeFuerte}
$$
Recordamos $\mathcal K_M=\{|x|,|s|,|y|,|t|\le M,\ t-s\ge1/M\}$. La cota se pide para $U$ grande. Vale casi seguramente a partir de cierto tamaño finito aleatorio. El acoplamiento depende de la pendiente. El umbral determinista, $\xi$ y $C$ se eligen uniformemente en compactos interiores. Se puede realizar de forma que la pareja de ambientes en el semieje positivo sea independiente de la pareja en el negativo.

Al intentar pegar acoplamientos a tamaños diádicos se tropieza con la dependencia de los campos en dominios anidados. Usaremos la independencia en los intervalos temporales exteriores de cada tamaño. Falta entonces comparar los precios a través de un intervalo alrededor del origen en el que no se controla directamente el acoplamiento.

## 2. La ley conjunta

Tomemos los intervalos
$$
              [2^j,2^{j+1}],\quad[-2^{j+1},-2^j]\quad(j\ge0),
                       \qquad [-1,0],\quad[0,1].
$$
En cada intervalo $[a,a+B]$ de largo suficientemente grande $B$, aplicamos (PaisajeConTasa) a tamaño $B$ y conservamos los relojes y toda la restricción del paisaje a la franja temporal. Usamos traslación de tiempo por $a$, traslación de filas por $\lfloor ca\rfloor$ y en el paisaje también el cambio de escala a unidades físicas de tiempo, con factor espacial $B^{2/3}$ y vertical $B^{1/3}$. En particular el paisaje se toma en el sistema móvil con la posición espacial cero en toda la recta característica. Para las franjas de largo acotado basta el producto independiente.

Se toman todas las parejas de franjas independientes. Las restricciones del paisaje en cada franja se consideran en la topología de convergencia uniforme en compactos de los argumentos con tiempos distintos. Son independientes en la ley del paisaje, por incrementos independientes y composición, verificándolo primero en particiones finitas y luego por continuidad. Por lo tanto se puede completar a un paisaje de ley correcta por desintegración dada esta familia numerable. Incluso se pueden completar primero por separado los semiejes y después todo el paisaje. Los relojes se unen ignorando las fronteras deterministas que casi seguramente no tienen marcas. La construcción ya no dependerá de $T$.

Para el resto de la prueba fijamos $T$ diádico y usamos la red $\mathcal G=\Delta_T\mathbb Z$ y precios $P^T$ de [cortes](../transiciones/cortes.md). Para la referencia en las mismas unidades escribimos $P^\infty=\mathcal L^{(T)}$. Esta marginal tiene la ley del paisaje. Ponemos
$$
 \begin{gathered}
 M=2^{\lfloor \zeta(\log T)^{1/40}\rfloor},\qquad
 n=M^{200000},\qquad d=M^{-20},\qquad q=(\log(2+n))^{1/3}.
 \end{gathered}
 \tag{PasoComun}
$$
Fijamos $\zeta>0$ suficientemente pequeño para (ModuloCuatro) con $L=M$ y para que el tamaño de control $L_B$ de (PaisajeConTasa) sea al menos $M^{400}$ cuando $Td\le B\le4TM$. Esto es posible pues $\log(Td)/\log T\to1$. En particular $M=T^{o(1)}$ y $Td$ es diádico y grande.

## 3. Tramos exteriores

Trabajamos en los tiempos de $d\mathbb Z$ en $[-2M,2M]$. Llamamos exteriores a los tramos que permanecen en $[d,2M]$ o en $[-2M,-d]$. Para cualquier tramo exterior de un paso, su intervalo físico está contenido en una franja de §2 de largo $B\in[Td,4MT]$ porque las fronteras en esa zona son múltiplos de $Td$. Usando (PaisajeConTasa), para todos los pasos exteriores y $|x|,|y|\le M^{40}+1$ en $\mathcal G$ a la vez, salvo probabilidad $C M^{-200}$ se tiene acceso y
$$
                      |P^T-P^\infty|\le M^{-500}.
$$
En efecto, para la consulta en $s$ con $x=i\Delta_T$ la posición en coordenadas de la franja es $(T/B)^{2/3}x$ y el tiempo es $(Ts-a)/B$. La fila de la franja trasladada al sistema original es
$$
       \lfloor ca\rfloor+\lfloor c(Ts-a)+i\rfloor,
$$
que difiere en a lo sumo uno de $\lfloor cTs\rfloor+i$. Usamos la posibilidad de ese redondeo en (PaisajeConTasa) con la corrección de precio correspondiente. El radio de las posiciones es $O(M^{40+40/3})$, el recíproco de la duración a lo sumo $4M^{21}$ y el error en precio $\le C(B/T)^{1/3}L_B^{-5}$. Se puede tomar unión incluso sobre los $O(M^{21})$ pasos.

En los dos campos, para parejas de tiempos de malla de duración $w\in[d,4M]$ y posiciones de módulo $\le M^5+1$, todos los cortes de malla interiores de un óptimo tienen posición de módulo $\le M^{40}$, con acceso. En efecto el piso en la pareja completa cuesta en valor absoluto a lo sumo
$$
      C w^{1/3}\big((M^5+1)w^{-2/3}+q\big)^2\le C' M^{30}
$$
por (PisoCaja). Para una posición $z$ fuera de la caja de radio $M^{40}$ en un corte se usa (TechoRecta) en cada tramo de duración $v$ del corte a los extremos, como en [campo §3](campo.md). La cota superior en cada uno es
$$
      C v^{1/3}q^2+C_0 q v^{-1/3}
                    \big(M^5+1-k(|z|-M^5-1)\big).
$$
Puesto que $v\le4M$, la pérdida supera el costo del piso. La unión de los fallos en estas pruebas tiene probabilidad $\le C M^{-200}$ tomando los parámetros suficientemente grandes en las cotas, pues el número de tiempos es polinómico en $M$. Todos los parámetros para las duraciones físicas $\ge Td$ son admisibles.

En la referencia, cambiar en hasta $2\Delta_T$ las posiciones extremas en radio $M^{40}+2$ en cualquier tramo de malla cuesta $\le M^{-500}$ simultáneamente salvo probabilidad $\le C M^{-200}$. En efecto como en (RedondearCorte) de [cortes](../transiciones/cortes.md) se toma $h=3\Delta_T w^{-2/3}$, $D=C((M^{40}+2)w^{-2/3}+(\log T)^{1/3})$ y $u=C\sqrt{\log T}$ en (ModuloCaja). El costo es $\le T^{-1/3+o(1)}$ y la unión se paga aumentando $C$.

Componemos ahora en todos los pasos de cualquier tramo exterior. Se redondean los cortes óptimos de la referencia a la red y se usan sin cambio los óptimos de OSBD en la otra dirección. Por las cotas de cada paso y su número $O(M^{21})$ se obtiene con acceso
$$
       |P^T_{s,t}(x;y)-P^\infty_{s,t}(x;y)|\le M^{-400}
       \quad\big(|x|,|y|\le M^5+1,\quad x,y\in\mathcal G\big)
 \tag{FueraCentro}
$$
simultáneamente en los tramos exteriores de malla. Este resultado es para los precios sin restricciones de los tramos completos.


## 4. El paso por tiempo cero

Sean $s,t$ tiempos de malla con $t-s\ge(2M)^{-1}$ y $|x|,|y|\le 2M$ posiciones de $\mathcal G$. Si el tramo no es exterior, lo dividimos en su parte central $[s,t]\cap[-d,d]$ de duración $h=d$ o $2d$ y hasta dos tramos exteriores, omitiendo los de duración cero. Por [campo §3](campo.md) los cortes interiores de estas divisiones en ambas leyes se pueden restringir al radio $M^5$, con acceso y costo de fallo $\le C M^{-200}$. Esa parte de la prueba es marginal y utiliza sólo (PisoCaja) y (TechoRecta). Conservamos el continuo para los cortes de la referencia.

Por lo menos uno de los dos tramos exteriores tiene duración $w\ge1/(5M)$. En tal tramo, para las posiciones en radio $M^5$, en cualquiera de las dos leyes, a distancia $\le q d^{2/3}$ la oscilación es $\le C q^2 d^{1/3}$. La prueba de [cuatro variables §2](cuatro.md) usa ahora $D=C_0(M^5w^{-2/3}+q)$ y $u=C_0\sqrt{\log(2+n)}$ a distancia $q(d/w)^{2/3}$ en unidades de la duración. Para la deriva basta
$$
                       M^5 d^{1/3}/w \le 5 M^{-2/3}.
$$
Por encadenamiento, la variación de la sección adyacente al centro por cambiar una punta de $z$ a $z'$ en la caja cuesta a lo sumo
$$
                     C_1 q^2 d^{1/3}+C_1 q d^{-1/3}|z-z'|.
$$
En el tramo central se aplica el argumento de (CruceCorto) de [geometría](geometria.md) en radio $M^5$ con parámetro suficientemente grande. Su precio $Q$ cumple
$$
      Q(z;z')\le C_2 q^2d^{1/3}-2C_1 q d^{-1/3}|z-z'|,
                    \qquad Q(z;z)\ge-C_2 q^2 d^{1/3}.
$$
En efecto se cubren las puntas de una de las variables por $O(1+M^5d^{-2/3})$ intervalos de radio dos en las unidades de $h$ y se aplican los techos y pisos con parámetro $C_3 q$. Se usó $h\le2d$. Las dos pruebas tienen costo de fallo acumulado $\le C M^{-200}$, con las constantes elegidas para todas las parejas de tiempos y las ventanas.

En la composición recortada se reemplaza ahora el tramo central por la condición $z=z'$ con precio cero. La pérdida en módulo es a lo sumo $C q^2d^{1/3}$. Para un sentido se usa el piso diagonal. Para el otro se mantiene la punta adyacente al tramo exterior más corto, que puede ser un extremo fijo si falta ese tramo. Se mueve allí la punta del tramo largo. El costo en esa sección es absorbido por la penalidad de la pieza central salvo el error anunciado. Al mover la punta se usa el precio completo del tramo exterior, pues el único recorte necesario en esta cuenta fue el de las puntas del tramo central.

Quedan los mismos problemas de maximización para ambas leyes salvo la red de las posiciones y los precios de los tramos exteriores. Se redondea hacia adentro cualquier posición libre de la referencia por §3. En virtud de (FueraCentro), el error total entre los precios originales en los dos campos es
$$
                 C q^2d^{1/3}+2M^{-400}+2M^{-500}\le M^{-6}
$$
para $M$ grande. Esto incluye los tramos enteramente exteriores por §3.

## 5. Todas las escalas reales

Se pasa de la malla a los argumentos de $\mathcal K_M$ usando (ModuloCuatro) como en [campo §4](campo.md). El costo total en precio es $\le3M^{-6}\le M^{-5}$ y el de fallo $\le C M^{-200}$ usando $p=2$ en (ModuloCuatro). Hay acceso simultáneo y se admiten también redondeos en un número acotado de filas con las correcciones de altura correspondientes. Para esta prueba se usaron las leyes de cada campo, sin condición de acierto en las franjas.

Para $T'\in[T,2T]$ con $T$ diádico se leen ambos precios en la escala $T$ con posiciones multiplicadas por $(T'/T)^{2/3}$ y tiempos por $T'/T$, multiplicando el precio por $(T/T')^{1/3}$. El índice de fila física se conserva exactamente para el redondeo del enunciado de (PaisajeConTasa). Se escoge $0<\xi<\zeta\log(2)/4$, de modo que $S_{T'}^2\le M$ para $T$ grande. El control diádico cubre entonces todo el intervalo de tamaños con los márgenes pedidos. Sumando los costos a partir de $T\ge U/2$ se obtiene $\le C S_U^{-20}$, pues para cualquier $b>0$ la suma de $\exp(-b k^{1/40})$ a partir del entero $l$ es $\le C_b\exp(-b l^{1/40}/2)$ por comparación con la integral. Esto demuestra (PaisajeFuerte) sobre los eventos medibles de la construcción.
