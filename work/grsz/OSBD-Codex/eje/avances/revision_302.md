# Revisión independiente de [302] · Extracción del logaritmo con extremos variables

**Dictamen favorable a (1)–(5).** Verifiqué [302](302_extraccion_del_logaritmo_con_extremos_variables.md), SHA-256 f57f0ad54f7335748b1bdbfc16393f7d2bb98e5ce05967ede46f6b1749854c24. No encuentro una implicación inválida. La desintegración en la cara $B$ permite estimar los módulos antes de sumar el índice final. La derivada del núcleo en cero es absolutamente integrable con el peso decreciente en cualquiera de los dos extremos. El resto en (5) conserva tanto $1/1000$ como un decaimiento exponencial en $k$, con la dependencia $C_v$ allí indicada.

Tomo como entradas [298, (1)–(2) y §1](298_variacion_singular_de_las_dos_masas_de_puente.md), f7f8f73e743c36f2, [300, (6)](300_retorno_uniforme_desde_cualquier_longitud_de_cola.md), 3b962bc9fdf0ccb3, y [301, (2)–(3), (8)–(10) y cierre](301_factores_que_acompanan_el_puente.md), bd6fb1a150bd96ca, con dictámenes separados. Cotejé las convenciones de [294, §2](294_estados_en_el_corte_y_leyes_separadas_de_los_signos.md), 86ac90d916ae0b6e, [297, (1), (3)–(4)](297_puentes_entre_los_ejes_de_la_pareja.md), debf8022a71c7599, y [299, §§3–4](299_excursiones_bajas_y_defectos_en_cada_cara.md), 705084350ae9db72. Los códigos breves son prefijos SHA-256.

## 1. Cambio de ley y pesos

El núcleo de [297] usa los relojes ordinarios. La ley transformada de [294, (4)] entre los estados con $j=0$ multiplica $K_{U\bar U}$ por $h_{\bar U}(n)/h_U(m)$. Así
$$
 W_U(t,x;m,n)=q^m(m+1)\Pr^{\rm tr}_{U_m}\{(i,j,y)(t)=\bar U_n\}.
$$
Se usan $h_A=1$, $h_B(m)=1+m$, también en el origen. La suma sobre $n$ está acotada por $q^m(m+1)\Pr^{\rm tr}_{U_m}\{j(t)=0,\ i(t)y(t)=0\}$, a la que se aplica [300, (6)] con umbral cero. Por [297, (1)] cada dirección permanece fija al permutar los índices ponderados, de modo que el mismo control vale en columnas. Los correspondientes pesos ordinarios son $(m+1)(n+1)q^m$ en $A$ y $q^m$ en $B$. Coinciden con los dos $D_U$.

Para $t\ge1$, $0\le x\le1$, tomamos $L$ como en [302], entendiendo $x^{-1/32}=\infty$ en cero. El costo de $m\le L$, aun omitiendo $w$ y $q^m$, es a lo sumo
$$
 C t^{-3/2} L^2(t^{-1/16}+x^{1/8})
 \le C t^{-3/2}(t^{-1/32}+x^{1/16}).
$$
En $m>L$, [298, (2)] permite extraer $L^{-1/4}=\max(t^{-1/256},x^{1/128})$. Se obtiene (2). Si $x\sqrt t\le1$, ambos términos entre paréntesis en (2) están acotados por $t^{-1/256}$.

## 2. Módulos de derivadas con ambos extremos visibles

En $B$, dado $m$, se fijan las cuentas $P(t)=c$, $E(t)=c+m$, $N(t)=w$ de [297, (4)]. Condicionalmente cada reloj tiene tiempos uniformes ordenados en $[0,t]$, independientes entre relojes. La supervivencia y el final $i=j=0$ sólo restringen las tres primeras letras. Para una terna de cuentas admisible, condicionar además por esas restricciones sigue dando una ley independiente de $\mu$. Agregando $N'$ independiente de tasa uno se obtiene una distribución $\pi_t(n\mid c,m,w)$ de $y(t)$ con masa uno y sin dependencia de $x$. Se permite que dependa de los tiempos de servicio a través de la ley condicional. Cada término de [297, (4)] se reparte según esa distribución. Por tanto toda su dependencia de $x$ después de multiplicar por $q^m$ está en $e^{-2xt}\mu^{2c}$. Esta justificación es necesaria para el control previo a la suma en $n$, que por sí solo el módulo de la derivada del marginal no daría.

En $A$, [297, (3)] ya conserva $m,n$ y produce $e^{-2xt}\mu^{2c-m-n}$. En ambas caras resultan los multiplicadores $P_1,P_2$ de [302], incluido el signo negativo de $-J/\mu^2$. En todo compacto de tiempos los mayorantes factoriales con factores polinomiales dan diferenciación en $\ell^1$ de los dos índices. En $B$ la cola auxiliar de $n$ es incluso uniforme, pues $y(0)=0$ y $y(t)\le N'(t)$.

Recalculé el segundo momento de los multiplicadores para $t\ge1$, $x\sqrt t\le1$. En $A$ y $c-v\ge t/2$ el numerador de $R$ se acota por $C(1+v)^5$, la suma en $g,m,n$ de los pesos lineales por $C(1+v)^5$ y el denominador inferiormente por $c_0t^6$. Se extrae una de las dos masas en $c$ por $C/\sqrt t$. Queda la cota
$$
 C t^{-13/2}\mathbb E\left[(1+v)^{10}
       (\sqrt t+1+|c-\mu t|+v)^{2b}{\bf1}_{\{c\ge v\ge u\ge0\}}\right]
 \le C t^{b-3/2}
