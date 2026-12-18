# Revisión adversarial independiente de [383] · Módulo en ventanas crecientes

**15 de diciembre de 2026 UTC. Dictamen favorable.** Cotejé [383, §§1–4](383_modulo_en_ventanas_crecientes_y_cartas_inclinadas.md), SHA-256 e0e5a99d5e110c9887f1b782db2940fddfcd07daeb8e3b07d58607ec6a3832f3. Obtengo (1) y (2), incluido el paso al paisaje. No encontré una brecha que requiera reparación. Preciso abajo el sentido de dos mayoraciones y la diferencia entre la probabilidad de acceso de las parejas largas y la de los conectores cortos.

El campo de semilla usa relojes ordinarios y piso cero en el premio antes de centrar. El marco, la dirección, la fase y los parámetros de la cota son deterministas. Las constantes sirven para todo $0<c\le c_0<1$, $1\le L\le\eta B$ y $K$ suficientemente grande según $c_0,m,\epsilon,q$. Dentro del dominio se cubren simultáneamente las consultas, incluidas las seleccionadas a partir de los relojes y ambas convenciones en los cortes. El resultado de momentos concierne a $A^+-\Phi$. A tiempo finito el crudo puede valer $-\infty$ en un punto fijo con probabilidad positiva.

## 1. Entradas, unidades y márgenes

Las huellas abreviadas son prefijos SHA-256. Usé [381, (1), §5](381_equilibrio_aproximado_y_tubos_en_tiempo_reducido.md) 83d506387d026a6a y [361, (2)–(3)](361_descuento_cuadratico_y_lineal_en_toda_la_region_del_eje.md) d9cb2f87a2dffe77. La duración física de una unidad macroscópica es $M^2K$. El avance característico de la carta propia en duración reducida $w$ es $C(z_0)w=M^2v'(Mz_0)w$. El divisor último en altura física es $M\alpha B$ y el paso espacial en filas es $\omega B^2$. Los factores $\omega,\alpha$ y sus inversos están acotados. No se recalculan para cada inclinación.

Se puede achicar el margen de precios una vez para que $c_*\le C(z)\le c^*$ y $C(z)/M^2\le 1-\delta$ uniformemente. En efecto $C(p)=1$, $M^{-2}=c\le c_0$ y $V''$ está acotada en [361, (2)]. Se reserva dentro de este margen otro intervalo fijo para $z_0$. El límite inferior de $V''$ garantiza que la imagen de este último intervalo contiene una vecindad fija de uno. La elección de $\eta$ depende sólo de $m,c_0$ y deja lugar tanto para el redondeo del cociente $l/d$ como para $1/(Bh)\le B^{-\xi}$.

Para $M$ grande según el orden, [325, (3)–(4)](325_varianza_y_curvatura_con_errores_sumables_hasta_radio_cero.md) 9c3bed007210d13f da $B_z(w)\asymp w^{1/3}$ en todo el compacto negativo necesario. Así [286, §2](286_cotas_simultaneas_de_tramos_con_reloj_variable.md) e6572efdd3fd8256 y [287, (1)](287_puentes_simultaneos_entre_ventanas_con_escala_variable.md) a4f395a2b61a147b permiten usar radios $D w^{2/3}$, aumentando $D$ por una constante en las unidades de esos capítulos. El primer control de orígenes es para un destino determinista. El segundo control de premios con piso es simultáneo en las dos ventanas fijas. La elección de un número finito de órdenes de momento permite usar un único umbral de $M$.

Para el complemento acotado consulté en lectura el [registro interior](../../REGISTRO.md) en sus versiones 369c34269c9cee26 y 5dce8eb8be24b2c8, el [índice](../../avances/objetivo_2/README.md) 179b17a7679580ca, [01, Geometría y acceso](../../avances/auditoria_kpz/prueba/01_modelo.md) 93ea5f5cd5d0db5a, [60, líneas 119–184](../../avances/auditoria_kpz/prueba/60_compacidad.md) 8d40c343c8410f87 y [61, líneas 1–55](../../avances/auditoria_kpz/prueba/61_conversion.md) 82b19268d9721929. Las filas K04–08 y U01–03 del [inventario](../../avances/auditoria_kpz/DEPENDENCIAS.md) figuran verificadas tanto en 93360f01eb8804ca como en 4cfce3c335c72f56. En la traducción de [360, §2](360_teorema_de_semilla_unificado_con_la_auditoria_interior.md) b4cedc222cc6b988, los precios $Mz$ quedan en un compacto interior, que puede depender de los órdenes pedidos. La duración de 61 es $M^2w$. Los momentos de la altura corregida se dividen por $M$ y los radios de filas se comparan con $(M^2w)^{2/3}$. Se puede tomar la constante de radio de (Puente-E) al menos uno. El umbral de malla de 60 no se extrapola a la malla más fina de [383]. Los pasos de esa malla se prueban con las estimaciones de 61 y sus análogas del eje. En particular no se necesita [382] ni una tasa previa de aproximación al paisaje.

