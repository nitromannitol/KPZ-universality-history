# Datos distintos de la semilla

Dictamen independiente sobre II.32 §§2–4 (V276) y la transición de semirrecta (V290). Usamos [el teorema del campo](prueba/76_conclusion.md), con [las unidades de OSBD](prueba/74_osbd.md), $B=T^{1/3}$ y $r=r_T$ determinista en un compacto interior. Para cada tal sucesión las conclusiones siguientes se obtienen con los insumos ya probados, excepto donde se indica la condición adicional sobre el precio cero. Nada de este archivo se usa en la identificación del paisaje.

Las versiones independientes de las estimaciones de [compacidad directa](prueba/60_compacidad.md) empleadas aquí se aplican con (CU) obtenida en [el paso de las secantes](prueba/55_cocientes.md) y (Momentos-E) probado en [la conversión](prueba/61_conversion.md). Denotamos por $\beta=\sqrt 2 B_0$ un browniano bilateral de varianza dos por unidad de espacio, donde $B_0$ tiene varianza uno y el ancla es cero. En [la segunda lectura](lecturas/osbd.md) se verifican II.31–32 y se propone la deducción gaussiana del variograma que se desarrolla aquí.

## 1. Perfiles sobre la recta

Sea $x_i=i/(\tau T^{2/3})$, $f_T(x_i)=(h_i(0)+ri)/(\sigma T^{1/3})$ con interpolación lineal. Se admite una lista finita de tales perfiles que converge conjuntamente en ley sobre compactos a funciones reales continuas $f$, con envolvente superior $f_T(x_i)\le C |x_i|+Z_T$ de $C$ determinista y $Z_T$ ajustado. Toda la lista es independiente de los relojes posteriores a cero. También cabe incluir entradas con soporte activo finito, discretizando cada punto distinto por la fila correspondiente y fijando su altura normalizada con error $o(1)$. En éstas se toma el máximo en la lista, con valores $-\infty$ sin acceso.

A tiempo $Tt$, $j=\lfloor cTt+\tau T^{2/3}y\rfloor$, se obtiene, en ley tras interpolación y conjuntamente con el campo futuro,
$$
 \frac{h_j(Tt)+rj-Tt v(r)}{\sigma T^{1/3}}
 \Longrightarrow Y_f(t,y)=\sup_x\{f(x)+\mathcal L(x,0;y,t)\}.
$$
El mismo paisaje independiente de la lista se usa para todas las entradas. El campo futuro se restringe a los tiempos de salida no negativos. Para interpolar la salida se toman mallas de paso decreciente en $(y,t)$, usando los valores crudos en sus vértices y un valor real arbitrario en caso de inaccesibilidad. El control uniforme de crudos en cada compacto de $t>0$ se obtiene en la misma prueba. La independencia se pide conjuntamente para la lista frente a los relojes futuros, y no respecto del pasado original. Para la prueba, en $0<d\le t\le D$ y $|y|\le A$, aplicar (Tramo) de [la compacidad directa](prueba/60_compacidad.md) en el horizonte $DT$, sistema de referencia iniciado en cero, con descuento elegido para que
$$
  \mathcal H_r(i,0;j,Tt)/(\sigma T^{1/3})\le W_T-(C+1)|x_i|
$$
simultáneamente, donde $W_T$ tiene todos los momentos uniformes. Las constantes de las unidades y sus inversas son acotadas. Comparar con $i=0$, que da un piso ajustado simultáneo por el acceso y el ajuste de los crudos en compactos. Quedan todos los ganadores en un compacto determinista salvo probabilidad arbitrariamente pequeña. También quedan los candidatos a distancia vertical reescalada acotada de la cima. En el límite se extrae conjuntamente $Z_T$ para pasar la envolvente en una lista densa. El mismo descuento se transmite sobre compactos crecientes por Portmanteau y luego se agota, como en la prueba de composición. En base compacta la maximización es continua y se aproxima por las mallas. Esto da la convergencia afirmada. Los supremos que definen la independencia del futuro se recuperan primero a partir de listas crudas para evitar que una interpolación lea el pasado.

