# Revisión adversarial de [76] · Traslación de la hoja en variación total

**13 de diciembre de 2026. Dictamen favorable.** Verifiqué [76, (1)–(10)](76_traslacion_de_la_hoja.md) para $R\ge1$, $32(R+1)\le m^{1/3}$ y para la hoja límite en cada cuadrado fijo. La prueba principal da exponente $4$. La variante por rotación al final de [76] da $4+\epsilon$ para cada $\epsilon>0$. En §7 incluyo una prueba adicional por rotación, reversibilidad en mallas y aproximaciones de las particiones que conserva el exponente $4$ sin utilizar la ecuación estocástica de los valores propios.

La variación de [73, §1](73_traslacion_vertical.md) se toma con ensayos borelianos de módulo a lo sumo uno. El traslado es por una constante común. El paso a varias salidas funciona para perfiles fijos y por mezcla para perfiles conjuntamente independientes del núcleo. En general se necesita que la aplicación a las salidas conmute con la traslación, condición que habría que verificar si el perfil se construyera usando el propio núcleo.

## 1. Fuentes, orientación y acoplamiento

Usé la numeración de [Dauvergne, Ortmann y Virág, versión 7 de *The directed landscape*](https://arxiv.org/pdf/1812.00309v7), abreviado DOV. En [28, (1)](28_suavizado_browniano.md) la traslación diagonal se justifica por incrementos estacionarios de los conductores originales. El término afín depende de la diferencia de argumentos. Escribiendo $h=m^{-1/3}$, al pasar a $[0,2R]^2$ quedan
$$
 u=z-1=4Rh,\quad a=1-2h,\quad z=1+4Rh,\quad b=z+2h .
$$
Las entradas pertenecen a $[0,u]$ y las salidas a $[1,z]$. Se tiene $u<a<1$, $a\ge31/32$, $b\le9/8$ y $z-a\le1/8$.

* [DOV, Proposición 4.1](https://arxiv.org/pdf/1812.00309v7#page=23) preserva los máximos de la última fila a la primera con entradas no negativas. Es una identidad determinista. Permite realizar $Y_m=P_m$ en todo el cuadrado trasladado. La definición de $Y_k$ por un corte en $(a,i)$ da un máximo finito de máximos continuos sobre productos de símplices compactos fijos, reparametrizando las dos duraciones. Como función de las líneas, cada peso cambia a lo sumo en $O(m)$ veces la norma uniforme del cambio, en unidades sin reescalar. Así los $Y_k$ son variables medibles con valores en el espacio de funciones continuas y $Y_1\le\cdots\le Y_m$. Los eventos de desigualdad entre núcleos son medibles por comparación en un denso numerable.
* Los conductores invertidos y normalizados en $s=0$ son $B_{m+1-i}(z)-B_{m+1-i}(z-s)$. Coinciden en incrementos con [DOV, (26)](https://arxiv.org/pdf/1812.00309v7#page=26). Para cada $j\le m$, la suma de las $j$ primeras líneas en $z$ es el peso de $j$ caminos disjuntos con puntas comunes entre $0$ y $z$, por [DOV, (16)](https://arxiv.org/pdf/1812.00309v7#page=21) o por [(19)](https://arxiv.org/pdf/1812.00309v7#page=22) y la Proposición 4.1. Al invertir, esas puntas vuelven a ser las mismas por el [Lema 5.2](https://arxiv.org/pdf/1812.00309v7#page=26). Restar las sumas consecutivas prueba [76, (4)] **en la misma realización**. Las líneas invertidas tienen la misma ley que las directas. No se necesita independencia entre ambas.
* En [DOV, (27) y Lema 5.3](https://arxiv.org/pdf/1812.00309v7#page=27) se usa $0\le u<z$ y $k<m$. Tras restar $W_k(z)$ queda el opuesto de un **ínfimo** con índices no decrecientes en $[z-u,z]=[1,z]$. El extremo $k=m$ de la suma de traslaciones de [76, §5] sólo requiere la estimación de entrada a nivel $m-1$.

Para la ley de las líneas vale la identificación de [31, §2.1](31_pisos_en_el_maximo.md). Hay una errata de orientación en la descripción aproximante de [DOV, §2.3](https://arxiv.org/pdf/1812.00309v7#page=14), donde los datos escritos $i\epsilon$ son crecientes y se exige orden decreciente. Se puede citar directamente [Biane, Bougerol y O’Connell, Teorema 5.6](https://arxiv.org/pdf/math/0403171#page=25) con [su fórmula (5.2)](https://arxiv.org/pdf/math/0403171#page=21). En efecto cada transformación de dos filas de [DOV, (17)–(18)](https://arxiv.org/pdf/1812.00309v7#page=22) desde cero es la transformación de Pitman para la raíz $e_i-e_{i+1}$. La composición corresponde a la permutación inversora. La dirección constante queda intacta y es independiente de la proyección sobre el hiperplano de suma cero. Se obtiene el proceso de Dyson desde cero en orden decreciente. Véanse también la descripción matricial y la propiedad de puentes de [Dauvergne y Virág, §2, pp. 8–10](https://arxiv.org/pdf/1812.00311#page=8). La errata del aproximante no afecta la identidad usada en [76].

## 2. Verificación de la cota GUE

En la normalización de [31, §2.1] la matriz hermitiana tiene entradas diagonales de varianza uno y partes real e imaginaria de las entradas superiores de varianza $1/2$ a tiempo uno. En $s>0$, al dividir por $\sqrt s$ se recupera esa ley. La densidad espectral tiene factor gaussiano $e^{-\sum x_i^2/2}$ y Vandermonde al cuadrado. La cola de $Z_1(s)$ sigue del [Teorema 2.5 de DOV](https://arxiv.org/pdf/1812.00309v7#page=16), uniforme en el tamaño y para ambos signos. También se aplica cuando el tamaño de la matriz es el número auxiliar $k$.

Con las funciones $h_j$ de [76, §2], $\int h_i h_j=\mathbf1_{\{i=j\}}$. El determinante del núcleo de proyección en $m$ puntos es el cuadrado del determinante de evaluación, de integral $m!$. En un determinante de orden $r$, integrar la última variable da un factor $m$ para el punto fijo final de una permutación. Por cada permutación restante hay $r-1$ inserciones en ciclos con signo cambiado e integral reducida por $K^2=K$. Queda el factor $m-r+1$. Para $N$ la cuenta por encima de $x_0$ esto da
$$
 \mathbb E\binom Nk=\frac{1}{k!}\int_{[x_0,\infty)^k}
             \det[K(x_i,x_j)]\,d\mathbf x
       \le \frac{(\mathbb E N)^k}{k!}.
$$
La desigualdad es la de Hadamard para una matriz de Gram. La cuenta es simétrica en las etiquetas.

Para verificar la identidad de Hermite, la serie bajo la esperanza absoluta se domina por $\exp(r x^2+r(G^2+G'^2)/2)$, integrable para $0<r<1$. En las variables ortogonales $U=(G+G')/\sqrt2$, $V=(G-G')/\sqrt2$, el producto complejo vale $x^2+i\sqrt2 xU-(U^2-V^2)/2$. Las dos integrales gaussianas dan
$$
 \mathbb E\exp\{r(x+iG)(x+iG')\}
   =(1-r^2)^{-1/2}\exp\{r x^2/(1+r)\}.
$$
Al multiplicar por $(2\pi)^{-1/2}e^{-x^2/2}$ se obtiene exactamente la serie de [76].

Con $l=m^{-1/3}/(1+u')$, $r=e^{-l}$ y $x_0=2\sqrt m-u'm^{-1/6}$ para $0\le u'\le m^{2/3}$, se tiene $x_0\ge\sqrt m$ y $m-x_0^2/4\le u'm^{1/3}$. De $1-r^2\asymp l$, $\tanh(l/2)\ge l/2-C l^3$ y $x^2-x_0^2\ge2x_0(x-x_0)$ se desprende
$$
 \mathbb E N\le C l^{-3/2} x_0^{-1}
       \exp\{C(lu'm^{1/3}+ml^3)\}\le C'(1+u')^{3/2}.
$$
Tomar $u'=c_* k^{2/3}$ con $c_*\le1$ pequeño da $\mathbb E N\le k/(2e)$ para $k$ suficientemente grande. Si $D_k(s)<c_*k^{2/3}$ entonces $N\ge k$. Por $k!\ge(k/e)^k$ la probabilidad es a lo sumo $2^{-k}$ y los tamaños acotados se cubren aumentando la constante. Así queda (3) incluso para $k$ del orden de $m$.

## 3. Reversibilidad e incrementos integrados

La matriz $M(r)=e^{-r/2}H(e^r)$, con $H$ el movimiento hermitiano, es gaussiana estacionaria y reversible. En coordenadas ortonormales para la norma de Frobenius, sus covarianzas son la identidad por $e^{-|r-r'|/2}$. Esta identificación se usa para cada conjunto de líneas por separado. En la realización original no se necesita representar a $W,W^*$ como valores propios de matrices independientes.

Para $X_i(r)=e^{-r/2}W_i(e^r)$, la perturbación espectral de [31, §2.1] o la transformación por Vandermonde da la deriva
$$
 b_i(X)=\sum_{j\ne i}(X_i-X_j)^{-1}-X_i/2
$$
y matriz de covariación identidad. En efecto el término de repulsión es la derivada logarítmica del Vandermonde y el factor $e^{-r/2}$ produce el término lineal. En cada compacto de tiempos logarítmicos las brechas son estrictamente positivas por continuidad y ausencia de colisiones en tiempos positivos. Al sustraer la deriva integrada se obtiene un movimiento estándar vectorial. Repetir esta construcción con el vector invertido da otro movimiento estándar vectorial, por reversibilidad. Ambos se definen por incrementos en sus intervalos respectivos a partir de los propios caminos.

Para $p=\log v$, $q=\log w$, la integral de la deriva de $p$ a $q$ coincide con la de la trayectoria invertida de $-q$ a $-p$. Al restar las dos ecuaciones resulta dos veces $X_i(q)-X_i(p)$. De aquí se obtienen el signo y el $1/2$ de [76, (5)]. Omitir este factor duplicaría el incremento. La identidad vale simultáneamente por continuidad.

Por integración por partes con factor suave, la integral sobre $[v,w]$ de (6) es
$$
 \frac{m^{1/6}}2
 \left(\int_p^q e^{r/2}\,dB_i(r)
       -\int_{-q}^{-p}e^{-r/2}\,d\widehat B_i(r)\right).
$$
Cada integral entre paréntesis tiene varianza $w-v$. Para cada sentido se tiene independencia en intervalos disjuntos y entre índices, con versiones continuas dadas por la misma integración por partes. La suma en cada familia para una asignación monótona de índices queda acotada en ambos signos por los máximos de último paso de $k$ filas, completando las omitidas con tiempos nulos, invirtiendo las filas cuando haga falta y usando también los conductores negativos. Cada uno de esos máximos en longitud $l$ tiene ley $\sqrt l\,L_k^B(0,1)$. Para superar $C\sqrt{kl}$ con $C>2$ el nivel en el Teorema 2.5 es $(C-2)k^{2/3}$, con fallo $\le C'e^{-c k}$. Hay un número absoluto de elecciones de longitud, orden, signo, conjunto de líneas y sentido temporal. Como $m^{1/6}\sqrt{z-a}\le C\sqrt R$ resulta (6). Se controlan todos los caminos antes de seleccionar uno.

Para el supremo de las oscilaciones individuales, $\log(z/a)\le CRm^{-1/3}$. La reflexión en las dos familias y la unión en $i\le k$ cuestan $Ck e^{-ck}\le C'e^{-c'k}$ al nivel $C\sqrt{kR}$ una vez reescalado. Las dos estimaciones se intersectan para $W,W^*$ sin condicionar en el valor terminal compartido.

## 4. Entrada simultánea en el cuadrado

Sean dos pares de puntas ordenados coordenada a coordenada. Todos los intervalos contienen $a$ en su interior. En la intersección de los intervalos se asignan los índices mínimos a la trayectoria temprana y los máximos a la tardía. Al refinar por todos los tiempos de salto de ambas, en cada tramo se conservan los dos incrementos como par sin orden. Los empalmes son admisibles por monotonía, incluso con saltos múltiples. La suma de pesos queda intacta, de modo que dos trayectorias óptimas dan dos óptimas. Es el argumento de [DOV, Lema 3.6](https://arxiv.org/pdf/1812.00309v7#page=20). Si existe una trayectoria óptima restringida para $(u,z)$, para cada pareja anterior hay una óptima restringida. Basta la existencia, sin unicidad ni selección conjunta de trayectorias.

En caso de fallo para la pareja tardía, una óptima alcanza $k$ en algún $s\in[a,z]$, permitiendo un tramo de longitud cero. A su prefijo le sumamos $W_k(z)-W_k(s)$ y a su sufijo $W_k(s)-W_k(a)$. Los dos pesos extendidos se mayoran por los respectivos máximos. Al deshacer las extensiones desaparece $W_k(s)$, y se aplica la identidad de inversión de §1. Esto da (7) con $+W_k(a)$ y el signo negativo delante del primer paso invertido.

En unidades $m^{1/6}$, la parte determinista de (7) tiene coeficiente
$$
 -(\sqrt z-1)+\sqrt a+(\sqrt z-\sqrt a)=1
$$
delante de $2m^{2/3}$. Sea $D=-Z_k(z)$. Con fallo $\le Ce^{-ck}$ se tienen $D\ge c_*k^{2/3}$ y $Z_1(z)\le c_*k^{2/3}/4$. Por el orden y (4), ambos conjuntos de líneas en $z$ están entre $-D$ y $D/4$ en los primeros $k$ índices. Fuera de los fallos de §3 el mismo encierro en $[a,z]$ cuesta $C\sqrt{kR}$ de margen. En cada incremento de $\sqrt{s}Z_i(s)$ se usa (6) para la parte contra $dZ_i$. Para la parte contra $d\sqrt s$ se usa la cota inferior en el ínfimo invertido y la superior en el máximo directo. Incluyendo la evaluación en $a$ queda el coeficiente de $D$
$$
 (\sqrt z-1)-\sqrt a+\tfrac14(\sqrt z-\sqrt a)
   =-1+\tfrac54(\sqrt z-\sqrt a)\le-1/2.
$$
El error $C\sqrt{kR}$ es $\le c_*k^{2/3}/4$ para $k\ge C_0(1+R)^3$ con $C_0$ fijo grande. La pareja tardía tiene duración uno en los conductores originales. Por la Proposición 4.1 y estacionariedad de sus incrementos, el exceso del máximo en esas unidades sobre $2m^{2/3}$ tiene ley $P_m(0,0)$. La probabilidad de que sea $\le-c_*k^{2/3}/4$ es $\le Ce^{-ck}$ por el Teorema 2.5. Sumando los fallos se obtiene (2).

## 5. Cambio de medida y eventos de traslación

El cambio se realiza en la ley marginal de las líneas ordenadas $W$. No se traslada conjuntamente la pareja $(W,W^*)$ que se usó para probar (2). En el intervalo interior $[a,b]$ se pueden fijar los extremos y el exterior. En la transición de Dyson los factores de Vandermonde se cancelan al fijar los extremos. Quedan puentes independientes condicionados al orden. Fijar además las líneas inferiores deja a las primeras $k$ con el piso de la línea siguiente cuando existe. En la escala de $A_i$ la varianza es $m^{1/3}\cdot 2m^{-1/3}=2$ y la resta afín preserva los puentes con sus nuevas puntas. Este uso está también cubierto por la [propiedad de Gibbs y el cambio de escala de Dauvergne y Virág, §2](https://arxiv.org/pdf/1812.00311#page=9).

Todos los caminos en $Y_j$, $j\le k$, están desde el corte $a$ en las líneas trasladadas. El aumento suma $t(\psi(v_{\rm salida})-\psi(-1))=t$, sin importar la cantidad de saltos. La parte hasta $a$ queda fija por ser todas las entradas anteriores a $a$. Se obtiene (8) como identidad de núcleos. En particular $E_k=\{Y_k\ne Y_{k-1}\}$ es invariante bajo $T_{k,t}$. Para $k<m$ la identidad de traslación no se requiere para $Y_m$.

En la ley de los puentes libres se agregan $t,0,-t$ a los incrementos de los tres intervalos de longitudes $1,2R,1$. Por cociente de gaussianas con suma fija, la densidad es $\exp(tG_k-kt^2/2)$. Para $t\ge0$ se preserva el orden y sólo se aumenta la separación respecto del piso inferior. Al condicionar, la densidad $L$ lleva el indicador de que la imagen inversa es admisible, con el mismo normalizador de aceptación a ambos lados. También vale para $k=m$, sin piso. Para una trayectoria original admisible,
$$
 G_k\circ T_{k,t}=G_k+kt,\qquad
 L\circ T_{k,t}=\exp(tG_k+kt^2/2)>0 .
$$

Verifiqué (9) por separado. En la combinación de cuatro evaluaciones desaparece la parte afín del centrado. Reemplazar $Z_i(s)$ por $Z_i(z)$ cuesta $O(\sqrt{1+R})$ en $L^2$ por (5) aplicada en $[a,b]$, pues el intervalo logarítmico tiene longitud $O((1+R)m^{-1/3})$. El coeficiente de $2m^{2/3}+Z_i(z)$ previo al factor $1/2$ es
$$
 \int_0^{2h}\left(\frac1{2\sqrt{a+r}}-\frac1{2\sqrt{z+r}}\right)dr
   \in [0,C(1+R)m^{-2/3}].
$$
Su signo permite usar $Z_i(z)\le Z_1(z)$ para la parte positiva. Triángulo sobre las $k$ líneas da (9). No se requiere integrabilidad uniforme de la parte negativa del valor propio de índice $k$ en escala de borde.

Para un evento invariante $E$, $\mathbb E[\mathbf1_E(L-1)]=0$. Definiendo el integrando con factor $L$ como cero en $\{L=0\}$,
$$
 \begin{split}
 \mathbb E[\mathbf1_E|L-1|]
 &=2\mathbb E[\mathbf1_E L(1-1/L)_+]\\
 &=2\mathbb E[\mathbf1_E(1-e^{-tG_k-kt^2/2})_+]\\
 &\le 2t\|(G_k)_+\|_2\Pr(E)^{1/2}+kt^2\Pr(E).
 \end{split}
$$
Esto confirma (10) para $0\le t\le1$. La igualdad sólo requiere invariancia hacia adelante casi segura. La imagen puede ser un subconjunto propio de las trayectorias ordenadas.

Con $k_0=\min(m,\lceil C_0(1+R)^3\rceil)$ el costo inicial usa el evento total. En cada diferencia consecutiva la prueba sin trasladar es de módulo $\le2\mathbf1_{E_k}$. Por (8) se compara la misma diferencia bajo la densidad $L$ del paso $k$. Por anidamiento, $\Pr(E_k)\le\Pr(Y_{k-1}\ne Y_m)$ para $k>k_0$, y (2) se aplica incluso al paso $k=m$. La suma cuesta
$$
 Ct(1+R)\left(k_0+\sum_{k>k_0}k e^{-c'k}\right)
       \le C't(1+R)^4 .
$$
Si $k_0=m$ la suma de diferencias es vacía y $m\le\lceil C_0(1+R)^3\rceil$. Para $t<0$ se trasladan ambas medidas por la misma constante y para $|t|>1$ se usa la cota dos.

El [Teorema 1.3 de DOV](https://arxiv.org/pdf/1812.00309v7#page=3) tiene exactamente el centrado $2\sqrt m+2(y-x)m^{1/6}$ de [28, (1)]. En el cuadrado fijo se pasa al límite débil para cada ensayo continuo acotado y su trasladado. La regularidad de las probabilidades sobre el espacio polaco de funciones continuas permite recuperar la norma de variación por esos ensayos. Este paso no requiere convergencia en variación de las hojas finitas.

## 6. Variante por rotación de [76]

Para $a\le s<v\le b$ el par de matrices normalizadas se representa en ley por $G$ y $G\cos\alpha+G'\sin\alpha$ con $G,G'$ independientes y $\cos\alpha=\sqrt{s/v}$. Sobre este intervalo $\alpha^2\le C(v-s)$. Los autovalores ordenados son Lipschitz en norma de Frobenius. En cada ángulo fijo el espectro es simple casi seguramente y la derivada del autovalor es la proyección cuadrática sobre su vector propio de la matriz derivada, independiente y gaussiana estándar en esas coordenadas. Por tanto tiene ley normal de varianza uno. La continuidad absoluta a lo largo de la rotación, Fubini y Jensen sobre el ángulo dan, para cualquier $\xi\in\mathbb R$,
$$
 \mathbb E e^{\xi(Z_i(v)-Z_i(s))}
     \le \exp(\xi^2 m^{1/3}\alpha^2/2).
$$
Esto da la cota de dos puntos con constante independiente del índice y también la estimación de (9).

Pongo $T=z-a$ y ensayo los incrementos vecinos en las mallas de paso $T2^{-j}$. Con los umbrales de [76], el fallo conjunto se acota por
$$
 C k\sum_{j\ge0}2^j e^{-c C_1^2 k^{2\delta}(j+1)}
       \le C_\delta e^{-c_\delta k^{2\delta}} .
$$
Para $l\in(T2^{-j-1},T2^{-j}]$ se aproxima cada punta por los niveles sucesivos desde $j$. La suma de $\sqrt{p+1}\,2^{-p/2}$ desde $p=j$ cuesta $O(\sqrt{j+1}\,2^{-j/2})$, dando el módulo afirmado. Las repeticiones consecutivas del mismo índice se fusionan y quedan a lo sumo $k$ tramos positivos. En cada tramo $[v,w]$ la integración por partes tras restar $Z_i(v)$ cuesta a lo sumo una constante por el módulo a distancia $w-v$. Para longitudes $l_j$ de suma $S\le T$,
$$
 \sum_j\sqrt{l_j\log(eT/l_j)}
   \le \sqrt{kS\log(eTk/S)}
   \le \sqrt{kT\log(e k)} .
$$
Se usaron Cauchy–Schwarz, concavidad y monotonía en $S\le T$. El costo en (7) queda acotado por $C k^{\delta+1/2}\sqrt{R\log(e k)}$. Si $k\ge(1+R)^{3+\epsilon}$, al dividir por $k^{2/3}$ queda una potencia de exponente $\delta-1/6+1/(2(3+\epsilon))$ por una raíz de logaritmo. El intervalo indicado para $\delta$ es no vacío y hace negativa esa potencia. Aumentando $C_0$ según $\epsilon,\delta$, se obtiene la versión de (2) con fallo exponencial estirado y umbral $C_0(1+R)^{3+\epsilon}$. En (10) sigue siendo sumable tras tomar la raíz y multiplicar por $k$. La variante da el exponente anunciado $4+\epsilon$.

## 7. Prueba adicional por rotación con exponente cuatro

Se puede eliminar la pérdida del §6 controlando las sumas sobre particiones en lugar de sumar los módulos de los índices. Doy los detalles porque es una alternativa a la ecuación estocástica de [76, §3]. Utiliza la representación de Dyson por matrices como proceso y la reversibilidad gaussiana. Las otras partes de la prueba quedan iguales.

**Un paso de la matriz.** Sea $I=[\alpha,\beta]$ el intervalo en tiempo logarítmico que corresponde a $[a,z]$ o $[1,z]$, $T=\beta-\alpha$. Considero $N=k2^L$ pasos, $\tau=T/N$, $M_j=M(\alpha+j\tau)$, $0\le j\le N$. La transición en ambos sentidos es
$$
 M\ \longmapsto\ e^{-\tau/2}M+\sqrt{1-e^{-\tau}}\,G
$$
con $G$ gaussiana estándar independiente en las coordenadas hermitianas. Esto se deduce de la covarianza exponencial, pues el residuo de la regresión en el estado anterior es ortogonal a todo el pasado. Denoto por $P_\tau$ la esperanza de transición. Para $f$ un autovalor ordenado $f_i$ o una diferencia $f_i-f_{i'}$, uniformemente en $M$,
$$
 \mathbb E_M\exp\{\xi(f(M_1)-P_\tau f(M))\}
                        \le \exp(C\xi^2\tau).
$$
En efecto por Jensen se puede reemplazar la media restada por una segunda muestra independiente en el exponente. Se unen ambas muestras variando el ruido por rotación en $[0,\pi/2]$. La derivada en cada ángulo fijo, dada la matriz actual de la rotación, es gaussiana de varianza $\le4(1-e^{-\tau})$ porque para una diferencia se usan dos proyecciones de norma uno. El argumento de Jensen de §6 prueba la desigualdad.

**Cancelación discreta.** Para la transición $j\to j+1$ pongo
$$
 \begin{split}
 U_{j,i}&=f_i(M_{j+1})-P_\tau f_i(M_j),\\
 V_{j,i}&=f_i(M_j)-P_\tau f_i(M_{j+1}),\\
 g_i&=f_i-P_\tau f_i .
 \end{split}
$$
Algebraicamente
$$
 2\big(f_i(M_{j+1})-f_i(M_j)\big)
      = U_{j,i}-V_{j,i}+g_i(M_{j+1})-g_i(M_j).
$$
Para una lista monótona $\pi=(i_j)_{0\le j<N}$ en $\{1,\ldots,k\}$ y pesos deterministas $w_j=e^{(\alpha+j\tau)/2}$, defino $S_U(\pi)=\sum_j w_j U_{j,i_j}$ y análogamente $S_V$. Iterando la cota condicional de un paso, hacia adelante para $U$ y hacia atrás para $V$, se tiene para cualquiera de las dos sumas y listas deterministas $\pi,\pi'$
$$
 \mathbb E e^{\xi S(\pi)}\le e^{C\xi^2 T},\qquad
 \mathbb E e^{\xi(S(\pi)-S(\pi'))}
     \le \exp\{C\xi^2\tau\,\#\{j:i_j\ne i'_j\}\}.
$$
Se usó que los pesos están acotados por una constante absoluta. No se afirma independencia entre las dos sumas.

**Aproximaciones de todas las particiones.** Fijo uno de los dos sentidos del orden. Una lista está parametrizada por $k-1$ cortes enteros no decrecientes entre $0$ y $N$, permitiendo tramos vacíos. Para $0\le l\le L$ se redondean todos hacia abajo a múltiplos de $2^{L-l}$, dando $\pi_l$. Hay a lo sumo
$$
 \binom{k2^l+k-1}{k-1}\le (C2^l)^k
$$
listas de nivel $l$. La predecesora se obtiene redondeando de nuevo. El número de sitios en que $\pi_l$ difiere de $\pi_{l-1}$ es a lo sumo la suma de los desplazamientos de los cortes, acotada por $N2^{-l}$. Por las cotas exponenciales anteriores y unión sobre las listas, salvo probabilidad $\le Ce^{-ck}$, simultáneamente
$$
 |S(\pi_0)|\le C_2\sqrt{kT},\qquad
 |S(\pi_l)-S(\pi_{l-1})|
          \le C_2\sqrt{kT(l+1)2^{-l}}\qquad(1\le l\le L).
$$
En efecto antes de unir, la cola en el nivel $l$ es a lo sumo $2e^{-cC_2^2 k(l+1)}$. Se elige $C_2$ para dominar el número de listas y se suma la serie geométrica de fallos. Los umbrales son sumables, lo que da $\sup_\pi |S(\pi)|\le C\sqrt{kT}$ para cada familia, uniformemente en $L$.

**Retirar la malla.** Para el resto con $g_i$, la suma ponderada de diferencias telescopa por tramos de índice fijo. Por la variación acotada de los pesos, su módulo es a lo sumo $Ck\max_{j,i}|g_i(M_j)|$. Por Lipschitz,
$$
 \max_{j,i}|g_i(M_j)|\le
 (1-e^{-\tau/2})\sup_{r\in I}\|M(r)\|_{\rm F}
    +\sqrt{1-e^{-\tau}}\,\mathbb E\|G\|_{\rm F}\longrightarrow0
$$
casi seguramente al refinar para **cada $m,k$ fijo**. Las constantes de la estimación probabilística anterior son independientes de esos tamaños. Se puede retirar la malla primero, por lo que el costo dependiente de $m$ en este resto desaparece.

Al aproximar los cortes de una partición continua por la malla, la suma ponderada de incrementos de $f_i(M(r))$ converge por partes a la integral con peso $e^{r/2}$ en cada tramo. La continuidad y el número finito de tramos justifican la aproximación, también para el supremo tomando un denso numerable de particiones. El supremo continuo queda acotado por el límite inferior de los supremos discretos. Por Fatou en el evento de exceder un umbral estricto, y absorbiendo el resto que tiende a cero, se obtiene salvo fallo $\le Ce^{-ck}$ la cota $C\sqrt{kT}$ para las integrales sumadas. Al multiplicar por $m^{1/6}$ se recupera (6), ya que $T\le CRm^{-1/3}$. Se unen los dos órdenes, los dos intervalos y las dos realizaciones marginales de líneas.

La oscilación individual del §3 se obtiene directamente por la rotación de §6 usando $C\sqrt{k(j+1)}$ en el nivel diádico $j$. La unión en los primeros $k$ índices da fallo $\le Ce^{-ck}$ y el módulo en la longitud total es $O(\sqrt{kR})$. Para (9) alcanza la cota de dos puntos. Así esta prueba alternativa da el mismo umbral $C_0(1+R)^3$ en (2) y el exponente $4$ en (1).
