# Acoplamiento uniforme de una franja en sus dos argumentos

**13 de diciembre de 2026.** Pasamos de las comparaciones escalares a la ley conjunta en una malla y después a la norma uniforme en una ventana creciente. El paso decisivo será aprovechar [85, (2)] también en el evento complementario de [84, (1)]. Su costo se multiplica por una varianza local en la estimación de los términos de orden al menos dos.

## 1. Resultado

Sea $\nu\ge1$ fijo, $0.95\ell\le\lambda\le1.05\ell$ y sea $m\to\infty$ entero con $m\le\ell^\nu$. Usemos $H=m^\omega$, $L=H^\eta$ de [83, (1)] con [84, (7)], ahora incluso si $m<\ell^{1/100}$. Denotemos en las unidades propias
$$
          Q_m(x,y)=\widetilde Q_{0,m}(w_m x,w_m y)/s_m.
$$
Tomamos las visitas completas o bien el libre de Poisson, con sus respectivos centros de [83, §1]. Existe un acoplamiento de los relojes y los movimientos de las filas, con las leyes producto originales en cada familia, tal que
$$
       \mathbb E\sup_{|x|,|y|\le L}|Q_m(x,y)-P_m(x,y)|
                                                   \le C H^{-1/1000}. \tag{1}
$$
Se lo puede prolongar por una hoja de Airy $\mathcal S$ de [28, (2)] tal que
$$
          \Pr\{P_m\ne\mathcal S\ \text{en }[-L,L]^2\}
                                                    \le C H^{-200}. \tag{2}
$$
En particular la probabilidad de error uniforme mayor que $H^{-1/2000}$ entre $Q_m$ y la hoja es $\le C H^{-1/2000}$. Se puede exigir esta conclusión en probabilidad también para la versión sin piso, y, cuando se tomaron visitas, para todas las alturas de OSBD en las $m$ columnas con $S\le G\le F$ de [59], con los centros de visitas y las mismas puntas. Se permiten las dos convenciones de marcas y perturbaciones de los tiempos de módulo $\le B\log(2+\ell)$, con $B$ fijo, conservando el centrado original. Se pueden elegir con los relojes. La ley de la hoja es única como marginal, sin especificar unicidad de su acoplamiento.

La estimación (1) trata la franja **completa**, como proceso en sus dos puntas. En (2) la igualdad se refiere exclusivamente al núcleo browniano y a la hoja. Las cotas no se aplican a la ley de las alturas originales en variación total.

## 2. Pruebas suaves de una lista de puntas

Supongamos primero $m\ge\ell^{1/100}$. Para cualesquiera $1\le D\le H^{1/100}$ y $(x_i,y_i)\in[-Lw_m,Lw_m]^2$ deterministas, escribamos $\mathbf Q,\mathbf B$ para las listas de valores $\widetilde Q_{0,m}(x_i,y_i)/s_m$ y $B_{0,m}(x_i,y_i)/s_m$. Para $f:\mathbb R^D\to\mathbb R$ de Lipschitz uno en la norma del máximo afirmamos
$$
                  |\mathbb E f(\mathbf Q)-\mathbb E f(\mathbf B)|
                                             \le C H^{-1/1000}.  \tag{3}
$$
Podemos tomar $f(0)=0$. Con $\zeta=H^{-1/1000}$ suavicemos $f$ por convolución con el producto de $D$ copias de una misma densidad suave soportada en $[-\zeta,\zeta]$, obtenida por cambio de escala de una fija. Llamemos $f_0$ al resultado. Tiene la misma cota de Lipschitz, $\|f_0-f\|_\infty\le\zeta$ y para $1\le l\le4$
$$
       \sup_{i_1,\ldots,i_l}\|\partial_{i_1}\cdots\partial_{i_l}
                                   f_0\|_\infty\le C_l\zeta^{1-l}.
$$
Se pasan $l-1$ derivadas a los factores correspondientes del producto, pagando sus normas en $L^1$, y se usa la cota de Lipschitz para el último cociente incremental. Las constantes son independientes de $D$, también para índices repetidos. El suavizado se paga una vez, después de sumar las sustituciones.
## 3. Taylor en cada cambio

Usamos la cadena de [83, §3] y tomamos $f_0$ de las listas de valores divididos por $s_m$. Por (5) de esa nota los dos pasos extremos cuestan en conjunto $\le C L^4H^{-1/96}$. En un paso interior se puede usar [85, (1)] en cada opción pagando $O_A(H^{-A})$ en esperanza por la localización de [83, §3] y las cotas de momentos de [83, §1]. La lista en esta representación es
$$
               \mathbf b+\alpha\mathbf Z,\qquad
   \mathbf b=(b_i/s_m)_{i=1}^D,\qquad
            \alpha=s_d/s_m\le C H^{-1/3}.
$$
La base $\mathbf b$ es la misma para ambas opciones al fijar las bandas exteriores. Desarrollamos $f_0$ hasta orden tres en esa base. La diferencia de esperanzas del término lineal cuesta
$$
                          \le C D\alpha H^{-200}                  \tag{4}
$$
por [85, (2)], sin excepción de los datos exteriores.

