# Leyes límites y equilibrio en las unidades del reloj

**14 de diciembre de 2026. Objetivo B.** Completamos las hipótesis del lado candidato para el criterio de comparación de los campos continuos de la otra línea. Usamos sólo la curvatura a radio comparable con el inverso de la escala de alturas y la ley estacionaria ordinaria para un precio a la vez. En los tubos basta retener un intervalo inicial mucho menor que el radio del tubo.

## 1. Leyes y propiedades a demostrar

Sea $A$ el límite en ley de las interpolaciones de [288, (1)] sobre una subsucesión determinista con
$$
              M,T\to\infty,\qquad p\to-1.
$$
En particular sirve $p=p_M=r(M^{-2})/M$, con $C_M(p_M)=1$. Trabajamos en $C_{\rm loc}(\mathcal D)$ con convergencia uniforme en compactos y con el convenio de [288] para los crudos. Se tiene lo siguiente.

1. La ley es invariante por traslaciones en espacio y tiempo. Las restricciones a intervalos temporales de interiores disjuntos son conjuntamente independientes. Casi seguramente, a la vez para todos los extremos y cortes con $s<u<t$,
$$
     A(x,s;y,t)=\max_z\{A(x,s;z,u)+A(z,u;y,t)\}.                   \tag{1}
$$
2. Para cada $d>0$, con $P=d^{-1/3}A(d^{2/3}\cdot,d\cdot;d^{2/3}\cdot,d\cdot)$ y $Q=P(\cdot,0;\cdot,1)$, para $a,b\in\mathbb R$,
$$
    \left\|\sup_{[a,a+1]\times[b,b+1]} |Q(x;y)+(x-y)^2|\right\|_q
                            \le C_q\qquad (1\le q<\infty).         \tag{2}
$$
3. Sea $\beta$ un browniano bilateral de varianza 2 por unidad, anclado en cero e independiente del núcleo. Para $|u|\le1$ y $f_u(x)=\beta(x)+2ux$, la función $Q f_u(y)=\max_x(f_u(x)+Q(x;y))$ es continua, con
$$
  Qf_u-Qf_u(0)\ \stackrel{\rm ley}= f_u,\qquad
                         \mathbb E Qf_u(0)=u^2.                    \tag{3}
$$
4. Para una lista finita determinista de destinos $y$ y $D\ge1$ se puede acoplar con $Q$, independientemente de $\beta$, una familia de datos $\xi_y$ con independencia conjunta de los grupos de centros separados entre grupos por más de $2D$. Mediante $\xi_y$ y los incrementos de $\beta$ en $[y-D,y+D]$ se obtiene una variable $X_D(y)\in[-D,D]$ con
$$
  \Pr\{X_D(y)\ne Q\beta(y)-\beta(y)\}\le C_jD^{-j}
                             \qquad (j>0).                          \tag{4}
$$
Las constantes en (2) y (4) son comunes a todos los límites indicados, a todo $d$ y a toda elección de los centros. En (4) se estima por destino con un mismo acoplamiento para toda la lista y sin dependencia en su tamaño.

Se usan, de `../avances/auditoria_kpz/prueba/`, 60 (líneas 200–218, versión y revisión en [286]), 70 (líneas 1–42, 1cf4752eab6f1feb), 74 (408431ab65a73087) y el remuestreo de 75 (líneas 60–72, b8f4c029dc71e30d), consultados el 14 de diciembre. La [segunda lectura de la aplicación](../../avances/auditoria_kpz/lecturas/osbd.md), 78ce06ab8ee387bf, revisa la versión interior bajo sus insumos. Aquí se adaptan los argumentos, sin emplear sus constantes, ni (CU), ni la existencia de $\chi$. No usamos el criterio de identificación para probar (1)–(4).

## 2. Geometría y cambio de duración

En los premios crudos sin piso la composición a cualquier corte es exacta al maximizar en las filas del corte. Una marca en el corte pertenece al primer tramo y la fila común es la posterior al cobro. El centrado por el avance real es aditivo. Toda fila del corte está representada en [288, (1)] por algún $z$. El acceso y la aproximación en compactos de [288] dan la desigualdad $\ge$ en (1) para una lista densa de todas las variables, incluido $z$, y se extiende por continuidad.

