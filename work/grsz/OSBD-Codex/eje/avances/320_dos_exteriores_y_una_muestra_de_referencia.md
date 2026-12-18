# Dos exteriores y una muestra de referencia

**14 de diciembre de 2026. Objetivo B.** Para dos celdas del mismo índice y precio, correspondientes a destinos $0,n$ y $0,n'$ respectivamente con $n\le n'\le2n$, fijamos los dos exteriores. Pueden ser distintos. Construimos una referencia con un conector temporal común y dos hileras de centros que en cada problema desembocan en posiciones de salida elegidas con sus datos exteriores.

## 1. Intervalos y leyes

Usamos [318] con $D,d$ fijos, reduciendo $d$ para que $d<1$, después $0<\lambda<d/1000$ y finalmente la malla y el radio $\zeta$. En cada exterior válido tomamos por orden fijo dos posiciones $T^-<T^+$ que cumplen [318, (4)] y las condiciones de su entorno. Los centros indicados en cualquier corte se leen en el sitio más cercano, con empates a izquierda. Los parámetros se escogen iguales para las dos distancias.

Se reservarán varias losas breves de duración común $\sigma$ en unidades de la madre y se llaman conectores los intervalos entre ellas y los de ambos bordes. La losa media de [319] es el conector entre las dos primeras losas breves. La primera termina en $s_-$ y tiene centro único cero. La segunda empieza en $s_+$ y tiene centros $z_0^-=-e_a$ y $z_0^+=e_a$.

Condicionalmente en la pareja de exteriores hacemos una primera muestra ordinaria de Poisson en los recintos. Desde el comienzo de la primera losa breve hasta el fin de la segunda se comparten los relojes de $|x|\le W$ por [318, §1]. En el resto se toman muestras independientes. En los conectores se completa provisionalmente el interior con relojes auxiliares independientes fuera de $|x|\le W$, usando una única completación en la losa media. Se admiten también extensiones auxiliares en tiempo. Cada completación tiene la ley ordinaria en todo el espacio dados ambos exteriores.

Elegiremos tres opciones de fechas para poder seleccionar una con los datos exteriores antes del primer sorteo. Los cálculos de referencia valen para cualquiera de ellas, tomando una cada vez. Vamos a mostrar que la referencia satisface los requisitos de §§2–4 con probabilidad condicional uniforme positiva. Al volver a sortear en las losas breves sólo se conservarán las conclusiones sobre los conectores.

Se adapta `../avances/auditoria_kpz/prueba/46_conectores.md`, 56a738f6d3dae284, líneas 2–70, leídas el 14 de diciembre, con verificación en `lecturas/hileras.md`, 2ef81756731b3174, líneas 15–48. Los insumos son [287]–[288], [307], [312]–[313], [318]–[319].

## 2. Reunión en la losa media y controles de borde

Se escoge $d_2$ de [319] con $2e_a R\le R_{2aS}$, dejando margen para una fila. En la completación auxiliar media a su propia escala, con radio dos y premio pedido uno, [312, §1] da con probabilidad al menos $p_c>0$ premio positivo para todos los pares de radio $2e_a$ de la madre y un punto común del tercio medio para todos sus óptimos. Se fija $p_c$ antes de $a$, pues sólo hace falta $M,2aS$ suficientemente grandes.

Fijamos $L$ para [318, (6)] a $p_0<p_c/100$ y exigimos a ambos exteriores esa condición. Aumentamos $L$ para que el fondo de [318, (7)] y los enlaces fallen en la losa media auxiliar a costo $<p_c/100$, usando [313] en una extensión de longitud $4S$ y reduciendo si hace falta el coeficiente de descuento en los tres ambientes. Así se puede fijar $L$ antes de $a$ e independientemente de $W$. Tomamos ahora $a<1/20$ como en [319, §4].

