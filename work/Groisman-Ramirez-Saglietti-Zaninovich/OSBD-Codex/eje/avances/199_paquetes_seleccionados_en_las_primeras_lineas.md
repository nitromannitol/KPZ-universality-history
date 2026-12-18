# Paquetes seleccionados en las primeras líneas de RSK

**14 de diciembre de 2026.** Para aplicar [198] a las primeras líneas de un proceso de forma RSK hay que elegir cuántas líneas se remuestrean, asegurar la distancia al piso y desacoplar las pruebas en tiempos exteriores. El evento de regularidad será simultáneo. Se elimina antes de calcular las probabilidades condicionales.

## 1. Parámetros y pruebas

Sea $A\ge2$ fijo. Tomamos $n$ filas de Poisson de tasa uno desde un tiempo inicial cero, con la palabra ordenada por tiempo. Escribimos
$$
 \begin{split}
      &2\le\lambda\le n^A,\quad S=\sqrt\lambda\, n^{1/3},
        \quad W=S^2,\quad \mu=1+\lambda^{-1/2},\\
      &Z_i(v)=\lambda_i(v)+n-i,\qquad G_i(v)=Z_i(v)-Z_{i+1}(v).
 \end{split}
$$
Aquí $\lambda_i(v)$ es la longitud RSK de la fila $i$ del prefijo hasta $v$, sin relación con el uso escalar de $\lambda$. Sea $L\to\infty$ con $\log n\ge L^{14}$. Fijemos $P\ge2$. Trabajaremos en
$$
                 I=[n\lambda-L^A W,n\lambda+L^A W].
$$
Proponemos una lista determinista de a lo sumo $\exp(P L)$ ventanas de centro $v\in I$ y semilongitud
$$
                  U=\rho^2 W/L^{2C_0},\qquad
                        \exp(-P L)\le \rho\le1,                   \tag{1}
$$
con $C_0$ suficientemente grande según $A,P$, fijado en §4.

Hay un evento $\mathcal R$ con $\Pr(\mathcal R^c)\le C_{A,P}\exp(-P L)$ y hay $C_1,C_2$ fijos según $A,P$ tales que se cumplen estas dos propiedades.

