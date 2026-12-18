# Revisión de la estimación de tres brazos

**13 de diciembre de 2026.** Revisé [revisión de 02, §§7–9](revision_02.md) y los usos en [02, §§1–4](02_induccion_cajas.md). Las versiones tienen SHA256 que empiezan por `8e4e9ed447fc` y `c96ff8c78338`, respectivamente. Las claves son las de [MAPA_EJE](../MAPA_EJE.md). La ley en toda caja determinista es la de relojes independientes de Poisson de tasa uno. En los usos de [02] las dimensiones de la ventana son a lo sumo $\ell^P$, con $P$ fijo, y $\lambda/\ell$ queda en un compacto fijo de $(0,\infty)$.

**Dictamen.** El contraejemplo de [revisión de 02, §7] es válido y su brecha ordenada mínima es exactamente $N$. La primera implicación falsa está en [T, §4, «Paso a una franja fija del paisaje»]. La disjunción en marcas permite ordenar el peso triple, pero la suma de los tres óptimos escalares puede aumentar. Para [02] basta desde el principio la versión de brazos sin encuentro geométrico. En ese caso se conserva el orden de las tres conexiones en cada subfranja. La prueba de [revisión de 02, §§7.1–9] resiste la revisión para el rango de [02], incorporando las precisiones de §§1–4 de este dictamen. Da la potencia $1.01$ con los insumos explícitos de las tres primeras líneas, suficientes para ambos usos de (C). No verifica todos los exponentes de [T, (B)].

[M, (E4)] por sí solo no proporciona esa entrada. [T, §1] enuncia la convergencia de rango fijo y cita a DNV, pero no reproduce el texto externo ni la normalización determinantal completa. No consulté originales externos. Para evitar esa dependencia doy en §§5–8 una **prueba auxiliar nueva a tamaño finito** por el núcleo de Charlier. La nueva prueba necesita revisión independiente, especialmente en el núcleo a varios tiempos, las cotas de diferencias finitas y el paso de las correlaciones a la malla. No he auditado aquí (I), la inducción completa de [02] ni la transferencia al campo.

## 1. Qué falla al ordenar. Brecha exacta en cinco bloques

Se interpretan entradas y salidas como índices de prefijo, con intervalos de tiempo $(x,y]$. En $A=2^N,B=3^N,C=1^N,D=2^N,E=1^N$, sea $0\le x\le 2N$, $3N\le y\le5N$, $a=(N-x)_+$ y $d=\min(N,y-3N)$. El libre es
$$
 L(x,y)=N+\max(a,d).
$$
Si $a>0$ está todo $B$. Siempre está todo $C$ y el número de letras disponibles de $E$ es $\le d$. Las combinaciones posibles son subconjuntos de $AB,AD,CD,CE$. Las cadenas $AD,B,CE$ de entradas $(0,N,2N)$ y salidas $(4N,3N,5N)$ logran las tres cotas y son disjuntas en marcas. El déficit cruzado es cero.

Para entradas y salidas ambas no decrecientes, $a_i$ decrece y $d_i$ crece en sentido débil. Comparo la suma de libres con el total de letras que pueden usar las tres cadenas disjuntas.

* Si no se usa $E$, el total es $\le2N+a_1+d_3$ y la suma de libres es $\ge3N+a_1+d_3$.
* Si se usa $E$ y $d_2=N$, también $d_3=N$. El total es $\le4N+a_1$ y la suma de libres es $\ge5N+a_1$.
* Si se usa $E$ y $d_2<N$, sólo lo usa la tercera cadena. Ésta no puede usar $D$. El total es $\le3N+a_1+d_2$ y la suma de libres es $\ge4N+a_1+d_2$.

Se alcanza déficit $N$ con $AB,C,D$, entradas $(0,2N,2N)$ y salidas $(3N,3N,4N)$. Las ventanas físicas se pueden tomar con $A,B$ en la inicial, $C$ estrictamente entre ambas y $D,E$ en la final, sin otras marcas, en cualquier número finito de filas $\ge3$. Este evento tiene probabilidad positiva. Permitir los dos límites laterales entre las letras conserva los mismos índices de prefijo. La falla es de inclusión determinista y no desmiente por sí sola la cota de probabilidad.

## 2. Dónde basta la disjunción geométrica

En [T, §5, (RG1)] se puede **reducir** cada suceso de fallo a la existencia en la banda de tres caminos óptimos sin encuentros geométricos. Esto requiere mantener la definición de encuentro en vértices, también en segmentos verticales gratuitos. En la rejilla se pueden intercalar columnas vacías y representar una marca por su arista dirigida para contarla una sola vez.

Fijadas las dos piezas de la malla, se eligen los dos flancos canónicos extremos. Para el segundo signo de [02, (C)] se optimizan libremente los dos bordes de la testigo conservando sus cortes interiores. Para el primero, en [34, (TRm)], la testigo es ya la canónica. Si en un borde no hay encuentro con ninguno de los flancos, la testigo permanece entre ellos por planaridad y los flancos no pueden encontrarse allí, pues habrían forzado un encuentro con la testigo. En cada fila los intervalos horizontales de las tres restricciones quedan separados en el mismo orden. Los tres órdenes de entrada, de salida y de todos los cortes intermedios coinciden. En particular, se puede usar el ínfimo de [T, §4] sobre extremos ordenados en cada subfranja **sin reordenar los emparejamientos originales**.

Si hay encuentros en ambos bordes, el empalme no necesita ninguna estimación de brazos. Para flancos distintos se toma la esquina con el extremo inicial del primer flanco y el extremo final del segundo. Su geodésica queda ordenada respecto de ambos flancos. Si no encontrara a la testigo en la entrada, seguiría del mismo lado en toda esa banda e impediría el encuentro de la testigo con el primer flanco. Desde la salida se razona en sentido inverso. Para (TRm) la propiedad hereditaria conserva la canónica entre los dos encuentros y, con ella, su puntaje. Para el signo de $D_J$ se conserva el tramo testigo entre encuentros con todas las visitas a $J$, y el déficit de ese tramo está dominado por el global.

