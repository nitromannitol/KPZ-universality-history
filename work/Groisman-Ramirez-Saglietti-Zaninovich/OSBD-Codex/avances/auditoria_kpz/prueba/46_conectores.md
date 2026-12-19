
## La muestra de referencia

Construimos ahora los dos rellenos que dan (Empalme). Partimos de (Datos-exteriores) y (Puertos) con $0<d<1$, $\lambda<d/1000$ y después $\zeta$ y la malla. En cada exterior elegimos por orden fijo una pareja de puertos admisibles $T^-=p$, $T^+=q'$. Reservamos $q$ para la razón temporal de una hija.

Trabajaremos con varias losas breves de duración común $\sigma$, llamadas así para distinguirlas de la losa media. Usaremos dos sorteos ordinarios.

- En la referencia se llenan los dos recintos con Poisson ordinario **dado el par de exteriores**. Desde el principio de la primera losa breve hasta el fin de la segunda se usa el mismo Poisson en $|x|\le W$, por la traslación entera. En el resto se toman muestras independientes.
- Se conservan los intervalos entre las losas breves y los de ambos bordes, que llamaremos conectores. Uno de ellos es la losa media. Después de ver la referencia se precisarán los premios a pedir en las losas breves y se hará allí un sorteo nuevo.

Elegiremos las fechas mediante los exteriores antes de esos sorteos. Los cálculos sobre la referencia que siguen valen para cualquiera de las opciones que se van a fijar, tomando una sola cada vez. Para las pruebas de los conectores completamos el Poisson interior en sus intervalos con relojes auxiliares ordinarios independientes fuera de $|x|\le W$. En la losa media se usa una misma completación auxiliar para ambos ambientes. Cada completación tiene la ley ordinaria en todo el espacio, todavía dado el par de exteriores. Se la puede extender con relojes auxiliares a tiempos adicionales.

## Reunión en el medio y tramos de borde

Aplicamos el resultado de reunión en el tercio medio a la completación auxiliar de la losa media a su propia escala con radio dos y premio exigido uno. Con probabilidad al menos $p_c>0$ hay premio positivo y un punto común en el tercio medio para todos los óptimos entre todas las parejas del radio $2e_a$ de la madre. La constante $p_c$ se fija **antes** de $a$, pues $e_a\le R_{2aS}/R$ y sólo se exige que $2aS$ sea suficientemente grande.

Tomamos $L$ de (Fondo-exterior) para $p_0<p_c/100$ y aumentamos $L$ para que en la losa media auxiliar (Fondo-madre) y los enlaces fallen con probabilidad $<p_c/100$. Para esto basta (Todos-tramos) y (Conexión) en un intervalo ampliado de duración comparable a $S$, antes de elegir $a$. Si hace falta se disminuye el coeficiente de penalización para los tres ambientes. Fijamos ahora $a$ como en la prueba de (Valor-medio), con $a<1/20$. En el evento de reunión y de esos fondos, todo ganador auxiliar entre las puntas de radio $2e_a$ queda dentro de $|x|<1/8$ y es realizable en ambas referencias. Los ganadores efectivos, al alcanzar ya ese valor, también permanecen en esa zona. Todas las opciones óptimas coinciden por traslación y se verifica en ambos problemas la conclusión sobre el punto común.

La primera losa breve termina en $s_-$ y tiene como único centro $0$. La segunda empieza en $s_+$ y tiene centros $z_0^-=-e_a$ y $z_0^+=e_a$. En lo que sigue cada centro se usa en cada corte correspondiente con su sitio más próximo, redondeando a izquierda en empate. Elegiremos un radio $r_0<e_a/10$ para los activos. Todo par de óptimos originales de la losa media entre los radios de esos centros, con salidas de signos distintos, está separado en las últimas $2\beta$ unidades de la losa, para un $\beta\in(0,a/10)$ suficientemente chico. En efecto, las salidas distan más de $e_a$ y cada óptimo tiene oscilación a lo sumo $C_L(2\beta+1/S)^\theta$ en el tramo final. Basta descontar del premio total no negativo el techo en el resto y aplicar (Fondo-madre) en ese tramo final.

