# Revisión independiente de [213] · Dos caminos sin cobros comunes

**14 de diciembre de 2026. Dictamen favorable a (1)–(4) y a la conclusión de dos límites.** Revisé [213](213_dos_caminos_disjuntos_en_un_tubo.md), primero con prefijo SHA-256 e59f05770a00aa77 y luego 36039550c9df71a6. La segunda versión incorpora la precisión que pedí sobre la medibilidad del desempate. No queda una objeción matemática. La cota de §1 es simultánea sobre parejas para el intervalo y la malla prefijados. La de §5 corresponde a una sola selección global hacia el destino fijado y exige la independencia de la entrada respecto de la losa.

## 1. Orden de desempate, datos y marcas

La regla de [59, §2](59_transferencia_osbd.md) permite omitir cualquier marca. Dada la columna de partida, una lista cronológica completa de marcas cobradas, con sus columnas y tiempos, determina cada paso de avance o permanencia y la posición en los cortes deterministas. Los empates de tiempos tienen probabilidad nula y casi seguramente no hay marcas en esos cortes. En particular no hace falta conocer el fondo para ubicar los centros del tubo que corresponde a una lista. El certificado vacío es posible si no se avanza.

La estabilidad al borrar marcas ajenas y la medibilidad son condiciones diferentes. Por ejemplo, en dos columnas de cero a uno considérese una marca en uno, luego una en cero y finalmente otra en uno, en tres intervalos abiertos disjuntos y ordenados, sin otras marcas. Hay dos óptimos con dos cobros cada uno. Un orden que privilegia al que tiene su primer tiempo en un subconjunto no medible del primer intervalo y deshace los demás empates prefiriendo el primer tiempo mayor sería estable al borrar marcas ajenas. En el evento descrito la selección revelaría la pertenencia a ese conjunto de un tiempo uniforme. La exigencia boreliana actual elimina esta dificultad. En §5 se incluye además el índice de partida y la medibilidad conjunta con el dato de entrada.

## 2. Signo y uniformidad de la media

Para desplazar los dos argumentos de $Z$ en $h_1,h_2$ se toman los parámetros $r=1,d=0,e=h_1,v=h_2-h_1$ de [166, (1) y §4](166_ley_conjunta_de_observaciones_cercanas_y_separadas.md). Son realizables en [165, (1)](165_independencia_de_campos_en_ventanas_separadas.md) tomando $K_a=K_b=n$, $\ell_a=n^2$, $\ell_b=\ell_a(1+2v n^{-1/3})$, $I_a=I_b$ y $U_b-U_a=e w_a$. La igualdad de leyes de los campos límite da
$$
        (Z(x+h_1,y+h_2))_{x,y}\ \stackrel{\rm ley}=\ (Z(x,y))_{x,y}.
$$
Es una identidad para toda traslación determinista. Las ventanas del paso pueden hallarse a gran distancia mutua. La constante en el control del supremo sobre su producto no crece con esa distancia porque se usa $L\le Z$ y la identidad anterior.

Sean $X,Y$ los dos valores del paisaje de cero a cero en los intervalos consecutivos de longitud uno. Son independientes, de media común $\mu$ y varianza común finita estrictamente positiva. Por composición $L(0,0;0,2)\ge X+Y$ y por escala su esperanza es $2^{1/3}\mu$. De aquí $\mu\le0$. Con igualdad, la diferencia no negativa sería nula casi seguramente y la varianza del lado izquierdo tendría que ser a la vez $2^{2/3}$ y $2$ veces la de $X$. Se obtiene $\mu<0$. La continuidad y el momento integrable del supremo en un compacto fijo, por [87, §6](87_tasa_del_campo_en_un_dominio_creciente.md), permiten reducir $\lambda_0$ y luego aumentar $D_0$ para conservar una media $\le-5d_0$ con $d_0>0$.

## 3. Tamaño del paso y costo de los dos recortes

Póngase $K'=qK$, de modo que $T'=qT=K'\ell$, $W_q=2(K')^{2/3}$ y $S_q=\sqrt\ell(K')^{1/3}$. Se puede escoger $0<\delta<1/10$ con $\epsilon(1-2\delta)\ge100\delta$, usando el exponente de [209, (2)](209_campo_en_tiempos_fisicos.md). Entonces
$$
 K^{1-2\delta}\le K'\le K\le\ell^\nu,\qquad
 R'=(K')^\epsilon\ge K^{100\delta}.