En el fallo, antes de usar independencia se amplía el suceso a la existencia en las filas del borde de una terna geométricamente disjunta entre **una pieza de ese borde** y su ventana determinista de salidas. Se olvida la celda opuesta y la procedencia de los flancos. Las columnas vacías inducidas por otras filas pueden dejarse como puntos auxiliares en los huecos. En una realización finita se pueden representar en su orden por tiempos distintos dentro de esos huecos. Si hay límites laterales se desplazan hacia el lado correspondiente, ampliando las ventanas por una unidad en cada extremo. Al invertir tiempo y filas es suficiente también quitar las marcas de los seis extremos y permitir déficit total acotado. La existencia en esta forma sólo lee los relojes del borde. El supremo residual se cubre por celdas deterministas y sólo lee las demás filas. Hay que retirar el indicador de localización antes de aplicar independencia.

Estos son los usos concretos de tres brazos.

1. En [02, §2, primer signo] interviene [34, §3, (TRm)] para el exceso positivo del puntaje truncado. En su recursión se usa la versión recién descrita de (RG1).
2. En [02, §2, segundo signo] se usa directamente la misma alternativa para el exceso de $|J|v(\lambda)-D_J$. No se toma una unión en ambas piezas para el fallo de un solo borde.
3. [02, §§3–4] también cita [34, (SP)]. Si se sigue [34, §3, (OC)] se vuelve a usar (TR), con testigo canónica y la misma alternativa geométrica. En §8 doy otra forma de justificar la dispersión simultánea requerida aquí. (Sep) para dos cadenas se utiliza aparte y sí necesita disjunción en marcas.

Con $\Lambda$ como en [02, §2], $h\gtrsim\ell^c$ para algún $c>0$ fijo, $\delta=\Lambda^{-B}$ y $R_1\le C\Lambda^{C_0}$, basta la cota
$$
 C(1+R_1)^3\delta^{1.01}+O_A(\ell^{-A}) . \tag{B*}
$$
Los factores fijos de conversión entre $w_h(\ell)$ y $w_h(\lambda)$ se absorben en las ventanas. Se multiplican $O(\Lambda^{2/3}\delta^{-1})$ piezas y una cubierta polilogarítmica de salida. Queda $C\Lambda^{C_1}\delta^{0.01}$, con $C_1$ independiente de $B$. Se fija $B$ grande para que sea $\le\Lambda^{-2}$ y después se envía $\ell$ a infinito. El error de potencia arbitraria se elige tras fijar $B$. La conclusión no requiere un exponente arbitrario $\theta_0\in(0,1/2)$, basta elegir $\theta_0=1/100$.

## 3. Verificación de la prueba por líneas

### 3.1. Identidad (R3) y origen común

Para RSK débilmente creciente en las filas del tableau, el bloque de una letra estrictamente mayor deja las subfilas reales con su evolución original. En la notación de [revisión de 02, §8], la cola de artificiales en la fila dos es el reflejado de $G=X_1-X_2$ desde $s$, igual a $G(z)-m_s(z)$. Las llegadas a la tercera son los crecimientos de $X_1$ menos el stock en la segunda, por tanto $X_2(z)-X_1(s)+m_s(z)$. Restar los crecimientos de $X_3$ y reflejar da $H(z)+m_s(z)-n_s(z)$ en la tercera. Los crecimientos son unitarios y nunca hay llegada y servicio simultáneos en una de estas colas. Esto prueba (R1).

Para aplicar (R1) dos veces importa que $2N$ supere la longitud de la palabra que ya contiene el bloque $A$ de $N$ letras. La elección de §8 lo garantiza. Si $s=t$, la primera aplicación usa el prefijo inmediatamente anterior a $A$. Por Greene, una terna óptima utiliza letras de ambos bloques artificiales, ya que perder uno costaría más que todas las letras originales. Una misma cadena no puede usar ambos ni volver a letras reales tras un bloque. Se concentran todos los ejemplares de cada bloque en una de las cadenas que lo usa sin sacrificar letras reales. Esto da las salidas $s,t,v$ en el problema original.

Para la forma $Y$ con sólo $A$, después de ese bloque $Y_1-Y_2$ es mayor que todas las brechas originales. En cambio $Y_2-Y_3=G-2m_t+n_t$ por (R1). Así el único paso de simplificación delicado es
$$
 m_t(v)+m_t(w)+\min_{w\le r\le v}(G(r)-2m_t(r))=\min_{w\le z\le v}G(z).
$$
Si el mínimo corriente no baja, se cancela. Si baja, $G$ alcanza $m_t(w)$ entre $w$ y el primer descenso por saltos de tamaño a lo sumo uno. Para todo $r\ge w$, $G(r)-2m_t(r)\ge-m_t(r)\ge-m_t(w)$. En el instante indicado se alcanza esa cota. Separando $w\le t$ y $w\ge t$ quedan exactamente los dominios de (R3), incluidas salidas repetidas.

Para la cuadrangular de §8.1, al entrar una nueva trayectoria se puede anteponer la fila $1$ y al salir retirar la fila $n$. Esto se hace por pasos verticales en tiempos de extremos sin marcas, o tras retirar esas marcas. La transformación $b_i$ conserva las etiquetas presentes y mantiene el orden estricto de las filas activas. En cada ingreso el rango de un camino anterior aumenta en uno y su tope no cambia. Al retirar el último rango los demás topes aumentan en uno. Las desigualdades de los cortes $u_{i,j}\le u_{i+1,j-1}$ expresan disjunción en los **intervalos activos de una misma fila**, permitiendo contactos verticales de duración cero. No hace falta interpretarlas como disjunción geométrica en los vértices. Máximo y mínimo coordenados preservan esas desigualdades y las sumas de cuentas por fila. Se obtiene la cuadrangular con error $O_r(1)$ en extremos.

