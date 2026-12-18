# Revisión independiente de [350] · Tres correcciones y balance hasta 227/102

**15 de diciembre de 2026 UTC. Dictamen favorable sobre la versión corregida.** Revisé [350, §§1–5](350_tres_correcciones_hasta_orden_227_sobre_102.md), SHA-256 `8d4c35545cb0d157c1fe892206d55e69a2c0d75128c169534f5799d3934d010f`, y [balance_350.py](balance_350.py), SHA-256 `239fa937704dccfef2d6d2f00b33b7d2e3bd9ab789279c25f602ecd17732bde1`. La objeción al precio de las esquinas pequeñas quedó resuelta. Recalculé las quince filas de la tabla desde los sumandos de los lemas y cotejé el programa ampliado. Quedan justificados el orden $227/102$ con pérdida arbitraria, los signos, el mismo orden para $T$ de [265] y las consecuencias con centros explícitos en los rangos estrictos. Tomé [348] y [349] como insumos de revisión separada y verifiqué las condiciones y la forma de utilizarlos aquí.

## 1. Qué se estima en cada padre

La ley es la ordinaria de las filas independientes de Poisson de tasa uno. La raíz determinista tiene $M=\lceil\ell^{120}\rceil$ filas y tiempo $M\ell$. Un grado 122 cubre el horizonte. Se utiliza el bloque determinista de tamaño $R_*=2^{\lfloor5\log_2\ell\rfloor}$ y margen $\ge M/5$ de [340, §2]. Con $\Gamma=20/51$ se tiene
$$
 1+3\Gamma=37/17,\qquad
 \tfrac12\ell^{37/17}<R\le\ell^{37/17},\qquad
 -3/4<x=\log_\ell H-1\le20/17 .
$$
La última cota se refiere a los padres del segundo árbol, pues el menor tiene $H=2H_0>\ell^{1/4}$. Los tamaños son diádicos y anidados. [340, (3)] sirve, por ejemplo, con exponente inferior $1+c_2=2$ para $R$. Todos los padres heredan los márgenes macroscópicos.

Con el cero conjunto de [117] en inviabilidad, $D_{\rm padre}=D_{A_1}+D_{A_2}-\delta(A_1,A_2)$. En [129, (3)] los signos de las tres diferencias separadas y la esquina son $+,+,-,+$. Enumerar la mitad izquierda hacia la derecha y la derecha hacia la izquierda produce por [117, (2)] una sola pareja de intervalos exteriores previos por par de filas de la esquina. Ello permite aplicar [252] o [344] a conjuntos deterministas. Se acota la media del módulo en la esquina, y el módulo de la media para cada diferencia separada.

Hay a lo sumo $h$ pares a distancia $h\le 2l$. Al sumar $\ell^{-2}/s_h$ se obtiene $O(\ell^{-5/2}l^{5/3})$. Tomo para referencia la potencia de $P_H$,
$$
                   P=x-5/6-\Gamma=x-125/102 .
$$

* **Objeción resuelta.** En la versión `5145346e86674dbe` se conservaba $\iota=1/50$ de [345]. El precio de [252, (2)] independiente de $l$ tenía potencia relativa de supremo $-2+1/25+3/4+125/102=79/5100>0$. Los padres menores se acercan a ese extremo, de modo que una pérdida arbitrariamente pequeña no lo cubría. [252, (2)] admite todo $\iota>0$. Con $\iota=1/100$ la versión revisada da $-2+1/50+3/4+125/102=-23/5100$. En todo $x\le1/2$ se puede tomar $\zeta=1/4$ en ese lema.
* Para $x>1/2$, [344, (2)] admite $\rho=1/3$, $\gamma=\eta=1/50$ con holgura $2+2/9-1/50-37/17=197/7650$. El precio de distancias $<r\ell^\gamma$ incluye $r^{4/3}$ por pareja y $(r\ell^\gamma)^2$ por la cuenta. Con $r=\lceil\ell^{1/3}\rceil$ su potencia relativa tiene supremo $-2+1/25+10/9-1/2+125/102=-472/3825$.

