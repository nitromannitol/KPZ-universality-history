# Invertir los perfiles sin suponer la reflexión de la hoja

## 1. Dos conclusiones distintas

Para el paisaje dirigido $R$ las leyes de $R(x,s;y,t)$ y $R(-x,s;-y,t)$ son iguales como campos. Se conoce esta simetría por [Dauvergne y Virág v4, proposición 14.1](https://arxiv.org/pdf/2104.08210v4#page=108). Presentamos una deducción de ella y otra vía para obtener directamente los dos sentidos de las estimaciones de contacto, sin pasar por la caracterización del campo.

**Reflexión por identificación.** Comparemos $R$ y una copia independiente reflejada en espacio. Se preservan la continuidad, la composición, la independencia en intervalos temporales de interiores disjuntos y las dos estacionariedades de [70](../prueba/70_interfaces.md). En (Par) las cajas se reflejan y el descuento es el mismo. Para (Est) se refleja también el movimiento de entrada, se conserva la ley de los incrementos y el cambio de $u$ a $-u$ preserva la corriente media $u^2$ de [73](../prueba/73_referencia.md). Para (Tubos) se usan los datos de [75](../prueba/75_tubos.md) en la lista opuesta, leyendo igualmente los incrementos reflejados en cada ventana. Se conservan las distancias entre grupos y las probabilidades de error.


Por [72, (Pares) y Entradas singulares](../prueba/72_transicion.md) se deduce que las transiciones de espigas de ambos campos coinciden. Sus acciones satisfacen las otras tres premisas de [N395 §1](identificar_espigas.md) por independencia temporal, monotonía, composición y equivariancia por constantes. Aplicando (Operadores) a la copia reflejada y leyendo espigas simples se concluye la igualdad sobre índices racionales y por continuidad en todo el dominio. La entrada de separación en N395 §6 siempre pone el contacto en el origen menor y usa [N383](dos_huecos_inversos.md) sólo hasta la primera orientación. La ley de la columna de referencia allí usa la inversión **conjunta de espacio y tiempo** de DOV, inmediata invirtiendo los movimientos y el orden de sus filas, sin requerir reflexión espacial sola. La deducción no es circular.

**Reflexión en las estimaciones.** Para el contacto a la derecha con el origen mayor vamos a probar directamente las mismas cotas que en la orientación inicial de N383 y de [N402](contacto_cuarto.md), usando sus argumentos respectivos. Esta alternativa no usa L24, (Operadores), la invariancia del horizonte múltiple ni la simetría espacial de la hoja. El núcleo es una identidad determinista para las dos listas de excesos. Se las representa simultáneamente en una sección por mínimos sucesivos en los dos intervalos adyacentes de un único ensamble.

## 2. Una partida diferente de las otras

Trabajamos con $n$ filas continuas $f_i$ nulas en cero y definidas en un intervalo que contiene los tiempos utilizados, negativos y positivos. Un camino parte de la fila $n$ y acaba en la $1$. Llamamos $V_j(\mathbf x;\mathbf y)$ al valor de $j\le n$ caminos, con partidas $x_i$ y llegadas $y_i$, en orden débil en cada lista y con $\max x_i<\min y_i$.

 La separación de filas es estricta en los interiores comunes. Se permiten saltos simultáneos y en las puntas, con la convención de [N389 §2](../lecturas/revisar_bilateral.md).

Sean $a<t$, $t>0$, y tomemos una partida en $a$ y $j-1$ en cero, reordenadas. Escribimos $V_j^a(t)$ para este valor con todas las llegadas en $t$. Sea $W$ el transformado ordenado de $f|_{[0,\infty)}$ en la ventana disponible, en la convención de [N386 §2](bilateral_finita.md), y definamos
$$
    U_j^a(t)=V_j^a(t)-V_j^0(t),\qquad
    Y_j^a(t)=W_j(t)+U_j^a(t).
$$
En esta sección aún no se centra ni se cambia de escala. Se tiene $V_j^0(t)=\sum_{i=1}^j W_i(t)$.

### 2.1. Por qué se conservan los valores múltiples

Para partidas no negativas se puede usar $W$ en vez de $f$ por [Dauvergne, Ortmann y Virág v7, proposición 4.1](https://arxiv.org/pdf/1812.00309v7#page=23), también con alguna llegada distinta. Explicitamos el argumento para evitar cualquier duda sobre los extremos coincidentes. Denotemos por $\tau_{i,k}$ el salto del camino $i$ de $k+1$ a $k$, con $\tau_{i,n}=x_i,\tau_{i,0}=y_i$. Además del orden temporal a lo largo de un camino, se exige
$$
                    \tau_{i,k-1}\le\tau_{i+1,k}.
$$
Una violación deja un tramo interior en que el camino superior tiene índice al menos $k$ y el otro a lo sumo $k$. La recíproca se obtiene eligiendo el índice del inferior en un intervalo de solapamiento incorrecto y usando continuidad por la derecha en los interiores.


Fijemos todos los saltos salvo los de nivel $k$ y llamemos $u_i=\tau_{i,k+1}$, $v_i=\tau_{i,k-1}$. Las restricciones dejan para el salto libre de $i$ el intervalo
$$
             [l_i,r_i]=[\max(u_i,v_{i-1}),\min(v_i,u_{i+1})],
$$
omitiendo índices inexistentes. Estos intervalos se usan en producto. Una operación de dos filas de DOV (17) cambia $f_k,f_{k+1}$ a $f_k-m,f_{k+1}+m$, con $g=f_k-f_{k+1}$ y $m(b)=\min_{[0,b]}g$. Antes de la operación, la contribución óptima de esas dos filas al camino $i$ es $f_k(v_i)-f_{k+1}(u_i)-\min_{[l_i,r_i]}g$. Como
$$
             \min_{[l,r]}(g-2m)=\min_{[l,r]}g-m(l)-m(r),
$$
el cambio total es $\sum_i(m(l_i)+m(r_i)-m(u_i)-m(v_i))=0$. En la identidad del mínimo, si $m$ disminuye basta el primer contacto con $m(l)$ y la desigualdad $g-2m\ge-m\ge-m(l)$. Si no disminuye la identidad es directa. Para la suma, cada par $v_i,u_{i+1}$ se reordena en $r_i,l_{i+1}$.

El barrido que da $W$ es una composición de esas operaciones, como se verificó en N389 §2. La prueba anterior vale con partidas o llegadas distintas sin cambios. En particular, para todas las partidas en cero y llegadas en $t$, cada camino de rango $i$ en $W$ aporta a lo sumo $W_i(t)$ porque sus saltos hacia filas de índice menor que $i$ han de quedar para el final y los anteriores sólo descuentan huecos. Basta ocupar la fila $i$ en todo el interior para alcanzar el valor.


### 2.2. Los dos máximos corridos

Si $a>0$, en $W$ los primeros $j-1$ caminos pueden ocupar sus filas y el último está debajo de ellas. Ninguna otra elección permite al último pasar por una fila de índice $<j$ antes del final. Así
$$
               Y_j^a(t)=W[(a,n)\to(t,j)] .
$$
Si $a<0$, sea $p_b$ el premio de $(a,n)$ a $(0,b)$ en $f$. Al cortar en cero, para el camino superior se elige $b\le n-j+1$ y los otros $j-1$ se pueden iniciar en $n-j+2,\ldots,n$ respectivamente, usando saltos inmediatos desde la fila $n$. Para el mayorante se usa que esas últimas son las mayores filas posibles al comienzo del intervalo abierto. Se toma $b$ igual al primer índice interior del superior, completando sus saltos en cero. Para el minorante se concatenan los caminos. Con $d_B$ de N386 §2, resulta
$$
    V_j^a(t)=\max_{1\le b\le n-j+1}
                     \{p_b+d_{(b,n-j+2,\ldots,n)}(t)\}.
$$
Por la expansión positiva de $N_j$ de N386 §3 y (Consecutivos) queda precisamente $U_j^a=m_j$ de esa sección.

Por tanto, si el intervalo se recorre hacia delante para $a>0$ y hacia atrás para $a<0$, con puntas $d,e$ en ese orden de lectura, se tiene para $j<n$
$$
 U_j^a(e)=\max\left(U_j^a(d),
             \max_{[d,e]_{\rm rec}}(U_{j+1}^a-W_j+W_{j+1})\right).
                    \tag{Ambos sentidos}
$$
En el primer caso se fija el último salto. En el segundo se aplica (Lectura inversa) con extremo $d$. En cada sentido $U_n^a$ es constante.


### 2.3. Una sola sección para los dos lados

Para un mismo $t$ invertimos las filas mediante
$$
             f_i^*(u)=f_{n+1-i}(t)-f_{n+1-i}(t-u),
             \qquad u\ge0
$$
en la extensión que haga falta. Escribimos $W^*$ para su transformado ordenado y $g_k^*=W_k^*-W_{k+1}^*$. Por inversión de tiempo, índices de las filas y orden de los caminos se conservan los premios múltiples. En particular $W_i^*(t)=W_i(t)$ para cada $i$ por resta de sumas parciales. Para $l\ge1$ ponemos
$$
 \begin{aligned}
       B_l^a(t)&=\min\sum_{k=1}^l g_k^*(v_k),\qquad B_0^a(t)=0,\\
   &t-a\le v_1\le\cdots\le v_l\le t\quad &&(a>0),\\
   &t-a\ge v_1\ge\cdots\ge v_l\ge t\quad &&(a<0).
 \end{aligned}
$$
El mínimo usa el dominio correspondiente. Entonces
$$
       Y_j^a(t)=W_1^*(t-a)-B_{j-1}^a(t),\qquad
       Y_j^a(t)-Y_{j+1}^a(t)\ge\min_{[t-a,t]_{\rm rec}} g_j^* .
                   \tag{Una sección bilateral}
$$
La identidad vale para $j\le n$ y la desigualdad para $j<n$.


En efecto, después de invertir se tienen todas las partidas en cero, una llegada en $t-a$ y las demás en $t$. Trabajamos en $W^*$ por §2.1.

* Para $a>0$ acaba primero el camino superior, con premio a lo sumo $W_1^*(t-a)$. El de rango $k+1$ debe esperar hasta $t-a$ para saltar a $k$ y sólo puede pasar por índices menores en el extremo final. Sea $v_k$ el salto a $k$. Por separación se cumple $v_k\le v_{k+1}$. El premio es a lo sumo $W_k^*(t)-g_k^*(v_k)$ porque cualquier salto anterior de índice mayor descuenta otro hueco no negativo. Se alcanza la suma dejando cada camino en su fila inicial de rango hasta su único salto indicado, o hasta el final para el primero, y completando instantáneamente en los extremos.
* Para $a<0$ acaban primero los $j-1$ caminos superiores. Cada uno tiene premio a lo sumo $W_i^*(t)$ para su rango $i$. El de rango $j$ sólo puede empezar a saltar de $j$ hacia arriba en $t$ o más tarde. Sus saltos indicados son $v_{j-1}\le\cdots\le v_1$. Su premio es a lo sumo $W_1^*(t-a)-\sum_{k<j}g_k^*(v_k)$. De nuevo se alcanzan los máximos ocupando las filas de los rangos hasta los saltos obligados y ejecutando éstos en el orden dado.

En ambos casos restamos $\sum_{i<j}W_i(t)$ para obtener la identidad. En la diferencia de mínimos $B_j^a-B_{j-1}^a$ se retiene el último costo y se minoran los anteriores por su mínimo. El mismo $W^*$ sirve simultáneamente para todos los $a$ de una lista, sin separar los lados en ambientes independientes.


### 2.4. Oscilaciones sin leer las líneas profundas

Para $t<t'$ a la derecha de todos los orígenes y $\mathbf x\le\mathbf x'$ coordenada a coordenada se tiene
$$
 \Delta_{[t,t']}V_j(\mathbf x;\cdot)
         \le \Delta_{[t,t']}V_j(\mathbf x';\cdot),
$$
con todas las llegadas iguales al argumento. Tomemos familias óptimas para $(\mathbf x;t')$ y $(\mathbf x';t)$. El mínimo y el máximo coordenada a coordenada de sus matrices de tiempos de salto son admisibles para $(\mathbf x;t)$ y $(\mathbf x';t')$, por las desigualdades de §2.1. Se conserva la suma de los premios porque cada término se evalúa en una sola coordenada y se usaron sus dos valores. Esto demuestra la comparación.

En particular entre las dos listas constantes, una de $j$ ceros y otra de $j$ copias de $a$, queda la lista mixta. Si $W^{(a)}$ denota el ordenamiento de los movimientos reiniciados en $a$, para un intervalo $I$ a la derecha de las partidas se obtiene
$$
     \operatorname{osc}_I U_j^a\le
       \left|\Delta_I\sum_{i\le j}\{W_i^{(a)}(\cdot-a)-W_i\}\right|.
                     \tag{Entre listas}
$$
El sentido del incremento depende del signo de $a$. Usamos la monotonía para identificar oscilación con incremento absoluto.


## 3. Aplicación a los excesos antes de pasar al límite

Fijemos la duración $s>0$, un origen base $x_0$ y otro $x\ne x_0$. Pongamos
$$
      \xi=(x-x_0)s^{-2/3},\qquad y=(u-x_0)s^{-2/3},\quad
      a=2\xi n^{-1/3},\quad t=1+2y n^{-1/3}.
$$
Tomamos para $f_i$ movimientos brownianos bilaterales de varianza uno, independientes. Ahora las líneas físicas y los máximos corridos físicos son
$$
 \begin{aligned}
     A_j(u)&=s^{1/3} n^{1/6}(W_j(t)-2\sqrt n-2y n^{1/6}),\\
     \widetilde U_j^x(u)&=s^{1/3}\big(n^{1/6}U_j^a(t)+2\xi n^{1/3}\big).
 \end{aligned}
$$
La suma $A_1+\widetilde U_1^x$ es el perfil finito desde $x$, en las unidades de [N386 §5](bilateral_finita.md). Para cada lista finita fija se tienen simultáneamente la convergencia conjunta de los perfiles de primera línea a la ley de la hoja y, por separado, la de cada ensamble alineado a las líneas de Airy.

Por (Entre listas) y la convergencia en compactos de los dos ensambles alineados, las mismas cotas de oscilación que en N402 §3.2, salvo agrandar $\Lambda$ por un factor fijo para una lista e índices fijos, sirven para $\widetilde U_j^x$. En efecto el miembro derecho reescalado se controla por las oscilaciones de $2j$ líneas parabólicas reescaladas, pues las dos correcciones afines tienen idéntico coeficiente de $u$. Se usan (Incrementos libres) y la unión, sin afirmar independencia entre ensambles.


La cantidad
$$
  D_j^x(u)=A_j(u)-A_{j+1}(u)
                +\widetilde U_j^x(u)-\widetilde U_{j+1}^x(u)
$$
es $s^{1/3} n^{1/6}$ por la diferencia de dos $Y$ en (Una sección bilateral). Para un $u$ determinista y $j=1,2$ sirve exactamente la estimación (En una sección) de N402 §3.1, con el parámetro geométrico de esa nota. En ambos casos la longitud del tramo invertido en coordenadas de Airy es $|\xi|$. El proceso $f^*$ tiene la ley de los movimientos originales desde tiempo cero, también más allá de $t$ cuando $a<0$. Se puede aplicar [N383 §2](dos_huecos_inversos.md) en los dos huecos del mismo ensamble. No se condiciona el ensamble invertido en nada para esta estimación.

### 3.1. Datos para el remuestreo a tamaño finito

Para $x<x_0$ la lectura hacia atrás necesita las condiciones terminales. Fijemos $T$ a la derecha de todos los tramos, en la coordenada de los movimientos, y $T_0>0$ a la izquierda de las ventanas de remuestreo y a la derecha de todos los $a$ positivos. Además de las líneas $W$ en $[T_0,T]$ damos los vectores $p$ de todos los orígenes negativos relativos y el patrón $\mathcal P(T)$ de N386 §2. Dado el camino de $W$, la ley del patrón sólo depende de $W(T)$ por (Patrón condicional) de N386 §4. Con $p$, independiente de toda la parte de tiempos no negativos de $f$, se conserva esa suficiencia para la ley conjunta de los datos añadidos.


Así, si dejamos sin revelar los interiores de las primeras $k$ líneas en subintervalos de $[T_0,T]$, manteniendo todas las puntas, la ley allí se conserva al revelar $p,\mathcal P(T)$. En efecto, al integrar un test acotado de los datos añadidos dado el camino completo, el factor resultante es medible ya en el exterior. Para $k=1,2$ se conservan por tanto los puentes independientes condicionados al orden sobre la curva $k+1$ de [N361 §2](trasladar_hoja.md), con los pares de puentes remuestreados conjuntamente para $k=2$. Se pueden mantener también las líneas anteriores a $T_0$ en la medida necesaria para leer el lado positivo.

Como $m_j(T)$ se obtiene de $p,\mathcal P(T)$, la actualización (Ambos sentidos) hacia atrás recupera $U_j^a$ hasta cualquier corte en ese sentido, usando sólo las líneas desde $j$ hacia abajo entre $T$ y el corte. Cuando se eleva la línea primera en un tramo de ese pasado y se mantienen los datos terminales, $U_1^a$ en el corte sólo puede bajar y $U_2^a$ queda fijo. Si se elevan líneas después del corte en el sentido de lectura, su valor en el corte no cambia. Aquí los valores se calculan con la versión explícita por máximos de §2.2, monótona en toda la fibra de los puentes.

### 3.2. Segundo sentido del contacto

Para $x<x_0$ usemos la variable espacial $-u$ en lugar de $u$. La convergencia finita de $(A_1,A_1+\widetilde U_1^x)$ da el contacto con el perfil de $x_0$ y la variación de la diferencia de ambos perfiles en la celda cuyo extremo derecho en la variable original es el centro de contacto. En el recorrido inverso la diferencia desde $x$ respecto de $x_0$ es no decreciente. En concreto, en la celda original $[z-q,z]$ la variación buscada es

$$
      \Delta_{[z-q,z]}(H_{x_0}-H_x)>0,\qquad
      H_v(u)=R(v,0;u,s).
$$
Por §3.1 vale (Dos tramos) de N402 en la variable invertida. Las pendientes de las cuerdas cambian de signo, lo que no altera sus cotas en módulo, ni la varianza ni la densidad de puente. (Columna) se aplica en sus dos mitades intercambiando los signos, pues ya es una cota simultánea. A la sección en que terminan los dos aumentos se aplica §3. En el caso de dos huecos grandes se conserva $D_{\rm pas}$ creciente en la primera línea libre de los dos tramos por §3.1. En los casos que usan una ventana grande se la lee asimismo en sentido inverso y las pruebas siguen siendo de orden en los incrementos de movimientos con deriva de cuerda en el mayorante. La probabilidad de aceptación es la misma para cada exterior y su reflejo. Esto da (Cuarto orden) en esa orientación con los mismos parámetros y la misma prueba. Idénticas sustituciones en N383 §§3–5, sin utilizar N402, dan (Separación por huecos) en esa orientación.

Se puede así elegir entre una deducción por caracterización y una por inversión de caminos. En la segunda se obtiene además (Una sección bilateral), útil aunque no se conozca la ley del campo a partir de las transiciones de espigas.

