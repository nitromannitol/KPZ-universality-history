# De la respuesta a la separación por una evolución auxiliar

15 de diciembre de 2026, Santiago de Chile (UTC−3). Versión 1, propuesta para revisión independiente. BD bilateral clásico, Poisson ordinarios unitarios en la recta, retornos a los mismos relojes y ambas caras físicas de los saltos. El precio $r$ está en un compacto interior con margen. Sitios, listas y premios físicos enteros son deterministas como en [102](../../avances/102_respuesta.md) §1. Los errores son uniformes en esos datos y en $r$.

**Resultado propuesto.** Para los grupos completos de (743), las conclusiones (763) y (773) con tasa de potencia se obtienen sin [103], sin las cuatro inserciones para la respuesta en (760) y sin ampliar la prueba de frecuencia a ganadores de entradas artificialmente elevadas. Basta permitir en (727) saltos de hasta $2\lceil(\log n)^2\rceil$ sitios. La única marca impuesta que usaremos en el argumento de anillos es la de la separación. El precio de la nueva comparación será $e^{CL}$ con $L=\epsilon\log n$ y $\epsilon>0$ elegible al final. Diferenciamos este $L$ del umbral $L_0=(\log n)^3$ de (727).

Son antecedentes el retroceso de [085](../../avances/085_exterior.md) §5, la regla de copia en cuatro columnas de [103](../../avances/103_transferencia.md) §5 y el muestreo de [104](../../avances/104_marcadas.md) §§2–4 y [105](../../avances/105_anillos.md). La modificación central es evaluar la respuesta en una evolución de equilibrio auxiliar que avanza **a partir del perfil real del corte**. De ese modo el retroceso ordinario da un déficit pequeño en el perfil real con las listas futuras del mismo corte. El cambio de cuatro columnas que produce la separación se realiza después en la historia real, antes de ese corte. El crecimiento físico anterior que requiere este cambio se descarta sólo al estimar la masa. La densidad que se calcula a partir de (727) no consulta ese crecimiento.

## 1. Insumos de contacto

Tomamos (744), (746)–(747) y (750) de [102] §§1–3 y 5, la regla local [085] §§1 y 6 y la proposición 19 de los capítulos [11](../capitulos/11_contactos.md) y [12](../capitulos/12_activacion.md). El recorte del volumen, sin recortar aún los gradientes, es el de [104] §2. Contiene celdas completas de la escala superior de [100](../../avances/100_empalme.md) y su pérdida es $O(n^{-4})$ en masa absoluta para $\Pi$ y para la respuesta. Bastan (746), la coalescencia usada en (750), el cono para edades recientes y sitios lejanos y los momentos locales de los gradientes. Se conserva $n^{2/3}\le -u\le n^{D_0}$ y $|k|\le n^{D_0+2}$.

Usamos $u$ para el tiempo de ensayo, $h_i=h_i(u)$, $F,G$ las lecturas físicas terminales de los dos grupos y $P_i,Q_i$ sus continuaciones desde $i$ por el futuro estricto de $u$. Ponemos $j=k+1$. En
$$
       J_k=\{P_k,Q_j>-\infty,\ P_k+Q_j>P_j+Q_k\}
$$
sean $b_i=\max(P_i-P_k,Q_i-Q_j)$ e $\iota(i)=i+\mathbf1_{\{i>k\}}$. Para cualquier perfil $v$ escribimos
$$
 D(v)=\max_i(v_i+b_i)-v_k,\qquad
 D'(v)=\max_i(v_{\iota(i)}+b_i)-v_k .
$$
Se integra en $du$, se suma en $k$ y se toma esperanza con indicador $J_k$. Esa medida se denota $\Lambda$. Los dos déficits de $h$ cumplen (11.2)–(11.3) a peso uno, con pasado infinito. En particular, para $D^\circ$ cualquiera de los dos, $t\ge1$, $z,x\ge0$,
$$
 \begin{aligned}
    \Lambda(D^\circ(h)\le z)&\le C w(z+1),\\
    \Lambda(D^\circ(h)\le z,\ B_k^*(u-t)>x)
                  &\le C w(z+1) w(C(1+t))e^{-c x},\\
    \Lambda(D^\circ(h)\le z,\ E)
                  &\le C w(z+1) w(Ct)\sqrt{\delta}
                         \quad\text{si }\Pr(E\mid\mathcal F)\le\delta .
 \end{aligned}
 \tag{RC1}
