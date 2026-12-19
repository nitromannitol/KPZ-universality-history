# Revisión independiente de la tasa con dos perfiles

**13 de diciembre de 2026. Dictamen favorable** a [79, (1)](79_tasa_con_dos_perfiles.md). La selección por el prefijo sirve para las dos leyes del mismo paso. La factorización de las probabilidades se justifica después de pagar la localización y pasar a copias completas. No encontré una pérdida adicional de potencia ni una dependencia faltante. En §§1 y 5 explicito dos detalles de redacción sobre la medibilidad del máximo crudo y el dominio del perfil de entrada.

Rehice el conteo y la separación que intervienen en la prueba. Tomo como insumos las estimaciones anteriores de [74, (1)–(8)](74_cortes_con_dos_leyes.md), [75, (4)–(5)](75_tasa_puntual.md), [63, (1)](63_densidad_uniforme.md) y [76, (1)](76_traslacion_de_la_hoja.md). Se usan las leyes finitas. En particular, para contar las celdas basta la construcción estacionaria de [30, §§2–3](30_caras_brownianas.md) y el argumento de cruce de su §4. Doy abajo una verificación de su localización al variar los parámetros sin tomar primero un límite en la altura.

## 1. Datos, pisos y medibilidad

Fijo los datos de prueba de [66, §2](66_estimaciones_osbd.md), el apoyo en $\lambda$ y las ventanas antes de los ambientes. En el dominio puntual se pueden extender ambas pruebas por $-\infty$ fuera de cero cuando se usa la prueba para alturas grandes. Escribo $x,u,v,y$ para **desplazamientos** en tiempos físicos. Para una pieza de $j$ filas de tipo $D$ el sustraendo es
$$
                 jg_D(\lambda)+b_D(\lambda)(v-u)
$$
si los desplazamientos son $u,v$. Esto da la composición exacta dentro de cada tipo. En una composición mixta se conserva el término que depende del corte. La referencia con deriva uno dividida por $s_j$ y en coordenadas $w_j$ da exactamente [28, (1)](28_suavizado_browniano.md), también tras trasladar ambos argumentos por la misma constante física.

Conviene completar la mención a la semicontinuidad en [79, §2](79_tasa_con_dos_perfiles.md). Ella da la realización del máximo en las variables compactas. Para la medibilidad respecto de los procesos se usa además la descripción de [44, §2](44_base_de_la_induccion.md). En la ventana se separan los estratos según el número de marcas de cada fila y su orden temporal conjunto, fuera del nulo de coincidencias. En cada estrato hay una lista finita de palabras. La admisibilidad de cada una se expresa mediante desigualdades cerradas entre las marcas y las puntas. La palabra vacía se incluye en el libre. El núcleo browniano es continuo en caminos y tiempos ordenados por parametrización de los cortes en un simplex fijo. Por tanto cada máximo mixto con pruebas fijas es semicontinuo superior en cada estrato por extracción en el compacto de puntas y cortes, incluso con valor $-\infty$. Esto prueba medibilidad. Con pisos en rectángulos admisibles se aplica también [29, §1](29_varias_sustituciones.md) a los perfiles resultantes. La selección de celdas y grupos sólo requiere un número finito de estos máximos.

En todo el argumento se compone primero en crudo. Sólo se admiten pisos por pieza para productos restringidos a rectángulos con todas las duraciones comparables y se paga el fallo simultáneo de [74, (2)](74_cortes_con_dos_leyes.md). Aplicar la identidad de composición a los pisos sin este paso sería injustificado.

## 2. Comprobación de la cuenta de [77]

En [77, (1)–(2)](77_cuenta_de_salidas.md) se tiene $m_b/3\ge\ell^\kappa$, $300\eta<\min(\kappa/3,1/(10000J))$ y $\gamma_J-300p_0\eta>1/3$ para los parámetros fijados y $\ell$ suficientemente grande. Así [75, (4)](75_tasa_puntual.md) cubre la ventana requerida. Se puede ampliar un intervalo de longitud menor que uno a longitud uno, prolongando la prueba por $-\infty$.

### 2.1. Comparación browniana uniforme

En este apartado uso las coordenadas propias de la banda de altura $j$ como en [77, §2](77_cuenta_de_salidas.md). Escribo $D=\ell^{5\eta}$ y $K=\ell^{4\eta}$. Las dos derivas originales de [30, §4](30_caras_brownianas.md) son positivas porque $D=o(j^{1/3})$. Para cada uno de los dos ensayos en los extremos de la ventana de salida, con deriva normalizada $\epsilon D$, $\epsilon=\pm1$, sea $a=x-y$ y $t=1-2aj^{-1/3}\ge0$. Tras restar la entrada en $y$ se maximiza
$$
           W(x)-W(y)+\epsilon D a+P_j(x,y).
