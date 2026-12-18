# Potencia para la semilla por comparación en tiempos diádicos

Prueba candidata del agente oponer_hueco, 15 de diciembre de 2026. El argumento de los dos conectores en §4 incorpora la sugerencia del investigador principal de levantar ambos niveles interiores para cancelar el costo de los dos puentes laterales. Este documento necesita otra lectura adversarial. El insumo de comparación es exactamente (Masas) de N293 en las cartas de duración uno, con sus uniformidades en precio, fase y listas. También se usan (CU), los controles de las secciones 25 y 27 y las propiedades de la referencia indicadas abajo. No se utiliza la convergencia cualitativa de OSBD al paisaje ni una tasa anterior para la semilla.

## 1. Enunciado

Sean $T$ grande, $r$ un precio determinista de un compacto interior, $\theta\in[0,1)$ una fase determinista y
$$
 c=v'(r),\quad \sigma^3=v''(r)\chi(r)^2/2,\quad
 \tau=2\sigma^2/\chi(r),\qquad B_s=s^{1/3},\quad N_s=s^{2/3}.
$$
En esta nota $B_s,N_s$ son potencias físicas. Las unidades propias del reloj de los capítulos 25 y 27 son uniformemente comparables a ellas bajo (CU). Sea $H$ el premio crudo de OSBD, con $-\infty$ sin acceso. Para $K$ fijo positivo, $m\ge1$ y cualquier lista $|y_\nu|\le K$, $b_\nu\in\mathbb R$, sea
$$
 j_\nu=\lfloor\theta+cT+\tau N_T y_\nu\rfloor,\qquad
 X_T(y_\nu)=\frac{H_{0,T}(0,j_\nu)+rj_\nu-Tv(r)}{\sigma B_T}.
$$
Escribimos $\mathfrak A(y)=\mathcal L(0,0;y,1)$ para la curva superior parabólica de Airy, y $X_T^{\rm fin}$ para la versión con $H^+$. La conclusión propuesta es que existen $\rho,C>0$ tales que
$$
 \left|\mathbb P\{X_T(y_\nu)\le b_\nu\ \forall\nu\}
       -\mathbb P\{\mathfrak A(y_\nu)\le b_\nu\ \forall\nu\}\right|
 \le C T^{-\rho}.
 \tag{Semilla-potencia}
$$
Se propone la misma cota para $X_T^{\rm fin}$. Las constantes son uniformes en el precio del compacto, fase y listas deterministas como arriba. No dependen del número de puntos. Los supremos sobre los parámetros son exteriores. Se consideran los relojes ordinarios en la semilla. La afirmación se refiere a rectángulos inferiores del perfil de una **única** semilla.