Aplicada a la variación de entradas, la cuadrangular la encierra entre las de dos salidas comunes extremas. Invertir tiempo y filas reduce cada una a (R3) con las tres salidas en la ventana corta. Para comparar los mínimos de (R3) con los de una salida única, todas las variables del mínimo permanecen en esa ventana. Basta su oscilación centrada por (MF). La comparación escalar se aplica a **cada pareja original**. Tras mover a un origen común la suma escalar es independiente del emparejamiento. Esto sí permite brazos cruzados, a costo $K_a a s_n+O(1)$, donde $K_a$ admite potencias fijas de $\log(e/a)$. El argumento nunca reduce ese costo a cero antes del paso de ventana corta. La no negatividad de las tres brechas prueba (Tres).

### 3.2. Qué hipótesis sobre Airy se usa

[M, §3.2, (E4)] enuncia el límite puntual para las dos primeras filas RSK. En particular no identifica ni la tercera ni una ley a varios tiempos. [T, §1, «Perfil de origen común»] enuncia, antes de aplicar $\Phi_r$, la convergencia conjunta en compactos de las primeras $r$ líneas desde un origen común. Allí se cita a DNV, Cor. 6.5, con $K_n\to\infty$ y $K_n/T_n\to0$. Las franjas de esta prueba tienen $K_n=n$ y $T_n=n\lambda$, con $n,\lambda\to\infty$, y se puede tomar el intervalo normalizado de altura uno. Con $\beta=1+1/\sqrt\lambda$,
$$
 \sigma_n=\sqrt\lambda\,n^{1/3}\beta^{2/3},\qquad
 \tau_n=2\lambda n^{2/3}\beta^{1/3}.
$$
El término cuadrático de $g_n(v)=v+2\sqrt{nv}$ alrededor de $n\lambda$ vale $-\tau_n^2 y^2/(4n\lambda^{3/2})=-\sigma_n y^2$. Esto confirma el signo de la parábola que hay que sumar al proceso centrado por la tangente. Se usan las longitudes RSK sin escalera, o las partículas estrictas después de quitar el desplazamiento determinista $n-i$. Para las brechas el cambio es una unidad.

Se necesita admitir además que la versión estacionaria de las líneas límite tiene las correlaciones del núcleo de [revisión de 02, §9.1]. El determinante es el de la configuración completa, no el de las tres primeras líneas aisladas. Se lo puede usar porque el evento de un determinado grupo de líneas se mayora por la cuenta de **todos** los grupos en el intervalo vertical acotado. En esta vía, la entrada de [T, §1] a rango tres también suministra la tensión de la tercera línea usada en [R, §2, (MF1)]. No se necesita una tasa de convergencia. Se fija $a$, la malla normalizada ampliada queda finita y se usan desigualdades cerradas. El límite superior es el sentido correcto de Portmanteau. No se debe enviar $a$ a cero junto con el tamaño de la franja sin esa separación de límites.

### 3.3. Determinantes y costo de la malla

Las cotas indicadas en [revisión de 02, §9.1] para $\operatorname{Ai}$ y su derivada justifican diferenciar dentro del núcleo para tiempos distintos y en la rama igualitaria. En la rama posiblemente singular se integra $e^{-d b} b^{(i+j-1)/2}$ para $b\ge2K_a+1$, con $d$ la distancia temporal. El resultado es $\le C\min(d,1)^{-(1+i+j)/2}$. A tiempos iguales se usan derivadas hasta dos en cada variable, con la segunda controlada por la ecuación de Airy. Las diferencias divididas en filas y columnas extraen dos Vandermondes, dando (K3).

En (K6) hay seis filas ordenadas por tiempo, dos de cada tiempo. Tras extraer las diferencias, una fila de cada par lleva una derivada, igual para columnas. En una permutación del determinante sean $e_{12},e_{23},e_{13}$ los exponentes aportados por las entradas singulares de los tres tipos. Se tiene
$$
 e_{12}\le2,\qquad e_{23}\le2,\qquad e_{12}+e_{23}+e_{13}\le4 .
$$
Las dos primeras desigualdades usan dos entradas a lo sumo con una derivada de fila y una de columna en total. Para la tercera sólo hay cuatro filas posibles y dos derivadas de fila y dos de columna en las direcciones singulares. Así $e_{13}$ se puede repartir entre $2-e_{12}$ y $2-e_{23}$. Puesto que $D_{13}\ge\max(D_1,D_2)$, el costo es $\le(D_1D_2)^{-2}$. Una cota que cargara todo al menor intervalo no justificaría la misma suma diádica.

Al redondear una distancia $\le a^{4/9}$ se usa el punto de malla de la brecha $G$ y (MF) a distancia $\le2a^{4/9}$ para transportar $H$. Hay una diferencia $O(K_a a)$ y las otras dos son $O(K_a a^{2/9})$. Incluyendo los volúmenes de ambas variables de diferencia y los $K_a a^{-2}$ puntos de malla, el exponente es $-2+3+10/9=19/9$. Si las dos distancias superan el corte, la malla de paso $a^2$ deja separaciones $\ge a^{4/9}/2$ para $a$ pequeño. Se pagan $K_a a^9/(D_1D_2)^2$ por terna y $\le K_a a^{-6}d_1d_2$ ternas cuando $D_i\asymp d_i$. El peor exponente es $3-8/9=19/9$. Las distancias superiores a uno se agrupan en la última escala, pagando sólo el tamaño polilogarítmico de la ventana. No se exige independencia temporal.

## 4. Amplificación y orden de los límites

Con $M_*$ entero fijo grande, $h_0=\lfloor\delta^{3/2}h\rfloor$, $h_j=M_*^j h_0$ y $K_0=\lfloor(3/2)\log_{M_*}(1/\delta)\rfloor$, el último cociente $h/h_{K_0-1}$ está entre $M_*$ y $2M_*^2$ para $\ell$ grande. Los puntos intermedios de [T, §3] se eligen con razones entre 7 y 24. Aquí $h_0$ crece al menos como una potencia y (Dur) controla todas las secantes de longitud $\ge h_0$ antes de la selección. El ajuste por el radio terminal relativo es $O(R_1 h^{-1/3})=o(1)$, también para $R_1$ polilogarítmico. A razón acotada, redondear a celdas de los anchos locales agrega $O(h_0^{-1/3})$ en error relativo.

