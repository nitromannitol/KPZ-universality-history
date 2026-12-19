# Exclusión de tres ramas en un salto y clasificación lateral

Se supone (CU) en $I$. Usamos las versiones de [Busemann](../busemann.md) y la identificación [OSBD](osbd.md). Cada afirmación casi segura de esta nota es simultánea para los puntos y las pendientes indicados, incluidos los parámetros de salto aleatorios. La ley de los relojes es ordinaria. En un salto $\rho\in\Xi$ escribimos
$$
       h^-=h^{\rho-},\quad h^+=h^{\rho+},\qquad D=h^--h^+ .
$$
El signo de los potenciales en esta nota designa el lado de la pendiente. Una falta de acceso en un máximo variacional se representa por $-\infty$.

## 1. Tres caminos en una ventana de pendientes

Sea $K\Subset I$ un intervalo, $T\to\infty$, $R=T^{2/3}$, $B=T^{1/3}$. Consideremos un intervalo determinista $J\subset K$ de longitud $\le B^{-1}$. En el tiempo cero se permite cualquier ventana de destinos $[x,x+m]$, $0\le x\le R$, $m$ entero fijo. Escribimos $E_J$ para la existencia en $[-T,0]$ de tres geodésicas estrictamente ordenadas en posiciones, incluso antes y después de las marcas, con destinos en una misma de las ventanas. La de la izquierda debe estar calibrada por alguna versión de una pendiente de $J$, la de la derecha por alguna versión de una pendiente de $J$, posiblemente otra, y a la del medio sólo se le pide optimalidad entre sus dos puntas. Entonces
$$
                        \sup_J\mathbb P(E_J)=o_{K,m}(1).
 \tag{Tres}
$$
El resultado vale también si $m=o(R)$. Para la prueba basta tratar intervalos cerrados. Todas las condiciones son medibles porque la ventana de observación usa un cono finito y las versiones de perfiles sobre éste se recuperan de las de un denso y las pendientes extremas.

**Localización y discretización de las entradas.** Podemos reemplazar la trayectoria izquierda por la inferior desde su potencial hacia su destino, y la derecha por la superior en su caso. Esto preserva la separación estricta. Con fallo $\le C_q L^{-q}$ para cada $q$, con $L$ grande fijo, los orígenes de ambos caminos están en un intervalo $W$ de radio $C_K L R$ alrededor de $-c_*T$ para la dirección $c_*$ del extremo izquierdo de $J$. En efecto basta (TubM) en dos pendientes y dos destinos extremos por (CU) y orden. El origen del camino intermedio queda allí también. Se puede recortar a $W$ las entradas exteriores sin alterar los elegidos. El número $N$ de listas distintas de entrada hasta constante aditiva en $W$ tiene esperanza $\le 1+C_K\sqrt L$ por (Numero) de [saltos §1](saltos.md). Son datos del pasado hasta $-T$. Sólo después de fijarlos se usan los resultados sobre los caminos de una losa fresca. La ventana final está en un compacto de las coordenadas de la misma característica.

**Paso a geodésicas separadas.** Para $L$ fijo, formulamos la prueba para las entradas recortadas y los tres orígenes en $W$. Por (Paisaje) hay acceso con probabilidad que tiende a uno y los premios centrados entre todos esos orígenes y destinos, divididos por $B$, están acotados en probabilidad. Todas las trayectorias consideradas son óptimas entre sus propias puntas. Por (ModuloCamino) de [anticoncentración §5](../anticoncentracion.md) están confinadas y tienen módulo ajustado en las unidades de (Paisaje), salvo las discontinuidades de una fila que desaparecen. Para cada tramo interior determinista de duración una fracción positiva de $T$ sus premios centrados divididos por $B$ quedan también acotados en probabilidad, por el mismo confinamiento y (Paisaje) en ese tramo.

