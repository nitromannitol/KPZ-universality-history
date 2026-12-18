# Revisión adversarial de [405] y de su balance racional

**Dictamen favorable.** La estimación de potencia $79/34$ con pérdida arbitraria, la cota uniforme de $T$ para los intervalos deterministas indicados y las consecuencias de §5 se deducen de las entradas citadas. No encuentro una brecha que requiera modificar el argumento ni el programa. El cálculo deja abierta la igualdad para los centros de tres correcciones y el término total de orden $5/2$.

Trabajé sobre [405](405_tres_correcciones_hasta_orden_79_sobre_34.md) `a3b76872b2ca21775b9af6df44de064b62838e9b7240276a8bd6994c8c287a15` y [balance_405.py](balance_405.py) `1725834542b186965ef80e048c5746f06d5d5db6a5c33b36655bd2eadf4193a5`. Las huellas son SHA-256. Más abajo uso sus primeros 16 caracteres para las entradas. Tomé los lemas anteriores como insumos, revisando su alcance y los cambios necesarios para la aplicación. Rehice el balance desde los productos y contrasté el resultado con el texto y el programa.

## 1. Raíz, signo y esquinas

La ley es la de los $M=\lceil\ell^{120}\rceil$ relojes independientes ordinarios de tasa uno durante $M\ell$. El intervalo $U$ tiene $\lceil\ell^{60}\rceil$ filas y márgenes al menos $M/5$, así que un bloque interior de $R_*$ filas hereda esos márgenes con cualquiera de los redondeos centrales. La anulación conjunta de [117] hace exactas las identidades de costos en cada realización. El cambio frente al piso individual de [259] en las medias de [265] es menor que toda potencia. Por ejemplo, la falla de viabilidad completa tiene probabilidad a lo sumo $M e^{-\ell}$ por los $M$ intervalos sucesivos de duración $\ell$, y el total de marcas tiene momentos polinómicos de cada orden fijo.

Poniendo $F(P)=D_P-\sum_{i\in P}c_i+\sum_{i,i+1\in P} Z_i$, para un padre de hijos $A,J$ y $r=\max A$ se tiene
$$
 F(P)=F(A)+F(J)-\{\delta(A,J)-Z_r\}.
$$
Es crucial que baste acotar el módulo de la **media** del corchete. En particular no se usa $\mathbb E|\delta|$ para los grupos separados. Las alturas $H_0,R_{\rm alto}$ tienen exponentes $9/34,42/17$. Todos los cocientes para las particiones son enteros por diadicidad. El árbol tiene $R_*/H$ padres por nivel. Las dos igualdades de exponentes para las hojas de [370, (4)] y la calibración de [340, (3)] son
$$
 -5/2+(2/3)(9/34)=-79/34,\qquad
 -3/2-(42/17)/3=-79/34.
$$
La segunda entrada admite, por ejemplo, cota inferior de altura $\ell^2$ y superior $\ell^3$. No exige identificar las medias de bloques distintos. La cuenta dentro de cada bloque alto incluye $R_{\rm alto}-1$ parejas. Al usar una media de pareja por fila sólo falta $1/R_{\rm alto}$ de esa media, con costo relativo $O(\ell^{-73/34})$ respecto de $\ell^{-79/34}$.

En [129, (3)] las tres interacciones separadas llevan $+,+,-$ y la esquina lleva $+$. La razón de $\ell^{-5/2}l^{5/3}$ a $P_H$ tiene potencia cero. Para $x\le0$ [400, (3)] da para el otro precio $\Gamma-1-x/3\le-9/34$. Ahí [370] admite todo conjunto previo determinista, incluso con filas intermedias. Para $x>0$ se paga $|\mathbb E Z_r|$ con potencia relativa a lo sumo $-23/34$. Al ordenar la punta izquierda en sentido creciente y la derecha en sentido decreciente, cada condición previa de la esquina consta de dos intervalos **exteriores**. Por eso sirven [252, (2)] y [403, (2)]. El primer uso llega a $H=\ell^{2-1/100}$. En el segundo queda margen $483/17000$ entre $2+2\rho/3-\eta$ y $42/17$. Los otros dos precios relativos, tomando el extremo izquierdo de cada tramo positivo, son $-5733/8500$ y $-699/4250$. No hay selección aleatoria de las condiciones previas.