En cada vértice la competencia con el interpolante en [T, §3, (1)] es necesaria por reemplazo. Si el corte cae a la derecha del interpolante se sustituyen los dos extremos exteriores por los derechos, y a la izquierda por los izquierdos. La cuadrangular escalar aumenta la diferencia en el sentido requerido y el interpolante sigue siendo factible. Se pagan la cola inferior puntual en el interpolante y [U, (S1)] para los candidatos, con las escalas de los dos tramos comparables. La constante de la cota $C e^{-c\Delta_i}$ sólo depende de las razones acotadas y de las constantes de aspecto. En la suma sobre itinerarios se retienen sólo las secantes admisibles, descartando el evento global bueno antes de factorizar por paridades. Como $7^{-2/3}+7^{-1/3}<1$, se conserva una fracción positiva de la suma de desplazamientos. La unión sobre índices da $\exp(CL-cV)$, con $L\le C K_0\log M_*$.

Para $R=C_\eta\log M_*$ se absorben la entropía y $\delta^{10}$ eligiendo $C_\eta$ grande. Se aplica la localización fina por ventana terminal unitaria, primero a una cadena. Para la existencia de algún fallo entre tres cadenas basta la misma unión de ventanas. La vuelta a la pendiente original desplaza el centro en el corte $h_j$ en unidades de $w_{h_j}$ a lo sumo $C(1+R_1)(h_j/h)^{1/3}$. Por eso se descartan $J\le 3\log_{M_*}(1+R_1)+C$ escalas finales **comunes**. En las restantes se puede agrandar una vez la constante del radio fijo. Ya no hay que especificar ventanas terminales individuales en la familia de sucesos independientes.

En una franja de $n=(M_*-1)h_{j-1}$ filas, el ancho inicial normalizado es $\le C R M_*^{-2/3}=a^2$ y el radio final $\le C R$. Por §3 el límite superior del costo local es $K_a a^{19/9}\le C_\eta(\log M_*)^{C_\eta} M_*^{-19/27}$. Como $19/27>69/100$, se fija $M_*$ bastante grande y se toman $n,\lambda$ suficientemente grandes **después**. La estimación es uniforme por contradicción secuencial. El presupuesto total acotado de los brazos a la entrada sigue acotado en cada franja por reemplazo en cada camino.

Con $\eta=1/1000$, el costo por los subconjuntos de franjas buenas es a lo sumo
$$
 2^{K_0} M_*^{-(69/100)((1-6\eta)K_0-J-C)}.
$$
Se olvidan las demás restricciones antes de multiplicar probabilidades de franjas disjuntas. El exponente útil de $\delta$ es $1.02879-(3/2)\log_{M_*}2$, mayor que $1.01$ para $M_*$ fijo suficientemente grande. El costo en radio es $O((1+R_1)^{3(69/100)})$. Si el número de franjas retenidas se hace negativo la cota original es trivial y el mismo álgebra sigue siendo válida. Esto prueba (B*) en los tamaños requeridos, incluidos los fallos de localización. Las constantes pueden ser grandes y no se afirma una cota efectiva en tamaños pequeños.

## 5. Vía adicional sin límite de líneas. Núcleo de Charlier

Las secciones siguientes reemplazan el paso a Airy de §3 y la entrada de tres líneas en [R, (MF1)] para este uso. Se toman RSK y Greene en la convención de [M, §4.1] y [T, §1], y las tasas de [M, (4.7)]. La fórmula de transición de caminatas sin colisiones es [M, (E9)]. En este caso también se obtiene por intercambio de las colas tras el primer encuentro en la expansión del determinante.

Denoto las partículas estrictas de la forma de $n$ filas por $X_i(t)=\lambda_i(t)+n-i$. Aquí $t$ es el tiempo físico desde el origen común. Escribo $\pi_t(x)=e^{-t}t^x/x!$ para $x\ge0$ y cero en los demás enteros. Sea
$$
 e^{-tz}(1+z)^x=\sum_{j\ge0}\frac{t^{j/2}}{\sqrt{j!}}\,p_j^t(x)z^j,
 \qquad \phi_j^t(x)=\sqrt{\pi_t(x)}\,p_j^t(x).
$$
El producto de dos funciones generatrices a variables $z,w$ tiene media $e^{tzw}$ bajo $\pi_t$, de donde la ortonormalidad. Si una función de $L^2(\pi_t)$ es ortogonal a todos los polinomios, la esperanza de su producto con la generatriz es una función entera de $z$ por Cauchy–Schwarz, con todas las derivadas nulas en cero. Desarrollar en $1+z$ tras quitar el exponencial da que la función es nula. Así las $\phi_j^t$ son una base de $\ell^2(\mathbb N_0)$.

Para $0<s<t$, sea
$$
 T_{st}(x,y)=\sqrt{\pi_s(x)/\pi_t(y)}\,\pi_{t-s}(y-x)
   =\sum_{j\ge0}(s/t)^{j/2}\phi_j^s(x)\phi_j^t(y).
$$
La segunda igualdad se obtiene condicionando $Y=x+\mathrm{Pois}(t-s)$ en la generatriz de $p_j^t$. El operador es una contracción por Jensen para la esperanza condicional anterior y tiene la propiedad de semigrupo. En la base ortonormal actúa por $T_{st}\phi_j^t=(s/t)^{j/2}\phi_j^s$. Poner $T_{tt}=I$.