En el evento de reunión y éxito de los tres fondos, todo óptimo auxiliar de los pares considerados permanece en $|x|<1/8$ y es realizable en ambas referencias. Los ganadores efectivos alcanzan ese piso y por [319, (4)] están también confinados. Se identifican los conjuntos de óptimos por traslación. Para cualquier radio $r_0<e_a/10$ y dos de esas parejas con salidas a distancia $\le r_0$ de centros de signo distinto, los ganadores respectivos están separados en las últimas $2\beta$ unidades de la losa para un $\beta\in(0,a/10)$ pequeño fijo. En efecto las salidas distan más de $e_a$ y, descontando el techo del complemento al piso cero, el premio en ese tramo final es acotado por abajo. Por [318, (7)] la oscilación en el tramo es $\le C_L(2\beta+1/S)^\theta$ para cada ganador. Se fija $\beta$ y luego se requiere $S$ grande.

Para el conector inicial desde $-2$ al comienzo de la primera losa breve, sea $V$ el máximo desde el dato $f$ a la salida más cercana a cero. Para todas las salidas en $|x|\le1$ esos máximos están acotados en módulo por una constante $A_0$ y se pueden calcular desde el mismo compacto de entradas. En efecto en el mayorante el descuento lineal en oscilación de [318, (7)] domina el crecimiento de $f$ en (3) de allí. Para el minorante se toma el enlace hacia cada salida. Usando ambos signos en esa punta resulta oscilación acotada y un piso para el premio, de modo que la entrada está en un compacto y $f$ queda acotada por abajo allí. Denotamos por $M^\nu$ el máximo de la losa media desde cero al centro $z_0^\nu$ para $\nu=-,+$, común a las dos referencias. Por el fondo y la reunión $0\le M^\nu\le A_0$ aumentando la constante. Estas cotas son uniformes en $|s_0|<1/8$ y $\sigma$ suficientemente pequeña.

La última losa breve comienza en $2-b$ y tiene centros $T^\nu$. Se fija un intervalo compacto de $b$ pequeños positivos, de interior no vacío, tal que para $r_0<\zeta/4$, $\sigma<b/2$, en el conector final se cumple para cada $P_e=P,Q$ y desde cualquier sitio $z$ de entrada a distancia $\le r_0$ del centro $T^\nu$,
$$
 \left|\max_y\{U_{\rm final}^*(z,y)+P_e(y)\}
                             -P_e(T^\nu)\right|\le 3\lambda .       \tag{1}
$$
Para $|z-y|>\zeta/2$ el descuento $\ge k b^{-\theta}|z-y|$ de [318, (7)] domina $D(1+|y|)^{3/4}$ y da suma menor que $-D-1$ al reducir $b$, pues $z$ está acotado. En distancias menores o iguales el error superior se hace $\le\lambda$ por el factor $b^{\theta/2}$ y el precio varía a lo sumo $\lambda$. Desde el sitio prescrito, el enlace hacia adelante pierde a lo sumo $\lambda$ y por los dos signos del fondo en ese sitio tiene oscilación $\le C_{D,L} b^{3\theta/2}<\zeta/2$, dando la cota inferior con margen de redondeo.

## 3. Dos hileras

La segunda losa breve se numera cero y se disponen otras $m$ de dos centros, numeradas $1,\ldots,m$, incluida la última. Sus comienzos y centros son
$$
 \begin{aligned}
       t_l^{\rm br}&=(1-l/m)s_+ +(l/m)(2-b),\\
            z_l^\nu&=(1-l/m)z_0^\nu +(l/m)T^\nu,\quad 1\le l\le m .
 \end{aligned}
$$
Los centros geométricos de un nivel están separados al menos $d_1=\min(2e_a,d)$, sus sitios redondeados al menos $d_1-1/R$, y cada conector entre niveles consecutivos tiene duración comparable a $1/m$ para $\sigma$ suficientemente pequeña. Tomamos $r_0<d_1/20$.

De un radio $r_0$ al del signo opuesto en el nivel siguiente la distancia es al menos $d_1-2r_0-C_D/m-1/R\ge d_1/2$ para $m$ grande y luego $S$ grande, pues el corrimiento de cada centro es $O_D(1/m)$. Por [318, (7)] en el conector respectivo se tiene entonces
$$
                           U\le-10-2A_0                             \tag{2}
