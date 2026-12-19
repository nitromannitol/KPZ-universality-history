# Exclusión de los cambios causados por las etiquetas duales cercanas

**Resultado parcial bajo (CU).** Este cálculo admite el fallo de una potencia estrictamente menor que tres, algo mayor que una potencia ya disponible. Prueba que, para dos masas separadas por una fracción del ancho de la ventana de (Separar), en la parte donde los directos coinciden en gradientes cerca del contacto, la diferencia de respuestas producida por *ganadores próximos* es pequeña. La escala de proximidad puede ser una fracción del período. Los máximos lejanos permanecen en la estimación. Esta nota no demuestra la nueva potencia.

## 1. Parámetros y enunciado

Supongamos disponible la potencia de presión $p_0\in(2,3)$ en una ampliación compacta de las pendientes de trabajo, por ejemplo mediante [G] (Pol). Tomamos
$$
p_0<p_1\le p_0+(3-p_0)/16,\qquad
p_2=p_0+(3-p_0)/4,\qquad p_3=p_0+(3-p_0)/2,
$$
$$
\xi_j=(1+1/p_j)/2,\qquad q=\xi_3,\qquad
\mu=2-1/q,\qquad \sigma=1+\mu-1/q=3-2/q>0 .
$$
En el fallo de $p_1$ tomamos el récord de [cruces.md](cruces.md) §2 y períodos $P\asymp\sqrt{tH}$ como en [objetivo.md](objetivo.md) (Separar). Así
$$
c H^{p_0}\le t\le H^{p_1},\qquad
c t^{\xi_1}\le P\le C t^{\xi_0}.
$$
Todas las masas están a distancia $O(H)$ de $P\rho$ para la pendiente seleccionada $\rho$. Fijamos los márgenes y las constantes de comparación. Se usan los equilibrios enteros ordinarios del anillo, con los directos $h^m$ ordenados en gradientes, e independientemente las máscaras $b^m$ ordenadas y construidas con reflejados, como en [objetivo.md](objetivo.md) §14.1. Abreviamos en cada masa
$$
S_i^m=h_i^m+b_i^m,\qquad M^m=\max_i S_i^m,\qquad
p_i^m=M(\Phi_i h^m,b^m)-M^m,\qquad u_i^m=\mathbb E_b p_i^m.
$$
Para dos masas $k,k+G$, con $1\le G\le C H$, ponemos $D_b=b^{k+G}-b^k$ y
$$
N_i(r)=\sum_{d_P(j,i)\le 2r+2}(D_b(j)-D_b(j-1)),
$$
donde $d_P$ es la distancia del ciclo y se suma una vez por residuo. Es el número de etiquetas duales en el arco indicado contando multiplicidad.

**Teorema de las capas.** Sea $m=k$ o $k+G$. Para cada $0<\tau<\sigma$ se tiene, si $x=r/P$, $P t^{-q}\le r\le P/100$,
$$
\boxed{\displaystyle
\mathbb E_h\sum_i\left(
\mathbb E_b\!\left[
 (p_i^m\wedge N_i(r))
 \mathbf1_{\{\exists j:\ d_P(j,i)\ge r,\ S_j^m\ge M^m-N_i(r)\}}\right]\right)^2
\le C_\tau\frac{H^2}{t}
  \left(\frac GH\right)^{1-\tau}x^{\sigma-\tau}.}
\tag{CapaDual}
$$
La restricción de la máscara está **dentro** de la esperanza que se eleva al cuadrado. Para la interpretación en términos de ganadores de la otra masa véase §6.

## 2. Estimaciones de movimiento y de oscilación en todas las escalas

Escribimos $D(w)=P(w/t)^q$, $e(w)=D(w)/w$ y
$$
A(w)=D(w)^2/w\asymp H(w/t)^{1/p_3}.
$$
Tomamos $T=\kappa t$ con $\kappa>0$ pequeña fija. Para $1\le w\le T$ usamos los dos experimentos de [rival_movil.md](rival_movil.md) §2. Son los óptimos directos hacia cualquier destino y los óptimos desde cualquier inicio hacia una máscara futura, partiendo en ambos casos de entradas estacionarias en su orientación. Si $n(w)$ cuenta los avances en una porción de longitud $w$ desde el extremo observado y $c_m=v'(m/P)$, entonces para todo orden fijo $a\ge1$
$$
\left\|\max_{\rm óptimos}|n(w)-c_m w|\right\|_a\le C_a D(w).
\tag{TrayectoCapa}
$$
Se admite observar sólo el intervalo de longitud $w$ o una historia más larga con el mismo extremo. Para el primer caso se prolonga la historia en el sentido de la entrada usando estacionariedad: cualquier óptimo del tramo se puede completar por un óptimo hasta su sitio de comienzo en la orientación considerada.

