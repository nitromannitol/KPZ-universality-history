# Revisión adversarial de [12] · Cortes canónicos y reinserción

**13 de diciembre de 2026. Dictamen favorable a (1), (2), (3) con el orden de cuantificadores aclarado en [12, §1], y a su aplicación (16).** Revisé [12](12_reinsercion.md), prefijo SHA256 784a86f8d34a, en la ley de filas independientes de Poisson de tasa uno. El test de prefijo se conserva aun si incluye la posición y el lado de su último corte. El precio de (15) se obtiene cobrando un test en una sola cara, sin independencia entre la disjunción y el retorno. En la comparación de los puentes y en el cambio de tasa hay que transportar **diferencias entre radios calculadas en el mismo entorno**.

Releí la versión b656cee99a3d de [12]. Incorpora la medibilidad conjunta, los intervalos exteriores propios de cada cara, la condición de máximo interior y la precisión sobre la elección de $A$ antes del horizonte. La precisión principal concierne a (3). Para el centro literal $z_{r,\lambda}(\lambda)$ de horizonte $\ell^N$, la prueba fija primero la potencia $A$ del residuo y después un grado $N=N(A)$ suficientemente grande. Esto alcanza para (16). La lectura que fijaría $N$ y pediría después todas las potencias $A$ con ese mismo centro es más fuerte. En §8 doy un contraejemplo para puntajes generales bajo esa lectura. En §7 doy una solución más corta que evita la caja auxiliar y permite un único centro con módulo sin residuo, mediante traslados fijos e interpolación. Son dos aportes separados de esta revisión, para segunda lectura si se incorporan. La prueba de (2) de [12] no depende de ellos.

Tomo de [08](08_geometria_minima.md) la cola escalar de §1, la duración (2), la separación de §3 y la anticoncentración (4), y de [07](07_tres_brazos.md) el módulo (MC3) y la repulsión cúbica a una punta. En §§3–4 verifico de nuevo la parte de [04, §3](04_costos_y_omision.md) que se usa al quitar toda la banda. Para el ejemplo de aplicación uso [10, (7), (11)](10_cortes_canonicos.md) con su [revisión](revision_10.md). Para la sección adicional §8 uso asimismo la ley puntual [M, (3.1)] y la comparación de secantes de [R, §2]. No consulté fuentes externas.

## 1. Caja reducida, extremos y localización de los candidatos

### 1.1. Qué lee cada variable

En la notación de [12], $H=9r$, $T=M\lambda$, $V_0=H\lambda_0$, $T'=T-V_0$, $f$ filas a la izquierda y $p=M-H-f$ a la derecha. Las restricciones físicas de las caras reducidas son **$[0,T']$ para la izquierda y $[V_0,T]$ para la derecha**. Para ésta se traslada el tiempo en $-V_0$. La revelación de relojes crudos fuera de la caja reducida de [12, §4] se entiende fuera de esos intervalos respectivos. Revelar en ambas caras los relojes que tienen tiempo original mayor que $T'$ podría revelar parte de la cara derecha usada por la inversión. Hay que efectuar la traslación también al definir el exterior. La banda completa es independiente de las caras, incluidos sus exteriores.

La regla de puntaje se entiende conjuntamente medible en las configuraciones de $B$, los tiempos y los lados de los cortes, por ejemplo boreliana en esos datos. Es importante esta formulación al muestrear una entrada que puede ser marca de $B$. La mensurabilidad de las secciones sólo para extremos deterministas en las compleciones correspondientes no bastaría. El supremo determinista de (G) se puede tomar en la compleción. En [10, (7)] los cálculos se reducen a elecciones finitas de marcas en cada ventana acotada.

Para fijar la interpretación de la restricción canónica, se lee en las filas indicadas, con sus marcas y sus tiempos de cruce, incluido el corte de salida con su lado. No incluye las etiquetas de marcas exteriores cuya hora se usa como corte, ni información adicional sobre columnas de una rejilla determinada por los relojes de todas las filas.

### 1.2. Selección de los cortes

Los dos márgenes implican $M-H\asymp M$. Por la elección de traslado,
$$
 \theta-\lambda=\frac{H(\lambda-\lambda_0)}{M-H},
 \qquad |\theta-\lambda|\le C\ell r^{2/3}/M .
$$
La caja reducida tiene ley ordinaria a extremos deterministas. La canónica inferior corre en las filas menores tanto tiempo como es compatible con el óptimo. Para dos tablas de tiempos de cruce admisibles con los mismos extremos, el mínimo y el máximo coordenados son admisibles y conservan entre ambas la suma de los pesos, por la escritura como suma de diferencias de cuentas por fila. Entre óptimos se puede así tomar el mayor vector, con los dos lados de cada salto ordenados. Equivale a escoger los últimos cruces de [34, §3]. Toda restricción entre cortes suyos es la canónica local, pues una mejora estricta o de desempate se podría prolongar.

En el corte de la caja reducida el mayor tiempo óptimo es $s$. Por (2) de [08] está en $f\theta+[-K w_M,K w_M]$ salvo fallo de potencia arbitraria. **Cuando es interior**, es el instante inmediatamente anterior a una caída unitaria de $C$, con $A$ continua allí, casi seguramente. Sin excluir el borde esto no sería una afirmación casi segura para $M,\ell$ finitos. Por ejemplo, con todos los relojes vacíos el último cruce es el final del intervalo. La excepción de falta de espacio prevista en [12] cubre ese caso.

Con la banda presente, toda concatenación con cortes $x,z=y+V_0$ tiene peso a lo sumo (4) de [12], y se alcanza para cada par admisible optimizando por partes. El par de últimos cruces de la raíz es el mayor entre los pares óptimos. La selección por entrada más tardía y luego salida más tardía lo recupera, y dentro de $B$ se usa exactamente su canónica. En el cálculo verdadero se pueden extender las caras a sus horizontes originales si un par sale del dominio reducido. La reducción basta en el evento de (5). En efecto,
$$
 |z-x-H\lambda|\le C_A\sqrt\Lambda\,w_H,\qquad
 |x-f\lambda|\le C_A\sqrt\Lambda\,w_f
$$
por [08, (2)]. El corrimiento $|H(\lambda-\lambda_0)|\lesssim w_r$, y $f|\lambda-\theta|\lesssim w_r$. Sigue (5), incluso con margen estricto en $R=\Lambda^2w_r$. Como $w_M=o(M\ell)$ y $R=o(V_0)$, se cumple $0<x,y<T'$ y el corte inicial precede al final.

Para los cálculos truncados se puede partir el rectángulo de dos tiempos en los intervalos de constancia de las cuentas relevantes, completar sus extremos con el lado correspondiente y cortarlos con la banda oblicua. En cada polígono no vacío se elige el mayor par lexicográfico admitido con sus lados. Se comparan los pesos y se aplica el mismo desempate entre polígonos. Si un extremo es límite de una pieza se conserva su lado alcanzable. En datos genéricos no hay dos saltos distintos alineados por $R$ o por $R\pm V_0$. Los cortes artificiales en puntos sin salto se pueden completar con una convención fija. Esta descripción da una elección medible y tiene la propiedad necesaria. Si el par elegido en la ventana mayor está estrictamente dentro del cuadrado menor, sigue elegido en el menor. No se necesita que la geodésica truncada sea una geodésica irrestricta de la raíz.

### 1.3. Reducción al máximo de las caras

