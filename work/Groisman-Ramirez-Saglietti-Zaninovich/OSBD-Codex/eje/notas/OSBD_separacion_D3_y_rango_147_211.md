# Separación en el cruce maximizador y fluctuaciones supercríticas de OSBD

Demostración de [N3, D3] y revisión del intervalo de exponentes

KPZ UNIVERSALITY · NOTA DE INVESTIGACIÓN · DICIEMBRE DE 2026

[Índice de las notas](00_Indice_OSBD.md)

---

**Separación en una fila.**

En una caja de $m$ filas y longitud $m\ell$, sean $s_m=\sqrt\ell\,m^{1/3}$, $w_m=s_m^2$. Si $r/m\in[\delta,1-\delta]$, $\sigma_r$ es el cruce maximizador del rectángulo con la fila $r$ suprimida y $X_1,X_2$ son las dos líneas superiores del prefijo, entonces, para cada $\eta>0$,

$$
\Pr\!\left\{\inf_{|z-\sigma_r|\le\varepsilon^2w_m}
          (X_1(z)-X_2(z))\le \varepsilon s_m\right\}
       \le C_{\delta,\eta}\varepsilon^{5-\eta},
 \qquad m^{-1/3}\le\varepsilon\le1/2 .
$$

Se usa un cociente exacto de determinantes de tres y dos puentes de Poisson. El argumento incluye los dos tiempos laterales en una marca y permite elegir cualquiera de los máximos. Una unión sobre las filas da además la separación simultánea para interior de proporción fija.

**Altura puntual.**

Para $k=t^{a+o(1)}$, $\ell=t/k$, $Q=k/\ell$, $\sigma=\sqrt\ell\,k^{1/3}$, $g=t+2\sqrt{tk}$ y $E_k=L(t,k)-h_F(t,k)$, el nuevo intervalo es

$$
\boxed{\displaystyle \frac9{13}<a<\frac{147}{211}} .
$$

Con la constante $\kappa=\kappa_\infty$ de [L], el defecto satisface $\mathbb{E}|E_k-\kappa Q|=o(\sigma)$, y para $S\le G_t\le F$,

$$
\frac{h_{G_t}(t,k)-(g-\kappa Q)}{\sigma}
                  \ \Longrightarrow\ {\mathrm{TW}}_{\mathrm{GUE}}.
$$

En este cálculo se usa la separación de dos brazos de la nota anterior para el recorte de filas que se acerca al borde. La mejora del exponente proviene del costo local de los retornos, de poder elegir la resolución en cada borde por separado y de la localización del camino entre dos franjas seleccionadas.

**Dependencias.**

[M] es el manuscrito revisado del proyecto, [N3] la nota de retornos, y [T] la revisión anterior de 37 páginas. Las dos primeras secciones demuestran (Sep-1) a partir de los resultados escalares y de Charlier allí indicados. Para la ley de la altura se retoman el acoplamiento y las identidades de Palm de [L,S,T]. Las referencias internas al final identifican los insumos por título y apartado.

<a id="sec-1"></a>

## 1. Separación en torno al cruce seleccionado

Sean $q=r-1$, $q'=m-r$ las alturas del prefijo y del sufijo en el rectángulo privado de la fila $r$. Suprimida esa fila, se toma la pendiente $V/(m-1)$; sustituirla por $\ell=V/m$ sólo cambia el centro característico en $O(\ell)$ y las escalas por factores acotados. Supondremos $r\in[\delta m,(1-\delta)m]$, $0<\delta<1/2$ fijo, y $m$ grande. Denotemos por $A_1>A_2$ las dos primeras partículas estrictas del prefijo y por $B_1$ la primera del sufijo, leído en el tiempo físico $z$ de izquierda a derecha, de modo que $B_1$ decrece. La suma $Z(z)=A_1(z)+B_1(z)$ difiere de la puntuación del corte en una constante de escalera. En los instantes de salto se consideran sus dos valores laterales. Sea $\sigma_r$ un maximizador, con la convención de [N3].

**Proposición.**

Para $\ell\ge4$, $m^{-1/3}\le\varepsilon\le1/2$ y $x=\log(e/\varepsilon)$, hay constantes $C_\delta,D_\delta<\infty$ tales que

$$
\Pr\!\left\{\inf_{|z-\sigma_r|\le\varepsilon^2w_m}
            (A_1(z)-A_2(z))\le \varepsilon s_m+1\right\}
 \le C_\delta\varepsilon^5 x^{D_\delta}.
 \tag{1}
$$

La cota vale también si se pide la existencia de *algún* maximizador con esa propiedad, así como para el sufijo por reflexión. La unidad añadida admite las dos convenciones de brecha entre filas RSK. En particular, para cada $\eta>0$ se obtiene la potencia $5-\eta$ sin factor logarítmico, que implica (Sep-1) y el Teorema 0.6 de [N3].

**Cociente de tres puentes.**

En un intervalo físico de duración $U$, fijemos los extremos de tres puentes independientes de Poisson de saltos positivos de tamaño uno. Ordenemos sus alturas de menor a mayor. Tras una traslación entera se pueden escribir los extremos iniciales $(0,a,a+b)$ y los finales $(n,n+c,n+c+d)$, con $a,b,c,d\ge1$. Sea $y_3=n+c+d$. Suponemos que todos los desplazamientos cruzados están en $[c_* U,C_* U]$. Si ya se exige el orden estricto del primer par, la probabilidad de que las tres líneas queden estrictamente ordenadas es a lo sumo

<a id="eq-2"></a>

$$
\frac{b(a+b)d(c+d)}
         {(y_3-a-b+1)(y_3-a-b+2)}. \tag{2}
$$

Cuando los extremos finales no tienen el orden requerido, la probabilidad es cero. En efecto, la reflexión de dos trayectorias a partir de su primer encuentro cancela en el determinante las familias con colisión. Para $j=2,3$ esto da el núcleo de Karlin–McGregor $\det[p_U(y_l-x_i)]$, donde $p_U(k)=e^{-U}U^k/k!$. El cociente pedido es el determinante triple dividido por el del primer par y por $p_U(y_3-x_3)$. Extrayendo factores de filas y columnas quedan las tres filas $1,f(y),g(y)$, con $f(y)=(y)_{\underline a}$, $g(y)=(y)_{\underline {a+b}}$. Si $\Delta_{ij} f=f(y_j)-f(y_i)$, el cociente es exactamente

$$
\frac{\Delta_{23}g-\Delta_{23}f\,(\Delta_{12}g/\Delta_{12}f)}
       {g(y_3)} .
$$

Para la diferencia unitaria $\nabla f(t)=f(t+1)-f(t)$,

$$
h(t)=\frac{\nabla g(t)}{\nabla f(t)}
       =\frac{a+b}{a}(t-a+1)_{\underline b}.
$$

La secante $\Delta_{12}g/\Delta_{12}f$ es una media de $h$ en $[y_1,y_2)$. Como $h$ crece, el numerador se acota por $d(c+d)\sup\nabla f\,\sup\nabla h$ en $[y_1,y_3]$. El producto de los dos supremos es a lo sumo $b(a+b)(y_3)_{\underline {a+b-2}}$. Esto demuestra (2). Si el par sometido al orden es el segundo y el tercero, se invierten el tiempo y el signo de las alturas y se reordenan los índices. Los puentes transformados siguen siendo de Poisson. Si en un extremo el diámetro de las tres alturas es $D_0$ y en el otro $D_1$, el mismo cálculo da en ambas situaciones $C(D_0D_1/U)^2$.

**Localización del maximizador.**