Otra consecuencia, para una máscara ordinaria $b^m$, es
$$
\left\|\sup_{|d|\le C_0 r}
\left|b^m_{i+d}-b^m_i-(m/P)d\right|\right\|_a
\le C_{a,C_0} H x^\mu,\quad
P t^{-q}\le r\le P/100,\quad x=r/P ,
\tag{OscCapa}
$$
uniforme en el sitio determinista $i$. No se toma el supremo en $i$ dentro de esta última norma.

### 2.1. Insumos para la inducción de secantes

Para longitudes $w\ge t^{1/4}$ usamos los dos controles de losas de [rival_movil.md](rival_movil.md) §2 con la escala del récord
$$
B_w=\min(\sqrt w,H(w/t)^{1/p_1}),\qquad R_w=\sqrt{wB_w}.
$$
Para $1\le w<t^{1/4}$ usamos los mismos controles con la potencia disponible $p_0$, $B_w=w^{1/p_0}$, $R_w=w^{\xi_0}$. En este último caso se requieren sólo las pendientes de una ampliación compacta fija. En las dos regiones
$$
B_w\le C H(w/t)^{1/p_2},\qquad
\frac{A(w)}{B_w}\ge c (t/w)^{1/p_2-1/p_3}.
\tag{MargenCapa}
$$
Para la segunda región basta
$$
1/p_1\ge 1/(4p_0)+3/(4p_2).
$$
En efecto $1/p_0-1/p_1\le (p_2/(4p_1))(1/p_0-1/p_2)$ y $p_2/(4p_1)<3/4$. Por tanto $w^{1/p_0}\le t^{1/p_1}(w/t)^{1/p_2}$. Además $P/R_w$ está acotado por una potencia fija de $t/w$ en ambas regiones. El período alcanza el ancho requerido en la primera al reducir $\kappa$ y en la segunda por $P\gtrsim t^{\xi_1}$. En los controles a duración $w$ se usa su propia escala para los subtramos interiores de la prueba de puentes, como en aquella nota. No se necesita comparar las dos definiciones de $B_w$ en el punto de corte.

### 2.2. Prueba de (TrayectoCapa)

Basta una cadena de intervalos con extremo observado fijo y longitudes $w_j=T'2^{-j}$, $T/2<T'\le T$, hasta $w_J=w$. Así se cubre cada $w$ sin exigir una malla común para todos. Escribimos $D_j=D(w_j)$, $e_j=e(w_j)$, $A_j=A(w_j)$. Nótese que $D_j\ge P t^{-q}\ge c t^{\xi_1-q}$, una potencia creciente. Para $1\le B\le t^{1/200}$ queremos, salvo error $C_a B^{-a}$ de cualquier orden, la banda
$$
|n(w_j)-c_m w_j|\le C_* B D_j,\qquad j\le J .
\tag{BandaCapa}
$$

