# Ley relativa de los perfiles en un bloque ocupado

**14 de diciembre de 2026.** El costo de error mantiene el factor $\sqrt{n/N}$ incluso si éste es mucho menor que cualquier potencia de $1/n$. Las observaciones son ordinarias antes de condicionar por la presencia en un intervalo determinista.

## 1. Resultado

Sea la pareja estacionaria de [219] a tiempo cero, con $h^+,h^-$ para las pendientes $r+\delta,r$ respectivamente, $r=r(1/\ell)$, $N=2\ell/\delta^2\to\infty$, $N\le\ell^\nu$ para $\nu\ge1$ fijo y $\ell\to\infty$. Para $1\le n\le N$ entero ponemos
$$
   D=\sqrt{\ell n/2},\qquad z=\sqrt{n/N}=\delta n/(2D),
                 \qquad \rho=r+\delta/2.
$$
Para $x$ entero escribimos
$$
 X_x^\pm(j/n)=\frac{h_{x+j}^\pm-h_x^\pm+\rho j}{D}
       \quad(0\le j\le n),\qquad Z_x=X^-_x(1)-X^+_x(1).
$$
Interpolamos linealmente. La variable $Z_x$ es la masa en $(x,x+n]$ en unidades de $D$, con media $2z$. Esta notación de bloque difiere de la diferencia de alturas sin incrementar en [219].

Para $f$ de módulo y constante Lipschitz a lo sumo uno en el par de perfiles y $c_z$ de [236, (1)], existe $e=e(\nu)>0$ tal que
$$
 \left|\frac{\mathbb E[f(X^+_0,X^-_0)\mathbf1_{\{Z_0>0\}}]}{2z}
                         -c_z(f)\right|\le C_\nu n^{-e}.          \tag{1}
$$
En particular para $p_n=\Pr(Z_0>0)$ y $S_*$ de [215, (5)],
$$
 \begin{split}
  p_n&=1-S_*(n/N)+O_\nu(\sqrt{n/N}\,n^{-e})\\
     &=2\sqrt{2/\pi}\sqrt{n/N}
                   \left(1+O_\nu(n^{-e}+\sqrt{n/N})\right).
 \end{split}                                                       \tag{2}
$$
El primer término de la primera línea es $2z c_z(1)$ por [236, §2]. La segunda sigue de [236, (2)]. Como $c_z(1)$ es positivo continuo en $[0,1]$ por (1) de esa nota, la ley condicionada en el bloque ocupado dista $\le C_\nu n^{-e}$ de $c_z/c_z(1)$ en distancia acotada Lipschitz. Para $n$ acotado se usa [228, (2)] y se ajusta la constante. Se usa la normalización de punto medio para identificar toda la familia límite. Si se centra con $r$, se resta $z\,\mathrm{id}$ en ambos perfiles, también en la ley de comparación.

## 2. Parámetros y caso de separación suficiente

Sean $\gamma$ de [222] y $\eta$ de [236]. Fijamos $\epsilon=1/8$ en [234]–[235] con grado $4\nu+4$, $p=10$ en [235], y tomamos un exponente de margen $a>0$ permitido por ambos resultados y $A\ge10$ de [235]. Usamos un factor constante fijo, por ejemplo cuatro, en los radios de [235]. Fijamos
$$
      0<b<\min(1/1000,a/20),\qquad
      0<\kappa<\min(\gamma,\eta,1/A,1/10).
$$
Para $z\ge n^{-\kappa}$ acoplamos por [222, (1)] en los índices $-z,0$ y el intervalo $[0,1]$. En el centrado por $r$ las derivas del horizonte son $-2z,0$. Al añadir $z\,\mathrm{id}$ a los dos perfiles, su par tiene la ley de [236, §2] con $l=z$, pues se desplazan ambas entradas brownianas por la misma función sin modificar su diferencia. Por el acoplamiento de los indicadores y la condición sobre $f$, el error en el numerador de (1) respecto de $2z c_z(f)$ es $\le C n^{-4\gamma}$. Basta dividir por $2z$.

Para $z<n^{-\kappa}$ ponemos
$$
 \begin{split}
       m&=\lfloor n^\kappa\rfloor,\qquad W=mn,\qquad
            K=(W/2)^{3/2},\qquad T=\ell K,\\
       D_0&=m^b,\qquad l=m^{-1/2+2b},\qquad
                   q=m^{-1/5},\qquad s=q^3 T.
 \end{split}                                                       \tag{3}