$$
al crecer el descuento como $m^\theta d_1$. En cambio entre centros del mismo signo de niveles consecutivos el desplazamiento en unidades propias del conector es $O_D((1/m+1/R)m^{2\Theta})$ por [307, (1)]. Queda acotado independientemente de $m$ al tomar $m$ grande y después $S$ suficientemente grande, ya que $2\Theta<1$. En la completación auxiliar ordinaria de cada conector, [287] y [307, (1)] dan para cada $h$ fijo que el máximo centrado entre esos centros tiene módulo $\le1$ en unidades de la madre salvo costo $\le C_{D,h}m^{-h\theta}$ incluyendo el acceso. Se fija $h\theta>2$ y luego $m$ tan grande que esa suma para ambos ambientes, signos y niveles sea $<p_c/100$. Se usan los centros fijados por los exteriores antes de la referencia.

Con $m$ fijo elegimos tres opciones de fechas mediante tres pares $(s_0,b)$ en los intervalos permitidos. A duración $\sigma=0$ las fechas de las losas breves son funciones afines no constantes de estos parámetros. Para cada nueva opción se evitan todas las coincidencias con las previas excluyendo una cantidad finita de rectas. Para $\sigma$ suficientemente pequeña queda al menos la mitad de la separación mínima, dando el $\sigma_0$ de [318, §4].

## 4. Módulos y probabilidad de la referencia

Fijamos $0<\varepsilon_0<\lambda/[100(m+3)]$. Se exige que al variar las puntas dentro de los radios $r_0$ alrededor de sus centros en cada conector salvo el final los premios óptimos cambien a lo sumo en $\varepsilon_0$. En el inicial se pide para el máximo desde $f$ al radio de cero, y entre niveles de dos centros basta para enlaces del mismo signo. En la losa media pedimos además el módulo de los prefijos y la realizabilidad de [319, §4].

Los compactos de puntas ya se pueden fijar, usando el compacto de entradas de §2 para el conector inicial y el radio uno para los prefijos de la losa media. En las completaciones auxiliares por [288] se puede exigir simultáneamente acceso, valor absoluto acotado y módulo $\varepsilon_0$ en un radio positivo suficientemente pequeño. Las duraciones consideradas, incluidos prefijos de longitud $\ge\beta/2$, están en un compacto de fracciones positivas uniforme al reducir $\sigma$. Se toma $r_0$ pequeño con todas las restricciones anteriores y margen para que el radio del módulo cubra $2r_0+2/R$. Se fija también $\rho_0$ de [319, §4]. Por [313] y el piso de los premios entre puntas de compactos, todos los óptimos auxiliares necesarios quedan en un compacto fijo salvo un costo tan pequeño como se quiera. Se toman estos requisitos auxiliares adicionales con fallo total $<p_c/10$.

Se fija $W$ mayor que ese compacto, que $D+4$, que cuatro y que el mínimo de [318, §1]. Aumentándolo por una constante fija más, ningún óptimo efectivo de esas conexiones puede mejorar ni empatar saliendo de $|x|<W$, porque el valor auxiliar es realizable y el fondo efectivo penaliza la salida más que el costo del piso auxiliar uniforme. Aquí $L$ se fijó independientemente de $W$. Esto transfiere los valores y módulos a la referencia. Para la entrada se maximiza sobre la misma lista compacta para todas las salidas y se hereda el módulo sin pedir uno de $f$. Escribimos $U_l^\nu$ para el máximo entre centros del mismo signo en el conector que termina en el nivel $l$, con $|U_l^\nu|\le1$. Puede diferir entre referencias.

En suma, dadas las condiciones exteriores de §§1–2 con los parámetros fijados, para una opción de fechas elegida con esa información la referencia cumple todo lo pedido con probabilidad al menos
$$
              p_c-4p_c/100-p_c/10\ge p_c/2 .                       \tag{3}
$$
Se descontaron de la reunión los dos fallos de fondo efectivo, el del fondo auxiliar medio, el de los premios entre centros y los fallos auxiliares adicionales, todos medidos sin condicionar en la reunión. En particular se obtienen las hipótesis de [319, §4]. Cuando se renueven las losas breves sólo se usarán los controles conservados en los conectores, incluidos los subintervalos de la losa media. $\square$
