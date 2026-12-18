# Tres campos en ventanas crecientes sin grado fijo

**15 de diciembre de 2026. Objetivo B.** Mantenemos las leyes, la semilla $S$, el plano $F$, los perfiles $S\le P\le F$, las tres cartas y los centros de [326, §1]. Primero conservamos las constantes físicas incluso en la función de referencia. En §4 las sustituimos por sus equivalentes.

## 1. Comparación conservando las constantes físicas

Sean $T=\ell K$, $c=1/\ell$, $s_K=\sqrt\ell K^{1/3}$, $W=2K^{2/3}$, $w_K=\ell W$. Pedimos $\ell\ge\ell_0$ con $\ell_0$ suficientemente grande absoluto y $K$ real suficientemente grande. En la carta $B^P$ permitimos
$$
              h=\widehat s/s_K,\qquad u=\widehat w/w_K,
                      \qquad 1/2\le h,u\le 2 .
$$
En todas se admiten los dos extremos de tiempo desplazados en módulo hasta $D\le s_K$ con los centros nominales, cualesquiera convenciones de inclusión y perfiles según los relojes. En $U^P$ se admiten desplazamientos de las filas de hasta $E\le W$, manteniendo en el centro las filas efectivas $i,j$. Escribamos
$$
  x'=(i-Ks)/W,\quad y'=(j-Kt)/W,\quad
   \alpha=\sigma(c)c^{1/6},\qquad \lambda=2c^{2/3}/\tau(c).
$$
En particular $\lambda=2/\omega$ en [381, (1)]. Son constantes positivas acotadas por arriba y por abajo.

En los vectores de tres componentes tomamos la norma máxima. Sea $\mathcal W(R)$ la ventana de [399, §1] y pongamos para $z=(x,s;y,t)$
$$
 \begin{aligned}
   Y(z)&=(B^P(z),\mathcal H(z),U^P(z)),\\
   Z(z)&=\big((\alpha/h)\mathcal L(\lambda ux,s;\lambda uy,t),\\
       &\qquad\quad \alpha\mathcal L(\lambda x,s;\lambda y,t),\
                 \alpha\mathcal L(-\lambda x',s;-\lambda y',t)\big).
 \end{aligned}
$$
El piso en $Y^+$ se aplica a cada premio antes del centrado. El supremo incluirá todas las elecciones permitidas simultáneamente, también $h,u$ y los perfiles de cada caja por separado. Además admitimos en la primera carta modificar los dos índices de columna en hasta una unidad, manteniendo la fórmula del centro de [326, (2)].

Sea $a_3$ de [399] aumentando si hace falta para que $a_3\ge100$. Sean
$$
     \theta=\frac1{8a_3},\quad n=\lfloor K^\theta\rfloor,
      \quad X=n^{1/1000},\qquad d_p=\min(3/10,2/p).
$$
Hay un acoplamiento de los relojes de Poisson ordinarios y un paisaje tal que, en $1\le R\le X^{1/2}$, para $1\le p<\infty$ fijo,
$$
 \boxed{\begin{aligned}
   \Pr\bigg\{\sup_{\mathcal W(R)}
           |Y-Z|> C(n^{-3/10}+D/s_K)\bigg\}&\le C n^{-6},\\
   \bigg\|\sup_{\mathcal W(R)}
          \frac{|Y^+-Z|}{1+(t-s)^{1/3}}\bigg\|_p
                              &\le C_p(n^{-d_p}+D/s_K).
 \end{aligned}}                                                     \tag{1}
$$
Un valor infinito del error cuenta como fallo. La pérdida de acceso cuesta a lo sumo $C_A T^{-A}$ para todo $A>0$ fijo. Se puede tomar el mismo paisaje para una sucesión de parámetros deterministas, acoplando los experimentos por condicionamiento en ese paisaje como en [399]. Los supremos se entienden en sentido exterior.

## 2. Un módulo con duración variable

Para $R\ge1$, en $\mathcal W(C_0R)$ con cualquier $C_0\ge1$ fijo y $a,b\in[0,1]$, el paisaje satisface para $0<\epsilon<1/4$
$$
 \begin{aligned}
  \|\sup|\mathcal L|\|_p&\le C R^6 ,\\
  \left\|\sup|\mathcal L(z_1)-\mathcal L(z_2)|\right\|_p
     &\le C R^6(a^{1/2-\epsilon}+b^{1/3-\epsilon}).
 \end{aligned}                                                      \tag{2}