## 2. Geometría y márgenes de los lemas

Para cada padre $x\in(-25/34,25/17]$. Se tiene $y\le x$ y $l\le H/16$, incluso al aproximarse al extremo inferior, donde no hay margen de potencia entre $H$ y $\ell^{1+y}$. Los factores $1/16$ y $1/4$ bastan para el hueco y sus dos bandas. En todas las ramas se conservan los dos márgenes macroscópicos, las distancias a los extremos lejanos $\le 2H$ y $\ell^{c_1}\le m\le H/4$ para algún $c_1>0$ uniforme.

* **Baja.** Hasta $-4/11$ rigen [152], [136] y [348, §5] con cargos nulos. Para todo $x\le0$ el mínimo de $3(1+Y)-(1+x)$ es $9/17$, estrictamente mayor que $1/2$. Por tanto aun con partes enteras se dispone de $m^3/H\ge\ell^{1/2}$ para $\ell$ grande. Este es el margen necesario para [339, §2] al retirar también filas al final de $J$.
* **Etapas.** De [374, (2)] se necesita la identidad telescópica. Los intervalos de validez de los precios se prueban de nuevo. La suma de longitudes retiradas antes del paso $j$ es $R_j-l$, y el hueco es $R_j$ o $R_j+l$. Así $f-\max A_j\le2R_j$ para ambas geometrías. La última longitud está en $(\ell^{1+Y_*}/32,\ell^{1+Y_*}/16]$, pues $Y_*-y\ge371/3400$. La suma total es menor que el doble de esa longitud y $x-Y_*\ge1/200$. Quedan grupos de al menos $H/4$ y la última banda cumple la escala declarada. Hay $O(\log\ell)$ diferencias. Los errores de redondeo dan factores acotados uniformes también para $2^j l$.
* **Altas.** Se tiene $y+\lambda_*\ge1/170$ y $x-y-\lambda_*\ge108/425$, incluidos ambos valores en $2/5$. Por tanto $R\ge\ell$ para $\ell$ grande, $R=o(H)$ y se pueden usar el hueco original para la resta y el ensanchado para el último término. El ahorro $b_0/b$ se cobra sólo en la resta. En ese término $m$ se calcula con $l$ y no con $R$.

Antes de $\xi,\theta$ obtuve en todos los usos con malla
$$
 \min(1+Y)=9/34,\quad \min a_d=0,\quad
 \min[D-\max(1/2,p)]=3/34,\quad \max z=-1/51.
$$
En los usos de $e$ el margen mínimo de $\sigma-1/10$ sobre $\max(1/2,p)$ es $7/170$ y $\max z_e=-69/170$. Donde se requiere tope $B$ con ambos pasos, el margen de $\min(D,\sigma-1/10)$ sobre $\max(1/2,2p)$ es también $7/170$, y $6/5-(1+Y)\ge41/200$. La baja sin $e$ sólo necesita el margen de $d$ con $p=0$. Para las altas $B=o(s_M)$ holgadamente, pues $s_M\asymp\ell^{81/2}$, y la inversión trabaja con $2b$. No se exige allí ni $B\ll d$ ni $m\le\ell^{6/5}$. En la resta sin malla $\sigma-p\ge5/17$.

## 3. Selección, soporte y reemplazo de la duración

**Extensión de [389].** Para $0<x\le3/10$ los exponentes de $H$ y $m$ están en los rangos originales, ya que $1+y\ge12/17$ y $R_j\le\ell$. En particular [389, §4] cubre las primeras retiradas aunque $R_j<\ell^{18/25}$, mediante la duración local que sustituye el argumento de [379, §2]. El cargo común de $A^+,A^-$ puede ser el de $A^-$, pues $R_jv_2=O(1)$ y la pérdida en [138, (1)] puede tomarse menor que $\xi$. Esto sigue sirviendo en la orientación recíproca.