$$
Aquí $W$ es un movimiento de varianza dos sin deriva en ley de incrementos. En $a=\epsilon D/2$, [74, (3)](74_cortes_con_dos_leyes.md) con pendiente $\lambda t$ da para el último término
$$
     -j^{2/3}(\sqrt t-1)^2+O(\ell^\eta)
                  =-(1+o(1))D^2/4+O(\ell^\eta).
$$
El valor total supera $D^2/5$ salvo fallo de potencia arbitraria.

Para $|a|\le\ell^{3\nu+6}$ se usa [74, (1)](74_cortes_con_dos_leyes.md) en la ventana física correspondiente. Da $P_j(x,y)\le C\ell^\eta-ca^2/(1+|a|)$ por racionalización. Por reflexión y unión diádica los incrementos de $W$ son de módulo $\le C\ell^\eta\sqrt{1+|a|}$. En el lado prohibido $\epsilon x\le K$ la parte lineal es $\le D(K+2)$, de modo que el máximo allí es $\le D(K+2)+C'\ell^{2\eta}=o(D^2)$.

Para completar el semieje, en $M\le |a|\le 2M$, $M=2^r\ell^{3\nu+6}$, $r\ge0$, sólo es posible $a<0$. En [28, (1)](28_suavizado_browniano.md) basta sumar las oscilaciones de las $j$ filas en un intervalo de longitud $O(Mj^{-1/3})$. Con el factor $j^{1/6}$ dan a lo sumo $C\ell^\eta 2^{r/4}j\sqrt M$ y el incremento de $W$ cumple la misma cota. La reflexión cuesta en total a lo sumo $C(j+1)\sum_{r\ge0}\exp(-c\ell^{2\eta}2^{r/2})$. El error dividido por $j^{1/3}M$ es $O(\ell^\eta j^{2/3}2^{r/4}/\sqrt M)=o(1)$ uniformemente. Domina el término $-2|a|j^{1/3}$ de la referencia aun sumando $D|a|$. Esto verifica la comparación de entradas en todo el dominio. Por cruce se logra el orden de incrementos de [30, (1)](30_caras_brownianas.md) para todo el intervalo de salida.

### 2.2. Ensayos locales y paso a Poisson

En [77, (5)](77_cuenta_de_salidas.md) cada representante $z_i$ se elige con $g_1$ solo. La oscilación de la salida $H$ en una celda es $\le C\ell^{6\eta}\sqrt r$ salvo fallo de potencia arbitraria por el orden y reflexión. Si la celda queda a distancia de altura $\le 2T\sqrt r$ del máximo, todo otro representante debe satisfacer
$$
        H(z_j)-H(z_i)+g_1(z_j)-g_1(z_i)\le 3T\sqrt r .
$$
Hacia el pasado se minora el incremento por el de la envolvente superior y hacia el futuro por el de la inferior. Los dos movimientos correspondientes desde $z_i$ son independientes por [30, (2)–(3)](30_caras_brownianas.md), antes de imponer el orden. Para cada $i$ se obtiene como condición necesaria en el acierto que $i$ gane en su lista con datos
$$
    B(z_j)+g_1(z_j)-D|z_j-z_i|+3T\sqrt r\,\mathbf1_{\{j=i\}},
$$
en ley de incrementos de un movimiento $B$ de varianza dos. Se descarta la condición de acierto al mayorar la probabilidad de esa victoria.

El reparto de [77, §2](77_cuenta_de_salidas.md) usa $O(D^2\ell^{22\eta})$ listas. En cada una la separación es $\ge\ell^{22\eta}r$, incluso si dos representantes de celdas contiguas coincidían antes de repartir. El costo cuadrático gaussiano del cambio respecto de $B$ es $\le C(D^2D^{-2}+T^2/\ell^{22\eta})$. El aumento puntual afecta a lo sumo dos incrementos. Las probabilidades de ganar sin los cambios suman uno en cada lista por ausencia de empates entre puntos distintos. Con Hölder de orden $\sqrt{\log\ell}$ la suma tras los cambios cuesta $\ell^{o(1)}$ por lista porque $r^{-1}\le\ell^{1/15}$. No se requiere un movimiento común a los eventos de todos los representantes.