Para posiciones distintas a cada tiempo, las probabilidades de ocupación simultánea son determinantes del núcleo que sigue, conjugado por un factor dependiente del tiempo que se cancela en cada determinante.
$$
 \mathcal C_n(s,x;t,y)=
 \begin{cases}
 \displaystyle\sum_{j<n}(s/t)^{(j-n)/2}\phi_j^s(x)\phi_j^t(y),&s\ge t,\\[4pt]
 \displaystyle-\sum_{j\ge n}(s/t)^{(j-n)/2}\phi_j^s(x)\phi_j^t(y),&s<t .
 \end{cases} \tag{C1}
$$
En particular la rama de tiempo creciente es el **complemento** con signo negativo.

**Verificación.** Sean $t_1<\cdots<t_m$, todos positivos, y $\Phi_i$ la matriz de columnas $\phi_0^{t_i},\ldots,\phi_{n-1}^{t_i}$. Por (4.7) y (E9), en configuraciones estrictamente ordenadas la ley conjunta es proporcional al producto de los determinantes con matrices
$$
 \Phi_1^{\mathsf T},\ T_{t_1t_2},\ldots,T_{t_{m-1}t_m},\ \Phi_m
$$
restringidas en cada tiempo a las posiciones allí elegidas. En efecto, el primer determinante de Poisson desde las posiciones $n-1,\ldots,0$ aporta un Vandermonde por los factoriales descendentes y un producto de $\pi_{t_1}$. El último Vandermonde viene de la transformada de Doob. Las raíces de las masas en los $T$ telescopan con las de las dos $\Phi$.

Sean $F_i$ diagonales de valores $f_i$ de soporte finito y $F$ su suma directa. Cauchy–Binet da para la media de $\prod_i\prod_{x\in X(t_i)}(1+f_i(x))$ el determinante de
$$
 \Phi_1^{\mathsf T}(I+F_1)T_{t_1t_2}(I+F_2)\cdots
 T_{t_{m-1}t_m}(I+F_m)\Phi_m
$$
dividido por $\det M$, donde $M=\Phi_1^{\mathsf T}T_{t_1t_m}\Phi_m$ es diagonal de elementos $(t_1/t_m)^{j/2}$. Se puede cortar primero a posiciones $\le L$ y pasar al límite. La ley de configuraciones tiene masa finita y las matrices comprimidas convergen fuertemente en cada producto finito de contracciones y operadores acotados.

Poner $U_{ik}={\bf1}_{i<k}T_{t_i t_k}$, $A_i=\Phi_1^{\mathsf T}T_{t_1t_i}$ y $B_i=T_{t_i t_m}\Phi_m$, con $A$ fila de bloques y $B$ columna de bloques. Al desarrollar el producto, la matriz del numerador es $M+AF(I-UF)^{-1}B$. Por $\det(I+RS)=\det(I+SR)$ y $\det(I-UF)=1$, el cociente es
$$
 \det\big(I+(BM^{-1}A-U)F\big).
$$
Estos determinantes sólo requieren el soporte finito de $F$. La extracción de coeficientes da las probabilidades de ocupación. En el bloque $s,t$ el primer término del núcleo tiene pesos $(s/t)^{j/2}$ para $j<n$, y el segundo resta $T_{st}$ si $s<t$. Conjugar por $(t/s)^{n/2}$ da (C1).

## 6. Control espectral en el borde y cotas de una punta

Sea $t\ge n$ y definamos
$$
 e_t=(\sqrt t+\sqrt n)^2,\qquad S_t=\sqrt t\,n^{-1/6}.
$$
El corrimiento de una unidad entre $e_t$ y el centro de la primera partícula carece de efecto en esta escala. Sea $\Delta_x$ la diferencia hacia adelante en una posición entera. Para $\theta>0$, $p=e^{-\theta}$, $r=1-p$, se tiene
$$
 \begin{split}
 F_\theta(t;x,y)
 &=\sum_{j\ge0} e^{-\theta(j-n)}\phi_j^t(x)\phi_j^t(y)\\
 &=e^{n\theta}\sqrt{\pi_t(x)/\pi_t(y)}
       [z^y]\,(r+pz)^x\exp\{tr(z-1)\}.
 \end{split} \tag{C2}
$$
En efecto, para $Y=\mathrm{Bin}(x,p)+\mathrm{Pois}(tr)$ de sumandos independientes, la media de la generatriz en $Y$ es $e^{-tpz}(1+pz)^x$. Los autovalores en la base anterior son $p^j$, lo que da la identidad. En particular el lado izquierdo con diferencias de orden $i$ en ambas posiciones y después $y=x$ es una suma de cuadrados con pesos positivos.

### 6.1. Cota superior y diferencias

Para $R\ge1$ fijo, $|x-e_t|\le R S_t$ y $n$ suficientemente grande según $R$, se tiene $x\ge t$, $q=\sqrt{x/t}\in[1,3]$ y
$$
 A(x)=n-t(q-1)^2,\qquad |A(x)|\le C R n^{1/3},\qquad
 q-1\le C\sqrt{n/t}.
$$
En efecto, $A(x)=(e_t-x)(\sqrt n+\sqrt x-\sqrt t)/(\sqrt{e_t}+\sqrt x)$. Para $0<\theta\le2n^{-1/3}$ y $0\le i\le2$,
$$
 \sum_{j\ge0}e^{-\theta(j-n)}|\Delta^i\phi_j^t(x)|^2
 \le C(t\theta)^{-(2i+1)/2}\exp\{\theta A(x)+C\}. \tag{C3}
$$
Se extrae el coeficiente de (C2) con $z=q e^{\mathrm i\varphi}$, $-\pi\le\varphi\le\pi$. Sin diferencias, el logaritmo de la amplitud en $\varphi=0$ es
$$
 n\theta+x\log(1-r(q-1)/q)+tr(q-1)
 \le n\theta-t(q-1)^2(r+r^2/2)\le\theta A(x)+C.
$$
La segunda desigualdad usa $\theta-r-r^2/2=O(\theta^3)$ y $t(q-1)^2\le Cn$. El factor de Poisson aporta decaimiento $\exp(-ct\theta\varphi^2)$ porque $q\ge1$, y $|r+pz|\le r+pq$.

