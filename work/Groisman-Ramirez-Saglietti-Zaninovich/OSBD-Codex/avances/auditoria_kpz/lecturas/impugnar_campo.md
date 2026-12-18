# N348 · Lectura adversarial de la potencia para el campo

15 de diciembre de 2026. Revisé [N348, potencia_campo.md](../alternativas/potencia_campo.md), líneas 1–299, sin consultar otro dictamen sobre esta propuesta. En lo que sigue los números de línea sin archivo son de ese corte. Las referencias a versiones con sus huellas figuran al final.

## 1. Dictamen

**Favorable para (Hoja de potencia) y (Campo de potencia) con los insumos indicados.** No encuentro una pérdida dependiente de $k$ en el exponente del horizonte. El recuento da, por lista, monomio y subconjunto de niveles, a lo sumo $68M$ variables reales de código con $M=12000$ fijo. El costo que deja menos margen es el de suprimir actualizaciones de la hoja. Incluyendo las uniones y todos los monomios, obtengo la cota por paso
$$
       C v^{49407}\ell^{1.5057}+e .
$$
En §§8–9 doy elecciones simultáneas de los exponentes y las desigualdades que debe cumplir $A_*$. Por ejemplo, basta $\epsilon=10^{-9}$. No se ofrece una estimación numérica útil para tamaños físicos moderados.

Hay tres lugares donde cambiar el orden de las operaciones comprometería la prueba.

* Si se tratara el término lineal con el costo de quitar todo el test en las configuraciones con variación, sólo se obtendría $\beta r_0^{0.55}=\ell^{1.0207}$ antes de los prefactores. Es esencial que la única consulta activa sea su propia base. Se mantiene la prueba de salida exacta y se cobra la diferencia de derivadas.
* Si se codificaran las actualizaciones reales para las $k$ entradas de la derivada, el exponente de la cantidad de cajas crecería con $k$. La red gruesa común y la propagación exterior permiten evaluar toda la derivada desde la primera curva en un número fijo de nodos.
* Tras desarrollar las cajas de puntas la densidad constante de una caja ya no está dominada por dos veces la densidad verdadera en todo el dominio. El descarte de barreras que exigen alturas enormes se hace con esas cajas todavía intactas.

Tomo como insumos (Masas) de [N293](../alternativas/finito_barreras.md), (Semilla-potencia) de [N321](mejora_semilla.md), la regularidad de [N245](../alternativas/potencia.md), el equilibrio y la geometría de 60–61 y las leyes de la referencia. Para (Celda-Airy) uso [N326, 27–208](separacion_airy.md) con [N328, 71–103](disjuntas.md) en lugar de la cita de ASV. En esta lectura revisé las hipótesis de esos resultados que necesita N348 y las deducciones efectivas. Para las verificaciones anteriores de la separación y del argumento de N328 remito a [mi lectura de N326](revisar_separacion_airy.md), §§2–5, y a [mi lectura de N340](revisar_matriz.md), §2. No reaudité desde el comienzo las demostraciones de los insumos ni todos los trabajos externos. El alcance del dictamen es la inferencia de N348 a partir de esas piezas.

## 2. Cortes y controles uniformes, líneas 7–68

### 2.1. El intercambio de leyes

