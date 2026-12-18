# Revisión independiente de [250] · Activación de las sumas seleccionadas

**14 de diciembre de 2026. Dictamen favorable.** Revisé [250](250_probabilidad_de_activar_los_nodos_seleccionados.md), SHA-256 abreviado bfe9a02ea9cba2c4. Se sostienen (3) y (1) sin invocar [249] ni una cota para la interacción mixta. Para (2) tomo como entrada [249, (1)](249_test_exterior_de_soporte_pequeno.md), ddaf3d3136cedcc1. No encontré una implicación inválida ni una corrección necesaria en las potencias.

La raíz, los intervalos de filas, la frontera, los parámetros de la malla y las particiones se fijan antes de observar los relojes. La cota (1) es para la unión en los órdenes positivos hasta $n$ fijo, los intervalos de índices y los filtros de [156, §2](156_cambios_sucesivos_en_una_malla.md). Las constantes son uniformes en los datos deterministas del rango fijado, con dependencia permitida de los márgenes, el grado polinómico y el compacto de $\lambda/\ell$. Esta uniformidad no permite juntar todas las raíces o todos los grupos $A,J$ elegidos mirando los relojes. En (3) los extremos de la raíz de $M'$ filas son deterministas. Los dos cortes internos pueden depender de toda la realización.

## 1. La banda con presupuesto mayor que su escala

Se debe repetir el transporte de [136, §2](136_precio_de_dos_omisiones_en_la_malla.md), porque su (3) exige $u\le K s_r$, que aquí puede fallar. Fijo $i,r$ y llamo $u=K_0s_H$, $h=9r$, $B_r=(H/r)^{1/3}$. La altura $h$ crece al menos como potencia, $h/M'=o(1)$ y la entrada en la banda es una frontera con márgenes macroscópicos. Para [08, (2)](08_geometria_minima.md) se tiene
$$
 h^{-1/3}\sqrt{\Lambda+u/s_h}
 \le K r^{-1/3}\sqrt{B_r}
 =K H^{1/6}r^{-1/2}\le K'\ell^{-1/12}.
$$
Sirve el extremo $r=\ell^{1/2}/50$, $H=\ell$. Por tanto, en la caja vieja para todas las testigos y en la nueva para todo óptimo, las duraciones están en el mismo intervalo determinista
$$
                   h\lambda\pm K_1 w_r\sqrt{B_r}.
$$
Se aplica la duración a cada marginal y se suma el fallo. No hace falta independencia de ambas cajas.

Sean $V,\widehat V$ los libres de la banda entre dos cortes y $L,\widehat L$ los libres totales. Para $v$ en el intervalo anterior la escala de [113, (1)](113_colas_de_charlier_por_el_semigrupo.md) es $\sqrt v\,h^{-1/6}\asymp s_r$ y el centro común es $v+2\sqrt{hv}$. Su derivada en $v$ es acotada. El redondeo interior y exterior a paso uno cambia el centro en $O(1)$ y conserva $v\ge h$ para $\ell$ grande. Se incluyen las puntas de la duración total en la rejilla. Con grado fijo ampliado para contener el tiempo $M'\lambda$, la unión polinómica y la monotonía dan $|V-\widehat V|\le K_2s_r$ simultáneamente, incluidos los dos lados de cada marca. El centro a la duración efectiva evita cargar un resto de Taylor que podría alcanzar el orden de $s_H$.

Al reoptimizar el nuevo óptimo en la banda vieja resulta $\widehat L\le L+K_2s_r$. Cada testigo vieja reoptimizada en la banda nueva pesa al menos $L-u-K_2s_r$ porque su restricción a la banda vieja pesaba a lo sumo $V$. Así su déficit nuevo es $\le u+2K_2s_r\le K's_H$. Se conservan las partes exteriores y **los mismos dos cortes con sus lados**. Si un tiempo deja de ser de marca sigue siendo un corte. Sólo se pide omisión en la banda vieja.