Para las diferencias se mantiene el **mismo círculo** incluso en los términos trasladados. Los factores adicionales de fila y columna, con $y=x$ al final, son
$$
 \begin{aligned}
 B_i(z)&=\sum_{k=0}^i(-1)^{i-k}\binom{i}{k}
     \sqrt{\pi_t(x+k)/\pi_t(x)}\,(r+pz)^k,\\
 C_i(z)&=\sum_{k=0}^i(-1)^{i-k}\binom{i}{k}
     \sqrt{\pi_t(x)/\pi_t(x+k)}\,z^{-k}.
 \end{aligned}
$$
Para $i=0$ ambos valen uno. Para $i=1,2$ son respectivamente $(r/q+p e^{\mathrm i\varphi}-1)^i+O(x^{-1})$ y $(e^{-\mathrm i\varphi}-1)^i+O(x^{-1})$, por los cocientes de factoriales, uniformemente en el círculo. Las amplitudes son $\le C(|\varphi|+(t\theta)^{-1/2})^i$, pues
$$
 \sqrt{t\theta}\,r |1-1/q|\le C\sqrt n\,\theta^{3/2}\le C,\qquad
 x^{-1}\le C(t\theta)^{-i/2}.
$$
Integrar contra la cota gaussiana da (C3).

### 6.2. Una entrada corta para la tercera línea

Si se admite [M, Lema 14.13], se puede obtener la tensión uniforme de las tres primeras partículas a una punta sin otro límite. Para $k\le n$ el núcleo a un tiempo de (C1) con $k$ partículas está dominado en la diagonal por el de $n$, pues se suman cuadrados de la misma base. Elegir veinte valores $k_j=n-\lfloor C_0 j n^{1/3}\rfloor$, $0\le j<20$. Para $n$ grande son $\ge n/2$. El lema de [M] da ventanas de radio $C S_t$ alrededor de $(\sqrt t+\sqrt{k_j})^2$ que contienen la primera partícula de $k_j$ con probabilidad $\ge3/4$. Se fija $C_0$ grande después de $C$ para que sean disjuntas, por la derivada $1+\sqrt{t/k}$ del centro en $k$. Todas caben a distancia $C' S_t$ de $e_t$.

La cuenta $N$ de partículas de la ley de $n$ en la unión tiene media $\mu\ge15$ y varianza $\le\mu$, pues (C1) a un tiempo es simétrico y las covarianzas de ocupación en sitios distintos son $-|\mathcal C_n(t,x;t,y)|^2$. Así $\Pr(N\le2)\le\mu/(\mu-2)^2<1/8$. La cota superior viene de la primera partícula. El argumento de logconcavidad al final del próximo apartado convierte estas cotas de cuantiles en (MF1). Esta vía sólo requiere la cota escalar de una punta, que en [M] se deduce de la primera línea en (E4).

### 6.3. Eliminación opcional de la entrada escalar de Airy

También se puede demostrar la cota de una punta directamente con (C2). Para $x\ge e_t$ se admite $q$ arbitrariamente grande en la estimación sin diferencias. Con $\theta=n^{-1/3}$, la cota anterior a la última desigualdad en el logaritmo da
$$
 n\theta-t(q-1)^2(r+r^2/2)
 \le C-c\theta\big((\sqrt x-\sqrt t)^2-n\big)
 \le C-c'(x-e_t)/S_t
$$
por la derivada en $x\ge e_t$. El decaimiento en el ángulo sigue siendo válido. Como $\mathcal C_n(t,x;t,x)\le F_\theta(t;x,x)$, sumando resulta una cola superior exponencial en escala $S_t$ para $X_1(t)$.

Para $t\le x\le e_t$ y $\theta\in\{n^{-1/3}/2,n^{-1/3},2n^{-1/3}\}$,
$$
 c S_t^{-1}e^{\theta A(x)}
 \le F_\theta(t;x,x)\le C S_t^{-1}e^{\theta A(x)}. \tag{C4}
$$
La cota superior sin diferencias usa sólo $q\ge1$ y $t(q-1)^2\le n$, válidas en todo este intervalo. Para la inferior, inclinar el coeficiente de (C2) por $q=\sqrt{x/t}$ da exactamente la amplitud en ángulo cero multiplicada por
$$
 \Pr\{\mathrm{Bin}(x,pq/(r+pq))+\mathrm{Pois}(trq)=x\}.
$$
El término cúbico en el desarrollo del logaritmo de la amplitud cuesta a lo sumo $C x(r(q-1)/q)^3\le C n\theta^3\le C$, y el logaritmo es $\theta A(x)+O(1)$. La media de la suma menos $x$ es $-tr^2q(q-1)/(r+pq)$, de tamaño $\le C S_t$. La varianza de la binomial es $\le C S_t^2$ y la media de la Poisson está entre $c S_t^2$ y $C S_t^2$. Con probabilidad al menos $1/2$ la binomial está a distancia $\le C' S_t$ de su media. Para cada uno de esos valores, la masa de Poisson requerida es $\ge c'/S_t$ por Stirling. Se ha usado $S_t\ge n^{1/3}\to\infty$. Esto prueba (C4).

Fijar ahora $\theta=n^{-1/3}$ y escribir $A=A(x)$. Para $x\le e_t-R_0 S_t$ con $x\ge t$, $\theta A\ge cR_0$ por la factorización anterior. En la suma de (C2) con $y=x$, los índices $j\ge n$ aportan a lo sumo $F_{\theta/2}\le C e^{\theta A/2}/S_t$. Los de $n-j>A+L/\theta$ aportan a lo sumo $e^{-\theta A-L}F_{2\theta}\le C e^{\theta A-L}/S_t$. Fijar $R_0,L$ suficientemente grandes deja al menos $c e^{\theta A}/(2S_t)$ en los restantes. Cada uno tiene factor exponencial $\le e^{\theta A+L}$, así que
$$
 \mathcal C_n(t,x;t,x)\ge c'/S_t,\qquad
 t\le x\le e_t-R_0 S_t .
