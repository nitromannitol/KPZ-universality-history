# OSBD hacia el exponente 15/19

Costos individuales, visitas simultáneas y convergencia al directed landscape

**Nota de trabajo · 12 de diciembre de 2026**

**Pregunta.** ¿Hasta qué valor de $a$ permite el centrado de segundo orden de [D] transferir el límite de Poisson LPP a la deposición balística unilateral? Para $k=t^{a+o(1)}$, $0<a<1$, escribimos

$$
\ell=t/k,\quad D=\sqrt\ell,\quad Q=k/\ell,\quad R=Q/D,\quad
\sigma=Dk^{1/3},\quad g=t+2\sqrt{tk},\quad \nu=\frac{a}{1-a}.
$$

Así $k=\ell^{\nu+o(1)}$. En los mismos relojes reflejados de [M] sean $L$ el valor libre, $h_F$ la altura plana y $E_k=L-h_F$. Sea $c_r$ la pérdida mínima respecto de $L$ al exigir una marca de la fila $r$, con valor cero si la fila está vacía. Ponemos $S_k=\sum_{r=1}^k c_r$. Cada sumando permite una trayectoria distinta.

**Resultado propuesto.** Bajo los resultados previos indicados en esta nota, para todo $\nu\ge3$ fijo y todo $\epsilon>0$ se obtiene

$$
\boxed{\displaystyle
\mathbb{E} |E_k-\kappa Q+b_P R|
\le C_\epsilon Q\ell^{-5/8+\epsilon}.}           \tag{A}
$$

En particular se identifica el segundo coeficiente de la forma. Para $0<a<51/67$ el centro $g-\kappa Q+b_P R$ da Tracy–Widom GUE y el centro afín correspondiente da el directed landscape en compactos. Esto incluye $a=3/4$. El nuevo tramo de la prueba comienza en ese exponente. En el tramo inferior se usa [34].

**Extensión.** En las secciones 11 a 15 se mejora el exponente $5/8$ de (A) a $2/3$ y el rango de ambos límites a $\mathbf{0<a<13/17}$. Además se obtiene una cota inferior uniforme del campo en compactos hasta $a<27/35$.

**Avance hasta el exponente objetivo.** Para $3\le\nu<15/4$, o equivalentemente $3/4\le a<15/19$, se obtiene

$$
\boxed{\displaystyle
\mathbb{E} |S_k-\kappa Q+b_P R|=o(\sigma).}                            \tag{B}
$$

Resta comparar el defecto físico con $S_k$ en unidades $\sigma$ desde $13/17$. En particular esta nota no establece el límite de fluctuaciones en todo el rango de (B).

**Constantes.** Sea $\kappa_D$ la media condicional de inserción en la ley de Palm de [P]. Por [RP] y [D, (PL)],

$$
\begin{aligned}
s_*&=\frac{9\sqrt3}{4\pi}-\frac23,\qquad
\kappa=\left(\frac{1+\sqrt5}{2}+s_*\right)^{-1}=0.4562340729\ldots,\\
b_P&=2\kappa-\kappa^2\left(s_*+\frac16+\frac3{2\sqrt5}\right)
=0.6187045487\ldots,\\
\theta(\ell)&=\frac{\kappa_D}{(1+D)^2}
=\frac{\kappa}{\ell}-\frac{b_P}{\ell^{3/2}}+O(\ell^{-2}).
\end{aligned}
$$

**Alcance.** Es una propuesta de demostración en el marco de las notas del proyecto. Se indican las dependencias en cada paso. Los lemas previos citados se toman como insumos y no se vuelven a verificar en su totalidad.

## 1. Estructura de la comparación

En un rectángulo de Poisson LPP se recogen marcas de tiempos crecientes y etiquetas de fila no decrecientes. Usamos la canónica inferior $\pi$ de [M], con su regla de último cruce, y escribimos $O_r$ para la omisión de $r$ por $\pi$. Sea $N_J$ el número de esas omisiones en un intervalo $J$. Escribimos $S_J=\sum_{r\in J}c_r$, y $D_J$ para la pérdida del mejor camino que visita todas las filas de $J$, con $D_J=+\infty$ si no existe. El subíndice $\mathrm{tot}$ exige todas las filas de la caja. Una visita requiere recoger una marca. El subíndice numérico en $S_k$ indica la caja entera.

**Por qué estudiar las visitas por separado.** En [D] el cálculo de Palm da la media del costo individual. Para usarlo en un límite de fluctuaciones hay que centrar una suma dependiente. En las secciones 2 a 4 fijamos la parte de la canónica anterior a una banda, excepto cuando hay dos cadenas casi óptimas disjuntas en ella. Una estimación de retorno conjunta con ese evento permite condicionar un test de las sumas parciales. La sección 5 refina el argumento y prueba (B). Para (A) sólo se requiere la estimación de la sección 4 en cajas intermedias.

**Por qué importa el signo.** El costo de las visitas simultáneas puede ser mayor si los injertos individuales se estorban. También puede ser menor si una excursión sirve para varias visitas. La sección 6 acota el primer efecto. Las secciones 7 y 8 acotan el ahorro en cajas intermedias por inducción en su altura. Se vuelven a optimizar bloques ya tratados sin mover dos cortes donde las trayectorias están separadas. Así se reduce el déficit que interviene en la siguiente aplicación de anticoncentración. La sección 9 transfiere la estimación a una caja arbitrariamente larga. La sección 10 deduce los límites de la primera parte. Las secciones 11 a 15 amplían el rango. La última sección precisa la estimación pendiente.

**Convenciones e insumos.** Una caja de $m$ filas y duración $m\lambda$, con $\lambda\asymp\ell$, tiene escalas $q_m=m/\lambda$, $s_m=\sqrt\lambda\,m^{1/3}$, $w_m=s_m^2$. Los intervalos se redondean a enteros cuando corresponde. Usamos $O_{\log}$ o $\lesssim_{\log}$ para permitir potencias fijas de $\log(2+kt)$. Una excepción de potencia arbitraria tiene probabilidad $O_A(\ell^{-A})$ para cada $A>0$, ajustando constantes. Los tamaños crecen a lo sumo como potencias fijas de $\ell$.

De [34] se usan el control de las duraciones (Dur), la separación de cadenas sin marcas comunes (Sep), el control de omisiones (SP), la anticoncentración en un corte con peso en una rama (AC1) y la selección exterior de celdas (AC2). De [D] se usan el conteo (C1), (C3), la estimación de Palm en ventanas (PLT), los retornos (PR) y la reparación de su sección 10. En las extensiones de rango se detallan las condiciones de escala que requiere cada prueba.

## 2. Los relojes duales y la congelación de un prefijo

La estimación de Palm para una fila en [D, (PLT)] permite fijar los datos exteriores de dos perfiles de paso. Aquí refinamos la información condicionada de manera que, en un evento cuantificable, se pueda leer también un tramo largo de la canónica y los relojes originales de las filas de ese tramo. Sólo se necesita ese refinamiento en la cara izquierda.

### 2.1. Inversión exacta y ley condicional

En una cara de $n$ filas con relojes $Y_i$ sobre $[0,t]$, escribimos $A_i(u)$ para el libre en las primeras $i$ filas hasta $u$, con $A_0=0$. Usamos funciones de conteo desde cero, y el incremento en $(v,u]$ se indica por dos argumentos. Todas las fórmulas admiten cortes entre marcas y los dos límites laterales. Definimos

$$
K_i(u)=\sup_{v\le u}\{A_{i-1}(v)-Y_i(v)\},\qquad
A_i=Y_i+K_i,\qquad R_i=A_{i-1}-K_i.
$$

En particular $R_1=0$. El superpuesto de $A_n,R_2,\ldots,R_n$ es el mismo conjunto de tiempos que el superpuesto original, sin multiplicidades. Para invertir fijamos $A_n$, todos los $R_i$ y todos los valores $A_i(t)$, equivalentes a conocer los $e_i=K_i(t)=A_{i-1}(t)-R_i(t)$. La inversión descendente es

$$
\begin{split}
K_i(z)&=\min\left\{e_i,\inf_{z\le u\le t}(A_i(u)-R_i(u))\right\},\\
A_{i-1}(z)&=R_i(z)+K_i(z),\qquad Y_i(z)=A_i(z)-K_i(z).
\end{split}                                                       \tag{Inv}
$$

En efecto $A_i-R_i=K_i+(A_i-A_{i-1})\ge K_i$ y justo antes del próximo incremento de $K_i$ hay igualdad. Si no hay tal incremento se toma $e_i$. Recíprocamente, para $A_i\ge R_i$ y $0\le e_i\le A_i(t)-R_i(t)$, la fórmula da $K_i(0)=0$, $K_i(t)=e_i$ y saltos de $K_i$ sólo en saltos de $A_i$. En cada uno de ellos $A_i-R_i=K_i$ justo antes y después del salto. Así $A_{i-1},Y_i$ son cuentas disjuntas que dividen los tiempos de $A_i,R_i$ y $K_i$ es el máximo corrido de $A_{i-1}-Y_i$. Esto prueba la inversión.

Escribamos $L_{R_{p:q}}(z,u)$ para el libre de los relojes $R_p,\ldots,R_q$ en $(z,u]$. Si variamos sólo $A_n$ manteniendo $A_n(t)$, en datos provenientes de alguna realización válida, la única restricción adicional, aparte de ser un conteo sin coincidencias, es

$$
A_n(u)\ge L_{R_{2:n}}(0,u)
\quad (0\le u\le t).                    \tag{Piso}
$$

En efecto, si $A_i\ge L_{R_{2:i}}(0,\cdot)$, para $z\le u$ se tiene $A_i(u)\ge L_{R_{2:i-1}}(0,z)+R_i(z,u)$, y $e_i+R_i(z)\ge L_{R_{2:i-1}}(0,z)$ por la realización original. La inducción en (Inv) da $A_{i-1}\ge L_{R_{2:i-1}}(0,\cdot)$. Para $i=1$ se usa $e_1=0$. El caso de una lista vacía en este argumento se interpreta como cero.

Para ver la necesidad e identificar el piso, insertamos por RSK las etiquetas en orden de tiempo. En la primera fila del tableau hay $A_i$ letras de valor a lo sumo $i$, por restricción del alfabeto. La letra $i$ se expulsa de esa primera fila precisamente cuando $A_{i-1}$ aumenta y $A_i$ no aumenta. Estas son las marcas de $R_i$, pues en una llegada de la fila $i$ aumenta $A_i$ y en los otros tiempos $A_i$ sólo puede aumentar si aumenta $A_{i-1}$. La segunda fila es la primera de la inserción de la palabra expulsada. Su longitud es por tanto $L_{R_{2:n}}(0,u)$. Esto demuestra (Piso) y que es exactamente el piso de Charlier habitual, con las coordenadas sin desplazar.

Por la biyección a tiempos superpuestos fijos, la densidad de los relojes transformados con sus terminales, respecto de tiempos ordenados por reloj y medida de conteo en los terminales, es la constante $e^{-nt}$ sobre los datos admisibles. Cada asignación original de etiquetas tiene esa densidad y la inversión es única. Por (Piso), al condicionar en todos los $R_i$, los terminales y el exterior de $A_n$ en una ventana, dados los totales en las subventanas, quedan puentes uniformes condicionados a respetar ese piso. La afirmación admite una marca distinguida en un tiempo dado por la misma desintegración de densidades. Es compatible con las condiciones de supervivencia, los estados finales y el corte marcado de [D, §7], puesto que éstos sólo usan las dos primeras alturas de paso de las caras, una por cara, y el reloj intermedio.

### 2.2. Un piso que mide la propagación hasta una fila interior

Para $1\le j<n$ definimos

$$
W_j(u)=\sup_{0\le z\le u}
\left\{A_j(z)+L_{R_{j+1:n}}(z,u)\right\},\qquad
G_j(u)=A_n(u)-W_j(u).
$$

Se tiene $G_j\ge0$. De hecho, al desarrollar (Inv) entre $n$ y $j$ se obtiene

$$
A_j(z)=\min\left\{C_j(z),\
\inf_{u\ge z}\big[A_n(u)-L_{R_{j+1:n}}(z,u)\big]\right\}.
\tag{InvM}
$$

Aquí $C_j$ sólo usa los $e_i$ y relojes duales. Corresponde a los términos en que se toma alguna opción terminal. En los restantes se minimiza sobre tiempos ordenados, dando el negativo del libre.

**Interpretación por dos cadenas.** A las filas $Y_{j+1},\ldots,Y_n$ anteponemos dos copias del perfil $A_j$ como filas iniciales. En cada tiempo de ese perfil colocamos dos marcas consecutivas, primero en la fila de mayor etiqueta y después en la menor. No se puede recoger ambas en una cadena. Usamos cortes antes o después de cada par. El libre en las dos filas iniciales es $A_j$ y el primer reloj expulsado es otra copia de $A_j$. Las demás expulsiones son exactamente las de $R_{j+1},\ldots,R_n$, por la recursión anterior. En efecto, en cada par la primera línea aumenta en su primera marca mientras que la expulsión de la copia ocurre en la segunda. Si se genera también una expulsión de una etiqueta superior en la primera marca del mismo par hay que conservar el orden de esas dos expulsiones. El orden es de nuevo decreciente, por lo que la segunda línea tiene longitud precisamente $W_j(u)$. Un corte entre las dos expulsiones no permite recoger ninguna de las dos y se puede desplazar fuera del par.

Por la identidad de Greene usada en [L] y [T], en el sistema duplicado existen dos cadenas disjuntas de peso total $A_n(u)+W_j(u)$. Cada una puede sustituir su prefijo de las dos copias por una cadena real de las primeras $j$ filas de peso al menos igual. Para ello basta optimizar hasta la entrada a la fila $j+1$, pues las marcas de las copias usadas por una cadena son a lo sumo una por tiempo. En consecuencia existen dos cadenas reales, disjuntas en marcas de las últimas $n-j$ filas, cuyos déficits respecto de $A_n(u)$ suman a lo sumo $G_j(u)$. No se exige disjunción en las primeras $j$ filas.

**Una identidad para conservar el desempate.** Para cualquier par de filas $A,Y$ con $K(v)=\sup_{x\le v}(A(x)-Y(x))$, $R=A-K$ y $B=Y+K$ se cumple

$$
L_{A,Y}(z,s)=L_{R,B}(z,s).
$$

Si $K$ es constante en $[z,s]$ es inmediato. En caso contrario, $\sup_{[z,s]}(A-Y)=K(s)$, y $\sup_{[z,s]}(R-B)=-K(z)$ pues $R-B=A-Y-2K\le-K$ con igualdad en el nivel $-K(z)$ justo antes del primer aumento de $K$ en $(z,s]$. Sustituyendo estos supremos en el libre de dos filas resulta la identidad. Por concatenación,

$$
L_{A_j,Y_{j+1},\ldots,Y_n}(z,s)
=L_{R_{j+1},\ldots,R_n,A_n}(z,s).              \tag{Paso}
$$

El corte más tardío entre $j$ y $j+1$ de los óptimos a tiempo $s$ es el último $z$ tal que $A_j(z)+L_{A_j,Y_{j+1},\ldots,Y_n}(z,s)=A_n(s)$. En efecto, la expresión de la izquierda es el mayor peso con corte entre esas filas en algún $v\in[z,s]$, al optimizar primero hasta $v$ y usar $A_j(z)+A_j(z,v)=A_j(v)$. Por (Paso), ese ensayo equivale a

$$
\exists u\in[z,s]\quad
A_j(z)+L_{R_{j+1:n}}(z,u)=A_n(u).                    \tag{Corte}
$$

Aquí se usó (InvM) para excluir sumandos mayores. La canónica de menor etiqueta usa precisamente el último corte admisible, con los límites laterales de [34, §3]. Su prefijo hasta ese corte es la canónica del subrectángulo por herencia.

### 2.3. Un selector exterior simultáneo en varias escalas

Sean $s$ el corte privado de una fila omitida $r$ y $n=r-1$. Tomamos $j=n-M\ge1$ y una ventana $I=[s-H,s+H]$ interior. Fijamos todos los datos de (Inv) salvo los saltos de $A_n$ en $I$, reteniendo sus totales en ambas mitades. Como el salto distinguido corresponde a la cara derecha, en la izquierda el corte $s$ no contiene marca. Sea $A_n^0$ la función que interpola linealmente en las dos mitades y coincide fuera de $I$ con $A_n$. Definimos $A_j^0$ por (InvM) con esa entrada, aunque no sea un conteo, y $G_j^0$ por sustitución de $A_j^0,A_n^0$. Para $B_H=\Lambda^C\sqrt H$ elegimos el ensayo

$$
\inf_{u\in I} G_j^0(u)>4B_H .                \tag{Fij}
$$

Es exterior. Si se consideran ventanas anidadas de mismo centro y se conservan los dos totales de la elegida, los ensayos de todas las mayores son también exteriores.

Las aplicaciones $A_n\mapsto A_j$ y $A_j\mapsto W_j$ son $1$-Lipschitz en norma uniforme por sus fórmulas variacionales. Para toda realización con $\|A_n-A_n^0\|_\infty\le B_H$ y (Fij) queda $G_j(u)>2B_H$ en $I$. Por tanto en (InvM) se pueden omitir todos los $u\in I$ sin alterar el resultado, para todo $z$. Quedan fijos $A_j$ y, por (Inv), los relojes $Y_1,\ldots,Y_j$. En (Corte) también se pueden omitir todos los $u\in I$, de modo que el último corte y el prefijo canónico hasta $j$ quedan fijos. Por [P, Lema 1], en la omisión la canónica global antes de $s$ emplea la canónica de la cara izquierda hasta $s$. En efecto, el óptimo privado que pasa por el último cruce tiene allí una continuación óptima, y posponer la entrada a la cara derecha hasta ese cruce es el desempate inferior. Se ha probado la congelación necesaria en la caja completa.

La regularidad sobre $\|A_n-A_n^0\|_\infty$ se usa como excepción en la medida original y no como condición sobre los puentes. Cualquier test acotado constante en las realizaciones regulares seleccionadas de la fibra se extiende a los datos exteriores por su media condicional en esas realizaciones, o cero si son nulas. Al usarlo en toda la fibra, el error de integración se acota por dos veces la cota del test multiplicada por la masa irregular.

### 2.4. Un fallo del selector produce una competidora separada

Tomamos $M\asymp\ell^\gamma$ con $\gamma\in\{1,3/2\}$, $H$ entre $\ell^c$ y $w_M$ con $c>0$ fijo y $H/w_M$ decreciendo como potencia, y $r$ a distancia al menos $2M$ de ambos bordes. Salvo las excepciones de potencia arbitraria de [D, §7] y [34], el fallo de (Fij) da un $u\in I$ con $G_j(u)\le 6B_H+1$. En ese instante hay dos cadenas a la fila $n$ de déficit $O_{\log}(\sqrt H)$ disjuntas en las últimas $M$ filas. La cota de cuerda usada aquí vale por la regularidad del perfil en [D, §7], con deriva $\mu=1+1/D$ y $H\le w_M$.

Pegamos los dos prefijos directamente en $u$ a la misma continuación óptima en las filas $r+1,\ldots,k$. En efecto, si $C$ denota el perfil de esta cara derecha, la omisión y las cotas de incrementos de [D, §7] dan

$$
0\le L-A_n(u)-C(u)
= A_n(s)+C(s-)-A_n(u)-C(u)
\lesssim_{\log}\sqrt H .
$$

Se cancelan las pendientes $\mu$ y se permite la unidad del salto en $s$. Resultan dos cadenas globales de déficit $b_H=O_{\log}(\sqrt H)$ disjuntas en marcas en las últimas $M$ filas de la cara izquierda.

Para elegir cortes deterministas se puede agrupar $r$ en bloques de $\lfloor M/16\rfloor$ filas y escoger dentro de la intersección de las mitades centrales una franja común de $\lfloor M/8\rfloor$ filas. Su duración a lo largo de las cadenas es comparable con $M\ell$ por (Dur), pues $b_H\ll s_M/\Lambda$ con margen de potencia. Por [34, (Sep)] en algún corte de la malla determinista de esa franja los tiempos de ambas cadenas distan al menos $c w_M\Lambda^{-4/3}$. Alguna de las dos difiere entonces del cruce canónico en al menos $w_M/\Lambda^3$ para $\ell$ grande. Todos esos cortes quedan a la izquierda del bloque. En [34, (AC1)] se puede por ello conservar el número de omisiones canónicas de ese bloque cobrando el costo del lado derecho. El factor de anticoncentración correspondiente es $O_{\log}((b_H+1)/s_M)$.

## 3. Un retorno cerca del cruce y una rival en una banda alejada

Trabajamos en un rectángulo libre de $k$ filas, duración $k\lambda$, $\lambda\asymp\ell$, con dimensiones de orden polinómico en $\ell$. Usamos $s_j=\sqrt\lambda\,j^{1/3}$, $w_j=s_j^2$, $q_k=k/\lambda$ y $\Lambda=\log(2+k^2\lambda)$. Sea $\pi$ la canónica inferior, $O_r$ su omisión de la fila $r$ y $s(r)$ el último cruce óptimo al borrar esa fila. Tomamos $M\asymp\ell$, $B=\Lambda^{C_0}$, $1\le T\le c\ell$ y $1\le b\le s_M\ell^{-\epsilon}$ con $\epsilon>0$ fijo. Los parámetros $c,c_0,C_0,C_1$ son constantes positivas fijas. Sea $J$ un conjunto determinista de filas a distancia $\ge c_0M$ de ambos bordes. Definimos los sucesos siguientes.

- $R_r$ requiere alguna cadena de déficit $\le B$ con una marca de $r$ a distancia temporal al menos $T$ de $s(r)$.

- $F_r$ requiere dos cadenas de déficit $\le b$ cada una, sin marcas comunes entre sí en una banda de al menos $c_0 M$ filas consecutivas, todas a distancia entre $c_0 M$ y $C_1 M$ de $r$.

La banda y las cadenas se pueden elegir observando los relojes. Ninguna tiene que coincidir con $\pi$ ni con el testigo de $R_r$. Se tiene

