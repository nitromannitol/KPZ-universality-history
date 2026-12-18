# Dictamen sobre las mejoras del umbral arbitrario y del ensayo de tres filas

**13 de diciembre de 2026. Dictamen favorable** para (B), (C) y (J) de [la segunda revisión, §§6–7](revision_89_93_bis.md), versión de prefijo SHA-256 ba20e3a0eeffa5bc. Tomo las identidades y estimaciones de §§1–5 como entradas ya revisadas. Examino aquí las nuevas comparaciones, incluidos los regímenes $b/T\to\infty$ en §6 y $J/\sqrt b\to\infty$ en §7. No encontré una brecha. Las dos letras $b$ tienen usos distintos, primero como umbral del libre y después como duración del ensayo.

## 1. Peso de las imágenes sin corte de alturas

Para (B) se cuenta una sola vez cada marca de llegada, en el tercio central, con algún testigo óptimo que la recoge inmediatamente después de otra marca de etiqueta al menos dos unidades menor. El caso $n<3$ es vacío. Para $n=3$ tampoco hay llegadas de distancia tres. En la integral de Mecke fijamos $u\in[T/3,2T/3]$, $v=T-u$ y usamos $D=\max_r S_r$, $S_r=A_r+B_r$, en la caja sin la marca. La ley de $D$ es la de $L_n$ a tiempo $T$. En $E_j^{(h)}$, $h=2,3$, se tiene $S_{j-1}\ge S_j\ge\max(D,b)-1$.

En (D) la suma de masas debe incluir todas las opciones y el peso de la **imagen**. Cuando $W\le\sqrt T$, $J=\lfloor\sqrt T/W\rfloor\ge\sqrt T/(2W)$. El costo del aumento terminal en cada lado tiene logaritmo a lo sumo $C J(\sqrt T W+J)/T=O(1)$. Hay al menos $cJ^{2h}$ opciones. Para $h=3$, el par ordenado de aumentos en $B_{j-2},B_{j-3}$ sigue dando al menos $cJ^2$ opciones. La ganancia en $j-1$ es al menos $10J$ frente a lo sumo $8J$ en cualquier otro índice, aun en $j-2$ donde se combinan dos aumentos.

En $W>\sqrt T$ las ganancias en $j-1$ y las máximas en el resto son respectivamente $4,2$ para $h=2$ y $6,4$ para $h=3$. Cada uno de los $2h$ factores factoriales inversos cuesta a lo sumo $C W/\sqrt T$, pues $z_1-s\le\sqrt T W$ en el lado de duración $s\ge T/3$. Se mantienen los entrelazamientos en ambas ramas. El máximo de la imagen es único en $j-1$ y estrictamente mayor que $b$. Leer $A_{j-h}$ y $B_j$ intactos fija los $h$ valores izquierdos originales y deja a lo sumo $2^h$ posibilidades para los derechos. Las diferencias fijas entre imagen y original en esos sitios recuperan todos los aumentos, incluidas las prolongaciones. Se reconstruye así la rama usada sin multiplicar por las posibilidades de $J$.

Como $W$ no disminuye, la suma ponderada por $W^{2h}$ en los destinos es al menos $cT^h$ veces la masa de cada original. La multiplicidad anterior prueba (D) sobre subconjuntos arbitrarios. Esto justifica evaluar la integral del lado derecho en la ley ordinaria de los dos tableaux.

## 2. Comparación de colas hasta y más allá de $T$

Para (E), $b\ge T\ge1$, los primeros $k$ enteros estrictamente mayores que $b$ están a distancia $\le k$ de $b$, también si $b$ es entero. El costo de Poisson tiene segunda derivada $1/x$, de donde sale el resto $t^2/(2b)$. Si $k\ge2$, entonces $Z/b\le1/2$ y $k\log(b/T)\le 2r/(1+r)$. Para $k=1$ la pérdida adicional es a lo sumo $\log(b/T)$, compensada por el factor $T/b$ de (E). Stirling en $[b,2b]$ y $k\ge\sqrt b/(2(1+r))$ dan la minoración indicada con una sola fila. Este factor $T/b$ es importante al pagar el salto estricto en los átomos altos.