El conector inicial va desde $-2$ al comienzo de la primera losa breve. Sea $V$ el máximo desde el dato $f$ al sitio de salida más próximo a cero en ese conector. Para cualquier salida en $|x|\le1$ el correspondiente máximo está acotado en módulo por una constante $A_0$ y basta un mismo compacto de entradas. En efecto, en la cota superior el término negativo lineal en la oscilación domina el crecimiento de $f$ de potencia $3/4$. Para la inferior se usa el enlace a esa salida. El enlace parte de un compacto por las dos desigualdades de fondo aplicadas en la salida, y tanto su premio como $f$ ahí están acotados por abajo. Denotemos por $M^\pm$ los máximos de la losa media desde cero hasta los centros $z_0^\pm$, comunes a las dos referencias. Se puede tomar también $0\le M^\pm\le A_0$ por el fondo y la reunión. Estas constantes son uniformes en $|s_0|<1/8$ y $\sigma$ suficientemente pequeña.


La última losa breve comienza en $2-b$ y tiene por centros los puertos. Se puede fijar un intervalo compacto de $b>0$ pequeños tal que, con $r_0<\zeta/4$, $\sigma<b/2$, en el conector final valga lo siguiente para cada precio $P_e\in\{P,Q\}$ y signo $\nu\in\{-,+\}$. Desde cualquier sitio $z$ de entrada a distancia $\le r_0$ del centro $T^\nu$,
$$
     \left|\max_y\big\{U^*_{\rm final}(z,y)+P_e(y)\big\}
                             -P_e(T^\nu)\right|\le 3\lambda .
 \tag{Salida-puerto}
$$
Para desplazamientos $|z-y|>\zeta/2$ el descuento de orden $b^{-\theta}|z-y|$ en (Fondo-madre) domina $D(1+|y|)^{3/4}$ y da suma menor que $-D-1$ tomando $b$ pequeño, pues $z$ está acotado. Para desplazamientos menores o iguales el error superior en premio se toma $\le\lambda$ por el factor $b^{\theta/2}$ y el precio varía a lo sumo $\lambda$ por la condición de puerto. Hacia adelante desde el sitio prescrito, el enlace da una pérdida $\le\lambda$ y, por el fondo aplicado con ambos signos, oscilación $\le C_{D,L} b^{3\theta/2}<\zeta/2$. Esto da la cota inferior con margen para redondear.

## Las dos hileras

Después de la segunda losa breve disponemos $m$ losas breves de dos centros, numeradas $1,\ldots,m$. La segunda tiene para esta numeración el índice cero. Las fechas de comienzo $t_l^{\rm br}$ y los centros son
$$
 \begin{aligned}
   t_l^{\rm br} &=(1-l/m)s_+ +(l/m)(2-b),\\
   z_l^\nu &=(1-l/m)z_0^\nu +(l/m)T^\nu,\qquad 1\le l\le m .
 \end{aligned}
$$
La distancia entre centros en cada nivel es al menos $d_1=\min(2e_a,d)$. Los conectores entre niveles consecutivos tienen longitud comparable a $1/m$ si $\sigma$ es suficientemente chica. Tomamos $r_0<d_1/20$.

Si el conector se usa desde el radio de un centro hasta el del signo opuesto en el nivel siguiente, el desplazamiento es al menos $d_1/2$ para $m$ grande, ya que el corrimiento de cada centro es $O_D(1/m)$. Por (Fondo-madre) todo camino con esas puntas tiene entonces
$$
                          U\le-10-2A_0 .
 \tag{Cruzar-hileras}
$$
El descuento crece como $m^\theta d_1$ y $A_0$ ya está fijo. En cambio, para un conector usado desde el centro de nivel $l-1$ al de nivel $l$ de un mismo signo $\nu$, su desplazamiento en **sus propias unidades** es
$$
                 O_D((1/m+1/R)m^{2\Theta}) .
