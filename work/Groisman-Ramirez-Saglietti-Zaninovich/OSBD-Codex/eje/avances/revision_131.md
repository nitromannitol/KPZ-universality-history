# Revisión adversarial de [131] · Salidas próximas y una omisión

**13 de diciembre de 2026. Dictamen favorable a (1)–(3) bajo [130, (1)].** Revisé [131](131_salidas_proximas_y_marca_de_una_omision.md), prefijo SHA-256 26f6623e4467947a, tomando como entrada el enunciado de [130, (1)](130_dos_cadenas_disjuntas_con_una_salida_comun.md), prefijo 89ff194cf1a01285. No encontré una implicación inválida. Se usa la cuarta potencia para una salida común en la raíz. La cota de salida determinista de [130, (2)] no interviene.

Los parámetros de posición $f,h,j$, de tamaño y de tolerancia se fijan antes de ver los relojes. Los testigos, sus cortes y la frontera $i$ en (2) sí pueden depender de ellos. La ley es la de una raíz determinista de $M$ filas independientes de Poisson de tasa uno y duración $T=M\lambda$, con $\lambda/\ell$ en un compacto fijo de $(0,\infty)$. Escribo $s_u=\sqrt\ell\,u^{1/3}$, $w_u=s_u^2$, $D=\sqrt\lambda$ y $K$ para factores polilogarítmicos que pueden cambiar. La distinción entre $D$ y $\sqrt\ell$ sólo cuesta constantes en los cocientes de escalas. Las condiciones de [130] se mantienen en §1. En §§2–3 se verifican de nuevo con márgenes de potencia menores.

## 1. De dos cortes próximos a uno común

Ordeno los cortes por tiempo y por lado, $y\le y'$. Sea $k=f-m$, y escribo $C=C_f$ y $F$ para los libres de prefijo y sufijo de [119, §1](119_anticoncentracion_con_testigo_de_un_solo_lado.md). En cada cadena de la hipótesis, si $p,q$ son los pesos antes y después de un corte $z$ en $f$, se tiene
$$
  L-p-q=(L-C(z)-F(z))+(C(z)-p)+(F(z)-q).
$$
Los tres términos son no negativos por concatenación con el mismo lado en ambas caras. Así en $z=y,y'$ están controlados tanto el defecto del máximo de las dos caras como el de cada prefijo.

Para [124, §3](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) se reemplazan las primeras $k$ filas por dos copias del contador $C_k$. Cada aumento produce primero la etiqueta alta y luego la baja. Las etiquetas de las últimas $m$ filas son mayores que ambas. Una cadena débilmente creciente puede tomar a lo sumo una letra por par. En cortes físicos completos, la primera longitud $X_1$ del sistema duplicado es $C$ y la segunda $X_2$ es $B_f$ de [124]. Para el paso a las dos cadenas disjuntas se asigna una copia a cada prefijo y se toman todos sus aumentos hasta el cruce correspondiente de $k$. Así se conservan las marcas de las últimas $m$ filas y el peso de cada prefijo no baja. Las dos listas resultan disjuntas en posiciones de la palabra, incluso si los cortes de entrada en la banda difieren.

Comprobé la fórmula de [08, §3](08_geometria_minima.md) para esta palabra mediante el bloque único de [07, §2](07_tres_brazos.md). Tras el corte $s$ se añaden $N$ letras mayores que todas las reales, $N$ mayor que la longitud de la palabra. Hasta $t\ge s$, la suma de las dos primeras longitudes menos $N$ es el máximo de la suma de dos cadenas disjuntas con salidas $s,t$. Se puede colocar todo el bloque en la cadena de salida $s$. A la inversa, en un máximo ampliado se usa el bloque y se pueden reunir todas sus letras en una de las cadenas que lo tocan, sin retirar letras reales. Esa cadena ya no toma letras reales posteriores a $s$. Por inserción, la primera longitud queda en $X_1(s)+N$. En la segunda fila las letras artificiales entran con cada aumento de $X_1$ y se retiran, si quedan, con cada aumento de $X_2$. Su número al final es $G(t)-\min_{[s,t]}G$ con $G=X_1-X_2$. La suma buscada es, por tanto,
$$
                 X_1(s)+X_1(t)-\min_{[s,t]}G .
$$
Vale para salidas iguales, letras repetidas y cortes entre letras. No se requiere una ley de Poisson para las copias.

