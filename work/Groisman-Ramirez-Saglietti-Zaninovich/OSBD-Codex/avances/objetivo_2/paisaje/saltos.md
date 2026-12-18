# Separación de los cambios de pendiente visibles en una ventana

Suponemos (CU) en $I$ y tomamos los equilibrios ordinarios simultáneos con pendientes en un compacto interior $K$. Usamos [bloque](../bloque.md), [estabilidad](../estabilidad.md), [anticoncentración](../anticoncentracion.md) y (Paisaje) de [OSBD](osbd.md). Las afirmaciones son locales uniformes en las pendientes. Para intercalar pendientes se toma la envolvente convexa de $K$ ampliada dentro de $I$ con margen fijo. $x$ es un sitio fijo a tiempo cero. Un cambio visible en $(x,x+n]$ es un salto de la lista de $n$ gradientes al variar la pendiente. Se demostrará que la probabilidad de ver dos de esos saltos y aun la esperanza del número de saltos adicionales son de orden estrictamente menor que $\delta\sqrt n$ cuando ese producto es pequeño.

## 1. Convención en los saltos y primer momento

Se acoplan según [A, §3.2](../../../notas/A/OSBD_integrabilidad_bulk.md) los equilibrios de un denso numerable de pendientes en $I$ por los relojes bilaterales. A tiempos prefijados y en cada fila sus gradientes son enteros no decrecientes en la pendiente. En una ventana compacta de pendientes se acotan por los valores en dos pendientes exteriores fijas, casi seguramente finitos. Admiten versiones laterales en todos los puntos. En cada pendiente determinista los límites laterales coinciden casi seguramente con el equilibrio de esa pendiente. Basta agregarla a la lista numerable y usar que la diferencia de medias entre dos pendientes es su distancia. La conclusión vale simultáneamente para conjuntos numerables de sitios, tiempos y pendientes prefijados. Al restringir a una cantidad finita de filas hay sólo un número finito de cambios en cada compacto. Contamos una vez cada valor de pendiente con cambio, aunque en ese valor cambien varias filas o haya saltos de varias unidades.

Para $\rho_0<\rho_1$, $\delta=\rho_1-\rho_0$ y $z=\delta\sqrt n$, sea $N_n(x)$ el número de cambios en $(\rho_0,\rho_1)$ del bloque $(x,x+n]$. Se puede calcular por las particiones diádicas sucesivas de $[\rho_0,\rho_1]$, contando los subintervalos con incremento positivo del total del bloque. Como los gradientes son no decrecientes, las cuentas crecen a $N_n(x)$. Todas las observaciones se pueden hacer en pendientes deterministas. Por (Corto) y convergencia monótona,
$$
                      \mathbb E N_n(x)\le C_K z .
 \tag{Numero}
$$
Vamos a probar
$$
 \boxed{\displaystyle
    \lim_{s\downarrow0}\ \sup_{0<z\le s}
      z^{-1}\mathbb E[(N_n(x)-1)^+]=0.}
 \tag{Separados}
$$
El supremo incluye $n\ge1$ entero y todas las pendientes admisibles. No hay límite previo en el tamaño del bloque.

## 2. Una masa positiva no desaparece en la escala del bloque

En la notación de [bloque](../bloque.md), con $Z_n=Z_n(0)$ para las pendientes extremas, se cumple
$$
 \lim_{\theta\downarrow0}\ \limsup_{s\downarrow0}\ \sup_{0<z\le s}
       z^{-1}\mathbb P(0<Z_n\le\theta\sqrt n)=0 .
 \tag{Pequena}
$$