$$
La segunda vale también con $t=0$. Se usó la envolvente $B_k^*$ de [085] §5 y $\log w(z)=o(z)$. En la última línea $\mathcal F$ contiene el pasado hasta $u-t$ y el futuro estricto desde $u$, dejando fresca la duración $t$.

Justificación de la versión estacionaria de (RC1). Para las dos primeras líneas iniciamos una recta en una fecha que tiende a $-\infty$ y usamos (3.3) de [03](../capitulos/03_equilibrio.md) §3 a toda fecha fija en una copia estacionaria acoplada. Basta convergencia en probabilidad de los gradientes en ventanas finitas en ambas fechas a la vez. Para el déficit la ventana del futuro es finita casi seguramente y para la envolvente con exceso estricto basta una ventana finita creciente. Con la holgura $z+1$, Fatou en sitios, fechas y muestras da las dos cotas, agotando por fin el horizonte. Para la tercera se repite [11] §5. En una clase de largo máximo de lista hacia $k$ en el último tramo con techo $a$ se tiene
$$
      D^\circ(h(u-t))\le z+C a+B_k^*(u-t)
$$
con las mismas listas del futuro estricto de $u$. Se usan techos $a=\lceil C_1t\rceil,2\lceil C_1t\rceil,\ldots$ y se paga condicionalmente $\sqrt\delta$ en la primera clase y $C\sqrt\delta e^{-c a}$ en las restantes por el cono. Para $b\le B_k^*(u-t)<b+1$ el coste del dato de los extremos es $\le C w(z+C a+b+2)e^{-c b}$ por la segunda cota con edad cero, estacionariedad e independencia del futuro. La suma da la última línea incluso para una elección con empates a partir de los extremos.

En particular, para $z\le C_0 t$ con $C_0$ fijo, en $D^\circ(h)\le z$ se puede pedir a coste integrado $\le C e^{-ct}$ que
$$
      B_k^*(u-t)\le t,\qquad h_k(u)-h_k(u-t)\le C_2t .
 \tag{RC2}
$$
El segundo control sale del primero y del largo máximo $\le C_1t$ hacia $k$. Todas las constantes de exponente pueden reducirse. $C_0$ se fija antes de tomar grande $t$.

## 2. Una evolución sin cambio de ley

Para cada ensayo se toma esperanza adicional sobre relojes independientes de duración $L\ge1$ que parten de $h$. Sea $g$ el perfil resultante. No hay que sortear un campo independiente para un continuo de ensayos. La esperanza es una función medible de $h$ y las listas, realizable con un mismo Poisson auxiliar. Los incrementos de $g$ tienen la ley estacionaria, independiente de $P,Q$. Se evalúa en $g$ la expresión $\Gamma_k$ de (554) para las clases de $P,Q-z$. Por invariancia a constantes aditivas, para cada $u,k,z$ deterministas
$$
        \mathbb E\mathbb E_{\rm aux}\Gamma_k(g;P,Q-z)
                =\mathbb E\Gamma_k(h;P,Q-z).
 \tag{RC3}
$$
No se cambia de ley después de condicionar en una oferta ganadora ni después de multiplicar por un observable del perfil real.

Sea $V(v)=1+\max_{k\le i\le k+3}|v_i-v_{i-1}|$. Una contribución exige $J_k$ y satisface
$$
      \Gamma_k(g)+|z-(Q_j-P_k)|+D'(g)\le C V(g).
$$
Se obtiene de (555) y la normalización del lado derecho de la interfaz en [085] §6. Por ello la integral en precio está acotada por $C V(g)^2$. Sumando por clases unitarias de $V(g)$ y aplicando (RC1) en el extremo de la losa auxiliar, el coste total es acotado y la parte con $V(g)>L$ cuesta $C e^{-cL}$. Los usos de (RC1) en ese extremo son válidos porque la historia real hasta $u$ seguida de los relojes auxiliares, con el futuro original a continuación, tiene a corte fijo la ley de una historia estacionaria y un futuro independiente. Las listas $P,Q$ conservan su ley en la misma edad $-u$. Para (RC2) y las estimaciones condicionales la losa auxiliar ocupa el papel de las últimas $L$ unidades antes del corte.

