# Revisión independiente de [283] · Duplicación a radios arbitrarios

**15 de diciembre de 2026 UTC. Dictamen favorable.** Verifiqué [283](283_duplicacion_uniforme_de_la_variacion_de_velocidad.md), SHA-256 abreviado 01d226b9681188ca. Se sostienen (1), (2) y el módulo de Hölder para $C_M$, con umbrales comunes en cada compacto de precios reducidos negativos. No encontré una brecha que requiera modificar las hipótesis del teorema. Conviene anticipar en (6) la condición de centros deterministas que ya se recuerda en §5. La diferencia importa si se usa esa estimación por separado.

## 1. Fuentes y dependencias

Tomé [282](282_transitos_en_unidades_del_eje_y_escala_local.md), 3d1fa026e6cc9e0e, con su [dictamen favorable](revision_282.md), incluidos el dominio de listas de §2 y la comparación de primera norma en una sola duración. Cotejé [279, (1)–(2)](279_viaje_uniforme_y_perfil_browniano_sin_grado.md), 4f5f067faf61517a, con la [precisión de orientación](revision_279.md), [271, §1](271_secantes_uniformes_en_precios_y_velocidades_reducidos.md), c7842253db8d9aeb, [268, §1](268_modulo_estirado_uniforme_de_la_velocidad.md), b426b9325e78f91f, y [208, (3)–(5)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd. Basta la separación original en [271, (1)] a un exponente fijo.

En la auditoría de densidad fija consulté en sólo lectura las siguientes versiones.

* [01, geometría y acceso](../../avances/auditoria_kpz/prueba/01_modelo.md), 93ea5f5cd5d0db5a, y [04, masa y martingala](../../avances/auditoria_kpz/prueba/04_listas.md), 8498e4198f10e151. Uso la adaptación de [282] en unidades del eje.
* [20, inmovilidad](../../avances/auditoria_kpz/prueba/20_inmovilidad.md), 66f91f32d30bd314, y [21, duplicación](../../avances/auditoria_kpz/prueba/21_duplicacion.md), c5bc3bcceeb6fc60, con [segunda lectura de ambos](../../avances/auditoria_kpz/lecturas/losa_corta.md), 75b18cfcaf7b01ff.
* [22, Radios](../../avances/auditoria_kpz/prueba/22_escalas.md), c4a38a55157ccb45, y [III.85, §1](../../avances/objetivo_2/manuscrito_forma.md), 1c082de9ff1a19bb, con [lectura de III.80–85](../../avances/auditoria_kpz/lecturas/duplicacion.md), 29c2f67f02fa273d.

Las dos últimas lecturas comprueban los argumentos en el interior dados sus insumos. Aquí se aplican las estimaciones uniformes de [282] y se verifica el piso de fluctuaciones mediante [279]. No se reutilizan constantes de compactos físicos para $Mp\to-\infty$.

## 2. Cuantificadores y losas

La negación de un triple común de umbrales $M_0,h_0$ y cota $C$ permite imponer $M_i\ge i$, $0<h_i\le1/i$ y cocientes mayores que $i$ a la vez. Cabe extraer $h_i$ decreciente. Se fija antes una ampliación compacta que contenga $[p-3h,p+3h]$. Por [271], $C_M(p)=p^{-2}+O(M^{-3})$ y $M_p=M/\sqrt{C_M(p)}\asymp M$, con precio exacto $r(M_p^{-2})=Mp$. La expansión garantiza acotación de las velocidades. No se resta su error para calcular una variación a radio arbitrario.

En la notación de [279] se tiene para $x=-n<0$ la variable $S_n/M$ anclada en cero. Para $x=n>0$ se tiene $-S_n/M$ con ancla en $n$. Tras dividir por $\sqrt n$, en cualquier subsucesión con $n,M\to\infty$ y $M_p/M\to\lambda$ el límite es normal de varianza $\lambda^2$, acotada por arriba y separada de cero. Las primeras medias positivas convergen por la distancia de Wasserstein. Esto da el primer piso de (4) uniformemente para $n,M$ grandes, y se cubren los $n$ acotados con la constante aditiva. Si $n/R\to a>0$ finito, la varianza del límite en unidades $B$ es $a\lambda^2$. Hay entonces piso positivo de la cola para cada $L$ fijo. Basta la ley de un perfil por vez. El razonamiento también cubre $h$ menor que toda potencia de $M^{-1}$.

En (3), para cada entero $N$ fijo se tiene finalmente $NTw_h\le R$ y $U_p(NT)\le 2CB$. El índice inicial puede depender de $N$. Se eligen primero un radio y una tolerancia de tránsito por [282, (4)] hacia $\lfloor c'NT\rfloor$. Se retira luego la entrada por (2) de esa nota en el radio determinista, incluyendo una fila por redondeo, y se aumenta $D$. Para esa franja se elige $D'$ por [282, (5)] en ambas orientaciones. Los dos valores son independientes de $N$.

Bastan $k=O(1+D/\delta)$ traslaciones enteras por sección, aunque $c'T$ tenga parte fraccionaria. La ausencia en una celda con origen libre es decreciente al agregar marcas, pues se puede conservar el movimiento y cobrar las permanencias extra. La asociación da simultáneamente probabilidad $\ge b^k$, primero en filas acotadas y luego por agotamiento. Se usan los incrementos independientes en las losas físicas de duración $M^2T$. Elegido $l\epsilon>D+2D'$, se fija $N$ para que
$$
 1-(1-b^{kl})^{\lfloor N/l\rfloor}>1/2 .
$$
Sólo después se pasa al índice grande para ese $N$. Los dos eventos del camino largo y sus tramos tienen intersección de probabilidad al menos $4/5$, de modo que hay contradicción sin condicionar el bloque de ausencias en el camino. Cada tramo exterior tiene un extremo temporal fijo. No se pide una cota de todos los subintervalos. Esta parte vale sin condición inferior en $T$.

## 3. Centros elegidos desde el futuro

Se puede hacer decrecer $\delta_i$ lentamente por diagonalización. En el cono finito la selección depende sólo de los relojes de la losa. Al trasladar el centro de $m$ a $x_l$ se traslada también la referencia de cero a $x_l-m$. Condicionalmente al futuro estricto de $lT$, el par formado por el éxito y el desplazamiento relativo conserva su ley, incluso en el valor ficticio por fallo. Esto da copias independientes entre losas, conjuntamente independientes del perfil inicial. Además $x_l$ es independiente del perfil a tiempo $lT$, aunque el éxito de esa losa puede depender de él.

Escribiendo $A_u(y)=H_y^p(u)-H_0^p(0)+py-uV_M(p)$, en éxito se tiene
$$
 A_{lT}(x_l)\ge A_{(l-1)T}(x_{l-1})-\delta_iB-O_l .
$$
Se vuelve al centro sobre el perfil de llegada. El error medio $O_l$ se estima sin imponer éxito. La discrepancia entre $km$ y $\lfloor c'kT\rfloor$ es menor que $k$, de costo $C\sqrt k$ por [282, (2)]. Si $E_k$ es el éxito común, al condicionar **sólo el piso inicial** de (4) en todos los relojes de las losas se obtiene
$$
 d\,\mathbb E[\sqrt{|x_0|/R}\,{\bf1}_{E_k}]
 \le C(1+\sqrt k/B)+k\delta_i+Ck(\sqrt{\delta_i}+1/B)+C/B .
$$
El límite superior se toma a $k$ fijo y su cota es común a todos los $k$. Para $k=1$ el desplazamiento en el fallo es cero. En cualquier límite subsecuencial de $D_i/R$, para cada $k$ se trunca primero la raíz del módulo a altura fija, se elimina el fallo de probabilidad $o(1)$ y se usa convergencia de las leyes producto. Al retirar el truncamiento queda ajuste uniforme de las sumas límite. La equicontinuidad de $\phi^k$ en cero fuerza $|\phi|=1$ en una vecindad, pues en cualquier punto de módulo menor las potencias tienden a cero. Dos frecuencias de cociente irracional fuerzan una constante y el ajuste de las sumas la obliga a ser cero.

## 4. Barrera y cruce caro

El cambio de precio cuesta el resto afín $T[V_M(z)-V_M(p)-(z-p)c']$ entre cero y $Thw_h=o(B)$, pues $M(j_z-j_p)=V_M(z)-V_M(p)$. Los destinos característicos cambian a lo sumo $Tw_h+1=o(R)$. Para cada sucesión determinista de $z$ admisibles, el testigo de §3 permite probar el equilibrio de ese precio. Las dos oscilaciones se pagan sin condicionar al éxito, con radio primero $\eta R+2$ y luego $\eta\downarrow0$. La segunda norma de [282, (4)] da integrabilidad uniforme de $X_z(T)/B$. Basta controlar la parte negativa en probabilidad, porque la media exacta es cero.

En una celda determinista de centro $b$ y radio $r_i=o(R)$ se inicia la lista $A_j=zj$. Al calcular $F_z(A)$ se resta **dentro de la esperanza** la variable $H_b^z(0)+zb$ de media cero. Así $0\le F_z(A)\le C\sqrt{r_i+1}$ incluso si $|b|\gg R$. La comparación de [282, §2] a duración final, tomando $b$ como referencia, da para su martingala libre $\mathcal M$ la cota
$$
 \mathbb E|\mathcal M_T|\le \mathbb E|X_z(T)|+C\sqrt{r_i+1}=o(B).
$$
El diámetro de la lista propagada no se restringe. Jensen y la maximal débil de Doob para $\mathcal M^+$ controlan la probabilidad de superar $\epsilon B$ por $\mathbb E\mathcal M_T^+/(\epsilon B-F_z(A))$ para índices grandes. La inversión para prefijos modifica la fila terminal a lo sumo en uno y el precio en $|z|=O(1)$. El desajuste de época para incluir una marca en el extremo abierto se hace tender a cero a $M$ fijo, conservando los dos lados de los saltos.

Escogidas celdas deterministas de radios $o(R)$ para los extremos probables del testigo, la suma de sus dos tramos y las cotas positivas dan módulos $o_{\mathbb P}(B)$ en todos los cortes. Las dos perturbaciones de precio aplicadas al prefijo dan desvío $o_{\mathbb P}(R)$ porque $B/h=R$. La envolvente determinista $\eta_i$ puede exigir también $\eta_i R\ge2$. La existencia de alguna barrera es medible dentro de su banda, aunque la selección anterior consultase relojes exteriores.

En (6) se traslada por $m-b$. La nueva fila inicial satisface $|a+m-b|/R\to d_0$. El evento de conexión es independiente del perfil a tiempo cero. Su intersección con una entrada superior a $(L+1)B$ mantendría probabilidad separada de cero si la conexión la tuviera en una subsucesión. Las dos oscilaciones cuestan $o_{\mathbb P}(B)$ sin condicionarlas. Resultaría $X_p(T)>B/2$ con probabilidad no despreciable, imposible.

**Precisión de alcance.** Conviene escribir «celdas deterministas» en el propio enunciado de (6). Sería falso permitir un centro elegido después de mirar todos los relojes. Por ejemplo, con $T=1$ y distancia $m+\lceil R\rceil$, en cada par de celdas puntuales hay probabilidad positiva de realizar los avances en la primera mitad y luego cobrar en la fila final suficientes marcas para superar $-LB$. Hay infinitas traslaciones con intervalos de filas disjuntos. Elegir la primera exitosa da conexión casi segura para cada índice, manteniendo el desfase normalizado tendiente a uno. En §5 se usa únicamente la probabilidad para cada par determinista y su invariancia por traslación.

## 5. Tramos, dependencias y simultaneidad

En la corona de desvío máximo entre $sR$ y $2sR$, el error terminal respecto de $a_n+c'T$ es $\le 2\eta_iR+1\le2R$. En el sufijo desde un máximo, eligiendo $z-p$ del signo del exceso de avance y módulo $h/4$, se obtiene
$$
 Z_p^{\rm suf}\le Z_z^{\rm suf}-(s-2)B/4+hTw_h .
$$
Si el máximo está antes de una marca, ésta se cobra en el sufijo. Se admiten ambos límites laterales. El prefijo a precio $p$ y los dos sufijos posibles se controlan con [282, (3), (5)] en la misma franja determinista de radio $2sR$ y velocidad $c'\in[0,M^2]$, a escala $C\sqrt s B$. Para $s$ grande según $L$ hace falta un exceso de orden $sB$. La suma en $s=2^kA$ da la cola de salida. Para $Y_n$ basta esta salida con $L=1$ y la franja central a nivel $AB$. En particular se obtiene $\mathbb E Y_n\le C_0$ antes de elegir $L$.

El desfase de cada par es en módulo $\lceil R\rceil+O(1)$ en ambos sentidos. Por traslación, $\mathbb E G_l^\sigma\to1$ uniformemente en los pares, sin exigir su acierto simultáneo. Se puede fijar $L>2(2C_0+44)$ y luego exigir $\mathbb E G_l^\sigma\ge1/2$. El recorte a las dos franjas de radio $AR$ deja las barreras intactas. Perder un máximo positivo o una conexión exige salida de la franja del destino. Hölder con los momentos de $Y_n$ da la diferencia en cada norma fija a costo $\le C_{L,q}e^{-d_{L,q}\sqrt A}$. Las regiones recortadas son disjuntas en fila y tiempo en cada clase módulo $\lceil4A+8\rceil$, incluso si una fila se inspecciona a tiempos distintos.

En la suma centrada de una clase, de orden par $2j$, cada producto que contribuye contiene a lo sumo $j$ índices distintos. La norma se acota por $C_j\sqrt{k_0}$ veces el máximo de las normas de orden $2j$. Para diferencias de recortes a radios $A$ y $2A$ se usan las clases de $2A$ y se centra la diferencia. Resulta costo $\le C_{L,j}A\sqrt k\,e^{-d_{L,j}\sqrt A}$, sumable en la sucesión diádica. Se recupera la suma original en norma a $k$ fijo y se conserva la cota común $C_{L,q}\sqrt k$.

La desigualdad para los caminos desde $x$ sí es simultánea. Si $k\ge1$ se tiene $|x|\ge(2k+1)\lceil R\rceil$ y el centro exterior de mayor índice tiene módulo $2k\lceil R\rceil$. El margen del otro extremo frente al centro más cercano es al menos $\lceil R\rceil-1$. Las barreras están ordenadas por la pequeña anchura relativa. El camino encuentra las elegidas de fuera hacia dentro por saltos unitarios, para cualquiera de los signos. En la coincidencia posterior a la marca se completa cada tramo pagando esa marca sólo en el tramo que termina.

Con $b>0$ pares conservados hay $b$ tramos internos de costo $\le 2-L$ en unidades de $B$, $b-1$ intermedios de costo $\le2+Y_j$ y dos extremos de costo $\le1+Y_j$ y $\le1+Y_0$. El costo fijo vale $4b$ y cada $Y_j$ se usa a lo sumo una vez. Los demás pares añaden términos no negativos. Con $b=0$ basta $Y_0$. Los instantes de encuentro se pueden escoger en la trayectoria porque las cotas de barrera cubren todos los cortes.

A orden $q>4$, $\mathbb E(D_k^\sigma-10k)^+\le(10k)^{1-q}\mathbb E|D_k^\sigma|^q\le C_{L,q}k^{1-q/2}$. La suma provee un único $F$ integrable para ambos signos y todos los orígenes. Por $|x|/R\le 4k+6$ se obtiene $Z_p/B\le F-30k\le F+36-6|x|/R$.

## 6. Duplicación y radios

Al tomar $z=p\pm3h$ se conserva el compacto ampliado. Se usa [282, (2)] para la entrada, sin pedir la escala de tránsito de (4) en esos precios. En la corona $2^l R\le |x|\le2^{l+1}R$ el máximo de $S_z(x)/B$ tiene norma $q$ a lo sumo $C_q2^{l/2}$. El costo medio por encima de $2^l$ es $\le C_q2^{l(1-q/2)}$, sumable a $q>2$. La perturbación gasta $3|x|/R$ adicionales y deja margen frente al descuento de seis.

Antes de promediar, por evolución y cancelación de la coordenada inicial,
$$
 \max_{x,\pi:x\to m}\{S_z(x)+Z_p(\pi)-(z-p)x\}
 =\frac{h_m^z(M^2T)-h_0^z(0)}M+pm-Mj_pT .
$$
Su media vale $T(V_M(z)-V_M(p))-(z-p)m$. Sumar ambos signos cancela exactamente $m$, sin pérdida de redondeo. El resultado es $T\int_0^{3h}w_u\,du\ge hT w_{2h}$. Si faltara (1), con $T=R/\sqrt{w_h w_{2h}}$ se tendría $Tw_h/R=\sqrt{w_h/w_{2h}}\to0$ y $hTw_{2h}/B=\sqrt{w_{2h}/w_h}\to\infty$. Los pasos anteriores se aplican a esa misma sucesión. Esto prueba (1).

Para (2) se obtiene primero (1) en una ampliación y se reduce $h_0$ para que quepan allí los centros vecinos. La medida $dC_M$ no tiene átomos por la continuidad de [271]. Si $D$ es la constante de duplicación, dos intervalos adyacentes de igual longitud se dominan mutuamente en masa por $D^2$ usando radio cuádruple. Comparar cada mitad central con la exterior contigua da $w_{2h}\ge(1+D^{-2})w_h$. Al redondear $H/h$ entre potencias de dos se obtienen los exponentes de (2). Tomando $H=h_0$ y usando [271] queda el módulo uniforme para $C_M$. La prueba no exige ni establece comparabilidad lineal de $w_h$ con $h$ ni un equivalente de la segunda derivada.