Escribamos $s=s_m=\sqrt\ell\,m^{1/3}$, $w=s^2$, $z_*=qV/(m-1)$. Salvo probabilidad $C_A\varepsilon^A$, todo máximo de $Z$ pertenece a $[z_*-Rw,z_*+Rw]$ con $R=C_{A,\delta}x$. En efecto, en la celda a distancia $jw$ de $z_*$, (S1) de [U] aplicado a los dos rectángulos con la pendiente común acota con probabilidad $C_\delta e^{-c_\delta j}$ el suceso de que el máximo de celda menos la tangente común supere $-c_\delta j s$. Se subdivide la celda en $O_\delta(1)$ piezas para ajustar las anchuras $w_q,w_{q'}$; las escalas verticales son comparables a $s$. Las partes afines se cancelan en la suma. En $z_*$ la cola inferior de [M, Lema 14.13] para los dos rectángulos da el mismo error con $j=R$. Una suma en $j$ concluye. En (S1) sólo se usan perturbaciones $O(1/s_q)$ de $\log(1+1/\sqrt\ell)$, con $e^u-1\asymp1/\sqrt\ell$ en el intervalo de integración, uniformemente para $\ell\ge4$ y $q$ grande.

**Del cruce aleatorio a un centro determinista.**

Sea $l=\varepsilon^2 w$ y tómense celdas de longitud $l$ sobre el corredor, con centros deterministas $z$. Su número es $O_\delta(R\varepsilon^{-2})$. Fijemos $U=c_\delta w$ para cierta constante $c_\delta>0$ pequeña. Todos los intervalos $[z-U,z+U]$ quedan en el dominio de ambos perfiles para $m$ grande. La estimación (MF), demostrada más abajo, vale en cada celda ampliada en $2l$ a ambos lados. Si una celda contiene un maximizador con la propiedad de (1), en su centro se cumplen simultáneamente

$$
A_1(z)-A_2(z)\le H,\qquad
 Z(v)\le Z(z)+H\quad (z-U\le v\le z+U),\qquad
 H=\lceil C_\delta\varepsilon s\,x^{C_1}\rceil .
 \tag{3}
$$

Para la primera desigualdad se traslada el testigo de brecha al centro; para la segunda se compara la puntuación del máximo con la del centro. En ambos cálculos las partes afines se cancelan. El fallo de (MF) se paga una sola vez para todo el corredor.

En los centros y en $z\pm U$, las colas de una punta (MF1), una unión sobre $O(R\varepsilon^{-2})$ puntos y Taylor de la forma dan, salvo $O_A(\varepsilon^A)$, lo siguiente. Los incrementos de $A_1,A_2$ y de $-B_1$ sobre cada semiventana difieren de $(1+1/\sqrt\ell)U$ en $O_\delta(s x^{C_2})$. En efecto, la diferencia entre las pendientes locales y aquella pendiente es $O_\delta((R+1)/s)$, y la curvatura cuesta $O_\delta(s)$ en $U$. El desplazamiento de escalera permanece fijo. Como $x\le1+(\log m)/3$, $s x^{C_2}=o(U)$ uniformemente. Estas son condiciones exclusivamente sobre las puntas de las semiventanas.

**Retirar las paredes inferiores.**

Para cada centro se condiciona en las tres alturas en $z,z\pm U$, en las líneas inferiores y en el exterior. Dentro de cada semiventana la ley de las dos primeras líneas del prefijo es la de dos puentes ordenados con piso. La primera línea del sufijo es un puente con su propio piso, en su tiempo natural. Las dos mitades son condicionalmente independientes por el remuestreo de Charlier. En estas condiciones $Z(z)+H$ es fijo. Permanecer bajo ese techo es un evento decreciente en las tres trayectorias en el orden puntual de sus alturas físicas. Quitar los dos pisos sólo aumenta su probabilidad, conservando la disjunción de las dos líneas del prefijo.

Para justificar esta comparación, en la medida base de puentes con puntas fijadas, el núcleo de Poisson es totalmente positivo de orden dos. Esto se deduce de la logconcavidad de $p_t(k)$ en $k$. El producto de las densidades de transición en una malla es por ello log-supermodular. Exigir el orden de las dos líneas del prefijo en la malla conserva esta propiedad, porque los arreglos ordenados forman un subretículo para máximos y mínimos coordenada a coordenada. La desigualdad FKG da asociación para esa medida y su producto con el puente del sufijo, también al leer este último en tiempo invertido. Las dos restricciones de piso son crecientes en las alturas. Aplicando FKG al complemento del techo y a la conjunción de las restricciones de piso se obtiene la comparación. Se densifica una malla que incluye las puntas. Casi seguramente un cruce del orden o de un piso se detecta en un intervalo de longitud positiva, pues los saltos interiores no son simultáneos. Los valores laterales en las puntas se tratan con la unidad de margen. La desintegración sólo utiliza contornos factibles.

**Conclusión.**

De izquierda a derecha, las tres alturas crecientes que han de mantenerse en orden son $A_2,A_1,Z(z)+H+1-B_1$. Tras quitar los pisos son tres puentes libres con el único orden previo $A_2<A_1$. La suma de una unidad convierte el techo débil en orden estricto. En $z$, cuando la brecha es $\le H$, el diámetro de esas tres alturas es $\le 2H+1$. En cada punta exterior es $O_\delta(sx^{C_2}+H)$ por las cotas de incrementos, y todos los desplazamientos cruzados son comparables a $U$. Aplicando (2) en cada mitad, la probabilidad condicional del techo es a lo sumo $C_\delta\varepsilon^4 x^{C_3}$. Esto vale uniformemente sobre las puntas buenas con brecha central pequeña; los eventos de módulo dentro de la celda se descartan antes de desintegrar. Por la repulsión cúbica de una punta [M, Prop. 5.8] y $\varepsilon s\ge1$,

$$
\Pr\{A_1(z)-A_2(z)\le H\}
 \le C_\delta ((H+1)/s)^3\le C_\delta\varepsilon^3 x^{C_4}.
$$

Integrar en las puntas y sumar sobre los centros da $C_\delta\varepsilon^{7-2}x^{C_5}+O_A(\varepsilon^A)$. Basta elegir $A>5$ para obtener (1). El argumento sólo usa la independencia del prefijo y sufijo antes de seleccionar el cruce.

**Consecuencia simultánea sin propagación en filas.**

Para cualquier $1/5<p<1/3$ tómese $\varepsilon=m^{-p}$. La unión en las filas y en las dos orientaciones da

$$
\Pr\{\text{algún fallo en }\delta m\le r\le(1-\delta)m\}
      \le C_\delta m^{1-5p}(1+\log m)^{D_\delta}.
$$

En particular $p=1/4$ da $m^{-1/4}$ salvo logaritmos, incluso empleando el radio completo $\varepsilon^2 w_m$. No se precisa la interpolación entre niveles de [N3, D1]. Cuando $\delta$ varía con $m$ hay que controlar por separado la dependencia de $C_\delta$ y $D_\delta$.

<a id="sec-2"></a>

## 2. Módulo fino en la longitud $\varepsilon^2w_m$

Sea $r\asymp_\delta m$, sea $\ell\ge4$ y escojamos un origen interior $s_*=r\ell$ para el perfil de Charlier de $r$ filas. Se permite cambiar $r$ en un entero acotado, usando en ese caso su tiempo característico exacto. Escribimos $s_m=\sqrt\ell\,m^{1/3}$, $w_m=s_m^2$, $b=1+1/\sqrt\ell$ y $g_r(t)=t+2\sqrt{rt}$. Sean $x=\log(e/\varepsilon)$, $l=\varepsilon^2w_m\ge1$, $0<\varepsilon\le1/2$. Trabajamos con $\varepsilon\ge m^{-1/3}$ y $R\le Cx^{C_0}$, de modo que $Rw_m=o(r\ell)$ para $m$ grande. Para cada $A$ fijo, con probabilidad $1-O_{A,\delta}(\varepsilon^A)$, en cada una de las celdas $I$ de longitud $l$ que intersectan el corredor $[s_*-Rw_m,s_*+Rw_m]$ se cumple

<a id="eq-mf"></a>

$$
\max_{i=1,2}\sup_{u,v\in I}
 |X_i(v)-X_i(u)-b(v-u)|\le C_{A,\delta}\sqrt l\,x^{C_1}.
 \tag{MF}
$$

Puede usarse un número fijo de traslaciones de la rejilla o de múltiplos fijos del largo de las celdas. La potencia $C_1$ sólo tiene que dominar la escogida para $R$. La demostración también da (MF) para las primeras tres líneas si se necesitan. Se aplica del mismo modo al sufijo en su propio tiempo creciente.

**Colas en los extremos de una secante macroscópica.**

En un punto determinista $t\asymp r\ell$, la brecha entre partículas consecutivas de índices fijos $j,j+1$ tiene una masa logcóncava en los enteros positivos. Para $j=1$ esto se sigue de [M, Lema 5.5]: $p_a=a^2c_a$ con $c_a$ logcóncava. Para $j=2$ se repite la misma marginalización MTP$_2$, retirando el factor $(v_2-v_3)^2$ y conservando el indicador $v_2>v_3$. La cola $T_a=\sum_{h\ge a}p_h$ es logcóncava: como los cocientes $p_{h+1}/p_h$ decrecen, $T_a/p_a =1+\sum_{j\ge1}p_{a+j}/p_a$ decrece en $a$ y $T_{a+1}/T_a=1-p_a/T_a$ también decrece. La convergencia conjunta de un número fijo de líneas en [DNV, Cor. 6.5] da $T_{\lceil C s_m\rceil}\le1/2$ para una constante uniforme en esta región. En efecto la escala $\widehat\sigma(t,r)=\sqrt t\,r^{-1/6}(1+\sqrt{r/t})^{2/3}$ es comparable con $s_m$ y toda sucesión $r\to\infty$, $t\asymp r\ell$ entra en dicho corolario. Por logconcavidad y $T_1=1$ resulta $T_{\lceil h s_m\rceil}\le C e^{-ch}$, $h\ge1$. Para $G_k=\sum_{i=1}^k X_i$, $k\le3$, esto y las colas puntuales de [M, Lema 14.13] implican

$$
\Pr\left(\left|G_k(t)-k g_r(t)-c_{k,r}\right|
                          >C h s_m\right)\le C e^{-ch},\quad h\ge1,
 \tag{MF1}
$$

con una constante determinista $c_{k,r}$ para la convención de la escalera. Por ejemplo, con partículas estrictas y $X_1=\lambda_1+r-1$ se puede tomar $c_{k,r}=k(r-1)$, pues $G_k-k X_1$ es una suma ponderada de las primeras brechas. La constante desaparece en toda secante.

**Conteo agregado en dos mitades.**

En un intervalo determinista $[a,b]$ fijamos las puntas de las primeras $k$ partículas, su exterior y el piso dado por la siguiente línea. La propiedad de Gibbs se deduce de la transición de Karlin–McGregor, pues los factores terminales de la transformada de Doob son constantes entre las puntas fijadas. Antes de imponer las restricciones se tienen $k$ puentes de Poisson independientes con números fijados de saltos. Si hay $n$ saltos en total, sus tiempos agregados son los estadísticos de orden de $n$ uniformes y la palabra de etiquetas que les asigna las $k$ líneas es independiente de esos tiempos. El orden estricto entre las primeras $k$ líneas es una condición de la palabra y sus alturas iniciales.

Fijemos una palabra que cumpla dicho orden. Para obtener los tiempos de sus saltos se toman dos listas independientes de $n$ tiempos uniformes en las respectivas mitades del intervalo, en orden de generación. Se elige un entero $j\sim\operatorname{Bin}(n,1/2)$, se usan las primeras $j$ posiciones de la lista izquierda y las primeras $n-j$ de la derecha, se ordenan los tiempos elegidos y después se les asigna la palabra fijada. Cuando $j$ aumenta en uno, para cada instante aumenta o se conserva el número de letras ya leídas, pues se sustituye un tiempo derecho por otro izquierdo. Por tanto aumenta o se conserva la altura de *cada* línea en ese instante, incluso si se modifica la correspondencia entre algunos tiempos y sus etiquetas. Para listas y palabra fijas la condición de estar por encima del piso trunca $j$ por abajo. La mezcla de las binomiales así truncadas domina $\operatorname{Bin}(n,1/2)$ en el orden estocástico. Si $K$ es el incremento de $G_k$ en la primera mitad, Hoeffding da, para $h\ge1$ y cualquier $A'>0$, una constante $c_{A'}$ tal que