En $D'(g)\le CL$ sea $i_*$ el menor ganador ordinario de $\max_i(h_i+b_i)$. Dadas las dos caras exteriores a la losa auxiliar, $i_*$ está fijado. Si $i_*\le k$, $g_{\iota(i_*)}\ge h_{i_*}$ por monotonía. Si $i_*>k$ basta una marca en $i_*+1$ en esa losa, con fallo condicional $e^{-L}$. Aplicamos (RC1) y (RC2) al final de esa losa. Salvo coste integrado $Ce^{-cL}$ tenemos
$$
    D(h)\le D'(g)+g_k-h_k\le C_3 L,\qquad
    B_k^*(u)\le L
 \tag{RC4}
$$
donde la última envolvente es del perfil real. Incluir el factor $C L^2$ de la masa restringida en los fallos sólo cambia el exponente. En consecuencia podemos retener, con el mismo orden de pérdida en masa, las condiciones
$$
 \begin{gathered}
   V(g)\le L,\qquad V(h)\le C_4 L,\qquad
   F-P_k-h_k,\ G-Q_j-h_j\in[0,C_4L],\\
                       |z-X|\le C_4 L,\qquad X=G-F .
 \tag{RC5}
$$
En efecto $D(h)=\max(F-P_k,G-Q_j)-h_k$ y $X-(Q_j-P_k)$ es la diferencia de los dos déficits más $h_j-h_k$. El control de $V(h)$ usa la envolvente. $C_4$ es fijo e independiente del futuro parámetro $\epsilon$.

Esto usa un solo lado de la comparación de déficits. Para una misma altura sin losa auxiliar, de $D'(h)$ pequeño no se sigue determinísticamente que $D(h)$ sea pequeño. Una oferta ordinaria muy alejada podría mejorar por la diferencia en una arista lejana.


## 3. Densidad legible desde un registro

Sea $R_0=\lceil(\log n)^2\rceil$, $L_0=(\log n)^3$ y $1\le L\le\log n$. Denotamos por $g^0$ la evolución auxiliar limitando las listas usadas para llegar a cada sitio a largo $\le R_0$, incluidos los saltos laterales. La densidad nueva es
$$
 H_k^\sharp(u)=\mathbb E_{\rm aux}\int
  \Gamma_k(g^0;P,Q-z)\ \mathbf1_{\{ \text{(RC5) con }g^0\}}\,dz .
 \tag{RC6}
$$
Es $\le C L^2$. El cambio respecto del recorte con $g$ implica una lista auxiliar de largo $>R_0$ hacia una de las filas de las dos listas viables o una de sus vecinas a distancia cuatro, incluido el entorno de $k$. Sus cantidades esperadas son polinómicas en $n$ en el volumen por el cono de [001] §1. Dadas esas filas, el coste de una lista auxiliar tan larga por fila es $\le (CL)^{R_0}/R_0!$. Ambas integrales recortadas son $\le C L^2$ aun en fallo. El coste total tras integrar en el volumen es menor que cualquier potencia inversa de $n$. En particular para funciones $\phi$ de supremo y constante de Lipschitz $\le1$,
$$
 \begin{aligned}
 M&=\int_{\mathcal V}\mathbb E H_k^\sharp(u)\,du
                                      +O(e^{-cL}+n^{-4}),\\
 \int_{\mathbb R}\int_{-\infty}^0
    \phi((z+r)/\sqrt n)\mathbb E\sum_k\Gamma_k(h;P,Q-z)\,du\,dz
   &=\int_{\mathcal V}\mathbb E[H_k^\sharp(u)\phi(X/\sqrt n)]\,du
                          +O(e^{-cL}+n^{-4}+L/\sqrt n).
 \end{aligned}
 \tag{RC7}
$$
La integral en $\mathcal V$ incluye la suma en $k$. El test aleatorio sólo se introdujo tras (RC3) y los recortes, usando $|z-X|\le C_4L$.