$$
En la segunda línea los desplazamientos de cada coordenada son $\le a$ en espacio y $\le b$ en tiempo. Las constantes pueden depender de $C_0,p,\epsilon$.

Como en [399, §2], cubrimos las duraciones por intervalos $[w,2w]$ diádicos a partir de $1/(C_0R)$ y los tiempos iniciales por intervalos de ancho $w$. Hay a lo sumo $C R^2$ cajas. Dividimos tiempos por $w$, abscisas por $w^{2/3}$ y alturas por $w^{1/3}$ tras trasladar el origen temporal. Con $L=1+C_0R w^{-2/3}\le C R^{5/3}$, la parte parabólica antes de dividir alturas está acotada por $C R^3$ y la fluctuación cuesta $C w^{1/3} L^\epsilon$ en toda norma fija por [383, (1)]. Basta tomar el máximo con exponente $p'\ge\max(p,4)$ para perder $\le C R^{1/2}$ por el número de cajas.

Si $b\le1/(4C_0R)$ los dos puntos de cada par, ubicando el primero en una de las cajas, entran en [383, (1)] en la misma escala, con parámetro temporal ocho. La parte determinista cuesta $C(R^2a+R^4b)$ por derivación de la parábola a lo largo del segmento. La otra cuesta en cada caja
$$
 C w^{1/3} L^\epsilon
       \left(\sqrt{a w^{-2/3}+L b/w}+(b/w)^{1/3}\right)^{1-\epsilon}.
$$
Usando $w,w^{-1}\le C R$ y la misma pérdida de $R^{1/2}$ se obtiene (2). Para $b$ mayor, la cota ya obtenida de $C R^{7/2}$ para el supremo de alturas basta.

## 3. Paso por la semilla

Para cada lectura sea $[a_0,a_1]$ su banda cerrada de filas, incluidos los cambios de índices. En visitas es $[i+1,j]$. Escribimos $t_0,t_1$ para los tiempos físicos antes de las perturbaciones. En las tres cartas el largo temporal es $T(t-s)+O(\ell W R)$ y la cantidad de filas $K(t-s)+O(W R)$, con $W R^2=o(K)$. Esto sigue valiendo para los intervalos reducidos o ampliados en $D+1$ por lado en la primera estimación. En particular, con $t_*=C T R$ suficientemente grande y $\ell_0$ suficientemente grande, las duraciones son $\ge T/(2R)\gg\log t_*$, las filas y tiempos están en $[-t_*,t_*]$ y la cantidad de filas es a lo sumo $2/\ell$ veces la duración. Por [247, (1)–(2)] y el encierro de [291, §2] hay acceso y todos los premios distan de la semilla de la misma banda en los dos tiempos nominales a lo sumo
$$
                     C_A(1+\log t_*+D)
$$
salvo fallo $C_A T^{-A}$, hecho simultáneo para esas elecciones. En el fallo y con piso, pagamos por el conteo total en la caja de tamaño $t_*$, de norma $2p$ a lo sumo $C_p t_*^2$, y elegimos $A$ suficientemente grande. El centro se compara con
$$
            b_\ell(t_1-t_0)+c_\ell(a_1-a_0).
$$
La diferencia es $c_\ell[K(t-s)-(a_1-a_0)]$ en la primera carta, $c_\ell$ en la segunda y cero en la tercera. Así la parte por índices y la parte logarítmica juntas, al dividir por $s_K$ o $\widehat s$, cuestan $\le C_A K^{-1/4}$ por $|c_\ell|\le C\sqrt\ell$ y $\log t_*\le C(1+\log\ell+\log K)$.

Usamos [399] con $J=0$, fase cero y paisaje reflejado en espacio respecto de $\mathcal L$, como en [291, §2]. En las unidades de [399, §1], leemos la semilla en las puntas
$$
          \left(\frac{a_l-t_l/\ell}{\omega K^{2/3}},\
                              \frac{t_l}{T}\right),\quad l=0,1.