$$
\mathbb{P}\{ K<n/2-c_{A'}\sqrt{nh}\mid
                   \text{puntas, exterior, piso}\}
                \le C e^{-A'h}.
$$

Para $n=0$ se interpreta directamente. La estimación conserva su constante aun si es muy pequeña la probabilidad de aceptar el piso.

**Un único intervalo de longitud $a$.**

Aplicamos la comparación binomial anterior sucesivamente sobre un intervalo determinista $J$ de longitud $0<a\le l$, duplicándolo hacia la izquierda para la cota superior y hacia la derecha para la inferior. En cada duplicación, condicionados los extremos, el esqueleto de las etiquetas de las $k$ líneas y los datos exteriores, el piso domina estocásticamente la repartición binomial libre del total $N$ entre las dos mitades en el sentido de aumentar la cuenta izquierda. La cota inferior de esa cuenta por $N/2-C\sqrt{Nh}$ falla con probabilidad $\le e^{-ch}$. Para las raíces de las pendientes el error de una duplicación a longitud $a'$ es $C\sqrt{h/a'}$. Paramos a longitud entre $\ell r^{2/3}$ y $2\ell r^{2/3}$, o directamente en el intervalo inicial si ya es comparable con esa longitud. Las puntas quedan en el corredor ensanchado en $O_\delta(w_m)$. Por (MF1), la secante de llegada difiere de $kb$ en $O_\delta((h+1+R)/s_m)$. Aquí intervienen $|g'_r(t)-b|\le C_\delta(1+R)/s_m$ y $|g''_r(t)|\le C_\delta/(\ell^{3/2}m)$. Si $h\le s_m$ y $R\le s_m$ las pendientes gruesas son acotadas. Al sumar geométricamente los errores de las raíces y volver a elevar al cuadrado se obtiene

$$
\left|G_k(\sup J)-G_k(\inf J)-kba\right|
 \le C_\delta\left(\sqrt{ah}+h+
                     \frac{a}{s_m}(h+1+R)\right). \tag{MF2}
$$

El costo del evento excepcional es a lo sumo $C_\delta(1+\log_+(w_m/a))e^{-ch}$, por el número de duplicaciones y las dos cotas de punta. En el paso del intervalo grueso a la raíz de su pendiente se puede usar que $kb\ge1$ así como la cota superior determinista de la secante en el evento bueno.

**Todas las posiciones dentro de las celdas.**

Para cada $j\ge0$ consideramos las $2^j$ partes diádicas de cada celda y usamos en (MF2) $a_j=l2^{-j}$ y $h_j=C_A(x+j+1)$. Paramos en el primer $j=J$ con $a_J\le h_J$. Como $J\le C+\log_2(2+l)$ y $l\le s_m^2$, para $m$ grande todos los $h_j$ usados son $O_A(\log(2+s_m)+x)\le s_m$. También $R\le s_m$ por el rango de $\varepsilon$. La unión de los fallos tiene costo

$$
C\sum_{j\ge0}(1+R/\varepsilon^2)2^j
             (1+x+j)e^{-c C_A(x+j+1)}
      \le C_{A,\delta}\varepsilon^A,
$$

al aumentar $C_A$. Para un punto de la celda sumamos sobre su rama de la subdivisión desde el extremo izquierdo. Se usa a lo sumo un incremento de cada nivel. Mientras $j<J$, $h_j< a_j$ y los dos primeros términos de (MF2) suman $O_A(\sqrt{l(x+1)})$. El tercero, sumado en todos los niveles, cuesta $O_A((l/s_m)(x+R+1))$. En el último resto se usa monotonía de $G_k$: se puede pagar la variación de la subcelda completa más $kba_J$. Por (MF2) este costo es $O_A(x+1+\log(2+l))$. Dado que $l\ge1$, $\log(2+l)\le C\sqrt l$, y $l/s_m=\varepsilon\sqrt l$, la suma queda dentro del lado derecho de (MF). La resta $X_i=G_i-G_{i-1}$ y la desigualdad triangular para dos puntos cualesquiera concluyen la prueba. Las comparaciones de este argumento usan el presupuesto $x=\log(e/\varepsilon)$ incluso si $m$ o $\ell$ son mucho mayores que una potencia de $1/\varepsilon$.

<a id="sec-3"></a>

## 3. De un déficit en una caja a un error de altura

En el resto de la nota $m$ denota la altura de un bloque local, $m\asymp\ell^{1+\alpha}$ y $q=m/\ell$. En el enlace se utiliza su pendiente efectiva comparable a $\ell$. Escribimos $D=\sqrt\ell$, $\Lambda=\log(2+m^2\ell)$ y

$$
\frac Q\sigma=\ell^{\xi+o(1)},\qquad
 \xi=\frac{13a-9}{6(1-a)},\qquad
 \alpha=\frac3{16},\quad c=\frac5{32}.
$$

En una caja con extremos deterministas, $P$ es el peso libre y $K_J$ el mejor peso que recoge al menos una marca en cada fila central de $J$. Si tal cadena no existe, $K_J=-\infty$. Con una tolerancia relativa $u$ se recorta una fracción $v\asymp u$ de las filas en cada extremo. La cota que se utilizará, uniforme en $u_0=\ell^{-\xi-\zeta}\le u\le u_*$ con $u_*$ fijo pequeño, es

$$
\Pr\{P-K_J<(\kappa-Cu)q\}
 \le C\Lambda^C\big[\ell^{-\alpha}u^{-2}+\ell^{-c}u^{-1}\big].
 \tag{3a}
$$

Se demuestra en (CU)–(KE). El exponente $\alpha$ procede de un segundo momento; el exponente $c$ es el del número esperado de centros que hay que descartar. Se mantendrá la distinta dependencia de la tolerancia.

**Notación de [T] que se usa a continuación.**

(CC2) acota la fracción media de saltos sin blindaje de longitud $H$ por $C\Lambda^C(H/D+m^{-1/3})$. (CM) es el test de Mecke con $\tanh(Y/(uq))$ para la suma centrada $Y$ de puntajes locales. (CT2) cobra el costo de los centros bien anclados en arcos distintos del camino. (RT2) acota la fracción de centros con retorno entre $T$ y $2H_1$, a umbral $b$, por $C[(b+1)/\sqrt T+\sqrt{\ell/H_1}+(b+1)/D]$ sobre los datos exteriores (RT1). Después de $2H_1$, (DG1)–(DG2) y la reflexión (P7) de [L] dan una fracción $O(\Lambda^C D/\sqrt{H_1})$ cuando $b=o(D)$. (B) es la cota de tres brazos en un borde de caja que se usa en (RG1), el lema de transferencia a extremos de rejilla. (ER) localiza el camino de déficit $O(s_h)$, a distancia $h$ de uno de sus extremos, en un intervalo de radio $O(\Lambda w_h)$ alrededor de su recta; (Q) controla la suma de $\min(d_i^2,m^{1/3}|d_i|)$ en los enlaces competitivos.

<a id="sec-4"></a>

## 4. Estimación unilateral del número de saltos

En la notación de (CC1), sean $m\asymp\ell^{19/16}$, $q=m/\ell\asymp\ell^{3/16}$, $D=\sqrt\ell$, $p=(1+D)^{-2}$ y $n=\lfloor\ell^{1/16}\rfloor$. Para $v\asymp u$, $\ell^{-\xi-\zeta}\le u\le u_*$, $0<\xi+\zeta<1/32$, se tiene

$$
\Pr\{C_J<(1-2v-Cu)q\}
 \le C\Lambda^C\left(q^{-1}u^{-2}
          +n^2m^{-1/3}u^{-1}\right)+O(\ell^{-10}).
 \tag{CU}
$$

Aquí se conserva la estimación de la media $\mathbb{E} C_J\le Cq$ y la cota (CC2) para las banderas físicas. La cota de primer momento en (CU) tiene $n^2m^{-1/3}=O(\ell^{-13/48})$.

Se trabaja primero en la ventana temporal determinista $[2vt,(1-2v)t]$, que sólo contiene filas de $mJ$ en los hits admisibles, salvo el fallo de localización de (CC1). Su fracción $1-4v$ difiere de $1-2v$ en $O(u)$. Denotemos el conteo allí por $C$. El compensador completo de los saltos de desplazamiento dos es $\Gamma_2$, y la martingala $C-\Gamma_2$ tiene segunda media $\mathbb{E} C$. Esta última es $O(q)$ uniformemente. Para comprobar esta estimación bruta usamos una fibra auxiliar distinta de longitud $n_{\mathrm{p}}=\lceil C\Lambda^2\rceil$. En la regular, el peso condicional del salto es $O(p^2)$ y la masa de todos los pivotes ordinarios es $O(t)$. Los dos tramos irregulares de [U, sec. 1] y (CC1), según $g\ge D$ o $g<D$, dan en total $O(q\Lambda^C n_{\mathrm{p}}^7 m^{-1/3})=o(q)$ con esa fibra. Las mismas cotas sirven para la ventana que encierra el conteo $C_J$ por arriba y para el recorte móvil, pues ya incorporan $\sum_h|\mathcal{W}_h|/r_*\le C\ell m^{2/3}\Lambda^C$. La estimación de $\mathbb{E}C$ no usa la fibra grande $n$.

Volvemos a la fibra de longitud $n$. Sea $G$ su evento exterior de tubos y pendientes regulares y $S$ la probabilidad de los cuatro ceros iniciales condicionada al pivote y al exterior. Sobre $G$ vale $S\ge p^2(1-\varepsilon_n)$ con $\varepsilon_n\le C\Lambda^C/\sqrt n=o(u)$, por (CC1). El número de filas disponible $r_*\ge c v m$ verifica $n\ll r_*^{1/6}$, $n\Lambda^C\ll\min(D,\sqrt{r_*})$ y $n^3/D^2=o(1)$. La localización gruesa utilizada para el recorte conserva margen, pues $Dm v^2\gg(D\sqrt m+m)\Lambda^C$. Así las comparaciones estacionarias y de las dos composiciones en (CC1) dan estas cotas uniformemente para $m\asymp\ell^{19/16}$.

Escribamos $\Gamma_{2,G}$ para la contribución del flujo de aristas con exterior $G$ al compensador $\Gamma_2$. Es una proyección de flujo positivo y $\Gamma_2\ge\Gamma_{2,G}$ en cada realización. Sea $\Gamma_*[w]$ la proyección sobre el estado del pivote ordinario del flujo que lleva peso $w$ antes de proyectar. Es un operador lineal positivo, y $\Gamma_*[1]=\Gamma_*$ es el compensador de todos los pivotes ordinarios en la ventana. El transporte de las dos aristas de [U, sec. 1] se aplica sólo a $\Gamma_{2,G}$. Su energía es $O(\mathbb{E}C)=O(q)$ porque $0\le w_{2,G}\le w_2\le w_*$. El centrado sucesivo en una fibra inicial de tamaño $50$ y en la fibra de $n$ tiene energía $O(q+qn^3/D^2)$, exactamente como en [U, sec. 2] y (CC1). El evento $G$ es exterior para ambas fibras y el test transportado es el de la etiqueta ordinaria. Por la desigualdad temporal,

$$
\Gamma_{2,G}=\Gamma_*[\mathbf{1}_G S]+Z_1,
       \qquad \|Z_1\|_2\le C\sqrt q.
$$

Este paso usa el compensador y la energía de un flujo restringido; la única martingala de conteo de desplazamiento dos es la del conteo completo.

Por la cota inferior en $G$ y la positividad de $\Gamma_*[\cdot]$,

$$
C\ge Z+(1-\varepsilon_n)p^2\Gamma_*
                    - p^2\Gamma_*[\mathbf{1}_{G^c}],
 \qquad \|Z\|_2\le C\sqrt q .
$$

El último término positivo tiene esperanza $p^2\int\nu_s(G^c)\,ds\le Cq\Lambda^Cn^2m^{-1/3}$ por la estimación del tubo de pivotes ordinarios de [2, (6)] usada en (CC1). El control del flujo de saltos de dos filas en esas fibras, que sí requeriría una cota superior sobre su peso, no aparece en esta desigualdad. La comparación del compensador de todos los pivotes con los hits ordinarios y con la forma da $p^2\Gamma_*\ge (1-4v)q-Cq\ell^{-1/2}\Lambda^C+Z_0$ fuera del fallo de localización y de forma, con $\|Z_0\|_2\le C\sqrt q$, como en (CC1). Chebyshev en $Z,Z_0$ y Markov en el término de tubos irregulares prueban (CU). La fibra auxiliar para (CC2) sigue siendo polilogarítmica. Para el empalme con (CM) bastan esta primera media y el piso unilateral (CU), ya que $\bar f\ge0$.

<a id="sec-5"></a>

## 5. Anclas centradas y sesgo del mínimo truncado

**Cancelación en el núcleo terminal.**

Se usan las notaciones y la identidad exacta [S, (A4)]. Sean $T,H$ de orden polinómico en $\ell$, $T\le H/\Lambda^{8}$, $|n-H|+|n'-H|\le C\sqrt{H\Lambda}$, $n\ge n'$ y $0\le b'\le n-n'$. Sobre una trayectoria viva hasta $T$, con $x=P_T,y=Q_T$, $i+j=x-y$, imponemos $|x-T|+|y-T|+i+j\le C_A\sqrt{T\Lambda}$. En todo este párrafo se toma $T\ge\Lambda^3$. La densidad del puente terminal dado $n,n',I_H=b'$ sobre $[0,T]$, respecto de la ley $h$, es en esas trayectorias

<a id="eq-ka"></a>

$$
1+O_A\big(\Lambda\sqrt{T/H}+(1+T)\Lambda/H\big)+O_A(\ell^{-A}).
 \tag{KA}
$$

Las constantes son uniformes en $b'$ y ambos extremos dentro del rango indicado. El exponente de la cola excepcional del dato intermedio se puede prescribir aumentando $C_A$.

Para demostrarlo escribamos $G=H-T$, $v=z-y\mathbf{1}$, y $d_+,d_-$ para las dimensiones ordinarias de los Schur de formas $\lambda^+=(i+j,i,0)$ y $\lambda^-=(i+j-1,i-1,0)$. Si $i=0$ se toma $d_-=0$. El argumento de [S] restringe $z_3$ a $[H-C'_A\sqrt{H\Lambda},n']$, con error relativo $O_A(\ell^{-A})$ y $z_1=n+2,\ z_2=n'+b'+1$. En esta región los tres $v_k/G$ son $1+O_A(\sqrt{\Lambda/H})$ y $\mathcal{P}_y=(H/G)^3\prod_k p_G(v_k)/p_H(z_k) =1+O_A(\Lambda\sqrt{T/H}+T\Lambda/H)$ por Stirling como en [S]. Para un tableau semiestándar, el factor de una caja de columna $c$, fila $r$ y entrada $e\in\{1,2,3\}$ en el Schur factorial es $v_e-(e+c-r-1)$. Después de dividir cada factor por $G$, el producto en cualquiera de los tableaux es $1+O_A(\Lambda\sqrt{T/H}+T\Lambda/H)$, porque hay $O_A(\sqrt{T\Lambda})$ factores, cada uno con error $O_A(\sqrt{\Lambda/H}+\sqrt{T\Lambda}/H)$. El mismo razonamiento vale con $v-\mathbf{1}$ para la otra forma.

Lo que evita multiplicar este error por $i$ es la siguiente cancelación a nivel de tableaux. Se inyectan los tableaux de $\lambda^-$ en los de $\lambda^+$ anteponiendo la columna $(1,2)$. Su imagen son exactamente los tableaux con primera columna $(1,2)$. Los factores de las cajas antiguas en $v$ son exactamente los mismos que en el tableau original en $v-\mathbf{1}$, dado que su columna ha aumentado en uno. Las dos cajas añadidas dan $v_1v_2/G^2$. El término negativo en (A4) usa las masas con traslación $y+1$; su cociente respecto a las de $y$ es exactamente $v_1v_2v_3/G^3$. Si $\mathcal{W}_-$ denota el Schur factorial de $\lambda^-$ en $v-\mathbf{1}$ normalizado por $G^{|\lambda^-|}$ y $\mathcal{W}_{\mathrm{c}}$ la suma normalizada de los tableaux no pertenecientes a la imagen, la diferencia de los dos términos de (A4) es exactamente

$$
\mathcal{P}_y\left[\mathcal{W}_{\mathrm{c}}
       +\frac{v_1v_2}{G^2}\left(1-\frac{v_3}{G}\right)\mathcal{W}_-\right].
$$

La primera suma tiene $d_+-d_-=h(i,j)/2$ términos. La segunda tiene $d_-$ y $d_-/(d_+-d_-)\le i$. Por tanto su contribución relativa es $O_A(i\sqrt{\Lambda/H})=O_A(\Lambda\sqrt{T/H})$. Esto prueba (KA) después de promediar con los pesos positivos del denominador.

Para retirar el corte de $z_3$ se usa la demostración de [S] sin cambios: los factores absolutos de los tableaux son $\le 1+C(\sqrt{\Lambda/H}+\sqrt{T\Lambda}/H)$ y sus productos están acotados. El término con $z_3^*=\min(n',\lfloor H\rfloor)$ da al denominador $K_H^{b'}(o;n,n')$ una cota inferior $\ell^{-C}$ por Stirling y $\Delta(z)\ge1$; esta constante depende del corte de los totales y es uniforme en $b'$. La cola Poisson en $z_3$ en la fórmula de [S] gana cualquier potencia aumentando $C'_A$. El mismo denominador da un control por ambos lados de la excepción en $x,y$: antes de condicionar, ambos son Poisson de media $T$, y el peso de la excepción tras el condicionamiento es a lo sumo el de esa cola dividido por $K_H^{b'}(o;n,n')$. Bajo $h$ se multiplica la cola por una densidad de crecimiento polinómico, como en [S]. Así ambas leyes dan $O_A(\ell^{-A})$ a los complementos del dato intermedio típico aumentando $C_A$. Sólo esta conclusión bilateral se usa en la estimación del sesgo que sigue.

**El sesgo condicional del puntaje.**

Denotemos por $f_t$ el mínimo truncado en $B_{\mathrm{loc}}=C_1\Lambda$ de los dos puntajes hasta tiempo $t$, incluyendo, si se usa la convención de [S], el indicador de primera marca futura hasta $t$. Sea $T_s\ge\Lambda^3$ el horizonte del puntaje, con $H\ge T_s\Lambda^{8}$. Para cualesquiera dos fibras terminales buenas de [L,S], uniformemente en sus estados y totales,

<a id="eq-kb"></a>

$$
\left|\mathbb{E}_{\mathrm{fibra}} f_{T_s}
             -\mathbb{E}_{h\otimes h} f_{T_s}\right|
       \le C\Lambda^C H^{-1/2}+O_A(\ell^{-A}). \tag{KB}
$$

Se toma $t_0=\lceil\Lambda^3\rceil$ y se subdivide desde $t_0$ hasta $T_s$ doblando $t$ y truncando el último paso. Para la media de $f_{t_0}$ bastan (KA) y la cota $B_{\mathrm{loc}}$. En los dos lados la densidad producto en las trayectorias típicas hasta $t'\in[t,2t]$ tiene error $O(\Lambda^C\sqrt{t/H})$. Bajo $h\otimes h$, el puntaje sólo cambia desde $t$ hasta $t'$ si se visita $J\le B_{\mathrm{loc}}$ después de $t$ en uno de los lados, o si aún no ha aparecido la primera marca. La estimación de ruina de [L, sección del costo] y la cota de primera marca de [S] dan

$$
\mathbb{P}_{h\otimes h}(f_{t'}\ne f_t)
        \le C(B_{\mathrm{loc}}+1)/\sqrt t+C(1+t)^C e^{-c t}.
$$

Por tanto el error al transferir la media de $f_{t'}-f_t$ es a lo sumo $C\Lambda^C/\sqrt H +O_A(\ell^{-A})$, usando el control bilateral de los complementos típicos. Hay $O(\Lambda)$ niveles. Sumando resulta (KB). La variación de $f_t$ y la prueba de (KB) conciernen al producto de las dos fibras; no se está reemplazando el error de variación total para un test arbitrario en $[0,T_s]$ por la cota menor (KB).

**Las anclas largas sólo requieren huecos centrados.**

Mantenemos los blindajes ordinarios sobre $H$ para B1 y el cálculo del puntaje de tres relojes. Para demostrar que una cadena $\gamma$ de déficit total $\le b$ que visita la fila $r=h+1$ en $[s-T_l,s+T_l]$ comparte los flancos de [L, (D1)], definamos $a=s-2T_l$ y $t_+=s+T_l$. Basta, en el lado del pasado, que

$$
A_h(a) > b+\sup_{a\le z\le t_+}
              \{A_{h-1}(z)-N_h(a,z]\}. \tag{KC}
$$

En efecto, si $\gamma$ no recogió una marca de $h$ antes de $a$ y $t$ es su primera marca en $r$, el peso anterior a esa marca está acotado por $\sup_{a\le z\le t}[A_{h-1}(z)+N_h(z,t]]$, con un error de borde a lo sumo uno, que se absorbe añadiendo dos al margen de (KC). Se toma $z=a$ si $\gamma$ dejó las filas inferiores antes de $a$, y $z=t$ si nunca se usó $h$. En el resto de los casos se toma su paso a $h$. Sustituir ese prefijo por un óptimo hasta $a$ en $h$ y después todas las marcas de $h$ hasta $t$ ganaría más de $b$, contradiciendo el máximo libre. Por la misma razón la canónica ha tomado una marca en $h$ antes de $a$, aplicando el argumento a su último tramo en $h$ antes de $s$ y su primera marca en $h+2$ en $s$. La reflexión da la ancla futura. Todas las visitas a $r$ están en $[s-T_l,s+T_l]$ cuando no ocurre el retorno de umbral $b$ desde $T_l$, como en (CT2). La maximalidad y los conteos simultáneos de los flancos dan entonces marcas comunes, y la demostración de (CT2) por arcos distintos sigue vigente.

Para garantizar (KC), en el salto se pide sólo

$$
A_h(s)-A_{h-1}(s)>b+C_A
      \{\sqrt{T_l\Lambda}+T_l/D+\Lambda\},
$$

y la desigualdad reflejada para el futuro. En efecto, fuera de $O_A(\ell^{-A})$ simultáneamente, para cualquier $z\in[a,t_+]$ los incrementos de $A_h,A_{h-1}$ respecto de su pendiente uno en los intervalos de longitud $\le3T_l$ cuestan $O_A(\sqrt{T_l\Lambda}+T_l/D+\Lambda)$ por [C, regularidad extendida]. Los del reloj físico $N_h$ tienen el mismo control sin $T_l/D$. En (KC) las duraciones se cancelan. Para la fila inicial de la canónica en el salto, que incluye una marca de Mecke en el futuro inmediato, las convenciones laterales añaden a lo sumo una unidad. Al contar estas dos banderas se aplica el cociente de composiciones de [S, prueba de (A2')] con umbral $g=b+C_A(\sqrt{T_l\Lambda}+T_l/D+\Lambda)+3$. En fibras de longitud $n_{\mathrm{bl}}=\lceil C\Lambda^2\rceil$ se pierde en media a lo sumo $Cq\Lambda^C(g/D+m^{-1/3})$, por la misma prueba que (CC2). Estas banderas se descuentan en primer momento. El test de concentración sólo emplea los blindajes exteriores ordinarios sobre $H$ y no condiciona al suceso (KC).

**Escalas microscópicas y probabilidad de pérdida.**

Para la caja determinista empleamos las escalas, con redondeo a enteros,

$$
\begin{gathered}
 \alpha=3/16,\qquad c=5/32,\qquad
 q\asymp\ell^\alpha,\quad m\asymp\ell^{19/16},\\
 T_s=\ell^{5/16},\quad H=\lceil T_s\Lambda^{10}\rceil,\quad
 T_l=\ell^{11/16},\quad H_1=\ell^{21/16}.
 \end{gathered}\tag{KD}
$$

Tomamos $H_0=2H_1$, $U=\ell^{4/3}$ y $b=\lceil2(1+\kappa_\infty)q\rceil$. El error de segundo momento en el conteo inferior (CU) y en el test de concentración (CM) es $O(\Lambda^C\ell^{-\alpha}u^{-2})$. En (CU), $n=\lfloor\ell^{1/16}\rfloor$ da sesgo $O(\Lambda^C\ell^{-1/32})$, admisible para $\xi+\zeta<1/32$. La masa relativa de pivotes no retenidos es $O(\Lambda^C n^2m^{-1/3})=O(\Lambda^C\ell^{-13/48})$. Se mantiene $n_{\mathrm{bl}}=\lceil C\Lambda^2\rceil$ en (CC2).

En el término de media de (CM), retirados los cinco centros próximos, el test exterior es acotado por uno. Se aplica (KB) a la media del puntaje en cada fibra buena. Su error es $O(\Lambda^C H^{-1/2})=O(\Lambda^C\ell^{-c})$. El sesgo en la dirección inferior entre la media límite del puntaje y $\kappa_\infty$ cuesta $O(\ell^{-1})$ al aumentar el corte $B_{\mathrm{loc}}=C_1\Lambda$. Los blindajes ordinarios sobre $H$ se pierden en proporción $O(\Lambda^C H/D)=O(\Lambda^C\ell^{-3/16})$. Las anclas largas (KC) se pierden en proporción $O(\Lambda^C (g/D+m^{-1/3}))=O(\Lambda^C\ell^{-c})$: la parte dominante es $\sqrt{T_l}/D=\ell^{-5/32}$. En (RT2) y su continuación después de $H_1$ el nivel largo da $(b+1)/\sqrt{T_l}=O(\ell^{-c})$, $\sqrt{\ell/H_0}=O(\ell^{-c})$ y $(b+1)/D=O(\ell^{-5/16})$. En la banda corta se paga $(B_{\mathrm{loc}}+1)/\sqrt{T_s}=O(\Lambda\ell^{-c})$. Cada centro descartado por cualquiera de estas condiciones retira a lo sumo $B_{\mathrm{loc}}$ de la suma de (CT2); Markov para la masa de esos centros cuesta $u^{-1}$.

La sección siguiente verifica el insumo global de (RT1) y la continuación en estas escalas.

Sea $D_J=P-K_J$, con recorte de fracción $v\asymp u$ en ambos extremos. Sumando (CU), (CM), (CT2) y la excepción global se obtiene, uniformemente en $\ell^{-\xi-\zeta}\le u\le u_*$,

$$
\mathbb{P}\{D_J<(\kappa_\infty-Cu)q\}
 \le C\Lambda^C
       \big(\ell^{-3/16}u^{-2}+\ell^{-5/32}u^{-1}\big).
 \tag{KE}
$$

Las constantes son uniformes para pendientes de caja comparables. La distinción de potencias de $u$ en (KE) conserva el costo real de cada uno de los dos tipos de estimación al integrar por niveles.

<a id="sec-6"></a>

## 6. Datos exteriores con un recorte que se acerca al borde

Para aclarar la uniformidad utilizada en (KE), fijemos $d=1/32$, $p_0=4/25$, $p_{\mathrm{w}}=17/100$, $\gamma=7/50$ y $U=\ell^{133/100}$. Si $\xi+\zeta<1/32$ y $v\asymp u\ge c\ell^{-\xi-\zeta}$, entonces $r_*=\min(r,m-r)\ge vm-O(1)\gg m^{1-d}$ para las filas consideradas.

**Pendientes de los puentes.**

Por la localización de celdas de [T, §7] y [U, (S1)], salvo probabilidad $O_A(m^{-A})$ todos los cruces están en el corredor $|z-r\ell|\le C_A\Lambda w_m$. Esta versión para filas próximas al borde se obtiene partiendo primero en trozos de anchura $\min(w_r,w_{m-r})$: a distancia $jw_m$ ambas caras están a distancia de al menos $c j w_m/w_{r_*}$ celdas en la cara corta, y $cj$ en la larga. La unión de los tests de celda es polinómica y $j>C_A\Lambda$ absorbe ese factor. El mismo corredor ampliado contiene las ventanas de radio $4U$. Para un perfil de $j\ge m^{1-d}/2$ filas, las dos tasas estacionarias $1+(1\pm a_m)/D$, $a_m=C_A\Lambda m^{-1/3+d}$, encierran sus incrementos en ese corredor, salvo probabilidad $O(e^{-c j a_m^3})$ por la comparación de salidas N5 usada en [T, (TT)]. La tasa superior se compara en el extremo izquierdo y la inferior en el derecho. Burke, Chernoff y una unión sobre los intervalos con extremos enteros dan para los incrementos físicos sobre cualquier subintervalo de longitud $h\le4U$

$$
|\Delta X-(1+1/D)h|
       \le C_A(\sqrt{h\Lambda}+\Lambda+(a_m/D)h).
$$

La monotonía permite las puntas móviles; el sufijo se lee hacia atrás. Como $(a_m/D)\sqrt U=o(1)$, para $H_1\le B\le U$ ambos totales son $(1+1/D)B+O(\sqrt{B\Lambda})$. El error es $o(B/D)$ porque $H_1/\ell$ crece como potencia. Su orden lo determina el máximo de la suma de perfiles. Así $n,n'$ satisfacen las dos condiciones de (RT1).

**Distancia a la segunda línea.**

El argumento de dos brazos de [T, §7] usa dos cadenas globales que no comparten marcas hasta el corte $r\ge m^{1-d}$, cada una con déficit $o(s_{h_0})$, $h_0=\lfloor m^{1-3p_0}\rfloor$. Su probabilidad es $O(m^{-\gamma})$ para $\gamma<p_0-d/3$; se aplica asimismo al corte reflejado. Para comprobar el presupuesto, una brecha $\le g_*=m^{-p_{\mathrm{w}}}s_m$ en una vecindad de radio $2U$ de un cruce óptimo da dos prefijos disjuntos que se prolongan por el mismo sufijo. Su déficit individual está acotado por $g_*+O(\sqrt{U\Lambda}+\Lambda)$ por la cancelación de pendientes anterior. Ahora

$$
\frac{133}{200}<
    \frac12+\frac{19}{16}\left(\frac13-p_{\mathrm{w}}\right),
 \qquad p_0<p_{\mathrm{w}},\qquad
 \gamma<p_0-d/3,\qquad (19/16)\gamma=133/800>5/32.
$$

Así el presupuesto es $o(s_{h_0})$. Se paga un solo fallo global $O(m^{-\gamma})$, sin sumar en las filas. En una fila efectivamente omitida un máximo privado se prolonga a un máximo del rectángulo original; se aplica el resultado a las dos fronteras que la rodean. Las mismas estimaciones valen marginalmente si se borra una fila fija antes de la prueba. La inclinación se calcula entonces en $(m-1)$ filas.

En una ventana $B\in[H_1,U]$ cada cuerda queda a distancia $g_*/2$ de su pared por el control anterior de las oscilaciones. Dos puentes libres con los mismos totales se alejan de sus cuerdas más de $g_*/4$ con probabilidad $O(\exp(-c g_*^2/B))$ por la desigualdad del puente empírico. Imponer su orden previo cuesta un factor a lo sumo $O(B+1)$ por el escrutinio de [M, Lema 7.1]. Así la aceptación de paredes en (RT1) es al menos $1/2$ y $4H_0\Lambda^6<U$. En la desintegración por fila se conservan sólo las pendientes, los totales y las distancias de *las cuerdas* a las paredes: estas tres condiciones son exteriores. Se añade el fallo del evento global una sola vez al estimar la probabilidad de caja.

Por último, (DG) de [T] admite la distancia $H_1$ con $d$ como arriba: escribiendo $H_1\asymp w_m m^{-2p}$ da $p=1/3-(5/16)/(2(19/16))=23/114>d$. El fallo en la fila borrada es $O(\Lambda^C(D\Lambda+b)/\sqrt{H_1})$, con $b=O(q)=o(D)$, y está en $\mathcal{D}_{H_1}$. Por (M2) y las dos supervivencias cuesta $C/\ell$ veces esa probabilidad en el número esperado de saltos. No se condiciona (M2) al evento global. La continuación determinista (P7) y el servicio (P4) de [L] excluyen el retorno a partir de $2H_1$ fuera de esos fallos. Éste es el insumo exterior invocado al final de (KE).

<a id="sec-7"></a>

## 7. Una rejilla con resoluciones distintas en las dos fronteras

En esta sección las dos fronteras tienen franjas disjuntas de $h=\lfloor vm\rfloor$ filas, donde $v\asymp u$. Se mantiene el parámetro de tres brazos $0<\theta<1/2$. Los ensayos deterministas de extremos admiten una cota $D(u)$ para el fallo a nivel $Cu$.

**Dos primeras resoluciones suficientes.**

Sea $\delta_j=2^{-j}$, $j_0\le j\le j_0+K$, donde $j_0\ge1$ es una constante suficientemente grande para aplicar E2. Equivalentemente renumeramos las resoluciones con $0\le j\le K$, poniendo $\delta_j=2^{-j-j_0}$. Para cada $j$ partimos la celda de entrada en $n_j=O(v^{-2/3}2^j)$ intervalos de longitud a lo sumo $\delta_j w_h$; hacemos lo mismo para la celda de salida. Para cada intervalo elegimos el tubo terminal determinista de (ER), con radio $C_A\Lambda^2$ en unidades de $w_h$. El tubo puede elegirse conociendo sólo el enlace de las celdas, el lado, la posición del intervalo y la pendiente local; contiene los flancos que llegan de cualquiera de los vértices del otro lado, en el suceso de localización que se especifica más abajo.

En el lado inferior sea $B^-_j$ la unión sobre todos esos intervalos $I$ de los sucesos $A_I$ de la sección de transferencia; $B^+_j$ se define análogamente en el superior. Cada vector $(B^-_j)_{j=0}^K$ es medible en la franja de las primeras $h$ filas y el vector $(B^+_j)_{j=0}^K$ en la de las últimas $h$. Las franjas son disjuntas y los tubos son deterministas, por lo que los dos vectores son independientes. Por E2 y la cuenta de intervalos,

$$
\Pr(B^\pm_j)\le M_u 2^{-\theta j}+O_A(\ell^{-A}),
            \qquad M_u=C\Lambda^C v^{-2/3} . \tag{RP1}
$$

El residuo es uniforme para las $K=O(\log\ell)$ resoluciones que usamos: el menor $\lfloor\delta_K^{3/2} h\rfloor$ crece como una potencia y las coberturas terminales tienen multiplicidad polilogarítmica. Cada prueba de brazos se formula para toda la ventana de salida en el borde de la franja, sin condicionar en las geodésicas de flanco que llegan a ella.

Sean $J_\pm$ los menores niveles $j\in[0,K]$ en que $B_j^\pm$ no ocurre, con $J_\pm=K+1$ si todos fallan. Para $j\le K$, $\{J_\pm>j\}\subseteq B_j^\pm$; no hace falta ningún orden entre definiciones a distintas resoluciones. Con $0\le j\le K$, en $\{J_-=j,\ J_-+J_+>K\}$ se necesita $J_+>K-j$, y si $j\ge1$ también $J_->j-1$. La independencia entre bordes, (RP1), la cota del término $j=0$ y el evento $J_->K$ dan

$$
\Pr(J_-+J_+>K)\le C(K+1)M_u^2 2^{-\theta K}+O_A(\ell^{-A}). \tag{RP2}
$$

Se aumentan las potencias de los errores iniciales para absorber los factores polinómicos. Permitir $M_u>1$ en esta cota no causa dificultad.

**Ensayos de extremos.**

Retenemos todas las parejas de niveles $(j,k)$ con $j+k\le K$. En cada pareja se ensayan todos los pares de vértices, unos en la rejilla de entrada a nivel $j$ y otros en la de salida a nivel $k$. La cuenta total es

$$
\sum_{j+k\le K}(n_j+1)(n_k+1)
                  \le C v^{-4/3}(K+1)2^K . \tag{RP3}
$$

Se impone (ER) a las geodésicas de las parejas deterministas de flancos involucradas en estas rejillas; el número es polinómico por (RP3), y los errores siguen siendo $O_A(\ell^{-A})$. En $J_-+J_+\le K$ se aplican los empalmes de (RG1) con las dos resoluciones $J_-,J_+$. La demostración de encuentros usa el orden de los flancos de las dos celdas que contienen $x,y$, sin usar igualdad entre sus longitudes. Como ambos niveles carecen de intervalos con tres brazos, un testigo de déficit bajo se traslada a uno de los pares de vértices ensayados. Esta implicación determinista vale en el evento de localización simultánea. Nunca se condiciona la ley de un déficit de extremos deterministas a la elección de $J_-,J_+$. Se suma la cota determinista sobre la lista determinista de (RP3).

En consecuencia, con el máximo de la pérdida normalizada $[\kappa-(P-K_{\mathrm{int}})/q']_+$ sobre la pareja de celdas, denotado por $U$,

$$
\Pr(U>C u)\le C\Lambda^C v^{-4/3}
          \big[2^{-\theta K}+2^KD(u)\big]
          +O_A(\ell^{-A}). \tag{RP4}
$$

Para $D(u)\to0$ usamos $2^{-K}\asymp D(u)^{1/(1+\theta)}$, verificando en el cierre que $\delta_K^{3/2}h$ crece como potencia. Así la contribución de los vértices y de los dos bordes juntos es $O(\Lambda^C v^{-4/3}D(u)^{\theta/(1+\theta)})$.

<a id="sec-8"></a>

## 8. Desplazamientos de los enlaces que recibe el camino físico

Agrupamos franjas finas consecutivas para estimar los desplazamientos de las que visita un camino de altura competitiva.

**Agrupación de las filas.**

Conservamos $N$ franjas finas de alturas equilibradas $m_i\sim m\asymp\ell^{19/16}$, y agrupamos esas franjas consecutivas en $N'\sim N/b$ grupos equilibrados de $b(1+o(1))$ franjas, donde $b=\lfloor\ell^{1/12}\rfloor$. Las alturas $M_j$ de los grupos son así $\sim M=bm$. Usamos para sus fronteras celdas de anchura $w_M=\ell M^{2/3}$, con centro característico en los mismos cortes de filas que antes. Para los enlaces finos seguimos usando anchura $w_m$. Denotemos $s_j=\sqrt\ell\,j^{1/3}$, $q=m/\ell$.

Sólo importa el evento $E_k\le\kappa Q$. Salvo probabilidad $O_A(\ell^{-A})$, el peso físico es entonces $\ge g-N' s_M$. En efecto, $Q/(N's_M)=O(b^{2/3}q/s_m)=o(1)$, $\sigma\Lambda/(N's_M)=o(1)$ y disponemos de la cola inferior de $L-g$. Usamos (Q) en los grupos con $H=M^{1/3}$ y su presupuesto $D N'$; las alturas comparables $M_j\sim M$ tienen constantes uniformes. El fallo tiene probabilidad $O(e^{-cN'})$. El grupo se descarta si su enlace grueso tiene $|d'_j|>b^{1/3}$. Como $b^{1/3}<M^{1/3}$, hay a lo sumo $O(N' b^{-2/3})$ grupos así.

Si el camino físico recibe peso $Z_j$ en el grupo y el máximo libre entre sus verdaderos cortes es $P_j$, se tiene $P_j-Z_j\ge0$ y $\sum_j(P_j-Z_j)\le E_k$ por concatenación en filas disjuntas. Descartamos también los grupos con $P_j-Z_j>s_m$. Hay a lo sumo $\kappa Q/s_m$ de ellos, incluso si los extremos se han elegido mirando todos los relojes. Por tanto las franjas finas incluidas en los grupos de cualquiera de las dos clases son una fracción

$$
O(b^{-2/3}+b q/s_m)=o(\sigma/Q). \tag{SL1}
$$

En las potencias precedentes $b^{-2/3}=O(\ell^{-1/18})$ y $bq/s_m=O(\ell^{-5/8})$. Se conserva la regla de la franja parcial de la prueba global.

**Incrementos de un camino de déficit reducido en un grupo.**

Demostramos, fuera de otro evento de probabilidad $O_A(\ell^{-A})$, que en todo grupo conservado el itinerario fino cumple

<a id="eq-sl2"></a>

$$
|d_i|\le C_A\Lambda \tag{SL2}
$$

para cada franja $i$ del grupo. No se condiciona en que el grupo haya sido conservado. Damos el argumento uniforme que se aplica a cualquier camino con los dos requisitos anteriores.

Sea $[0,M_j]$ la altura del grupo, $x(0),x(M_j)$ los tiempos de corte y $\lambda=(x(M_j)-x(0))/M_j$. Por los dos errores de celda y el límite del desplazamiento grueso,

$$
|\lambda-\ell|\le C(b^{1/3}+1)w_M/M=O(\ell m^{-1/3}). \tag{SL3}
$$

Escribamos $r$ para la altura de algún corte fino. Simultáneamente para todos ellos,

$$
|x(r)-x(0)-\lambda r|\le C_A\Lambda w_M . \tag{SL4}
$$

Para $0<r\le M_j/64$ aplicamos (ER) con $h=r$ y déficit $s_m\le C s_r$; $r$ es al menos la altura mínima de una franja fina. Las ventanas deterministas de los extremos se toman de anchura $w_M$ en la malla gruesa. Su pendiente de centros es comparable a $\ell$ y difiere de la verdadera en $O(w_M/M)$, lo que contribuye $O(w_M)$ en (SL4). La reflexión da lo mismo si $0<M_j-r\le M_j/64$. Para $r,M_j-r\ge M_j/64$ usamos el lema local de dos franjas (ecuación de la sección de escalas para $F(a,b,c)-F(a,b_*,c)$), ahora con ambas alturas comparables a $M_j$, y con las mismas celdas deterministas de extremos. El punto $b_*$ es la interpolación entre los centros. Como el camino tiene déficit a lo sumo $s_m\le C s_M$, su máximo de dos tramos pasando por $x(r)$ queda a lo sumo $s_m$ por debajo del de referencia. La suma de $Ce^{-ct}$ sobre celdas de $x(r)$ con distancia mayor que $C_A\Lambda w_M$ prueba (SL4). Hay sólo un número polinómico de grupos, cortes finos y parejas de celdas relevantes, pues los tiempos físicos están en $[0,t]$ con $t$ polinómico en $\ell$. En (ER) la reserva $C_A\Lambda$ absorbe tanto $C(1+\log(M_j/r))$ como todas esas uniones. Los dos extremos del grupo satisfacen (SL4) por identidad.

Consideremos ahora una franja fina entre $r$ y $r+m_i$. Si $r\le M_j/2$, tomamos la subcadena desde $r$ hasta $M_j$. Su déficit es $\le s_m$, porque reemplazarla por un óptimo aumentaría en esa misma cantidad el peso del grupo. Sus extremos tienen pendiente $\lambda_r$ con

$$
|\lambda_r-\lambda|\le C_A\Lambda w_M/M
$$

por (SL4) y $M_j-r\ge M_j/2$. Aplicamos (ER) a esta subcadena con $h=m_i$ y altura total $M_j-r$, para obtener $|x(r+m_i)-x(r)-m_i\lambda_r|\le C_A\Lambda w_m$. Para explicitar la uniformidad, cubrimos $x(r)$ y $x(M_j)$ por celdas deterministas de anchura $w_{M_j-r}\asymp w_M$; se ensayan sólo parejas con pendiente de centros en $[\ell/2,2\ell]$, que incluyen al par real por (SL3)–(SL4) con margen. El error al pasar de la pendiente de centros a $\lambda_r$ cuesta $O(m_i w_M/M)=O(b^{-1/3}w_m)$. La probabilidad de fallo vuelve a ser arbitrariamente pequeña en potencia tras unir las celdas, los cortes y los grupos. Si $r>M_j/2$ se usa el borde invertido desde $r+m_i$ a $0$, a distancia $\ge M_j/2$, con la misma prueba. Los errores al volver a la pendiente global son

$$
m_i|\lambda_r-\ell|\le C_A(1+\Lambda b^{-1/3})w_m.
$$

Por tanto cada incremento temporal dista de $m_i\ell$ en $O_A(\Lambda w_m)$. El desplazamiento en índices de las celdas finas tiene además un error a lo sumo dos por redondeo. Esto prueba (SL2).

<a id="sec-9"></a>

## 9. Codificación de los cruces en la pendiente de cada grupo

El módulo de los desplazamientos transversales entre los cortes seleccionados reduce el número de posiciones que pueden ocupar los enlaces marcados.

**Cuerdas a las distancias entre marcas.**

En la agrupación anterior $b=\lfloor\ell^{1/12}\rfloor$, permitimos $m\asymp\ell^{1+\alpha}$ con $\alpha=3/16$. Las dos excepciones de (SL1) siguen siendo $o(\ell^{-1/32})$, pues $q\asymp\ell^{3/16}$, $s_m\asymp\ell^{1/2+19/48}$ y $b^{-2/3}=O(\ell^{-1/18})$. En particular se pueden marcar sólo enlaces de grupos conservados. Para dos fronteras finas $a<c$ del mismo grupo, separadas por $g\ge1$ enlaces finos y por $r$ filas, vale simultáneamente en todo camino relevante de ese grupo,

$$
|x(c)-x(a)-\lambda r|\le C_A\Lambda g^{2/3}w_m . \tag{SA1}
$$

Aquí $\lambda$ es la pendiente real entre los extremos del grupo como en (SL3). Si $r>M_j/256$, esto se deduce de (SL4), pues $w_r\asymp w_M$. Si $r\le M_j/256$ y $a$ está en la primera mitad del grupo, aplicamos (ER) a la subcadena desde $a$ hasta el final, observando su cruce a distancia $h=r$. El déficit de esa subcadena es a lo sumo $s_m\le C s_r$. Su longitud es al menos $M_j/2$, de modo que $h$ es una fracción $\le1/64$. Por (SL4) su pendiente difiere de $\lambda$ en $O(\Lambda w_M/M)$. Al multiplicar por $r$, este último error cuesta $O(\Lambda w_r)$, ya que $(r/M)w_M\le C w_r$. Si $a$ está en la segunda mitad, se invierte la cadena desde $c$ hasta el comienzo del grupo. La uniformidad de (ER) en las parejas de celdas de los dos extremos se obtiene como en (SL2), con unión adicional sobre los pares de cortes finos, que son un número polinómico. Al sustituir $\lambda$ por la pendiente $\lambda_*$ entre los centros de las celdas gruesas de sus cortes también se cumple (SA1), pues $|\lambda-\lambda_*|\le C w_M/M$.

**Número de listas testadas.**

Codificamos en primer lugar, para cada grupo, los dos índices de sus celdas gruesas inicial y final. Codificamos además la celda fina de la entrada del primer enlace marcado que se recoge en cada grupo con marcas. Puede incluirse una celda ficticia en los demás. Todos los tiempos físicos están en $[0,t]$ con $t$ polinómico en $\ell$, por lo que los números de índices posibles en cada una de estas decisiones son $\le\exp(C\Lambda)$. La lista inicial tiene a lo sumo $\exp(C\Lambda N/b)$ posibilidades. Esta cuenta permite cualquier combinación de pendientes entre grupos, y determina la pendiente $\lambda_*$ en cada grupo de la lista. Se hará una unión determinista sobre las posibilidades. Los indicadores de pérdida no se condicionan a que la pendiente o una celda haya sido elegida por la trayectoria física.

Para recoger $j$ enlaces marcados de grupos conservados hay $\binom Nj$ listas de índices finos. Una vez conocidos los extremos de grupo y el primer índice transversal de entrada, el desplazamiento de cada enlace marcado tiene $O(\Lambda)$ posibilidades por (SA1) con $g=1$, alrededor del desplazamiento de la recta de pendiente $\lambda_*$. La celda de entrada de un marcado que no sea el primero de su grupo se codifica desde la salida del marcado anterior. Si los separan $g$ enlaces intermedios, la resta de $\lambda_*$ por la altura de esas franjas centra la posición en un intervalo de $O(1+\Lambda g^{2/3})$ índices finos; la diferencia entre los centros de las celdas de tiempo y los propios cortes cuesta como máximo dos unidades de índice. Para $g=0$ las dos celdas son la misma. La suma de los $g$ es $\le N$, de modo que el producto de las posibilidades es a lo sumo $(C\Lambda(1+N/j)^{2/3})^j$ por media geométrica; se rellenan con factores uno los huecos antes de los primeros marcados de cada grupo. Tras fijar todos los índices y desplazamientos, la probabilidad de que los $j$ enlaces especificados estén marcados es a lo sumo $p(u)^j$, por independencia entre franjas finas. El suceso que localiza el camino y determina los grupos conservados se ha usado sólo para restringir las listas posibles.

En particular, en el evento de todas las cotas geométricas y $E_k\le\kappa Q$, si el camino físico recoge $j$ o más enlaces marcados en los grupos conservados, hay una de esas listas de $j$; por tanto la probabilidad está acotada por

$$
\min\left\{1,\ \exp(C\Lambda N/b)
       \left[C\Lambda^2p(u)(N/j)^{5/3}\right]^j\right\}. \tag{SA2}
$$

Si $j\ge C'\Lambda N/b$, el primer factor se absorbe en $e^j$. Para $j$ mayor que el máximo entre ese umbral y $C N(\Lambda^2p(u))^{3/5}$, con $C$ suficientemente grande, el sumando restante es a lo sumo $2^{-j}$. Sumando primero hasta el umbral y después esta serie, la fracción esperada de enlaces recogidos en ese evento es a lo sumo

$$
C\Lambda/b + C\Lambda^{6/5}p(u)^{3/5}+O(1/N).
$$

Para cada nivel se pueden usar distintos subconjuntos de enlaces, pero el evento geométrico se obtuvo antes de marcar y sirve simultáneamente a todos. Los niveles pequeños cuestan directamente $O(u_0)$; el primer sumando, integrado en un intervalo de longitud fija, es $o(\ell^{-1/32})$. Las franjas de grupos descartados se cobran como en (SL1). Se puede, por ejemplo, cobrar los enlaces marcados de todos los grupos conservados, sin presuponer que se fija un supremo sobre itinerarios independientes de los relojes.

<a id="sec-10"></a>

## 10. Cierre y elección de las escalas

Pongamos $Q=k/\ell$, $\sigma=\sqrt\ell\,k^{1/3}$, $g=t+2\sqrt{tk}$ y $E_k=L(t,k)-h_F(t,k)$, con $\ell=t/k$. Para $k=t^{a+o(1)}$ se cumple $Q/\sigma=\ell^{\xi+o(1)}$, donde $\xi=(13a-9)/(6(1-a))$. En el rango

$$
0<\xi<1/32,\qquad \text{equivalentemente}\qquad 9/13<a<147/211,
$$

obtenemos la aproximación del defecto plano en media y el límite de la altura para cualquier condición admisible $S\le G\le F$:

$$
\frac{\mathbb{E}|E_k-\kappa Q|}{\sigma}\longrightarrow0,
 \qquad \frac{h_G-(g-\kappa Q)}{\sigma}\Longrightarrow {\mathrm{TW}}_{\mathrm{GUE}}.
 \tag{CL1}
$$

Se precisan a continuación las cotas de probabilidad de cada nivel, antes de pasar a la selección de extremos.

Para los extremos deterministas usamos (KE) con los valores de (KD). Conservamos la distinta dependencia de la tolerancia de los dos sumandos.

**Niveles de selección.**

Escribamos $r=3/5$, $s=\theta/(1+\theta)$ con $0<\theta<1/2$, y $d_u=\ell^{-\alpha}u^{-2}+\ell^{-c}u^{-1}$. En (RP4) equilibramos con $2^{-K}\asymp d_u^{1/(1+\theta)}$; los logaritmos pueden mantenerse fuera de esta elección. Entonces la cola de pérdida de un enlace satisface

$$
p(Cu)\le C\Lambda^C u^{-4/3}d_u^s+O_A(\ell^{-A}). \tag{CL4}
$$

Para $\xi<1/32$ se elige $\theta<1/2$ suficientemente próximo a $1/2$ de modo que $a_1=r(4/3+2s)>1$ y

$$
\xi<\min\left\{\frac{\alpha r s}{a_1},crs\right\} .
$$

En efecto, al llegar a $1/2$ esos umbrales tienden a $\alpha/6=1/32$ y $c/5=1/32$, respectivamente. Fijamos ahora $\zeta>0$ suficientemente pequeño para que $\xi+\zeta<1/32$ y $\alpha r s>\xi+(\xi+\zeta)(a_1-1)$. Entonces $d_{u_0}\to0$ y la rejilla más fina tiene $\delta_K\gtrsim\ell^{-c/(1+\theta)}$ porque $d_u\gtrsim\ell^{-c}$ en todo el intervalo. Como $h\gtrsim\ell^{19/16-\xi-\zeta}$, su menor altura $\lfloor\delta_K^{3/2} h\rfloor$ crece como potencia, de modo que los residuos exponenciales de E2 cumplen lo exigido en (RP1).

Usando $(x+y)^{rs}\le x^{rs}+y^{rs}$, el integral del primer sumando de (CL4) a la potencia $r$, en los niveles $u_0\le u\le u_*$, queda acotado por

$$
C\Lambda^C\ell^{-\alpha r s}\int_{u_0}^{u_*}u^{-a_1}\,du
 \le C\Lambda^C\ell^{-\alpha r s}u_0^{1-a_1}=o(\sigma/Q).
$$

El del segundo es $O(\Lambda^C\ell^{-crs})=o(\sigma/Q)$ porque $r(4/3+s)<1$ para $\theta<1/2$. La parte anterior a $Cu_0$ contribuye $O(u_0)$ y los niveles superiores a $Cu_*$ se acotan por monotonía. El factor de $\Lambda$ en (SA2) se absorbe mediante los márgenes estrictos. Así la fracción esperada de pérdida acumulada en los grupos conservados es $o(\sigma/Q)$, incluido el término de anclas $O(\Lambda/b)$ con $b=\lfloor\ell^{1/12}\rfloor$. Al utilizar (SA2) basta reservar $C\Lambda N/b$ en el umbral de recuento; no se presupone que el propio itinerario sea independiente de los indicadores.

**Media global y altura.**

Las franjas finas de alturas equilibradas $m_i\sim\ell^{19/16}$ satisfacen $\sum_i m_i=k$ y $\sum_i m_i/\ell=Q$ exactamente. En la parte que interesa, $E_k\le\kappa Q$, el camino físico se completa con cortes virtuales de duración cero antes o después de su extremo libre. Al cortar entre filas los óptimos libres de las franjas con los mismos cortes se concatenan, por lo que la suma de los déficits de esos tramos es a lo sumo $E_k$. La única franja parcialmente recorrida cuesta $O(Q/N)$; los grupos vacíos con cortes de igual tiempo tienen desplazamiento grueso superior a $b^{1/3}$ y ya entraron en (SL1). En los grupos restantes las demás franjas están completamente recorridas y sus filas interiores son obligatorias. Los enlaces finos de esos grupos tienen desplazamiento $O(\Lambda)$ según (SL2). Su pendiente de centros difiere relativamente de $\ell$ en $O(\Lambda m^{-1/3})$ y las pendientes de sus vértices difieren de ella en $O(m^{-1/3})$, ambos $o(u_0)$. Por ello los pisos de los enlaces difieren de sus costos nominales $\kappa m_i/\ell$ por la pérdida normalizada acotada en (SA2), más $O(Q\Lambda m^{-1/3})$ al sumar. En los grupos descartados la suma de los costos nominales está controlada por (SL1); no se exige cobertura allí. Con $N=\ell^{17/16+3\xi/2+o(1)}$, también $Q/N=o(\sigma)$. El fallo conjunto de presupuestos geométricos y de localización cuesta a lo sumo $\kappa Q$ en la parte positiva del error. Puede hacerse $O_A(\ell^{-A})+O(e^{-c'N/b})$ en probabilidad. Resulta $\mathbb{E}(\kappa Q-E_k)_+=o(\sigma)$. El lado opuesto vale por [S] en todo $9/13<a<12/17$, que contiene el intervalo considerado. Se obtiene la primera conclusión de (CL1). El límite GUE del máximo libre [M, sec. 14], Slutsky y el acoplamiento entre perfiles de [M, Teo. 3.3] dan la segunda.

<a id="sec-11"></a>

## 11. Qué exigir para pasar al exponente siguiente

Dentro de estas estimaciones, con $q\asymp\ell^\alpha$, error de segundo momento de orden $\ell^{-\alpha}u^{-2}$ y costo medio de descartes de orden $\ell^{-c}u^{-1}$, la frontera accesible por el ensamble es

$$
\xi<\min(\alpha/6,c/5).
$$

Con presupuesto de localización $b\asymp q$ y horizonte largo $T_l$ se paga $q/\sqrt{T_l}$ por retorno y $\sqrt{T_l}/D$ por el ancla. Exigir costo $O(\ell^{-c})$ en ambos impone $\alpha+2c\le1/2$. Al imponer simultáneamente $\alpha\ge 6\xi$ y $c\ge5\xi$ se obtiene $16\xi\le1/2$. Las escalas de esta nota alcanzan todo el interior de esa región. Este cálculo es un límite del argumento.

**La meta $a=7/10$.**

Aquí $\xi=1/18$. Con las mismas potencias en el ensamble se requerirían $\alpha>1/3$ y $c>5/18$, incompatibles con $\alpha+2c\le1/2$. Un primer objetivo cuantitativo es controlar el *ahorro neto de un arco* directamente en función de su propio déficit. En (CT2) se usa el presupuesto total $q$ al confinar las visitas de cada fila; una cota sumable para los arcos que efectivamente ahorran sustituiría ese factor en la estimación de retornos. Otra entrada susceptible de mejora es la cola del número de omisiones en la caja. Una cola de concentración que reemplace $q^{-1}u^{-2}$ aligeraría la condición $\alpha>6\xi$. Ninguna de estas dos mejoras se deduce de (Sep-1). En particular, la primera estimación concreta que se puede atacar es la suma de las partes positivas del ahorro sobre los arcos cuyo déficit supera el umbral, como en la fórmula $(\clubsuit)$ de [N3]. La cota superior anterior $\mathbb{E}(E_k-\kappa Q)_+=o(\sigma)$ sigue disponible en todo $9/13<a<12/17$.

## Fuentes e insumos

- **[\[M\]](osbd_revised.md)** *Near-axis fluctuations in one-sided ballistic deposition*, manuscrito revisado del proyecto. Lema 5.5 y Prop. 5.8 (brecha de Charlier), Lemas 7.1, 9.2 y 14.13, Teo. 3.3.

- **[N3]** *Retornos físicos tardíos a escala $\sigma$ y cierre cuantitativo del Bloqueo A en OSBD*, 9 de diciembre, Teo. 0.6 y Prop. 0.4.

- **[\[U\]](OSBD_umbral_critico_y_omisiones.md), [\[2\]](OSBD_conteo_geodesico_3_4.md)** *El umbral del centrado de Poisson en OSBD*, §§1–2 y (S1); *Las filas omitidas por la geodésica canónica de Poisson LPP*, estimación (6) sobre la masa de los tubos.

- **[\[L\]](OSBD_ley_critica_demostracion_completa.md), [\[S\]](OSBD_cotas_supercriticas.md)** *La ley límite de OSBD en la ventana crítica*, §§4–7; *Cotas supercríticas para el defecto de OSBD*, (A1'), (A2'), (A4) y §6.

- **[\[T\]](OSBD_tres_caminos_y_rango_supercritico.md)** *Tres caminos disjuntos y ley límite supercrítica en OSBD*, [37 páginas](OSBD_tres_caminos_y_rango_supercritico.md). Secciones 3–7, 9–14; (B), (ER), (RG1), (Q), (TT), (RT2), (CC1)–(CC2), (CT2), (CM).

- **[N], [\[C\]](OSBD_cierre_Palm_sin_logaritmo.md)** *Nota de trabajo OSBD*, v2, comparación estacionaria N5; *OSBD: cierre de la estimación de Palm*, estimaciones de fibras y de regularidad.

- **[DNV]** D. Dauvergne, M. Nica y B. Virág, *Uniform convergence to the Airy line ensemble*, Cor. 6.5. [arXiv:1907.10160](https://arxiv.org/abs/1907.10160).
