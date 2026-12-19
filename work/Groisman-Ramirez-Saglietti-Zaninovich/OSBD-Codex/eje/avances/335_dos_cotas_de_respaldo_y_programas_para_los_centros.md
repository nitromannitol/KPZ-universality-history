# Dos cotas de respaldo y programas para los centros

**15 de diciembre de 2026. Objetivos A y B.** Implementamos las recetas de [332] y [334]. El criterio estricto de [332, §2] puede fallar en la dirección central incluso al observarse un premio útil para acotar la forma. Damos una cota simultánea por convexidad y otra para una terna determinista mediante interpolación de premios. Se conserva el presupuesto de fallo de [332].

## 1. Mantener información cuando el criterio no se cumple

Usamos la malla $\mathcal S$ y las variables $z,\lambda,A$ de [332, (3)], con $Q,E$ posiblemente redondeados por exceso como en su §3. Sean
$$
      l_s=W^d(s)/Q,\qquad b_s=(V_s+E(-s))/t,\qquad
      d_*=\max\left(0,\max_{s\in\mathcal S,\ s<z}
                                    \frac{l_z-b_s}{z-s}\right).
$$
Aquí $b_s$ es una cota de precio y no un apoyo de $g$. Con $L,B,F$ de [332, (3)] ponemos
$$
        J(\lambda)=F(\lambda)
               +\min(0,\lambda d_*-1)
                       \left(\frac{2\sqrt\lambda}{\lambda-1}-z\right).
$$
Si $B(\lambda)<F(\lambda)$ conservamos el intervalo de [332]. En otro caso usamos
$$
            [\min(L(\lambda),J(\lambda)), B(\lambda)]              \tag{1}
$$
y en ambos casos intersecamos con la banda elemental.

En efecto en el acierto de [332] siempre tenemos $g(\lambda)\le B(\lambda)$. Si un precio minimizador de $\lambda v(s)-s$ procedente de un apoyo de $g$ está en $[-4\lceil\sqrt A\rceil,z]$, el argumento de la malla da $g(\lambda)\ge L(\lambda)$. Si está a la derecha, por monotonía y convexidad se tiene $v(s)\ge l_z+d_*(s-z)$ allí. El precio minimizador elegido no supera $2\sqrt\lambda/(\lambda-1)$ por [330, §2], y de aquí $g(\lambda)\ge J(\lambda)$. La misma cota sigue valiendo con la raíz redondeada hacia arriba en $J$. Esto prueba (1) sin nueva excepción, simultáneamente para todas las consultas en la banda, incluso escogidas con los relojes. La fórmula de secantes [330, (4)] se conserva. Ante intersecciones vacías se devuelven las bandas elementales de valor y apoyo.

## 2. Interpolar en el número de avances

Fijemos **antes** del muestreo una terna $\lambda-y,\lambda,\lambda+y$ admisible para [330, (4)]. Para $x$ en esa terna tomamos un minimizador determinista $s_x$ de $xv(s)-s$ como en §1. No se necesita conocerlo para evaluar la cota. Sea
$$
 \begin{aligned}
       u_0&=\min\{j\in\mathbb N:\ j\ge1,\ 12\cdot 2^{b_0}(3/8)^j\le1\},\\
       Q_0&=t+\sqrt{2tu_0}+u_0/3,\qquad n_x=Q_0/x .
 \end{aligned}
$$
Podemos redondear $Q_0$ por exceso. Sea $P$ la envolvente cóncava superior de los puntos finitos $(n,H_n)$ de la lista de [330], definida entre los índices accesibles extremos inclusive. Siempre que $n_x$ esté en su dominio, se añade la cota
$$
               \boxed{\displaystyle g(x)\ge xP(n_x)/Q_0.}         \tag{2}
$$
En efecto con probabilidad de fallo a lo sumo $e^{-u_0}$ para ese $x$ se tiene $W^d(s_x)\le Q_0 v(s_x)$ por [330, (5)]. Para cualquier combinación convexa de puntos de abscisa media $n_x$ y premio medio $P_0$,
$$
        Q_0v(s_x)\ge W^d(s_x)\ge P_0+n_x s_x .
$$
Multiplicar por $x/Q_0$ y restar $s_x$ prueba (2). La envolvente se calcula con los mismos índices obtenidos al construir las rectas de [331, §2]. En efecto el cruce de dos rectas consecutivas corresponde a la pendiente cambiada de signo de la cuerda. Cada recta eliminada tiene su punto por debajo o sobre la cuerda entre los nuevos vecinos, como se ve al evaluar en el cruce de éstos. Las pendientes restantes son decrecientes para los puntos. Así basta interpolar linealmente los dos puntos consecutivos correspondientes, incluyendo el posible dominio de un solo punto.

Con $S=|\mathcal S|$ y $u=b_0+2+\lceil\log_2(S+1)\rceil$ de [332] se tiene
$$
       (2S+1)e^{-u}+3e^{-u_0}\le 2^{-b_0-1}.