En la ley real, subir el perfil en $2T\sqrt r$ sobre una celda cerrada preserva la semicontinuidad superior. El incremento del máximo es al menos $T\sqrt r$ si la celda cumple la condición con margen simple. Para la referencia está acotado por $2T\sqrt r$ por el indicador con margen doble. Se comparan las dos medias con [77, (2)](77_cuenta_de_salidas.md) por separado, retirando el umbral por integrabilidad para cada prueba fija. El costo sumado y dividido por $T\sqrt r$ es $O(\ell^{-1/3}r^{-3/2}/T)=o(1)$. Queda así (5) con exponente $40\eta$.

### 2.3. Filtración entre niveles

La cota [77, (6)](77_cuenta_de_salidas.md) vale en ambos sentidos. Para el inferior se inserta el corte de desplazamiento $y$. Para el superior [74, (5) y §4](74_cortes_con_dos_leyes.md) permiten, en unidades $s_d$, a lo sumo
$$
  \sup_{v\ge0}\big\{C\ell^{2\eta}\sqrt{1+v}
               +C\ell^\eta-cv^2/(1+v)\big\}\le C'\ell^{4\eta}
$$
porque $v^2/(1+v)\ge v-1$. Los orígenes trasladados por $y$ ya están cubiertos por la ventana simultánea. En una ley pura se deduce [77, (7)](77_cuenta_de_salidas.md) y los testigos de nivel $l$ son testigos al nivel $h$, pues $s_l/s_h\le 2^{-1/3}$.

Sea $\mathcal F_i$ la información de las primeras $i$ filas del ambiente real. Para cada celda gruesa $I$ de nivel $h$ defino $Y_I$ como la cuenta local del ensayo restringido con pisos de [77, §3](77_cuenta_de_salidas.md), cero si $g_0$ es idénticamente $-\infty$ en $I$. Esta cuenta se define en todas las realizaciones. En el acierto simultáneo, [74, (4)](74_cortes_con_dos_leyes.md) retiene el corte en $I+[-\ell^{2\eta}w_{h-l},\ell^{2\eta}w_{h-l}]$, pues el error adicional de la recta es $\le 2Rw_m(h-l)/(m-l)\le C_R w_{h-l}$. Por ello existe un evento de fallo $E$ de potencia arbitraria con
$$
 N_l\le \sum_I \mathbf1_{\{I\text{ activa a nivel } h\}}Y_I
                 +C_R(1+\ell^{2\nu/3})\mathbf1_E .
$$
Los indicadores de actividad en la suma son $\mathcal F_{m-h}$-medibles. La cuenta $Y_I$ utiliza además las siguientes $h-l$ filas. En sus unidades el paso es $r=(l/(h-l))^{2/3}\in[\ell^{-1/15},1]$ y el margen $T\sqrt r$. Por (5) se tiene $\mathbb E(Y_I\mid\mathcal F_{m-h})\le C\ell^{40\eta}$ sin imponer $E^c$. Las celdas recortadas en una punta y los testigos compartidos sólo pueden dar sobreconteo. Tras a lo sumo $\lceil11\nu\rceil+1$ pasos se llega a $l>m/4$. Como $40(11\nu+2)<600\nu$ para $\nu\ge1$, resulta [77, (4)](77_cuenta_de_salidas.md) y se absorben los fallos eligiendo antes un orden mayor.

## 3. Separación y copia de núcleos

En [78, §2](78_separacion_de_salidas.md), para cada corte se puede aplicar [74, (4)](74_cortes_con_dos_leyes.md) desde el extremo más lejano, con altura mínima $\ell^{\kappa/4}$. El desvío de la interpolación es $\le C\ell^{\eta/2}w_j$. Sus desplazamientos están en el intervalo convexo de las puntas. Al cubrir todo el tramo de una fila se agrega a lo sumo $\lambda$ al margen, lo que cabe en $\ell^{2\eta}w_j$. Esto incluye los cortes en filas vacías del libre. En los intervalos ampliados disjuntos se copian las marcas o los **incrementos** brownianos por fila, completando con procesos frescos separados. Se obtiene independencia exacta de las copias completas. La igualdad de los núcleos con el original en sus respectivos cuadrados requiere localización en ambos ambientes, y se paga por unión.