* Para todo $1\le i\le J=\lfloor L^3\rfloor$, $v,v'\in I+[-W,W]$, $0\le v'-v\le W$, en $\mathcal R$ se tiene
$$
        |Z_i(v')-Z_i(v)-\mu(v'-v)|
                        \le L^{C_1}(\sqrt{v'-v}+S\exp(-2P L)).     \tag{2}
$$
Se incluyen las dos versiones laterales.
* Sea una sublista fija de ventanas de interiores disjuntos. En cada una se pide $G_{i_v}(v)\le l_v$ para un índice $1\le i_v\le J/2$ y umbral $l_v\ge1$ deterministas. Si $\mathcal F$ es cualquier evento medible respecto del proceso de forma fuera de los interiores de las ventanas de la sublista, entonces
$$
 \Pr\left(\mathcal F\cap\mathcal R\cap
                \bigcap_v\{G_{i_v}(v)\le l_v\}\right)
   \le \Pr(\mathcal F)
             \prod_v\min\left\{1,L^{C_2}
                    \left((l_v/\sqrt{U_v})^3+\exp(-L^9)\right)\right\}.
                                                                    \tag{3}
$$
Se considera una sola prueba por ventana en el producto. Las sublistas y los datos de las pruebas se fijan sin observar los relojes. El acierto $\mathcal R$ sirve para todas ellas. Si se suma sobre muchos ensayos se puede pagar una sola vez el error en $\mathcal R$.

En la prueba se admite en [198] también un techo separado de la cuerda superior por $L^6\sqrt U$. En efecto su cruce o contacto se estima por la misma [198, (8)] para el puente superior y se descarta el techo junto con el piso en el numerador. El cambio de un factor dos en el error de aceptación no modifica [198, (2)].

## 2. Una sección y ley de puentes

Para $t\in I+[-8W,8W]$ sea $E(t)=(\sqrt t+\sqrt n)^2$. Tenemos $t\asymp n\lambda$ y $t\ge n$ para $L$ grande. La escala de [113] es comparable con $S$. Para $L^3\le y\le(\log n)^{10}$, de [113, §§4–5] se deduce
$$
       \Pr\left\{\max_{i\le J}|Z_i(t)-E(t)|>y S\right\}
                                      \le C\exp(-c y^{3/2}).       \tag{4}
$$
En la cota inferior de las posiciones, el intervalo usado en [113, §5] contiene en esperanza al menos $c y^{3/2}$ partículas. Es más de $2J$ para $L$ grande. La cota de Chernoff para la suma de Bernoulli de [113, (4)] da (4). Para la superior basta la de $Z_1$. Las constantes son absolutas ajustando las comparabilidades y usamos que $y=o(n^{2/3})$.

En esa misma región espectral, para cada entero $q$ con $|q-E(t)|\le y S$ la diagonal del núcleo satisface
$$
                           K_n(q,q)\le C\sqrt y/S.                \tag{5}
$$
En efecto $q\ge t$, y se usa la recta de apoyo de [113, (9)] en [113, (6)] con $\theta=n^{-1/3}/y$. La cota superior por esa recta se aplica también del lado inferior del borde como en [113, §4]. El exponente es acotado y el prefactor de orden $\sqrt y/S$. Por la fórmula determinantal de [113, §2] la probabilidad de $k$ sitios especificados distintos ocupados dentro del intervalo es a lo sumo $(C\sqrt y/S)^k$, por Hadamard, pues el núcleo es una proyección ortogonal.

Recordamos la ley de los puentes aquí necesaria. En un horizonte finito, para una lista de tiempos de salto ordenados y un camino de formas dado, la densidad es el factor de Poisson $\exp(-nT)$ por el número de tableaux de inserción de la forma final, siempre que el camino sea admisible. En efecto el tableau estándar de registro está fijado por ese camino. Cada tableau de inserción da una palabra de la misma densidad por [69, §2]. La admisibilidad sólo exige saltos unitarios positivos y orden estricto después de sumar la escalera, desde la escalera inicial.

Por tanto, al fijar el exterior de un bloque de líneas consecutivas en un intervalo determinista, incluidas sus puntas, la ley interior es la de puentes de Poisson independientes condicionados al orden y a las líneas vecinas como piso y techo, omitiendo un borde si falta. Para varios intervalos de interiores disjuntos y elecciones fijas de bloques, las leyes interiores son producto después de fijar todo el exterior. Las densidades anteriores lo muestran en todo horizonte que contenga los intervalos porque la forma final y las restricciones exteriores ya están fijadas y el dominio de integración interior es producto. Vale también para el exterior infinito por extensión desde eventos de horizonte finito.

## 3. Módulo simultáneo

Sea $F_j=\sum_{i\le j}Z_i$, $j\le J$. Repetimos el argumento de secantes de [07, §1 del segundo tomo], precisando el costo en $j$. En un intervalo determinista se fijan los datos exteriores de las primeras $j$ líneas. En los puentes antes de imponer el piso se fija la palabra de las etiquetas de sus $N$ saltos. El orden interno depende sólo de la palabra y de los estados iniciales. Las posiciones de los $N$ tiempos son los estadísticos de orden de tiempos uniformes independientes. Su número en la primera mitad es por tanto binomial de parámetros $N,1/2$.

Dada esa cuenta $k$, se pueden tomar los primeros $k$ tiempos de una lista independiente de uniformes en la primera mitad y los primeros $N-k$ de otra lista independiente en la segunda mitad, ordenándolos después. Al crecer $k$ con las dos listas fijas los tiempos ordenados disminuyen débilmente. Cada altura en cualquier instante aumenta débilmente por lectura de un prefijo más largo de la misma palabra. El piso restringe $k$ por abajo. Así, también después de condicionar por el piso se tiene $k\ge N/2-C\sqrt{Nu}$ salvo probabilidad $\le C\exp(-c u)$ para $u\ge1$. Se cubre $N=0$ directamente.

Para un intervalo de longitud $a\le W$ en $I+[-2W,2W]$ se duplica a derecha para una minoración y a izquierda para una mayoración. A nivel de raíces de las secantes de $F_j$, la raíz en la mitad izquierda es al menos la de la secante grande menos $C\sqrt{u/a}$, y la de la derecha es a lo sumo la de la grande más $C\sqrt{u/a}$. Basta dividir la diferencia de conteos por la suma de sus raíces antes de normalizar la longitud. Para $1/2\le a\le W$ y $1\le u\le(\log n)^2$, se itera hasta longitud en $[W,2W]$ con suma geométrica de errores. La secante final difiere de $j\mu$ en módulo a lo sumo
$$
                    Cj(L^A+L^3+u)/S
$$
salvo probabilidad $C\exp(-cu)$ por (4) en sus dos extremos con $y=L^3+u$, y $|E'(t)-\mu|\le C L^A/S$. En efecto el ancho del corredor es $O(L^A W)$ y $E'(t)=1+\sqrt{n/t}$. Se aplica la suma de fallos sin condicionar en los aciertos de los demás intervalos.

Volviendo a elevar al cuadrado, para un incremento en ese intervalo,
$$
 \begin{split}
       |\Delta F_j-j\mu a|
             &\le C\left(\sqrt{j a u}+u+
                            \frac{aj(L^A+L^3+u)}{S}\right)
 \end{split}                                                      \tag{6}
$$
salvo fallo $C(1+\log(W/a))\exp(-cu)$. Se usó que la secante de escala $W$ es $O(j)$ y que si la minoración de una raíz es negativa se puede reemplazar por cero.

Cubrimos $I+[-W,W]$ con $O(L^A)$ intervalos consecutivos de longitud $W$ y usamos todas las subdivisiones diádicas de cada uno hasta longitud entre $1/2$ y uno. En el nivel $m$ usamos $u=C'(P L+m)$ con $C'$ suficientemente grande. Es admisible pues $\lambda\le n^A$ y por tanto los niveles llegan a $O_A(\log n)$. Por unión en $m,j$ y los intervalos, el fallo total es $\le C_{A,P}\exp(-2P L)$. Se resta en (6) para obtener las líneas individuales.

Para dos puntos a distancia $a'\le W$, el intervalo se cubre, salvo las dos partes de borde de longitud $\le1$, con a lo sumo un número absoluto de intervalos de cada uno de los niveles de longitud $\le a'$. Para los bordes se usa la monotonía y el intervalo entero más fino que los contiene, incluyendo límites laterales por ausencia de marcas en la malla determinista. Sumando las cotas de (6), los términos $u$ y los restos de borde cuestan a lo sumo una potencia fija de $\log n$ y $L$, que es $o(S\exp(-2P L))$. Las raíces y los términos proporcionales a la longitud cuestan para $a'\ge1$ a lo sumo
$$
     C L^C\left[
      \sqrt{a'}\,\big(1+\log(W/a')\big)^{1/2}
                         +(a'/S)\big(1+\log(W/a')\big)\right].