A distancia $O_D(w^{2/3})$ del avance característico, éste sigue entre cero y $(1-\delta/2)M^2w$ para $w$ suficientemente grande. La longitud accesible por primeras llegadas es Poisson de media $M^2w$. La unión sobre $O_D((1+w)^{4/3})$ parejas es absorbible en la exponencial uniforme.

## 2. Bordes de los semiejes, cambio de tiempo y reflexión

En duración reducida $Kd$ comparable con $K$ el desfase de la semilla a precio $z_0$ es $O(B^2)$. Los orígenes de equilibrio hacia $j$ tienen centro $j-C(z_\pm)Kd$, con posible error de una fila. El centro para $z_-$ se desplaza a la derecha y el de $z_+$ a la izquierda, por lo menos una constante por $B^2/h$. Fijando $h_0$ pequeño, los momentos de orden $N$ de la distancia dividida por $B^2$ dan fallo $O_N(h^N)$ por Markov. Se puede incluir la comparación inversa en toda arista espacial.

Para $k>j$ el camino de semilla $i\to k$ cruza al de equilibrio con origen derecho hacia $j$. El intercambio conserva la suma de premios aun en un encuentro por salto, cortando después de la marca. Para $k<j$ se emplea el origen izquierdo. Si $k=j$ la desigualdad es trivial y si $k$ es inaccesible el miembro crudo es $-\infty$. Se obtiene en el mismo evento [288, (4)](288_compacidad_del_campo_con_escala_de_radio_finito.md) 3b68188679ed1aad para toda fila. La convención de listas y permanencias es la de [59, §2](59_transferencia_osbd.md) ee11e302642973a4, con cortes deterministas libres de marcas.

El gasto espacial para $n=O(1+B^2h^2)$ filas es $O_q((1+\sqrt{|n|})/B+|n|/(B^2h))=O_q(h)$. Para la extensión temporal escribo $w=Kh^3$ y $n=j'-j=C(z_0)w+O(1)$. La cota inferior del incremento se obtiene del puente ordinario en acceso, cuya norma corregida dividida por $\alpha B$ es $O_q(h)$. Para la superior, la fila de corte de un óptimo largo puede elegirse en función del ambiente. La frase sobre maximizar en §2 se usa como mayoración. Para cada signo, ampliar el máximo desde su semieje a todas las filas sólo lo aumenta, y por evolución se obtiene
$$
 H(i,s;j',t')-H(i,s;j,t)
 \le\max_{z=z_\pm}\{h^z_{j'}(t')-h^z_j(t)\},
$$
con tiempos físicos en ambos miembros. Se conserva la misma evolución de cada equilibrio a los dos tiempos, con su entrada independiente de todos los relojes futuros. No se necesita igualdad con el máximo restringido ni una ley condicionada de la fila de corte.

Para cada signo $|n-C(z)w|=O(1+B^2h^2)$ y el término de recentrado en altura reducida es
$$
 w\{V(z)-V(z_0)-(z-z_0)C(z_0)\}-(z-z_0)\{n-C(z_0)w\}.
$$
Su módulo es $O(Bh+1/(Bh))$. El término aleatorio cuesta $O_q((1+w)^{1/3}+\sqrt{1+B^2h^2})$ por [361, (3)]. Ambos dan $O_q(h)$ después de dividir. El fallo corto tiene costo $\le C\exp(-dM^2 B^{3\xi})$, de todo orden en $h$ pues $h\ge B^{-1+\xi}$. En los fallos se aplican los momentos de orden doble de los campos largos con piso y Hölder, eligiendo $N\ge2q$. Esta prueba acota normas con indicador de éxito y después sin restricción.