**Lectura exacta.** En unidades físicas, los registros de (727) son $A^d_{i,m}=h_{i+m}+P_i^d-F_d$, $d=1,2$, $F_1=F,F_2=G,P^1=P,P^2=Q$. Se conocen tras recorte inferior a $-10L_0$, ahora para $|m|\le2R_0$. Primero se verifican los déficits centrales de (RC5) con $m=0$. Si pasan, los gradientes locales de $h$ se calculan en la primera lista por $A^1_{k,m}$ con $-1\le m\le3$. Si alguno está recortado, necesariamente falla $V(h)\le C_4L$ para $n$ grande. Escribimos $a=z-X$ e integramos en $|a|\le C_4L$. Las comparaciones $A^1_{i,0}$ con $A^2_{i,0}-a$ en $k,j$ deciden si la interfaz de los sitios viables está entre ellos. En cada comparación al menos un término es central. Se excluyen los precios de empate, de medida nula. Para decidir entre $P_k$ y $Q_j-z$ se comparan $A^1_{k,0}$ y $A^2_{j,-1}-a$.

Sea $K^0(y,x)$ el máximo físico en los relojes auxiliares con largo limitado como antes, $-\infty$ en vacío. Restando $F$ a todas las ofertas, la expresión que entra en el máximo de (554) en la fila $i$ se obtiene según su lado como
$$
 \begin{cases}
    \displaystyle\max_m\{A^1_{i,m}+K^0(i+m,i)\},& i\le k,\\
    \displaystyle\max_m\{A^2_{i,m}-a+K^0(i+m,i+1)\},&i\ge j .
 \end{cases}
$$
Basta $|m|\le2R_0$ por los pasos unitarios. En las ofertas locales con los mismos precios $P_k,Q_j-z$ y otra altura a distancia a lo sumo tres, se sustituye el sitio final auxiliar por el correspondiente. Así se leen también las alturas auxiliares locales relativas a $F-P_k$ y $V(g^0)$. El coste de una contribución que empleó un registro recortado es a lo sumo $-10L_0+R_0+C_4L+1$. En cambio por espera y por los controles centrales reales todas las ofertas locales requeridas y las dos centrales son $\ge-C_5L$. Al omitir una central queda la otra. Los máximos no cambian si se descartan los registros en el piso. Se puede hacer esa operación para evitar introducir artificialmente filas sin acceso. Integrar en $a$ y promediar la ley auxiliar preserva la igualdad por traslación de los registros. La densidad de separación $\Pi$ se sigue calculando como en [104] §1.1 y sólo usa las consultas ordinarias y las de salto unitario.

**Margen del salto.** Indico exactamente la extensión necesaria de [100] y [101](../../avances/101_exteriores.md). Las celdas empleadas en [105] están entre los índices $N/4,N/3$, $N=\log_2 n$. En (728), para madre de edad $S$ e hija de razón $\rho$ se tiene $\rho S\ge c n^{1/4}$. El coste adicional de dividir la trayectoria al salto artificial es
$$
    C R_0(B_S^{-1}+\rho^{-\theta}/B_S^2)
         \le C R_0 \rho^\theta(\rho S)^{-\theta}
         =o(\rho^\theta)
$$
por (654). Se conservan (728), (729) y el reajuste del prefijo. Los cruces entre las zonas interior y exterior de la demostración de (728) se hacen en los dos segmentos ordinarios a los lados del corte. Las puertas conservan sus trayectorias ordinarias y el salto queda en la losa media. Para (733) los dos lados del salto cuentan en el diámetro. La prueba de evitación del inciso 2 de [100] §2 admite ese mismo salto tras la modificación siguiente. En [101] §4 el número de posiciones de una discontinuidad en una lista de $m$ marcas y sus desplazamientos se acota por $(4R_0+1)(m+1)$ en vez de $9(m+1)$. Se amplía el cono determinista en $2R_0+2$ filas y se paga a lo sumo $2R_0(\log n)^2=o(B_S)$ por los gradientes del tramo omitido. El fallo del control de gradientes sigue siendo menor que toda potencia por la misma unión y Mecke. Esto preserva (736) y los márgenes del intercambio, que es simultáneo en todos los saltos mencionados. El criterio de intercambio de [100] §3 usa la **misma** magnitud de salto en ambas muestras. No hay una unión final de errores por sus posibles magnitudes.

## 4. Una palabra de cuatro columnas

