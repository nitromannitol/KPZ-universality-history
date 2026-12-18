# OSBD hasta el exponente tres cuartos

Excursiones entre marcas comunes y comparación con el campo libre

PROBABILIDAD · NOTA DE TRABAJO · 11 DE DICIEMBRE DE 2026

[Índice de las notas](00_Indice_OSBD.md)

---

**Resultado propuesto.**

Bajo los lemas del proyecto especificados al final, para $k=t^{a+o(1)}$ con $9/13<a<3/4$, en los mismos relojes de Poisson de tasa uno escribimos

$$
\ell=t/k,\quad D=\sqrt\ell,\quad Q=k/\ell,\quad
 \sigma=Dk^{1/3},\quad E_k=L(t,k)-h_F(t,k).
$$

Usamos la constante de Palm de [\[L\]](OSBD_ley_critica_demostracion_completa.md)

$$
\kappa=\left(\tfrac{1+\sqrt5}2+\tfrac{9\sqrt3}{4\pi}-\tfrac23\right)^{-1}.
$$

Aquí $L$ es el máximo libre y $h_F$ la altura de OSBD con dato plano. El argumento da, para cada $\epsilon>0$ fijo,

$$
\boxed{\displaystyle
 \mathbb{E}(\kappa Q-E_k)_+\le C_\epsilon\big(\ell+Q\ell^{-1/2+\epsilon}\big).} \tag{A}
$$

