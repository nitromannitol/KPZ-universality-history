# Revisión independiente de [102] y de las correcciones de [97]

**13 de diciembre de 2026. Dictamen.** La separación de [102, §1](102_separacion_en_franjas_cortas.md) es válida con las potencias indicadas, para una caja determinista y simultáneamente para todas las cadenas y todos sus cortes compatibles. Hay una salvedad de publicación en las fuentes. Dos signos en DOV hacen imposible usar literalmente su definición inicial de caminos y su aproximación browniana. Doy las referencias precisas que evitan los dos problemas y verifico la isometría necesaria directamente. Los ajustes en [97] resuelven las dos objeciones, incluido el uso del test en [99, §5].

## 1. Convenciones y alcance de la isometría

Para la fila física $k$ de [102] se usa la línea de índice $d+1-k$ en DOV. Tras trasladar $a$ a cero y restar a cada movimiento su valor en $a$, las entradas son no negativas. La [Proposición 4.1 de Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309#page=23) trata entradas en la línea $d$ y salidas en la $1$ para pares admisibles de listas ordenadas. No exige igualdad de los tiempos de salida. El punto delicado para [102, (2)] es la admisibilidad de la **entrada repetida**.

En [DOV, §2.1, p. 11](https://arxiv.org/pdf/1812.00309#page=11) se imprime $\pi(x)\ge\ell$ para un camino no creciente y continuo a derecha desde la línea $\ell$ (aquí $\ell$ es la etiqueta de DOV). Para $\ell=d$ obligaría a empezar en $d$ y permanecer allí un tiempo positivo. Dos caminos con la misma entrada violarían el orden estricto en el interior. Eximir del orden el punto inicial por sí solo no lo soluciona. La lectura coherente con los tiempos de salto y con las [listas repetidas de §§2.1–2.2](https://arxiv.org/pdf/1812.00309#page=13) es $\pi(x-)=\ell$, $\pi(x)\le\ell$, admitiendo saltos en el instante de entrada.

Para una referencia sin esa ambigüedad sirven [Dauvergne, Nica y Virág, §§2.1–2.2](https://arxiv.org/pdf/2106.09836#page=8), la [definición de isometría del §3](https://arxiv.org/pdf/2106.09836#page=11) y su [Definición 3.11 y Proposición 3.12, (i), (iii), (iv)](https://arxiv.org/pdf/2106.09836#page=15). Con los extremos ordenados, el orden débil de los caminos equivale a $u_{1,k}\le u_{2,k}$, mirando las filas físicas $k$ y $k+1$ y usando monotonía para las demás. En la misma fila $k$, los dos intervalos así ordenados se solapan con longitud positiva exactamente si $u_{1,k}>u_{2,k-1}$. De ahí la disjunción esencial de esa referencia. Los contactos finitos aportan peso cero en líneas continuas, de modo que pesar la unión da la suma. Esto incluye intervalos nulos.

## 2. Comprobación directa del máximo doble

El conjunto admisible de cortes es compacto. Para $d\ge2$ y las puntas del §2 de [102] se puede hacer subir la primera trayectoria a la última fila desde su entrada y la segunda a la penúltima, retrasando el último salto de ésta hasta la salida. En (1), los mínimos y máximos coordenados preservan cada desigualdad entre coordenadas y dan las puntas correctas. En cada extremo de cada intervalo de fila se permutan los dos valores evaluados, de modo que la suma de los pesos se conserva. Los términos afines en las duraciones se cancelan.

Para comprobar la isometría basta examinar dos líneas adyacentes $f$ superior y $g$ inferior, ancladas en cero. Pongamos $h=g-f$, $M(t)=\max_{[0,t]}h$. La transformación de Pitman reemplaza $(f,g)$ por $(f+M,g-M)$. El máximo escalar en las dos líneas es
$$
       F(x,y)=f(y)-g(x)+\max_{[x,y]}h.
$$
Queda invariante porque
$$
       \max_{[x,y]}(h-2M)=\max_{[x,y]} h-M(x)-M(y).
$$
Si $M(x)=M(y)$ es inmediato. Si $M(x)<M(y)$, el lado izquierdo vale $-M(x)$ por el primer contacto con el nivel $M(x)$ desde $x$, usando continuidad.

Fijemos todos los cortes exteriores a las dos líneas. Sean $x_1\le x_2$ los tiempos de entrada en ellas e $y_1\le y_2$ los de salida. Para $y_1\le x_2$ los dos máximos escalares se suman. Para $x_2\le y_1$, los saltos internos deben ocurrir respectivamente en $[x_1,x_2]$ y $[y_1,y_2]$. En el medio se recorren ambas líneas completas. El máximo conjunto es
$$
 F(x_1,x_2)+(f+g)(y_1)-(f+g)(x_2)+F(y_1,y_2).
$$
Ambas fórmulas son invariantes y cubren las igualdades. Las otras restricciones afectan únicamente a los cortes fijados. Optimizar en éstos prueba la isometría para una operación y luego para el producto de la Definición 3.11.

En las líneas ordenadas $Z_1\ge\cdots\ge Z_d$ del producto, trasladando de nuevo a $a$, el peso de un camino desde $a$ hasta $y$ es
$$
            Z_1(y)-\sum_{r=1}^{d-1}(Z_r-Z_{r+1})(\tau_r)
$$
por telescopía, con $\tau_r$ el salto a la línea $r$ desde $r+1$. Los saltos múltiples cuentan todas sus brechas. En la segunda trayectoria $\tau_1=u_{2,d-1}\ge y_1$. La pérdida mínima de la pareja es entonces $\min_{[y_1,y_2]}(Z_1-Z_2)$, alcanzada subiendo inmediatamente a las líneas $1,2$ y dando el salto restante en un minimizador. Para $y_1=y_2=y$ resulta $P_2=Z_1(y)+Z_2(y)$. El escalar vale $Z_1(y)$ por el salto inicial completo. Queda probado (2).

## 3. Ley del conjunto de líneas y condicionamiento correcto

En [DOV, §2.3, p. 14](https://arxiv.org/pdf/1812.00309#page=14) los datos $B^i_\epsilon(0)=i\epsilon$ son crecientes y se exige orden decreciente. Por continuidad esa condición es imposible incluso en el intervalo abierto para $d\ge2$. Los dos desajustes de signo también se encuentran en la [versión publicada, §§2.1 y 2.3](https://archive.intlpress.com/site/pub/files/_fulltext/journals/acta/2022/0229/0002/ACTA-2022-0229-0002-a001.pdf#page=12).

Se obtiene directamente la ley usada de [28, §1](28_suavizado_browniano.md) por [Biane, Bougerol y O’Connell, Definición 2.1](https://arxiv.org/pdf/math/0403171#page=3) y su [Teorema 5.6](https://arxiv.org/pdf/math/0403171#page=25). Para $\alpha=e_i-e_{i+1}$ su operación es la del §2 anterior. El producto de bloques $(\sigma_m\cdots\sigma_{d-1})$ con $m=d-1,\ldots,1$ en ese orden de escritura es una palabra reducida para la inversión total, pues invierte el orden en $d(d-1)/2$ transposiciones adyacentes. Se puede proyectar al hiperplano de suma cero y restituir después el browniano diagonal independiente que las operaciones conservan.

Con $h(z)=\prod_{i<j}(z_i-z_j)$ en la cámara decreciente, el núcleo en el interior es, por [§5.1, (5.1)–(5.2)](https://arxiv.org/pdf/math/0403171#page=21),
$$
   q_t(x,y)=\frac{h(y)}{h(x)}\det[p_t(x_i,y_j)]_{i,j=1}^d ,
$$
donde $p_t$ es el núcleo normal de varianza $t$. Al tender $x$ a cero se extraen los factores gaussianos. En el determinante de exponenciales, los primeros grados distintos $0,\ldots,d-1$ dan el producto de los dos Vandermondes por una constante dependiente de $t,d$. Los términos posteriores, tras dividir por $h(x)$, se anulan en cero por alternancia y analiticidad. Así la densidad de entrada a tiempo $t>0$ es proporcional a $h(y)^2\exp(-\sum_i y_i^2/(2t))$, con la normalización de [76, §2](76_traslacion_de_la_hoja.md) y [81, (1)](81_conteo_y_brechas_gue.md).

En un intervalo determinista de extremos positivos las puntas son estrictas casi seguramente. Fijadas las dos puntas y el exterior, los factores de Doob se cancelan y quedan puentes de varianza por unidad uno condicionados a no chocar. Fijando las líneas inferiores quedan los primeros $k$ puentes condicionados al orden y al piso $Z_{k+1}$, con el piso ausente si $k=d$. La condición sobre los primeros $k$ tiene probabilidad positiva para los datos pertinentes por continuidad, separación de las puntas y soporte de los puentes.

Antes de esa condición, $S_k$ es un puente de varianza por unidad $k$ independiente de todas las diferencias $D_r=Z_r-Z_{r+1}$, $r<k$, por covarianzas gaussianas nulas. Dadas las diferencias, el orden está decidido y el piso exige
$$
             S_k> kZ_{k+1}+\sum_{r<k}rD_r .
$$
Al fijar el valor de $S_k$ en un punto interior, aumentar ese valor eleva las medias de los dos subpuentes sin cambiar sus fluctuaciones centradas. La probabilidad del piso es por tanto un peso creciente del valor interior. La cola inferior bajo ese peso está acotada por la cola normal sin él, por la covarianza no positiva con el indicador de una semirrecta inferior. Se integra en la ley efectiva de las diferencias, que sólo carga datos con aceptación positiva. La cota es uniforme incluso para una aceptación arbitrariamente pequeña.

## 4. Oscilación uniforme de [102, (3)]

Escribamos $Q=P_p-\mu\sum_i(y_i-x_i)$. Para $\mathbf x$ fija, por (1) la diferencia $Q(\mathbf x,\mathbf y)-Q(\mathbf a,\mathbf y)$ es creciente en $\mathbf y$ para el orden coordenado. Basta ensayarla en las salidas constantes $c=a+v,a+v+4W$. Con esos finales usamos
$$
 \widehat B_k(s)=B_{d+1-k}(c)-B_{d+1-k}(c-s),\qquad
 \widehat u_{i,k}=c-u_{p+1-i,d-k}.
$$
Son movimientos estándar independientes por fila. Se conservan las diferencias de valores, el orden y la separación de cortes. La entrada es común y las salidas son $c-x_p,\ldots,c-x_1$. Para la diferencia restante en $\mathbf y$ se usa la entrada común $a$. Son tres orígenes deterministas y basta la unión de sus estimaciones. Todas las ventanas relativas quedan en $[v-4W,v+4W]$ y el movimiento se puede prolongar a ambos lados con incrementos independientes.

Uniformemente para $d\asymp H/N$, $v\asymp d\ell$,
$$
   w_d/v\asymp d^{-1/3},\qquad W/w_d\asymp N^{2/3}\ell^{-1/400},
   \qquad \sqrt v\,d^{-1/6}\asymp s_d .
$$
Las ventanas ampliadas en $2w_d$ quedan a tiempos positivos comparables con $v$. Para $U=\Lambda^2$ se tiene $U\le d^{2/3}$ y $\lfloor cU^{3/2}\rfloor\ge2$ eventualmente. El error de [81, (1)] para las dos líneas es $O(e^{-c\Lambda^3})$ en cada tiempo de la malla, incluidos los trasladados por $\pm w_d$ aunque no sean enteros. Hay sólo una cantidad polinómica. El error de la tangente a $2\sqrt{dt}$ es $O(\sqrt d\,w_d^2/v^{3/2})=O(s_d)$. Resulta $|S_k(t)-k\mu t-k\sqrt{dv}|\le K s_d$ en esos puntos.

Si $z<z'$ distan $u$, cada puente ensayado en [102, §3] tiene en el punto requerido varianza libre $kuw_d/(u+w_d)\le ku$. Aplicando el §3 de este informe, en $[z,z'+w_d]$ obtenemos la cota inferior en $z'$ y en $[z-w_d,z']$ la cota inferior en $z$. Para $G(t)=S_k(t)-k\mu t$, la primera da
$$
      G(z')-G(z)\ge \frac{u}{u+w_d}(G(z'+w_d)-G(z))-K\sqrt u .
$$
La segunda da la misma desigualdad intercambiando $z,z'$ y reemplazando $z'+w_d$ por $z-w_d$. Se intersecan después las cotas puntuales, sin condicionar los puentes en ellas. Resulta
$$
      |G(z')-G(z)|\le K\sqrt u+K s_d\,u/(u+w_d)
                                      \le K'\sqrt W
$$
si $u\le4W+2$, por $s_d^2=w_d$ y $W=o(w_d)$. La unión en los pares es polinómica.

Para $0<s<t$ con $t-s\le1$, acortar al tiempo $s$ toma el mínimo con $s$ en todos los cortes. En el sentido opuesto, con dos caminos de salida común $s$ se tiene $u_{1,d}=u_{2,d-1}=u_{2,d}=s$. Basta cambiar esos tres valores a $t$. Sólo se agregan incrementos en las filas físicas $d,d-1$. El caso escalar prolonga la última fila. La pérdida en cada comparación está acotada por $2d$ veces la máxima oscilación en una unidad, que por reflexión en intervalos de longitud dos y unión polinómica da en total $O(Kd)=o(\sqrt W)$. La corrección afín adicional es $\le2\mu$. Por (2) se controlan así $S_1,S_2$ en continuo y por diferencia $Z_2$. La oscilación de la brecha acota la variación de cualquier mínimo en (2) sobre subintervalos de la ventana. Esto verifica (3) incluyendo las coincidencias.

## 5. Empalmes, pesos y probabilidad en una pieza

Hay casi seguramente a lo sumo una marca por tiempo en toda la caja. Quitando las elegidas en cualquiera de los cuatro extremos se pierden a lo sumo cuatro en total por disjunción. Se completan etiquetas no decrecientes en cada intervalo original, cambiando entre marcas y permitiendo saltos en las puntas. En el solapamiento, si las etiquetas ordenadas son $l\le r$, las nuevas son $(l,r)$ para $l<r$, $(l,l+1)$ para $l=r<d$ y $(d-1,d)$ para $l=r=d$. Ambas son no decrecientes por las expresiones con mínimos y máximos de [102, §4]. Contienen cada etiqueta ocupada, suficiente porque una marca sólo debe rescatarse una vez.

La trayectoria en la fila más alta es la que entra y sale primero. Al aparecer el segundo camino, la alta es al menos la etiqueta anterior del primero. Cuando sale el primero, la baja se enlaza a la única trayectoria original que subsiste, cuyo valor es al menos el de la baja. Esto cubre incluso la inversión del orden de salida respecto del de entrada. Si las entradas o salidas coinciden se omite el tramo individual vacío. Si $u_{1,k}>u_{2,k-1}$, un punto sin saltos entre esos tiempos estaría en el solapamiento con la alta en fila $\le k$ y la baja en fila $\ge k$, imposible. Los cambios instantáneos simultáneos son admisibles. Ningún empalme requiere una marca eliminada.

En un intervalo determinista que incluye las ventanas, [71, (1)](71_acoplamiento_diadico.md) se aplica a todas las filas, puntas y convenciones simultáneamente. Para el libre escalar el máximo de cuentas en intervalos cerrados de una partición es exacto por compatibilidad y ausencia de marcas simultáneas. Por tanto difiere de la duración más $P_1$ en a lo sumo $Kd$. Para el doble basta la cota superior de la suma de cuentas de la nueva pareja por la duración total más $P_2+Kd$. Incluso contar dos veces alguna marca adicional en un contacto no perjudica esa cota. Con $\mathbf x^\uparrow,\mathbf y^\uparrow$ ordenadas por separado se sigue
$$
    \sum_{\rho=1}^2 P_1(x_\rho,y_\rho)
       -P_2(\mathbf x^\uparrow,\mathbf y^\uparrow)
                   \le 2B_0+4+Kd.
$$
En (3) vuelven a cancelarse las duraciones por la ordenación. El lado izquierdo queda a distancia $\le K\sqrt W$ de la brecha a la salida común. Como $\sqrt W/D\asymp\ell^{1/480}$ y $B_0/D=\ell^{1/4000}$, la brecha debe ser $\le K'\sqrt W$.

En unidades GUE la tolerancia es $\delta=K'\sqrt W/(\sqrt v\,d^{-1/6})\asymp K'\sqrt{W/w_d}=o(1)$. Por [81, (1)] la probabilidad se acota por $CU^3\delta^3+Ce^{-cU^{3/2}}$ más los errores del acoplamiento y la oscilación. Queda (4) con un factor polilogarítmico. Es una probabilidad de existencia **en la ley original de Poisson** para ventanas deterministas. Las posibles listas de marcas elegidas y los órdenes relativos de los cuatro tiempos, incluidas igualdades con marcas y con las fronteras, dan una descripción medible finita a cuentas fijadas.

## 6. Duraciones, conteo y uso de la separación

La restricción a cualquier banda de filas de una cadena de déficit $\le B_0$ tiene déficit local $\le B_0$ frente al libre entre sus propios tiempos de corte. Un reemplazo más ventajoso se empalmaría en filas disjuntas y los tiempos comunes de frontera no producen coincidencias de marcas. Esto vale simultáneamente para cortes en las marcas.

El rango $d\asymp H/N$ puede quedar debajo del enunciado de [98, (1)](98_incrementos_en_dos_direcciones.md). Su prueba del §2 sí se aplica. Con [90, (2)](90_costo_de_visitar_todas_las_filas.md) para todas las duraciones en la cota superior y con el tramo padre de pendiente comparable en la inferior, el descenso geométrico desde $m$ deja error acumulado en las raíces de las razones a lo sumo
$$
     K(d^{-1/3}+\ell^{-1/60})+C\sqrt{B_0/(dD)}=O(Kd^{-1/3})=o(1).
$$
En efecto $\ell^{-1/60}d^{1/3}\to0$ y $\ell^{1/8000}d^{-1/6}\to0$. Cada producto parcial mantiene al padre en el dominio $[\ell/4,4\ell]$, empezando en $\ell$. Se obtiene $|v_d-d\ell|\le K\ell d^{2/3}$ con fallo de potencia arbitraria uniforme en la caja del enunciado.

Tomemos celdas de índice $r_j=\lfloor t_j/W\rfloor$ para los cortes de la primera cadena. Si en cada frontera la distancia es $<W$, ambas cadenas cortan en $[(r_j-1)W,(r_j+3)W]$. En la pieza de altura $d_j$, la distancia $v=(r_j-r_{j-1})W$ de los comienzos de ventanas difiere de $d_j\ell$ en a lo sumo $K\ell d_j^{2/3}+W$. Por tanto $v\asymp d_j\ell$ y $v>4W$ para $\ell$ grande. Esto cubre las puntas $0,T$ extendiendo los relojes independientemente fuera de la caja, pues los extremos testigos siguen dentro de ella. Hay a lo sumo $K\ell H^{2/3}/W=K\ell^{1/400}$ opciones por paso.

Para una lista determinista permitida se exige sólo el evento local de cada pieza. Quitadas las condiciones de regularidad global, esos eventos son independientes por filas, aunque sus ventanas temporales se solapen. Los errores de acoplamiento ya se incluyeron en la probabilidad individual. Por (4) cada factor cuesta a lo sumo $K N\ell^{-3/800}$. Absorbiendo $N$ en $K$, el fallo total se acota por el del descenso más
$$
     m(1+T/W)\,(K\ell^{-1/800})^N .
$$
El prefactor es polinómico y $N=\lceil\Lambda\rceil$ da decaimiento más rápido que toda potencia. La unión se hace para una partición prefijada por grupo, admitiendo que la frontera testigo dependa del ambiente.

Para el uso en [103, §4](103_ahorro_colectivo_y_coeficiente_de_la_forma.md), se tiene $b=D\ell^{1/5000}<B_0$. En el acierto de viabilidad y en $L-V\le b$ ambas cadenas testigos tienen déficit $\le b$. Con $r=i+1$ en la región de [99], $r\in\mathcal I$ y las fronteras tras $f$ filas de los dos grupos del §3 satisfacen $|f-r|\ge H/4$ y $2\ell^{1/4}\le f\le m-2\ell^{1/4}$, pues $\eta m/4\gg 2H+2\ell^{1/4}$. Cada corte da $M\ge L-b$ en [100, §1](100_listas_de_cortes_y_casi_empates.md), de modo que la frontera separada da precisamente $A_f(b)$ de [101, (2)](101_remuestreo_de_bandas_de_omision.md). Se puede tomar la unión sobre las $2(N+1)$ fronteras deterministas por $r$. La cota conjunta con $O_r$ procede de [101].

## 7. Correcciones en [97] y alcance en [99]

Verifiqué en la versión actual de [97, §§2 y 4](97_llegadas_de_la_canonica_y_datos_exteriores.md) las dos modificaciones señaladas en la [revisión anterior](revision_97.md).

* Con $W_{i,2}$ se tiene $M_i=X_i+Y_j$. De cada suma de las dos direcciones se quita una cantidad de $[0,40R]$, pues cada perfil pierde a lo sumo $20R$. También el máximo exterior pierde una cantidad en ese intervalo. El primer margen queda $>960R$, suficiente para (5). Las comparaciones de una sola dirección siguen perdiendo a lo sumo $20R$.
* El piso cero en $c=\max(0,\min(k,m_R^-,1+m_R^+))$ da $0\le c\le k$ en toda llegada. En la ley armónica y en las llegadas buenas, la supervivencia de cada lectura garantiza mínimos no negativos. El costo físico en las buenas y la constante $\kappa$ quedan intactos.

La región determinista de [99, §1](99_masa_de_los_dos_empates.md) está contenida en la de [97]. En [99, §5] basta ahora pagar $C kq\ell^{-1/100}=o(q\ell^{-1/1000})$ para retirar las malas del test de [97, (3)]. La masa sin test y el conteo de omisiones no cambian. Concluyo que ambas objeciones están resueltas sin cambiar los exponentes ni la suma sobre las llegadas buenas.