Para $-4/11\le x\le0$ las potencias mínimas son $7/11>63/100$ para $H$ y $456/935>12/25$ para $m,R_j$. En la cara hasta un nodo del corredor, [138, (1)] cuesta menos que $\ell^{9/20}$. Para $h\ge\ell^{1/30}$ este presupuesto es $o(s_h)$, y el cambio de pendiente de la cara cuesta $O(Kw_h(h/M)^{1/3})$ en duración, con $K$ polilogarítmico. Por [08, (2)] se tienen las duraciones usadas en [389, §2]. Imponer todas las visitas de la punta entre sus cortes cuesta $\le\ell^\xi$ por [138, (1)] con menor pérdida, uniformemente en los cortes necesarios.

Para $i$ a distancia mayor que $\ell^{1/20}$ de $\max A^-$ la banda de radio $\lfloor\min(i-\max A^-,f-i)/20\rfloor$ es libre, interior y tiene radio al menos $\ell^{1/30}$. En la otra parte la banda de nueve radios con $r=\lfloor R_j/40\rfloor$ puede intersectar $A^-$. Entre los extremos propios se puede imponer todo, luego el déficit local del óptimo restringido es $\le\ell^{1/10}$ por [138, (1)]. Es admisible en [341, (2)]. La lista en la raíz reducida con copia se obtiene a presupuesto $K s_H$ usando [119, (3)] a ancho $w_H\ell^\zeta$, con $\zeta>0$ pequeño. La subdivisión da a pérdidas arbitrarias $(H/r)^{2/3}$ pares por fila, con los centros y anchos requeridos en [08, (6)] o [341, (2)]. La lista sólo usa la caja nueva. Se retiran las buenas geometrías antes de multiplicar por el precio de la banda antigua. El paso desde un par a los nodos cuesta $O(K)$ ventanas de ancho $w_{R_j}$ por $f-\max A_j\le 2R_j$ y la duración simultánea. La suma de $r^{-2/3}$ de la parte libre es $O(R_j^{1/3})$. La parte restante agrega un factor relativo a lo sumo $C\ell^{1/20+4/10}/R_j=O(\ell^{-3/100})$. Se recupera
$$
 \mathbb E N_{R_j}\le C_\alpha\ell^\alpha q_H(R_j/H)^{1/3}.
$$

**Suma simple.** Con $R=R_j$, $\vartheta=b_0/b$ y $F_1=\vartheta T_d d/s_m$, en [389, (4)] se puede usar [346, (6)] a ambas escalas $H,R$ porque $m\le R\le H$. El parámetro de altura de [338, §1] sólo regula la longitud de la suma. La diferencia de desplazamientos proyectada a $b_0$ conserva la constancia en las brechas y la invariancia en la fibra. La igualdad de cargos garantiza que sin cambio no hay peso diferencial. Con la cota simultánea en segmentos, el costo de la suma simple seleccionada es a pérdidas arbitrarias el menor de
$$
 F_1+T_d^2,\quad N_R\{F_1(R/H)^{1/3}+T_d^2(R/H)^{2/3}\}.
$$
Al tomar media se obtiene $F_1\min(1,q_H(R/H)^{2/3})+T_d^2 Q_H$, usando $q_H R/H=R/\ell\le Q_H$. Esto explica (5), incluido el $2Y$ y el signo de $p$. En las sumas simples directas rigen [348, (7)] abajo y [156, (1)] o [340, (4)] arriba, con [346, (6)] en lugar del precio anterior de [338]. El pago en la entrada de [248] verifica las dos invariancias a tope $2b$.