$$
En una ventana $[e_t-R S_t,e_t-R_0 S_t]$ con $R$ fijo suficientemente grande la media de partículas es por tanto $\ge15$ para $n$ grande. La ventana cabe sobre $t$, pues $(e_t-t)/S_t\ge2n^{2/3}$. Por la misma varianza de §6.2 la tercera partícula supera el extremo izquierdo con probabilidad $\ge7/8$.

**Logconcavidad y colas.** Cada $X_i(t)$ tiene masa logcóncava. En [M, Lema 5.5] se conservan todos los factores del Vandermonde y se dejan libres sólo $v_i$ y la traslación $z$. Cada factor de la densidad es un núcleo de diferencia de una sucesión logcóncava y la densidad conjunta es log-supermodular. Para ver la clausura por suma de una coordenada, sean $a=x\vee y$, $b=x\wedge y$ y $u<v$. Cada uno de $X=f(x,u)f(y,v)$ e $Y=f(x,v)f(y,u)$ es $\le A=f(a,v)f(b,u)$ y $XY\le AB$ con $B=f(a,u)f(b,v)$ por log-supermodularidad en cada nivel. Luego $X+Y\le A+B$ por $(A-X)(A-Y)\ge0$, también si $A=0$. Se suma en $u<v$ y en la diagonal. Puede truncarse primero a cajas finitas y usar convergencia monótona en los valores marginales. La marginal final es TP$_2$ en $v_i,z$ y proporcional a la masa evaluada en $v_i-z$. Las colas acumuladas son logcóncavas por el mismo argumento o por cocientes consecutivos. Dos cuantiles a distancia $O(S_t)$ del centro, con ambas colas extremas $\le1/4$, implican por iteración como en [M, Lema 14.13]
$$
 \Pr\{\max_{1\le i\le3}|X_i(t)-e_t|>u S_t\}\le C e^{-cu}
 \qquad(t\ge n,\ n\text{ grande},\ u\ge0). \tag{C5}
$$
Los cuantiles provienen indistintamente de §6.2 o del argumento íntegramente finito de §6.3.

## 7. Correlaciones discretas en la malla

Tomar $S=\sqrt\lambda\,n^{1/3}$, $W=S^2$ y tiempos físicos $u,v$ en $[n\lambda-K_a W,n\lambda+K_a W]$, con $\lambda\to\infty$. Para $a$ pequeño fijo, $S_u,S_v\asymp S$ y $u,v\ge n$ para $n,\lambda$ grandes. Sea $R=K_a\ge1$ suficientemente grande para las ventanas verticales. Para $|x-e_u|,|y-e_v|\le R S$, $0\le i,j\le2$, la estimación discreta que reemplaza [revisión de 02, (K)] es
$$
 |\Delta_x^i\Delta_y^j\mathcal C_n(u,x;v,y)|
 \le K_a S^{-1-i-j}D^{-(1+i+j)/2},\quad
 D=\begin{cases}
 1,&u\ge v,\\
 \min(1,(v-u)/W),&u<v.
 \end{cases} \tag{C6}
$$
En efecto, tomar $\theta=c D/((1+R)n^{1/3})$. En la rama $u\ge v$ el peso de cada índice $l<n$ en (C1) es a lo sumo uno y por ello $\le e^{-\theta(l-n)}$. Para $u<v$ se usa $\log(v/u)\ge(v-u)/v\ge c' D n^{-1/3}$ y se fija $c$ pequeño. Los índices $l\ge n$ tienen entonces pesos absolutos $\le e^{-\theta(l-n)}$. Aplicar Cauchy–Schwarz y (C3) en cada tiempo. Se tiene $\theta |A(x)|\le C$, con el correspondiente tiempo en $A$, y $u\theta,v\theta\asymp S^2 D/(1+R)$. Los únicos factores adicionales son potencias fijas de $1+R$. Esto prueba (C6).

Las diferencias divididas de orden uno entre dos enteros son promedios de diferencias hacia adelante. Para las de orden dos en $x_1<x_2<x_3$ se restan dos de esos promedios y se divide por $x_3-x_1$. El valor absoluto se acota por el supremo del módulo de las diferencias hacia adelante de orden dos en el intervalo, por telescopaje entre los dos índices de cada par de diferencias de primer orden. Se puede hacer lo mismo sucesivamente en filas y columnas. Así, a un tiempo, la probabilidad de que tres sitios distintos estén ocupados satisface
$$
 \rho_3(x_1,x_2,x_3)\le K_a S^{-3}
       \prod_{i<j}\left|\frac{x_i-x_j}{S}\right|^2 . \tag{C7}
$$
Para dos sitios distintos $x_{i,1},x_{i,2}$ en cada uno de tres tiempos físicos $t_1<t_2<t_3$, con $D_i=\min(1,(t_{i+1}-t_i)/W)$, se tiene
$$
 \rho_{2,2,2}\le K_a S^{-6}(D_1D_2)^{-2}
        \prod_{i=1}^3\left|\frac{x_{i,1}-x_{i,2}}{S}\right|^2 . \tag{C8}
$$
La cuenta de exponentes temporales es exactamente la de §3.3. Cada diferencia extraída en una fila o columna cuesta además $1/S$ por (C6), incorporado en los productos de (C7) y (C8). Estas $\rho$ son probabilidades de ocupación en sitios enteros, antes de sumar sobre posiciones.