Trabajamos en el fondo ordinario sin relojes auxiliares explícitos. Llamamos bueno a un par $k,u$ si $h_k(u)-h_k(u-L)\le C_6 L$, con $C_6$ de (RC2). En $H_k^\sharp>0$ se tiene $J_k$, los controles reales de (RC5) y por tanto $D(h)\le2 C_4L$. Por (RC2),
$$
       \int_{\mathcal V}\mathbb E[H_k^\sharp\mathbf1_{\rm malo}]\,du
                                                \le C e^{-cL}.
 \tag{RC8}
$$
El filtro de crecimiento no figura en (RC6). Esta separación entre las dos medidas evita pedir a los registros que vean el pasado anterior al corte.

En un par bueno con $H_k^\sharp>0$ hay un entero $D_*$ tal que
$$
               P_j-P_k\le D_*<Q_j-Q_k,\qquad |D_*|\le C_7 L .
$$
En efecto $J_k$ da la desigualdad estricta entre los extremos, enteros si son finitos. El primero es $\le h_k-h_j+C_4L$ y el segundo $\ge h_k-h_j-C_4L$ por los déficits de (RC5). Se elige el entero admisible más próximo a cero. Se admiten extremos infinitos.

Reemplazamos por Poisson fresco las cuatro columnas $k-1,k,j,j+1$ de $(u-L,u]$. Pedimos silencio en las dos exteriores. En las dos centrales dividimos en cuatro intervalos iguales y sólo admitimos estas marcas.

1. $\lceil C_8 L\rceil$ marcas en $k$.
2. Una en $j$.
3. Si $D_*\ge0$, ninguna. Si $D_*<0$, dos en $j$ en la primera mitad y una en $k$ en la segunda.
4. $|D_*|$ en $k$ si $D_*\ge0$, en $j$ si $D_*<0$.

Al acabar el primer intervalo $k$ supera $h_k(u)+ (4C_4+10)L$ por (RC8) en su parte buena y la elección de $C_8$. Las dos vecinas exteriores y el $j$ inicial quedan por debajo de esa altura en más de dos unidades por (RC5) y monotonía en tiempo del perfil anterior. La marca del segundo intervalo copia estrictamente desde $k$. En el tercer intervalo del caso negativo las dos permanencias de $j$ dan dos de ventaja y $k$ copia estrictamente desde $j$. El último intervalo eleva la columna indicada por permanencias y deja $h'_k-h'_j=D_*$. En particular ambas alturas superan las antiguas en más que sus déficits. Las alturas distintas de $k,j$ no pueden aumentar respecto de las originales. Una ruta que efectivamente sale de las columnas activas hacia el exterior requeriría una llegada en una columna silenciosa. Las rutas que terminan fuera sin usar las nuevas marcas ya eran posibles.

Así ganan las filas $k,j$ en los problemas primero y segundo. En el primero se admite un empate entre ellas que se resuelve por el mínimo, en el segundo $j$ vence estrictamente. La separación efectiva de los dos ganadores mínimos es la copia del segundo intervalo si $D_*\ge0$ y la del tercero en el otro caso, siempre con fila inferior posterior $k$. Los prefijos hasta el predecesor común coinciden por consistencia. Después de la copia elegida siguen en columnas distintas hasta $u$ y las continuaciones no pueden encontrarse por $J_k$ y el intercambio de sus sufijos. Esta construcción no necesita que las alturas originales hayan estado quietas en $(u-L,u]$.

Para cada realización vieja satisfactoria la probabilidad condicional de esta palabra es $\ge e^{-C_9 L}$. Basta la fórmula de Poisson en los subintervalos de longitud $\ge L/8$ con cantidades $\le C L$ y silencios. Al resorteo **sin** imponer la palabra para el par fijo le corresponde la ley ordinaria. No se atribuye esa ley a la submuestra que pasó la prueba.


## 5. Un solo coste exponencial en la comparación de masas

Definimos $\mathsf P$ como en (757) y $\mathsf M$ con $\Pi+H^\sharp$ en vez de $\Pi+H^\flat$. Sea $\mathsf M_g$ la submedida con densidad $\Pi+H^\sharp\mathbf1_{\rm bueno}$. Se mantienen los estados, los exteriores y las proyecciones $p_C,m_C$ de (758). Denotamos por $m_{g,C}$ la proyección de $\mathsf M_g$. Por (RC7)–(RC8),
$$
 \mathsf P(1)=1+O(n^{-4}),\quad
 \mathsf M(1)=1+M+O(e^{-cL}+n^{-4})\asymp1,\quad
 (\mathsf M-\mathsf M_g)(1)\le C e^{-cL}.
 \tag{RC9}