Para los términos de grados $l=2,3$, se puede imponer $\mathcal O$ y reemplazar cada $Z_i$ por su recorte a $[-L^4,L^4]$, a costo de potencia arbitraria en las esperanzas totales. En efecto $\mathcal O$ falla con probabilidad de potencia arbitraria, y en $\mathcal O$ el fallo del recorte tiene esa misma cota por [85, (3)]. Los momentos de $\|\mathbf Z\|_\infty$ están acotados por potencias fijas de $H$ por [83, §1], y los factores de derivación y de sumación también. En $\mathcal O\cap\mathcal C$ se aplica [85, (10)] y en $\mathcal O\setminus\mathcal C$ se usa $L^{4l}$ en cada ley. Los coeficientes de Taylor son medibles en las dos bandas exteriores. Por [84, (1)] el costo de la diferencia de esperanzas de cada grado es entonces, salvo el error de potencia arbitraria,
$$
          \le C_l\zeta^{1-l}D^l\alpha^l L^{4l}
                          (H^{-80}+D H^{-1/2+1/100}).            \tag{5}
$$
La parte de orden cuatro en cada ley se paga en valor absoluto por
$$
          C\zeta^{-3}D^4\alpha^4 L^{16}+O_A(H^{-A}) .            \tag{6}
$$
Aquí se usa Taylor unidimensional en el segmento en dirección $\mathbf Z$ y el mismo control del fallo. No se requiere comparar las leyes condicionales de los puntos de máximo.

Se suma (4)–(6) a lo sumo $H$ veces. El exponente máximo de $H$ de (5) ya sumado es, para $l=2$,
$$
          1+1/1000+3/100-2/3+8\eta-1/2+1/100<-1/10 ,
$$
y para $l=3$ se agrega $1/1000+1/100-1/3+4\eta<0$. El exponente de (6) sumado es $1+3/1000+4/100-4/3+16\eta<-1/4$. Los pasos extremos cuestan $O(H^{-1/1000})$. Al volver a $f$ se obtiene (3). En esta cuenta, multiplicar directamente la probabilidad de falla de $\mathcal C$ por el tamaño de la fluctuación de la franja no habría alcanzado. El término lineal se estimó por separado aun para las configuraciones que bifurcan.
## 4. Del vector a la norma uniforme

Tomemos en $[-L,L]^2$ el producto de dos mallas deterministas que incluyan los extremos y tengan paso a lo sumo $H^{-3/1000}$ y cardinales por eje a lo sumo $2+2L H^{3/1000}$. El número total de puntos es $\le H^{1/100}$ para $m$ grande. Usamos (3) en estos pares tras multiplicar los argumentos por $w_m$. Por dualidad de Kantoróvich–Rubinstein para $W_1$ con la norma del máximo, existe un acoplamiento de los dos vectores con esperanza de su distancia $\le C H^{-1/1000}$. Ambos tienen primer momento finito. Se realiza la ley conjunta en las familias completas de filas por desintegración de cada una dada su vector. Son espacios de Borel estándar de medidas puntuales localmente finitas o de trayectorias continuas, y las evaluaciones son medibles.

Para cada marginal pura usemos [83, (3)] con $n=m$ y
$$
                  d_0=\lceil m H^{-9/2000}\rceil .
$$
Se cumple $d_0\ge\ell^{1/1000}$, $w_{d_0}\ge H^{-3/1000} w_m$ y $s_{d_0}/s_m\le C H^{-3/2000}$. Moviendo una punta por vez y usando (3) de esa nota en los dos sentidos, la diferencia entre el valor en cualquier par y en el vecino de malla es en las unidades propias $\le C L^2 H^{-3/2000}$ salvo fallo de potencia arbitraria, con piso inactivo por [74, (2)]. La misma cota vale en esperanza por los momentos polinómicos. Estos sucesos se imponen separadamente en cada marginal del acoplamiento. La norma uniforme es medible, por ejemplo usando semicontinuidad superior para el máximo de la diferencia real menos continua y una lista densa para su ínfimo. El máximo sobre los hipógrafos es medible como en [29, §1]. Por desigualdad triangular se obtiene (1) para $m\ge\ell^{1/100}$.

Si $m<\ell^{1/100}$ usamos directamente [71, (4)–(5)] en la ventana, cuyas duraciones son comparables a $m\lambda$ para $m$ suficientemente grande. En [60, (1)] con los parámetros originales de [55] se tiene $m<m_0$, $A_m=a,B_m=b$ y $\widetilde e_m\le C\ell^{-3/2000}$. Por tanto el costo esperado uniforme en las unidades propias, incluyendo el cambio determinista del centro en las visitas, es
$$
  \le C\ell^{-1/2}\big(m^{2/3}\log^{11}(2+\ell)
                      +m^{5/3}\log(2+\ell)\big)
                  +C(1+L)\ell^{-3/2000}.
$$
La cota es $O(H^{-1/1000})$ por $H=m^\omega$ y (1) de [83]. Los fallos se pagan ahora con momentos polinómicos y potencias arbitrarias en $\ell$. En el libre no hay costo de cambio del centro.

Finalmente [82, (1)] da (2) por acoplamiento maximal en el espacio de funciones continuas del cuadrado y prolongación condicional. Se conserva el acoplamiento anterior al usar la ley condicional de la hoja dado el núcleo browniano restringido. Aquí $L\le m^p$ y $m^{-20p}\le H^{-200}$. La acotación en probabilidad de §1 se sigue por Markov. Para la transferencia gráfica de las visitas a OSBD se usa [61, (1)] simultáneamente en una ventana de grado polinómico en $\ell$, ampliando por ambos extremos para cubrir las perturbaciones. El costo normalizado es $\le C_A\log(2+\ell)/s_m=o(H^{-1/2000})$ salvo excepción arbitraria en $\ell$. Se puede tomar la mitad del umbral al aplicar Markov. El acierto gráfico no depende del perfil ni del par seleccionado y cubre también la viabilidad. Para una familia de selecciones sin hipótesis conjuntas de medibilidad, la cota se entiende mediante un mismo evento medible que las cubre a todas.
