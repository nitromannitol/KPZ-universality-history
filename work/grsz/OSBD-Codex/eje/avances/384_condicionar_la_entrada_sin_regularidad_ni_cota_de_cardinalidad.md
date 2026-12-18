# Condicionar la entrada sin regularidad ni cota de cardinalidad

**15 de diciembre de 2026. Objetivo B.** Una sola entrada determinista se puede sustituir por un perfil browniano condicionado en una lista finita de intervalos de nivel. Para el cambio de dato se aproxima una envolvente de conos. Los únicos módulos que se pagan corresponden a los núcleos. El tamaño de la lista de condicionamiento no depende del número de puntos activos de la entrada.

## 1. Resultado a duración uno

Sean $A,R$ como en [382], con horizonte reducido $K$, fase arbitraria y $0<c\le c_0<1$. Para un intervalo $J$ escribimos $[v]_J$ para la proyección real con la convención de llevar $-\infty$ al borde inferior cuando exista. Sea $f$ determinista con conjunto activo no vacío contenido en $[-N,N]$, con $|f|\le N$ en él e inactiva fuera. Basta tomar $f$ boreliana. Para $P=A,R$ sea
$$
                X_P(f)(y)=[(P f)(y)]_{[-N,N]},\qquad |y|\le N .
$$

**Proposición.** Si $N$ es grande y $K\ge\exp(N^{50})$, se cumple
$$
           W_1\big(\mathcal L(X_A(f)),\mathcal L(X_R(f))\big)
                                  \le C N^{-3}.                     \tag{1}
$$
Usamos norma uniforme en el espacio de [377, §1]. La constante y el umbral sólo dependen de $c_0$. El acoplamiento permitido puede depender de $f$. El resultado no afirma que el mismo acoplamiento sirva para entradas distintas.

En OSBD se usa para cada celda el supremo del dato activo en ella y hay finitas celdas en el intervalo. En la referencia basta la clausura de la gráfica activa en $[-N,N]^2$, por continuidad del núcleo. Así el supremo es medible y la salida de referencia es continua. El mismo razonamiento sirve en la entrada de [382] de tipo browniano por truncación en compactos y descuento a infinito, y en OSBD por alcance finito. Los espacios de las salidas acotadas en los que se usan acoplamientos son subespacios de Banach separables de las funciones acotadas, sumando a las continuas los espacios finitos de funciones por celdas para las particiones deterministas presentes. Las normas del supremo se entienden puntualmente.

## 2. Envolvente y control de los puntos extra

En $[-2N,2N]$ ponemos
$$
      F(x)=\max\left(-N^5,\sup_{z\ {\rm activo}}
                                    \{f(z)-N^{20}|x-z|\}\right)
$$
e inactivamos el resto. Esta función en el intervalo es $N^{20}$-Lipschitz, con valor $-N^5$ en los dos extremos. Satisface $F(z)\ge f(z)$ en todo punto activo, aun si $f$ tiene saltos. Para ambos núcleos
$$
             \mathbb E\|X_P(F)-X_P(f)\|_\infty\le C N^{-4}.         \tag{2}
$$

Para comprobarlo usamos [383, (1)–(2)] con $L=2N$, $\epsilon=1/16$ y tiempos cero y uno. Salvo fallo $O_D(N^{-D})$ a todo orden fijo, los dos campos respectivos son finitos en toda la caja y tienen módulo absoluto $\le N^4$ en ella. Para OSBD se usó el acceso simultáneo, y para ambos el valor absoluto de la forma es $O(N^2)$. En ese suceso se puede comparar en todo destino con un único punto de la entrada activa. El piso $-N^5$ nunca mejora ese candidato para $N$ grande, ni un cono en el que $|x-z|\ge N^{-12}$ pues la pérdida es al menos $N^8$. Para los demás pares de puntos el exceso sobre la acción original se acota por el módulo espacial del núcleo a distancia $N^{-12}$. No hace falta escoger un maximizador. En el suceso de acceso la esperanza de ese módulo, multiplicado por el indicador, es
$$
    \le C N^{1/16}\big(K^{-5/16}+N^{-90/16}\big)+C N^{-11}.
