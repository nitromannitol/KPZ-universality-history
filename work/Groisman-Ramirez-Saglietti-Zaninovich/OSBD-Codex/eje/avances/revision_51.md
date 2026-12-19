# Revisión adversarial de [51] · Prueba básica en ventanas grandes

**13 de diciembre de 2026. Dictamen favorable bajo las hipótesis de [51, §1](51_ventanas_grandes.md).** Revisé la versión con SHA256 87a3cf7d4373f8f9403b8f7596bd7a330df0ed1b1aba2566cb95a2de3adfbf98. La estimación (1) conserva el factor $e_m$ y se cierra con los exponentes indicados. En §3 distingo dos condicionamientos que deben mantenerse separados al redactar la prueba. No encontré una implicación que exija modificar las hipótesis. En §5 dejo una variante que permite usar una cantidad fija de copias tras elegir la potencia de fallo.

Tomo como entradas los núcleos y ventanas de [44, §§1–4](44_base_de_la_induccion.md), los momentos de [45, (2)](45_momentos_por_franjas.md), los cortes y acoplamientos de [46, (4) y §5](46_tubos_y_cortes.md), la reunión y la variación de ventanas de [48, §§1–4](48_ventanas_en_productos.md), la comparación de intervalos de [38, (1)](38_probabilidad_intervalo.md) y la regla determinista de [42, (1)](42_una_cara_larga.md). En las alturas $m_0\le t<m$ se suponen las cuatro pruebas de [39, §1](39_pruebas_de_distancia.md) hasta $R_e$ para cada pendiente de $J_t$. Se supone [43, (11)–(12)](43_consistencia_de_centros.md) hasta $m$ en los intervalos comunes. No se usa (B) a la altura $m$, ni una tasa de convergencia de un perfil en variación total.

## 1. Partición, centros y ventanas

Fijo los perfiles iniciales y el umbral. Se admiten datos aleatorios conjuntamente independientes del producto condicionando primero en ellos. La traslación de los dos argumentos es común. Para $R\le R_c=\ell^{1/10^6}$ y $k=\lceil R^{12}\rceil$ se tiene
$$
 R^{12}\le k\le 2R^{12},\qquad
 \frac{m}{2k}\le d\le\frac{2m}k,\qquad
 d\ge\tfrac14\ell^{1/20-12/10^6}.
$$
Se usó $m>m_b$ y que $m/k$ diverge uniformemente. Por tanto $d\gg m_0$, $k\le\kappa=\max m/d\le 2k\le\ell^{1/60000}$ para $\ell$ grande y $8W\kappa^{2/3}\le R_e$. Al reunir los flancos la nueva $\kappa$ no crece. Cada franja no vacía formada por esas piezas tiene altura $m_0\le t\le m$ y admite $\lambda\in J_t$ y la pieza variada tiene $d<m$. La mayor de las dos alturas exteriores es $\ge(m-d)/2\ge m/3$ para $R$ grande.

Para una franja real de altura $t<m$ se suma en sus propias unidades
$$
 \frac{t(A_t-A_m)+w_t(B_t-B_m)(y-x)}{s_t}.
$$
En un cuadrado de lado $1\le r\le R_e$ su norma es $\le A_0 C_*e_t r=o(1)$ por [43, (12)]. Por [39, (8)] y [revisión de 49, §1](revision_49.md), sumando el precio del cambio a las pruebas previas se obtiene (3) de [51], con constante independiente de $R,k,m$. Se usa $e_t\le e_m$. La igualdad de restricciones de una sola ley se conserva bajo esa traslación. Al componer, los centros crudos son aditivos dentro de cada grupo real y dentro de cada grupo de referencia.

La sustitución inicial por productos al tope $W$ y la posterior reunión de los flancos de cada sumando usan [48, §2]. Los errores absolutos son despreciables frente a $e_m\ge\ell^{-1/500}$ aun tras sumar en $k$, elevando una vez la potencia de precisión. Se reúne cada flanco en **ambas** expresiones de la diferencia en la pieza. Sus leyes exteriores son las mismas y se pueden tomar idénticos al calcular esa diferencia. No se reúnen en una sola franja grupos de distintas leyes. Ya reunidos los flancos, los cortes internos de éstos son libres. Esta propiedad se usa al cambiar el último tramo en §2.