$$
Resulta acotado incluso al tomar $m$ grande y luego $S$ suficientemente grande, por $2\Theta<1$. En la completación auxiliar ordinaria, (Puentes) en ese compacto, el acceso y (Reloj) dan para todo $h$ fijo que el máximo centrado tiene módulo $\le1$ en unidades de la madre salvo costo $\le C_{D,h}m^{-h\theta}$, incluyendo el posible fallo de acceso. Tomamos $h\theta>2$ y fijamos $m$ tan grande que la suma para los dos ambientes, ambos signos y todos los niveles sea $<p_c/100$. El ensayo es para los centros que dieron los exteriores, fijados antes de la referencia.

Con $m$ fijo elegimos tres opciones de fechas mediante tres pares $(s_0,b)$ en los intervalos permitidos. A duración $\sigma=0$, las fechas de las losas breves son funciones afines no constantes de esos parámetros. Se pueden evitar todas las coincidencias entre opciones excluyendo en cada elección una cantidad finita de rectas. Para $\sigma$ suficientemente pequeña queda al menos la mitad de la separación mínima. En particular queda fijada la constante $\sigma_0$ de (Premio-exterior).


## Módulo, confinamiento y probabilidad de referencia

Tomemos $0<\varepsilon_0<\lambda/[100(m+3)]$. Queremos que en cada conector, salvo el final, variar las puntas dentro de los radios $r_0$ de los centros cambie cada premio óptimo en a lo sumo $\varepsilon_0$. Para el conector inicial se requiere la misma conclusión para el máximo desde $f$ hacia el radio de cero. Entre los niveles de dos centros se necesita sólo a igual signo. En la losa media pedimos además el módulo de prefijos y la realizabilidad utilizados en (Valor-medio).

En cada conector los compactos de puntas ya se pueden fijar, usando para el inicial el compacto de entradas que obtuvimos y para los prefijos de la losa media el radio uno. En los ambientes auxiliares por (Cuatro) se tienen con probabilidad tan alta como se quiera acceso, valor absoluto acotado y módulo $\varepsilon_0$ en un radio positivo suficientemente pequeño. Las duraciones consideradas, incluso las de los prefijos, están en un compacto de fracciones positivas uniforme al disminuir $\sigma$. Un mismo radio sirve para todos esos prefijos y todas las puntas. Se toma $r_0$ suficientemente pequeño dentro de las restricciones previas, dejando margen para el redondeo. En la losa media queda así fijado también $\rho_0$ de (Valor-medio). Por (Todos-tramos), el piso de los premios y los compactos de las puntas, todos los óptimos auxiliares necesarios quedan en un compacto fijo, salvo un costo tan pequeño como se quiera. Se pueden imponer todos estos requisitos auxiliares adicionales con fallo total $<p_c/10$.

Fijamos ahora $W$ mayor que ese compacto, que $D+4$, que cuatro y que el mínimo de (Hijas). Aumentándolo aún por una constante fija, ningún óptimo efectivo de esas conexiones puede mejorar o empatar saliendo de $|x|<W$. En efecto el valor auxiliar es realizable y (Fondo-madre) da a los caminos que salen una penalización que supera el costo del piso auxiliar uniforme. Esto es posible porque $L$ se fijó independientemente de $W$. En la referencia se conservan así los valores y los módulos necesarios. En el tramo inicial se maximiza sobre una misma lista de entradas para cada extremo, sin requerir un módulo de $f$. Escribiremos $U_l^\nu$ para el máximo entre centros del mismo signo en el conector que termina en el nivel $l$, con $|U_l^\nu|\le1$. Puede diferir entre las dos referencias.

El evento conjunto descrito tiene probabilidad condicional al menos
$$
                      p_c-4p_c/100-p_c/10\ge p_c/2 .
 \tag{Referencia-común}
$$
Se descontaron del evento de reunión los dos fallos de fondo efectivos, el del fondo auxiliar medio, el de los premios entre centros y los fallos auxiliares adicionales. Ninguno se estimó condicionado en la reunión. La cota vale dado el par de exteriores que pasa las pruebas con los parámetros fijados, para la opción de fechas elegida con esa información. Tras el segundo sorteo en las losas breves sólo conservaremos de la referencia las conclusiones para los conectores, incluidos sus subintervalos en la losa media.

