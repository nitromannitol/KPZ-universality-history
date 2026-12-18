# Probabilidad de intervalo para máximos con dos perfiles

**13 de diciembre de 2026.** Estimación auxiliar del programa de [37]. Se obtiene una potencia uniforme para perfiles arbitrarios a ambos lados de un núcleo browniano y de la hoja de Airy. Sólo se requiere un intervalo de anchura fija para cada soporte, y sus centros pueden ser diferentes.

## 1. Resultado

Sean $P_m$ el núcleo browniano de [28, (1)] y $P_\infty=\mathcal S$ la hoja de Airy en las mismas unidades. Para $0<u\le1/2$ pongamos $\Lambda=\log(2+1/u)$. Existen constantes $C,c>0$ tales que si $m\ge C\Lambda^c$, $f,g$ son perfiles semicontinuos superiores con máximos finitos y soportes en intervalos de longitud $\le1$ con centros $x_*,y_*$, y
$$
                    1/2\le1+2(y_*-x_*)m^{-1/3}\le2
$$
(con la convención habitual en infinito), se tiene
$$
       \sup_{v\in\mathbb R}\Pr\{f\star P_m\star g\in[v,v+u]\}
                           \le C\Lambda^c u^{2/5}.               \tag{1}
$$
La cota es uniforme para perfiles independientes conjuntamente del ambiente, por condicionamiento. En intervalos de longitudes $\le R\ge1$ se puede multiplicar la cota por $C R^2$ si la condición sobre los centros vale en los subintervalos usados de longitud $\le1$. Se escoge una cubierta por intervalos cerrados y se omiten perfiles restringidos con máximo $-\infty$. La pertenencia del máximo al intervalo implica la de al menos uno de los máximos restringidos.

Para el caso finito se pueden reducir los dos soportes a un compacto fijo alrededor del origen. Se traslada la entrada y se cambia el tiempo físico de referencia uno a $t_0=1+2(y_*-x_*)m^{-1/3}$. El cambio de las dos coordenadas es $(x,y)\mapsto((x-x_*)/t_0,(y-y_*)/t_0)$. Por escalamiento browniano, tras restar los centros correspondientes, queda el núcleo $P_m$ en esas coordenadas multiplicado por $\sqrt{t_0}$ más un término determinista afín en $x,y$. Éste se absorbe en $f,g$ y el umbral, y las longitudes y la anchura cambian a lo sumo por constantes.

## 2. Parámetros de [30] y [31]

Precisamos el orden de límites de esas notas para la cobertura de un solo compacto de tamaño polilogarítmico en $N=1/u$. Para todo grado fijo de los polilogaritmos iniciales, las cotas de [30] y [31] valen para números de filas mayores que $C\Lambda^c$ con $c$ suficientemente grande según esos grados, las potencias de excepción y el exponente inferior en $r\ge N^{-B}$.

En detalle, en [30, §§2–3] las identidades de incrementos son exactas. Para [30, §4] el término de desplazamiento de las derivas debe ser menor que la deriva física de referencia y los tiempos de las ventanas y ensayos deben ser positivos. Basta $m^{1/3}$ mucho mayor que $K_0+D+1$ en la notación de esa nota. En la zona $1/2\le t\le2$ del ensayo de localización, el único uso de una aproximación en $m$ es el punto $x=y+\eta/2$ donde basta $D m^{-1/3}$ pequeño. Fuera de la zona basta absorber $D m^{1/3}(1+t)$ y los errores de orden $(1+t)(\Lambda^2+\log(2+m)+\log^2(2+m))$ más los del movimiento de entrada en una fracción de $m^{2/3}(1+t)$. En efecto el factor $\sqrt t$ absorbe los logaritmos de $|\log t|$ cuando $t$ es pequeño y al crecer $t$ se usa el factor $1+t$. Para el movimiento de entrada se tiene $|d|=m^{1/3}|1-t|/2$, de modo que su cota de [30, §4] dividida por $1+t$ es $\le C (1+m^{1/6})(\Lambda+\log(2+m))$. Todo se cumple con el umbral indicado en $m$. Las colas puntuales y simultáneas de [DOV, Teo. 2.5 y Prop. 2.7] usadas en [30] son uniformes en el número de filas. [30, §5] ya no lo emplea.