Para el residuo en las etapas se retiran $p_0=\max J-f+m$ filas al calcular el selector. El test truncado lee hasta $f$ y desde $\max J+m+1$. Si $x\le0$, todo indicador con signo de sus niveles tiene soporte de probabilidad $\le C_\alpha\ell^\alpha q_H$ por la cuenta de $N_R$. En [372, (3)] se integra el factor $P$ del primer término y se usa esa cota común sólo en $Z_H(P)$ del segundo. Así se conserva (5) y se gana el factor de soporte en $T_d(d/s_m)q_H/s_H$. El término cuadrático admite prescindir de él. Para las sumas directas sirven [372, (4)] y [390, §2] con la selección de [348, §5]. En $x\le-1/2$ se puede elegir el segundo argumento de [390, (3)]. Para $-1/2\le x\le0$ vale $(\ell^{1/4}/H)^{2/3}\le1$. En todos los casos los intervalos de la derecha tienen tamaño comparable a $H$, lo que permite sustituirlo en las cotas a costo constante. Los sucesos de buena geometría y el conteo de ventanas no se introducen en el test.

**Duración.** En el primer orden se extrae la duración con la suma original, antes de elegir el selector del residuo. Puede entonces usarse el selector propio de cada orientación en [404, (1)] si $x\le0$, [391, (1)] en etapas positivas y su alejada, y [402, (1)] en la alejada alta. En las restas de etapas se hace dos veces, sin ahorro de amplitud. El factor $Q_H$ en los términos de $e$ en (6) lo aporta [404] cuando hace falta. El factor de la duración es $O(\ell^{-2}w_H)=O(q_H H^{-1/3})$. Desde el segundo orden [156, (7)] da $W_HT_d^{j-1}\le W_HT_d$. Los usos con alturas pequeñas y grandes se conservan por [348, §5] y [340, §4]. La sustitución se necesita precisamente entre los ceros $-8/17$ y $16/17$ de las dos ramas de $w$.

**Resta alta.** [401, (2)] da el factor $\vartheta$ en todos los precios de (7), incluida la duración, sin mejorar adicionalmente la suma simple. Para (8) se necesita sólo el tramo de [373] previo a la inversión. La contracción al recortar ambos pagos y al propagarlos da $\|g^+-g^-\|_\infty\le b_0$. En cortes relevantes los minimizadores de la propagación modificada tienen costo libre local a lo sumo $2b$ y por tanto están en el corredor $50B$ de la entrada. La igualdad con los costos reales se justifica por [248, (3)] y [340, §4], también para el minimizador real cuyo déficit local podría llegar a $B$. En la diferencia de interacciones queda $2(\Phi(C_f-g^-)-\Phi(C_f-g^+))$, de módulo a lo sumo $2b_0$. Para ser no nula requiere la disjunción a derecha. En [126, §2] se recupera el cargo de $J$ tras $f+m$ antes de invocar [119, (2)] con presupuesto $20b$. El producto cuesta $O(K b_0 b/s_m)$ y no intervienen $d,e$ ni una desigualdad $T_d\le1$. La excepción se integra en la ley original. La regularidad con el centro físico de [340, (1)] se apoya en [115], sin usar (1) de [405].

## 4. Las 27 potencias

Ejecuté `python3 -B avances/balance_405.py`. Además hice una cuenta separada con fracciones exactas, sin importar las funciones del programa al construir los precios. Para reproducirla, sean $h=1+x$, $a=1+Y$, $s=1/2+h/3$, $t=1/2+a/3$, $P=h-q$. Son las potencias de $H,m,s_H,s_m,P_H$. Tomé las siguientes potencias directamente de los factores de los lemas,
$$
 L=2p+2u-t,\quad W=x+u-h/3+p-s,\quad
 D=t+(P-L+g_*)/4,\quad D'=t-1/10,\quad
 z=p+s-2D,\quad z'=s-2D'.
$$
En particular $D$ se obtiene igualando $L-g_*+4(D-t)$ a $P$. Usé $-g_*=\max(0,\log_\ell(R/\ell)/2)-p$ en las restas, sin las constantes de redondeo. En las demás usé cero. En (8) basta $L-g_*-P$. Para los otros casos la lista de precios relativos se reconstruye así.