Para la entrada, $j-i>1$ uniformemente. Invertir y negar las filas de una lista que empieza en $i,i+1$ y termina en $j,j-1$ da una lista que empieza en $-j,-j+1$ y termina en $-i,-i-1$, con el mismo número de cobros. Es reversible como correspondencia de listas admisibles. Completar permanencias no altera el máximo. Se obtiene la identidad de los dos máximos con piso, incluso en ausencia de listas. Sustituir la primera opción por ese máximo conservando su centro cuesta el incremento espacial de una fila más $|z_0|/(\alpha B)$. Las dos primeras opciones tienen iguales avances y duraciones. El redondeo de una fila reflejada difiere en a lo sumo una unidad del piso de su argumento negado. Los cambios acotados se absorben por el mismo cálculo, también en la coordenada común a una arista. No se presupone la igualdad de los premios de una sola pareja al invertirla.

## 3. El último nivel, marcas y acceso simultáneo

Los pasos $h^2,h^3$ dan $O(h^{-10})$ aristas en cuatro coordenadas. Al reducir $h$ a la mitad, los cocientes de pasos son cuatro y ocho. Cada vértice fino se enlaza con su padre con un número acotado de aristas. La suma desde el nivel $h$ hacia los más finos cuesta $O_{p_0}(h^{1-10/p_0})$. Se usan ampliaciones de las cajas espaciales y temporales para los enlaces y conectores. Desde $d\ge1/m$ hay margen hasta $1/(2m)$, también en los bordes del dominio.

Las filas relativas al traslado común y las épocas reducidas enteras pertenecen a intervalos de largo $O(K)$. Acortando ambos extremos por dentro, las $O(K^4)$ parejas enteras largas posibles siguen en ventanas de la escala de su duración. La falta de acceso de alguna cuesta $\le C e^{-d_3M^2K}$. Prolongarlas verticalmente cubre los extremos reales, en ambos convenios. Es esta unión de tramos largos la que prueba la probabilidad de acceso del enunciado.

Para una extensión vertical de duración reducida $u\le1$ en una unidad, el premio centrado antes de dividir por $\alpha B$ es
$$
          \frac{N-M^2u}{M}-uV(z_0).
$$
La oscilación del Poisson compensado en la unidad, dividida por $M$, tiene todas las normas fijas uniformes por maximal y los momentos a tiempo $M^2$. Incluye límites laterales. La acotación de $V$ se sigue de [208, (4)–(5)](208_forma_dual_y_curvatura_media.md) e6d08132f68154dd, directamente de (5) con $-Mz_0\asymp M$ para $M$ grande. En el compacto complementario basta continuidad. La unión en $O(K^2)$ unidades y filas cuesta $C_{p_0} K^{2/p_0}$.

Para el exceso positivo de un par accesible se prolonga hacia afuera a enteros, descontando los dos costos verticales. Para la parte negativa se usa el acortamiento hacia dentro en el éxito de la unión larga. En el fallo, el piso da en altura reducida una cota inferior $-CMK$ absorbible por la exponencial anterior a todo orden. Si el crudo es inaccesible el valor con piso centrado es $-MKd\,G(v'(Mz_0))+O(B^2)$ antes de la división final. El signo es negativo para $K$ grande porque $G(c')\ge1$ para cada $0<c'<1$, por [208, (2)–(3)] y la trayectoria de primeras llegadas prolongada en la última fila. Así se obtiene una cota polinómica en $K$ de cada norma del supremo, uniforme en $M$. Sería insuficiente dejar el factor $M$ en esa cota y multiplicarlo después por un error sólo polinómico en $K$.

Las cuatro conexiones al nivel $h_*$ tienen duración reducida $\asymp(Bh_*)^3$ y desfase $O(1+(Bh_*)^2)$ aun después de acortar a enteros. El avance es positivo para $K$ grande. Basta usar los caminos construidos con el puente interior entero y sus prolongaciones verticales. El costo acotado es el de estos caminos elegidos, suficiente para ambas concatenaciones. En el acierto de las uniones, $H^+$ coincide con $H$ para las parejas largas y los puentes enteros. El par interior de malla concatenado da una cota inferior en el punto real, y prolongar el camino real hasta la pareja exterior de malla da la superior. Los centros se suman sin error. Si hay marca en la punta real, se asigna al lado que la incluye y se toma el índice compatible en el corte. Los enteros y vértices deterministas carecen de marcas casi seguramente. Los convenios de las dos consultas se pueden elegir por separado. Las uniones de candidatos enteros y los supremos de conteos suministran mayorantes medibles.