Fijados $0<a<b<1$, en el tramo de tiempos transcurridos $[aT,bT]$ excluimos que el camino del centro permanezca a distancia $\le r R$ de cualquiera de los dos exteriores. El error tiende a cero al hacer primero $T\to\infty$ y luego $r\downarrow0$. En efecto primero acotamos la pérdida del tramo en $A B$ y luego usamos (SinParCercano) de [estabilidad §§1–3](../estabilidad.md). Se aplica condicionalmente a cada entrada recortada y se suma con factor $\mathbb E N$. Para el óptimo superior la misma prueba es válida. En Mecke la condición de que siga elegido al quitar marcas de fondo vale para el desempate superior, porque no aparece ningún competidor superior empatado al quitar marcas. El primer y el último destino con un prefijo dado se prueban en los mismos lados respectivos por orden. Las cotas de (Ramas) usan sólo la consistencia de los prefijos. En la prueba de la exclusión el rival no necesita ser el elegido de otra entrada. No se ha condicionado en la existencia de la terna ni en el éxito de localización.

Si (Tres) fallara, con $L$ suficientemente grande tendríamos ternas recortadas con probabilidad separada de cero a lo largo de una sucesión. Guardamos el campo, la indicadora de existencia y una selección medible de tres trayectorias en ese caso, completando con trayectorias ficticias fijas en el complementario. En las unidades de (Paisaje) extraemos un límite conjunto. En el suceso límite de indicadora uno las tres curvas son geodésicas del mismo paisaje, por la igualdad de composición en particiones racionales y la continuidad como en [consecuencias §4](consecuencias.md). Sus puntas pueden ser aleatorias. Las tres puntas finales son una sola en la escala límite pues $m/R\to0$. Las geodésicas están ordenadas en sentido amplio. Ninguna pareja coincide en un intervalo interior de longitud positiva, por la exclusión anterior aplicada a la lista numerable de $a,b$ racionales. En efecto una coincidencia obligaría a distancia uniforme $<r$ en algún tramo fijo en las aproximaciones convergentes para cada $r>0$. Si coinciden las dos exteriores se intercala la tercera.