$$

Para $a'\ge W\exp(-4P L)$ esto es $\le L^C\sqrt{a'}$ y para $1\le a'\le W\exp(-4P L)$ queda acotado por $L^C S\exp(-2P L)$, comparando cada producto con su valor en el extremo superior pequeño. Para $a'<1$ sólo se paga el costo del nivel final. Concluimos (2) con $C_1$ fijo según $A,P$.

## 4. Condiciones de separación

Además de (2), para la lista determinista hacemos los siguientes ensayos. Se fijan
$$
                C_0=C_1+40,\qquad y=L^4.
$$
En cada centro y cada punta de las ventanas pedimos que las primeras $J$ partículas estén en $[E(t)-yS,E(t)+yS]$. En las dos puntas pedimos que las brechas entre esas partículas sean $\ge S\exp(-5P L)$. En los centros pedimos que ningún intervalo de longitud $J L^{-20} S$ contenga $\lfloor J/3\rfloor$ de esas partículas.

El primer ensayo cuesta $C\exp(-cL^6)$ por tiempo por (4). Bajo la restricción de posiciones, el fallo de brechas cuesta a lo sumo $C y^2\exp(-5P L)$ por tiempo, por (5) en pares de sitios y por conteo de pares. Para el último ensayo cubrimos la región espectral por intervalos de longitud $2J L^{-20} S$ con paso $J L^{-20} S$ de modo que toda concentración prohibida quede en uno de ellos. Hay $O(1+y L^{20}/J)$ intervalos. Para $k=\lfloor J/3\rfloor$ la probabilidad por intervalo, restringiendo a la región espectral, es a lo sumo
$$
                      (C J L^{-20}\sqrt y)^k