El fallo corto $\le C K^4\exp(-d_4M^2 B^{3\xi})$ sólo se usa en los momentos por Hölder con la cota polinómica previa. El costo de los caminos elegidos en el éxito es, en norma $p_0$ y unidades finales, a lo sumo
$$
 C_{p_0}(B^{12/p_0}h_*+B^{-1+6/p_0}).
$$
Con $\xi<\epsilon/4$, $12/p_0<\epsilon/4$, $10/p_0<\epsilon/4$ y $p_0$ al menos el orden buscado, tanto ese costo como $h_*^{1-10/p_0}$ son $O(B^{-1+\epsilon})$. Para las demás separaciones se enlaza al nivel comparable con $\max(\sqrt a,b^{1/3},h_*)$. Se obtiene (5), incluso si $a=b=0$ y sólo cambian las inclusiones de marcas.

## 4. Centros y número de cartas

Pongo $v=1+\omega l/(Bd)$. Las derivadas del centro son
$$
 \partial_l\Phi=\frac{\omega B}{\alpha} W'(v),\qquad
 \partial_d\Phi=\frac{B^2}{\alpha}\big\{W(v)-(v-1)W'(v)\big\}.
$$
Se tiene $W(1)=W'(1)=0$ y $W''=-1/V''(z)$, negativo, acotado y separado de cero. Con $1/m\le d\le2m$ siguen ambos signos y todas las cotas de (2).

Redondear $l/d$ a $r$ y después $x-rs$ a $j$ da $|X|\le1$, $|Y|\le 1+2m$. Para la otra consulta, el cambio de cada nueva abscisa es $\le a+|r|b\le C_m(a+Lb)$. Si $a+Lb\le1$, se trabaja en un único compacto fijo de esta carta. La fase es la parte fraccionaria de $\theta+\omega B^2 j$ y el traslado común su parte entera. Los pisos de filas coinciden exactamente porque $C(z_0)K=K+\omega B^2r$.

Si $n$ es el avance efectivo, $|n-Kdv|\le1$. La diferencia de centros en (6) es
$$
 \frac{Kd\{V(z_0)-V(p)\}+(p-z_0)n}{\alpha B}.
$$
Resultan la tangente de $W$ en $v_0$ con el signo anunciado y el error $(p-z_0)(n-Kdv)/(\alpha B)$. Resta tras sustraer $\Phi$ un término suave uniformemente acotado con sus derivadas en la carta. En efecto $v-v_0=\omega(Y-X)/(Bd)$ junto con sus derivadas es $O(B^{-1})$, mientras que el resto de la tangente es $O(B^{-2})$ y su derivada en $v$ es $O(B^{-1})$. Su variación es $O_m(a+Lb+b)$, absorbible en (1). El error de pisos se paga dos veces a costo $O(B^{-1})$.

Las $O_m(L^2)$ cartas posibles se fijan antes de observar los relojes. La norma de orden $Q>\max(q,2/\epsilon)$ en (5) sólo pierde $O_m(L^{2/Q})$ al tomar su máximo. Los órdenes de §3 y de los controles de origen se eligen después de $Q$. La unión de las faltas de acceso largas mantiene la exponencial en $M^2K$ porque $L\le\eta B$. Si $a+Lb>1$ basta la primera cota de (1).

Finalmente, para cada $L$ fijo se toma fase cero y una dirección fija en [360, (2)]. Por continuidad de $W''$ en uno y $\omega^2=2\alpha V''(p)$ se tiene $\Phi\to-l^2/d$ uniformemente en ese dominio. El acoplamiento permite pasar a ambos supremos, por ejemplo extrayendo convergencia uniforme casi segura y aplicando Fatou. La constante previa es común a todos los $L$ en el rango creciente y $B^{-1+\epsilon}$ desaparece. Así queda la cota del paisaje para cada $L$ arbitrario. Este paso no requiere un acoplamiento con error pequeño en una ventana que crece con $K$.