**Un hecho condicional de losa.** Sea $t\to\infty$, $R=t^{2/3}$, $B=t^{1/3}$. Consideremos dos entradas deterministas $f,g$ con precios centrados arbitrarios en un mismo conjunto no vacío de sitios de una ventana de radio fijo en unidades de $R$. Los dos destinos $a<b$ están en una ventana de radio fijo en la misma característica y $(b-a)/R$ queda separado de cero. Usamos las cuatro trayectorias inferiores elegidas y los valores $F(a),F(b),G(a),G(b)$ con esas entradas en una losa fresca de duración $t$, exigiendo acceso. Llamamos exteriores a los caminos de $g$ hacia $a$ y de $f$ hacia $b$, interiores a los de $g$ hacia $b$ y de $f$ hacia $a$. Entonces tiene probabilidad que tiende uniformemente a cero, primero al crecer $t$ y luego al bajar $\lambda$ a cero, el suceso conjunto siguiente.

* Los exteriores son disjuntos en posiciones en toda la losa, con el de $g$ a la izquierda. Los dos caminos de cada entrada comparten el prefijo hasta el corte medio.
* Se tiene $0<F(b)-G(b)-F(a)+G(a)\le\lambda B$.

Damos una prueba por subsecuencias que permite precios sin hipótesis de regularidad. En las unidades de (Paisaje), restamos en cada entrada su máximo. En una ventana espacial compacta fija, tomamos los hipógrafos verticales en los sitios, compactificando el eje $[-\infty,0]$ y agregando la base de altura $-\infty$ en toda la ventana. Extraemos límites de Hausdorff. Son hipógrafos de funciones semicontinuas superiores con máximo cero. Las posiciones de los destinos también convergen tras extraer. Las constantes $\sigma,\tau$ están acotadas por arriba y separadas de cero. Tomamos una pendiente límite y trasladamos en filas para usar el mismo origen de coordenadas, con redondeos tendientes a cero.

Por (Paisaje) y acceso simultáneo se obtiene convergencia conjunta de los cuatro valores a los máximos del paisaje desde esas entradas. En efecto una función continua y acotada en la base se suma a la altura en el hipógrafo y se maximiza. Los niveles muy negativos no pueden ganar. Se puede tomar un límite conjunto con los caminos por [consecuencias §4](consecuencias.md), usando como minorante al competidor de precio cero y $f,g\le0$ después de normalizar. Todo límite de camino es una geodésica óptima con entrada, por la igualdad en las particiones y la semicontinuidad superior de la entrada límite. Más explícitamente, se extrae también el precio del origen elegido, ajustado por los premios en el compacto y el competidor de precio cero. Su límite es a lo sumo el precio límite en la posición límite. Al sumar con el premio del camino se alcanza el máximo, por lo que no puede quedar ninguna pérdida.

Cada una de estas geodésicas desde la entrada al destino es única casi seguramente. Para el origen se aplica [anticoncentración §7.3](../anticoncentracion.md) al compacto con la entrada como precio. Para cada corte racional intermedio se usa el mismo argumento en la primera losa, sumando como precio en el extremo intermedio el premio del paisaje hasta el destino, independiente de esa losa. Se toma una sucesión de compactos crecientes para ese extremo. Así todo maximizador pasa por la misma posición en cada corte racional, lo que fija toda la curva. La prueba no exige unicidad simultánea para todos los pares aleatorios de extremos.