* Malla y vecino dan $L-g_*-P$ más cada uno de $4(D-t),p-D,64z$.
* La suma simple da $x+z+D-t-P$ más $u-2h/3$ o $-s$. En la primera elección, para etapas se sustituye $u$ por $-p+\min(0,x+2(a-h)/3)$. En la segunda se añaden las potencias de soporte en los rangos de uso. Desde orden dos se usa $2z$ en lugar de $z+D-t$, sin cambios en $u$ ni soporte.
* En (7) se usa $x+z-g_*-P$ más $-2h/3$ o $-s$, y $W-g_*-P$. En las restantes geometrías la duración directa cuesta $W-P$ y la de órdenes superiores en (6) cuesta $W+z-P$.
* Los nueve precios simples de (6) tienen base $x-h/3-P$. Los primeros seis añaden $p-t$ más, respectivamente,
$$
 u+4(D-t),\quad u+4(D'-t),\quad z+D-t,\quad 2z,\quad
 u+z'+D'-t,\quad u+2z'.
$$
Los restantes añaden $z'+x-2h/3$, $z'+x-s$, $x-h/3-s$.

Maximicé también en los polígonos de etapas sin presuponer la monotonía en $Y$. Sus lados oblicuos son $Y=3(x-\Gamma)/5$ y, para $x\le0$, $Y=x-1/200$. Añadí la recta $x+2Y=0$. En la parte positiva aparecen entonces tanto $x=50/187$ en el lado inferior como $x=1/100$ en el superior. Este último no hace falta en el programa porque la pendiente total en $Y$ de la potencia de (5) es a lo sumo $-3/4+2/3=-1/12$ y los demás precios tampoco crecen. La altura sin malla empieza en $23/17$, donde $L-g_*-P=0$ con $\lambda_*=1/5$. En las otras geometrías basta subdividir en los cambios de regla de retirada, de soporte y de duración. Ensayé ambos lados de cada empalme.

Las 472 evaluaciones en 34 combinaciones de geometría y vértice coincidieron con `bounds` y los máximos coincidieron tanto con `maxima()` como con las 27 filas de la tabla. En orden de aparición, incluyendo $z$ como primera fila, obtuve

| Filas | Máximos |
|---|---|
| 1–4 | $-1/51,\ 0,\ 0,\ -262/255$ |
| 5–8 | $-1/330,\ -1/34,\ -7/40800,\ -1/120$ |
| 9–12 | $0,\ 0,\ -1/34,\ -2/51$ |
| 13–16 | $-7/1020,\ -37/850,\ -47/1275,\ 0$ |
| 17–21 | $0,\ -19/102,\ -2/15,\ -37/255,\ -4/85$ |
| 22–27 | $-4/17,\ -24/85,\ -158/255,\ -7/85,\ -83/510,\ -3/17$ |

El margen negativo más estrecho está en la alejada de las etapas en $x=3/10$. En la etapa inicial de $x=0$ se tiene $y=-3\Gamma/5$, $a_d=3\Gamma/10$, $D=5/6-\Gamma/2$. Vecino y $J_2$ dan ambos $17\Gamma/10-5/6=0$. Es un límite de estos precios y parámetros. No prueba optimalidad entre otros esquemas.

Por ejemplo, se pueden tomar $\xi=\theta=\delta$ con $0<\delta<\min(10^{-6},\alpha/10^4)$. Las dos igualdades límite de $a_d=0$ dejan entonces margen hacia $s_m$. El aumento de $z$ es $3\delta$ y el de cualquiera de los costos a lo sumo $194\delta$ por el grado $64$. Queda margen para tomar un $\eta>0$ menor que $\delta$, las pérdidas internas más pequeñas que las admisibles en cada lema y las excepciones de potencia arbitraria. La dependencia de las constantes en esos márgenes está permitida. La suma de etapas por padre y luego de alturas tras dividir por $R_*$ absorbe dos factores logarítmicos. No se multiplica el precio por una cantidad polinómica de padres sin dividir por la longitud.

## 5. Centros y alcance

Las medias individuales y de parejas de [265, §2] en la misma raíz dan
$$
 v=\kappa_{\sqrt\ell}(1+\sqrt\ell)^{-2}-\ell^{-2}j(\ell)
                   +O_\epsilon(\ell^{-79/34+\epsilon}).
$$
[143, (1)] y [160, (1)] dan $c_{\rm ind}-J_*$ en la pérdida. Su positividad estricta proviene de [161, §1] con [149, (1)]. El signo en $g_3$ es el opuesto. En [265, (2)], $T$ entra con signo negativo en la forma. Tanto $\ell^{-2}(j-J_*)$ como $\ell^{-5/2}\log\ell$ quedan dentro del error, pues $5/2-79/34=3/17$. También puede compararse directamente con [265, (3)–(4)]. La cota vale para todo $U$ determinista con los parámetros fijados, sin un máximo dentro de la media.

En una altura, por [75, (1)] se admite la selección medible del perfil entre semilla y plano. La traslación del umbral cuesta a lo sumo $C_\epsilon k^{2/3}\ell^{-48/17+\epsilon}$ usando [63, (1)] con ambos perfiles puntuales y $m=\infty$. La pendiente en las tres cartas se toma de [115, (2)] por separado. Para $d_0=j-i$ efectivo, los centros aproximados en el orden de [326, (2)–(4)] son
$$
 \begin{aligned}
 &K(t-s)g_3+\widehat b_\ell\widehat w(y-x),\\
 &d_0g_3+\widehat b_\ell w_K(y-x),\\
 &d_0g_3+\widehat b_\ell\{T(t-s)-\ell d_0\}.
 \end{aligned}
$$
En la última fórmula la llave es $O_{\mathcal C}(\ell K^{2/3})$ aun con los errores de índices $o(W)$ porque se usan esos mismos índices en ambos centros. Dividiendo por $s_K$ o su equivalente se recupera el error de §5. Para las opciones de extremos se usa [375, §5] con [87] a escalas exactas en un compacto ampliado. Los cambios de tiempos $o(s_K)$ caben en las abscisas consultadas y para visitas se encierra por las dos modificaciones cerradas de una unidad en cada punta. En cortes físicos se consulta $(i/K,(Ts+\delta-\ell i)/w_K)$ en orden tiempo y espacio, y análogamente al final. La segunda coordenada tiende uniformemente a $-x$. La continuidad del paisaje da la convergencia en probabilidad en compactos con la reflexión en la tercera carta. No se atribuye a los extremos ampliados la tasa en dominios crecientes de [87].

Finalmente, $2\nu/3<48/17$ y $\nu/3<2$ dejan margen cuando $\nu<72/17$. Los grados menores que uno se cubren tomando uno en los insumos de comparación. Como $a/(1-a)<72/17$ equivale a $a<72/89$, los dos umbrales son consistentes. La igualdad no se sigue de este error.

**Precisiones de lectura.** En §2, [374, (2)] se usa sólo como identidad de retirada, y el signo citado en §5 se justifica con [161, §1] ya mencionado en §1. No queda una condición adicional por imponer.

## Versiones de las entradas cotejadas

* Árbol y esquinas. [117](117_diferencias_mixtas_con_exigencias_previas.md) `ae6c38970910ce94`, [129](129_cancelacion_y_expansion_con_error_235_sobre_126.md) `1f0dcbbaa32d79ce`, [252](252_amplificar_con_las_visitas_exteriores_fijas.md) `0ae71438f3f3acc1`, [265](265_forma_con_el_grupo_interior_y_corrimiento_logaritmico.md) `afb4f0a5c0201a82`, [340](340_calibracion_y_grupos_separados_hasta_altura_cubica.md) `206eaa709a4ecfe5`, [370](370_parejas_con_exigencias_intermedias_y_borde_exacto.md) `cf0dcf710ba14ce9`, [400](400_pareja_del_corte_con_las_exigencias_exteriores.md) `d9c2b565480d9355`, [403](403_bandas_a_la_distancia_de_las_dos_omisiones.md) `fd5250c84aa14519`.
* Bandas, topes y pasos. [08](08_geometria_minima.md) `e290b22afb1755c4`, [119](119_anticoncentracion_con_testigo_de_un_solo_lado.md) `7841aac02710d3de`, [126](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) `dcc64de5b6b66256`, [136](136_precio_de_dos_omisiones_en_la_malla.md) `5cefd1c4237c5d20`, [138](138_margenes_mas_alla_de_tres_medios.md) `b12ddea5a2ca3d20`, [152](152_seleccionar_nodos_con_los_dos_exteriores.md) `6b748df8f1d58faf`, [156](156_cambios_sucesivos_en_una_malla.md) `f3a558366d172231`, [248](248_centrar_antes_de_la_ultima_banda_libre.md) `466963f942d4039b`, [338](338_cancelacion_de_las_diferencias_segundas_de_la_primera_linea.md) `05a27d2dd2465782`, [339](339_errores_de_punta_con_un_test_exterior_separado.md) `7dfe99c5981b76f8`, [341](341_cruces_canonicos_exactos_y_omisiones_con_extremos_moviles.md) `a312217bfff95b6e`, [346](346_el_segundo_precio_de_cada_brecha_en_una_lista_ordenada.md) `b0cc7475faa841da`, [348](348_el_soporte_completo_del_test_en_el_promedio_por_pivotes.md) `3ff07266e9b43b22`.
* Selección y duración. [336](336_invertir_la_duracion_por_la_otra_cara_del_corte.md) `3ece84130f911ad8`, [349](349_el_indicador_binario_y_la_duracion_del_prefijo.md) `1dc9de85547a5066`, [367](367_el_prefijo_a_su_propio_extremo_y_las_visitas_finales.md) `56116961474f6135`, [368](368_dos_grupos_izquierdos_en_una_malla_comun.md) `6df5a29fb6ca161e`, [372](372_el_soporte_en_el_costo_individual_de_visita.md) `0963c1ccd68ea2c2`, [373](373_diferencia_a_todos_los_ordenes_de_la_malla.md) `d98da779f5e9ea84`, [374](374_retirar_por_etapas_las_visitas_proximas_al_corte.md) `80959e04ce394865`, [379](379_retirada_con_cargo_directo_y_doble_malla.md) `f5f547d59f98df06`, [389](389_numero_de_ventanas_con_cambio_y_precio_integrado_del_pivote.md) `5d61c1b0e0671c85`, [390](390_conservar_el_soporte_en_todas_las_ventanas_aceptadas.md) `13287c3256d100cb`, [391](391_precio_de_la_duracion_en_las_dos_sumas_parciales.md) `00309d75ff44922f`, [392](392_tres_correcciones_hasta_orden_23_sobre_10.md) `46c01dac929dad18`, [401](401_centrar_la_duracion_en_un_perfil_exterior_al_nodo.md) `a9859d51dae53c01`, [402](402_inversion_de_la_duracion_con_pago_en_la_entrada.md) `68f174f12f7a4373`, [404](404_una_omision_en_la_cara_opuesta_a_la_malla_de_duracion.md) `a776d5c2203386fe`.
* Forma y campos. [63](63_densidad_uniforme.md) `e0da2775f98d7d15`, [75](75_tasa_puntual.md) `4bee087ffeedde6f`, [87](87_tasa_del_campo_en_un_dominio_creciente.md) `05b957ece069efd0`, [115](115_arranque_directo_y_pendiente_de_apoyo.md) `46c6907530d1f715`, [143](143_tercer_termino_del_costo_individual.md) `08e20f4c5a0f0836`, [149](149_signo_del_tercer_coeficiente_fisico.md) `4a99ea384d3399f8`, [160](160_tasa_de_raiz_cuadrada_en_la_ley_de_una_pareja.md) `1372af17861c2b17`, [161](161_tres_correcciones_hasta_treinta_y_nueve_cuarenta_y_nueveavos.md) `d76daca9c3cc9f84`, [209](209_campo_en_tiempos_fisicos.md) `a5a137f18955c4ec`, [260](260_serie_por_volumen_y_orden_arbitrario_con_dos_duraciones.md) `b0b83da01f3dc4da`, [326](326_osbd_hasta_el_eje_sin_restriccion_de_crecimiento.md) `4381f4a96a32cd89`, [375](375_tres_correcciones_hasta_orden_359_sobre_158.md) `78cb60f0ec2ad04e`.