$$

**Proyección a una celda.** Tomemos una celda $C$ de las escalas usadas, fijemos su exterior y apliquemos el resorteo de §4 en cada ensayo de $C$. La intervención queda en su recinto por los márgenes polinómicos de (723) y $L\le\log n$. A $k,u$ fijos, la nueva muestra ordinaria sigue teniendo la ley condicional correcta. Por la palabra y $H^\sharp\le C L^2$, el aporte bueno de la respuesta a $m_{g,C}$ está acotado por
$$
     C L^2 e^{C_9 L}
       \int_C\Pr\{\text{separación en arista }k
                          \text{ y en }[u-L,u]\mid\mathcal O_C\}\,du.
$$
La integral se hace en una única ley condicional. Por unicidad de la separación, en cada realización se admite una arista y un conjunto de fechas de medida $\le L$. La separación de la imagen podría estar fuera de la celda. La cuenta sólo usa la longitud del conjunto de fechas. Así por (759) y la parte de $\Pi$,
$$
              m_{g,C}\le 1+C L^3e^{C_9 L}\le e^{C_{10}L}.
 \tag{RC10}
$$
No se requiere una dominación uniforme por $p_C$ fuera de celdas admisibles.

**Frecuencia.** En la medida $\mathsf P$ el fallo de (761) cuesta $C n^{-\kappa_F}$ por Mecke y (736). Para la parte buena adicional de $\mathsf M_g$ se hace la misma cuenta de (RC10) **en todo el volumen de una vez**, ahora sin condicionar. El fallo de frecuencia del ensayo se conserva al cambiar esas cuatro columnas porque cada exterior queda intacto. La separación de la imagen está en su arista y dista del corte a lo sumo $L\le\log n$ en tiempo. Es por tanto una de las ubicaciones incluidas al comprobar (736) con $A=2$. Reteniendo el fallo ordinario simultáneo de (736) en la imagen y usando otra vez la longitud $\le L$ se obtiene
$$
     \mathsf M_g\{\text{fallo de frecuencia}\}
                          \le C e^{C_{10}L} n^{-\kappa_F}.
 \tag{RC11}
$$
Se ha absorbido el coste polinómico en $L$ aumentando $C_{10}$. La ley ordinaria fuera de la intervención no se condiciona en las dos listas de ganadores.

**Proyección al índice medio.** Sea $J=j_+-j_-$ el número de descensos, $b_0=\lfloor J/2\rfloor$, $p_*>0$ el piso de (759) en celdas admisibles. Ponemos $A_n=e^{C_{10}L}/p_*$ y a ese índice usamos $f_D=\min(A_n,m_D/p_D)$ para $p_D>0$, cero en los demás estados. Al parar en el primer índice admisible desde $b_0$ se tiene $m_{g,C}\le A_n p_C$ por (RC10). Los sucesos de parada son disjuntos y medibles en los respectivos estados. Proyectando al índice medio obtenemos la sustitución de (762),
$$
    \sum_D\int (m_D-f_Dp_D)\,d\mathbb P_{\mathcal O_D}
           \le C(e^{-cL}+e^{C_{10}L}n^{-\kappa_F}).
 \tag{RC12}
$$
En efecto el integrando es $(m_D-A_np_D)^+$ incluso si $p_D=0$. La contribución que no para de la medida buena queda bajo (RC11) porque falta una fracción fija de escalas admisibles. El resto se paga por (RC8), sin multiplicarlo por $A_n$. Este es el único punto donde se retira la parte mala del crecimiento. El $f_D$ final usa la densidad **completa** de (RC6) y (RC9).

## 6. Comparar los registros

Conservamos el acoplamiento sólo de $\mathsf P^\circ$ de [105] §§2–4. Las subtransiciones en el inicio y en cada descenso se definen mediante $\Pi$, la densidad de separación por una marca, y el piso $p_*$. Para las pruebas de anillo $F_{\ge h}$ la cota condicional usada en (766)–(767) es sólo
$$
                       p_C(F_{\ge h})\le C_A 2^{-Ah}.
