# Dos campos centrados en los mismos relojes

**13 de diciembre de 2026.** Damos la consecuencia uniforme de [109]. La identificación se hace mediante estimaciones puntuales en una malla y los módulos de dos paisajes auxiliares. En este argumento no se necesitan ni la rigidez de [105] ni el primer coeficiente de [103].

## 1. Un único paisaje para el libre y OSBD

Fijemos $2\le \nu<3$, $K,\ell\to\infty$, $K\le\ell^\nu$, con $K$ real. Sean $\mathcal H_{\ell,K}$ y $\mathcal P_{\ell,K}$ los campos de visitas y libre de Poisson en las filas $(i,j]$ de [58, (1)] y [106, §1]. Sean $B^G_r$ el campo de OSBD de [87, §1] y $\mathcal P^{\,o}_r$ el libre de [106, §1] en las columnas $i,\ldots,j$. Se toman las versiones crudas y los centros respectivos, todas las perturbaciones y convenciones de [87], y las escalas con la precisión de [87, §1]. Los cuatro campos usan los mismos relojes. Para algún $\epsilon>0$ según $\nu$, con $R=K^\epsilon$ y $\mathcal D_R$ de [87, §1], hay un acoplamiento con un único paisaje $\mathcal L$ de modo que, con probabilidad al menos $1-C R^{-100}$,
$$
 \begin{split}
  \sup_{\mathcal D_R}\max\big\{&
       |\mathcal H_{\ell,K}-\mathcal L|,
       |\mathcal P_{\ell,K}-\mathcal L|,\\
      &\sup_{G,r}|B^G_r-\mathcal L|,
       \sup_{r}|\mathcal P^{\,o}_r-\mathcal L|\big\}
                                             \le R^{-4}.          \tag{1}
 \end{split}
$$
Se puede escoger un mismo paisaje para una sucesión, con las mismas probabilidades marginales.

En particular la diferencia entre el libre y OSBD con sus propios centros tiende a cero uniformemente en compactos en probabilidad en los relojes originales. Se admiten también escalas sólo equivalentes para esta conclusión sin tasa, pues se puede evaluar (1) con las escalas exactas en las coordenadas espaciales multiplicadas por $\tau/w_K$, y luego multiplicar por $s_K/\sigma$. El centro afín se transforma exactamente y para el paisaje se usa la continuidad en el compacto ampliado. Es un resultado conjunto adicional a los límites marginales. Aquí se cubre $K=T^{a+o(1)}$ con $0<a<3/4$, mientras que [87] para el campo físico por sí solo cubre cada $0<a<1$ fijo.

## 2. Comparación en una malla

Elegimos $\nu/6<\gamma<1/2$ y $\alpha=\gamma-\nu/6>0$. Sea $\epsilon_0$ la potencia de [87] para $\nu$. Tomemos
$$
              0<\epsilon<\min\{\epsilon_0/4,\alpha/(500\nu),10^{-5}\}.
$$
En $[-3R,3R]^4$ con $t-s\ge1/(3R)$ se tienen, en la notación de [58, (1)],
$$
 \begin{split}
    d&=j-i\in[K/(4R),7RK],\\
    \lambda&=(v-u)/d=\ell+w_K(y-x)/d,\qquad
    |\lambda/\ell-1|\le C R^2 K^{-1/3}=o(1).
 \end{split}
$$
Primero consideremos un punto determinista y usemos el piso cero en las visitas. Por traslación temporal, [109, (1)] con un único par de puntas en la pendiente $\lambda$ y con grado de altura $\nu+1$ da
$$
 \begin{split}
 &s_K^{-2}\,\mathbb E\left|L_{(i,j]}(u,v)-K^0_{(i,j]}(u,v)
                           -d v_0(\lambda)\right|^2\\
 &\qquad\le C R^{2/3}\ell^{-\gamma}
          \left(1+(KR)^{1/3}\ell^{-1/2}\right)
                           \le C R\ell^{-\alpha},                \tag{2}
 \end{split}
$$
donde $v_0=a_0-g$, para distinguirlo de la punta física $v$. En efecto $\nu/3-1/2\le\nu/6$ y $s_d(\lambda)/s_K\le C R^{1/3}$. La diferencia entre los centros de los dos campos es $d(v_0(\ell)+(\beta-b_\ell)(\lambda-\ell))$. Por [64, (2)] con $H=4$ y [72, (1)], su distancia a $d v_0(\lambda)$, dividida por $s_K$, es a lo sumo
$$
 \begin{split}
  C\ell^{-\gamma}\frac{d\sqrt\ell}{s_K}
          \big((\lambda/\ell-1)^2+\ell^{-8}\big)
    &\le C\ell^{-\gamma}\left(R^2 K/d+R K^{2/3}\ell^{-8}\right)\\
    &\le C'\ell^{-\gamma}R^3.
 \end{split}