Aplicando la fórmula en las salidas de los dos prefijos, el mínimo es $\le2Kd$. Si se alcanza dentro de un par de copias, los cortes completos vecinos todavía están entre los extremos, que son completos. Una sola letra cambia la brecha en a lo sumo una unidad. Si faltan letras físicas al proyectar a la palabra duplicada, un mismo índice puede representar varios cortes y se elige uno en el intervalo original. En consecuencia existe un corte físico $u\in[y,y']$ con $G_f(u)\le2Kd+1$. Esto incluye $y,y'$ de la misma coordenada temporal y lados distintos.

En la regularidad simultánea de [08, (2)], $y,y'$ están a distancia $\le K w_M$ de $f\lambda$, pues $f,M-f\gtrsim M$ y $Kd\ll s_m$. El corredor cabe en los de ambas caras y
$$
           Kd^2\le K w_m\ell^{-2\eta}
                      =o(\min(w_f,w_{M-f})).
$$
Por [07, (MC3)] se puede pasar de $y$ a $u$ con error $\le K(1+\sqrt{|u-y|})$ en cada cara después de centrar. Las pendientes son $1+\lambda^{-1/2}$ y su opuesta, invirtiendo tiempo y filas en el sufijo. El término uno cubre las dos versiones de una marca. Se obtiene $C(u)+F(u)\ge L-K'd$.

Por Greene, en el corte completo $u$ hay dos cadenas disjuntas de suma $2C(u)-G_f(u)$. Ninguna supera $C(u)$, de modo que ambas pesan al menos $C(u)-G_f(u)$. Para volver a la caja física se reemplaza la parte de cada una en las copias por un libre real hasta su cruce al resto. Aun si mezcló ambas etiquetas, esa parte no pesa más que $C_k$ en el cruce, por el orden decreciente de cada par. La disjunción se mantiene en las últimas $m$ filas de la cara, como en [120, §3](120_traslacion_local_del_costo_en_una_cara.md). Se concatena el mismo sufijo libre de $u$ en ambas. Los déficits globales son $\le K''d$ y el corte es idéntico con su lado. Se usa una sola vez [130, (1)], que admite la existencia de ese corte y cualquier polilogaritmo prefijado. Esto da (1) sin unir tiempos.

Como contraste finito, para todas las palabras de longitud siete sobre tres etiquetas y de longitud seis sobre cuatro, ensayé cada $1\le k<f$ y cada pareja de cortes ordenados, admitiendo igualdad. Calculé por programación dinámica el peso máximo de dos subcadenas, permitiendo compartir posiciones sólo hasta la etiqueta $k$. Lo comparé con la fórmula de dos salidas en la palabra duplicada y verifiqué el costo de redondear al corte completo. No hubo fallos en $157464+344064$ casos. La cota general se apoya en la identidad anterior.

## 2. Variación de la frontera de salida

Escribo $m=\lfloor r/2\rfloor$ y $h_\pm=h\pm(\lceil4n\rceil+4)$. Para $|i-h|\le2n+2$ se cumple
$$
      0<i-h_-\le6n+7,\qquad 0<h_+-i\le6n+7.
$$
Además $n/r\le r^{-1/3}\ell^{-\rho}=o(1)$. Luego las $m$ filas anteriores a $h_-$ están dentro de las $r$ anteriores a $i$, y las $m$ posteriores a $h_+$ dentro de las $r$ posteriores a $i$. Como $r\le c_0 M/4$ y $n=o(r)$ ambas bandas tienen márgenes $\ge c_0M/2$ para $\ell$ grande. Se conservan estas desigualdades de inclusión con los redondeos de tamaño acotado.

Para la duración se encierra el tramo desde $h_-$ hasta $i$ en una franja de $l=\lceil10n\log^C(2+\ell)\rceil$ filas. Se hace lo mismo a la derecha para el otro caso. El exponente $C$ se elige después del polilogaritmo del déficit. Se tiene $l=o(r)$ y se puede exigir $l\gtrsim\Lambda^{12}$, incluso para $n=1$. La condición de [08, (2)] se deduce de
$$
  l^{-1/3}\sqrt{\Lambda+Kd/s_l}
     \le l^{-1/3}\sqrt\Lambda+
                   K'\frac{n^{1/4}}{\sqrt l}=o(1).
$$
En efecto $n^{1/4}/\sqrt l\lesssim n^{-1/4}\log^{-C/2}(2+\ell)$. La duración en el tramo original es a lo sumo la de la ampliación, $\le C' l\lambda\le K n\lambda$. Por tener los dos testigos el mismo corte en $i$, la distancia de sus cortes en la frontera fija correspondiente es $\le K n\lambda=K d^2$.

Para aplicar (1) se toma $0<\eta'<\min(c_1,1/2,\rho/2)$. Entonces $m,d\ge\ell^{\eta'}$ y
$$
              d/s_m\lesssim\sqrt n\,r^{-1/3}\le\ell^{-\rho/2}
