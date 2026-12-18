# Campo conjunto de visitas y extensión de la malla racional

**13 de diciembre de 2026.** Se identifica primero el campo numerable mediante [DZ]. Para el encierro uniforme entre los valores de una malla finita bastan concatenaciones cortas y un solo sentido de la desigualdad de composición.

## 1. Escalas y enunciado

Tomemos $\ell\to\infty$, $K\to\infty$ real con $K\le\ell^\nu$ para algún $\nu\ge1$ fijo, y
$$
     w_K=2\ell K^{2/3},\qquad s_K=\sqrt\ell\,K^{1/3},\qquad
     b_\ell\in\partial^+g(\ell),\qquad c_\ell=g(\ell)-\ell b_\ell .
$$
La función $g$ es la de [56], $b_\ell$ determinista. Usamos los relojes de todas las filas de $\mathbb Z$ en $\mathbb R$, independientes, de Poisson de tasa uno. Escribimos $K^{\rm raw}_{(i,j]}(u,v)$ para el máximo con visitas a las $d=j-i$ filas $i+1,\ldots,j$ en ese orden, con tiempos estrictamente crecientes en $[u,v]$ como en [44, §2]. Definimos, para $z=(x,s;y,t)\in U=\{s<t\}$,
$$
 \begin{split}
        i&=\lfloor Ks\rfloor,\qquad j=\lfloor Kt\rfloor,\\
        u&=i\ell+w_K x,\qquad v=j\ell+w_K y,\\
   \mathcal H_{\ell,K}(z)
         &=\frac{K^{\rm raw}_{(i,j]}(u,v)-c_\ell(j-i)-b_\ell(v-u)}{s_K}.
 \end{split}                                                     \tag{1}
$$
Se da el valor $-\infty$ en inviabilidad o si $i\ge j$ o $u>v$. Las diferencias absolutas con funciones reales se interpretan como infinitas en esos casos. En los compactos de $U$ todas las duraciones son admisibles y todos los pesos finitos simultáneamente salvo fallo de probabilidad tendiente a cero, por [44, §2]. En efecto $d\asymp K$ y $V=v-u=(1+O(K^{-1/3}))d\ell$ uniformemente. En [55]–[57] se puede aumentar el grado fijo de altura para abarcar cualquier múltiplo fijo de $K$.

**Proposición.** En cada sucesión indicada hay un acoplamiento de las realizaciones de relojes y un directed landscape $\mathcal L$ tal que para todo compacto $\mathcal C\subset U$,
$$
              \sup_{z\in\mathcal C}
                   |\mathcal H_{\ell,K}(z)-\mathcal L(z)|
                                  \xrightarrow{\mathbb P}0 .      \tag{2}
$$
El acoplamiento conserva la ley de todos los relojes en cada índice. El resultado es sobre un campo común a todos los rectángulos. Los campos crudos pueden tener discontinuidades. Se explicita la interpretación de los supremos y de las interpolaciones en §5.