$$
Así $W\le N$, $K/\sqrt N\le W$, $m\le n^\eta$ y $q^{-A}\le K\le q^{-B}$ con $B$ fijo suficientemente grande según $\kappa$, para $n$ grande. Además $C m^{2b}\le q^{-a}$ eventualmente para cualquier $C$ fijo. Siempre podemos aplicar las cotas de grado fijo con grado ampliado de antemano.

## 3. Cuatro entradas y un suceso del pasado

Para cada pareja reanclamos sus dos alturas en una misma columna, por separado, a tiempo $-T$ y las propagamos hasta cero. Esto conserva los incrementos espaciales y los elegidos. Leemos los óptimos inferiores de cada entrada hacia todos los destinos enteros de $[0,2W]$, en el sentido de [235, §1]. Hay acceso desde el equilibrio por permanencia en la columna. Para cada destino las entradas fuera del cono aleatorio de dependencia son irrelevantes, por lo que el argumento de intercambio para el mínimo se aplica a la familia finita pertinente.

Sea $I$ el conjunto de columnas a distancia $\le C_0 D_0 W$ de $-K$, para $C_0$ fijo suficientemente grande. Definimos
$$
 \begin{split}
 U&=\{\text{la diferencia verdadera } h^- -h^+
                        \text{ no es constante en }I\text{ a tiempo }-T\},\\
 G&=\{\text{todos los orígenes de los elegidos verdaderos están en }I\}.
 \end{split}
$$
Por [227, (1)], $\Pr(U)\le C z m^{(1+b)/2}$. Además para todo $d>0$
$$
       \sup_{0\le x<W}\Pr(Z_x>0,\ (U\cap G)^c)\le C_d z m^{-d}.
                                                                    \tag{4}
$$
Para verlo usamos [226, (2)] con $m_0=1$, $A_0$ acotado por [227], parámetro $D_0$ y los destinos $x,x+n$ a tiempo cero. En [228, §2] usamos como tamaño de ventana $W\le N$, agregando los extremos $0,2W$ para las dos pendientes. Se cumple $D_0 W\le K/8$ y $2\ell W\le T/10$ para $n$ grande. Los centros de origen están a distancia $\le 2W+C K/\sqrt N$ de $-K$. La localización implica $G$ por orden y en $Z_x>0$ implica $U$ por [226, (3)]. El factor de [226, (2)] es $O(\sqrt{D_0 W/N})$. Se elige la potencia de $D_0$ según $b,d$ y se obtiene (4). Sólo se pide (4) por $x$.

Tomamos otra pareja ordinaria a tiempo $-T$, con pendientes $r\pm Dl/n$, independiente de todo el sistema verdadero y de los relojes de la losa. Más precisamente, sólo se toma así su **entrada**, que hacemos evolucionar hasta cero con los mismos relojes de $[-T,0)$ de las trayectorias verdaderas. Toda la pareja auxiliar en la losa es independiente de $U$. Por estacionariedad ordinaria a tiempo cero tiene la ley de [236]. Definimos $\widehat G$ pidiendo que sus dos elegidos a todos los destinos tengan orígenes en radio $C_1 m^{2b} W$ de $-K$, a la izquierda estricta de $I$ para el signo $+$ y a la derecha estricta para el signo $-$.

Para esas pendientes las direcciones $\widehat c_\pm$ satisfacen
$$
        (\widehat c_\pm-c)T
                       =\pm(1+o(1))\,m^{2b}W/2,\qquad c=1/\ell .
$$
En efecto $Dl/(n\sqrt\ell)=l/\sqrt{2n}$. Para cada $\theta>0$ pequeño comparamos con apoyos en $c(1\pm(1\pm\theta)\sqrt 2\,l/\sqrt n)$, tomando el signo exterior de la pendiente y ambos interiores. En [208, (7)] se puede tomar grado mayor que $2\nu+2$ ya que $l/\sqrt n\ge W^{-1/2}$ y $W\le\ell^\nu$. Así los incrementos de pendiente en módulo son $(1\pm\theta+o(1))Dl/n$. Por orden de los apoyos se encierran las dos direcciones y se deja bajar $\theta$. Multiplicar por $K$ da la fórmula. Aplicamos [217, (1)] en ambas direcciones y en los destinos extremos con radio $m^{2b}W/10$. Los avances nominales son comparables con $K$ y se absorben los redondeos en el radio. Por orden y elección de $C_1$ se obtiene para todo $d>0$
$$
            \Pr(U\cap\widehat G^c)\le C_d m^{-d}\Pr(U).