En la variación de $8R$ a $W$ hay a lo sumo tres factores y sólo se varía la pieza de fracción $\tau=d/m$. La suma de sus costos en [48, (7)–(8)], dividida por $e_m$, se acota por un múltiplo constante de
$$
 R^{p-(2-\rho)h}
       + R^{8p-4+p-(2-\rho_0)q}.
$$
En efecto $\lambda_h>0$ y $\tau^{(1-2p)/3}\le C R^{8p-4}$. Basta por ejemplo $q=9p+101$ para hacer esto $O(R^{-100})$. El exponente $q$ puede aumentarse para las demás estimaciones. Se usó el costo de **variar la diferencia** entre las dos ventanas. Un desacierto de probabilidad $O_A(R^{-A})$ multiplicado sólo por una norma de altura no bastaría a $R$ fijo y $\ell\to\infty$.

## 2. Geometría de la cara larga

La ventana $I$ en la pieza tiene longitud $16R\tau^{-2/3}\asymp R^9$. En la orientación con el flanco largo a la derecha se pueden invertir filas y tiempo llevando $(x,y)$ a $(-y,-x)$. Las cuentas cerradas se preservan por reflexión. Para el browniano se usa el proceso de incrementos invertidos, con el signo que preserva la deriva. La duración, el piso y el término afín se conservan. Los perfiles se intercambian y reflejan. Esto deja un flanco largo de altura $l\ge m/3$, independiente de la otra entrada. En los dos lados se dividen también las alturas de los perfiles y el umbral por $\tau^{1/3}$ al pasar a unidades de $d$.

En $I$, el perfil $F$ es acotado y real por la finitud del núcleo del flanco y por la existencia de una entrada de valor finito. El otro perfil $G$ tiene máximo real aunque esté soportado en un punto. La maximización en compacto conserva la semicontinuidad superior, y $H(x)=\max_{y\in I}(G(y)-(x-y)^2)$ es finito y continuo por continuidad uniforme de la parábola en $I^2$. Las restricciones y máximos son medibles con los hipógrafos de [29, §1](29_varias_sustituciones.md).

Para $L=8d$ o $L=\lceil dR^{3/4}\rceil$ se cumple, con $R$ grande,
$$
 L\gg d_{**},\qquad L/m\le C R^{-45/4},\qquad
 L\le l/2,\qquad l/L\le C R^{12}.
$$
Las puntas del flanco largo en unidades del padre pertenecen a $[-8R,8R]$. En unidades de $l$ caben juntas en una ventana de longitud $CR$ por $l\ge m/3$. Descontando el origen y $\lambda$ veces el número de filas, las posiciones de la recta en el corte $l-L$ y al final distan en unidades $w_L$ a lo sumo
$$
 C R\,\frac{L}{l}\frac{w_m}{w_L}
   = C R\,\frac{m}{l}(L/m)^{1/3}
   \le C' R^{-11/4}.
$$
Por [46, (4)] el error relativo a esa recta en las mismas unidades es
$$
 \le C Z' R^\chi \left(\frac{L+d_{**}}l\right)^{2/3-\chi}
                    (l/L)^{2/3}
 \le C' Z'(R l/L)^\chi.
$$
Con $\chi=10^{-5}$ y $Z'\le R^{1/1000}$ el exponente resultante es $0.00113<\delta/2=0.0025$. Markov a un orden fijo suficientemente alto permite cualquier potencia de fallo solicitada. Multiplicar por $w_L/w_d=(L/d)^{2/3}$ da (6). La estimación es simultánea en todas las puntas y todos los óptimos del flanco antes de elegir la entrada que gana para $F(x)$. El cambio de centro es constante entre las trayectorias de una pareja fija. Las alturas $l-L,L$ exceden $m_0$ y $CR^9\le R_e$ eventualmente. Las duraciones son comparables con las nominales, pues $R_e m_0^{-1/3}=o(1)$. En la ley real se pide la viabilidad simultánea de [44, §2] en la ventana física polinómica, incluyendo las ampliaciones.

