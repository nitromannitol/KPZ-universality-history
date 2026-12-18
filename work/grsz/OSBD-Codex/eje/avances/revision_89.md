# Revisión independiente del salto sobre una fila en una ventana competitiva

**13 de diciembre de 2026. Dictamen favorable a [89, (1)](89_omision_en_una_ventana_competitiva.md)**, versión de prefijo SHA-256 a8358a52e4595d1b. No encontré una implicación inválida. El signo estricto del umbral se obtiene con la intensidad propuesta. En §§3–7 desarrollo una **variante independiente pendiente de segunda lectura**. Para $n\le\Lambda^{C_0}$ reemplaza la potencia de $\Lambda$ por $C n^2$, también para umbrales altos, y permite contar las llegadas en vez de estimar sólo su existencia.

## 1. Condiciones necesarias y RSK en [89]

Para $n<3$ el suceso es vacío. En los demás casos, una marca de llegada $(t,j)$ distingue un prefijo y un sufijo del óptimo. En $[t-\rho,t)$ la última etiqueta elegida anteriormente, o el mínimo si no existe, acota inferiormente todas las filas usadas. La cota superior es $i$ incluso si la marca de salida fue anterior a $t-\rho$. Todo competidor de $[l,j]$ se puede pegar hasta la llegada **sin** incluirla en el ensayo. Así el peso de la porción original es a la vez los dos máximos de (2). Para (3) hay que retirar la llegada. La última etiqueta del tramo anterior a $t$ es ahora $i$, se pierde una marca y se admite cualquier etiqueta final $\le k$ para retomar el futuro. De ahí la tolerancia uno y el sentido de la desigualdad. La prueba admite porciones vacías. En esta caja finita casi seguramente no hay coincidencias de tiempos ni diferencias exactamente $\rho$, y el intervalo ampliado $U$ contiene ambas comparaciones, también en el último $J$.

Las dos condiciones sólo deben ser necesarias. Al unir sobre los índices en vez de fijarlos por la trayectoria, la cuenta de Mecke deja dos palabras independientes a tiempos deterministas a cada lado de la marca insertada. Ambas la excluyen. Para el ensayo izquierdo basta retirar las últimas dos etiquetas y para el derecho las primeras dos, pues $j-i\ge2$. La inversión simultánea de tiempos y etiquetas conserva la ley y el libre. Las dos cajas mayores tienen al menos tres etiquetas.

Rehice la cuenta de [69, (3)–(4)](69_bordes_colas_superiores.md). En un alfabeto de $a$ letras la palabra de largo $m$ especificada de antemano tiene probabilidad $e^{-a\rho}\rho^m/m!$. Las formas de las restricciones determinan el tableau de inserción por sus franjas horizontales. Al multiplicar por el número de tableaux estándar se obtiene un solo Vandermonde en las formas entrelazadas, como en (4) de esa nota. Sea $z_1$ la primera longitud terminal más $a-1$. En el evento de oscilación de [89, §2], $z_1-\rho\le C\sqrt\rho\,\Lambda^{C_0+1}+n$. El complemento cuesta menos que toda potencia de $\ell^{-1}$ por Chernoff en tiempos enteros y redondeo, ya que $\rho=\ell\Lambda^{-B}$ domina toda potencia fija de $\Lambda$. Con $J_*=\lfloor\sqrt\rho\,\Lambda^{-C_0-3}\rfloor$ el logaritmo de la pérdida por los factoriales al aumentar las primeras longitudes de los niveles $a-1,a$ es a lo sumo
$$
             J_*((z_1-\rho)_++J_*)/\rho=o(1).
$$
Los incrementos no decrecientes conservan todos los entrelazamientos. La primera longitud del nivel $a-2$ se mantiene y fija las dos originales a lo sumo entre dos valores consecutivos. Cada imagen determina por tanto a lo sumo cuatro originales con sus elecciones. Las $\gtrsim J_*^2$ imágenes por original dan costo $O(\Lambda^{2C_0+6}/\rho)$ en cada lado. Los fallos de oscilación se pueden sumar aparte. Tras multiplicar las dos cotas y sumar sobre $\le n^4$ cuádruplas, la integral tiene longitud $|J|\le\rho$, de modo que resulta (4). La oscilación se usa para limitar las masas de partida, sin exigirla en las imágenes.