Por [Dauvergne, *The 27 geodesic networks in the directed landscape*, lemas 3.3(2) y 5.1](https://arxiv.org/pdf/2302.07802) el cierre de las coincidencias interiores de cada pareja, si no es vacío, es un intervalo no reducido a un punto. Así en el suceso límite no hay ningún encuentro interior. Restringiendo las tres geodésicas a la segunda mitad de la losa queda una estrella inversa de tres ramas en su extremo final a tiempo cero.

Pero por el teorema 1.5 del mismo trabajo el conjunto $\mathrm{Star}_3$ tiene dimensión de Hausdorff dos para la métrica con exponentes $1:2:3$. La proyección al tiempo con su métrica ordinaria tiene por ello dimensión a lo sumo $2/3$, pues un diámetro $d$ cuesta a lo sumo $d^3$ en la proyección. Casi seguramente el conjunto de tiempos así obtenidos tiene medida de Lebesgue nula. Por estacionariedad y Fubini la probabilidad de una estrella en cualquier posición a un tiempo prefijado es cero. Para la medibilidad se pueden parametrizar los testigos por tres curvas continuas, con igualdades de optimalidad en una lista densa de particiones, y separación positiva en cada compacto anterior al tiempo final. La proyección analítica es universalmente medible. Esto contradice la probabilidad positiva en el límite y demuestra (Tres).

## 2. Pasar de una ventana de pendientes a todos los saltos

Casi seguramente **no existen**, en un mismo salto $\rho\in\Xi$, tres geodésicas hacia el pasado infinito estrictamente ordenadas desde cierto corte hacia el pasado, con las dos exteriores calibradas allí por versiones de $\rho$. La del medio puede ser una geodésica cualquiera.

Basta probarlo hasta el corte en tiempo cero, luego trasladar a tiempos enteros. Si hubiera una terna hasta ese corte, podríamos tomar una ventana entera finita que contenga todas las puntas y además una discrepancia en $\rho$ a tiempo cero, por [Busemann §1](../busemann.md). Por lo tanto basta una ventana $[0,m]$ fija, admitiendo traslaciones enteras en la conclusión. Agotamos $I$ con compactos deterministas $K$ de extremos que no son saltos casi seguramente.

Partimos $K$ en $O_K(B)$ intervalos $J$ de longitud $\le B^{-1}$. En cada $J$ pedimos las ternas hasta antigüedad $T$ y un salto en ese intervalo de pendientes en los $m$ gradientes de la ventana. Para cada traslación $x=0,\ldots,\lfloor R\rfloor-1$ la probabilidad es la misma. El número de esas traslaciones con un salto visible en $J$ es a lo sumo $m Z$, donde $Z$ es la masa entre las pendientes extremas de $J$ en $(0,\lfloor R\rfloor+m]$. En efecto cada aparición requiere al menos una unidad, y se cobra a lo sumo $m$ veces. En el evento pedido para cualquier traslación se tiene además $E_J$. Por (EspP) aplicado a los dos extremos y la contribución media, $\|Z\|_2\le C_K\sqrt R$ para $T$ grande según $m$. Al promediar y usar Cauchy–Schwarz obtenemos por intervalo
$$
        \frac{m}{\lfloor R\rfloor}\mathbb E[Z\mathbf1_{E_J}]
                   \le C_{K,m} R^{-1/2}\mathbb P(E_J)^{1/2}.
$$
Como $B=\sqrt R$, la suma tiende a cero por (Tres). La estimación en la losa finita basta aun para la probabilidad exterior del suceso de existencia hacia todo el pasado. Esta compensación por la masa del salto permite usar una estimación sin tasa en (Tres).

## 3. Potenciales intermedios

Casi seguramente, para cada $\rho\in\Xi$, **todos** los potenciales eternos $F$ con (Encaje) de [Busemann §2](../busemann.md) son
$$
 \boxed{\quad F=\max\{h^-+r,\ h^++s\},\qquad
       r,s\in\mathbb R\cup\{-\infty\},\quad \max(r,s)>-\infty .\quad}
 \tag{Intermedios}
$$
La representación es única. Para valores enteros del potencial los parámetros finitos son enteros. Para el recíproco basta la propagación por máximo y el orden espacial de $D$.

Para probar la necesidad, en una sección de tiempo entero escribimos
$$
          a_i=\nabla F_i-\nabla h^-_i,\qquad
          b_i=\nabla h^+_i-\nabla F_i .
$$
Son cantidades no negativas. Si hubiera $b_i>0$ y $a_j>0$ con $i<j$, tomaríamos caminos calibrados por $h^+,F,h^-$ respectivamente hacia $i-1,i,j$. A cualquier antigüedad sus posiciones están estrictamente ordenadas. Para el primer par se aplica (Rastro) de [bloque §1](../bloque.md) a la diferencia $F-h^+$, que crece estrictamente de $i-1$ a $i$. Para el segundo se aplica a $h^--F$ que crece estrictamente entre $i$ y $j$. La prueba por evaluación cruzada es determinista y sólo necesita el orden de los gradientes en todos los cortes. La terna es imposible por el §2.

Así todas las unidades de $a$ preceden espacialmente a las de $b$, admitiendo una fila común. Si una de las dos clases es vacía queda un potencial lateral más una constante en esa sección. Si ambas aparecen, hay un último sitio $k$ con $a_k>0$ y no hay $b_i>0$ para $i<k$. A la izquierda de $k$ se tiene $F=h^++s$ y desde $k$ inclusive $F=h^-+r$, para constantes finitas. En toda la sección $F-h^+$ es no decreciente y $F-h^-$ no creciente. Se obtiene por tanto el máximo de los dos términos. En todos los casos los parámetros se recuperan por los ínfimos respectivos de $F-h^-$ y $F-h^+$, pues $D$ no está acotado en ninguno de los dos lados. El máximo con esos parámetros se propaga exactamente a todas las secciones siguientes, y la unicidad impone los mismos parámetros desde cualquier sección entera anterior. Esto prueba (Intermedios) en todo el espacio y el tiempo.

En particular todos los límites subsecuenciales de diferencias de semillas de dirección $c_\rho$ son diferencias de potenciales de (Intermedios). Ambos términos puros se realizan por [Busemann](../busemann.md). La clasificación de potenciales no necesita suponer que cada máximo con dos parámetros finitos se realice como límite de una sola semilla. Sí se puede realizar con dos semillas y precios, por las sucesiones que realizan las dos versiones y el anclaje.


## 4. Dos familias de geodésicas en cada salto

En toda dirección $c_\rho$ de un salto, cada geodésica que llega desde el pasado infinito está calibrada por **exactamente uno** de los dos potenciales laterales. Ambas familias llegan a todas las puntas. En cada familia dos geodésicas cualesquiera se encuentran a antigüedades arbitrariamente grandes, aunque se elijan distintos desempates. Entre distintas familias permanecen estrictamente separadas en todo el pasado suficientemente lejano.

En efecto usando orígenes en la geodésica, extraemos un potencial como en (Encaje). Por (Intermedios) se calibra por al menos uno de los términos. Para verlo tomamos una sucesión de secciones que retroceden a $-\infty$ en las que el mismo término da el máximo sobre el camino. Desde cada una de esas posiciones, la calibración por el máximo obliga a la calibración por ese término y a que éste siga dando el máximo en todo el sufijo. Basta comparar los incrementos hasta la punta y recordar que los incrementos de cada término mayoran los premios. Ambos tipos existen por la construcción recursiva de los predecesores y tienen esa dirección por [Busemann §2](../busemann.md).

En un camino de $h^+$ el valor de $D$ decrece en sentido amplio al retroceder hacia el pasado. Afirmamos que tiende a $-\infty$. De estar acotado inferiormente elegimos en una sección entera común una fila a la izquierda y otra a la derecha con $D$ estrictamente menor que la cota inferior y estrictamente mayor que el valor en el camino, respectivamente. Hacia la primera hacemos llegar un camino de $h^+$, hacia la última uno de $h^-$. En el primero $D$ sólo puede disminuir al retroceder, y en el último sólo puede aumentar. Esto daría una terna como en el §2. El mismo razonamiento da divergencia a $+\infty$ en todo camino de $h^-$. Hay separación eventual y es imposible la calibración doble incluso en una semirrecta temporal.

Si dos caminos de $h^+$ permanecieran disjuntos desde cierto corte hacia atrás, podríamos elegir en una sección entera anterior una tercera fila a la derecha con $D$ mayor que en ambos y seguir allí un camino de $h^-$. Esto da de nuevo una terna prohibida. Para $h^-$ se toma la tercera fila del otro lado. Los encuentros a tiempos arbitrariamente negativos dan también cobros comunes a antigüedades arbitrariamente grandes. En una fila compartida se retrocede hasta su última marca, que ambos deben cobrar. Con un desempate consistente fijo se tiene coalescencia por [Busemann §3](../busemann.md).

Finalmente, al tomar semillas sobre un camino de cualquiera de las dos familias, las diferencias se estabilizan en cada caja exactamente en las del potencial de esa familia. Si el camino es de $h^+$, para su punta $q$ y cualquier $y$ se tiene
$$
                  H(p;y)-H(p;q)\le h^+(y)-h^+(q)
$$
desde sus puntos anteriores $p$. Todo límite normalizado en $q$ queda entonces bajo $h^+-h^+(q)$ en toda la recta a cada tiempo. Como $D$ no está acotado por arriba, (Intermedios) fuerza la ausencia del término de $h^-$. El caso opuesto usa el otro extremo de $D$. La compacidad por estabilización local de [Busemann §2](../busemann.md) concluye para la sucesión entera.