Para el dato afín $h_i(0)=-ri+O(1)$ con error uniformemente acotado, se tiene $f=0$. Para identificar el perfil a tiempo uno con el proceso del punto fijo, se usa [Nica, Quastel y Remenik v3, (4.2) y corolario 4.2](https://arxiv.org/pdf/2002.02922v3#page=8) a una duración fija. En (4.2) la hoja con parábola compensada aparece en el orden salida, entrada, comparado con la definición de la misma página. En una losa fija la transposición con reflexión conserva la ley por [DOV v7, lema 10.2](https://arxiv.org/pdf/1812.00309v7), y la reflexión de la sección plana conserva su ley por simetría del punto fijo en MQR, teorema 4.5(v). También se puede usar directamente [DZ v3, (6)](https://arxiv.org/pdf/2412.13032v3) con entrada plana. Para esa entrada se obtiene $2^{1/3}\mathcal A_1(2^{-2/3}y)$ por [MQR v3, (4.15)](https://arxiv.org/pdf/1701.00018v3#page=26). La conexión entre las dos construcciones viene de NQR. Por sí solo, el ejemplo 4.17 de MQR no la demuestra. En cero su distribución acumulada es $F_{\rm GOE}(4^{1/3}s)$, por el supremo de Airy$_2$ menos parábola en la recta, [Quastel y Remenik, (1.1)](https://arxiv.org/pdf/1111.2565v3#page=2). En efecto la sección de origen variable se identifica por inversión y reflexión de DOV, lema 10.2, y la invariancia por reflexión de la sección de cuña de MQR 4.5(v). La primera curva del ensamble de DOV que interviene al partir de la semilla es el Airy$_2$ con parábola restada. El Airy$_1$ aquí mencionado es el de la entrada plana.

Para $\mu_r$ ordinaria con ancla cero a tiempo inicial se tiene $f=\beta$ por (IB). El máximo espacial en coronas usado en (Origen-E) da $C=1$ con $Z_T$ de todos los momentos. En un punto, $Y_\beta(1,0)$ tiene la ley de
$$
 \sup_x\{\sqrt 2\,B(x)+\mathcal A_2(x)-x^2\},
$$
donde $B$ es un browniano bilateral estándar independiente de $\mathcal A_2$. Es Baik–Rains por [Chhita, Ferrari y Spohn, corolario 2.3](https://arxiv.org/pdf/1611.06690v3#page=6), en la normalización de esa fórmula. La ley se usa como identidad para los procesos del supremo.

En ambos ejemplos los momentos de listas puntuales convergen a cualquier orden fijo. Para el equilibrio basta (Dos-puntos). Para la entrada afín el mayorante da la parte positiva y el puente desde cero controla la negativa en acceso. En su fallo se puede usar el candidato vertical desde $j$ con pérdida acotada por $C T^{2/3}$ en las unidades normalizadas, en un evento exponencialmente raro. Una constante $Z_T$ meramente ajustada para datos generales no da convergencia de momentos.

## 2. Origen óptimo y variograma

Sea $\mathcal Z$ un maximizador de $\beta(x)+\mathcal L(x,0;0,1)$. Existe por la parábola y tiene momentos de todo orden por (Par) y el control browniano. En efecto, la probabilidad de que la caja unitaria de índice $k$ contenga un máximo se acota comparando con el candidato cero. Para $|k|\ge4$ basta una desviación de orden $k^2$ en el residuo, en ese candidato o en el máximo browniano en la caja. La suma fuera de radio $M$ decrece más rápido que cualquier potencia de $M^{-1}$. Dadas dos ventanas compactas intervalares con un hueco abierto de longitud positiva, fijemos el paisaje y los incrementos interiores del browniano en ambas ventanas. La diferencia de máximos contiene el incremento independiente del hueco con coeficiente de módulo uno, de modo que casi seguramente no es cero. El ancla se cancela incluso si pertenece al hueco. Una lista numerable de ventanas racionales permite excluir cualquier pareja de máximos distintos. La ley de $\mathcal Z$ es simétrica por reflexión de la sección y del browniano. Para $t>0$ y $y$ fijos el origen ganador tiene ley $y+t^{2/3}\mathcal Z$ por escala y traslación. El recorte anterior, convergencia en compactos y unicidad del máximo dan convergencia en ley de cualquier selección medible de los orígenes óptimos del equilibrio de OSBD divididos por $\tau T^{2/3}$. Convergen los momentos por (Origen-E).

Damos una prueba de la varianza que evita usar (OrigenVar) en el modelo discreto. A duración uno escribamos $Y_a=Y_\beta(1,a)$, $X_a=Y_a-\beta(a)$ y $Z_a$ para el origen ganador. Sea $k_b(x)=|b|+|x|-|b-x|$, la covarianza browniana de $\beta(b)$ y $\beta(x)$. Inclinar por $e^{\theta\beta(b)-\theta^2|b|}$ desplaza $\beta$ por $\theta k_b$, por las leyes gaussianas finitas y continuidad. Derivando la media de $X_a$ en cero,
$$
       \operatorname{Cov}(\beta(b),X_a)=\mathbb E k_b(Z_a)-k_b(a).
$$
En la esperanza con densidad se puede derivar por momentos y gaussianidad. En el máximo desplazado los maximizadores quedan en un compacto común ya que $|k_b|\le 2|b|$. Por unicidad del maximizador original los cocientes incrementales convergen a $k_b(Z_a)$ entre las cotas dadas por el origen original y el desplazado. Son uniformemente acotados. Se resta la variación en $a$.

Por estacionariedad de los incrementos de entrada y del paisaje bajo traslación común, $\operatorname{Var}X_a=V$ no depende de $a$. Para $a>0$ grande, (Tubos) a radio $a/4$ y los momentos uniformes permiten sustituir $X_0,X_a$ en norma dos con error $o(1)$ por variables independientes. En efecto, para la lista $\{0,a\}$ los dos grupos son disjuntos y los intervalos de incrementos brownianos también lo son. La cota de la corriente localizada por el radio y Hölder con el error rápido permiten el paso en norma dos. En consecuencia $C_a=\operatorname{Cov}(X_0,X_a)\to0$. Como $\operatorname{Var}(Y_a-Y_0)=2a$, el desarrollo de la varianza de $\beta(a)+X_a-X_0$ da
$$
 \begin{aligned}
 V &= C_a+\operatorname{Cov}(\beta(a),X_0-X_a)\\
   &= C_a+2\mathbb E|\mathcal Z|+2a
                   -\mathbb E|a-\mathcal Z|-\mathbb E|a+\mathcal Z| .
 \end{aligned}
$$
La última diferencia de términos dependientes de $a$ tiende a cero por dominación por $2|\mathcal Z|$, aparte de $C_a$. Por tanto $V=2\mathbb E|\mathcal Z|$. Ahora para todo $a\in\mathbb R$ la misma identidad de covarianza aplicada a $\beta(a)+X_a$ da $\operatorname{Var}Y_a=2\mathbb E|a+\mathcal Z|$. Por tanto se tiene también $C_a=\mathbb E(|a-\mathcal Z|+|a+\mathcal Z|)-2|a|=2\mathbb E[(|\mathcal Z|-|a|)^+]$ para todo $a$ por simetría. Por escala e invariancia a tiempo fijo,
$$
 \mathcal V(t,y)=\operatorname{Var}Y_\beta(t,y)=
                   2\mathbb E|y+t^{2/3}\mathcal Z|\qquad(t\ge0).
$$
Para $t=0$ se lee el perfil inicial. En distribuciones en $y$ la derivada segunda es cuatro veces la ley de $-t^{2/3}\mathcal Z$. Para $0\le s\le t$, reanclando en $(s,x)$ y usando independencia del futuro e incrementos brownianos en ese instante,
$$
 \operatorname{Cov}(Y_\beta(s,x),Y_\beta(t,y))
   =\tfrac12[\mathcal V(s,x)+\mathcal V(t,y)-\mathcal V(t-s,y-x)] .
$$
La convergencia de momentos permite trasladar esta identidad a los límites de las covarianzas normalizadas de OSBD.

## 3. Caminos con extremos deterministas

Para cada pareja macroscópica fija $(x,s),(y,t)$ con $s<t$ supongamos pérdida $o_{\mathbb P}(T^{1/3})$ respecto del óptimo. En fallo de acceso se elige una interpolación cualquiera, por ejemplo la recta. Sea $z_T(u)=(i(Tu)-cTu)/(\tau T^{2/3})$ para la trayectoria. Por (Puente-E) el valor centrado de la trayectoria en unidades $\sigma B$ tiene cota inferior ajustada. Por (Trayectoria) su oscilación transversal reescalada es ajustada. A cualquier subintervalo $[u,v]$ le queda también un piso ajustado común, restando al premio total las cotas superiores de los dos tramos complementarios, por (Tramo) con los pesos en las puntas exteriores. Aplicar (Trayectoria) al subintervalo da
$$
      \operatorname{osc}_{[u,v]} z_T\le W_T(v-u+1/T)^{1/3}
$$
simultáneamente, con $W_T$ ajustado. Los tramos vacíos se omiten. La interpolación de malla a lo sumo $1/T$ es ajustada y aproxima uniformemente los caminos en probabilidad.

En toda partición fija del intervalo, los máximos entre las posiciones sucesivas suman entre el premio del camino y el óptimo total. El centrado se suma. Se pasa a un límite conjunto por el control en compactos y la continuidad de la evaluación. La suma de valores del paisaje coincide con el valor total. Una familia densa numerable de particiones y la continuidad extienden esta propiedad a todas las particiones. Por [DOV v7, §12, teorema 12.1](https://arxiv.org/pdf/1812.00309v7#page=64) se obtiene la geodésica única para cada pareja determinista. Su gráfico como relación entre campo y trayectoria está dado por las igualdades numerables y los dos extremos, por tanto es boreliano. Condicionar una ley conjunta subsecuencial en el campo deja masa uno en ese único camino para casi todo campo. Esto determina la ley conjunta, incluyendo listas finitas de parejas y selecciones, sin postular unicidad para extremos arbitrarios dependientes del campo.

## 4. Plano en semirrecta

A cada pareja de puntas $(x,s;y,t)$ de un compacto interior se reinicia el modelo a tiempo $Ts$ prohibiendo las filas a la izquierda de $i=\lfloor cTs+\tau T^{2/3}x\rfloor$. La semilla se apoya sólo en $i$, el plano vale cero para todas las filas $l\ge i$. Al centrar la altura final como la semilla, el plano maximiza el premio centrado de semilla desde $l$ más
$$
  \frac{r(l-i)}{\sigma B}=\lambda_T(z_l-z_i),\qquad
   z_l=\frac{l-cTs}{\tau T^{2/3}},\qquad
   \lambda_T=\frac{r\tau B}{\sigma}.
$$
Sólo intervienen $i\le l\le j$, las demás filas son inadmisibles o inaccesibles. Si $\lambda_T$ está acotado superiormente, (Tramo) con destino en compacto descuenta el crecimiento positivo con margen de una unidad. El competidor en $i$ da un piso ajustado simultáneo. Así se recortan todos los orígenes a un compacto, incluso si el inicio varía en la caja.

* Si $rB\to-\infty$, entonces para $z_l-z_i\ge\eta>0$ el descuento tiende a infinito, mientras en la base recortada el supremo del campo de semilla queda ajustado. Para $0\le z_l-z_i\le\eta$ basta el módulo espacial de la semilla y la corrección no positiva. Dejando bajar $\eta$, la diferencia entre plano y semilla dividida por $\sigma B$ tiende uniformemente a cero en probabilidad. Por orden vale para cualquier dato intermedio, aun elegido según la realización, pues las dos cotas se dan sobre la misma realización.
* Si $rB$ converge a un límite finito y las pendientes quedan en un compacto interior, entonces $r\to0$ y $\lambda_T\to\lambda$ finito. Ahora $z_i=x+O(T^{-2/3})$ y las mallas de filas se hacen densas. En base compacta la variación del extremo inferior del intervalo de maximización se controla por continuidad uniforme del campo, escogiendo el extremo superior estrictamente mayor que los $x$ de la caja. El descuento anterior también pasa al límite. Se obtiene conjuntamente con la semilla el campo $\sup_{z\ge x}\{\mathcal L(z,s;y,t)+\lambda(z-x)\}$. En dirección crítica fija $c=v'(0)$, con origen y destino de coordenada transversal cero y duración uno, es el supremo de $\mathcal A_2(z)-z^2$ en $z\ge0$.
* Si 0 es pendiente interior y $x_T/T^{2/3}\to+\infty$ para enteros deterministas $x_T$, trasladar el origen a $x_T$ en el plano de la recta a pendiente cero. En las observaciones $x_T+\lfloor c_0 Tt+\tau_0 T^{2/3}y\rfloor$, $c_0=v'(0)$, las filas ganadoras en el instante cero están a distancia $O_{\mathbb P}(T^{2/3})$ de $x_T$ en todo compacto de $t>0,y$. Con probabilidad tendiente a uno están todas a la derecha de cero. Los valores coinciden entonces con los de la semirrecta original y el límite tras restar $Tt v(0)$ y dividir por $\sigma_0 B$ es el del plano de la recta. Para una lista finita de tales ventanas con interceptos separados por distancias mucho mayores que $T^{2/3}$, sus ganadores se pueden restringir con probabilidad arbitrariamente alta a tubos deterministas de radio $M T^{2/3}$ alrededor de sus propias características. En efecto el piso ajustado del ganador y (Trayectoria) controlan su oscilación simultáneamente. Para $M$ fijo y $T$ grande los tubos son disjuntos y las restricciones se leen de marcas independientes. Una unión y luego $M\to\infty$ dan independencia de los procesos límite.

Esta clasificación no permite trasladar una ley GUE de semilla a todas las pendientes del plano en semirrecta. La condición de pendiente cero interior del último punto equivale a $r_*>0$ para el extremo de $I=(-\infty,r_*)$. En el segundo punto ya es forzosa por la compacidad interior y la convergencia $r_T\to0$. El [examen del extremo](alternativas/critica_colas.md) da varios criterios para probarla, pero la cuestión sigue abierta. El primer punto tiene contenido incondicional para toda pendiente interior negativa.

## Procedencia

El [texto anterior](revisadas/OTROS_DATOS_v1.md) preserva la lectura N016 del 14 de diciembre, usada en N251 y N253, bajo la misma huella en N260. En el presente corte se han comprobado las hipótesis del teorema de campo y se ha precisado la identificación externa de la transición plana.