## 2. Independencia, átomos y cambio de intensidad en [89]

En toda partición por filas, cada una recibe un solo intervalo cerrado, posiblemente degenerado. Con tiempos distintos las marcas recogidas forman una cadena, y toda cadena se puede cubrir de esa manera. El aporte continuo insertado en $U$ es exactamente $T_U$, incluso con cortes repetidos. El resto del máximo es medible en el exterior, por ejemplo enumerando las cadenas de marcas exteriores. Por tanto $L^0$ es independiente de $\mathcal A_J^0$. El error para cada partición, y por ende para los máximos, es $\le Cn\sqrt\rho\,\Lambda\le a_0$ salvo fallo de potencia arbitraria. Se baja dos veces el umbral en $a_0$, una antes de usar independencia y otra después. Esto da (5) sin ninguna independencia del óptimo respecto del evento local.

Una partición óptima inicial admite elección medible por enumeración, usando cortes iguales para filas omitidas si hace falta. Para los procesos añadidos sus intervalos son fijos condicionalmente al ambiente inicial y tienen longitud total $3\ell$. La cuenta nueva es Poisson de media $6a_0$ y excede estrictamente $2a_0$ salvo probabilidad $\le e^{-c a_0}$. Así se pasa de $\ge b-2a_0$ a $>b$ incluso en un átomo. La derivada de la ley aumentada respecto de la de tasa uno es la de [89, §3]. En la región de cuenta total indicada, su logaritmo está acotado por
$$
      \delta \sqrt{n\ell}\,\Lambda^2
            =2n^{3/2}\Lambda^{4-B/2}=o(1).
$$
La media se corre en $3n\ell\delta=o(\sqrt{n\ell})$. Chernoff bajo la **ley aumentada** paga el complemento. Todas las excepciones tienen orden suficiente para la unión sobre $O(\Lambda^B)$ intervalos. La cota es uniforme en $b$ y se integra contra un umbral independiente. Una elección a partir de los datos interiores requeriría otra justificación.

## 3. Variante separada. Dos palabras completas y recuperación de la fila

Sea $T=3\ell$ y sea $N_2$ el número de marcas de llegada en $[\ell,2\ell]$ que admiten **algún** óptimo con un salto de al menos dos etiquetas hasta esa marca. La misma llegada se cuenta una sola vez. Propongo la cota
$$
 \mathbb E[N_2{\bf1}_{\{L_n\ge b\}}]
       \le {C n^2\over T}\Pr(L_n>b)+O_{A,C_0}(T^{-A})
                        \qquad (b\in\mathbb R\cup\{-\infty\}).       \tag{R1}
$$
Para $b=-\infty$ se suprime el resto. Las primeras conclusiones, sin umbral o con el factor $(n+\Lambda)^2$ en vez de $n^2$, sólo necesitan §§3–4.

Apliquemos Mecke a la llegada $(u,j)$ con $T/3\le u\le2T/3$, $v=T-u$. Sin esa marca, usemos la palabra izquierda en $[0,u)$ y la derecha en $(u,T]$, invirtiendo tiempos y etiquetas en la derecha. Sean
$$
 A_r=L_{[1,r]}([0,u)),\qquad B_r=L_{[r,n]}((u,T]),\qquad
 D=\max_{1\le r\le n}(A_r+B_r).
$$
Son las primeras longitudes de los niveles $r$ y $n-r+1$ de dos arreglos RSK independientes de tamaño $n$. Por concatenación y corte, $D$ es el libre de toda la caja antes de insertar la marca. Un testigo desde $i\le j-2$ obliga al evento
$$
 E_j=\{ A_{j-2}=A_j,\quad B_{j-2}-B_j\le1,\quad
             D\le A_j+B_j+1,\quad A_j+B_j+1\ge b\}.              \tag{R2}