$$
para cuentas independientes $c,c-u,c-v$ de medias $\mu t,t,t$. Se usa $xt\le\sqrt t$ y $m,n\le v$. En $B$ se suma $\pi_t$ por uno. Con $c\ge t/2$ queda a lo sumo
$$
 C t^{-3}\mathbb E\left[(1+m+c-w)^3(\sqrt t+|c-\mu t|)^{2b}
                 {\bf1}_{\{0\le w\le c\le c+m\}}\right]
 \le C t^{b-3/2}
$$
con cuentas independientes $c,c+m,w$ de medias $\mu t,\mu t,t$. En las dos regiones excluidas bastan $R,S\le1$, momentos polinomiales y Chernoff. Para $b=2$ las mismas potencias cubren $J/\mu^2$ porque $c\le2t+|c-\mu t|$.

Tomar módulos tras proyectar la medida positiva a $m,n$ cuesta a lo sumo la integral de $|P_b|$ contra esa medida. Cauchy–Schwarz usa el segundo momento anterior y la masa total, o bien la masa con $w^2\le w$. La raíz cuadrada de la ganancia $t^{-1/256}$ da exactamente (3) con $1/512$. La simetría se conserva al derivar.

## 3. Integración y expansión del producto

Con $T=x^{-2}$, $0<x\le1$, el costo de la primera diferencia sin peso es $\le Cx(1+\log T)+CT^{-1/2}$. Para la segunda línea de (1), el tramo $t\le1$ cuesta $O(x^2)$ y los tres costos restantes son
$$
 \begin{aligned}
 x^2\int_1^T t^{-1/2-1/512}\,dt &\le C x^{1+1/256},\\
 x\int_T^\infty t^{-1-1/512}\,dt &\le C x^{1+1/256},\\
 T^{-1/2-1/256}+x^{1/128}T^{-1/2}&=2 x^{1+1/128}.
 \end{aligned}
$$
En Taylor, $0\le y\le x$ asegura $y\sqrt t\le1$ hasta $T$. La segunda estimación muestra también convergencia absoluta de la derivada ponderada al integrar desde uno. La fórmula (1) permite leer la integral entrada por entrada. No requiere su convergencia en la norma sin peso.

Por [301, (2)–(3)] en peso uno, $|f^\infty|\le C_f$, $|g^\infty|\le C_g$, y en norma de supremo
$$
 f(x,m)g(x,n)=\gamma+a(m,n)+x b(m,n)+O(C_f C_g x^{1+1/16}).
$$
El factor $a$ se acota por $C_f C_g(w(m)+w(n))$ al separar primero una diferencia y luego la otra. Para $b$ basta $2C_f C_g$, sin límite en los índices grandes de las primeras variaciones. Así los dos sumandos dentro de la integral de (4) son absolutamente sumables e integrables. El reemplazo por la medida en cero en el término lineal de $b$ cuesta $O(C_f C_g x^2\log(2/x))$. Sólo la constante $\gamma$ utiliza la expansión singular de [298, (1)]. El mínimo de las ganancias $1/16$, $1/256$ y $1/1000$ es $1/1000$. Esto confirma (4) con el factor $2d_U\gamma$.

## 4. Aplicación y sumabilidad crítica

El último término de [301, (10)] contiene $q^m\Xi(m)G_{U\bar U}(m,n)\Psi(n)$, con $G_{U\bar U}$ la integral del núcleo ordinario. Dividir **ambas** funciones por $h_{\bar U}$ da exactamente la pareja normalizada de (4). La columna $n=0$ se anula por $\Psi(0)=0$ en [301, (8)], como requiere [299, (6)]. Mantener esa columna en la masa total al separar $\gamma$ es legítimo porque el error allí se controla por $w(0)=1$. La fila $m=0$ sí está incluida en $S_{U,k}$.

Los límites en [301, (9)] dan $\gamma=v^\infty\psi_k\alpha_k$. El producto de constantes es $\le C C_v(1+k)^C e^{-d_0k}\le C' C_v e^{-dk}$ para algún $0<d<d_0$. Los dos términos con defecto de [301, (10)] tienen expansión ordinaria y la misma mejora exponencial según el cierre de esa nota. De aquí (5), con término logarítmico nulo en $B$, incluida la cota de las partes constante y lineal. Las estimaciones son uniformes en $0<x\le x_0$ de [301] y sumables en $k$ para $C_v$ uniforme o de crecimiento polinómico.

En $x=0$ se parte directamente de [299, (6)] con $v=1$. Los núcleos de defecto son no negativos por inclusión y la discrepancia tiene descomposición en sumandos no negativos. Tonelli autoriza el traslado de los factores a valores extendidos. El lado trasladado es finito por las dos cotas de defectos y por $I_U(0)<\infty$ con las funciones normalizadas acotadas. Así converge la suma original con peso $m+1$, y para $v$ general la dominación por su supremo legitima todos los reordenamientos. En $k=0$ ambas probabilidades valen uno y la extensión indicada es exacta.