$$
Tras trasladar el paso a cero y restar $m=\lfloor Kt_{k-1}\rfloor$ a las columnas, para cada pareja entera $i,j$ se toman
$$
            x=\frac{i-m}{W_q},\qquad
            y=\frac{j-m-K'}{W_q}.
$$
Estos argumentos recuperan exactamente las columnas. Su módulo es $\le 2+K^{7\delta/3}+\lambda_0<R'/2$. La duración reescalada es uno. El avance entre bandas de centros es $K'$ salvo $O(K^{2/3+\delta})$, de modo que todas las parejas satisfacen $i<j$ para $K$ grande. El centro por pareja es $v qT-r(j-i)$ con los mismos $r,v$ de la losa entera, porque $\ell$ permanece fija.

Sean $A$ el acierto de campo en ese paso, $e=2(R')^{-4}$, $H=J^{2/5}$ y $V=\max(-D_0,\sup Z)$ en el cuadrado trasladado. En $A$, $\widehat U\le V+e$ y $|\widehat U|\le D_0+(\sup Z)^++e$. En el complemento, $|\widehat U|\le D_0+H$. Para la primera estimación es importante reponer la masa retirada de $V$ aun si $A$ depende del paisaje. De $V\ge-D_0$ sale
$$
 \mathbb E\widehat U
     \le \mathbb E V+e+(D_0+H)\Pr(A^c),\qquad
 \mathbb E\widehat U^2
     \le C+C(D_0^2+H^2)\Pr(A^c).
$$
Como $\Pr(A^c)\le C(R')^{-100}$ y $H^2\le K^{4\delta/5}$, se obtiene (2). No se requieren momentos de un premio de OSBD sin recortar en el fallo.

Sea $G$ el evento en los relojes de que en todos los pasos y todas las parejas permitidas se respete el tope $H$. En una aplicación de [209, (2)] por paso se cubren todas sus parejas. Hay $O(K^{4/3+2\delta})$ parejas enteras por paso al juntar todas las ventanas permitidas. La cola puntual de [87, §6] es uniforme porque $L\le Z$. Así
$$
 \Pr(G^c)\le C J (R')^{-100}
       +C J K^{4/3+2\delta}\exp(-c_0 J^{3/5})
       \le C K^{-30\delta}.
$$
El segundo sumando admite cualquier potencia por $J^{3/5}\ge(\log K)^{6/5}$. El primero paga el número de pasos una vez. Basta cada acoplamiento marginal para acotar el evento de relojes de su paso. No hace falta acoplar paisajes independientes ni multiplicar el fallo del campo por el número de parejas o listas.

## 4. Prueba creciente y asociación

Para una lista de centros fijos, cada máximo con accesos fallidos de valor $-\infty$ es no decreciente por adición de marcas. Ambos recortes conservan esta propiedad. Cada variable usa sólo los relojes de su paso y son independientes en el fondo fresco. Para $\theta=J^{-2/5}$ y $z\le1$ se tiene $e^z\le 1+z+\exp(1) z^2/2$. En particular, para $J$ grande, (2) da $\mathbb E\exp(\theta\widehat U_i)\le\exp(-2d_0\theta)$. Aplicando Markov al producto se obtiene (3), con exponente $-d_0J^{3/5}$.

En una muestra de $G$ con un rival infractor, sean $i_{k-1},i_k$ sus columnas en los cortes del paso $k$ y $n_k$ sus cobros allí. El valor
$$
             b_k=\frac{n_k-v qT+r(i_k-i_{k-1})}{S_q}
$$
es $\le H$ por comparación con la semilla en la muestra original. Al quitar la lista completa elegida el mismo rival en el tramo sigue siendo factible, pues no usa ninguna de las marcas retiradas allí. Por ello en el fondo restante $U_k\ge b_k$ y $\widehat U_k\ge b_k$. Se telescopan los avances del **rival**. Los máximos entre ventanas pueden provenir de parejas que no empalman entre sí, lo cual no interviene en la desigualdad. Se concluye $\sum_k\widehat U_k\ge\sum_k b_k\ge-d_0J$.

Para una pareja prefijada y una lista cronológica de inserciones $\sigma$ factible que cumple la banda, sea $D_\sigma(\eta)$ el suceso de que $\sigma$ sea exactamente la lista elegida en $\eta+\sigma$. Sea $B_\sigma(\eta)$ el suceso de (3) en el fondo $\eta$ con centros fijados por $\sigma$. El primero es decreciente porque al quitar puntos del fondo la lista permanece disponible y los competidores supervivientes conservan sus premios y sus prioridades relativas. El segundo es creciente. En un volumen determinista finito que incluye todas las columnas relevantes, las dos probabilidades condicionales dadas las cuentas en las celdas son respectivamente decreciente y creciente en esas cuentas. Esto se verifica acoplando las posiciones uniformes dentro de cada celda. La desigualdad de asociación para cuentas independientes acota la **esperanza del producto de esas dos probabilidades condicionales** por el producto de sus esperanzas. Al refinar las particiones, convergen a los indicadores por martingalas y se obtiene
$$
     \Pr(D_\sigma\cap B_\sigma)
                   \le \Pr(D_\sigma)e^{-d_0 J^{3/5}} .
$$
En particular el argumento no supone independencia condicional de los indicadores dadas las cuentas.

Escribiendo $\Lambda$ para la medida de conteo en columnas por Lebesgue en tiempo y $\Delta_n$ para las listas de $n$ marcas ordenadas temporalmente, Mecke acota el fallo en $G$ para la pareja por
$$
 \sum_{n\ge0}\int_{\Delta_n}^{*}
     \Pr(D_\sigma\cap B_\sigma)\,d\Lambda^n(\sigma)
 \le e^{-d_0J^{3/5}}
     \sum_{n\ge0}\int_{\Delta_n}^{*}
                    \Pr(D_\sigma)\,d\Lambda^n(\sigma)
 \le e^{-d_0J^{3/5}} .
$$
El asterisco impone factibilidad y banda. El orden cronológico enumera una sola vez cada lista. La última suma es la probabilidad de que haya lista elegida que cumpla la banda, contando la vacía si corresponde. La condición $G$ sólo se usó para deducir la prueba creciente y se retiró antes de aplicar asociación. Se suma después sobre $O(K^4)$ parejas. Cualquier potencia fija adicional en esta última suma se absorbe. Se permite elegir la pareja con ayuda de los relojes cuando se respeta la selección prescrita para ella.

## 5. La variante de dos límites

Se fija un destino y se condiciona en los valores de entrada sobre la lista finita determinista de orígenes, independientes de la losa. En las integrales anteriores se añade la suma sobre el índice de partida y se exige la elección global entre todas las partidas hacia ese destino. Los precios ahora fijos no alteran la monotonía. La última suma **incluyendo los índices de partida** sigue acotada por uno, aunque la lista de entrada crezca con $K$. Basta que sea finita a tamaño fijo para delimitar el volumen. La estimación se refiere a la existencia de una lista elegida en banda y un rival, sin condicionar en acceso, en banda ni en el origen ganador.

A $l>0,C_0$ fijos se escoge $J$ grande y se deja $K\to\infty$ con $q=l/J$ fijo. La prueba de (2) funciona con este orden porque no necesitó la desigualdad $J\ge\log^2 K$. En (3) basta que $J$ supere una constante. El cambio necesario es el costo de $G^c$. En unidades de paso el radio es ahora $\le 2+\lambda_0+C_0(J/l)^{2/3}$. Por [183, (2)](183_curvas_de_accion_casi_maxima_en_el_paisaje.md) a duración uno,
$$
 \sup Z\le C(l,C_0) M_L\log^{2/3}(2+J)
$$
en ese dominio. En consecuencia, sumando el fallo de aproximación una vez por paso y el costo de esta cola, se obtiene
$$
 \Pr(G^c)\le C J(qK)^{-100\epsilon}
       + C J\exp\!\left(-c\frac{J^{3/5}}{\log(2+J)}\right).
$$
El primer término desaparece a $J$ fijo. El segundo más el costo de (3) es $\le C e^{-d_1 J^{1/2}}$ para $J$ grande, pues $J^{1/10}/\log(2+J)\to\infty$. Esto confirma (4), sin unión por las columnas de entrada.

Para cada $J$ suficientemente grande con $d_0l^{1/3}J^{2/3}>C_1$, toda $\zeta\le\lambda_0(l/J)^{2/3}$ fuerza la cercanía en los cortes. Un premio $\ge-C_1 S$ contradice (1) porque $J S_q=l^{1/3}J^{2/3}S$. Se toma límite superior en $K$, luego $\zeta\downarrow0$ y finalmente se hace arbitrariamente grande ese $J$. No se pide un costo uniforme en $K$ para $J$ que tienda a infinito antes del primer límite.

## 6. Origen del argumento

Consulté el 14 de diciembre de 2026 el [registro superior](../../REGISTRO.md), el [índice](../../avances/objetivo_2/README.md), el [tomo I, cap. 10 §§1–3](../../avances/objetivo_2/manuscrito_equilibrio.md), prefijo SHA-256 2e10e3e000ea06df, y la [revisión, §§6 y 16](../../avances/objetivo_2/revision.md), 4621712557d473e9, favorable bajo sus entradas. El mismo mecanismo de lista completa para destino fijo figura en la [prueba principal, VII §6.1](../../avances/prueba_objetivo.md), 7aee037f6303ef62. El capítulo 10 usa (CU) en pendientes interiores y para muchas salidas impone otra condición sobre el primer o último destino de una clase. En [213] esa condición se evita por la unión explícita en §4 y la selección única en §5. La asociación se vuelve a demostrar en la ley ordinaria, sin peso por masa o evento. El precio de un paso procede de [209, (2)], versión a5a137f18955c4ec, y de la ley del paisaje. No se invoca una constante interior al llevar $c=1/\ell$ a cero ni hay dependencia circular con el resultado auditado.