$$
En efecto se usa el prefijo completo hasta la llegada y el sufijo completo después de ella. El prefijo alcanza $A_j$ usando sólo filas $\le j-2$ y el sufijo alcanza $B_j$. El peso de ese óptimo es $A_j+B_j+1$ y no puede ser inferior a $D$. Como $D\ge A_{j-2}+B_{j-2}$ resulta la segunda condición. Basta integrar $\sum_{j=3}^n\Pr(E_j)$ en $u$. En esta suma la identificación de $j$ en las imágenes evitará perder un factor $n$.

Escribamos
$$
 X=(A_n-u)/\sqrt T,\quad Y=(B_1-v)/\sqrt T,\quad
 W=1+n/\sqrt T+X_++Y_+ .
$$
Si $W\le\sqrt T$, sea $J=\lfloor\sqrt T/W\rfloor$. En cada original de $E_j$ modificamos las primeras longitudes de ambos arreglos.

* Sumamos $e_1$ a $A_{j-1}$ y $e_2$ a **todos** los $A_r$ con $r\ge j$.
* Sumamos $f_1$ a $B_{j-1}$ y $f_2$ a **todos** los $B_r$ con $r\le j-2$.

Los cuatro enteros varían independientemente, $e_1,f_1\in[5J,6J]$ y $e_2,f_2\in[6J,7J]$. Las demás longitudes quedan fijas. En cada arreglo los aumentos son no decrecientes en el nivel RSK. Por [69, (4)], con tiempos $u,v\ge T/3$, el cociente de masas está acotado inferiormente por una constante, pues el logaritmo de la pérdida es $\le C J(\sqrt T W+J)/T$. Hay $\gtrsim T^2/W^4$ opciones. Si $W>\sqrt T$ se usa sólo $e_1=e_2=f_1=f_2=2$. Los cuatro factores de factoriales cuestan en conjunto a lo sumo $C(1+W/\sqrt T)^4$ en el cociente inverso. También en este caso la suma de masas de las imágenes es al menos $c T^2/W^4$ veces la de partida.

En la imagen, el único índice que maximiza es $j-1$. En efecto su valor original era al menos $A_j+B_j$, a lo sumo uno por debajo de $D$. Gana al menos $10J$ frente a $\le7J$ en el resto, o bien cuatro frente a dos. El nuevo $D$ es estrictamente mayor que $b$. En la inversión se recuperan los dos $A$ modificados de los niveles $j-1,j$ por el $A_{j-2}$ inalterado. Los dos $B$ originales de índices $j-2,j-1$ están en $\{B_j,B_j+1\}$ con $B_j$ inalterado. Esto determina los incrementos y luego todo el original, con multiplicidad $\le4$ aun sumando en $j$. Como $W$ sólo crece, se obtiene para cualesquiera subconjuntos $F_j\subset E_j$ de arreglos, denotando por $\mathcal I$ la unión de sus imágenes,
$$
 \sum_j\Pr(F_j)\le {C\over T^2}\mathbb E[W^4{\bf1}_{\mathcal I}],
                   \qquad \mathcal I\subset\{D>b\}.              \tag{R3}
$$
En efecto para cada original se suman las masas de sus imágenes multiplicadas por la cuarta potencia del $W$ de la imagen, antes de aplicar la cota de multiplicidad.

## 4. Masas terminales y colas necesarias

Doy detalles para obtener las cotas de las dos primeras longitudes de la forma terminal sin entradas asintóticas. En duración $s$ sea $z_i=\lambda_i+n-i$ para la forma de nivel $n$. Sumando [69, (4)] sobre los niveles previos resulta una ley proporcional a
$$
     \prod_{i<j}(z_i-z_j)^2\prod_i w_s(z_i),\qquad
           w_s(x)=e^{-s}s^x/x!,\qquad z_1>\cdots>z_n\ge0 .
