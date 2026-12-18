# Monotonía de una actividad después de varias filas

**Resultado parcial sin (CU).** Para $m\ge2$ filas y una entrada determinista se puede agregar una meseta antes de un salto que lleve la entrada a déficit a lo sumo $m+1$ respecto del nivel ensayado. La probabilidad de actividad de la última fila no disminuye. Puede ser arbitrariamente grande el déficit previo al salto. Los §§1–3 tratan tres filas por generadores, con una desigualdad adicional sin restricción de déficit. El §4 prueba el caso de déficit a lo sumo $m$ usando sólo el caso de dos filas de [objetivo.md](objetivo.md) §7. Los §§5–7 prueban la extensión a $m+1$. No se obtiene la monotonía para cualquier salto ni el orden de todas las brechas como vector.

## 1. Carrera y diferencias vecinas

Sean $k$ el nivel de interés y $u,v,w$ los déficits respecto de $k$ en las filas 1, 2 y 3, truncados en cero. Sea $P(u,v,w)=F_u(v,w)$ la probabilidad de que la fila 3 llegue a $k$ antes que la 2, con una entrada futura de déficit entero no creciente que llega eventualmente a cero. Se sobreentiende la dependencia de $P$ en toda la entrada futura. La carrera se detiene en el primer éxito de cualquiera de las dos filas finales. Ponemos $F_u(0,w)=0$ si $w>0$ y $F_u(v,0)=1$ si $v>0$, con $F_u(0,0)=1$ sólo como convención. La probabilidad es no creciente en $w$ por el acoplamiento usual, pues la fila 3 no influye en las dos anteriores.

Si $v>0$, la dependencia en $w$ se reduce a $\min(v,w)$. En efecto antes de la primera marca de la fila 3 sólo puede disminuir el déficit de la 2. Si $v\ge\max(u,1)$ podemos escribir
$$
F_u(v,w)=f_u(\min(v,w)).
\tag{Min3}
$$
Para ver la independencia de $v$ una vez fijado ese mínimo, antes de la primera marca de fila 2 el valor mínimo controla todas las marcas de fila 3. En la primera marca de fila 2 el nuevo déficit sólo depende de la fila 1 porque su déficit ya es a lo sumo $v$. Esto prueba (Min3), incluyendo $f_u(0)=1$.

Usamos para $j,w\ge1$ las diferencias
$$
C_u(j,w)=F_u(j,w)-F_u(j-1,w),\qquad
D_u(j,w)=F_u(j,w-1)-F_u(j,w).
$$
Ponemos $C_u(j,0)=0$. Claramente $D_u(j,w)\ge0$. Para $j=1$, $F_u(1,w)=1/2$ si $w>0$, por la carrera entre las dos marcas siguientes. Para $j\ge2$ y $u<j$, (Min3) da $C_u(j,w)=0$ si $w<j$ y $C_u(j,j)\le0$.

**Lema sin restricción en el déficit futuro.**
$$
\boxed{ C_u(j,w)\le D_u(j,w)\qquad(1\le w\le j). }
\tag{Vecina}
$$
**Prueba.** Inducimos en $j+w$ y, a $j,w$ fijos, en $u$. El caso $j=1$ y los casos $u<j$ quedan cubiertos por las observaciones anteriores. Si $u\ge j\ge2$, condicionamos en el tiempo de la primera marca de cualquiera de las tres filas y promediamos sus tres tipos equiprobables. En toda contribución posterior se utiliza el futuro a partir de ese tiempo. Si el déficit de entrada en ese instante es $y$, la marca de fila 1 cambia $u$ a $u'=(\min(u,y)-1)^+<u$ y se aplica inducción.

Para $w<j$, la marca de fila 2 aporta $C_u(j-1,w)$ a la diferencia de probabilidades que define $C$, y $D_u(j-1,w)$ a la que define $D$. La marca de fila 3 aporta $C_u(j,w-1)$ y $D_u(j,w-1)$, respectivamente, si $w\ge2$. Para $w=1$ aporta cero a ambas. Así se aplica inducción en esas dos ramas. Para $w=j$ las dos marcas finales aportan a $C$, **sumadas antes de dividir por tres**,
$$
C_u(j-1,j-1)+C_u(j,j-1)-D_u(j-1,j-1).
$$
En efecto la marca 2 deja déficits $j-1,j-2$ en la comparación y la marca 3 deja $j-1,j-2$ como déficits de esa última fila. Por inducción la suma es a lo sumo $D_u(j,j-1)$. Para $D$ la marca 2 aporta cero por truncamiento de $w$ en $j-1$ y la marca 3 aporta exactamente $D_u(j,j-1)$. Esto termina la inducción.

## 2. Cotas uniformes si la entrada futura ya está a tres unidades

Para $u=0,1$, la fila 2 llega al nivel en su primera marca. En particular $f_0(h)=f_1(h)=2^{-h}$. Para $u=2$, una marca de la fila 1 la lleva a déficit a lo sumo uno y la primera marca de fila 2 desde $v\ge2$ con $u=2$ la lleva a déficit uno. Por el primer salto, para cualquier entrada futura,
$$
f_2(0)=1,\qquad
3f_2(h)=2^{-h}+\tfrac12+f_2(h-1)\qquad (h\ge1).
$$
Por inducción las funciones aquí definidas son independientes de la entrada futura. En particular $f_2(1)=2/3$, $f_2(2)=17/36$ y
$$
f_2(h-1)-f_2(h)
=2^{-h}\big(1-\tfrac12(2/3)^h\big)
\ge \tfrac23\,2^{-h}\qquad (h\ge1).
\tag{Margen3}
$$