Por (C5) se obtiene [R, (MF1)] para las sumas de las primeras $j\le3$ partículas, con el corrimiento constante de escalera. Para (MF) se usa la prueba de [R, §2]. Dadas las puntas de las primeras $j$ líneas, el exterior y el piso, los factores de Doob son constantes. En las listas de un puente de Poisson, fijar la palabra que ordena los saltos de las $j$ líneas preserva su orden estricto al modificar los tiempos agregados. Aumentar la cantidad en la primera mitad reemplazando un punto de la segunda por uno de la primera aumenta el número ya leído en cada instante, y por eso todas las alturas frente al piso. La restricción de piso trunca por abajo la binomial del reparto. La cota inferior para la primera mitad, aplicada en duplicaciones a izquierda y derecha, da [R, (MF2)] con (C5) en la secante terminal. La malla diádica y la monotonía de las sumas dan (MF), tal como en [R, §2] y [revisión de 01, §5.2](revision_01.md). La condición $\varepsilon\ge n^{-1/3}$ se cumple para $\varepsilon\asymp a$ y $\varepsilon\asymp a^{2/9}$ tomando $n$ suficientemente grande a $a$ fijo.

Se puede usar directamente la malla física de paso $a^2 W$ en la ventana terminal de (Tres). Las brechas de la forma se convierten en brechas estrictas añadiendo una unidad. Tomar $n,\lambda$ grandes de modo que $a S\ge1$. Por (C5), (MF) y las uniones de [revisión de 02, §9], fuera de fallo $O(a^{10})$ las posiciones ensayadas están en sus ventanas $|x-e_t|\le R S$, los tiempos de brecha pequeña se redondean con costo $K_a a S$ y se transporta una segunda brecha a distancia $\le 2 a^{4/9}W$ con costo $K_a a^{2/9} S$.

* Para el caso próximo, en un punto de malla hay $\le K_a S$ elecciones de lugar de la primera partícula, $\le K_a a S$ para la segunda y $\le K_a a^{2/9} S$ para la tercera. Multiplicar por (C7) cuesta a lo sumo $K_a a^3(a^{2/9})^5$, pues se cancelan las tres potencias de $S$ de la cuenta de sitios.
* Para el caso separado, en cada tiempo hay $\le K_a S$ opciones para la partícula superior de la pareja y $\le K_a a S$ para la otra. (C8) da a lo sumo $K_a a^9(D_1D_2)^{-2}$ por terna de tiempos.

Sumar en tiempos como en §3.3 da la misma cota $K_a a^{19/9}$, ahora para todos los $n,\lambda$ suficientemente grandes a $a$ fijo. El ajuste de $K_a$ en (C6) es polilogarítmico y no usa un factor exponencial en el radio. Se aplica §4 con el mismo $M_*$. Esta prueba sólo concierne a la estimación de brazos. No identifica la ley límite de ninguna altura.

## 8. Consecuencias para los insumos y controles separados

**Dispersión simultánea.** La demostración de [revisión de 01, §4](revision_01.md) para $p$ omisiones separadas funciona con márgenes $\ell^\zeta$ para cualquier $\zeta>0$ fijo en vez de $\ell$. En efecto las bandas de ancho polilogarítmico caben, los corredores de (Dur) tienen error relativo $o(1)$ en el prefijo y el sufijo, y $\lambda\Lambda^{K_0}\ll w_{\lfloor\ell^\zeta/2\rfloor}$. Los demás pasos de copia, listas, Hölder y ensayo en bandas no cambian. Esto da, para una caja determinista de altura al menos $\ell$ y pendiente comparable, menos de $\ell^\gamma$ filas evitables a presupuesto polilogarítmico en cada intervalo de longitud $\le2\ell$ restringido a ese interior, con fallo de potencia arbitraria para cada $\gamma>0$ fijo.

Para cualquier caja de [02, (U)] redondear hacia afuera los dos tiempos a enteros estrictamente exteriores a distancia $\le2$. La geodésica de la caja ampliada recoge en los dos añadidos a lo sumo $K$ marcas. En efecto (Dur) en $m=\lceil\Lambda^{12}\rceil$ filas impide que en un intervalo de longitud dos sus marcas disten entre sí más de $m+1$ filas. [M, (12.1)] da el conteo por fila. Eliminar las marcas de los añadidos deja una cadena de la caja inicial. Por tanto la cadena canónica inicial sigue siendo una cadena de déficit $\le K$ en la ampliada, conservando todas sus omisiones aunque deje de ser saturada. Se hace la unión polinómica sobre cajas de extremos enteros y se añaden a lo sumo $2\lceil\ell^\zeta\rceil$ filas de borde. Elegir $\gamma,\zeta<\epsilon$ y concatenar intervalos de longitud $\le\ell$ da (SP) con exponente $\epsilon$ en el rango de [02]. Esta variante prescinde de (OC) para ese rango. El uso en [01] y [04] sobre interiores deterministas cabe en la versión anterior sin redondeo.

**Controles finitos.** Verifiqué por programación dinámica el déficit ordenado mínimo $N$ en la palabra de §1 para $N=1,2,3$, y (R3) en 1200 palabras adicionales de hasta quince letras sobre siete etiquetas. Para (C1) comparé el determinante de ocupación de todas las partículas en tres tiempos $0.8,1.4,2.8$ con el producto de las transiciones de (E9) y la razón de Vandermondes, en cien configuraciones para cada $1\le n\le4$. En precisión decimal de cien dígitos el mayor error absoluto fue inferior a $10^{-95}$. Para (C2) comparé la suma espectral hasta $j=119$ a $t=2,p=0.4$ con la transición binomial más Poisson, quitando la misma conjugación y el factor común en ambos lados, para los cien pares $0\le x,y\le9$. El mayor error absoluto fue inferior a $10^{-95}$. Estos controles detectan errores de índices o signos. Las cotas uniformes proceden de las estimaciones analíticas.

**Estado.** La lectura independiente de [revisión de 02, §§7–9] es favorable bajo su hipótesis de tres líneas. Para usar en su lugar la vía finita, queda por revisar independientemente la deducción de (C1)–(C8), su combinación con (MF) y el redondeo para la dispersión en este §8. El apartado 6.3 es opcional si se retiene [M, Lema 14.13]. La conclusión se limita al insumo (B*) y a los usos indicados de (SP). En particular, eliminar (E4) de la vía geométrica no elimina la necesidad de una identificación del límite libre al deducir Tracy–Widom o el campo.
