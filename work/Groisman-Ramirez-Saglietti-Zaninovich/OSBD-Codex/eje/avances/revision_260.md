# Revisión independiente de [260] · Serie por volúmenes y dos duraciones

**14 de diciembre de 2026. Dictamen favorable al resultado asintótico.** Revisé [260](260_serie_por_volumen_y_orden_arbitrario_con_dos_duraciones.md), SHA-256 abreviado 13bb85e60dd58500. Se sostienen (1)–(9) con los cuantificadores que preciso abajo. La receta da el orden pedido para cada $q>0$ fijo, incluida la pendiente. No encontré una pérdida de potencia ni una circularidad. El control frente a la forma es asintótico. La cola al enumerar las palabras tiene además una cota numérica explícita. La lista de escalas y los signos anteriores al agrupamiento importan para interpretar el resultado.

## 1. Ley y cómputo de las dos medias

Tomo [259, §§1 y 4](259_grupos_por_envolvente_y_ambos_signos_a_toda_distancia.md), versión 91c48856a014aab1. A duración determinista $V$ en $m$ filas de tasa uno, se calcula cada máximo en **toda la palabra**, con cero en la inviabilidad del requisito particular. El pleno da exactamente $L_m-K_m^0$, incluso si la primera visita de todas las filas es posterior a $V$. La anulación conjunta de pérdidas usada en [142] daría otro valor en ese caso. La diferencia de cuatro términos de cada intervalo retiene los subconjuntos que tocan las dos puntas y da $-\delta$ por [259, (1)]. Así $U_m$ lleva los términos individuales con signo positivo y las interacciones con signo negativo. En $g_{[q]}$ ambos signos se invierten. No se extrae un par típico ni se borran bordes de la caja. Para $m=1$ incluso la palabra vacía da $D_{[1]}=0$.

Si $H=\lceil 4mV\rceil$ y $\mu=mV$, la media truncada es exactamente
$$
 e^{-\mu}\sum_{x=0}^H \frac{V^x}{x!}
                 \sum_{\omega\in[m]^x}D_{[m]}(\omega).
$$
La probabilidad de cada palabra incorpora el factor $m^{-x}$ condicional al conteo. Se omite la cola sin renormalizar. Como $0\le D_{[m]}\le X$ para $X$ el conteo, el error queda acotado por
$$
 E(V)=\mu\exp(-(5-e)\mu)
$$
por [259, (4)], usando $\mathbb E[X{\bf1}_{X>H}]=\mu\Pr(X\ge H)$. Para sumar módulos de las envolventes basta anteponer $2m^2$. Con $V_0=m\ell$, $V_1=m\ell+w_m$ se paga $E(V_0)/m$ para el valor y $(E(V_0)+E(V_1))/w_m$ para el apoyo. Ambas duraciones satisfacen $m^2\ell\le mV_j\le3m^2\ell$. Los costos son menores que cualquier potencia inversa de $\ell$ en el régimen de la nota.

La suma finita usa enteros por la recurrencia de [259, §4] y funciones elementales de los parámetros. Por ejemplo, para $\ell,q$ racionales positivos, $\ell>1$, los techos se pueden decidir por comparación algebraica, también en igualdad con una potencia de dos, y las exponenciales se pueden encerrar con la precisión que se fije. Las constantes y umbrales grandes de [72] en cambio no se computan aquí. El certificado de (2) es el orden uniforme asintótico pedido en [la consigna A](../GOAL_EJE_FORMA_Y_UNIFORMIDAD.md). Un intervalo numérico para $g$ a un $\ell$ concreto requeriría controlar además el error de volumen en ese $\ell$.

## 2. La cancelación y los exponentes de (2)

En [67, (1), (5)–(6)](67_defecto_medio.md), d6081b91cbc7703c, y [72, (1) y §5](72_potencia_casi_media.md), a44be8501e3fb4b3, se toma $d=m$, $\lambda=\ell$, con un mismo grado fijo para las dos observaciones y $\gamma=1/2-\eta$, $0<\eta<\min(\epsilon,1/2)$. La versión de [72] cubre precisamente esas tres fórmulas de [67], también bajo el umbral de la inducción y para cualquier apoyo. El $w_m$ es el de [43, (1)](43_consistencia_de_centros.md), con factor dos. Para $j=0,1$ la referencia cruda que se resta de la media libre y de la media de visitas es la misma **a esa duración** $V_j$. Resulta
$$
 \mathcal D_m(V_j)=mv+jw_m(b-b_\ell)+r_j,\qquad
 |r_j|\le C m^{1/3}\ell^\eta .
$$
Luego en (3) se controlan $|r_0|$ y $|r_1-r_0|$. Se cancelan incluso las medias de referencia dependientes de la duración. Sólo se comparan esperanzas. En particular $\widehat b_{[q]}=b-P_{m(q)}$ tiene el signo correcto sin requerir derivabilidad. Dividir da los dos costos
$$
 C\ell^\eta m^{-2/3},\qquad C\ell^{-1+\eta} m^{-1/3}.