El Taylor en $V_0$ del libre de $H$ filas tiene derivada $\mu_0=1+\lambda_0^{-1/2}$ y resto acotado por
$$
 C R^2/(\ell^{3/2}r)=O(\Lambda^4 s_r).
$$
La cola de [08, §1] y el encierro entre tiempos enteros dan el error simultáneo $K s_r$. Se usa el módulo de $C$ en su propia orientación con pendiente $1+\theta^{-1/2}$. El cambio a $\mu_0$ cuesta $\lesssim R/s_r=O(\Lambda^2 s_r)$. Para (1) puede ocurrir que $R$ exceda $2w_p$, máximo de longitud en (MC3) salvo factores fijos. Se divide entonces en $O(1+R/w_p)=O_{\log}(1)$ intervalos, con error total $O_{\log}(s_r)$ por Cauchy–Schwarz. El corredor requerido cabe en el del módulo, con un exponente de logaritmo prefijado. Para (2) se tiene de hecho $r/M\le\ell^{-\gamma'}$. Comparando con $x=y=s$ con los lados del máximo, disponible en cada ventana, resulta (6). No se requiere que $A(x)+C(x)$ esté en el máximo exacto.

### 1.4. Lista de celdas y pesos

Si $w_M/w_r$ es de orden polilogarítmico, (7) es inmediata. En otro caso se escoge $l=w_r\lceil\Lambda^b\rceil\le w_M$ y se consideran piezas de ese largo, con sus dos vecinas. Para una tupla de piezas de una clase módulo ocho se fijan $C$, las puntas de los puentes de $A$, el exterior, el piso y los saltos relativos de cada pieza central. En las vecinas se retiene el total $n$, las listas uniformes auxiliares, y se deja libre el reparto $j,n-j$. En cada terna el peso condicional de $j$ es binomial simétrico multiplicado por el indicador de piso, salvo una normalización común a los $j$. Es el mecanismo de [08, §4].

Con $d=\lceil 2K s_r\rceil+2$ y $|j-n/2|\le K_1\sqrt l$, $n\asymp l$, el logaritmo del cociente al aumentar $j$ en $d$ se acota en módulo por
$$
 C d(K_1\sqrt l+d+1)/l .
$$
Las potencias de $K,K_1$ se fijan antes de $b$, pues $l\le w_M$ y los márgenes son proporcionales. Se escoge $b$ para que el cociente quede acotado inferiormente por una constante positiva. El piso se conserva. Cada pieza central modificada supera ahora el máximo global anterior, y fuera de las ternas no hubo cambio. Para recuperar la tupla basta hallar un máximo, retirar las piezas a distancia de índice hasta tres de él y repetir. Cada paso elimina una terna completa y no toca las demás. La multiplicidad de la tupla así inferida es acotada en función de su tamaño. Para índices dados el cambio en la ley ampliada es inyectivo. Al volver a la ley de perfiles, la condición necesaria sobre la tupla se lee en la imagen, sin las listas auxiliares. Esto controla los momentos factoriales de las piezas. Subdividir de nuevo cuesta factores polilogarítmicos. Las excepciones de regularidad se pagan por el número polinómico de celdas para cada momento fijo.

Para (9) se trunca $|\mathcal L|$ en $\ell^{\epsilon/3}$ antes de usar (G), con fallo de potencia arbitraria por esos momentos. Para cada entrada hay $O(1+R/w_r)$ salidas candidatas. Las celdas son deterministas y la lista se calcula sólo en las caras. Para un evento $W$ de esas caras se retira la regularidad de $B$ antes de integrar los supremos de (G). La pérdida restante permite aplicar (G) con exponente menor que $\epsilon$. Esta prueba da el factor $\Pr(W)$, y no sólo una potencia fraccionaria de esa probabilidad. También cubre un número logarítmico de radios. Si la decisión cambia al truncar en $U$, debe ocurrir $|x-s|\ge U/2$ salvo excepción, ya que $R=o(U)$. Por (6) se puede cobrar entonces $\mathcal R(U/2)$ de las caras. Para (8), $h\asymp(a/\ell)^{3/2}$ satisface $h\gtrsim r\ell^{3\delta/2}$, $h\lesssim M$, $w_h\asymp a$ y $K s_r/s_h\le K'\ell^{-\delta/2}$. Se aplica [08, (4)] con la portadora canónica y peso uno.

## 2. Referencia armónica, puentes cortos y suma de diferencias

En cada semieje la diferencia $D=P-Q+1$ es un paseo simétrico continuo a tasas $\mu,\mu$ desde uno. Detenerlo en cero produce una martingala de media uno en cada horizonte finito. Su valor final es la densidad armónica, el evento de supervivencia incluido. Bajo esta ley las tasas desde $d$ son $\mu(d+1)/d$ y $\mu(d-1)/d$, de modo que el total es $2\mu$ incluso para $d=1$. En particular la suma de las cuentas de los cuatro relojes en (10) tiene ley de Poisson de media $4\mu U$ a radio $U$. Para las desviaciones de cada reloj por separado sirve la dominación por Cauchy–Schwarz a tiempo $U_\infty$, pues el segundo momento de la densidad en un semieje es $\le1+2\mu U_\infty$. En un horizonte polinómico se mantiene la excepción de potencia arbitraria. Para la cara izquierda de (10) se tiene $A((-u)-)+C((-u)-)=1-D^-(u)$ y para la derecha $A(u)+C(u)=-D^+(u)$. La unidad en cero fuerza el último máximo en $0-$.

Por reflexión a la primera visita a cero e inversión de la función característica del paseo libre, el núcleo matado es la diferencia de los dos núcleos libres desde $d$ y $-d$. Tras multiplicar por $e/d$, su expresión es la integral de [12, §3]. Usar $|\sin(kt)|\le kt$ y $1-\cos t\ge 2t^2/\pi^2$ da $C e^2(1+u)^{-3/2}$ uniformemente en el estado inicial $d$. A partir del índice $j=1$ en la malla de paso $w_r$, el costo de una brecha $\le K s_r$ es
$$
 \min(1,K'j^{-3/2}),
$$
pues $s_r^3=w_r^{3/2}$. El índice cero se cuenta aparte en ambos semiejes. Iterando desde los índices anteriores, las sumas de probabilidades sobre tuplas ordenadas se mayoran por potencias de la suma de esa serie. Los momentos polilogarítmicos resultan válidos sin usar el tamaño de la ventana en la serie. Como en §1.3, todo candidato fuerza brecha $\le K s_r$ en el extremo de celda más cercano al origen, por las cotas de incrementos. En $U\ge4R$, para que cambie la decisión al ampliar de $U$ a $U'$ debe haber una entrada con $|x|\ge U-R$ en la ventana mayor. Su índice es $\ge U/(3w_r)$ y la cola suma $K s_r/\sqrt U$. Las dos partes de (11) se obtienen truncando la lista y usando la independencia de $B$ como en §1.4. Para $w_r\le U<4R$ basta absorber el cociente $O(\Lambda)$ en la pérdida de potencia.

**Densidad de prefijo.** A un par de conteos débiles se le añade una unidad en la coordenada superior. A radio $U$ con estado $(i,j)$ y terminal $(a,b)$ en $V$, el núcleo desde ese estado hasta la punta sin colisión es
$$
 p_{V-U}(a-i)p_{V-U}(b-j)
 -p_{V-U}(b-i-1)p_{V-U}(a+1-j).
$$
Dividiendo por el núcleo inicial del mismo terminal y por $d=i-j+1$ se obtiene la densidad respecto del prefijo armónico. Con $e=a-b+1$, $z=b-i-1$, el cociente del segundo producto por el primero es $\prod_{k=1}^d(z+k)/(z+e+k)$, y la probabilidad inicial de orden dado el terminal es $e/(a+1)$. Los argumentos del intervalo restante son positivos en la región típica, por $U/V\le\ell^{-\rho}$.

Para cada cociente escalar de masas, Stirling da logaritmo
$$
 O_{\log}\left(\frac UV+\frac{\sqrt{UV}}V+V^{-1/2}\right)
 =O_{\log}(\sqrt{U/V}).
$$
Los términos vienen del cambio de varianza, del término mixto al variar en $O_{\log}(\sqrt U)$ el desplazamiento de orden $O_{\log}(\sqrt V)$, y del resto cúbico. Para el orden, $S=\sum_{k=1}^d e/(z+e+k)$ satisface
$$
 S=\frac{de}{\mu(V-U)}(1+O_{\log}(V^{-1/2})),\qquad
 S\le K\sqrt{U/V}=o(1).
$$
La diferencia a uno del producto es $S(1+O(S))$ por las desigualdades de unión y de Bonferroni, también si $d$ o $e$ es uno. Al dividir por $de/(a+1)$ se obtiene (12). Los estados atípicos se excluyen en las dos leyes. Para la armónica sirve el segundo momento de la densidad. Para los puentes se usan las dos binomiales de parámetros $a,U/V$ y $b,U/V$ y se divide por una probabilidad de orden $\ge1/(a+1)$. Los centros binomiales se desplazan sólo $O_{\log}(U/\sqrt V)$.

**Suma.** En (13), $U_0=w_r\ell^\rho$ y $U_*=V\ell^{-\rho}\ge U_0\ell^\rho$. Para el primer término se pierde $K\sqrt{U_0/V}$. Para $U\le U'\le2U$ el puntaje $Z^{U'}-Z^U$ se calcula en los mismos dos pares y la misma banda. La densidad de los dos prefijos hasta $U'$ difiere de uno en $O_{\log}(\sqrt{U'/V})$ en el evento típico. Al multiplicar por la segunda de (11) a radio menor, el costo es $\le K\ell^{\epsilon'}g\,s_r/\sqrt V$. En los dos complementos atípicos se utiliza la cota polinómica determinista de la regla. Hay $O(\log\ell)$ términos. La comparación final con $U_\infty$ por (11) cuesta $\ell^{\rho/2}$ veces el mismo orden. Así se obtiene (13) con la potencia indicada y uniformemente en los datos de punta admisibles. La banda se mantiene independiente de los prefijos bajo ambas leyes.

## 3. Desintegración al último máximo y retiro de pisos

Repaso la inversión porque no alcanzaría aplicar Gibbs ordinario de dos perfiles si el test retiene relojes de las primeras filas. En la cara izquierda escribo $A_i$ para el libre de las primeras $i$ filas desde cero, $Y_i$ para la cuenta de la fila y
$$
 K_i=\sup_{v\le\cdot}(A_{i-1}(v)-Y_i(v)),\quad
 A_i=Y_i+K_i,\quad R_i=A_{i-1}-K_i .
$$
El proceso $R_i$ registra las expulsiones de letras $i$ en la primera fila de RSK. El máximo corrido y el hecho de que todos los saltos sean unitarios dan
$$
 K_i(z)=\min\left\{K_i(T'),\inf_{u\ge z}(A_i(u)-R_i(u))\right\}.
$$
En efecto $A_i-R_i\ge K_i$ y hay igualdad antes del próximo aumento de $K_i$, o sirve el terminal si no aumenta más. Los $K_i(T')$ se conocen por los terminales de $A_{i-1}$ y de $R_i$. En la inversión, cada salto del mínimo futuro ocurre en un salto de $A_i$ y en él $A_i-R_i$ alcanza exactamente el nuevo nivel de $K_i$. De ahí $A_{i-1}=R_i+K_i$, $Y_i=A_i-K_i$ son cuentas crecientes que reproducen el máximo corrido. Se conservan los terminales.

La única restricción interior sobre la trayectoria superior es el piso $L_{R_{2:f}}(0,\cdot)$, segunda longitud de RSK. Su necesidad se ve al insertar la palabra expulsada. Para suficiencia, si $A_i$ domina el libre de $R_{2:i}$, cada candidato de ínfimo para $R_i(z)+K_i(z)$ domina el libre de $R_{2:i-1}$ hasta $z$ por concatenación con la fila $R_i$. La opción terminal lo domina por la realización original. Se desciende hasta la primera fila, conservando el conjunto de horas de salto a través de las transformaciones de pares. En la cara derecha se invierten filas y tiempo para usar la misma construcción.

El peso de cada palabra etiquetada con sus tiempos ordenados es constante respecto del elemento de volumen de esos tiempos y la medida de conteo en las etiquetas. La biyección a perfiles, expulsiones y terminales es una permutación de tiempos en cada orden admisible, con terminales discretos. Por ello en los datos revelados la distribución de los saltos de las dos primeras líneas libres $A,C$ que se dejaron sin fijar es uniforme en los símplices de tiempos correspondientes, con los pisos correspondientes. Aquí son la línea superior de cada cara. No se ha fijado un tableau de registro adicional.

En la caja reducida con último máximo interior se distingue una caída de $C$ y se integra su tiempo $s$ con $ds$. Entre todas las caídas, la condición de ser la última desde el máximo selecciona exactamente una. No se ponderan las mesetas por su largo. A la izquierda la condición interior es
$$
 A(s)-A((s-u)-)\ \ge\ C((s-u)-)-C(s-)
$$
y a la derecha $C(s)-C(s+u)\ge A(s+u)-A(s)$. La segunda desigualdad débil expresa la desigualdad estricta respecto del máximo porque $C(s)=C(s-)-1$. La condición en el exterior ya se conoce al fijar $\mathcal D_V$. Condicionalmente quedan dos pares independientes de puentes con sus órdenes y pisos, pues las cuentas de cada mitad están fijadas y las restricciones se separan por la caída. Los puentes con puntas fijas se pueden tomar con tasa $\mu$ sin cambio de ley.

Para el primer test de bondad la deriva de la caja reducida puede reemplazarse por $\mu$ porque
$$
 \sqrt V\,|\theta^{-1/2}-\lambda^{-1/2}|
 \le C m^{1/3}r^{2/3}/M.
$$
La regularidad requerida se toma en todo el corredor antes de elegir $s$. Para el segundo test, en los datos con holgura de las cuerdas, los cuatro puentes ordinarios satisfacen los pisos salvo error menor que cualquier potencia por concentración de los tiempos uniformes de cada puente. Las dos probabilidades de orden cuestan como mucho factores polinómicos al dividir. Si $\mathcal P$ es la ley ya condicionada a los órdenes, la variación total al imponer los pisos es $\mathcal P(\text{fallo de algún piso})$ con la convención de supremo en eventos. Así el retiro de pisos se justifica en cada dato bueno, antes de imponer cualquier regularidad adicional en los interiores.

## 4. Congelar **todo** el prefijo y tratar su fallo

### 4.1. Inversión hasta la última fila leída

Sea $l=f-m$ y $J_V=[s-V,s+V]$. En la iteración del mínimo futuro, si no se toma una opción terminal el resultado es
$$
 \inf_{u\ge z}\big[A(u)-L_{R_{l+1:f}}(z,u)\big].
$$
Se suman los incrementos de $R_i$ en los sucesivos intervalos de una partición, de ahí el signo menos. Las opciones terminales dependen sólo de expulsiones y terminales fijados. El mínimo de ambas posibilidades da $A_l(z)$. Para
$$
 G_l(u)=A(u)-\sup_{z\le u}\big[A_l(z)+L_{R_{l+1:f}}(z,u)\big]
$$
se tiene $G_l\ge0$. Si la variación de $A$ respecto de su interpolación por cuerdas a ambos lados de $s$ es $\le B_V$, las diferencias frente a las versiones interpoladas de $A_l$ y $G_l$ son $\le B_V$ y $\le2B_V$ por no expansividad. En el éxito de (F), todo término del ínfimo con $u\in J_V$ supera $A_l(z)$ en más de $2B_V$ para cada $z\le u$. Puede ser suprimido, incluso con extremos laterales. Se conoce entonces $A_l$ en todo el intervalo reducido y se recuperan los relojes hasta $l$ por la inversión exacta. Para los tiempos fuera de ese intervalo ya están revelados.

### 4.2. Último corte para cualquier entrada en la banda

Para un par de cuentas $(A',Y')$ con transformada $(R',B')$ de la recursión, sus libres son iguales en todo subintervalo $(z,x]$. En efecto el primero es
$$
 Y'(x)-A'(z)+\sup_{[z,x]}(A'-Y').
$$
Para el segundo se agrega $K(x)+K(z)$ y se cambia el supremo por el de $A'-Y'-2K$. Con $K$ constante los cambios se cancelan. Si $K$ aumenta, los supremos son respectivamente $K(x)$ y $-K(z)$, usando para el segundo el instante anterior al primer aumento. Vale la misma identidad para cortes laterales.

Para una llegada al final del prefijo en $x$, el mejor peso con cruce de $l$ a $l+1$ en algún instante $\ge z$ es
$$
 \begin{split}
 A_l(z)+L_{A_l,Y_{l+1:f}}(z,x)
 &=A_l(z)+L_{R_{l+1:f},A}(z,x)\\
 &=A(x)+\sup_{z\le u\le x}
      \big[A_l(z)+L_{R_{l+1:f}}(z,u)-A(u)\big].
 \end{split}
$$
La primera línea pasa la cuenta $A_l$ por las filas siguientes usando la identidad de pares. La condición de igualdad con $A(x)$ es la existencia de un $u$ que dé cero dentro del supremo. En el éxito regular de (F) se excluye **toda** la ventana $J_V$ para ese $u$. Para cualquier $x\in J_V$, los $u$ posibles quedan por tanto antes de la ventana y el conjunto de $z$ que admiten tal igualdad es el mismo para todos esos $x$. Su extremo derecho determina el último cruce con su lado. La canónica hasta él es hereditaria. Éste es el punto que se perdería si sólo se conocieran $A_l$ y los relojes.

Se puede evaluar el test en el prefijo reconstruido y definir cero ante datos inválidos. Otra construcción, para un test general, es tomar la condicional del test de prefijo de la **cara reducida** terminado en $s-$, restringiendo la fibra a la regularidad usada en (F) y normalizando por su probabilidad condicional cuando es positiva. En las realizaciones regulares de esa fibra el test tiene un único valor. Ambas construcciones producen un $Y_V$ exterior de módulo $\le1$ que coincide con $Y$ en el evento requerido. En el cálculo de los puentes se conserva sólo $Y_V$, nunca el condicionamiento a la regularidad ni el requisito de que el cruce verdadero caiga en $J_V$.

### 4.3. Fallo y dos cadenas disjuntas en las últimas $m$ filas

El fallo de (F) en regularidad implica $G_l(u)\le6B_V+1$ en algún $u\in J_V$. En el sistema que precede las últimas $m$ filas por dos copias de la cuenta $A_l$, se lee primero la copia de etiqueta más alta y después la inferior en cada hora duplicada. Una cadena no toma ambas. El perfil libre tras las dos copias coincide con $A_l$, así que la primera longitud al final de las $f$ filas representadas es $A(u)$. En la palabra expulsada a la segunda fila del tableau, a cada salto de $A_l$ se agrega una letra de la copia alta, expulsada al leer la baja. Si la primera letra del par expulsó otra de las filas posteriores, ésta precede a la de la copia alta en orden decreciente. En particular el libre de la palabra expulsada no puede sumar esos dos saltos simultáneos. Es exactamente
$$
 \sup_{z\le u}(A_l(z)+L_{R_{l+1:f}}(z,u))=A(u)-G_l(u).
$$
Por Greene las dos cadenas disjuntas tienen suma $2A(u)-G_l(u)$. Se sustituye por separado la porción de cada una en las copias por un prefijo real entre las primeras $l$ filas, sin pérdida de peso. Pueden compartir marcas allí. Siguen disjuntas en las $m$ filas siguientes. En ambas se pega el mismo sufijo desde $u$, respetando los lados. El precio añadido en cada una es $\max(A+C)-A(u)-C(u)\le K\sqrt V$ por (MC3) y la cancelación en las dos caras. No han intervenido los relojes de la banda retirada.

Como control finito, enumeré palabras de siete posiciones para $f=3,4$ permitiendo una letra vacía además de las filas. Usé $f/2\le l<f$ entero. Calculé $A_i$ por la recursión libre y las palabras expulsadas mediante $R_i=A_{i-1}-A_i+Y_i$. Inserté por RSK los pares decrecientes y las filas posteriores. Las 1 208 438 comprobaciones de primeras dos longitudes en subprefijos coincidieron. Para las ventanas de cortes $[2,5]$, $[1,6]$, $[3,6]$ agrupé por terminales, expulsiones y perfil superior fuera del interior. En las palabras con $G_l>0$ en toda la ventana, comparé los relojes hasta $l$ y las etiquetas horizontales mínimas por programación dinámica hasta el último cruce de $l$, para todas las salidas en la ventana. Hubo 286 486 salidas en 48 913 fibras, 11 488 de ellas con más de un perfil superior interior. No encontré discrepancias. Son comprobaciones de las identidades finitas, sin uso para la tasa asintótica.

## 5. Tests malos, conservación del test local en (15) y selección

### 5.1. Marginal

El fallo de separación de los pisos implica una brecha de alguna cara $\le K\sqrt V$ en $s$ por (MC3) para las primeras dos líneas. El uso de $s-$ o $s$ cambia una unidad a lo sumo. Se redondea el centro a una malla de paso $V$ en el corredor de longitud $K w_M$. Por (MC3) la brecha en el punto redondeado sigue siendo $\le K'\sqrt V$. La repulsión cúbica a una punta determinista cuesta en total
$$
 K(w_M/V)(\sqrt V/s_M)^3=K\sqrt V/s_M .
$$
Se usa la ley original, sin condicionar a haber elegido el máximo. En el fallo de (F), por §4.3 las dos cadenas tienen déficit $\le b_V=K\sqrt V$ y son disjuntas en marcas en el tercio central de las últimas $m$ filas. Cada duración en esa banda es comparable con $m\ell$ por [08, (2)], ya que $b_V/s_m\le K\ell^{-\rho/2}$. Por [08, §3] se separan en una malla de $O_{\log}(1)$ cortes. En uno de ellos alguna está al menos a la mitad de esa separación de la canónica reducida. Por [08, (4)] se paga $K b_V/s_m$. Esto acredita (14) con el fallo de puntas y de espacio absorbido.

### 5.2. Intersección con el retorno

Para la brecha pequeña en $s$ se usa [08, (4)] en $f$ a la escala de §1.4. Se cobra el indicador de brecha en la cara conservada. La aparición de $s$ en el test es admisible porque es el cruce canónico extremo de ese corte. En la imagen del movimiento de puente, el máximo sube exactamente en el desplazamiento, ningún cruce nuevo se vuelve óptimo y el último anterior permanece. Si se cobran las líneas de $A$ se mueve $C$ y viceversa. Se fija el umbral de la brecha antes de quitar regularidad y se cobra sólo esa brecha, cuya media se acaba de acotar. Resulta $K(s_r/\sqrt a)(\sqrt V/s_M)$.

Para la disjunción, sea $\eta$ fija positiva, menor que $1/100$ y suficientemente pequeña para que haya $\eta m$ filas libres a ambos lados de $f$. En una rival del retorno se buscan las dos anclas comunes de [12, §4], a ambos lados de $f$. Si alguna falta en el radio $\eta m$, en el lado correspondiente el bloque entre distancias $\eta m/3$ y $2\eta m/3$ está libre de marcas comunes. La rival tiene déficit $u=K s_r$ y $u/s_m\le K\ell^{-\gamma'/3}$. En ese bloque la separación y anticoncentración, con la canónica y sólo esa rival, dan $K s_r/s_m$.

Si ambas anclas están cerca, se define el siguiente test $W$ sin referencia a la rival elegida. Entre una marca canónica de las $\eta m$ filas hasta $f$ y una de las $\eta m$ siguientes, se permite sustituir el tramo manteniendo ambas anclas. Se pide pérdida respecto del tramo canónico a lo sumo $u$ y un corte temporal en $f$ a distancia $\ge a$ del último cruce canónico. Si no hay tales marcas, se fija cero. Con una ancla a la derecha, la primera marca canónica después de $f$ queda dentro de ese mismo radio. Su tiempo con el lado inmediatamente anterior es $s$, pues en el libre siempre se puede postergar el cruce hasta esa primera marca. La pérdida, calculada entre las dos anclas incluyendo o excluyendo ambas consistentemente, sólo lee marcas de la vecindad. La rival de retorno proporciona la sustitución necesaria, ya que el déficit del tramo entre anclas no supera el global. Recíprocamente cada éxito de $W$ se extiende con la canónica a un retorno válido. Por tanto $\mathbb EW\le\Pr(\mathcal R(a))$.

En cada corte $f'$ de la malla del tercio de las $m$ filas, las anclas, la marca que identifica $s$ y el tramo sustituido están en filas estrictamente mayores que $f'$. El test $W$ usa sólo el sufijo canónico y los relojes de esa cara. Se **mueve el prefijo** de $f'$ en [08, (4)]. Se preservan el cruce extremo en $f'$ y la canónica de la cara restante desde él por herencia, en particular la primera marca después de $f$. No se requiere conservar el test de (F), la condición de tamaño de las listas ni ningún dato del otro lado. El cobro da
$$
 K\,\frac{\sqrt V}{s_m}\,\mathbb E W
 \le K'\frac{\sqrt V}{s_m}\frac{s_r}{\sqrt a}+O_A(\ell^{-A}).
$$
Con los dos casos anteriores se obtiene (15). No se ha aplicado (8) condicionalmente a una disjunción ni a los datos del puente.

### 5.3. Selector

Las revelaciones satisfacen $\mathcal D_W\subset\mathcal D_V$ para $W\ge V$, pues sólo se reduce la porción exterior de los perfiles y se conservan los terminales, expulsiones, valores centrales y el tiempo marcado. La falta de espacio para el mayor radio se puede descartar por separado. La elección del mayor radio bueno es por tanto legible en la sigma álgebra del elegido. La lista tiene longitud acotada para $\rho$ fijo y es no vacía porque $4\rho<2\gamma'/3$. Si no hay radio bueno, (14) a $V_{\min}$ da $K\ell^{3\rho/2}s_r/s_m$, que multiplica $\ell^{\epsilon'}g$ al usar (9) y el tope de $|z|$.

A un radio elegido $V$, con $a=U_*/2=V\ell^{-\rho}/2$, fuera de las excepciones la sustitución de [12, §5] es exacta cuando $|x-s|<a$. En efecto $|x-y|\le R=o(a)$, los cortes y sus lados se conservan al truncar y la salida del prefijo pertenece a $J_V$. Fuera de ese caso se cobra en módulo
$$
 {\bf1}_{\mathcal R(a)}\big(|Z|+|Z^{U_*}|+2|z|\big),
$$
con el indicador adicional de $\mathcal B_W$ si $W$ es el siguiente radio. Estos indicadores son de las caras. Como $a\ge w_r\ell^\rho$ para $\ell$ grande, se puede aplicar (9) con (8) en la escala mayor y con (15) en las restantes. Allí $W\le V\ell^\rho$ da $\sqrt{W/a}\le\sqrt2\,\ell^\rho$, y en la mayor $s_r/\sqrt a=\sqrt2\,\ell^\rho s_r/s_m$.

En el término sustituido se condiciona sólo a $\mathcal D_V$. El factor $I_VY_V$ queda fijo y los pisos se pueden retirar por §3. Los datos de punta son admisibles. Al trasladar $s$ a cero, la banda conserva su ley y la regla de puntaje no cambia. Por (13) se paga $C_{\epsilon',\rho}\ell^{\epsilon'+\rho/2}g(s_r/\sqrt V)\mathbb E I_V$ más las excepciones. En la escala máxima $\sqrt V=s_m\ell^{-\rho/2}$. En las otras $\mathbb E I_V\le\Pr(\mathcal B_W)\le K\sqrt W/s_m+O_A(\ell^{-A})$. La pérdida adicional es a lo sumo $\ell^{\rho/2}$ salvo logaritmos. Se eligen $\rho,\epsilon'$ de forma que $\epsilon'+3\rho/2<\epsilon$ y se absorben las excepciones por los rangos polinómicos de $g,s_m,s_r$. Esto prueba (2) también con cada traslado fijo permitido, sin emplear ningún módulo del centro. Para (1) bastan (9) y (11).

## 6. Cambio de pendiente y orden de cuantificadores

Para una precisión prefijada $A$, la comparación de dos traslados a la misma $\lambda$ se obtiene en una caja auxiliar de altura $\lceil\ell^B\rceil$ y $m$ una fracción pequeña de esa altura, con la banda centrada. El puntaje físico de la raíz es el mismo. Se aplica (2) con $Y=1$ a cada traslado. Si $g\le\ell^b$ y $r\le\ell^p$, basta $B>p+3(b+A+3)$, aumentado si hace falta. Se fija un grado $N>1+2B/3$ para $U_\infty=\ell^N$. Hay que conservar $R$ y los parámetros de la regla originales. La localización para esa nueva caja sigue teniendo error $O_A(\sqrt\Lambda w_r)$ más una constante por $w_r$ con constantes dependientes de $B$, absorbido por el mismo $R$. Las celdas de (G) sólo cambian por traslaciones y por la condición de ancho de (5) en la propia banda.

Para $\Delta=|\lambda-\lambda'|/\ell$ menor que $r^{-1/3}$ se usa el mismo traslado en las dos referencias. El cociente en una ventana de radio $U$ está dado por
$$
 \mathcal H_U=\exp[-4(\mu'-\mu)U](\mu'/\mu)^{N_U}.
$$
Las dos densidades armónicas se cancelan exactamente. La banda sigue siendo independiente y tiene la misma ley. En $|N_U-4\mu U|\le K\sqrt U$, el logaritmo del cociente tiene módulo $\le K'\sqrt U\,|\mu'-\mu|+C U|\mu'-\mu|^2$. En la rama $\sqrt{U/\ell}\Delta\le\ell^{-\delta}$, el mismo evento ampliado tiene probabilidad de fallo de potencia arbitraria en ambas leyes, y $|\mathcal H_U-1|\le K''\sqrt{U/\ell}\Delta$. Al multiplicar por el puntaje inicial o la diferencia de puntajes y tomar la esperanza se usa (11) en la ley de partida. Los dos complementos se descuentan en su propia ley, sin pedir una cota uniforme del cociente allí. En la otra rama la suma de las dos medias absolutas se multiplica por el factor mayor que uno $\ell^\delta\sqrt{U/\ell}\Delta$. Cada incremento cuesta $\lesssim_{\epsilon',\delta}\ell^{\epsilon'+\delta}g r^{1/3}\Delta$ más un error arbitrario. Para separaciones de pendiente mayores basta (1).

El paso que determina el grado $N$ es la comparación de los dos traslados, **antes** del cociente de tasas. No se debe usar (11) para reemplazar un horizonte polinómico previamente fijado por otro mayor con error de todas las potencias a la vez. Esa cota sólo da $C_\epsilon\ell^\epsilon g\,s_r/\sqrt{U_{\rm menor}}$. La salvedad explícita de [12, §1] permite el grado requerido para cada $A$.

En [10, (7)] con $r=\lceil\ell^{3/2}\rceil$, $g=q_r\ell^{-5/6}$, resulta $\ell|z_r|/r\lesssim_\epsilon\ell^{-5/6+\epsilon}$. El módulo de $\ell z_r/r$ se acota por $C_\epsilon\ell^{-1/3+\epsilon}\Delta+O_A(\ell^{1-A}/r)$. Con $A\ge1$ se satisface [10, (V)] para $\xi=1$, y la positividad asintótica de $v_1$ sigue de $\kappa>0$. Tomando $m=\lceil\ell^2\rceil$ en cajas con $f\ge2m$ y los márgenes requeridos, $s_r/s_m\asymp\ell^{-1/6}$ y el precio es $C_\epsilon\ell^\epsilon q_r/\ell$ por bloque. Para bloques más cercanos al borde no se ha probado esta última afirmación con ese $m$. Tampoco se ha deducido de (16) por sí sola una comparación física mejor que la de [06].

## 7. Alternativa para un único centro y un módulo sin residuo

Ésta es una variante de la prueba de (3). Usa (2) ya demostrado con **cualquier traslado admitido** y (11), sin caja auxiliar ni cambio de horizonte. Sea $d=\ell r^{-1/3}$, con un factor fijo menor si se requiere por $C_1$. En una malla $\lambda_j$ de paso $d$ en el compacto ampliado, fijamos una vez el traslado $\lambda_j$ para todas las pendientes a distancia $\le d$ de él. En cada uno de esos intervalos definimos
$$
 z_j(\lambda)=z_{r,\lambda_j}(\lambda).
$$
Se toma el mismo horizonte polinómico $\ell^N$ mayor que los radios físicos requeridos. Para $\lambda\in[\lambda_j,\lambda_{j+1}]$ se usa
$$
 \bar z_r(\lambda)=(1-t)z_j(\lambda)+t z_{j+1}(\lambda),
 \qquad t=(\lambda-\lambda_j)/d.                                  \tag{A}
$$
Por convexidad (1) y (2) se conservan para $\bar z_r$. El traslado no forma parte del test $Y$ ni del puntaje físico.

Para ver el módulo directamente, con el traslado fijado la dependencia en $\lambda$ de la media viene sólo de la tasa $\mu$. Un funcional acotado $F$ de los dos prefijos hasta $U$ y de la banda, independiente de $\mu$ como regla, satisface
$$
 \partial_\mu\mathbb E_\mu F
   =\mathbb E_\mu\big[F(N_U/\mu-4U)\big].
$$
La identidad se sigue del cociente exacto de §6. Se puede derivar bajo la integral a cada $\ell,U$ fijos por los momentos exponenciales de $N_U$. En la región típica el factor entre paréntesis es $\le K\sqrt U$ en módulo. Fuera se aplica Cauchy–Schwarz, la cola de $N_U$, el tope polinómico de $F$ y el grado fijo de $U_\infty$. Para el primer término $F=Z^{w_r}$, la primera cota de (11) da costo de derivada $K\ell^{\epsilon'}g\,s_r$. Para $F=Z^{U'}-Z^U$, $U\le U'\le2U$, se aplica la fórmula hasta $U'$ y la segunda de (11), con el mismo costo. Los errores de los complementos se absorben dentro de esta **cota de derivada**, pues $g$ está acotado inferiormente por una potencia. Sumando y usando $|\mu'(\lambda)|\lesssim\ell^{-3/2}$ resulta
$$
 |z_j'(\lambda)|\le C_\epsilon\ell^\epsilon g\,r^{1/3}/\ell .
$$
La contribución de derivar los pesos de (A) es a lo sumo $(|z_j|+|z_{j+1}|)/d$, del mismo orden. Los valores de los intervalos consecutivos coinciden en el nudo, así que la cota se integra sobre todo el compacto. Con (1),
$$
 |\bar z_r(\lambda)-\bar z_r(\lambda')|
 \le C_\epsilon\ell^\epsilon g
       \min(1,r^{1/3}|\lambda-\lambda'|/\ell).                      \tag{B}
$$
En (16) se puede usar $\bar z_r$ si se adopta esta variante. La regla de evaluación del puntaje no se modifica. Se ha cambiado la definición del centro respecto de la elección diagonal literal de [12, §3].

## 8. Obstrucción a pedir todas las potencias con el centro diagonal de horizonte polinómico fijo

Este apartado sólo se refiere a una lectura más fuerte que la salvedad de [12, §1]. Exhibo un puntaje admitido por (G) para el cual el centro diagonal literal, con el mismo grado finito $N$ para todo $A$, tiene un salto de tamaño al menos una potencia inversa. El ejemplo no afecta al módulo con $N=N(A)$, a (A)–(B), ni prueba que el puntaje concreto de [10] tenga tal salto.

Tomemos $r=\lceil\ell\rceil$, $H=9r$, $U=U_\infty=\ell^N$ con $N\ge4$ fijo y
$$
 Z(B;x,z)={\bf1}_{\{z-x=H\ell\}} .
$$
Se usan las coordenadas temporales de los cortes, olvidando sólo sus lados. La regla es invariante por traslación, independiente de $\lambda$ y satisface (G) con $g=1$. Para $\lambda=\ell$ afirmo que bajo la referencia de [12, §3] ambos cruces elegidos tienen coordenada $U$ en las variables $x,y$ de (4) con probabilidad $\ge\ell^{-C_N}$. Esto da $Z=1$. En cambio, para $\lambda'=\ell+\exp(-\ell)$ se necesita $y-x=-H\exp(-\ell)$, distinto de las dos fronteras oblicuas. En el interior de la tira oblicua el par más tardío sólo puede tener coordenadas de los bordes del cuadrado o de horas de salto de los perfiles o de la banda en sus respectivas coordenadas. Se incluye cero por la caída marcada. De otro modo se podría incrementar la coordenada sin cambiar el peso. Las horas distintas reales tienen densidad conjunta, pues a horizonte finito las dos parejas son absolutamente continuas respecto de relojes ordinarios. Una misma marca de $B$ usada como frontera en ambas coordenadas daría duración cero. Las únicas diferencias entre coordenadas deterministas de borde y cero están en $\{0,\pm U,\pm2U\}$. Por tanto $Z=0$ casi seguramente a esa $\lambda'$. Con la afirmación de probabilidad anterior, tomar $A>C_N+1$ refuta (3) con ese mismo $N$.

### 8.1. Oscilaciones de la banda con momentos sin pérdida de logaritmos

Para probar la afirmación, fijamos $\lambda=\ell$, $V_0=H\ell$, $\mu=1+\ell^{-1/2}$ y
$$
 F(x,y)=L_B(x,y+V_0),\qquad D(x,y)=F(x,y)-\mu(y-x),\qquad
 g_0=V_0+2\sqrt{H V_0}.
$$
Se incluyen los límites laterales y se restringen los pares a $|x-y|\le R$. En una caja de variación de ambos tiempos de radio $1\le d\le w_r$ en torno a $(t,t)$, el supremo de $|D(x,y)-F(t,t)|$ tiene norma $L^p$ a lo sumo $C_p\sqrt d$ para todo $p$ fijo. Se puede usar asimismo una caja en torno a $(x_0,y_0)$ con duración central comparable con $H\ell$, centrando los incrementos por la derivada de la forma en esa duración.

Doy la justificación de la uniformidad en $d$. Por la cuadrangular escalar, variaciones en una coordenada a la otra fija están encerradas entre las variaciones desde los extremos de la otra ventana. Tras inversión si es preciso, bastan así módulos de una línea de origen fijo a tiempos de distancia $O(w_H)$ de su tiempo característico. Para el argumento de [R, (MF2)], en cada intervalo diádico de nivel $j$ de la ventana, longitud $a\asymp d2^{-j}$, se duplica hasta orden $w_H$ usando parámetro de cola
$$
 h_{j,k}=C(T_0+1+j+k)
$$
en la duplicación $k\ge0$. Tomamos $1\le T_0\le A_0\log\ell$, con $A_0$ fijo tan grande como requiera el momento. La cola binomial en la primera mitad y la de punta en el último intervalo cuestan en conjunto $C'e^{-cT_0}$ tras sumar los $2^j$ intervalos y todas las duplicaciones con $C$ grande. Para las raíces de las pendientes la suma de errores de las duplicaciones es $\lesssim\sqrt{(T_0+1+j)/a}$ por suma geométrica con pesos $\sqrt{1+k}$. El error en la secante gruesa es $\lesssim(T_0+1+j+\log_+(w_H/a))/s_H$. Al volver a la cuenta en el intervalo de largo $a\gtrsim1$, el error combinado es
$$
 \lesssim \sqrt a\,(T_0+1+j).
$$
Aquí $\sqrt{a/w_H}\log_+(w_H/a)$ es acotado y todos los parámetros de cola son $o(s_H)$. La suma a lo largo de una rama es $\lesssim\sqrt d\,(T_0+1)$, con el resto de longitud $\le1$ por monotonía. Se integra la cola hasta $A_0\log\ell$ y se paga el resto por momentos polinómicos del total de marcas de la caja local. Esto prueba la afirmación de momentos.

Para cajas de radio $w_r$ con desplazamiento central $b=y_0-x_0$ que toquen la tira, se tiene $|b|\le R+2w_r=o(V_0)$. La diferencia entre la forma central y su tangente en $V_0$ es $\le-c s_r(b/w_r)^2$, y cambiar la derivada en una variación de $O(w_r)$ cuesta $\le C s_r|b|/w_r$. El segundo término se absorbe por el primero y $C's_r$. Con la cola escalar en el centro y los momentos locales se obtiene
$$
 \left\|\sup_{\rm caja}(D(x,y)-g_0)_+\right\|_p\le C_p s_r .         \tag{C}
$$
Para $d>w_r$, tómense $x,y$ en la unión de los entornos de radio $d$ de $0$ y $U$ dentro de $[-U,U]$. Hay $O((1+d/w_r)^2)$ cajas que considerar. Por (C) con $p=8$ la norma $L^2$ del máximo positivo es $\lesssim s_r(1+d/w_r)^{1/4}\lesssim\sqrt d$. Así se evitan potencias de $\log\ell$ en los costos por escala.

### 8.2. Un evento de la banda de probabilidad uniforme

Elegimos un número $d_0$ grande fijo y $d_j=2^j d_0$ hasta el primer índice $J_*$ con $d_{J_*}\ge U$. Para $d_j\le w_r$, sea $L_j$ el mayor de los dos módulos de la primera parte de §8.1 alrededor de $0$ y $U$, dividido por $\sqrt{d_j}$. En esas escalas los puntos de un par en la tira no pueden estar cerca de extremos distintos. Para $d_j>w_r$ tomamos la suma del máximo positivo de la última parte de §8.1 y $|F(U,U)-g_0|$, dividida por $\sqrt{d_j}$. Se tiene $\mathbb E L_j^2\le C$ uniformemente. Si $F(U,U)\ge F(0,0)$, para todo par en la tira con
$$
 \max\{d(x),d(y)\}\le d_j,\qquad d(t)=\min(|t|,|U-t|),
$$
vale $D(x,y)-F(U,U)\le L_j\sqrt{d_j}$.

Los dos libres $F(U,U)$ y $F(0,0)$ son independientes por separación temporal. Por (3.1) y la no degeneración de su límite hay constantes $c_*,p_*>0$ tales que la probabilidad de $F(U,U)-F(0,0)\ge c_*s_r$ es $\ge p_*$ para $\ell$ grande. Se puede pedir además
$$
 \sum_{j=0}^{J_*}L_j^2\le C_*(J_*+1),\qquad
 L_j\le 10^{-7}\sqrt{d_j}\quad(0\le j\le J_*),
 \qquad B\text{ sin marcas en }[U-\ell^{-3},U].
$$
El último requisito se refiere a todas las filas de $B$. Elegimos $C_*$ grande para el primer fallo por Markov, y después $d_0$ grande para la suma de los segundos fallos, a lo sumo $C10^{14}\sum_j d_j^{-1}$. El último cuesta $O(H\ell^{-3})$. Queda probabilidad $\ge p_*/2$. En lo que sigue se fija cualquier banda de ese evento.

### 8.3. Los cuatro relojes pueden favorecer el vértice con costo de potencia

En los perfiles de (10) escribamos
$$
 a(t)=A(t)-\mu t,\qquad c(t)=C(t)+\mu t.
$$
Construiré un evento en los cuatro relojes ordinarios de probabilidad $\ge\ell^{-C_N}$ que cumple los dos órdenes armónicos. Exigimos en el extremo positivo
$$
 P^+(U)=Q^+(U)=k=\lfloor\mu U\rfloor .
$$
Así $a(U),c(U)\in[-1,0]$ y suman $-1$. Para $0\le t\le U$, desde cero se quiere que $P^+$ vaya por encima de la recta de pendiente $\mu$ y $Q^+$ por debajo. Desde $U$ hacia atrás se quieren **los incrementos de $Q^+$ por encima y los de $P^+$ por debajo**. En efecto para $u\ge0$,
$$
 \begin{split}
 a(U-u)&=a(U)-[Q^+(U)-Q^+(U-u)-\mu u],\\
 c(U-u)&=c(U)+[P^+(U)-P^+(U-u)-\mu u].
 \end{split}
$$
En el semieje negativo desde cero se quiere $P^-$ por encima y $Q^-$ por debajo. En estas tres lecturas llamemos alto y bajo a los procesos que se acaban de especificar. La desviación deseada es el exceso sobre $\mu u$ en el alto y el defecto frente a $\mu u$ en el bajo.

Sea $J$ el último índice con $d_J\le U/4$, de modo que $U/8<d_J\le U/4$ y $J_*\le J+3$. Primero se usan tres segmentos independientes de largo $d_J$, desde los dos extremos del semieje positivo y desde cero en el negativo. En cada uno, en $[0,d_0]$ se piden $\lfloor 3\mu d_0/2\rfloor$ saltos del alto en $[0,\ell^{-3}]$ y ningún otro salto de los dos procesos hasta $d_0$. El costo es al menos $\ell^{-C(d_0)}$ por ser $d_0$ fijo. En los nudos siguientes $d_j$, $1\le j\le J$, se pide que las dos desviaciones deseadas estén a distancia $\le\sqrt{d_j}$ del objetivo
$$
 b_j=200(1+L_j+L_{j+1})\sqrt{d_j}\quad (j<J),\qquad
 b_J=200\big(1+\max_{J\le i\le J_*}L_i\big)\sqrt{d_J}.
$$
Por las cotas de §8.2 y tomando $d_0$ suficientemente grande, $b_j\le d_j/20$. En cada intervalo entre nudos se pide además que las trayectorias se aparten de sus cuerdas reales en a lo sumo diez veces la raíz de la longitud.

Verifico el costo sin pagar un factor de orden $d_j^{-1/2}$ por cada intervalo. Dado el comienzo permitido de $[d_j,d_{j+1}]$, hay $\gtrsim\sqrt{d_j}$ totales enteros admisibles para el incremento de cada reloj. Son comparables con $d_j$, incluso en el primer intervalo donde las desviaciones iniciales son $\mu d_0/2+O(1)$ en el alto y $\mu d_0$ en el bajo. Para $j\ge1$, se apartan de la media en $\le C(\sqrt{d_j}+b_j+b_{j+1})$. Por Stirling, en totales comparables con la media $v$, la masa de Poisson en $k'$ está acotada por abajo por
$$
 c v^{-1/2}\exp[-C(k'-v)^2/v].
$$
Sumando los totales, el costo por reloj es $\ge c\exp[-C(1+(b_j^2+b_{j+1}^2)/d_j)]$ para $j\ge1$. Para el primer intervalo basta una constante positiva que puede depender de $d_0$. Condicionados los totales, el requisito de las cuerdas tiene probabilidad acotada por abajo por una constante por la concentración de las uniformes ordenadas de [M, (E10)]. Los incrementos que intervienen tienen media $\mu$ por unidad de tiempo y los totales permitidos son $\le5$ veces la longitud para $\ell$ grande. Si se consideran límites laterales, una unidad de holgura basta, o se pide en la prueba ocho veces la raíz en lugar de diez.

Quedan los dos segmentos centrales positivos entre $d_J$ y $U-d_J$, uno por reloj. Se fija **un** total en cada uno para llegar al terminal $k$ teniendo en cuenta los incrementos ya exigidos desde ambos extremos. Difiere de la media en $O(b_J+\sqrt{d_J})$, pues los incrementos del mismo reloj fueron altos desde un extremo y bajos desde el otro. La longitud está entre $2d_J$ y $6d_J$. El precio por total es $\ge c U^{-1/2}\exp[-C(1+b_J^2/d_J)]$. En el negativo se completa desde $d_J$ hasta $U$ con desviación final $b_J$ redondeada al entero de cuenta más próximo, al mismo precio salvo constantes. Se vuelven a pedir las cuerdas en estos cuatro tramos. Con
$$
 \sum_{j=1}^J b_j^2/d_j\le C(1+J_*+\sum_i L_i^2)=O(\log U)
$$
el producto de los costos es $\ge\ell^{-C_N}$. No se hizo una multiplicación condicionada a los totales finales desde el inicio. Se prescribieron primero los segmentos disjuntos de los extremos y después los cuatro incrementos de unión.

En las tres lecturas y para cada distancia $d_j\le u\le d_{j+1}$, $0\le j<J$, las desviaciones con el signo deseado superan $4+L_{j+1}\sqrt{d_{j+1}}$ por interpolación de ambos valores de nudo, descontando $10\sqrt{d_j}$ y la tolerancia en las puntas. En el primer nudo vale porque $L_1\le10^{-7}\sqrt{2d_0}$. En los segmentos restantes la cota es $4+\max_{J\le i\le J_*} L_i\sqrt{d_{J_*}}$, pues $d_{J_*}\le8d_J$ y la longitud es a lo sumo $7d_J$. Las cotas se trasladan a cotas **negativas** de $a(t),c(t)$ a esas distancias de los extremos. En los segmentos de largo $d_0$ se tiene siempre $a(t),c(t)\le1$, pues el alto recibe todos sus saltos en la primera longitud $\ell^{-3}$ y el bajo no recibe ninguno. El orden débil en cada semieje se cumple en esos segmentos por construcción y la igualdad final de los totales positivos, y en el resto por las desviaciones con signo. Las densidades armónicas son por tanto al menos uno sobre el evento. El mismo precio de potencia es válido en la ley transformada.

### 8.4. Comprobación de que gana el vértice

El peso en $(x,y)$ es $a(x)+c(y)+D(x,y)$ y en $(U,U)$ es $F(U,U)-1$. Si $\max(d(x),d(y))\ge d_0$, la desviación negativa en la coordenada más alejada de los extremos domina la cota de oscilación de §8.2 con margen de cuatro. La otra desviación es a lo sumo uno. Si ambas distancias son menores que $d_0$, los dos puntos deben estar próximos al mismo extremo puesto que $R=o(U)$. Cerca de cero se usa
$$
 F(0,0)+L_0\sqrt{d_0}+2<F(U,U)-1
$$
para $\ell$ grande por la ventaja $c_*s_r$. Cerca de $U$, $C(y)=C(U)$ porque el reloj bajo desde la derecha no saltó. Si $x\ge U-\ell^{-3}$, la banda carece de marcas en el intervalo de extensión a la izquierda y $F(x,y)\le F(U,U)$ por monotonía en la salida. Si $x<U-\ell^{-3}$,
$$
 F(x,y)-F(U,U)\le F(U-d_0,U)-F(U,U)
 \le\mu d_0+L_0\sqrt{d_0}<\lfloor3\mu d_0/2\rfloor=A(U)-A(x).
$$
Así el vértice alcanza el máximo y es el seleccionado por ser el más tardío en ambas coordenadas. Los casos en las fronteras de intervalos deterministas sin salto dan el mismo resultado con ambos límites laterales. Integrando la probabilidad condicional de §8.3 sobre el evento de banda de §8.2 queda la afirmación y la obstrucción anunciada.

**Conclusión de la revisión.** El resultado de decorrelación y el módulo necesario para [10, (V)] se sostienen con la elección de grado por precisión de [12]. Para un único centro definido antes de toda elección de precisión, la alternativa de §7 evita la obstrucción del ejemplo. Las pruebas adicionales de §§7–8 se presentan separadas para su revisión independiente. La identificación del siguiente término de la forma física y la amplificación del promedio de los bloques quedan fuera de este dictamen.