En particular a $c=(k-1)/T$ interior, $r=(v')^{-1}(c)$, $G(c)=v(r)-rc$ y $y=0$, se obtiene
$$
 \sup_{b\in\mathbb R}
 \left|\mathbb P\left\{
 \frac{H^+_{0,T}(0,k-1)-T G(c)}{\sigma(r)T^{1/3}}\le b\right\}
                       -F_2(b)\right|\le C T^{-\rho}.
$$
El método evita aproximar una espiga determinista por un perfil browniano dominando en todas las escalas a la vez. Se sustituye el campo por el paisaje desde el pasado hasta tiempos $s$ sucesivos. Al comparar $[s,2s]$, la entrada en unidades de $s$ tiene exactamente la ley de $\mathfrak A$. En una ventana de radio $D$ la propiedad de Gibbs browniana representa esa ley mediante tests inferiores de la entrada a costo $\exp(CD^3)$. El error de excluir el exterior de la ventana y de acotar las contribuciones de los otros orígenes será $O(\exp(-dD^3))$. Se elige al final $D^3=a\log T$ con $a>0$ fijo suficientemente pequeño.

## 2. Controles en escalas con exponente cúbico

En §§2–6 se puede tomar $D_0\le D\le(\log T)^{1/3}$ y duraciones físicas $s\ge\sqrt T$ hasta $T$. «Salvo excepción» significa con probabilidad de fallo a lo sumo $C e^{-dD^3}$ para constantes positivas que pueden variar y depender de los compactos y de los factores fijos de las ventanas. Se aceptan factores polinómicos en $D$ reduciendo $d$. Se contabilizarán por separado los $O(\log T)$ pasos. Los ejes espaciales y temporales se trasladan determinísticamente cuando corresponda. Para un precio $z$ en una ampliación interior y duración $s$ escribimos
$$
 c_z=v'(z),\qquad Z_z(i,j)=H(i,j)+z(j-i)-s v(z).
$$

### 2.1. Techo de todas las trayectorias y máximo afín

Para una ventana terminal determinista de radio $C_1 D N_s$, salvo excepción, simultáneamente para todas las filas de destino $j$ de esa ventana y todo $i$,
$$
 \frac{Z_z(i,j)}{B_s}\le C_2 D^2-k_0D\,\frac{|j-i-c_zs|}{N_s}.
 \tag{Techo cúbico}
$$
Para verlo se usa [25, (Subdividir)](../prueba/25_excesos.md), líneas 39–55, con $n=\lceil D^3\rceil$ losas, $t=s/n$. La unidad de altura en cada sublosa es comparable a $B_s/D$ y la transversal a $N_s/D^2$. La oscilación en filas domina $|j-i-c_zs|$. Multiplicar el umbral $C_0n$ por la primera unidad y pasar a la altura de la losa da $O(D^2)$. El coeficiente de la distancia transversal en la altura de la losa es al menos $k_0D$. Se cubre el intervalo final por $O(1+D)$ celdas propias de duración $s$. Se puede aumentar el descuento a cualquier múltiplo fijo de $D$, a cambio de modificar el intercepto, tomando $n=\lceil(MD)^3\rceil$ con $M$ suficientemente grande.

Para el máximo afín con fila final determinista $j$, salvo excepción,
$$
 \max_i Z_z(i,j)\ge -C_3 D^2 B_s .
 \tag{Libre}
$$
En efecto, en las $n=\lceil D^3\rceil$ sublosas iguales se escoge desde el final hacia atrás un óptimo afín en cada una, con la fila que prescribe la búsqueda anterior. La ley de cada déficit positivo a esa fila es constante por traslación e independiente de los déficits ya observados por independencia temporal. Por [27, (Piso-libre)](../prueba/27_bernstein.md), líneas 15–22, sus momentos exponenciales al parámetro $d_0$ en sus propias unidades están acotados por dos. La probabilidad de que la suma en esas unidades supere $C n$ es $\le2^n e^{-d_0 C n}$. La concatenación prueba (Libre). Con el techo se obtiene para **todos** los orígenes de esos óptimos
$$
                     |j-i-c_zs|\le C_4 D N_s .
$$
Aquí los óptimos proceden de una entrada afín determinista, sin fluctuaciones.

### 2.2. Piso para una pareja fija

Para cada pareja determinista $|j-i-cs|\le K_0 N_s$ con $K_0$ fijo, salvo excepción,
$$
                        Z_r(i,j)\ge-C_5 D^2 B_s.
 \tag{Puente cúbico}
$$
El radio $C_4$ de §2.1 es uniforme en una ampliación de precios. Se fija $A$ grande y se usan $z_\pm=r\pm AD/B_s$. La curvatura da desplazamientos de los centros a los dos lados entre $c_0 AD N_s$ y $C_0 AD N_s$, con $c_0>0$. Elegimos $A$ de modo que el menor desplazamiento en unidades $D N_s$ supere $C_4+K_0+10$. Para $T$ grande ambas pendientes están en la ampliación.

Con $z_-$ tomamos un óptimo afín directo hacia $j$. Su origen $i'$ está estrictamente a la derecha de $i$, a distancia $O(DN_s)$. Con $z_+$ en los relojes reflejados en fila y tiempo, tomamos un óptimo afín hacia $-i$. Su origen $l$ está estrictamente a la izquierda de $-j$ con varias filas de margen y a distancia $O(DN_s)$ de él. El premio de cada trayectoria centrado a su precio está acotado por abajo en (Libre). Cambiar a $r$ cuesta a lo sumo $C D^2 B_s$ por la identidad
$$
 Z_r=Z_z-(z-r)(j'-i''-cs)
            +s\{v(z)-v(r)-(z-r)c\},
$$
para los extremos $i'',j'$ de la trayectoria y la no negatividad de la llave. Al invertir la lista reflejada de cobros y negar las filas se obtiene una trayectoria desde $i$ hasta $j'$ igual a $-l$ o $-l-1$. En efecto la lista no es vacía por el avance de orden $s$, su primera marca reflejada se cobra en $l$ o $l+1$ y la última en $-i$. Se completan permanencias y sólo hay un posible costo de $\lvert r\rvert$ en el centrado.

Los órdenes de las dos trayectorias se invierten. El intercambio de sus continuaciones en un encuentro conserva la suma de premios y centrados. De ahí $Z_r(i,j)\ge -C D^2 B_s-Z_r(i',j')$. La última pareja se paga por el techo solicitado **de antemano** en toda una ventana ampliada de radio fijo por $D N_s$ alrededor de $j$. El argumento usa sólo un número fijo de eventos a filas deterministas y el techo simultáneo. También prueba el acceso. Las reglas de cruce y reflexión son las de [01, líneas 7–22](../prueba/01_modelo.md) y [60, líneas 158–166](../prueba/60_compacidad.md).

### 2.3. Orígenes en equilibrio y comparación de un semieje

En cualquier equilibrio ordinario de precio $z$ de la ampliación, para una fila ancla determinista $j_0$ y en un corte determinista, [27, (Bernstein-máximo)](../prueba/27_bernstein.md), líneas 79–91, da con la misma convención de excepción, para todo $p\in\mathbb Z$,
$$
 |h_{j_0+p}-h_{j_0}+zp|
        \le C_\eta D^2 B_s +\eta D |p|/B_s,
 \qquad \eta>0\text{ fijo}.
 \tag{Rectas}
$$
Esto vale con la escala $s$ aunque la edad del equilibrio sea muy distinta. En el radio $\lceil D N_s\rceil$ se exige umbral constante por $D^2 B_s$. En las coronas de radios $2^bD N_s,2^{b+1}D N_s$ se exige $\eta 2^bD^2 B_s$. La cola del máximo usa el mínimo del cuadrado del umbral dividido por el radio y el umbral, que aquí es al menos $c_\eta 2^bD^3$ porque $B_s\ge D$. Se suman ambas ramas.

Para una fila final fija $j$ en duración $s$, en el corte inicial tomamos $j_0=j-\lfloor c_zs\rfloor$. El tránsito de equilibrio se acota por abajo usando esa pareja y (Puente cúbico) a precio $z$. El (Techo cúbico) y (Rectas) con $\eta<k_0/2$ excluyen entonces todos los orígenes fuera de $C_6 D N_s$ de $j_0$. Los equilibrios se muestrean independientemente de los relojes futuros de su propia orientación. En los dos cortes tienen gradientes ordinarios. No se usa independencia de esos gradientes y el óptimo.

En particular, fijada una entrada $i$ y una salida $j$ cerca de la dirección $c$, si a $z_-=r-AD/B_s$ el origen de equilibrio hacia $j$ está a la derecha de $i$ y a $z_+=r+AD/B_s$ está a la izquierda, se tiene para todos los $k$,
$$
 H(i,k)-H(i,j)\le h^{z}_{k}(s)-h^{z}_{j}(s),
 \quad z=z_-\ \text{si }k\ge j,\quad z=z_+\ \text{si }k<j.
 \tag{Semiejes}
$$
Se pide acceso a la pareja de anclaje. La prueba es el cruce de [60, líneas 126–136](../prueba/60_compacidad.md) y vale también si $k$ no es viable. La posición de los orígenes se fuerza como en §2.2 con $A$ aumentado según $C_6$. Para exigir el orden en todas las salidas de una ventana de radio fijo por $N_s$, se usan los dos extremos de la ventana y la monotonía de los orígenes mínimos a precio fijo. Si dos mínimos estuvieran en orden invertido se podrían cruzar las trayectorias y obtener una opción óptima de origen menor hacia la primera salida.

## 3. Campo sobre una losa y futuro largo

### 3.1. Techo en ambas coordenadas libres

En la carta de duración física $s$ y fase $\theta_0$ escribimos
$$
 P_s(x;y)=\frac{H(i,j)+r(j-i)-sv(r)}{\sigma B_s},\qquad
 i=\lfloor\theta_0+\tau N_s x\rfloor,\quad
 j=\lfloor\theta_0+cs+\tau N_s y\rfloor .
$$
Usaremos también $P_s(x;y)=\mathcal L(x,0;y,1)$ en la ley de referencia. Para cualquier $M>0$ fijado antes de tomar los eventos buenos, salvo excepción, en ambas leyes
$$
             P_s(x;y)\le C_M D^2+D |y|-M D|x-y|
                      \qquad (x,y\in\mathbb R).
 \tag{Global cúbico}
$$
En OSBD aplicamos (Subdividir) con $n=\lceil(M'D)^3\rceil$ y $M'$ suficientemente grande para que tras la conversión de unidades el descuento sea al menos $M D$. Para los destinos $y\in[j_0,j_0+1]$ se usan $O(1)$ celdas propias y en el umbral de (Subdividir) se suma $bD^2|j_0|$, con $b>0$ suficientemente pequeño para que en (Global cúbico) contribuya a lo sumo $D|y|+D$. El costo $C\exp(-d(n+bD^2|j_0|))$ es sumable en $j_0\in\mathbb Z$ con resultado $C'e^{-d'D^3}$. Se absorben los redondeos de filas. El control se hace por arriba y siempre con $H$.

En la referencia se usa la estacionariedad de la hoja compensada bajo traslaciones independientes de las dos coordenadas espaciales dada por [DOV v7, lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=54). En cada cuadrado unitario de vértice entero $(a,b)$ el supremo absoluto de $\mathcal L(x,0;y,1)+(x-y)^2$ tiene cola $\le C e^{-d h^{3/2}}$ a nivel $h$ grande, por [DOV, proposición 10.6](https://arxiv.org/pdf/1812.00309v7#page=58) en una caja fija. Se toma umbral $D^2+|b|+|a-b|$ y se suma sobre ambos enteros. Absorber el término lineal en la parábola da (Global cúbico). El mismo control en la fila inicial fija cero da para la curva de entrada $F(x)=\mathfrak A(x)$, salvo excepción,
$$
                 |F(x)+x^2|\le C D^2+C|x|
                   \qquad(x\in\mathbb R).
 \tag{Curva}
$$
En particular $F(x)\le C'D^2-x^2/2$. Las leyes de las curvas iniciales usadas son las de secciones del paisaje por [DOV, definiciones 8.1 y 10.1](https://arxiv.org/pdf/1812.00309v7#page=40). Para ambas leyes de $P_s$, en una pareja $(0,y_*)$ fija de módulo acotado se tiene $P_s(0;y_*)\ge-C D^2$ salvo excepción, por (Puente cúbico) o por la cola de la referencia.

### 3.2. Un mayorante desde cualquier origen en una escala menor

Sea $t_0$ el inicio de una losa futura de duración $U=T-t_0\ge T/2$. Sea $\sqrt T\le s\le U$ la duración que fija las unidades de entrada, y
$$
 i(y)=\lfloor\theta+ct_0+\tau N_s y\rfloor,\qquad i_0=i(0),
 \qquad
 G_\nu(y)=\frac{Z_r(i(y),j_\nu)}{\sigma B_s}
$$
donde $Z_r$ se centra en duración $U$. Las filas $j_\nu$ son las de §1. Salvo excepción, simultáneamente en $y\in\mathbb R$ y en todas las filas finales $|j_\nu-\theta-cT|\le K\tau N_T+2$, se accede desde $i_0$ y
$$
               G_\nu(y)-G_\nu(0)\le C D^2+C D|y|.
 \tag{Futuro}
$$
El control está en unidades **de $s$**, incluso si $U/s\to\infty$.

**Prueba.** Denotemos una de esas filas finales por $j$. Se tiene $|j-i_0-cU|\le K' N_U$ para $K'$ fijo. En ambas orientaciones hay acceso simultáneo a las parejas que se anclan en esas filas, salvo costo $Ce^{-dU}$ por el cono de Poisson y la unión sobre un número polinómico de filas físicas. Se aplican los dos precios $z_\pm=r\pm AD/B_U$. Se fija $A$ según el radio de orígenes de §2.3 y $K'$. En la orientación directa hacia toda la ventana de filas $j$, los mínimos de equilibrio quedan a los lados de $i_0$. En la reflejada, hacia la **única** salida $-i_0$, los dos orígenes de equilibrio encierran toda la ventana de filas $-j$. Las probabilidades se pagan en un número fijo de comparaciones a los extremos, por §2.3.

En la orientación directa, (Semiejes) implica
$$
 \max(H(i_0,j),H(i_0,j-1))-H(i_0,j)
    \le (h^{z_+}_{j-1}(U)-h^{z_+}_{j}(U))_+ \le C D^2 B_s .
$$
La última desigualdad se exige simultáneamente por (Bernstein) para un incremento a una fila y unión sobre $O(1+N_T)$ índices. El error es $\le C(1+N_T)e^{-dD^2 B_s}$, absorbido en $C'e^{-d'D^3}$ porque $B_s\ge T^{1/6}$.

Para cualquier $i\le j$, invirtiendo los cobros,
$$
 H(i,j)\le\max\{H'(-j,-i),H'(-j,-i-1)\}
$$
con primas en la orientación reflejada. En $i=j$ vale por la trayectoria vertical. Con $j-i>0$ todo camino viable tiene al menos un cobro, la fila final cobrada es $j$ y la primera es $i$ o $i+1$, lo que da la desigualdad. Para $i>j$ el premio es $-\infty$. En el ancla $i_0$ se usa
$$
 H'(-j,-i_0)\le\max(H(i_0,j),H(i_0,j-1))
$$
por el mismo argumento. El caso de una pareja anclada sin acceso ya fue descartado.

Aplicamos ahora (Semiejes) en la orientación reflejada, desde cada $-j$ hasta el destino ancla $-i_0$ y los dos candidatos $-i,-i-1$. Mediante (Rectas) en el **corte final de los equilibrios reflejados**, con ancla $-i_0$ y escala $s$, el exceso de las diferencias una vez centradas al precio respectivo $z_\pm$ está acotado por
$$
              C D^2 B_s+C D (|i-i_0|+1)/B_s.
$$
Restituir $r$ cuesta a lo sumo $A D(|i-i_0|+1)/B_U$ y se suma $|r|$ por el vecino. El incremento de centrado deseado es $-r(i-i_0)$, que coincide con el de la fila reflejada $-i$ respecto de $-i_0$. Se usa $B_s\le B_U$ y $|i(y)-i_0|\le1+\tau N_s|y|$. La unión de los controles anteriores demuestra (Futuro). Los equilibrios auxiliares sólo acotan la probabilidad del fallo de una afirmación de los relojes futuros. No se requiere que el futuro ordinario tenga ya una ley aproximada de Airy.

## 4. La ley de Airy como mezcla de pruebas de barreras

### 4.1. Dos conectores laterales

Sea $X=A_xD$ con $A_x\ge1$ fijo, a escoger en §5. En $[-X,X]$ conservamos $F=\mathfrak A$. Fuera de ese intervalo la prolongamos con incrementos brownianos de varianza dos desde los dos extremos, independientes entre sí y de todo el ensamble de Airy. Denotemos por $\widehat F$ la función así obtenida y por $\nu_X$ su ley. Sea $\mu$ la medida de un browniano bilateral de varianza dos más nivel Lebesgue, como en [N293](../alternativas/finito_barreras.md), líneas 17–32.

Realizamos $F$ como la primera curva del ensamble parabólico de Airy y llamamos $L_2$ a la segunda. La notación $L_2$ evita confundir esa segunda curva con el proceso estacionario usualmente denotado $\mathcal A_2$. Por la [propiedad de Gibbs browniana descrita en Dauvergne v4, §2, pp. 12–13](https://arxiv.org/pdf/2302.00097v4#page=12), dada la información exterior a la primera curva en $[-2X,2X]$, la curva faltante es un puente de varianza dos entre sus niveles $a_-=F(-2X)$, $a_+=F(2X)$, condicionado a permanecer estrictamente sobre $L_2$. Se usa la versión **parabólica** con su nivel absoluto. El exterior incluye $L_2$, y los niveles de los extremos son conocidos por continuidad.

Para un tramo de longitud $t$ sea $g_t(b-a)=(4\pi t)^{-1/2}\exp(-(b-a)^2/(4t))$ la densidad de transición libre, y sea $p(a,b)$ la probabilidad de que el puente con esos extremos quede sobre la restricción de $L_2$ en el tramo. Usamos $p_-,p_0,p_+$ respectivamente para $[-2X,-X]$, $[-X,X]$ y $[X,2X]$. Sean
$$
 k_-(a)=g_X(a-a_-)\,p_-(a_-,a),\qquad
 k_+(b)=g_X(a_+-b)\,p_+(b,a_+),
$$
$$
 Z=\int_{\mathbb R^2}
        k_-(a)g_{2X}(b-a)p_0(a,b)k_+(b)\,da\,db .
$$
Por la descomposición de puentes en los dos cortes, la ley condicional de $\widehat F$ está dada por
$$
 \frac{k_-(h(-X))k_+(h(X))}Z\,
   \mathbf1_{\{h>L_2\ \mathrm{en}\ [-X,X]\}}\,\mu(dh).
 \tag{Conectores}
$$
En efecto $\mu$ restringida a $[-X,X]$ es Lebesgue en $h(-X)$ por un browniano hacia la derecha. Esto resulta reanclando en $-X$ a incrementos fijos. Al condicionar en ambos extremos, la ley interior aporta la densidad libre $g_{2X}$ y el puente. Los dos exteriores de $\widehat F$ ya tienen los incrementos independientes prescritos. La constante $Z$ es positiva casi seguramente, por las separaciones estrictas en los dos extremos exteriores y el soporte del puente sobre trayectorias continuas con extremos dados.

Elijamos $H_0=C_{A_x} D^2$ con constante fija grande. Restringimos la medida conjunta al evento que cumple ambas líneas de (Corte de Airy).
$$
 \begin{gathered}
 |a_\pm|\le H_0,\qquad
 \sup_{[-2X,2X]}L_2\le H_0,\\
 |F(\pm X)|\le H_0,\qquad
 F\ge-H_0\quad\text{en }[-X,X].
 \end{gathered}
 \tag{Corte de Airy}
$$
El primer renglón es exterior. La masa total perdida es $\le C e^{-dD^3}$ por (Curva) y $L_2<F$. No se exige un piso para la segunda curva. Denotemos por $\nu_X^*$ la submedida de $\nu_X$ resultante. En (Conectores) se reemplaza la barrera por $L_2\vee(-H_0)$ y se exige $h$ mayor o igual. El posible contacto en el umbral de la barrera original tiene masa $\mu$ nula, pues a incrementos fijos exige un único valor del nivel Lebesgue. Se truncan $k_\pm$ al intervalo $[-H_0,H_0]$. Se mantiene el **mismo** $Z$ sin renormalizar.

### 4.2. Una cota de variación total sin costo por nodo

Para cada exterior del primer renglón de (Corte de Airy), los dos factores
$$
              p_-(a_-,a),\qquad p_+(b,a_+)
$$
son no decrecientes en $a,b$ respectivamente. Basta acoplar por el mismo puente centrado y levantar un extremo. Escribamos $P_-=p_-(a_-,H_0)$ y $P_+=p_+(H_0,a_+)$. En el cuadrado $3H_0\le a,b\le3H_0+1$ ambos factores son al menos $P_-,P_+$, mientras que $p_0(a,b)\ge1/2$ para $D$ grande. En efecto la cuerda está al menos $2H_0$ sobre la barrera y la oscilación del puente centrado es de escala $\sqrt X$. Las tres densidades libres en ese cuadrado son cada una $\ge e^{-C D^3}$, pues $H_0^2/X=O(D^3)$. Por tanto
$$
                         Z\ge e^{-C D^3}P_-P_+ .
$$
Los factores $k_\pm^*=k_\pm\mathbf1_{[-H_0,H_0]}$ tienen variación total en la recta a lo sumo $C P_\pm$, por monotonía de la probabilidad y variación total de una gaussiana de escala $\sqrt X$, incluidos los saltos del truncamiento. En consecuencia
$$
               \frac{\operatorname{VarTot}(k_-^*)\,
                     \operatorname{VarTot}(k_+^*)}Z
                        \le e^{C D^3}.
 \tag{Variación}
$$
Si un factor truncado es nulo, el cociente es cero. Esto resuelve también los exteriores con probabilidades laterales de aceptación muy pequeñas. No se necesita una cota inferior de cada probabilidad.

Tomando versiones continuas por derecha, $k_\pm^*(v)=\int\mathbf1_{\{v\ge b\}}\,dk_\pm^*(b)$ con medidas de Stieltjes firmadas soportadas en $[-H_0,H_0]$. Cambiar la versión en discontinuidades no afecta a la integral por la medida de nivel. La barrera de (Conectores) es una intersección de pruebas inferiores simultáneas en una lista densa numerable por continuidad. En los dos extremos las pruebas adicionales de Stieltjes se imponen tomando el máximo de sus alturas y la barrera. Por consiguiente se pueden emplear directamente las pruebas de (Masas), sin aproximar el puente por una caja de pequeños incrementos.

### 4.3. Dos consecuencias

Sea $P_s$ como en §3.1. Para cualquier lista finita no vacía de restricciones de salida $P_s h(y)\le g(y)$, con posiciones y niveles de módulo a lo sumo $C' D^2$, obtenemos
$$
 \left|
  \int \mathbb P_A\{P_s h\le g\}\,\nu_X^*(dh)
   -\int \mathbb P_R\{P_s h\le g\}\,\nu_X^*(dh)
 \right|\le C s^{-\zeta}e^{C D^3}.
 \tag{Transición Airy}
$$
Aquí $\zeta$ es el de N293. En efecto se fija el exterior y se escribe la representación firmada precedente. Para cada par de umbrales de Stieltjes y cada aproximación finita de la barrera inferior se paga $C s^{-\zeta}$. Los niveles y posiciones están en el dominio de N293 para $s\ge\sqrt T$. Se pasa al límite decreciente antes de integrar respecto de las medidas firmadas. Hay masa finita con una sola prueba inferior de entrada y una sola superior de salida, por (Intervalo-nivel) o N293, líneas 17–23. Uniformemente en los umbrales se puede conservar una prueba inferior fija de altura $-H_0$ y una superior a $C'D^2$, para justificar también Fubini. La cota se multiplica por el cociente (Variación) y se integra en la ley exterior original. Del mismo modo se admite una lista numerable no vacía de restricciones de salida, por límite de listas finitas. Las funciones $g$ pueden depender de otra losa independiente de la central y de la entrada, por condicionamiento.

La segunda consecuencia es una anticoncentración para el máximo de la curva en **cualquier lista**. Para $y_\nu\in[-K,K]$, $b_\nu\in\mathbb R$, intervalo $I$ de largo $\delta$ y $X\ge K$,
$$
 \mathbb P\left\{\max_\nu(\mathfrak A(y_\nu)-b_\nu)\in I\right\}
        \le C e^{-dD^3}+ e^{C D^3}\delta .
 \tag{Nivel de Airy}
$$
Se retira primero la masa perdida en el corte. En la submedida la densidad en (Conectores) está acotada por $e^{C D^3}$ por (Variación). Bajo $\mu$ el suceso tiene masa exactamente $\delta$ porque el máximo se desplaza por todo el cambio de nivel. No hay factor de cardinalidad.

## 5. Comparación de un paso diádico

Para cada duración $s\in[\sqrt T,T)$ sustituimos por el paisaje el tramo inicial de duración $s$ y dejamos los relojes de OSBD desde $s$ hasta $T$. En altura normalizada por $\sigma B_T$ el vector resultante tiene ley
$$
 X^{(s)}_\nu=\frac{B_s}{B_T}
      \sup_x\left\{
            F(x)+\frac{Z_r(i_s(x),j_\nu)}{\sigma B_s}\right\},
 \qquad i_s(x)=\lfloor\theta+cs+\tau N_s x\rfloor ,
$$
con $Z_r$ ahora en el tramo final $[s,T]$ y $F$ independiente de él. Para $s=T$ se define $X^{(T)}_\nu=\mathfrak A(y_\nu)$. Sólo se comparan leyes, sin exigir compatibilidad de las realizaciones para todos los tiempos.

Usamos $s=T/2,T/4,\ldots$ mientras $s\ge\sqrt T$. A escala $s$ la comparación de $X^{(s)}$ con $X^{(2s)}$ deja $F$ en la entrada y sustituye en el medio $P_s$ de OSBD por el del paisaje. Si $2s<T$ el futuro de ambas leyes es el mismo vector $G_\nu$ de §3.2 con $t_0=2s$, $U=T-2s\ge T/2$. En efecto, la fase al comenzar el medio es la parte fraccionaria de $\theta+cs$. Los extremos finales de su carta son exactamente las filas $\lfloor\theta+2cs+\tau N_s y\rfloor$ al restituir la traslación entera. La composición cruda de OSBD es la maximización en todas esas filas. En la referencia, al componer dos campos independientes de duración uno con una espiga inicial, el perfil resultante en la variable $y$ tiene la ley de $2^{1/3}\mathfrak A(y/2^{2/3})$. Así se recupera la definición con $2s$. Se usa un solo cambio de unidades de altura en cada perfil, sin aproximar una posición de la red por un origen continuo elegido por el futuro.

### 5.1. Reducción a una única barrera de salida

Si $2s<T$, en el evento de (Futuro) ponemos
$$
 \begin{aligned}
 c_* &=\max_\nu\{G_\nu(0)-(B_T/B_s)b_\nu\},\\
 G_*(y)&=\max_\nu\{G_\nu(y)-(B_T/B_s)b_\nu\}-c_* .
 \end{aligned}
$$
El ancla es finita por acceso y $G_*(0)=0$. Para ambos valores de $P_s$, el evento de rectángulo correspondiente es
$$
       M(P_s,F):=\sup_{x,y}
       \{ F(x)+P_s(x;y)+G_*(y)\}\le -c_* .
 \tag{Barreras del paso}
$$
Además $G_*(y)\le C_gD^2+C_gD|y|$ simultáneamente. La función a valores extendidos es constante en las celdas de la carta de filas, continuas por derecha en el sentido de esa partición. Puede tomar $-\infty$ si no hay acceso.

Si $2s=T$ la barrera se pone sobre las posiciones $y_\nu'=2^{2/3}y_\nu$ de la carta intermedia, con $c_*=\max_\nu\{-(B_T/B_s)b_\nu\}$. Se asigna a cada posición la mayor de las alturas $-(B_T/B_s)b_\nu-c_*$ correspondientes y $-\infty$ en el resto. Así se obtiene también (Barreras del paso), con $G_*\le0$ y con altura cero en algún punto $y_*$ de módulo acotado. En el caso anterior usamos $y_*=0$. Todas estas definiciones dependen sólo de los datos deterministas y, cuando existe, de la losa futura. El costo de descartar el fallo de (Futuro) se paga por su probabilidad ordinaria.

### 5.2. Los otros orígenes y la prolongación de la entrada

Escogemos $M>C_g+4$ en (Global cúbico). En el evento de (Curva), (Global cúbico) y (Futuro), para ambos campos,
$$
 F(x)+P_s(x;y)+G_*(y)
     \le C_0 D^2-\tfrac14 x^2-D|x-y|.
$$
En efecto se usa $|y|\le |x|+|x-y|$ y se absorbe el término lineal en $|x|$ en la mitad del descuento cuadrático. El competidor $x=0,y=y_*$ da un piso $-C_1 D^2$ salvo excepción por (Puente cúbico) o la referencia. Se deduce simultáneamente $|M(P_s,F)|\le C_2 D^2$ y que basta tomar $|y|\le Y=A_yD$, $|x|\le X=A_xD$, con $A_y$ primero y $A_x$ después suficientemente grandes y fijos. La cota superior fuera tiene margen estricto respecto del piso. En particular funciona para supremos no alcanzados.

Conservemos ahora $|y|\le Y$ y cambiemos $F$ por la prolongación $\widehat F$ de §4, acoplada con la misma curva en $[-X,X]$. En cada extremo los nuevos incrementos exteriores hasta distancia $b\ge0$ son a lo sumo $D^2+D b$, simultáneamente salvo costo $2e^{-D^3}$, por la martingala exponencial del browniano de varianza dos. Por (Curva), para $|x|>X$,
$$
   \widehat F(x)\le C D^2-X^2/2+D^2+D(|x|-X).
$$
En $|y|\le Y$ se añade la cota de $P_s$ en (Global cúbico) y la de $G_*$. Usando $|x-y|\ge |x|-Y$ se obtiene un término en $|x|$ de coeficiente $(1-M)D<0$. El resto es a lo sumo $C_3 D^2+C_4 D Y-X^2/2$ con constantes fijadas antes de $A_x$. Aumentar $A_x$ excluye el exterior frente al mismo competidor. También, en toda esta ventana de destinos,
$$
                         (P_s\widehat F)(y)\le C_5 D^2
 \tag{Techo del perfil}
$$
por la misma cuenta sin $G_*$. De este modo se puede usar la entrada completa de ley $\nu_X$ y la ventana de destinos, a costo $C e^{-dD^3}$ en probabilidad ordinaria. No se pretende que la prolongación tenga ley de Airy fuera de la ventana ni que sea admisible maximizar con ella en todos los destinos de la recta.

### 5.3. Cortes de los niveles y uso de (Masas)

Pongamos $a=-c_*$. Si $|a|>(C_2+1)D^2$, la prueba de (Barreras del paso) se decide por el signo de $a$ en el evento anterior. Para el resto basta usar en la ventana de destinos
$$
          g(y)=\min\{a-G_*(y),(C_5+1)D^2\},
$$
con la resta entendida como $+\infty$ si $G_*(y)=-\infty$. El recorte por arriba no modifica la prueba salvo el fallo de (Techo del perfil). Por el techo de $G_*$ y el tamaño de $Y$ se tiene asimismo $g(y)\ge-C_6D^2$, sin hipótesis sobre el tamaño de los $b_\nu$. Para el último paso se pueden usar sólo las posiciones activas de la lista. Para los demás pasos la condición $P_s\widehat F\le g$ se lee en una lista densa numerable de $[-Y,Y]$ con los extremos. En efecto $g$ es continua por derecha en las celdas de la red, y $P_s\widehat F$ es constante en ellas para OSBD. En la referencia esta última salida es continua por coercividad y la continuidad del núcleo. La comparación no identifica los dos valores a ambos lados de un salto.

A este punto se puede sustituir $\nu_X$ por la submedida $\nu_X^*$ a costo $C e^{-dD^3}$ en cada experimento. Se condiciona en el futuro para las barreras válidas y se usa (Transición Airy). Todas las excepciones geométricas anteriores se han pagado bajo las leyes originales, por el acoplamiento y la comparación de indicadores. En particular ninguna de esas probabilidades se multiplica por el costo de (Variación). Se llega a
$$
 \left|\mathbb P\{X^{(s)}_\nu\le b_\nu\ \forall\nu\}
       -\mathbb P\{X^{(2s)}_\nu\le b_\nu\ \forall\nu\}\right|
        \le C e^{-dD^3}+C s^{-\zeta} e^{C D^3}.
 \tag{Paso diádico}
$$
El argumento también cubre los niveles extremos $a$ según el futuro, pues la rama decidida por su signo se mantiene a la misma ley exterior común. La prueba de (Transición Airy) sólo se pidió en la rama de niveles acotados.

## 6. Inicio corto y suma de los pasos

### 6.1. Acoplamiento en el primer tiempo

Pongamos $n_0=\lfloor\log_2\sqrt T\rfloor$ y $s_0=T2^{-n_0}\in[\sqrt T,2\sqrt T)$. Se acoplan $X_T$ y $X^{(s_0)}$ con el mismo campo futuro de OSBD entre $s_0$ y $T$. Éste satisface (Futuro) con $s=t_0=s_0$. Por la composición cruda, al sustraer $(B_{s_0}/B_T)G_\nu(0)$, las dos variables son
$$
 \frac{B_{s_0}}{B_T}
 \sup_x\{Q(x)+G_\nu(x)-G_\nu(0)\},\qquad
 Q(x)=P_{s_0}(0;x)\ \text{de OSBD}\quad\text{o}\quad Q(x)=F(x).
$$
Para la primera opción la fase es $\theta$ y la semilla es la fila cero. En ambas se tiene $Q(0)\ge-CD^2$ salvo excepción. Por (Global cúbico) con $M>C_g+2$ en la primera opción y (Curva) en la segunda,
$$
             Q(x)+G_\nu(x)-G_\nu(0)\le CD^2-D|x|
$$
salvo excepción, para todo $x,\nu$. Evaluar en $x=0$ da el piso simultáneo. Por tanto hay acceso y
$$
 \max_\nu |X_T(y_\nu)-X^{(s_0)}_\nu|
        \le \delta_T=C D^2 T^{-1/6}
 \tag{Inicio}
$$
salvo costo $C e^{-dD^3}$. Para este tramo no se compara la ley a su propia escala. Se aprovecha la razón entre su escala de altura y la del intervalo completo.

### 6.2. Balance cuantitativo

Por (Inicio), se puede encerrar la probabilidad del rectángulo entre las de $X^{(s_0)}$ con todos los niveles desplazados por $-\delta_T$ o $+\delta_T$, con el error de fallo indicado. Para cada lista desplazada se suman las $n_0$ cotas de (Paso diádico) hasta llegar a $X^{(T)}$. La diferencia debida al desplazamiento final se paga una sola vez por (Nivel de Airy), con intervalo $[-\delta_T,\delta_T]$. El error total queda acotado por
$$
 C(1+\log T)\big(e^{-dD^3}+T^{-\zeta/2}e^{CD^3}\big)
                     +C D^2 T^{-1/6} e^{CD^3}.
$$
Aumentando $C$ y disminuyendo $d$ se toman comunes a los pasos. Basta fijar $0<a\le1$ con $Ca<\min(\zeta/4,1/12)$ y elegir $D^3=a\log T$. Todos los factores logarítmicos se absorben reduciendo un exponente positivo, lo que prueba (Semilla-potencia). Pasar a $H^+$ o condicionar al acceso de toda la lista sólo cuesta $Ce^{-dT}$ por el cono de Poisson y la unión sobre $O(1+N_T)$ filas en el compacto. El precio, la fase y la lista pueden variar determinísticamente con $T$. No se efectuó una unión probabilística en los precios ni en las fases.

## 7. Consecuencias y alcance

**Centrado y observables.** En $y=0$ y $cT=k-1$ la fila final es $k-1$ para toda fase y el centrado en §1 es exacto. La ley en cero es Tracy–Widom GUE por [DOV v7, teorema 2.3](https://arxiv.org/pdf/1812.00309v7#page=15). En la lista general se puede reemplazar en cada coordenada el centro $Tv(r)-rj_\nu$ por $TG(j_\nu/T)$ y comparar entonces con $\mathcal A_2(y_\nu)=\mathfrak A(y_\nu)+y_\nu^2$. En efecto $G'(c)=-r$ y $G''(c)=-1/v''(r)$ con módulo Hölder de exponente $\epsilon>0$ local por [N245, (Tasas-interiores)](../alternativas/potencia.md). Con $\tau^2=2\sigma v''(r)$ se obtiene uniformemente
$$
 \frac{Tv(r)-rj_\nu-TG(j_\nu/T)}{\sigma B_T}
   =y_\nu^2+O_K(T^{-\epsilon/3}+T^{-2/3}),
$$
incluyendo el redondeo. El error se paga por (Nivel de Airy) para los niveles corregidos, eligiendo en esa cota $D^3=a'\log T$ con $a'$ suficientemente pequeño. Así se conserva una potencia, posiblemente menor, también sin factor por el tamaño de la lista.

**Interpolación.** Para la versión interpolada de [60, líneas 181–196](../prueba/60_compacidad.md) en las unidades de §1, el error con el campo con piso en un compacto interior tiene norma $L^p$ del supremo acotada por $C_p T^{-1/40}$ para cada $p$ fijo. Es la malla en las unidades físicas bajo (CU). La fase agrega a cada piso el mismo término menor que uno y los controles de conectores y aristas permiten ese redondeo. También puede usarse la afirmación con el exponente positivo más pequeño de [61, líneas 50–65](../prueba/61_conversion.md). Desplazando todos los niveles por una potencia con la mitad del exponente correspondiente y usando Markov y (Nivel de Airy) se conserva una potencia en la estimación de rectángulos.

**Distancia de transporte a dimensión fija.** Fijados $m$ y $1\le p<\infty$, resulta para el vector con piso, el interpolado o el condicionado al acceso una potencia en $W_p$ en norma máxima, y para los momentos conjuntos de cualquier orden fijo. En efecto hay momentos uniformes de todo orden por [61, (Puente-E)](../prueba/61_conversion.md), la estimación de interpolación y (Curva) para la referencia. Sea $\rho$ un exponente de rectángulos ya obtenido y $b=\rho/(4m)$. En el cubo $(-T^b,T^b]^m$ se toman cajas semiabiertas de lado a lo sumo $T^{-b}$, en número $O_m(T^{\rho/2})$. Por inclusión y exclusión la masa de cada caja difiere a lo sumo en $2^m C T^{-\rho}$. Se acoplan las masas comunes caja por caja. La masa restante es $O_m(T^{-\rho/2})$ usando para el exterior momentos de orden mayor que $2m$. Se acopla esa parte arbitrariamente y se usa Hölder con momentos de orden $2p$ para su contribución al costo de orden $p$. Para los monomios se desarrolla la diferencia por coordenadas y se aplica de nuevo Hölder.

El control de rectángulos admite también restricciones numerables en un compacto por intersecciones decrecientes. Para barreras continuas en un intervalo cerrado se toman puntos densos y ambos extremos, usando continuidad por derecha en OSBD. Esta uniformidad da una estimación de las probabilidades de quedar bajo una barrera completa. La cuenta de transporte pierde exponente con la dimensión. No se ha probado aquí una potencia para la distancia de leyes de curvas con norma uniforme, ni para una hoja con varios orígenes simultáneos.


## Fuentes locales y control de versiones

Fechas de modificación de Chile según VERSIONES.tsv. Se recalculó cada SHA-256 sobre los archivos leídos. N314 y N303 se citan para comparar el alcance y los centrados de la semilla. No se usa la tasa anterior ni se invoca la identificación del paisaje para OSBD.

| Fuente | Líneas | Fecha | SHA-256 |
|---|---|---|---|
| [N017 · prueba/01_modelo.md](../prueba/01_modelo.md) | 5–22 | 2026-12-14T18:43:33-03:00 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| [N078 · prueba/25_excesos.md](../prueba/25_excesos.md) | 23–55 | 2026-12-14T20:56:08-03:00 | `4ef92aba93c3821ebfec5ea82c83b0ddfc8debb411e4820a6a09f583c663d2bb` |
| [N079 · prueba/27_bernstein.md](../prueba/27_bernstein.md) | 1–22, 77–91 | 2026-12-14T20:57:47-03:00 | `07c7c1335c95de365106d8ba51db3cef6a6fa14880ee295b2138dd02aa5ea60b` |
| [N001 · prueba/60_compacidad.md](../prueba/60_compacidad.md) | 97–136, 158–204 | 2026-12-14T18:25:20-03:00 | `8d40c343c8410f87998bf1d767a26bf0d77da4c72598c377b90a919dd47831b4` |
| [N168 · prueba/61_conversion.md](../prueba/61_conversion.md) | 5–67 | 2026-12-14T23:02:18-03:00 | `82b19268d97219296e35220523af13fb37c6a93881bbe5490c27785c69b54761` |
| [N156 · prueba/74_osbd.md](../prueba/74_osbd.md) | 5–20 | 2026-12-14T22:45:07-03:00 | `a6be33d5442d2f380d1f754d0d50f0b1a1c48eaa41fbf02003f7ce59263fba22` |
| [N293 · alternativas/finito_barreras.md](../alternativas/finito_barreras.md) | 5–34 | 2026-12-15T03:33:52-03:00 | `2b3b6fbb61577c13a1c3a564fd97241d2906e63a718600f0487c0a271f89ed0f` |
| [N314 · alternativas/semilla_tasa.md](../alternativas/semilla_tasa.md) | 103–121 | 2026-12-15T04:03:04-03:00 | `f20b88b06ecd75ab5865be632fa0debaab81a88c14c33aff1f0f7e29cafe54fe` |
| [N245 · alternativas/potencia.md](../alternativas/potencia.md) | 5–19 | 2026-12-15T01:15:26-03:00 | `93d0ac1ebf1a3cfbc75640b48c241f883dadc4a4d6237771b06ce214ffe4adb4` |
| [N303 · prueba/76_conclusion.md](../prueba/76_conclusion.md) | 11–29 | 2026-12-15T03:49:18-03:00 | `0b8d03a06fbd66eff0e750574bfe4e542b6dacead3dd0dec9e3a0e97ce7bd389` |