Para $r\le D_0\sqrt n$ se tiene $b/T\le2+D_0^2$ cuando $b\ge T$, ya que $n\le T$. Por $I\le Z^2/(2T)$ resulta $p_b\ge e^{-C_{D_0}n}$, y para $b<T$ basta usar $p_T$. La contribución de $W>D_1\sqrt n$ al momento de orden $2h$ está acotada por $C n^h e^{-c D_1 n}$ por (A) a orden $4h$ y la cola de §2. Se elige $D_1$ después de $D_0$. El complemento cuesta $C n^h p_b$ al restringirse a $D>b$. Así se obtiene (F).

Para $r>D_0\sqrt n$ uso $X=A_n-u$, $Y=B_1-v$ sin normalizar. Al aplicar (D) a los descartes de (G), toda imagen cumple $X+Y>Z$. Si por ejemplo en el original $A_{j-2}<u+Z/10$, entonces $B_j>v+0.9Z-1$ por $A_{j-2}=A_j$ y el umbral de (R2). Los terminales primeros sólo aumentan y los segundos se conservan. Por ello las cuatro alternativas de §6.3 cubren la unión de imágenes. Para una segunda longitud del lado de duración $s$ la variable de la estimación de dos puntos de (R4) es $\lambda_2-1-s$, con umbral $Z/20-1$.

La parte de Poisson de la exponencial de Chernoff con $\alpha=\log(b/T)$ en la suma vale exactamente $-I$ en logaritmos. Con $\beta=Z/(100b)$ se tiene $\beta Z=r^2/100$, $b\beta^2=r^2/10000$. El costo adicional en logaritmos para una primera longitud es a lo sumo
$$
             -(0.9-2/3)r^2/100+r^2/10000+\beta ,
$$
y para una segunda a lo sumo $-r^2/2000+r^2/10000+\beta$. Ambos son $\le1-r^2/2500$. Para el peso de (I) se debe permitir además un aumento $\delta=1/\sqrt b$ del parámetro de una de las primeras longitudes, incluso si ya llevaba $\alpha+\beta$. Como $s(e^{\alpha+\beta}-1)\le C Z$ y $s e^{\alpha+\beta}\le C b$, el costo adicional es $O(r+1)$.

Los términos restantes de (R4) están controlados por $3\log n+C\sqrt n(r+1)$, usando $\sqrt T\sinh(\alpha/2)=r/2$ y $\sqrt T\cosh((\alpha+\beta+\delta)/2)\le C\sqrt b$. Basta fijar $D_0$ suficientemente grande para absorberlos. El peso de (I) y el factor inverso de (E) tras cancelar $e^{-I}$ son a lo sumo polinomiales en $1+r$ por $n\le r^2$ y $b/T\le 2+4r^2$. Queda (H) con una constante positiva en el exponente. Esta prueba conserva el costo exacto $I$ incluso para cociente $b/T$ no acotado.

## 3. Transformación en (G), empates y peso por parejas

En la izquierda, $H=\lceil u+Z/20\rceil$ y $d_k=(A_k-\max(A_{k-1},H))_+$. La suma hasta $j-2$ es $(A_{j-2}-H)_+\ge Z/20-1$, y en la derecha se usa el orden $B_n,\ldots,B_j$. Al fijar $D_0$ grande ambas cuentas superan $cZ$. Cada tramo disminuido conserva el orden en la entrada y queda por encima de todas las segundas longitudes de su lado, en sentido débil. Las disminuciones no alcanzan los terminales.

Si $Z\le T$, el costo de los dos terminales es acotado por $J(Z+n+J)/T=O(1)$ en logaritmos porque $J=\lfloor T/Z\rfloor$ y $Z\ge D_0\sqrt{nT}$. Se dispone de $cJ^2 Z^2\ge c'T^2$ elecciones con máximo único. Si $Z>T$, en cada lado $z_1+1=\lambda_1+n\le s+2Z+n\le2b$. La masa relativa por los dos aumentos terminales de una unidad es al menos $c(T/b)^2$. Las $c Z^2$ opciones dan otra vez un factor mínimo $c'T^2$.