$$
El último término usa (2) de [383]. En el fallo basta la cota $2N$ de la diferencia recortada. Esto prueba (2).

## 3. La caja de condicionamiento

Tomamos una división determinista equiespaciada de $[-2N,2N]$ de paso $s\in[N^{-48}/2,N^{-48}]$ y extremos incluidos, con nodos $t_0,\ldots,t_m$. En la medida $\mu$ de [382] exigimos
$$
       \mathcal E=\{F(t_i)-N^{-26}\le h(t_i)<F(t_i)+N^{-26},
                                        \quad 0\le i\le m\}.
$$
La masa $a=\mu(\mathcal E)$ satisface
$$
               \exp(-C N^{49}\log N)\le a\le 2N^{-26}.            \tag{3}
$$
En efecto al trasladar el ancla al nodo izquierdo e integrar el nivel primero, los incrementos hacia ambos lados son los del browniano bilateral de varianza dos. Desde un valor admisible en un nodo, el próximo intervalo tiene longitud $2N^{-26}$ y queda a distancia máxima $2N^{-26}+N^{20}s$ del valor previo. La densidad gaussiana da probabilidad $\ge c_1 N^{-2}$ en cada paso y $m\le C N^{49}$.

La ley $\mu(\cdot\mid\mathcal E)$ es la restricción dividida por $a$. Al usarla se toma el núcleo independiente. Con esta ley
$$
             \mathbb E\|X_P(h)-X_P(F)\|_\infty\le C N^{-4},        \tag{4}
$$
entendiendo $X_P(h)$ con entrada en toda la recta. En efecto condicionalmente en los niveles de los nodos la entrada dentro del intervalo interpola esos niveles más puentes brownianos libres de varianza dos. Por la cota de los extremos y la constante de Lipschitz, la interpolación dista de $F$ a lo sumo $N^{-26}+N^{20}s$. Por reflexión, el máximo de los puentes es $\le N^{-10}$ salvo probabilidad $\le C N^{49}e^{-c_2 N^{28}}$. En el intervalo basta la contracción en norma uniforme en las entradas, también al recortar.

Fuera del intervalo, las prolongaciones desde cada extremo usan incrementos brownianos independientes de los valores condicionados. En particular
$$
      h(x)\le -N^5+1+Z(1+|x|-2N)^{3/4}\qquad (|x|\ge2N)
$$
con $Z$ de momentos uniformes de todo orden por reflexión en coronas. Para $|y|\le N$, $|x|\ge 2N$, podemos usar
$$
         P(x;y)\le Z'(1+|x|+N)^{1/4}-d_1|x|
$$
por [361, (1)] para OSBD, y [289, (2)] con suma en los pares de cajas para el paisaje. En el primer caso se usa que $|x-y|\ge |x|/2$, la comparabilidad de las unidades, el error de dos pisos y $K^{1/3}\ge1$. En el segundo se suman momentos de orden mayor que ocho. En ambos $Z'$ tiene momentos uniformes también bajo el condicionamiento por independencia. En $Z+Z'\le N^{1/8}$, para $N$ grande el costo lineal absorbe los dos términos sublineales en toda esa región. La parte restante $-N^5+1$ es menor que $-N$ y no afecta la salida recortada. El complemento se paga con $2N$ y momentos de orden alto. Así se obtiene (4) sin dividir el costo de la localización por $a$.

## 4. De las masas a toda la salida

Sea $\mathcal Y$ una malla equiespaciada de paso a lo sumo $N^{-12}$ en $[-N,N]$ con extremos incluidos y $p_0\le C N^{13}$ puntos. Para niveles $g(y)$ de módulo $\le N$ en esa malla, las probabilidades de
$$
                     (P h)(y)\le g(y)\quad(y\in\mathcal Y)
$$
bajo la ley condicionada difieren entre los dos modelos en a lo sumo
$$
                     C\,2^{m+1} K^{-\zeta}/a.                    \tag{5}