$$
En efecto el número de arreglos bajo $z$ es el Vandermonde dividido por $\prod_{k=1}^{n-1}k!$. Por inducción, la suma del Vandermonde del nivel anterior se hace sobre $z_{i+1}\le y_i<z_i$. En la base de factoriales descendentes $(y)_k$ se suman las filas del determinante usando $\sum_{y=a}^{b-1}(y)_k=((b)_{k+1}-(a)_{k+1})/(k+1)$. Por diferencias de filas y expansión en la columna constante el resultado es el Vandermonde de $z$ dividido por $(n-1)!$.

Los polinomios $P_k(x)=\sqrt{k!/s^k}\,[r^k]\,(1+r)^x e^{-sr}$ son ortonormales para $w_s$. Con $\phi(x)=(P_k(x)\sqrt{w_s(x)})_{0\le k<n}$, Cauchy–Binet aplicado al cuadrado del determinante da
$$
 \mathbb E\prod_i(1+f(z_i))
     =\det\left(I+\sum_x f(x)\phi(x)\phi(x)^{\mathsf T}\right)
$$
para $f$ de soporte finito, primero truncando el alfabeto de valores de $z$ y pasando al límite. El término lineal da intensidad $\|\phi(x)\|^2$. El de dos puntos distintos da su producto menos $\langle\phi(x),\phi(y)\rangle^2$. Por tanto la esperanza de $\sum_{i\ne j}f(z_i)g(z_j)$ para $f,g\ge0$ queda acotada por el producto de las dos esperanzas de sumas individuales, por truncación.

Para $\alpha\ge0$ pongamos
$$
 M_s(\alpha)=\mathbb E\sum_{i=1}^n
              \exp\{\alpha(z_i-n+1-s)\}.
$$
Si $Z$ es Poisson de media $s$, la esperanza de $e^{\alpha Z}(1+r)^Z(1+q)^Z e^{-s(r+q)}$ es
$$
 e^{s(e^\alpha-1)}e^{s(e^\alpha-1)(r+q)}e^{s e^\alpha rq}.
$$
En $\alpha=0$ da la ortonormalidad. En general el coeficiente diagonal de grado $k,k$, multiplicado por $k!/s^k$, es
$$
 e^{s(e^\alpha-1)+k\alpha}
    \sum_{l=0}^k {k\choose l}\frac{(4s\sinh^2(\alpha/2))^l}{l!}.
$$
Usando $\sum_l a^l/(l!)^2\le e^{2\sqrt a}$ y $k<n$ concluimos
$$
 M_s(\alpha)\le n\exp\{s(e^\alpha-1-\alpha)
                                  +4\sqrt{ns}\sinh(\alpha/2)\}. \tag{R4}
$$
El momento exponencial conjunto de $\lambda_1-s,\lambda_2-1-s$ con parámetros no negativos $\alpha,\beta$ está acotado por $M_s(\alpha)M_s(\beta)$ por la estimación de dos puntos.