$$
En efecto $e^{-1}\le3/8$, $u\ge5$ y $(3/4)^u\le1/2$. El primer término paga los dos signos de la malla y un signo de $-a$, el segundo paga la terna completa, cada uno con a lo sumo $2^{-b_0-2}$. La otra mitad del presupuesto corresponde a [331, §1]. Se obtiene así cobertura simultánea de (1) en la banda y de (2) sólo en esa terna, con riesgo $\le2^{-b_0}$ en el modelo de bits uniformes independientes. Usar el refuerzo en varias ternas exigiría presupuestar sus consultas adicionales. La cota (1) y el método original de [332] no tienen esa limitación de selección.

## 3. Los dos cálculos

En `centros_eje.py`, versión 647c58d8e7865bc7, se puede planificar con `--K` la inversión de precios de [332, §4] para la razón racional dada o con `--m` la estimación de [334] en los tamaños $m,8m$. Para muestrear hay que agregar `--muestrear`. Los tamaños del modo de planificación se refieren a las medias de marcas de Poisson antes de la aproximación por bits. En [334] la media **generada** antes de filtrar es $2wt(3/2-2^{-k_*-1})$ por $\mathbb E 2^L=1+\sum_{k=1}^{k_*}2^{k-1}4^{-k}$. Los tiempos físicos y los tamaños se redondean con enteros y racionales. El modo de semilla de prueba conserva su carácter determinista.

En el primer cálculo se usa el muestreo de [331] y se sustituyen la malla y los intervalos por [332] con (1). Los techos logarítmicos binarios sobre $r\ge1$ se obtienen contando los bits de $\lceil r\rceil-1$, contando cero bits para cero. Los $E$ de [332] admiten el redondeo con $D$ aumentado a ese techo logarítmico. Se redondean las raíces de $E,Q,Q_0$ por exceso como en [331] a $48+2\operatorname{bits}(t+u)$ bits fraccionarios, por lo que cada uno de esos tres errores adicionales es menor que uno. Para las raíces racionales se usa su valor exacto. En el resto de las bandas elementales basta el redondeo hacia arriba a 80 bits. El método `secante` da extremos racionales y usa (2) sólo si se pide la opción de terna prefijada. La ejecución desde la línea de órdenes con $K$ usa esa opción al fijar el paso con [332, (5)]. Se imprimen los extremos y puntos medios racionales, y para lectura los decimales redondeados hacia afuera. La tasa de [332, (6)] corresponde a los primeros, sin redondeo final a precisión fija. El indicador del criterio registra $B<F$ en cada argumento y el de ausencia de contradicción sólo indica que las intersecciones se pudieron realizar.

Para el segundo cálculo se generan las palabras de [334, §§2–3] en orden inverso por bloques. Se leen los dos bits bajos de un byte nuevo en cada decisión de subir de nivel, descartando el resto. En el bloque de índice $j$, para el nivel de semiancho $a$ la fila $i$ ocupa la posición $j+a-1-i$. En particular el destino al comenzar el barrido ocupa $a-2$ y al terminar las semillas ocupan $a-1+eh$. Una letra de la palabra mayor de índice $x$ en el nivel elegido $L$ se transmite al índice $x-(w_L-a)$ si está en $[0,2a)$. Al pasar de $j$ a $j-1$ el índice de cada fila común se reduce en uno. Se quita la primera entrada y se agrega un indicador de inaccesibilidad al final. Esto realiza la intersección de filas y la recurrencia de [334] sin mezclar tiempos ni generar relojes nuevos en los niveles menores. Sólo se aplica el piso al leer las tres entradas finales. Los $4^k$ de [334, (6)] son enteros y el resultado de los dos contrastes es racional. La impresión de esa pareja no lleva un nivel de confianza a tamaño fijo.

## 4. Verificaciones

El archivo `verificar_centros_eje.py`, versión d994fffd3299aae7, compara el cálculo inverso con la evolución directa de cada semilla, recortando el conjunto de filas en cada bloque. Para detectar cambios de nivel se usaron tamaños artificialmente pequeños. Se contrastaron 66969 pares de palabra y partición. Se usaron las 4681 palabras de longitud hasta cuatro sobre ocho letras con todas las particiones ordenadas en tres bloques, admitiendo bloques vacíos, semianchos 2 y 4 y desplazamientos iniciales de una fila. En 3435 casos cambió la terna al ensanchar. Se verificaron por enumeración las probabilidades del nivel y el telescopado hasta seis niveles, y 8750 comparaciones de la interpolación con todas las cuerdas aplicables, además de controles de parámetros y reconstrucción.

La lista de [331] da para [332] con $\ell=64,y=24$ la malla de 236 precios, $u=22$, y sólo en el argumento 88 se cumple $B<F$. La nueva regla de §1 da
$$
         [78.518368090847,80],\qquad [1.037906969847,1.179940795313].
$$
Si se calcula también el refuerzo de §2 en la terna original, $u_0=12$, se obtiene
$$
         [78.940326936325,80],\qquad [1.060691833175,1.167351282962].
$$
Se trata de una comprobación retrospectiva sobre la misma lista. No asignamos un nuevo nivel de confianza a la selección entre métodos después de mirar esa realización. En particular ni siquiera el último ancho permite distinguir la corrección de orden cinco medios. $\square$