Los relojes son ordinarios y el premio se cuenta en $(Ts,Tt]$ según [01, 5–22](../prueba/01_modelo.md). La fila de corte para una coordenada real $z$ es $i_s(z)=\lfloor\theta+cTs+\tau T^{2/3}z\rfloor$. Recorre todas las filas y da la misma fila en ambos tramos. El término de centrado $r\Delta i-T\Delta s\,v_{\rm forma}(r)$ es aditivo. Así la composición cruda con el centro $A$ da la ley en el corte $s$. Con el centro $R$ se compone primero el pasado y se obtiene la ley en el corte $t$, por [DOV v7, definición 10.1](https://arxiv.org/pdf/1812.00309v7#page=54). La independencia de losas se usa para los cortes deterministas. En ambas comparaciones se puede dejar fijo el par pasado de referencia y futuro de OSBD. No se necesita un acoplamiento de todo el intercambio a tiempos simultáneos.

Hacia una fila final de OSBD el conjunto de filas de origen viables es finito y no vacío casi seguramente por alcance de Poisson y permanencia. Por tanto en cortes interiores los supremos mixtos son reales, incluso si una celda semiabierta sólo da el valor en el límite. Cuando se prueba la lista de OSBD directa en el primer extremo se retira el fallo de acceso. Sólo entonces vale reemplazar el premio por $H^+$. Los supremos son medibles por celdas y densos con extremos. Para una duración $w$ y $S=Tw$, la fase transformada se comprueba sin error de fila mediante
$$
 i_{s+wu}(w^{2/3}z)-\lfloor\theta+cTs\rfloor
  =\lfloor\{\theta+cTs\}+cSu+\tau S^{2/3}z\rfloor .
$$
El factor de altura para volver a las unidades globales es $w^{1/3}$.

### 2.2. Módulos y localización

En una caja fija a tiempos cero y uno el máximo de los incrementos de aristas espaciales diádicas al nivel $j$ cuesta $C_p2^{-j(1/2-2/p)}$ en norma $p$ por [60, 168–196](../prueba/60_compacidad.md). Basta $p>2000$ para sumar con pesos $2^{0.499j}$. Se obtiene el módulo del interpolado por encadenamiento y, por debajo de la malla final, por interpolación bilineal. El error con el campo con piso cuesta $C_p S^{-1/40}$ en el supremo. Así sirve $c_*=1/50$ en (Módulo) de [N340, 58–64](potencia_matriz.md). Las dos coordenadas están cubiertas, incluida la de entrada. Los redondeos de fase admiten los mismos controles. [61, 37–65](../prueba/61_conversion.md) y [74, 5–20](../prueba/74_osbd.md) fijan las unidades y sus cotas. En la referencia se usa [DOV v7, proposiciones 10.5–10.6](https://arxiv.org/pdf/1812.00309v7#page=57), con la parábola restituida después del traslado.

En una carta centrada en filas $p_0,j_0$ con $c'=(j_0-p_0)/S=v_{\rm forma}'(r')$, trasladar por $-p_0$ y tomar fase cero reproduce ambas filas si se usan como posiciones los argumentos de los dos pisos originales menos $p_0,j_0$ respectivamente, divididos por $\tau' S^{2/3}$. Para desplazamiento $m$ en filas, la corrección del numerador al volver al precio $r$ es
$$
 (r-r')(m-c'S)
  -S\left(v_{\rm forma}(r)-v_{\rm forma}(r')-c'(r-r')\right).
$$
A duración $w\ge\gamma$, en radio $4L$, vale $|c'-c|+|r'-r|\le C v^{800}T^{-1/3}$. El costo absoluto corregido en unidades globales es $\le C v^{1600}$ y la parte que cambia a distancia $b$ es $\le C v^{800}(b+T^{-2/3})$. Bastan $O(v^{1500})$ cartas solapadas, pues en cada eje hay $O(1+L\gamma^{-2/3})$. Para el competidor que usa las posiciones de la propia consulta, en módulo $\le v$, el costo de parábola es $O(v^2/\gamma)=O(v^{202})$. La variación de $k$ no aumenta el radio de las cartas.

En $[-4L,4L]$ se pueden tomar las cotas de altura $C v^{5000}$ y, a distancias $\le b$ con $q\le b\le1$, de oscilación $C v^{5000}\sqrt b$ en $H_i$ y $C v^{5000}b^{0.499}$ en $G_i$. En $H_i$ se usa $\log(1/q)\le V$ y la cancelación de $s^{1/3}$ con la raíz de $s^{-2/3}$ en el compensado. Para distancias mayores que el ancho de carta se absorbe en la potencia de $v$ la inversa de ese ancho a la potencia del módulo. Se pide umbral $v$ o $V$ en las cartas y órdenes de Markov suficientemente grandes. En acceso se puede unir sobre todas las filas físicas. La desviación de velocidad es $O((1+LT^{2/3})/(Tw))$ aun para $w=d$ y la cola por pareja es $C e^{-c' Tw}$. Para los demás controles sólo hay uniones sobre cartas, ventanas y etiquetas.

Por (Tramo) y (Puente-E) de 60, 24–71 y 97–117, y (Global) de [70, 44–51](../prueba/70_interfaces.md), en las unidades de cada duración se dispone en una ventana final unitaria de techo $Z-32|x'-z'|$ con el origen libre y de piso diagonal $-Z$, quitando la falta de acceso. Se puede trasladar el eje. Para un origen fijo se pueden pedir los controles $v(1+|n|)^{1/4}$ en las ventanas finales con índice $n$ desde ese origen y absorber el crecimiento en parte del descuento. Esto da (Un extremo) para ambos sentidos. Para el centro se usa también el índice desde cero y, en $|z|\le L$, umbral $v$ en $O(1+L/\ell)$ ventanas. Resultan las tres líneas de N326, 254–257, con el mismo costo rápido por momentos. En estas deducciones no interviene (Ventana) a parámetro polinómico.

El piso $-C v^{300}$ en $x=z=y_i$ compite con el techo global
$$
 C v^2+C v(1+|z|)^{1/4}-8|x-x_i|-8|z-y_i|
$$
y excluye $|x|$ o $|z|$ mayores que $L/2$. Dentro de $[-2L,2L]$ la pendiente efectiva de la suma de oscilaciones de $H_i$ en celdas de longitud $q$, frente al descuento $1/\sqrt\ell$, cuesta $C v^{5000}\sqrt{\ell/q}$. Fuera de esa caja basta $L/\sqrt\ell\gg v^{5000}$ para $|z|\le L$. Así en el centro bastan $|x-z|<q$ y el cambio de la altura es $O(v^{5000}\sqrt q+v\sqrt\ell)=o(\alpha)$. Se obtiene (Base gruesa) por el módulo en radio $r_0$ y porque el recorte de $b$ no actúa en este control. Se puede tomar una sucesión que aproxime $m_i$ si el supremo no se alcanza.

### 2.3. Contacto en la ley original

La comparación de [N340, 104–150](potencia_matriz.md) exige una columna de OSBD, sin condicionar en los resultados de su exploración. A centro $z$ y destino $y_i$ deterministas se toman $p_0=i_t(z)$, $j=i_1(y_i)$, $p(u)=i_t(u)$, $w=1-t$ y $S=Tw$. Se cumple $j>p(u)+1$ en la ventana de radio $R_*=V^{-30}$. En [60, 158–166](../prueba/60_compacidad.md) la inversión usa un máximo con el vecino. Retirarlo en ambos lados cuesta el módulo a una fila más el precio de esa fila en las unidades correspondientes. Esto se controla simultáneamente en una carta. La familia invertida es una sola semilla desde $-j$, trasladada a cero, a precio $r'$ elegido para $p_0,j$. Las posiciones son
$$
 u'=\frac{p_0-p(u)}{\tau' S^{2/3}},\qquad
 \lfloor c'S+\tau' S^{2/3}u'\rfloor=j-p(u).
$$
Caben en un compacto fijo por $w^{-2/3}R_*\ll1$. El rango de $|y_i|$ hasta $v$ no altera ese compacto.

En los incrementos se añade $(r'-r)(p(u)-p_0)/(\sigma T^{1/3})$. Por (Tasas-interiores) de [N245, 5–19](../alternativas/potencia.md), con un exponente común $\omega\in(0,1]$ para $v_{\rm forma}'',\chi,\sigma,\tau$, se obtiene
$$
 \begin{aligned}
 u'&=-(u-z)w^{-2/3}+O(v^{5000}T^{-\omega/3}),\\
 \sigma'/\sigma&=1+O(v^{5000}T^{-\omega/3}),\\
 \frac{(r'-r)(p(u)-p_0)}{\sigma T^{1/3}}
 &=2(y_i-z)(u-z)/w+O(v^{5000}T^{-\omega/3}).
 \end{aligned}
$$
La última igualdad usa $c'-c=\tau(y_i-z)/(wT^{1/3})+O(1/S)$ y $\tau^2=2\sigma v_{\rm forma}''(r)$. El signo coincide con el de la restitución de la parábola de la columna de referencia por [DV v4, proposición 14.1](https://arxiv.org/pdf/2104.08210v4#page=108).

A barrera continua fijada por el pasado se parte el ancla de la semilla en $O(\ell^{-4})$ intervalos $(a,b]$ de ancho $\le\ell^3$ en $(-2\ell^{-1},2\ell^{-1}]$. Las colas cuestan $e$. En cada intervalo se usa el extremo superior para los techos y se resta el rectángulo con ancla $\le a$ del de ancla $\le b$. [N321, 7–24 y 336–343](mejora_semilla.md) da costo total $C\ell^{-4} S^{-\rho_s}$, con $\rho_s>0$ uniforme en el compacto ampliado de precios. No se cuenta el número de posiciones, incluso si se repiten. En la referencia se devuelve el ancla real y se usa el módulo de una curva en un compacto para absorber los cambios de argumento. Se puede pasar por las listas crecientes a un denso con extremos. Para OSBD se incluye la convención por derecha. Esto da (Columna) con margen $C\ell^2$ bajo las elecciones de §8.

Para pagar el evento de 59, se cubren los posibles intervalos por $O(1+L/r_0)$ intervalos deterministas de longitud $Q=(C_0+2)r_0$. Si $H_k-H_1$ varía y el índice activo es $i$, varía al menos una de $H_k-H_i,H_i-H_1$. Se toma respectivamente la punta izquierda o derecha de la celda. Por el módulo, en esa punta $z$ el déficit es $\le11\beta$ y por tanto se tiene en la ventana de radio $R_*$ el test de incrementos con barrera $11\beta-H_i(u)+H_i(z)$. Se ha quitado ya la condición que usaba el máximo con la columna de OSBD. Sólo se retiene la variación, medible en el pasado, al usar (Columna). En el segundo caso se reflejan las dos losas cuando ambas son de referencia.

Se cumplen $s,w\ge V^{-1}$, todas las posiciones de la prueba son de módulo $\le V$, $Q\le V^{-1000}$, $\log(1/Q)\le V$ y $11\beta+C\ell^2=O(Q^{0.49})$. El margen del último exponente es $0.485-0.974\cdot0.49=0.00774$. La cota por celda de N326, en la versión de [mi lectura, 92–115 y 165–197](revisar_separacion_airy.md), es $C V^{80}Q^{1.55}+e_V$. En ella caben los $C V^{21}(Q^{0.39})^{1.49}$ de [N328, 97–103](disjuntas.md) para dos variaciones, multiplicados por $C V^{54}Q^{0.98}$ del contacto y $O(V)$ intervalos. La otra rama cuesta $C V^{36}Q^{1.57}+e_V$. Se deja $e_V$ a cualquier orden fijo una vez elegido $\epsilon$. Al unir sólo en los dos extremos, los $k$ índices y las celdas, queda
$$
 \mathbb P(\mathcal B)\le C k L V^{80} r_0^{0.55}+e
                       \le C v^{49401} r_0^{0.55}+e .
$$
En rigor sirve el mayorante medible por la unión anterior. La estimación vale antes de seleccionar listas. Si todos los orígenes coinciden se omite este costo.

## 3. Taylor y la regla de marcas, líneas 70–133

### 3.1. Derivadas y pesos

La densidad de suavizado tiene $k$ factores, pero cada derivada parcial de orden $p\le4$ afecta a lo sumo $p$ de ellos. Los demás se integran a uno. Sale $C_p v^p$ en norma integral aun con repeticiones de coordenada. El desplazamiento en norma máxima es $\le1/v$, sin sumar desplazamientos. El test suavizado sigue siendo 1-Lipschitz en esa norma. Se mantiene el mismo test durante todo el intercambio y se paga el suavizado en los dos extremos.

Uso $B=2\beta$ y el vector $d_i(P)=\operatorname{clip}_{[-B,B]}(X_i(P)-b_i)$. Cambiar la evaluación a $b+d(P)$ cuesta a lo sumo dos en el evento de fallo del control simultáneo. Taylor sobre el segmento da resto $C k^4v^4 B^4$ y a lo sumo $\sum_{p=1}^3 k^p$ términos no constantes, escribiendo si hace falta los índices ordenados. Cada coeficiente $\psi$ satisface las cotas de 95 por la suma de las primeras parciales de esa derivada. No se deriva la operación de tomar y recortar el máximo.

Como $[b_i-B,b_i+B]\subset[-R_0,R_0]$ para $\ell$ pequeño, la integral de 100–103 resta la variación de la potencia desde el desplazamiento recortado hasta $B$. Para $X-b<-B$ queda $(-B)^m$, incluso si $m$ es par. La expansión de cada producto da a lo sumo siete términos con salida y uno sin ella. Este último y el de grado cero coinciden en las dos leyes, ya que $b$ usa sólo el pasado y el futuro. Para cada $S\ne\varnothing$,
$$
   \int |W(b_S,a)|\,da=2^{|S|}B^p,\qquad
   \|W\|_\infty\le C B^{p-|S|}.
$$
Se integra contra Lebesgue en las distintas coordenadas de $S$. Los niveles son externos al núcleo central.

### 3.2. Geometría de una lista

Una lista de marcas admisible determina todos los nodos visitados. No hay que registrar qué índice causó cada marca. El salto de longitud $r'$ omite estrictamente su interior. Si sobrepasa $L$, el intervalo de salidas de esa marca llega a $L$. En lo demás, fuera de $C$ dentro de la ventana, hay un nodo visitado sin marca a distancia $\le h'$. El margen $\eta$ cubre $\alpha+o(\eta)$ y asegura las desigualdades de todas las etiquetas de $S$. Por localización del supremo global, fuera de la ventana no puede aparecer una violación si no hubo ninguna dentro. Esto permite eliminar las listas sin marcas al comparar las dos leyes, pagando sólo fallos rápidos.

En cada intervalo ampliado de una marca $p'$ se visitan a lo sumo los cinco nodos de $[p'-4h',p']$ y los cinco de $[p'+r',p'+r'+4h']$. La unión tiene $\le10M$ visitados. Al fusionar los intervalos que se tocan, la longitud total sigue siendo $\le M(r'+8h')\le2M r_0$ y hay $\le M$ componentes. La malla $\mathcal N$ tiene paso $\ge r_0/2$ y aporta a lo sumo $4M+M=5M$ nodos en ellas. Cada $z\in C$ dista $\ge3h'$ de los extremos de su componente y $\ge2h'$ del complemento del respectivo $K_j$. La ampliación sin recorte en los extremos de la ventana garantiza esto también en $\pm L$.

### 3.3. Listas largas

Si hay más de $12000$ marcas y el producto de salida vale uno, salvo $e$ todos los $m_i$ de $S$ son $\le a_i+\alpha$ y alguna de las etiquetas de $S$ tiene más de $4000$ marcas separadas por $r_0$. Uso [N340, 187–222](potencia_matriz.md) con celdas de largo $p_0=r_0/4$. En una de cuatro clases hay mil celdas con supremo en $[a_i-\eta,a_i+\alpha]$, sin ningún exceso en la clase. Se asigna una sola celda a un punto de frontera. La prueba se hace para una etiqueta y clase fijas, sin condicionar en que la exploración haya dado esas celdas.

Al ampliar cada celda por $p_0$ a ambos lados, los intervalos de esa clase son disjuntos. Fijados columna, líneas inferiores y exterior de la primera, y luego los residuos de la descomposición en N340, 198–202, las variables $Z_j$ que desplazan el tercio central son normales de varianza $p_0$, independientes y truncadas por abajo. El coeficiente de $Z_j$ en la curva es no negativo en toda la ampliación y uno en el tercio central. La traslación del origen hasta $|x_i|\le v$ no cambia esta propiedad del puente. En la ley inicial $|Z_j|\le D\sqrt{p_0}$ simultáneamente salvo $e$, con $D=Cv^{5000}\le\ell^{-0.001}$. Sólo se retiene este recorte en la prueba de éxito de una celda, sin condicionar en el éxito de ese control global.

Si $P_j$ es la probabilidad condicional de exceso y $Q_j$ la de éxito con recorte, la truncación se cancela en el cociente y sólo puede reducirlo. Para éxito posible el techo normalizado está a lo sumo en $D+(\alpha+\eta)/\sqrt{p_0}$. Integrar el cociente de densidad a cola derecha en esa franja da
$$
 Q_j\le C(1+D)(\alpha+\eta)P_j/\sqrt{p_0}
     \le C\ell^{0.006}P_j .
$$
Con $m=1000$ y $U=\sum_jP_j$, la suma en subconjuntos de $m$ éxitos y ningún exceso fuera cuesta $\le (C\ell^{0.006})^m U^m e^{m-U}/m!\le C_m\ell^6$. Basta $\ell^5$ tras la unión. Para descartar estas listas se usa el volumen $\le C\ell^{-3}$ de los niveles, $|\psi|\le Cv^3$, $\sup|W|\le C$ y la cantidad de monomios. Resulta $C v^6\ell^2+e$ por paso, sin una enumeración de las listas largas.

## 4. Eliminar actualizaciones para toda la derivada, líneas 135–161

### 4.1. Qué se conoce en el exterior

Para cada $S$ elijo $i_*\in S$ determinista. Sólo se representa la hoja del pasado, que se puede realizar desde un único ensamble parabólico en las coordenadas
$$
  a=(x_i-x_{i_*})/s^{2/3},\qquad u=(z-x_{i_*})/s^{2/3}
$$
y con factor vertical $s^{1/3}$. Por [DV v4, teorema 14.2, (14.3)–(14.4)](https://arxiv.org/pdf/2104.08210v4#page=108) la primera curva es la fila del origen cero y los dos signos de $a$ se representan con el mismo ensamble. Para $a<0$ se refleja el argumento de todas las curvas y se lee hacia la izquierda en la coordenada original. No hay que acoplar dos ensambles condicionados a coincidir en su primera línea.

Trabajo para una lista determinista y, primero, para $a>0$ racional en las unidades del ensamble. Sean $A_1$ la primera curva, $M(u)=S_{\rm Airy}(a,u)-A_1(u)$, $u_0$ racional estrictamente anterior a las ventanas y nodos de interés, $Y_n(x)$ la última pasada a línea dos desde $(-\sqrt{n/(2a)},n)$ y
$$
 D_n(u)=\sup_{-\sqrt{n/(2a)}\le x\le u}\{Y_n(x)-A_1(x)\}.
$$
Separar el último salto da este máximo al restar $A_1(u)$. $Y_n$ sólo necesita las líneas inferiores. Las diferencias $D_n(u)-D_n(u_0)$ convergen a $M(u)-M(u_0)$ por estabilización en racionales y luego por monotonía y continuidad en $u$. En particular $D_n(u_0)$ es exterior para todo $n$ suficientemente grande.

Para el nivel absoluto basta el promedio sobre $-m$ con $m\to\infty$ en (14.4), suprimiendo los finitos $-m>u_0$. En efecto el promedio de $S_{\rm Airy}(a,-m)+(-m-a)^2$ tiende a $\mathbb E A_1(0)$ por el argumento de [DV, p. 110](https://arxiv.org/pdf/2104.08210v4#page=110) y la [mezcla fuerte de Corwin y Sun, proposición 1.13](https://arxiv.org/pdf/1405.0464v2#page=4), que implica ergodicidad también para el paso entero inverso. Cada diferencia $S_{\rm Airy}(a,u_0)-S_{\rm Airy}(a,-m)$ se recupera leyendo la primera curva sólo hasta $u_0$. Queda probado que $M(u_0)$ es exterior. El inicio en el lado negativo se lee, con el mismo argumento, desde la derecha original.

### 4.2. Propagación sin codificar las $k$ diferencias

Escribo $M^{(n)}(u)=M(u_0)+D_n(u)-D_n(u_0)$. En un segmento $[c,u]$ exterior en el sentido de lectura,
$$
 M^{(n)}(u)=\max\left\{M^{(n)}(c),\quad
   M(u_0)+\sup_{c\le x\le u}(Y_n(x)-D_n(u_0)-A_1(x))\right\}.
$$
El segundo término es exterior. Su límite superior $K(c,u)$ da $M(u)=\max(M(c),K(c,u))$ porque el primer término converge. Se admite $K=-\infty$. Para un origen real se pasa por racionales deterministas y se vuelve a tomar el límite superior de los términos exteriores, usando continuidad de la hoja en el origen. La escala vertical positiva conserva la fórmula. Si el origen coincide con el de la base la diferencia es directamente cero.

Comparé la regla de 149 con el siguiente recorrido para cada índice.

1. Desde el nodo inicial se propaga hasta la entrada de la primera componente en su orientación. En cada brecha exterior los nodos necesarios pueden calcularse directamente desde la punta anterior con $K$ exterior.
2. Al entrar en una componente se copia el valor aproximado de entrada en **toda** ella, incluida la punta de salida. Para un nodo estrictamente posterior se vuelve a usar la actualización exterior desde la punta de salida. No hace falta que el perfil modificado sea continuo allí.
3. En un segmento exterior la diferencia entre el valor verdadero y el aproximado sigue siendo no negativa y no aumenta, por la monotonía y la contracción del máximo con un mismo escalar. En $J_j$ aumenta a lo sumo en $|\Delta_{J_j} M_i|$. Por el orden de las abscisas y el [cuadrángulo de DOV, lema 9.1](https://arxiv.org/pdf/1812.00309v7#page=46), este último valor es $\le\Delta_{J_j}(H_k-H_1)$ en cualquiera de las dos orientaciones.

Al sumar se obtiene (Omitir). Cada valor aproximado en cada nodo y cada constante $\bar M_{ij}$ son exteriores. La fórmula vale en la misma muestra para todas las listas de ese $S$, pues los datos a cada tamaño son finitos y los límites usan sucesiones deterministas. En las realizaciones nulas de los límites se pueden poner valores arbitrarios medibles. Los códigos finitos para las diferencias verdaderas de $S$ se elegirán después, sin imponer una aproximación cuantitativa a las de las demás etiquetas.

En los controles de §2,
$$
 W_J\le C_M v^{5000}\sqrt{r_0}=o(\beta),\qquad
 \|\bar b-b\|_\infty\le W_J .
$$
La segunda cota usa el máximo de la red común y el recorte, ambos contractivos. Toda la dependencia interior de $\bar b$ se reduce a los valores de $H$ en los $\le5M$ nodos interiores de $\mathcal N$. Cada uno sirve para todas las etiquetas, aunque sean distintas las funciones del exterior que se le suman. Leer más valores del exterior puede aumentar el trabajo de cálculo, sin aumentar la dimensión de la integración firmada.

## 5. Qué se paga antes de enumerar, líneas 163–186

Para cada monomio y vector $a$ hay una sola lista verdadera. Mantengo esa decisión y $W(b_S,a)$ sin cambios. Si $W_J=0$, (Omitir) da $\bar b=b$ y, en cada componente, $H_i=H+\bar M_{ij}$. Para $z\in C\cap J_j$ las dos acciones centrales sólo miran $|x-z|<q$ dentro de $J_j$ en el evento bueno. Las pruebas originales y las reducidas coinciden. Si $W_J>0$ y el peso no es cero, en cada marca algún $i\in S$ satisface
$$
 H_i(p')+G_i(p')\ge a_i-\eta
  \ge b_i-B-\eta\ge m_i-4\beta .
$$
Una componente con variación contiene una marca y tiene longitud $\le2Mr_0$. Por tanto ocurre $\mathcal B$ de §2.3 con $C_0=2M$. Puede usarse el mismo mayorante para todos los niveles y listas.

Para $p\ge2$, el costo absoluto del cambio de derivada y producto tras integrar niveles es $\le C v^p B^p\mathbf1_{\mathcal B}$ en el evento bueno. Para $p=1$ se tiene $S=\{i_*\}$, $H=H_{i_*}$ y $\bar M_{i_* j}=0$. El test de salida en $C$ es exactamente el de esa consulta incluso si $W_J>0$. Sólo se altera la derivada, por $\le C k v^2 W_J\le C_M k v^2\beta$. La integración del peso da el otro factor $B$. En ambos casos sirve $C v^3\beta^2\mathbf1_{\mathcal B}$ por término. El fallo de controles cuesta $e$ por el módulo de los tests y el peso integrado.

La dependencia de la lista en $a$ no impide aplicar $\int |W|=2^{|S|}B^p$, pues se usa una cota simultánea en la lista verdaderamente elegida y se mantiene el centro $b_S$ original. Hay $O(k^3)$ monomios y un número acotado de subconjuntos de cada uno. Sumando y aplicando §2.3 el costo es
$$
 C v^{49407}\beta^2 r_0^{0.55}+e
       = C v^{49407}\ell^{1.5057}+e .
$$
Aquí termina el uso de la rareza de la variación. Se evitó condicionar en la selección de una lista y exigir la ausencia de variación en un término de barreras.

## 6. Representación y prueba de salida a lista determinista, líneas 188–218

### 6.1. Recuperación de la medida verdadera

Para una lista prefijada sin condicionar en su selección, el exterior comprende las líneas inferiores, la primera fuera de los interiores de las componentes y el futuro. Bajo esa información las porciones de $H$ en los $J_j$ son puentes independientes de difusión dos sobre su segunda curva. Se puede remuestrear toda la envolvente y fijar después los huecos. La difusión se conserva por el cambio de unidades. Uso la [propiedad de Gibbs en Dauvergne v4, §2.2](https://arxiv.org/pdf/2302.00097v4#page=12). La identificación de las demás filas desde el ensamble es parte de la representación. No se fija por separado su exterior verdadero, que podría informar sobre los tramos que se remuestrean.

La aceptación $Z_j$ de cada puente tiene $\mathbb E Z_j^{-1}\le C$ por [N340, 329–345](potencia_matriz.md), ya que $|J_j|/s^{2/3}\le2Mr_0v^{400/3}=o(1)$. Para la especialización de una línea revisé en [mi informe anterior, 205–223](revisar_matriz.md) la identidad de cociente de aceptaciones, la subida de los extremos y el uso de (O2) de N328. Basta Markov y unión para $Z_j\ge\ell^{D_2}$, con fallo $\le C M\ell^{D_2}$. El corte se hace en la ley original del exterior. No se usa independencia de las aceptaciones.

Con $U_j=f(u_j)$, $W_j=f(w_j)$ y $\Delta_j=u_{j+1}-w_j$, el cambio de los niveles interiores a $c_j+U_j,c_j+W_j$ tiene jacobiano uno. La medida $\mu$ de nivel Lebesgue y browniano bilateral se puede reanclar en $u_1$. Su densidad de puntas es
$$
 \prod_j g_{w_j-u_j}(W_j-U_j)
 \prod_{j<n} g_{\Delta_j}(U_{j+1}-W_j).
$$
En el puente de $J_j$ entre $a'_j,b'_j$, antes del orden, la densidad de las puntas es
$$
 \frac{g_{h'}(c_j+U_j-a'_j)\,g_{w_j-u_j}(W_j-U_j)\,
       g_{h'}(b'_j-c_j-W_j)}
      {g_{|J_j|}(b'_j-a'_j)} .
$$
El cociente de los productos, multiplicado por $\prod_j Z_j^{-1}$, es (Puentes unidos) de [N340, 349–374](potencia_matriz.md). Se impone el orden en los $J_j$ verdaderos, con desviaciones libres independientes en los conectores. La normalización corresponde a la integral conjunta en esas desviaciones y en $f$. En los huecos entre $K_j$ quedan puentes libres dadas sus puntas, y en las dos semirrectas exteriores, incrementos brownianos libres.

### 6.2. Huecos y test único

Tomo los cortes de [N340, 378–386](potencia_matriz.md) a precisión $\ell^{2N}$, por separado en los dos conectores. En la ley original de $H$ valen con ese costo por (O2) de [N328, 124–157](disjuntas.md). Para longitud $b$ de componente o conector, la raíz del factor de escala espacial en $b/s^{2/3}$ se cancela con $s^{1/3}$ y la variación parabólica es $O(v^{800}b)=o(\sqrt b)$. La constante común de los cortes se denota $C_N\ge1$.

La recurrencia de los $c_j$ da $a'_{j+1}-c_{j+1}=b'_j-c_j$. Aun si dos componentes casi se tocan,
$$
 2h'\le\Delta_j\le5L,\qquad
 |U_{j+1}-W_j|\le2C_N\sqrt{h'\log(1/\ell)}.
$$
En una celda de longitud $q$ la cuerda de ese hueco cambia a lo sumo en $C_N q\sqrt{\log(1/\ell)/h'}=o(\sqrt q)$. Para la desviación libre basta representar el puente por un browniano menos su cuerda y usar reflexión con unión sobre un número polinómico de celdas. El mismo control de oscilación $C_Mv^{5000}\sqrt q$ vale en los $K_j$ por $H$ y en las extensiones brownianas dentro de $[-2L,2L]$. Las piezas tienen largo mucho mayor que $q$. Fuera, desde cada punta extrema $x_0$, se puede pedir $|f(x)-f(x_0)|\le v+|x-x_0|$ salvo costo $2e^{-v}$ por semirrecta. Estas cotas se usan con la medida que recupera la ley verdadera y sobre los cortes indicados. Sus fallos adicionales se estiman antes de desarrollar cajas.

La misma comparación con el descuento del centro que en §2.2 deja sólo $|x-z|<q$ para la acción sobre $f$ en $z\in C\cap J_j$. Este entorno está dentro de $K_j$, donde $H=c_j+f$. La acción sobre $H$ también está localizada. En consecuencia, las pruebas reducidas se escriben
$$
        (P f)(z)\le
        \min_{i\in S}\{a_i-G_i(z)-c_j-\bar M_{ij}\}
                    \quad(z\in C\cap J_j).
$$
Este mínimo es un único techo fijado a exterior, lista y niveles dados. El signo de $c_j$ y de $\bar M_{ij}$ es negativo porque ambos se sumaron del lado de la acción. No se cuantiza el techo ni se necesita una cota de la masa en una franja de salida. Los conectores e intervalos vacíos de marcas no se desactivan como posibles orígenes de la acción sobre $f$.

Los recortes de alturas de $G_i$ y de puntas exteriores de $H$ son exteriores. Lo mismo vale para las constantes $\bar M_{ij}$. La estimación para descartar un exceso de esas constantes viene de (Omitir) y las cotas verdaderas en la ley original. No se agrega al integrando una restricción sobre $W_J$ ni sobre las alturas interiores verdaderas para justificar el descarte.

## 7. Códigos, signos y errores, líneas 213–247

### 7.1. Dimensión y estabilidad

Hay $\le15M$ nodos interiores entre las dos mallas por §3.2. El total de variables reales de los códigos admite la cota
$$
 \underbrace{2M+15M}_{\text{puntas de } f\ \text{y nodos de }H}
       +\underbrace{3(2M+15M)}_{\text{diferencias de }S}
           =68M .
$$
El término $2M$ dentro del paréntesis de las diferencias corresponde a las puntas de $J_j$. Los demás nodos, aunque sean numerosos, se leen en el exterior desde la punta anterior. Para la derivada completa no se añaden otras diferencias. Una misma altura codificada de $H$ en la malla gruesa se suma a todos los $\bar M_i$ que hagan falta. No hay una descomposición de las decisiones en un producto de pruebas independientes para las $k$ coordenadas.

Para cada lista, $S$ y parámetros deterministas se eligen racionales y luego profundidades finitas de (Corridos) a error simultáneo $\xi$ salvo $\ell^{2N}$ en los nodos de ese paréntesis. La existencia resulta de la convergencia de §4.1 y continuidad en el origen. Los índices se fijan antes de integrar en $a$, en el exterior o en los conectores. Sólo hace falta que existan para cada elección determinista. Los costos posteriores son independientes de sus tamaños.

El código de paso $\xi$ agrega a lo sumo $\xi$ a ese error. En los nodos exteriores se propaga el valor de la punta verdadera codificada, con error $\le2\xi$ por contracción. La lectura de $H_i$ y de $b_i$ para $i\in S$ tiene error $\le3\xi$. Para $\bar b$ en todas las coordenadas el error es $\le\xi$, de modo que el cambio de derivada cuesta $C k v^{p+1}\xi$. En estos errores se mantiene la operación exacta de máximo con los posibles $K(c,u)$ exteriores grandes.

Para una lista fija, su indicador se decide comprobando los signos en sus nodos visitados. Un cambio requiere que, para alguno de ellos, $a_i$ caiga a distancia $\le3\xi$ de $H_i(p')+G_i(p')+\eta$, salvo los fallos anteriores. Los saltos de $W$ sólo agregan franjas de ese ancho junto a $b_i\pm B$ para $i\in S$. Estos centros verdaderos no dependen de $a$. En el resto el peso cambia en $O(\xi)$ porque el grado es fijo y las potencias sólo se leen dentro del soporte en cada factor activo. Si los dos pesos son cero no hay costo. La cota de volumen $C\ell^{-D_4-3}\xi$ cubre las franjas, incluso con empates o abscisas repetidas. No se requiere densidad de los máximos ni de los incrementos de la hoja.

### 7.2. Desarrollo como pruebas de barreras

Para codificar $H$ o $f$ uso intervalos $[a,b)$ y la diferencia de las pruebas inferiores $\ge a,\ge b$. Para $M^{(n)}$ uso $(a,b]$ y la diferencia de las superiores $\le b,\le a$. En unidades del ensamble, para $b\ge M(u_0)$,
$$
 M^{(n)}(u)\le b
 \quad\Longleftrightarrow\quad
 A_1(x)\ge Y_n(x)-D_n(u_0)+M(u_0)-b
                 \quad(u_0\le x\le u).
$$
Si $b<M(u_0)$ es imposible. Esta transformación respeta el mismo signo en la lectura inversa. Fuera de los interiores de los $J_j$ se verifica sólo información exterior. En $K_j$ se resta $c_j$. En el conector con punta interior $p$ la altura es
$$
    (1-t)H_{\rm ext}+t(c_j+f(p))+\text{desviación},\qquad 0\le t\le1.
$$
Para $t>0$ queda una cota inferior en $f(p)$ y para $t=0$ un dato fijado. El supremo de las cotas se toma si hay varias. Los máximos que forman $Y_n$ son de líneas inferiores ya fijadas. No se enumeran sus saltos.

La misma reducción vale para el orden de Gibbs. Antes de fijar desviaciones de conectores se puede pasar al orden débil. A extremos con separación estricta, descomponer el puente libre en una normal por la función triangular positiva en el interior más un residuo independiente muestra que tocar sin atravesar exige un valor único de la normal dado el residuo. El cambio cuesta cero en la integral verdadera. No se deduce de esto que los máximos corridos carezcan de átomos.

### 7.3. Recortes y paso a listas numerables

Primero se fija $U=\ell^{-D_3}$ y se exige $f\ge-U$ en todos los $K_j$, incluidas sus puntas. El fallo se paga en la ley verdadera. En el desarrollo se conserva ese piso junto con el orden. Se desarrollan las variables ajenas a las puntas de $f$, dejando intacto el indicador de su caja. En cada término se pueden elevar las barreras demasiado bajas al piso donde éste actúa.

Si cualquier barrera exige $f(x)>U$ en algún $K_j$, se omite el término. La decisión depende de los umbrales obtenidos, incluso después de dividir por un $t$ muy pequeño en un conector. Con el orden y la caja de puntas todavía exigidos, el error absoluto, aparte del peso escalar acotado, es a lo sumo dos veces la masa verdadera del exceso en esa caja, pues la densidad constante elegida en ella es a lo sumo dos veces la original. Se suman las cajas de puntas disjuntas. La probabilidad de $\sup_{\cup K_j}|f|>U$ admite cualquier potencia necesaria por $f=H-c_j$ en esas piezas y las cotas de momentos de $H$ en la referencia. Los $c_j$ son sumas de una cantidad fija de alturas verdaderas. Para este descarte no se arrastran los fallos de precisión $\ell^{2N}$ de las aproximaciones ni de los cortes de conectores. Se puede así absorber el número polinómico de las otras cajas y de sus desarrollos.

Sólo entonces se desarrollan las cajas de puntas, de niveles ya acotados. Tras ello pueden desaparecer cotas superiores de puntas. Sigue habiendo pruebas inferiores sobre $f$ en los $K_j$, con al menos el piso común, y un techo de salida en el conjunto no vacío $C$. No se introduce un piso de prueba en los huecos ni en las semirrectas.

Las pruebas inferiores se leen en densos con extremos de los tramos de continuidad y con todos los nodos aislados. En los conectores se pueden tomar primero los cerrados $t\ge1/m$ y luego la unión en $m$. Para la salida se añaden los bordes de las celdas de la fila de corte, usando el valor efectivo en cada borde. $G_i$ es escalonado. $(Af)$ es constante en esas celdas y $(Rf)$ es continuo para casi todo $f$ y casi todo núcleo por coercividad con el crecimiento browniano. Estas construcciones dan versiones medibles y respetan el lado de los saltos. Se pueden repetir puntos combinando cotas por máximo o mínimo, respectivamente.

Conservar una prueba $f(x)\ge b$ y otra $(P f)(y)\le g$ desde la primera lista finita da masa finita. La longitud en el nivel de $f=z+\beta_{\rm BM}$ es
$$
    [g-(P\beta_{\rm BM})(y)-b+\beta_{\rm BM}(x)]_+ .
$$
Su esperanza es finita en $R$ por la diagonal y en $A$ por el candidato de permanencia en la fila final, con una coordenada inicial determinista finita. Así la continuidad desde arriba de la medida justifica el paso a listas numerables antes de integrar coeficientes. Basta este control de finitud a tamaño fijo. La diferencia de masas tiene la cota uniforme de [N293, 17–32](../alternativas/finito_barreras.md) que sí es independiente de la cardinalidad.

En unidades de la losa se dividen las posiciones por $\ell$ y las alturas por $\sqrt\ell$. El nivel Lebesgue da $dz=\sqrt\ell\,dz'$ y el browniano reescalado vuelve a tener difusión dos. El costo de cada diferencia es
$$
              C\sqrt\ell\,(Td)^{-\zeta}.
$$
Es válido a exterior, niveles, desviaciones de conectores y código fijados. Los coeficientes son números comunes a las dos leyes. Los errores de las decisiones y del paso al techo único ya se cobraron en la medida original. No quedan en esta comparación condiciones sobre el acierto de las aproximaciones o la geometría del núcleo.

## 8. Un solo exponente de horizonte, líneas 220–267

### 8.1. Orden explícito para las elecciones

Esta elección da una comprobación independiente de los cuantificadores. Las constantes de precio se toman en las ampliaciones compactas necesarias. Los exponentes $\omega,\rho_s,\zeta>0$ proceden respectivamente de N245, N321 y N293.

1. Fijo $\epsilon=10^{-9}$. Los módulos con prefactor $v^{5000}$ pierden $0.000005$ en el exponente de $\ell$. Quedan márgenes $0.000995$ en la pendiente de exclusión a distancia $q$, $0.001003$ en $0.992\cdot0.499-0.494-5000\epsilon$ y $0.001021$ en $0.974\cdot0.499-0.485-5000\epsilon$. Se cumplen las hipótesis de $Q$ y el tamaño de ventana en el ensamble. Los órdenes de los momentos se elegirán después, manteniendo los mismos umbrales.
2. Tomo $D_4=2$, $D_1=3M=36000$. El número total de nodos de las dos mallas es $O(1+L/h)=O(\ell^{-0.992-600\epsilon})$. Elegir a lo sumo $M$ marcas da la cota $\ell^{-D_1}$ para $\ell$ pequeño. Tomo $N=D_1+D_4+31=36033$, $D_2=3N$ y $D_3=10$. Los cortes gaussianos de §6.2 se piden a precisión $\ell^{2N}$ con $C_N$ fijo. El radio $U=\ell^{-10}$ deja margen para los códigos verdaderos, el piso y los umbrales trasladados. En el techo de salida sólo se suman niveles de módulo $\le\ell^{-1}$ con $O_M(v^{5000})$ en los recortes exteriores.
3. Cada derivada de $\log\mathcal D$ en las puntas cuesta $\le C_{M,N}\sqrt{\log(1/\ell)/h'}$ en los cortes, por $\Delta_j\ge2h'$. Sirve $D_6=1$. Con $D_5=7N$ y $\xi=\ell^{D_5}$ la razón de máximo a mínimo de la densidad en cualquier caja de puntas, respetando los cortes rectangulares, es $\le\exp(C_{M,N}\ell^{-1}\xi)\le1+\ell^{2N}$. Se aproxima por un valor de la densidad en la caja. El error total antes de desarrollar es relativo a la masa original, por disjunción de las cajas. A esta precisión se fijan las profundidades de §7.1. En las sustituciones previas al desarrollo basta, por lista y término, la cota
$$
 C\big[
       v^3\ell^{-3}\ell^{2N}
        +v^5\ell^{-3}\xi
        +v^3\ell^{-D_4-3}\xi
     \big]+e
 \le C\ell^N .
$$
Se han incluido los fallos de los cortes de puntas y aceptación, el error relativo de densidad, la aproximación de máximos y las franjas de las decisiones. No se multiplican por el número de códigos.

4. En la caja de puntas,
$$
 \begin{aligned}
 g_{|J_j|}(b'_j-a'_j)^{-1}&\le C_M\ell^{-C_N^2/4},\\
 g_{\Delta_j}(U_{j+1}-W_j)^{-1}&\le C\sqrt L\,\ell^{-C_N^2/2}.
 \end{aligned}
$$
Las dos densidades de conector por componente cuestan juntas $C/h'$ y $Z_j^{-1}\le\ell^{-D_2}$. Adopto los exponentes
$$
 D_{\rm den}=M(D_2+2C_N^2+5),\qquad
 D_{\rm cod}=70M(D_3+D_5+2).
$$
El primero acota $\mathcal D$ por $C_{M,N}\ell^{-D_{\rm den}}$. El segundo da $C_{M,N}\ell^{-D_{\rm cod}}$ para el número de cajas y sumandos, usando $68M$ variables, $O(1+U/\xi)$ intervalos por variable y dos términos por intervalo. Se incluyen los cortes de las puntas como fronteras. El exponente $D_{\rm cod}=211884120000$ es deliberadamente holgado. No depende de $k$, de las abscisas ni de las profundidades de última pasada. Las uniones y descartes de costo arbitrariamente pequeño por momentos se pueden pedir ahora al orden necesario, en particular el del exceso de $f$ de §7.3.

5. En unidades de la losa central bastan posiciones y alturas de módulo $\le C_M\ell^{-11}$ en (Masas). Una elección suficiente para los costos físicos es
$$
 \begin{aligned}
 A_*&>1000,\qquad A_*\omega/3>100,\\
 \rho_s(A_*-200\epsilon)&>4N+10,\\
 \zeta(A_*-3/2)&>D_{\rm den}+D_{\rm cod}+4N+20 .
 \end{aligned}
$$
La primera línea permite los cambios de precio y argumento y los módulos, incluso si se usa exponente $1/3$ para convertir errores de argumento en altura. La segunda absorbe los $O(\ell^{-4})$ rectángulos de la transferencia de columna y sus uniones. La tercera usa $Td\ge\ell^{-(A_*-3/2)}$, cubre el dominio de los tests y deja margen para sus costos totales por lista
$$
 C_{M,N}\ell^{-D_{\rm den}-D_{\rm cod}}
         v^3\ell^{-3}\sqrt\ell\, (Td)^{-\zeta}
        \le C\ell^{2N}.
$$
Los umbrales de los momentos y los órdenes elegidos no dependen de $A_*$. Los posibles precios ajustados quedan dentro de los compactos ampliados para $\ell$ pequeño. La uniformidad es exterior. No se requieren elecciones conjuntas de versiones o de profundidades para un continuo de parámetros.

### 8.2. Suma y dos extremos

La cuenta por paso da, con los prefactores de monomios incluidos,
$$
 C\left(
       v^8\ell^{1.94}
       +v^6\ell^2
       +v^{49407}\ell^{1.5057}
       +v^3\ell^{N-D_1}\right)+e .
$$
El tercer término cuesta $C\ell^{1.505650593}$. Todos los costos son $O(\ell^{1.503})$ y hay a lo sumo $\ell^{-3/2}$ pasos. Sale $O(\ell^{0.003})=O(1/v)$. Los redondeos de $\gamma$ dan $\gamma,1-\gamma$ en la malla y $\gamma\in[v^{-200},2v^{-200}]$.

En el primer extremo se deja común $A_{\gamma,1}(z;y_i)$ y se usa el competidor $z=x_i$. Es la fila del corte $i_\gamma(x_i)$, con avance $cT\gamma+O(1)$ desde el inicio. En el último se deja común $R_{0,1-\gamma}(x_i;z)$ y se toma $z=y_i$. Llamo $a_i$ al competidor en cada caso, sin relación con los niveles de integración. El largo da techo $C v^2$ y piso en ese punto $-C v^4$ por §2.2, pues la duración es $\ge1/2$. El corto da techo $C v^2\gamma^{1/3}-8\gamma^{-1/3}|z-a_i|$ y piso diagonal $-C v^2\gamma^{1/3}$. Así se excluye $|z-a_i|\ge v^{-40}$ porque $\gamma^{-1/3}v^{-40}\ge2^{-1/3}v^{80/3}\gg v^4$.

En la pareja de la consulta el precio corregido del largo está a distancia $O(v T^{-1/3})$. La parte variable de la conversión cuesta $C v(v^{-40}+T^{-2/3})$ y el módulo a esa escala cuesta $C v(v^{-19.96}+T^{-1/50})$. Esto cubre la entrada de la columna de OSBD, incluidos los bordes de celdas. El compensado de referencia y su parábola cumplen la misma cota. Resulta $O(v^{-18}+v^2\gamma^{1/3})$ por comparación en norma máxima salvo $e$ después de la unión en $k$. Por Lipschitz el costo de ambos extremos cabe en $O(1/v)$. La conversión al piso o al condicionamiento en acceso cuesta $O(k e^{-c'T})=O(e^{-c''T})$ por el cono interior y el módulo de los tests.

Finalmente $l=\lceil u^{3/(2\epsilon)}\rceil$ da $u\le v\le2u$ y $\ell^{-A_*}\le2^{2A_*/3}u^{A_*/\epsilon}$. Tomar $a>A_*/\epsilon$ absorbe el factor fijo para todo $u$ suficientemente grande. Con los dos costos de suavizado resulta (Hoja de potencia).

## 9. Del control de hojas al de cuatro variables, líneas 269–289

### 9.1. Redondeo y acceso

Fijo el compacto interior $\mathcal K$, $p\ge1$, $\delta=1/24$, $\lambda>\max(7,1+p/3)$ y $A\ge\max(100,a\lambda)$. Las constantes de esta sección pueden depender de esos datos. En una caja temporal fija con margen uso paso $1/n$ y posiciones en $n^{-3}\mathbb Z$ de módulo $\le2D$, $D=n^\delta$. Para $n$ grande, todos los redondeos inferiores de las coordenadas de las consultas pertenecen a un compacto fijo $\mathcal K'$ de duraciones separadas de cero.

El costo del redondeo en el supremo de cada campo es $O(n^{-1/3+\delta})$ en cualquier norma fija. En $R$ vale por [DOV, proposición 10.5](https://arxiv.org/pdf/1812.00309v7#page=57), con variación Lipschitz de la parábola en la caja ampliada. En OSBD, al nivel diádico $j$ hay $O(2^{4j})$ aristas y la norma $p'$ del incremento máximo cuesta $C_{p'}2^{-j(1/3-4/p')}$. Para $p'>\max(p,4/\delta)$ se suma con pesos $2^{j(1/3-\delta)}$ y se interpola por debajo del último nivel. Se agregan los errores con piso de [60, 181–198](../prueba/60_compacidad.md), de costo $O(T^{-1/40})=O(n^{-1})$. Se obtienen también momentos uniformes de todos los órdenes de los supremos originales. La medibilidad del supremo con piso contra una curva continua en un compacto arbitrario se trata por las celdas de filas y marcas y los márgenes cerrados de 60, 198.

Para cada corte temporal interior de una consulta redondeada se usan los dos tramos completos a sus lados, como en [N319, 50–61](../alternativas/finito_campo.md). En OSBD se emplea (Tramo) con peso en el extremo fijo de la consulta para cada tramo. La pérdida en el descuento por una fila es $O(n^{1/3}T^{-2/3})$. En $R$ se absorbe el término sublineal de (Global) en parte de la parábola. En ambos casos un camino por $z$ en ese corte aporta a lo sumo $C(1+Z)-c|z|$, con todos los momentos de $Z$ uniformes. Con $O(n^2)$ intervalos se puede pedir umbral $n^{\delta/4}$, y el piso global $-n^{\delta/4}$ por los momentos en $\mathcal K'$ y el acceso, a costo $O_m(n^{-m})$ para cada $m$. Cualquier cadena que sale de $[-D,D]$ pierde frente al piso. Esto justifica el recorte simultáneo sin sumar $O(n)$ techos elementales.

### 9.2. Módulo de las hojas de la red

En las unidades de $S=T/n\ge n^A$ las posiciones tienen radio $2D n^{2/3}$, cada extremo redondeado se mueve a lo sumo $n^{-7/3}$ y las alturas vuelven multiplicadas por $n^{-1/3}$. En la carta del centro $(x_0,y_0)$ de una caja fija solapada tomo la fase $\theta_s=\{\theta+cTs\}$ de la losa, $c'=c+\tau S^{-1/3}(y_0-x_0)$, $K=\lfloor\theta_s+\tau S^{2/3}x_0\rfloor$. Las coordenadas
$$
 \hat x=\frac{\theta_s+\tau S^{2/3}x-K}{\tau' S^{2/3}},\qquad
 \hat y=\frac{\theta_s+cS+\tau S^{2/3}y-K-c'S}{\tau' S^{2/3}}
$$
están en una caja fija, son uniformemente Lipschitz y conservan exactamente las filas trasladadas por $-K$. Se tiene $|r-r'|\le C D n^{2/3}S^{-1/3}$ en el compacto ampliado. A umbral $n^\delta$ para (Módulo), sumando el efecto variable del precio, el error en altura por hoja, en sus unidades, es
$$
 C n^\delta\left(n^{-7\cdot0.499/3}+S^{-1/50}\right)
    + C D n^{2/3}(n^{-7/3}+S^{-2/3})
      \le C n^{-1+\delta}.
$$
El término $S^{-2/3}$ cubre el redondeo de los desplazamientos en filas. La parte constante de la corrección de precio se cancela al tomar diferencias. Para la referencia sirven el módulo del compensado y la variación de la parábola. La unión en las cartas y los tiempos es polinómica y los fallos cuestan $O_m(n^{-m})$ a cualquier orden fijo, con acceso exponencial a horizonte $S$ aun después de contar las filas. Esto sustituye el uso de (Ventana) en N319, 91.

Comparar por abajo las cadenas arbitrariamente cercanas al supremo con las redondeadas y por arriba las cadenas de la red con las originales da costo total $C n\cdot n^{-1/3} n^{-1+\delta}=C n^{-1/3+\delta}$. Las cadenas de la red pueden usar el radio $2D$, pues todas son admisibles en el problema inicial. El cálculo con piso en las matrices vale en el suceso de acceso de todas las cajas.

### 9.3. Transporte

En cada losa hay $O(n^{6+2\delta})$ entradas en la matriz de todas las parejas. Esta cantidad y el radio $2D n^{2/3}$ son $\le u=n^\lambda$ para $n$ grande. El requisito $S\ge u^a$ está satisfecho. Por (Hoja de potencia) y [N319, 104–112](../alternativas/finito_campo.md) hay un acoplamiento con costo esperado $\le C n^{-\lambda}$ para $d(X,Y)=1\wedge\|X-Y\|_\infty$. En efecto se puede cuantizar a error esperado $n^{-\lambda}$ por ley en esa distancia, sin límite en el tamaño de la tabla. La dualidad de transporte para masas finitas usa funciones 1-Lipschitz en $d$, que se extienden por el mínimo de conos y, restando una constante, son tests admitidos en la hipótesis. El costo de volver a las matrices completas se paga por triangular.

Las matrices de intervalos elementales son independientes en cada marginal. El producto de tablas tiene por ello las leyes correctas de los códigos completos. Condicionar cada campo original en su propio código completo mediante restricción y normalización a sucesos de masa positiva restituye los dos campos, incluidos todos los datos fuera de las consultas de las matrices. Los eventos geométricos se pagan por las marginales restituidas. No se exige que conserven su probabilidad al condicionar en un código.

La suma de distancias truncadas de las matrices supera o iguala uno con probabilidad $\le C n^{1-\lambda}$. Si es menor que uno, las distancias de todas ellas coinciden con las no truncadas. Toda cadena y por tanto cada máximo discreto cambia a lo sumo en $n^{-1/3}$ en las unidades del campo. En la unión de los fallos, de probabilidad $O(n^{1-\lambda})$, se aplican los momentos de los campos originales en $\mathcal K'$ y Hölder con $p'>p$ tal que $(\lambda-1)(1/p-1/p')>1/3$. Existe por $\lambda>1+p/3$. La contribución en norma $p$ es $O(n^{-1/3})$. Con los redondeos resulta $C n^{-1/3+\delta}$ para el supremo, tanto con la interpolación como con los valores con piso. Se controla la variable supremo con piso sin requerir que el campo escalonado sea una variable aleatoria en el espacio de funciones continuas.

Con $n=\lfloor T^{1/(1+A)}\rfloor$ se cumple $T/n\ge n^A$ y se obtiene
$$
             \rho=\frac{7}{24(1+A)}>0 .
$$
La falta de acceso de la pareja cruda en algún punto de $\mathcal K$ tiene probabilidad $\le C e^{-cT}$ por [60, 185–189](../prueba/60_compacidad.md), acortando las parejas a tiempos físicos enteros. Esto es distinto del control por potencia que se usa para las matrices del acoplamiento. El crudo sin acceso no tiene distancia finita al paisaje.

## 10. Dependencias y límites del dictamen

Rastreé el uso de los resultados cuantitativos para buscar un regreso a la conclusión.

* [N293, 114–196](../alternativas/finito_barreras.md) compara masas en nivel Lebesgue, con las dos orientaciones de [finito_visitas, 92–106](../alternativas/finito_visitas.md). En el sentido inverso usa la referencia. (Adj) en el extremo de ese cálculo se requiere para $R$. Los controles de entrada de [finito_entrada, 3–28](../alternativas/finito_entrada.md) parten del equilibrio ordinario y la geometría de OSBD. La cota uniforme de (Masas) no supone una tasa para una espiga ni para una lista de orígenes.
* En [N321, 222–235, 269–343](mejora_semilla.md) la estimación para una semilla se deduce de esas masas mediante entrada de Airy, barreras y pasos diádicos. Sólo se invoca para la columna invertida, en una carta de posiciones acotadas. La potencia en la regularidad de los cambios de precio se toma de N245. La separación de referencia de N326 §§2–5 y la sustitución por N328 no requieren una ley de OSBD.
* El resultado de dimensión fija de N340 y sus constantes finales no entran. Se usan controles de ventanas, exploración y fórmulas con una primera curva. Los exponentes que en N340 dependían de la cantidad de marcas y del número de diferencias codificadas quedan fijos en §§3–8 de este informe. La etapa de cuatro variables usa directamente la nueva hipótesis de hoja y la parte geométrica y de transporte de N319, con el módulo polinómico en lugar de (Ventana).

Con esas dependencias no encuentro circularidad ni una necesidad de hipótesis cuantitativa sobre la convergencia en la representación de DV. Tampoco se necesita la identificación cualitativa del campo de OSBD. La conclusión se refiere a precio y fase deterministas con uniformidad exterior, sin separación mínima en las consultas. La tasa en el campo es local en compactos separados de la diagonal, para cada orden $p$ fijo. No se obtiene un acoplamiento único en todas las pendientes ni se estiman trayectorias geodésicas. Para edición conviene mantener visibles la condición de lista verdadera en el costo de §5, las dos orientaciones del recorrido en §4 y la distinción entre fallos por lista y fallos antes del desarrollo en §7.

## Archivos de control

Cortes leídos o cotejados en esta revisión. Horas locales de modificación y huellas SHA-256 recalculadas. Las referencias externas corresponden a las versiones de los enlaces del texto.

| Archivo | Líneas | Modificación | SHA-256 |
|---|---|---|---|
| `alternativas/potencia_campo.md` | 1–299 | 2026-12-15T05:13:37.369005-03:00 | `e86719265f23ff2d8981572cef39c4f359c8e6d21dfc31bc196cc63f3a847ebc` |
| `lecturas/potencia_matriz.md` | 1–517 | 2026-12-15T04:56:19.086470-03:00 | `8a0facb39248921963f579d4d2cd68e24860e6ec1a0db993cc3f3fa1bca83f34` |
| `alternativas/finito_campo.md` | 1–144 | 2026-12-15T04:12:29.237358-03:00 | `05e64be471630296cb699c293afe782a15a88aa1746cb46c86eebbb2f14d9108` |
| `alternativas/finito_barreras.md` | 1–197 | 2026-12-15T03:33:52.761764-03:00 | `2b3b6fbb61577c13a1c3a564fd97241d2906e63a718600f0487c0a271f89ed0f` |
| `alternativas/finito_entrada.md` | 1–33, 44 | 2026-12-15T03:25:44.803594-03:00 | `1c10fb64b78cdb49f81304dc97609b7608f7c2746dac0fd71ec6774e5160347b` |
| `alternativas/finito_visitas.md` | 3, 92–106 | 2026-12-15T03:31:15.273194-03:00 | `51eec92702830f94212d61cab85378ac3f8336cde9a4281b34b6a8106234edd5` |
| `alternativas/potencia.md` | 1–30 | 2026-12-15T01:15:26.613048-03:00 | `93d0ac1ebf1a3cfbc75640b48c241f883dadc4a4d6237771b06ce214ffe4adb4` |
| `lecturas/mejora_semilla.md` | 1–46, 222–243, 269–349 y rastreo de citas | 2026-12-15T04:16:32.132221-03:00 | `6ae2dc10ccfe8cfbfe4b1d1f47ae978d0a31e129537aa3c977c3fa59de48f184` |
| `lecturas/separacion_airy.md` | 1–280, 337–376 | 2026-12-15T04:35:44.967193-03:00 | `1fe42614bd6b9606ec0314d9d248ab675a2fab9d13acfa2707defd3e0264ae5a` |
| `lecturas/disjuntas.md` | 61–178 | 2026-12-15T04:43:38.847043-03:00 | `fd20862db06b1671f4e5f1a0724f94e30f4564fb1d7dc6d91de06b09a0b9b1c4` |
| `lecturas/revisar_separacion_airy.md` | 1–39, 92–239, 276–336 | 2026-12-15T04:59:45.569118-03:00 | `e5124d2977ac5729efe7da509e96b2d7c0d3a72bc0696b2c0c2fdfbb2960b6d0` |
| `lecturas/revisar_matriz.md` | 26–130, 180–345 | 2026-12-15T05:14:13.159495-03:00 | `9c9462615b84e521cee9effde33b3ed2a98dce3ee1d6be14f0c293c30cacd5cd` |
| `prueba/01_modelo.md` | 1–27 | 2026-12-14T18:43:33.111771-03:00 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| `prueba/60_compacidad.md` | 1–200 | 2026-12-14T18:25:20.142475-03:00 | `8d40c343c8410f87998bf1d767a26bf0d77da4c72598c377b90a919dd47831b4` |
| `prueba/61_conversion.md` | 1–80 | 2026-12-14T23:02:18.471511-03:00 | `82b19268d97219296e35220523af13fb37c6a93881bbe5490c27785c69b54761` |
| `prueba/70_interfaces.md` | 1–111 | 2026-12-15T00:52:20.153603-03:00 | `8ad3c73df092a9083c8d2be1cce48bbe658807dd9cd88d67559a8ff6b6d09801` |
| `prueba/74_osbd.md` | 1–27 | 2026-12-14T22:45:07.819386-03:00 | `a6be33d5442d2f380d1f754d0d50f0b1a1c48eaa41fbf02003f7ce59263fba22` |