$$
La misma cota vale para cualquier sublista. Se multiplican en la entrada las diferencias entre los indicadores de ser al menos el extremo inferior y ser al menos el extremo superior de cada intervalo. Cada uno de los términos de la expansión sin normalizar es una masa de [382, (1)], pues las posiciones y niveles activos son de módulo $\le2N^5\le K^\zeta$. El nivel $\mu$ es el mismo en todos los términos. Para la lista de salida vacía la diferencia es cero. En particular la prueba no exige independencia de las alturas en la lista.

Proyectamos primero a $[-N,N]$ y cuantizamos cada valor de la lista en intervalos de ancho $\le N^{-3}$ con $O(N^4)$ opciones. Para el valor original sin recorte las preimágenes se pueden tomar como intervalos abiertos a izquierda y cerrados a derecha, con primera y última piezas prolongadas al infinito, incluyendo la eventual falta de acceso en la primera. Se asigna un representante a cada pieza dentro del intervalo recortado. La diferencia de probabilidad en una celda del vector cuantizado cuesta a lo sumo (5) por $2^{p_0}$, por diferencias de rectángulos inferiores. La suma sobre las celdas es a lo sumo
$$
                 C \exp(C N^{49}\log N)\,K^{-\zeta}
                                         \le C_D N^{-D}           \tag{6}
$$
para todo $D>0$ por la hipótesis sobre $K$. Se pueden acoplar por la masa común las listas cuantizadas y luego interpolar linealmente. Su costo esperado en supremo es a lo sumo $2N$ por el lado izquierdo de (6).

Resta la aproximación de cada perfil por su propia lista interpolada. Para $X_P(f)$ el módulo a distancia $N^{-12}$ cuesta a lo sumo $C N^{-4}$ en media. En efecto sobre acceso es dominado por el módulo en el destino de $P$ por supremización, y se usa la misma estimación de [383] que en §2. En fallo se paga el recorte. Para $X_P(h)$ bajo el condicionamiento se usa (4), (2) y el hecho de que la interpolación de muestras tiene norma uno. El costo adicional de cuantizar es $\le N^{-3}$. Por la triangular de $W_1$, usando de nuevo (2) y (4), queda (1). $\square$

## 5. Comparaciones de [377] y [378]

Con la notación de [377], si $K\ge\exp(n^{201})$ y $n$ es grande, valen sus hipótesis con
$$
                            \delta_1,\delta_2\le C n^{-12}.        \tag{7}
$$
En efecto, para cada duración $v\ge1/n$ requerida pasamos a las unidades del horizonte $vK$, con la fase de [381, §5]. Dividimos las abscisas por $v^{2/3}$ y las alturas por $v^{1/3}$. Las ventanas y valores activos están en módulo por debajo de $N=n^4$, también lo está el umbral $n^3/v^{1/3}$ de recorte. Se tiene $vK\ge\exp(N^{50})$. La salida se devuelve a las unidades iniciales mediante restricción, cambio de argumentos, multiplicación por $v^{1/3}$ y recorte, de costo Lipschitz a lo sumo uno. La comparación en el resto vale incluso para el perfil, aunque se use sólo en una coordenada. Para la geometría basta [381, §5] pues $K\ge n^3$.

Para cualquier par individual $|x|,|y|\le n$ en duración total uno, incluso si se deja el valor sin piso con la convención de [378], se obtiene
$$
                         \delta_0\le C n^{-12}.                   \tag{8}
$$
Tomamos $N=n^4$ y una sola espiga de nivel cero en $x$. Por [383] en radio $n$ la probabilidad de que la salida en $y$ quede fuera de $[-N,N]$ es de orden arbitrario en $1/n$, pues la forma cuesta $O(n^2)$. Se incluye la eventual falta de acceso. En el complemento se hace la misma prueba acotada Lipschitz sobre la salida recortada.

En particular con $\epsilon=1/12$ en [377] las listas de $k$ pares en radio $n^{1/12000}$ satisfacen las hipótesis de [378, (1)] con $\Delta\le C k^4 n^{-1/4}$ y (8). Estas conclusiones están en las unidades exactas, con supremo **fuera** de la comparación sobre fases, direcciones y entradas deterministas. Al condicionar en un exterior independiente de la losa se puede fijar la entrada, tal como se requiere en [377].