Para verificar [78, (1)](78_separacion_de_salidas.md), en el caso no trivial $m/l\ge c_R\ell^{192\eta}$ y con $b=\lceil l\ell^{90\eta}\rceil$ quedan $n'=m-l-b\ge m/2$ filas iniciales. Las últimas $b$ filas del prefijo tienen $w_b\asymp\ell^{60\eta}w_l$. Para los intervalos deterministas de [78, (3)](78_separacion_de_salidas.md) los márgenes de corte y copia juntos son $O(\ell^{62\eta}w_l)$, menores que la separación de orden $\ell^{70\eta}w_l$. La ventana para el núcleo tiene longitud $\le\ell^{3\eta}w_b$.

Si $g_0$ es idénticamente $-\infty$ en alguno de los intervalos, el suceso de [78, (3)](78_separacion_de_salidas.md) es imposible. En los otros casos, fijadas las primeras $n'$ filas, los máximos $Z_i$ con copias son independientes y las pruebas en los dos lados están fijas. Para un intervalo de longitud $2Ts_l$ el costo en la referencia es $\le C\ell^{6\eta}2Ts_l/s_b\le C'\ell^{-14\eta}$ por [63, (1)](63_densidad_uniforme.md). El costo de pasar al real por [29, (4)](29_varias_sustituciones.md) con paso $\ell^{-1/6}$ y [77, (2)](77_cuenta_de_salidas.md) es $\le C(1+\ell^{6\eta})\ell^{-1/6}$ en los dos extremos, incluidos los límites izquierdos. La suma queda bajo $\ell^{-12\eta}$. En el acierto, la actividad simultánea exige $|Z_i-Z_1|\le Ts_l$ para todos. Se fija $Z_1$ en la ley de copias dada $\mathcal F_{n'}$ y se usa la cota para los demás. El máximo global $a_l$ queda fuera del condicionamiento.

Un grupo demasiado ancho fuerza los bloques deterministas de [78, §4](78_separacion_de_salidas.md) para algún índice inicial. Con $q_*$ bloques fijos, $q_*\ell^{70\eta}=o(\ell^{128\eta})$ y los huecos entre activos de un grupo admiten a lo sumo $\lceil\ell^{12\eta}\rceil-1$ índices inactivos seguidos. La unión en $O_R(1+\ell^{2\nu/3})$ índices cuesta lo permitido eligiendo $12\eta(q_*-1)>A+2\nu/3+1$ antes de aumentar $\ell$. La separación se obtiene así para el prefijo original. En lo que sigue se puede descartar el fallo observando únicamente ese prefijo, sin retener las copias auxiliares de esta prueba.

## 4. Una selección para los dos máximos

Considero un paso de [79, §2](79_tasa_con_dos_perfiles.md) con $m>m_b$, $n=m-l$ y $l>m_b$. Se tiene $d=\lfloor l/2\rfloor$, $q=l-d$, $m_b/3\le d\le q\le2d$. En el último cambio se usa $m_b/3\le l\le m_b$. Si $n>0$ entonces $n\ge m/2$. Para la salida fija $y$, llamo $V_\sigma(y)$ al máximo con la prueba de entrada, antes de sumar $g_0$ y dividir por $s_m$. El índice $\sigma$ vale $l,d$ o $0$ según el término. Se puede usar una misma realización de las primeras $n$ filas reales y completar con filas independientes para cada ley. En el acierto simultáneo para $n>0$,
$$
\begin{split}
 |V_l(y)-F_n(y)|&\le C\ell^{4\eta}s_l,\\
 |V_d(y)-F_{n+q}(y)|+|F_{n+q}(y)-F_n(y)|
                   &\le C\ell^{4\eta}(s_d+s_q),\\
 |V_0(y)-F_n(y)|&\le C\ell^{4\eta}s_l
                     \quad\text{en el paso final}.
\end{split}
$$
La segunda línea usa [77, (6)](77_cuenta_de_salidas.md) primero en las alturas $(n+q,d)$ y luego en $(n,q)$ dentro de la ley real. Se cumple $n+q\le m$ y $|x-y|\le C_R w_{n+q}$ aun si $q/m$ es muy chico. El mismo apoyo en toda la ley real permite dar el segundo paso sin error lineal. El perfil $F_{n+q}$ sólo sirve para demostrar la cota. La selección se hace siempre con $F_n$.

Como $s_q+s_d\le 2s_l$, al añadir $g_0$ la salida óptima debe tener $A_l(y)\ge a_l-C'\ell^{4\eta}s_l$. Se comparan puntos con $g_0$ finito, entre ellos uno que realiza $a_l$. El margen $T=\ell^{10\eta}$ cubre ambas leyes. La afirmación se usa al estimar la probabilidad de perder el máximo para cada una por separado. Con $n=0$ basta el único grupo $J_G=I_m$.

Por [74, (8)](74_cortes_con_dos_leyes.md), trasladando por $y$, los desplazamientos de ambos cortes distan de $y$ a lo sumo $\ell^{8\eta}w_q$. En el paso final sirve allí (7) con radio $\ell^{6\eta}w_l$. En el primer cambio, $n=0$ y el primer argumento es la entrada original. La ampliación de [79, §3](79_tasa_con_dos_perfiles.md) conserva todo lo requerido. Admitir salidas en la envolvente $J_G$ de las celdas sigue respetando el dominio $I_m$.

## 5. Condicionamiento y producto

Sea $B_l$ el evento de diámetros permitidos, de $\mathcal F_n$, seguro en el primer paso para $\ell$ grande. Allí se tiene para cada altura posterior $j=q,d$ o $l$
$$
  \frac{|I_G|}{w_j}\le 3^{2/3}(\ell^{128\eta}+2\ell^{9\eta})
                            \le U=\ell^{130\eta}.
$$
Para $n>0$ conviene escribir expresamente
$$
 F_n(u)=\max_{x\in I_m}\{f(x)+\widetilde C_{0,n}(x,u)\}
                          \qquad (u\in I_G)
$$
también en $I_G\setminus I_m$, según la convención de [77, §3](77_cuenta_de_salidas.md). Recortar allí el dominio del corte podría perder el óptimo. En el prefijo la desviación relativa de duración es $O_R((1+\ell^{9\eta})m^{-1/3})=o(1)$ y en las demás piezas es $\le 2Uj^{-1/3}=o(1)$. Así todos los ensayos con pisos tienen núcleos reales acotados de norma integrable. Cada grupo contiene algún punto de $g_0$ finito por la actividad, o por la definición del grupo único.

Dados los primeros $n$ procesos, el ancho añadido por lado a $J_G$ para localizar y luego copiar en una fila posterior es $\ell^{9\eta}w_l+\ell^{2\eta}w_j$. Dos veces este valor es menor que $\ell^{12\eta}w_l$, la separación mínima. Las regiones son deterministas tras fijar $\mathcal F_n$. En cada ley se pueden usar copias independientes por grupo y por banda, también cuando las dos bandas consecutivas tienen la misma ley. La localización en el producto original se hizo antes de esta operación. El prefijo permanece común.

Más explícitamente, en $B_l$ denoto por $p_{G,\sigma}(z)$ la probabilidad condicional de que el valor normalizado del grupo con las copias completas sea $\le z$. Para cada término se tiene
$$
 \sup_z\left|\Pr\{M(\sigma)\le z\}-
       \mathbb E\left[\mathbf1_{B_l}\prod_G p_{G,\sigma}(z)\right]\right|
                       \le C_A\ell^{-A}.                         \tag{R1}
$$
En efecto se paga $\Pr(B_l^c)$ y la probabilidad de que, en $B_l$, el máximo original y el de las copias difieran. La selección, la localización de cortes y la viabilidad se pagan con sus probabilidades **incondicionales**. Para la copia se puede usar además una unión condicional en las bandas y grupos fijados por el prefijo. Basta elevar la potencia de fallo en más de $2\nu/3+1$ por el número determinista de celdas. En el producto de (R1) se integra la ley completa de las copias. Condicionar también en haber conservado el máximo introduciría una dependencia entre grupos. El prefijo tiene la misma ley para los dos términos, de modo que las dos esperanzas de (R1) se pueden restar con el mismo dato y el mismo indicador.

## 6. Costo por grupo y suma

En las tres bandas sea $c_G$ el centro de $I_G$ y $D_G=(I_G-c_G)/w_q$. En las unidades de la banda que cambia, el perfil terminal tiene ley condicional
$$
 H_G(\xi)=\max_{y\in J_G}
   \left\{\frac{s_d}{s_q}
       P_d\left(\frac{w_q}{w_d}\xi,\frac{y-c_G}{w_d}\right)
                      +\frac{g_0(y)}{s_q}\right\},
                  \qquad \xi\in D_G.
$$
Es finito y continuo. La diferencia en dos argumentos se domina por el módulo de continuidad uniforme del núcleo multiplicado por $s_d/s_q$. El mapa desde el núcleo es Lipschitz y sumar $t$ al perfil equivale a sumar $(s_q/s_d)t$ al núcleo. Los argumentos están en $[-U,U]$ y $32(U+1)\le d^{1/3}$. Por [76, (1)](76_traslacion_de_la_hoja.md) el costo en variación es $\le CU^4(s_q/s_d)|t|$ y $s_q/s_d\le 2^{1/3}$.

La entrada fija es $F_n(c_G+w_q\xi)/s_q$ o, en el primer paso, la prueba $f$ en las mismas coordenadas prolongada por $-\infty$ fuera de $I_m$ en la variable física. La banda intermedia es independiente de $H_G$ dada $\mathcal F_n$. La primera cota de [77, (2)](77_cuenta_de_salidas.md) da $\delta\le C\ell^{-\gamma_J}U^{p_0}$. Se aplica [73, (3)](73_traslacion_vertical.md) a la ley condicional con umbral $zs_m/s_q$ para la función de distribución evaluada en $z$. Esto da [79, (3)](79_tasa_con_dos_perfiles.md) sin multiplicar el error por $s_m/s_q$.

En el último paso [75, (5)](75_tasa_puntual.md) acopla la banda completa en un cuadrado centrado de lado $U$ en sus unidades. Los perfiles ya están fijados. Se puede preparar una familia de acoplamientos independientes del prefijo indexada por los posibles grupos, trasladando las coordenadas de cada uno. El error sobre los máximos es $\le C_A\ell^{-\gamma_J}U$ salvo fallo de potencia arbitraria. La densidad de la referencia está acotada por $CU^2$ por [63, (1)](63_densidad_uniforme.md), pues $U l^{-1/3}=o(1)$. Por inclusiones se paga $C_A\ell^{-\gamma_J}U^3+O_A(\ell^{-A})$, suficiente para el mismo costo. Si $m\le m_b$ se usa este argumento directamente en el compacto fijo o en el punto, con la proyección gaussiana de [66, §3](66_estimaciones_osbd.md) para las alturas puntuales pequeñas.

Finalmente
$$
 \left|\prod_G p_{G,\sigma}(z)-\prod_G p_{G,\tau}(z)\right|
             \le\sum_G|p_{G,\sigma}(z)-p_{G,\tau}(z)|
$$
para los dos términos $\sigma,\tau$ del paso. En (R1) se usa $\mathbb E[\mathbf1_{B_l}\#\{G\}]\le C\ell^{600\nu\eta}$ por [77, (4)](77_cuenta_de_salidas.md) o por el grupo único. Con $O_\nu(\log(2+\ell))$ comparaciones, la pérdida de exponente es $[130(p_0+4)+600\nu]\eta$ más el logaritmo. Queda margen estricto por [79, (2)](79_tasa_con_dos_perfiles.md). Se fijan $J$, luego $\eta$ y los órdenes de excepción antes del límite. No hace falta compartir el acoplamiento entre pasos de la serie.

## 7. Alcance de la transferencia

Para ambos signos de las perturbaciones en [66, §2](66_estimaciones_osbd.md) se toma la caja externa $[u-B\Lambda,v+B\Lambda]$ y la interna $(u+B\Lambda,v-B\Lambda)$, con $\Lambda=\log(2+\ell)$. Se usa [61, (1)](61_bordes_logaritmicos.md) con parámetro $2B$, manteniendo el centro nominal. La diferencia con visitas es $\le C_A\Lambda/s_m$ en toda la ventana salvo fallo de potencia arbitraria. Al trasladar los umbrales contra la referencia original se paga $O_R(\Lambda/s_m)=O(\ell^{-\gamma})$. Vale para altura cruda y con piso. Para OSBD y visitas, el cambio a las dos medias del plano se acota por $(m|\Delta A|+2R w_m|\Delta B|)/s_m=O_R(\ell^{-\gamma})$ por [66, (6)](66_estimaciones_osbd.md) y [72, §5](72_potencia_casi_media.md). El libre conserva su propia calibración.

La estimación se puede integrar sobre datos externos que preservan la ley de cada ambiente. Las dos pruebas pueden depender una de otra. Los perfiles de reinicio de OSBD sí admiten selección con los relojes por el encierro simultáneo. En el ejemplo de [79, §1](79_tasa_con_dos_perfiles.md) se usa una entrada común y, en caso de infinitas salidas, se entiende que el negativo de los umbrales, prolongado por $-\infty$ donde no hay restricción, es semicontinuo superior en el dominio y tiene máximo real. La conclusión es uniforme sobre ensayos de leyes. No provee un acoplamiento uniforme del campo ni autoriza seleccionar ambas pruebas con el ambiente ensayado.