$$
No se condicionó en $G$ al invocar independencia.

Sea $A_0'=U\cap G\cap\widehat G$. En este evento se puede restringir cada entrada a su ventana correspondiente. Los elegidos originales siguen siendo óptimos inferiores entre los restringidos, porque se retienen y no se añaden competidores. Hacia cada destino el orden de las trayectorias, de izquierda a derecha, es
$$
               \widehat h^+,\quad h^+,\quad h^-,\quad\widehat h^- .
                                                                    \tag{5}
$$
En el origen las dos centrales están ordenadas por crecimiento de $h^- -h^+$ a tiempo $-T$. Si se invirtieran, permutar los caminos no disminuiría la suma. Por optimalidad ambos seguirían siendo ganadores, contradiciendo la elección inferior para $h^+$. Los dos flancos se ordenan por $\widehat G$. El orden se mantiene porque desde el primer contacto hacia el mismo destino el sufijo inferior entre los dos puntos es común.

## 4. Copiar los incrementos

En la pareja verdadera usamos provisionalmente los perfiles $X_{x,r}^\pm=X_x^\pm-z\,\mathrm{id}$ centrados por $r$. Con $0\le t<m$ y $x=\lfloor nt\rfloor$ definimos
$$
       F(t)=f(X_{x,r}^+,X_{x,r}^-)\mathbf1_{\{Z_x>0\}}-c_l(f)Z_x.
$$
En la auxiliar tomamos $\widehat F=F_n$ de [236], con el mismo centrado por $r$, y escribimos $\widehat Z_x$ para su masa normalizada. En $A_0'$ vale para todo $0\le x<W$
$$
                              0\le Z_x\le\widehat Z_x .           \tag{6}
$$
Para el signo $+$, el auxiliar hacia $x+n$ parte a la izquierda del verdadero hacia $x$, luego hay un encuentro. Permutando las colas se tiene que el incremento auxiliar entre $x$ y $x+n$ es menor o igual que el verdadero. Para el signo $-$ se usa el auxiliar hacia $x$ y el verdadero hacia $x+n$ y se obtiene la desigualdad inversa. Se conservan los cobros cortando en una misma lectura de las marcas. Esto prueba (6).

