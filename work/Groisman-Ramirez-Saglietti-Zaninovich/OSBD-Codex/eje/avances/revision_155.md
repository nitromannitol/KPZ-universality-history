# Revisión adversarial de [155] · Centrado frente a los dos exteriores

**Dictamen favorable a (1)–(5).** Revisé [155](155_centrar_el_residuo_con_dos_exteriores.md), versión ebb068e2923cd977. No encontré una pérdida de escala ni una hipótesis adicional necesaria. Verifiqué la extensión de las fibras de [133], los cambios a [12] para leer los dos exteriores, la validez de los precios de [135] en los tamaños y redondeos efectivos y la suma después de centrar. En §4 explicito el uso de [20] para radios que duplican una longitud entera arbitraria.

El alcance es el de [151, §1](151_costos_con_relojes_en_ambos_exteriores.md). La raíz y el intervalo se fijan antes de muestrear los relojes independientes. Se permiten tests conjuntos de módulo a lo sumo uno en los dos conjuntos de relojes del enunciado durante todo el intervalo físico. El resultado controla la primera media del valor absoluto de la esperanza condicional del residuo **centrado** dados esos relojes, por dualidad con el signo. No da una estimación en cada fibra, ni permite añadir las restricciones canónicas a los relojes de ambas caras.

## 1. Ceros anidados por encima de la altura $\ell^{3/2}$

En [133, §§2–3](133_correlacion_del_conteo_con_duracion_y_relojes_anteriores.md) tomo $r'=\lfloor r/2\rfloor$ como en [151, §2] y $n$ hasta $(r')^{2/3}\ell^{-\delta}$ en la lista diádica de múltiplos del radio logarítmico $n_0$. Distingo $\delta$ de las pérdidas usadas para los costos. Los extremos $X,Y'$ de una fibra buena satisfacen $X,Y'\asymp nD$ y $e=Y'+1-X\ge0$. Se elige la potencia de $n_0$ de modo que el polilogaritmo de tolerancia $K_1$ sea $o(\sqrt{n_0})$. Se retiran las paredes individuales de [132, (1)](132_influencia_de_una_fibra_espacial_en_los_relojes_lejanos.md) en la ley de toda la fibra. Para el primer recorrido sin paredes ni orden, la mezcla binomial de [05, §5](05_conteo_interior.md) tiene probabilidad de desviarse de la cuerda en más de $K_1D\sqrt n$ acotada por $C\exp(-cK_1^2)$ por punto. Basta separar la desviación del estadístico de orden a escala $K_1/\sqrt n$ y la binomial a escala $K_1D\sqrt n$ con $X\asymp nD$. Lo mismo vale en el otro recorrido. La unión en $n$ posiciones y el condicionamiento al orden, de precio a lo sumo $n$, conservan el error de potencia arbitraria. Aquí se admite $n>\ell$.

Para una longitud real $u\in[n-4,n]$ y totales fijos, el factor de [05, §5] es
$$
 H_u=1-(1-1/u)f_u,\qquad
 f_u=\frac{X(X-1)}{(Y'+1)(Y'+2)}
                 \left(1+\frac e{X+u-1}\right).
