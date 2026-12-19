# Revisión independiente de las secantes en unidades reducidas

**14 de diciembre de 2026. Dictamen favorable.** Revisé [271](271_secantes_uniformes_en_precios_y_velocidades_reducidos.md), versión c7842253db8d9aeb. Verifiqué (1)–(6) tomando como entrada [270, (1)](270_dos_signos_espaciales_por_entrada_desde_una_fila.md), cb8d5c8ffd249c16, que ya cuenta con [dictamen favorable](revision_270.md). No encontré una brecha. Las constantes en (1)–(3) sirven simultáneamente en los compactos reducidos indicados, sin condición entre el tamaño de una separación positiva y $M$.

## 1. Correspondencia de precios y parte superior de (1)

Por [208, (1)–(5)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd, se usa el precio por avance con signo positivo en el máximo afín y $r(c)=-G'(c)$. Para las inversas utilizo [06, (Inversas)](../../avances/auditoria_kpz/prueba/06_velocidad.md), 854da77aad4e8c0d, con la [lectura de la prueba común](../../avances/auditoria_kpz/lecturas/comun.md), e25ef6f25cfe027f. Se trata de inversas exactas en los abiertos de 06. Todo el intervalo $[-bM,-aM]$ está por debajo de un precio interior **fijo** $R$ para $M$ grande. Por tanto
$$
 c_p=v'(Mp),\qquad r(c_p)=Mp,\qquad M_p=c_p^{-1/2},
 \qquad C_M(p)=M^2c_p .
$$
La expansión [208, (5)] en $m=-Mp\in[aM,bM]$ da $C_M(p)=p^{-2}+O_{a,b}(M^{-3})$ y $M_p\asymp_{a,b} M$. Aquí se usa la expansión del argumento maximizador, sin derivar una cota de error. Todos los bloques se centran exactamente en $Mp$, también los de longitud arbitrariamente grande.

Para $h\ge M^{-2}$ la diferencia queda acotada por $C(h+M^{-3})\le C'h$, suficiente en $0<h\le b-a$. Para $h<M^{-2}$, con $u=\log(1/h)$, se tiene
$$
 \log(2+1/(Mh))\ge u/2,\qquad \log(2+1/h)\le u+\log 3 .
$$
Aplicando [268, (1)](268_modulo_estirado_uniforme_de_la_velocidad.md), b426b9325e78f91f, con ese $R$, si $\sqrt u\ge (6/d_0)\log M$ el exponente después de multiplicar por $M^2$ es a lo sumo $-d_0(1/\sqrt2-1/3)\sqrt u$. En el otro rango la primera cota da $CM^{-2}\le C e^{-d_0\sqrt u/3}$. Esto confirma el módulo reducido en todo el rango, incluida la transición. La [revisión de 268](revision_268.md) es favorable y las precisiones posteriores sobre el dominio y la inversión son compatibles con este uso.

## 2. Ley conjunta, grados y umbrales

Se toma una terna determinista de equilibrios ordinarios de gradientes enteros, estacionaria en espacio y tiempo, con los mismos relojes y entrada conjunta independiente de su futuro desde cada corte determinista. De [212, §2](212_horizonte_estacionario_en_ventanas_polinomicas.md) interesa la construcción por orden. El dominio de su teorema sobre el horizonte no se invoca para cubrir precios separados por orden $M$. Para cualquier terna finita se puede iniciar con gradientes $\lfloor Mp_j+U_i\rfloor$ usando la misma uniforme por fila, conservar el orden mediante las dos partes no decrecientes de la transferencia y promediar en tiempo como en [211, §2](211_oscilacion_ordinaria_y_origen_estacionario.md). A cada precio se tiene el mínimo exacto $v(Mp_j)-c_{p_j} Mp_j=G(c_{p_j})$ y la identificación de la marginal de [03, primer apartado](../../avances/auditoria_kpz/prueba/03_equilibrio.md), cf6eb30e13fe82ad. Alternativamente se acoplan directamente las tres leyes invariantes por el promedio común de 03. El límite y la unicidad en cada precio se requieren puntualmente. No se pide una tasa en los huecos entre precios.

En (4), $S_l-Mpl$ es el opuesto del incremento centrado en [216, (2)](216_momentos_uniformes_del_equilibrio.md), 3cf4a1d695351cec. Para $m\le M^{4/\delta}$ basta fijar $\nu>\max(1,2/\delta)$ y luego $M$ grande para tener $m\le (M_p^2)^\nu$ uniformemente. Para $m>M^{4/\delta}$ la razón entre el mayorante de [270, (1)] y $M\sqrt m$ es
$$
 \le C M(q+\log(2+M_p+m))^{12}
 \le C_{q,\delta}m^{\delta/4}m^{\delta/2}.
$$
Así basta cualquier $\delta>0$ fijo. Para la prueba de secantes sólo se requieren órdenes dos y cuatro. El umbral de $M$ para ambos se elige antes de fijar la separación.

Verifiqué el uso de [08, (Balance-umbral)](../../avances/auditoria_kpz/prueba/08_umbral.md), 9b95059957277a42, para $m$ arbitrario. En la proyección inversa del indicador de $S_m>l$ la suma integrada de cuadrados de los saltos potenciales cuesta a lo sumo la varianza ordinaria. A premios futuros fijos la diferencia $P_i-Q_i$ es no creciente donde hay acceso, y para cada nivel determina el signo del cambio. Si los orígenes distan entre uno y $R$, para el mínimo se toma $l=S_m$ y se actualiza el menor origen. Para el máximo se toma $l=S_m-1$ y se actualiza el mayor. El respectivo desempate estricto en uno de los dos destinos y la integralidad sitúan la fila en una lista de a lo sumo $R$ enteros fijada por los premios y el nivel. La media de la distancia es $m$ por traslación, de modo que el descarte es $m/R$. El promedio en $[t/2,t]$ se aplica por la coherencia de cada regla extrema. Esta parte de 08 precede al uso de gradientes con colas exponenciales. Véanse también [269, §2](269_momentos_temporales_con_perdida_logaritmica_uniforme.md) y su [dictamen](revision_269.md).

Con $w=M m^{1/2+\delta}\ge1$, Markov aplicado al indicador o al complemento según el lado de $Mpm$ da
$$
 \sum_{l\in\mathbb Z}\sqrt{\operatorname{Var}\mathbf1_{\{S_m>l\}}}
 \le C_\delta\sum_l (1+|l-Mpm|/w)^{-2}
 \le C'_\delta w .
$$
El corrimiento del centro respecto de la red entera es inocuo. Para $\tau=t/(M^2m^{2+2\delta})\ge1$ el entero $R$ está entre $m\tau^{1/3}$ y $2m\tau^{1/3}$ y ambos costos son $O_\delta(\tau^{-1/3})$. Para $\tau<1$ basta uno. Así se verifica (5). La coincidencia de los orígenes bajo una regla extrema implica la existencia de un origen común aun cuando haya otros óptimos.

## 3. Identidad de flujo y cobro a la fila final

Contrasté [12, flujo y parejas](../../avances/auditoria_kpz/prueba/12_secantes.md), e412e98c7777514d, y la [segunda lectura, N042](../../avances/auditoria_kpz/lecturas/secantes.md), c8ccf52a4b2cf049. Se utiliza la alternativa de Cesàro. Las constantes de (Secantes) en compactos interiores y la hipótesis adicional $L=1$ de esa fuente no entran en [271].

Las diferencias de gradientes son no negativas y $0\le A_i\le a_i$, $0\le B_i\le b_i$ porque $f$ es no decreciente y 1-Lipschitz. Si $A_i>0$ entonces $\eta_i^2>0$, de donde $B_i=b_i$. En $k=1$ el reloj de cero cambia $b_0a_1$ en $-B_0a_1+b_0A_0-B_0A_0$. Para $k>1$ los dos conjuntos de relojes activos son disjuntos. Se pueden sumar los saltos y compensar pues el valor absoluto de cada cambio tiene media finita por (4) en una fila y Cauchy–Schwarz. Tras sumar sobre $1\le k\le N$ queda
$$
 0=\mathbb E[B_0(a_{N+1}-a_1)-b_0A_N+(b_0-B_0)A_0].
$$
El término local vale cero. Al promediar hasta $L$ y trasladar el segundo producto se obtiene
$$
 \mathbb E B_0a_1=
 \mathbb E\left[B_0 L^{-1}\sum_{N=1}^L a_{N+1}
      -A_0 L^{-1}\sum_{N=1}^L b_{-N}\right].
$$
Para cada media espacial (4) da distancia en segunda norma a $\alpha$ o $\beta$ a lo sumo $CM L^{-1/2+\delta}$ por traslación. Fijada la terna y $\delta<1/2$, Cauchy–Schwarz da el límite exacto $\alpha\mathbb E B_0-\beta\mathbb E A_0=\alpha\beta(u_{23}-u_{12})$. Ningún error de aproximación queda al dividir por $\alpha\beta$, incluso si una separación es muy pequeña.

En la losa $[-T,0]$ se fijan las tres anclas enteras al comienzo. Para $K_i^a=h_i^1-h_i^2$ se tiene $K_i^a-K_{i-1}^a=a_i$ y en la marca de $i$ baja $K_i^a$ en $A_i$. Para $K_i^b=h_i^2-h_i^3$ valen las identidades con $b,B$. Por (4) y Borel–Cantelli en longitudes diádicas las dos fronteras tienden a $\pm\infty$ en los semiejes respectivos en ambos extremos temporales, pues las densidades son estrictamente positivas a terna fija. La monotonía espacial y la temporal dan cobertura en todos los tiempos intermedios. Cada etiqueta se sigue en una banda finita en la losa. Las etiquetas de cada clase presentes en la fila $i$ son los enteros de $(K_{i-1},K_i]$. Los enteros mayores salen primero y quedan detrás de los que ya estaban en la misma clase en $i+1$.

Con las $b$ delante en igualdad de fila, toda $a$ que sale arrastra a todas las $b$ de su fila. Por ello una $a$ nunca adelanta a una $b$, aun con salidas simultáneas. Los cambios de orden son exactamente $B_i a_{i+1}$ en cada salto con factores previos. En $\mathcal H$, probar los dos caminos del precio intermedio a partir de $z$ en las otras dos leyes da
$$
 K_0^a(0)\ge K_z^a(-T),\qquad K_{2n}^b(0)\le K_z^b(-T).
$$
Las etiquetas finales $a$ de $(0,n]$ superan estrictamente la primera frontera inicial en $z$. Las $b$ de $(n,2n]$ son a lo sumo la segunda. Toda pareja incluida en el producto de (6) invirtió el orden.

Si $D_{i,k}$ cuenta **todos** los adelantamientos desde $i$ asignados a la fila final $k$ de su $a$, por traslación y Tonelli
$$
 \sum_i\mathbb E D_{i,k}=\sum_j\mathbb E D_{0,j}
     = T\,\mathbb E B_0a_1 .
$$
El ancla sólo renumera las unidades al trasladar. Se compensa el total de la fila de salto después de sumar sobre el destino final. No se condiciona en $\mathcal H$ ni se usa el destino final como información previa a la marca. Sumando esta identidad sobre $n$ filas de llegada se obtiene (6).

## 4. Elecciones y retorno a las inversas

Escribo $h_0=\min(1,p_2-p_1,p_3-p_2)$ y elijo $0<\delta\le\epsilon/(8+2\epsilon)<1/2$. Tomo $C_0\ge1$ después de fijar la constante de (4) y $n=\lceil C_0 h_0^{-2/(1-2\delta)}\rceil$. Si los cuatro bloques de gradientes están a distancia $\le M h_0 n/4$ de sus medias, el producto de (6) sin el indicador es al menos $\alpha\beta n^2/4$. El coste de la unión es
$$
 C_\delta h_0^{-4} n^{-2+4\delta}\le C_\delta C_0^{-2+4\delta},
$$
que se hace $\le1/4$. En (5) con $m=2n$ y $T=C_1 M^2 n^{2+2\delta}$ el fallo es $\le C_\delta(2^{2+2\delta}/C_1)^{1/3}\le1/4$ para $C_1$ fijo grande. La intersección tiene probabilidad al menos $1/2$ sin asumir independencia. Resulta
$$
 M^2(u_{23}-u_{12})\ge\frac{M^2n}{8T}
 =\frac{n^{-1-2\delta}}{8C_1}
 \ge c_\delta h_0^{2(1+2\delta)/(1-2\delta)}
 \ge c_\delta h_0^{2+\epsilon}.
$$
Se usó $n\le(C_0+1) h_0^{-2/(1-2\delta)}$. Se retira el tope uno con un factor $\max(1,b-a)^{-2-\epsilon}$. La elección del punto medio en (2) pierde sólo $2^{-2-\epsilon}$ porque $v'(Mp_1)\le u_{12}\le u_{23}\le v'(Mp_3)$. Se puede fijar un mismo $d_\epsilon$ en (1) y (2) disminuyéndolo.

Para $x,y$ en el compacto positivo, [208, (4)] da $P_M(x)=-x^{-1/2}+O(M^{-3})$ uniformemente y permite elegir de antemano un compacto negativo común. Se tiene $C_M(P_M(x))=x$ exactamente. Si $s=|y-x|\in(0,1]$ y $h=|P_M(y)-P_M(x)|$, (1) da
$$
 h\le (s/d_\epsilon)^{1/(2+\epsilon)},\qquad
 \log(2+1/h)\le d^{-2}\log^2(C/s)
$$
aumentando $C$ para que sea mayor que uno. Esto implica la cota inferior de (3) con los signos indicados.

**Alcance.** La cota para la terna se prueba a elecciones deterministas con constantes comunes. Entrega una desigualdad entre funciones deterministas, sin exigir un suceso conjunto para un continuo de acoplamientos. Ni la cota inferior con exponente $2+\epsilon$ ni el módulo superior dan aquí el equivalente de la curvatura puntual.