$$
por conteo de sitios y (5). En estas cotas el redondeo a enteros se absorbe ya que $\log n\ge L^{14}$. Sumando en los ensayos obtenemos la probabilidad enunciada para $\mathcal R$, definida por la conjunción de (2) y estas pruebas.

## 5. Elegir, olvidar y condicionar

En una ventana que se ensaya, sea
$$
                          D_\rho=L^{-20}\rho S .
$$
Si $l_v\ge D_\rho$ su factor en (3) es uno y se omite la prueba. En el otro caso, sobre $\mathcal R$ y el suceso de la prueba, formamos el bloque contiguo de partículas en el centro que contiene a $i_v,i_v+1$ y se extiende por toda brecha $<D_\rho$ contigua a ese bloque. El bloque tiene menos de $\lfloor J/3\rfloor$ partículas por §4, y como $i_v\le J/2$ tiene una vecina inferior entre las primeras $J$. En cada borde donde hay línea vecina, la brecha hasta ella en el centro es al menos $D_\rho$.

Usando (2), en esta ventana cada línea de las primeras $J$ está a distancia $\le 2 L^{C_1}\sqrt U$ de la recta de pendiente $\mu$ que pasa por su valor central. En efecto $S\exp(-2P L)=o(\sqrt U)$ por (1). Además
$$
                        D_\rho/\sqrt U=L^{C_0-20}.
$$
Por tanto las cuerdas de las dos líneas de borde del bloque quedan separadas de las vecinas, cuando las hay, en al menos $L^6\sqrt U$ en todo el intervalo. El ancho del bloque en ambas puntas y la diferencia de sus incrementos con $2\mu U$ están acotados por $L^{C_0+10}\sqrt U$, usando $J\le L^3$. Todas las brechas consecutivas de las puntas son al menos $\sqrt U\exp(-5P L)$. Finalmente $\log U\ge L^{12}$ por (1). Estas condiciones sobre extremos y líneas vecinas son exteriores al bloque y son las de [198] con $A'=C_0+10$, $P'=5P$, incluyendo la extensión con techo de §1 de esta nota.

Hacemos ahora unión sobre todas las posibles elecciones de los **índices** del bloque en cada ventana no omitida, a lo sumo $J^2$ por ventana. Para cada elección fija retenemos únicamente las condiciones exteriores que se acaban de especificar, la condición $\mathcal F$ y las brechas pequeñas a ensayar en los centros. En particular se descartan la regla de elección y la parte interior de $\mathcal R$. Al fijar el exterior conjunto de los bloques conservados, las condiciones exteriores son medibles, también $\mathcal F$. Por §2 se tiene producto de puentes con restricciones y [198, (2)] da el precio de cada prueba. Al integrar se tiene como factor a lo sumo $\Pr(\mathcal F)$. Sumando sobre las elecciones se absorbe $J^2$ por ventana en $L^{C_2}$.

Para obtener precisamente los mínimos en (3), se omiten desde el principio también aquellas pruebas cuyo precio tras contar bloques es $\ge1$. Los datos para hacerlo son deterministas. Aunque se descarten, $\mathcal F$ sigue siendo exterior para la lista más corta. Esto prueba (3) y explica por qué el precio de cada factor no requiere un piso lejano prefijado debajo de la segunda línea.