Para $L=8d$ resulta $|z-x|\le4R^{\delta/2}\le R^\delta$ al tomar $R$ grande. En unidades de $d$ la parábola en la parte terminal es $-2((y-z)/4)^2=-(y-z)^2/8$. Los momentos de la norma del error en $I$ ampliado se acotan tras tomar raíz por $C_q R^{9\rho_0}$, con el cambio de centro ya incluido por §1. El margen $1/100-9\rho_0>0$ basta para el fallo arbitrario. Por concatenación del mismo prefijo con otro terminal resulta
$$
 F(x)-F(y)\le ((y-z)^2-(x-z)^2)/8+2R^{1/100}.
$$
Para un par activo $G(y)$ es finito. El competidor $(y,y)$ da, con $s=|x-y|$,
$$
 s^2\le D+F(x)-F(y)
   \le D+\tfrac14s^2+\tfrac14R^{2\delta}+2R^{1/100}.
$$
En particular $s\le C R^{1/40}\le R^{1/4}$ para $R$ grande. No se usó continuidad de $G$ ni se aplicó una estimación de probabilidad a un corte elegido por el ambiente.

## 3. El ensayo de varios intervalos y sus dos condicionamientos

Para acotar la diferencia de leyes de la pieza se pueden fijar ambos flancos completos. En cambio, al calcular la probabilidad del mal evento para esos flancos, se vuelve a su ley original. Aquí se fija sólo $(F_0,G)$, dejando sin revelar las últimas $L=\lceil dR^{3/4}\rceil$ filas del flanco largo. El perfil $F_0$ usa las primeras $l-L$ filas, incluso si se le aplica piso, y $G$ viene del otro lado o es inicial. Son conjuntamente independientes de las últimas $L$ filas. El perfil completo $F$ y el nivel $v$ generalmente dependen de éstas. Tampoco se condiciona en la viabilidad, en (6), ni en el éxito de un acoplamiento de tubos.

Considérese una lista de intervalos fijada antes del muestreo. Para cada $J_i$, (6) sitúa la entrada del terminal de un óptimo de $F(x)$ en $J_i^+$ cuando $x\in J_i$. El prefijo de ese camino es un testigo para $F_0(z)$. Recíprocamente cualquier par de trayectorias viables para $F_0$ y $D_L$ se puede concatenar, sin restricción interna adicional en la franja reunida. Por aditividad y viabilidad se obtiene $Y_i=\max_{J_i}(F+H)$ en el acierto. Se admite que $J_i^+$ se extienda más allá de $I$.

En unidades de $L$ se dividen los argumentos por $b_L=(L/d)^{2/3}\asymp R^{1/2}$ y las alturas por $a_L=(L/d)^{1/3}\asymp R^{1/4}$. Las dos proyecciones de un rectángulo quedan en **un mismo intervalo** de longitud $\le10S/b_L+2R^\delta\le C R^\delta$. Los huecos en ambos lados son al menos $R^{3/5}/b_L-2R^\delta\ge cR^{1/10}$. La envolvente de todos los rectángulos tiene longitud $\le C R^9\le R_e$. Por [46, §5] se puede tomar un parámetro de separación $D_{\rm sep}=c'R^{1/5}$ con $c'$ suficientemente pequeño. Los tubos deterministas de los $n$ rectángulos son disjuntos fila a fila. Se conservan sus ambientes y se completan independientemente fuera de cada tubo, con independencia conjunta de $(F_0,G)$. Usando contención en la muestra original y en la copia respectiva, el fallo total es $\le C_q n R^{-q/5}$ para cada orden fijo $q$ de cola elegido en este paso, más las excepciones de viabilidad. Aquí ese orden es libre e independiente del $p=10000$ de las distancias. La unión permite $n=\lfloor R^{1/10}\rfloor$ con el costo indicado en [51].

Tras fijar $(F_0,G)$, los $Y_i'$ son independientes aunque los perfiles sobre sus dominios provengan de funciones comunes. El cambio afín del centro de $L$ al del padre puede sumarse por separado a los dos perfiles en el ensayo normalizado. Al comparar el núcleo real con la referencia se usan en ambos los **mismos perfiles modificados**. El ensayo de la referencia con esos perfiles está cubierto por [38, (1)].