$$
salvo el factor fijo de comparabilidad, absorbible con $\eta'$. La inversión de tiempo y filas intercambia los lados del corte y convierte la disjunción posterior en anterior. La ley de la raíz determinista se conserva. Se unen sólo dos eventos en fronteras fijas y la cuarta potencia vale $\asymp n^2 r^{-4/3}$. Esto prueba (2). La simultaneidad de duración permite elegir $i$ con los testigos.

## 3. Ensayo condicional de una sola omisión

Aquí $n$ y $|j-h|$ están acotados por polilogaritmos fijos. Tomo $\Lambda=\log(2+MT)$, $n_0=\lceil\Lambda^{12}\rceil$, $B=[j-n_0,j+n_0]$ en filas y $\mathcal E$ la información de todos los relojes exteriores a $B$. La fila $j$ y la banda tienen márgenes proporcionales y en particular mayores que $\ell$ por $M\ge\ell^{1+c}$. Revisé los siguientes puntos del uso de [01, §§2 y 5](01_dos_omisiones.md) y de [la auditoría del ahorro, §2](auditoria_coeficiente_ahorro.md).

**Lista exterior.** Sólo se necesita cubrir la entrada de la canónica original. La sustitución del libre de $B$ por la tangente con restricciones deterministas de duración para las piezas tiene error $\le KD$ para la duración admisible, de orden $n_0\lambda$. Se deduce por las cuentas de cada fila y porque la diferencia de la tangente con la duración es $O(n_0D)$. La optimización a entrada fija usa el perfil del prefijo y una función independiente de él, ambos exteriores a $B$. La lista de [01] retiene las celdas regulares de longitud $\lambda\Lambda^{K_0}$ cerca del máximo de esa suma. Su construcción y el ensayo de momentos se aplican a $2n_0+1$ filas como en [01, §5]. La longitud de celda es $o(w_{\lfloor\ell/2\rfloor})$, las vecinas caben y el factor logarítmico $K_0$ se fija después de la tolerancia $KD$ y del desequilibrio de [07, (MC3)]. Para una cantidad fija de celdas separadas, subir el prefijo en sus partes centrales más del doble de esa tolerancia mediante sus dos vecinas conserva el piso y da razones de masas acotadas por abajo. Las partes centrales superan el máximo anterior, que sigue acotando el exterior de las ternas. La recuperación por máximos sucesivos de [01, §2] da momentos factoriales de todos los órdenes por clase módulo ocho. Así $Z$, tamaño de la lista, es $\mathcal E$-medible y $\mathbb E Z^p\le K_p$ para cada $p$ fijo. La cobertura se necesita sólo en el evento regular original.

**Marca de llegada.** Si la canónica omite $j$, hay dos marcas consecutivas suyas en filas $a<j<b$ de $B$, pues un tramo sin marcas recogidas de $n_0/4$ filas admitiría duración cero, excluida por [08, (2)]. La llegada a $b$ en tiempo $u$ dista al menos $c'n_0\lambda$ de las dos puntas temporales de $B$ por la misma duración en las franjas que quedan a cada lado. Está en una ventana de longitud $K\lambda$ por celda de entrada. Para los perfiles de la caja de $B$ entre sus cortes, se cumplen
$$
        A_b(u-)-A_a(u-)\le0,\qquad C_a(u)-C_b(u)\le1 .
$$
La primera desigualdad usa la optimización antes de la llegada conservándola. La segunda permite suprimir esa marca y continuar desde $a$. Hay al menos dos gradientes distintos en cada diferencia. Por monotonía se reinician en cero más cerca de $u$, por ejemplo a distancia temporal $c'n_0\lambda/2$ en las dos orientaciones. Se exigen dos gradientes por lado con los umbrales constantes indicados.

Dado el exterior, las ventanas son deterministas. En Mecke para la llegada en $u$ los dos ensayos reiniciados excluyen la marca y se leen en intervalos disjuntos antes y después de $u$. En [D, §9, (Par1)–(Par2)](../notas/OSBD_despues_de_3_4.md) la altura local es $2n_0+1$ y la duración de cada ensayo supera $256(2n_0+1)$ para $\ell$ grande. El producto de los dos factores de gradientes por lado cuesta $O(\ell^{-1})$ más $O(e^{-c''n_0})$. El precio conjunto por unidad de tiempo es $\le K\ell^{-2}$. Integrar en las ventanas y sumar las opciones polilogarítmicas de filas da un suceso $\mathcal T$ necesario salvo fallo arbitrario, con
$$
               \Pr(\mathcal T\mid\mathcal E)\le K Z/\ell.