$$
\boxed{\displaystyle
\sum_{r\in J}\mathbb{P}(O_r,R_r,F_r)
\lesssim_{\log}
\left(\frac{b}{s_M\sqrt T}+\frac1{s_M}\right)
\sum_{r\in J}\mathbb{P}(O_r)+O_A(\ell^{-A}).}                \tag{Ret}
$$

La suma de probabilidades de omisión es $O_{\log}(q_k)$ en las cajas con $k\gtrsim\ell^2$, por [D, (C1)] y su prueba en el extremo $k\asymp\ell^2$. Si $J$ deja márgenes de proporción fija, basta [34, (CB1)] para $k\lesssim\ell^2$ y [D, (C3)] para las mayores.

**Prueba.** En $O_r$, $s(r)$ es exactamente la primera marca de $\pi$ con etiqueta mayor que $r$, si existe. En efecto, por [P, Lema 1, paso 1] la primera marca de ese tipo de cualquier óptimo privado está a más tardar en $s(r)$, y hay un óptimo privado que sigue en el prefijo hasta ese instante. Éste también es óptimo global en $O_r$, por lo que la regla de menor etiqueta excluye una marca de la canónica con etiqueta mayor que $r$ antes de $s(r)$. Si no hay tal marca se usa el extremo final.

Usamos dos veces la siguiente consecuencia de [34, (Dur), (Sep), (AC1)]. Fijada $r$, si existen dos rivales de déficit $\le u$ sin marcas comunes entre sí en una banda como la de $F_r$, con $u/s_M$ decreciente como potencia, entonces, salvo excepción de potencia arbitraria, en alguno de $O_{\log}(1)$ cortes deterministas $f$ alguna de las rivales dista en tiempo de $\pi$ al menos $w_M/\Lambda^3$. En efecto, dividimos las filas en bloques de longitud $\lfloor c_0M/16\rfloor$, elegimos uno completo dentro del tercio medio de la banda, y usamos la malla de (Sep) en todos los bloques candidatos. La duración de cada rival en cada bloque es comparable con su altura por $\lambda$, por (Dur), pues $u$ es menor que la escala vertical de ese bloque. Las restricciones tienen déficit a lo sumo $u$ por sustitución, y la separación de las rivales en (Sep) es al menos una constante por $w_M\Lambda^{-4/3}$. Una de ellas difiere de la canónica por lo menos en la mitad de esa cantidad en el mismo corte, donde fijamos para $\pi$ el último cruce óptimo. Se admite que una rival sea la propia canónica. Los cortes ensayados distan $\gtrsim M$ de los bordes y $\ge c_0M$ de $r$. Si $V_r$ es un indicador leído en $\pi$ y en los relojes a distancia $\le c_0 M/4$ de $r$, (AC1) con portadora canónica y costo $V_r$ acota la probabilidad conjunta de $V_r=1$ y la existencia de tal pareja por

$$
O_{\log}\left(\frac{u+1}{s_M}\right)
\mathbb{E} V_r+O_A(\ell^{-A}) .                     \tag{Ret1}
$$

El costo se lee del lado fijo, el que contiene a $r$. Se permite disminuir las constantes de longitud y separación de la banda en (Ret1) si se reduce también el radio de lectura del costo.

Sea $d=\lfloor c_0 M/8\rfloor$. En $O_r\cap R_r$ tomamos una cadena que realiza el retorno. Dividimos las dos cadenas en arcos entre marcas comunes consecutivas, incluyendo los extremos ficticios de filas $0,k+1$. El arco que contiene las marcas de $r$ tiene extremos en filas $i<r<j$ y déficit $\le B$, pues todos los déficits de arco son no negativos y su suma es el déficit global. Si $r-i>d$ o $j-r>d$, hay una banda de longitud $\gtrsim M$ entre distancias $d/3$ y $2d/3$ a uno de los lados de $r$ sin marcas comunes. Aplicando (Ret1) con $u=B$, la pareja formada por $\pi$ y la cadena del retorno, y $V_r=\mathbf{1}_{O_r}$, con las constantes disminuidas, este caso cuesta $O_{\log}(\mathbb{P}(O_r)/s_M)+O_A(\ell^{-A})$. Aquí se olvidó $F_r$.

Para el resto definimos un ensayo local $V_r$. Exigimos $O_r$ y dos marcas de $\pi$ en filas $r-d\le i<r<j\le r+d$ entre las cuales se puede reemplazar el tramo, conservando ambas marcas y con pérdida a lo sumo $B$, para visitar $r$ con una marca a distancia $\ge T$ de $s(r)$. El ensayo incluye todos los arcos cortos anteriores. Se lee íntegramente en la banda de radio $d$, pues al existir el extremo derecho la primera marca canónica posterior al salto sobre $r$ se ve allí mismo. Injertar el reemplazo en $\pi$ prueba $\{V_r=1\}\subset O_r\cap R_r$. Por [34, (AR)] se obtiene

$$
\mathbb{E} V_r \lesssim_{\log}
T^{-1/2}\mathbb{P}(O_r)+O_A(\ell^{-A}).
$$

Para precisar el alcance de (AR), la misma prueba vale aquí siempre que ambas caras tengan al menos $c_0 M$ filas. El cruce privado se localiza por (Dur) en la caja de $k-1$ filas. Los intervalos remuestreados son de longitud $O(T)=O(\ell)$, menor que las dos anchuras características. Los incrementos de las caras tienen por [D, prueba de (PT)] el error $O_{\log}(1+\sqrt T)$ requerido en las dos vecinas. La prueba de (AR) se aplica sin cambio, tomando la cota trivial para $T$ polilogarítmico. No se necesita una hipótesis sobre la probabilidad de omisión condicionada al resto del entorno. Finalmente aplicamos (Ret1) con $u=b$ y este $V_r$ para imponer $F_r$. Sumando en $r$ y eligiendo los exponentes de excepción antes de las uniones obtenemos (Ret).

## 4. Concentración del costo de las visitas individuales

Trabajamos en un rectángulo determinista de $k$ filas, tiempo $k\lambda$, $\lambda\asymp\ell$ y $c\ell^{9/5}\le k\le C\ell^{9/4}$. En esta sección $D=\sqrt\lambda$, $\mu=1+D^{-1}$, $p=(1+D)^{-2}$, $q=k/\lambda$ y $s_j=Dj^{1/3}$. Sean $J$ un intervalo con márgenes $\ge\alpha k$ para $\alpha>0$ fijo y $S_J=\sum_{r\in J}c_r$. Los costos $c_r$ se evalúan en la caja completa. Para todo $\epsilon>0$ y $0<u\le1$ probaremos

$$
\boxed{\displaystyle
\mathbb{P}\!\left\{\big|S_J-p\kappa_D\, |J|\big|>u q\right\}\le
C_\epsilon\ell^\epsilon\left(\frac1{qu^2}
+\frac{\ell^{-2/3}+k^{-1/3}}u\right).}                     \tag{Conc}
$$

En esta expresión $|J|$ es la cantidad de filas. En particular,

$$
\mathbb{E}\big|S_J-p\kappa_D\, |J|\big|
\le C_\epsilon\ell^\epsilon\big(\sqrt q+q(\ell^{-2/3}+k^{-1/3})\big).
\tag{Conc1}
$$

Los errores usan el tamaño de toda la caja. La cola cuadrática de (Conc) permitirá controlar los bordes cuando varíen los extremos.

### 4.1. Un test que sólo mira hacia atrás

Sea $M=\lceil\ell\rceil$, $d=\lfloor M/100\rfloor$. Elegimos $B=C\Lambda$, $\Lambda=\log(2+k^2\lambda)$, suficientemente grande. Para una fila omitida $r\in J$ definimos $\widetilde c_r$ mediante el mejor injerto que la visita entre dos marcas de la canónica en filas $i<r<j$ con $i\ge r-d$ y $j\le r+d$, manteniendo ambas marcas. Se trunca la pérdida en $B$ y se toma $B$ si no hay opciones. Si $O_r$ no ocurre se toma cero. La regla sólo lee los relojes y la canónica en esa banda.

En el evento regular de [D, §7] los costos individuales son a lo sumo $B$, eligiendo $C$ grande. Si hay discrepancia, un óptimo que visita $r$ da, entre marcas comunes consecutivas, un arco que sobrepasa esa banda al menos de un lado. El déficit del arco es $c_r$, por el argumento de [D, §10]. Usando (Ret1) con $u=B$ y $V_r=\mathbf{1}_{O_r}$ en una banda intermedia de longitud comparable con $M$ y sumando, resulta

$$
\mathbb{E}\sum_{r\in J}|\widetilde c_r-c_r|
\lesssim_{\log}q/s_M.                                            \tag{Loc}
$$

Aquí y en adelante $\sum_{r\in J}\mathbb{P}(O_r)\lesssim_{\log}q$ por [D, (C3)] y el párrafo de conteo al final de esta sección. Los eventos excepcionales se absorben mediante los momentos del conteo total.

Ponemos $\xi_r=\widetilde c_r-\kappa_D\mathbf{1}_{O_r}$, $X_r=c_r-\kappa_D\mathbf{1}_{O_r}$ y $Z_i=\sum_{r\in J,\,r\le i}\xi_r$. Para un parámetro $a\ge1$ usamos $F(z)=\sqrt{a^2+z^2}$, con $|F'|\le1$, $0\le F''\le1/a$. Taylor da

