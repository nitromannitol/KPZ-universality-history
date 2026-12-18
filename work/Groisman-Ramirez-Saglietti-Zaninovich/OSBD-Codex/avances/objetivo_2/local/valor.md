# Una estimación de intervalos casi lineal

## 1. Máximos con datos de entrada y de salida

Bajo (CU) en pendientes de un compacto interior con margen, escribimos $c=v'(\rho)$ y
$$
    M=\max_{i,j}\{ f_i+H_{0,T}(i,j)+\rho(j-i)-T v(\rho)+g_j\}.
$$
Son dos listas deterministas no vacías de precios reales en ventanas
$$
      |i-x_0|\le D T^{2/3},\qquad |j-x_0-cT|\le D T^{2/3},
$$
con fase $x_0$ arbitraria. Se toma $-\infty$ sin acceso. Para cada $0<\epsilon<1$ existen $\alpha>0$ y $C<\infty$ tales que, si $h\ge0$, $q=(1+h)/T^{1/3}\le1$ y $D\le q^{-\alpha}$,
$$
          \boxed{\displaystyle \sup_{z\in\mathbb R}
          \mathbb P(M\in[z,z+h])\le C q^{1-\epsilon}.}
 \tag{IntervaloFino}
$$
Las constantes son locales uniformes. La mejora de (Intervalo) del tomo I para estos precios usa la identificación del paisaje y va a servir en sucesos de casi empate de dos óptimos. La suma de dos precios, uno por cada extremo, permite efectuar los cortes intermedios usados en la prueba.

## 2. Producto de pruebas exteriores

Trabajamos primero con $r=\lambda^m$, $\lambda=2^{-J}$, $m$ grande y $J$ fijo, y con $T^{1/3}\ge r^{-1-\beta_0}$ para un $\beta_0>0$ fijo. Suponemos que el radio de las listas es a lo sumo $r^{-a}W_T$, donde $W_T=\tau T^{2/3}$ y $a>0$ es suficientemente pequeño como en [cuerdas §3](cuerdas.md). Suponemos $h\le r B_T$ con $B_T=\sigma T^{1/3}$. Para cada $\epsilon_1>0$ suficientemente pequeño vamos a obtener la cota $C r^{1-\epsilon_1}$, escogiendo las constantes en función de $\epsilon_1,\beta_0$.

Colocamos los centros a tiempo $s_*=T/2$ con posiciones reales en una malla de paso $W_N=r^2 W_T$ sobre el radio $C r^{-a}W_T$ en torno a $x_0+c T/2$, incluyendo una celda más en cada extremo. Empleamos $N,S_l,W_l,l_0$ e índices $l=3Jk\ge l_0$, $l+3J\le N$ de [cuerdas](cuerdas.md). Si $M\in[z,z+h]$, cualquier ganador pasa por el radio $W_N$ de uno de a lo sumo $C r^{-2-a}$ centros por (Cuerdas), salvo costo rápido en $1/r$. Fijemos el centro.

En cada anillo, puesto $h'=l+3J$, revelamos todo el exterior del intervalo $[s_*-S_l,s_*+S_l]$ y en ambas fronteras calculamos los datos de los extremos correspondientes por optimización con los precios centrados en los tramos ya revelados. Recortamos ambos datos al radio $D_0 W_l$ en las coordenadas del centro, con $D_0=\lambda^{-\xi_0}$. Si en un lado no queda precio finito la prueba del anillo se declara fallida. Si quedan ambos, se usan en (ValorAnillo) de [ensayo](ensayo.md) dividiendo por $B_{S_l}$ y tomando umbral $z/B_{S_l}$. La prueba se mide sólo con este exterior y las dos franjas hasta las distancias $S_{h'}$, y condicionalmente al exterior su probabilidad de cumplimiento es $\le \lambda^{3-\epsilon_2}$ con $\epsilon_2>0$ fijado de antemano. En efecto $S_l\ge S_N$ crece a infinito y al fijar $J$ basta la uniformidad de (ValorAnillo).

Por [cuerdas §§3–4](cuerdas.md), para el ganador y el centro en consideración, en al menos $(1-\beta)m$ anillos las posiciones exteriores e interiores están dentro de los radios $D_0 W_l,D_0 W_{h'}$ respectivos, el precio del tramo interior en las unidades del ensayo es $\le D_0\lambda$ y los puentes diagonales de $|v|\le1$ tienen precio $\ge-D_0\lambda$ en esas unidades, salvo un costo $\le C_p r^p$ por centro. El margen para el redondeo en las posiciones interiores está incluido en el intervalo $I$ de (ValorAnillo). Para esos índices se requiere el cumplimiento del ensayo. En efecto optimizando las dos partes exteriores del ganador hasta sus dos posiciones interiores la suma es al menos $z/B_{S_l}-D_0\lambda$. A su vez para cada coordenada $v$ del intervalo de comparación las dos partes optimizadas hasta esa coordenada se pueden concatenar con el puente diagonal, de donde su suma es $\le (z+h)/B_{S_l}+D_0\lambda$. Se usa $h/B_{S_l}\le\lambda$.

Para un subconjunto fijo de índices los cumplimientos se pagan sucesivamente de afuera hacia adentro. La selección de buenos índices anterior sólo se usa para la implicación, y se une sobre todos los subconjuntos. Por tanto, con $p=10$, el costo tras la unión en los centros es a lo sumo
$$
               C r^{-2-a}\left(r^{10}+
                          2^m\lambda^{(3-\epsilon_2)(1-\beta)m}\right).
$$
Elegimos $\epsilon_2$ y $\beta$ pequeños, después $\xi_0$ según (ValorAnillo) y $\xi$ según [centro](../saltos/centro.md). Tomamos $a$ suficientemente pequeño y por último $J$ suficientemente grande para todos esos usos, de modo que
$$
                (3-\epsilon_2)(1-\beta)-1/J-2-a\ge1-\epsilon_1 .
$$
Obtenemos así la cota pedida con $r$.

## 3. Todas las longitudes de intervalo

Escogemos $0<\gamma<1$ y $\epsilon_1>0$ con $(1-\gamma)(1-\epsilon_1)>1-\epsilon$. Sea $\beta_0=\gamma/2$. Elegimos los demás parámetros como en §2. Para $q$ suficientemente pequeño elegimos $m$ con $q^{1-\gamma}\le r<q^{1-\gamma}/\lambda$. Entonces $T^{1/3}\ge q^{-1}\ge r^{-1-\beta_0}$, $h\le r B_T$ pues $\sigma$ está localmente separada de cero, y el radio requerido queda incluido tomando $\alpha<a(1-\gamma)$. Así se obtiene (IntervaloFino). Para $q$ separado de cero basta la cota trivial.

En particular la masa puntual de un premio de semilla en una dirección interior es $\le C_\epsilon T^{-1/3+\epsilon}$. Para $H^+$ se agrega la falta de acceso que cuesta una exponencial en $T$ en estas direcciones. Aún no se obtiene con esta sola cota un equivalente local.