$$
Este suceso sólo pide los ensayos reiniciados en las ventanas de la lista. No requiere condicionar a que una marca sea la elegida por la canónica, ni a la regularidad interior, ni a la existencia de las dos cadenas disjuntas en la franja.

## 4. Cambio de relojes y producto tras retirar la regularidad

Se conserva $\mathcal E$ y se reemplaza toda $B$ por relojes independientes nuevos. Elijo $L_0$ entero determinista mayor que $\max(|j-h|+n_0,2n+2)+2$, de tamaño polilogarítmico. En el caso de disjunción anterior se conservan las $m$ filas anteriores a $h-L_0$, y en el otro las $m$ posteriores a $h+L_0$. Esas franjas no tocan $B$ y siguen dentro de las franjas originales de disjunción por $L_0+2n+2=o(r)$. Los márgenes de §2 siguen siendo suficientes.

En las dos muestras se usa la regularidad simultánea con excepción de potencia arbitraria. En la vieja el déficit de cada testigo es $\le K D$ después de absorber $\sqrt n$ en $K$. Se amplía a una altura polilogarítmica $l$ mayor que $L_0+2n+2$ y que $2n_0+1$, con exponente suficiente para la prueba de duración de §2. Así los cortes de ambos testigos en la frontera que se conserva están a distancia $\le K D^2$ por la coincidencia en $i$ **antes del cambio**. La duración en $B$ de ambos testigos viejos y de la canónica nueva está acotada por $K\lambda$.

Para cualquier par de cortes en $B$ a distancia $v\le K\lambda$, el libre en cada muestra está en $[v-K'D,v+K'D]$. En efecto la cota de cuentas por fila en duración $a$ tiene error $\le K(1+\sqrt a)$ simultáneamente. La suma sobre una partición de duración total $v$ cuesta a lo sumo $K(2n_0+1+\sqrt{(2n_0+1)v})\le K'D$. Para la cota inferior basta una sola fila. Se admiten ambos lados y duraciones cero. La estimación es uniforme antes de insertar los cortes de cualquiera de las dos muestras.

Escribo $\widetilde L$ para el nuevo libre. Al sustituir el tramo de la canónica nueva por un libre viejo entre sus mismos tiempos queda $\widetilde L\le L+2K'D$. En el sentido contrario, cada testigo viejo se prolonga a la copia manteniendo los cortes de borde de $B$ y reoptimizando sólo su interior. Su peso nuevo es al menos $L-KD-2K'D$. Pueden conservarse los lados de los cortes en la lista común de tiempos, incluso donde una marca desapareció. Así ambos déficits nuevos son $\le K''D$ y la proximidad de los cortes y la disjunción en la franja conservada permanecen intactas. Puede haberse perdido la coincidencia en $i$ o la disjunción dentro de $B$.

En la copia se pide la unión $\mathcal T'$ de las dos existencias de (1) a fronteras $h\pm L_0$ con $d_0=D$, $m=\lfloor r/2\rfloor$ y tolerancias deterministas de los órdenes anteriores. Como $D/s_m\lesssim r^{-1/3}$, se puede tomar $0<\eta'<\min(1/2,c_1/3)$ en [130]. Por (1) y reflexión para la segunda existencia,
$$
                     \Pr(\mathcal T')\le K r^{-4/3}.
$$
La ley usada en esta última cota es la marginal de la copia completa. La omisión de la canónica inferior se ensaya siempre en la orientación original.

Fuera de la excepción conjunta, $O_j\cap\mathcal A_{h,n,r}$ implica $\mathcal T\cap\mathcal T'$. Se retira primero la regularidad. Dada $\mathcal E$, los dos sucesos leen respectivamente la banda vieja y la nueva, independientes. Para $R=\ell^{\epsilon/2}$ se obtiene
$$
 \begin{aligned}
 \Pr(O_j\cap\mathcal A_{h,n,r})
  &\le\mathbb E\!\left[\mathbf1_{\{Z\le R\}}
        \Pr(\mathcal T\mid\mathcal E)\Pr(\mathcal T'\mid\mathcal E)\right]
        +\Pr(Z>R)+O_A(\ell^{-A})\\
  &\le K R\ell^{-1}\Pr(\mathcal T')+O_A(\ell^{-A}).
 \end{aligned}
$$
Para el segundo paso basta $p\epsilon/2>A$ en la cota de momentos. Los factores logarítmicos se absorben con $\epsilon/2$. Como $r,m\le M\le\ell^P$, se pueden absorber las excepciones en (1)–(3) fijando de antemano una potencia suficientemente grande. Esto concluye (3) sin afirmar independencia de la omisión y la separación en los relojes originales.
