# OSBD a densidad fija · VI. Transiciones y barreras

Comparación con el punto fijo de KPZ para varias semillas, para datos generales y para la corriente de equilibrio observada en una región del espacio y el tiempo.

## Resultados del sexto tomo

Usamos las unidades $\sigma^3=\chi^2 v''/2$, $\tau=2\sigma^2/\chi$ y el núcleo de OSBD
$$
   P^T_{0,t}(x;y)=\frac{H_{0,Tt}(i,j)+r_0(j-i)-Tt v(r_0)}{\sigma T^{1/3}}
$$
con $i,j$ redondeos de $\tau T^{2/3}x$ y $cTt+\tau T^{2/3}y$, $c=v'(r_0)$. Dado un perfil determinista $f$ de crecimiento a lo sumo lineal y con un ancla de altura finita, se observa la evolución
$$
         U^T_t(y)=\sup_x\{f(x)+P^T_{0,t}(x;y)\}.
$$
Se conserva la altura de cada entrada al redondear su posición. Sea $U$ la misma evolución con el paisaje dirigido $\mathcal L(x,0;y,t)$ en lugar de $P^T$.

En un compacto de $t>0$ y $y$ las probabilidades de que $U^T$ y $U$ queden bajo una barrera cualquiera difieren a lo sumo en
$$
                             C\exp[-c_1(\log T)^{1/40}].
$$
Se pueden imponer todas las restricciones simultáneas, sin condiciones de regularidad. Si los tiempos distintos tienen separación mínima fija positiva, se obtiene el exponente $1/10$. Estas tasas se conservan para el equilibrio ordinario de OSBD comparado con la entrada browniana en el paisaje.

Para un número fijo de semillas en una ventana compacta y un solo tiempo se obtiene un error $O(T^{-\kappa})$ con $\kappa>0$ incluso si las entradas se aproximan entre sí. Las estimaciones son locales uniformes en la pendiente y los teoremas precisan la dependencia de las cotas del dato y la ventana.

## Modelo y dependencias

**Modelo.** En cada fila $i\in\mathbb Z$ suena un reloj de Poisson de tasa uno, independiente por fila. Cada vez se actualiza $h_i\gets 1+\max(h_i,h_{i-1})$. Los caminos cobran una marca quedándose en su fila o llegando desde la fila anterior. El premio de la semilla $H$ vale $-\infty$ si no hay acceso. Para momentos puntuales e interpolación, $H^+$ usa cero en ese caso. El equilibrio de pendiente $r_0$ es la ley ordinaria de los gradientes $h_{i-1}-h_i$ en la recta, de media $r_0$, con relojes futuros independientes.