Para $a\ge5/7$ el sumando $\ell$ se absorbe en el segundo término para $t$ grande. Para cada $a$ fijo en el rango indicado, (A) y [\[4, (U1), (N)\]](OSBD_estimacion_4.md#eq-u1) dan la estimación (4) del problema original, con $N=N^{\mathrm{pp}}$ el número de filas omitidas por la canónica libre,

$$
\mathbb{E}|E_k-\kappa N|+\mathbb{E}|E_k-\kappa Q|
                  \lesssim_{\log} \sqrt k+Q/D=o(\sigma) . \tag{A′}
$$

Las pérdidas logarítmicas también son $o(\sigma)$ al multiplicarlas por la cota de la derecha. Para el campo reiniciado de [\[M\]](osbd_revised.md), en el acoplamiento de [\[K\]](OSBD_compactos_5_7.md) y con su escala vertical $\sigma_n=\sqrt{T_n}K_n^{-1/6}(1+\sqrt{K_n/T_n})^{2/3}$, se concluye para $0<a<3/4$ y todo compacto $\mathcal{C}\subset\{s<t\}$ que

$$
\sup_{S\le G\le F}\sup_{(x,s;y,t)\in\mathcal{C}}
 \left|B_n^G(x,s;y,t)+\kappa\frac{K_n^2}{T_n\sigma_n}(t-s)
                               -\mathcal{L}(x,s;y,t)\right|
 \xrightarrow{\mathbb{P}}0. \tag{B}
$$

El rango inferior usa las notas anteriores. La prueba no cubre $k\asymp t^{3/4}$ y las constantes no son uniformes al acercarse a ese extremo.

**Qué cambia.**

En [\[4\]](OSBD_estimacion_4.md) se comparaba cada visita con un camino que podía gastar todo el déficit de la franja. Ahora sólo cuenta el déficit del arco entre dos marcas comunes consecutivas. Para arcos largos el posible ahorro se multiplica por el costo probabilístico de que dos cadenas se separen sin que se separen mucho sus pesos. El remuestreo conserva la rama cuyo costo se está acotando. Tres aplicaciones del argumento llevan de $\ell^{4/3}$ a $\ell^{2-\delta}$ para $\delta>0$ arbitrariamente pequeño.

**Alcance de la demostración.**

Es un argumento nuevo, condicionado a los insumos citados. Los pasos que más conviene revisar son la comparación de flujos firmados, el transporte del tramo canónico y el remuestreo con un costo sobre una de las ramas. Las secciones 7 y 8 contienen el argumento para los arcos y la iteración de escalas. La sección 9 explicita los márgenes de potencia. En lo que sigue $s_j=Dj^{1/3}$, $w_j=s_j^2$, $q_j=j/\ell$ y $\lesssim_{\log}$ permite potencias fijas de $\Lambda=\log(2+kt)$. Trabajamos con dimensiones polinómicas en $\ell$. Las cotas locales se usan también con la pendiente verdadera $\lambda\asymp\ell$ en lugar de $\ell$.

## Índice de la demostración

- [1. Separación de dos tramos disjuntos en un corte determinista](#sec-1)
- [2. Conteo bilateral en una caja determinista](#sec-2)
- [3. Transferencia de puntajes y dispersión de las omisiones](#sec-3)
- [4. Retornos con el selector de omisión conservado](#sec-4)
- [5. Un puntaje que se puede trasladar](#sec-5)
- [6. Anticoncentración con un costo en una de las ramas](#sec-6)
- [7. Del costo de los arcos al de una franja](#sec-7)
- [8. Recuperación de los bordes y tres elecciones de escala](#sec-8)
- [9. El rectángulo global y la ley límite](#sec-9)
- [Insumos de las notas del proyecto](#insumos)

<a id="sec-1"></a>

## 1. Separación de dos tramos disjuntos en un corte determinista

Usamos $\Lambda=\log(2+kt)$, $\ell=t/k\to\infty$, $s_h=\sqrt\ell\,h^{1/3}$ y $w_h=s_h^2$. Los cortes se hacen entre filas. Una trayectoria se completa dando un tiempo de paso en cada corte, compatible con sus marcas y la convención $(x,y]$. Su déficit es la diferencia entre el máximo libre con sus extremos y su peso. Por reemplazo, ningún subtramo tiene déficit mayor. El enunciado siguiente vale también si $h$ es mucho menor que $\ell$.

**Lema.**

Fijemos $0<c<C<\infty$. En cada franja de $h\ge\Lambda^6$ filas consecutivas tomemos las fronteras, incluidas las dos extremas, de $N=\lceil\Lambda^2\rceil$ subfranjas consecutivas de alturas equilibradas, con un redondeo determinista. Para cada $A>0$, salvo un evento de probabilidad $O_A((kt)^{-A})$, simultáneamente en las franjas, vale lo siguiente. Sean dos cadenas disjuntas en marcas, con extremos libres en $[0,t]$, cada una con déficit $\le s_h/\Lambda$ en la franja. Si la duración de la primera está entre $ch\ell$ y $Ch\ell$, en alguna de esas fronteras sus tiempos de paso difieren al menos en

$$
c_1 w_h\Lambda^{-4/3},\qquad c_1=c_1(c,C)>0 .
 \tag{Sep}
$$

No se fijan los extremos de las cadenas antes de observar los relojes. Para exigir fronteras estrictamente interiores se puede usar la malla del tercio central, suponiendo $h\ge 4\Lambda^6$ y déficit $\le s_h/(2\Lambda)$. La justificación de la pendiente en ese tercio se da al final.

**Una pareja de ventanas pequeñas.**

En $r$ filas fijemos dos intervalos deterministas $I,J$ cuyos centros $x,y$ cumplen $y-x=r\mu$, $\mu\asymp\ell$. Sus longitudes son $\le C_0\delta w_r$ con $0<\delta<1/10$. Para $\delta$ fijo suficientemente pequeño y después $r,\ell$ suficientemente grandes, la probabilidad de dos cadenas disjuntas en marcas, con ambas entradas en $I$ y ambas salidas en $J$, cada una de déficit $\le\sqrt\delta\,s_r$, es a lo sumo

$$
C_2\delta^{3/2}\log^{C_2}(e/\delta). \tag{Vent}
$$

Las constantes dependen sólo de $C_0$ y de los límites de aspecto.

Para verlo, denotemos por $P_j$ el valor libre de $j$ cadenas disjuntas con extremos ordenados, restando por componente el centro $T_\mu(V,r)=(1+1/\sqrt\mu)V+r\sqrt\mu$ para duración $V$. Para $j=1,2$ la oscilación de $P_j$ en $I^j\times J^j$ es

$$
O\big(\sqrt\delta\,s_r\log^{C_3}(e/\delta)\big)
$$

salvo probabilidad $O(\delta^3)$. En detalle, por la desigualdad cuadrangular de [\[T, sección de anclas de Charlier\]](OSBD_tres_caminos_y_rango_supercritico.md#sec-1), las diferencias al mover las salidas en orden coordenado quedan entre las correspondientes diferencias desde los dos orígenes comunes situados en los extremos de $I$. Para salidas incomparables se pasa por su mínimo coordenado. La comparación de las cadenas con las rampas de [\[T\]](OSBD_tres_caminos_y_rango_supercritico.md) cuesta $O(1)$ simultáneamente. Desde un origen común, la fórmula $\Phi_j$ de [\[T\]](OSBD_tres_caminos_y_rango_supercritico.md) acota las diferencias por una constante veces el módulo de las primeras $j$ líneas centradas de Charlier. Usamos [\[R, (MF)\]](OSBD_separacion_D3_y_rango_147_211.md#eq-mf) con $\varepsilon=C_4\sqrt\delta$, radio fijo y potencia de excepción al menos seis. En efecto, con cualquiera de los dos orígenes toda la ventana terminal queda a distancia $O(\delta w_r)$ de su tiempo característico $r\mu$ en las coordenadas trasladadas. La condición $\varepsilon\ge r^{-1/3}$ se satisface para $r$ grande a $\delta$ fijo. La inversión del tiempo y las filas da la misma comparación al mover las entradas, con los dos extremos de $J$ como orígenes. Esto prueba el control de oscilación.

El ordenamiento de las dos cadenas de [\[T\]](OSBD_tres_caminos_y_rango_supercritico.md) conserva el peso total salvo $O(1)$ marcas de extremos, aun si se cruzan. También conserva la suma de los centros afines. Por tanto la existencia de la pareja implica, fuera de la excepción anterior,

$$
2P_1(x,y)-P_2((x,x),(y,y))
                  \le C_5\sqrt\delta\,s_r\log^{C_5}(e/\delta).
$$

A la izquierda está la diferencia de las primeras dos partes de la forma RSK en el rectángulo fijo, igual a la primera brecha de Charlier menos uno. La repulsión cúbica de [\[M, Prop. 5.8\]](osbd_revised.md#proposition-5-8) demuestra (Vent), pues la escala vertical característica es comparable con $s_r$. No se necesita convergencia conjunta de las métricas extendidas.

**La malla y sus itinerarios.**

Escribimos $m=h/N$, $r_i\in\{\lfloor m\rfloor,\lceil m\rceil\}$ para las alturas y $d_i=\sum_{a\le i} r_a$. Aproximamos la pendiente temporal $\lambda$ de la primera cadena por $\lambda_0$ en una malla determinista de paso $\le\ell m^{-1/3}$ y cardinalidad $O(1+m^{1/3})$ en $[c\ell/2,2C\ell]$. Sea $w=\lambda_0 m^{2/3}$ y $s=\sqrt w$. En el corte $d_i$ tomamos celdas $d_i\lambda_0+w[z,z+1)$, $z\in\mathbb{Z}$. La primera cadena satisface, salvo error simultáneo $O_A((kt)^{-A})$,

$$
\text{peso}\ \ge T_{\lambda_0}(h\lambda,h)-C_6 Ns .
$$

En efecto, [\[M, Lema 14.13\]](osbd_revised.md#lemma-14-13) en una malla unitaria de extremos con redondeo interior da una pérdida $O_A(\Lambda s_h)$ respecto de la forma $h\lambda+2h\sqrt\lambda$, uniformemente en las franjas y los extremos considerados. El redondeo cambia esa forma en $O(1)$. La diferencia entre la tangente y la forma es $h(\sqrt\lambda-\sqrt{\lambda_0})^2/\sqrt{\lambda_0}=O(Ns)$, y $\Lambda s_h=o(Ns)$. Se absorbe asimismo el déficit de la cadena.

Por [\[U, (S1)–(S2)\]](OSBD_umbral_critico_y_omisiones.md#eq-s1) con la pendiente $\lambda_0$, salvo probabilidad $O(\exp(-c_2N))$ por franja, celda inicial y pendiente de malla, todo itinerario $z_0,\ldots,z_N$ de ese peso cumple $\sum_{i=1}^N|z_i-z_{i-1}|\le C_7N$. En (S2) se cambia $e^N$ por $e^{C_6N}$ y se suma sobre todos los índices finales. En particular hay a lo sumo $e^{C_8N}$ itinerarios para cada celda inicial y al menos $9N/10$ enlaces de cada uno tienen $|z_i-z_{i-1}|\le R=10C_7$. Las celdas iniciales posibles, las pendientes y las franjas se cuentan con un factor polinómico en $kt$.

**Amplificación de la repulsión.**

Subdividimos ahora cada celda en $1/\delta$ partes iguales, eligiendo $1/\delta$ entero. Si en todas las fronteras la separación es menor que $\delta w$, basta indicar la subcelda de la primera cadena y ampliarla una subcelda a cada lado para incluir a la segunda. Hay $\delta^{-N-1}$ elecciones por itinerario. En cada enlace de salto $\le R$, la distancia entre centros de las subceldas es $r_i\lambda_0+O_R(w)$, de modo que su pendiente es comparable con $\ell$, y $3\delta w=O(\delta w_{r_i})$. Por reemplazo, los dos déficits en el enlace son a lo sumo $s_h/\Lambda$, que es $o(s_{r_i})$ uniformemente, pues $N^{1/3}/\Lambda\to0$. Para cada elección fija los eventos de (Vent) son independientes por disjunción de filas. No se condiciona a la selección del itinerario ni a la localización. Una unión da, por franja, celda inicial y pendiente de malla,

$$
e^{C_8N}\delta^{-N-1}
       \big[C_2\delta^{3/2}\log^{C_2}(e/\delta)\big]^{9N/10}.
$$

Dado que $(3/2)(9/10)>1$, se fija $\delta$ suficientemente pequeño para que esta expresión sea $O(e^{-c_3 N})$. Como $\delta w\ge c_1 w_h\Lambda^{-4/3}$ y $N\ge\Lambda^2$, resulta (Sep). La única condición de tamaño para (Vent) es $r_i\to\infty$ y se cumple uniformemente incluso en $h=\lceil\Lambda^6\rceil$.

**Control de la duración de un subtramo.**

Damos una versión que sirve también al extraer una franja de una geodésica mayor. Salvo probabilidad $O_A((kt)^{-A})$, toda cadena de $H$ filas con pendiente $\lambda\in[c\ell,C\ell]$ y déficit $\le s_h$, donde $\Lambda^6\le h\le H$, cruza cada subfranja de $h$ filas en una duración

$$
h\lambda+O_A(\Lambda w_h). \tag{Dur}
$$

Primero sea $h\le H\le 2h$, permitiendo para la pendiente el rango ampliado $[c\ell/2,2C\ell]$. Aproximamos $\lambda$ por $\lambda_0$ con error $\le\ell H^{-1/3}$ en malla determinista. Como antes, la cadena pesa al menos $T_{\lambda_0}(H\lambda,H)-O_A(\Lambda s_H)$. La dividimos en la subfranja y sus dos complementos. Para todo tramo de $r$ filas, con $r$ mayor que la constante mínima de [\[U, (S1)\]](OSBD_umbral_critico_y_omisiones.md#eq-s1), esa cota y Markov dan simultáneamente para toda duración $V$ y sus extremos en $[0,t]$

$$
L_r-T_{\lambda_0}(V,r)\le C_A\Lambda s_r
                           -c_4 s_r |V-r\lambda_0|/w_r .
$$

En efecto, los índices de las celdas de [\[U\]](OSBD_umbral_critico_y_omisiones.md) difieren en al menos $|V-r\lambda_0|/(\lambda_0 r^{2/3})-1$, y la unión sobre filas, mallas y celdas es polinómica. Para un complemento de número acotado de filas basta la cota superior $O_A(\sqrt\ell\,\Lambda)$ sin el término negativo. Se obtiene en cada fila por Chernoff y redondeo exterior, pues el exceso sobre la duración $l$ es a lo sumo $C_A(\sqrt{l\Lambda}+\Lambda)$ y se resta $l/\sqrt{\lambda_0}$. Los complementos vacíos cuestan cero. La aditividad de la tangente prueba (Dur) en el caso comparable. Para $H>2h$ se encaja la subfranja en tramos anidados de tamaños $h,2h,4h,\ldots,H$ truncando el último al tamaño total. De mayor a menor, los errores de pendiente se suman en una progresión geométrica de orden $O_A(\ell\Lambda h^{-1/3})=o(\ell)$, por lo que se permanece dentro del rango ampliado. Esto prueba (Dur) y justifica la aplicación de (Sep) en el tercio central.

<a id="sec-2"></a>

## 2. Conteo bilateral en una caja determinista

Usamos la identidad de flujos de [\[2, §1\]](OSBD_conteo_geodesico_3_4.md#sec-1). Seguimos la idea de cancelar la parte lineal en la pendiente de [\[2, §3\]](OSBD_conteo_geodesico_3_4.md#sec-3). Aquí se consigue con tres desplazamientos únicamente. Separamos el control de la masa irregular del argumento de energía.

Sean $V=M\lambda$, $\lambda\asymp\ell$, $\ell^\delta\le M\le C\ell^2$ con $\delta>0$ fija, $D'=\sqrt\lambda$, $q=M/\lambda$, $p=(1+D')^{-2}$, $s_M=D'M^{1/3}$, $w_M=s_M^2$. Usamos $\Lambda\ge\log(2+MV)$ de orden logarítmico en $\ell$. Sea $J$ un intervalo de filas en $[\delta' M,(1-\delta')M]$, con $\delta'>0$ fija. Denotamos por $C_J$ el número de saltos de desplazamiento dos de la canónica inferior que omiten una fila de $J$ y por $N_J$ su número total de omisiones en $J$. Las siguientes cotas son uniformes en los extremos deterministas de la caja de duración $V$. La primera vale para todo el rango anterior, la segunda para $M\ge\ell^{11/10}$.

$$
\mathbb{E} C_J \le Cq,\qquad
 \mathbb{E}(N_J-C_J)\lesssim_{\log} q(M^{-1/3}+p), \tag{CB1}
$$

$$
\left|C_J-|J|/\lambda\right|
  \le |Z|+R,\qquad
 \mathbb{E} Z^2\lesssim_{\log} q,\qquad R\ge0,\qquad \mathbb{E} R\lesssim_{\log} q(M^{-1/3}+p). \tag{CB2}
$$

Se admite que $Z$ contenga términos deterministas. En particular, para $M\ge\ell^{11/10}$ y todo $u>0$,

$$
\mathbb{P}\big\{\big|C_J-|J|/\lambda\big|>u q\big\}
 \lesssim_{\log} q^{-1}u^{-2}+(M^{-1/3}+p)u^{-1}. \tag{CB3}
$$

Además, para $A>0$, con la segunda cota restringida de nuevo a $M\ge\ell^{11/10}$,

$$
\mathbb{P}(C_J>A)\le Cq/A,\qquad
 \mathbb{P}(C_J>A)\lesssim_{\log} q/A^2+q(M^{-1/3}+p)/A\quad(A\ge 2|J|/\lambda).
 \tag{CB4}
$$

Las cotas valen también para $N_J$, con $\mathbb{E} N_J\le Cq$, y para el conteo de saltos de dos en el corredor característico de [\[4, §2\]](OSBD_estimacion_4.md#sec-2).

**Cortes y fibras.**

Sea $I$ una ventana temporal determinista en un interior fijo de $[0,V]$. Sea $H_d$ el número de hits de desplazamiento $d$ en $I$. En un corte $z$, usamos los perfiles $A_i,C_i$ de [\[2\]](OSBD_conteo_geodesico_3_4.md) y el pivote ordinario en $h$ con medida $d\nu_z$, es decir, se suma en $h$ con el indicador de que $A_h>A_{h-1}$ y la inserción en $h$ selecciona $h$. La masa integrada es $\mathbb{E} H_0\le \mathbb{E} L(V,M)\le CV$. Para $d\ge1$, con $U_j=A_{h+j}-A_h$, $V_j=C_h-C_{h+j}$,

$$
W_d=\mathbf{1}_{\{U_d=V_d=0\}},\qquad W_0=1,
$$

el flujo de desplazamiento $d$ es $W_d\,d\nu_z$ antes de proyectar al estado marcado correspondiente. Los hits iniciales con etiqueta anterior cero son excepcionales en $I$. Trabajamos en $h,M-h\asymp M$, $|z-h\lambda|\le C\Lambda^C w_M$ por [\[4, §2\]](OSBD_estimacion_4.md#sec-2). La localización vale también para los hits con fila interior. Las excepciones de estos usos se pueden tomar de potencia arbitraria, incluso después de la integración. Para $d$ grande se usa separadamente [\[M, Prop. 12.4\]](osbd_revised.md#proposition-12-4), fijando el tamaño de bloque de modo que los desplazamientos estén acotados por una constante salvo una excepción de probabilidad $O((MV)^{-20})$. El avance total es a lo sumo $M$, por lo que ese error es despreciable aun en segundo momento.

Usamos las fibras de longitud $n$ de [\[4, §2\]](OSBD_estimacion_4.md#sec-2) y su evento exterior $G_n$ de pendientes y tubo buenos. Denotamos por $\mathbb{E}_n$ la media condicional dado el exterior $\mathcal{O}_n$ y el pivote. Para $n_0=\lceil K\Lambda^2\rceil$ y

$$
n_0\le n\le C\big(n_0+\sqrt q/\Lambda^{K_0}\big),
$$

con $K_0$ fijo suficientemente grande, la estimación (A1′) de [\[4\]](OSBD_estimacion_4.md) da

$$
p^2\int_I\nu_z(G_n^c)\,dz\lesssim_{\log} q\,n^{9/2} M^{-5/3}. \tag{CB5}
$$

Precisamos la extensión del rango. En el interior fijo la localización gruesa usa $D'M\gg(D'\sqrt M+M)\Lambda^C$, y la fina usa las dos cotas de una punta y el corredor de [\[R, §1\]](OSBD_separacion_D3_y_rango_147_211.md#sec-1). Para las pendientes, $n\Lambda^{C_1}\ll\min(D',\sqrt M)$ para todas las potencias fijas requeridas en la comparación espacial de [\[4\]](OSBD_estimacion_4.md) al elegir $K_0$ al final. Además $n\ll M^{2/3}$. Así, salvo la excepción indicada, los incrementos de una fila cuestan $O_{\log}(D')$ y los desvíos de las cuerdas en $n$ filas cuestan $O_{\log}(D'\sqrt n)$. Si falla el tubo, la brecha de las dos primeras líneas en alguno de $O(n)$ niveles es $\le H=O_{\log}(D'\sqrt n)$. En ese nivel, el techo del pivote para la suma de los dos perfiles en filas disjuntas tiene tolerancia $O(H)$ en ambas semiventanas de largo $c_{\delta'}w_M$. El cociente de tres puentes [\[R, (2)\]](OSBD_separacion_D3_y_rango_147_211.md#eq-2) en las dos mitades y la repulsión [\[M, Prop. 5.8\]](osbd_revised.md#proposition-5-8) dan $O_{\log}((H/s_M)^7)$ por nivel y corte, como en [\[4, §2\]](OSBD_estimacion_4.md#sec-2). Aquí $H/s_M\to0$ con margen de potencia. La medida de los cortes sumada en $h$ es $O_{\log}(\lambda M^{5/3})$, lo que da (CB5). Los argumentos se aplican a cualquier potencia positiva fija de crecimiento de $M$ en el intervalo indicado.

**Flujo irregular corto.**

Por [\[4, §2\]](OSBD_estimacion_4.md#sec-2), para todo el rango de $M$,

$$
\int_I\!\int_{G_{n_0}^c}W_2\,d\nu_z\,dz
       \lesssim_{\log} q M^{-1/3}. \tag{CB6}
$$

En efecto, si la brecha futura $g=C_h-\lambda^{-,M-h+1}_2$ es al menos $D'$, la cota de extremos artificiales de [\[2, §5\]](OSBD_conteo_geodesico_3_4.md#sec-5) da $\mathbb{E}_{n_0} W_2\le C\Lambda^Cp^2$ salvo excepciones de pendientes. Se aplica (CB5) en $n_0$. Si $g<D'$, retiramos el pivote en el corte determinista. Los dos ceros del pasado cuestan $Cp$ al retirar los pisos del puente por FKG. En el futuro todos los techos son al menos $g$ por entrelazamiento. Imponer $V_{n_0-1}\le g$ aumenta por FKG la probabilidad de los dos ceros iniciales, dejándola acotada por $C\Lambda^C(p+(1+g)^{-2})$ por la cuenta del puente libre al extremo $\min(V_{n_0},g)$, como en [\[U, §1\]](OSBD_umbral_critico_y_omisiones.md#sec-1). Por [\[M, Prop. 5.8\]](osbd_revised.md#proposition-5-8), $\mathbb{P}(1+g\le r)\le Cr^3/(M(D')^3)$. Integrando por partes, el costo del futuro con $g<D'$ es $O_{\log}(1/(M(D')^2))$. Por independencia, el costo conjunto de los dos lados es $O_{\log}(p/(M(D')^2))$. La suma en filas y ventanas de medida $O_{\log}(\lambda M^{5/3})$ da (CB6).

**Momentos brutos y peso firmado.**

En $G_{n_0}$ la fórmula de composiciones de [\[2, §3\]](OSBD_conteo_geodesico_3_4.md#sec-3) da $\mathbb{E}_{n_0}W_d\le Cp^d$ para $d=1,2,3$. Por (CB6), $W_d\le W_2$ para $d\ge2$ y la cota de bloques ya indicada,

$$
\mathbb{E} H_2\le Cq,\qquad
 \mathbb{E}\sum_{d\ge3}d H_d\lesssim_{\log} q(p+M^{-1/3}).
$$

En una ventana interior algo ampliada se cuentan así todas las omisiones de $J$ con la precisión indicada en (CB1). La excepción de localización se cobra por el avance máximo $M$.

En lo que sigue $M\ge\ell^{11/10}$. En la fibra corta mala basta $W_1\le1$. En efecto, por (CB5),

$$
p\int_I\nu_z(G_{n_0}^c)\,dz\lesssim_{\log} q\ell M^{-5/3}\le Cq M^{-1/3}.
$$

Junto con (CB6), esto controla la masa de los tres pesos siguientes en esa fibra.

Ponemos ahora

$$
W'=W_2-2p W_1+p^2,\qquad S_n=\mathbb{E}_n W',\qquad
 v_n=\frac{n^2}{(n+U_n)(n+V_n)} .
$$

En $G_n$, para $d=1,2$, $\mathbb{E}_n W_d=v_n^d(1+O(1/n))$ salvo errores de potencia arbitraria. En efecto, sin paredes, el cociente de las cuentas de [\[2, §3\]](OSBD_conteo_geodesico_3_4.md#sec-3) al quitar $d$ partes nulas en cada lado es el cociente libre por $1+O(1/n)$ con la barrera uno. La probabilidad de violar las paredes bajo ese orden es despreciable por el tubo y la concentración del puente de composiciones [\[4, §2\]](OSBD_estimacion_4.md#sec-2). Así

$$
S_n=(v_n-p)^2+O(p^2/n),\qquad |S_n|\lesssim_{\log} p^2/n
                                      \quad\text{en }G_n. \tag{CB7}
$$

No se necesita una cancelación en media sobre el pivote seleccionado.

**Tres escalas de energía.**

Tomamos

$$
n_2=\max(n_0,\lfloor\sqrt q/\Lambda^{K_0}\rfloor),\qquad
 n_1=\max(n_0,\lfloor\sqrt{n_2}\rfloor),\qquad G_i'=G_{n_i}.
$$

Se omiten las escalas repetidas. Se cumple

$$
n_1^3/\lambda=O(1),\qquad
 n_2^3/(\lambda n_1^2)=O(1),\qquad
 n_2^{9/2}M^{-5/3}\lesssim_{\log} M^{-1/3}+p .
$$

Para la última desigualdad, el término que contiene $q^{9/4}$ es de orden $M^{7/12}\lambda^{-9/4}=O(\ell^{-13/12})$. La herencia $G_j'\subset G_i'$ para $i<j$ vale salvo masa integrada de potencia arbitraria. En efecto las paredes crudas coinciden en los índices comunes y las cuerdas en esos índices difieren en $O(D'(\sqrt{n_i\Lambda}+\Lambda))$ sobre las pendientes típicas. Para longitudes muy cercanas se pueden elegir las constantes del radio del tubo crecientes por un factor fijo entre escalas sucesivas. Estas elecciones preservan (CB5) y (CB7).

La isometría de los conteos reales en $I$ permite pasar de $H_2-2p H_1+p^2 H_0$ a su compensador con error de segundo momento $O(q)$, pues $H_1\le M$ y $\mathbb{E} H_0\le CV$. Se restringe ahora el compensador a $G'_0\cap G'_1\cap G'_2$. El costo en primera media es $O_{\log}(q(M^{-1/3}+p))$ por (CB6) y la cota precedente de la fibra corta en $(G'_0)^c$. En $G'_0\cap(G'_j)^c$, $j=1,2$, el evento de fallo de la fibra larga es exterior a la corta. Usamos $\mathbb{E}_{n_0}|W'|\le Cp^2$ en $G'_0$ y (CB5) a escala $n_j$. No se usa una martingala del conteo con información auxiliar.

Para $d=1,2$ se lleva el test de la arista de desplazamiento $d$ hasta $(T_hy,h)$ pasando por $(y,h)$ como en [\[2, §1\]](OSBD_conteo_geodesico_3_4.md#sec-1). Si $w_d^G$ denota el flujo restringido, $0\le w_d^G\le w_d\le w_*$ y

$$
(w_d^G)^2/w_d+(w_d^G)^2/w_*\le2w_d
$$

con cociente cero cuando el denominador se anula. Los coeficientes al cuadrado dan un costo integrado $O(\mathbb{E} H_2+p^2\mathbb{E} H_1)=O(q)$. El test trasladado sólo depende del interior de la fibra corta por el pasado. Reemplazamos $W'$ por $X'=\mathbb{E}[W'\mid(U_j)_{j\le n_0},\mathcal{O}_{n_0},\text{pivote}]$. En $G'_0$, $\mathbb{E}_{n_0}(X')^2\le Cp^3$. En efecto, la proyección de $W_2$ está acotada por $Cp$ por FKG al quitar $V_j\ge U_j-1$ como en [\[4, §2\]](OSBD_estimacion_4.md#sec-2) y tiene media $O(p^2)$. Para $W_1$ basta Jensen y $p^2\mathbb{E}_{n_0}W_1=O(p^3)$.

Se centra primero $X'-S_{n_0}$ conservando los tres indicadores. Sea $Y_i=\mathbf{1}_{G'_i}S_{n_i}$. Para $i=1,2$ se centra después $Y_{i-1}-\mathbb{E}_{n_i}Y_{i-1}$ con los indicadores de los niveles $i,\ldots,2$. La diferencia entre $\mathbb{E}_{n_i}Y_{i-1}$ y $S_{n_i}$ en $G_i'$ tiene masa despreciable, pues por la torre su costo integrado se acota por la integral de $|W'|\mathbf{1}_{G_i'\cap(G_{i-1}')^c}$. Por [\[2, (5)\]](OSBD_conteo_geodesico_3_4.md#eq-5) y (CB7), las tres energías integradas son a lo sumo

$$
C\Lambda^C V\lambda
  \left(n_0^3 p^3+n_1^3 p^4+
                     n_2^3 p^4/n_1^2\right)\lesssim_{\log} q.
$$

El término final queda dominado por $C\Lambda^C(p^2/n_2)\Gamma_*$, donde $\Gamma_*$ es el compensador ordinario en $I$. Por la isometría y la cota de una punta para $L(V,M)$, $\mathbb{E}\Gamma_*^2\le C V^2$. Luego el segundo momento de este último término es $O_{\log}(q^2/n_2^2)=O_{\log}(q)$. La desigualdad temporal de [\[2, §1\]](OSBD_conteo_geodesico_3_4.md#sec-1) prueba

$$
|H_2-2p H_1+p^2H_0|\le |Z_I|+R_I,\qquad
 \mathbb{E} Z_I^2\lesssim_{\log} q,\quad R_I\ge0,\quad \mathbb{E} R_I\lesssim_{\log} q(M^{-1/3}+p). \tag{CB8}
$$

**De los desplazamientos a las filas.**

Si $I=[z_1,z_2]$ tiene longitud $\tau$, las etiquetas en los extremos están a distancia $O_{\log}(M^{2/3})$ de $z_i/\lambda$ por la localización, salvo error despreciable. Así $\sum_{d\ge1}dH_d=\tau/\lambda+O_{\log}(M^{2/3})$. Por otra parte $|H_0-\tau|\lesssim_{\log} MD'$ con la misma precisión, por el máximo en la ventana, el máximo global menos los de las dos ventanas complementarias y el hecho de que a lo sumo $M$ hits tienen desplazamiento positivo [\[4, §2\]](OSBD_estimacion_4.md#sec-2). Por las cotas brutas,

$$
p\,\mathbb{E}\sum_{d\ge2}dH_d\lesssim_{\log} pq.
$$

Por tanto $2pH_1-p^2H_0$ puede reemplazarse por $\tau/\lambda^2$ con error de primera media $O_{\log}(pq)$ más un término $O_{\log}(q(M^{-1/3}+1/D'))=O_{\log}(\sqrt q)$ absorbible en $Z_I$. Aquí se usó $M\le C\ell^2$ y $\lambda^2p^2=1+O(1/D')$.

Para $J=[a+1,b]\cap\mathbb{Z}$ se encierra $C_J$ entre $H_2$ de las ventanas $[a\lambda+R_*,b\lambda-R_*]$ y $[a\lambda-R_*,b\lambda+R_*]$, con $R_*=C\Lambda^C w_M$ y la primera vacía si se invierten los extremos. El error nominal en cada caso es $O_{\log}(q M^{-1/3})=O_{\log}(\sqrt q)$. Esto prueba (CB2). Chebyshev y Markov dan (CB3)–(CB4).

<a id="sec-3"></a>

## 3. Transferencia de puntajes y dispersión de las omisiones

Se usan $D=\sqrt\ell$, $w_j=\ell j^{2/3}$ y $\Lambda=\log(2+kt)$. Las alturas, los tiempos y sus traslaciones tienen tamaño a lo sumo polinómico en $\ell$. Los símbolos de comparación con subíndice $\log$ admiten factores $C\Lambda^C$. En esta sección $\pi$ es siempre la geodésica libre de menor etiqueta de [\[2\]](OSBD_conteo_geodesico_3_4.md).

**Un mismo tramo canónico.**

Para trabajar con empates, en una ventana finita ordenamos los tiempos de las marcas. Cada marca ocupa una columna en una rejilla dirigida. Las aristas horizontales de esa columna pesan cero salvo la de su fila, que pesa uno. Los pasos verticales entre columnas son gratuitos. Se pueden intercalar columnas vacías y cortar entre columnas con la convención $(x,y]$. Tomamos el óptimo de menor fila en las aristas horizontales, completando los cambios de fila lo más tarde posible. Es la regla de [\[2\]](OSBD_conteo_geodesico_3_4.md). En efecto, los extremos transversales de dos óptimos son óptimos por conservación de la suma de los pesos. Así se alcanzan simultáneamente los mínimos de etiqueta, también en columnas vacías. La sucesión de marcas recogidas se conserva al refinar la rejilla con columnas vacías. Para los cortes se pueden usar ambos límites laterales, o tiempos interiores de los huecos a distancia menor que uno de la marca correspondiente.

Toda restricción entre dos vértices del camino sigue siendo la canónica entre ellos. Reemplazarla por un tramo de mayor peso, o por uno de igual peso y menor etiqueta en alguna columna, contradiría la elección global. En particular, si dos canónicas se encuentran antes y después de una banda de filas, en esa banda recogen exactamente las mismas marcas. Este argumento también vale si un encuentro se produce en un paso vertical, usando un vértice común. Al cortar entre filas puede añadirse un vértice en la arista vertical correspondiente.

**Lema de transferencia.**

Sea $M\ge\ell^c$, $c>0$ fijo, y sea $J$ una banda que deja márgenes de al menos $\alpha M$ filas a ambos lados, con $\alpha>0$ fija. Sea $W$ un puntaje de la restricción de la canónica a $J$ y de los relojes de las filas de $J$, con la misma regla al recortar los bordes de la caja. Pueden incluirse en $J$ las filas vecinas que lea la regla. Por ejemplo, se admite una suma de puntajes de los saltos de dos leídos en las ternas de relojes, con horizontes deterministas o elegidos por los propios datos de esas ternas. Sean $U,V$ dos celdas de longitud a lo sumo $w_M$ con centros cuya diferencia es $M\ell+O_{\log}(w_M)$. Para cualquier umbral $b$,

$$
\Pr\{\exists (x,y)\in U\times V:\ W(\pi_{x,y})>b\}
 \le C\Lambda^C p_{\mathrm{det}}(b)+O_A(\ell^{-A}), \tag{TR}
$$

donde $p_{\mathrm{det}}(b)$ es la mayor probabilidad del mismo suceso puntual en las cajas de extremos deterministas de la construcción siguiente. Todas conservan $J$, dejan márgenes $\ge\alpha M/2$, tienen $M'\in[(1-\alpha/2)M,M]$ filas y duración $M'\ell+O_{\log}(w_M)$. La misma cota vale al invertir el signo de $W$. Si $W\ge0$ está acotado por un polinomio fijo, se tiene asimismo

$$
\mathbb{E}\sup_{x,y} W(\pi_{x,y})
 \le C\Lambda^C \sup_{\mathrm{det}}\mathbb{E} W(\pi_{x',y'})
       +O_A(\ell^{-A}). \tag{TRm}
$$

Para (TRm) se aplica la recursión a las esperanzas, evitando intercambiar la integral de las colas con un supremo.

**Prueba.**

Usamos [\[4, §4\]](OSBD_estimacion_4.md#sec-4) con $d=\lceil\Lambda\rceil$, $h=\lfloor\alpha M/(4d)\rfloor$ y $\delta=\Lambda^{-K}$. Tras $j<d$ recortes de $h$ filas subdividimos cada intervalo de extremos en $O(1+(M/h)^{2/3}/\delta)$ piezas de longitud $\le\delta w_h$. Usamos ahora la misma canónica en todos los vértices de la malla. El argumento de envolventes da monotonía al desplazar a la derecha los dos tiempos extremos, también con uno fijo. Ante un testigo, [\[T, (RG1)\]](OSBD_tres_caminos_y_rango_supercritico.md#eq-rg1) produce encuentros en las dos bandas de borde con una misma geodésica de vértices, o tres geodésicas disjuntas en marcas en una de las bandas. En detalle, si el testigo encuentra un flanco en cada borde y éstos difieren, la geodésica de la esquina mixta con el tiempo inicial del primero y el final del segundo también encuentra al testigo en ambos bordes por el orden y la planaridad. Si en un borde no encuentra a ninguno, las tres restricciones están separadas hasta el corte. En el primer caso la propiedad hereditaria conserva todo el puntaje, sin tener que escoger un nuevo óptimo después del empalme.

Por [\[T, (ER)\]](OSBD_tres_caminos_y_rango_supercritico.md#localizacion-borde) los dos flancos salen de cada borde en una ventana determinista de radio $C_A\Lambda^{C_0}w_h$, salvo fallo de potencia arbitraria para la malla. Usamos las mismas ventanas de [\[4, §4\]](OSBD_estimacion_4.md#sec-4) centradas según la pendiente de los centros de la caja actual. Cada recorte conserva un error $O_{\log}(w_M)$ en la duración, pues el desvío previo se multiplica por $1-h/M'$ y se añade $O(w_M+\Lambda^{C_0}w_h)$. Para cada pieza de entrada, el evento de tres brazos con tales salidas depende sólo de ese borde y tiene probabilidad $O(\Lambda^{C_1}\delta^{1+\theta})$ por [\[T, (B)\]](OSBD_tres_caminos_y_rango_supercritico.md#eq-b), con $0<\theta<1/2$. Se puede olvidar el extremo opuesto al definirlo. La restricción del testigo al quitar ese borde es canónica, conserva el puntaje y empieza o termina en una de $O(\Lambda^{C_2})$ celdas de ancho $\le w_M$ en la ventana de salida. El suceso residual para cada celda depende sólo de las filas restantes. La independencia se aplica a estos sucesos ampliados antes de exigir la localización.

Si $F_j$ es el supremo de las probabilidades tras $j$ recortes, la unión en los pares de vértices y después en las piezas de un solo borde da

$$
F_j\le C\Lambda^{C_3}p_{\mathrm{det}}(b)
        +C\Lambda^{C_4}\delta^\theta F_{j+1}
        +O_A(\ell^{-A}).
$$

Aquí $C_4$ no depende de $K$. Se elige $K$ fijo para que el coeficiente de $F_{j+1}$ sea $\le\Lambda^{-2}$ y se itera, usando $F_d\le1$. Para (TRm) la misma dicotomía mayora el supremo por la suma de puntajes en los vértices más la suma de los supremos residuales multiplicados por sus respectivos indicadores de tres brazos. Se paga la excepción con la cota polinómica y se usa $F_d$ a lo sumo polinómico para la recursión de esperanzas.

**Costo de ocupar una caja corta.**

Supóngase $\ell^c\le m\le 2\ell$ y $J$ contenido en el interior fijo de una caja de $m$ filas. Para dos celdas como en (TR),

$$
\Pr\{\exists (x,y):\ \pi_{x,y}\text{ omite alguna fila de }J\}
                     \lesssim_{\log} m/\ell . \tag{OC}
$$

Para justificar la entrada determinista basta la primera media de [\[U, §1\]](OSBD_umbral_critico_y_omisiones.md#sec-1), incluso si $m/\ell$ tiende a cero. Damos los detalles de rango. En una caja determinista recortada de altura $m'\asymp m$ y pendiente $\lambda\asymp\ell$, una racha de $c_*$ filas omitidas implica $\Delta_R=0$ para ese bloque. Por [\[M, Prop. 12.4\]](osbd_revised.md#proposition-12-4), con $c_*$ fijo suficientemente grande, la unión sobre los bloques cuesta $O(\ell^{-3})$, pues $m'\le2\ell$ y la duración es $O(\ell^2)$. En su complemento una omisión en $J$ proviene de un salto de desplazamiento $2\le d'\le c_*+1$ desde una fila interior. Los saltos de cada desplazamiento tienen flujo del pivote ordinario restringido a $d'$ pares iniciales nulos. Basta mayorarlo por el de dos pares nulos. En la fibra buena de longitud $n_0=\lceil C\Lambda^2\rceil$ su masa integrada es $O_{\log}(m'\lambda p^2)$, $p=(1+\sqrt\lambda)^{-2}$. En las fibras irregulares, [\[U, §1, saltos en fibras irregulares\]](OSBD_umbral_critico_y_omisiones.md#sec-1) da $O_{\log}((m')^{2/3}/\lambda)$ al integrar en las ventanas de [\[2\]](OSBD_conteo_geodesico_3_4.md). En efecto, para brecha futura $\ge\sqrt\lambda$ se usa $Cn_0^5p^2$ y la masa de tubos malos de [\[2, (6)\]](OSBD_conteo_geodesico_3_4.md#eq-6). Para brecha menor se conserva el par de ceros del pasado y se usa la cota conjunta $C n_0^2p/(m'\lambda)$ por fila y corte, en ventanas de longitud $O_{\log}(\lambda(m')^{2/3})$. Sólo se ha usado $n_0\ll(m')^{1/6}$ y crecimiento de $m',\lambda$ como potencias. La hipótesis de [\[U\]](OSBD_umbral_critico_y_omisiones.md) sobre el crecimiento de $m'/\lambda$ se necesita allí para la concentración relativa, posterior a estas cotas de primera media. La suma finita y (TR) dan (OC).

**Lema de dispersión.**

Fijemos $0<\varepsilon<1$ y $A>0$. Salvo un suceso de probabilidad $O_A(\ell^{-A})$, simultáneamente para cada intervalo $I$ de filas y cada canónica en la ventana de trabajo con las duraciones indicadas abajo,

$$
N_\pi(I)\le C_{A,\varepsilon}
               \ell^\varepsilon(1+|I|/\ell), \tag{SP}
$$

donde $N_\pi(I)$ cuenta las filas omitidas. La condición de duración es que en todo segmento de $j\ge\ell^\delta$ filas, con $\delta=\varepsilon/10$, sus tiempos de corte difieran en $j\ell+O_{\log}(w_j)$ con constantes prefijadas. Es la condición de localización de [\[T, (ER)\]](OSBD_tres_caminos_y_rango_supercritico.md#localizacion-borde) y [\[R, (SL2)–(SL4)\]](OSBD_separacion_D3_y_rango_147_211.md#eq-sl2) para las canónicas ensayadas. La cota probabilística de (SP) se entiende para la existencia de una violación entre caminos que cumplen esa condición, sin condicionar la ley de los relojes.

**Prueba.**

Basta estudiar $|I|\le\ell$ y concatenar. Partimos cada uno de estos intervalos en a lo sumo $C\ell^{4\delta}$ trozos de longitud $\le \ell^{1-4\delta}$. A partir de cada trozo se construye un árbol determinista. Un nodo de longitud $R>\ell^{3\delta}$ se divide en $b=\lceil\ell^\delta\rceil$ hijos equilibrados, de longitudes $r\asymp R/b$. Se para para $R\le\ell^{3\delta}$. La profundidad es acotada en función de $\delta$. Decimos que un hijo está ocupado si contiene al menos una omisión de $\pi$.

Fijemos un padre y el entero $u$ obtenido al redondear por defecto el tiempo de entrada de la canónica en él. Los cuatro primeros y los cuatro últimos hijos se cuentan sin prueba. Para cualquier otro hijo, lo ampliamos a una caja de $3r$ filas añadiendo $r$ a cada lado. Su entrada queda a distancia al menos $\ell^\delta$ filas de la entrada del padre. Por la condición de duración, la entrada temporal de esta caja difiere de $u$ más su distancia en filas por $\ell$ en $O_{\log}(w_R)$, y su duración difiere de $3r\ell$ en $O_{\log}(w_r)$. Hay por tanto $O_{\log}((R/r)^{2/3})$ pares deterministas de celdas de anchura $w_{3r}$ para cubrir los dos cortes. Para cada $u$ fijo, el evento de que en alguno de estos pares exista una canónica que omita una fila del hijo sólo lee las $3r$ filas. Por herencia es necesario para que el hijo esté ocupado. Por (OC) su probabilidad es a lo sumo

$$
C\Lambda^C(R/r)^{2/3}r/\ell
     \le C'\Lambda^C b^{-1/3}R/\ell
     \le C'\Lambda^C\ell^{-4\delta}.
$$

Si los índices de los hijos distan al menos cinco, sus cajas ampliadas son disjuntas para $\ell$ grande. Usamos los cinco residuos de los índices módulo cinco. En cada clase, para padre y entero $u$ fijos, los eventos necesarios son independientes. Por tanto la probabilidad de poder ocupar $L$ hijos en una clase es a lo sumo

$$
\binom bL(C'\Lambda^C\ell^{-4\delta})^L
                        \le \ell^{-2\delta L}
$$

para $L$ fijo y $\ell$ grande. Sólo hay un número polinómico de intervalos, nodos y enteros $u$ a ensayar. Elegimos $L$ según $A,\delta$ y el grado de ese polinomio, antes de tomar la unión. En particular nunca se condicionó a la hora aleatoria de entrada.

En el evento resultante hay a lo sumo $8+5L$ hijos ocupados por nodo. Un padre sin omisiones tampoco tiene hijos ocupados. Por la profundidad acotada hay a lo sumo $C_{A,\varepsilon}$ hojas ocupadas por trozo inicial. Contando todas sus filas, el costo es $O_{A,\varepsilon}(\ell^{4\delta+3\delta})$ para $|I|\le\ell$, que da (SP) con margen.

<a id="sec-4"></a>

## 4. Retornos con el selector de omisión conservado

Consideremos una caja determinista de $M$ filas y duración $V=M\lambda$, con $\lambda\asymp\ell$, $D=\sqrt\ell$, $q_M=M/\ell$, $s_M=DM^{1/3}$, $w_M=s_M^2$ y $J$ un intervalo de filas a distancia $\ge\delta M$ de los bordes, con $\delta>0$ fijo. Basta pensar en $M\asymp\ell^2$. Admitimos $M\ge\ell^{1+\delta_0}$ de orden polinómico con $\delta_0>0$ fijo. Usamos las referencias y la notación de [\[4\]](OSBD_estimacion_4.md). En particular $\lesssim_{\log}$ admite potencias fijas de $\Lambda=\log(2+MV)$. Las excepciones $O_A(\ell^{-A})$ se toman con $A$ arbitrariamente grande antes de las uniones polinómicas.

**Selector.**

Para $r=h+1\in J$ ponemos $A=A_h$, $C=C_{h+2}$, $N=N_r$ y $L^\circ=\sup_v(A(v)+C(v))$. Son los dos perfiles privados, el reloj de $r$ y el máximo con dicha fila borrada. El corte $s=\sigma_r$ es el extremo derecho de la última meseta maximal privada. Escribimos $O_r$ si la canónica inferior omite $r$. Según [\[P, Lema 1\]](palm_fila_omitida.md#lema-1) y [\[4, §6, «El selector utilizado»\]](OSBD_estimacion_4.md#sec-6), para $s$ interior la condición $O_r$ equivale a que el máximo completo sea $L^\circ$ y ningún óptimo use $r$ después de $s$. En efecto, un óptimo privado cruza al final de la meseta, por lo que la canónica inferior a su izquierda no pudo usar $r$ antes de $s$. Si la omite y otro óptimo la usa más tarde, la canónica sigue por debajo en ese instante, lo que da un cruce privado óptimo posterior. Se toman los límites laterales en el corte, con la caída de $C$ en $s$ en el lado futuro. Casi seguramente no hay marca de $N$ en $s$. Una cadena con primera y última marcas de $r$ en $u\le v$ tiene valor a lo sumo

$$
A(u-)+N[u,v]+C(v),
$$

y ese valor es alcanzable. En $O_r$ medimos el déficit respecto de $L^\circ$. Por [\[4, §2 y (Y)\]](OSBD_estimacion_4.md#sec-2) con fibra corta, $\sum_{r\in J}\mathbb{P}(O_r)\lesssim_{\log} q_M$. Aquí sólo se usa la cota de media de (U3) en el interior fijo, sin pagar el borde exterior.

**Anticoncentración conservando la omisión.**

Sea $R_r(a,b)$ la existencia de una cadena de déficit $\le b$ con una marca de $r$ a distancia $\ge a$ de $s$, donde $1\le a\le\ell$ y $b\ge 0$. Entonces

$$
\mathbb{P}(O_r,R_r(a,b))
 \le C\Lambda^C \min\{1,(b+1)/\sqrt a\}\mathbb{P}(O_r)+O_A(\ell^{-A}).
 \tag{AR}
$$

Partimos el tiempo en celdas $I$ de longitud $L=a/4$ y consideramos las que pueden contener a $s$ en el corredor característico $|s-h\lambda|\le C_A\Lambda^C w_M$. Fuera de dicho corredor se usa la localización del óptimo privado en $M-1$ filas. Las dos vecinas de cada $I$ caben dentro del dominio. Basta considerar $L\ge\Lambda^{K}$ para $K$ grande, pues de otro modo se ajusta la potencia de logaritmo en (AR).

Si la marca alejada es futura, la última marca está a la derecha de $I$ y sus dos vecinas. Remuestreamos el perfil $C$ en esos tres intervalos, leído en tiempo inverso. Se dejan fijos $A,N$, las líneas inferiores de Charlier del perfil remuestreado, el exterior del puente y los saltos del centro. En la construcción por listas de [\[T, (AC)\]](OSBD_tres_caminos_y_rango_supercritico.md#eq-ac), el total $n$ de saltos en las vecinas se divide según $j,n-j$ en orden de lectura, con pesos proporcionales a $2^{-n}\binom n j$ restringidos por el piso a una cola superior. Al aumentar $j$ en $d$, $C$ sube exactamente en $d$ en $I$ y entre cero y $d$ en las vecinas, sin cambiar en el exterior. Para $s\in I$, las fronteras deterministas de celdas no coinciden con saltos casi seguramente. Se conservan $s$ y $O_r$. En efecto, el máximo privado sube en $d$, y ningún competidor sube en más de $d$, ni puede aparecer un empate nuevo. El valor máximo entre las cadenas cuya última marca de $r$ está a la derecha de las tres celdas queda fijo por la fórmula con $u,v$.

En los datos de las listas, el máximo privado mientras $s\in I$ tiene la forma $c_I+j$. Hay por tanto a lo sumo $\lfloor b\rfloor+1$ valores posibles de $j$ para el evento ampliado que exige ese último máximo restringido a distancia $\le b$ del privado y $O_r,s\in I$. Por [\[T, (MC)\]](OSBD_tres_caminos_y_rango_supercritico.md#eq-mc) salvo la excepción indicada, $n\asymp L$ y $j-n/2\le C\Lambda^C\sqrt n$. Desde cada valor admisible con esa regularidad hay $\gtrsim\sqrt L/\Lambda^{C'}$ incrementos enteros $d\ge1$ de peso comparable, por el producto de cocientes binomiales de [\[T, (AC)\]](OSBD_tres_caminos_y_rango_supercritico.md#eq-ac). Todos cumplen $O_r,s\in I$. Se elige $K$ suficientemente grande para que esos incrementos existan. Comparar el mayor peso contribuyente con la suma de sus imágenes da el factor de (AR) multiplicado por la probabilidad de $O_r,s\in I$. Para la marca pasada se usa la primera marca y se mueve $A$. Sumamos las celdas y las dos orientaciones. No hay que restringir las imágenes por la regularidad ni pagar la probabilidad de aceptación de un puente.

**Retorno y hueco pequeño.**

Denotemos por $R_r^{\mathrm{loc}}(a,b)$ el ensayo de una cadena que usa $r$ sólo en $[s-2a,s+2a]$, con una de sus marcas a distancia al menos $a$ y déficit $\le b$. Si hay una cadena de déficit $\le b$ cuya máxima distancia en $r$ pertenece a $[a,2a]$, el ensayo se cumple. Su valor se puede comprobar usando únicamente $L^\circ$ y los datos $A,C,N$ en la ventana. Para $G^-(v)=A_h(v)-A_{h-1}(v)$ y $G^+(v)=C_{h+2}(v)-C_{h+3}(v)$, $1\le a\le\ell$ y $x=C_0\Lambda^{C_0}\sqrt a$, afirmamos

$$
\sum_{r\in J}\mathbb{P}\big(O_r,R_r^{\mathrm{loc}}(a,b),
               \min(G^-(s-),G^+(s))\le x\big)
 \lesssim_{\log} q_M\left(\frac{b+1}{D}+\frac{\ell}{M^{5/3}}\right).
 \tag{AG}
$$

La segunda fracción se puede absorber en $M^{-1/3}$ en todo el rango. Repetimos la comparación FKG de [\[4, §6\]](OSBD_estimacion_4.md#sec-6) explicando el control de los datos exteriores.

Para $I=[u,u+a)$ que contiene $s$ tomamos $z=u+3a$ en el pasado y $z=u-2a$ en el futuro. Por (MC) y la regularidad de los perfiles vecinos, el hueco ensayado en $z$ es $\le X=C\Lambda^C\sqrt a$ si era $\le x$ en $s$. En el caso pasado se fijan los relojes fuera del rectángulo de $h$ filas hasta $z$ y la trayectoria temporal de las particiones de RSK en él. Queda fijo $A(v)$ para $v\le z$ y el patrón de letras es uniforme. Fijamos también las partes inferiores y las primeras partes hasta $h-n_0$, con $n_0=\lceil K_0\Lambda^2\rceil$. Escribimos $L_i=A_i(z)$. Retenemos los datos exteriores

$$
c n_0D\le L_h-L_{h-n_0}\le C_1 n_0 D,\qquad
 \gamma_h(z)=L_h-\lambda_2^{(h)}(z)>2 C_1n_0D .
 \tag{AF}
$$

Las $n_0$ últimas diferencias son una composición débil uniforme. El suceso $G^-(z)\le X$ es creciente en las alturas libres y tiene probabilidad a lo sumo $C(X+1)/D$ por la masa de una parte en cero. El suceso $O_r,s\in I,R_r^{\mathrm{loc}}(a,b)$ es decreciente. Disminuir esas alturas sólo puede bajar $A(v)$ para $v>z$, así que se conservan $s$, el valor privado, la omisión y el ensayo local. Por FKG en este retículo y retirando después (AF) queda $C(X+1)\mathbb{P}(O_r,s\in I,R_r^{\mathrm{loc}}(a,b))/D$. La orientación futura usa la reflexión. Sumamos las celdas y aplicamos (AR) al ensayo ampliado $R_r(a,b)$. Esto da el primer término de (AG).

La condición de pendientes de (AF) falla con probabilidad de potencia arbitraria por la comparación espacial de [\[2, §2\]](OSBD_conteo_geodesico_3_4.md#sec-2) para $n_0$ en el corredor. Para la otra condición trabajamos en el ambiente sin $r$. Si $s\in I$, por (MC) y cancelación de pendientes,

$$
\sup_v(A(v)+C(v))\le A(z)+C(z)+H,\qquad
 H=C_2D\Lambda^{C_2},
$$

con $H\ge2C_1 n_0D$. Para sumar los fallos de brecha, reemplazamos $z$ por un punto $z'$ de una malla fija de paso comparable con $\ell$ a distancia $O(\ell)$. Por [\[R, (MF)\]](OSBD_separacion_D3_y_rango_147_211.md#eq-mf) a escala $\varepsilon=C M^{-1/3}$ con $C$ fijo suficiente, salvo error de potencia arbitraria la variación de la brecha entre $z$ y $z'$ es $O_{\log}(D)$, y lo mismo vale para la suma de perfiles por (MC). En (MF) se usa la pendiente real del rectángulo privado y $\log(e/\varepsilon)\asymp\Lambda$, lo que permite el corredor polilogarítmico y la unión sobre filas. De este modo el fallo exige el techo y $\gamma_h(z')\le H$ ambos en $z'$, aumentando $H$. Para $z'$ fijo esta conjunción tiene probabilidad $O_{\log}((H/s_M)^7)=O_{\log}(M^{-7/3})$ por el argumento de [\[4, §2, prueba de (A1′)\]](OSBD_estimacion_4.md#sec-2) aplicado al corte privado. En concreto, la repulsión cúbica en el corte se multiplica por dos factores $O_{\log}((H/s_M)^2)$ de los dos semipuentes de longitud $c_\delta w_M$, tras quitar los pisos por FKG y conservar el orden. Se usa (MF1) para las puntas exteriores, igual que en aquel argumento. Aquí no hace falta exigir un pivote. Para cada fila los eventos originales con $s\in I$ son disjuntos, por lo que, antes de pasar a la malla gruesa, su suma es la probabilidad de su unión. Por fila hay $O_{\log}(M^{2/3})$ puntos $z'$, de donde el segundo término de (AG) tras sumar las filas. Así se evita condicionar en un evento simultáneo de separación o reintroducirlo tras FKG.

**Cobro de los arcos de déficit pequeño.**

Supongamos $1\le b\le\ell^\epsilon$ con $0<\epsilon<1/2$ fijo y tomemos los puntajes adaptativos $f_{r,T_{J_r}}$ de [\[4, §1\]](OSBD_estimacion_4.md#sec-1). Entre los saltos de dos con centro en $J$, salvo un conjunto de esperanza $O_{\log}(q_M b/D+q_M M^{-1/3})$, vale simultáneamente para toda cadena saturada de déficit $\le b$ que visita $r$ lo siguiente. Comparte con la canónica una marca en cada uno de los flancos $h,h+2$ y su déficit es al menos el puntaje. Por saturada se entiende que recoge toda marca compatible.

En efecto, los centros sin nivel admisible se pagan por (U4) a escala inicial. Para los restantes sea $d_r$ la mayor distancia de las marcas en $r$ a $s$. Si $d_r\le a_0=b^2\Lambda^{C_4}$ con $C_4$ fijo grande, (KC) de [\[R\]](OSBD_separacion_D3_y_rango_147_211.md) a horizonte $2a_0$ sólo requiere huecos $O_{\log}(b)$, pagados por (U3). Se elige $C_4$ para tener las marcas de flanco en los intervalos correspondientes. Si $a\le d_r\le2a$ con $a\ge a_0$, $a\le\ell$, (KC) requiere huecos $O_{\log}(\sqrt a)$, y el fallo se paga por (AG). Los casos $d_r\ge T_I\asymp\ell/\Lambda^{10}$ se retiran directamente por (AR), donde $I$ ahora es el último nivel de [\[4, §1\]](OSBD_estimacion_4.md#sec-1).

Si $d_r>T_{J_r}$ y $J_r<I$, falla la admisibilidad del nivel siguiente. Por la regularidad usada en (U4) esto implica un hueco $O_{\log}(\sqrt{d_r})$, pues $H_{J_r+1}\le2d_r\Lambda^{10}+1$. Se usa otra vez (AG) en la banda de $d_r$, o (U3) si $d_r\le a_0$. Quedan así todas las marcas de $r$ dentro del horizonte del puntaje. La fórmula para $u,v$ y [\[T, (CT2)\]](OSBD_tres_caminos_y_rango_supercritico.md#eq-ct2) dan la cota por el mínimo truncado, incluido el desplazamiento de uno en el lado futuro. Todas las exclusiones se definen por existencia de un competidor, y la suma diádica sólo cuesta logaritmos.

En particular, al injertar en la canónica un arco entre dos marcas comunes consecutivas de una cadena saturada, si el arco tiene déficit $\le b$ y contiene una de esas visitas, se le puede cobrar su puntaje. El injerto es saturado entre las marcas comunes y fuera de ellas, pues toda marca compatible adicional sería compatible en la cadena de la que procede ese segmento. Los dos flancos comunes impiden que un mismo arco cobre dos centros distintos. Esta conclusión no acota el número de centros que puede cubrir un arco con déficit mayor que $b$.

<a id="sec-5"></a>

## 5. Un puntaje que se puede trasladar

Sea $M$ la altura de una caja de extremos deterministas y duración $M\lambda$, $\lambda\asymp\ell$, con $\ell^{11/10}\le M\le C\ell^2$. En $J$, con márgenes fijos, tomamos cada salto de dos $h\to h+2$ de la canónica $\pi$, con centro $r=h+1$. Su puntaje $F_r$ es el menor déficit, truncado en $B=C_1\Lambda$, de los injertos que visitan $r$ entre la primera marca canónica de $h$ y la última de $h+2$, conservándolas. Un conjunto vacío da $B$. Ponemos cero en las restantes filas y $F(J)=\sum_{r\in J}F_r$. El déficit se mide contra el tramo canónico entre las mismas marcas, por lo que sólo se leen ese tramo y los tres relojes. Las ternas están en un interior fijo.

Para cualquier $u>0$ se cumple

$$
\mathbb{P}\left\{\left|F(J)-\kappa |J|/\lambda\right|>u q_M\right\}
 \lesssim_{\log} q_M^{-1}u^{-2}+(D^{-1}+M^{-1/3})u^{-1}. \tag{P}
$$

En particular la esperanza del valor absoluto es $O_{\log}(\sqrt{q_M})$, puesto que $F(J)$ está acotado por $MB$ y $q_M(D^{-1}+M^{-1/3})=O(\sqrt{q_M})$. Por (TRm) para celdas de ancho $w_M$ y diferencia de centros $M\lambda+O_{\log}(w_M)$, también

$$
\mathbb{E}\sup_{x,y}\left(F_{\pi_{x,y}}(J)-\kappa |J|/\lambda\right)_+
              \lesssim_{\log}\sqrt{q_M}. \tag{P′}
$$

El cambio de pendiente en los recortes altera el centro en $O_{\log}(q_M M^{-1/3})$.

**Justificación.**

Usamos el puntaje adaptativo $f_r$ de [\[4, §1\]](OSBD_estimacion_4.md#sec-1) en el mayor nivel admisible, con valor cero si no lo hay. El injerto en la terna de esa prueba conserva una marca de flanco antes y otra después de la zona modificada, luego $F_r\le f_r$ en los niveles admisibles salvo la excepción de regularidad. Si $F_r<f_r$, un injerto de costo $<B$ se puede saturar, y el último párrafo de la sección de retornos con $b=B$ lo impide fuera de los centros allí descartados. Incluyendo los niveles ausentes por (U4) resulta

$$
\mathbb{E}\sum_{r\in J}|F_r-f_r|\lesssim_{\log} q_M(D^{-1}+M^{-1/3}).
$$

Aquí y en lo que sigue el mismo $B$ se fija suficientemente grande para trabajar en todas las subcajas. La restricción al interior fijo evita el término de recorte $\sqrt M$ de [\[4, (U3)\]](OSBD_estimacion_4.md#eq-u3).

Precisamos el control centrado. Para el número $C_*$ de centros admisibles y $Z=\sum f_r-\kappa C_*$ aplicamos la desintegración de [\[4, §1\]](OSBD_estimacion_4.md#sec-1) con test $\tanh(Z/(u q_M))$. Retirar de $Z$ los cinco centros a distancia $\le2$ cuesta $O(B/(u q_M))$ en el test. En cada término de Mecke el resto es exterior por la prueba de [\[4\]](OSBD_estimacion_4.md) con el mismo selector de nivel, que sigue siendo válido al restringir la suma a $J$. La desviación de la media condicionada en el nivel $i$ es $O_{\log}(H_i^{-1/2})$ por [\[4, §1\]](OSBD_estimacion_4.md#sec-1), que usa [\[R, (KA)–(KB)\]](OSBD_separacion_D3_y_rango_147_211.md#eq-ka) y la cota de ruina de [\[S\]](OSBD_cotas_supercriticas.md). En el último nivel $H_I\asymp\ell$ se usa (CB1). En los anteriores se usa el fallo del siguiente, de masa $O_{\log}(q_M(\sqrt{H_{i+1}}/D+M^{-1/3}))$ por [\[4, (U3)–(U4)\]](OSBD_estimacion_4.md#eq-u3) en el interior. En efecto, en la fibra corta buena un hueco menor que $x$ añade el factor $O_{\log}((1+x)/D)$ y las fibras malas cuestan $O_{\log}(q_M M^{-1/3})$ como en (CB1). Las ventanas de longitud $\le\ell$ están dentro de la caja por localización, y el error de pendiente de (MC) en ellas es $O_{\log}(\sqrt{H_i})$. El argumento utiliza sólo los perfiles libres. Así

$$
\mathbb{E}[Z\tanh(Z/(u q_M))]\lesssim_{\log} u^{-1}+q_M(D^{-1}+M^{-1/3}).
$$

En $|Z|\ge u q_M$ el integrando es al menos $u q_M\tanh(1)$. La diferencia entre $C_*$ y $C_J$ se controla por (U4) inicial. Esto, (CB3) y Markov prueban (P).

**Déficit de las visitas.**

Escribimos $P(x,y)$ para el libre, $K_J(x,y)$ para la mejor cadena que recoge alguna marca en cada fila de $J$ y $D_J=P-K_J$ (infinito si la restricción es inviable). Cuando $J$ es toda la caja usaremos $D_{\mathrm{tot}}$. Si existe un óptimo restringido $\pi'$, es saturado. Lo dividimos junto con $\pi$ en arcos entre marcas comunes consecutivas, admitiendo extremos ficticios. Cada déficit $d_e$ es no negativo por optimalidad libre y la suma vale $D_J$. Se asigna al arco $e$ la suma $S_e$ de los $F_r$ de $J$ cuyas filas están estrictamente entre las filas de sus dos extremos. Una fila con puntaje no nulo carece de marca común. En los extremos ficticios se usan las filas $0,M+1$. Por tanto

$$
F(J)-D_J\le\sum_e(S_e-d_e)_+. \tag{C}
$$

Todo arco con $d_e\le b_0=\ell^{2\delta}$, donde $0<\delta<1/100$ es fijo, se cobra por la sección de retornos. En los centros buenos $F_r\le f_r$, y dos centros buenos no se cobran al mismo arco. Incluso sumando sobre todos esos arcos la pérdida está dominada por una variable, independiente de la elección del rival, de media

$$
O_{\log}\big(q_M(\ell^{2\delta}/D+M^{-1/3})\big).
 \tag{C0}
$$

Si el arco tiene longitud $<\ell^\delta$ en filas, $S_e\le B\ell^\delta<b_0$, de modo que no queda un ahorro positivo de esa longitud por tratar.

<a id="sec-6"></a>

## 6. Anticoncentración con un costo en una de las ramas

En esta sección la caja entera es libre, con $M$ filas y extremos deterministas de pendiente $\lambda\asymp\ell$. En un corte fijo $f$ se escribe el máximo como $\sup_z(A(z)+C(z))$, con ambos perfiles libres. Usamos dos hechos. El primero permite conservar el factor de probabilidad del casi empate al multiplicar por un costo aleatorio. El segundo controla la posición del camino en la ley sin condicionar.

### 6.1. Mover el cruce de la rama que se cobra

Supongamos $h\ge\ell^{c}$ para algún $c>0$ fijo, $f,M-f\ge c_0h$ y $0\le b\le s_h\ell^{-c_2}$ para alguna constante $c_2>0$. Sean dos cadenas de déficit global $\le b$ cuyos tiempos de paso por $f$ distan al menos $w_h/\Lambda^3$. Elegimos una de ellas, la portadora. El costo $W$ es no negativo, acotado por un polinomio y se lee en la restricción de la portadora a las filas de un lado de $f$ y en los relojes de ese lado. Tomemos por ahora el lado izquierdo. Se permite imponerle condiciones comprobables allí. Sea $W_b^*$ el supremo de esos costos en todas las cadenas de déficit $\le b$ que cumplen esas condiciones, con valor cero si no hay ninguna. En el supremo $W_{\mathrm{sep}}$ se exige además que haya una segunda cadena de déficit $\le b$ con el tiempo de paso separado como arriba. Pueden agregarse más restricciones en $W_{\mathrm{sep}}$, que se olvidan en la imagen. Entonces

$$
\mathbb{E} W_{\mathrm{sep}}\lesssim_{\log} \frac{b+1}{s_h}\mathbb{E} W_b^*
                       +O_A(\ell^{-A}). \tag{AC1}
$$

También vale si en ambos lados de la desigualdad se exige que la portadora sea la canónica global. En esa versión $W_b^*$ es el costo de la propia canónica, sin exigir separación. Siempre se ensaya el último tiempo de cruce óptimo en la orientación original, con los límites laterales de la canónica, incluso si se modifica la cara izquierda. La separación (Sep) admite esta elección.

**Prueba.**

Partimos el eje en celdas $I$ de longitud $L=w_h/(8\Lambda^3)$ y escribimos $I^+$ para su unión con ambas vecinas. Sólo ensayamos celdas que pueden contener el cruce $z$ de la portadora. Por (Dur) aplicado a las dos partes, ambos tiempos físicos hasta los extremos son comparables con $f\ell,(M-f)\ell$ respectivamente y $I^+$ cabe dentro de la caja. Por (MC) en el lado que se va a mover, los totales de saltos de las vecinas satisfacen, en la notación de (AR),

$$
n\asymp L,\qquad j-n/2\le C\Lambda^C\sqrt n .
$$

En efecto $L=O(w_{M-f})$. La pendiente local en todo el corredor difiere de $1+1/\sqrt\lambda$ en $O_{\log}(1/s_{M-f})$, con error $O_{\log}(\sqrt L)$ al multiplicar por $L$. Las excepciones son de potencia arbitraria.

Fijamos todo el lado izquierdo y usamos las listas del puente de $C$ sobre $I^+$ como en (AR). Para que una configuración contribuya, con portadora que cruza en $I$, debe cumplirse

$$
\left|\sup_I(A+C)-\sup_{(I^+)^c}(A+C)\right|\le b .
$$

El primer máximo tiene la forma $c_I+j$ y el segundo es constante. Hay a lo sumo $2\lfloor b\rfloor+3$ índices $j$ contribuyentes, condicionalmente a las listas. De cada uno salen $\gtrsim s_h/\Lambda^{C'}$ imágenes $j+d$, $d>b+1$, de peso al menos una fracción fija del peso original. Usamos aquí el margen de potencia en $b/s_h$. La nueva altura global sube a lo sumo en $d$ y todos los óptimos cruzan en $I^+$. Concatenar el mismo prefijo de la portadora con el nuevo óptimo del sufijo desde el mismo cruce sube el peso de la portadora en al menos $d$. Se conserva por tanto la cota de déficit y todo su costo. Formalmente se mayoran los costos en la fuente olvidando las restricciones adicionales de la cara que se mueve. Para un prefijo y un corte dados, la existencia de una continuación de déficit $\le b$ se verifica con el valor del perfil $C$ en el corte. Tanto ese ensayo como la condición necesaria sobre los dos supremos son medibles a partir del lado fijo y el perfil remuestreado. Por ello el argumento se aplica antes de reconstruir los relojes internos de la cara que se mueve. Al dividir por el número de imágenes y contar preimágenes, obtenemos la cota con $\mathbb{E}[W_b^*\mathbf{1}_{\{Z\in I^+\}}]$ a la derecha, donde $Z$ es un único cruce maximizador elegido con la misma regla para todas las celdas. Sumamos usando solapamiento a lo sumo tres.

En la versión canónica, el máximo sube exactamente en $d$, la posición extrema de la portadora sigue siendo óptima y no aparece ningún nuevo tiempo de cruce óptimo. El tiempo de cruce de la canónica inferior es el último admisible entre los óptimos, interpretado por límites laterales, pues al posponer el paso se conserva la etiqueta inferior. Por tanto se mantiene ese extremo y el prefijo canónico hasta él. Para cobrar en la derecha se invierte el argumento y se sube $A$. El conjunto de cruces óptimos también se reduce conservando su extremo seleccionado, y ahora el sufijo canónico a partir de ese corte queda fijo. Esto se puede formular en la rejilla de columnas vacías de la sección de transferencia, tomando siempre el mismo desempate en el rectángulo original. No se requiere conocer los relojes internos de la cara modificada a partir de su primera línea. El perfil de esa cara basta para comprobar la existencia de la continuación y los cruces óptimos.

### 6.2. Lista exterior en un rectángulo libre

Sea $U$ una franja determinista de $l$ filas, con al menos $c_1 l$ filas a cada lado, $l\ge\ell^{c_2}$ y $b\le s_l$. Para un costo no negativo $W_U(x,y)$, acotado por un polinomio y medible en las filas de $U$, vale

$$
\mathbb{E}\sup_{\gamma:\,\mathrm{def}(\gamma)\le b}
    W_U(x_\gamma,y_\gamma)
 \lesssim_{\log} \sup_{I,I'}\mathbb{E}\sup_{x\in I,y\in I'}W_U(x,y)+O_A(\ell^{-A}), \tag{AC2}
$$

donde se usan los cortes de $\gamma$ en $U$. A la derecha las celdas deterministas tienen longitud $\le w_l$ y diferencia de centros $l\lambda+O_{\log}(w_l)$.

En efecto (Dur) da esa restricción sobre la duración. En el sufijo de $n$ filas detrás de $U$, (Dur) da $|t_{\mathrm{fin}}-y-n\lambda|\lesssim_{\log} w_n$, aplicándolo directamente si $n\ge l$, o con una constante fija en el déficit si $n\asymp l$ (la prueba es idéntica). Si $n/l\le\Lambda^{K}$, basta una lista determinista de tamaño polilogarítmico. Si $n/l>\Lambda^{K}$, escribimos $A_0,B_0$ para los perfiles exteriores y

$$
S(y)=B_0(y)+\sup_{\substack{x\le y\\|y-x-l\lambda|\le R}}
       \{A_0(x)+(1+1/\sqrt\lambda)(y-x)+l\sqrt\lambda\},
       \qquad R=C\Lambda^{C_0}w_l .
$$

Sólo se incluyen tiempos del rectángulo. Por Taylor y las colas de una punta en malla unitaria, en todos los pares admitidos se reemplaza el libre de la franja por la expresión afín con error $\le H=C\Lambda^{C_3}s_l$. Así $S(y_\gamma)\ge\sup S-2H-b$. Las celdas de longitud $L_0=\Lambda^{K_0} w_l$ que cortan el corredor de $y$, cumplen la regularidad de las vecinas de [\[4, §5\]](OSBD_estimacion_4.md#sec-5) y tienen supremo a distancia $\le 2H+b$ del global, forman una lista exterior de esperanza $O(1)$. En efecto, se aumenta el reparto de los saltos de $B_0$ en $\lceil2H+b\rceil+2$, llevando un máximo a la celda ampliada y comparando pesos binomiales como en (AR). Se elige $K_0$ grande para que el cambio sea $o(\sqrt{L_0}/\Lambda^{C_4})$, siendo $C_4$ el exponente en la regularidad de (MC), y después $K$ para que $L_0\ll w_n$ y las vecinas quepan. La regularidad vale simultáneamente por (MC), pues $L_0/s_n\le\sqrt{L_0}$. Cubrir cada celda retenida y sus entradas compatibles cuesta sólo potencias de logaritmo. La lista depende de $A_0,B_0$, con independencia de las filas de $U$. Se toma la esperanza después de quitar del lado derecho todos los sucesos empleados para garantizar la inclusión. Esto prueba (AC2).

En la aplicación conjunta, primero se usa (AC1) y se vuelve a la ley original, después se usa (AC2). El costo puede ser el de la canónica local con los cortes de una portadora óptima o un defecto entre los cortes de una rival. No se condiciona una ley de caja al evento de que el camino la haya escogido.

<a id="sec-7"></a>

## 7. Del costo de los arcos al de una franja

Fijamos $0<\delta<1/100$ arbitrario. Los factores $\ell^{c\delta}$ se mostrarán explícitamente, además de los logaritmos. El objetivo de esta sección y la siguiente es la estimación

$$
\mathbb{E}\sup_{x\in U,y\in V}
    \big(\kappa m/\lambda-D_{\mathrm{tot}}(x,y)\big)_+
               \lesssim_{\log} \ell^{c\delta}\sqrt{q_m}, \tag{Fₘ}
$$

para celdas de longitud $\le w_m$ y diferencia de centros $m\lambda+O_{\log}(w_m)$, con $\lambda\asymp\ell$. Es importante que las dos celdas sean deterministas. La constante $c$ será a lo sumo 6. Los redondeos a enteros y factores constantes en las alturas son admisibles.

### 7.1. Clasificación de los arcos por longitud

Trabajamos de nuevo a extremos fijos en la caja de $M$ filas de la sección de puntajes, con $M\lesssim\ell^{2-\delta}$. Basta tomar $h$ diádico, $h\gtrsim\ell^\delta$, y arcos con $S_e>d_e$. Por (Dur) y (SP), con la pendiente de la caja y el exponente $\delta$ en (SP), simultáneamente

$$
d_e<S_e\le b_h=C\Lambda\ell^\delta(1+q_h).
 \tag{1}
$$

Se cobra cualquier excepción de potencia arbitraria por la cota $BM$ de la suma de los puntajes. La condición de (SP) se obtiene en (Dur) para todo $j\ge\ell^{\delta/10}$, incluyendo cortes en los extremos. En particular

$$
b_h/s_h\lesssim_{\log} \ell^\delta
                 \left(\frac1{D h^{1/3}}+\frac{h^{2/3}}{\ell D}\right)
$$

tiende a cero como potencia en todo el rango.

**Dos cortes alejados entre sí.**

El arco rival, injertado solo en la canónica, da una trayectoria $\gamma_e$ de déficit global $d_e$. Entre las filas extremas del arco no tiene marcas comunes con $\pi$. Fijemos una partición de las filas en bloques de tamaño $\lfloor h/32\rfloor$ (con posible resto). En cada uno de los intervalos de filas entre $1/8$ y $1/4$, y entre $3/4$ y $7/8$, de la longitud del arco, cabe un bloque entero. Por (Dur) la canónica tiene pendiente comparable con $\ell$ en esos bloques. Por (Sep) aplicado a cada uno, en sendas fronteras de sus mallas los dos itinerarios distan al menos $w_h/\Lambda^3$. Las fronteras posibles son deterministas y su número es $O_{\log}(M/h)$. Para cada arco hay así dos opciones, separadas por al menos $h/3$ filas, ambas a distancia $\gtrsim h$ de los extremos de la caja. Se permite usar máximos con límites laterales en los cortes.

**Arcos hasta $h\le\ell^{3/2}$.**

Para cada centro cobrado, al menos una de las dos opciones deja su terna estrictamente a un lado del corte $f$. Como costo tomamos la suma de los puntajes de la canónica en ese lado con centro en $J$, terna contenida en el lado y distancia a $f$ a lo sumo $3h$. El costo sólo lee las filas de ese lado y la parte correspondiente de la canónica. La versión canónica de (AC1) acota la contribución por el factor $(b_h+1)/s_h$ veces su propia media, salvo logaritmos. Cada frontera interior al arco corresponde a lo sumo a un arco de la partición. Al sumar las medias, cada centro se cuenta a lo sumo $O_{\log}(1)$ veces por solapamiento de las ventanas de $3h$. Por (CB1) la suma es $O_{\log}(q_M)$. En este rango $h^{2/3}\le\ell$, así que

$$
\mathbb{E}\sum_{e:\ h\le |e|<2h}(S_e-d_e)_+
                   \lesssim_{\log} q_M\ell^\delta/D . \tag{2}
$$

Los términos tratados en (C0) pueden excluirse del lado izquierdo. Las mallas de (Sep) se ensayan con la canónica completada mediante su último cruce óptimo. En los tramos sin marcas se puede completar la rival de cualquier modo compatible con el injerto. Usar el costo de la canónica en la imagen evita pagar una unidad por bloque cuando $h\ll\ell$.

### 7.2. Estimación del ahorro en los arcos largos

Supongamos disponible (Fₗ) con exponente $c\delta$ para una altura $l$ que cumple

$$
l\ll h,\qquad l\gg\ell,\qquad b_h\ll s_l
$$

con márgenes de potencia. Partimos las filas en intervalos deterministas $U$ de $l$ filas. Para un arco, consideramos sólo los intervalos enteros contenidos en $J$ y estrictamente entre sus filas extremas. El resto de la intersección consta de a lo sumo dos trozos de longitud $\le l$. En ellos (SP) da un costo conjunto $\lesssim_{\log}\ell^\delta q_l$.

Para los intervalos enteros, el déficit $d_e$ domina la suma de los déficits $D_{\mathrm{tot}}(x'_U,y'_U)$ entre los cortes de $\gamma_e$. En efecto, se pueden optimizar libremente todos esos intervalos entre sus propios cortes y el peso resultante no supera el máximo global. La cadena original del arco recorre todas las filas de cada intervalo elegido. Restando el mismo centro a ambos términos,

$$
\begin{aligned}
 (S_e-d_e)_+\ \le\ & C\Lambda^C\ell^\delta q_l\\
 &+\sum_U\left[(F_\pi(U)-\kappa l/\lambda)_+
                  +(\kappa l/\lambda-D_{\mathrm{tot}}(x'_U,y'_U))_+\right].
 \end{aligned} \tag{3}
$$

Se entiende esta cota en el evento regular y para arcos con ahorro estrictamente positivo.

**Promedio de (3).**

Para cada $U$ se usa uno de los dos cortes separados que deja a un mismo lado la ampliación de $U$ en $l$ filas por extremo. Ésta cabe en la caja porque $J$ deja márgenes fijos y $l=o(h)$. Para un corte ensayado hay a lo sumo $C h/l$ intervalos candidatos, todos a distancia $\le3h$. Al mayorar no hay que identificar cuál es el arco.

En el primer sumando de la suma de (3), la portadora es $\pi$ y el costo se mide en la canónica local de la ampliación de $U$ entre sus cortes. Es igual al costo requerido por herencia. Por (AC1) y después (AC2), aplicado a esa ampliación, se paga a lo sumo $O_{\log}((b_h+1)\sqrt{q_l}/s_h)$ por (P′). Para el segundo sumando la portadora es $\gamma_e$. En su imagen se conserva la posibilidad de una trayectoria de déficit $\le b_h$ por los mismos cortes de $U$. El costo $W_U=(\kappa l/\lambda-D_{\mathrm{tot}})_+$ depende sólo de la franja y sus cortes, aun si se relajan todas las condiciones de visita sobre la trayectoria de la imagen. Usamos (AC1), (AC2) y (Fₗ), en ese orden. El precio es $O_{\log}((b_h+1)\ell^{c\delta}\sqrt{q_l}/s_h)$. En ambos usos la segunda cadena sólo se necesitó en la configuración inicial. Para los restos se aplica (AC1) con costo uno. Hay $O_{\log}(M/h)$ posibles cortes y cada corte interior sirve a lo sumo a un arco. Por lo tanto

$$
\begin{aligned}
 \mathbb{E}\sum_{e:\ h\le |e|<2h}(S_e-d_e)_+
 &\lesssim_{\log} \frac Mh\frac{b_h+1}{s_h}
           \left(\ell^\delta q_l+\frac hl\ell^{c\delta}\sqrt{q_l}\right)\\
 &\lesssim_{\log} \frac{q_M}{D}\,\ell^{(c+2)\delta}
        \frac{h^{2/3}}\ell\left(\frac lh+\sqrt{\frac\ell l}\right).
 \end{aligned} \tag{4}
$$

Este es el punto en que interesa cobrar únicamente el ahorro respecto de un centro común en las dos ramas. Cobrar el puntaje entero en el casi empate daría un factor $h^{2/3}/\ell$ sin el último paréntesis.

**Entrada para pasar a extremos móviles.**

Si en cada escala larga el último producto en (4) está acotado, (C), (C0), (2), (4), (P) y Markov dan, para todo $u>0$,

$$
\mathbb{P}\{D_J<\kappa |J|/\lambda-uq_M\}
   \lesssim_{\log} \frac1{q_Mu^2}
          +\frac{\ell^{c'\delta}}u(D^{-1}+M^{-1/3}),
               \qquad c'=\max(2,c+2). \tag{5}
$$

Cuando no hay escalas largas se toma $c'=2$. Se han sumado sólo $O(\Lambda)$ escalas. Si la familia restringida es vacía el evento es vacío. Basta considerar $u$ acotado porque el umbral es no positivo para $u$ grande.

<a id="sec-8"></a>

## 8. Recuperación de los bordes y tres elecciones de escala

Fijemos $\rho=\delta/10$, $p_0=1/\lceil20/\delta\rceil$ y $v=2^{-1/p_0}$. Son constantes fijas con $0<p_0<\rho$. Supongamos $m$ entre un múltiplo fijo de $\ell^{4/3}$ y otro de $\ell^{2-\delta}$. Usaremos (5) a alturas $M\le m$ y márgenes entre $vM/4$ y $2vM$. Por el argumento de (TR) con el testigo restringido de [\[4, §4\]](OSBD_estimacion_4.md#sec-4), en celdas con centros a distancia $M\lambda+O_{\log}(w_M)$ se tiene

$$
\mathbb{P}\{\inf_{x,y}D_J(x,y)<\kappa |J|/\lambda-C u q_M\}
  \lesssim_{\log} (q_Mu^2)^{-1}+
          \ell^{c'\delta}(D^{-1}+M^{-1/3})/u . \tag{6}
$$

En este uso los márgenes iniciales son $\lfloor vM\rfloor$. Si el cambio de centro $O_{\log}(q_M M^{-1/3})$ no se puede absorber en $u q_M$, la cota del lado derecho es trivial ajustando logaritmos. En el empalme se optimizan libremente los bordes del testigo. Entre los dos encuentros con la geodésica de una esquina se conservan las visitas de $J$, y el déficit de ese tramo es a lo sumo el original por sustitución. En el fallo de encuentro, al quitar el borde el déficit restante sigue acotado por el inicial. La recursión de tres brazos se aplica con el mismo umbral, pues el número de filas de $J$ no cambia. Esto explica por qué se usa $|J|$ en el primer término de (5).

**Suma sin sacrificar una proporción fija.**

Dividimos cada caja en dos bordes de $\lfloor v M\rfloor$ filas y un centro $J$. Para una cadena $\gamma$ que visita todas las filas, con restricciones de borde $\gamma_1,\gamma_2$, el déficit libre cumple

$$
\Delta(\gamma)\ge D_J(x,y)+\Delta(\gamma_1)+\Delta(\gamma_2).
$$

En efecto, se optimizan ambos bordes manteniendo las visitas centrales entre los cortes de la propia cadena. Repetimos la partición sólo en los bordes.

Para $q=q_m$, $q^{-1/2}\le u\le1$, en la generación $j$ ponemos $z=v^j$ y $u_j=u z^{-1+\rho}$. Se detiene una rama al llegar a $u_j\ge c_0$, con $c_0$ fijo pequeño. En las generaciones activas hay $z^{-p_0}$ cajas de altura $M=zm+O(1)$ y

$$
M\gtrsim m q^{-1/(2(1-\rho))}.
$$

Esas alturas, aun recortadas en (6), son mayores que $\ell^{11/10}$. Además $q\ll s_M$ con margen de potencia. Para comprobarlo escribamos $m=\ell^\beta$ salvo factores constantes y $y=(\beta-1)/2$. El menor exponente de altura es $\beta-y/(1-\rho)$, creciente en $\beta$ y mayor que $11/10$ en $4/3$. Para la segunda afirmación se requiere

$$
\beta-1<\tfrac12+\tfrac13(\beta-y/(1-\rho)).
$$

El peor caso es $\beta=2-\delta$ y la diferencia entre derecha e izquierda es $\delta/2-(1-\delta)\rho/(6(1-\rho))>0$. Se puede así usar (Dur) para cualquier testigo de déficit $\le\kappa m/\lambda$, en todas las cajas activas.

Para la familia de extremos raíz, la pendiente real difiere de $\lambda$ en $O_{\log}(\ell m^{-1/3})$. Los dos cortes de un nodo están en un tubo de ancho $O_{\log}(w_m)$ alrededor de la recta raíz y su diferencia es $M\lambda+O_{\log}(w_M)$. Para la primera afirmación se aplica (Dur) a la porción más larga entre el corte y los extremos raíz, y para la segunda al nodo. Por nodo hay por tanto $O_{\log}(z^{-2/3})$ pares de celdas por ensayar. Al usar (6) con $u_j$, el costo probabilístico de la generación es a lo sumo una potencia de logaritmo por

$$
\frac{z^{1-2\rho-2/3-p_0}}{q u^2}
 +\frac{\ell^{c'\delta}}u
     \left(\frac{z^{1-\rho-2/3-p_0}}D+
                         m^{-1/3}z^{-\rho-p_0}\right).
$$

Los dos primeros exponentes de $z$ son positivos. Para el último término

$$
m^{-1/3}z^{-\rho-p_0}
 \lesssim m^{-1/3}q^{(\rho+p_0)/(2(1-\rho))}
 \le q^{-1/2}
$$

en el rango indicado. También $D^{-1}\le q^{-1/2}$. La suma de las tolerancias en altura es $O(uq)\sum_j z^{\rho-p_0}=O(uq)$. La masa de la primera generación inactiva representa una fracción $O(z^{1-p_0})=O(u)$ porque $\rho>p_0$. Las cardinalidades se suman exactamente y los redondeos de las alturas no se acumulan. Resulta

$$
\mathbb{P}\left\{\sup_{x,y}(\kappa m/\lambda-D_{\mathrm{tot}}(x,y))_+>C u q\right\}
 \lesssim_{\log} (q u^2)^{-1}+\ell^{c'\delta}q^{-1/2}/u .
$$

Para $u<q^{-1/2}$ se usa la cota uno. Integrando hasta el máximo posible, se obtiene (Fₘ) con $c'$.

**Orden de las aplicaciones.**

Las elecciones siguientes evitan una inducción con un número creciente de pasos. En todas ellas se admite comparabilidad por constantes fijas.

1. Para $m\asymp\ell^{4/3}$ sólo se necesita (2). Queda (Fₘ) con $c'=2$.

2. Para $\ell^{4/3}\lesssim m\lesssim\ell^{5/3}$ se usa $l=\lceil\ell^{4/3}\rceil$ en cada escala $h>\ell^{3/2}$. Se tiene $b_h\ll s_l$ por (1) y $l\ll h$. Los dos productos que importan en (4) son

   $$
   \frac{l}{\ell h^{1/3}}\lesssim1,\qquad
    \frac{h^{2/3}}\ell\sqrt{\frac\ell l}
             \lesssim\ell^{10/9-1-1/6}\le1.
   $$

   Luego (Fₘ) vale en todo este rango con $c'=4$.

3. Para $m\asymp\ell^{2-\delta}$ y $h>\ell^{3/2}$ se puede usar el mismo $l$ si $h\le\ell^{7/4}$. Si $h>\ell^{7/4}$ se escoge

   $$
   l=\lceil\ell h^{1/3}\rceil.
   $$

   Esta altura queda en el rango del segundo paso y $l/h\to0$ como potencia. Además $b_h/s_l\lesssim_{\log}\ell^{\delta-11/6}h^{8/9}\lesssim\ell^{\delta-1/18}$, que tiende a cero. El primer producto es de orden uno y el segundo vale, salvo redondeos, $h^{1/2}/\ell\lesssim1$. Así

   $$
   \boxed{\quad
    \mathbb{E}\sup_{x,y}(\kappa m/\lambda-D_{\mathrm{tot}}(x,y))_+
                  \lesssim_{\log} \ell^{6\delta}\sqrt{q_m},\qquad
                         m\asymp\ell^{2-\delta}.\quad} \tag{7}
   $$

En particular el posible costo elevado de las excursiones más largas se trata usando sólo una estimación ya obtenida en una caja estrictamente menor.

<a id="sec-9"></a>

## 9. El rectángulo global y la ley límite

**Imponer las visitas.**

Sea $k=\ell^{\nu+o(1)}$ con $9/4<\nu<3$, $t=k\ell$. En cada extremo reservamos $n_0=\lceil k/D+\ell^2\rceil$ filas y dividimos el resto en franjas equilibradas de alturas $m\sim\ell^{2-\delta}$. En particular $m/n_0$ decrece como potencia, pues $n_0\ge\ell^2$. Siguiendo [\[4, §5\]](OSBD_estimacion_4.md#sec-5) llamamos $V_i$ al máximo libre sujeto a visitar todas las filas de las primeras $i$ franjas interiores y $\Delta_i=V_{i-1}-V_i$ cuando ambos son finitos.

Trabajamos en $\mathcal{H}=\{E_k\le\kappa Q\}$. Por la representación gráfica de [\[M\]](osbd_revised.md), salvo probabilidad de potencia arbitraria el óptimo plano visita en ese evento todas las filas interiores. Si dejara fuera una de ellas, faltaría una reserva salvo a lo sumo una fila de extremo. La diferencia de formas del libre es al menos $c D n_0$, que domina $\sigma+Q$ con margen, y se aplican las colas de una punta. Luego los máximos son finitos ahí y

$$
E_k\ge\sum_i\Delta_i,\qquad
                   V_i\ge g(t,k)-O_{\log}(Q),\quad
                   g(v,j)=v+2\sqrt{vj}.
$$

Usamos $Q\gg\sigma$ en este intervalo de exponentes.

**Adaptar la pendiente a cada corte.**

Para la franja $i$ sean $n$ las filas posteriores y $r=k-m-n$ las anteriores. Los perfiles $A_0(x)$ con las visitas ya exigidas y $B_0(y)$ libre en el sufijo son independientes entre sí y de la franja. Si $\Delta_i<\kappa q_m$ y $x,y$ son los cortes de un óptimo de $V_i$, entonces $D_{\mathrm{tot}}(x,y)\le\Delta_i$. Además la porción entera desde $x$ hasta $t$ tiene déficit libre $\le\Delta_i$ en sus $m+n$ filas, pues su reemplazo estaría permitido en $V_{i-1}$.

Para $(j,z)=(n,t-y),(m+n,t-x)$, la comparación por la tangente de [\[4, (J)\]](OSBD_estimacion_4.md#eq-j) da

$$
\left|\frac z{j\ell}-1\right|\lesssim_{\log}
             \sqrt{\frac Q{Dj}}\le\ell^{-1/2}. \tag{8}
$$

En efecto, ambos tramos del corte se mayoran por los libres a sus pendientes propias. Primero se excluyen pendientes fuera de $[\ell/2,2\ell]$ usando tangentes a $\ell(1\pm1/4)$ en la parte examinada, con ganancia $cDj$ frente a la tangente en $\ell$ y errores $O_{\log}(\sigma)$ por (S1). Después la pérdida frente a esta última tangente es $(\sqrt z-\sqrt{j\ell})^2/D$. Las uniones sobre cortes se justifican por malla unitaria y redondeo exterior.

Definamos $\lambda_x=(t-x)/(m+n)$, $\lambda_y=(t-y)/n$. Por (Dur) en las $m+n$ filas, ya que $q_m=o(s_m)$,

$$
|y-x-m\lambda_x|\lesssim_{\log} w_m,\qquad
 |y-x-m\lambda_y|=(1+m/n)|y-x-m\lambda_x|\lesssim_{\log} w_m. \tag{9}
$$

Es esencial centrar las celdas en esta pendiente local. El error de (8) por sí solo puede mover la entrada más de $w_m$.

**La lista para el híbrido.**

En el corredor determinista ligeramente ampliado de (8) para $y$ consideramos

$$
S(y)=B_0(y)+\sup_{\substack{0\le x\le y\\
          |y-x-m\lambda_y|\le C\Lambda^{C_1}w_m}}
                    \{A_0(x)+g(y-x,m)\}.
$$

El error uniforme al reemplazar el valor libre en la franja por $g$ es $O_{\log}(s_m)$ por el lema de una punta y malla unitaria. Así $\sup S\le V_{i-1}+O_{\log}(s_m)$ y $S(y)\ge V_i-O_{\log}(s_m)$ en el corte elegido, por (9). Cuando el supremo sea infinito negativo se toma lista vacía.

Se aplica el remuestreo exterior de (AC2), ahora con $B_0$ libre y $A_0$ arbitrario. La restricción del dominio a un corredor determinista no altera la comparación entre la celda y su exterior. En las dos vecinas de una celda de tamaño $L_0=\Lambda^{K_0}w_m$, $B_0$ tiene total de orden $L_0$ y desequilibrio $O_{\log}(\sqrt{L_0})$. Para verificarlo, (MC) se aplica a la pendiente de la celda, con $n\gg m$ y $L_0\ll w_n$. El término lineal, el mismo en ambas vecinas, se cancela. De forma equivalente se usa (MC) en cada uno de los intervalos deterministas y la variación de derivada cuesta $O(L_0^2/(nD^3))=O(\sqrt{L_0})$. Las constantes logarítmicas de esta regularidad se fijan antes de $K_0$. En la comparación binomial se mueve el perfil en $O_{\log}(s_m)$ y se elige $K_0$ suficientemente grande como en (AC2). Las dos reservas aseguran espacio para las vecinas, pues $r,n\ge n_0$ y el corredor tiene ancho relativo $o(1)$ respecto de $n\ell$, o se interseca también con $y\ge c(r+m)\ell$. Esta última restricción es válida por la misma prueba de (8) en la parte anterior.

Resulta una lista de $O_{\log}(1)$ pares de celdas en esperanza, exterior a la franja. Para cada celda de salida de ancho $w_m$ la entrada compatible se cubre con $O_{\log}(1)$ celdas pues $y\mapsto y-m\lambda_y$ tiene pendiente $1+m/n$. En cada par se aplica (7) con la pendiente determinista del centro de salida, cambiando el centro del defecto en $O_{\log}(q_m/D)$ por (8). Como en [\[4, §5\]](OSBD_estimacion_4.md#sec-5), en $\mathcal{H}$ fuera de la excepción se domina $(\kappa q_m-\Delta_i)_+$ por la suma de los supremos positivos de la lista, y luego se quita la restricción a $\mathcal{H}$ a la derecha. Las restricciones de regularidad para incluir la celda elegida tampoco se imponen al promediar la franja. Añadiendo las reservas se obtiene

$$
\mathbb{E}(\kappa Q-E_k)_+
 \lesssim_{\log} \frac{n_0}{\ell}+\frac{k}{m}
      \left(\ell^{6\delta}\sqrt{q_m}+\frac{q_m}{D}\right)
 \lesssim_{\log} \ell+Q\ell^{-1/2+(13/2)\delta}.
$$

Elegir $\delta<\min(1/100,\epsilon/8)$ y absorber los logaritmos prueba (A).

**La estimación (4) de la nota anterior.**

Sea $R_k=\sqrt k+Q/D$. Para un $\nu$ fijo del intervalo abierto elegimos $\epsilon<(3-\nu)/2$. Se tiene

$$
\frac{\ell}{\sqrt k}=\ell^{1-\nu/2+o(1)},\qquad
 \frac{Q\ell^{-1/2+\epsilon}}{\sqrt k}=\ell^{(\nu-3)/2+\epsilon+o(1)} .
$$

Ambas razones tienden a cero. En particular (A) da $o(\sqrt k)$ para este signo. Para el otro, [\[4, (U1), (N)\]](OSBD_estimacion_4.md#eq-u1) dan

$$
\mathbb{E}(E_k-\kappa Q)_+\le\mathbb{E}(E_k-\kappa N)_++\kappa\mathbb{E}|N-Q|\lesssim_{\log} R_k.
$$

Se usa de nuevo la desigualdad triangular para obtener (A′). La absorción de $\ell^\epsilon$ usa estrictamente el margen hasta $3/4$ y no da constantes uniformes cuando $\nu$ tiende a tres.

**Ley puntual y convergencia en compactos.**

En unidades de Tracy–Widom,

$$
\frac{\sqrt k}{\sigma}=\frac{k^{1/6}}D,\qquad
   \frac{Q\ell^{-1/2+\epsilon}}{\sigma}
        =k^{2/3}\ell^{-2+\epsilon}
        =\ell^{-2(3-\nu)/3+\epsilon+o(1)}.
$$

La elección anterior también satisface $\epsilon<2(3-\nu)/3$ y $\ell=o(\sigma)$. Se sigue

$$
\frac{h_G(t,k)-g(t,k)+\kappa k^2/t}{\sqrt t\, k^{-1/6}}
              \ \Longrightarrow\ {\mathrm{TW}}_{\mathrm{GUE}}
                      \qquad (S\le G\le F)
$$

por la comparación de perfiles [\[M, Teo. 3.3\]](osbd_revised.md#theorem-3-3). Para cada rectángulo determinista de la malla de [\[K\]](OSBD_compactos_5_7.md) la misma prueba da la comparación en probabilidad con el libre. La diferencia entre el centro local y la corrección afín es $o(\sigma_n)$ por [\[K, (8)\]](OSBD_compactos_5_7.md#eq-8). La cota inferior de los conectores de [\[K\]](OSBD_compactos_5_7.md) ya vale hasta $a<3/4$ y la superaditividad con redondeo interior y exterior da ambas desigualdades. Esto demuestra (B) usando [\[K, §§3–6\]](OSBD_compactos_5_7.md#sec-3) y los resultados previos para $a\le 9/13$. En la transición $k=t^{9/13+o(1)}$, si $Q/\sigma$ queda acotado se usa [\[L, (G2)\]](OSBD_ley_critica_demostracion_completa.md#eq-g2). Si $Q/\sigma\to\infty$, la demostración de (A) vale sin cambios. Sólo se requiere $\sigma=O(Q)$ para localizar en (8), $n_0=o(k)$ y $m/n_0\to0$ con margen de potencia. El otro signo en esa transición es el de [\[K, §1\]](OSBD_compactos_5_7.md#sec-1). Una extracción de subsucesiones cubre el caso oscilante.

En particular, el límite en la topología uniforme sobre compactos es en ley en el entorno original. El centrado sin corregir diverge hacia $-\infty$ uniformemente en cada compacto para $9/13<a<3/4$. En la frontera $k\asymp t^{3/4}$, tanto $\sqrt k$ como $Q/D$ son de orden $\sigma$, incluso antes de la pérdida $\ell^\epsilon$. No se deduce que el centrado escrito sea suficiente allí.

<a id="insumos"></a>

## Insumos de las notas del proyecto

Las referencias identifican los resultados usados como lemas. No se presupone una estimación del ahorro colectivo en arcos largos. La nota no contiene una verificación independiente de los resultados de partida.

- **[\[M\]](osbd_revised.md)** *Near-axis fluctuations in one-sided ballistic deposition*. Manuscrito revisado. Representación gráfica, Teo. 3.3, Prop. 5.8, Lemas 7.1, 9.2, Prop. 12.4 y Lema 14.13. Para el acoplamiento del libre se usa la Prop. 14.14 como en [K].

- **[\[2\]](OSBD_conteo_geodesico_3_4.md)** *Las filas omitidas por la geodésica canónica de Poisson LPP*. 31 de octubre. §§1–6, en particular (1), (5), (6), (10).

- **[\[P\]](palm_fila_omitida.md)** *La ley de Palm de una fila omitida*, versión 3. Lemas 1 y 6. Se usa la caracterización con el último maximizador y el costo futuro desplazado en una unidad.

- **[\[C\]](OSBD_cierre_Palm_sin_logaritmo.md)** *OSBD. Cierre de la estimación de Palm*. Regularidad de incrementos y costos de reparación, §§2–4.

- **[\[U\]](OSBD_umbral_critico_y_omisiones.md)** *El umbral del centrado de Poisson en OSBD*. Flujo de pivotes, tubos irregulares, cirugía y cota de celda (S1).

- **[\[L\]](OSBD_ley_critica_demostracion_completa.md)** *La ley límite de OSBD en la ventana crítica*. Costos, pegado, continuación (P7) y desintegración de Mecke.

- **[\[S\]](OSBD_cotas_supercriticas.md)** *Cotas supercríticas para el defecto de OSBD*. Núcleo terminal (A4), huecos en (A2′) y test exterior.

- **[\[T\]](OSBD_tres_caminos_y_rango_supercritico.md)** *Tres caminos disjuntos y ley límite supercrítica en OSBD*. Lemas de localización, (B), (RG1), (CC1)–(CC2), (CT2), (RT1)–(RT2), (DG1)–(DG2), (AC), (MC) y separación simultánea por dos brazos.

- **[\[R\]](OSBD_separacion_D3_y_rango_147_211.md)** *Separación en el cruce maximizador y fluctuaciones supercríticas de OSBD*. Cociente (2), (MF1), (CU), (KB), (KC), (KE) y localización (SL2)–(SL4).

- **[\[4\]](OSBD_estimacion_4.md)** *Dos cotas para el defecto de OSBD*. Nota del 11 de diciembre. Se usan la prueba de (U1) y el cálculo de (U3) en el interior, la comparación de energías de la sección 2 y los argumentos de rejilla, FKG y listas de las secciones 4–6. Se sustituye aquí la cota basada en el déficit de la franja entera.

- **[\[K\]](OSBD_compactos_5_7.md)** *OSBD y la convergencia en compactos*. Nota del 11 de diciembre. Transferencia puntual al campo, en particular (7), (8) y (12).

**Dónde se necesitan los tres brazos.**

En las secciones 3 y 8 se toma como lema [T, (B)] en la siguiente forma. En una banda de $h$ filas, la probabilidad de que haya tres geodésicas libres disjuntas en marcas entre una entrada de ancho $\eta w_h$ y una ventana determinista de salida de radio $O_{\log}(w_h)$ está acotada por

$$
C\Lambda^{C_0}\eta^{1+\theta},\qquad
 \eta=\Lambda^{-K},\qquad 0<\theta<1/2,
$$

en el régimen de pendientes y alturas de (TR), también invirtiendo el sentido de la banda. Aquí $\eta^{3/2}h$ crece como potencia y $C_0$ es independiente de $K$. El exponente estrictamente mayor que uno permite sumar sobre las piezas de un borde y conservar una contracción. Se usa sólo el caso de déficit cero. La estimación de separación para dos cadenas de la sección 1 cumple otra función, pues en la sección 7 se necesita localizar un corte de un arco rival que puede tener déficit positivo.

**Cómo se combinan las dos notas del 11 de diciembre.**

De [4] se importa el control del exceso de $E_k$ y el del conteo $N$. El nuevo argumento controla la falta de $E_k$ respecto de $\kappa Q$. Para usar [K] se sustituye su cota puntual por (A′) en cada rectángulo de una malla finita fija. El control de los conectores de [K] permanece sin cambios. En particular la demostración no requiere sumar la probabilidad de fallo de (A′) sobre una malla que crezca con $n$.