**Lema.** Si el déficit de la entrada es a lo sumo tres durante todo el futuro, entonces para todo $u$,
$$
\begin{aligned}
C_u(2,1)&\le 2/9,\qquad C_u(2,2)\le 2/27,\\
C_u(j,w)&\le (16/27)2^{-j}\quad(1\le w<j,\ j\ge3),\\
C_u(j,j)&\le0\quad(j\ge3).
\end{aligned}
\tag{Pequena}
$$
Si además la entrada está a déficit a lo sumo dos, $C_u(2,2)\le0$.

**Prueba.** Podemos tomar $u\ge j$. En el primer salto, para la rama de fila 1 siempre $u'\le2$. Por las fórmulas anteriores $C_{u'}(2,1)\le1/6$ y $C_{u'}(2,2)\le0$. Para $C_u(2,1)$ la rama de fila 2 aporta $1/2$ y la de fila 3 aporta cero, de donde $(1/6+1/2)/3=2/9$. Para $C_u(2,2)$ las dos últimas ramas suman $C_u(2,1)$ con el futuro desplazado, como en la prueba de (Vecina), pues $C_u(1,1)=D_u(1,1)$. Se obtiene $2/27$. Si el déficit futuro no supera dos, $u'\le1$ y entonces la primera rama aporta $-1/4$, lo que prueba la mejora indicada.

Para $j\ge3$ y $w<j$, la rama de fila 1 da cero porque $u'<j$. Las otras dos dan $C_u(j-1,w)$ y $C_u(j,w-1)$ con el futuro desplazado. Así, para $j=3$, las cotas para $w=1,2$ son, respectivamente, $2/27$ y $(2/27+2/27)/3=4/81$. Ambas están acotadas por $(16/27)2^{-3}$. Para $w=j\ge3$, la primera rama da
$$
f_{u'}(j)-f_{u'}(j-1)\le-(2/3)2^{-j}
$$
y las otras dos sumadas dan a lo sumo $C_u(j,j-1)$ por (Vecina). Una vez obtenida la cota para $w<j$, la suma es negativa pues $16/27<2/3$. Esto termina el caso $j=3$. Induciendo en $j\ge4$ y luego en $w<j$, basta observar que
$$
\big((16/27)2^{-(j-1)}+(16/27)2^{-j}\big)/3=(16/27)2^{-j}.
$$
Se cierra cada diagonal $w=j$ por la misma desigualdad negativa.

## 3. La derivada al agregar una meseta

Con $v,w>0$ ponemos
$$
a_z(u)=(\min(u,z)-1)^+,\qquad
c=(\min(u,v)-1)^+,\qquad e=\min(v,w)-1,
$$
$$
L_z P(u,v,w)=P(a_z(u),v,w)+P(u,c,w)+P(u,v,e)-3P(u,v,w).
$$
El generador vale cero en estados decididos. Demostraremos $L_x P\ge0$ si el déficit inicial futuro es a lo sumo $\min(x,3)$ y $x$ es el déficit de la meseta a insertar. Partimos del futuro con déficit cero para siempre. En ese caso $L_0P=0$ y $L_xP=F_{a_x(u)}(v,w)-F_0(v,w)$. Aquí la comparación no se obtiene de la sola monotonía de la fila final. Si $w\le v$, el suceso de al menos $w$ marcas de fila 3 antes de la primera de fila 2 garantiza el éxito, y si $v<w$ bastan $v$ marcas de fila 3. El costo de este suceso es $2^{-\min(v,w)}=F_0(v,w)$, lo que da la desigualdad.

Como en [objetivo.md](objetivo.md) §7, se agrega hacia atrás una meseta de déficit $y\le\min(x,3)$ y duración $t$. Trabajamos en el espacio finito de déficits hasta los máximos necesarios. Sea $P_t=e^{tL_y}P$, $G=L_x P_t$, $a=a_x(u)$, $b=a_y(u)$. En los términos que siguen $F$ corresponde a $P_t$. Si $a=b$, los generadores coinciden también en los estados que se alcanzan desde éste, de modo que $\partial_t G=L_yG$ en ese estado.

Si $a>b$, entonces $a_y(a)=b$ y $b\le2$. En este caso $u\ge2$. Para $v=1$ se tiene $G=0$ por la carrera de dos marcas. Para $v\ge2$, $c\ge1$ y se obtiene
$$
\begin{aligned}
(\partial_t+3)G(u,v,w)
&=G(u,c,w)+G(u,v,e)+U,\\
U&=F_b(c,w)+F_b(v,e)-2F_b(v,w)
  +F_a(\min(a,v)-1,w)-F_a(c,w).
\end{aligned}
\tag{Tres}
$$
En efecto se expande $L_xL_yP_t$ y se usa $L_yP_t=G+F_b(v,w)-F_a(v,w)$ en las ramas de marcas 2 y 3, donde $u$ no varía. Si $e=0$, las dos probabilidades de esa rama valen uno y el generador es cero.

**Verificación de $U\ge0$.** Si $c<a$, entonces $v\le a$ y $c=v-1$, de modo que los dos términos con $a$ se anulan entre sí. Si $c\ge b$, (Min3) da $F_b(c,w)\ge F_b(v,w)$ y la monotonía final da $F_b(v,e)\ge F_b(v,w)$. Si $c<b$, necesariamente $c=1,b=2,v=2$. Para $w=1$ se usa $1/2+1-2(2/3)>0$ y para $w\ge2$ se usa $1/2+2/3-2(17/36)>0$.

Sea ahora $c\ge a$. Escribimos $d=\min(c,w)$, $h=\min(v,w)$. Los tres términos con $b$ suman
$$
f_b(d)-f_b(h)+f_b(h-1)-f_b(h)\ge0 .
$$
Si $a=1$ entonces $b=0$ y esa suma es $2^{-d}$. Los dos términos con $a$ suman $-2^{-d}$, de donde $U=0$. Para $a\ge2$ y $w\ge a$, los dos términos con $a$ suman al menos $-C_a(a,a)$ por (Min3). Este último es no negativo por (Pequena). En el caso $a=2$ se usa que $b\le1$ y por tanto $y\le2$, o directamente $C_2(2,2)=17/36-1/2<0$.

Para $a\ge2$ y $w<a$, $d=h=w$. Así
$$
U=f_b(w-1)-f_b(w)-C_a(a,w).
$$
Si $a=2$, $b\le1$ y la primera diferencia vale $1/2$, mayor que $2/9$. Si $a\ge3$ basta aplicar (Margen3) y (Pequena), pues $(2/3)2^{-w}>(16/27)2^{-a}$.

La ecuación (Tres), junto con los casos ya tratados, es un sistema lineal con términos no negativos fuera de la diagonal y fuente no negativa para $G$. Preserva la no negatividad por variación de constantes. En el caso $v=1$ puede tomarse la ecuación $\partial_t G=0$. La inducción hacia atrás sobre las mesetas futuras queda probada. Finalmente la función con meseta inicial adicional de duración $s$ es $e^{sL_x}P$, de derivada $e^{sL_x}L_xP\ge0$. También vale en la entrada bilateral por condicionamiento en los estados anteriores a la inserción, como en la nota citada. No se presupone una independencia de esos estados respecto del pasado de la entrada.

## 4. Una última meseta relevante en un número arbitrario de filas

**Proposición.** Sean $m\ge2$ y un nivel $k$. Desde el instante inicial se conocen las alturas enteras de las filas $1,\ldots,m$ y la altura no decreciente de entrada en la fila cero, con saltos localmente finitos. Esta última alcanza eventualmente $k$. Los relojes posteriores de las $m$ filas son de Poisson independientes de tasa uno. Sea $y$ el déficit inicial de la entrada, truncado en cero, y supongamos $y\le m$. Insertamos al comienzo una meseta de déficit $x\ge y$ y longitud $s$, retrasando por $s$ todo el futuro de la entrada. Entonces la probabilidad de que llegue a $k$ la fila $m$ antes que la $m-1$ es no decreciente en $s$.

En el caso bilateral se aplica la proposición en el instante de inserción si la carrera no está decidida. Si alguna de las dos filas ya alcanzó el nivel, el indicador es constante mientras varía $s$. El orden de la probabilidad implica el de la media y de las probabilidades de cola de la brecha $T_m(k+1)-T_m(k)$ por el mismo argumento de espera exponencial que en [objetivo.md](objetivo.md) §7.

### 4.1. Truncamiento y una función creciente

En una carrera con $n\ge2$ filas, para calcular el tiempo en que una fila $j$ llega a $k$ sólo se necesita de la entrada su historia truncada a $k-j$. En efecto la actualización suma uno al máximo y, para la salida truncada en un nivel, sólo se necesita conocer al vecino anterior hasta el nivel precedente. El argumento se itera. Por ello en la **carrera** entre las filas $n$ y $n-1$ la entrada puede truncarse en $k-n+1$, que corresponde al déficit $n-1$. También se admiten entradas constantes al nivel de truncamiento aunque no alcancen después $k$, pues agregar más tarde un salto a $k$ es irrelevante.

En las $n$ filas, escribamos $P_0$ para la probabilidad de triunfo de la última con la entrada constante de déficit $n-1$, como función del vector de déficits iniciales $\mathbf v$ truncados en cero. En las fronteras ya decididas se usa el resultado de la carrera, asignando triunfo cuando ambas filas estén en cero, estado que no hace falta visitar. Denotemos por $L_z^{[n]}$ el generador a déficit constante $z$, detenido cuando se decide la carrera. En el interior cada fila actualiza su déficit al mínimo de los déficits propio y anterior menos uno, con piso cero. Sea
$$
P_1=\int_0^\infty e^{-t}e^{t L_n^{[n]}}P_0\,dt,\qquad J=P_1-P_0.
$$
Así $P_1$ usa una espera exponencial independiente de tasa uno a déficit $n$ antes de pasar a $n-1$.

**Lema.** $J$ es no negativa y no decreciente en cada coordenada del vector de déficits iniciales mientras la carrera esté abierta.

**Prueba.** Fijamos la espera $t$ y acoplamos las dos entradas con los mismos relojes. Llamamos rápida a la entrada de $P_0$ y demorada a la de $P_1$ con esa espera. Por el truncamiento, el tiempo en que llega la última fila no cambia y el de la penúltima sólo puede aumentar. Por lo tanto la diferencia de indicadores mide la conversión de una derrota en triunfo.

Sean $U_0=0$ y $U_j$ la primera marca en $j$ posterior a $U_{j-1}$, para $1\le j\le n$. La entrada rápida permite llegar a $k$ en la fila $n-1$ a más tardar en $U_{n-1}$ por el camino de esas marcas. Ambas entradas permiten llegar a $k$ en la fila $n$ a más tardar en $U_n$. Por otra parte las dos realizaciones de la fila $n-1$ coinciden antes de $U_{n-1}$, por el cono de influencia. Si se convierte una derrota en triunfo, el tiempo en que llega la penúltima fila con entrada rápida tiene que ser exactamente $U_{n-1}$. La última llega después de $U_{n-1}$ en ese suceso. Como necesita una marca propia y dispone de la cota superior $U_n$, llega exactamente en $U_n$.

Al aumentar cualquiera de los déficits iniciales los tiempos de llegada no disminuyen, por monotonía de la evolución en las alturas. Las dos igualdades anteriores se mantienen por los techos $U_{n-1}$ y $U_n$. La penúltima fila con entrada demorada sigue llegando después de $U_n$. Por tanto el suceso de conversión se conserva. Promediando sobre los relojes y sobre $t$ queda probado el lema. Sólo se compara en el interior, pues las carreras ya decididas tendrán corrección nula.

### 4.2. Inducción y condicionamiento en la primera marca

Demostramos la proposición por inducción en $m$ con base $m=2$ en [objetivo.md](objetivo.md) §7. La versión inductiva utilizada es que $L_x^{[m]}P\ge0$ para la probabilidad $P$ con toda entrada futura de déficit inicial $y\le\min(x,m)$. Ésta implica la monotonía en $s$ al aplicar $e^{s L_x^{[m]}}$, que preserva positividad. A la inversa, la monotonía para todo estado inicial da esa desigualdad por la derivada derecha en cero.

Supongamos $m=n+1$, $n\ge2$. Omitiremos el superíndice de $L^{[n]}$ cuando actúa en las $n$ últimas filas. Sea $u$ el déficit de la primera fila y $\mathbf v$ el vector de las restantes. Abreviemos $P_u(\mathbf v)=P(u,\mathbf v)$ y $a=(\min(u,x)-1)^+$. Se tiene
$$
L_x^{[m]}P(u,\mathbf v)=L_u P_u(\mathbf v)+P_a(\mathbf v)-P_u(\mathbf v).
\tag{Primera}
$$
Las fórmulas son válidas en el interior y en las fronteras decididas, tomando en éstas la probabilidad constante. Los déficits iniciales y los de la entrada son finitos y los déficits de las filas no aumentan. Por consiguiente, al trabajar desde un estado dado, todas las operaciones con generadores pueden realizarse en dimensión finita.

Si $u\le n-1$, la primera fila ya aporta hasta el nivel relevante para las restantes. La fórmula (Primera) da cero. Si $y\le n$, tras la primera marca de la fila 1 su déficit es a lo sumo $n-1$ para siempre. En ese caso, para todo $z\ge0$,
$$
P_z=\int_0^\infty e^{-s}e^{sL_z}P_0\,ds,\qquad
L_uP_u=P_u-P_0 .
$$
En estas expresiones $P_0$ coincide con el de §4.1 porque la primera fila iniciada a déficit cero se puede truncar en $n-1$. La segunda igualdad es integración por partes. Por tanto (Primera) vale $P_a-P_0\ge0$ por inducción en $n$ con entrada futura a déficit $n-1$ y meseta inicial de déficit $a$. Si $a<n-1$ la diferencia vale cero por truncamiento.

### 4.3. El caso $y=m=n+1$

Sea $T$ el tiempo hasta que el déficit de la entrada baje de $n+1$ a un valor a lo sumo $n$. Cuando $x=y$ basta aplicar el caso $y\le n$ de §4.2 al futuro posterior a $T$ e introducir antes una meseta de déficit $x$ y longitud $T$. En efecto $L_x^{[m]}$ conmuta con su propio semigrupo. Cuando $u\le y$, aunque $x>y$, el generador en ese estado es el mismo que para $x=y$. Queda $x,u\ge n+2$, con $a\ge n+1$ y $a\le u$.

En este caso, si suena la fila 1 antes de $T$, su nuevo déficit vale $n$ y la marca siguiente ya la lleva a déficit a lo sumo $n-1$. Si su primera marca es posterior a $T$, esta única marca basta para llegar a déficit a lo sumo $n-1$. Condicionando en las dos esperas consecutivas de la fila 1, independientes de los relojes restantes, para $z=u,a$ obtenemos
$$
P_z=\int_0^T e^{s(L_z-I)}P_1\,ds+
\int_T^\infty e^{s(L_z-I)}P_0\,ds.
\tag{DosEsperas}
$$
La igualdad exacta en la hora de la primera marca tiene probabilidad cero. Aquí $I$ es el operador identidad. Por integración de la derivada del semigrupo en cada tramo,
$$
(L_u-I)P_u=-P_1+e^{T(L_u-I)}J.
$$
El lema de §4.1 permite comparar $e^{T L_u}J$ y $e^{T L_a}J$ con los mismos relojes. A déficit constante $u\ge a$, los déficits de las filas son mayores o iguales coordenada a coordenada que a déficit $a$. Para esta comparación se pueden continuar ambas dinámicas después de decidir la carrera, pues $J$ se anula si alguno de los dos déficits finales es cero, y éste sigue en cero. Cuando el sistema a déficit $a$ sigue en el interior, el de déficit $u$ también lo está. Si el primero ya salió, basta $J\ge0$. Por tanto $e^{T L_u}J\ge e^{T L_a}J$.

Sustituyendo en (Primera) y usando (DosEsperas) para $P_a$ resulta
$$
\begin{aligned}
L_x^{[m]}P(u,\mathbf v)
&=P_a-P_1+e^{T(L_u-I)}J\\
&\ge
\int_0^T e^{s(L_a-I)} L_a P_1\,ds
+e^{T(L_a-I)}
\left[\int_0^\infty e^{-s}e^{sL_a}P_0\,ds-P_0\right].
\end{aligned}
\tag{Borde3}
$$
Para verificar la segunda línea se reemplaza $u$ por $a$ sólo en el último sumando de la primera y se integra la identidad $\partial_s e^{s(L_a-I)}P_1=e^{s(L_a-I)}(L_a-I)P_1$. El corchete es no negativo por la hipótesis inductiva aplicada al futuro de déficit $n-1$. También $L_a P_1\ge0$, aplicando esa hipótesis para cada duración determinista de la meseta a déficit $n$ en $P_1$ y después promediando en ella. Aquí $a\ge n+1$. Esto demuestra la proposición.

## 5. La base de tres filas con déficit futuro cuatro

Se conserva la notación de §§1–3. Primero obtenemos cotas para las diferencias de $f_3$, válidas **para cualquier futuro**. Simplificaremos la cuenta usando que, en todos los argumentos de §2 en los que se usa $u'\le2$, basta tener $u\le3$, incluso si el déficit de entrada es mayor. En particular $C_3(2,1)\le2/9$, $C_3(3,1)\le2/27$, $C_3(3,2)\le4/81$ y $C_3(3,3)\le0$.

Para todo futuro se tiene
$$
\tfrac23\le F_3(2,1)\le \tfrac12+\tfrac29=\tfrac{13}{18},\qquad
F_3(2,2)\le\tfrac12+\tfrac7{108}.
$$
En la primera, el límite inferior se sigue de la misma cuenta de primer salto que en §2. La rama de fila 1 para $C_3(2,1)$ aporta un valor no negativo, y la de fila 2 da $1/2$. Para la segunda, la rama de fila 1 para $C_3(2,2)$ aporta a lo sumo $-1/36$ porque $u'\le2$. Las otras dos suman a lo sumo $2/9$, luego $C_3(2,2)\le(-1/36+2/9)/3=7/108$.

Escribamos $d_z(h)=f_z(h-1)-f_z(h)$. Para $h=1$, por el primer salto,
$$
f_3(1)\le(2/3+13/18+1)/3=43/54,\qquad
2d_3(1)\ge11/27 .
$$
Para $h\ge2$, $3d_3(h)$ es el promedio sobre el tiempo del primer salto de la suma de $d_{u'}(h)$, $D_3(2,h)$ y $d_3(h-1)$, todos evaluados en el futuro desplazado y $u'\le2$. El primero es al menos $(2/3)2^{-h}$ y el segundo para $h=2$ vale al menos $11/108$. Por tanto $2^h d_3(h)$ tiene las cotas inferiores sucesivas
$$
c_1=11/27,\qquad c_2=(2/3+4\cdot11/108+2c_1)/3=17/27,\qquad
c_h=(2/3+2c_{h-1})/3\quad(h\ge3).
$$
En particular, para $0\le z\le3$,
$$
2^h d_z(h)\ge 11/27\quad(h\ge1),\qquad
2^h d_z(h)\ge158/243\quad(h\ge4).
\tag{Margen4}
$$

Ahora el déficit futuro es a lo sumo cuatro, de modo que después de una marca de la fila 1 se tiene $u'\le3$. De las mismas recursiones de primer salto de (Vecina) se obtienen las cotas para todo $u$
$$
\begin{array}{c|ccc}
 &w=1&w=2&w=3\\ \hline
C_u(2,w)&13/54&17/162&\\
C_u(3,w)&17/162&7/81&7/243\\
C_u(4,w)&17/486&59/1458& (7/243+59/1458)/3 .
\end{array}
$$
Las entradas de la tabla son **mayorantes**. Para explicitar la verificación, la fila $j=2$ usa $(2/9+1/2)/3$ y $(2/27+13/54)/3$, acotando la contribución de $u'\le3$ por §2. La fila $j=3$ usa $(2/27+13/54)/3$, $(4/81+17/162+17/162)/3$ y $C_{u'}(3,3)\le0$ con la cancelación de (Vecina). Para $j=4$ y $w<j$, la rama de fila 1 da cero. El máximo de la última fila es $(472/729)2^{-4}$.

Así como en §2, por inducción desde $j=4$,
$$
C_u(j,w)\le(472/729)2^{-j}\quad(w<j),\qquad
C_u(j,j)\le0\qquad (j\ge4).
\tag{Pequena4}
$$
En el paso diagonal se usa (Margen4) en $u'\le3$ y $158/243=474/729>472/729$.

**Aplicación a (Tres).** En el nuevo caso $y=4$ y $a>b$ se tiene $b=3$ y $a\ge4$. Si $c<a$, necesariamente $c=v-1$. Los términos con $a$ se cancelan y poniendo $h=\min(v,w)$ los otros tres valen $D_b(v,h)-C_b(v,h)\ge0$ por (Vecina). Si $c\ge a$ y $w\ge a$, (Pequena4) da el signo como en §3. Por último, si $c\ge a$ y $w<a$, entonces
$$
U=d_b(w)-C_a(a,w)
\ge (11/27)2^{-w}-(472/729)2^{-a}\ge0 .
$$
En consecuencia toda la prueba de §3 permite ahora un déficit inicial futuro de hasta cuatro.

## 6. Otra diferencia de mesetas y su monotonía

Usamos la notación de §4 con un superíndice o subíndice $n$ para indicar el número de filas. En particular $P_0^{[n]}$ es la probabilidad con entrada constante de déficit $n-1$. Ponemos
$$
R_z^{[n]}=(I-L_z^{[n]})^{-1}
=\int_0^\infty e^{-t}e^{tL_z^{[n]}}\,dt,\qquad
J_n=R_n^{[n]}P_0^{[n]}-P_0^{[n]},
$$
$$
K_n=(R_{n+1}^{[n]}-R_n^{[n]})P_0^{[n]},\qquad
B_n=K_n+(2I-L_{n+1}^{[n]})^{-1}J_n .
$$
Todas estas funciones de estado, salvo los propios $P_0^{[n]}$, se anulan en las fronteras ya decididas. La escritura de los resolventes incluye en particular $\int_0^\infty e^{-2t}e^{tL_z^{[n]}}dt=(2I-L_z^{[n]})^{-1}$.

**Lema.** Para $n\ge3$, $K_n$ es no negativa y no decreciente en cada déficit inicial en el interior de la carrera. Para $n=2$ la afirmación es falsa.

### 6.1. Recursión en el número de filas

Si el vector inicial es $(v_1,\mathbf w)$, entonces para $n\ge3$,
$$
\boxed{\displaystyle
K_n=R_{n+1}^{[n]}
\left[\mathbf1_{\{v_1\ge n+1\}} B_{n-1}(\mathbf w)\right].}
\tag{RecK}
$$
En efecto, la identidad de resolventes da $K_n=R_{n+1}^{[n]}(L_{n+1}^{[n]}-L_n^{[n]})P_1^{[n]}$, donde $P_1^{[n]}=R_n^{[n]}P_0^{[n]}$. Los generadores sólo difieren en la marca de fila 1 cuando $v_1\ge n+1$, que deja $n$ o $n-1$, respectivamente. Para evaluar $P_1^{[n]}$ en esas dos condiciones se compite contra una meseta de duración exponencial a déficit $n$. Condicionamos en el tiempo $s$ de la primera marca de la fila 1. Si la fila comienza en $n-1$, esa marca deja al menos el nivel relevante para las restantes $n-1$ filas, o sea déficit a lo sumo $n-2$. Si comienza en $n$ y la meseta de entrada no terminó aún, la marca deja $n-1$ y se necesita una segunda espera exponencial hasta que se cumpla el truncamiento. La condición sobre la meseta de entrada tiene probabilidad $e^{-s}$ y es independiente de los relojes de las demás filas. Por ello
$$
\begin{aligned}
P_1^{[n]}(n-1,\cdot)&=R_{n-1}^{[n-1]}P_0^{[n-1]},\\
P_1^{[n]}(n,\cdot)&=R_n^{[n-1]}P_0^{[n-1]}+
 (2I-L_n^{[n-1]})^{-1}J_{n-1}.
\end{aligned}
$$
La resta da (RecK). La positividad y la monotonía mencionadas se conservan por cada semigrupo aplicado a funciones no negativas crecientes en el interior que se anulan en las fronteras. Esto se justificó en §4.3 continuando el acoplamiento después de salir. Por §4.1 ya disponemos de esas propiedades para $J_n$. Así, si se prueban para $K_3$, la inducción por (RecK) da todos los demás casos.

### 6.2. Cálculos en dos filas

Con dos déficits $w,z>0$ ponemos $d=\min(w,z)$. Para $w=1$ se tiene $J_2=K_2=B_2=0$. Para $w\ge2$,
$$
J_2(w,z)=\tfrac14(1-3^{-d}).
$$
En efecto $P_0^{[2]}(w,z)=2^{-d}$, mientras que $P_1^{[2]}$ es $f_2(d)$ de §2, por la primera marca del reloj que acaba la meseta. La fórmula de $f_2$ se obtiene de (Margen3) o de la recursión previa. Para $w=2$ se tiene $K_2=0$ porque el valor de la entrada durante la meseta no distingue los déficits 2 y 3 para esa fila. Para $w\ge3$,
$$
K_2(w,z)=-\frac1{72}+\frac5{24}3^{-d}.
\tag{Kdos}
$$
Para verificarlo, al tomar la diferencia de los dos resolventes, la rama de fin de meseta no contribuye. En la rama de marca de la primera fila, quedan, respectivamente, déficits 2 y 1. Para el déficit 2 el valor futuro es $f_2(\min(2,z))$ porque tener entrada 3 o 2 es equivalente. Por ello $K_2(w,1)=1/18$ en el régimen $w\ge3$ y, para $d\ge2$, tres veces el valor es el valor previo más $17/36-1/2$. Aquí y en las fórmulas siguientes, en la rama de la segunda fila el mínimo $d$ baja en uno. Esto da (Kdos), que ya es negativa en $d=3$.

Para $Y=(2I-L_3^{[2]})^{-1}J_2$, la ecuación de resolvente da, si $w,z>0$,
$$
4Y(w,z)=J_2(w,z)+Y(\min(3,w)-1,z)+Y(w,d-1).
$$
Así para $w=2$ se tiene $B_2=Y=1/24$ en $d=1$ y $B_2=Y=19/288$ en $d=2$. Para $w\ge3$, la recurrencia da
$$
Y(w,z)=\frac{91}{864}-\frac14 3^{-d}+\frac{13}{108}4^{-d},
\qquad B_2(w,z)=h_d:=\frac{79}{864}-\frac1{24}3^{-d}+\frac{13}{108}4^{-d}.
\tag{Bdos}
$$
Se pueden verificar las fórmulas sustituyendo en la recurrencia, empezando con $Y(w,1)=5/96$. Aunque $h_d>0$, no es creciente en todo el intervalo. Para $d\ge2$,
$$
h_d-h_{d-1}=\tfrac1{12}3^{-d}-\tfrac{13}{36}4^{-d},
$$
que es negativo para $2\le d\le5$ y positivo desde $d=6$. Se necesita el resolvente siguiente.

### 6.3. La base en tres filas

Sea $K_3(v,w,z)$ en el interior $w,z>0$. Por (RecK) se anula para $v<4$ porque los déficits no aumentan. Para $v\ge4$ tiene la recursión
$$
4 K_3(v,w,z)=B_2(w,z)+K_3(v,\min(v,w)-1,z)+K_3(v,w,d-1),\qquad d=\min(w,z).
\tag{BaseK}
$$
En efecto la marca de fila 1 hace bajar $v$ a tres. De aquí se obtiene por inducción que $K_3(v,w,z)$ sólo depende de $z$ por $d$. Probamos primero que crece en $z$. Para $1\le d\le w$ ponemos
$$
\delta_{w,d}=K_3(v,w,d)-K_3(v,w,d-1)
$$
y extendemos por cero en $d=0$, en $w=0$ y en $d>w$. Para todo $v\ge4$ y $1\le d\le w$ vale
$$
4\delta_{w,d}=B_2(w,d)-B_2(w,d-1)
+\delta_{\min(v,w)-1,d}+\delta_{w,d-1}.
$$
En $w=1,2$ el primer término es no negativo. En $w\ge3$ es $31/288$ para $d=1$ y $h_d-h_{d-1}$ para $d\ge2$. Para detallar la inducción, la tabla presenta cotas inferiores racionales para $10^6\delta_{w,d}$, vacía donde no se usa
$$
\begin{array}{c|rrrrr}
 &d=1&d=2&d=3&d=4&d=5\\ \hline
w\ge3,\ d\le w&26900&3390&205&&\\
w\ge4,\ d\le w&33600&5919&890&126&28
\end{array}
$$
En la primera línea se puede usar cero para el término de la fila menor. En la segunda, para $d\le3$ se usa la primera línea porque $\min(v,w)-1\ge3$. Para $d=4,5$ basta cero. Formalmente se induce primero en $d$ y a $d$ fijo en $w$, por lo que se dispone de la no negatividad de la fila menor incluso cuando no se emplea una cota cuantitativa para ella. Las cotas se comprueban sustituyendo las diferencias exactas de (Bdos) y dividiendo por cuatro. Por ejemplo para $d=4$ se usa $10^6(h_4-h_3)>-382$ y para $d=5$ se usa $10^6(h_5-h_4)>-10$. Desde $d=6$ todos los términos de la recursión son no negativos. Esto prueba monotonía en $z$ y no negatividad.

Para comparar $w$ con $w+1$ a $z\le w$, el término $B_2(w,z)$ no disminuye. Esto vale por (Bdos) para $w\ge3$ y por los valores explícitos en los dos cambios previos. Los otros dos términos de (BaseK) se comparan por inducción en $w+z$, pues las primeras filas tras una marca en la segunda componente son no decrecientes en $w$ y menores que los argumentos originales. Si $z>w$ se usa el truncamiento en el valor de $w$ y la monotonía en $z$ ya probada. Finalmente se compara $v$ con $v+1$ en la misma recursión por inducción en $w+z$ y la monotonía en $w$ recién establecida. El paso de tres a cuatro para $v$ sólo requiere no negatividad. Así queda verificada la base y con ella el lema de §6.

## 7. Extensión a déficit inicial futuro $m+1$

Se toma la misma proposición que en §4 reemplazando $y\le m$ por $y\le m+1$. La prueba es de nuevo por inducción en $m$. Para $m=2,3$ se usa [objetivo.md](objetivo.md) §7 y la prueba de §5 respectivamente.

Escribamos $m=n+1$, con $n\ge3$. Sólo queda el caso $y=n+2$, pues todos los menores ya están cubiertos por §4. Si $x=y$ se agrega la meseta inicial a la de déficit $y$ de la entrada futura y se aplica §4 tras el primer descenso, como en §4.3. Si $u\le y$, $L_x^{[m]}$ actúa en el estado actual como $L_y^{[m]}$. Por tanto suponemos $x,u\ge n+3$ y $a=(\min(u,x)-1)^+\ge n+2$. Abreviamos de nuevo $L_z=L_z^{[n]}$ y $P_0=P_0^{[n]}$. Sean $T_1$ y $T_2$ los primeros instantes en que el déficit de entrada es a lo sumo $n+1$ y $n$, respectivamente. Pueden coincidir.

Condicionando en la hora $s$ de la primera marca de la fila 1 obtenemos para $z=u,a$,
$$
P_z=\int_0^\infty e^{s(L_z-I)}B(s)\,ds,
$$
con la misma función en las dos fórmulas
$$
B(s)=
\begin{cases}
R_{n+1}^{[n]}P_0+
\displaystyle\int_0^{T_2-s} e^{t(L_{n+1}-I)} J_n\,dt,&0\le s<T_1,\\
P_1^{[n]},&T_1\le s<T_2,\\
P_0,&s\ge T_2 .
\end{cases}
$$
En efecto si $s<T_1$ la fila 1 queda a déficit $n+1$. Si la marca siguiente ocurre antes de $T_2$, pasa a $n$ y se necesita una espera más. Si ocurre después, ya se llega a déficit a lo sumo $n-1$. Esto da la integral de la primera rama. En la segunda rama la primera marca deja $n$ y basta la siguiente. La tercera ya está truncada desde la primera marca.

Para cada $s$ la función $B(s)$ es una mezcla de probabilidades en $n$ filas con entradas deterministas de déficit inicial a lo sumo $n+1$. Así $L_a B(s)\ge0$ por la hipótesis de inducción. Además la medida vectorial $-dB(s)$ tiene densidad y masas no negativas y crecientes en los déficits interiores. La densidad en $s<T_1$ es $e^{(T_2-s)(L_{n+1}-I)}J_n$ y es nula en los otros intervalos. Si $T_1<T_2$, las masas en esos dos puntos son
$$
K_n+\int_0^{T_2-T_1}e^{t(L_{n+1}-I)}J_n\,dt,\qquad J_n.
$$
Si coinciden hay una masa $K_n+J_n$. Se usa §4.1 para $J_n$, §6 para $K_n$ y la preservación del orden por los semigrupos para esas funciones.

Finalmente, la integración por partes en (Primera), con los saltos incluidos, da
$$
\boxed{\begin{aligned}
L_x^{[m]}P(u,\mathbf v)={}&
\int_0^\infty e^{s(L_a-I)}L_a B(s)\,ds\\
&+\int_{(0,\infty)}
\big(e^{s(L_u-I)}-e^{s(L_a-I)}\big)(-dB(s)).
\end{aligned}}
\tag{Variacion3}
$$
En efecto el término de borde común en cero se cancela al restar $(L_a-I)P_a$ de $(L_u-I)P_u$ y la integral en infinito tiene borde nulo. El primer sumando es no negativo por inducción y el segundo por la comparación de las dos dinámicas hasta $s$ con $u\ge a$, como en §4.3. Esto prueba la extensión.

## 8. Obstrucción para la siguiente unidad de déficit

**Contraejemplo al signo separado.** Para $y=m+2$ puede ser estrictamente negativo el segundo sumando de (Variacion3), aun con una sola meseta de entrada seguida de un salto al nivel. No se refuta el signo de la suma.

Tomemos $m=3$, de modo que los operadores de la derecha actúan en $n=2$ filas. Elegimos los déficits
$$
x=u=6,\qquad (v,w)=(6,5),\qquad y=5
$$
y hacemos que el déficit de la entrada valga cinco hasta $T>0$ y cero después. Aquí $a=5$. Se conserva la fórmula de integración por partes (Variacion3), condicionando en la primera marca de la fila 1 a tiempo $s$. Ahora $B(s)=P_0^{[2]}$ para $s\ge T$. Para $s<T$, el primer déficit después de la marca de fila 1 es cuatro. Al tender $s$ a $T$ por izquierda, la marca siguiente de esa fila cae después de $T$ con probabilidad que tiende a uno, pasando directamente a déficit cero. Por tanto el salto de $-dB$ en $T$ es
$$
Z=(R_4^{[2]}-I)P_0^{[2]}.
$$
En el intervalo abierto $(0,T)$, $B(s)$ es una función diferenciable de $T-s$ con derivada acotada uniformemente al bajar $T$ a cero. En efecto es la probabilidad en las tres filas con primer déficit cuatro y con la entrada a déficit cinco durante $T-s$ y luego cero. Se obtiene aplicando el semigrupo de un generador finito durante $T-s$. La diferencia de los dos semigrupos en el segundo sumando de (Variacion3) es $O(s)$ en ese intervalo. Por ello la parte continua aporta $O(T^2)$.

Para evaluar el salto, $P_0^{[2]}(v,w)=2^{-\min(v,w)}$ en el interior. La función $Z$ se anula en las fronteras y sólo depende de $\ell=\min(v,4)$ y $d=\min(v,w)$. Esta última afirmación se comprueba al iterar la ecuación de resolvente, que en el interior toma la forma
$$
3Z(v,w)=Z(\ell-1,w)+Z(v,d-1)
+\mathbf1_{\{\ell\ge2\}}2^{-\min(\ell-1,w)} .
$$
En efecto $(I-L_4^{[2]})Z=L_4^{[2]}P_0^{[2]}$ y la contribución de la marca terminal en el último miembro se cancela con los dos términos diagonales del generador. Para $v=1$, $Z=0$. Para $v=2$, $Z(2,1)=1/6$ y $Z(2,2)=2/9$. La misma recursión da
$$
\begin{aligned}
Z(3,1)&=2/9,& Z(3,2)&=25/108,& Z(3,3)&=19/81,\\
Z(4,1)&=13/54,& Z(4,2)&=13/54,&
Z(4,3)&=389/1944.
\end{aligned}
$$
En particular $Z(4,5)=Z(4,4)=136/729$ y $Z(5,5)=3185/17496$. A primer orden la diferencia de los semigrupos en el salto sólo pide el cambio de la primera de las dos coordenadas, de seis a cinco o a cuatro. En consecuencia, en este ejemplo,
$$
\int_{(0,\infty)}\!
\big(e^{s(L_u-I)}-e^{s(L_a-I)}\big)(-dB(s))\Big|_{(6,5)}
=T[Z(5,5)-Z(4,5)]+O(T^2)
=-\frac{79}{17496}T+O(T^2).
$$
El otro sumando de (Variacion3) es no negativo por [objetivo.md](objetivo.md) §7, pues se evalúa en dos filas con entradas de déficit inicial a lo sumo cuatro y $a=5$.

**Punto abierto.** En la prueba por diferencias vecinas el paso que utiliza $y\le4$ es la estimación de la diferencia de la fila competidora contra la ganancia en la última fila. (Vecina) se mantiene sin esa condición, pero compara dos diferencias en el mismo estado y en (Tres) se necesitan estados distintos. Para la inducción en filas una eventual extensión de (Variacion3) a todas las entradas necesita permitir alguna compensación entre sus dos integrales, o modificar la descomposición. Ninguna de estas pruebas ni el orden de los conteos de una sola fila de [actividad_inversa.md](actividad_inversa.md) §5 permite concluir (Act).