Fijamos primero $C_*$ grande para la inducción como se precisa abajo. Si $B e_J\ge b_*$ con $b_*>0$ pequeño fijo, se puede estimar directamente el nivel final por el cono de Poisson. Precisamente en todos los niveles con $B e_j\ge b_*$ la probabilidad de exceder $C' B D_j$ es menor que toda potencia inversa de $t$, tomando $C'$ suficientemente grande en función de $b_*$. Se usan $P$ cadenas de primeras marcas en la orientación respectiva, la desigualdad $w_j\le B D_j/b_*$ y la cota inferior sobre $D_j$. Para esos niveles se admite en (BandaCapa) la constante mayor $\max(C_*,C')$. Como $e_j$ crece con $j$, no se necesita continuar la inducción desde ellos.

En los niveles con $B e_j<b_*$ usamos la malla de [rival_movil.md](rival_movil.md) §2 centrada en $m/P$, de paso $R_{w_j}/w_j$ hasta distancia $C_1 C_* B e_j$ con un paso de margen. Incluimos el centro. La constante $C_1$ depende de la cota inferior de curvatura. Tomamos $b_*$ tan pequeño que, aun trasladando la malla por $\pm e_j$, las pendientes queden en el compacto ampliado, usando $R_{w_j}/w_j\le C e_j$ por (MargenCapa). Para $w_j\ge t^{1/4}$ los desplazamientos de pendiente son $O(t^{-1/50})$, pues
$$
e_j\le C t^{\xi_0-q-(1-q)/4},\qquad
\xi_0-q\le1/20,\qquad (1-q)/4\ge1/16 .
$$
Más precisamente $\xi_0-1/4-3q/4\le -1/40$ al sustituir $p_3=(p_0+3)/2$ y $2<p_0<3$. Con $B\le t^{1/200}$ esto da el exponente indicado y respeta el margen de [cruces.md](cruces.md) §2. Para los controles en las mitades que queden bajo $t^{1/4}$ usamos la potencia ordinaria en ellas.

Pedimos el puente simultáneo entre todos los pares de extremos dentro de $C_2R_{w_j}$ del desplazamiento característico en las pendientes de la malla, con $C_2$ fijo mayor que dos más la constante de Lipschitz de $v'$. También los mayorantes del premio inclinado de todo camino en ambas mitades en esas pendientes y sus traslaciones por $\pm e_j$ cuando se requiere el nivel siguiente, y los mayorantes en $m/P\pm e_0$ en la losa inicial. El error permitido es $B A_j$ y el rango inicial se pide $\le BH$. Estas exigencias simultáneas fallan con probabilidad $\le C_a B^{-a}$ de cualquier orden. En efecto los números de pendientes y ventanas son polinómicos en $B,t/w_j$, pues $w_j/R_{w_j}$ entra sólo en el cociente $D_j/R_{w_j}$. Por (MargenCapa) se suman las cotas de Markov de orden suficientemente alto en cada malla, también en las mitades. Los fallos de acceso admiten potencias arbitrarias de $w_j^{-1}$, y todo nivel en el que se piden satisface $w_j>D_j/b_*\ge c t^{\xi_1-q}$. El rango inicial se controla con [cruces.md](cruces.md) (Rango).

El inicio y el paso de la inducción son los de (SecanteMovil). Comparamos el óptimo de longitud $T'$ con el puente de desplazamiento $\lfloor c_m T'\rfloor$, pagando el rango en el otro extremo. Los dos mayorantes iniciales y (CU) dan $|n(T')-c_m T'|\le C B D_0$. Si el desplazamiento de un intervalo de longitud $w_j$ cumple (BandaCapa), elegimos en la malla una pendiente $y$ con $|n(w_j)-w_jv'(y)|\le C_2 R_{w_j}$. El tramo es óptimo entre sus extremos. Comparamos su puente en $y$ con las cotas superiores de las mitades, usando $y\pm e_j$ en la mitad observada y $y$ en la otra. Se deduce
$$
|n(w_{j+1})-n(w_j)/2|\le C B D_j .
$$
Las constantes del inicio y de este paso no dependen de $C_*$. Se fija éste para que $C_*/2+C\le 2^{-q}C_*$ y para cubrir el inicio. Se integra en $B$ hasta $t^{1/200}$ y en el fallo final se paga la norma de orden doble de las cadenas de Poisson, a lo sumo $C_a(w+\log(2P))$. Esto demuestra (TrayectoCapa).

### 2.3. Prueba de (OscCapa)

Basta el directo ordinario, pues basta reflejar y tomar el máximo de dos vecinos para la máscara. Escribimos $w=t x^{1/q}$, de modo que $w\ge1$, $D(w)=r$ y $A(w)\asymp H x^\mu$. Para $w>T$ usamos directamente (Rango), pues $x\ge\kappa^q$ y la altura corregida es periódica. Para $w\le T$ observamos la evolución de duración $w$ que termina en el instante de muestreo.

Fijemos $1\le B\le t^{1/200}$. Si $B e(w)<b_*$, repetimos el nivel final de §2.2 incluyendo una comparación adicional. Para cada óptimo de desplazamiento $n$ de esa duración elegimos $y$ en su malla con $|n-wv'(y)|\le C_2 R_w$. Al cambiar el destino en $d$, $|d|\le C_0 r$, y conservar **el mismo origen levantado**, el nuevo desplazamiento $n+d$ está a distancia a lo sumo $C B D(w)$ de $c_m w$. Ampliando la malla por una constante y reduciendo $b_*$, podemos escoger $y'$ con $|n+d-wv'(y')|\le C_2 R_w$. Pedimos el mayorante de caminos en esa malla además del control de los puentes, a costo $B A(w)$ y con la misma cota de fallo. Comparamos el premio inclinado del óptimo en $y'$ con el del puente en $y'$ hacia el sitio desplazado. La pérdida en altura corregida por $m/P$ es a lo sumo
$$
2B A(w)+|y'-m/P||d|\le C B A(w).
$$
Se invierte la comparación desde el otro sitio para el signo opuesto. Los controles son simultáneos y no se considera un desplazamiento negativo sin acceso: en este régimen el nuevo desplazamiento está a distancia $O(B e(w)w)$ del característico y se pidió el puente correspondiente. 

En el régimen $B e(w)\ge b_*$, la norma de cualquier orden fijo del supremo de oscilación para el sitio $i$ es a lo sumo $C_a r$ por telescopado y [multilineas.md](multilineas.md) §10 (ExpN). De modo que la probabilidad de exceder $C B A(w)$ es a lo sumo $C_a (B e(w))^{-a}$, lo cual por sí solo no es uniforme en $e(w)$ para integrar en $B$. Para evitar esa pérdida distinguimos dos casos. Si $e(w)\ge b_*/2$, la cota $C_a r$ ya prueba (OscCapa). Si $e(w)< b_*/2$, integramos (BandaCapa) y la comparación de destinos hasta
$$
B_*=\min\{t^{1/200},\, b_*/(2 e(w))\}.
$$
Para el resto usamos Cauchy–Schwarz en el fallo de la prueba de $B_*$ y la norma de orden doble acotada por $C_a r$. El cociente $r/A(w)=1/e(w)$ es a lo sumo una potencia fija de $B_*$: cuando activa el primer umbral usamos $1/e(w)\le Ct/P$. Así la probabilidad $C_N B_*^{-N}$ de orden arbitrario absorbe ese cociente. Esto demuestra (OscCapa).

### 2.4. Número de etiquetas y traslado simultáneo

En la ley de las máscaras, para cualquier centro determinista y cualquier arco de radio $C_0 r$, el conteo $N$ de las $G$ etiquetas en ese arco satisface
$$
\mathbb E N\le C G x,\qquad \|N\|_a\le C_a H x^\mu .
\tag{CuentaCapa}
$$
La primera cota sigue de la simetría cíclica y la segunda de (OscCapa) en las dos máscaras, pues el conteo se obtiene restando incrementos y $G x\le C H x^\mu$. Si el arco abarca el ciclo completo se usa $N=G$ y el hecho de que $x$ está acotado inferiormente por una constante.

Para transportar componentes de la máscara generamos los dos reflejados extremos y, entre ellos, todos los reflejados sucesivos. Como en [cortes_duales.md](cortes_duales.md) §3 seguimos el desplazamiento hacia la izquierda de cada una de sus etiquetas durante un intervalo de tiempo traspuesto de longitud $w$. En todo intervalo determinista $1\le w\le T$ se cumple
$$
\left\|\max_{\rm etiquetas}|\text{desplazamiento}-c_m w|\right\|_a
\le C_a D(w) .
\tag{TodasCapa}
$$
Esto usa una comparación simultánea. En las coordenadas en que los reflejados son directos, la etiqueta de cada masa se mueve entre los dos extremos de [vueltas.md](vueltas.md) §6.1 (ReglaCorte). Se la encierra entre los dos cortes extremos desde su sitio inicial. El inferior sigue el perfil de masa $k$ y desempata las ramas quedándose en el mismo sitio. El superior sigue el de masa $k+G$ y desempata usando el sitio anterior. El orden se verifica cuando los cortes empatan por el orden de los gradientes, y al estar separados los saltos unitarios no pueden cruzarlos. Cada corte extremo es la frontera de los orígenes del perfil respectivo y sus desplazamientos se acotan simultáneamente para todo sitio inicial por (TrayectoCapa), como en [etiqueta_marcador.md](etiqueta_marcador.md) §4. El cambio de velocidad cuesta $CwG/P\le CP w/t\le C D(w)$. Pasar del reflejado a su máscara agrega a lo sumo dos sitios. No se paga el número de masas al tomar el máximo.

## 3. Proyección con la máscara de entrada revelada

Para $1\le r\le P/100$, $z\ge1$ y una de las dos masas fijamos el vector no negativo de funciones de los perfiles
$$
f_i(h,b)=(p_i(h,b)\wedge z)\,
 \mathbf1_{\{\exists j:\ d_P(j,i)\ge r,\ S_j\ge M-z\}}.
$$
Sea $\mathsf P_v$ el semigrupo de la máscara por tiempo $v$, dejando fijo el directo. Para $P t^{-q}\le r\le P/100$ y
$$
1\le v\le U=\min\{T,t(r/P)^{1/q}\}
$$
se cumple
$$
\mathbb E_{h,b}\sum_i|\mathsf P_v f_i(h,b)|^2\le C z^2/v .
\tag{RivalCapa}
$$
En particular no se promedia la máscara de entrada antes del cuadrado.

**Prueba.** La expresión izquierda es no creciente en $v$ por Jensen y estacionariedad de los gradientes de $b$. Basta acotar su integral entre cero y $v$ por $C z^2$. Para $v\le 2$ se usa $f_i\le p_i$ y (Mascara) a potencia dos. Para $v>2$ colocamos el directo ordinario a tiempo cero y la máscara terminal ordinaria a tiempo $v$, independientes entre sí y de todos los relojes intermedios. Ambos perfiles se revelan al principio y las marcas se revelan en orden directo. Con la notación de [rival_movil.md](rival_movil.md) §§3–4, usamos una función periódica $g$ de período uno, valores en $[0,1]$ y constante de Lipschitz $\le CP/r$. Tomamos
$$
V_s=\max_j\{h_j(s)+b_j(s)+2z\,g((j-c_m s)/P)\}-M,\qquad 0\le s\le v .
$$
Para $1\le w\le v$ y $0\le s\le v-w$,
$$
\|V_{s+w}-V_s\|_2\le C z\,D(w)/r\le C z (w/v)^q.
$$
Se sigue al ganador del primer corte hacia el segundo y al del segundo hacia el primero como en (PasoMovil). (TrayectoCapa) se aplica a ambos porque las máscaras futuras o los directos iniciales en los extremos del tramo de longitud $w$ tienen sus leyes ordinarias y son independientes de los relojes intermedios. Para esta cota de incrementos se volvió a promediar sobre todos los datos.

Tomando la última malla de paso $[1,2)$ y llamando $b_*(s)$ al extremo derecho de la celda, el argumento de (ProyeccionMovil) es válido incluso revelando la máscara terminal. En efecto para toda prueba previsible se usa la isometría de la martingala de conteos con la información inicial ampliada. Los incrementos de $V$ se pagan con la estimación precedente en la probabilidad completa, y $\sum_j2^{j/2}2^{-jq}<\infty$. Por dualidad,
$$
\mathbb E\int_0^v\sum_i
\left|\mathbb E[\Delta_{i,s} V_{b_*(s)}\mid\mathcal F_{s-}]\right|^2 ds
\le C z^2 .
$$
Aplicamos la cobertura aleatoria de [rival_movil.md](rival_movil.md) §4 para $\delta=r/P$, independiente del experimento. Se cobra $f_i$ en la variación con signo negativo, salvo el fallo del cono de las dos unidades de tiempo posteriores, que se paga después de condicionar por $C z P e^{-c_1 r}$. Esta cota se conserva porque el fallo sólo consulta relojes posteriores, independientes también de la máscara terminal. Como $r\ge c t^{\xi_1-q}$ el costo en la norma integrada queda acotado por $Cz$. La proyección de $f_i$ a tiempo $s$ es exactamente $\mathsf P_{v-s} f_i$ en el directo actual y la máscara terminal. Ambos perfiles son independientes y estacionarios en gradientes. Así la integral que queríamos acotar es $O(z^2)$, y se obtiene (RivalCapa).

## 4. Abrir la máscara hasta antes de un traslado anómalo

Queremos estimar, para $z=1,2,4,\ldots$,
$$
W_i(z)=\mathbb E_b[f_i(h^m,b^m)\mathbf1_{\{N_i(r)\ge z/2\}}],
\qquad \|W(z)\|^2=\mathbb E_h\sum_i W_i(z)^2 .
$$
En el experimento siguiente escribimos las máscaras $b(u)$ a distancia temporal $u$ del instante de observación. La evolución traspuesta va de $u$ mayor a $u$ menor y $b(0)$ es la máscara de observación en $W_i$. Los directos son independientes y permanecen fijos. Generamos todas las máscaras desde entradas estacionarias conjuntas en $U$ hasta cero. Para cada $i$ consideramos los centros $i+c_m u$ en el ciclo, permitiendo valores reales. Ponemos
$$
u_j=2^{-j}U,\quad 0\le j\le J,\qquad 1\le u_J<2 .
$$
Los intervalos son $[u_{j+1},u_j]$ para $j<J$ y $[0,u_J]$ para $j=J$. Llamamos fallo $E_j$ a que en ese intervalo alguna etiqueta tenga, respecto del avance a velocidad $c_m$, un error de desplazamiento mayor que $r2^{-jq/2}$. Como $D(u_j)\le r2^{-jq}$, (TodasCapa) y Markov dan
$$
\mathbb P(E_j)\le C_a 2^{-ja}
\tag{FalloCapa}
$$
para todo $a$ fijo. Cada $E_j$ depende únicamente de la entrada en $U$ y de los relojes desde $U$ hasta el extremo de menor índice temporal $u$ de su intervalo.

Para trasladar las etiquetas desde la observación hasta la entrada examinamos los intervalos por orden $J,J-1,\ldots,0$. En ausencia de fallos toda etiqueta en el arco contado por $N_i(r)$ está, en $U$, a distancia a lo sumo $C_0 r$ del centro correspondiente, con $C_0=5+\sum_{j\ge0}2^{-jq/2}$. Si el primer fallo es $E_j$ con $j<J$, la misma conclusión se aplica en $v_j=u_{j+1}$, justo antes de ese intervalo en el orden del examen. Para un primer fallo $E_J$ tomamos $v_J=0$. Esta comparación sigue las etiquetas del acoplamiento, sin invertir ninguna regla de salto. Sea $C_i(v)$ la condición de que en el arco ampliado a tiempo $v$ haya al menos $z/2$ etiquetas. Entonces punto a punto
$$
\mathbf1_{\{N_i(r)\ge z/2\}}
\le \mathbf1_{C_i(U)}+
\sum_{j=0}^{J}\mathbf1_{C_i(v_j)\cap E_j}.
$$
No retenemos la condición de que los intervalos anteriores en el examen hayan sido buenos. En cada término de la derecha, al revelar hasta el tiempo $v$ indicado en el sentido de generación desde $U$, el evento ya es conocido y los relojes restantes de duración $v$ están frescos.

Por (CuentaCapa) y (FalloCapa), con $Z=H x^\mu$, las probabilidades de estos eventos están acotadas por
$$
C G x/z,\qquad C_a(Z/z)^a,\qquad C_a 2^{-ja}
$$
simultáneamente para cada orden fijo $a$, omitiendo el tercer mayorante para el primer término. Para $0<\tau<\sigma$ interpolamos con peso $1-\tau$ en el primer mayorante y $\tau/2$ en cada uno de los otros dos, truncados por uno. Con $a$ suficientemente grande resulta una cota
$$
C_\tau (G x/z)^{1-\tau}
 \min(1,(Z/z)^4)\,2^{-4j}
\tag{CostoCapa}
$$
con el factor final reemplazado por uno en el primer término. Esta interpolación no exige independencia entre fallos y conteos.

Al promediar $f_i$ con cada restricción de la derecha, se promedian primero los relojes frescos. Para un evento $A_i$ conocido a tiempo $v$ por ese procedimiento, Cauchy–Schwarz y (RivalCapa) dan
$$
\mathbb E_h\sum_i\big|\mathbb E_b[f_i\mathbf1_{A_i}]\big|^2
\le \left(\sup_i\mathbb P(A_i)\right)
\mathbb E_{h,b(v)}\sum_i|\mathsf P_v f_i(h^m,b^m(v))|^2
\le C \left(\sup_i\mathbb P(A_i)\right)\frac{z^2}{1+v}.
$$
El paso usa la independencia de los directos respecto del experimento de máscaras y la no negatividad cuando se suman los términos. Para $v=0$ se aplica otra vez (Mascara). Como $(1+v_j)^{-1}\le C 2^j/U$ incluso para $j=J$, al tomar raíces y sumar se obtiene
$$
\|W(z)\|\le
\frac{C_\tau z}{\sqrt U}
 (G x/z)^{(1-\tau)/2}\min(1,(Z/z)^2).
\tag{NivelCapa}
$$

## 5. Suma de niveles

La integridad del conteo de etiquetas permite elegir un $z$ diádico con $z/2\le N_i(r)\le z$ si el conteo es positivo. Para esa elección el integrando de (CapaDual) queda mayorado por el de $W_i(z)$. Sumamos las segundas normas en (NivelCapa). Las potencias de $z$ antes y después del corte en $Z$ son respectivamente $(1+\tau)/2$ y $(1+\tau)/2-2$. Por tanto el cuadrado del costo es a lo sumo
$$
\frac{C_\tau}{U}(G x)^{1-\tau} Z^{1+\tau}
\le C'_\tau\frac{H^2}{t}\left(\frac GH\right)^{1-\tau}
x^{1-\tau+\mu(1+\tau)-1/q}.
$$
El primer mayorante también vale para $Z<1$, usando sólo la cola. El exponente final es $\sigma-\tau(1-\mu)\ge\sigma-\tau$. Esto demuestra (CapaDual).

## 6. La parte del cambio de ganador explicada por cortes duales próximos

Sea $R=\lfloor\delta P\rfloor$, $0<\delta<1/100$, y sea $A_i$ el evento directo de que $h^{k+G}-h^k$ sea constante en $[i-R,i+R]$. Llamamos $C_i^\delta$ al evento de que en cada una de las dos parejas de perfiles **haya al menos un ganador anterior** de $M^m$ a distancia a lo sumo $R$ de $i$. Para $G/H\to\lambda$, $0<\lambda\le1$, se cumple
$$
\boxed{\displaystyle
\limsup_{\rm récord}\frac t{H^2}
\mathbb E_h\sum_i\left(
\mathbf1_{A_i}\mathbb E_b[|p_i^{k+G}-p_i^k|\mathbf1_{C_i^\delta}]
\right)^2
\le C_\tau\lambda^{1-\tau}\delta^{\sigma-\tau}.}
\tag{ProximosDual}
$$

En efecto supongamos $A_i$ y que la ganancia mayor corresponde a la masa $m$ y la menor a $m'$, con diferencia estricta. Elegimos en $m'$ un ganador anterior $j$ a distancia $\le R$. Si $q_i^m$ denota el candidato en la marca antes de tomar parte positiva respecto de $M^m$, la constancia directa da
$$
q_i^m-q_i^{m'}=S_i^m-S_i^{m'}.
$$
Por ello
$$
0<p_i^m-p_i^{m'}\le
(S_i^m-S_i^{m'})-(S_j^m-S_j^{m'})-(M^m-S_j^m).
$$
Los dos primeros términos se reducen a una diferencia de $D_b$ con uno de los dos signos. Así, si $r\le d_P(j,i)<2r$, la diferencia de ganancias está acotada por $p_i^m\wedge N_i(r)$ y se tiene $S_j^m\ge M^m-N_i(r)$. Por (CapaDual), sumando las normas en capas $r=R2^{-j}$ desde $R$ hasta el último radio $\ge P t^{-q}$, se paga como máximo la raíz de $C_\tau(H^2/t)(G/H)^{1-\tau}\delta^{\sigma-\tau}$. Se incluyen ambos casos para la mayor ganancia.

Si el ganador está aún más cerca, debe haber alguna etiqueta de la máscara a distancia $\le 2P t^{-q}+2$. El evento cuesta $O(G t^{-q})$ por simetría cíclica. Por Cauchy–Schwarz en las máscaras y (Mascara) para los dos términos, la contribución en norma al cuadrado es $O(G t^{-q})$. Resulta despreciable porque
$$
\frac{t}{H^2}G t^{-q}\le C t^{1-q-1/p_1}\longrightarrow0
$$
por $q>2/3$ y $p_1<3$. Esto termina (ProximosDual).

**Alcance.** En el régimen indicado, dividiendo la diferencia por $G$ se puede omitir el aporte de ganadores próximos sobre $A_i$, con error $o(1/t)$ en norma al cuadrado al tomar primero el límite superior en el récord y luego $\delta\downarrow0$ con $\lambda$ fija. Quedan los eventos de ausencia de un ganador próximo en al menos una de las masas, y la restricción sobre los directos. El resultado no dice que en ese arco falten todas las etiquetas de la máscara bajo la ley ordinaria. El margen del exponente $\sigma$ proviene de $p_3<3$. La prueba no da la misma suma geométrica con $p_3=3$.


## 7. Reducción a un cambio de ganador a distancia proporcional al período

En la aproximación por una secante de una ventana de (Separar) se puede retirar también el error por los directos que no coinciden localmente. Es necesario coordinar los anchos de las ventanas.

Tomamos el acoplamiento y las masas $[k,l)$ de [multilineas.md](multilineas.md) §29 con $l-k\asymp H$, $d_i^j=u_i^{j+1}-u_i^j$ y $\mathcal E=\sum_{j=k}^{l-1}\mathbb E\sum_i (d_i^j)^2\asymp H/t$. Podemos aplicar (RefinarEtiqueta) y (HuecoEtiqueta) a nuestro fallo de $p_1<3$. En efecto la cota (R) a potencia $p_1$ implica la requerida allí a potencia tres en la misma ventana de pendientes. Para $aH\ge1$ basta $(aH)^{p_1}\le(aH)^3$ y para $aH<1$ se conserva la rama de exponente $p_-$. Se tiene $H^3/t\to\infty$ y el margen de pendientes es el mismo. La prueba de (HuecoEtiqueta) sólo usa esas cotas de récord, $P\asymp\sqrt{tH}$, la separación ya obtenida por (Separar) con $p_1$, y los márgenes de pendientes. En particular el traslado mediante (CambioEtiqueta) se aplica aquí sin exigir que la selección maximice otro cociente.

Fijemos $0<\tau<\sigma$ y $b>(1+\tau)/(\sigma-\tau)$. Para $0<\lambda<1$ pequeño fijo tomamos
$$
G=\lfloor\lambda H\rfloor,\qquad \delta=\lambda^b,\qquad R=\lfloor\delta P\rfloor .
$$
Se supone avanzado el récord para que $G,R\ge1$. Sea $A_{j,i}$ la constancia del perfil directo de diferencias entre $j,j+G$ en $[i-R,i+R]$. Escribimos $C_{j,i}$ para la siguiente condición sobre el par de máximos de esas masas antes de la marca. Las ganancias de prueba $p_i^{j+G},p_i^j$ son distintas y, en la masa con **menor ganancia**, todo sitio ganador del máximo anterior está fuera de $[i-R,i+R]$. Definamos
$$
K_i^j(\lambda)=
\frac{\mathbf1_{A_{j,i}}}{G}
 \mathbb E_b\big[(p_i^{j+G}-p_i^j)\mathbf1_{C_{j,i}}\big].
$$
Entonces
$$
\boxed{\displaystyle
\lim_{\lambda\downarrow0}\limsup_{\rm récord}
\frac1{\mathcal E}\sum_{j=k}^{l-1}\mathbb E\sum_i
 |d_i^j-K_i^j(\lambda)|^2=0.}
\tag{RemotoDual}
$$

**Prueba.** El reemplazo de $d_i^j$ por $(u_i^{j+G}-u_i^j)/G$ cuesta en suma $O(GH/P^2)$ por las dos mallas de (RefinarEtiqueta) como en §29.3 de la nota citada. Dividiendo por $\mathcal E$ se paga $O(\lambda)$. Para la restricción a $A_{j,i}$ se aplica (HuecoEtiqueta) a la derivada original. El costo relativo tiende a cero en el doble límite: de lo contrario se extrae una sucesión con $\lambda\to0$, $G=o(H)$ y $R/P\to0$ en que el sesgo $Q_\partial$ asigna probabilidad separada de cero a la presencia de alguna unidad en el arco. Para todo $\delta_0>0$ fijo, el arco está eventualmente en el de radio $\lfloor\delta_0 P\rfloor$. Esto contradice (HuecoEtiqueta) al tomar después $\delta_0\downarrow0$.

Para la supresión de las parejas fuera de $C_{j,i}$ usamos (ProximosDual) con la condición de ganancia estrictamente diferente y existencia de un ganador cercano en la masa con menor ganancia. La prueba de §6 usa únicamente ese ganador y es idéntica con esta condición. Al dividir por $G^2$, sumar en $j$ y normalizar por $\mathcal E$, el límite superior en el récord es a lo sumo
$$
C_\tau\lambda^{-1-\tau}\delta^{\sigma-\tau},
$$
que tiende a cero por la elección de $b$. Esto prueba (RemotoDual).

En particular para $\lambda$ suficientemente pequeña **fija**, la suma de las segundas normas al cuadrado de los $K^j$ es al menos $\mathcal E/4$ en los récords suficientemente avanzados. Si la mayor ganancia corresponde a $m$ y la menor a $m'$, en $A_{j,i}\cap C_{j,i}$ hay ganancia positiva en $m$ y en la pareja de masa $m$ existe un rival a distancia mayor que $R$ con déficit a lo sumo $G$. En efecto se toma un ganador anterior en $m'$ y se aplica la desigualdad de §6. Para esta distancia sólo se usa la constancia directa en $i-1,i$ en el cálculo del candidato. La diferencia de los dos paisajes tiene oscilación a lo sumo $G$, porque una escalera es no creciente con cambio total $-G$ y la otra no decreciente con cambio total $G$ en el período. Sigue abierta una mejora sobre (RivalMovil) para esos sucesos con las restricciones de (RemotoDual).