Para la igualdad tomamos un compacto de las cinco variables distintas de $z$ con $s<u<t$. En una losa determinista que contiene los tiempos, [286, (1)] con el peso en cada extremo exterior da para la suma cruda normalizada por $B=B_p(T)$ una cota simultánea $Z-k|z|$, con $k>0$ fijo y $Z$ acotado en probabilidad uniformemente. En efecto $R=B^2$, el cambio a las coordenadas de [286] lleva $z$ a $2z+O(R^{-1})$ tras trasladar el marco por un entero próximo a la característica, y las dos duraciones son comparables con $T$. El competidor $z=0$ está disponible y da un valor acotado inferiormente en probabilidad a la vez en todo el compacto por [288]. Para $\varepsilon>0$, eligiendo $L$ grande el máximo crudo se obtiene en $|z|\le L$ para todas las quíntuplas salvo probabilidad de límite superior $\le\varepsilon$. En las interpolaciones el supremo del defecto absoluto de (1) con ese recorte es un funcional continuo. Por Portmanteau en el abierto donde supera cada umbral positivo, y por la aproximación en los compactos afectados, la probabilidad de defecto no nulo en el límite es $\le\varepsilon$. Donde no hay defecto se tiene el máximo irrestricto por la desigualdad ya probada. Hacemos $\varepsilon\downarrow0$ y agotamos por compactos.

En listas finitas deterministas la independencia entre losas vale para los premios crudos por disjunción de las fuentes. La aproximación de [288] y la continuidad dan la independencia de los campos restringidos por evaluación en conjuntos densos numerables. Para traslaciones $(a,b)$, trasladamos tiempos físicos por $M^2Tb$ y filas por $\lfloor C_M(p)Tb+2R a\rfloor$. Los errores de redondeo son de a lo sumo una fila, absorbibles mediante variaciones de $O(1/R)$ en las coordenadas espaciales por el ajuste y la aproximación. Se trasladan los centros con sus avances verdaderos. Esto prueba la estacionariedad.

Pongamos $S=dT$, $B'=B_p(S)$. El campo crudo a duración reducida $S$ se obtiene del de duración $T$ multiplicando las entradas espaciales por $(B'/B)^2$, las temporales por $d$ y la salida por $B/B'$. La igualdad es exacta, con o sin piso. Por [285, (6)] $B'/B\to d^{1/3}$. El ajuste y las dos aproximaciones locales muestran que las interpolaciones a $S$ convergen al campo completo $P$. Por tanto basta estudiar una sección unitaria de un límite cualquiera de la clase inicial. En lo que sigue usamos de nuevo las letras $T,B,R$ para esta escala. Se fija $d$ antes de pasar al límite en cada caso.

## 3. Parábola y entrada estacionaria

Escribamos $x=a+x_0$, $y=b+y_0$, $m=b-a$, $0\le x_0,y_0\le1$. Tomamos $z=p+m/B$ y $i,j$ los extremos de [288, (1)] para $s=0,t=1$. Por [285, (7)],
$$
 \begin{aligned}
 T(C_M(z)-C_M(p))&=2R(m+o(1)),\\
 \frac{T(V_M(z)-V_M(p))-(z-p)(j-i)}B
               &=-m^2-2m(y_0-x_0)+o(1).
 \end{aligned}                                                      \tag{5}
$$
La segunda línea es el costo de volver al centro $p$ desde $z$ y al sumarle $(x-y)^2$ queda $(x_0-y_0)^2+o(1)$. Tras restar $\lfloor2R a\rfloor$ a las dos filas, ambas están en las ventanas de [287] para el precio $z$ de radio $6B_z(T)^2$ por [285, (6)] y la primera línea. Los umbrales pueden depender de $a,b$, pero los momentos de [287] tras dividir por $B$ quedan acotados independientemente de ellos. Usando [288] y pasando primero a momentos truncados se obtiene (2).

Por (2), cubriendo con cuadrados de índices enteros y sumando momentos de orden $q>8$, se tiene simultáneamente
$$
         |Q(x;y)+(x-y)^2|
           \le Z(1+|x|+|y|)^{1/4}
$$
con $Z$ de todos los momentos fijos. Asimismo $|\beta(x)|\le Z'(1+|x|)^{3/4}$ por los momentos del supremo browniano en escalas diádicas. Por tanto las acciones en (3) tienen todos sus ganadores en un compacto aleatorio común a cada compacto de destinos y son continuas. El radio de los ganadores a destino 0 y el valor absoluto en 0 están dominados por polinomios en $1+Z+Z'$, por comparación con el competidor $x=0$. Trasladando espacialmente se obtiene el mismo control en ley para el radio relativo al destino y la corriente neta respecto de la entrada en ese destino.

Para $|u|\le1$ tomamos ahora $z=p-u/B$. Iniciamos el equilibrio ordinario a precio físico $Mz$, anclado en $h_0(0)=0$ e independiente de los relojes futuros. En $x_i=i/(2R)$ interpolamos linealmente los valores
$$
   f_T(x_i)=\frac{h_i(0)+Mpi}{MB}
           =\frac{h_i(0)+Mzi}{MB}+2u x_i.