$$
Se tiene $\ell^{3q/2}\le m(q)<2\ell^{3q/2}$, de donde (2) sin redondeo adicional. El grado de comparación puede ser mayor que el de los índices observados. Se fija previamente y se elige el $J$ de [72] para esa $\eta$. No se deduce uniformidad en órdenes crecientes.

## 3. Suma absoluta de las diferencias agrupadas

Para cada $\ell>1$ fijo, [67, (2)] y [56, (2)](56_forma_de_visitas.md) dan $A_m\to a$, $B_m\to g$ en las definiciones de [260, §2]. Se concatenan bandas de filas disjuntas en los tiempos deterministas $0,m\ell,2m\ell$. Casi seguramente no hay marcas en esos cortes. No hay restricción de conexión adicional para el libre. Así $A_m\le A_{2m}\le a$, la última por iteración y paso al límite. Para las visitas, si $I_1,I_2$ son los indicadores de viabilidad y $X_1,X_2$ los pesos con piso,
$$
 K_{2m}^0\ge X_1I_2+X_2I_1 .
$$
Si falla cualquiera de las mitades los dos sumandos valen cero. Cada $X_i$ es independiente del indicador de la otra mitad, y esto da $B_{2m}\ge B_m(1-p_m)$ tras dividir por $2m$. La ley de primeras visitas de [56, §2] da el mayorante de $p_m$ por Chernoff con $1-1/\ell\in(0,1)$.

Con $n_j=2^j m$, $\Delta B_j=B_{n_{j+1}}-B_{n_j}$, se cumple
$$
 \sum_{j=0}^{h-1}|\Delta B_j|
    =B_{n_h}-B_m+2\sum_{j=0}^{h-1}(-\Delta B_j)_+
    \le B_{n_h}-B_m+2a\sum_{j=0}^{h-1}p_{n_j}.
$$
La serie final es finita por $\ell-1-\log\ell>0$. Hacer $h\to\infty$ y sumar la variación monótona del libre da (6). Esto prueba (4) y su convergencia absoluta por escala, después de promediar las sumas con signos. La unicidad se entiende **fijadas todas las sumas parciales** $a-U_{2^h}$. La condición de usar tamaños diádicos por sí sola admitiría cambiar dos sumandos consecutivos por términos que se compensan.

Para (5) se trabaja con $\ell$ suficientemente grande según $q,\epsilon$. La prueba de (6) por sí sola no es uniforme al acercarse $\ell$ a uno. Entre $h(q)$ y $h(q+1/2)-1$, el mayor tamaño de la diferencia es $m_*=2^{h(q+1/2)}$. Un solo grado fijo mayor que $1+3(q+1/2)/2$ cubre todos los términos. Se suma $C\ell^\eta 2^{-2j/3}$ a partir de $h(q)$ usando (3) en los dos tamaños. Desde $m_*$ se usa (6) sin extender el grado.

En detalle, si $\mu_m^B$ es la media de [28, (1)](28_suavizado_browniano.md) en $(0,0)$, [65, (1)](65_tasa_gue.md) da $\sup_m|\mu_m^B|<\infty$ por variación ponderada. Por [43, §1] la media cruda en $V_0$ es $ma+s_m\mu_m^B$. Aplicar [67, (5)–(6)] en $m_*$ da, respectivamente, $A_{m_*}=a+O(s_{m_*}/m_*)$ y $B_{m_*}=g+O(s_{m_*}/m_*)$. Aquí basta un exponente positivo en aquellas fórmulas. Se obtiene
$$
 s_{m_*}/m_*=\sqrt\ell\,m_*^{-2/3}\le\ell^{-q}.
$$
Si $c_\ell^*=\ell-1-\log\ell$, la cola de inviabilidad en (6) queda acotada por $2a e^{-m_*c_\ell^*}/(1-e^{-m_*c_\ell^*})$. Esto incluye todas las escalas superpolinómicas. La prueba no da suma absoluta sobre los subconjuntos antes de agrupar ni una serie análoga a $\ell$ fijo para las pendientes.

La interpolación entre órdenes del final de §2 sólo requiere [253, (1)](253_forma_con_resto_de_orden_13_sobre_6.md) para el paréntesis inicial con $g_3$. La telescopía acaba exactamente en $g_{[q_p]}$. Si $q_1>5/2$ basta $\epsilon<q_1-5/2$ para el error reescalado $o(1)$. La existencia y el valor de un cuarto coeficiente constante quedan abiertos.

## 4. Altura, campos y redondeos