Para detallar la transferencia en intervalos cerrados, sea $X_i=Y_i'/a_L$ y $\Phi_c(x)=(x-c)_+$. Tomemos $u=C' R^{-1/5}$ de modo que $v_0=2D/a_L\le u$. Para cualquier extremo $c$ la función
$$
 B_{c,v_0}(x)=
 \big(\Phi_{c-u}(x)-\Phi_c(x)-\Phi_{c+v_0}(x)+\Phi_{c+v_0+u}(x)\big)/u
$$
vale uno en $[c,c+v_0]$, se anula fuera de $[c-u,c+v_0+u]$ y toma valores en $[0,1]$. Por (B) a la altura menor $L$ el error de esperanza de esta función es $\le4 e_L(CR^\delta)^p/u$. En particular se cubren los posibles átomos en los extremos de la prueba real. Para la referencia se usa el intervalo ampliado de longitud $\le3u\le1/2$ tomando $R$ grande. El número de pares de intervalos unitarios a cubrir es $\le C R^{2\delta}$. Sus centros distan a lo sumo $CR^\delta=o(L^{1/3})$ y $L\ge c\ell^{1/20-12/10^6}$ domina toda potencia fija de $\log(2+1/u)$ uniformemente en el rango de $R$. Así se cumplen las hipótesis de [38], también para perfiles extremos singulares.

La cota condicional, uniforme en $c$, es
$$
 C R^{-7/100}(\log R)^C + C_p R^{-1000+50+1/5}.                \tag{R1}
$$
En efecto $2\delta-2/25=-7/100$ y $e_L\le\ell^{-1/1000}\le R^{-1000}$. El segundo término sólo es necesario para la ley real. Ambos términos son menores en suma que $1/2$ para $R$ grande. La longitud de la ventana de **cada** ensayo en la pieza de $L$ filas es decisiva en el segundo término. Aplicar (B) a toda la envolvente de los ensayos daría allí una potencia inservible.

En el acierto, si todos los máximos en la lista están en $[v-D,v]$, se cumple $|Y_i'-Y_1'|\le D$ para $2\le i\le n$. Esta última necesidad se estima sin retener los aciertos ni $v$. Condicionando además en $Y_1'$ se obtiene $2^{1-n}$ por (R1). Se suman aparte las excepciones. Esto prueba (8) para cada lista determinista con constantes uniformes en la lista.

## 4. Cobertura, costo total y orden de elecciones

La actividad de una celda cerrada se decide por $\max_{\rm celda}(F+H)\ge v-D$. Se incluye una posible igualdad en su frontera. Los índices activos consecutivos de un grupo difieren en a lo sumo cuatro. En la envolvente de un grupo, un intervalo de longitud $10S$ que empieza al menos una celda después del comienzo y termina antes de la última celda contiene alguna celda activa completa. En efecto, a partir del primer borde de celda posterior al inicio del intervalo hay al menos nueve longitudes de celda disponibles y no puede haber cuatro celdas inactivas consecutivas entre la primera y la última activa del grupo.

Si la envolvente excede $R^{3/4}$, la lista comienza a distancia $S$ del borde izquierdo de la primera celda, con inicios sucesivos cada $2R^{3/5}$. Para $R$ grande se cumplen
$$
 10S\le R^{3/5},\qquad 2nR^{3/5}+12S<R^{3/4}.
$$
Esto deja una celda de margen al final, incluso si la última se truncó, y da huecos de al menos $R^{3/5}$. Cada intervalo de la lista contiene entonces un máximo restringido en $[v-D,v]$. Basta unir (8) sobre los posibles índices iniciales, omitiendo las listas que no caben en $I$. Hay $\le1+|I|/S\le CR^9$ candidatos. No se requiere un acoplamiento común a las distintas listas. Tampoco se estima la probabilidad condicional de (8) dada la primera celda del grupo aleatorio.