$$
Por [279, (2)] en su versión bilateral la entrada converge en ley en compactos a $f_u$. En efecto para $z\to-1$ la unidad de [279] es $M_z=M/\sqrt{C_M(z)}\sim M$ y $(M_z\sqrt{2R}/(MB))^2\to 2$. Se pueden redondear las longitudes por interpolación y reparametrización. La convergencia es conjunta con la sección del campo, con independencia en el límite, usando evaluaciones crudas a los tiempos deterministas. Estas últimas no utilizan las marcas anteriores al inicio.

Para $j=\lfloor C_M(p)T+2Ry\rfloor$ la salida completa es
$$
  U_T(y)=\frac{h_j(M^2T)+Mp j-M^2Tj_p}{MB}
       =\max_i\{ f_T(x_i)+\mathcal H_p(i,0;j,T)/B\}.                \tag{6}
$$
Aquí se mantiene el valor $-\infty$ en los pares imposibles. Para cada lista fija de destinos, $|j-C_M(z)T|=O(R)$ por [285, (7)]. La cota de orígenes de [286, §2] a precio $z$ y $B_z(T)/B\to1$ dan ajuste de todos los $x_i$ ganadores. Por [286, (3)] y el costo de centrado de [285, (7)] las variables de la izquierda de (6) tienen momentos de todo orden fijo uniformes. En $|x_i|\le L$ se pasa al máximo continuo por acceso y aproximación simultáneos de [288], la convergencia conjunta y el paso de malla tendiente a cero. Al crecer $L$, por el recorte en los dos lados se obtiene la convergencia de las listas a las de $Qf_u$.

Los gradientes en el corte final tienen la misma ley ordinaria estacionaria. Tras anclar en la fila $\lfloor C_M(p)T\rfloor$ y usar otra vez [279], los incrementos de (6) convergen a los de $f_u$, absorbiendo a lo sumo una fila de diferencia. La media en cero pasa al límite por integrabilidad uniforme y vale
$$
     \frac{T(V_M(z)-V_M(p))-(z-p)\lfloor C_M(p)T\rfloor}{B}
                                    =u^2+o(1)
$$
por [285, (7)]. Esto prueba (3).

## 4. Copias en tubos de la losa

Para $D$ suficientemente grande fijamos $I_y=[y-D^{1/4},y+D^{1/4}]$. En la losa $0\le w\le T$ de tiempos reducidos, la fila $i$ tiene coordenada $(i-C_M(p)w)/(2R)$. En una copia por destino conservamos las marcas con coordenada a distancia a lo sumo $D$ de $y$ y completamos el resto por relojes privados independientes, también fuera de la losa. La copia tiene la ley original y las copias de grupos separados son conjuntamente independientes.

En cada ambiente por separado, si una trayectoria hacia la fila final de $y$ sale de esa franja, [286, (1)] en su versión de trayectorias, con marco trasladado en $\lfloor2R y\rfloor$, da para su puntaje dividido por $B$ la cota
$$
                C Z_T-kD,\qquad k>0 .
$$
En efecto su oscilación transversal es al menos $2D-O(R^{-1})$ y el peso del extremo final es acotado. La cota simultánea incluye todos los caminos y cobros. Así salvo probabilidad $\le C_jD^{-j}$ el mayorante es $\le-kD/2$. Por otra parte, por (2) y una unión en $O(1+D^{1/4})$ cajas,
$$
              \Pr\{\inf_{x\in I_y} Q(x;y)\le-kD/3\}\le C_jD^{-j},
$$
pues $(x-y)^2\le\sqrt D$. Por [288] y Portmanteau con este margen, la probabilidad de que algún premio completo normalizado en esa sección sea $\le-kD/2$ o falte acceso tiene límite superior $\le C_jD^{-j}$ en cualquiera de los dos ambientes. En el éxito en ambos, para todos esos $x$ los óptimos se quedan dentro del tubo. El premio restringido usa sólo las marcas retenidas, incluida la de cada avance. Se pueden trasladar los recorridos de una copia a la otra, por lo que los premios completos coinciden.

Extraemos un límite conjunto de los campos interpolados originales y de todas las copias de la lista, por ajuste marginal en producto finito. Las marginales y la independencia entre grupos se conservan. Por la aproximación de [288], la probabilidad en el límite de que la distancia uniforme entre la sección original y la copia en $I_y$ sea positiva es $\le C_jD^{-j}$. Se aplica Portmanteau al abierto donde la distancia supera cada umbral positivo y se baja éste a cero. No se requiere una unión sobre los destinos para esta cota.

Tomamos la ley conjunta independientemente del browniano. Con $\xi_y$ la sección de la copia en $I_y$ usamos el máximo de $\beta(x)-\beta(y)+\xi_y(x)$ en $I_y$, truncado a $[-D,D]$. El costo de los recortes de radio $D^{1/4}$ y de valor $D$ de la corriente verdadera es $\le C_jD^{-j}$ por los momentos del §3. La igualdad de secciones da (4). Para $D$ acotado se usan datos y variables constantes ampliando los $C_j$. $\square$