$$
Se tiene $f_u\le(X-1)/(X+e+1)$ y
$$
 u|H'_u|\le f_u/u+
     f_u\,\frac{u e}{(X+u-1)(Y'+u)}\le C H_u .
$$
En efecto el primer término es $\le H_u$ y el segundo es $\le e/(X+e)\le2(1-f_u)$. Así incluso en el caso de orden casi crítico, $H_{n-j}/H_n=1+O(1/n)$ para $j=1,2,3,4$. Los $j$ ceros iniciales restan $j$ pasos a ambos recorridos y conservan sus dos totales. El cociente de composiciones para $X$ es exactamente $\prod_{a=1}^j(n-a)/(n+X-a)$ y el otro tiene $Y'$ en vez de $X$. Esto da la expansión de $\mathbb E_n W_j$ de [155, §2], con $v=p+O(Kp/\sqrt n)$.

Comprobé la cancelación hasta el orden requerido. La suma de las tres partes de $g_p(j)v^j$ para $j\ge0$ da, respectivamente, $v^2,-2pv,p^2$ divididos por $(1-v)^2$. En $j=0$ el término es exacto y en $j=1$ el error relativo de la probabilidad se multiplica por $O(p)$. Hasta $j=3$ el error conjunto es $O(Kp^2/n)$. Desde $4$ las contribuciones en la fibra se acotan por $K\mathbb E_n W_4$ por anidamiento, y la cola de la serie por $O(v^4)$. Así
$$
 |\mathbb E_n W|\le K(p^2/n+p^4)\le K' p^2/n,
 \qquad np^2\lesssim\ell^{4/3-2}.
$$
Un resto de orden $p^3$ por sí solo perdería uniformidad cuando $n/\ell$ crece.

### Alcance de las fibras antes de aplicar esa media

* La regularidad [132, (6)] usa $n\lambda\lesssim w_M$ y $n\le M^{2/3}$. El corredor de los índices hasta $h+n+2$ y el error $KD\sqrt n$ de los incrementos siguen disponibles. La inversión reflejada de [151, §2] conserva el último índice expulsado $i-1$ y el prefijo se pega hasta $i-2$. Se dispone de $r'$ filas de disjunción pues $n=o(r)$. La condición de constancia de los dos exteriores se examina sobre todas las alternativas de [132, (3)] y es medible en $\mathcal F_n$. No se restringe la media de $W$ a esa parte.
* Para [131, (2)](131_salidas_proximas_y_marca_de_una_omision.md) se tiene $D\sqrt n/s_{r'}\lesssim\ell^{-\delta/2}$, suficiente para [130, (1)] y sus variantes a fracciones de $r'$. El ensanchamiento de orden $n$ por un polilogaritmo en [131, §2] sigue siendo $o(r')$. La cota adicional de [131, (3)] se usa únicamente en $n_0$ para los saltos de al menos dos filas, que requieren la omisión de $h+1$ después de Mecke. La marca de fila $h+j$ con $0\le j\le n_0$ queda estrictamente entre $l$ y $g$. El regreso no modifica el test.
* Con [133, (2)] y la media anterior, el último radio de la lista cuesta $K/(\ell n_*)$ por fila, cada radio menor seleccionado cuesta $Kn/(\ell (r')^{4/3})$ y la ausencia de radio cuesta $C_\alpha\ell^{-1+\alpha}(r')^{-4/3}$. Se usa $n_*\asymp (r')^{2/3}\ell^{-\delta}$ y se toman $\alpha,\delta$ pequeñas según la pérdida y la potencia inferior de $r$. El cambio en las puntas en [133, §4] cuesta $K(\ell^{-1}+p^2s_{h_I})\lesssim K h_I^{1/3}/\ell$. Su cálculo usa el libre en la duración efectiva, con $p^2(1+1/D)=-p'$. Estos pasos conservan [151, (2)].

En la cota por fila de [151, (3)] con $m=\lfloor r/4\rfloor$ se exige $m\le c_0M/10$, que se cumple por $r\le c_0M/4$. El argumento de [20, §2](20_pisos_y_costos.md) admite retardos grandes y el de [134, §1] los inferiores a $\ell$. Al sumar se conservan **ambos** términos $r^{-2/3}$ y $1/s_r$. En el despiece de [151, §4] las piezas iniciales cuestan $K\lceil\ell^{c_1/4}\rceil/\ell$. Para cada otra pieza de tamaño $h$ se puede usar $r=\lfloor h/4\rfloor\ge\ell^{c_1/8}$ para $\ell$ grande. El último resto agregado deja distancia al menos $h/3$ al exterior cercano. Basta sumar geométricamente $h^{1/3}/\ell$ y $h^{2/3}/\ell^{3/2}$. Las duraciones se suman en los mismos cortes. Queda (2).

## 2. Lectura bilateral en la reinserción

Usé [12, §§1–5](12_reinsercion.md), versión b656cee99a3d9673. Se puede fijar $\lambda_0=\lambda$ en ambos tests. Al borrar $9r$ filas y adelantar la cara derecha en $V_0=9r\lambda_0$, quedan $f$ filas antes del corte y $k=M-f-9r$ después. Al invertir filas y tiempo en esa segunda cara, las primeras $k-m$ filas corresponden exactamente a las físicas desde $f+9r+m+1$. En los tiempos originales se invierte en $[0,T']$ a la izquierda y en $[V_0,T]$ a la derecha. Los trozos de reloj de las caras que faltan hasta completar $[0,T]$ están revelados en $\mathcal D_V$. Se usan $m\le f/2$ y $m\le k/2$.

El segundo test de inversión se calcula con los mismos datos, interpolando a ambos lados del cruce $s$ y respetando la unidad de caída de $C$. Por [04, §3](04_costos_y_omision.md), si el error de la cuerda es $\le B_V$, el de la brecha es $\le2B_V$. En el éxito de (F), de margen $4B_V$, se retira la ventana completa del ínfimo. Se obtiene el perfil temporal íntegro en el nivel pedido y luego se recuperan los relojes por los terminales y expulsiones fijos. Aplicado en ambas caras esto da una versión exterior $\mathcal Y_V$ en las realizaciones regulares, extendida por cero ante datos inválidos. Es válido para un test conjunto sin factorizarlo. La ley interior, dado $\mathcal D_V$, sigue siendo la de dos pares de puentes ordenados con pisos de [12, §4]. Las nuevas exigencias de bondad se deciden en esos datos. La excepción de regularidad interior se paga en la ley física. La banda borrada permanece independiente de los datos y de la elección del radio.

### Intersección del nuevo fallo con el retorno

El fallo reflejado da una brecha $\le6B_V+1$ en la ventana. Al duplicar la entrada reflejada se producen dos cadenas disjuntas en las primeras $m$ filas del sufijo. Se completa con un prefijo común. Por la cancelación de tasas en $A+C$ alrededor de $s$, con la caída de una unidad, los déficits en la raíz reducida son $\le b_V=K\sqrt V$. La separación en el tercio medio y [08, (4)](08_geometria_minima.md) cuestan $K\sqrt V/s_m$. Esto conserva [12, (14)].

Para [12, (15)] sea $u=K s_r$ el déficit del retorno a distancia $\ge a$. Si la rival no comparte una marca con la canónica a distancia $\le m/100$ del corte en alguno de los dos lados, queda una franja de altura comparable con $m$ sin encuentro en ese lado. Basta cobrar $K s_r/s_m$ olvidando el fallo. Si comparte marcas próximas en ambos, la primera marca canónica de las filas posteriores a $f$ fija $s$ y está entre las anclas o es el ancla derecha. La sustitución entre ellas conserva el cruce de la rival y su pérdida es a lo sumo $u$ por optimalidad de los tramos canónicos que se dejan fuera. El indicador de existencia de tal sustitución tiene media $\le K s_r/\sqrt a$ por prolongación y [12, (8)]. Para el fallo reflejado este indicador se lee íntegramente **antes** de la frontera de separación del tercio posterior. Se conserva esa cara al aplicar [08, (4)] a déficit $b_V$, pagando $K(\sqrt V/s_m)(s_r/\sqrt a)$. Para el fallo anterior se conserva la cara contraria. Se usa siempre la canónica inferior original. Los dos fallos simultáneos están cubiertos por la unión y el fallo de piso mantiene su cota original. No se introduce el test bilateral como costo en [08, (4)].

Para verificar el balance de [12, §5] denoto por $\beta$ la pérdida de la malla temporal, con $0<\beta<\gamma'/10$. Con $V_{\min}=w_r\ell^{3\beta}$, $V_{\max}=w_m\ell^{-\beta}$ y $U_*=V\ell^{-\beta}$, la elección del mayor bueno es medible en $\mathcal D_V$ por anidamiento. Si no hay bueno, [12, (9), (11), (14)] cuestan $C_\alpha\ell^{\alpha+3\beta/2}g_Z s_r/s_m$. En regularidad, una discrepancia entre $Z$ y $Z^{U_*}$ a radio elegido exige el retorno con $a=U_*/2$, en el rango de (8) y (15). En el máximo $s_r/\sqrt{U_*}=\ell^\beta s_r/s_m$. En cualquier otro radio el siguiente $W\le V\ell^\beta$ falla y $\sqrt{W/U_*}\le\ell^\beta$. Así se absorbe el cambio usando (9) con eventos de las caras completas. En la comparación condicional por (13), el factor $\ell^{\beta/2}s_r/\sqrt V$ se multiplica por la probabilidad de elección, acotada por $K\sqrt W/s_m$ fuera del máximo. El precio es otra vez a lo sumo $C_\alpha\ell^{\alpha+\beta}g_Z s_r/s_m$, con los logaritmos absorbidos. La ley auxiliar y su horizonte son los mismos en el test dado y el test uno. Al restar la segunda comparación multiplicada por $\mathbb E\mathcal Y$ se obtiene (3) para cualquier pérdida final.

## 3. Identidad y eliminación de topes

Para $H<\ell^{1+2\rho}$ basta dos veces [128, (3)](128_cortes_y_costos_interiores_uniformes_en_la_altura_madre.md) en el alcance de [138, §1](138_margenes_mas_alla_de_tres_medios.md) pues $s_H\ell^{-5/6}\le\ell^{2\rho/3}$. Si $H\ge\ell^{1+2\rho}$, [128, (1)] en la misma extensión da el cambio de $D_J$ a $D^\pi(J)$, con error en primera media $C_\alpha\ell^\alpha q_H/s_H$. Se mantienen la separación de potencia respecto de $M$, los márgenes fijos y el margen inferior $1+2\rho$ de exponente. En este caso necesariamente $\zeta<1$.

Sea $d$ la profundidad de [155, §4]. Los tamaños de las hojas están entre $\ell^{1+\rho}-1$ y $2\ell^{1+\rho}+1$. En una hoja $P$ se usa exactamente la suma de los costos individuales de radio $r_P=|P|$, con visita requerida entre las anclas, y el mismo tope $K_*$ en todos los radios. En regularidad
$$
 F(P)=D^\pi(P)-\sum_{i\in P}\widehat c_i^{\,r_P},\qquad
 X(P')=D^\pi(P'_1)+D^\pi(P'_2)-D^\pi(P')
$$
para cada padre $P'$. Al sumar los incrementos aparecen los costos de las hojas menos el de la raíz del árbol. La suma de $W_{i,h}$ para $i$ fijo es $\widehat c_i^{\,h_i}-\widehat c_i^{\,r_{P(i)}}$. Por tanto ambos signos menos de (5) son correctos, incluso cuando el número de duplicaciones cambia entre hojas. Se cumple $H/2<h_i\le H$ por maximalidad. La cota [20, (6)] para enteros $u\ge\ell$ se aplica en la raíz, con distancia de $i$ a las puntas mayor que $2h_i$. La suma de errores es $\le Kq_H/s_H$.

Comprobé las convenciones de [135, §2](135_transferencia_a_la_escala_de_cada_incremento.md) fuera de su árbol de potencias de dos.

* Por [08, (2)] las tres duraciones de cada padre partido son comparables y sus pendientes relativas se desvían de la de la raíz en $O_{\log}(h^{-1/3})$. Las marcas para leer los cruces se encuentran en la ampliación por $h$ filas. Una franja de altura de potencia sin marca recogida permitiría colapsar su interior a duración cero. Para la viabilidad basta reservar a cada fila una parte igual del tiempo del tramo, de longitud $\gtrsim\ell$, y usar el control simultáneo de huecos.
* Para un padre de altura $h$ y cualquiera de sus hijos, [138, (1)] y el cambio de centro a $v_2(\lambda)$ cuestan en conjunto $C_\xi K\ell^\xi(1+\sqrt{q_h})$. Aquí $q_h h^{-1/3}\le\sqrt{q_h}$ incluso a la mayor altura admitida. Los tres centros se cancelan, pues las alturas de los hijos suman $h$. Con $\xi<\rho/2$ se elimina el tope $\ell^\rho(1+\sqrt{q_h})$ de $X$.
* En la hoja, el mismo control da $D^\pi(P)\le C_\xi K\ell^\xi q_h$ y por [08, (5)] la suma de los costos individuales locales es $\le C_\xi K_*\ell^\xi(1+q_h)$ pues sólo se cobra en omisiones. Como $q_h\gtrsim\ell^\rho$ se elimina el recorte $\ell^\rho q_h$ de $F$.

Las identificaciones se usan en la raíz regular. Para los costos inviables se mantienen los convenios de [151] y [15, §2]. Los topes y los momentos del total de marcas permiten integrar las excepciones, incluso después de sumar un número polinómico de términos.

## 4. Precios móviles al máximo tamaño y en los redondeos

La regla de cada puntaje lee a lo sumo las $3h$ filas centrales de una banda de $9h$. Se pueden redondear los centros de $W$ de manera fija para alojar $[i-h,i+h]$. La coincidencia de las marcas canónicas en la zona de lectura conserva los cruces porque se toma el lado izquierdo de la primera marca posterior en filas. La ausencia de la marca buscada en la zona, la viabilidad y los topes de la regla se leen en esos mismos datos. Los cálculos son invariantes por traslación temporal, independientes de la pendiente y medibles por las palabras finitas con lados. En los vértices de los recortes de [02, §2, (TRm)](02_induccion_cajas.md) quedan más de $2h$ filas de margen desde el bloque central. Se transfiere el módulo de cada puntaje, acotado polinómicamente.

1. En $F$ basta [10, (11)](10_cortes_canonicos.md) a alturas entre $\ell^{1+\rho}-1$ y $2\ell^{1+\rho}+1$. Su prueba en [10, §3] usa cajas deterministas de altura comparable, con margen de exponente por encima de uno que puede tomarse $\rho/2$ y cota superior $\ell^{3/2}$ para $\ell$ grande. El redondeo conserva el precio $g_F=q_h\ell^{-5/6}$ y $s_h\ell^{-5/6}\lesssim\ell^{\rho/3}$.
2. En $X$ el precio no requiere suponer que el padre sea una potencia menor que la caja del recorte. En [14, (7)](14_separacion_visitas.md) se toma $H_*=h$ y $B_u=\ell^\xi(1+\sqrt{q_u})$ hasta $h$, por [138, (1)]. Para $\ell\le u\le h\le\ell^{2-\zeta}$ valen $q_u u^{-1/3}\le\sqrt{q_u}$, $q_u\ell^{-3/2}\le\sqrt{q_u}$ y
   $$
   B_u/s_u=\ell^\xi(1/s_u+u^{1/6}/\ell)\le C\ell^{\xi-2/3}.
   $$
   Así se cumplen (H), (B) y (V) con $\omega=0$ y margen fijo tomando $\xi$ pequeño. Los dos hijos tienen proporciones acotadas inferiormente y el padre supera $\ell^{1+c'}$ para $c'<\rho$. El término $\ell^{-1+\zeta'}$ con $\zeta'<1/20$ y $q_\ell/s_\ell$ se absorben en $q_h/s_h$. La suma de $B_u^2/s_u$ cuesta $C\ell^{2\xi}q_h/s_h$. Esto da directamente el precio de [138, (2)] en los vértices. Al transferirlo se obtiene $g_X=q_h/s_h$ con cualquier pérdida.
3. Para $W$ el desarrollo posterior a (6) de [20, §3] fija una base diádica. Aquí las hojas pueden tener cualquier tamaño entero. Basta usar (6) dos veces en cada vértice, a radios $h$ y $h/2$, enteros $\ge\ell$ porque $h$ es el radio superior de una duplicación. La distancia a las puntas de la caja recortada supera $2h$ y es de proporción fija. Por desigualdad triangular el precio antes de transferir es $\le K/(\ell s_h)$. De allí resulta $g_W=1/(\ell s_h)$ en (G). Esta precisión evita requerir una malla global de potencias de dos para el último radio individual.

En la raíz original todas las bandas conservan margen proporcional porque $9h\le9H=o(M)$. Las estimaciones de [12, (1)] y de §2 de este dictamen aplican uniformemente a las reglas anteriores.

## 5. Suma con el mismo test

En cada generación los radios o alturas efectivos $u$ cumplen $h\le u\le2h$ tomando $h$ igual al mínimo. Para los radios esto vale al multiplicar las dos longitudes posibles de hoja por la misma potencia de dos y retirar las filas que terminaron antes. En una distancia en $[jh,(j+1)h)$ respecto del extremo más próximo hay dos intervalos de centros de longitud $\le h$, con $O(1)$ centros de bloques disjuntos y $O(h)$ centros de filas. Por tanto los precios suman $\le C\ell^{\rho/3}q_h/s_h$.

Para $j\ge\ell^\rho$, a distancia al menos $jh-O(h)$ de los exteriores después de descontar la banda, cabe $m=\lfloor jh/100\rfloor$. Se tiene $m/u\gtrsim j\ge\ell^\rho$, suficiente para exigir $m\ge u\ell^{\rho/2}$ en (3). También $2m$ cabe en ambos márgenes de la raíz. Se gana $s_u/s_m\lesssim (1+j)^{-1/3}$. Para $j<\ell^\rho$ el test puede incluso leer filas de la banda. Se usa $|\mathbb E[Y(Z-\mathbb E Z)]|\le2\mathbb E|Z|$ y $1\le C\ell^{\rho/3}(1+j)^{-1/3}$. Con pérdida auxiliar $\le\rho$ en los lemas, la pérdida combinada es a lo sumo $5\rho/3$. En particular por generación basta
$$
 C_\rho\ell^{2\rho}\frac{q_h}{s_h}
      \sum_{0\le j\le H/h}(1+j)^{-1/3}
 \le C'_\rho\ell^{2\rho}\frac{h^{2/3}}{\ell^{3/2}}
                         (H/h)^{2/3}
 = C'_\rho\ell^{2\rho}\frac{q_H}{s_H}.
$$
La suma logarítmica cabe en la pérdida de (4) con $\rho<\epsilon/20$. Sólo se resta la media de cada término y se suma linealmente, sin independencia entre bandas superpuestas. Aplicando (2) al test dado y al test uno, y restando la segunda comparación multiplicada por $\mathbb E Y$, se centran tanto la suma individual como $V_J$. Al agregar (4) se obtiene (1). La media de $D_J-\sum c_i$ queda fuera de esta estimación, como exige el enunciado.