En el segundo caso $p=j-1$ gana dos, los demás a lo sumo uno. Se cumple $S'_p\ge\max(D,b)+1$, mientras en los tramos disminuidos $S'_i\le D$. Un empate con $p$ sólo puede provenir de fuera de esos tramos. Por ello para cada $p$ entre los máximos de destino las dos posiciones de inicio de las disminuciones tienen en conjunto a lo sumo $(p-p^-)(p^+-p)$ opciones. Si los máximos son $p_1<\cdots<p_m$, las sumas de las distancias a los vecinos anteriores y posteriores son exactamente $p_m$ y $n+1-p_1$ con los índices de borde $0,n+1$ de §6.4. El producto es $\le n^2$.

En ambas ramas los aumentos terminales son conocidos por $b,T$. Restarlos en $A'_j,B'_{j-2}$ fija $A_j,B_{j-2}$. La igualdad en los $A$ y las cuatro posibilidades como máximo para $B_{j-1},B_j$ permiten leer las magnitudes de disminución en $A'_{j-2},B'_j$ y los aumentos centrales en $A'_{j-1},B'_{j-1}$. Esto comprueba la multiplicidad $4n^2$ incluyendo la etiqueta y las opciones. Las dos ramas se distinguen antes de invertir. La suma sobre (G), el descarte (H) y la estimación (F) cubren todos los umbrales. Integrar en el tercio central da (B).

Para (C) se usa un único predecesor posible por etiqueta y marca de llegada, pues una marca posterior de esa misma etiqueta antes del salto se podría insertar. Para distancia dos basta (B). Para distancias al menos tres se tiene $E_j^{(3)}\subset E_j$ y el peso por llegada es $\le n^{d+1}$. En (G), $A_{j-3}=A_{j-2}$ permite terminar la suma de $d_k$ en $j-3$ sin pérdida. Restar $a$ hasta $j-3$ y $a'$ en $j-2$, con $1\le a'\le a\le d_k$, conserva el orden entre ambos sitios. Las dos magnitudes se leen por diferencia con el $A_j$ original ya reconstruido. Como ambas son positivas, sigue excluido cualquier empate en el tramo. Hay al menos $(\sum d_k)^2/(2n)\ge c Z^2/n$ elecciones izquierdas. Con la derecha y los terminales se obtiene un factor de masa $\ge c T^2 Z/n$ con la misma multiplicidad $4n^2$.

Antes de integrar, los costos correspondientemente acotados son $C n^{d+4}p_b/T^3$ en (F), $C n^{d+4}p_b/(T^2 Z)$ en (G) para el rango alto y $C n^{d+1}p_b e^{-c r^2}/T^2$ en su descarte. Por $n^{2d+3}\le T$ se cumple $n^{d+2}\le T$ y, en el rango alto, $n^{d+2}\le\sqrt{nT}\le Z$. En este último rango también $r^2\ge n$. Los tres precios son $\le C_d n^2p_b/T^2$, que da (C) tras la integración.

## 4. Probabilidad del ensayo con la unidad favorable

En (J) la duración es $b$, se fija $C_*=C_0+2$ como en §5.4 y se exige la unidad favorable de [93, §3](93_una_omision_forzada_en_tres_filas.md) junto con todas las cotas de [93, (2)]. En los dos intervalos reforzados la cuenta conjunta $N$ tiene media inicial $b/2$. En el evento intrínseco $\mathcal H_{b,J}$ se cumple
$$
          |N-(1+\delta)b/2|\le2C_*\sqrt b,\qquad \delta=4J/\sqrt b .