Para $0<s\le T$ y $r\ge C\sqrt n$, tomando $\alpha=c\min(r/\sqrt T,1)$ con $c>0$ pequeño, (R4) da
$$
 \Pr\{\lambda_1-s>r\sqrt T\}
       \le C\exp[-c'\min(r^2,r\sqrt T)] .
$$
En particular $\mathbb E W^8\le Cn^4$ para $n\le T$, y $W\le C_A\sqrt{n+\Lambda}$ salvo fallo $O_A(T^{-A})$ en el rango de [89]. Por (R3) e integración, esto ya prueba (R1) sin umbral y, para todo umbral, la versión con $(n+\Lambda)^2$ usando Cauchy–Schwarz en el fallo.

## 5. Umbrales y desviaciones simultáneas

Para quitar el sumando $\Lambda$ fijemos $p_b=\Pr(L_n>b)$ y $z=(b-T)_+/\sqrt T$. Si $z>C_A\sqrt{n+\Lambda}$ con $C_A$ grande, el lado izquierdo de (R1) se paga con el resto, por la cola anterior con $s=T$ y Cauchy–Schwarz contra la cuenta total de las $n$ filas. En el rango restante
$$
                p_b\ge {c\over1+z}e^{-z^2/2}.                    \tag{R5}
$$
Basta una fila. Se suman las masas de Poisson de media $T$ en los primeros $\lfloor\sqrt T/(1+z)\rfloor$ enteros estrictamente mayores que $T+z\sqrt T$. Stirling da cada masa $\ge cT^{-1/2}e^{-z^2/2}$, pues $z$ está acotado por una potencia fija de $\Lambda$.

Para $z\le D_0\sqrt n$, con $D_0$ constante grande que fijaremos, (R3) da $Cn^2p_b/T^2$. En efecto $W\le D_1\sqrt n$ da la cota directa y la cola restante cuesta en el momento cuarto $\le Cn^2e^{-cD_1^2n}\le Cn^2p_b$ por Cauchy–Schwarz, (R5) y elección de $D_1$ tras $D_0$.

Consideremos $D_0\sqrt n<z\le C_A\sqrt{n+\Lambda}$, y escribamos $Z=z\sqrt T$. Sean $U_2,V_2$ las segundas longitudes terminales en la izquierda y la derecha. En cada $E_j$ se puede restringir a
$$
 \begin{split}
 X,Y&\le D_2 z,\\
 A_{j-2}&\ge u+Z/10,\qquad B_j\ge v+Z/10,\\
 U_2&\le u+Z/20,\qquad V_2\le v+Z/20
 \end{split}                                                       \tag{R6}
$$
a costo total $\le Cn^2p_b/T^2$ en la suma de probabilidades. Para justificarlo aplicamos (R3) sólo a los originales excluidos.

* Una primera longitud terminal demasiado alta sigue alta en la imagen. El costo de $W>D_2 z$ en el momento cuarto se paga por la cola de §4 como para $D_1$, eligiendo $D_2$ grande.
* Si falla una minoración de la segunda línea de (R6), por (R2) la otra primera longitud terminal en la imagen excede su duración en al menos $0.9 Z-1$. En duración $s\le2T/3$ su probabilidad es $\le C\exp[-(1/2+c)z^2]$. En efecto (R4) con $\alpha=1.35z/\sqrt T$ da exponente principal $\le-0.6075 z^2$.
* Si $U_2>u+Z/20$, la desigualdad se conserva en la imagen, donde además $A_n+B_1\ge D>b$. Por independencia de ambos arreglos y la cota de dos puntos, la probabilidad de estas dos desigualdades es a lo sumo
$$
 e^{-\alpha Z-\beta(Z/20-1)}
                M_u(\alpha)M_v(\alpha)M_u(\beta),
      \qquad \alpha=z/\sqrt T,\quad\beta=\alpha/20 .
$$
El exponente principal de (R4) en esta expresión es $\le-(1/2+1/800)z^2$. Se intercambian las dos duraciones para $V_2$.

Los errores en los exponentes son $O(z\sqrt n+\log n+z^3/\sqrt T+z/\sqrt T)$. Se absorben dejando un margen $c z^2$ al fijar $D_0$ suficientemente grande y luego $T$ grande. Cuando $W\le D_2 z$ el costo de las dos últimas alternativas en (R3) está controlado por $C z^4 e^{-(1/2+c)z^2}\le C p_b$ por (R5). Esto verifica la restricción.

## 6. Imágenes para los umbrales altos

En (R6) sea $J=\lfloor\sqrt T/z\rfloor$ y fijemos ahora $e_2=f_2=7J$, con $e_1,f_1\in[5J,6J]$ como en §3. Los cambios de las dos formas terminales cuestan un factor acotado en masa, por la primera línea de (R6) y $J(Z+n+J)/T=O(1)$. Recuperaremos las otras elecciones disminuyendo algunas primeras longitudes anteriores, sin tocar las formas terminales.

En la izquierda fijemos $A_0=0$, $H=\lceil u+Z/20\rceil$. Para cada $1\le r\le j-2$ y entero
$$
           1\le h\le (A_r-\max(A_{r-1},H))_+
$$
disminuyamos en $h$ todas las primeras longitudes desde $A_r$ hasta $A_{j-2}$. Son $\sum_{r\le j-2}(A_r-\max(A_{r-1},H))_+=(A_{j-2}-H)_+\ge Z/20-1$ elecciones. Las primeras longitudes siguen no decrecientes. Todas las segundas longitudes de niveles sucesivos son $\le U_2\le H$, por lo que se mantienen los demás entrelazamientos. En la derecha se hace lo mismo en el orden $B_n,\ldots,B_j$, tomando $B_{n+1}=0$, con $H'=\lceil v+Z/20\rceil$. Hay al menos $Z/20-1$ elecciones también cuando ese tramo consta de un solo nivel.

En total hay $\gtrsim J^2 Z^2\gtrsim T^2$ elecciones por original. Los aumentos y disminuciones afectan niveles separados. El máximo de la imagen sigue siendo único en $j-1$ y excede estrictamente $b$. Tras identificar $j$ se recuperan $A_j$ y $B_{j-2}$ restando $7J$ en cada lado. Esto fija $A_{j-2},A_{j-1}$ y deja a lo sumo cuatro posibilidades para $B_j,B_{j-1}$. Se conocen entonces ambas disminuciones por los valores de imagen en $j-2$ y $j$ respectivamente, y los dos aumentos libres por los de $j-1$. Sólo faltan los dos niveles donde empiezan las disminuciones, con $\le n^2$ posibilidades. La multiplicidad es $\le4n^2$. Sumando masas en $\{D>b\}$ se obtiene la cota $Cn^2p_b/T^2$ también para los originales de (R6). La integración en $u$ completa (R1).

## 7. Conteo con peso por la longitud del salto

En el mismo rango se puede reemplazar $N_2$ en (R1) por la suma de $(j-i-1)^d$ sobre todas las parejas de marcas que aparecen consecutivas en algún óptimo, con llegada central y $j-i\ge2$, para todo $d\ge0$ fijo. Las constantes pueden depender de $d$. Para una llegada y una etiqueta $i$, la salida debe ser la última marca de $i$ anterior a la llegada, pues de lo contrario se insertaría otra. Para $j-i=2$ basta entonces (R1).

Para $j-i\ge3$ se usa (R2) reemplazando $j-2$ por $j-3$ en las dos primeras condiciones. Se restringe a $W\le C_A\sqrt{n+\Lambda}$ con fallo arbitrario por §4. En los aumentos de §3 tomemos $J=\lfloor\sqrt{T/(n+\Lambda)}\rfloor$, añadamos un aumento independiente de $[0,J]$ en $A_{j-2}$ y usemos para $B_{j-2}$ y los $B_r$ de $r\le j-3$ dos aumentos ordenados en $[6J,7J]$. En $A_{j-1},B_{j-1}$ y en los $A_r$ con $r\ge j$ se mantienen los rangos anteriores. Hay $\gtrsim J^6$ elecciones de costo acotado. El índice $j-1$ gana al menos $10J$, todos los otros a lo sumo $8J$. El índice se recupera y la multiplicidad es $\le 2^3$ usando $A_{j-3},B_j$ inalterados. Las sumas de pesos por llegada son $\le n^{d+1}$. Tras integración se paga
$$
       C_A n^{d+1}(n+\Lambda)^3 T^{-2}p_b+O_A(T^{-A}),
$$
absorbible en (R1) porque $n$ es polilogarítmico. Los fallos se estiman antes de integrar y de contar los índices, eligiendo la potencia inicial más grande. El alcance de la variante es local, con intervalo y banda fijos, o con umbral independiente de sus relojes. La utilización en un sistema mayor exige justificar por separado cómo se eligió esa banda.