Para grupos distintos queda un hueco de al menos $4S$ en las primeras coordenadas. Al ampliar cada envolvente en $R^{1/4}$ por ambos lados e intersecarla con $I$, queda un hueco $\ge4S-2R^{1/4}\ge\sqrt D$ en las segundas. Por (7) los rectángulos así obtenidos cubren todo $\mathcal A$. El diámetro conjunto de cada par de intervalos es $\le C R^{3/4}$. Las condiciones quedan formuladas sólo en los perfiles de los exteriores. Se puede emplear como evento bueno que valgan (7) y el tope de los diámetros de los grupos. Es medible por los máximos en celdas cerradas y, para (7), en los compactos donde $|x-y|\ge R^{1/4}+1/n$ con $n$ entero positivo.

Volvemos al primer condicionamiento de §3. La ley de la pieza variada no cambia al fijar ambos exteriores. Para aplicar [42, (1)] se toma diámetro global $r=|I|\asymp R^9$ en **unidades de la pieza**, con $D=R^{1/20}\le r^2$. En cada separación se retiene en la lista restante un rectángulo que alcanza $v$. Así el déficit de los cruces sigue medido respecto del máximo global. En (3) de [51] se paga una constante común por las distancias básica y fuertes, admisible en [42, (1)] aumentando constantes. Con a lo sumo $CR^9$ grupos, el costo condicional queda acotado por
$$
 C e_m R^9\left(R^{9p-(1/20-9\rho)h}+R^{3p/4}\right).
$$
En las excepciones se conserva el costo de (B) de la altura $d$ en $I$, de modo que la contribución en esperanza es $\le C_A e_m R^{9p-A}$. Se puede solicitar la potencia $A>9p+100$ **después de las uniones** de §3 y de este apartado, aumentando primero los órdenes de momentos en cada ensayo. Es innecesario restringir o seleccionar la pieza variada en función de su propio resultado.

El peor exponente de la primera potencia dentro del paréntesis es a lo sumo $90000-0.04991\cdot10^8=-4901000$. La segunda potencia puede pagarse incluso usando sólo $\tau^{1/3}\le1$ al volver a las unidades del padre. Sumando los $k\le2R^{12}$ términos, incluyendo §1, el costo es
$$
 C e_m\big(R^{7521}+R^{-88}\big)+O_B(\ell^{-B}),
$$
con $7521=21+3p/4<p$. Esto vale también para la prueba de media. Se fijan primero los exponentes y las constantes $A_0,C_*$ de [49, §1](49_propagacion_fuerte.md). Después se fijan los órdenes de precisión, se elige $R_0$ para los márgenes geométricos, probabilísticos y la absorción en $e_mR^p$, y por último se hace crecer $\ell$ para los umbrales uniformes y el error absoluto. Si se usa [50, §1](50_cierre_centros.md) para obtener la comparación de centros, sus dos medias a la altura actual siguen siendo una entrada que se debe conseguir antes de [51]. No hay selección de $R_0$ en función de la partición o calibración aún por hacer en el compacto. La prueba tampoco permite cambiar luego $A_0,C_*$ a valores arbitrariamente grandes manteniendo el mismo $R_0$.

## 5. Variante opcional de la lista

Para una potencia de fallo $A$ prefijada, el número de copias en cada ensayo puede tomarse fijo. En efecto (R1) es $\le R^{-1/20}$ para $R$ suficientemente grande. Basta tomar $n_A$ entero con $(n_A-1)/20>A+10$. La condición relativa a $Y'_1$ cuesta entonces $\le R^{-A-10}$ por lista antes de agregar las excepciones de acoplamiento y localización, a las que se pide por separado esa misma potencia. Con $n_A$ fijo se puede reemplazar en §4 el tope del diámetro de cada grupo por $R^{2/3}$, pues $2n_A R^{3/5}+12R^{1/2}<R^{2/3}$ para $R$ suficientemente grande según $A$. La unión de las listas cuesta a lo sumo $CR^9$ como antes. Esto permite en el costo final $21+2p/3$ en lugar de $21+3p/4$. La variante evita incluso el uso de una familia creciente de copias en [46, §5]. El dictamen sobre [51] no depende de ella.