$$
Para cada posible unidad $[n,n+1]$ las dos igualdades extremas necesarias en $[b/4,n]$ y $[n+1,3b/4]$ se refieren a intervalos disjuntos entre sí y de los reforzados, salvo puntas deterministas sin marcas. Por [70, (4)](70_bordes_orden_exacto.md) su probabilidad conjunta es $\le C/b^2$. Se puede multiplicar por la cota de Chernoff de la condición inferior en $N$ con parámetro $\log(1+\delta)$. Sumando las unidades se obtiene $C b^{-1}\exp(-R+2C_*\sqrt b\log(1+\delta))$.

Para el signo opuesto, tomo como entrada el suceso de los relojes originales de §5.3 de probabilidad $\ge c/b$. Para cada adición independiente de media $a=J\sqrt b$, la oscilación centrada en todos los intervalos está acotada por el doble del máximo centrado en módulo desde el comienzo, incluidos ambos límites laterales. Si $a\le\eta b$, Doob acota el fallo por $16\eta$ al pedir máximo $\le\sqrt b/2$.

Si $a>\eta b$, la media común por parte es $\mu=a/\lceil a/(\eta b)\rceil\in[\eta b/2,\eta b]$. Para cualquiera de los dos signos el intervalo final normalizado entre $1/4$ y $1/2$ en módulo tiene probabilidad $\ge p_0$ uniformemente en $\mu\ge\mu_0$, por convergencia a la normal. Al exigir también que el máximo centrado en módulo en esa parte sea $\le K\sqrt\mu$, se pierde a lo sumo $4/K^2\le p_0/2$ en probabilidad por Doob. El signo se decide con los datos de las partes anteriores. La probabilidad condicional del paso es $\ge p_0/2$ por independencia. Sumar cantidades de signos opuestos y módulo $\le\sqrt\mu/2$ deja módulo $\le\sqrt\mu/2$. Así en cada extremo se conserva ese límite y en todo tiempo basta $(K+1/2)\sqrt\mu$.

Se eligen $p_0,\mu_0$ y luego $K$, después $\eta$ con $16\eta\le1/2$ y $2(K+1/2)\sqrt\eta\le1$, finalmente $b_0$ con $\eta b_0/2\ge\mu_0$ y que cubra §5.3. El número de partes puede ser arbitrariamente grande, pero el producto de probabilidades es al menos $(p_0/2)^{\lceil a/(\eta b)\rceil}\ge c e^{-C a/b}$. Esto prueba la cota de oscilación requerida a costo uniforme en $J$.

La superposición conserva la unidad favorable y las igualdades extremas, y suma a la oscilación inicial a lo sumo $\sqrt b$ en cada fila. Con las dos adiciones independientes, el evento en la configuración agregada cuesta al menos $c b^{-1}e^{-C J/\sqrt b}$ en la ley aumentada. En ese evento el logaritmo de la densidad aumentada respecto de la inicial satisface
$$
             N\log(1+\delta)-b\delta/2
                   \le R(b,J)+2C_*\sqrt b\log(1+\delta).
$$
Integrar la densidad inversa da exactamente el signo inferior de (J). No se condiciona la inversión en poder identificar cuáles marcas fueron añadidas. El error es $O(1+J)$ ya que $\sqrt b\log(1+\delta)\le4J$.

## 5. Recomendación de inclusión

Incluiría **(B)** como resultado principal de la variante con umbral de [89, §1](89_omision_en_una_ventana_competitiva.md). Quita el resto incluso para átomos muy altos y da explícitamente el rango $n\le T$. Conservaría **(C)** como corolario en el mismo apartado, indicando junto a la fórmula su hipótesis más fuerte $n^{2d+3}\le T$. Para umbrales independientes se integra la desigualdad por mezcla. La aplicación a una banda seleccionada con sus propias marcas necesita otra justificación.

Dejaría **(J)** como precisión cuantitativa separada del ensayo de [93], con la definición completa de $\mathcal H_{b,J}$. La cota superior depende de exigir la unidad favorable. Atribuirla a todas las configuraciones que cumplen sólo las dos propiedades de [93, §2] excedería lo demostrado.