## 2. Qué información construye los pares de celdas

Tomo $0<\delta<\min(2c_2/3,\epsilon/2)$. Para $\Delta=w_H\ell^\delta$,
$$
 \frac{\Delta}{w_{M'}}\le C\ell^{\delta-2c_2/3},
 \qquad
 \frac{K's_H}{\sqrt\Delta}=K'\ell^{-\delta/2}\le\ell^{-\delta/3}.
$$
Esto habilita [119, (3)](119_anticoncentracion_con_testigo_de_un_solo_lado.md) en la entrada, con partición determinista y presupuesto $K's_H$ en la caja nueva. Dado el exponente de fallo deseado $A_*$, basta un momento fijo de orden $p>A_*/\delta$ para que haya a lo sumo $\ell^\delta$ celdas relevantes salvo ese fallo. Los polilogaritmos del transporte se eligen antes de aplicar esta cota.

Por cada celda se necesitan a lo sumo $C\ell^\delta B_r^2$ entradas finas porque $w_H/w_r=B_r^2$. Para una entrada fina $U$ se cubre **todo** el intervalo
$$
     U+h\lambda+[-K_1w_r\sqrt{B_r},K_1w_r\sqrt{B_r}]
$$
recortado al horizonte. Cuesta $\le K_3\sqrt{B_r}$ celdas de ancho $\le w_r$. En particular, determinar las salidas permitidas no requiere conocer la duración efectivamente usada por la testigo vieja. Se pueden incluir los puntos de división en las dos celdas adyacentes y truncar por orden temporal en caso de exceso. La lista siempre tiene longitud $\le K_4\ell^{2\delta}B_r^{5/2}$ y es función de la caja nueva.

En el acierto conjunto, la omisión inicial obliga a que en algún par de esa lista la canónica privada vieja omita $i$. Se paga la probabilidad del fallo y se retiran **todas** las condiciones de acierto antes de fijar la caja nueva. La banda vieja es independiente de esa caja, que sólo lee su exterior y la copia. No hace falta conservar en esta etapa el selector, los pesos o el óptimo anterior.

Para centros $z,z'$ de un par se toma $\theta=(z'-z)/h$. Incluso con recortes,
$$
 \left|\theta/\lambda-1\right|
 \le C K_1 w_r\sqrt{B_r}/(r\ell)=O(K_1\ell^{-1/12}).
$$
Con esta pendiente los centros cumplen exactamente el requisito de [08, (6)]. Usar siempre la pendiente de la raíz podría violar ese requisito. Los anchos son $\le w_h$, la fila central tiene márgenes de proporción fija y $h\ge\ell^\gamma$ para cualquier $\gamma<1/2$ fijo y $\ell$ grande. La cota de $K/\ell+O_{A_*}(\ell^{-A_*})$ cubre **todos** los cortes en ese par. Esta entrada requiere la cota puntual por fila de [08, §5] y su paso a celdas por recortes. Ver [auditoría de conteos, §5.4](auditoria_coeficiente_conteos.md) y [revisión de 08, §6](revision_08.md). La dispersión de [112] por sí sola no daría ese precio.

Se suma sobre la lista ya truncada. Las excepciones pueden absorber el número polinómico de pares y las posteriores sumas en filas. El costo principal es $K\ell^{-1+2\delta}B_r^{5/2}$, que da (3) por $B_r^{5/2}=(H/r)^{5/6}$ y la holgura en $\delta$.

## 3. Del selector a la omisión heredada

Para $p_0=\max J-f\le C_0 H$ la raíz reducida de [152, §2](152_seleccionar_nodos_con_los_dos_exteriores.md) tiene $M'=M-p_0\sim M$. En las primeras $f$ filas se restringe a $[0,M'\lambda]$. En las posteriores a $\max J$ se toma $[p_0\lambda,M\lambda]$ y se resta $p_0\lambda$ al tiempo. Son filas independientes de tasa uno. Tanto $f$ como $M'-f$ son de orden $M$, de modo que el corredor ampliado, las celdas y los nodos caben para $\ell$ grande por $K w_M=o(M\ell)$. En ese dominio $C(x)$ y $C_A(x)$ usan exactamente los datos de prefijo de la raíz original.

En cada partición el máximo de $R$ se alcanza dentro del corredor en la regularidad de [08, (2)]. Por [07, (MC3)](07_tres_brazos.md), invirtiendo tiempo, lados y filas en la segunda cara, los incrementos de las dos caras tienen pendientes opuestas $\pm(1+\lambda^{-1/2})$ y errores $\le K s_H$ en cada celda. Su ancho $w_H$ cabe con margen en ambas escalas. El mejor punto de división está pues a $\le K s_H$ del máximo. Un extremo izquierdo seleccionado pierde a lo sumo otro $K_1s_H$, y pasar al nodo admisible de esa misma celda cuesta $\le K s_H$. Así se obtiene $R(x_j)\ge\bar L-K_0s_H$ para todos los índices seleccionados de todas las particiones utilizadas. Aquí bastan el módulo y el criterio de selección. La estimación de cuántos nodos se seleccionan no interviene.

Una suma de orden positivo distinta de cero tiene un producto no nulo. Cada factor de ese producto exige su selector y $W_j\ne0$. Si $g(x_j)=0$ los dos términos de [125, (3)](125_desplazamientos_en_una_malla_y_momentos_del_peso.md) coinciden. Con los cargos nulos, $g=[C-C_A]_b\ge0$, de modo que $W_j\ne0$ exige $C_A(x_j)<C(x_j)$, incluida la posibilidad $C_A=-\infty$. Toda óptima de ese prefijo omite alguna fila exigida. Tomamos su canónica inferior y la completamos por una cola óptima del reducido. La cadena completa tiene déficit $\le K_0s_H$ y sólo su prefijo necesita ser canónico.

Poniendo $t_i=\min(H,f-i)$ se tiene $t_i\ge m\ge\ell^{1/2}$ y, eventualmente, $t_i/50\le r_i=\lfloor t_i/20\rfloor\le t_i/20$. Incluso $9r_i<(f-i)/2$. La banda cabe en el prefijo y conserva margen macroscópico en la raíz reducida por $H=o(M)$. Puede alcanzar filas posteriores a $f-m$. La condición $A\subset[1,f-m]$ se usa para el desplazamiento en [125], mientras que el ensayo de omisión se hace en el prefijo hasta $f$ y fuera de esa desintegración.

Entre dos cruces propios, la restricción es óptima por sustitución y hereda los últimos cruces. En efecto una mejora de peso o un óptimo privado con un cruce posterior mejoraría el peso o contradiría la maximalidad de ese cruce en el prefijo. Se trabaja en la rejilla común, subdividiendo los pasos verticales y conservando el lado de cada corte, como en [tomo II, 02, §2, prueba de (TRm)](manuscrito_forma.md). Las columnas de las otras filas son vacías en la restricción y suprimirlas conserva las marcas recogidas. Así la canónica privada omite la fila $i$ requerida en (3), aunque la concatenación tenga déficit positivo respecto de $\bar L$.

Como control finito de esta última propiedad enumeré las 19 531 palabras de hasta seis letras en cinco filas. Maximicé sobre todos los cortes ordenados y tomé los últimos cruces coordenados. En las 195 310 restricciones a dos o más filas consecutivas se conservaron los cruces, también tras proyectarlos al borrar las columnas vacías. Hubo 14 611 palabras con empate en los cortes y 28 819 restricciones de duración cero. El fundamento general es la sustitución anterior.

En consecuencia la activación conjunta está contenida, salvo excepción arbitraria, en la unión únicamente sobre $i\in A$ de los sucesos de (3) con sus radios fijados. Los $f-i$ son distintos y $|A|\le H$. La suma de $(H/r_i)^{5/6}$ cuesta
$$
 C H+C H^{5/6}\sum_{j=1}^{\lfloor H\rfloor}j^{-5/6}\le C'H.
$$
Esto prueba (1) sin un factor por la malla. Sólo se usaron las definiciones de las sumas, el selector y estimaciones del libre. El orden cero y los productos sin selector quedan fuera de esta afirmación.

## 4. Test exterior y cierre de (2)

En [156, §§2–5] las fórmulas (2)–(7) preceden al uso de [155]. En el rango presente $Q_H=q_H$, $b=B=\lceil\ell^\xi\rceil$, $\sqrt\lambda\,\ell^\eta\le d\le s_m\ell^{-\eta}$ y $b\le d\ell^{-\eta}$, en particular $20b\le d$ para el uso de [136, (5)] en la duración. Se mantienen los cargos nulos de [126, §§1–2 y 4](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) y [136, §1]. En la regularidad $2\Psi_0=D_J$, y con el signo de [117, (1)](117_diferencias_mixtas_con_exigencias_previas.md) la interacción es $D_A+D_J-D_{A\cup J}$. La inviabilidad completa cuesta a lo sumo $M e^{-\lambda}$ reservando una duración $\lambda$ por fila.

En $\mathbb E[S_a\Psi_0]$ se sustituye $S_a$ en esperanza según [156, (4)]. La media de cada suma seleccionada de orden positivo es despreciable por [156, (3)] aplicado a la constante uno. Esto permite retirar constantes y separar la duración del residuo
$$
 Z_J=D_J-\mathbb E D_J-\kappa_Dp'(\lambda)(V_J-\mathbb E V_J).
$$
Para cada suma seleccionada $U$ se toma $t=C_{\alpha,n}\ell^\alpha T_H^a$ y $Y=\max(-t,\min(t,U))/t$. Es un test exterior. Los pesos sólo leen las primeras $f$ filas y los selectores añaden las de índice $\ge\max J+1$. El recorte es determinista y conserva el cero. No se incluye ningún indicador de viabilidad o regularidad global en $Y$. Para retirar el recorte basta [156, (2)] y los momentos polinómicos de los conteos totales, pues $n$ es fijo y los pesos y números de términos tienen cotas polinómicas.

En [249, (1)] se toma $l=f$, $g=\max J+1$ y longitud $|J|\asymp H$, con $\ell^{1/2}\le |J|\le\min(\ell,M\ell^{-c_2})$. El retardo de una sola fila a la derecha está admitido. El retardo de potencia se exige en sus piezas interiores auxiliares, no al test sobre $J$. Por (1), $\Pr(Y\ne0)\le C_{\rho,n}\ell^\rho q_H$ en la ley ordinaria. Luego el producto con $Z_J$ cuesta, salvo error arbitrario,
$$
 C_{\epsilon',\alpha,\rho,n}\ell^{\alpha+\epsilon'+\rho/2}
 T_H^a q_H\left(H^{-2/3}\sqrt{q_H}+H^{-1}+s_H^{-1}\right).
$$
Se eligen las pérdidas con suma menor que $\epsilon$. La mejora por soporte sólo afecta al primer sumando del paréntesis.

Para la duración se conserva [156, (7)] en la combinación de sumas de (4). Como $p'=-1/[\sqrt\lambda(1+\sqrt\lambda)^3]$, $\kappa_D$ es acotado por [03, (7) y (13)](03_puente_todas_las_escalas.md) y $\ell^{-2}w_H=q_H H^{-1/3}$, el precio sin pérdidas es $T_H^{a-1}q_H^2 H^{-1/3}b/s_H$. Por [156, (5)–(6)] quedan $L_H((d/s_m)^4+b/d)$ en los errores iterados y $L_HT_H^n$ en el resto. La suma finita con $T_H\le1$ da exactamente (2). Es una cota del módulo de la media bajo la ley ordinaria, sin estimar la media del módulo ni condicionar en la activación.