$$
Dan exactamente las filas requeridas. Tras la reflexión, en la primera punta la abscisa pasa a $\lambda ux+O(K^{-2/3})$ para la primera carta, a $\lambda(x-1/W)$ para visitas y a $-\lambda x'$ para cortes físicos. En la segunda punta los valores son $\lambda uy+O(K^{-2/3})$, $\lambda y$ y $-\lambda y'$. Los tiempos macroscópicos se mueven en $\le C R K^{-1/3}$. Se lee en $\mathcal W(C_0 R)\subset\mathcal W(X)$ para $C_0$ fijo adecuado y las dos duraciones son comparables. El paso a las puntas de $Z$ por (2) con $\epsilon=1/12$ cuesta en toda norma fija
$$
     C_p R^6(K^{-5/18}+R^{1/4} K^{-1/12})\le C_p n^{-4}.
$$
El divisor de [399] da los factores $\alpha/h,\alpha,\alpha$ al volver a las cartas. Usamos [399, (1)] para la estimación con peso y la estimación absoluta en probabilidad. Los desplazamientos del paisaje se pagan en esta última con Markov de orden dos. En el acierto de [247] la semilla y todos los premios son no negativos, pues hay visitas completas desde el inicio. Resulta (1).

## 4. Ventana de comparación con el paisaje usual

Tomemos $D/s_K,E/W,|h-1|,|u-1|$ a lo sumo $1/N$ con $1\le N\le\min(\ell,K)$. No se impone relación entre $K$ y $\ell$. Con
$$
 \begin{gathered}
   Z_0(z)=(\mathcal L(z),\mathcal L(z),\mathcal L(-x,s;-y,t)),\\
     R_N=N^{\theta/4000}
 \end{gathered}
$$
y $N$ suficientemente grande, se tiene en el mismo acoplamiento
$$
 \boxed{\displaystyle
   \Pr\bigg\{\sup_{\mathcal W(R_N)}|Y-Z_0|>R_N^{-4}\bigg\}
                                                 \le C R_N^{-100}.}  \tag{3}
$$
Con piso se permite la misma estimación. Además en cada compacto $\mathcal C$ de $s<t$, para cualquier cota común determinista $\Delta\le1$ de $|h-1|+|u-1|+E/W$ en los rangos de §1 y $0<\epsilon<1/4$,
$$
 \boxed{\displaystyle
  \bigg\|\sup_{\mathcal C}|Y^+-Z_0|\bigg\|_p
       \le C_{p,\epsilon,\mathcal C}\left(
             K^{-\theta d_p}+\ell^{-1/4+\epsilon}
                +\Delta^{1/2-\epsilon}+D/s_K\right).}               \tag{4}
$$

En efecto por [366, (1) y §1] se tiene $|\alpha-1|+|\lambda-1|\le C_\epsilon\ell^{-1/2+\epsilon}$. Para (3) usamos la versión con $\epsilon=1/10$. Entonces $|x'-x|,|y'-y|\le N^{-1}+1/W$. En (2) con $\epsilon=1/10$ basta $a=C R_N N^{-2/5}$, $b=0$. Incluyendo los factores verticales se obtiene
$$
        \bigg\|\sup_{\mathcal W(R_N)}|Z-Z_0|\bigg\|_p
             \le C_p R_N^7 N^{-4/25}\le C_p N^{-1/8}.
$$
Se aplica Markov a orden alto y (1) con $R=R_N\le X^{1/2}$. En particular $C(n^{-3/10}+N^{-1})=o(R_N^{-4})$. Para (4) en (2) se usa el mismo $\epsilon$ que en (4), con $a=C_{\mathcal C}(\ell^{-1/2+\epsilon}+\Delta+K^{-2/3})$ y la primera cota de (2) si $a>1$. Se aplica $(1/2-\epsilon)^2\ge1/4-\epsilon$.

Así se recupera el formato de [87, (1)] con las tres cartas y con una potencia de $\min(\ell,K)$ para las elecciones exactas. Para los márgenes de [87, §1] se puede usar $N$ comparable con $\min(\ell,K)^{1/4}$ ya que se admite $C\ell^{-1/2}$ en las escalas y $D\le C\log(2+\ell)$. En (1) se obtiene una potencia de $K$ por sí sola cuando se mantienen las dos constantes físicas en $Z$ y se absorbe $D/s_K$ cuando corresponda. $\square$