Sea $C_*$ el éxito simultáneo de [235, (1)] para la ventana de radio $4 q^{-a} W$ y destinos en $[0,2W]$, centrando el origen en $-K$. Contiene las cuatro ventanas de entrada para $n$ grande, por (3). La excepción es un suceso de los relojes de la losa de probabilidad $\le C q^{10}$, independiente de $U$. Tomamos $A'=A_0'\cap C_*$. Por (4), el control de $\widehat G$ y el de $C_*$,
$$
        \sup_{0\le x<W}\Pr(Z_x>0,(A')^c)
                         \le C z\,m^{(1+b)/2-2}.                  \tag{7}
$$
En la última excepción se impone $U$ tras haber excluido su complemento por (4). Por [228, (2)] $\mathbb E|F(t)|^2\le Cz$ y $F(t)=0$ fuera de la presencia. Por Cauchy–Schwarz, introducir el indicador de $A'$ en $\mathbb E\int_0^m F(t)\,dt$ cuesta a lo sumo $C z m^{(1+b)/4}$.

En $A'$ anotamos para las cuatro listas sus posiciones a tiempo $-s$. Cada una cambia a lo sumo $C q^{-2-1/8}$ veces por [235] y (3). Sea $E$ el conjunto de $t\in[0,m)$ para los que las dos posiciones verdaderas hacia $x$ son distintas. Es unión de a lo sumo
$$
                       k=\lceil C m^{17/40}\rceil
$$
intervalos, aumentando la constante. Fuera de $A'$ se toma vacío. Marcamos un $t$ en $A'$ cuando alguna posición de la misma lista difiere entre $x$ y $x+n$, o cuando entre las cuatro posiciones hacia $x$ aparecen al menos tres distintas. Sea $B_t$ este evento, incluido en $A'$.

En $A'\setminus B_t$,
$$
                        F(t)=\mathbf1_E(t)\widehat F(t).           \tag{8}
$$
Por monotonía cada lista mantiene una misma posición de corte hacia todos los destinos de $[x,x+n]$. Si las dos verdaderas coinciden en el corte, se leen los mismos incrementos en el bloque y $Z_x=0$. Si difieren, (5) y la exclusión de tres posiciones obligan a que cada verdadera coincida en el corte con su auxiliar del mismo signo. Las alturas de cada signo en todo el bloque son la altura de entrada en ese sitio de corte más los óptimos de semilla desde allí, y por lo tanto se copian los incrementos. El centrado común asegura (8).

## 5. Costos y signo

Un cambio de una lista entre destinos consecutivos aporta a lo sumo $n$ puntos $x$ y por tanto longitud a lo sumo uno en $t$. Para tres posiciones hacia un mismo $x$, el corolario de [234, (1)] se aplica con centro inicial $x-K$, pues el desplazamiento respecto de $-K$ es $\le W$. La cota cubre todas las elecciones y la prueba de tres caminos en la losa es independiente de $U$. Se usa para cada $t$ determinista y se integra, sin unión sobre los destinos. Si $\Pr(U)>0$,
$$
           \frac1m\int_0^m\Pr(B_t\mid U)\,dt
             \le C\left(\frac{m^{17/40}}m+q^{3-1/8}\right)
             \le C m^{-23/40}.                                   \tag{9}
$$
Si $\Pr(U)=0$ los términos con $A'$ son nulos. Por (6) el error en (8) sobre $B_t$ es $\le C(1+\widehat Z_x)$. La norma de orden cien de este mayorante condicional a $U$ está acotada por independencia y [216, (2)], como al final de [236]. Por Hölder en el producto de esa ley y tiempo uniforme,
$$
 \mathbb E\left[\mathbf1_{A'}\int_0^m
              |F(t)-\mathbf1_E(t)\widehat F(t)|\,dt\right]
      \le C\Pr(U) m^{1-(23/40)(99/100)}\le C z m^{0.94}.
$$

El módulo de la integral firmada que queda en $A'$ se domina por el supremo de [236, (3)] calculado con el perfil auxiliar. Es independiente de $U$ aunque la elección de $E$ no lo sea. Resulta
$$
 \mathbb E\left[\mathbf1_{A'}\left|\int_E\widehat F(t)\,dt\right|\right]
 \le C z m^{(1+b)/2}
       \left(\log(2m)\sqrt{k l m}+n^{-\eta}\right)
 \le C z m^{0.98}.
$$
En el primer sumando el exponente antes del logaritmo es $77/80+3b/2$. Con (7)–(9) y estacionariedad,
$$
              |\mathbb E F(0)|=m^{-1}\left|\mathbb E\int_0^m F(t)\,dt\right|
                                      \le C z m^{-1/50}.
$$
Como $\mathbb E Z_0=2z$, esto aproxima el cociente de (1) en el centrado provisional por $c_l(f)$. Para volver a $\rho$ se paga $z\Pr(Z_0>0)/(2z)\le C z$ por [227]. Por [236, (2)] el cambio a $c_z$ cuesta $\le C(l+z)$. En (3) y $z<n^{-\kappa}$ estos errores se absorben en $C m^{-1/50}$. Así podemos tomar $e=\kappa/50$ en (1).

## 6. Dependencias y mejoras respecto del argumento interior

Consultamos [tomo IX, caps. 193 §§1–2 y 194 §§1–5](../../avances/objetivo_2/manuscrito_unidades.md), versión cbb0d2d5999dbbb7, y [revisión §§4 y 10](../../avances/objetivo_2/unidades/revision.md), e23b126057749b63, favorables bajo las hipótesis indicadas allí. Se conserva el uso de los dos flancos y de la selección de intervalos. Las constantes de dirección interior y el supuesto (CU) no se trasladan. [208, (7)] da los flancos con los exponentes de (3). Para (4) basta controlar los destinos extremos y el bloque en presencia de masa en ese mismo bloque, por [226]–[228]. No hace falta una estimación de $\Pr(U\cap G^c)$ por sí misma. [235] controla el suceso de demasiados intervalos en los relojes de la losa. [236] y [222] permiten usar $m$ potencia fija de $n$ y comparar con $c_z$ en todo el rango. Los insumos de la otra línea en [216] y [221] se precisan en sus respectivos §5. No dependen de la presente estimación.