**Hipótesis.** Se usa (CU) en un intervalo abierto o la verificación para todas las direcciones interiores del [tomo III](manuscrito_forma.md#capitulo-103). La velocidad temporal es $v(r_0)$ y la forma de la semilla en la dirección $c$ es $g(c)=v(r_0)-cr_0$. El coeficiente de la varianza espacial $\chi(r_0)$ y el coeficiente cúbico de la presión $\sigma^3/12$ se identifican en el [tomo I](manuscrito_equilibrio.md#capitulo-23).

**Insumos.** La comparación se apoya en el paisaje dirigido como límite cualitativo del [tomo II](manuscrito_paisaje.md#capitulo-31), la tasa para el perfil de entrada del [tomo IV](manuscrito_tasas.md#capitulo-107) y las pruebas brownianas de dos barreras del [tomo V](manuscrito_aire.md#capitulo-117). La ley de una evolución desde un dato fija las probabilidades de barreras para los pares de posiciones con umbrales de la forma $g(y)-f(x)$. La ley conjunta de todas las evoluciones con los mismos relojes requiere un argumento adicional.

**Consulta.** Los capítulos continúan la numeración del tomo V. Los superíndices remiten a otro tomo y capítulo. El [mapa](../../MAPA.md) identifica las referencias A a I. En las [revisiones](transiciones/revision.md) se reúnen los controles de este tomo. Los [ensayos de empalme](transiciones/varias.md) describen por qué una continuación browniana libre en los exteriores resultó insuficiente. La versión en Markdown conserva los enlaces a las notas originales.

## Ruta de la prueba

**1. Prescribir un perfil.** Los capítulos 129–130 obtienen estimaciones sobre secciones alejadas y sobre las densidades de puentes. Para retirar las restricciones auxiliares, el capítulo 131 introduce una inversión por diferencias finitas con un presupuesto por hueco. El 132 controla las oscilaciones de los precios al variar la entrada.

**2. Varias semillas.** Los capítulos 133–135 introducen nodos a distancias diádicas de las semillas y los retiran con las diferencias finitas. El costo de prescribir un perfil se calcula usando la energía de las alturas en los nodos. El capítulo 136 obtiene una tasa de potencia para un número fijo de entradas y una estimación explícita cuando ese número crece.

**3. Cuántas posiciones consultar.** Los capítulos 137–138 adaptan al paisaje el corte en las primeras líneas de Dyson de la investigación cerca del eje. En la imagen de las traslaciones se puede recuperar qué ventanas se movieron y en cuánto. La escasez resultante de intervalos cerca del máximo controla el tamaño del árbol de decisiones del capítulo 139, que permite comparar las probabilidades para datos arbitrarios.

**4. Ventanas largas.** En los capítulos 140–141 se agrupan las posiciones de salida en bloques y se suman las rachas de incumplimientos. Así se tratan las ventanas de gran tamaño que aparecen en las unidades de una franja corta. Los capítulos 142–143 sustituyen una franja a la vez entre un pasado de OSBD y un futuro del paisaje.

**5. Barreras en espacio y tiempo.** En los capítulos 144–145 se retira la malla temporal por un módulo de continuidad y un corte anterior a todas las pruebas. El 146 usa la tasa del límite browniano de la entrada para tratar la corriente desde el equilibrio ordinario.

## Índice de la demostración

### I. Puentes y diferencias finitas

- [129 · Independencia aproximada de secciones separadas](#capitulo-129)
- [130 · Ley de varias secciones de Airy unidas por puentes](#capitulo-130)
- [131 · Una suma finita para eliminar las restricciones intermedias](#capitulo-131)
- [132 · Control de incrementos en la primera coordenada de la hoja](#capitulo-132)

### II. Supresión de los puntos auxiliares

- [133 · Una entrada con alturas prescritas y descensos locales](#capitulo-133)
- [134 · Retirar las restricciones de una entrada auxiliar](#capitulo-134)
- [135 · Costo de la prescripción de las alturas](#capitulo-135)
- [136 · Tasa para la acción del núcleo sobre datos de soporte finito](#capitulo-136)

### III. Selección de los puntos iniciales

- [137 · Traslaciones localizadas de la hoja de Airy](#capitulo-137)
- [138 · Celdas próximas al máximo en una hoja](#capitulo-138)
- [139 · Selección de los puntos iniciales](#capitulo-139)

### IV. Ventanas y cortes temporales

- [140 · Probabilidad de no observar fallos en una sucesión corta de dependencias](#capitulo-140)
- [141 · Transiciones a través de ventanas largas](#capitulo-141)
- [142 · Precios y localización al cambiar de franja](#capitulo-142)
- [143 · Barreras en una lista de tiempos](#capitulo-143)

### V. Evolución de un perfil

- [144 · Módulo temporal lejos del dato inicial](#capitulo-144)
- [145 · Una barrera en espacio y tiempo para la evolución de un perfil](#capitulo-145)
- [146 · Barreras de la corriente en equilibrio](#capitulo-146)

---

<a id="capitulo-129"></a>

## 129 · Independencia aproximada de secciones separadas

[Nota original](transiciones/tubos.md) · [Índice](#índice-de-la-demostración)

### 1. Convenciones

Se trabaja a pendiente $r_0$ en un compacto interior, $c=v'(r_0)$ y $\sigma,\tau$ como en [entrada](manuscrito_aire.md#capitulo-114). Usamos (CU) o su demostración del tomo III. Para $s$ grande ponemos $\Delta_s=1/(\tau s^{2/3})$, y $P=D_s$ el núcleo de OSBD centrado a tiempo físico $s$, con desplazamiento central entero $m=cs+O(1)$ como en esa nota, o bien $P=R_1$ el del paisaje dirigido a tiempo uno. Cuando $P=D_s$, la variable espacial vive en $\Delta_s\mathbb Z$ y los precios sin acceso valen $-\infty$. En la referencia se usa toda la recta. Las traslaciones en cada enunciado que concierne al modelo discreto se toman en la red correspondiente. Se admite $1\le D\le d_0 s^{1/3}$ con $d_0>0$ suficientemente pequeño para el modelo discreto, y cualquier $D\ge1$ para la referencia.

### 2. Ventanas de radio proporcional a $D$

Para $J\ge1$ fijo y centros $b_1<\cdots<b_l$ a distancias mutuas $\ge N_J D$ con $N_J$ suficientemente grande, tomando $d_0=d_0(J)$ suficientemente pequeño como en (PisoCaja), definimos las secciones
$$
         U_i(x)=P(b_i;b_i+x),\qquad |x|\le JD .
$$
La ley conjunta de estas secciones y el producto de sus marginales distan en variación total
$$
                             \le C_J l e^{-d_J D^3} .
 \tag{SepararSecciones}
$$
En el continuo la afirmación es para las curvas enteras sobre el intervalo indicado. Para OSBD se entiende como control de todos los valores en los nodos.

**Prueba en OSBD.** Aplicando (PisoCaja) de [techos](manuscrito_aire.md#capitulo-118) en la ventana de cada centro, todos los precios de su sección son al menos $-C_J D^2$ con el costo enunciado. Además para cada centro, salvo costo $Ce^{-dD^3}$, en todos los caminos desde esa fila inicial el precio normalizado más $kD$ veces la oscilación de la fila menos el desplazamiento característico, en unidades $\tau s^{2/3}$, es a lo sumo $C D^2$. Es el argumento de (TechoRecta) de la misma nota con una sola celda inicial, reteniendo la oscilación completa de (Multiescala). Por tanto todos los óptimos de la sección se mantienen en el tubo de radio $C'_J D$ en esas unidades alrededor de la característica del centro. Se elige $N_J>2 C'_J+4$. Los tubos tienen conjuntos disjuntos de marcas de relojes, incluidos los cobros en el borde y los saltos de una fila. Los supremos de los caminos restringidos a cada tubo dan así secciones independientes y coinciden con las originales excepto por el fallo descrito. Su ley producto también está a distancia $\le C_J l e^{-d_JD^3}$ del producto de las marginales originales, ya sea por suma de las distancias individuales o tomando ambientes independientes. La desigualdad triangular da (SepararSecciones).

**Paso al paisaje.** Fijamos $D,J,l$ y los centros reales, con un margen de una unidad en $N_J$ respecto del requerido en la prueba discreta. Redondeamos y usamos duraciones físicas tendiendo a infinito en una sola dirección interior. Por (Paisaje) de [OSBD](manuscrito_paisaje.md#capitulo-31) las secciones en cualquier lista finita de posiciones redondeadas hacia el interior convergen conjuntamente en ley, y también los productos independientes. Se puede usar $H^+$ en la comparación en variación total por aplicación de una función determinista de los precios en la red (se conoce en qué nodo ocurre cada valor ausente). Para las leyes de los vectores reales de observaciones, la distancia en variación total se acota en el límite por el límite inferior de las distancias, tomando el supremo sobre tests continuos acotados entre cero y uno por regularidad. Así la cota vale para todas las listas. Se agota una lista densa numerable del intervalo. Sus restricciones finitas generan los borelianos de las curvas continuas, y todo evento se aproxima en la suma de las dos medidas por eventos del álgebra de restricciones finitas. Esto da la cota para las secciones completas sin exigir independencia exacta de secciones del paisaje.

### 3. Variaciones del precio de una continuación larga

Sea $t\ge s$ y $B=t/s\ge1$. Medimos las posiciones y precios en unidades de $s$ y ponemos
$$
       Q(x;y)= B^{1/3} P_t(B^{-2/3}x;B^{-2/3}y),\qquad
       P_t=D_t\quad\text{o}\quad R_1 .
$$
La red de $Q$ en OSBD es $\Delta_s\mathbb Z$. Fijemos un centro $b$ y los destinos $|y-b|\le A B^{2/3}$ con $A\ge1$ fijo. Dado $\epsilon>0$, para $D$ suficientemente grande según $A,\epsilon$ y reduciendo $d_0$ según $\epsilon$, se tiene con excepción de probabilidad $\le C_\epsilon e^{-d_\epsilon D^3}$
$$
           Q(b;y)>-\infty,\qquad
           Q(x;y)-Q(b;y)\le D^2+\epsilon D|x-b|
                                 \quad\text{para todo }x,y
 \tag{Continuacion}
$$
en el rango de destinos. Para OSBD es (Futuro) de [futuro](manuscrito_aire.md#capitulo-120) tras trasladar al centro, convirtiendo $A$ por un factor $\tau$ y permitiendo el error acotado de redondeo. Para la referencia se puede tomar cualquier $B\ge1$ fijo y pasar al límite en la desigualdad en listas finitas como en §2, con acceso en esas listas de probabilidad tendiente a uno por las velocidades interiores. Se amplía $A$ una unidad ante redondeos, se pasa al cerrado de la desigualdad y se agota por continuidad. Las constantes son uniformes en $B$, pues las originales lo son y se tomó el límite a $B$ arbitrario.

<a id="capitulo-130"></a>

## 130 · Ley de varias secciones de Airy unidas por puentes

[Nota original](transiciones/conexion.md) · [Índice](#índice-de-la-demostración)

### 1. La entrada unida

Con las convenciones de [tubos](#capitulo-129), sea $t\ge s$, $B=t/s$, $1\le D\le(\log t)^{1/3}$ y $W=JD$ para $J\ge1$ fijo. Sean $l$ centros ordenados $b_1<\cdots<b_l$, en la red de $s$, y alturas $a_i$ con
$$
   |b_i|\le C_0 B^{2/3},\qquad |a_i|\le C_0 D^2,\qquad
      d_1D\le b_{i+1}-b_i-2W\le d_2D
 \tag{HuecosFijos}
$$
con $0<d_1\le d_2$ constantes. En el intervalo $I_i=[b_i-W,b_i+W]$ ponemos
$$
                   F(b_i+x)=a_i+U_i(x),\quad |x|\le W ,
$$
con $U_i$ copias independientes de la primera línea parabólica. Se completa un perfil continuo en los huecos por puentes brownianos de varianza dos entre los extremos observados y en las dos semirrectas exteriores por incrementos brownianos libres de la misma varianza, con todas esas fuentes independientes entre sí y de las líneas. Se usa todo el continuo para generar el perfil, también cuando después lo leemos en la red.

Para $Q_A,Q_R$ de [tubos §3](#capitulo-129), con núcleos $D_t,R_1$ independientes de $F$, y una barrera superior $g$ activa sólo en $|y|\le C_0 B^{2/3}$ sobre la red $\Delta_s\mathbb Z$, con $|g(y)|\le B^{1/3}(\log t)^2$ en los puntos activos, vale
$$
 \begin{split}
  &\big|\mathbb P\{Q_A F\le g\}-\mathbb P\{Q_R F\le g\}\big|\\
  &\hspace{15mm}\le C l e^{-dD^3}+C B^{1/3} e^{C l D^3} t^{-\kappa}.
 \end{split}
 \tag{UnionAiry}
$$
Las constantes pueden depender de las de (HuecosFijos) y de $J$, además del compacto y redondeos comunes. Se escriben los factores en $l$ para que la prueba sirva también si $l$ crece conservando las cotas de (HuecosFijos). La maximización en $Q_R F$ usa todo el continuo.

### 2. Densidad y conexiones

Liberamos cada línea en su propia ventana ampliada de radio $2W$ como en [aire §§2–3](manuscrito_aire.md#capitulo-119), con $p_u(v)=(4\pi u)^{-1/2}\exp(-v^2/(4u))$. Son leyes independientes incluso si las ventanas ampliadas se solapan. El costo de las aceptaciones es a lo sumo $e^{C l D^3}$. En las leyes aceptadas se truncan las alturas en los cuatro extremos de cada línea y el máximo de su segunda curva sobre $I_i$ por arriba como en aquella prueba, ahora después de las traslaciones verticales $a_i$. Se usa un mismo umbral $M=C' D^2$ en valor absoluto para las alturas de la primera línea, y como cota superior para las de la segunda. (CajaAiry) y el orden dan un costo total de truncación $\le C l e^{-dD^3}$.

Condicionalmente a los datos exteriores de todas las leyes liberadas, cada uno de los factores de (PuenteLibre) tiene denominador $p_{4W}(r_i-l_i)$ con $l_i,r_i$ los extremos exteriores ya trasladados. Quedan los dos factores laterales $b_{i,-}(v_i)$ y $b_{i,+}(w_i)$ del intervalo $I_i$, donde $v_i,w_i$ son las alturas en sus dos extremos interiores. Están soportados en $[-M,M]$, con variación total y norma uniforme $\le C W^{-1/2}$. Queda asimismo la condición de superar en $I_i$ la segunda curva trasladada.

Al escribir la ley conjunta en términos de una única medida $\mu$ de browniano bilateral más Lebesgue vertical en las coordenadas de $s$, aparece además el factor
$$
              \prod_{i=1}^{l-1}
                 \frac{1}{p_{\delta_i}(v_{i+1}-w_i)},\qquad
              \delta_i=b_{i+1}-b_i-2W .
 \tag{DividirPuentes}
$$
En efecto en la descripción previa se comienza cada intervalo con medida de Lebesgue y se usan los incrementos brownianos libres en él, además de las restricciones y factores indicados. En los huecos se insertan puentes condicionales a las dos alturas. En la ley $\mu$ sólo se dispone de una medida de Lebesgue inicial y cada conexión tiene la densidad gaussiana de su incremento y la misma ley de puente condicional. Se debe, pues, dividir por las densidades de las conexiones. Las dos prolongaciones exteriores ya tienen la ley de $\mu$ condicionada en el resto.


### 3. Representación por umbrales inferiores

Para un hueco de longitud $\delta_i$ usamos una función suave de corte $\theta$ igual a uno en $[-M,M]$, cero fuera de $[-M-1,M+1]$ y con derivada uniformemente acotada. El factor
$$
                L_i(w,v)=\frac{\theta(w)\theta(v)}{p_{\delta_i}(v-w)}
$$
tiene derivada mixta de primera en cada variable con norma integral $\le e^{C D^3}$. En efecto en el soporte el exponente en la inversa de la densidad es $O(D^4/D)$ y tanto las derivadas como el área aportan a lo sumo un factor polinómico en $D$. Por dos integraciones,
$$
      L_i(w,v)=\int \mathbf1_{\{w\ge u,\ v\ge z\}}
                        (\partial_1\partial_2 L_i)(u,z)\,du\,dz .
$$
Las funciones $b_{i,\pm}$ son también integrales de umbrales inferiores contra sus medidas de Stieltjes con signo, después de elegir versiones continuas por la derecha. Este cambio es inocuo por las marginales Lebesgue de $\mu$. Los productos de umbrales sobre un mismo extremo se reducen a un único umbral máximo. Se pueden cambiar todas las comparaciones estrictas con la segunda curva por débiles por integración en la traslación vertical.

La ley restringida aplicada a la prueba de salida se expresa por lo tanto mediante integrales
$$
          \int\mathbf1_{\{h\ge f\}}\mathbb P(Q h\le g)\,\mu(dh)
$$
donde $f$ es la segunda curva trasladada en cada $I_i$ levantada en los extremos por los umbrales y vale $-\infty$ fuera de la unión. Es semicontinua superior y satisface $f\le M+1$ y $f\ge-M$ al menos en los extremos. El costo en variación total de la mezcla condicional, incluyendo los inversos de los denominadores $p_{4W}(r_i-l_i)$, se acota por $e^{C l D^3}$. Se ha usado que $|r_i|,|l_i|\le M$ en la restricción exterior. Las integrales son absolutamente integrables contra esas medidas finitas, para $t,l$ fijos, por un punto de prueba superior activo y un extremo de un intervalo, como en [aire §3](manuscrito_aire.md#capitulo-119). La barrera vacía se compara directamente.

Aplicamos el cambio de escala $x=B^{2/3}x'$, $h(x)=B^{1/3}h'(x')$. Conserva la ley de los incrementos en las nuevas coordenadas y la medida vertical aporta $B^{1/3}$. La red pasa a ser $\Delta_t\mathbb Z$. Las barreras transformadas cumplen las condiciones de (PruebasPotencia) de [transición](manuscrito_aire.md#capitulo-117) a duración $t$ con cota $(\log t)^3$ para las posiciones y alturas requeridas, pues $D\le(\log t)^{1/3}$ y $B\ge1$. Por ello la diferencia de cada integral para las dos elecciones de $Q$ es a lo sumo $C B^{1/3}t^{-\kappa}$. Esta es una aplicación a barreras deterministas una vez fijados todos los datos de la mezcla, independientes de la transición. El costo de la mezcla, los factores de aceptación y el costo inicial de truncar las leyes aceptadas prueban (UnionAiry).


### 4. Alturas con incrementos acotados

En (HuecosFijos) se puede reemplazar la condición sobre las alturas por
$$
            |a_i|\le(\log t)^2,\qquad
                   |a_{i+1}-a_i|\le C_0 D^2 .
 \tag{AlturasVecinas}
$$
En efecto se truncan los cuatro extremos de la línea $i$ en $[a_i-M,a_i+M]$ y su segunda curva a nivel superior $a_i+M$, con el mismo costo bajo la ley aceptada. El denominador del puente libre sólo usa la diferencia de los extremos de la misma línea. En cada conexión del §3 usamos cortes separados alrededor de $a_i$ y $a_{i+1}$. En su soporte $|v-w|\le2M+2+C_0D^2$ así que la misma norma integral de la derivada mixta es válida. Las cotas superior y de punto testigo para la barrera en las coordenadas largas quedan dentro de $(\log t)^3$ para $t$ suficientemente grande. Todos los costos conservan la forma de (UnionAiry).

<a id="capitulo-131"></a>

## 131 · Una suma finita para eliminar las restricciones intermedias

[Nota original](transiciones/diferencias.md) · [Índice](#índice-de-la-demostración)

### 1. Inversión en una familia de enteros

Para $n\ge1$ usamos el conjunto parcialmente ordenado por coordenadas
$$
       \mathcal P_n=\{k\in\mathbb N^n:\ k_i\ge1,\
                        k_i\le2k_j\text{ si }|i-j|=1\}.
$$
La condición se toma en ambos sentidos. Denotemos por $E(k)$ el conjunto de índices $i$ para los cuales $k-e_i\in\mathcal P_n$, siendo $e_i$ el vector coordenado. La familia es cerrada por mínimos coordenada a coordenada. Por tanto $k-\mathbf1_J$ pertenece a ella para todo $J\subset E(k)$. Para cualquier función $F$ sobre esta familia ponemos
$$
         c_F(k)=\sum_{J\subset E(k)}(-1)^{|J|}
                                      F(k-\mathbf1_J).
$$
Para cada $b\in\mathcal P_n$ vale
$$
                           F(b)=\sum_{k\le b} c_F(k).
 \tag{InvertirEnteros}
$$
En efecto si $k\in\mathcal P_n$ y $u<k$ en el orden parcial, tomamos entre los índices con $u_i<k_i$ uno de mayor $k_i$. Entonces $k_i\ge2$. Si no fuera posible bajarlo en uno, algún vecino $j$ tendría $k_j>2(k_i-1)\ge k_i$ y por la restricción $u_j\le2u_i\le2(k_i-1)<k_j$, contradicción. Así $\{u:u<k\}$ es la unión de los ideales inferiores de $k-e_i$ para $i\in E(k)$. Todas las intersecciones de esos ideales son los ideales de $k-\mathbf1_J$. Al definir por recurrencia los coeficientes que dan la suma (InvertirEnteros), se obtiene la fórmula indicada por inclusión y exclusión. Cada ideal es finito.

Además
$$
                     \sum_i k_i\le n+3\sum_{i\in E(k)} (k_i-1) .
 \tag{Carga}
$$
Si $k_i\ge2$ y $i\notin E(k)$ hay un vecino $j$ con $k_j-1\ge2(k_i-1)$. Se repite hasta alcanzar un índice de $E(k)$ y la cadena se mueve en un solo sentido por aumento estricto. A distancia $a$ de ese índice se cobra a lo sumo $2^{-a}$ veces su exceso sobre uno. La suma de los pesos de los dos lados incluyendo el índice es tres.

### 2. El test local

Sea $F(k)$ el indicador de que se cumplen todas las restricciones sobre un intervalo partido por $n$ nodos variables y dos extremos fijos. En cada tramo la restricción sólo depende de los parámetros en sus extremos y de datos auxiliares ya fijados, que serán comunes a toda la familia de $k$. Para cada tramo $e$ supongamos dado un número $L_e\ge1$ tal que la restricción se cumple en cuanto **todos** los parámetros de sus extremos variables son $\ge L_e$. Esto incluye los tramos con un único extremo variable. Se infiere
$$
     c_F(k)\ne0\quad\Longrightarrow\quad
                \sum_i k_i\le 4n+12\sum_e L_e .
 \tag{Soporte}
$$
En efecto si $i\in E(k)$ y $k_i\ge2(1+\max_{e\ni i} L_e)$, en cualquiera de las evaluaciones de la diferencia todos los extremos variables de sus dos tramos tienen parámetros $\ge k_i/2-1$. Las dos restricciones se cumplen y agrupar por presencia o ausencia de $i$ en $J$ da cero. Como los $L_e$ son al menos uno, para una diferencia no nula cada uno de esos $k_i$ es a lo sumo $2+2\max_{e\ni i} L_e$. Por (Carga) y el hecho de que cada tramo incide a lo sumo en dos índices, esto prueba (Soporte).

Si $F$ vale uno cuando todos los parámetros son suficientemente grandes, por (InvertirEnteros) con $b$ constante grande,
$$
                  \sum_{k:\,\sum k_i\le M} c_F(k)=1
                 \qquad (M\ge4n+12\sum_e L_e).
 \tag{Eliminar}
$$
Sin ninguna condición local, con sólo $|F|\le1$, el miembro izquierdo en módulo es $\le4^M$ para $M$ entero positivo. En efecto si $n>M$ es cero y si $n\le M$ hay $\binom{M}{n}\le2^M$ listas de enteros positivos con suma a lo sumo $M$ antes de imponer la restricción entre vecinos. Cada coeficiente usa a lo sumo $2^n$ evaluaciones. La misma cota sirve para la suma de los módulos de los coeficientes numéricos que multiplican a las evaluaciones de $F$.

### 3. Varios intervalos

Sobre $p$ intervalos con listas propias, si el evento global tiene indicador $F_0\prod_{j=1}^p F_j(k^j)$ con $F_0$ independiente del valor de los índices en sentido funcional, usamos
$$
             \mathcal S=F_0 \prod_{j=1}^p
                       \sum_{k^j:\,\sum k^j_i\le M} c_{F_j}(k^j).
 \tag{Producto}
$$
Es una combinación lineal de indicadores globales, de suma de módulos de los pesos $\le4^{pM}$. Los parámetros de los indicadores evaluados siguen teniendo suma a lo sumo $M$ **por intervalo**. Si $F_0=1$ y sólo en $b$ de los intervalos no se ha verificado (Eliminar), entonces $|\mathcal S|\le4^{bM}$ y se tiene $\mathcal S=1$ si $b=0$. Si $F_0=0$ la suma es cero. No hace falta independencia probabilística entre los datos de las funciones a las que se aplica esta regla. La dependencia se tratará al estimar los fallos simultáneos.

<a id="capitulo-132"></a>

## 132 · Control de incrementos en la primera coordenada de la hoja

[Nota original](transiciones/dominio.md) · [Índice](#índice-de-la-demostración)

### 1. Parámetros y comparación

Sea $T$ grande, con las convenciones de [tubos](#capitulo-129) y $P=D_T$ o $P=R_1$. La variable $x$ corre por los nodos en OSBD y por toda la recta en la referencia. Aquí $y$ puede tomarse en el continuo para la referencia. Fijamos $A_0\ge1$ constante, y para enteros $p,H$ con $p\ge1$, $H$ grande y $pH\le\log T$ ponemos
$$
           L=A_0(pH)^{1/3},\qquad \rho=e^{-H}.
$$
Se usará una constante $\epsilon_0>0$ suficientemente pequeña y la condición reforzada $pH\le\epsilon_0\log T$. Usamos la letra $\rho$ sólo en esta parte como distancia de resolución, manteniendo $r_0$ para la pendiente.

Para cada $K>0$ fijo, escogiendo $\epsilon_0$ suficientemente pequeña hay una realización de $P$ junto con cuatro movimientos brownianos bilaterales estándar $\mathcal B_j$, de los que no se exige independencia mutua, tal que con probabilidad de fallo $\le C_K e^{-KpH}$ todos los precios son finitos en la caja $|x|,|y|\le L$ y
$$
 \begin{split}
  |P(x;y)-P(x';y)|
       &\le C_K L |x-x'|+
             C_* \sum_{j=1}^4|\mathcal B_j(x)-\mathcal B_j(x')|+\rho^2
 \end{split}
 \tag{ControlHoja}
$$
simultáneamente allí. Se puede tomar $C_*$ independiente de $K$. Para la referencia se puede omitir $\rho^2$.

**Prueba.** Usamos la inversión de listas y los dos comparadores de [módulo §1](manuscrito_aire.md#capitulo-122). Tomamos en los relojes reflejados perfiles ordinarios de pendientes $r_\pm=r_0\pm M L T^{-1/3}$ para $M$ fijo suficientemente grande según $K,A_0$. Como en (ModuloCaja), el control de los orígenes para los dos destinos extremos y el acceso simultáneo dan, salvo costo $Ce^{-d M^3 L^3}+Ce^{-dT}$, la comparación de **todos** los incrementos de cada una de las dos listas invertidas mediante los dos perfiles estacionarios de salida. Aquí el ajuste de las ventanas por una fila se absorbe en el margen de $M$. En efecto (TuboLosa) en cada pendiente se usa a nivel $c_0 M^2 L^2$ con $c_0$ fijo pequeño por (CU). Las correcciones de centrado por pendiente son a lo sumo $C M L |x-x'|$ en las unidades de la fórmula. Tomar el máximo de las dos listas requiere sólo el mayor módulo de los incrementos. La comparación no usa unión sobre la caja en el primer término de probabilidad.

Se obtienen a lo sumo cuatro perfiles en la variable $x$ por los signos y los dos anclajes, con orientación de las filas invertida. En cada caso el perfil centrado por la pendiente propia y anclado en $x=0$ es el de equilibrio ordinario a $r_\pm$ a tiempo fijo, medido en las unidades originales de $r_0$. Por (PerfilPotencia) de [perfil](manuscrito_tasas.md#capitulo-107) y el argumento de acoplamiento de [entrada §2](manuscrito_aire.md#capitulo-114), se puede acoplar a
$$
                      \frac{\sqrt{\chi(r_\pm)\tau}}{\sigma}\,
                                  \mathcal B_j(x)
$$
con distancia uniforme truncada en uno de media $\le C T^{-a}$ en $[-L,L]$ para algún $a>0$ independiente de $M$ a $T$ suficientemente grande. Se puede usar la dualidad en los $2n+1$ sitios, $n=\lceil \tau L T^{2/3}\rceil$, pagando $C\sqrt L$ al volver a las unidades de la fórmula. La inversión de las posiciones y un cambio de signo preservan la ley browniana. Se conservan las dependencias entre perfiles y los relojes por desintegración. Los coeficientes están acotados por una constante en el compacto ampliado. Fijado $M$, se elige $\epsilon_0$ con $(K+2)\epsilon_0<a$. Por Markov el costo de un error mayor que $\rho^2/2$ en alguno de los perfiles es entonces $\le C e^{-KpH}$. Se obtiene (ControlHoja).

Para la referencia se fijan $p,H$ y se pasa al límite $T'\to\infty$ en la prueba discreta en una dirección interior fija. Se extrae una ley conjunta de la hoja, por (Paisaje), y los cuatro brownianos, por ajuste marginal. El error de acoplamiento de perfiles puede hacerse tender a cero a $p,H$ fijos, y el fallo de los cruces tiene la cota uniforme anterior. Las desigualdades cerradas para listas finitas se pasan con redondeos hacia el interior y con acceso de probabilidad tendiente a uno como en [tubos](#capitulo-129). Por agotamiento y continuidad se obtiene el enunciado para todo el compacto.


### 2. Anticoncentración con una caja creciente

Para listas finitas deterministas de parejas $(x_i,y_i)$ de nodos en $[-L,L]^2$ y bonos reales $a_i$ deterministas arbitrarios, bajo las mismas restricciones,
$$
 \sup_z\mathbb P\{\max_i(P(x_i;y_i)+a_i)\in[z,z+h]\}
     \le C(1+L)^2 (h+T^{-1/3})^{1/2},\qquad h\ge0 .
 \tag{IntervaloGrande}
$$
En la referencia se quita el término $T^{-1/3}$ y se admiten posiciones reales en cualquier radio finito $B\ge1$ con factor $C(1+B)^2$ y $C$ independiente de $B$. La misma cota con factor $C(1+B)^2$ vale si las puntas están en $[-B,B]$ con $1\le B\le L$.

En OSBD partimos cada eje en intervalos de lado uno. Para cada par de intervalos no vacío de la lista usamos (Intervalo) de [anticoncentración §§1 y 8](manuscrito_equilibrio.md#capitulo-6). Primero trasladamos al origen la fila de referencia de la celda inicial, y para la dirección usamos el desplazamiento entre los centros de las celdas, ya en filas físicas y sumando el avance central de la losa, dividido por $T$. Se ha cambiado la velocidad en $O((1+L)T^{-1/3})$, admisible en la ampliación compacta, con pendiente dada por la inversa de $v'$. En las unidades del nuevo par de centros las dos celdas tienen radios acotados. Las diferencias de centrado se incorporan en los bonos deterministas y la longitud del intervalo en unidades originales es $\sigma T^{1/3}h$. Basta la unión sobre las parejas de celdas, pues alguna da el máximo si éste es finito. En la referencia se pasa por (Paisaje) para cada lista fija redondeada sobre una sucesión de redes más finas con sus bonos, con acceso de probabilidad tendiente a uno. Se usa un intervalo abierto ampliado en ambos extremos y se hace decrecer la ampliación a cero. Esto no requiere que la lista tenga tamaño uniformemente acotado en las aplicaciones.

### 3. Oscilaciones en cada pieza de una partición

En una partición finita en intervalos $e$ de $[-L,L]$ fijada de antemano, escribimos $d_e$ para la longitud de un tramo y
$$
          W_e=1+\sum_{j=1}^4\frac{\operatorname{osc}_e\mathcal B_j}
                                            {\sqrt{d_e}}+
                               \frac{\operatorname{osc}_e B_e^0}{\sqrt{d_e}},
$$
con $B_e^0$ puentes brownianos de varianza dos de cero a cero en los tramos, independientes entre sí y de todo el acoplamiento anterior. Para alguna $\lambda>0$ y $C<\infty$, para cualquier sublista determinista $\mathcal E$,
$$
         \mathbb E\exp\left(\lambda\sum_{e\in\mathcal E} W_e^2\right)
                                      \le C^{|\mathcal E|}.
 \tag{Oscilaciones}
$$
Para cada movimiento por separado las oscilaciones normalizadas en intervalos disjuntos de interiores son independientes y tienen la ley de la oscilación browniana en un intervalo unitario. Esto incluye las dos ramas del browniano bilateral por la independencia de los incrementos orientados. Las oscilaciones de los puentes tienen también colas gaussianas uniformes por la representación mediante la resta de la cuerda. Se usa el cuadrado de una suma acotado por el número de términos por la suma de cuadrados y Hölder entre las familias. No se ha condicionado la ley en el éxito de (ControlHoja).

<a id="capitulo-133"></a>

## 133 · Una entrada con alturas prescritas y descensos locales

[Nota original](transiciones/malla.md) · [Índice](#índice-de-la-demostración)

### 1. Nodos, tramos y escalas

Los centros, las alturas, los destinos y los umbrales son deterministas, y $m$ cuenta los centros.

Sean $H\ge H_0$ y $p=m+1$ enteros, con $m\ge1$, $H\ge\log p$, $pH\le\epsilon_0\log T$, y
$$
                L=A_0(pH)^{1/3},\qquad \rho=e^{-H}
$$
como en [dominio](#capitulo-132). Tomemos $m$ centros $u_i$ de la red $\Delta_T\mathbb Z$ ordenados, a distancias mutuas $\ge 8\rho$, en $[-L/2,L/2]$. Sean $f_i$ alturas reales de máximo cero. Los $p$ huecos serán los $m-1$ intervalos entre centros consecutivos y los dos intervalos entre el primer o último centro y el correspondiente extremo de $[-L,L]$.

Partimos cada hueco interior de longitud $d$ en dos mitades de radio $r=d/2$ medido desde cada centro vecino hacia el punto medio. Cada hueco exterior es una sola parte de radio $r=d$ medido desde su centro. En cada parte ponemos los nodos, en distancias crecientes desde el centro,
$$
          0,\quad l_0=r2^{-n},\quad l_1=2l_0,\ \ldots,\ l_n=r,
      \qquad n=\lfloor\log_2(r/\rho)\rfloor .
$$
De ese modo $\rho\le l_0<2\rho$, $n\ge2$ y cada punto medio común es un único nodo. Denotamos por $e$ los tramos entre nodos consecutivos, por $d_e$ sus longitudes, y por $d(q)$ la distancia de un nodo $q$ al centro más próximo en ese hueco, usando $d(q)=\rho$ en los centros mismos. Las longitudes son $\ge\rho$ y para cada extremo $q$ del tramo $e$,
$$
                    d_e/2\le d(q)\le 2d_e .
$$
El número de tramos en cada hueco está acotado por $C_* H$ con $C_*$ fijo, pues $\log(2L)=O(H)$ cuando $\log p\le H$. Los nodos auxiliares no tienen por qué estar en la red de OSBD.

En un hueco se llaman bordes fijos los primeros nodos a distancia $l_0$ de los centros y, si el hueco es exterior, también el extremo de $[-L,L]$. Los tramos desde un centro a su primer nodo se llaman tramos iniciales. Los nodos estrictamente entre los dos bordes fijos de cada hueco son sus nodos variables, al menos uno. En ellos se toma una lista $k$ como en [diferencias](#capitulo-131), con el orden espacial, independiente en sentido funcional de las listas en los otros huecos. En los bordes fijos se pone $k_q=H$. No se imponen restricciones de razón con esos bordes. Los centros no llevan índice $k_q$.

### 2. Perfil aleatorio para cada elección de las listas

Definimos $l(x)$ por interpolación lineal de $f_i$ entre centros y extensión constante en los huecos exteriores. Sea $d_*(x)$ la distancia al centro más próximo. Es lineal en cada tramo. Tomamos constantes $B,\Lambda\ge1$ que elegiremos después. El valor nodal del perfil $h_k$ es
$$
  h_k(q)= l(q)-B L d_*(q)-
                \Lambda\sqrt{d(q) k_q}\,\mathbf1_{\{q\text{ no es centro}\}}
                  +\sqrt{d(q)}\,V_q ,
 \tag{DatoNodal}
$$
donde el término con $k_q$ se omite en los centros y los $V_q$ son uniformes independientes en $[0,1]$. Dentro de cada tramo se interpola por la cuerda y se suma un puente de cero a cero de varianza dos. A partir de los dos extremos de $[-L,L]$ se prolonga con incrementos brownianos libres de varianza dos. Todas estas fuentes son independientes entre sí y del núcleo. Se usan las **mismas** uniformes, puentes y prolongaciones en todas las listas. Con $P=D_T$ se lee el resultado sólo en los nodos de la red original para la acción del núcleo. Con $P=R_1$ se usa la maximización en el continuo.

### 3. Comparar con las opciones puntuales

Sea $\mathcal Y\subset[-L/2,L/2]\cap\Delta_T\mathbb Z$ una familia no vacía de destinos y $g_y$ umbrales reales. Trabajamos en el suceso de (ControlHoja) de [dominio](#capitulo-132). Supongamos que los centros cumplen la prueba
$$
                         f_i+P(u_i;y)\le g_y
                                  \quad(i\le m,\ y\in\mathcal Y).
 \tag{Centros}
$$
Tomamos $B\ge2 C_K$ con $C_K$ la constante de la deriva en (ControlHoja). Para $x$ en un tramo $e$, sean $w_q(x)$ los dos pesos baricéntricos de los extremos. Existen cantidades $Z_e\ge1$ tales que, simultáneamente en todas las listas, puntos admisibles del tramo y destinos,
$$
   h_k(x)+P(x;y)-g_y
      \le \sqrt{d_e}\left(Z_e-
                  \frac{\Lambda}{\sqrt2}
                      \sum_{q\in\partial e,\ q\ {\rm no\ centro}}
                                       w_q(x)\sqrt{k_q}\right).
 \tag{Suprimir}
$$
Se pueden usar cantidades que cumplen en cada hueco $I$
$$
                   \sum_{e\subset I} Z_e^2
                         \le C\sum_{e\subset I} W_e^2 ,
 \tag{SumaLocal}
$$
con $W_e$ de (Oscilaciones), y $C$ independiente de $B,\Lambda,K$.


En efecto, en un hueco interior de extremos $u,v$ escribimos $x=(1-\theta)u+\theta v$. Por (Centros),
$$
 \begin{split}
     l(x)+P(x;y)-g_y
         \le &(1-\theta)(P(x;y)-P(u;y))\\
                 &+\theta(P(x;y)-P(v;y)).
 \end{split}
$$
En un hueco exterior usamos sólo su centro. La distancia media ponderada de $x$ es $2\theta(1-\theta)(v-u)\le 2 d_*(x)$ en el primer caso y $d_*(x)$ en el segundo. La deriva se absorbe con el descuento $B L d_*(x)$. Las uniformes, el puente del tramo y el término $\rho^2$ de (ControlHoja) aportan en conjunto a lo sumo $C W_e\sqrt{d_e}$. El descenso de las alturas de los extremos del tramo tiene el signo y el tamaño de (Suprimir) por el control de $d(q)$. Resta estimar los incrementos brownianos de (ControlHoja).

Para la parte de radio $r$ del centro más próximo a $x$, al sumar desde ese centro se paga en unidades $\sqrt{d_e}$ a lo sumo
$$
                C\sum_{a\preceq e}\sqrt{d_a/d_e}\,W_a ,
$$
donde $a$ recorre los tramos hasta $e$ inclusive en orden creciente de distancia. Al sumar los cuadrados de estas expresiones en $e$ el costo es $\le C\sum_a W_a^2$ porque los pesos están dominados por $C2^{-j/2}$ a $j$ posiciones de distancia. Se puede usar Cauchy–Schwarz con estos pesos y sumar la progresión geométrica dos veces. Para el otro centro, si existe, el peso es $\le 2 d_e/(v-u)$. Se agrega por tanto a la cota de cada $Z_e$ a lo sumo
$$
        C\sqrt{d_e/(v-u)}\sum_{a\subset I}\sqrt{d_a/(v-u)}\, W_a.
$$
La suma de sus cuadrados se acota por $C\sum_{a\subset I}W_a^2$ por Cauchy–Schwarz y $\sum_{a\subset I}d_a=v-u$. Esto prueba (SumaLocal). En el punto medio se usa en cada tramo el centro de su propia parte.

<a id="capitulo-134"></a>

## 134 · Retirar las restricciones de una entrada auxiliar

[Nota original](transiciones/eliminar.md) · [Índice](#índice-de-la-demostración)

Tomamos centros, alturas, destinos y umbrales deterministas, con $m$ centros. Usamos los datos de [malla](#capitulo-133) con las restricciones de sus §§1 y 3. Las alturas $f_i$ son finitas y de máximo cero, sin más restricción por el momento. Los umbrales son arbitrarios finitos. El núcleo es $P=D_T$ o $R_1$. La estimación probada aquí es uniforme en esos datos y en las direcciones interiores de un compacto.

### 1. Una combinación lineal común a ambas leyes

Existen constantes $C,c>0$ y una elección de $B,\Lambda$ en (DatoNodal) y de $\epsilon_0$ en las restricciones de los parámetros, con las siguientes propiedades. Se puede formar una combinación lineal $\mathcal S_P$ de indicadores
$$
                 \mathbf1_{\{P h_k\le g\ {\rm en}\ \mathcal Y\}},
$$
con listas y coeficientes deterministas comunes a las dos leyes, suma de los módulos de los coeficientes $\le e^{C pH}$ y $\sum_q k_q\le C H$ por hueco, tal que
$$
       \left|\mathbb E\mathcal S_P-\mathbb P\{(\mathrm{Centros})\}\right|
                    \le C e^{-cH}.
 \tag{EliminarPerfil}
$$
Aquí cabe la precisión de que $H$ será al menos $C_0\log(2p)$ para un $C_0$ fijo suficientemente grande, además de $H\ge H_0$. En particular $\mathcal S_P$ no tiene por qué ser una probabilidad entre cero y uno en cada realización.

Para las pruebas de un tramo se pide la desigualdad en todos los orígenes del tramo y para todos los destinos de $\mathcal Y$. Un tramo sin nodos de OSBD da una prueba vacía, y si un nodo pertenece a dos tramos se puede repetir su prueba. Escribimos $F_0$ para el indicador de todas las restricciones en los tramos iniciales y las dos prolongaciones, incluyendo siempre las pruebas en los centros. En cada hueco $I$ tomamos $F_I$ el indicador del resto de sus tramos, es decir desde el primer borde fijo al segundo. Se conserva la construcción simultánea de [malla §2](#capitulo-133). Aplicamos (Producto) de [diferencias](#capitulo-131) a estos factores, con presupuesto entero $M=M_0 H$ en cada hueco. Se cumple $|\mathcal S_P|\le4^{pM}$ y dicha cota sirve también para la suma de los módulos de los coeficientes. El presupuesto incluyendo los dos bordes fijos es a lo sumo $(M_0+2)H$ por hueco. Falta fijar $M_0$ y controlar el error.


### 2. Fallos por hueco y elección de las constantes

Trabajamos en el éxito de (ControlHoja). Si $F_0=1$ se cumple (Centros), pues el ruido en cada centro es no negativo. Llamaremos bueno a un hueco $I$ cuando
$$
                        \sum_{e\subset I} W_e^2\le J H .
$$
En un hueco bueno, por (SumaLocal) podemos escoger $\Lambda$ suficientemente grande según $J$ para que
$$
             L_e=\max(1,2 Z_e^2/\Lambda^2)
                    \quad\text{satisfaga}\quad
             L_e\le H,\qquad \sum_{e\subset I}L_e\le(C_*+1)H .
$$
En los tramos de $F_I$ no hay extremos en los centros. Por (Suprimir), cuando los índices de sus extremos variables superan o igualan $L_e$, la restricción vale, pues los fijos ya están a nivel $H$. Se aplica (Eliminar), con $M_0$ elegido **antes** que $J,\Lambda$, por ejemplo un entero mayor que $4C_*+12(C_*+1)$. Por tanto si $b$ es la cantidad de huecos malos y $b=0$, $\mathcal S_P=F_0$. Esto incluye $F_0=0$. En cualquier caso $|\mathcal S_P|\le4^{bM}$ en el éxito de (ControlHoja).

Sea $K_1>2+M_0\log4$ una constante grande. Para cualquier familia determinista de $j$ huecos distintos, por (Oscilaciones) sin condicionar en el éxito global, la probabilidad de que todos sean malos es
$$
                  \le C^{j C_* H}\exp(-\lambda J H j)
                  \le e^{-K_1 H j}
$$
si $J$ es suficientemente grande. Al sumar por subfamilias, para $H\ge C_0\log(2p)$ con $C_0$ grande,
$$
     \mathbb E[(1+4^{bM})\mathbf1_{\{b\ge1\}}]
          \le 2\sum_{j=1}^p\binom pj e^{-(K_1-M_0\log4)H j}
          \le C e^{-cH}.
$$
En el fallo global aplicamos la cota cruda $1+4^{pM}$ y usamos (ControlHoja) con $K=K_1$, eligiendo su constante de deriva antes de $B$. Las constantes de (Oscilaciones) y de (SumaLocal) se pueden usar con estas elecciones. Queda
$$
                       |\mathbb E\mathcal S_P-\mathbb E F_0|
                                           \le C e^{-cH}.
$$


### 3. Tramos iniciales y semirrectas

Queda comparar $F_0$ con (Centros). Esto se hace sin el factor de los coeficientes, ya pagado en §2. Sean
$$
              M_*=\max_{i,y}(f_i+P(u_i;y)-g_y),
                   \qquad \epsilon_H=C_2\sqrt{\rho H}.
$$
En el éxito de (ControlHoja), si $M_*\le-\epsilon_H$ y todos los huecos son buenos, en los tramos iniciales las restricciones se cumplen para $C_2$ suficientemente grande. En efecto aplicamos (Suprimir) con $g_y-\epsilon_H$ en lugar de $g_y$ y descartamos el término negativo. Estos tramos tienen longitud $<2\rho$ y $Z_e\le C\sqrt{JH}$. Por (IntervaloGrande), incluyendo la unión ya realizada en esa cota,
$$
            \mathbb P\{-\epsilon_H\le M_*\le0\}
                   \le C(1+L)^2(\epsilon_H+T^{-1/3})^{1/2}
                   \le C e^{-cH}.
$$
Se tomó $H\ge C_0\log(2p)$ con $C_0$ grande. Los bonos aquí son deterministas y la probabilidad de fallo de los huecos y del control global se acota como en §2.

Por (PisoCaja) y (TechoRecta) de [techos](manuscrito_aire.md#capitulo-118) con parámetro $L$, salvo costo $C e^{-d L^3}$, el centro de altura $f_i=0$ da un precio al menos $-C_3 L^2$ para todos los destinos. Además, para $|x|=L+z$ con $z\ge0$ y $|y|\le L/2$,
$$
                        P(x;y)\le C_4 L^2-k L z .
$$
En el extremo respectivo de $[-L,L]$, el valor del perfil es a lo sumo $-B L^2/2+\sqrt{2L}$ por la distancia al centro vecino y $l\le0$. Las prolongaciones tienen incrementos acotados por $L^2+(k/2)L z$ simultáneamente, salvo costo $C e^{-d' L^3}$ por la martingala exponencial browniana. Tomando $B$ además suficientemente grande según $C_3,C_4$, toda opción de las dos prolongaciones queda debajo de la de ese centro con su altura prescrita, a la vez para todos los destinos. Se obtiene la cota exterior para las dos orientaciones sin prolongar desde las inmediaciones de los centros.

Si (Centros) falla entonces $F_0=0$, por las pruebas en los centros. Las cotas precedentes dan
$$
                    |\mathbb E F_0-\mathbb P(M_*\le0)|\le C e^{-cH}.
$$
Esto completa (EliminarPerfil). En particular la reducción se obtuvo antes de detallar el costo de representar cada evaluación de $P h_k$ por integrales del browniano con Lebesgue vertical.

<a id="capitulo-135"></a>

## 135 · Costo de la prescripción de las alturas

[Nota original](transiciones/pesos.md) · [Índice](#índice-de-la-demostración)

### 1. El costo de un perfil

Usamos las posiciones y perfiles de [malla](#capitulo-133) con los parámetros de [eliminar](#capitulo-134), en particular $p=m+1$, $H\ge C_0\log(2p)$ y $pH\le\epsilon_0\log T$. Las $m$ alturas $f_i$ son de máximo cero. Para una constante fija $C_1$ pedimos
$$
              \sum_{i=1}^{m-1}
                   \frac{(f_{i+1}-f_i)^2}{u_{i+1}-u_i}
                                \le C_1 pH .
 \tag{Energia}
$$
Los destinos $y\in\mathcal Y$ están en $[-L/2,L/2]\cap\Delta_T\mathbb Z$ con umbrales $|g_y|\le(\log T)^2$, y $\mathcal Y$ no es vacío. Para cada lista de parámetros con $\sum k_q\le C_1 H$ por hueco, incluyendo los bordes fijos, se tiene
$$
 \begin{split}
  &\big|\mathbb P\{D_T h_k\le g\ {\rm en}\ \mathcal Y\}
               -\mathbb P\{R_1 h_k\le g\ {\rm en}\ \mathcal Y\}\big|\\
  &\hspace{30mm}\le C e^{C pH} T^{-\kappa}
 \end{split}
 \tag{CostoNodos}
$$
para cierto $\kappa>0$. Las probabilidades incluyen la aleatoriedad de la entrada y la del núcleo independiente. Las constantes son independientes de la cantidad de nodos y de $p,H$.

**Energía nodal.** Sea $b(q)$ la parte determinista de (DatoNodal) y $s_q=\sqrt{d(q)}$. Entonces
$$
      \sum_{e=[q,q']}\frac{(b(q')-b(q))^2}{d_e}\le C pH.
 \tag{EnergiaMalla}
$$
En efecto la energía de la cuerda de las alturas prescritas es el primer miembro de (Energia) y en los dos tramos de extensión de esa cuerda es cero. La de $B L d_*(x)$ es a lo sumo $2 B^2 L^3$. La del descenso restante de (DatoNodal) se acota por $C\Lambda^2\sum_q k_q$ pues cada nodo se usa a lo sumo dos veces y $s_q^2\le 2d_e$ en los tramos adyacentes. Se suman las tres con un factor tres. En particular $|f_i|\le C\sqrt{L pH}$ por Cauchy–Schwarz desde un centro de altura cero. Los $b(q)$ y todos los $b(q)+v s_q$, $-1\le v\le2$, quedan acotados en módulo por $C(pH)^{2/3}$.

**Comparación de las leyes de entrada.** Dada una trayectoria $h$ ponemos $v_q=(h(q)-b(q))/s_q$. La ley de $h_k$ tiene respecto de la medida $\mu$ de [transición](manuscrito_aire.md#capitulo-117) densidad
$$
          \prod_q s_q^{-1}\mathbf1_{\{0\le v_q\le1\}}
             \prod_{e=[q,q']} p_{d_e}(h(q')-h(q))^{-1},
 \tag{PesoMalla}
$$
donde $p_t(z)=(4\pi t)^{-1/2}e^{-z^2/(4t)}$. En efecto bajo $\mu$ las alturas en los nodos tienen medida de Lebesgue en el primero por las densidades de transición. En ambas leyes al condicionar en ellas se tienen los mismos puentes independientes y las mismas prolongaciones libres. Los valores en nodos auxiliares fuera de la red son observaciones de entrada permitidas por (PruebasPotencia).


Por cada tramo en orden de izquierda a derecha, agrupamos la potencia $\sqrt{4\pi d_e}$ de la inversa con $1/s_q$ del nodo izquierdo. El producto por tramo cuesta una constante, y queda una sola inversa de escala, $\le e^{H/2}$. Como hay $O(pH)$ tramos, el costo total de estos prefactores es $\le e^{C pH}$. Para la parte exponencial de cada tramo usamos, con una función suave $\theta$ de soporte en $[-1,2]$ igual a uno en $[0,1]$,
$$
     F_e(v,w)=\theta(v)\theta(w)
       \exp\left(\frac{(b(q')-b(q)+s_{q'}w-s_q v)^2}{4d_e}\right).
$$
La norma integral de la derivada mixta $\partial_v\partial_w F_e$ está acotada por
$$
                    C\exp\big(C(b(q')-b(q))^2/d_e\big)
$$
porque las escalas divididas por $\sqrt{d_e}$ son acotadas y las pérdidas polinómicas se absorben en el exponencial. Se representa $F_e$ como integral de dos umbrales inferiores contra esa derivada como en [conexión §3](#capitulo-130). Se escribe cada indicador de intervalo como diferencia de dos umbrales inferiores, ignorando conjuntos de medida $\mu$ nula en sus bordes. Al multiplicar, todos los umbrales sobre una misma altura se combinan por máximo. Por (EnergiaMalla) el costo total en variación de la mezcla es $\le e^{C pH}$. No se multiplica una inversa de la escala más fina por cada nodo.

Para cada término de la mezcla queda una integral $K(P;f_*,g)$ con $f_*$ activa en todos los nodos de la partición, con valores de módulo $\le C(pH)^{2/3}$. Se aplica (PruebasPotencia) a duración $T$ con cota $(\log T)^3$. La finitud y Fubini se verifican usando cualesquiera un nodo de entrada y un destino activo para acotar por arriba la longitud vertical, con alturas acotadas uniformemente en los umbrales de la mezcla a $T$ fijo. En efecto si la entrada es $\beta+a$ con $\beta(0)=0$, la longitud en $a$ queda acotada por $[g_y-(P\beta)(y)-f_*(q)+\beta(q)]_+$ para esos dos nodos. En el de salida se usan los momentos de la corriente con entrada browniana. Al integrar el error uniforme se obtiene (CostoNodos).

### 2. Retirar la restricción de energía

Con los centros de §1, sean ahora $f_i$ arbitrarios, incluyendo $-\infty$, al menos uno finito, y $\max_i f_i=0$. Existen alturas deterministas $f'_i$ de máximo cero que satisfacen (Energia) con constante fija y tales que el cambio de la acción de cada núcleo $P$ en esos centros, hacia cualquier lista de destinos en la ventana del enunciado, tiene probabilidad $\le C e^{-cH}$.


En efecto para $d_i=u_{i+1}-u_i$ fijemos
$$
                       a_i=C_2(L d_i+\sqrt{H d_i}).
$$
Por (ControlHoja) en [dominio](#capitulo-132) y la cola de un incremento gaussiano, con $C_2$ suficientemente grande para ambas leyes se tiene
$$
                   |P(u_{i+1};y)-P(u_i;y)|\le a_i
$$
simultáneamente para todo $i$ y todo destino salvo costo $Ce^{-cH}$. Aquí $\rho^2\le\sqrt{H d_i}$ y se paga una unión sobre $m-1$ incrementos con $H\ge C_0\log(2p)$. Ponemos $d'(i,j)$ igual a la suma de los $a_k$ entre los dos centros y $f'_i=\max_j(f_j-d'(i,j))$. Por desigualdad triangular las diferencias entre alturas sucesivas están acotadas por $a_i$. Así
$$
            \sum_i \frac{(f'_{i+1}-f'_i)^2}{d_i}
                         \le C(L^3+pH)\le C' pH .
$$
En el evento de control de los incrementos se tiene $f_j-d'(i,j)+P(u_i;y)\le f_j+P(u_j;y)$ para todo $i,j,y$ de interés. Como $f'_i\ge f_i$, ambas acciones coinciden. Esto incluye la lista de un solo centro con las sumas vacías.

<a id="capitulo-136"></a>

## 136 · Tasa para la acción del núcleo sobre datos de soporte finito

[Nota original](transiciones/finitas.md) · [Índice](#índice-de-la-demostración)

### 1. Enunciado uniforme

Se mantienen las convenciones de [tubos](#capitulo-129), escribiendo $m_T=cT+O(1)$ para el desplazamiento central y reservando $m$ para la cantidad de semillas, con $P_A=D_T$ en la red $\Delta_T\mathbb Z$, $P_R=R_1$ el núcleo del paisaje dirigido de duración uno. Los precios discretos usan $-\infty$ en falta de acceso. Fijemos $A\ge1$ y una constante $C_1\ge1$ para el redondeo. Hay $C_0,H_0,\epsilon_0,C,c_0>0$ tales que, para $m,H$ enteros positivos con
$$
             H\ge H_0+C_0\log(2m+2),\qquad
                         (m+1)H\le\epsilon_0\log T ,
 \tag{Presupuesto}
$$
se cumple lo siguiente. Sean $u_1,\ldots,u_m$ posiciones y $y_j$, $1\le j\le n$, destinos cualesquiera en $[-A H^{1/3},A H^{1/3}]$, con alturas $f_i$ y umbrales $g_j$ reales arbitrarios. Todos estos datos son deterministas. Se admiten repeticiones. Denotemos por $[z]$ un redondeo determinista a la red con error a lo sumo $C_1\Delta_T$. Entonces
$$
 \begin{split}
    &\big|\mathbb P\{ f_i+P_A([u_i];[y_j])\le g_j
                                     \ \forall\, i,j\}\\
    &\hspace{8mm}
       -\mathbb P\{f_i+P_R(u_i;y_j)\le g_j
                                     \ \forall\, i,j\}\big|
                                      \le C e^{-c_0 H}.
 \end{split}
 \tag{Finitas}
$$
La constante es independiente de $n$ y de las separaciones entre los puntos de partida. Es localmente uniforme en la pendiente. Para $m$ fijo, tomando $H=\lfloor\epsilon_0\log T/(m+1)\rfloor$, es un error de potencia uniforme en todos estos datos. En particular son admisibles las familias de puntos que se fusionan. La conclusión se conserva para la versión con $H^+$ por el acceso simultáneo de la caja.


### 2. Datos separados en la red

Primero para ambas leyes tomamos posiciones en la red en la ventana del enunciado ampliada una unidad, con $m$ centros distintos y ordenados, separados por al menos $8\rho$ con $\rho=e^{-H}$. Se toman $p=m+1$, $A_0=4(A+1)$ y $L=A_0(pH)^{1/3}$ en [dominio](#capitulo-132), cubriendo la ventana con $[-L/2,L/2]$. Se combinan por mínimo los umbrales del mismo destino. Restando $\max_i f_i$ a las alturas y umbrales, ponemos el máximo de las alturas en cero.

Por (PisoCaja) y (TechoRecta) de [techos](manuscrito_aire.md#capitulo-118) con parámetro $L$, todos los precios de la caja, para ambas leyes, son finitos y de módulo a lo sumo $C L^2$ salvo costo $Ce^{-d L^3}$. Como $CL^2<(\log T)^2$ para $T$ grande, un umbral inferior a $-(\log T)^2$ impide el evento en esa realización por la opción del centro más alto. Se pueden suprimir umbrales mayores que $(\log T)^2$. El caso sin destinos restantes se compara directamente.

Usamos el cambio determinista de alturas de [pesos §2](#capitulo-135) que da (Energia) a costo $Ce^{-c H}$. En los nuevos datos se aplica (EliminarPerfil) de [eliminar](#capitulo-134). La combinación lineal es la misma para ambas leyes y sus coeficientes suman en módulo a lo sumo $e^{C pH}$. Cada indicador se compara en esperanza con error $\le C e^{C pH}T^{-\kappa}$ por (CostoNodos) de [pesos §1](#capitulo-135), eligiendo la constante de esa proposición para admitir la energía y los presupuestos de los dos pasos. Sumando, el costo es
$$
                          C e^{-cH}+C e^{C' pH}T^{-\kappa}.
$$
Se toma $\epsilon_0$ después de fijar los exponentes y constantes de [dominio](#capitulo-132), [eliminación](#capitulo-134) y [pesos](#capitulo-135), de modo que se respeten sus restricciones y $C'\epsilon_0\le\kappa/2$. Se tiene $T^{-\kappa/2}\le e^{-c'H}$ y queda la cota requerida.

### 3. Quitar separaciones y redondeos

Seleccionamos un subconjunto maximal de los puntos iniciales ya redondeados a distancia mutua al menos $8\rho$. Cada punto se asigna a un representante de ese subconjunto a distancia $\le8\rho$, y se toma el máximo de las alturas asignadas a cada representante. Los destinos se redondean y se juntan por el mínimo de los umbrales. Denotemos por $\overline M(P)$ el máximo entre los nuevos datos de la altura inicial más el precio menos el umbral. Las dos funciones de distribución de $\overline M$ se comparan por §2, también cuando hay menos de $m$ representantes, pues (Presupuesto) se conserva. Para aplicar §2 en cualquier nivel se suma el mismo nivel a todos los umbrales antes de hacer sus recortes. Se toma siempre $A_0=4(A+1)$ y se puede usar $p$ reducido en función del número de representantes.

Para cada ley el máximo original a comparar con cero difiere de $\overline M$ en a lo sumo $C e^{-H/3}$ salvo costo $C e^{-c H}$. En efecto $C_1\Delta_T\le\rho$ para $T$ grande y $\epsilon_0$ pequeño. Se aplica (ModuloCaja) de [módulo](manuscrito_aire.md#capitulo-122) a distancia $10\rho$ en la ventana ampliada, con $D=C_2 H^{1/3}$ y $u=C_2\sqrt H$ para $C_2$ grande. Se admite la unión $C(1+A H^{1/3})/\rho$ en el término gaussiano y $T^{-1/3}H\le C e^{-H/3}$ por elección de $\epsilon_0$. Esto incluye el paso de los argumentos reales de $P_R$ a la lista modificada en la red. Al llevar los umbrales a ambos lados de cero aplicamos (IntervaloGrande) de [dominio](#capitulo-132) a $\overline M(P_R)$ en la ventana ampliada con bonos iguales a las alturas menos los umbrales. Se paga a lo sumo $C(1+H^{1/3})^2 e^{-H/6}$. Así se obtiene (Finitas) disminuyendo $c_0$.

Se trata de una estimación para las leyes de la **acción sobre un dato**. En todos los pares la barrera para el núcleo es $g_j-f_i$. No se concluye aquí una tasa para umbrales arbitrarios que dependan conjuntamente de $i,j$.

<a id="capitulo-137"></a>

## 137 · Traslaciones localizadas de la hoja de Airy

[Nota original](transiciones/trasladar.md) · [Índice](#índice-de-la-demostración)

### 1. Representación que se usa del trabajo del eje

Este paso sólo trata la **referencia continua**. Adaptamos [76 de la línea del eje, §§1–5](../../eje/avances/76_traslacion_de_la_hoja.md) y su [verificación](../../eje/avances/revision_76.md). Allí se trasladan los precios de una caja por la misma constante. Aquí se necesitan muchos incrementos positivos, distintos y simultáneos, en partes de una coordenada. No se toman estimaciones de aproximación por palabras del régimen de densidad tendiente a cero.

Fijemos $R\ge1$. Usamos la hoja en $[0,2R]^2$ por traslación diagonal de $[-R,R]^2$. Podemos elegir como coordenada de salida cualquiera de las dos, invirtiendo las líneas brownianas y reflejando las posiciones si hace falta. En efecto la inversión temporal desde $1$ y de índices, tomando los incrementos con el sentido que conserva su signo, da la simetría $(x,y)\mapsto(-y,-x)$ del núcleo. Con $m$ líneas brownianas de varianza uno usaremos la aproximación
$$
 P_m(x,y)=m^{1/6}\left[L_m(2xm^{-1/3},\theta(y))
                         -2\sqrt m-2(y-x)m^{1/6}\right],
 \qquad \theta(v)=1+2v m^{-1/3}.
$$
Aquí $L_m(u,v)$ maximiza las sumas de incrementos de $u$ a $v$ pasando por los índices de $m$ a $1$ con tiempos no decrecientes. Usamos [Dauvergne, Ortmann y Virág, teorema 1.3](https://arxiv.org/pdf/1812.00309#page=3) para la convergencia a $R_1$ uniformemente en compactos en ley. Tomamos $32(R+2)\le m^{1/3}$ y usaremos $m\to\infty$ a parámetros restantes **fijos**.

Por [DOV, proposición 4.1 y §2.3](https://arxiv.org/pdf/1812.00309#page=14) se puede reemplazar el conjunto de líneas por su transformación ordenada $W$ desde cero sin cambiar el núcleo. Esa ley es la de las líneas de Dyson desde cero, con varianza uno, en orden decreciente. Usamos también [Biane, Bougerol y O’Connell, teorema 5.6](https://arxiv.org/pdf/math/0403171#page=25) en tipo A con la componente escalar independiente. Al aproximar el origen común se toman puntas estrictamente decrecientes, corrigiendo el signo de las puntas en la descripción de [DOV, §2.3]. Es la transformación de los movimientos matados al chocar por el Vandermonde y, equivalentemente, la ley de los autovalores del browniano hermitiano. Para estas equivalencias usamos la derivación de [31, §2.1 del eje](../../eje/avances/31_pisos_en_el_maximo.md). El Vandermonde es armónico por alternancia y grado, y la derivada logarítmica en la coordenada $i$ es $\sum_{j\ne i}(\lambda_i-\lambda_j)^{-1}$. La perturbación de autovalores da precisamente esa deriva y martingalas de covariación identidad en la normalización de varianza uno en las diagonales y $1/2$ en las partes reales e imaginarias fuera de ellas. Se identifica en el interior por unicidad hasta la colisión, ausente para la transformación, y se pasa a la entrada común por continuidad en la matriz inicial. En particular en ventanas interiores los puentes de estas líneas son los de brownianos independientes sujetos al orden, porque el cociente de Vandermondes sólo depende de las puntas.

Sea $a=\theta(-1)$ y $z=\theta(2R)$. Denotemos por $Y_k$ la misma función de $W$ que $P_m$, imponiendo que en $a$ el camino pase por una de las primeras $k$ líneas. Por [76, (2)] para $C_0(1+R)^3\le k<m$,
$$
                \mathbb P\{Y_k\ne P_m\text{ en la caja}\}\le C e^{-ck}.
 \tag{CortarLineas}
$$

### 2. Verificación del corte

Recordamos los puntos de la prueba que dan el exponente y el control simultáneo. Escribimos
$$
               Z_i(s)=m^{1/6}(W_i(s)/\sqrt s-2\sqrt m).
$$
En la coordenada $r=\log s$, $e^{-r/2}W_i(e^r)$ son los autovalores de una matriz gaussiana estacionaria reversible con correlación $e^{-|r-r'|/2}$ en cada coordenada real normalizada. La ecuación de los autovalores tiene la deriva anterior menos la mitad de la coordenada. Se puede restar la ecuación hacia atrás a la de ida en cualquier subintervalo compacto alejado de tiempo cero en $s$. La deriva se cancela y
$$
 Z_i(t)-Z_i(s)=\tfrac12 m^{1/6}
 \big[B_i(\log t)-B_i(\log s)
      -\widehat B_i(-\log s)+\widehat B_i(-\log t)\big].
 \tag{DosSentidos}
$$
En cada sentido hay movimientos estándar independientes entre índices. No se requiere independencia de los dos sentidos.

El máximo de $|Z_i(s)-Z_i(z)|$ para $a\le s\le z$, $i\le k$, es $\le C\sqrt{kR}$ salvo costo $Ce^{-ck}$ por reflexión. Con ese costo también
$$
       \left|\sum_{[v,w]}\int_v^w\sqrt s\,d Z_{i(v,w)}(s)\right|
                          \le C\sqrt{kR}
$$
sobre todas las particiones de $[a,z]$ o de $[1,z]$ con índices monótonos entre $1$ y $k$ en cualquiera de los sentidos. Se definen las integrales por partes. En cada familia de (DosSentidos) las integrales con peso $\sqrt s$ tienen incrementos independientes de varianza $w-v$ antes del factor $m^{1/6}/2$, en el sentido correspondiente. Por cambio de signo e inversión basta pagar los máximos de LPP de $k$ brownianos en la duración correspondiente. La cota sigue de [DOV, teorema 2.5](https://arxiv.org/pdf/1812.00309#page=16) con fallo $Ce^{-ck}$. Ambas estimaciones se usan también en las líneas ordenadas $W^*$ de los conductores invertidos desde $z$, para las cuales $W_i^*(z)=W_i(z)$ por invariancia de los pesos de familias disjuntas bajo inversión [DOV, (19) y lema 5.2].

A tiempo $z$ se tiene $D=-Z_k(z)\ge c_* k^{2/3}$ y $Z_1(z)\le c_* k^{2/3}/4$ salvo el mismo orden de fallo. La segunda desigualdad vuelve a ser el teorema 2.5. Para la primera, en la GUE de peso $e^{-x^2/2}$ a tiempo normalizado, el número $N$ de puntos desde $x_0=2\sqrt m-u m^{-1/6}$, $0\le u\le m^{2/3}$, satisface
$$
              \mathbb E\binom Nk\le (\mathbb EN)^k/k!,
          \qquad \mathbb EN\le C(1+u)^{3/2}.
$$
En efecto la densidad es el determinante de la proyección sobre las primeras $m$ funciones de Hermite dividido por $m!$ sin orden, por el Vandermonde al cuadrado. Integrar elimina cada vez una variable del determinante con factor $m-j+1$ al pasar de orden $j$ a $j-1$, por la propiedad de proyección. Hadamard da la primera cota. Para la segunda, por la identidad de Mehler en [76, §2], para $l=m^{-1/3}/(1+u)$ la diagonal está acotada por
$$
                C l^{-1/2}\exp(ml-x^2\tanh(l/2)/2).
$$
Se pondera el cuadrado de la función de grado $j$ por $e^{l(m-j)}$ y se suma hasta infinito. En $x_0$ el exponente está acotado por $C(lu m^{1/3}+ml^3)$. Integrar a la derecha cuesta $C/(l x_0)$, lo que da la cota. Basta $u=c_* k^{2/3}$ con $c_*$ pequeño, usando $k!\ge(k/e)^k$ y absorbiendo $k$ acotados.

Por intercambio de colas basta que la pareja más tardía $u=z-1,z$ tenga un óptimo admitido. El óptimo para una pareja anterior en ambas puntas se puede ordenar con el de la tardía tomando el menor índice para el camino temprano en el intervalo común y el mayor para el tardío. Se mantienen la suma, la admisibilidad con tramos instantáneos y la optimalidad de ambos. Si la pareja tardía no admite el corte, un óptimo pasa por $k$ en algún $s\in[a,z]$. Extender el prefijo por $k$ hasta $z$ y el sufijo hacia atrás por $k$ hasta $a$ da por [DOV, lema 5.3](https://arxiv.org/pdf/1812.00309#page=27) la cota superior cruda
$$
 -W^*[(1,1)\to_{\rm f}(z,k)] + W_k(a)+W[(a,k)\to(z,1)] ,
$$
con ínfimo de índice creciente en el primer término antes de negarlo. Se usó $z-u=1$. Multiplicando por $m^{1/6}$, las partes $2m^{2/3}\sqrt t$ de las líneas telescopan a $2m^{2/3}$. En las partes $\sqrt t\,Z_i(t)$ ya se controlaron los términos con $dZ_i$. En los de $d\sqrt t$ el ínfimo usa la cota inferior $-D-C\sqrt{kR}$ y el máximo la superior $D/4+C\sqrt{kR}$. Junto con $\sqrt a Z_k(a)$ resulta como exceso a lo sumo
$$
               -[1-5(\sqrt z-\sqrt a)/4]D+C\sqrt{kR}.
$$
Esto es $\le-c_* k^{2/3}/4$ por la hipótesis sobre $m$ y la elección de $C_0$ grande. La pareja de duración uno tiene la cota de cola del teorema 2.5 por incrementos estacionarios en los conductores originales. Así se obtiene (CortarLineas).


### 3. Costo simultáneo en muchas ventanas

Fijamos $A,C_1\ge1$, $H\ge1$ grande, $R=A H^{1/3}$, $k=\lceil C_2 H\rceil$ con $C_2$ suficientemente grande según $A$. Todas las conclusiones siguientes valen para $m>k$ suficientemente grande según estos parámetros. Sea una familia determinista de a lo sumo $e^{C_1 H}$ intervalos $I=[u,u+r]$ en la coordenada de salida, $0<r\le1$, con $[u-r,u+2r]\subset[-1,2R+1]$. Escribamos $\psi_I$ para la función que vale uno en $I$, cae linealmente a cero en las dos bandas vecinas de ancho $r$ y es cero en el resto. Para
$$
 A_i(v)=m^{1/6}\big(W_i(\theta(v))-2\sqrt m-2v m^{1/6}\big)
$$
ponemos
$$
      G_I=\frac1{2r}\sum_{i\le k}
     \big[A_i(u)-A_i(u-r)+A_i(u+r)-A_i(u+2r)\big].
$$
Hay un evento $E$ de probabilidad al menos $1-C e^{-cH}$ en el que simultáneamente
$$
                        G_I\le C_3 H/\sqrt r .
 \tag{PendientesLineas}
$$

En efecto, sustituimos cada $Z_i(\theta(v))$ en la combinación por $Z_i(\theta(u))$. Antes de dividir por $2r$, cada suma en los índices de los errores multiplicados por $\sqrt{\theta(v)}$ es de módulo $\le C\sqrt{krH}$ salvo fallo $\le C e^{-(C_1+2)H}$ por (DosSentidos) y la cola gaussiana. Aquí se suman primero los $k$ movimientos independientes de **cada sentido** y se acotan los dos por separado. Con las mismas excepciones $Z_1(\theta(u))\le C H^{2/3}$. El coeficiente restante de $2m^{2/3}+Z_i(\theta(u))$ antes de dividir por $2r$ es
$$
 \sqrt{\theta(u)}-\sqrt{\theta(u-r)}+
 \sqrt{\theta(u+r)}-\sqrt{\theta(u+2r)}\in[0,Cm^{-2/3}r^2]
$$
por concavidad y derivada segunda. Sólo hace falta una cota superior pues el coeficiente es no negativo. Las partes afines se cancelan. Sumando y uniendo los fallos se obtiene (PendientesLineas), ya que $\sqrt{kH/r}+kr\le C H/\sqrt r$.

Sea $\mathcal J$ una subfamilia cuyas bandas ampliadas $[u-r,u+2r]$ tienen interiores disjuntos y sean $t_I\ge0$ deterministas. La transformación $F$ que suma $\sum_{I\in\mathcal J} t_I\psi_I$ a las primeras $k$ líneas $A_i$, dejando el resto fijo, conserva el orden y verifica
$$
                 Y_k\circ F(x,y)=Y_k(x,y)+
                                  \sum_{I\in\mathcal J}t_I\psi_I(y).
 \tag{MoverLineas}
$$
La escritura a la izquierda denota el núcleo calculado con las líneas trasladadas. Desde $a$ un camino admitido sólo usa esas líneas y los incrementos extra telescopan. La identidad no requiere que $Y_k=P_m$ en el ambiente trasladado.

Si $\mathbb P_m$ es la ley de las líneas ordenadas y $D\subset E$ un evento boreliano de ellas, entonces
$$
 \mathbb P_m(FD)\ \ge\
   \exp\left[-\sum_{I\in\mathcal J}
           \left(C_3 H t_I/\sqrt{r_I}+k t_I^2/(2r_I)\right)\right]
                                                   \mathbb P_m(D).
 \tag{CostoTrasladar}
$$
Aquí $r_I$ es el ancho de $I$. En las coordenadas $A_i$ se condiciona en los exteriores de $[-1,2R+1]$ y en todas las líneas inferiores. La ley interior es la de puentes de varianza dos con las puntas dadas, sujetos al orden y a la línea siguiente. La imagen de una configuración admitida sigue admitida. Contra la densidad original, el cociente de densidades en la imagen y en la fuente para la ley conjunta de los nodos de quiebre de las rampas y las fluctuaciones sobre las cuerdas es
$$
          \exp\left[-\sum_{I\in\mathcal J}
                      (t_I G_I+k t_I^2/(2r_I))\right]
$$
evaluado en la fuente. Esto se obtiene por el cociente de las densidades libres de los incrementos y el hecho de que las fluctuaciones de puente sobre las cuerdas no cambian por traslación afín en cada pieza. El normalizador del condicionamiento al orden es común y la imagen exacta lleva el indicador de que la preimagen era admisible. Integrando en $D$ y usando (PendientesLineas) se obtiene (CostoTrasladar). Todas las imágenes son medibles por inversión de la suma de funciones deterministas en el espacio de líneas.

<a id="capitulo-138"></a>

## 138 · Celdas próximas al máximo en una hoja

[Nota original](transiciones/celdas.md) · [Índice](#índice-de-la-demostración)

### 1. Máximos con bonos arbitrarios

Fijemos $A,C_1,B\ge1$. Sea $H$ un entero grande y $R=A H^{1/3}$. Tomamos una lista finita determinista no vacía $(x_i,y_i,b_i)$ con $|x_i|,|y_i|\le R$ y $b_i\in\mathbb R$, sin restricción sobre el número de elementos ni sobre los bonos. Sea
$$
                        M=\max_i (R_1(x_i;y_i)+b_i).
$$
En una coordenada elegida, por ejemplo $x$, tomamos una partición regular de la recta en celdas de ancho $h\in[e^{-C_1H},1]$, con origen determinista y asignación determinista de las fronteras a una de las celdas vecinas. Contamos las celdas en que **algún** punto de la lista da un valor al menos $M-B\sqrt{hH}$. Para su número $N$ se tiene
$$
                  \mathbb P\{N>C H^4\}\le C e^{-c H}.
 \tag{Celdas}
$$
La misma conclusión se aplica a cualquier subfamilia de celdas de la partición, contando siempre desde el máximo sobre toda la lista. La elección de la coordenada es indistinta. En particular sirven los bonos $b_{ij}=f_i-g_j$ en todos los pares, aunque los precios de prueba $g_j$ no tengan ninguna regularidad.

### 2. Demostración

Usamos [traslaciones](#capitulo-137) con la coordenada elegida como salida, trasladando la caja a $[0,2R]^2$ y reflejando de ser necesario. Ponemos $d=2 B\sqrt{hH}$ y $r=C_4 H^3 h$ con $C_4$ grande a fijar. Si $r>1$, a lo sumo $2+2R/h\le C H^{10/3}$ celdas tienen puntos. Supongamos ahora $r\le1$. Cubrimos $[0,2R]$ con intervalos consecutivos de longitud $r$ empezando en cero. En el último intervalo que sobresalga a la derecha usamos también la longitud $r$, ampliando en una unidad el margen derecho disponible para las rampas. Concretamente aplicamos [traslaciones](#capitulo-137) con $R'= (A+1)H^{1/3}$ y la caja ya trasladada contenida en $[0,2R']^2$. Asignamos cada punto a un solo intervalo. Hay a lo sumo $e^{C'_1 H}$ intervalos. Separamos sus índices por residuos módulo tres. Dentro de cada clase las bandas ampliadas tienen interiores disjuntos. Omitimos los intervalos sin puntos.

Trabajamos primero con $Y_k$ de (CortarLineas), con $k=\lceil C_2H\rceil$ según la caja ampliada. Para una clase no vacía, sea $V_I$ el máximo de los valores con sus bonos para los puntos asignados a $I$, y $V$ el mayor $V_I$ de la clase. Mostraremos que, salvo probabilidad $\le C e^{-cH}$, hay a lo sumo $H$ índices con $V_I\ge V-d$. Esta estimación sólo usa la clase considerada.

Intersecamos el evento de por lo menos $H+1$ índices con $E$ de (PendientesLineas). Lo partimos según el conjunto $\mathcal J$ de los $H$ mejores índices, desempatando por posición. Denotamos por $D_{\mathcal J}$ las partes resultantes. Para cada parte se consideran las $2^H$ transformaciones de (MoverLineas) con
$$
                          t_I\in\{4d,8d\},\qquad I\in\mathcal J .
$$
El costo logarítmico en (CostoTrasladar) por índice es a lo sumo
$$
               8 C_3 H d/\sqrt r+32 k d^2/r
                          \le C/\sqrt{C_4}+C/C_4 .
$$
Se elige $C_4$ para que este costo sea menor que $(\log 2)/2$. Las constantes del corte y de (PendientesLineas) se pueden fijar antes de $C_4\ge1$, pues la cota exponencial de la cantidad de intervalos sólo usa $r\ge h$.

Todas las imágenes para todos los conjuntos y todas las elecciones son disjuntas. En efecto los $H$ mayores valores de la clase tras el cambio identifican $\mathcal J$, porque en ellos hubo aumentos de por lo menos $4d$ partiendo de valores en $[V-d,V]$. Los restantes no se movieron. El mejor de los restantes da una altura $V_0\in[V-d,V]$. Midiendo los $H$ valores nuevos desde $V_0$, los intervalos $[3d,5d]$ y $[7d,9d]$ identifican los dos posibles aumentos. Sólo se usan para esta recuperación los valores calculados con la **restricción** $Y_k$ en la imagen.

Por (CostoTrasladar), la suma de las probabilidades de las imágenes es al menos
$$
                  2^{H/2}\sum_{\mathcal J}\mathbb P_m(D_{\mathcal J}).
$$
Es a lo sumo uno por disjunción. Sumando el fallo de $E$ y las tres clases obtenemos la cota deseada sobre los intervalos. Todo punto a menos de $d$ del máximo global tiene un intervalo entre los contados en su clase. Un intervalo de longitud $r$ intersecta a lo sumo $3+r/h$ celdas. Esto da el umbral $C H^4$ con la tolerancia $d$ en $Y_k$. Por (CortarLineas) vale también para $P_m$ con costo adicional $C e^{-cH}$.

Por último, para $H$ y la lista fijos, el evento de que haya más de $C H^4$ celdas con algún valor estrictamente mayor que el máximo menos $d$ es abierto en las evaluaciones de la hoja. Se pasa a $m\to\infty$ con la cota sobre $P_m$. Se obtiene (Celdas) por la reserva del factor dos en $d$. El argumento no usa la ley condicional de las evaluaciones cercanas dado el máximo.

<a id="capitulo-139"></a>

## 139 · Selección de los puntos iniciales

[Nota original](transiciones/adaptativa.md) · [Índice](#índice-de-la-demostración)

### 1. Comparación de transiciones

Con las convenciones de [datos finitos](#capitulo-136), fijemos $A,C_1\ge1$. Hay $\epsilon,H_0,c_1,C>0$ tales que, para $H$ entero en
$$
                  H_0\le H\le\epsilon(\log T)^{1/10},
$$
se tiene
$$
 \begin{split}
   &\left|\mathbb P\{f_i+D_T([u_i];[y_j])\le g_j
                                 \text{ para todo }i,j\}\right.\\
   &\hspace{8mm}\left.-
        \mathbb P\{f_i+R_1(u_i;y_j)\le g_j
                                 \text{ para todo }i,j\}\right|
                                     \le C e^{-c_1 H}.
 \end{split}
 \tag{TransicionGeneral}
$$
Los datos $(u_i,f_i)$, $(y_j,g_j)$ son familias deterministas arbitrarias, incluso infinitas, con $|u_i|,|y_j|\le A H^{1/3}$, alturas y umbrales reales y redondeo determinista con error $\le C_1\Delta_T$. Las restricciones inactivas se pueden eliminar. Se admite $H^+$ en los precios del modelo discreto y hay uniformidad local en la pendiente. En particular la tasa para una ventana fija es mejor que toda potencia inversa de $\log T$.

La estimación sirve para cualquier barrera superior de la salida de un único dato inicial. Los redondeos conservan todas las alturas en las posiciones redondeadas. Para datos semicontinuos superiores se admite, por ejemplo, tomar el supremo de la altura en cada celda como valor en su representante. El mero muestreo de un dato discontinuo en una red que no toca sus picos puede perderlos.

### 2. Consultas y eventos terminales

Primero sean finitas y no vacías las dos familias. Sea $P_i(j)$ el precio correspondiente en cada ley, con redondeos en OSBD. Ponemos
$$
                 V_i=f_i+\max_j (P_i(j)-g_j),\qquad M=\max_i V_i .
$$
Una consulta en $i$ compara $V_i$ con umbrales deterministas. Para celdas de tamaño $h=2^{-l}$, $0\le l\le H$, definimos $d_h=B_0\sqrt{hH}$ con $B_0$ suficientemente grande. En las dos leyes, con probabilidad de fallo $\le C e^{-c H}$, se tiene acceso y
$$
   |P_i(j)-P_{i'}(j)|\le d_h
     \quad\text{para todo }j,\ l,\ i,i'\text{ con } |u_i-u_{i'}|\le h .
 \tag{ModuloBusqueda}
$$
Es (ModuloCaja) de [módulo](manuscrito_aire.md#capitulo-122) con radio $A H^{1/3}+1$, $D=C_2 H^{1/3}$ y $u=C_2\sqrt H$ para $C_2$ grande. En OSBD la distancia a usar es a lo sumo $2h$ y se admiten $2h$ hasta dos dividiendo en dos o tres incrementos de red si hace falta. El término $T^{-1/3}H$ está absorbido incluso en el último nivel. Se une en los niveles incluyendo el costo de $O((1+A H^{1/3})2^H)$ ventanas del término gaussiano.

Se parte de las celdas $[a,a+1)$ con $a$ entero y alguna entrada de la lista. Se sigue por niveles, en el orden espacial en cada uno. Se omiten siempre las celdas vacías. Para una celda de longitud $h$ usamos el índice de mayor $f_i$ entre las entradas de la celda, con desempate determinista. Se procede así.

* Si $V_i>0$, terminamos con rechazo.
* Si $V_i\le-d_h$, cerramos la celda.
* Si $-d_h<V_i\le0$, conservamos sus hijas para el nivel siguiente, si lo hay.

Si se completa la exploración sin rechazo, se acepta. Interrumpimos además con respuesta de desborde si se debe hacer una consulta más allá de $Q=\lceil C_3 H^5\rceil$ consultas, para $C_3$ a fijar. El árbol con las tres salidas por consulta es el mismo en ambas leyes. Se puede repetir una consulta en un índice a niveles distintos.

En (ModuloBusqueda) todos los $V$ de una celda son a lo sumo el valor consultado más $d_h$, pues se eligió el mayor $f_i$. Por eso el rechazo implica $M>0$, ninguna celda cerrada contiene un valor positivo y la aceptación implica $M\le d_{2^{-H}}$. El evento $M\le0$ nunca causa un rechazo, incluso fuera de (ModuloBusqueda).

### 3. El costo de interrumpir

Se estima primero sólo en la referencia, pensando en el algoritmo sin límite de consultas. Si se completó un nivel sin rechazo y vale (ModuloBusqueda), entonces $M\le d_h$ considerando todas las celdas de ese nivel y las ya cerradas. Cada celda que pide subdivisión contiene algún $V_i>M-2d_h$. Se aplica (Celdas) de [celdas](#capitulo-138) a la lista completa de parejas con bonos $f_i-g_j$, en la coordenada inicial. Salvo un costo $\le Ce^{-c H}$ conjunto para todos los niveles, en cada nivel completado sin rechazo hay a lo sumo $C_4 H^4$ celdas que piden subdivisión. No se condicionó en completar ese nivel.

Al inicio se necesitan a lo sumo $2+2A H^{1/3}$ consultas. Cada nivel posterior empezó tras completar el anterior y por tanto consume a lo sumo $2C_4H^4$, incluso si se interrumpe por un rechazo. Con $C_3$ suficientemente grande se obtiene
$$
             \mathbb P_R\{\text{desborde}\}\le C e^{-cH}.
$$

### 4. Transferir el árbol

Una rama terminal es una intersección de comparaciones $V_i\le b$ y $V_i>b$ con datos deterministas. Por inclusión y exclusión se expresa su probabilidad como suma con signo de a lo sumo $2^Q$ términos de la forma
$$
                  \mathbb P\{V_{i_a}\le b_a,\ 1\le a\le q\},
                   \qquad q\le Q .
$$
Cada consulta aporta a lo sumo una comparación estricta. Al expandirla, los umbrales superiores repetidos del mismo $V_i$ se reúnen por mínimo. Así se tienen a lo sumo $2^Q$ términos y $q\le Q$. Es esencial que cada término use los mismos $g_j$ en todas las consultas. Se toman como alturas $f_{i_a}-b_a$. Por (Finitas) con parámetro $H'=\lceil C_5 Q\rceil$ cada término difiere entre las dos leyes en a lo sumo $C e^{-c_0 H'}$, uniforme en los umbrales y en las decisiones anteriores de la rama. Los términos sin consultas coinciden. Usamos las constantes de aquel resultado con el mismo $A,C_1$. En efecto $H'\ge H$, $H'\ge H_0'+C_0'\log(2Q+2)$ y $(Q+1)H'\le\epsilon_0\log T$ eligiendo primero $C_5$ grande y después $\epsilon$ pequeño y $H_0$ grande. Hay a lo sumo $3^Q$ ramas terminales. Tomamos $c_0 C_5>\log 6+1$. La probabilidad de cualquier colección de ramas terminales difiere por tanto en a lo sumo $Ce^{-Q}$. En particular la probabilidad de desborde en OSBD es $\le Ce^{-cH}$.

Para concluir se compara la aceptación con $\{M\le0\}$. Falta sólo el caso $0<M\le d_{2^{-H}}$. En ambas leyes (IntervaloGrande) de [dominio](#capitulo-132), con radio $A H^{1/3}+1$ y bonos $f_i-g_j$, acota su probabilidad por
$$
             C(1+H^{1/3})^2
                \big(B_0\sqrt{2^{-H}H}+T^{-1/3}\big)^{1/2}
                                   \le Ce^{-c H}.
$$
Se puede usar allí $p=1$, $A_0=A+1$. Se suman los costos de desborde y fallo del módulo. Esto demuestra (TransicionGeneral) para familias finitas. El acceso en la caja cubre también la versión con $H^+$.

Para familias arbitrarias se elige una subfamilia numerable densa de las ternas $(u_i,[u_i],f_i)$ y otra de las ternas $(y_j,[y_j],g_j)$, con la coordenada redondeada en topología discreta. Estos espacios tienen base numerable. Por continuidad de la referencia y constancia eventual de cada redondeo al aproximar cada terna, los dos eventos son exactamente las intersecciones sobre las subfamilias. Se pasa por continuidad de la probabilidad desde arriba. Esto también prueba su medibilidad.

<a id="capitulo-140"></a>

## 140 · Probabilidad de no observar fallos en una sucesión corta de dependencias

[Nota original](transiciones/rachas.md) · [Índice](#índice-de-la-demostración)

### 1. Una identidad

Sean $X_1,\ldots,X_N$ indicadores de fallo, de una ley $A$, e $Y_1,\ldots,Y_N$ indicadores de una ley $R$. En cada ley se supone independencia de subfamilias cuyos conjuntos de índices disten al menos dos. Llamaremos a esta propiedad dependencia de alcance uno. Para $I$ un intervalo no vacío de índices ponemos
$$
           w_A(I)=(-1)^{|I|}\mathbb P_A\{X_i=1,\ i\in I\},
       \quad Z_A(I)=\mathbb P_A\{X_i=0,\ i\in I\}
$$
y análogamente en $R$. Para intervalos vacíos tomamos $Z=1$. Entonces
$$
 \begin{split}
  Z_A([1,N])-Z_R([1,N])
    =\sum_{1\le i\le j\le N}
       Z_A([1,i-2])\big(w_A([i,j])-w_R([i,j])\big)
                                          Z_R([j+2,N]).
 \end{split}
 \tag{Rachas}
$$
Para verlo, se expande el producto de los indicadores de ausencia de fallo. El término de una sublista se factoriza como producto de $w$ sobre sus rachas máximas de índices consecutivos por la independencia. Se resta término a término y se abre la diferencia de productos en el orden de las rachas, usando los factores de $A$ a la izquierda y los de $R$ a la derecha de la diferencia. Si la racha de la diferencia es $[i,j]$, los índices $i-1,j+1$ no se seleccionaron. Al sumar en las dos partes restantes se obtienen exactamente los $Z$ de la fórmula. Así los factores que acompañan a cada diferencia tienen módulo a lo sumo uno.

### 2. Sólo se precisan ensayos en intervalos cortos

Fijemos $a,b\ge1$. Existen $K,M$ que dependen sólo de $a,b$ con la propiedad siguiente. Para $H$ entero suficientemente grande, sea $N\le e^{aH}$. Si para toda sublista $S$ contenida en un intervalo de a lo sumo $K H$ índices se cumple
$$
     \left|\mathbb P_A\{X_i=0,\ i\in S\}
              -\mathbb P_R\{Y_i=0,\ i\in S\}\right|\le e^{-M H},
$$
entonces
$$
                      |Z_A([1,N])-Z_R([1,N])|\le e^{-b H}.
 \tag{RachasCortas}
$$

Sea $L=4(b+1)$. Basta $K$ entero con $K\ge 2 e^4 L$ y $K\ge 2a+2b+2$, y después $M> K\log 2+2a+2b+2$. Si alguna suma de las probabilidades marginales de fallo supera $LH$, la otra es al menos $LH-Ne^{-MH}$. En cada ley alguna paridad lleva al menos la mitad de su suma y los indicadores de esa paridad son independientes. Por $1-p\le e^{-p}$ ambas probabilidades de ausencia son $\le e^{-bH}$.

En el caso restante, en una racha de longitud $l>KH$ se toma la paridad con al menos $l/2$ índices. El producto de las marginales de fallo allí está acotado por $(2LH/l)^{l/2}\le e^{-2l}$ por media geométrica y aritmética. Esto acota cada uno de los módulos de $w$ para esa racha. Para $l\le KH$ la diferencia de los dos $w$ vale en módulo a lo sumo $2^l e^{-MH}$ al desarrollar por inclusión y exclusión sobre sucesos de ausencia de fallo. Se suman ambos errores en (Rachas), con a lo sumo $N^2$ sumandos, y se obtiene (RachasCortas).

La conclusión permite aproximaciones de los indicadores por otros de alcance uno. Se necesita en tal caso una cota de la probabilidad de que alguno cambie, tanto al pasar a esos indicadores en las pruebas de sublistas como al regresar al conjunto completo. No se aplicará (Rachas) directamente a una familia que sólo tenga independencia aproximada.

<a id="capitulo-141"></a>

## 141 · Transiciones a través de ventanas largas

[Nota original](transiciones/largas.md) · [Índice](#índice-de-la-demostración)

### 1. Datos y escala

En las unidades de [tubos](#capitulo-129) usamos una duración física $s$ y la referencia de duración uno. Fijemos $a,b,A\ge1$. Para algún $\epsilon>0$, si $H$ es entero suficientemente grande y
$$
                       H\le\epsilon(\log s)^{1/40},
$$
se tiene el siguiente resultado. Las familias finitas no vacías de entradas $(x_i,f_i)$ y pruebas $(y_j,g_j)$ son deterministas, con alturas y umbrales reales, en la red $\Delta_s\mathbb Z$, y están contenidas espacialmente en un intervalo de longitud a lo sumo $e^{aH}$. Pedimos
$$
 \begin{gathered}
       \min_i|x_i-y_j|\le 1 \quad\text{para todo }j,\\
       |f_i-f_l|\le A\big(H^{2/3}+H^{1/3}|x_i-x_l|\big)
                              \quad\text{para todo }i,l .
 \end{gathered}
 \tag{EntradaLarga}
$$
Entonces uniformemente en estos datos, localmente en la pendiente,
$$
 \begin{split}
   &\big|\mathbb P\{f_i+D_s(x_i;y_j)\le g_j\ \forall i,j\}\\
   &\hspace{7mm}-\mathbb P\{f_i+R_1(x_i;y_j)\le g_j\ \forall i,j\}\big|
                                                         \le e^{-bH}.
 \end{split}
 \tag{VentanaLarga}
$$
La restricción de red en la referencia permite usar exactamente las mismas posiciones que en OSBD.

### 2. Localización conjunta en dos sentidos

Se escribirá $q=H^{1/3}$. Fijemos un costo deseado $e^{-M_0 H}$ por intervalo de longitud $q$, con $M_0\ge1$ arbitrario. Usaremos en ambas leyes dos hechos cuyo costo puede hacerse así de pequeño, con constantes que dependen de $A,M_0$.

**Orígenes para un intervalo de destinos.** Para $y_j$ en un intervalo fijo de longitud $q$, simultáneamente, los valores de $\max_i(f_i+P(x_i;y_j))$ se obtienen usando sólo $|x_i-y_j|\le L q$ con $L$ constante. En efecto se traslada el centro a un nodo cercano y se aplican (TechoRecta) y (PisoCaja) de [techos](manuscrito_aire.md#capitulo-118) con parámetro $D=C_0 q$, $\eta=1$, y caja de radio $3D$ para el piso. Salvo el costo enunciado
$$
        P(x_i;y_j)\le C D^2-kD|x_i-y_j|,\qquad
        P(x_{i_0};y_j)\ge -C D^2\quad (|x_{i_0}-y_j|\le1).
$$
Se toma $C_0$ para tener el costo deseado y $k C_0>2A$. (EntradaLarga) y la disponibilidad de $i_0$ dan el resultado eligiendo $L$ suficientemente grande.

**Copias para las parejas próximas.** En OSBD para todos los $y_j$ de ese intervalo y $|x_i-y_j|\le Lq$, hay acceso y los óptimos se mantienen en un tubo de radio $L' q$ desde el centro del intervalo alrededor de la característica, salvo el costo deseado. La posición transversal del tubo se mide en unidades de $\tau s^{2/3}$, incluyendo un margen para las marcas de salto y para el desplazamiento central $cs+O(1)$. Para verlo usamos (PisoCaja) para una caja de radio $(L+3)D$ y el control con oscilación de camino de (Multiescala) como en [tubos §2](#capitulo-129). En esa última aplicación, para los orígenes dentro de la caja se conserva el término de oscilación en la prueba de (TechoRecta). El precio de cada camino más $kD$ veces la oscilación de su desplazamiento desde la característica es entonces $\le C_L D^2$ porque los orígenes están a distancia $\le(L+3)D$ del centro trasladado. El piso para los óptimos es $-C'_L D^2$. Se elige aquí $D=C'_0 q$ con $C'_0$ suficientemente grande **después** de $L$ y luego se toma $L'$ suficientemente grande. Las condiciones superiores sobre $D$ son válidas para $s$ grande.

Partimos ahora la ventana en bloques consecutivos de longitud $B q$ con $B$ entero fijo mayor que $4L'+4$, cubriendo el borde con un último bloque completo. Agrupamos cada bloque en $B$ intervalos de longitud $q$. Para cada bloque construimos una copia del núcleo completo conservando los relojes en la unión de los tubos de sus intervalos y renovando todos los demás con un ambiente independiente propio. Los tubos de bloques no vecinos son disjuntos. La familia de copias tiene dependencia de alcance uno y marginales originales. Para cada bloque, los precios de todas las parejas próximas con destinos en él son los del original salvo costo $\le 2B e^{-M_0H}$, aplicando el control en los tubos en ambas realizaciones.

En la referencia se dispone de las mismas copias para las listas finitas. Fijadas las listas y los parámetros, se usa OSBD con otras duraciones $s'\to\infty$ y una dirección interior fija, redondeando todos los puntos en las nuevas redes. Se admiten márgenes de una unidad de distancia en los intervalos y en $Lq$, incluidos en la elección de $L'$. Se conservan los mismos bloques y tubos en las coordenadas escaladas, con redondeos de una fila. Por (Paisaje) se pueden extraer límites conjuntos de las evaluaciones de los núcleos completos y del original, usando $H^+$ y acceso en las listas con probabilidad tendiente a uno. La igualdad de las evaluaciones próximas es cerrada y pasa al límite con su cota inferior de probabilidad. Las independencias entre subfamilias separadas se conservan por convergencia de productos. Sólo entonces se aplican las pruebas con sus umbrales.

### 3. Ensayos de grupos de bloques

Para el bloque de índice $l$ sea $X_l$ el indicador de que algún destino del bloque incumple su cota al usar la copia del bloque, permitiendo para cada $y_j$ sólo orígenes con $|x_i-y_j|\le Lq$. Para un bloque vacío es cero. En cada modelo estos indicadores tienen dependencia de alcance uno. Si $N$ es la cantidad de bloques, con costo $\le 3BN e^{-M_0 H}$ coinciden todos a la vez con los indicadores de incumplimiento por bloque en el núcleo original con la lista completa de entradas. Además, en ese evento, para cualquier sublista de bloques se obtienen los mismos indicadores usando en el original una **lista común** de entradas que incluya todas las próximas a sus destinos y no añada entradas nuevas. Esto último resulta del primer control de §2.

Usamos (RachasCortas) de [rachas](#capitulo-140) con $a+1,b+1$ y los correspondientes $K,M$. En efecto $N\le e^{(a+1)H}$ para $H$ grande. Elegimos $M_0>M+a+b+5$ antes de fijar $L,L',B$. Para una sublista de bloques en un intervalo de hasta $KH$ bloques, en el núcleo original se usan todas las entradas en ese intervalo ampliado $Lq$ por cada lado y sólo los destinos de la sublista. El caso sin destinos no necesita comparación. Tras una traslación común por un nodo, todo queda en radio
$$
                          (KB+2L+2)H^{4/3}.
$$
Se aplica (TransicionGeneral) de [selección](#capitulo-139) con parámetro $H^4$ y constante espacial $KB+2L+2$. Esto requiere precisamente $H^4\le\epsilon'(\log s)^{1/10}$. Su costo $C e^{-c H^4}$, más los dos costos de §2 sobre el total de bloques, es $\le e^{-M H}$ para $H$ grande. Constituye la estimación de (RachasCortas) en todas las sublistas requeridas. Al volver al evento completo se pagan otra vez los costos de las copias y de la localización, dando (VentanaLarga). Todas las constantes elegidas antes de $\epsilon$ son independientes de $s,H$.

<a id="capitulo-142"></a>

## 142 · Precios y localización al cambiar de franja

[Nota original](transiciones/cortes.md) · [Índice](#índice-de-la-demostración)

### 1. Coordenadas comunes

Usamos $m(t)=\lfloor cTt\rfloor$, la red $\mathcal G=\Delta_T\mathbb Z$ y $\delta=t-s>0$. Para $x=i\Delta_T$, $y=j\Delta_T$ escribimos
$$
  P^T_{s,t}(x;y)=
 \frac{H_{Ts,Tt}(m(s)+i,m(t)+j)
       +r_0(m(t)+j-m(s)-i)-T\delta v(r_0)}{\sigma T^{1/3}} .
$$
Se usa $-\infty$ sin acceso. Hay composición exacta en $\mathcal G$. La ley de este núcleo es la de
$$
           \delta^{1/3} D_{T\delta}(\delta^{-2/3}x;\delta^{-2/3}y)
$$
con desplazamiento central $m(t)-m(s)$. La referencia $P^\infty_{s,t}(x;y)=\mathcal L(x,s;y,t)$ en el continuo tiene la expresión en ley con $R_1$ en lugar de $D_{T\delta}$. Usaremos los dos campos independientes. En cada uno se conserva la dependencia entre intervalos temporales que se solapan.

Fijamos constantes positivas $a,S,A,L,b$, con $0<a<S$ y $A,L,b\ge1$. Usamos $H$ entero grande, $H\le(\log T)^{1/10}$, $q=H^{1/3}$. Las duraciones de interés cumplen $e^{-LH}\le\delta\le S$. Los costos $e^{-bH}$ siguientes se pueden imponer a la vez en listas de hasta $e^{C H}$ intervalos para $C$ fijo, aumentando el parámetro de costo antes de la unión. Todas las constantes son locales uniformes en la pendiente.

### 2. Tres estimaciones

**Techo.** Para cualquier $\lambda\ge1$ fija, con fallo $\le e^{-bH}$, para todo $x,y$ de la red propia del campo $P$,
$$
        P_{s,t}(x;y)\le C q^2+q |x|-\lambda q |x-y|.
 \tag{TechoCorte}
$$
El coeficiente de $|x|$ se mantiene al disminuir la duración. Para verificarlo en OSBD se repite [techos §1](manuscrito_aire.md#capitulo-118) en las unidades de duración física $s'=T\delta$ con $D=C_0 q$ grande. En la celda inicial $j\le\delta^{-2/3}x<j+1$ usamos en (Multiescala) de [premio superior](manuscrito_forma.md#capitulo-87)
$$
         u=D^3+\alpha q D\delta^{1/3}|j|
$$
con $\alpha>0$ fijo pequeño. La celda requiere un número acotado de celdas de esa estimación y la unidad de altura es $(s')^{1/3}/D$. Después de cambiar a las unidades de esta nota resulta la cota
$$
 \frac{\delta^{1/3}}{\sigma D}
       \left(C D^3+\alpha qD\delta^{1/3}|j|
                     -k D^2\delta^{-2/3}|x-y|\right)
$$
con $k>0$, absorbiendo el redondeo en el primer término. El coeficiente deseado se obtiene con $\alpha\le\inf_K\sigma$, pues $|j|\le1+\delta^{-2/3}|x|$. Para el término negativo se toma $C_0$ grande según $\lambda,S$. El fallo sumado es $\le C(1+\delta^{-1/3})e^{-d D^3}$ y entra en el presupuesto por la elección de $C_0$. Aquí $s'\ge T e^{-LH}$ y no hay dificultad con el extremo superior de $D$ en esa prueba. La transferencia a la referencia es como en [techos §3](manuscrito_aire.md#capitulo-118), con $H,\delta$ y las listas finitas de posiciones fijos mientras la duración física tiende a infinito en una dirección interior. Se agota por continuidad. No se aplica la convergencia sin tasa con un intervalo de tiempo que decrece durante el límite.

**Pisos.** Para $\delta\ge a$, con el mismo costo se tiene $P_{s,t}(x;y)\ge-C q^2$ en $|x|,|y|\le A q$ simultáneamente, por (PisoCaja). Para cualquier $\delta$ del rango, con el mismo costo,
$$
                    P_{s,t}(y;y)\ge-C q^2
                           \qquad (|y|\le A q).
 \tag{PisoDiagonal}
$$
Se cubre por $C(1+q\delta^{-2/3})$ cajas de radio dos en las unidades de la duración, se traslada a un centro cercano de la red y se usa (PisoCaja) con $D=C_0 q$ con $C_0$ suficientemente grande. La conversión multiplica por $\delta^{1/3}\le S^{1/3}$.

**Redondeos en la referencia.** Para $|x|,|y|,|x'|,|y'|\le A q$ y $|x-x'|,|y-y'|\le C_1\Delta_T$ con $C_1$ fijo, simultáneamente con fallo $\le T^{-2}$,
$$
       |P^\infty_{s,t}(x;y)-P^\infty_{s,t}(x';y')|\le T^{-1/4}.
 \tag{RedondearCorte}
$$
En (ModuloCaja) de [módulo](manuscrito_aire.md#capitulo-122) se usan $h=(1+C_1)\delta^{-2/3}\Delta_T$, radio $1+A q\delta^{-2/3}$, $D=C_2(1+A q\delta^{-2/3}+(\log T)^{1/3})$, $u=C_2\sqrt{\log T}$. El costo del término gaussiano incluye $O(T^{2/3}(1+q))$ ventanas y se toma $C_2$ grande. Multiplicando por $\delta^{1/3}$ se absorben $T^{-1/3}\sqrt{\log T}$ y $T^{-2/3}e^{O(H)}(1+\log T)$.


### 3. Recorte de una cadena con pocos tramos

Sea $f$ un dato en $\mathcal G$ que puede tomar $-\infty$ y satisface
$$
       f(x)\le A q^2+A q|x|,\qquad
       f(x_0)\ge -A q^2\quad\text{para algún }|x_0|\le A q .
 \tag{DatoCorte}
$$
También se admite un dato de dominio $\mathbb R$, con los mismos requisitos y sin hipótesis de continuidad, si la primera franja es de la referencia. Las posiciones intermedias pueden estar restringidas a la red para una composición con el paisaje. Supongamos que hay entre uno y tres tramos, con el primero de duración al menos $a$, y que el destino $y$, $|y|\le A q$, está admitido en todos los cortes intermedios. El valor es el supremo de $f$ más los precios a lo largo de la cadena, con $-\infty$ permitido y la convención de acceso del §1. Para el uso con datos de dominio continuo los supremos contra campos continuos se pueden tomar sobre un conjunto denso numerable de parejas posición y altura.

Existe $J$ fijo tal que, con costo $\le e^{-bH}$, simultáneamente para todos esos destinos, se obtiene el mismo valor restringiendo todas las posiciones libres a $[-Jq,Jq]$, y el valor está entre $-Cq^2$ y $Cq^2$. En efecto una opción es ir del ancla a $y$ y quedarse en esa coordenada en todos los cortes. Las dos versiones del piso dan la cota inferior. Si $V$ es la suma de las distancias de los tramos, toda posición tiene módulo $\le A q+V$. Sumamos (TechoCorte) con $\lambda>A+4$ y (DatoCorte). Queda la cota $C' q^2-q V$. Se elige $J$ después de las constantes de las dos estimaciones para excluir todos los candidatos exteriores con margen. No hace falta independencia entre el recorte, el dato y los precios si se dispone simultáneamente de las hipótesis deterministas sobre el dato.

### 4. Regularidad del perfil que llega de un tiempo macroscópico

Sea $a\le t\le S$ y $F(x)=\sup_{z\in\mathcal G}\{f(z)+P^T_{0,t}(z;x)\}$ con (DatoCorte). Para cualquier $J$ fijo, dada $e^{-LH}\le\delta\le S$ con $\delta^{2/3}q\le1$, salvo probabilidad $\le e^{-bH}$, $F$ es real en la ventana $[-Jq,Jq]\cap\mathcal G$ y satisface allí
$$
       |F(x)-F(x')|\le C\delta^{1/3}
           \big(q^2+q\delta^{-2/3}|x-x'|\big).
 \tag{PerfilCorte}
$$
Aplicamos §3 a los destinos de esta ventana con la constante espacial ampliada. Usamos después (ModuloCaja) en la caja ampliada para orígenes y destinos y la duración $t$, hasta distancia $h=q\delta^{2/3}$ en las coordenadas comunes. En las unidades de la duración, radio y distancia se multiplican por $t^{-2/3}$. Si la distancia excede uno se parte en un número acotado de incrementos del tamaño permitido, pues $t\ge a$. Se usan $D=C_2 q$, $u=C_2\sqrt H$ para $C_2$ suficientemente grande para el fallo, incluidas $O(1+q/h)$ ventanas. Se obtiene para los incrementos del núcleo y por tanto de $F$ a esa distancia
$$
           C(q h+\sqrt{Hh}+T^{-1/3}H)\le C' q^2\delta^{1/3}.
$$
Se encadena en la red en a lo sumo $C(1+|x-x'|/h)$ pasos ya que $\Delta_T\ll h$. Esto da (PerfilCorte).

<a id="capitulo-143"></a>

## 143 · Barreras en una lista de tiempos

[Nota original](transiciones/tiempos.md) · [Índice](#índice-de-la-demostración)

### 1. Observaciones del perfil

Usamos [cortes](#capitulo-142), incluyendo sus constantes fijas $a,S,A,L,b$, la red $\mathcal G$ y $q=H^{1/3}$. Tomamos en la red un único dato inicial determinista $f$ como en (DatoCorte). En la referencia usamos el mismo dato, restringido a esa red. Sea
$$
    U^P_t(y)=\sup_{x\in\mathcal G}\{f(x)+P_{0,t}(x;y)\},
        \qquad P=P^T\ \text{o}\ P^\infty .
$$
Para OSBD el conjunto de orígenes accesibles de una fila está acotado casi seguramente en tiempo finito por la suma de las esperas sucesivas hacia atrás, con avance cero permitido. La referencia admite el crecimiento lineal por (TechoRecta) con parámetro suficientemente grande y luego creciente.

Consideremos $a\le t_1<\cdots<t_N\le S$ con huecos de al menos $e^{-LH}$. En cada $t_i$ se imponen pruebas superiores en posiciones $y\in Y_i\subset\mathcal G\cap[-Aq,Aq]$ con umbrales reales $g_i(y)$ arbitrarios. Todos estos datos son deterministas. Sea
$$
       E(P)=\{U^P_{t_i}(y)\le g_i(y)
                           \quad(1\le i\le N,\ y\in Y_i)\}.
$$
Hay $\epsilon>0$, $H_0<\infty$ tales que para
$H_0\le H\le\epsilon(\log T)^{1/40}$ entero se tiene
$$
             |\mathbb P(E(P^T))-\mathbb P(E(P^\infty))|
                                              \le e^{-bH}.
 \tag{VariosTiempos}
$$
Si los huecos tienen una cota inferior positiva fija, el rango se amplía a $H\le\epsilon(\log T)^{1/10}$. Hay uniformidad local en la pendiente, incluso en las listas y datos permitidos.

### 2. Una sustitución

Ponemos $t_0=0$. En la ley de índice $i$ hacemos evolucionar el dato con OSBD hasta $t_i$, manteniendo las pruebas de los tiempos ya visitados. Desde el perfil en la red a $t_i$ usamos el paisaje independiente en los tiempos posteriores, maximizando en la red en $t_i$ y libremente en las posiciones intermedias posteriores. Para $i=0$ el perfil en la red es $f$. Los índices $0,N$ dan los extremos del enunciado.

Comparamos $i-1$ con $i$. El dato de entrada en $t_{i-1}$ es el mismo $F=U^{P^T}_{t_{i-1}}$ en ambos, con $F=f$ si $i=1$. Se usa una sola franja entre $t_{i-1}$ y $t_i$, de duración $\delta$. Para cada prueba de un tiempo $t_l\ge t_i$, el precio a comparar con $g_l(y)$ toma una de las formas
$$
 \begin{array}{ll}
      \displaystyle\sup_{x\in\mathcal G}
           \{F(x)+P_{t_{i-1},t_i}(x;y)\}, & l=i,\\[2mm]
      \displaystyle\sup_{x\in\mathcal G,\ z\in\mathcal Z}
        \{F(x)+P_{t_{i-1},t_i}(x;z)
                    +P^\infty_{t_i,t_l}(z;y)\}, & l>i .
 \end{array}
$$
En la ley de índice $i$ se usa $P=P^T$, $\mathcal Z=\mathcal G$. En la de índice $i-1$ se usa $P=P^\infty$, $\mathcal Z=\mathbb R$, por composición. Hay a lo sumo tres tramos desde el dato inicial, con primero de duración $\ge a$, cualquiera sea el número de observaciones.

Elegimos un parámetro de costo $B>b+3L+10$. Se puede restringir $x,z$ a $I=[-Jq,Jq]$ por [cortes §3](#capitulo-142) simultáneamente para todas estas pruebas con fallo total $\le e^{-BH}$, para $J>A+2$ fijo. Se usa una unión sobre los tiempos con exponente de fallo aumentado. Si $i=1$ se toma $J$ tal que se incluya el ancla. Si $i>1$, $F$ se deja definido por todos los orígenes. En efecto el recorte de todas las posiciones libres ya da el mismo valor, así que basta restringir una parte de ellas. No condicionamos en este éxito.

### 3. Reemplazar el continuo del corte por la red

En la ley de índice $i-1$, tras el recorte, se puede restringir también $z$ a $\mathcal G\cap I$ en todas las pruebas futuras con error en probabilidad $\le 2 e^{-BH}$ para $T$ grande. Para cada $z\in I$ hay un nodo en $I$ a distancia $\le\Delta_T$. En (RedondearCorte) de [cortes](#capitulo-142) se unen los fallos de todos los tramos implicados. Fuera de ellos cada máximo con $l>i$ cambia en a lo sumo $2T^{-1/4}$ al restringirlo. El costo de unir esos fallos es $\le e^{-BH}$.

Para pagar la franja vertical entre los dos ensayos se condiciona sólo en el pasado de OSBD hasta $t_{i-1}$ y en el futuro del paisaje desde $t_i$. Se incluyen allí los indicadores de las pruebas anteriores a $t_i$. Con el corte en la red los ensayos desde $t_i$ se expresan conjuntamente mediante el máximo de
$$
             F(x)+P_{t_{i-1},t_i}(x;z)-G(z),
                          \qquad x,z\in I\cap\mathcal G ,
$$
donde
$$
 G(z)=\min\left(\{g_i^*(z)\}
       \ \cup\ \{g_l(y)-P^\infty_{t_i,t_l}(z;y):l>i,\ y\in Y_l\}\right).
$$
Aquí $g_i^*(z)$ vale $g_i(z)$ si $z\in Y_i$ y $+\infty$ en otro caso. Se omiten términos inactivos, incluido $F(x)=-\infty$. Si no quedan términos la prueba recortada está decidida. Los valores activos dan bonos deterministas para la ley condicional de la franja, que es independiente. En la referencia (IntervaloGrande) de [dominio](#capitulo-132) se aplica en la caja de radio $1+Jq\delta^{-2/3}$ en sus unidades. En el continuo esa estimación vale para todo radio finito, por el límite a radio fijo usado en su demostración. Una banda de ancho $2T^{-1/4}$ en el máximo cuesta a lo sumo
$$
            C(1+Jq\delta^{-2/3})^2
                     (2\delta^{-1/3}T^{-1/4})^{1/2}
                              \le e^{-BH}.
$$
Esto prueba la sustitución anunciada. El argumento no paga una banda por cada restricción de altura.

### 4. Comparar la franja

Bajo el mismo condicionamiento sólo resta comparar las probabilidades de que ese máximo en la red sea $\le0$ para los dos núcleos de la franja. Las alturas y los umbrales se multiplican por $\delta^{-1/3}$ y las posiciones por $\delta^{-2/3}$. La red pasa a la de duración $T\delta$. Se tiene $\log(T\delta)\ge(\log T)/2$ para $T$ grande.

* Si $\delta^{2/3}q>1$ el radio es $\le J q^2$. Se aplica (TransicionGeneral) de [selección](#capitulo-139) con parámetro $H^2$, lo que da costo $\le e^{-BH}$ en el rango general. Si hay cota inferior fija de todas las duraciones, el radio es $\le C q$ y se puede usar $\lceil C' H\rceil$ como parámetro con $C'$ suficientemente grande para ese costo. Esto permite el rango ampliado al reducir $\epsilon$.
* Si $\delta^{2/3}q\le1$, necesariamente $i>1$ para $H$ grande. Se aplica (PerfilCorte) al perfil $F$ con fallo $\le e^{-BH}$. Es una propiedad del pasado. En ese evento de control, después de los cambios de unidades, todas las posiciones de entrada de $I$ en la red tienen altura real y se cumple (EntradaLarga) de [ventanas largas](#capitulo-141) con constante fija. Cada posición de prueba tiene entrada en ella misma y la ventana tiene longitud $\le e^{(L+2)H}$. Por (VentanaLarga) el costo es $\le e^{-BH}$ en el rango general eligiendo $\epsilon$ suficientemente pequeño.

Se integran las estimaciones, usando que los pasados y los futuros en el condicionamiento tienen las mismas leyes en los dos pasos. Finalmente se suman los errores sobre $N\le1+S e^{LH}$ sustituciones. Esto demuestra (VariosTiempos).

<a id="capitulo-144"></a>

## 144 · Módulo temporal lejos del dato inicial

[Nota original](transiciones/modulo.md) · [Índice](#índice-de-la-demostración)

### 1. Una malla de comparación

Mantenemos [cortes](#capitulo-142) con $0<a<S$, $A,b\ge1$, $H$ grande, $H\le(\log T)^{1/10}$ y $q=H^{1/3}$. Para $P^T$ sea $f$ un dato de la red como en (DatoCorte). Escribimos $U_t=U^{P^T}_t$ como en [tiempos](#capitulo-143). Usamos la malla diádica de $[a,S]$ de $2^j$ intervalos de longitud $\delta_j=(S-a)2^{-j}$, y $t^{(j)}$ es el mayor punto de la malla que no excede $t$.

Para $J=\lceil L H\rceil$ con $L\ge1$ fijo se tiene, salvo probabilidad $\le e^{-b H}$, simultáneamente para $a\le t\le S$ y $|y|\le A q$ en la red, finitud y
$$
           |U_t(y)-U_{t^{(J)}}(y)|
                        \le C (H+J)^{2/3} 2^{-J/3}.
 \tag{ModuloTiempos}
$$
La misma cota de fallo vale en la referencia para cualquier familia finita de entradas reales que satisfaga (DatoCorte) y cualquier lista finita de observaciones en esa ventana en el continuo. El carácter finito en este último enunciado bastará, con una cota uniforme en las cardinalidades.

### 2. Dos vecinos a una escala intermedia

Sea $J\le j\le j_*=\lfloor(5/6)\log_2 T\rfloor$, $\delta=\delta_j$, $Q=(H+j)^{1/3}$. Consideremos vecinos $s,t=s+\delta$ de la malla. Mostraremos que, para cualquier $B$ fijo, salvo probabilidad $\le e^{-B(H+j)}$,
$$
           |U_t(y)-U_s(y)|\le C_B Q^2\delta^{1/3}
                          \qquad (|y|\le A q+1).
 \tag{DosInstantes}
$$
Damos los detalles a estas escalas, que incluyen $H+j$ de orden $\log T$.

En el tiempo macroscópico $s$, con el costo de fallo deseado, se tiene
$$
  \begin{aligned}
  U_s(z)&\le C Q^2+C Q|z| && (z\in\mathcal G),\\
  U_s(z)&\ge-C Q^2 && (|z|\le A q+3).
  \end{aligned}
$$
En efecto se aplica (TechoRecta) de [techos](manuscrito_aire.md#capitulo-118) en duración $s$ con $D=C_0 Q$ grande, $\eta$ fijo pequeño frente a $k$, usando $\min(|x|,|z|)\le|z|$ y $|x|\le |z|+|x-z|$ en (DatoCorte). Se reserva penalidad de al menos $Q|x-z|$. El ancla y (PisoCaja) dan la segunda cota. En la ventana de esa cota por tanto se pueden usar sólo orígenes de módulo $\le C_1 Q$ con $C_1$ fijo grande.

Además, simultáneamente para $|z|,|y|\le A q+3$ se tiene
$$
          |U_s(z)-U_s(y)|\le
               C_2 \delta^{1/3}(Q^2+Q\delta^{-2/3}|z-y|).
$$
Como en (PerfilCorte), se usa (ModuloCaja) en la caja de orígenes recortada con $h=Q\delta^{2/3}$ en las unidades comunes, $D=C_3 Q$, $u=C_3\sqrt{H+j}$. La distancia $h$ tiende uniformemente a cero y $h\gg\Delta_T$ pues $T\delta\ge c T^{1/6}$. El costo del término gaussiano incluye $O(1+Q/h)$ ventanas, absorbible aumentando $C_3$. El término de red $T^{-1/3}(H+j)$ es menor que $Q^2\delta^{1/3}$ para $T$ grande. Tras estos controles el encadenamiento en la red da la cota.

Para la franja corta aplicamos (TechoRecta) y (PisoCaja) en sus propias unidades con $D=C_4 Q$ para obtener
$$
 \begin{aligned}
       P^T_{s,t}(z;y)&\le\delta^{1/3}
                       (C_5 Q^2-\lambda Q\delta^{-2/3}|z-y|),\\
       P^T_{s,t}(y;y)&\ge-C_5 Q^2\delta^{1/3}
 \end{aligned}
$$
para todo $z$ y todos los $y$ en el rango de (DosInstantes). Se trasladan los centros a nodos que cubren las salidas por $O(1+Q\delta^{-2/3})$ intervalos de radio dos en unidades de la franja corta. Se puede imponer $\lambda>C_2+1$ aumentando $C_4$ después de $C_2$, con $C_5$ fijo al final. Se absorbe el fallo de la unión en el mismo presupuesto, pues $\log(1/\delta)=O(1+j)$ y $Q\ll(T\delta)^{1/3}$. Para sumar las distintas excepciones se toman desde el inicio exponentes de fallo mayores que $B$.

La opción $z=y$ da la cota inferior para $U_t(y)-U_s(y)$ por composición. Para $|z-y|\le1$ se usa el módulo de $U_s$ con la penalización de la franja corta. Si $|z-y|>1$, la ventaja posible en $U_s$ es a lo sumo $C Q^2+C Q|z-y|$ por las dos primeras cotas. La penalidad $\lambda Q\delta^{-1/3}|z-y|$ la domina ya que $\delta^{-1/3}/Q$ tiende a infinito uniformemente desde $j\ge J$. Esto demuestra (DosInstantes).


### 3. Retirar las mallas

Tomamos $B$ grande según $b$ y unimos en los $2^j$ pares de vecinos en cada nivel desde $J$ hasta $j_*$. La suma de las cotas de incrementos sobre un salto por nivel y un último par vecino es a lo sumo $C(H+J)^{2/3}2^{-J/3}$ por suma geométrica. Así se controlan ambos extremos del intervalo más fino que contiene a $t$, comparados con $t^{(J)}$ en la misma posición espacial.

En cada tiempo $s$ de la malla más fina también se tiene, con fallo total $\le T^{-2}$, la cota
$$
                    |U_s(y')-U_s(y)|\le C T^{-1/4}\sqrt{\log T}
$$
en $|y|,|y'|\le A q+1$, $|y'-y|\le C_6 T^{-1/2}$ en la red para $C_6$ fijo. En efecto se usa el recorte de §2 con $Q=(H+j_*)^{1/3}$, con exponente de fallo grande, y (ModuloCaja) con $D=C(\log T)^{1/3}$, $u=C\sqrt{\log T}$, uniendo en las ventanas y tiempos.

Para $t$ entre los tiempos más finos $s,s'$ se fija la fila física $m(t)+y/\Delta_T$. En las coordenadas de $s$ y $s'$ le corresponden $y+(m(t)-m(s))\Delta_T$ y $y+(m(t)-m(s'))\Delta_T$, a distancia a lo sumo $C_6 T^{-1/2}$ de $y$ pues $T\delta_{j_*}=O(T^{1/6})$. La altura física en esa fila es no decreciente. En efecto se puede esperar en la misma fila y el dato físico que se usa en $x=i\Delta_T$ es $\sigma T^{1/3} f(x)-r_0 i$. Al encerrar la altura por sus dos valores vecinos, la parte del centrado que corresponde a la fila física es idéntica. El término de tiempo cambia en $O(T^{2/3}\delta_{j_*})=O(T^{-1/6})$. Ambos errores están absorbidos en la cota de (ModuloTiempos) y se obtiene su simultaneidad en $t$. Para la medibilidad basta una lista densa de tiempos que incluya $S$, por continuidad desde la derecha en las filas físicas y de las partes enteras, incluida la proyección temporal.

En la referencia se fijan $H,J$ y ambas listas finitas. Se redondean las posiciones en una sucesión de redes de OSBD para duraciones que tienden a infinito, tomando máximos en las coincidencias y aumentando $A$ en una constante para (DatoCorte). Para cada observación y su tiempo de malla se usa el mismo redondeo espacial en las coordenadas de §1. Por (Paisaje) las listas conjuntas de precios convergen en ley y el acceso en esas listas tiene probabilidad tendiente a uno. La cota de probabilidad de la desigualdad estricta de exceso pasa al límite por apertura. Esto da el enunciado de referencia con constantes ampliadas, incluso para familias que después se hagan depender de $T$.

<a id="capitulo-145"></a>

## 145 · Una barrera en espacio y tiempo para la evolución de un perfil

[Nota original](transiciones/barrera.md) · [Índice](#índice-de-la-demostración)

### 1. Ley de la evolución

Fijemos $0<a<S$ y $A,C_1,b\ge1$. Sean $H$ entero grande y $q=H^{1/3}$. Una entrada determinista está dada por una familia de posiciones y alturas $(x_i,f_i)$ que satisface
$$
        f_i\le A q^2+A q|x_i|,\qquad
        |x_{i_0}|\le A q,\quad f_{i_0}\ge-A q^2
                       \quad\text{para algún }i_0.
$$
Se prueba la salida en una familia determinista $(t_j,y_j,g_j)$ con $a\le t_j\le S$, $|y_j|\le A q$. Las alturas y umbrales activos son reales. Las dos familias pueden ser de cualquier cardinalidad y admitir repeticiones. Se redondea cada posición determinísticamente a un nodo de $\mathcal G$ de [cortes](#capitulo-142) con error $\le C_1\Delta_T$ y se mantiene su altura o umbral. Definimos
$$
 \begin{aligned}
    E_T &=\{ f_i+P^T_{0,t_j}([x_i];[y_j])\le g_j\quad\forall i,j\},\\
    E_\infty &=\{ f_i+P^\infty_{0,t_j}(x_i;y_j)\le g_j\quad\forall i,j\}.
 \end{aligned}
$$
Hay $\epsilon>0$ y $H_0<\infty$ tales que
$$
     |\mathbb P(E_T)-\mathbb P(E_\infty)|\le e^{-bH},
        \qquad H_0\le H\le\epsilon(\log T)^{1/40}.
 \tag{BarreraTemporal}
$$
Para observaciones en tiempos distintos separados al menos por una constante fija positiva se admite $H\le\epsilon(\log T)^{1/10}$, con dependencia de las constantes de esa separación. En particular, en un compacto espacial fijo y positivo en el tiempo, para toda entrada de crecimiento a lo sumo lineal con un ancla y cotas fijas, la primera tasa es $C\exp[-c(\log T)^{1/40}]$ para todas las barreras superiores de la evolución conjunta. La uniformidad es local en la pendiente.

El mismo dato se usa para todas las posiciones y todos los tiempos. Se usa el premio con $-\infty$ sin acceso. No se reemplaza por cero en una optimización desde posiciones arbitrariamente lejanas.

### 2. Una sola banda para las pruebas de la malla

Primero sean finitas y no vacías ambas familias. Consideremos observaciones en hasta $e^{L' H}$ tiempos de $[a,S]$ para cualquier $L'$ fijo. Para la referencia, el máximo
$$
         M_*=\max_{i,j}
               \{f_i+P^\infty_{0,t_j}(x_i;y_j)-g_j\}
$$
satisface para todo $B\ge1$ fijo y $w\ge0$
$$
       \sup_z\mathbb P\{M_*\in[z,z+w]\}
                    \le e^{-B H}+C (1+q)^2 w^{1/2}.
 \tag{BandaComun}
$$
Se parte cada observación en el tiempo común $a/2$. Por [cortes §3](#capitulo-142) con duración inicial $a/2$ se puede limitar la entrada y el punto intermedio a $[-C_2 q,C_2 q]$, sin cambiar ninguna altura de salida salvo fallo $\le e^{-B H}$. Se toma el costo por tiempo con exponente mayor que $B+L'+1$. Se condiciona sólo en el futuro del paisaje desde $a/2$, sin imponer el éxito del recorte. El máximo restringido es entonces un supremo de precios del primer tramo más bonos deterministas en esa caja. Para puntos intermedios en un conjunto finito usamos (IntervaloGrande) en las unidades del primer tramo. Para todo el intervalo se agotan listas densas finitas por continuidad en la posición intermedia. Se aplica la cota a una banda abierta ligeramente ampliada antes de tomar el límite y luego se cierra la ampliación. Esto da (BandaComun), sin multiplicar la segunda cota por la cantidad de tiempos o de posiciones.

### 3. Comparación

Tomamos $B>b+3$ y $L>9B/\log 2$, y usamos $J=\lceil LH\rceil$ de [módulo temporal](#capitulo-144). En la red combinamos por máximo las alturas iniciales de un mismo nodo. El dato resultante satisface (DatoCorte) ampliando $A$ en una constante. Por (ModuloTiempos), reemplazar los tiempos por $t_j^{(J)}$ en cada uno de los dos máximos que se prueban contra cero cuesta en altura a lo sumo
$$
                    C(H+J)^{2/3}2^{-J/3}\le e^{-3BH}
$$
salvo probabilidad $\le e^{-B H}$ por ley. En OSBD se mantiene el nodo de observación en las coordenadas móviles del tiempo nuevo. La familia de tiempos de la malla tiene a lo sumo $e^{L'H}$ elementos y las separaciones de los distintos son al menos $e^{-L'H}$ con $L'$ fijo suficientemente grande según $S,a,L$.

En la referencia y en esa malla, con costo $\le 2e^{-B H}$, se alteran los máximos en $\le T^{-1/4}$ al redondear todas las posiciones iniciales y finales. En efecto se usa el recorte de un solo tramo de [cortes §3](#capitulo-142) en ambas listas para todos los tiempos. Si $R$ es el mayor radio de recorte, se conserva en ambas una lista común de todas las entradas originales en radio $R+1$, con sus respectivas posiciones. Se aplica después (RedondearCorte) hasta radio $R+2$ para incluir también los nodos redondeados del borde, en todos los tiempos de la malla. Sus errores en probabilidad son absorbibles incluso tras esa unión. Al tomar máximos en la red se respeta el redondeo indicado.

Para los dos máximos redondeados de la malla las probabilidades en cualquier nivel se comparan con error $\le e^{-B H}$ por (VariosTiempos) de [tiempos](#capitulo-143). Se combinan los umbrales por mínimo en las coincidencias de tiempo y posición. Al encerrar el evento de OSBD por las dos pruebas de malla con niveles desplazados, sólo resta en la referencia pagar una banda de ancho $\le 4e^{-3BH}+2T^{-1/4}$ para el máximo de malla sin redondear, además de los fallos anteriores. Por (BandaComun) todo esto cuesta en conjunto a lo sumo $e^{-bH}$ para $H$ grande. Elegimos $\epsilon$ tras fijar las constantes de los pasos anteriores. Si los tiempos distintos están separados por una constante fija no se cambia el tiempo y se usa la versión ampliada de (VariosTiempos), con el mismo argumento para el espacio.

### 4. Familias infinitas

Tomamos subfamilias numerables cuya prueba equivale en cada campo a la prueba original. Para la entrada basta densidad en $(x_i,[x_i],f_i)$ con topología discreta para el nodo. Para la prueba de salida usamos $(t_j,y_j,[y_j],m(t_j),g_j)$, con coordenadas discretas para el nodo y el entero, pidiendo además aproximar los tiempos desde la derecha, incluida la igualdad. Esto se consigue como sigue. En cada conjunto de una base numerable de las coordenadas distintas del tiempo y cada intervalo abierto racional del tiempo, en la lista allí contenida se eligen observaciones con tiempos que se aproximan al supremo de esos tiempos desde abajo y se incluye una de tiempo máximo si existe. Para cada observación a aproximar, tomando entornos que decrecen a sus coordenadas, si hay un tiempo estrictamente mayor en la porción considerada se puede elegir uno de los seleccionados mayor. En otro caso la observación tiene tiempo máximo en esa porción y también se obtiene el sentido requerido.

La equivalencia vale para la referencia por continuidad del núcleo. Para OSBD, una violación estricta en una pareja tiene acceso y persiste al aproximar con esos nodos fijos y tiempos desde arriba, por monotonía del premio a fila física fija y continuidad de la corrección de tiempo. Esto también da medibilidad. Se agotan las subfamilias mediante listas finitas incluyendo siempre el ancla y se pasa por continuidad de las probabilidades desde arriba. Así se obtiene (BarreraTemporal).

<a id="capitulo-146"></a>

## 146 · Barreras de la corriente en equilibrio

[Nota original](transiciones/equilibrio.md) · [Índice](#índice-de-la-demostración)

### 1. Ley y resultado

En las coordenadas de [cortes](#capitulo-142) se toma, independientemente de los relojes futuros, el equilibrio ordinario $\mu_{r_T}$ con ancla $h_0(0)=0$ y
$$
       r_T=r_0-\frac{2u\sigma}{\tau T^{1/3}},\qquad |u|\le U
$$
para $U$ fijo. Para $y\in\mathcal G$ sea $k=m(t)+y/\Delta_T$ y pongamos
$$
    W^T_t(y)=\frac{h_k(Tt)+r_0 k-Tt v(r_0)}{\sigma T^{1/3}}.
$$
Si $\beta$ es un browniano bilateral de varianza dos anclado en cero e independiente del paisaje, escribimos
$$
        W_t(y)=\sup_{x\in\mathbb R}
            \{\beta(x)+2u x+\mathcal L(x,0;y,t)\}.
$$
Sea $0<a<S$, $A\ge1$. Uniformemente en todas las familias deterministas de pruebas $(t_j,y_j,g_j)$ con $a\le t_j\le S$, $|y_j|\le A$, en $u$ y localmente en $r_0$,
$$
 \begin{split}
    \big|&\mathbb P\{ W^T_{t_j}([y_j])\le g_j\ \forall j\}\\
         &-\mathbb P\{ W_{t_j}(y_j)\le g_j\ \forall j\}\big|
                                \le C e^{-d(\log T)^{1/40}} .
 \end{split}
 \tag{CorrienteConjunta}
$$
Aquí $d>0$ es una constante. Con separación mínima fija positiva entre tiempos distintos se admite $1/10$ en lugar de $1/40$. Se usan redondeos de error $\le C_1\Delta_T$ con $C_1$ fijo. Se permite centrar cada altura por la media de su propia ley en la fórmula.

### 2. Entradas

La entrada de $W^T$ en $x=i\Delta_T$ es $F^T(x)=(h_i(0)+r_0 i)/(\sigma T^{1/3})$ y tiene media $2u x$. Sea $F(x)=\beta(x)+2u x$. Para cualquier $J$ fijo hay un acoplamiento tal que para algún $\kappa>0$
$$
 \mathbb E\min\left(1,\sup_{|x|\le J\log T,\ x\in\mathcal G}
                            |F^T(x)-F(x)|\right)\le C_J T^{-\kappa}.
$$
En efecto se usa (PerfilPotencia) de [perfil](manuscrito_tasas.md#capitulo-107) con $n=\lceil \tau T^{2/3}J\log T\rceil$ y la dualidad en la métrica truncada como en [entrada §2](manuscrito_aire.md#capitulo-114). El cambio de unidades cuesta $O_J(\sqrt{\log T})$ y el coeficiente browniano resultante $\sqrt{\chi(r_T)\tau}/\sigma$ difiere de $\sqrt2$ por una potencia de $T^{-1}$ por (CurvaturaPotencia) de [curvatura](manuscrito_tasas.md#capitulo-108). La pareja de entradas se guarda independiente de los relojes futuros y del paisaje.

Para $H$ grande, $H\le(\log T)^{1/10}$, $q=H^{1/3}$, las entradas satisfacen (DatoCorte) con constante $A_0$ fija y ancla cero salvo fallo $\le e^{-3H}$. Para $F$ basta la cola exponencial del máximo de un movimiento con deriva negativa a cada lado después de restar $A_0 q|x|$. Para $F^T$ es (Ventanas) de [coeficiente §2](manuscrito_equilibrio.md#capitulo-23) con deriva física proporcional a $A_0 qT^{-1/3}$ y umbral proporcional a $A_0 q^2T^{1/3}$ tras quitar la deriva acotada $2u$ de las unidades escaladas. Se elige $A_0$ suficientemente grande. Si se toma $F$ en la red por supremo en las celdas de un redondeo al más cercano, cumple la misma condición con constante ampliada.

### 3. Comparación en un corte

Para toda familia finita de pruebas basta acoplar $F^T$ y $F$ y condicionar en ellas. Mientras se cumplan las condiciones deterministas, aplicamos (BarreraTemporal) de [barrera](#capitulo-145) al dato $F^T$ sobre la red en las dos leyes, conservando las posiciones reales de salida en la referencia. La constante $A$ se amplía según las cotas anteriores y el exponente de costo se toma igual a tres. En lo que sigue sólo hay que comparar dos evoluciones por el paisaje.

Por (ModuloTiempos) basta efectuar esta comparación en una malla de $e^{O(H)}$ tiempos, con error de altura $\le e^{-9H}$ y costo $\le C e^{-3H}$ como en [barrera §3](#capitulo-145). Para tiempos separados se usa la lista original. El uso del módulo con datos de soporte infinito para una lista finita de tiempos reales y sus proyecciones se justifica agotando con sublistas finitas de la entrada que incluyan el ancla, densas en las parejas de posición y altura. Se pasa por convergencia de los máximos y apertura de la desigualdad de exceso. Se condiciona en las entradas y sólo se aplican las cotas uniformes a entradas permitidas.

En esa malla de tiempos el recorte de [cortes §3](#capitulo-142) limita las entradas de ambos ensayos a $[-Jq,Jq]$ con $J$ fijo grande, por unión a costo $\le e^{-3H}$. Al llevar cada punto de $F$ a un nodo cercano se admiten las dos cajas ampliadas una unidad, usando que toda entrada de una caja se aproxima en la otra ampliada y el máximo libre domina el restringido. El costo en altura es $\le 3T^{-\kappa'}$ salvo probabilidad $O(T^{-\kappa'})$ para algún $\kappa'>0$, por el acoplamiento de §2 con Markov, el módulo browniano a distancia $\Delta_T$ por reflexión sobre $O(T^{2/3}(1+Jq))$ intervalos, y (RedondearCorte) en las capas macroscópicas. Así los dos máximos con los umbrales restados difieren en la malla en a lo sumo ese error. Para pagar los desplazamientos de los umbrales basta (BandaComun) en la referencia con dato $F$, condicionando en la entrada y agotando como para el módulo. Tomando $H=\lfloor\epsilon(\log T)^{1/40}\rfloor$ o el análogo con $1/10$ según el caso, todo el error es $\le C e^{-H}$. Las familias infinitas se tratan como en [barrera §4](#capitulo-145), usando monotonía de las alturas físicas en la red y semicontinuidad inferior del supremo de las funciones continuas en la referencia.

Por último, la media de $W_t(y)$ es $2u y+t u^2$ por la estacionariedad y la simetría de inclinación del paisaje, con media cero sin deriva como en [referencia](manuscrito_paisaje.md#capitulo-30). Por estacionariedad de OSBD,
$$
   \mathbb E W^T_t([y])
    =\frac{Tt(v(r_T)-v(r_0))+(r_0-r_T)k}{\sigma T^{1/3}}
    = 2u y+t u^2+O(T^{-\kappa''})
$$
para algún $\kappa''>0$ por (CurvaturaPotencia) y $\tau^2=2\sigma v''(r_0)$. Las diferencias de centrado se absorben en la misma banda de la referencia aplicando el argumento anterior con umbrales traducidos. Esto prueba la versión centrada.