$$
\mathbb{E}|Z_k|\le \mathbb{E} F(Z_k)\le a+\sum_{r\in J}\mathbb{E}[\xi_r F'(Z_{r-1})]
+\frac1{2a}\sum_{r\in J}\mathbb{E} \xi_r^2.
$$

El último sumando cuesta $O_{\log}(q/a)$. Por [34, (SP)] el número de omisiones en cualquier intervalo de $3M$ filas es a lo sumo $C_\epsilon\ell^\epsilon$ salvo excepción de potencia arbitraria. Con $Y_r=F'(Z_{r-2M})$ el costo de cambiar el test es, en suma, a lo sumo $O_{\log}(\ell^\epsilon q/a)$. Usando (Loc) en el producto y en la suma final, se obtiene

$$
\mathbb{E}\left[F\left(\sum_{r\in J}X_r\right)-a\right]
\le C_\epsilon\ell^\epsilon q/a+O_{\log}(q/s_M)
+\sum_{r\in J}|\mathbb{E}[X_rY_r]|.            \tag{Past}
$$

Se disminuye el exponente de (SP) para absorber logaritmos. El test $Y_r$ sólo requiere las marcas y la canónica hasta la fila $r-1-M$. Ésta es la razón para usar sumas parciales.

### 4.2. Cuatro ventanas en la misma desintegración

En la medida restringida a $O_r$, usemos las notaciones de [D, §7]. El corte $s$ es la última salida del máximo privado, $A$ y $C$ son los perfiles a izquierda y derecha, $N_0$ el reloj de $r$ en la orientación correspondiente. En el pasado leemos $P$ en $A$ y $Q_0$ en $C$, en el futuro se intercambian, apartando el salto de $C$ en $s$. En cada semiventana,

$$
T(u)=\sup_{0\le v\le u}\{Q_0(v)+N_0(u)-N_0(v)\},
\qquad I=T-Q_0,\qquad J_0=P-T .
$$

La condición de supervivencia es $J_0\ge0$. En $O_r$ el costo es el menor entre el mínimo pasado de $J_0$ tras una marca de $N_0$ y uno más el mínimo futuro, por [P, Lema 6] con la precisión de [RP]. Se excluye la fila vacía, de costo cero y probabilidad exponencial.

Fijamos

$$
H=\ell^{4/3},\qquad h_1=\ell,\quad h_2=\ell^{2/3},\quad
h_3=\ell^{1/3},\qquad T_*(h)=h/\Lambda^{K_*}
$$

con $K_*$ una constante suficientemente grande. Para cada radio $v\in\{H,h_1,h_2,h_3\}$ sean $\mathcal{D}_v$ los siguientes datos bajo la restricción a $O_r$. Se fijan $s$, las palabras expulsadas y los datos terminales de la inversión de las dos caras, los perfiles $A,C$ fuera de $(s-v,s+v)$ y sus valores a ambos lados de $s$, los relojes de $r$ fuera de la ventana como medidas de puntos y los dos estados $I(v)$. No se fija el total de $N_0$ dentro de las semiventanas. La recursión de $I$ usa sólo el estado y los incrementos posteriores, de modo que $\mathcal{D}_H\subset\mathcal{D}_{h_1}\subset\mathcal{D}_{h_2}\subset\mathcal{D}_{h_3}$. Se admite el convenio de fijar todos los datos si falta espacio para las dos ventanas, evento despreciable por [34, (Dur)].

Condicionalmente a estos datos quedan dos semiventanas independientes. En cada una se tienen dos puentes uniformes de conteos y el reloj de tasa uno, condicionados por sus pisos, la supervivencia y $I(v)$. Esto sigue de la inversión anterior y la desintegración de [D, §7]. Para el corte aleatorio se marca una caída de $C$ y se trabaja en la densidad de tiempos ordenados. Que sea la última y haya omisión equivale a las dos supervivencias hasta los extremos físicos. Su continuación usa únicamente los datos fijados. Las palabras expulsadas no introducen restricciones sobre la primera línea adicionales al piso.

**Estimación en la ventana grande.** Para cualesquiera tests $|V_r|\le1$ medibles en $\mathcal{D}_H$ en la medida restringida,

$$
\sum_{r\in J}|\mathbb{E}[X_r V_r]|\lesssim_{\log} q\ell^{-2/3}.
\tag{Big}
$$

Los tests se extienden por cero fuera de la omisión si es necesario. En efecto, se pueden añadir los dos totales de $N_0$ para aplicar [D, (PLT)]. La amplitud $H$ aquí está permitida por su prueba. Para $m=\min(r-1,k-r)\asymp k$ se tiene $H/D^2\asymp\ell^{1/3}$, $H\ll s_m^2$ y $\sqrt H/s_m\lesssim\ell^{-13/30}$. La primera relación da $g\sim H/D\gg I(H)$ en la notación de [D, (PW)] salvo las excepciones de (PT), y la segunda permite las secantes y el remuestreo de (PR). Los cocientes de (PQ) sólo usan estos márgenes, y el descarte de pisos cuesta $O_{\log}((\sqrt H/s_m)^5)$ por (PF). Así, sumando los umbrales hasta $B$, la cota es

$$
O_{\log}\big(q/\sqrt H+k(\sqrt H/s_{\lfloor\alpha k\rfloor})^5\big).
$$

Esto implica (Big). Los pisos de las ventanas pequeñas se pueden descartar al mismo costo, usando (PF) con $h$.

**Estimación en la ventana intermedia.** Para $h=h_i$ y $T_*=T_*(h)$ sea $f_r$ la variable de los dos mínimos truncada en $B$, usando sólo marcas hasta distancia $T_*$ del corte y tomando mínimo vacío igual a infinito antes de truncar. Para $|V_r|\le1$ medible en $\mathcal{D}_h$ se tiene

$$
\begin{split}
|\mathbb{E}[\mathbf{1}_{O_r}(f_r-\kappa_D)V_r]|
&\lesssim_{\log} h^{-1/2}\mathbb{E}[\mathbf{1}_{O_r}|V_r|]\\
&\quad + O_{\log}((\sqrt H/s_m)^5)+O_A(\ell^{-A}).                \end{split}\tag{Mid}
$$

Aquí hace falta uniformidad en el dato terminal. Los dos conteos fijados difieren de $h$ en $O_{\log}(\sqrt h)$ por [D, (PT)] y $h/D\le\sqrt h$. Se usa [R, (KA), (KB)] con estado $I(h)$ fijado y total de $N_0$ libre. La media en el modelo límite difiere de $\kappa$ en $O_{\log}(T_*^{-1/2})$ por la cota de ruina de [S] y la cola exponencial del costo. Por [D, (PL)], $|\kappa_D-\kappa|=O(D^{-1})=O(h^{-1/2})$.

Precisamos la aplicación de (KB) si las cotas sobre los totales llevan potencias de logaritmo. En la prueba de [R, §5] se sustituye el parámetro logarítmico en las ventanas de concentración por $L=\Lambda^C$ con $C$ fijo grande. El denominador en (A4) de [S] queda acotado inferiormente por $\exp(-C' L)$ por el mismo término de la suma y Stirling. Los cortes de cola se hacen con constantes mayores para absorber esta pérdida. Se toma $K_*>10C+20$ de manera que $L\sqrt{T_*/h}=o(1)$. La cancelación de los tableaux de (KA) es exacta. Partiendo de tiempo $\lceil L^3\rceil$ y duplicando como en (KB) se obtiene el error $O_{\log}(1/\sqrt h)$, uniforme en el estado. El costo de retirar los pisos es despreciable cuando las cuerdas están separadas por $\sqrt h\,\Lambda^{C'}$ con $C'$ suficientemente grande, por la misma cota inferior y las colas de los puentes. El fallo de separación es el término de (PF) en (Mid).

### 4.3. Condicionar el test en la primera ventana disponible

Sean $G_v$ los sucesos (Fij) para el prefijo de $n=r-1$ filas con $j=n-M$. Se escoge el primer radio en orden decreciente que cumple (Fij). El evento de elegir $v$ es medible en $\mathcal{D}_v$. En ese evento y salvo realizaciones irregulares de potencia arbitraria, $Y_r$ es función de $\mathcal{D}_v$, pues todos sus términos se leen en las primeras $j$ filas. Usamos la extensión por media condicional de (Fij), multiplicada por el indicador de la elección. Está acotada por uno, y $X_r$ tiene momentos de crecimiento polinómico, de modo que sólo se paga una excepción despreciable. Por el fallo de (Fij) y (Ret1),

$$
\sum_{r\in J}\mathbb{P}(O_r,G_v^c)\lesssim_{\log}
q\,\frac{\sqrt v}{s_M}.                 \tag{Fall}
$$

Las dos cadenas se comparan en la mitad central de las últimas $M$ filas de la cara izquierda. La contribución del caso sin elección cuesta $O_{\log}(q\ell^{-2/3})$ usando $v=h_3$ y el corte $B$.

En el mayor radio aplicamos (Big). Si se elige $h=h_i$, sea $v$ el inmediatamente anterior. Reemplazamos $c_r$ por $f_r$. Si son distintos en el evento regular, un mínimo más bajo se consigue en una marca de $r$ a distancia al menos $T_*$, y se tiene el retorno de (Ret) por la identidad de [P, Lema 6] corregida en [RP]. En el supremo que define $T$ se toma un punto anterior al salto de $N_0$, pues en ese salto su diferencia con $Q_0$ aumenta en uno. Por tanto la fórmula variacional usa al menos esa marca. El costo integrado de este cambio se acota por (Ret) con $b=O_{\log}(\sqrt v)$, debido a $G_v^c$. Para $f_r$ usamos (Mid) y luego (Fall) con el mismo $v$. Ambos costos juntos, sumados en $r$, son a lo sumo

$$
O_{\log}\left(q\left[\frac{\sqrt v}{s_M\sqrt h}
+\frac1{s_M}\right]
+k\left(\frac{\sqrt H}{s_{\lfloor\alpha k\rfloor}}\right)^5
\right)\lesssim_{\log}q\ell^{-2/3},
$$

ya que $v/h=\ell^{1/3}$ en cada paso. Por tanto $\sum_r|\mathbb{E}[X_rY_r]|\lesssim_{\log}q\ell^{-2/3}$. Por (Past),

$$
\mathbb{E}\left[\sqrt{a^2+(S_J-\kappa_D N_J)^2}-a\right]
\le C_\epsilon\ell^\epsilon(q/a+q\ell^{-2/3}).
$$

Para $a=uq$ se obtiene la cola de (Conc) respecto de $\kappa_D N_J$ por Markov al nivel $(\sqrt2-1)a$. Si $uq<1$ la cota es trivial. Para $a=\sqrt q$ se obtiene la cota en primera media.

**El conteo en un intervalo.** Para explicitar el último paso usamos [D, (C3)] con parámetro de pendiente $\lambda$ en toda la caja. Se asigna cada marca de la canónica a la etiqueta de su predecesora, con etiqueta inicial cero. Sea $B_i$ el salto de etiqueta y $L_J$ el número de marcas asignadas a $J$. La suma $Y_J^*$ de $(B_i-1)_+-2p B_i+p^2(B_i+1)$ para esas marcas tiene primera media absoluta $O_{\log}(\sqrt q+q k^{-1/3})$. Se retira el corte de saltos de (C3) como en [D, §5]. Los errores de esta operación se pueden hacer despreciables en primera media por [M, Prop. 12.4]. Excepto por $O_{\log}(1)$ en los bordes de $J$, la suma de los $(B_i-1)_+$ cuenta $N_J$ y la de los $B_i$ da $|J|$. En particular $N_J\le |Y_J^*|+2pk+O_{\log}(1)$ en el evento regular, lo cual da la cota de su media usada antes.

Para $|J|\ge\Lambda^6$, la duración del tramo canónico es $\lambda |J|+O_{\log}(\lambda |J|^{2/3})$ por [34, (Dur)]. Por optimalidad del tramo, la cota de una punta de [M] simultánea en tiempos enteros y redondeo, su número de marcas es $(\lambda+2\sqrt\lambda)|J|+O_{\log}(\lambda k^{2/3})$. Se pasa al conteo asignado cambiando a lo sumo dos marcas. Para $|J|<\Lambda^6$ se amplía la banda a $\lceil\Lambda^6\rceil$ filas y basta la misma cota de error. Por $p^2(1+\lambda+2\sqrt\lambda)=p$ se deduce

$$
\mathbb{E}\big|N_J-p\,|J|\big|\lesssim_{\log}
\sqrt q+q k^{-1/3}+1 .
$$

Además,

$$
N_J-p|J|=Z+R,\qquad
\mathbb{E} Z^2\lesssim_{\log}q,\qquad \mathbb{E}|R|\lesssim_{\log}1+qk^{-1/3}.
$$

En efecto, en [D, (C3)] los términos tratados en primera media son el descarte inicial, los restos de la suma diádica y su término final, todos $O_{\log}(qk^{-1/3})$. En los términos de energía se usa la desigualdad temporal de [2, §1] en segundo momento. El transporte inicial cuesta $O_{\log}(q)$ y cada nivel de longitud $n\le k^{1/3}$ cuesta $O_{\log}(qn/\ell)=O_{\log}(q)$, pues $k^{1/3}\ll\ell$. La suma de las normas cuadráticas sólo introduce logaritmos. El ajuste de los extremos y del conteo de marcas ya se estimó en primera media. Chebyshev y Markov completan (Conc), y la cota de primera media anterior da (Conc1).

## 5. Concentración multiescala de los costos individuales

Estimamos la suma de los costos individuales sin utilizar la comparación de las visitas simultáneas. Usamos el test hacia atrás de (Past), con una sucesión de ventanas y dos radios distintos en filas. El radio corto controla los segundos momentos locales. El radio largo permite centrar con mayor precisión.

En una caja de $k$ filas, duración $k\lambda$, $\lambda\asymp\ell$, ponemos $D=\sqrt\lambda$, $q=k/\lambda$, $p=(1+D)^{-2}$, $s_m=Dm^{1/3}$ y $w_m=s_m^2$. Suponemos $k\gtrsim\ell^{19/10}$ de orden polinómico en $\ell$. Sea $m_r=\min(r-1,k-r)$ y $J$ un conjunto determinista de filas con $m_r\ge c\ell^{19/10}$ para $r\in J$ y $c>0$ fijo. Sean $N_J$ el número de omisiones de la canónica en $J$ y $X_J=S_J-\kappa_D N_J$. Para cada $\epsilon>0$ y todo $u>0$,

$$
\boxed{\displaystyle
\mathbb{P}\{|X_J|>uq\}
\le C_\epsilon\ell^\epsilon
\left(\frac1{qu^2}+\frac{\ell^{-1}+\ell^{-1/4}k^{-5/18}}{u}
\right).}                                                  \tag{ColaM}
$$

En particular $\ell^{-1/4}k^{-5/18}\lesssim \ell^{-7/9}$. También se tiene

$$
\boxed{\displaystyle
\mathbb{E}|X_J|\le C_\epsilon\ell^\epsilon
\big(\sqrt q+q/\ell\big).}             \tag{Mult}
$$

Para $k=\ell^{\nu+o(1)}$, $3\le\nu<15/4$, se sigue en toda la caja

$$
\boxed{\displaystyle
\mathbb{E}|S_k-kp\kappa_D|
\le C_\epsilon\ell^\epsilon
\left(\ell+\sqrt q+q/\ell+k^{2/3}/\ell\right)
=o(Dk^{1/3}).}                                              \tag{Ind}
$$

Para la última igualdad se toma $\epsilon$ suficientemente pequeño según $\nu$. El exponente $15/4$ corresponde a $a=15/19$.

### 5.1. Retornos con umbral variable

Usamos la siguiente extensión de (Ret). Sea $\mathcal{R}_r(T,l)$ el suceso de [D, (PR)] para $T\le w_M$ y $l\ge0$. Se admite una visita de $r$ a distancia $\ge T$ del corte privado o un cruce *sin* recoger marcas de $r$ a esa distancia, en ambos casos con pérdida $\le l$. Sea $F_r(b)$ el suceso de las dos rivales en una banda alejada de (Ret), ahora con radio $M=\lceil\ell^\gamma\rceil$, $\gamma\in\{1,3/2\}$. Para $T\ge\ell^\eta$, $T/w_M\le\ell^{-\eta}$, $1\le b\le s_M\ell^{-\eta}$ y $l+1\lesssim_{\log}\sqrt T$, con algún $\eta>0$ fijo, se tiene

$$
\mathbb{P}(O_r,\mathcal{R}_r(T,l),F_r(b))
\lesssim_{\log}
\frac{l+1}{s_M}\left(1+\frac b{\sqrt T}\right)
\mathbb{P}(O_r)+O_A(\ell^{-A}).                              \tag{Ret2}
$$

En efecto (Ret1) sólo requiere que el radio crezca como potencia, que haya márgenes y que el déficit sea menor que $s_M$ con margen de potencia, lo que vale tanto para $b$ como para $l+1$. Para un cruce privado en $z$ se usa una cadena sin marcas de $r$ que pase de las filas $<r$ a las $>r$ en $z$. En el caso de arco corto de la prueba de (Ret), las marcas comunes a ambos lados encuadran $z$. El reemplazo local pide que se pueda situar el cruce privado entre esas marcas a distancia $\ge T$ del primer tiempo canónico de etiqueta mayor que $r$. Mantiene los extremos y cuesta a lo sumo $l$. Por tanto es también un test legible en un solo lado del corte alejado. Su probabilidad y la del ensayo local de visita se acotan juntas por $O_{\log}((l+1)/\sqrt T)\mathbb{P}(O_r)+O_A(\ell^{-A})$ mediante [D, (PR)]. La prueba de esa cota sirve a todas estas escalas. El remuestreo usa una celda de longitud $T/4$ y sus vecinas, y $T\ll w_{m_r}$ permite (MC) en las dos caras con margen. Si el arco es largo se paga (Ret1) con $u=l+1$ sin exigir $F_r(b)$. Si es corto se exige $F_r(b)$ por (Ret1) con el test local recién descrito. Esto da (Ret2).

### 5.2. Selección de la ventana y cotas con peso

Fijemos $\rho>0$ muy pequeño según $\epsilon$. Escribimos $\Lambda=\log(2+k^2\lambda)$. Usamos ventanas de radio $v$ con

$$
\sqrt v=\ell^x,\qquad
\rho\le x\le x_{\max}(r),\qquad
\ell^{x_{\max}(r)}
=\ell^{-\rho}\min\{s_M,\ell^{1/4}m_r^{5/18}\}.
$$

Para $\rho$ pequeño el exponente máximo supera $1/2+2\rho$, por $m_r\gtrsim\ell^{19/10}$. Elegimos por separado en cada fila una lista de exponentes que empieza en $\rho$, termina en $x_{\max}(r)$, pasa de $1/2-\rho$ a $1/2+\rho$ en un paso y tiene pasos positivos de tamaño $\le2\rho$. La lista tiene longitud acotada en función de $\rho$. Todos los radios satisfacen $v\ll w_M$ con margen de potencia.

Tomamos los datos exteriores $\mathcal{D}_v$ de la prueba de (Big) y (Mid), con $I(v)$ fijado y *sin* fijar por ahora el total de la fila intermedia en ninguna semiventana. Los ensayos (Fij) de los radios mayores son medibles en $\mathcal{D}_v$. Se elige el radio mayor en que vale (Fij). Al fallar el de tamaño $u$, en $O_r$ y salvo las mismas excepciones de potencia arbitraria, se cumple $F_r(b_u)$ con $b_u=C\Lambda^C\sqrt u$. En efecto los dos prefijos disjuntos se pegan en el mismo tiempo al óptimo de la cara derecha. Las dos derivas se cancelan como en la prueba de (Fall) y la franja intermedia de las $M$ filas sirve en (Ret2). Con $u\ll w_M$ se conserva el margen exigido en (Ret1). Así

$$
\mathbb{P}(O_r,\text{falla el radio }u)
\lesssim_{\log}(\sqrt u/s_M)\mathbb{P}(O_r)+O_A(\ell^{-A}).       \tag{Fall2}
$$

Sea $X_r=c_r-\kappa_D\mathbf{1}_{O_r}$. Para cada radio $v$ usamos un test de módulo $\le1$ medible en $\mathcal{D}_v$ que se anula salvo cuando ése es el radio elegido. Si el radio no es el mayor, denotamos por $u$ el inmediatamente superior. El test incluye el fallo de $u$ y se denota $V_r$. Afirmamos que

$$
|\mathbb{E} X_r V_r|\lesssim_{\log}
\frac{1+\sqrt{u/v}}{s_M}\mathbb{P}(O_r)
+(\sqrt v/s_{m_r})^5+O_A(\ell^{-A}).              \tag{Peso}
$$

Para $v$ máximo se sustituye el primer factor por $1/\sqrt v$, sin exigir ningún fallo. Esta última afirmación se sigue directamente de [D, (PLT)] por el argumento de (Big). Aquí $v/\lambda$ crece como potencia y $\sqrt v\ll s_{m_r}$, las únicas separaciones de escalas que requiere esa prueba.

**Radios $v\le\ell$.** Aplicamos (Mid) con tiempo de truncación $T_*=v/\Lambda^{K_*}$ y cota del costo $B=C\Lambda$. La prueba exige $v/D=O(\sqrt v)$ y $v\ge\ell^{2\rho}$, que se cumplen. En la regularidad de [D, §7] se usa la cota uniforme de subintervalos de tamaño menor que $\ell$. El error por los pisos se paga con [D, (PF)] a escala $v$. El primer término de (Mid) se acota por (Fall2) a escala $u$ y el cambio del costo truncado al completo por (Ret2) con $T=T_*$, $l=B+1$ y $b=b_u$. Se obtiene (Peso).

**Radios $v>\ell$.** Se añaden *sólo para este cálculo* los dos totales de la fila intermedia al dato de cada semiventana. El test anterior ya es medible. En cada semiventana $v/\lambda\gtrsim\ell^{2\rho}$, y por [D, (PT)] el hueco $g$ de (PW) satisface $g\sim v/D\gg I(v)$ salvo una excepción de potencia arbitraria. Por tanto se aplican el cociente corto (PQ) y la retirada del piso de [D, §7], con $H=v$. Para precisar el uso del peso, recordamos los restos en la comparación de cada cola del costo de umbral $1\le R\le B$. En cada lado el error de (PQ) es $O_{\log}(v^{-1/2}+(1+j)^{-1})$, con $j=J_0(v)$. Para $j<R$ se absorbe uno en $O_{\log}((1+j)^{-1})$. Los prefijos largos y el cambio al mínimo sobre el semieje físico se estiman antes de integrar el test. La retirada del piso cuesta, sin peso, $O_{\log}((\sqrt v/s_{m_r})^5)+O_A(\ell^{-A})$.

El término $v^{-1/2}$ se multiplica por (Fall2) para $u$. Para el segundo, si $j\le l$ con $1\le l\le2\sqrt v$, se cumple $\mathcal{R}_r(v/2,l+1)$ salvo una excepción de potencia arbitraria, como en [D, (PJ)]. Si $I(v)=0$ basta el cruce privado. Si $I(v)>0$ el intervalo que realiza el máximo de la reflexión tiene una marca y longitud menor que $v/2$, pues en las longitudes mayores el exceso de deriva $1/D$ domina las fluctuaciones con margen. Aplicando (Ret2) con $b=b_u$ en los niveles diádicos de $l$ y usando (Fall2) para $j>\sqrt v$ se obtiene

$$
\mathbb{E}\frac{\mathbf{1}_{O_r}|V_r|}{1+j}
\lesssim_{\log}
\frac{1+\sqrt{u/v}}{s_M}\mathbb{P}(O_r)+O_A(\ell^{-A}).
$$

Un prefijo de (PC) de longitud $>v/\Lambda^{K_2}$ da en su última subida un cruce privado de pérdida $\le B+1$ a distancia al menos $v/(10\Lambda^{K_2})$, por la regularidad de los tres conteos. Incide entonces (Ret2) con ese $T$ y $l=B+1$. Esta aplicación se hace en la ley original, pues tras retirar y volver a poner los pisos el error ya fue contabilizado. Pasar del mínimo hasta $v$ al mínimo total exige una visita más alejada de costo $\le B+1$, que se paga igualmente por (Ret2). Se multiplican las dos colas cortas como en [D, (PLT)] y se suman los errores en los umbrales hasta $B$. El resto de la ley de Palm es despreciable tomando $C$ suficientemente grande. Queda probada (Peso).

### 5.3. Estimación del test anterior a una franja

Escribamos $P_r=\mathbb{P}(O_r)$ y

$$
A_* = q\ell^{-1/4}k^{-5/18}.
$$

Para las filas con $m_r\in[m,2m)$ y $m\gtrsim\ell^{19/10}$ se tiene $\sum P_r\lesssim_{\log}m/\ell$. Es el argumento de [D, §7, suma hasta los bordes] con (C3), pues las bandas deterministas después del recorte tienen más de $\ell^{8/5}$ filas y dejan márgenes fijos. Para las menores que $C\ell^2$ también sirve [34, (CB1)] con (TRm). Por tanto, sumando en escalas diádicas,

$$
\sum_{r\in J}P_r\lesssim_{\log}q,\qquad
\sum_{r\in J}\frac{P_r}{\ell^{1/4}m_r^{5/18}}\lesssim_{\log} A_*,
\qquad
\sum_{r\in J}
\left(\frac{\ell^{1/4}m_r^{5/18}}{s_{m_r}}\right)^5
\lesssim A_* .               \tag{Bandas}
$$

En efecto el costo por escala de cada una de las dos últimas sumas es a lo sumo $O_{\log}(\ell^{-5/4}m^{13/18})$.

Sea ahora $Y_r$ cualquier test de módulo $\le1$ legible en los relojes y la canónica hasta la fila $r-1-M$. Por (Fij), en cada radio elegido el producto del test por el indicador de elección se escribe como $V_r$ de (Peso), salvo la excepción de regularidad. Como siempre se extiende por media condicional en las realizaciones regulares de la fibra. En el evento sin radio admisible se usa el fallo del menor y $|X_r|\le C\Lambda$ en el evento regular. En (Peso) se tiene $\sqrt{u/v}\le\ell^{2\rho}$ y para el radio máximo $v^{-1/2}\le\ell^\rho(s_M^{-1}+\ell^{-1/4}m_r^{-5/18})$. Así (Fall2), (Peso) y (Bandas), escogiendo $\rho$ suficientemente pequeño según $\epsilon$, dan

$$
\sum_{r\in J}|\mathbb{E}[X_rY_r]|
\le C_\epsilon\ell^\epsilon(q/s_M+A_*).                  \tag{Ant}
$$

La cota es uniforme en la familia de tests, que puede ser diferente en cada fila.

### 5.4. Dos radios de lectura y Taylor por bloques

Denotemos por $M_0=\lceil\ell\rceil$ y $M_1=\lceil\ell^{3/2}\rceil$ los dos radios. Para $i=0,1$ definimos $\xi_r^{(i)}$ como en (Loc), con radio de lectura $d_i=\lfloor M_i/100\rfloor$ y truncación $B=C\Lambda$. Es decir, en $O_r$ se minimiza la pérdida para visitar $r$ entre dos marcas canónicas que encierran la fila a distancia $\le d_i$, se trunca en $B$ y se resta $\kappa_D$. Fuera de $O_r$ se toma cero. Por (Ret1) a escala $M_i$, exigiendo el ensayo de arco largo en caso de discrepancia, se tiene

$$
\sum_{r\in J}\mathbb{E}|\xi_r^{(i)}-X_r|
\lesssim_{\log} q/s_{M_i}.                      \tag{LocM}
$$

Las excepciones se absorben por momentos como en (Loc).

Dividimos la caja en bloques consecutivos de $M_1$ filas con un posible último bloque más corto. Si $U_j$ es el bloque $j$, sea $W_j^{(i)}=\sum_{r\in J\cap U_j}\xi_r^{(i)}$. Probaremos la estimación sumada

$$
\sum_j\mathbb{E}(W_j^{(1)})^2
\le C_\epsilon\ell^\epsilon q.               \tag{VarB}
$$

Fijemos $\eta>0$ pequeño. Por [34, (SP)], salvo excepción de potencia arbitraria, en cada intervalo de longitud $\le3M_i$ la suma de los valores absolutos de cualquiera de las dos familias de puntajes es $\le L_i=C_\eta\Lambda\ell^\eta M_i/\ell$. Por otra parte, su suma global en media es $O_{\log}(q)$ por (Bandas).

Expandimos primero los cuadrados de $W_j^{(0)}$. Los términos con índices a distancia $\le2M_0$ cuestan en total $O_{\log}(L_0 q)$. Para los demás, en el sumando de índice mayor $r$ en $U_j$ el otro factor es

$$
Z_r=\sum_{v\in J\cap U_j,\,v<r-2M_0}\xi_v^{(0)}.
$$

Este factor se lee antes de la fila $r-M_0$. Truncamos $Z_r$ en $[-L_1,L_1]$ con error despreciable en la media de los productos, por (SP) y el acotamiento polinómico. Sustituimos $\xi_r^{(0)}$ por $X_r$ al costo de (LocM) multiplicado por $L_1$ y aplicamos (Ant) con test $Z_r/L_1$ truncado y radio $M_0$. El costo total es $\le C_\eta\ell^\eta L_1(q/s_{M_0}+A_*)$, incluyendo el reemplazo. Es $O(q)$ para $\eta$ pequeño pues $M_1/\ell\asymp\ell^{1/2}$, $s_{M_0}\asymp\ell^{5/6}$ y $A_*/q\lesssim\ell^{-7/9}$. Para pasar a los cuadrados de $W_j^{(1)}$ la diferencia cuesta $O_{\log}(L_1 q/s_{M_0})$ por (LocM) para ambos radios y por el mismo truncamiento. Esto prueba (VarB) tomando $\eta$ pequeño según $\epsilon$.

Abreviamos $W_j=W_j^{(1)}$ y $Z_j^*=\sum_{l\le j}W_l$, con suma vacía igual a cero. Para $v>0$ sea $\Phi_v(z)=\sqrt{v^2+z^2}-v$. Se tiene $|\Phi'_v|\le1$ y $0\le\Phi''_v\le1/v$. Taylor por bloques y el cambio de $\Phi'_v(Z_{j-1}^*)$ a $\Phi'_v(Z_{j-3}^*)$ dan

$$
\mathbb{E}\Phi_v\left(\sum_j W_j\right)
\le \frac{C}{v}\sum_j\mathbb{E} W_j^2
+\sum_j\mathbb{E}[W_j\Phi'_v(Z_{j-3}^*)].
$$

Aquí los productos de bloques vecinos se acotan por la semisuma de sus cuadrados. Para toda fila de $U_j$ el test de la derecha se lee hasta la fila $r-1-M_1$, incluso con el radio adicional $d_1$. Por (LocM), (Ant) con $M_1$ y (VarB), usando también que $\Phi_v$ es $1$-Lipschitz,

$$
\mathbb{E}\Phi_v(X_J)\le
C_\epsilon\ell^\epsilon(q/v+q/\ell+A_*).                   \tag{Suave}
$$

Con $v=uq$ usamos $\Phi_v(v)=(\sqrt2-1)v$ y Markov, lo cual prueba (ColaM). Con $v=\sqrt q$ usamos $|z|\le v+\Phi_v(z)$. Para $k\le\ell^3$ vale $A_*\lesssim\sqrt q$ y para $k\ge\ell^3$ vale $A_*\lesssim q/\ell$. Esto prueba (Mult).

**Paso a la caja entera.** Para $k=\ell^{\nu+o(1)}$ con $\nu\ge3$ fijo tomamos $J=\{r:m_r\ge\ell^{19/10}\}$. El costo de las dos bandas restantes se acota por $O_\epsilon(\ell^{1+\epsilon})$ en primera media por (SP) y la cota de $c_r$ de [D, §7], tratando las excepciones por momentos. Sumamos ahora (Mult) y [D, (C1)], que centra $N$ en $kp$ en la caja entera. Resulta (Ind), pues el mayor exponente permitido por $q/\ell=o(Dk^{1/3})$ es el intervalo abierto $\nu<15/4$. Con [D, (PL)] en ese intervalo se concluye

$$
S_k=\kappa q-b_P\,q/D+o_{L^1}(Dk^{1/3}).
$$

Esta comparación deja como única diferencia con la altura física la de imponer las visitas en una misma trayectoria.

## 6. Conflictos de visitas en excursiones cortas

Sea $t=k\ell$, $k=\ell^{\nu+o(1)}$, $\nu\ge9/5$ fijo, con uniformidad en intervalos compactos de exponentes, $Q=k/\ell$, $D=\sqrt\ell$, $\Lambda=\log(2+kt)$ y $w_j=\ell j^{2/3}$, $s_j=\sqrt{w_j}$. La prueba admite una pendiente $\lambda\asymp\ell$ sustituyendo $\ell$ por $\lambda$. Usamos [34, (Dur), prueba de (AC2)] y [D, (Par1), (Par2), (AL)].

En la definición de conflicto de [D, §10.1] tomamos $d=\lceil\ell^{3/8}\rceil$, con umbral $B=\Lambda^{C_0}$ como allí. Para una omisión $r$ de la canónica que deja al menos $\ell$ filas por extremo se declara conflicto si se cumple una de las dos reglas.

- Hay otra omisión canónica $r'$ a distancia a lo sumo $6d$.

- Entre dos marcas canónicas de filas $i<r<j$, $j-i<d$, se puede reemplazar el tramo, conservando ambas marcas y perdiendo a lo sumo $B$, de modo que se omita alguna fila $r'\ne r$ estrictamente intermedia.

Para el número $N_c$ de omisiones en conflicto se cumple

$$
\mathbb{E} N_c\lesssim_{\log} Q\,d/\ell
\lesssim_{\log} Q\ell^{-5/8}.              \tag{ParC}
$$

También vale si se cuentan sólo las omisiones de un intervalo con márgenes $\ge 40d$ sin reserva de $\ell$ filas. La prueba sirve para cualquier $d$ que crezca como potencia fija menor que uno, con el correspondiente término $Qd/\ell$.

### 6.1. Dos listas exteriores y sus segundos momentos

Fijemos el par $r,r'$ de una de las dos reglas. Hay dos cadenas de déficit $\le B$ que omiten respectivamente esas filas. Para la primera regla se usa dos veces la canónica. Para la segunda se usa también el injerto aislado. Ponemos $m=\lceil\Lambda^{12}\rceil$. Si $|r-r'|>4m$ tomamos dos bandas de $2m+1$ filas centradas en las respectivas filas. Si $|r-r'|\le4m$ tomamos una sola banda de $12m$ filas que deja las dos a distancia $\ge3m$ de sus extremos. Las bandas están dentro del intervalo anterior.

Necesitamos localizar el tiempo de entrada en la primera banda de la cadena que omite la fila de menor índice. Construimos una lista de celdas de longitud $L_0=\ell\Lambda^K$, $K$ fijo grande, medible en las filas exteriores a *todas* las bandas escogidas. Se conserva también una segunda lista para la salida de la última banda de la cadena que omite la fila de mayor índice. Sus cardinalidades $Z_1,Z_2$ tienen segundos momentos $O(1)$ y las listas incluyen ambos tiempos salvo probabilidad de potencia arbitraria. Detallamos la adaptación de [34, (AC2)] para no condicionar en ninguna de las dos bandas.

Consideramos las tuplas ordenadas de tiempos de entrada y salida en las bandas. Se exigen las restricciones deterministas de (Dur) sobre las duraciones de cada banda, del prefijo anterior a la primera y del sufijo posterior a la última. Para $a$ filas son $a\ell+O_A(\Lambda w_a)$, pues $a\ge m$ y $B\ll s_m$. Dados los tiempos, se suman los máximos libres de los tramos exteriores, incluido el intermedio si lo hay, sin condición de duración en éste. En cada banda de $a$ filas se sustituye el máximo de duración $v$ por $(1+1/D)v+aD$. El error en la suma es a lo sumo $H=C_A\Lambda^C s_m$ simultáneamente salvo probabilidad $O_A(\ell^{-A})$, por [M, Lema 14.13] en malla unitaria, redondeo y Taylor como en (AC2). Así las tuplas de las cadenas de déficit $\le B$ están, aumentando $H$, a distancia en valor $\le H$ del supremo de esta función sustituta.

Para el primer tiempo de entrada $x$, el supremo sobre los demás tiempos es $A(x)+F(x)$, con $A$ el perfil de paso del prefijo y $F$ independiente de sus filas. Si no hay tuplas admisibles se usa la lista vacía. Se retienen las celdas que intersectan el corredor de $x$, cuyo supremo está a distancia $\le H$ del global y cuyas dos vecinas son regulares en el sentido de [T, (MC)]. Se exige total de saltos de $A$ en las dos vecinas comparable con $L_0$ y desviación de la primera cuenta respecto de la mitad del total a lo sumo $C_A\sqrt{L_0}\Lambda^{C_1}$. Este filtro sólo quita una excepción de potencia arbitraria, pues el prefijo tiene $n\ge c d$ filas y $L_0\ll w_n$. El exponente $K$ se toma después de $C,C_1$ para que $H\Lambda^{C_1}=o(\sqrt{L_0})$.

Como en (AC2), en las listas binomiales del puente de $A$ se aumenta el reparto de la primera vecina en $\lceil2H\rceil+2$. El piso se respeta, el peso de la imagen es al menos una fracción fija del original y la transformación para la celda fijada es inyectiva. El perfil central aumenta en esa cantidad sin cambio fuera de las tres celdas. Un maximizador elegido en la imagen queda en la celda ampliada por sus vecinas. Por solapamiento acotado, la suma de probabilidades de retención es $O(1)$. La construcción sólo ha utilizado $A$ y $F$ y por tanto es exterior a las dos bandas. Para dos celdas de índices a distancia al menos ocho se realiza el desplazamiento simultáneamente en las dos ampliaciones disjuntas. Los puentes son independientes dados los pisos, los extremos y el exterior, y ambos desplazamientos cuestan un factor acotado. La imagen permite recuperar las dos celdas salvo multiplicidad acotada. Una celda de supremo máximo tiene índice a distancia a lo sumo uno de uno de los índices buscados. Al quitar los índices a distancia a lo sumo tres de ella, un máximo entre las restantes identifica el otro índice con el mismo error. En efecto, el supremo de cada celda desplazada supera el máximo inicial y fuera de las ampliaciones no hubo cambios. La suma de probabilidades para los pares separados es pues acotada. Para los pares cercanos basta la primera media. Esto prueba $\mathbb{E} Z_1^2=O(1)$, y en la orientación inversa se obtiene la segunda lista con $\mathbb{E} Z_2^2=O(1)$.

### 6.2. Dos pruebas de gradientes en ventanas deterministas

Para cada omisión se toma la marca de llegada del salto que la atraviesa en la cadena testigo. Salvo probabilidad de potencia arbitraria el salto tiene longitud $<m/4$, pues en caso contrario se podrían completar los cortes con duración cero en $\lfloor m/8\rfloor$ filas, contra (Dur). Por lo mismo hay marcas a ambos lados. Cada llegada está a distancia temporal $\ge cm\ell$ de los tiempos de entrada y salida de su propia banda, con $c>0$ absoluto, por (Dur) en los tramos hasta las filas contiguas a la llegada. Aquí $m/10>\Lambda^6$ para $\ell$ grande.

Fijada una celda de cada lista, las dos llegadas están en sendas ventanas deterministas de longitud $O_{\log}(\ell)$, pues las bandas duran $O(m\ell)$. Esto sigue siendo válido en el caso de una única banda, donde se usan su entrada en una cadena y su salida en la otra. Los testigos no necesitan compartir ningún tramo, ya que en cada prueba se usa la lista para una sola de las cadenas.

Supongamos que el salto va de $i$ a $j$ en tiempo $u$ de llegada. Usamos [D, (Par2)] en el rectángulo de la propia banda entre los dos cortes de la cadena testigo. Los perfiles $A_i,C_i$ se calculan sólo con las filas de esa banda, sin los perfiles de las filas exteriores. La pérdida respecto del libre de ese rectángulo es a lo sumo $B$ por reemplazo local. En el prefijo justo antes de $u$ se tiene $A_j(u-)-A_i(u-)\le B$, y en el sufijo posterior, $C_i(u)-C_j(u)\le B+1$. Esto sigue por reemplazo, conservando la marca en el primer caso y suprimiéndola en el segundo. Son sumas de gradientes no negativos. Por [D, (Par1)] siguen siendo condiciones necesarias al reiniciar en cero los gradientes de cada orientación en cualquier tiempo más cercano a la llegada. Usaremos sólo intervalos adyacentes de longitud entre $cm\ell/10$ y $cm\ell$. Los ensayos resultantes en los dos intervalos deterministas de llegadas sólo leen las bandas escogidas.

La probabilidad de estos ensayos para la pareja de celdas dada es

$$
O_{\log}(1/\ell^2).                 \tag{Dos}
$$

Las opciones de índices de los saltos son polilogarítmicas. Si algún salto es de longitud al menos tres, se exigen tres gradientes de cada lado a distancia de reinicio $cm\ell/4$. Por Mecke en esa llegada y (Par1) en los lados independientes el costo es $O_{\log}(\ell^{-2})$. Quedan saltos de longitud dos, con filas de llegada distintas. Para bandas disjuntas cada ensayo cuesta $O_{\log}(\ell^{-2})$ por unidad de tiempo de integración al exigir dos gradientes por lado. Por independencia el costo conjunto es $O_{\log}(\ell^{-2})$.

En la banda común se aplica Mecke doble con tiempos ordenados $u<v$, en ambas ordenaciones de las filas, y $a=v-u$. Se retiran las dos marcas distinguidas con un aumento de dos en los umbrales. Si $a\ge cm\ell/2$ se usan intervalos de radio $cm\ell/10$ en cada llegada y las dos pruebas son independientes. Si $a<cm\ell/2$ se reinicia en los extremos del intervalo común $[u-cm\ell/4,v+cm\ell/4]$, determinista una vez fijados $u,v$. La prueba de [D, (Par)] vale en este intervalo. Los dos gradientes directos de la primera llegada y los dos inversos de la segunda cuestan en los dos exteriores $O_{\log}(\ell^{-2})$. Para $a\le\ell$ hay además en cada exterior un tercer gradiente distinto de tamaño $O_{\log}(\sqrt{1+a})$. En efecto los pares de índices son distintos y los incrementos temporales de los niveles en $[u,v]$ valen $a+O_{\log}(\sqrt{1+a})$ salvo excepción de potencia arbitraria por el reloj de la fila y la prueba de [M, Prop. 6.2] como en (Par). Se retira esa excepción antes de usar la independencia. El costo exterior es así $O_{\log}(\ell^{-2}\min\{1,(1+a)/\ell\})$. En el primer tercio de $(u,v)$ se reinician en sentido inverso los dos gradientes de la primera llegada. En el último tercio se reinician en sentido directo los dos de la segunda. Cada prueba cuesta $O_{\log}(1/(1+a))$ por (Par1) si $a/3\ge256\cdot12m$, y por la cota trivial en el resto. Los cuatro intervalos son disjuntos. Integrando en el tiempo de la llegada localizada en la ventana más corta y en la diferencia se obtiene

$$
O_{\log}\left(\frac{\ell}{\ell^2}
\int_0^\infty \frac{\min\{1,(1+a)/\ell\}}{(1+a)^2}\,da\right)
=O_{\log}(\ell^{-2}).
$$

En los usos de (Par1) el resto exponencial en $m$ es de potencia arbitraria. Esto prueba (Dos).

**Suma y aplicación.** Por Cauchy–Schwarz $\mathbb{E} Z_1 Z_2=O(1)$, y cada ensayo de (Dos) es independiente de las dos listas. Hay $O(kd)$ pares de filas y las excepciones se eligen antes de las uniones. Así se obtiene (ParC). Por la construcción de [D, §10.2] y la prueba de [D, (AL)] con altura mínima $d$,

$$
\mathbb{E}(E_k-S_k)_+\lesssim_{\log}
\ell+Q\big(D^{-1}d^{-1/3}+d/\ell\big)
\lesssim_{\log}\ell+Q\ell^{-5/8}.                \tag{UnC}
$$

En (AL) sólo hace falta que $d$ crezca como potencia fija y que el presupuesto sea polilogarítmico. Para $k\ge\ell^{9/5}$, en vez del conteo global en (AL) se cuentan las omisiones ensayadas a distancia $\ge\ell$ de los bordes. Su esperanza es $O_{\log}(Q)$ por las bandas interiores de la prueba de [D, (PI)]. Para el ahorro de arcos de longitud menor que $d$ con al menos dos omisiones interiores de la canónica se usa sólo la primera regla de conflicto y el costo $O_{\log}(1)$ por omisión.

## 7. De las visitas interiores a todas las filas de una caja

El siguiente lema permite mejorar la cota de una caja y volver a usarla en el cobro de arcos de cajas mayores. Aquí $0\le x<1/4$ está fijo, $q_M=M/\lambda$, $s_M=\sqrt\lambda\, M^{1/3}$, $w_M=\lambda M^{2/3}$, $\lambda\asymp\ell$, y escribimos

$$
\theta(\lambda)=\frac{\kappa_{\sqrt\lambda}}{(1+\sqrt\lambda)^2}
=\frac{\kappa}{\lambda}-\frac{b_P}{\lambda^{3/2}}
+O(\lambda^{-2})
$$

por [D, (PL)]. Sean $S_J$ la suma de los costos individuales en $J$ y $D_J$ el déficit de imponer todas las visitas en $J$, calculados en la misma caja de dimensiones $M,M\lambda$.

**Lema de transferencia.** Para $\ell^{9/5}\le M\le C\ell^{2+x}$, con constantes superiores fijas y $|J|\ge M/2$ con márgenes de proporción fija, suponemos (Conc) y la siguiente instancia de la estimación de ahorro,

$$
\mathbb{E}(S_J-D_J)_+
\le C_\epsilon q_M\ell^{-5/8+\epsilon}.             \tag{Hip}
$$

Entonces, uniformemente para $c\ell^{123/100}\le m\le C\ell^{2+x}$, en celdas deterministas de longitud $\le w_m$ y centros a distancia $m\lambda+O_{\log}(w_m)$,

$$
\boxed{\displaystyle
\mathbb{E}\sup_{a,b}
\big(\theta(\lambda)m-D_\mathrm{tot}(a,b)\big)_+
\le C_\epsilon\ell^\epsilon\sqrt{q_m}.}                      \tag{Caja}
$$

El supremo es sobre los dos extremos en sus celdas. Todas las potencias $\epsilon>0$ pueden tomarse arbitrariamente pequeñas. Las constantes pueden depender de $x,c,C$ y de los márgenes. Para una altura $m$ dada sólo se requiere (Hip) a alturas $M\le m$. Para $m<2\ell^{9/5}$ la demostración usa únicamente las estimaciones de [34] en el interior y no requiere (Hip).

### 7.1. Extremos móviles en el interior de una caja

Sea $\rho>0$ pequeño y fijo. Aquí y en la recursión siguiente lo escogeremos suficientemente pequeño según $\epsilon$. Ponemos $p_0=1/\lceil 2/\rho\rceil$, $v=2^{-1/p_0}$. En $M$ filas dejamos $\lfloor vM\rfloor$ filas de margen por lado y llamamos $J$ al intervalo restante. Sean $I,I'$ celdas deterministas de longitud a lo sumo $w_M$ con centros a distancia $M\lambda+O_{\log}(w_M)$. Para $0<u\le1$ consideremos

$$
p_M(u)=\mathbb{P}\left\{\inf_{a\in I,b\in I'}D_J(a,b)
<\theta(\lambda)|J|-u q_M\right\}.
$$

Para $2\ell^{9/5}\le M\le C\ell^{2+x}$ se tiene

$$
p_M(u)\lesssim_{\log}\ell^\rho
\left(\frac1{q_Mu^2}+\frac{\ell^{-5/8}+M^{-1/3}}u\right).           \tag{Int}
$$

En la caja determinista esto resulta de la unión de los eventos $\theta(\lambda)|J|-S_J>u q_M/2$ y $S_J-D_J>u q_M/2$. Al primero se aplica (Conc) y al segundo Markov con (Hip). El término $M^{-1/3}$ se mantiene hasta sumar las generaciones. Para pasar a las celdas se usa el argumento de [34, (6)] con la misma banda $J$ en la transferencia del competidor restringido. Los recortes dejan márgenes al menos $vM/4$ y altura $M'\in[M/2,M]$, por lo que $M'\ge\ell^{9/5}$ y $|J|\ge M'/2$. El cambio de pendiente altera el centro a lo sumo en $O_{\log}(q_M(M^{-1/3}+\ell^{-1}))$ por la expansión de $\theta$, absorbible en el umbral o en una cota trivial.

Para explicitar la uniformidad en los extremos, en el recorte se conserva el umbral absoluto $\theta(\lambda)|J|-u q_M$. En cada extremo se optimiza libremente el margen dejando intactas las visitas. Si el tramo de borde encuentra un flanco en cada extremo, el empalme de [4, §4.1] da un testigo al mismo umbral en los vértices de la malla. Si falla en un borde, el evento de tres brazos se lee allí y la restricción del testigo sigue visitando $J$ con déficit menor que el umbral. El nuevo extremo está en la ventana de salida de los flancos salvo excepción de potencia arbitraria. Se cubre esa ventana con celdas deterministas y se usa la independencia del suceso de tres brazos y del ensayo residual en filas disjuntas. El ancho temporal de una pieza es $\delta w_h$, donde $h\asymp vM/\log(2+M^2\lambda)$ es la altura recortada y $\delta$ es una potencia negativa del logaritmo. En [T, (B)] se tiene $\delta^{3/2}h$ divergente y déficit cero. La recursión de [4, §4.1] pierde sólo logaritmos. No se toma una unión sobre cortes aleatorios condicionalmente a la elección de un testigo.

Para $\ell^{111/100}\le M<2\ell^{9/5}$ usamos en cambio

$$
p_M(u)\lesssim_{\log}
\frac1{q_Mu^2}+\frac{\ell^\rho}u
\big(\ell^{-1/2}+M^{-1/3}\big).                  \tag{Int0}
$$

En efecto $\theta(\lambda)\le\kappa/\lambda$ para $\ell$ grande. Se aplica [34, (5)–(6)] con parámetro auxiliar suficientemente menor que $\rho$. Los márgenes son constantes fijas para esa prueba y los tamaños, aun recortados, están en su rango. En [34, §8] el mínimo $\ell^{4/3}$ se impone a la raíz de la recursión de bordes. Para (5) y su paso a (6) basta que los rectángulos recortados tengan altura al menos $\ell^{11/10}$. La cota superior $2\ell^{9/5}$ queda por debajo de $\ell^{2-\delta}$ para el parámetro auxiliar $\delta$ de [34].

### 7.2. Presupuesto residual para localizar los bordes

Usamos la bisección de bordes de [34, §8], con los parámetros $p_0,v$ de arriba. Para $q_m^{-1/2}\le u\le1$ en la generación $j$ ponemos $z=v^j$, $u_j=u z^{-1+\rho}$. Hay $z^{-p_0}$ nodos de $M=zm+O(1)$ filas. Cada uno se divide en centro $J$ y dos bordes de $\lfloor vM\rfloor$ filas. Los bordes son los nodos hijos. Se detiene la partición cuando $u_j\ge c_0$ para una constante $c_0$ pequeña. En generaciones activas

$$
M\gtrsim m u^{1/(1-\rho)}
\gtrsim m q_m^{-1/(2(1-\rho))}\gg\ell^{111/100}.
$$

En efecto, el exponente mínimo corresponde a $m\asymp\ell^{123/100}$ y es $123/100-(23/100)/(2(1-\rho))$, que tiende a $223/200$ cuando $\rho\downarrow0$. Aun con los recortes, se supera la altura $\ell^{11/10}$ necesaria en [34, (5)–(6)]. Aumentar el múltiplo de $u$ en el umbral final permite suponer $u<c_0$.

Para una cadena que visita todas las filas, el déficit de un nodo respecto del libre entre sus propios cortes domina $D_J$ entre esos cortes más los déficits de sus dos hijos. Esto resulta de reemplazar libremente ambos bordes conservando las visitas centrales. Supongamos que en la raíz existe una cadena de déficit menor que $\theta(\lambda)m-C_0 u q_m$, con $C_0$ fijo suficientemente grande. Habrá una primera generación activa en la que un nodo falle

$$
D_J\ge\theta(\lambda)|J|-u_j q_M .                  \tag{Bien}
$$

En efecto, la suma de las tolerancias de todas las generaciones es a lo sumo $C u q_m\sum_j z^{\rho-p_0}$, y la masa de la generación inactiva es $O(m u^{(1-p_0)/(1-\rho)})=O(mu)$. Aquí se cuenta exactamente el número de filas de cada centro y se usan longitudes enteras para los bordes.

Hasta la primera generación de fallo, incluyéndola, la suma de déficits de los nodos de una generación está acotada por

$$
\theta(\lambda)\sum_{\text{nodos}} M
-C_0 u q_m+\sum_{\text{generaciones anteriores}}\sum u_i q_{M_i}
\ \le\ C q_m z^{1-p_0}.                                      \tag{Res}
$$

Esta es la mejora de localización. Cada déficit es no negativo y la razón del último presupuesto a $s_M$ es a lo sumo $C m^{2/3}\ell^{-3/2}z^{2/3-p_0}$, pequeña con margen de potencia pues $m^{2/3}\ell^{-3/2}\lesssim\ell^{-(1-4x)/6}$ y $x<1/4$. También es pequeña frente a la escala de cada hijo, pues $v$ es una constante fija.

Partiendo de la pendiente de la raíz, aplicamos [34, (Dur)] a cada nodo para localizar sus dos hijos. En cada paso el error de pendiente es $O_{\log}(\ell M_\mathrm{hijo}^{-1/3})$, y la suma hasta un nodo de tamaño $M$ es $O_{\log}(\ell M^{-1/3})$ por progresión geométrica. En particular todos los nodos tienen pendiente comparable con $\ell$, y sus duraciones son $M\lambda+O_{\log}(w_M)$. La suma de los desplazamientos de extremos respecto de la recta de la raíz es $O_{\log}(w_m)$ por la misma progresión en sentido contrario. La excepción de (Dur) es simultánea. Por cada nodo se ensayan pues $O_{\log}(z^{-2/3})$ pares de celdas de tamaño $w_M$, porque la duración ya está localizada. Todo se aplica hasta el primer fallo, por lo que no se ha supuesto regularidad en sus descendientes.

**Suma de los errores.** Sumamos (Int) y (Int0) en los posibles primeros fallos, multiplicando por $O_{\log}(z^{-2/3-p_0})$ y usando $u_j$. El término cuadrático de ambas estimaciones contribuye por generación, salvo logaritmos, a lo sumo

$$
C\ell^\rho\frac{z^{1/3-2\rho-p_0}}{q_m u^2}.
$$

La potencia de $z$ es positiva. La integral en $u\ge q_m^{-1/2}$ cuesta $O(\ell^\rho q_m^{-1/2})$.

En las dos cotas el término lineal que contiene $M^{-1/3}$ contribuye por generación a lo sumo

$$
\frac{C\ell^\rho}u\,m^{-1/3}z^{-\rho-p_0}
\lesssim\frac{\ell^{O(\rho)}}{u\sqrt{q_m}}.
$$

Aquí $z^{-1}$ es a lo sumo una potencia fija de $\ell$ y $m^{-1/3}\sqrt{q_m}\asymp m^{1/6}\ell^{-1/2}\lesssim1$. Para $M\ge2\ell^{9/5}$ el otro término lineal de (Int) cuesta a lo sumo $C\ell^\rho u^{-1}\ell^{-5/8}z^{1/3-\rho-p_0}$, sin los logaritmos, y $\ell^{-5/8}\sqrt{q_m}\lesssim1$ por $m\lesssim\ell^{9/4}$. Para $M<2\ell^{9/5}$ usamos $z\lesssim\ell^{9/5}/m$. El otro término lineal de (Int0) es a lo sumo $C\ell^\rho u^{-1}\ell^{-1/2}z^{1/3-\rho-p_0}$, y

$$
\ell^{-1/2}z^{1/3}\sqrt{q_m}
\lesssim\ell^{-2/5}m^{1/6}\lesssim\ell^{-1/40}.
$$

Integrar los términos lineales cuesta sólo otro logaritmo. Por debajo de $q_m^{-1/2}$ se usa probabilidad uno. Tomando $\rho$ pequeño según $\epsilon$, después de integrar y multiplicar por $q_m$ se obtiene (Caja).

## 8. El ahorro al imponer las visitas conjuntamente

Vamos a demostrar (Hip) para todo $0\le x<1/4$. Usaremos (Caja) sólo en alturas menores por una potencia que la altura de la caja que estamos estudiando. En todas las cuentas $h$ denota el extremo izquierdo de una clase de longitudes $[h,2h)$ en filas. Se usan potencias de dos, subdividiendo en los umbrales si hace falta. Escribimos $K$ para factores polilogarítmicos que pueden variar entre fórmulas y $\rho>0$ para un exponente tan pequeño como sea necesario según $\epsilon$.

Sea $M$ el número de filas de la caja, de tiempo $M\lambda$ con $\lambda\asymp\ell$, $\ell^{9/5}\le M\le C\ell^{2+x}$. Escribimos $s_l=\sqrt\lambda\,l^{1/3}$, $w_l=s_l^2$, $q_l=l/\lambda$. Sea $J$ un intervalo con márgenes al menos $\alpha M$, $\alpha>0$ fijo. Si la caja es viable dividimos la canónica $\pi$ y un óptimo que visita $J$ en arcos entre marcas comunes consecutivas, incluyendo los extremos ficticios. Para un arco $e$ de extremos en filas $i,j$, sea $d_e$ su pérdida respecto de la canónica y $S_e=\sum_{r\in J,\,i<r<j}c_r$. Las pérdidas son no negativas y suman $D_J$, y todo costo no nulo está asignado a un único arco. Así

$$
(S_J-D_J)_+\le\sum_e(S_e-d_e)_+ .               \tag{Arc}
$$

En el caso inviable el lado izquierdo es cero. Sólo consideramos arcos con $S_e>d_e$. El injerto de ese solo arco en $\pi$, denotado por $\gamma_e$, tiene déficit $d_e$ y visita todas las filas de $J\cap(i,j)$. En particular $d_e\ge c_r$ para cada una de ellas. Un arco con ahorro requiere al menos dos omisiones en ese conjunto.

En el evento regular se tiene $c_r\le K$ y por [34, (SP)]

$$
d_e<S_e\le b_h=K\ell^\rho(1+q_h).
$$

Trabajamos en dicho evento y en los de localización y separación. Sus complementos de potencia arbitraria se pagan por momentos del total de marcas. Los costos usados en supremos se truncan en niveles deterministas cuando corresponda, y las cotas de dispersión se usan antes de quitar el evento regular.

### 8.1. Excursiones cortas y cortes separados

Si $j-i<d=\lceil\ell^{3/8}\rceil$, la primera regla de (ParC) y la disjunción de las omisiones asignadas acotan el ahorro medio total por $O_{\log}(q_M\ell^{-5/8})$. Hay márgenes fijos para las pruebas y no se recorta ningún borde en $J$.

Para $h\ge d/2$ se tiene $b_h\ll s_h$ con margen de potencia, pues en el extremo superior $q_h/s_h\lesssim\ell^{-(1-4x)/6}$. Se aplica la construcción de [D, (AL)] en la caja de $M$ filas. Hay $O_{\log}(M/h)$ cortes deterministas posibles, a distancia $\gtrsim h$ de los bordes. Para cada arco hay dos de ellos interiores al arco, distantes entre sí al menos $h/3$, con separación temporal entre $\gamma_e$ y $\pi$ al menos $w_h/\Lambda^3$ en los dos. Aquí $\Lambda=\log(2+M^2\lambda)$. En efecto, se aplica (Sep) de [34] a dos bloques de $\lfloor h/32\rfloor$ filas en los dos cuartos exteriores del arco, usando (Dur) para la duración de $\pi$. Cada corte es interior a lo sumo a un arco de la descomposición.

Para $d/2\le h\le\ell^{21/16}$ basta cobrar el número de omisiones de $\pi$ en $J$ a distancia $\le3h$ de cada corte, un lado por vez. Por (AC1) de [34] con portadora canónica se gana el factor $K(b_h+1)/s_h$. El solapamiento de los cortes es polilogarítmico y la esperanza del número de omisiones en $J$ es $O_{\log}(q_M)$ por (Conc) y su prueba de conteo. El precio de la escala es así

$$
O_{\log}(q_M\ell^\rho)\,
\left(\ell^{-1/2}h^{-1/3}+\ell^{-3/2}h^{2/3}\right)
\lesssim_{\log} q_M\ell^{-5/8+\rho}.                \tag{Ch}
$$

### 8.2. Principio de reoptimización

Para $h>\ell^{21/16}$ consideramos una sucesión de tamaños de bloque $l_0,l_1,\ldots,l_p$, con $p$ acotado en función de $x$. Los tamaños se redondean a enteros. La malla de cada tamaño es determinista. Antes de colocar ningún bloque, partimos $J\cap(i,j)$ en los dos cortes separados ya elegidos, si quedan dentro. Así obtenemos a lo sumo tres intervalos. En cada uno tomamos todos los bloques completos de la primera malla. En cada resto colocamos los bloques completos de la malla siguiente, y repetimos. Después del paso $j'$ hay a lo sumo $3\cdot 2^{j'+1}$ restos, de longitud $\le l_{j'}$. Los bloques seleccionados en todos los pasos son disjuntos, sin necesidad de anidar las mallas.

En las fórmulas que siguen, el índice $j$ de un paso se distingue del extremo superior del arco por el contexto. Para $U$ de tamaño $l$, sean $D'_U$ el déficit de visitar todas sus filas en el rectángulo entre los cortes de $\gamma_e$ en $U$ y $a_l$ un centro común. Ponemos

$$
T(U)=\left(\sum_{r\in U}c_r-a_l\right)_+ + (a_l-D'_U)_+,\qquad
T_j^*=\sum_{i'=0}^j\sum_{U\ \mathrm{del\ paso}\ i'}T(U).
$$

Reemplazando todos los bloques por óptimos libres entre sus cortes se gana al menos la suma de los $D'_U$. El resultado nunca supera el libre, luego $d_e$ domina esa suma. Por (SP) los restos tras el paso $j$ cuestan a lo sumo $b_j^*=K\ell^\rho q_{l_j}$ en total, con la constante aumentada. De aquí

$$
S_e-d_e\le T_j^*+b_j^* .                     \tag{R1}
$$

Si $T_j^*\ge b_j^*$, paramos y cobramos $2T_j^*$. De lo contrario puede disminuirse el déficit que se utiliza en la anticoncentración.

En efecto, reemplazamos simultáneamente por óptimos libres todos los bloques elegidos hasta el paso $j$. No se corta ningún bloque a posteriori. Al haber separado los intervalos desde el comienzo se conservan ambos cruces, en todas las reoptimizaciones. Se conservan además los cortes de $\gamma_e$ en todos los bloques aún por tratar. El déficit de la nueva trayectoria es a lo sumo

$$
d_e-\sum_{i'=0}^j\sum_{U\ \mathrm{del\ paso}\ i'}D'_U
\le T_j^*+b_j^* < 2b_j^* .                                 \tag{R2}
$$

Para cada paso se parte de la rival original con todos los reemplazos correspondientes. Sólo se necesita que la nueva trayectoria sea una cadena libre. En los bloques aún no tratados sigue realizando las visitas originales.

**Cobro de un paso.** El presupuesto en el paso cero es $B_0=b_h$. En el paso $j\ge1$ es $B_j=2b_{j-1}^*$. Se exigirá $B_j\ll s_{l_j}$ y $l_j\ll h$, siempre con márgenes de potencia. Definamos $e_l$ de modo que ambos excesos de $T(U)$ tengan cota en media $K q_l e_l$ para el supremo sobre pares de celdas de tiempos deterministas como en (AC2). En el primer exceso usamos un mayorante local en una ampliación de $U$ en $l$ filas por lado. Los detalles de los mayorantes se dan abajo.

Para un bloque candidato basta uno de los dos cortes separados que deje la ampliación completamente de un lado. Por (R2), hay una cadena con el presupuesto $B_j$, los cortes originales de la rival en $U$ y la separación indicada en $f$. Para el primer exceso se usa (AC1) con portadora canónica, y para el segundo con esa cadena como portadora. En las imágenes se conserva para este último costo sólo la posibilidad de una trayectoria de déficit $\le B_j$ con los cortes considerados. El costo $(a_l-D'_U)_+$ sólo usa esos cortes y los relojes de $U$. Después de (AC1) se vuelve a la ley original y se usa (AC2), con la ampliación en el primer caso y con $U$ en el segundo. Las amplitudes requeridas son admisibles por $B_j\ll s_{l_j}$. Hay márgenes para ambas aplicaciones pues $J$ está en el interior y $l_j\ll h$. El precio por par candidato de corte y bloque es por tanto $K(B_j+1)q_l e_l/s_h$ salvo error de potencia arbitraria.

Cada corte es interior a un solo arco como máximo y sólo hay $O(h/l)$ bloques candidatos a distancia $\le3h$ del corte en la malla fija. Las condiciones que determinaron la elección de los dos cortes y del arco se olvidan al mayorar el costo. Sumando sobre los $O_{\log}(M/h)$ cortes se obtiene un costo relativo a $q_M$ de

$$
K\,\frac{B_j+1}{s_h}\, e_{l_j}.                        \tag{R3}
$$

En el último paso los restos cuestan, en las mismas unidades,

$$
K\ell^\rho\,\frac{B_p+1}{s_h}\,\frac{l_p}h .             \tag{R4}
$$

En efecto, basta (AC1) con peso uno para que el arco haya llegado a ese paso. Las alternativas en que se detiene el cálculo no requieren unión sobre la posición de los restos, pues se pagan por (R1) con el doble de los pagos ya contabilizados.

### 8.3. Control de los dos excesos

Usaremos en todos los bloques $a_l=l\theta(\lambda)$ y $e_l=C_\rho\ell^\rho/\sqrt{q_l}$, con $l\ge\ell^{123/100}$. Para el exceso en la rama rival aplicaremos (Caja) en alturas ya disponibles. Precisamos ahora la cota en la rama de la canónica, que se obtiene sin (Caja).

**Hasta $l\le\ell^{37/20}$.** Se usa el puntaje de [34, §5] más $K$ por omisión que no sea un salto de dos. Una inserción de la terna es candidata para el costo individual. Se toma el corte $C\Lambda$ suficientemente grande en ambos costos para la regularidad de [D, §7]. La canónica local de la ampliación conserva las marcas por herencia. Las cotas [34, (P′), (TRm), (CB1)] controlan el suplemento por $O_{\log}(q_l(l^{-1/3}+\ell^{-1}))=O_{\log}(\sqrt{q_l})$ y el exceso del puntaje sobre $\kappa q_l$ por $O_{\log}(\sqrt{q_l})$. El cambio a $a_l$ cuesta $O(q_l/\sqrt\ell)=O(\sqrt{q_l})$ pues $l\le\ell^2$.

**Desde $l>\ell^{37/20}$.** Se mayoran los costos globales en $U$ por los de los injertos entre marcas de la canónica a distancia $\le\lceil\ell\rceil$ de la fila, truncados como en (Loc). Si la canónica visita la fila el costo es cero. El mayorante vale sobre el evento regular, se lee en la canónica de la ampliación y sólo consulta los relojes de esa banda. En los recortes de (TRm) se sigue teniendo una caja de tamaño comparable con $l$, márgenes fijos para $U$ y sus vecinos y pendiente $\lambda'=\lambda(1+O_{\log}(l^{-1/3}))$. El error en el centro es $O_{\log}(q_l(l^{-1/3}+\ell^{-1}))$. En la caja determinista de cada recorte aplicamos (Loc) con radio $\lceil\ell\rceil$, lo que sólo cambia una constante, y luego (Conc1). El exceso positivo tiene así media $O_\rho(\ell^\rho\sqrt{q_l})$, dado que $\sqrt{q_l}(\ell^{-2/3}+l^{-1/3})=O(1)$ para $l\lesssim\ell^{9/4}$. Para usar (TRm) se toma directamente el exceso positivo del mayorante local sobre el centro, que es un puntaje acotado por un polinomio. Esto da la cota de supremo en las celdas requerida en (R3). El uso de (Conc1) no presupone (Hip).

### 8.4. Descenso en potencias y cierre de la inducción

Fijemos un exponente objetivo $b=2+x<9/4$ y pongamos $\eta=(9/4-b)/2>0$. Elegimos $0<\delta<\min(\eta/10,1/200)$. Todas las longitudes a ensayar satisfacen $h\le\ell^{9/4-\eta}$ para $\ell$ grande. Para $h>\ell^{21/16}$ sea $y=\log h/\log\ell$ y tomemos

$$
a_{-1}=y,\quad a_j=y-(j+1)\delta,\quad
l_j=\lceil\ell^{a_j}\rceil,\qquad
p=\min\{j\ge0:a_j\le 127/100\}.
$$

Se tiene $a_p\ge63/50$, $l_j\ll h$ y $p$ está acotado según $\delta$. No se toma un límite en el número de pasos con $\ell$. El presupuesto del paso $j$, salvo $K\ell^\rho$, es $\ell^{a_{j-1}-1}$. Por tanto

$$
\frac{B_j+1}{s_{l_j}}
\lesssim_{\log}\ell^{\rho+2a_{j-1}/3-3/2+\delta/3}
\le\ell^{\rho-2\eta/3+\delta/3}
$$

en la última comparación de potencias. Hay margen para (AC2) si $\rho$ es suficientemente pequeño. Por (R3) el exponente del precio relativo de cada paso, sin $K\ell^{2\rho}$, es

$$
a_{j-1}-3/2-y/3-(a_j-1)/2
=a_{j-1}/2-1-y/3+\delta/2
\le y/6-1+\delta/2\le-5/8-\eta/6+\delta/2 .
$$

Para (R4) el exponente correspondiente es

$$
a_{p-1}+a_p-3/2-4y/3
\le 2(127/100)+\delta-3/2-(4/3)(21/16)
=-71/100+\delta<-5/8 .
$$

Estas estimaciones, junto con (Ch) y (ParC), prueban (Hip) siempre que se disponga de (Caja) en los tamaños auxiliares. Las potencias pequeñas se eligen antes de aplicar los lemas, y las pérdidas por las escalas diádicas se absorben en $\ell^\epsilon$.

**Orden de las aplicaciones.** Para la base basta (Caja) con $m\le\ell^{9/5}$, obtenida en el lema de transferencia exclusivamente desde [34] en esas alturas, o directamente desde el caso de alturas menores de su prueba. Fijamos una sucesión finita de exponentes desde $9/5$ hasta $b$ con diferencias a lo sumo $\delta/2$. Si (Caja) está disponible hasta el exponente anterior, en las cajas del exponente siguiente la mayor altura auxiliar satisface $l_0\le 1+C\ell^{b_\mathrm{siguiente}-\delta}$, menor que la anterior con margen de potencia. Por tanto las estimaciones anteriores dan (Hip) en toda la banda nueva. Con esta información el argumento de (Caja) ya se aplica a toda esa banda. Para exponentes entre $9/5$ y $2$ se usa la misma prueba de (Caja) con meta $C_\epsilon\ell^\epsilon\sqrt{q_m}$, como se detalla en el lema. La inducción no requiere uniformidad de las constantes cuando $x\uparrow1/4$. En cada paso las afirmaciones valen para todo $\epsilon>0$, de modo que las pérdidas de aplicaciones anteriores pueden tomarse tan pequeñas como haga falta. Concluimos (Hip) y (Caja) para todo $x<1/4$ del rango considerado.

## 9. El híbrido global y el costo medio del cambio de pendiente

**Corolario.** Habiendo probado (Hip) para cada $0\le x<1/4$, obtenemos para $k=\ell^{\nu+o(1)}$ con $3\le\nu<\infty$ fijo y $Q=k/\ell$,

$$
\boxed{\displaystyle
\mathbb{E}\big(k\theta(\ell)-E_k\big)_+
\le C_\epsilon Q\,\ell^{-5/8+\epsilon}.}                    \tag{Glob}
$$

Elegimos $x<1/4$ suficientemente grande para que $1/2+x/2>5/8-\epsilon/2$. Tomamos $m\sim\ell^{2+x}$ y reservamos en cada extremo $n_0=\lceil k\ell^{-3/4}\rceil$ filas. Por $\nu\ge3$ y $x<1/4$, el cociente $m/n_0$ tiende a cero con margen de potencia. Partimos el resto en franjas equilibradas de tamaños $\sim m$ y usamos el orden de [34, §9]. Sea $V_i$ el óptimo libre sujeto a visitar todas las filas de las primeras $i$ franjas y $\Delta_i=V_{i-1}-V_i$ cuando es finito. En $\mathcal{H}=\{E_k\le k\theta(\ell)\}$, salvo excepción de potencia arbitraria, el óptimo plano reflejado visita todas las filas interiores. En efecto omitir alguna implica perder al menos una reserva salvo una fila, y la diferencia de formas libres es de orden $\sqrt\ell n_0$, mayor con margen de potencia que $Q+\sigma$. Por tanto ahí

$$
E_k\ge\sum_i\Delta_i,\qquad
V_i\ge t+2\sqrt{tk}-O_{\log}(Q).
$$

Para una franja de $m_i\sim m$ filas, con $r$ anteriores y $n$ posteriores, basta tratar $\Delta_i<m_i\theta(\ell)$. Sean $a,b$ los tiempos de corte de una cadena de $V_i$ en la franja. La sustitución libre desde $a$ está permitida en $V_{i-1}$, luego el tramo en $m_i+n$ filas tiene déficit libre a lo sumo $\Delta_i\le C q_m\ll s_m$. En particular $D_\mathrm{tot}(a,b)\le\Delta_i$ en la franja. Por las tangentes de [34, (8)] para la reserva posterior y la anterior se tiene

$$
\lambda_b=(t-b)/n,\qquad
\left|\frac{\lambda_b}{\ell}-1\right|
\lesssim_{\log}\eta_n,\qquad
\eta_n=\sqrt{\frac{Q}{\sqrt\ell\,n}}
=\ell^{-3/4}\sqrt{k/n}.
$$

En la entrada se usa la misma cota con $n+m_i$ en vez de $n$ para la pendiente $(t-a)/(n+m_i)$, y $b\ge c(r+m_i)\ell$. Estas estimaciones son uniformes porque $\eta_{n_0}=O(\ell^{-3/8})$ y $\sqrt\ell n_0\gg Q+\sigma$. Aplicando [34, (Dur), (9)] al tramo desde $a$ resulta $|b-a-m_i\lambda_b|\lesssim_{\log}w_{m_i}$.

Usamos la lista exterior para el híbrido de [34, §9]. Recordemos que, en el corredor determinista recién descrito, la lista se forma con los perfiles exteriores $A_0$ de las visitas anteriores y $B_0$ libre en el sufijo, comparando los máximos de

$$
B_0(b)+\sup_{a:\,|b-a-m_i\lambda_b|\le C\log^C(2+kt)w_{m_i}}
\{A_0(a)+(b-a)+2\sqrt{(b-a)m_i}\}.
$$

El error de reemplazar el libre de la franja por su forma es $O_{\log}(s_m)$ en los pares admitidos y $\Delta_i=O(q_m)\ll s_m$. Las celdas de salida retenidas están por tanto a distancia de altura $O_{\log}(s_m)$ del máximo. El remuestreo binomial sobre las dos vecinas de longitud $w_{m_i}\log^{K}(2+kt)$ se hace en $B_0$, en la pendiente local de la celda. Las dos vecinas caben porque $m\ll n_0$, y su desequilibrio es del orden de la raíz de la longitud salvo logaritmos por [34, §9]. Por eso la prueba allí da $O_{\log}(1)$ pares de celdas en esperanza, independientes de la franja e incluyendo los cortes elegidos fuera de la excepción regular. En efecto, una celda de salida de longitud $w_{m_i}$ requiere sólo $O_{\log}(1)$ celdas de entrada, ya que $b\mapsto b-m_i\lambda_b$ tiene pendiente $1+m_i/n$. En particular no hace falta imponer $\eta_n\le\ell^{-1/2}$. En cada par la pendiente de referencia es la del centro de salida. Se aplica (Caja) con esa pendiente. Al cambiarla por $\ell$, el costo adicional es $O_{\log}(q_m(\eta_n+\ell^{-1}))$ por la expansión de $\theta$ y $w_m/(n\ell)\lesssim\eta_n$ en el rango considerado.

Al sumar, lo decisivo es mantener la dependencia en $n$. Las distancias $n_i$ de las franjas al extremo final difieren de una franja a la siguiente en $\asymp m$, con $n_i\ge n_0\gg m$. Por comparación con la integral de $u^{-1/2}$ se obtiene

$$
\sum_i m_i\eta_{n_i}\le C k\ell^{-3/4}.
$$

Sumando los supremos positivos en las listas sin condicionar las leyes interiores a la selección ni a $\mathcal{H}$, y añadiendo las reservas, obtenemos

$$
\mathbb{E}(k\theta(\ell)-E_k)_+
\le C_\epsilon Q\ell^{-1/2-x/2+\epsilon/2}
+O_{\log}(Q\ell^{-3/4}+n_0/\ell).
$$

Aquí se aplicó (Caja) con exponente auxiliar $\epsilon/4$, absorbiendo logaritmos y usando $q_m^{-1/2}\asymp\ell^{-1/2-x/2}$. Esto demuestra (Glob).

## 10. La forma, la ventana crítica y el campo

### 10.1. Los dos signos del defecto

Sea $\nu\ge3$ fijo. Por [D, (PI), (C1)] se tiene

$$
|\mathbb{E} S_k-k\theta(\ell)|
\lesssim_{\log}\ell+\sqrt Q+\frac{k^{2/3}}\ell
+\frac{Q}{D^{1/2}k^{5/18}}.
$$

Cada término de la derecha es $O(Q\ell^{-5/8})$ con margen de potencia. Con $c=k\theta(\ell)$ usamos la identidad

$$
\mathbb{E}|E_k-c|=2\mathbb{E}(c-E_k)_++\mathbb{E}(E_k-S_k)+\mathbb{E} S_k-c.
$$

El primer sumando se acota por (Glob) y en el segundo basta (UnC). Como $|c-\kappa Q+b_P R|\lesssim Q/\ell$, queda demostrado (A). Esta prueba del valor físico usa la media de $S_k$ en la caja grande. Su concentración sólo hizo falta en las cajas auxiliares.

**Identificación de la forma.** En la convención de [D] se tiene

$$
\gamma(\ell)=\lim_{n\to\infty}\frac1n\mathbb{E} h_F(n\ell,n+1),\qquad
b_\ell=\ell^{3/2}\big(\gamma(\ell)-\ell-2\sqrt\ell+\kappa/\ell\big).
$$

Fijamos $k_0=\lceil\ell^4\rceil$, $t_0=k_0\ell$ y usamos $Q_0,R_0$ en esas dimensiones. Por [D, (D2)] la distancia en primera media entre $(\kappa Q_0-E_{k_0})/R_0$ y $b_\ell$ es $O_\epsilon(\ell^{-1/2+\epsilon})$. Por (A) la distancia a $b_P$ es $O_\epsilon(\ell^{-1/8+\epsilon})$. Por tanto

$$
\boxed{\displaystyle
\gamma(\ell)=\ell+2\sqrt\ell-\frac{\kappa}{\ell}
+\frac{b_P}{\ell^{3/2}}
+O_\epsilon(\ell^{-13/8+\epsilon}).}                \tag{Forma}
$$

Así $b_\ell\to b_P$. En [D, (DC)] se puede sustituir $b_\ell$ por $b_P$ para todo $3/4<a<1$. Es una afirmación en escala $R$, que en ese rango es mayor que $\sigma$.

### 10.2. Exponente de la comparación puntual

Al dividir (A) por $\sigma$, el factor relevante es

$$
\frac{Q\ell^{-5/8}}{\sigma}
=k^{2/3}\ell^{-17/8}
=\ell^{2\nu/3-17/8+o(1)}.
$$

Para $\nu<51/16$ se puede elegir $\epsilon>0$ que conserve la convergencia a cero. Esta desigualdad equivale a $a<51/67$. En $a<3/4$ se usa [34] y $R/\sigma=o(1)$. En consecuencia por el límite libre de [M] y la comparación entre semilla y plano de [M, Teo. 3.3], para $0<a<51/67$ y $S\le G\le F$ se tiene

$$
\boxed{\displaystyle
\frac{h_G(t,k)-\big(t+2\sqrt{tk}-\kappa k^2/t+
b_P\, k^{5/2}/t^{3/2}\big)}
{\sqrt t\,k^{-1/6}}\ \Longrightarrow\ \mathrm{TW}_{\mathrm{GUE}}.}         \tag{TW}
$$

Aquí $S$ sin subíndice designa la condición inicial semilla. El cociente $R/\sigma=(k/t^{3/4})^{8/3}$ da el signo y la magnitud del desplazamiento. Si $k\sim\lambda_0 t^{3/4}$ con $\lambda_0>0$, al conservar el centro anterior $g-\kappa Q$ el límite es $\mathrm{TW}_{\mathrm{GUE}}+b_P\lambda_0^{8/3}$.

### 10.3. Convergencia uniforme sobre compactos

Usamos las coordenadas de [K]. Sean $K=T^{a+o(1)}$, $\ell=T/K$, $\beta=1+\ell^{-1/2}$, $\tau=2TK^{-1/3}\beta^{1/3}$, $\sigma_n=\sqrt T K^{-1/6}\beta^{2/3}$, $Q=K/\ell$ y $R=Q/\sqrt\ell$. Con $h=t-s$, $\zeta=y-x$ ponemos

$$
\begin{aligned}
\Psi_n(x,s)&=(Ts+\tau x,\lfloor Ks\rfloor),\\
\chi_n^{(P)}&=(T+2\sqrt{TK}-\kappa Q+b_P R)h+\beta\tau\zeta .
\end{aligned}
$$

Sea $B_n^{G,\mathrm{raw}}$ la altura reiniciada entre los extremos transformados. En el acoplamiento de [K], para cada $0<a<51/67$ y cada compacto $\mathcal{C}\subset\{(x,s;y,t):s<t\}$,

$$
\boxed{\displaystyle
\sup_{S\le G\le F}\sup_{\mathcal{C}}
\left|\frac{B_n^{G,\mathrm{raw}}-\chi_n^{(P)}}{\sigma_n}
-\mathcal{L}(x,s;y,t)\right|
\xrightarrow{\mathbb{P}}0 .}                           \tag{DL}
$$

En el entorno original se concluye convergencia en ley para la topología uniforme en compactos. Si $K\sim\lambda_0 T^{3/4}$, omitir $b_P R h$ del centro añade $b_P\lambda_0^{8/3}(t-s)$ al campo límite.

**Transferencia.** Detallamos la aplicación de [D, §11] para precisar la uniformidad necesaria. En cada rectángulo de una malla fija se usa la comparación puntual en los mismos relojes que el libre. Las dimensiones locales tienen los mismos exponentes que las globales. Por unión finita se transfiere el límite conjunto del libre en esa malla. La tensión puntual de (TW) para todas las sucesiones del intervalo da la hipótesis de [D, (Am)] con $b=b_P$ y $a_*=51/67$.

En los conectores de [K, §3], $m=Kh+O(1)$, $V=Th+\tau\zeta+O(1)$ y $|\tau\zeta|/(Th)=O((Kh)^{-1/3})$. Por Taylor,

$$
\frac{|m^{5/2}/V^{3/2}-Rh|}{\sigma_n h^{1/3}}
\le C\frac{(Kh)^{-1/3}+(Kh)^{1/3}}{\ell^2}.
$$

Para $m^2/V-Qh$ vale la misma cota con $\ell^{3/2}$ en el denominador. Ambas son $o(1)$ pues $K^{1/3}=o(\ell^{3/2})$ y $Kh$ es divergente. En los últimos enlaces arbitrarios de longitud $h\asymp K^{-7/10}$ se tiene $Rh/\sigma_n=O(K^{-1/30}/\ell^2)$, y análogamente $Qh/\sigma_n=O(K^{-1/30}/\ell^{3/2})$. La cola inferior de los demás conectores se obtiene de [D, (Am)] con exponente estrictamente entre $\nu$ y $51/16$. El potencial $\chi_n^{(P)}$ es exactamente aditivo. Quedan así las hipótesis del argumento de [K, §§3–5] de redondeo interior y exterior, con paso de semilla a plano, lo que prueba (DL).

## 11. Extensión del rango y orden de las nuevas estimaciones

Hasta aquí se obtiene $a<51/67$. Damos una mejora que se puede revisar por separado. Fijamos el nuevo exponente de error relativo $\xi=2/3$. El objetivo de esta parte es

$$
\boxed{\displaystyle
\mathbb{E}|E_k-\kappa Q+b_P R|\le C_\epsilon Q\ell^{-2/3+\epsilon},
\qquad k=\ell^{\nu+o(1)},\quad \nu\ge3 .}                  \tag{A+}
$$

Lo que cambia es el tratamiento de las trayectorias que compiten con la canónica. Para excursiones cortas, además de la presencia de dos omisiones se exige un casi empate entre alternativas separadas. Para las largas, antes de pedir la separación se descuentan los costos de las visitas en bloques disjuntos. La primera operación mejora la cota de ambos signos para las excursiones cortas. La segunda permite una altura de franja $\ell^{7/3}$, para la que el costo bruto ya excede la escala de fluctuaciones del libre.

**Estimaciones disponibles al comienzo.** Se usa (Caja) de la primera parte hasta $\ell^{54/25}$, incluida cualquier constante multiplicativa fija. Sólo se aplicará a bloques de altura menor que la de las franjas a las que se desea extenderla. La estimación (Conc) y su consecuencia (Conc1) se usan hasta $k\le C\ell^{7/3}$. Para ese rango la prueba de la sección 4 se mantiene literalmente. En (Big) el peor cociente $\sqrt H/s_m$ se da en la altura mínima, que se conserva. El conteo necesita $k^{1/3}\ll\ell$, que todavía vale. Finalmente,

$$
\sqrt q\,(\ell^{-2/3}+k^{-1/3})=O(1)
\qquad (k\le C\ell^{7/3}),
$$

pues $\sqrt{q}\lesssim\ell^{2/3}$ y $7/18<1/2$. Por tanto también se conserva la estimación del exceso de la canónica usada en (R3). No se necesita aplicar (Caja) en altura $\ell^{7/3}$ para establecer ninguna de estas afirmaciones.

**Orden lógico.** Primero se mejora (ParC) al incluir un tercer ensayo. Después se prueba un control simultáneo de los costos de subfranjas mediante la independencia de filas disjuntas. Con él se acota el ahorro de los arcos. Recién entonces se aplica el argumento de bordes y se pasa al híbrido global. En el último paso se controla el cambio de pendiente en promedio como en la sección 9.

## 12. Dos omisiones y un casi empate en un tercer bloque

Se puede mejorar (UnC) y el costo de las excursiones cortas cobrando a la vez dos omisiones y la separación de dos cadenas. Trabajamos en una caja determinista de $M\ge\ell^{9/5}$ filas de tamaño polinómico y duración $t=M\lambda$, $\lambda\asymp\ell$. Escribimos $D_\lambda=\sqrt\lambda$, $q_M=M/\lambda$, $w_h=\lambda h^{2/3}$, $s_h=\sqrt{w_h}$, $\Lambda=\log(2+Mt)$ y $m=\lceil\Lambda^{12}\rceil$. Usamos las listas y la prueba de (Dos) de la sección 6.

### 12.1. El costo de tres ensayos simultáneos

Sea $b=\ell^\delta$ con $0<\delta<1/10$. Una fila es evitable si alguna cadena de déficit $\le b$ la omite. Para dos filas distintas $r,r'$ a distancia al menos $\ell$ de los bordes sea $V_{r,r'}$ el evento de que ambas sean evitables. Para un corte determinista $f$ a distancia al menos $\ell$ de los bordes y a más de $100m$ filas de $r,r'$, sea $T_f$ el evento de que dos cadenas de déficit $\le b$ crucen por ahí con separación temporal $\ge10m\lambda$. Se admiten cuatro cadenas diferentes. Entonces

$$
\begin{aligned}
\mathbb{P}(V_{r,r'})&\lesssim_{\log} b^{10}\ell^{-2},\\
\mathbb{P}(V_{r,r'}\cap T_f)&\le
C_\epsilon b^{11}\ell^{-2+\epsilon}/D_\lambda
\qquad(\epsilon>0).
\end{aligned}                                                     \tag{ParS}
$$

**Dos extensiones de las listas.** En la construcción de (Dos), para localizar los cortes de las bandas de las dos filas, aumentamos el déficit *global* admitido a $2D_\lambda$. Esto no modifica las cotas, pues en los tramos de $n\gtrsim m$ filas se tiene $2D_\lambda\le s_n$ para $\ell$ grande, y el error $H$ de la función sustituta ya domina $2D_\lambda$. El primer prefijo y el último sufijo tienen aquí al menos $\ell/2$ filas. La banda o las dos bandas son las de (Dos), sin ninguna restricción sobre la distancia entre ambas. Cada testigo usa una lista propia, la entrada de la primera banda para el de menor índice y la salida de la última para el otro.

Las cardinalidades $Z_i$ satisfacen $\mathbb{E} Z_i^p\le C_{A,p}$ para cada entero fijo $p\ge1$. En efecto, para $j\le p$ índices de celdas a distancias mutuas $\ge8$, se hacen simultáneamente los desplazamientos de los puentes en sus ampliaciones disjuntas. Para índices dados el mapa es inyectivo y el cociente de pesos está acotado inferiormente por una constante positiva que depende de $p$. Cada celda desplazada tiene ahora supremo mayor que el máximo original. Se recuperan en la imagen los índices salvo multiplicidad acotada eligiendo una celda máxima, suprimiendo los índices a distancia $\le3$ de ella y repitiendo $j$ veces. Cada elegida dista a lo sumo uno de un índice buscado y los otros siguen disponibles. La suma de las probabilidades de retención simultánea es por tanto acotada para las $j$-tuplas separadas. Basta considerar momentos factoriales en cada una de las ocho clases de residuos. El argumento vale asimismo para la lista de entrada de una sola banda interior de $m$ filas.

**Los umbrales locales.** Denotemos por $\mathcal{B}$ la existencia de los dos ensayos de gradientes de (Dos) en las celdas de las listas anteriores, usando ahora en (Par2) umbrales $b,b+1$. Entonces

$$
\mathbb{P}(\mathcal{B})\lesssim_{\log} b^{10}\ell^{-2}.
$$

En efecto, tres gradientes por lado para una llegada cuestan un factor adicional a lo sumo $O(b^6)$ en (Dos). Para dos llegadas con lecturas disjuntas el factor es $O(b^8)$. Si sus tiempos están próximos, con diferencia $a\le\lambda$, el gradiente transportado en cada exterior admite tolerancia $O_{\log}(b+\sqrt{1+a})\le O_{\log}(b\sqrt{1+a})$. Por (Par1) el costo de los dos exteriores es a lo sumo $O_{\log}(b^6\ell^{-2}\min\{1,(1+a)/\lambda\})$, cota también válida si $a>\lambda$ omitiendo los transportes. En los tercios interiores el costo es $O_{\log}(b^2/(1+a))$ por tercio. Se integra como en (Dos) y se suman los pares de celdas por los segundos momentos. Esto prueba la primera línea de (ParS), pues $V_{r,r'}$ implica $\mathcal{B}$ salvo excepción de potencia arbitraria. Además, si se agregan a la caja hasta $D_\lambda$ marcas en otras filas fuera de las bandas, las cadenas originales siguen teniendo déficit $\le 2D_\lambda$ y los ensayos locales permanecen válidos. Para recuperar $\mathcal{B}$ en la nueva caja sólo se requieren las listas de esa caja.

**Variación del número de marcas.** Sea $U$ la banda de $m$ filas inmediatamente después de $f$. Es disjunta de las bandas de $\mathcal{B}$. Por (Dur), en $T_f$ un testigo entra en $U$ en una celda $I=[z,z+m\lambda)$ de la partición de paso $m\lambda$ y dura en $U$ entre $m\lambda/2$ y $2m\lambda$. El otro atraviesa $U$ enteramente fuera de $J_I=[z-m\lambda,z+4m\lambda]$. El intervalo ampliado cabe en $[0,t]$ por los márgenes y (Dur).

Fijamos $I$ y el exterior de $U\times J_I$. Para los relojes del interior se toman las primeras $n$ marcas de una lista infinita independiente de puntos uniformes en ese rectángulo, con $n$ de Poisson de media $\xi=5m^2\lambda$ independiente de la lista. Salvo excepción de potencia arbitraria, $|n-\xi|\le C_A\Lambda\sqrt\xi$. Sea $P_n$ el máximo para cadenas con entrada en $I$ y duración en $U$ entre $m\lambda/2$ y $2m\lambda$. Sea $P_*$ el máximo para cadenas que atraviesan $U$ enteramente fuera de $J_I$. Este último no depende de $n$. La contribución de la celda exige $|P_n-P_*|\le b$.

Para cada $n$ regular fijamos un optimizador de $P_n$ y sus cortes, usando sólo el exterior y las primeras $n$ marcas. Una nueva marca se puede añadir sin mover los cortes si cae en la fila activa en su instante. La probabilidad condicional de ello es al menos $1/(10m)$, pues la duración activa es $\ge m\lambda/2$ y queda dentro de $J_I$. Todas las marcas favorables pueden insertarse a la vez. Con $l=\lceil m^3 b\rceil$, Chernoff y una unión polinómica dan $P_{n+l}>P_n+2b$ simultáneamente para todos los $n$ regulares salvo una excepción de potencia arbitraria en la ley de la lista. Por monotonía quedan a lo sumo $l$ índices contribuyentes.

Para cada índice contribuyente se comparan los pesos de Poisson de $n$ y $n+d$, $1\le d\le\lfloor D_\lambda\rfloor$. Los segundos son al menos una fracción fija del primero porque $D_\lambda\Lambda/\sqrt\xi=o(1)$. En las imágenes se mantienen las cadenas originales junto con sus cortes. El libre sube a lo sumo en $d$ y se permiten nuevas marcas sin recoger. Por la observación anterior se tiene $\mathcal{B}$ en la imagen salvo excepción de las listas. Además, la entrada en $I$ del primer testigo se localiza por la lista de la banda $U$ para déficit global $\le2D_\lambda$. Sea $Z$ el número de celdas de paso $m\lambda$ que intersectan esa lista, ahora en la caja imagen. Se tiene $\mathbb{E} Z^p=O_{\log}(1)$ para cada $p$ fijo, pues una celda de la lista tiene longitud $\lambda\Lambda^K$ y sólo intersecta un número polilogarítmico de las celdas ensayadas.

Para cada $I$, la multiplicidad inversa por índice imagen es a lo sumo $l$. Tras volver en cada sumando a la ley original y sumar en $I$ resulta

$$
\mathbb{P}(V_{r,r'}\cap T_f)
\le C\,\frac{l}{D_\lambda}\mathbb{E}[Z\mathbf{1}_{\mathcal{B}}]
+O_A(\ell^{-A}).
$$

Las excepciones de las listas en las imágenes se pagan en esa ley después de la comparación, con una unión polinómica sobre $I$. Por Hölder, $\mathbb{E}[Z\mathbf{1}_{\mathcal{B}}] \le(\mathbb{E} Z^p)^{1/p}\mathbb{P}(\mathcal{B})^{1-1/p}$. Eligiendo $p>4/\epsilon$ y absorbiendo logaritmos se prueba (ParS).

### 12.2. Una cota común para los dos signos

Sean $u=\lceil\ell^{1/8}\rceil$, $L_0=\lceil\ell^{3/4}\rceil$. Considérese el conjunto $\mathcal{X}$ de omisiones $r$ de la canónica $\pi$ a distancia $\ge20\ell$ de los bordes con la siguiente propiedad. Hay una rival de déficit $\le b$ y un arco entre dos marcas comunes consecutivas, admitiendo los extremos ficticios, cuyas filas $i,j$ satisfacen $i<r<j$. Si $a=j-i$, se pide además que $a\ge L_0$ o que exista otra fila evitable $r'\ne r$ a distancia $\le6\max\{a,u\}$ de $r$. Para cada $\epsilon>0$, eligiendo $\delta>0$ suficientemente pequeño según $\epsilon$, se tiene

$$
\mathbb{E}|\mathcal{X}|\le C_\epsilon q_M\ell^{-3/4+\epsilon}.
\tag{DosA}
$$

Para $a\ge L_0$ se repite [D, (AL)] con presupuesto $b$. En la escala $h\le a<2h$ se aplica (Sep) en dos bloques interiores del arco como allí, y (AC1) con portadora canónica para contar las omisiones a distancia $\le3h$ de los cortes separados de la malla, restringidas a las filas a distancia $\ge20\ell$ de los bordes. Las hipótesis de ambos lemas se cumplen pues $b/s_h$ decrece como potencia y $h\ge L_0/2$. Por solapamiento polilogarítmico el costo es $O_{\log}(q_M b/s_h)$. En efecto, cada fila interior tiene probabilidad de omisión canónica $O_{\log}(\ell^{-1})$ por la versión de (Dos) para una sola fila y déficit cero. Se toma una banda de $2m+1$ filas y la lista exterior de entrada. Para cada celda se aplica Mecke en la llegada y se exigen dos gradientes por lado, a costo $O_{\log}(\ell^{-2})$ por unidad de tiempo de integración en una ventana de longitud $O_{\log}(\ell)$. La lista tiene media acotada y es independiente de la banda. Al sumar las escalas resulta $O_{\log}(q_M b\ell^{-3/4})$.

Para $a<u$ basta la primera línea de (ParS), con costo $O_{\log}(Mu b^{10}\ell^{-2})$. Para $u\le a<L_0$ se usan escalas diádicas $h\le a<2h$. Se toman tres bloques de $\lfloor h/100\rfloor$ filas de la partición fija, contenidos en el arco y separados entre sí por al menos $h/10$, por ejemplo dentro de las franjas de fracciones $[1/8,1/4]$, $[7/16,9/16]$ y $[3/4,7/8]$. Por (Dur) y (Sep), en cada una de las tres mallas hay un corte con separación $\ge w_h/\Lambda^3\ge10m\lambda$. Al menos uno de esos cortes está a más de $100m$ filas de ambas filas ensayadas. Para cada $r$ hay $O_{\log}(1)$ cortes candidatos porque están a distancia $\le2h$. Hay $O(h)$ opciones de $r'$. Se cumplen los márgenes de (ParS) pues $L_0=o(\ell)$. La segunda línea de (ParS), con $\epsilon/3$ en vez de $\epsilon$, da el costo por escala

$$
O_{\log}\big(C_\epsilon Mh b^{11}\ell^{-2+\epsilon/3}/D_\lambda\big).
$$

La suma es dominada por el extremo superior. Estos tres cálculos dan (DosA), por ejemplo con $\delta<\min\{1/100,\epsilon/40\}$.

**Construcción global.** Para $k=\ell^{\nu+o(1)}$ con $\nu\ge3$ fijo, $M=k$ y $\lambda=\ell$,

$$
\mathbb{E}(E_k-S_k)_+\le C_\epsilon
\left(\ell^{1+\epsilon}+Q\ell^{-3/4+\epsilon}\right).
\tag{UnP}
$$

Descartamos las reservas de $20\ell$ filas y $\mathcal{X}$. Para cada omisión restante $r$ se elige un óptimo que visita $r$ y el arco correspondiente de pérdida $c_r$ como en [D, §10.2]. En el evento regular $c_r\le\Lambda^C\le b$. Por (DosA) y la definición de $\mathcal{X}$, su longitud $a_r$ es menor que $L_0$, el injerto visita todas las filas estrictamente intermedias y no hay otra omisión canónica a distancia $\le6d_r$, donde $d_r=\max\{a_r,u\}$. En efecto, toda fila omitida por el injerto sería evitable por la cadena obtenida al insertarlo solo. Los intervalos de filas entre $r-2d_r$ y $r+2d_r$ son disjuntos porque cada par de centros dista más de seis veces el mayor de sus $d_r$. En las dos filas extremas la reparación global de [M, §12] conserva el corte canónico, pues toda cabeza de racha es una omisión y las rachas tienen longitud acotada en el evento regular. Se inserta en cada intervalo el tramo canónico con el injerto y se mantiene fuera la reparación global. Como en [D, §10.2] sólo se paga además $O_{\log}(1)$ por descarte. Las excepciones se pagan allí por momentos del total de marcas. Esto da (UnP).

**Ahorro interior para (Hip).** Sea $J$ un intervalo con márgenes $\ge\alpha M$, $\alpha>0$ fijo. En la descomposición entre marcas comunes de $\pi$ y un óptimo que visita $J$, denotemos por $d_e$ la pérdida del arco $e$ respecto de $\pi$ y por $S_e$ la suma de los $c_r$ en las filas de $J$ estrictamente interiores a él. Entonces

$$
\mathbb{E}\sum_{e:\,j-i\le2\ell}(S_e-d_e)_+
\le C_\epsilon q_M\ell^{-3/4+\epsilon}.                 \tag{ChP}
$$

En caso inviable se pone la suma igual a cero. En un arco que contribuye, el injerto aislado tiene déficit $d_e\ge c_r$ en cada fila ensayada. Por tanto hay al menos dos omisiones canónicas en su interior en $J$. Además, por [34, (SP)] con parámetro $\delta/2$ y el control simultáneo de los $c_r$, $d_e<S_e\le O_{\log}(\ell^{\delta/2})\le b$ salvo excepción de potencia arbitraria. Para (SP) se puede subdividir el intervalo en un número acotado de partes de longitud $\le\ell$. Cada omisión cobrada pertenece a $\mathcal{X}$, pues la otra es evitable con déficit cero y está a distancia a lo sumo la longitud del arco. Cada una se cobra a lo sumo una vez, con peso $O_{\log}(1)$. Aplicamos (DosA) con una potencia menor que $\epsilon$ y pagamos las excepciones por momentos como antes. No hay término de borde, dado que $\alpha M\gg\ell$.

## 13. Reoptimización antes de la primera anticoncentración

Extendemos la estimación de ahorro hasta $M\le C\ell^{7/3}$. El presupuesto bruto de una excursión puede superar $s_h$. Primero lo reducimos simultáneamente para todas las excursiones mediante una suma de variables independientes en franjas disjuntas. Para encontrar cortes separados se usará el déficit *local* de los tramos originales.

Escribimos $s_l=\sqrt\lambda\,l^{1/3}$, $w_l=s_l^2$, $q_l=l/\lambda$ con $\lambda\asymp\ell$. Usamos $K$ para factores polilogarítmicos y $0<\rho<10^{-3}$, que se puede disminuir. Las dimensiones globales son de orden polinómico en $\ell$. En esta sección se usa (Caja) sólo hasta $C\ell^{54/25}$, dentro del rango ya demostrado. En particular no se usa su extensión a $7/3$.

### 13.1. Duraciones con presupuesto grande

En una franja de $H$ filas y pendiente $\mu\asymp\ell$, para una cadena de déficit libre $\le b$, la duración $V_l$ de cualquier subfranja de $l\le H$ filas cumple

$$
|V_l-l\mu|\le K w_l(1+b/s_l) .                            \tag{Dur+}
$$

Esto vale simultáneamente salvo excepción de potencia arbitraria, si $l\ge\ell^c$ y $(1+b/s_l)l^{-1/3}\le\ell^{-c}$ para algún $c>0$ fijo. Aquí y en lo que sigue se admiten cortes entre marcas y sus dos límites laterales.

En efecto, para $H\le2l$ usamos la tangente de la prueba de [34, (Dur)]. La cota inferior de la cadena respecto de la tangente es ahora $-K s_H-b$. La cota superior en la subfranja conserva el término $-c' s_l|V_l-l\mu|/w_l$, y los dos complementos cuestan a lo sumo $K s_H$. El redondeo de la pendiente se absorbe igual que allí. Para $H>2l$ usamos la cadena de subfranjas anidadas de esa prueba. Cada una tiene déficit $\le b$ por sustitución. Los errores relativos en pendiente se suman según las dos progresiones geométricas de términos $K r^{-1/3}$ y $K b/(\sqrt\ell\,r^{2/3})$ para los tamaños $r\ge l$. La hipótesis mantiene la pendiente en el rango ampliado a lo largo de la inducción. Esto prueba (Dur+).

### 13.2. Un ahorro simultáneo conservando cortes prescritos

Ponemos

$$
\ell^{39/20}\le h\le C\ell^{7/3},\qquad
l=\lceil h\ell^{-21/100}\rceil,\qquad
B_h=q_h\ell^{-1/5}.
$$

Sea $P$ una franja de $H\asymp h$ filas y duración $H\mu$, $\mu\asymp\ell$. Se consideran todas las cadenas $\gamma$ de déficit libre en $P$ a lo sumo $K\ell^\rho q_h$ que visitan cada fila de un intervalo $I\subseteq P$. Para cualquier lista de a lo sumo seis cortes de $\gamma$ en $P$ se pueden reemplazar tramos dentro de $I$ por óptimos libres, conservando los extremos y los tiempos de esos cortes, con ganancia al menos

$$
|I|\theta(\lambda)-B_h                         \tag{Sub}
$$

si $|\mu/\lambda-1|\le K\ell^{-1/4}$, en particular si $\lambda=\mu$. La afirmación es simultánea salvo excepción de potencia arbitraria, también para los extremos y pendientes móviles. Los reemplazos no tienen que seguir visitando $I$.

Hay otra versión para el arco $e$ de (Arc) con ahorro positivo, $h\le j-i<2h$, $I=J\cap(i,j)$, en la caja global de pendiente $\lambda$. Aplicada a la rival injertada $\gamma_e$ da una trayectoria libre con los cortes prescritos y déficit global

$$
\le B_h .                            \tag{SubA}
$$

Se entiende que los cortes exteriores al arco se conservan también.

**Localización para la suma de bloques.** Escribamos $h=\ell^y$ y $l\asymp\ell^a$, $a=y-21/100$. De aquí $87/50\le a\le2.13$. Para (SubA) tomamos como $P$ las filas del arco ampliadas en $2\lceil h\rceil$ por lado, recortando en los extremos de la caja. Los extremos de $P$ son comunes a $\pi$ y $\gamma_e$, pues fuera del arco se usa la propia canónica. Se completan los cortes vacíos con la misma convención. Por (Dur) sobre $\pi$, $\mu/\lambda=1+O_{\log}(h^{-1/3})$. El déficit de $\gamma_e$ en $P$ es $d_e\le K\ell^\rho q_h$ por (SP). Los bloques usados en $I$ admiten ampliación en $l$ filas por lado en $P$, por los márgenes de $J$ en la caja global y por $l\ll h$.

En ambos casos ponemos $b=K\ell^\rho q_h$. Dado el tiempo inicial de $P$ y la pendiente $\mu$, todo corte está a distancia $K w_h(1+b/s_h)$ de la interpolación lineal. Para verlo se usa (Dur+) en la mayor de las dos partes. La duración de cada bloque de $l$ filas, o de su ampliación a $3l$, difiere de la lineal en a lo sumo $K w_l(1+b/s_l)$. Las hipótesis de (Dur+) valen pues

$$
b/s_h\lesssim_{\log}\ell^{\rho+1/18},\qquad
b/s_l\lesssim_{\log}\ell^{\rho+113/900}.
$$

Fijamos en una malla unitaria los dos extremos temporales de $P$ con error a lo sumo uno. Para cada bloque basta ensayar pares deterministas de celdas de tamaño $w_l$ en número a lo sumo

$$
K(h/l)^{2/3}(1+b/s_h)(1+b/s_l)
\le K\ell^{c(y)+2\rho},                            \tag{Cel}
$$

donde

$$
c(y)=\frac{7}{50}
+\left(\frac{2y}{3}-\frac32\right)_+
+\left(\frac{2y}{3}-\frac{143}{100}\right)_+.
$$

La primera celda se localiza por posición, la segunda por duración. Las mallas pueden usar $\ell l^{2/3}$ en vez de $w_l$, subdividiendo por un factor constante. La pendiente $\lambda'$ de los centros de cada par cumple

$$
|\lambda'/\mu-1|\le K l^{-1/3}(1+b/s_l)
\le K\ell^{-2/5}.
$$

La última cota sigue ya de $a\ge87/50$ y $113/900+\rho<0.13$.

**Variables independientes.** En $I$ tomamos los bloques completos de una malla determinista de paso $l$. Para cada bloque $U$ de la malla en $P$ usamos el supremo de $(l\theta(\lambda')-D_\mathrm{tot})_+$ en todos los pares de (Cel), con el centro correspondiente a cada par. En la versión (SubA) añadimos el supremo del exceso positivo en la canónica de la ampliación, también con su centro por par, usando el mayorante local de (R3). En ambos casos se puede usar cero para bloques no candidatos. Para la segunda versión sólo se ensayan bloques con ampliación contenida en $P$. Truncamos cada suma en $L=K\ell^\rho q_l$, con constante suficientemente grande. Esto conserva la dominación de los excesos necesarios en los cortes reales salvo excepción de potencia arbitraria, por (SP) en $\pi$, la cota de $c_r$ y $D_\mathrm{tot}\ge0$.

Denotemos las variables así obtenidas por $Z_U$. Cada una depende sólo de los relojes de la ampliación y de datos deterministas. Por (Caja) y el control de los dos excesos de (R3),

$$
\mathbb{E} Z_U\le K\ell^{c(y)+3\rho}\sqrt{q_l}
\le K q_l\ell^{-11/50}.
$$

En efecto, $(a-1)/2-c(y)$ es cóncava. Vale $23/100$ en $y=39/20$ y $433/1800$ en $y=7/3$. Ambos valores superan $11/50+3\rho$, y se admite el factor fijo $C$ en la altura máxima. Con los extremos de malla y la franja fijos, los $Z_U$ de cada clase de índices módulo cuatro son independientes. Su suma tiene media a lo sumo $K q_h\ell^{-11/50}=o(B_h)$, y $B_h/L\gtrsim K^{-1}\ell^{1/100-\rho}$. Por la desigualdad $\mathbb{E} e^{Z_U/L}\le1+(e-1)\mathbb{E} Z_U/L$ y Markov, la probabilidad de que la suma de una clase exceda $B_h/16$ es a lo sumo $\exp(-c B_h/L)$ para $\ell$ grande. Se suman las cuatro clases y todas las opciones de $P$, extremos de malla y tamaños. Son polinómicas. Para $h$ variable se puede redondear $h$ hacia arriba a un entero en la construcción de la malla y los corredores, con constantes fijas de holgura. Así, simultáneamente, $\sum Z_U\le B_h/4$ salvo excepción de potencia arbitraria.

**Sustitución.** Se paga en total $O_{\log}(q_h\ell^{-1/4})=o(B_h)$ al volver a $\theta(\lambda)$ en los centros, por [D, (PL)] y las pendientes anteriores. Se omiten los bloques que contienen los cortes prescritos y los dos restos de la malla en $I$. Cuestan $O_{\log}(\ell^\rho q_l)=o(B_h)$ por sus tamaños, usando además (SP) para la canónica en (SubA). Reemplazamos los demás bloques entre sus cortes originales. La ganancia es al menos la suma de sus $D'_U$. Esto prueba (Sub). En (SubA), $d_e<S_e$, y para cada bloque reemplazado $\sum_{r\in U}c_r-D'_U$ está acotado por sus dos excesos. Restar las ganancias prueba (SubA). La simultaneidad permite elegir los cortes después de observar los relojes.

### 13.3. Cortes separados en una proporción positiva de las franjas

En el rango de (SubA) ponemos

$$
m=\left\lfloor\min\{\ell^{56/25},h\ell^{-1/100}\}\right\rfloor,
\qquad z=\min\{56/25,y-1/100\}.
$$

En cada uno de los intervalos entre las fracciones $1/8$ y $1/4$, y entre $3/4$ y $7/8$ del arco, caben $\gtrsim h/m$ bloques de una malla fija de paso $m$. La suma de sus déficits libres para $\gamma_e$ entre sus propios cortes es a lo sumo $d_e$, por sustitución simultánea en la caja global. Así, la fracción con déficit superior a $s_m/(2\Lambda)$ está acotada por

$$
K\,\frac{m}{h}\frac{d_e}{s_m}
\le K\ell^\rho\frac{q_m}{s_m}
\le K\ell^{\rho-1/150}=o(1).
$$

La canónica tiene déficit cero en cada uno y la duración requerida por (Dur). Como las restricciones originales son disjuntas en marcas, [34, (Sep)] da en cada bloque bueno un corte con separación al menos $w_m/\Lambda^3$. Tenemos así dos conjuntos de cortes $\mathcal{F}_1,\mathcal{F}_2$, cada uno con $\gtrsim h/m$ opciones y a distancia mutua al menos $h/3$. Cada corte pertenece a un conjunto determinista de cardinalidad total $O_{\log}(M/m)$.

Elegimos uniformemente un corte de cada conjunto y aplicamos la partición de (R1) a ese par. Esta elección auxiliar sólo promedia desigualdades punto a punto. En el paso cero, para un bloque $U$ que se cobra con el corte $f$, (SubA) permite retener el cruce en $f$ y los dos cortes de $U$ con presupuesto $B_0=B_h$. No hace falta retener otras visitas, pues el costo del bloque se evalúa en sus relojes originales entre esos dos cortes. Para los pasos siguientes usamos (R2) directamente en la cadena original, con las mallas cortadas desde el comienzo en los dos lugares elegidos. La separación proviene siempre de los tramos originales.

Cuando se cobra un bloque, al menos uno de los dos cortes deja la ampliación enteramente a un lado. Mayoramos la carga por la suma en los dos cortes admisibles, incluyendo sólo los que cumplan esa condición. Al olvidar las pruebas que seleccionaron los cortes y los bloques, el promedio por un corte fijo cuesta a lo sumo $C m/h$ veces el supremo con ese corte, pues la probabilidad auxiliar de elegirlo está acotada por $C m/h$ y el otro corte se suma con masa uno. Además cada corte es interior a un arco como máximo. Para cada paso hay $O(h/l_j)$ bloques candidatos por corte. Aplicamos (AC1) a escala $m$ y luego (AC2) a escala $l_j$ exactamente como en (R3). El precio total del paso es

$$
K\,\frac{M}{m}\frac{m}{h}\frac{h}{l_j}
\frac{B_j+1}{s_m}\, q_{l_j}e_{l_j}
=K q_M\frac{B_j+1}{s_m}\,e_{l_j}.                           \tag{Prom}
$$

Para los últimos restos se usa peso uno en (AC1), con precio $K q_M\ell^\rho (B_p+1)l_p/(s_m h)$. Esta cuenta es válida para cada alternativa de parada de (R1). Las probabilidades auxiliares desaparecen antes de aplicar la anticoncentración.

### 13.4. Estimación de ahorro hasta la altura ampliada

Para $\ell^{9/5}\le M\le C\ell^{7/3}$, $J$ con márgenes fijos como en (Arc), obtenemos

$$
\boxed{\displaystyle
\mathbb{E}(S_J-D_J)_+\le C_\epsilon q_M\ell^{-2/3+\epsilon}.}         \tag{Hip+}
$$

**Escalas cortas.** Para $j-i\le2\ell$ basta (ChP). Para $\ell\le h\le\ell^{5/4}$ la prueba de (Ch) da

$$
K q_M\ell^\rho\left(\ell^{-1/2}h^{-1/3}
+\ell^{-3/2}h^{2/3}\right)
\le 2K q_M\ell^{-2/3+\rho}.
$$

Se usa $\mathbb{E} N_J\lesssim_{\log}q_M$, como en (Ch), o la cota por fila interior de la prueba de (DosA). Se subdividen las clases de longitudes en los umbrales si hace falta.

**Descenso en los tamaños de bloque.** Para $y=\log h/\log\ell>5/4$ tomamos $0<\delta_0<10^{-3}$ fijo y

$$
a_{-1}=\begin{cases}
y,&y<39/20,\\
y-1/5,&y\ge39/20,
\end{cases}\quad
a_j=a_{j-1}-\delta_0,\quad
l_j=\lceil\ell^{a_j}\rceil,\quad
p=\min\{j\ge0:a_j\le247/200\}.
$$

Por debajo de $39/20$ se usan directamente (R1)–(R4), y en las fórmulas de exponentes se pone $z=y$. Desde $39/20$ se usa (Prom), con el $z$ definido allí. Todos los bloques cumplen $\ell^{123/100}\le l_j\le C\ell^{54/25}$ y $l_j\ll h$. En todo el descenso $B_j\le K\ell^\rho\ell^{a_{j-1}-1}$, incluyendo el presupuesto inicial de (SubA). El exponente del cociente $B_j/s_{l_j}$, sin $K\ell^\rho$, es a lo sumo $2a_{j-1}/3-3/2+\delta_0/3< -1/20$ para $\ell$ grande, pues $a_{-1}\le2.14$. También $B_j\ll s_m$ en (Prom), y $B_j\ll s_h$ en (R3). Por tanto todas las aplicaciones de (AC1) y (AC2) tienen margen de potencia.

Como $e_l=C_\rho\ell^\rho/\sqrt{q_l}$, el exponente del precio relativo a $q_M$, sin $K\ell^{2\rho}$, es a lo sumo

$$
a_{j-1}/2-1-z/3+\delta_0/2.
$$

Por debajo de $39/20$ esto es a lo sumo $39/120-1+\delta_0/2<-2/3$. En las franjas superiores es a lo sumo

$$
(y-1/5)/2-1-\tfrac13\min\{56/25,y-1/100\}+\delta_0/2
<-2/3 ,
$$

ya que es creciente y en $y=7/3$ vale $-17/25+\delta_0/2$. Los restos finales tienen exponente $a_{p-1}+a_p-3/2-z/3-y$, acotado por $2(247/200)+\delta_0-3/2-(4/3)(5/4)<-2/3$ puesto que $y,z\ge5/4$. Tomando las pérdidas auxiliares suficientemente pequeñas y sumando las escalas diádicas queda probado (Hip+).

## 14. La caja ampliada y el híbrido global

**Transferencia.** Con (Conc) hasta $C\ell^{7/3}$ y la mejora (Hip+) de (Hip) con exponente $2/3$ al menos para $\ell^{11/5}\le M\le C\ell^{7/3}$, obtenemos en las mismas celdas de (Caja), para $c\ell^{123/100}\le m\le C\ell^{7/3}$,

$$
\boxed{\displaystyle
\mathbb{E}\sup_{a,b}\big(m\theta(\lambda)-D_\mathrm{tot}(a,b)\big)_+
\le C_\epsilon\ell^\epsilon\sqrt{q_m}.}                  \tag{Caja+}
$$

Usaremos (Sub), que se obtuvo con (Caja) en alturas menores que $\ell^{11/5}$. Basta tratar $m>\ell^{11/5}$.

### 14.1. Localización de la cadena que realiza las visitas

Mantenemos la partición de (Caja) y sus parámetros $\rho,p_0,v$. Para $2\ell^{11/5}\le M\le C\ell^{7/3}$ la estimación interior es

$$
p_M(u)\lesssim_{\log}\ell^\rho
\left(\frac1{q_Mu^2}+\frac{\ell^{-2/3}+M^{-1/3}}u\right).
\tag{Int+}
$$

En efecto, aplicamos (Conc) y Markov con (Hip+) en las cajas deterministas, también tras los recortes, que dejan $M'\ge M/2$. El empalme y la recursión para los extremos móviles de (Int) se mantienen. En los bordes se usan tramos optimizados libremente, de déficit cero, y se localizan los flancos libres. Para esa parte no hace falta que $q_M$ sea pequeño frente a $s_M$. El cambio de pendiente cuesta $O_{\log}(q_M(M^{-1/3}+\ell^{-1}))$, como antes.

En cambio, para localizar los cortes de la partición sí importa el tamaño del déficit. A la altura máxima tenemos $q_m/s_m\asymp\ell^{1/18}$. Supongamos que hay una cadena que visita toda la raíz con déficit $d<m\theta(\lambda)-C_0u q_m$, $q_m^{-1/2}\le u<c_0$. La pendiente real de la raíz satisface $\mu/\lambda=1+O_{\log}(m^{-1/3})$. Fijemos los dos cortes de cualquier nodo de altura $M\ge\ell^{41/20}$. Aplicamos (Sub) a la raíz entera conservando esos dos cortes. Se obtiene una cadena libre con los mismos extremos y esos tiempos, de déficit a lo sumo

$$
d-m\theta(\lambda)+B_m\le B_m,\qquad
B_m=q_m\ell^{-1/5}\lesssim\ell^{17/15},\qquad
s_M\gtrsim\ell^{71/60}.
$$

Por (Dur+) la duración del nodo es $M\mu+O_{\log}(w_M)$, por tanto $M\lambda+O_{\log}(w_M)$. Cada corte está a distancia $O_{\log}(w_m)$ de la recta de la raíz, aplicando (Dur+) a la mayor de sus dos partes complementarias en la raíz. Las dos cotas se refieren a la cadena original. Se puede usar una cadena libre distinta para cada nodo, pues (Sub) y (Dur+) son simultáneos.

El primer fallo de (Bien) y el presupuesto (Res) se calculan en la cadena original, que conserva todas las visitas. Cuando un hijo tiene menos de $\ell^{41/20}$ filas, su padre de altura $M$ tiene $M\le C_v\ell^{41/20}$. Hasta el primer fallo, en la generación $z=v^j$ de ese padre su déficit está acotado por $Cq_m z^{1-p_0}$, cuya razón a $s_M$ es

$$
O\big(M^{2/3}\ell^{-3/2}z^{-p_0}\big)
\lesssim_v \ell^{-2/15+O(\rho)} .
$$

Aquí $M=zm+O(1)$ y $z^{-1}$ crece a lo sumo como una potencia fija. Se aplica por tanto (Dur) del padre al hijo. La suma geométrica de los errores de pendiente de (Caja) da para los nodos menores la misma localización, incluyendo la primera generación de fallo. Por nodo quedan $O_{\log}(z^{-2/3})$ pares deterministas de celdas.

**Suma por generaciones.** Usamos (Int+) desde $2\ell^{11/5}$, (Int) entre $2\ell^{9/5}$ y $2\ell^{11/5}$, y (Int0) por debajo. Multiplicamos por $O_{\log}(z^{-2/3-p_0})$ y evaluamos en $u_j=u z^{-1+\rho}$. El término cuadrático da $O_{\log}(\ell^\rho z^{1/3-2\rho-p_0}/(q_m u^2))$. El término de $M^{-1/3}$ sigue siendo admisible porque $m^{-1/3}\sqrt{q_m}\lesssim\ell^{-1/9}$. Para el otro término lineal de cada estimación basta acotar $\ell^{-\beta}z^{1/3}\sqrt{q_m}$ con el exponente $\beta$ respectivo. En orden decreciente de alturas se tiene

$$
\begin{aligned}
\ell^{-2/3}z^{1/3}\sqrt{q_m}
&\lesssim 1,\\
\ell^{-5/8}z^{1/3}\sqrt{q_m}
&\lesssim\ell^{-5/8+11/15-1/2}m^{1/6}\lesssim\ell^{-1/360},\\
\ell^{-1/2}z^{1/3}\sqrt{q_m}
&\lesssim\ell^{-2/5}m^{1/6}\lesssim\ell^{-1/90}.
\end{aligned}
$$

Los factores restantes $\ell^\rho z^{-\rho-p_0}$ cuestan $\ell^{O(\rho)}$. Al integrar en $u$ como en (Caja) se obtiene (Caja+), tomando $\rho$ suficientemente pequeño según $\epsilon$.

### 14.2. La franja seleccionada por el híbrido

Para $k=\ell^{\nu+o(1)}$ con $\nu\ge3$ fijo probamos

$$
\boxed{\displaystyle
\mathbb{E}\big(k\theta(\ell)-E_k\big)_+
\le C_\epsilon Q\ell^{-2/3+\epsilon}.}                    \tag{Glob+}
$$

Fijamos $0<\delta<\min\{\epsilon/2,1/100\}$ y tomamos $m\sim\ell^{7/3}$ y $n_0=\lceil k\ell^{-2/3+\delta}\rceil$ filas de reserva a cada lado. Se tiene $m/n_0\lesssim\ell^{-\delta+o(1)}$ y $\sqrt\ell\,n_0\gg Q+\sigma$ con margen de potencia. Con la partición equilibrada y la notación de (Glob), en $\mathcal{H}=\{E_k\le k\theta(\ell)\}$ fuera de la excepción de potencia arbitraria volvemos a tener $E_k\ge\sum_i\Delta_i$ y $V_i\ge g-O_{\log}(Q)$.

Fijemos una franja de $m_i\sim m$ filas con $\Delta_i<m_i\theta(\ell)$, y los cortes $a,b$ de un óptimo de $V_i$. Escribimos $r,n$ para las alturas anterior y posterior, y $\lambda_a=(t-a)/(n+m_i)$, $\lambda_b=(t-b)/n$. Las tangentes de [34, (8)] dan $b\ge c(r+m_i)\ell$ y

$$
|\lambda_a/\ell-1|+|\lambda_b/\ell-1|
\lesssim_{\log}\eta_n,\qquad
\eta_n=\ell^{-3/4}\sqrt{k/n}\le\ell^{-5/12}.
$$

El déficit libre desde $a$ hasta $t$ es a lo sumo $\Delta_i$ por sustitución en $V_{i-1}$. En particular el déficit en la franja entre $a,b$ es a lo sumo $\Delta_i$ y domina $D_\mathrm{tot}(a,b)$.

**Dos aplicaciones del control de duración.** Primero aplicamos (Dur+) desde $a$ hasta $t$, con presupuesto $Cq_m$ y subfranja de $m_i$ filas. Para $\mu_i=(b-a)/m_i$ resulta

$$
|\mu_i/\lambda_a-1|
\lesssim_{\log}m^{-1/3}(1+q_m/s_m)
\lesssim_{\log}\ell^{-13/18}
$$

y por tanto $|\mu_i/\ell-1|\lesssim_{\log} \ell^{-5/12}$. Podemos aplicar (Sub) dentro de la franja con referencia $\ell$ y conservando $a,b$. Liberamos las visitas en ella y ganamos al menos $m_i\theta(\ell)-B_{m_i}$. La cadena modificada es admisible para $V_{i-1}$, con valor al menos

$$
V_i+m_i\theta(\ell)-B_{m_i}\ge V_{i-1}-B_{m_i}.
$$

Su déficit libre desde $a$ es también a lo sumo $B_{m_i}$, pues toda esa parte se puede sustituir en $V_{i-1}$. Ahora $B_{m_i}/s_{m_i}=O(\ell^{-13/90})$. La segunda aplicación de (Dur+) da, para los cortes originales,

$$
|b-a-m_i\lambda_b|
=(1+m_i/n)|b-a-m_i\lambda_a|\lesssim_{\log}w_{m_i}.
$$

**Inclusión en la lista exterior.** En el corredor determinista de (Glob), con la cota anterior de $\eta_n$ y $g(v,j)=v+2\sqrt{vj}$, tomamos el perfil

$$
T(y)=B_0(y)+
\sup_{x:\,|y-x-m_i\lambda_y|\le K w_{m_i}}
\{A_0(x)+g(y-x,m_i)\},\qquad \lambda_y=(t-y)/n ,
$$

donde $K$ es un factor polilogarítmico suficientemente grande y $0\le x\le y\le t$. El reemplazo por la forma en la franja cuesta $O_{\log}(s_m)$ uniformemente en el corredor. Por optimalidad y por la cadena modificada que conserva los cortes,

$$
\sup T\le V_{i-1}+O_{\log}(s_m),\qquad
T(b)\ge V_{i-1}-B_{m_i}-O_{\log}(s_m).
$$

En particular la tolerancia de la lista es $O_{\log}(s_m)$ aunque $\Delta_i$ pueda ser mayor. Como $n,r\ge n_0\gg m$, las vecinas del remuestreo de [34, §9] caben en el dominio y su ancho es $o(w_n)$. Se obtiene como en (Glob) una lista exterior de $O_{\log}(1)$ pares en esperanza. Esta lista contiene los cortes originales en el evento considerado fuera de la excepción regular.

Se usa (Caja+) en cada par con la pendiente del centro de salida. La variación de esa pendiente en una celda es a lo sumo $w_{m_i}/n$, con $w_{m_i}/(n\ell)\lesssim m^{-1/3}\ll\eta_n$. Volver al centro $m_i\theta(\ell)$ cuesta $O_{\log}(q_m(\eta_n+\ell^{-1}))$. Para cobrar se usa $D_\mathrm{tot}(a,b)\le\Delta_i$ de la cadena original. Se quitan del mayorante todos los eventos de inclusión antes de promediar en la franja, que es independiente de la lista. Sumando como en (Glob), con $\sum_i m_i\eta_{n_i}\lesssim k\ell^{-3/4}$, resulta

$$
\mathbb{E}(k\theta(\ell)-E_k)_+
\le C_\epsilon\ell^{\epsilon/2}\frac{k}{m}\sqrt{q_m}
+O_{\log}(Q\ell^{-3/4}+n_0/\ell).
$$

Como $q_m\asymp\ell^{4/3}$ y $n_0/\ell=O(Q\ell^{-2/3+\delta})$, esto prueba (Glob+).

## 15. Conclusiones de la extensión

Por la identidad de la sección 10, usando la nueva cota del híbrido, (UnP) y la misma estimación de $\mathbb{E} S_k$, queda demostrado (A+). En particular

$$
\frac{Q\ell^{-2/3}}{\sigma}
= k^{2/3}\ell^{-13/6},\qquad
\frac{2\nu}3<\frac{13}{6}
\quad\Longleftrightarrow\quad
\nu<\frac{13}{4}
\quad\Longleftrightarrow\quad a<\frac{13}{17}.
$$

Así, con los insumos ya indicados, **(TW) y (DL) se extienden a todo el intervalo** $0<a<13/17$. Se aplica la misma prueba de transferencia, con $13/4$ como techo en [D, (Am)]. La ventana crítica y el desplazamiento del límite son los de la sección 10.

**Un signo hasta un exponente mayor.** En $3\le\nu<27/8$, (UnP) da $\mathbb{E}(E_k-S_k)_+=o(\sigma)$, porque $Q\ell^{-3/4}/\sigma=k^{2/3}\ell^{-9/4}$. Por (B), para $3/4\le a<27/35$ resulta

$$
\mathbb{E}(E_k-\kappa Q+b_P R)_+=o(\sigma).
$$

En particular si $F_2$ es la función de distribución Tracy–Widom GUE, para todo $z\in\mathbb{R}$ y $S\le G\le F$,

$$
\limsup_{t\to\infty}\mathbb{P}\left\{
\frac{h_G-g+\kappa Q-b_P R}{\sigma}\le z\right\}
\le F_2(z).                                    \tag{UnTW}
$$

En efecto, la altura plana centrada es al menos $L-g$ menos la parte positiva anterior. Se usa Markov a nivel $\delta\sigma$, el límite libre en $z+\delta$ y luego la continuidad de $F_2$. Para las otras condiciones iniciales se añade [M, Teo. 3.3]. Se trata de una cota inferior estocástica para la altura a esta escala. Queda sin controlar en el intervalo adicional la posibilidad de que una sola excursión resuelva muchas visitas a menor costo.

**La cota de un signo también es uniforme.** En el acoplamiento de [K], para $0<a<27/35$ y todo compacto $\mathcal{C}\subset\{s<t\}$, escribamos $Z_n^G=(B_n^{G,\mathrm{raw}}-\chi_n^{(P)})/\sigma_n$. Se tiene

$$
\boxed{\displaystyle
\sup_{S\le G\le F}\sup_{z\in\mathcal{C}}
\big(\mathcal{L}(z)-Z_n^G(z)\big)_+
\xrightarrow{\mathbb{P}}0 .}                   \tag{UnDL}
$$

Conviene justificar por qué no se usa aquí la tensión en los dos sentidos. Sea $P_n$ el libre con el centro $\chi_n$ de [K] y la misma escala. En cada rectángulo de malla fija, $(P_n-Z_n^S)_+\to0$ en probabilidad por la comparación anterior en los mismos relojes, [M, Teo. 3.3] y el cálculo de Taylor de la sección 10. Para exponentes menores que $3/4$ se usa [34]. Para los conectores basta la cola inferior de [D, (Am)] con $b=b_P$ y cualquier exponente entre $\nu$ y $27/8$. En efecto, la comparación de un signo y la tensión del libre dan tensión de la parte negativa de la semilla centrada, uniforme en esas familias por el argumento de subsucesiones de [D]. Si $\log n/\log\ell\to0$ se usa directamente el caso de tamaños pequeños de la misma prueba.

Más explícitamente, en una caja de $n$ avances y tiempo $v$ se toma el centro

$$
c(v,n)=v+2\sqrt{vn}-\kappa n^2/v+b_P n^{5/2}/v^{3/2}.
$$

El cambio de una fila entre las convenciones de altura y de avances cuesta $O(\sqrt{v/n})$ en el centro, despreciable para $n\to\infty$ en unidades $\sqrt v\,n^{-1/6}$. Ponemos $Y$ igual a la parte positiva de la diferencia entre el centro y la semilla dividida por esa escala, y cero en el fallo del evento de viabilidad por intervalos de [D], de probabilidad a lo sumo $ne^{-v/n}$. Al bisecar los avances y mantener $v/n$, la aditividad del centro y la superaditividad de la semilla dan $Y\le(2/3)^{1/3}(Y_1+Y_2)$ para $n\ge2$, con hijos independientes. La inducción de cola inferior de [D, (Am)] usa únicamente la tensión de $Y$ y la base de Poisson. Da $\mathbb{P}(Y>x)\le C e^{-cx}$ sin recurrir a la cola superior.

Por [K, §§3–4] y la estimación de los últimos enlaces de la sección 10 se dispone de conectores interiores con pérdida total a lo sumo $2\delta$ en escala del campo, salvo un evento cuya probabilidad se hace arbitrariamente pequeña al refinar la malla. Por superaditividad, para malla de nivel $L$ el supremo de $(P_n-Z_n^S)_+$ queda acotado allí por

$$
2\delta+\omega_n(C2^{-2L/3})
+\max_{z'\ \mathrm{de\ la\ malla}}(P_n(z')-Z_n^S(z'))_+ ,
$$

donde $\omega_n$ es el módulo del libre en un compacto ampliado. Se envía primero $n$ a infinito, luego $L$ a infinito y finalmente $\delta$ a cero. La convergencia compacta del libre y el orden $Z_n^G\ge Z_n^S$ prueban (UnDL).

En este intervalo bastaría, para la convergencia bilateral, la identificación de las leyes marginales de la semilla en las mallas. En efecto, en todo límite conjunto subsecuencial el valor límite de la semilla domina al del libre casi seguramente. Si sus leyes coinciden, ambos son iguales casi seguramente. Así se obtiene la comparación bilateral en mallas finitas y se aplican los dos redondeos de [K, §§4–6] con las colas inferiores ya disponibles.

**Precisión en la forma.** En la familia de prueba $k_0=\lceil\ell^4\rceil$, (A+) permite sustituir $-13/8$ por $-5/3$ en (Forma). Además (UnP) mejora el error en una dirección. En efecto, $\mathbb{E} E_{k_0}\le \mathbb{E} S_{k_0}+\mathbb{E}(E_{k_0}-S_{k_0})_+$, y los errores al centrar $\mathbb{E} S_{k_0}$ y aplicar [D, (D2)], después de dividir por $R_0$, son $O_\epsilon(\ell^{-1/2+\epsilon})$ o menores. Esto da

$$
-C_\epsilon\ell^{-1/4+\epsilon}
\le b_\ell-b_P
\le C_\epsilon\ell^{-1/6+\epsilon}.
$$

Las potencias de los dos lados proceden de dividir respectivamente $Q_0\ell^{-3/4}$ y $Q_0\ell^{-2/3}$ por $R_0$.

## 16. Qué falta para llegar al exponente 15/19

**Una única diferencia en el acoplamiento.** Escribamos $J_k=E_k-S_k$. Para $3\le\nu<15/4$, (Ind) y la expansión de $\theta$ demuestran (B). Así

$$
\frac{E_k-\kappa Q+b_P R}{\sigma}
=\frac{J_k}{\sigma}+o_{L^1}(1).
$$

Por tanto $J_k=o_{\mathbb{P}}(\sigma)$ es equivalente a la comparación en probabilidad en los mismos relojes. La equivalencia se refiere al acoplamiento y no presupone que sea necesario ese acoplamiento para obtener una ley marginal. Una cota suficiente sería

$$
\boxed{\displaystyle
\mathbb{E}|J_k|\le C_\epsilon\ell^\epsilon
\left(\ell+\sqrt Q+\frac{k^{2/3}}\ell+\frac Q\ell\right).}       \tag{Meta}
$$

En unidades $\sigma$ los cuatro términos, antes de $\ell^\epsilon$, son $\ell^{1/2}k^{-1/3}$, $k^{1/6}/\ell$, $k^{1/3}/\ell^{3/2}$ y $k^{2/3}/\ell^{5/2}$. El último es el restrictivo. Para $\nu<15/4$ los cuatro decaen como potencias. El argumento de (DL) seguiría valiendo con $15/4$ en lugar de $13/4$ si la comparación se obtuviera en ese intervalo.

**El próximo tramo.** Para $13/17\le a<27/35$, (UnP) ya controla el exceso de costo. Por tanto en ese intervalo bastaría

$$
\mathbb{E}(S_k-E_k)_+=o(\sigma).
$$

También bastaría $\mathbb{E}(k\theta(\ell)-E_k)_+=o(\sigma)$ por (B). A partir de $27/35$ quedan por mejorar ambos signos. En (DosA) se pagó un factor $\ell^{-1/2+\epsilon}$ para el casi empate con dos omisiones. La separación en una excursión de $h$ filas sugiere intentar $1/s_h$ conservando las pruebas de las dos omisiones. Así el precio relativo de los pares sería del orden de $(h/\ell)/s_h$ hasta $h=\ell$, que en el extremo vale $\ell^{-5/6}$. Aun si se consiguiera esto, para (Meta) habría que analizar con mayor precisión las excursiones en torno a esa escala.

**Altura de las franjas.** Con una estimación de caja de orden $\sqrt{q_m}$, sumar las franjas sin cancelación produce un error relativo $q_m^{-1/2}$. Para una ganancia $\ell^{-\xi}$ se requiere $m$ de orden $\ell^{1+2\xi}$. El déficit bruto $q_m$ supera $s_m$ para $\xi>5/8$. En (Sub) se obtiene una reducción inicial de $\ell^{-1/5}$ antes de aplicar (Dur) o (AC1). Eso permite $\xi=2/3$ en lugar de $5/8$. Para $\xi=1$ y $m=\ell^3$ se tendría $q_m/s_m=\ell^{1/2}$. Haría falta reducir ese presupuesto por más de $\ell^{1/2}$ o evitar el pago separado de cada franja.

Una forma de cuantificar el obstáculo es escribir $h=\ell^y$ y $l=h\ell^{-d}$ en la prueba de (Sub). Si se quiere reducir el presupuesto de $q_h$ a $q_h\ell^{-r}$ en un único paso, (Cel) y el argumento de independencia exigen, con margen de potencia,

$$
\begin{split}
r&<d,\\
r+\frac{2d}{3}
+\left(\frac{2y}{3}-\frac32\right)_+
+\left(\frac{2y}{3}+\frac d3-\frac32\right)_+
&<\frac{y-d-1}{2}.
\end{split}
$$

La primera condición hace que el umbral supere el costo de un bloque. La segunda exige que la suma de las medias de los supremos quede por debajo del umbral. Al tomar $y=3$ la segunda ya falla para todo $r,d>0$, incluso suponiendo la estimación de caja en la altura auxiliar. El cálculo motiva localizar en más de una etapa.

**Una segunda reoptimización que sí se puede justificar.** Damos un paso adicional para precisar el efecto de localizar dos veces. Para $\ell^{11/5}\le h\le C\ell^{7/3}$, en (SubA) se puede reemplazar el presupuesto $B_h=q_h\ell^{-1/5}$ por

$$
B'_h=q_h\ell^{-13/50}.                            \tag{Sub2}
$$

En (Sub) también se puede sustituir $B_h$ por $B'_h$ si además el déficit inicial es a lo sumo $|I|\theta(\lambda)+B_h$ y $|\mu/\lambda-1|\le K\ell^{-1/3}$. Estas condiciones adicionales corresponden al régimen en que se intenta obtener un ahorro.

En efecto, fijados dos cortes cualesquiera de la cadena original, (SubA) o (Sub) da una cadena con los mismos cortes y déficit en $P$ a lo sumo $2B_h$. En el caso de (SubA) el déficit en $P$ está acotado por el global. La cadena puede ser distinta para cada par. Tomamos ahora $l'=\lceil h\ell^{-27/100}\rceil$. Se tiene

$$
\frac{B_h}{s_{l'}}\lesssim
\ell^{(2/3)(7/3)-17/10+9/100}=\ell^{-49/900}.
$$

En consecuencia, para esos cortes de la cadena original se usa (Dur) con el nuevo presupuesto. Las posiciones están a distancia $O_{\log}(w_h)$ de la recta de $P$ y las duraciones de los bloques y de las ampliaciones tienen error $O_{\log}(w_{l'})$. Para la canónica se tienen esas cotas directamente. Los cortes se han localizado sin condicionar los relojes de ningún bloque.

Al repetir (Cel) en la malla de paso $l'$ bastan $O_{\log}((h/l')^{2/3})=O_{\log}(\ell^{9/50})$ pares por bloque. La altura de estos bloques está entre $\ell^{1.93}$ y $C'\ell^{7/3-27/100}$, en el rango original de (Caja). El error relativo en los centros es $O_{\log}(\ell^{-1/3})$. Como $\sqrt{q_{l'}}\gtrsim\ell^{93/200}$, la suma de las medias de los excesos acotados en la prueba de (Sub) es a lo sumo

$$
O_\rho(q_h\ell^{9/50-93/200+\rho})
=O_\rho(q_h\ell^{-57/200+\rho})=o(B'_h).
$$

Aquí se absorben logaritmos disminuyendo el exponente auxiliar. El cociente de $B'_h$ al truncamiento de un bloque sigue siendo al menos $K^{-1}\ell^{1/100-\rho}$. La misma desigualdad exponencial en las cuatro clases independientes permite por tanto la unión sobre los datos deterministas. Se vuelven a hacer los reemplazos en la cadena *original*, excluyendo los bloques con cortes prescritos. Esto demuestra (Sub2).

El segundo paso mejora el presupuesto para preservar cortes. Para aumentar el rango de (DL) con esta idea todavía hay que extender simultáneamente el rango de alturas en (Hip+) y (Caja+) y controlar la suma de las franjas. (Sub2) por sí sola no mejora el exponente de (Glob+).

**Un indicio para estudiar la diferencia con signo.** En un modelo auxiliar sean $X=\sum_{i=1}^N u_i$ una suma de Poisson compuesta con marcas iid no negativas de segundo momento finito, independientes de $N$, e $Y$ una copia independiente. Para un desnivel $z$ la ganancia colectiva $(X-Y-z)_+$ y la suma de ganancias individuales $\sum_i(u_i-z)_+$ satisfacen

$$
\begin{aligned}
&\int_0^\infty \mathbb{E}\left[(X-Y-z)_+-\sum_i(u_i-z)_+\right]\,dz\\
&\qquad=\frac12\left(\mathbb{E}[(X-Y)_+^2]-\mathbb{E}\sum_i u_i^2\right)
=\frac12\left(\operatorname{Var} X-\mathbb{E}\sum_i u_i^2\right)=0.
\end{aligned}
$$

La segunda igualdad usa simetría y la última la varianza de una suma de Poisson compuesta. Esto sugiere estudiar conjuntamente las dos ramas cuando el desnivel es pequeño. En OSBD faltan tanto una aproximación conjunta con error cuantitativo como el control de la dependencia del desnivel. La identidad auxiliar no se usa en las cotas de esta nota.

## Notas del proyecto utilizadas

- **[M]** *Near-axis fluctuations in one-sided ballistic deposition*, manuscrito revisado.

- **[34]** *OSBD hasta el exponente tres cuartos*, 11 de diciembre de 2026.

- **[K]** *OSBD y la convergencia en compactos*.

- **[D]** *OSBD después de tres cuartos. La segunda corrección de la forma y el límite del campo*, 11 de diciembre de 2026.

- **[S]** *Cotas supercríticas para el defecto de OSBD*.

- **[2]** *Las filas omitidas por la geodésica canónica de Poisson LPP*.

- **[4]** *Dos cotas para el defecto de OSBD*.

- **[L]** *La ley límite de OSBD en la ventana crítica*.

- **[P]** *La ley de Palm de una fila omitida*, versión 3.

- **[RP]** *La ley de Palm de una fila omitida. Auditoría, costo local exacto y corrección de primer orden*, 9 de noviembre de 2026.

- **[R]** *Separación en el cruce maximizador y fluctuaciones supercríticas de OSBD*.

- **[T]** *Tres caminos disjuntos y ley límite supercrítica en OSBD*.