La esquina completa $l=H/2$ absorbe la diferencia entera si $x\le-10/17=-3\Gamma/2$, con potencia relativa $2x/3+\Gamma\le0$ para el término con $l$. Después, $y=3(x-\Gamma)/5$ da $5y/3-x+\Gamma=0$. La parte entera de $\ell^{1+y}/16$ cabe en $H/16$ ya que $y\le x$. En cada uno de los tres términos que quedan, los grupos sin visitas previas miden entre $7H/16$ y $H/2$, y el hueco mide $l$ o $2l$. Tomando $f$ a mitad del hueco queda espacio a ambos lados para $m=\lfloor l/4\rfloor$. Las distancias $f+1-\min A$ y $\max J-f$ son comparables con $H$ en los dos sentidos de lectura.

## 2. Comprobación de los márgenes de potencia

En adelante trabajo sobre la clausura $-10/17\le x\le20/17$ del tramo separado. Escribo $h=1+x$, $r=1+y$ para las potencias de $H,m$, y $S=1/2+h/3$, $\sigma=1/2+r/3$ para las de $s_H,s_m$. Se tiene
$$
 7/17\le r\le25/17,\qquad r\le h,\qquad
 3r-h=2+4x/5-9\Gamma/5\ge 14/17 .
$$
Los pisos y el factor $1/64$ en $m$ sólo cambian constantes. Se puede usar $m\ge\ell^{1/3}$ y $H/M\le\ell^{-117}$ para $\ell$ grande. En [348, (7)] para $x\le0$ basta $\omega=1/2$. En $x\le2/5$ se tiene $H\le\ell^{7/5}$ y $r\le427/425=6/5-83/425$, de modo que se cumplen los techos de [152] y [336]. Si $x>2/5$ uso [340, §4] con el techo cúbico.

Sean $u=\min(x,0)$ y $p=\max(x,0)/2$. Se tiene $x=2p+u$, $b\asymp\ell^{p+\xi}$ y $B\lesssim\ell^{2p+\xi}$. Por el tamaño de $M$, $B=o(s_M)$. Quitando momentáneamente $\xi,\theta$,
$$
 \begin{aligned}
 \Delta&=2p+2u-\sigma-P=\Gamma+u-y/3,
     & 0&\le\Delta\le8/17,\\
 a&=\Delta/4,\qquad D=\sigma-a=65/102+p/2,
     &z&=p+S-2D=x/3-15/34 .
 \end{aligned}
$$
Las potencias efectivas de $d$ y $T_d$ son $D-\theta$ y $z+\xi+2\theta$. Los extremos dan $D-1/2\ge7/51$, $D-p\ge35/102$, $z\le-5/102$. El margen superior de $d/s_m$ es al menos $\theta$. En $x\le2/5$, $D-2p\ge86/255$. Por tanto $B$ entra en el cambio de malla en este tramo. En $x=20/17$ se tiene en cambio $D-2p=-25/102$, razón para verificar el uso de [248] dentro de [340].

Para $-1/5\le x\le2/5$, la potencia de $e$ es $\sigma-1/10$, con
$$
 (\sigma-1/10)-1/2\ge293/2550,\qquad
 (\sigma-1/10)-2p\ge427/1275 .
$$
La de $T'_e$ es $z_e=S-2\sigma+1/5\le-1181/2550$ e incluso $z_e+p\le-773/2550$. Se pueden usar los márgenes de [152] para ambos pasos y orientaciones, incluidos los mínimos de $d,e$ para $H\le\ell$ de [136, §1]. Un exponente común $0<\eta'<\theta/2$ pequeño basta tras acotar $\theta,\xi$. Los parámetros se eligen uniformemente en $x$, que puede variar con $\ell$.

## 3. Qué sumas admiten el precio mejorado

Reconstruí [350, (3)–(4)] dentro de [156, §§2–6]. Hay tres rangos de costos de visita.