Si el suceso tuviese probabilidad no despreciable para $\lambda\to0$, extraemos también su indicador. Cuando el indicador límite vale uno, los interiores se encuentran en $[1/2,1)$ en unidades de tiempo de la losa. En efecto en el corte medio están ordenados al revés de los destinos, admitiendo igualdad en el límite. El intercambio en ese encuentro da dos caminos óptimos para las consultas exteriores por la igualdad de las sumas de premios en el límite. Por unicidad, los exteriores se encuentran. Por [Dauvergne, lemas 3.3(2) y 5.1](https://arxiv.org/pdf/2302.07802) coinciden en un intervalo de longitud positiva. Se aplica ahora exactamente el argumento de [horizonte §3](horizonte.md) con (SinParCercano) en una lista numerable de intervalos racionales interiores. Los premios de tramo del segundo camino se acotan inferiormente en probabilidad en unidades de $B$ por [estabilidad §2](../estabilidad.md), uniforme para las entradas normalizadas, y el primero es el óptimo elegido desde $g$. En el evento discreto los exteriores son disjuntos. Por tanto la probabilidad de coincidencia en tal intervalo con indicador límite uno es nula. Esto contradice el supuesto y prueba el hecho condicional, sin exigir que las dos entradas estén ordenadas.

**Aplicación.** Repetimos [bloque §3](../bloque.md) con $D_0,L,R=Ln,t=R^{3/2},B=\sqrt R$ y la misma ventana $W$ de radio $C_K D_0 R$. Basta tratar $z\le 1/\sqrt L$. Promediamos en $x=0,\ldots,R-1$. El costo de (Fuera) es a lo sumo $C_{K,q}D_0^{-q}\sqrt{D_0 L}\,z$ por (Corto). En el resto, por orden, los cuatro orígenes están en $W$. En efecto, hacia un mismo destino la trayectoria elegida de la pendiente mayor está débilmente a la izquierda de la de la menor. En cada marca de $i$ el predecesor es $i-1$ cuando $\eta_i\ge0$ y es $i$ en el resto. La comparación de las reglas en caso de encuentro y el orden de los gradientes prueban la afirmación. Para cada entrada también vale el orden en el destino. Por tanto bastan los dos orígenes exteriores para la localización.

Los cuatro elegidos siguen elegidos tras restringir las entradas a $W$. En $-t$ hace falta que $\operatorname{osc}_W D>0$, por (Rastro), a costo $\le C_K\sqrt{D_0L}\,z$. El número de $x$ en que alguna entrada restringida tiene dos posiciones distintas en el corte medio cuesta al promediar e integrar a lo sumo $C_K(D_0/L)\sqrt{D_0L}\,z$ por (RamasD) y la misma cuenta de cambios de grupo, aplicada a ambas entradas. En lo que resta, los exteriores están estrictamente ordenados en todo el tramo por (Rastro) y ambos prefijos por entrada son comunes. En la escala del hecho condicional, con $f$ para la pendiente menor y $g$ para la mayor, el umbral es $\lambda=\theta/\sqrt L$. Los precios de ambas entradas usan el mismo centrado por $\rho_0$. Por tanto el costo es a lo sumo $\epsilon C_K\sqrt{D_0 L}\,z$ escogiendo $\theta$ chico y $n$ suficientemente grande. Para los tamaños restantes se puede reducir $\theta$ de nuevo, porque $Z_n$ es entero. Elegir primero $D_0$ grande con $L=\lceil D_0^6\rceil$, después $\epsilon$ chico y al final $\theta$, prueba (Pequena).

## 3. Inversiones de colores en el perfil de entrada

Fijemos cualquier partición finita $\rho_0=r_0<r_1<\cdots<r_m=\rho_1$. Escribimos $\alpha_i=r_i-r_{i-1}$ y $u_i=(v(r_i)-v(r_{i-1}))/\alpha_i$. Una unidad de la discrepancia entre $r_{i-1}$ y $r_i$ se llama de color $i$. Sea $a^i_x$ la cantidad en el sitio $x$, $A^i_x$ la cantidad transferida cuando suena $x$, y $D^i_x=h^{r_{i-1}}_x-h^{r_i}_x$. Dentro de cada color seguimos las etiquetas enteras de [A, §4](../../../notas/A/OSBD_integrabilidad_bulk.md) en $(D^i_{x-1},D^i_x]$, fijando las anclas enteras y propagándolas. En un mismo sitio los colores mayores están delante. Como $A^i_x>0$ implica $A^k_x=a^k_x$ para $k>i$, cada par de unidades de colores distintos cambia de orden a lo sumo una vez, al llegar la unidad de color mayor al sitio ocupado por la de menor color.

Para $i<k$, la tasa de adelantamientos por sitio es
$$
 \mathbb E[A^k_0 a^i_1]=\alpha_i\alpha_k(u_k-u_i)
                                  \le \Gamma_K\delta\alpha_i\alpha_k .
 \tag{TasaColor}
$$
La primera igualdad es (Ad) de [A] también si $i,k$ no son consecutivos. En efecto, para un intervalo de pendientes estrictamente a la izquierda de $[r_{k-1},r_k]$ se escribe su discrepancia como diferencia de las dos discrepancias de intervalos que terminan en $r_{k-1}$. Se resta (Ad) para las dos ternas, omitiendo la segunda si es de longitud cero. Las longitudes por las velocidades son incrementos de $v$ y se restan exactamente. La triple estacionariedad y las densidades y velocidades deterministas requeridas en (Ad) valen por [A, §3] y los primeros momentos de (Transporte). En particular para la corriente de una altura el error respecto de $t v$ tiene norma dos $O_K(\sqrt t)$ por (Transporte) y (EspP). La desigualdad es (CU).

Sea $W$ un intervalo determinista de sitios. Contamos pares formados por una unidad inicial de color $k$ en $W$ y una de color $i<k$ estrictamente a su derecha en $W$. Los llamamos inversiones. Sea $I_W$ el número total. Si $C_W(t)$ cuenta los adelantamientos durante una duración $t$ de pares cuya unidad de color mayor **partió** en $W$, sin restricción para la otra, entonces
$$
                 \mathbb E C_W(t)\le C_K |W|\,t\delta^3 .
 \tag{Pago}
$$
En efecto se envía la masa uno de cada adelantamiento desde el sitio inicial de la unidad de color mayor hasta el de adelanto. Por invariancia espacial y Tonelli la media enviada por sitio es la recibida, aunque el destino del adelanto pueda estar lejos de $W$. La recibida es $t$ por la suma de (TasaColor), por compensación y estacionariedad temporal. Se puede etiquetar por orden dentro de cada color sin depender de las anclas. Esta cuenta se hace sobre los colores finos fijados, sin reagrupar sus etiquetas al propagarlas.

**Eliminar todos los orígenes en $W$.** Supongamos que, después de la evolución hasta $t$, ningún óptimo hacia ningún destino para ninguna de las entradas $h^{r_l}$ tiene su origen en $W$. Entonces $C_W(t)\ge I_W$. De hecho sea $B_*$ la etiqueta de color $k$ que empieza en $x$ y $A_*$ la de color $i$ en $y>x$, ambas en $W$. Si el par no se adelantó, a tiempo $t$ hay una fila $j$ entre sus posiciones tal que
$$
                   D^k_j(t)\ge B_*,\qquad D^i_j(t)<A_* .
$$
Se puede tomar la posición de $B_*$. Sea $p$ el origen del elegido hacia $j$ para $r_{k-1}$ y $q$ el análogo para $r_i$. La evaluación cruzada da
$$
      B_*\le D^k_j(t)\le D^k_p(0),\qquad
               D^i_q(0)\le D^i_j(t)<A_* .
$$
Luego $p\ge x$, $q<y$, y $p\le q$ porque $r_i\le r_{k-1}$ y los elegidos se ordenan en la pendiente. Esto da un origen en $[x,y)\subset W$. El argumento cubre de manera individual todos los pares finos, también entre colores no consecutivos.

### 3.1. Probabilidad condicional de eliminación

Sea $R$ un entero grande con $t=R^{3/2}$, $B=\sqrt R$, $\delta B\le1$ y $W$ una ventana de radio $D R$ en torno a una fila $w$, $D\ge1$ fijo. En $W'$ de radio $(D+3)R$ y mismo centro, pedimos que cada uno de los dos perfiles extremos centrados por **su propia pendiente** tenga oscilación $\le H B$, $H$ fijo grande. Denotamos por $G_W$ ese evento inicial. En él todas las entradas centradas por $\rho_0$ tienen oscilación a lo sumo $C_{D,H} B$ en $W'$. En efecto los incrementos están entre los de los extremos y la corrección determinista es a lo sumo $2(D+3)\delta R$.

Condicionalmente en el pasado en $G_W$ se logra eliminar todos los orígenes indicados con probabilidad $\ge p_{K,D,H}>0$ para $R$ suficientemente grande. Para ello tomamos dos orígenes exteriores $w_\pm=w\pm\lfloor(D+2)R\rfloor$ y el destino $j_0=w+\lfloor v'(\rho_0)t\rfloor$. Pedimos que **cada uno** de los dos premios hacia $j_0$ con el centrado de $\rho_0$ supere al máximo desde $W$ en más de $(C_{D,H}+1)B$, con acceso simultáneo. Basta para todos los destinos. Si desde un origen interior se ganara hacia $j<j_0$, se intercambia con el camino desde $w_-$ hacia $j_0$ en un encuentro forzoso por el cruce. Resultaría una ventaja estricta para el origen exterior hacia $j$. Para $j>j_0$ se usa $w_+$. La comparación se hace en cada perfil por separado y no requiere una unión de probabilidades en su número.

El pedido sobre el paisaje fresco tiene probabilidad uniformemente positiva. Si no, extraemos con pendiente convergente y usamos (Paisaje) a duración $t$ y acceso simultáneo en compactos. La sección de origen variable converge, en las unidades correspondientes, a Airy$_2$ menos la parábola por [consecuencias §§1 y 3](consecuencias.md). En el límite los dos orígenes exteriores son puntos a distancia estrictamente positiva del intervalo central. Con probabilidad positiva sus dos valores superan al supremo del intervalo por cualquier constante prescrita. Para verificarlo, usamos [Corwin y Hammond, teorema 3.1](https://arxiv.org/pdf/1108.2291). La primera curva parabólicamente corregida, salvo un factor fijo, tiene condicionalmente en sus extremos, el exterior y las demás curvas, ley de puente browniano condicionado a permanecer encima de la segunda curva. Tomamos extremos estrictamente exteriores a los dos puntos. Casi seguramente la segunda curva es continua y separada en esos extremos de los valores prefijados. Existe una función continua que los une, estrictamente por encima de la segunda, con dos picos que satisfacen la condición con margen. Un entorno uniforme conserva la condición y tiene probabilidad positiva para el puente por soporte pleno, luego también para su ley condicionada. Portmanteau con holgura da la contradicción. El pedido de eliminación usa sólo el campo en la losa posterior al dato inicial.

Integrando sobre $G_W$ y usando (Pago) resulta
$$
                  \mathbb E[\mathbf1_{G_W} I_W]\le C_{K,D,H} |W| t\delta^3.
 \tag{Inversion}
$$
No se pretende un minorante uniforme de la probabilidad de eliminación para entradas arbitrarias sin el control de oscilación.

### 3.2. Pagar los datos que no tienen la oscilación pedida

Sea $N_W$ el número de subintervalos de la partición con discrepancia positiva entre los extremos espaciales de $W$. Para cada $q>0$,
$$
                 \mathbb E[N_W\mathbf1_{G_W^c}]
                   \le C_{K,D,q} H^{-q}\delta\sqrt R .
 \tag{MalDato}
$$
En efecto fijamos el color $i$. Si falla $G_W$, una de las dos pruebas de oscilación en el intervalo de longitud $O_D(R)$ falla en una de las escalas de [celdas §3](../celdas.md). Se amplía a la longitud mínima $d_0$ de esa nota si hace falta. La prueba sólo usa relojes hasta una antigüedad de $C_D 2^j H R^{3/2}$ y tiene probabilidad $\le C_{K,D,m} H^{-m}2^{-jm}$ para todo $m$ grande, cuando $H$ es suficientemente grande según $D$. Aunque la pendiente del perfil cuyo control falló no tenga por qué ser una de las pendientes del color $i$, la prueba es de relojes recientes, por lo que (Raro) de [bloque §1](../bloque.md) para el color $i$ se aplica sin cambios. Se usa la cota de $A$ ya probada y $\alpha_i\sqrt R\le1$, de donde el costo sumado en $j$ es $\le C_{K,D,q}H^{-q}\alpha_i\sqrt R$ tomando $m$ grande. Se suma en los colores.

**Tamaños finitos en (Inversion).** La constante de (Inversion) puede cubrir también los tamaños inferiores al umbral que depende de $K,D,H$. Para ello se usa otro destino de prueba, por ejemplo $j_0=w_++1$. Durante la primera mitad de la losa se imponen $M$ marcas en cada uno de $w_-,w_+$ y ninguna otra en $[w_-,j_0]$. Durante la segunda mitad se impone exactamente la palabra creciente de $w_-+1$ hasta $j_0$, sin otras marcas en esas filas, y sin anillos adicionales en $w_-$. Ambas trayectorias exteriores pueden cobrar su primera pila y seguir por esa palabra desde el sitio que les corresponde. Ningún origen de $W$ puede cobrar en $w_-$ ni alcanzar $w_+$ durante la primera mitad. Eligiendo $M$ suficientemente grande se fuerza la ventaja con los centrados para las pendientes del compacto. Las probabilidades son positivas, con un mínimo positivo en una lista finita de tamaños. Se puede tomar $D$ entero y los centros $w$ enteros en todos los usos. Esto deja libre la elección de $H$ incluso si después se consideran bloques de una fila.

## 4. Contar cambios consecutivos

Fijamos la partición finita de §3, un bloque final $(x,x+n]$ a tiempo cero y un color activo cuando la masa de ese color en el bloque es positiva. Sea $N$ el número de colores activos. Fijada una tolerancia arbitrariamente pequeña $\epsilon>0$, por (Pequena) podemos eliminar los colores con masa en $(0,\theta\sqrt n]$ con costo en esperanza $\le\epsilon z$ tomando $\theta$ suficientemente chico y luego $z$ suficientemente chico. En efecto a cada color le corresponde $\alpha_i\sqrt n\le z$ y se suman las cotas.

Repetimos el promedio de (Corto) en $x=0,\ldots,R-1$, con $D_0$ entero grande, $L=\lceil D_0^6\rceil$, $R=Ln$, $t=R^{3/2}$, $B=\sqrt R$, $\delta\sqrt R\le1$. En cada $x$ eliminamos además los colores activos en que falló la localización de sus dos orígenes exteriores a tiempo $-t$, cada uno en su propia característica con radio $D_0R$. El costo en esperanza es a lo sumo
$$
                     C_{K,q}D_0^{-q}\sqrt{D_0L}\,z
$$
por (Fuera) con (Corto), sumando en los colores. Para todos los tamaños, $D_0 R/t\le D_0^{-2}$ permite el uso del lema al fijar $D_0$ grande. Así todos los orígenes exteriores requeridos entran en una ventana común $W$ a tiempo $-t$, de centro entero próximo a $-v'(\rho_0)t$ y radio $D R$ con $D$ entero $\asymp_K D_0$. El error de velocidad es $\le\Gamma_K\delta t\le\Gamma_K R$.

Cada color conservado da, por (Rastro), un color activo entre los extremos de $W$ en $-t$. En particular tenemos la cota por $N_W$ del §3.2, con $\mathbb E N_W\le C_K\sqrt{D L}\,z$ por (Corto). El costo en esperanza de descartar todos los conservados si falla $G_W$ en el corte $-t$ es $\le C_{K,D,q}H^{-q}\sqrt L\,z$ por (MalDato).

Supongamos que quedan $b\ge2$ colores $i_1<\cdots<i_b$. Hacemos $b-1$ consultas con los cortes en la lista de pendientes $s_l=r_{i_l}$, $1\le l<b$. Se completan con $s_0=r_{i_1-1}$, $s_b=r_{i_b}$. En cada consulta $l$ tomamos los dos óptimos de la entrada $s_l$ hacia $x,x+n$.

* Ambos orígenes están en $W$ por orden, usando el origen de $r_{i_1-1}$ hacia $x+n$ y el de $r_{i_b}$ hacia $x$. Las entradas restringidas a $W$ de las $b-1$ consultas son distintas módulo constantes, pues entre consultas sucesivas hay un color conservado con incremento positivo sobre $W$. Todas las entradas $r_i$ de la partición dan a lo sumo $1+N_W$ listas distintas de este tipo en el corte inicial.
* Si en una consulta los elegidos tienen distinta posición en el corte medio, se cuenta esa consulta usando las listas restringidas. Para cada entrada restringida, dados los datos de $-t$, el promedio de la cantidad de $x$ que pueden dar este caso es $\le C_K D/L$ por (RamasD) y la cuenta de cambios de grupo de [bloque §3](../bloque.md). Las constantes son válidas tomando $D_0$ grande independientemente de $n$. En la prueba de (RamasD) sólo se requiere $C D/\sqrt R$ suficientemente chico para el cambio de pendiente y una duración grande a radio fijo. Se suma sobre las listas determinadas por el pasado, usando $1+N_W\le 2N_W$ cuando hay consultas. Tras integrar, el costo de estos cortes al promediar es $\le C_K(D/L)\sqrt{D L}\,z$. No se fija la lista de colores conservados antes de este mayorante.

En las demás consultas los dos orígenes son el mismo $j$ por la consistencia de los prefijos. Sean $a,b'$ las discrepancias agregadas de los intervalos $[s_{l-1},s_l]$ y $[s_l,s_{l+1}]$, respectivamente. Sus masas sobre el bloque final son ambas mayores que $\theta\sqrt n$. Los orígenes hacia $x+n$ de $s_{l-1}$ y hacia $x$ de $s_{l+1}$ también están en $W$ por la misma comparación de los dos extremos, que se eligieron para conservar los colores respectivos. Por (Rastro) para el primer intervalo, entre $j$ y el origen de su pendiente menor hacia $x+n$ en $-t$ hay masa de $a$ mayor que $\theta\sqrt n$, estrictamente a la derecha de $j$. Para el segundo intervalo la masa de $b'$ a la izquierda de $j$, incluyendo $j$, es mayor que $\theta\sqrt n$. Por tanto hay más de $\theta^2 n$ inversiones en $W$ entre esos grupos de colores finos.

Los pares así contados en consultas distintas son distintos. En efecto, el par de grupos vecinos de la partición $s_0,\ldots,s_b$ determina el corte, incluso en los dos extremos de la lista. Esta afirmación se usa por cada $x$ por separado. Así la cuenta de las consultas restantes para ese $x$ se mayora por $\mathbf1_{G_W} I_W/(\theta^2 n)$, donde se usan exclusivamente los datos del corte $-t$. Podemos descartar toda información de la elección de las consultas. Por (Inversion), el costo en esperanza es a lo sumo
$$
            C_{K,D,H}\frac{R t\delta^3}{\theta^2 n}
               \le C_{K,D,H,L,\theta}\, z^3 .
$$
Aunque la losa que se usó en (Inversion) puede ser la misma que la de las consultas, se aplicó el resultado incondicional al costo del corte inicial, sin imponerle el éxito de ninguna consulta futura.

Sumamos las eliminaciones y las consultas, pues $(N-1)^+$ no supera la cantidad de eliminaciones más $(b-1)^+$. Por estacionariedad el promedio de la izquierda es su esperanza en una sola ubicación. Dividiendo por $z$, el costo total se acota por
$$
    \epsilon+C_{K,10}D_0^{-10}\sqrt{D_0L}
       + C_K(D/L)\sqrt{D L}
       + C_{K,D,2}H^{-2}\sqrt L
       + C_{K,D,H,L,\theta} z^2 .
$$
Tomamos $D_0$ grande, $H$ grande según los parámetros anteriores y luego $z$ suficientemente chico. El primer $\epsilon$ era arbitrario. La cota vale uniformemente en la partición. Al refinar las particiones diádicas y pasar por convergencia monótona se obtiene (Separados).

**Alcance.** En particular la esperanza del número de cambios difiere de la probabilidad de ver alguno en $o_K(z)$ cuando $z\downarrow0$. Para esta afirmación hacía falta una estimación relativa. El control de la masa total de cada intervalo de pendientes no excluye por sí solo la fusión de dos saltos cerca de una misma pendiente.