$$
Es la primera parte de (765) para todo $A$ fijo. Se usa Mecke para $\Pi$, el hecho de que las pruebas reforzadas se conservan con las constantes originales al quitar una marca y la suma sobre descendientes posibles de (724). Todos esos argumentos son de la separación y no cambian aquí. En el suceso compartido se usa ahora la igualdad ampliada de los registros de §3, que también determina $\Pi$. En particular (769) da fallo $\le C n^{-\kappa_P}$ de llegar al índice medio con un intento activo de edad $\ge J/8$, para algún $\kappa_P>0$ independiente de $L$.

Para $m_C$ basta la siguiente cota más débil que (765). Sólo se usa en la pieza **final** de una comparación de edad $h\ge J/8$ comenzada en la madre $C$:
$$
                        m_C(F_h)\le C_A n^3 2^{-Ah}.
 \tag{RC13}
$$
En efecto para un par fijado, la pieza final tiene fechas deterministas y usa sólo el radio dos de la madre en su interior. Dado el exterior de la madre sus pruebas ordinarias fallan con probabilidad $\le C_A2^{-Ah}$ por [105] §2.1, a escala determinista. El peso por par está acotado por $2+C L^2$. La suma por filas e integral en fechas de la madre cuesta $\le C S B_S^2$ y $S\le n^{1/3}$, de modo que el factor $n^3$ sobra. Incluso se podría pagar otra unión polinómica sobre los descendientes. Esta cuenta no exige conservar esas pruebas en la imagen del resorteo de §4.

Una vez llegado con esa edad $h$, en una completación común que pase la pieza final se tienen las igualdades de registros en la primera hija compartida. Por §3 coinciden entonces las densidades integradas en el par, sin volver a sortear perfiles auxiliares distintos en cada muestra. En (770) las diferencias se estiman por
$$
       |f_1-f_2|\le(1+A_n)\sum_{i=1,2}\frac{m_i(F_h)}{p_i}.
$$
Al integrar desde cada inicio posible la subley de estados que llegan activos está dominada por la transición verdadera de separación desde su madre. El cociente $p_i$ se cancela con el peso $p_i/p_C$ en esa transición. Los numeradores se suman e integran en la madre por la torre, a coste (RC13) y $p_C\ge p_*$. En el resto de historias se paga sólo $A_n$ y el fallo de (769). Por lo tanto
$$
       \mathbb E|f_1-f_2|
        \le C A_n n^{-\kappa_P}
               +C_A J(1+A_n)n^3 2^{-A J/8}/p_* .
 \tag{RC14}
$$
Tanto en (RC13) como en esta integración sigue valiendo la restricción de [105] §3.1 de calcular los fallos marginales desde la madre sin imponer que el intento haya tenido éxito antes.

**Orden de constantes.** Fijamos los parámetros ordinarios para (736), el acoplamiento y (769), y las constantes universales de §§1–5. Fijamos $0<\epsilon<1$ con $C_{10}\epsilon<\min(\kappa_F,\kappa_P)/4$ y tomamos $L=\epsilon\log n$. En (RC14) elegimos $A$ grande por $J\ge(\log_2 n)/13$ a $n$ grande. El segundo término se absorbe aun multiplicado por $A_n$. Los restos de (RC7), (RC12), (RC14) son todos $O(n^{-\kappa})$ para algún $\kappa>0$ uniforme. En particular la pérdida $e^{-cL}$ se mantuvo fuera de los términos multiplicados por $A_n$.

El final de [105] §5, Jensen en (RC14) y proyección de (RC12), da las dos partes de (763) con la razón exacta $\lambda=\mathsf M(1)/\mathsf P(1)$ de la nueva densidad. La primera y (RC9) implican (772) por la comparación entre pares de distancias diádicas. Para la segunda, en el test de [106](../../avances/106_compresibilidad.md) §2 se aplica el mismo borrado de la losa de la celda mayor, posible porque el volumen es polinómico y $\Pi+H^\sharp\le2+C L^2$. Para $\mathsf P$ se conserva la única inserción de separación, de efecto $O(\log n)$ salvo masa $O(n^{-4})$. Así la segunda de (763) implica (774) con $H^\sharp$ y un exponente tal vez menor. Sustituyendo (RC7) en (747) resulta (773). Se puede aplicar la comparación gaussiana de [paisaje_adaptado](paisaje_adaptado.md) §8. No se alteró la ley de las dos lecturas $X,Y$ en ninguno de esos pasos.