$$
En particular el cuadrado de este error es $\le C R\ell^{-\alpha}$. El dominio contiene sólo cajas viables simultáneamente salvo una excepción de potencia arbitraria en $\ell$ por [74, (2)]. Se retira así el piso después de aplicar (2).

En el dominio indicado tomemos la malla regular de paso $R^{-20}$ en las cuatro coordenadas. Todo punto de $\mathcal D_{2R}$ está a distancia máxima $\le R^{-20}$ de un punto de esa malla para $K$ grande. Son a lo sumo $C R^{84}$ puntos. Por (2), la cuenta de centros y Markov, el máximo de la diferencia en módulo en la malla es $\le R^{-6}$ con fallo de probabilidad a lo sumo
$$
           C R^{97}\ell^{-\alpha}+O_A(\ell^{-A})=O(R^{-100}).
$$
Se usó $R^{500}\le\ell^\alpha$. Las cajas de esta comparación se fijan antes de observar los relojes.

## 3. Acoplamiento y variación de las puntas

Adjuntamos a los relojes los dos paisajes de [106, §2] para el libre y las visitas. La construcción de ese apartado para cada ley por separado vale para cualquier grado de altura fijo por [87]. Sólo el paso por el orden en [106, (4)] requiere la restricción sobre $\rho$. En la construcción de las visitas se incluyen las variantes de OSBD de [87, (1)]. Denotemos el paisaje correspondiente por $\mathcal L$ y el que aproxima al libre por $\mathcal L'$. La cota marginal en $\mathcal D_{K^{\epsilon_0}}$ es $K^{-4\epsilon_0}=o(R^{-6})$ con fallo $O(K^{-100\epsilon_0})$. En la malla del §2 la diferencia de los paisajes es entonces $\le 2R^{-6}$, salvo los fallos permitidos. Por [87, (8)] en ambos paisajes, con $\Delta=R^{-20}$ y $R$ como aquí, el costo adicional al volver de la malla a $\mathcal D_{2R}$ es $o(R^{-5})$, con fallo de potencia arbitraria en $R$. Así en ese dominio $\mathcal P_{\ell,K}$ se aproxima también a $\mathcal L$ con error $o(R^{-5})$.

Para las columnas $i,\ldots,j$ en $\mathcal D_R$ se usan los dos intervalos deterministas para cada caja del encierro de [106, §3]. Las puntas en las coordenadas nuevas pertenecen a $\mathcal D_{2R}$ y sus distancias a las originales son
$$
 O\left(K^{-1}+K^{-2/3}+R\ell^{-1/2}
                         +\log(2+\ell)/w_K\right)=o(R^{-20}).
$$
El cambio de centro dividido por $\sigma$ cuesta $O(K^{-1/3}+\log(2+\ell)/s_K)$. Aplicando de nuevo [87, (8)] y usando $\sup_{\mathcal D_{2R}}|\mathcal L|\le C R^3$ por [87, (5)] fuera de los fallos permitidos, el cambio de divisor agrega $O(R^3\ell^{-1/2})$ y un factor acotado en los errores.
Todo es $o(R^{-4})$. Quedan incluidas todas las convenciones de tiempo. En cuanto a las visitas y OSBD, ya se tiene la estimación de [87]. Esto prueba (1). La posibilidad de tomar un único paisaje en una sucesión se obtiene como en [87, §5].

En las alturas originales, sean $L_r^{\,o}$ y $H^G_{r'}$ los dos valores crudos de §1, con cualquiera de las variantes permitidas. Restando los campos de (1) y volviendo a las unidades físicas obtenemos en particular
$$
    L_r^{\,o}-H^G_{r'}
          = K v_0(\ell)(t-s)+(\beta-b_\ell)\tau(y-x)
                                  +o_{\mathbb P}(\sigma)          \tag{3}
$$
uniformemente en cada compacto y simultáneamente en los perfiles. En (3) se permite suprimir el término de pendiente para este rango $\nu<3$, pues [109, (6)] con $\delta$ suficientemente chico da $|\beta-b_\ell|\tau/\sigma=O(K^{1/3}\ell^{-1+\delta})=o(1)$. Esta es una estimación sobre una diferencia en los relojes originales, aunque el paso del enrejado al continuo haya empleado dos acoplamientos auxiliares. Para la interpretación medible de los supremos basta el encierro por semilla, plano y los dos intervalos extremos de [106, §3].