1. En $x\le0$ van los cargos nulos con $B=b$, y [348, (7)] vale con $n=12$. Los selectores de [339, §2] retiran $p_0=\max J-f+m\asymp H$ filas. La raíz reducida mantiene la pendiente y los márgenes. Se lee sólo hasta $f$ y desde $\max J+m+1$, así que [348, (1)] admite el test truncado. La activación de una suma seleccionada de orden positivo requiere un nodo seleccionado de peso no nulo. En esta rama exige una omisión en $A$ en el prefijo libre. El cálculo de [339] con [250, §§2–3] vale por $m^3/H\ge\ell^{1/2}$, incluyendo $m<\sqrt\ell$, y da costo de soporte $C_\rho\ell^\rho q_H$. La ganancia de este factor opera en $H^{-2/3}$ solamente. El segundo sumando $1/s_H$ conserva su precio.
2. En $0<x\le2/5$, $Q_H=1$. Se toman los cargos enteros de [126, §4] para el centro $v_2$, por [138, §1]. La desviación del centro de una cara en el corredor de las fronteras $f,f\pm m$ cuesta $O_{\log}(q_H M^{-1/3})$, absorbido en $b$ con las pérdidas internas menores que $\xi$. Queda cubierta también la cota inferior en la frontera que libera el cargo, en ambos sentidos. La función truncada es legible a tope $B$ ya que el cargo está en $[0,B-b]$. [124, (3) y §3] da invariancia en la fibra y constancia con brecha $>B$, que es la variante de [338, §1] si $B>2b$.
3. En $x>2/5$ se usan los cargos con el centro físico $v$ de [340]. Su módulo y [340, (1)] dan la misma absorción antes de truncar. A la izquierda se propaga el pago de entrada de [248, §§2–3], en $[0,2b]$, y se resta $b$. Por [124, §5] ésta es una regla común en las fibras y constante a brecha $>2b$. [248, (3)] la identifica con el costo centrado en cortes relevantes en la ley inicial. Por ello la malla de [125] y la extensión de [346] sólo exigen aquí $2b\le d\ell^{-\eta'}$. El presupuesto $B$ sirve para localizar y recobrar el cargo en esa ley inicial. Las estimaciones de [340, §§3–4] admiten el $m$ efectivo hasta el extremo $r=25/17$.

En las tres ramas, las reglas interiores se prolongan con la misma fórmula en todo el corredor ampliado para [338]. Los valores nulos de los extremos de [125] siguen rigiendo para la trayectoria desplazada. Por [125, (3)] un peso interior usa su propio desplazamiento, así que la prolongación para estimar las sumas no lo cambia.

En cada orden $j\le12$ se tiene $2d^2<w_H/(j+1)$ para $\ell$ grande. La selección de [156, §2] emplea $j+1$ particiones deterministas. Dentro de una celda seleccionada, la admisibilidad común de un término de inclusión y exclusión deja $O_j(1)$ segmentos consecutivos de longitud $\le2+w_H/d^2$. Los indicadores de la partición usada son fijos en las fibras de los índices admisibles en ella, también en la versión con $p_0$ de [348]. [152, §2] limita el número de celdas seleccionadas por $\ell^\rho$ con fallo arbitrario. La cota simultánea de [346, (6)] se suma en esos segmentos **antes de normalizar** el test de orden uno, con pérdidas menores. Se obtiene $T_*=T_d(d/s_m+T_d)$ salvo la pérdida admitida. Para órdenes $j\ge2$ se mantiene [156, (2)] con el precio anterior de los cuadrados, y $T_d^j\le T_d^2\le T_*$. No se condiciona en la selección ni se pide cancelación en un subconjunto arbitrario de nodos.

Con $Q_H=1$ el test restante contra el residuo centrado usa [155, (1)] y su extensión en [340, §3]. En todos los rangos se conserva la media despreciable al insertar los selectores por [156, (3)–(4)] con funcional constante. Las pérdidas por nodos malos, vecinos y resto terminal de [156, (5)–(6)] son respectivamente
$$
        L_H(d/s_m)^4,\qquad L_H b/d,\qquad L_H T_d^{12}.
$$
Aquí $L_H=b^2 Q_H^2/s_m$. No se reemplazan esos precios por una nueva potencia de la suma simple.

### Duración y elección de la lectura

En [156, §6] el factor dos que relaciona $\Psi_0$ con $D_J$ cancela el de la recuperación de $\delta$. Con $p(\lambda)=(1+\sqrt\lambda)^{-2}$ se tiene $p'(\lambda)=-1/(\sqrt\lambda(1+\sqrt\lambda)^3)$. El módulo del factor de duración con $w_H$ es $O(\ell^{-2} w_H)=O(q_H H^{-1/3})$. La lectura es la de la canónica de últimos cruces y admite el centrado determinista de [134, §2] por la media de los pesos.

Por [156, (7)] cada orden $j$ aporta $W_H T_d^{j-1}$ con $W_H=q_H Q_H H^{-1/3} b/s_H$. Así, en el intervalo $[x_1,x_2]$, los órdenes desde dos cuestan a lo sumo una constante por $W_H T_d$. En el primero, [156, (4)] permite deshacer la selección en la esperanza con la duración. La suma $S_1$ y la lectura truncada de [349, (1)] son entonces exactamente las requeridas, incluso cuando se usó [348] para el residuo. El ensayo binario puede usar sus propios selectores porque arranca de $S_1$ sin seleccionar. Se cumplen los supuestos de [336, §1] y en este intervalo no interviene la propagación de [248]. Se paga $b/s_m$ en las llaves, sin factor $Q_H$ extra. Se conservan además $T'_e q_H(H^{-2/3}+1/s_H)$ y $q_H H^{-1/3}/s_H$ **dentro** del factor exterior de duración. Así resulta (4). Fuera del intervalo conservo $W_H$ para todos los órdenes con $T_d\le1$.

## 4. Cálculo racional independiente y control del programa

Reconstruí primero los exponentes de los productos brutos con fracciones. Para mostrar de dónde sale cada fila uso $L=2p+2u-\sigma$, $W=x+u-h/3+p-S$ y $C=x-h/3$, las potencias sin pérdidas de $L_H,W_H,q_H H^{-1/3}$. En particular $L-P=\Delta$ y $L+4(D-\sigma)-P=0$. Las dos potencias del factor de las sumas simples son $z+D-\sigma$ y $2z$ por separado. En $x=20/17$ se tiene $z+a=1/102>0$, de modo que el término cuadrático no se puede omitir por comparación con el otro en todo el rango.

Para la tercera columna resté $P$ a cada expresión de la segunda. La última columna registra dónde se calcula el máximo en la clausura del tramo. Escribo $x_-=-10/17$, $x_+=20/17$, $x_1=-1/5$, $x_2=2/5$. La fila 7 sólo vale fuera de $[x_1,x_2]$ y las filas 8–15 dentro.

| Fila | Potencia antes de restar $P$ | Supremo relativo | Puntos o intervalo |
|---|---|---|---|
| 1 | $L+p-D$ | $-11/102$ | $x_+$ |
| 2 | $L+12z$ | $-6/17$ | $x_+$ |
| 3 | $z+D-\sigma+x+u-2h/3$ | $0$ | $0$ |
| 4 | $z+D-\sigma+x-S$ | $-5/102$ | $x_-$ |
| 5 | $2z+x+u-2h/3$ | $-11/34$ | $[0,x_+]$ |
| 6 | $2z+x-S$ | $-5/51$ | $x_+$ |
| 7 | $W$ | $-2/255$ | $x_1,x_2$ |
| 8 | $W+z$ | $-161/510$ | $x_2$ |
| 9 | $C+p-\sigma+4(D-\sigma)$ | $-1/15$ | $x_1$ |
| 10 | $C+p-\sigma-4/10$ | $-199/1275$ | $x_1$ |
| 11 | $C+p-\sigma+z$ | $-469/2550$ | $x_2$ |
| 12 | $C+p-\sigma+z_e$ | $-559/2550$ | $x_1$ |
| 13 | $C+z_e+x-2h/3$ | $-101/425$ | $x_1$ |
| 14 | $C+z_e+x-S$ | $-793/2550$ | $x_2$ |
| 15 | $2C-S$ | $-14/51$ | $[x_1,x_2]$ |

La justificación del supremo es afinidad en los tramos de signo y los dominios indicados. Las expresiones reducidas son las de [350, §4]. En la fila 3 queda $17\Gamma/10-2/3$ más $7x/15$ a la izquierda de cero y $-17x/60$ a la derecha. Su máximo se anula para $\Gamma=20/51$. Antes de la tabla también se igualaron los exponentes de la esquina variable y de $L_H(d/s_m)^4$ al objetivo. Esto caracteriza el balance usado sin asegurar optimalidad entre otras estrategias.

Las correcciones por $\theta,\xi$ a las quince filas, en el mismo orden y aparte de las pérdidas libres, son
$$
 \begin{gathered}
 3\xi+\theta,\quad14\xi+24\theta,\quad
 \xi+\theta,\quad\xi+\theta,\quad2\xi+4\theta,\quad2\xi+4\theta,\quad\xi,\\
 2\xi+2\theta,\quad\xi-4\theta,\quad\xi,\quad2\xi+2\theta,\quad
 \xi,\quad0,\quad0,\quad0 .
 \end{gathered}
$$
En $L_H(d/s_m)^4$ se añade $2\xi-4\theta$. Para el $\alpha$ de (2) basta por ejemplo $0<\theta<\min(1/200,\alpha/200)$, $0<\xi<\theta/2$ y luego elegir las pérdidas auxiliares suficientemente pequeñas frente a esos parámetros y al margen de malla. El orden de los momentos para Markov se puede subir después de escoger las pérdidas. Al ser $n=12$ fijo y las ventanas de grado fijo, los fallos de regularidad y de las fórmulas de cambio pueden pagarse con potencias que superen las uniones y momentos correspondientes.

Ejecuté `python3 -B avances/balance_350.py` desde `eje/`. El programa ampliado comprueba también los dos precios fijos de las esquinas, la altura admisible de [344] y el margen de las hojas. Comparé los quince valores extraídos de la tabla con mi cálculo anterior y con `maxima()`. Al comparar por claves, `J1,J2` designan las dos filas de $J_0$ y `K1,K2` las de $J_2$. La clave `z` es una verificación adicional. El máximo lexicográfico devuelve el extremo mayor en un empate, compatible con los conjuntos de la última columna. Como control de transcripción cotejé además `costs` con los productos brutos en 101 puntos racionales por tramo entre los cinco nudos, incluidos los extremos, con 4260 comparaciones de filas admisibles. Coincidieron todas. La comprobación finita complementa el argumento de afinidad.

## 5. Costos por fila, signos y centros del campo

En cada nivel hay $R_*/H$ padres. Tras dividir por $R_*$ se paga $C_\alpha\ell^\alpha P_H/H=C_\alpha\ell^{-11/6-\Gamma+\alpha}$. La calibración cuesta $C_\alpha\ell^\alpha/(\ell s_R)$, del mismo orden. Se absorbe el número logarítmico de niveles reduciendo la pérdida inicial.

En las hojas $H_0\asymp\ell^{1/4}$, [141, §1] y [142, (1)] permiten escribir el costo como la suma individual **menos** las vecinas internas $Z_i$, con error por fila $O_\alpha(H_0\ell^{-5/2+\alpha})$. Las medias individuales y por pareja de [265, §2] son uniformes en estas posiciones de la misma raíz, con errores $O(\ell^{-30})$ y $O_\alpha(\ell^{-12+\alpha})$ respectivamente. Completar $1-1/H_0$ a uno en el factor de la pareja cuesta $O(\ell^{-2}/H_0)$ por [160, (1)]. Ambos precios de hoja caben por $9/4-227/102=5/204$. Con $v=\ell+2\sqrt\ell-g$ queda
$$
 v=\kappa_{\sqrt\ell}p(\ell)-\ell^{-2}j(\ell)
                           +O_\epsilon(\ell^{-227/102+\epsilon}).
$$
Por [143, (1)] y [160, (1)] el término cuadrático de $v$ es $c_{\rm ind}-J_*$. Al restar $v$ salen los signos $-,+,-$ en $g_3$. Los errores de orden cinco medios permiten margen $14/51$. Para el bloque $U$ de [265, (1)] con $\lceil\ell^{60}\rceil$ filas, la comparación de (3) y (4) de allí da
$$
 T(\ell,U)=v-\kappa_{\sqrt\ell}p(\ell)+\ell^{-2}j(\ell)
                  -\kappa^2\ell^{-5/2}+O_\epsilon(\ell^{-3+\epsilon}).
$$
Esto da el orden anunciado uniformemente en esos bloques deterministas y deja indeterminado el término de cinco medios.

Para una altura, la traslación normalizada de [75, (1)] cuesta $k^{2/3}|g-g_3|/\sqrt\ell$. [63, (1)] con dos puntas fijas en el origen y el núcleo límite da la cota lineal de masa de un intervalo de TW GUE, de modo que se suma $O_\epsilon(k^{2/3}\ell^{-139/51+\epsilon})$ en distancia de Kolmogórov. Se admite el perfil medible entre semilla y plano. Para grado menor que uno se puede aplicar [75] con grado uno.

En el campo uso $b_\ell-\widehat b_\ell=O_\epsilon(\ell^{-5/2+\epsilon})$ por [115, (2)], sin derivar el resto de la forma. En [326, (2)] los coeficientes de los errores de forma y apoyo son $K(t-s)$ y $\widehat w(y-x)$. En (3) son $j-i$ y $w_K(y-x)$. En (4) son $j-i$ y $T(t-s)-\ell(j-i)$ usando el avance efectivo. En efecto $g-\ell b_\ell=-r(c)$ en esa carta. Sobre un compacto, los primeros son $O(K)$ y los segundos $O(\ell K^{2/3})$, también con los errores de índice permitidos y los tiempos nominales de [326]. Dividir por la escala equivalente a $\sqrt\ell K^{1/3}$ da
$$
 O_{\epsilon,\mathcal C}\big(K^{2/3}\ell^{-139/51+\epsilon}
                              +K^{1/3}\ell^{-2+\epsilon}\big).
$$
El apoyo permite por sí solo $\nu<6$. La forma exige en esta prueba $\nu<(3/2)(139/51)=139/34$. Con holgura fija se elige $\epsilon$ menor y se conserva la convergencia conjunta en probabilidad de [326, (5)] en el mismo acoplamiento. Los perfiles y las visitas usan $\mathcal L(x,s;y,t)$ y los cortes físicos $\mathcal L(-x,s;-y,t)$. Si $k=t^{a+o(1)}$, entonces $k=\ell^{a/(1-a)+o(1)}$ y basta $0<a<139/173$. Las igualdades no se desprenden de estas cotas. La restricción de grado corresponde a las tres correcciones y se conserva el resultado de centro exacto de [326] para sucesiones deterministas sin ese tope.

## 6. Versiones de las entradas

Los enlaces siguientes identifican las versiones consultadas por sus primeros dieciséis dígitos SHA-256.

* **Árbol y esquinas**. [117, §1](117_diferencias_mixtas_con_exigencias_previas.md) `ae6c38970910ce94`, [129, §2](129_cancelacion_y_expansion_con_error_235_sobre_126.md) `1f0dcbbaa32d79ce`, [252, §1 y §4](252_amplificar_con_las_visitas_exteriores_fijas.md) `0ae71438f3f3acc1`, [344, §1](344_tres_bandas_para_dos_omisiones_con_visitas_exteriores.md) `41b429163c066cef`, [345, §§1–3 y 5](345_tres_correcciones_con_resto_de_orden_487_sobre_222.md) `c0776eee1a580634`.
* **Pesos y cargos**. [124, §§1,3,5](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) `1ad62b6c014b26ef`, [125, §§1–3](125_desplazamientos_en_una_malla_y_momentos_del_peso.md) `6071775aa29ce05a`, [126, §§1–4](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) `dcc64de5b6b66256`, [136, §1 y §3](136_precio_de_dos_omisiones_en_la_malla.md) `5cefd1c4237c5d20`, [138, §1](138_margenes_mas_alla_de_tres_medios.md) `b12ddea5a2ca3d20`, [248, §§1–3](248_centrar_antes_de_la_ultima_banda_libre.md) `466963f942d4039b`, [340, §§1–4](340_calibracion_y_grupos_separados_hasta_altura_cubica.md) `206eaa709a4ecfe5`.
* **Selección y expansión**. [134, §2](134_duracion_del_sufijo_en_la_correlacion_con_el_peso.md) `ea0e4100e2c76963`, [151, §1](151_costos_con_relojes_en_ambos_exteriores.md) `fe22fac5798d5dff`, [152, §§1–4](152_seleccionar_nodos_con_los_dos_exteriores.md) `6b748df8f1d58faf`, [155, §1](155_centrar_el_residuo_con_dos_exteriores.md) `ebb068e2923cd977`, [156, §§1–6](156_cambios_sucesivos_en_una_malla.md) `f3a558366d172231`, [250, §§2–4](250_probabilidad_de_activar_los_nodos_seleccionados.md) `bfe9a02ea9cba2c4`, [339, §2](339_errores_de_punta_con_un_test_exterior_separado.md) `7dfe99c5981b76f8`.
* **Ganancias usadas**. [336, §§1–5](336_invertir_la_duracion_por_la_otra_cara_del_corte.md) `3ece84130f911ad8`, [337, §1](337_contar_brechas_pequenas_en_tiempos_separados.md) `adc9cc1f1bbfd91c`, [338, §§1,5](338_cancelacion_de_las_diferencias_segundas_de_la_primera_linea.md) `05a27d2dd2465782`, [346, §§1,5](346_el_segundo_precio_de_cada_brecha_en_una_lista_ordenada.md) `b0cc7475faa841da`, [348, §§1,5](348_el_soporte_completo_del_test_en_el_promedio_por_pivotes.md) `3ff07266e9b43b22`, [349, §§1–3](349_el_indicador_binario_y_la_duracion_del_prefijo.md) `1dc9de85547a5066`.
* **Medias y signos**. [141, §1](141_interaccion_de_filas_no_consecutivas.md) `3278f133bd31a67e`, [142, §1](142_reduccion_a_una_pareja_de_vecinas.md) `b6e1f399152abcd5`, [143, (1)](143_tercer_termino_del_costo_individual.md) `08e20f4c5a0f0836`, [160, (1)](160_tasa_de_raiz_cuadrada_en_la_ley_de_una_pareja.md) `1372af17861c2b17`, [161, §1](161_tres_correcciones_hasta_treinta_y_nueve_cuarenta_y_nueveavos.md) `d76daca9c3cc9f84`, [265, §§1–2](265_forma_con_el_grupo_interior_y_corrimiento_logaritmico.md) `afb4f0a5c0201a82`.
* **Altura y campo**. [59, §1](59_transferencia_osbd.md) `ee11e302642973a4`, [63, (1)](63_densidad_uniforme.md) `e0da2775f98d7d15`, [75, (1)](75_tasa_puntual.md) `4bee087ffeedde6f`, [115, (2)](115_arranque_directo_y_pendiente_de_apoyo.md) `46c6907530d1f715`, [209, §1](209_campo_en_tiempos_fisicos.md) `a5a137f18955c4ec`, [260, §3](260_serie_por_volumen_y_orden_arbitrario_con_dos_duraciones.md) `b0b83da01f3dc4da`, [326, §§1–3](326_osbd_hasta_el_eje_sin_restriccion_de_crecimiento.md) `4381f4a96a32cd89`.