El corrimiento de la variable puntual al cambiar el centro es $k^{2/3}(g-g_{[q]})/\sqrt\ell$. Se evalúa [75, (1)](75_tasa_puntual.md) en el umbral menos ese corrimiento y se usa [63, (1)](63_densidad_uniforme.md) con $m=\infty$ y los dos perfiles de prueba puntuales en cero. Resulta (7) con constante dependiente de $\nu,\gamma,q,\epsilon$, para todo perfil medible permitido, incluso escogido con los relojes, y con $-\infty$ permitido en el fallo de acceso. Para la convergencia hace falta además $k\to\infty$. Si el grado efectivo $\nu_0>0$ es menor que uno, se aplica la entrada con $\max(1,\nu_0)$ y sólo se usa $\nu_0$ en el traslado. Lo mismo vale en las dos cartas del campo. Resolver $2\nu_0/3<q+1/2$ y luego $a_*/(1-a_*)<3q/2+3/4$ da (8), incluidos $9/2$ y $9/11$ para $q=5/2$.

Pongo $d_g=g-g_{[q]}$, $d_b=b_\ell-\widehat b_{[q]}$. En [59, (1)](59_transferencia_osbd.md) se añade al campo exacto
$$
 \frac{K(t-s)d_g+\tau(y-x)d_b}{\sigma}.
$$
Las dos diferencias de coordenadas son de módulo $\le 2R$. El centro conserva los tiempos nominales y el factor $K(t-s)$, aun con las dos columnas extremas y los redondeos de [59, §2]. Se obtiene (9) y para el segundo sumando basta $\nu_0<3q/2+3/2$. La estimación determinista se extiende a las elecciones simultáneas de perfiles. En una malla de paso tendiente a cero se aplica en los vértices de un compacto ampliado, en el evento de finitud común de [59, §6]. La interpolación preserva la cota por convexidad y la continuidad del paisaje permite volver al compacto inicial.

Para los cortes de [209, (1)](209_campo_en_tiempos_fisicos.md), [208, (3)](208_forma_dual_y_curvatura_media.md) da $v(r)=b_\ell$ y $-r=g-\ell b_\ell$. Con $n=j-i$ efectivo y $W=2K^{2/3}$,
$$
 n=K(t-s)+W(y-x)+e,\qquad |e|\le 2(R+1).
$$
Esto incluye los errores de piso en posiciones negativas y los cambios permitidos de cada índice. La diferencia de centros es
$$
 n d_g+(T(t-s)-\ell n)d_b
       = n d_g-\ell\big(W(y-x)+e\big)d_b .
$$
Al dividir por $s_K$ se recupera (9). Los tiempos perturbados de [209] dejan intacto el centro nominal. La identidad usa $n$ avances aunque la caja tenga $n+1$ columnas. Cambiar sólo uno de los términos del centro a una convención distinta podría perder la cancelación a escala $T$. El paisaje es $\mathcal L(-x,s;-y,t)$ en el acoplamiento común con [87, (1)](87_tasa_del_campo_en_un_dominio_creciente.md). Para las escalas meramente equivalentes en la primera carta basta, sobre ese acoplamiento canónico, cambiar allí las coordenadas espaciales por el factor $\tau/w_K$ y la altura por $s_K/\sigma$. En compactos esto conserva el límite conjunto por continuidad.

Para la tasa, tómese $\epsilon>0$ tan pequeño que
$$
 d=\min\big(q+1/2-\epsilon-2\nu_0/3,\ (1+q)/2-\epsilon-\nu_0/3\big)>0 .
$$
El lado derecho de (9) es $O(R\ell^{-d})=O(RK^{-d/\nu_0})$. Tomar $0<\xi<d/(5\nu_0)$ menor también que los exponentes de [87, §1] y [209, §1] hace el traslado $o(R^{-4})$ para $R=K^\xi$. El dominio y los errores admitidos de índices se restringen al radio nuevo, con $\mathcal D_{R/2}$ en la carta física. El acierto original en un dominio mayor basta con el mismo paisaje, por lo que el fallo es $O(R^{-100})$. Esta tasa emplea las hipótesis cuantitativas de las escalas de [87] y las unidades de [209]. No se amplía el rango de la comparación con el libre en los mismos relojes de [116, §2](116_campos_conjuntos_y_umbral_de_la_pendiente.md).

Finalmente, si $C_K=K^{2/3}d_g/\sqrt\ell$ y $D_K=2K^{1/3}\sqrt\ell\,d_b$ tienen límites finitos $C,D$, las derivas límite son $C(t-s)+D(y-x)$ y $C(t-s)-D(y-x)$ en la primera y la segunda carta respectivamente, uniformemente en compactos. Los redondeos anteriores quedan absorbidos pues $R=o(K^{2/3})$ para esos radios. En la frontera $K=\ell^{3q/2+3/4+o(1)}$, (2) aún da $D_K=O(\ell^{-1/4+\epsilon+o(1)})\to0$ tomando $\epsilon<1/4$. El desplazamiento de forma $C_K$ queda indeterminado. Por ello (8) es un umbral suficiente de la receta y las conclusiones siguen limitadas a grados fijos.