Se usa [DOV] para [Dauvergne, Ortmann y Virág, *The directed landscape*](https://arxiv.org/pdf/1812.00309), y [DZ] para [Dauvergne y Zhang, *Characterization of the directed landscape from the KPZ fixed point*, Teorema 1.3](https://arxiv.org/pdf/2412.13032#page=5).
## 2. Franjas de extremos fijos en la dirección de las filas

Sea $d\to\infty$, $d\le\ell^{\nu'}$ para algún grado fijo, y usemos en las coordenadas propias de [44, (3)] el centro $c_\ell d+b_\ell V$. Para las estimaciones de momentos se toma el peso con el piso de [55], con el exponente de altura empleado para aplicar [57]. La franja normalizada así obtenida, denotada por $D_d$, satisface
$$
           \left\|\ \sup_{x,y\in I}|D_d(x,y)|\ \right\|_{L^p}
                           \le C_{p,R}
                   \qquad (p\ge1,\ |I|\le R,\ R\text{ fijo}).   \tag{3}
$$
Además en un compacto fijo las diferencias de pruebas (B) con la referencia $P_d$ de [44] tienden uniformemente a cero. La entrada y la salida en estas pruebas pueden ser perfiles de soporte finito y pueden variar con los parámetros. Por (1) de [57], cambiar desde el centro de [55] agrega sólo una función afín con norma $o(1)$ en cada ventana fija. Para $d\ge m_0$ sirven por tanto (1) y la parte 3 de [55], con [44, §4] para la referencia.

Para $d<m_0$ con $d\to\infty$ la prueba de [44, (4)–(5)] da la aproximación a la referencia en norma uniforme y con momentos sobre cada compacto fijo. Detallamos la exigencia de visitas en este uso. El intervalo físico abarcador tiene longitud $\le C\ell d$, y las duraciones son $\ge d\ell/2$. Con fallo menor que toda potencia pedida, en cada fila toda ventana de duración $L=C_A\log\ell$ contiene una marca y toda ventana de longitud $\le C dL$ contiene a lo sumo $C' dL$ marcas, por malla entera y colas de Poisson. Se toma un intervalo abarcador ampliado. En un óptimo del libre de Poisson, interpolar cada corte hacia la recta entre las puntas en proporción $2L/\ell$ hace que cada fila disponga de al menos $L$ de tiempo. Cada corte cambia a lo sumo en $C dL$ y el costo en marcas es $\le C' d^2 L$. Se obtiene una trayectoria con visitas. Dividiendo por $s_d$ este costo tiende a cero con una potencia de margen, y el error de [44, (4)] también. El piso y las cuentas dan cotas polinómicas en los fallos, como en [44, §3]. La referencia tiene (3) por [DOV, Teo. 1.3 y Prop. 10.6] para $d\to\infty$. Las cotas de (3) valen con constantes comunes para todo $d$ por encima de un umbral fijo suficiente según $R$ y $\ell$ grande. El uso de una ventana trasladada conserva la ley por invariancia de los incrementos.
## 3. Identificación en argumentos racionales

Consideremos las coordenadas de (1) en $U\cap\mathbb Q^4$, con el valor cero como sustituto en los casos no finitos para trabajar en un producto numerable de rectas. Cada conjunto finito de coordenadas es simultáneamente viable con probabilidad tendiente a uno. Para $s<t$ racionales fijos, $\tau=d/K\to t-s$ y la expresión con piso de la franja en (1) tiene ley
$$
          \tau^{1/3}D_d(\tau^{-2/3}x,\tau^{-2/3}y).               \tag{4}
$$
Las coordenadas son tensas por (3). Por tanto también las leyes del vector numerable son tensas, tomando intervalos compactos coordenada a coordenada con errores sumables. Sea $M(x,s;y,t)$ cualquier límite subsucesional.

Por §2, para todo perfil $f$ de soporte finito racional con alturas racionales finitas en el soporte, y para toda lista finita de salidas racionales $y_j$, la ley del vector
$$
                 \left(\max_x\{f(x)+M(x,s;y_j,t)\}\right)_j      \tag{5}
$$
es la correspondiente a la franja del directed landscape entre $s,t$. En efecto, en (4) la distancia de las pruebas con dos perfiles de soporte finito tiende a cero por el cambio acotado de escala. La referencia converge en compactos a la hoja de escala $(t-s)^{1/3}$ por [DOV, Teo. 1.3 y Def. 1.4]. Para cada segunda entrada con valores $-u_j$ en puntos distintos $y_j$ se deduce la igualdad en ley de los máximos escalares frente a ella, por [29, (4)] en ambos sentidos y paso a puntos de continuidad. Las versiones con piso y con sustituto cero en inviabilidad tienen los mismos límites en ley. Evaluando la distribución de esos máximos en cero con todos los $u_j$ se recuperan las distribuciones conjuntas. La igualdad de leyes escalares permite esta última evaluación sin suponer continuidad en cero.

Sobre el conjunto numerable de salidas, (5) tiene entonces la ley del perfil de salida continuo del punto fijo de KPZ según [DZ, (6)]. Así casi seguramente se extiende de manera única a una función continua, simultáneamente para los $s<t$ racionales y los $f$ indicados. La extensión es medible usando límites en compactos de interpolaciones sobre mallas racionales. Para cada entrada se tiene pertenencia a $\mathrm{UC}_0$ de [DZ, (2)], por la ley del perfil, o por la pérdida parabólica y [DOV, Prop. 10.6]. Denotemos este operador por $\mathcal K_{s,t} f$ y pongamos $\mathcal K_{s,s} f=f$. Si se agrega el perfil vacío se le da salida vacía por separado.
Comprobemos las demás condiciones de [DZ, Teo. 1.3]. Los operadores para intervalos disjuntos son independientes, pues sus vectores racionales ya lo eran antes del límite, al proceder de conjuntos disjuntos de filas. Esto incluye intervalos adyacentes si se comparten sólo tiempos terminales. La suma de una constante racional a la entrada pasa a la salida por (5). Finalmente para todos los argumentos racionales $s<r<t$, $x,u,y$ se tiene casi seguramente
$$
         M(x,s;y,t)\ge M(x,s;u,r)+M(u,r;y,t).                   \tag{6}
$$
En el modelo finito con pesos viables, se concatena a la misma altura de fila $\lfloor Kr\rfloor$ y el mismo tiempo físico $\ell\lfloor Kr\rfloor+w_Ku$. Se suma exactamente el centro de (1). Las condiciones de viabilidad se tienen con probabilidad tendiente a uno para cada terna y se pasa al límite en la desigualdad cerrada. Si $g_0\le\mathcal K_{s,r}f$ para dos entradas admitidas, basta (6) para cada punto del soporte de $g_0$ y tomar máximos para dar $\mathcal K_{r,t}g_0\le\mathcal K_{s,t}f$ en las salidas racionales, luego en toda la recta. Para $s=r$ es la monotonía directa de (5).

Por [DZ, Teo. 1.3] los operadores racionales se pueden representar simultáneamente mediante un directed landscape. Las entradas puntuales de altura cero recuperan todas las coordenadas de $M$. Esto identifica la ley conjunta del límite subsucesional y da convergencia del vector numerable entero. Se usó la caracterización de los operadores precisamente porque la comparación (B) sólo da un perfil inicial por vez.

Por representación de Skorohod en el producto numerable se obtiene un acoplamiento con convergencia casi segura en esas coordenadas. El campo límite en $U$ se recupera por la única extensión continua de su restricción racional, que tiene la ley del directed landscape. Condicionalmente a cada vector de la sucesión se recuperan los procesos de Poisson con su ley condicional original, en el espacio boreliano estándar de las configuraciones de puntos localmente finitas en cada una de las filas. Se puede realizar esto para todos los índices por desintegración. Así quedan en el acoplamiento los campos crudos de (1) y todos los relojes. En listas racionales finitas la convergencia del campo crudo se tiene en probabilidad, por viabilidad con probabilidad tendiente a uno.
## 4. Enlaces cortos

Fijemos un rectángulo de puntos $p=(x,s)$ con $|x|,|s|\le M_0$ y pongamos, para $l\ge1$,
$$
 \delta_l=8^{-l},\quad a_l=\delta_l^{2/3}=4^{-l},\quad
 x_l=a_l\lfloor x/a_l\rfloor,\quad s_l=\delta_l\lfloor s/\delta_l\rfloor,
 \quad p_l^-=(x_l,s_l-\delta_l),\quad p_l^+=(x_l,s_l+2\delta_l).
$$
Son puntos racionales de una lista finita por nivel. Para $l_0$ fijo y $K$ suficientemente grande se tiene con probabilidad $\ge1-C_{M_0}\delta_{l_0}^2-o(1)$ simultáneamente para todos los puntos del rectángulo
$$
     \mathcal H_{\ell,K}(p_{l_0}^-;p)\ge-C\delta_{l_0}^{1/4},
     \qquad
     \mathcal H_{\ell,K}(p;p_{l_0}^+)\ge-C\delta_{l_0}^{1/4}.      \tag{7}
$$
El $o(1)$ es en el límite principal con $l_0$ fijo.

Para probarlo sea $L$ el mayor entero con $\delta_L\ge K^{-1/2}$. Para $l_0\le l<L$ consideremos los enlaces
$$
                  (p_l^-;p_{l+1}^-),\qquad(p_{l+1}^+;p_l^+)
$$
y al final $(p_L^-;p),(p;p_L^+)$. En cada nivel el incremento en tiempo del paisaje está en $[3\delta_l/4,2\delta_l]$, y el desplazamiento espacial es de módulo $\le a_l$. Por tanto la altura entera $d$ del enlace está entre $K\delta_l/2$ y $3K\delta_l$ para $K$ grande. En particular $d\ge\sqrt K/2$. La ventana necesaria en las unidades del enlace tiene tamaño acotado, pues $a_l(K/d)^{2/3}\le2^{2/3}$. El horizonte físico es comparable con $\ell d$ y se tiene viabilidad simultánea por [44, §2] salvo fallo $o(1)$ en una ventana polinómica abarcadora.
Para $l<L$ hay a lo sumo $C_{M_0}\delta_l^{-4}$ enlaces diferentes, incluso contando todos los pares de las dos mallas. Para el nivel final basta la misma cota de **pruebas**. En efecto hay $\le C_{M_0}\delta_L^{-1}a_L^{-1}$ elecciones de $s_L,x_L$ y $\le C K$ posibles filas de la punta móvil. Se tiene $K<64\delta_L^{-2}$. Para cada opción, la coordenada espacial de $p$ recorre una celda que, junto con la otra punta, se cubre por un solo intervalo de tamaño fijo en las unidades respectivas, trasladando ambas coordenadas. Es importante que en (1) el tiempo físico a fila fija sólo depende de la coordenada espacial. Así sirve una sola norma en (3) por opción.

Al dividir por $s_K$ en vez de $s_d$, la norma en cada prueba tiene momento de orden $k$ elevado a $1/k$ a lo sumo $C_k \delta_l^{1/3}$ por (3). En la versión con piso, la probabilidad de que en el nivel $l$ algún valor sea inferior a $-\delta_l^{1/4}$ es a lo sumo $C_{M_0,k}\delta_l^{k/12-4}$ por Markov. Basta $k\ge72$. Se suma desde $l_0$ hasta $L$ y se retira el piso en el evento común de viabilidad. Los enlaces por cada lado se concatenan por [44, (2)], con los centros de (1) aditivos. Como $\sum_{l\ge l_0}\delta_l^{1/4}\le C\delta_{l_0}^{1/4}$, se obtiene (7). La prueba aproxima todas las puntas, sin condicionar en una elección según los relojes.
## 5. Encierro y topología

Fijemos un compacto $\mathcal C\subset U$, con las dos puntas en el rectángulo de §4. Para $l$ grande fijo y $(p;q)\in\mathcal C$, los dos pares $(p_l^+;q_l^-)$ y $(p_l^-;q_l^+)$ pertenecen a un compacto ampliado de $U$ y distan del original en $\le C a_l$. En el acoplamiento de §3 se tiene por (7) y la concatenación de pesos crudos
$$
 \mathcal H_{\ell,K}(p_l^+;q_l^-)-2C\delta_l^{1/4}
   \le \mathcal H_{\ell,K}(p;q)
   \le \mathcal H_{\ell,K}(p_l^-;q_l^+)+2C\delta_l^{1/4}           \tag{8}
$$
simultáneamente en $\mathcal C$ salvo fallo $\le C_{M_0}\delta_l^2+o(1)$. Para la cota inferior se prolonga la trayectoria del par interior y para la superior se prolonga la trayectoria de la pareja consultada. Se tiene viabilidad de los pares interiores en la lista finita con probabilidad tendiente a uno. Esto evita todo control directo de la oscilación superior a tiempos muy cortos.

Por §3 los dos campos en la lista finita de puntas racionales de (8) distan del paisaje en $o_{\mathbb P}(1)$ con $l$ fijo. El supremo en (2) queda entonces acotado, fuera del fallo, por ese error más $2C\delta_l^{1/4}$ y el módulo de continuidad de $\mathcal L$ a escala $C a_l$ en el compacto ampliado. Tomando primero el límite principal y luego $l\to\infty$ se obtiene (2).

El campo crudo es conjuntamente medible en relojes y parámetros por [44, §2] y los redondeos de (1). En un compacto fijo el supremo se puede tomar en la compleción de la ley, por proyección de conjuntos borelianos en espacios borelianos estándar. También las cotas de (8) usan sólo fallos mayores medibles. Para una versión en $C(U)$ se interpola multilinealmente en mallas deterministas de $\mathbb R^4$ de paso tendiente a cero sustituyendo los vértices no admisibles o no finitos por cero. En cada compacto todos los vértices usados quedan en un compacto ampliado de $U$ y son finitos simultáneamente con probabilidad tendiente a uno. Allí la distancia al paisaje se acota por (2) en el compacto ampliado y su módulo de continuidad a la escala de la malla. Así las interpolaciones convergen en ley en $C(U)$ para la topología uniforme sobre compactos y su diferencia con los campos crudos tiende a cero localmente en probabilidad. No se requiere una ley boreliana en norma uniforme sobre un espacio de funciones discontinuas.