En [31, §2.1] sólo se usa convergencia de la brecha en el punto a tiempo uno para fijar constantes absolutas $a,b_0$ de masa y cuantiles. Basta $m$ mayor que una constante, independiente de las probabilidades pequeñas que se estiman después mediante logconcavidad. Las cotas de incrementos por dos matrices son uniformes cuando los tiempos se mantienen en $[1/2,2]$. Todo el resto de [31] usa las mismas cotas de regularidad e identidades exactas de puentes, con márgenes polilogarítmicos. En particular no se usa en estos pasos el límite cualitativo de compacidad en variación total de [28]. Las referencias [DOV] son a [Dauvergne, Ortmann y Virág, *The directed landscape*](https://arxiv.org/pdf/1812.00309).

También se pueden usar las cotas de [31] en una coordenada espacial común para dos franjas de alturas comparables. Si en una de ellas se toma $H(x)=b H_0(x/b^2)$ con $b$ acotado por arriba y separado de cero, se conserva la varianza dos. Lo mismo vale para la otra franja invertida. Para (2) de [31] se usan las unidades de la cara cuya brecha se prueba. Las dos minoraciones para los incrementos de la otra cara siguen teniendo la varianza dos con derivas modificadas por factores acotados. El horizonte del ensayo se cambia por un factor acotado por arriba y separado de cero como en [revisión de 31, §6]. Se conservan la representación de las líneas y las comparaciones de incrementos. Así vale también [31, (6)] con constantes uniformes para cocientes en un compacto de $(0,\infty)$.
## 3. Un máximo interior en un corte

Para $m$ finito, partamos las filas en dos grupos independientes de cantidades $\lfloor m/2\rfloor$ y $m-\lfloor m/2\rfloor$. Por composición exacta, con los perfiles de las dos puntas ya en un compacto fijo,
$$
                       f\star P_m\star g=\sup_z(H(z)+C(z)).
$$
El tiempo del corte es $\lfloor m/2\rfloor/m+2z m^{-1/3}$. Se resta en cada grupo la fracción correspondiente del centro $2\sqrt m$ y el término lineal correspondiente de [28, (1)]. Por escalamiento, las caras respecto a la variable $z$ son las del final de §2 con $b$ la raíz cúbica de la fracción de filas del grupo, trasladando y reescalando los perfiles de entrada. En el resto del dominio se toma el máximo sólo donde los tiempos de los dos grupos sean admisibles.

Salvo excepción de probabilidad $O(u^{10})$, hay un máximo en $[-K,K]$, $K$ polilogarítmico en $1/u$. Para verlo consideremos las trayectorias óptimas de los dos pares diagonales extremos de un compacto fijo que contiene ambos soportes. Para cada par la posición del corte está en ese intervalo salvo la excepción indicada por [DOV, Lema 9.3], con la traslación de los dos extremos por la misma coordenada. En efecto la función maximizada sobre el corte para un par diagonal es, salvo constantes y traslación, la suma de las primeras líneas desde origen común de dos ambientes independientes con uno de ellos invertido. El exponente $3/4$ en la cola del lema basta. Por [DOV, Lema 3.6], simultáneamente para cada par de puntos de los soportes se puede escoger la trayectoria extrema derecha con posición de corte entre las dos posiciones extremas. El ajuste aditivo del centrado no cambia la elección del corte. El máximo con los perfiles se alcanza por compacidad. Se dispone de ambas caras en una ampliación por margen diez de la ventana elegida por la condición sobre $m$, aumentándola si hace falta.

Pongamos $r=u^{1/5}$, suponiendo $u$ suficientemente pequeño para que $10r^2<1$. Cubramos $[-K,K]$ por $\le K' r^{-2}$ celdas cerradas de longitud $r^2$. Para cada celda ampliemos por $r^2$ a cada lado. En la **primera** cara escribamos $U=H-A_1$ como en [35, §4]. En el intervalo ampliado exigimos constancia de $U$ y que la cuerda de $A_1$ quede por encima de $\max(A_2,X_2-U_{\rm izq})$ con holgura al menos $D r$ para una constante $D$ grande, donde $U_{\rm izq}$ es el valor en la punta izquierda. Si falla la prueba y en la celda hay un máximo de la suma, se tienen las hipótesis de [31, (6)] en el intervalo ampliado, con umbral polilogarítmico por la oscilación de $A_1$. Es el mismo argumento de [35, (7)]. Su costo por celda es $\le K r^4$ más excepciones arbitrarias. Basta pues pagar $K r^2$ en total por las celdas fallidas que contienen un máximo.

## 4. Traslación gaussiana en la celda

En cada celda restante imponemos el ensayo de cuerda y constancia pero **no** la condición de máximo global. Basta que el máximo de $H+C$ restringido a la celda pertenezca al intervalo de longitud $u$. Fijando la segunda franja y los datos exteriores de la primera como en [35, §4.1], la primera línea en el intervalo ampliado tiene ley de puente de varianza dos condicionado a los dos pisos. La probabilidad de aceptación es $\ge1/2$ por el margen de la cuerda y reflexión, tomando $D$ grande. El valor de $U$ es conocido. Para una cota superior del ensayo de intervalo se paga entonces el doble de la probabilidad bajo el puente sin pisos.

En el puente ordinario, fijemos el proceso de incrementos sobre la celda desde su extremo izquierdo. El valor del puente en ese extremo, condicionalmente a esos incrementos, es gaussiano de varianza $r^2$. En efecto las dos partes exteriores de longitudes $r^2$ dejan para esa variable el producto de dos densidades gaussianas de varianza $2r^2$, una de ellas con el corrimiento fijado por el incremento de la celda. El máximo en la celda es un traslado de esa variable. El costo por celda es $\le C u/r$. Sumando, resulta
$$
              K(r^2+u/r^3)+O(u^{10})\le K' u^{2/5}.
$$
La cota para la hoja se obtiene pasando al límite de [28, (1)] en los dos soportes fijos. Maximizar frente a perfiles semicontinuos de máximos finitos es 1-Lipschitz en el núcleo. Para pasar una cota superior se usa un intervalo **abierto** ligeramente ampliado y luego se lo reduce. Esto prueba (1).

La estimación no exige que las dos entradas tengan un único sitio óptimo ni que el umbral se elija antes de muestrear perfiles independientes. Sí se debe mantener la independencia del núcleo respecto del par de perfiles y el umbral cuando se condiciona en ellos.
