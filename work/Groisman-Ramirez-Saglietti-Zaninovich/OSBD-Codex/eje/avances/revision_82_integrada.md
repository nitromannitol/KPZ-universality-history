# Revisión independiente de la versión integrada de [82]

**13 de diciembre de 2026. Dictamen favorable a [82, (1), (1a), (3)–(10)](82_variacion_hoja_browniana.md)**, versión de prefijo SHA-256 6bb583c46999. Verifiqué la comparación de procesos, la cancelación de la cola del semicírculo, el principio del máximo y el paso a las leyes de los puentes con los nuevos parámetros. El control alcanza $1\le R\le m^{2/105}$ para $m$ suficientemente grande. En (1) resulta todo $0<p<2/405$. No usé el lema ni el teorema de Landon.

Para las referencias externas cotejé localmente las normalizaciones y las formulaciones consignadas en [revisión de 82, §§1 y 5](revision_82.md) y [segunda revisión, §§1–2](revision_82_bis.md). No hice una nueva consulta externa. Para verificar (4a) independientemente de la cita de rigidez, en §6 doy una **demostración alternativa completa para GUE** a partir de la proyección de Hermite usada en [81]. También da una variante con pérdidas logarítmicas explícitas en §7. Esas secciones se separan del dictamen sobre el texto integrado.

## 1. Marginal estacionaria, ruidos comunes y rigidez simultánea

Para la identificación de las líneas desde cero uso el Teorema 5.6 y el semigrupo (5.2) de Biane, Bougerol y O’Connell en el alcance de [revisión de 80, §2](revision_80.md). En [31, §2.1](31_pisos_en_el_maximo.md) la varianza de las diagonales es uno y la de cada componente fuera de la diagonal es $1/2$. Para la matriz browniana $M(s)$, el proceso $e^{-r/2}M(e^r)$ es estacionario reversible por la covarianza $e^{-|r-r'|/2}$ en cada entrada estandarizada. En orden decreciente los valores propios $Y_i$ tienen la difusión y la repulsión de coeficiente uno de [76, §3](76_traslacion_de_la_hoja.md), y el confinamiento es $-Y_i/2$. En $x_i^{(j)}=2j^{2/3}-j^{1/6}Y_i(t/j^{1/3})$ la varianza del ruido y el coeficiente de repulsión se multiplican por $j^{1/3}j^{-1/3}=1$. El confinamiento se vuelve $j^{1/3}-x_i^{(j)}/(2j^{1/3})$. Los $x_i^{(j)}$ crecen en el índice. Los valores $j^{-2/3}x_i^{(j)}-2$ son, en tiempo fijo, los de la matriz GUE normalizada tras reflexión. A tiempo fijo las coordenadas $X_i^{(j)}=-x_i^{(j)}$ tienen exactamente la ley de los $Z_i$ de [81, §1](81_conteo_y_brechas_gue.md).

Para construir todos los tamaños a la vez basta un ruido blanco temporal en la recta por índice, independiente entre índices, y estados estacionarios iniciales en $-j$ independientes de los ruidos. Se usan los incrementos desde $-j$ en cada tamaño. Deteniendo cuando la norma alcanza $b$ o una brecha llega a $1/b$ desde arriba, con detención inicial si ya se está fuera de esos límites se tiene unicidad y la ley detenida es la de la construcción matricial. En esta última cada compacto temporal tiene norma acotada y brechas de mínimo positivo casi seguramente. Al hacer $b\to\infty$ se obtienen las soluciones globales desde sus tiempos iniciales y se pueden intersectar los aciertos en los tamaños enteros. En todo intervalo común se cancelan exactamente los ruidos correspondientes al mismo índice.

En cada marginal, por reversibilidad la ecuación inversa tiene la misma deriva. Al restar las dos expresiones integradas en sentidos opuestos se cancelan las integrales y queda dos veces el incremento como diferencia de dos incrementos brownianos. Se puede realizar la ecuación inversa en el mismo camino reconstruyendo su ruido como residuo. La reflexión por separado en cada sentido prueba (4). El razonamiento de [76, (5)] vale en cualquier intervalo logarítmico determinista finito por estacionariedad y ausencia de colisiones. No se exige que los ruidos inversos coincidan para tamaños distintos.

En (4a), la matriz de varianzas de la matriz normalizada tiene todas sus entradas $1/j$, espectro $1,0,\ldots,0$, y las colas gaussianas admiten la condición subexponencial. El parámetro de rigidez $\lceil A_0\log\log j\rceil$ de la versión citada es eventualmente menor que $\log(10j)/(10\log\log j)$. La pérdida $(\log j)^{\lceil A_0\log\log j\rceil}$ cabe en $n^\xi$ para $n\le j\le2n$. Con $L_j=\lceil A_0\log\log j\rceil$ y $\phi>0$ fijo, el fallo $C\exp(-c(\log j)^{\phi L_j})$ es menor que toda potencia inversa. Los cuantiles usados son los de masa $r/j$, con extremo superior dos. El factor $j^{-2/3}$ de la tolerancia en coordenada normalizada desaparece al volver a $x^{(j)}$. Conservarlo destruiría la estimación en el borde. De hecho un intervalo de longitud $2j^{\xi-2/3}$ a distancia acotada del borde contiene algún punto con probabilidad $O(j^{\xi-2/3})$ por la primera intensidad en [81, (2)]. Así se verifica la objeción al evento de Landon tal como está transcrito.

En cada tiempo fijo §6 da directamente (4a) con $(\log n)^2$ en vez de $n^\xi$. La malla en $[-n,n]$ de paso $n^{-4}$ usa $O(n^5)$ posiciones. Por (4) la unión de los fallos de oscilación de tamaño $n^{-1}$ sobre posiciones e índices cuesta $O(n^6e^{-cn^2})$. Tal tolerancia cabe incluso en el centro del espectro, donde $\widehat r_j^{-1/3}\asymp n^{-1/3}$. Las constantes de la cota de rigidez pueden fijarse antes de elegir el grado del fallo.

## 2. Comprobación del campo exterior y de los dos cortes

En esta sección y la siguiente tomo $n\le j\le2n$, $K=\lfloor n^{2/5}\rfloor$, $L=\lfloor K/8\rfloor$ y $a=p_K$ con $p_r=(3\pi r/2)^{2/3}$. Escribo $T=T_j=4j^{2/3}$. El cambio $u=v/j^{2/3}-2$ en $j\sqrt{4-u^2}\,du/(2\pi)$ da $\sqrt v\,g_j(v)\,dv/\pi$. Hasta $2p_r$ con $r\le K$ se tiene $g_j\ge1/\sqrt2$ para $n$ grande. La masa hasta allí es por lo menos $2r$. Por $g_j\le1$ se obtiene $p_r\le a_j(r)\le2p_r$, y
$$
 \frac{2}{3\pi}\big(a_j(r)^{3/2}-p_r^{3/2}\big)
    =\frac1\pi\int_0^{a_j(r)}\sqrt v(1-g_j(v))\,dv
    \le C a_j(r)^{5/2}/T.
$$
Luego $a_j(r)-p_r=O(p_r^2/T)$ y $K^{4/3}n^{-2/3}\asymp n^{-2/15}\asymp K^{-1/3}$. Para $i\le L$ se tiene $p_i\le a/4$ y $n^\xi=o(a)$. Para $L<i\le K$ se tiene $i\asymp K$, de donde (4b) por (4a) en los dos tamaños.

Para todo $r>K$ el cuantil es $\ge p_r$ por la misma cota superior a la masa. Así $|s|\le a/2$ deja ambos denominadores por encima de $c r^{2/3}$ pues la tolerancia de (4a) es $o(a)$. El error al usar los cuantiles se acota por
$$
 C_\xi n^\xi
 \left(\sum_{r>K}r^{-5/3}+j^{-4/3}\sum_{\ell\le j}\ell^{-1/3}\right)
 \le C'_\xi n^\xi K^{-2/3}.
$$
Para $r$ continuo, $1/(a_j(r)-s)$ es decreciente. La suma en $K+1,\ldots,j$ difiere de la integral sobre $[K,j]$ en $\le1/(a_j(K)-s)=O(K^{-2/3})$, incluso en el cuantil terminal.

La integral de $g_j(v)/(\pi\sqrt v)$ es $\sqrt T/2=j^{1/3}$. Con $a_*=a_j(K)$, la identidad $\sqrt v/(v-s)=v^{-1/2}+s/(\sqrt v(v-s))$ da la expresión de §2.2 de [82] con término lineal $-s/\sqrt T$. Mover los dos cortes a $a$ cuesta en total $O((a_*-a)/\sqrt a)$ pues $|s|/(v-s)\le1$ en $v\ge a$. En la integral corta, reemplazar $g_j$ por uno cuesta $O(a^{3/2}/T)$, que también domina el error de los cortes.

Después de restar $H(s)$ queda por estimar
$$
 s\left[\frac1\pi\int_a^\infty\frac{1-g_j(v)}{\sqrt v(v-s)}\,dv
                     -\frac1{\sqrt T}\right].
$$
Integrar $(1-g_j(v))v^{-3/2}$ por partes da $T^{-1}\int_0^T v^{-1/2}(1-v/T)^{-1/2}dv=\pi/\sqrt T$. Los términos de borde en cero e infinito se anulan y la singularidad de la derivada en $T$ es integrable. Al omitir el tramo hasta $a$ se pagan $O(\sqrt a/T)$ dentro del corchete. Arriba de $a$, cambiar $1/v$ a $1/(v-s)$ en el integrando cuesta a lo sumo $2|s|/(T v^{3/2})$ por unidad de longitud. Al integrar y multiplicar por $|s|$ resta $O(a^{3/2}/T)=O(Kn^{-2/3})=O(K^{-2/3})$. Esto verifica (4c) uniformemente. La cancelación es esencial, pues $|s|/\sqrt T$ por sí solo alcanza el orden $n^{-1/15}$.

## 3. Principio del máximo y paso a tamaños arbitrarios

La derivada del integrando que contiene $s$ está dominada por $4v^{-3/2}$ antes del factor $1/\pi$. Para $|s|\le a/2$,
$$
 -\frac{8}{\pi\sqrt a}\ \le
 H'(s)=-\frac1\pi\int_a^\infty\frac{\sqrt v\,dv}{(v-s)^2}
 \ \le\ -\frac{8}{9\pi\sqrt a}.
$$
Los $w_i$ son de clase $C^1$ en el intervalo común porque se cancelan los ruidos y las derivas son continuas a lo largo de esos caminos. Si $V>b$ y $|w_i|=V$ con $i\le L$, para cada $r\le K$ se tiene
$$
        \operatorname{sgn}(w_i)(w_i-w_r)\ge V-|w_r|\ge0.
$$
La última desigualdad incluye $r>L$ por (4b). El producto de las dos diferencias de partículas de índices $i,r$ es positivo para $r\ne i$, luego la contribución interior a $(|w_i|)'$ es no positiva. Para la exterior, (4c) y la derivada de $H$ la acotan por $-c K^{-1/3} V+C_\xi n^\xi K^{-2/3}$. El argumento cubre todos los índices que realizan el máximo en un empate.

El máximo finito y el recorte positivo preservan la continuidad absoluta. La derivada de $(V-b)_+$ vale cero casi en todas partes en su conjunto de ceros. Se concluye la desigualdad diferencial del texto y, en $|t|\le n/2$,
$$
 V(t)\le b+V(-n)e^{-cnK^{-1/3}/2}+C_\xi n^\xi K^{-1/3}.
$$
La expansión de §2 y (4a) dan $V(-n)\le C_\xi n^\xi$ con $nK^{-1/3}\asymp n^{13/15}$. Así se obtiene la potencia $-2/15+\xi$. En la cadena desde $m$ por duplicaciones con último salto de razón $\le2$, los tiempos e índices están anidados, con $\lfloor\lfloor n^{2/5}\rfloor/8\rfloor=\lfloor n^{2/5}/8\rfloor$. Por §1 todos los tamaños pueden compartir conductores. Las sumas geométricas tienen razones $2^{-2/15+\xi}$ en el error y $2^{-D}$ en el fallo. Resulta (3) con constantes uniformes en el par determinista $m,M$. Para $m=M$ se usa el mismo proceso.

## 4. Ventana, cambios de tiempo y brechas

Escribo $\Lambda=\log m$ y uso (2) con $0<\varepsilon<1/30$. Uniformemente hasta $R=m^{2/105}$,
$$
 k+1=O(m^{6/105}\Lambda)=o(m^{2/5}),\quad
 U=O(m^{4/105}\Lambda)=o(m^{2/3}),\quad
 (k+1)/(U/2)^{3/2}=O(\Lambda^{-1/2}).
$$
El índice $\lfloor c(U/2)^{3/2}\rfloor$ de [81, (1)] alcanza $k+1$ y la banda contiene en tiempo cero a todas las líneas necesarias salvo el fallo allí acotado. Por (4) en todo $[-8R,8R]$ y en una cobertura de intervalos de longitud $2h$ desplazados en $h$, el fallo de (6) para ambos tamaños cuesta a lo sumo
$$
 C e^{-cU^{3/2}}
 + C(k+1)\big[e^{-cU^2/R}+(1+R/h)e^{-c\delta^2/h}\big].
$$
Se pueden recortar los intervalos de la cobertura en los extremos. Como $U^2/R\ge c\Lambda^2$ y $\delta^2/h=\Lambda^2$, el total es $O_D(m^{-D})$ para cada $D>0$.

Por [80, §2](80_hoja_por_dos_semiejes.md), $A_i^{(j)}(v)=\sqrt{\theta_j}X_i^{(j)}(t_j(v))-j^{2/3}(\sqrt{\theta_j}-1)^2$, exactamente (5). Para $|v|\le 3R$, se tiene $|t_j(v)|\le 8R$ y $|t_j(v)-2v|\le C R^2 m^{-1/3}$ por Taylor. Compruebo los márgenes
$$
 \frac{R^2 m^{-1/3}}h=O(m^{-3/105-\varepsilon}\Lambda^2),
 \qquad
 \frac{(RU+R^3)m^{-1/3}}{\delta}
      = O(m^{-15/105-\varepsilon/2}\Lambda).
$$
Así cada proceso se evalúa primero en $2v$, pagando $\delta/10$ en cada uno, y se comparan allí por (3) con $\xi=\varepsilon/4$. Reemplazar los multiplicadores por uno y ambas parábolas por $-v^2$ tiene costo $o(\delta)$ por la segunda estimación. Esto comprueba (7) y la cota de norma por $CU$.

Una brecha de las $A$ de a lo sumo $4\delta$ implica una de las $X$ de a lo sumo $8\delta$ por $\sqrt{\theta_j}\ge1/2$. En la malla determinista de paso $h$ con extremos incluidos se obtiene una de a lo sumo $9\delta\le1$ entre valores de la banda $[-U,U]$, salvo el fallo de (6). La primera cota de [81, (1)] cubre todos los pares en esa banda, con costo $C U^3\delta^3$ por tiempo. Se multiplica por $O(R/h)$ sin factor $k$ adicional y resulta (8) porque $(R/h) U^3\delta^3\le C (1+R)^7\Lambda^5\delta$. No se condiciona la ley de GUE al acierto, al tiempo aleatorio de una brecha ni a la proximidad de las dos copias.

## 5. Desintegración, variación y alcance del resultado

La propiedad de puentes de [28, §1](28_suavizado_browniano.md) se aplica con las coordenadas afines originales en $v$. El tiempo físico es positivo y la varianza por unidad de $v$ es $j^{1/3}2j^{-1/3}=2$. El término que se resta a $W_i$ en [80] es afín. La ley condicional dado el exterior depende sólo de $e_j$ y, por la torre, es también el núcleo condicional dado $e_j$ en su propia marginal. El conjunto de aceptación es abierto en los caminos con las puntas fijas por compacidad del intervalo. Contiene las curvas formadas sumando al piso las interpolaciones de las diferencias positivas en las puntas. Tiene por ello probabilidad positiva por soporte pleno. Sumar interpolaciones a puentes centrados da la medibilidad de los núcleos.

Al fijar los valores interiores $x,y$ en las puntas de $I$, los tres puentes libres por tramos son independientes en cada línea. El corrimiento afín en cada tramo los identifica con los del otro sistema para los mismos $x,y$. La parte del logaritmo de la densidad de $(x,y)$ que depende de las puntas exteriores $a,b$ es
$$
 -\frac{(x-a)^2+(b-y)^2}4+\frac{(b-a)^2}{4(4R+2)} .
$$
En los caminos de módulo $\le C_1U$, mover las puntas en $\le\delta$ cuesta $O(U\delta)$ por línea, que da (9).

Cuando los dos datos distan a lo sumo $\delta$, se elige como origen la copia con mayor probabilidad de aceptación. Si las brechas del origen superan $4\delta$, cada una se reduce a lo sumo $2\delta$, incluso la del piso. Así en el conjunto bueno del origen la densidad de la ley condicionada de destino, traída al origen, es al menos $e^{-CkU\delta}$ respecto de la condicionada de origen. En efecto el cociente de aceptaciones es $p_{\rm origen}/p_{\rm destino}\ge1$. Se retiene como masa común por lo menos $e^{-CkU\delta}\nu_{\rm origen}(B_{\rm origen}^c)$. Esto justifica el factor dos de la variación y evita todo costo inverso de aceptación. Como el mapa es la identidad en $I$, la misma cota sirve allí.

Al promediar en la ley acoplada de $e_m,e_M$ se puede acotar el defecto del origen elegido por la suma de ambos defectos. Cada uno integra entonces a la probabilidad marginal ya acotada en §4. Fuera de la proximidad de datos se paga dos. Así $kU\delta=O((1+R)^5\Lambda^2\delta)$ y vale (10) sin necesidad de ninguna afirmación Gibbs conjunta para los dos tamaños.

Para $m$ grande $32(R+1)\le m^{1/3}$, $C_0(1+R)^3\le k<m$ y $e^{-ck}=O(m^{-2})$ al elegir $C_0'$ grande. Por [80, (7)] se compara la ley de los núcleos finitos en $[0,2R]^2$. Para $m,R$ fijos, pasar $M\to\infty$ en ensayos continuos acotados es legítimo por la convergencia débil de [28, §1]. Por regularidad de las probabilidades en el espacio polaco $C([0,2R]^2)$ esos ensayos dan la variación en la convención de [73, §1](73_traslacion_vertical.md). La traslación diagonal conserva la ley por incrementos estacionarios en (1) de [28] y por paso al límite. Absorber $\Lambda^5$ en $C_\varepsilon m^{\varepsilon/2}$ da (1a), y tomar $0<\varepsilon<\min(1/30,2/15-27p)$ da (1). La conclusión atañe a una hoja completa. No incluye una identificación simultánea de varias hojas solapadas construidas con los mismos ruidos de LPP.

**Única precisión de enunciado.** Conviene repetir «para $m$ suficientemente grande» en (1a) si se cita por separado. Para definir $P_m$ en todo el cuadrado hace falta $4R\le m^{1/3}$ por el orden temporal de [28, (1)]. La condición de [80] es más fuerte y vale eventualmente en todo el rango.

---

## 6. Verificación independiente de la rigidez de GUE

Esta sección y la siguiente son aportes separados de la revisión. Demuestro (4a) para la marginal gaussiana sin usar el teorema externo de rigidez. Se puede trabajar con la proyección de Hermite de [76, §2] y [81]. Por reflexión escribo $z_i=-W_i^{(N)}(1)$ en orden creciente. En tiempo fijo, las $x_i^{(N)}$ tienen la ley de $N^{1/6}(z_i+2\sqrt N)$.

### 6.1. Intensidad en el interior

Sea $\psi=h_N$, $q(x)=N+1/2-x^2/4$ y $K_N$ la proyección sobre $h_0,\ldots,h_{N-1}$. De la función generadora de [76, §2] salen
$$
 h_n'=\sqrt n\,h_{n-1}-\frac{x}2 h_n,\qquad
 xh_n=\sqrt{n+1}\,h_{n+1}+\sqrt n\,h_{n-1},
 \qquad \psi''+q\psi=0.
$$
Los términos con $n=0$ y subíndice negativo se toman nulos. Al telescopar la recurrencia,
$$
\begin{split}
 (x-y)K_N(x,y)
 &=\sqrt N\{\psi(x)h_{N-1}(y)-h_{N-1}(x)\psi(y)\}\\
 &=\psi(x)\psi'(y)-\psi'(x)\psi(y)+\frac{y-x}2\psi(x)\psi(y),\\
 K_N(x,x)&=\psi'(x)^2+(q(x)-1/2)\psi(x)^2 .
\end{split}
$$

Sea $T=2\sqrt N$, $d(x)=T-|x|$ y $J_N=\{d(x)\ge N^{-1/6}\}$. Dentro de $J_N$ se tiene $q\asymp\sqrt N\,d$ y $q\ge N^{1/3}$. La traza de $K_N$ fuera de $J_N$ es $O(1)$ por [76, §2] con $u=1$ y por simetría. También es $O(1)$ la integral allí de $\sigma(x)=\pi^{-1}\sqrt{(N-x^2/4)_+}$ por integración directa.

En $J_N$ adapto la energía corregida de [revisión de 73, §6.1](revision_73.md) y determino su normalización por la traza. Defino
$$
 A=\sqrt q\,\psi^2+\frac{\psi'^2}{\sqrt q},\quad
 \alpha=\frac{q'}{2q^{3/2}},\qquad E=A+\alpha\psi\psi'.
$$
Como $|\alpha|\le1/2$ y $|\psi\psi'|\le A/2$, se tiene $E\asymp A>0$. La positividad estricta se sigue de la unicidad en la ecuación diferencial. Al derivar,
$$
  A'=-\alpha(\psi\psi')',\qquad E'=\alpha'\psi\psi',\qquad
  \alpha'=-\frac1{4q^{3/2}}-\frac{3(q')^2}{4q^{5/2}}<0 .
$$
La integral de $|\alpha'|$ entre $0$ y $x$ en cualquiera de los dos sentidos, tomada sin signo, es $|\alpha(x)|$. Por $|(\log E)'|\le C|\alpha'|$ resulta $E(x)=E(0)(1+O(|\alpha(x)|))$. También $A(x)=E(0)(1+O(|\alpha(x)|))$, pues $|A-E|\le |\alpha| A/2$. Entonces
$$
 K_N(x,x)=\sqrt q A-\frac12\psi^2
     =E(0)\left[\sqrt{q-1/2}
                     +O\left(\frac{|q'|}q+q^{-1/2}\right)\right].
$$
La integral del término de error dentro del corchete es $O(\log N)$, por monotonía de $q$ a cada lado de cero y porque $\int_{J_N}q^{-1/2}\,dx=O(1)$. Como $\int\sigma=N$ y $\operatorname{tr}K_N=N$, se deduce
$$
 N+O(1)=E(0)(\pi N+O(\log N)),\qquad
 E(0)=\frac1\pi+O\left(\frac{\log N}N\right).
$$
Por tanto
$$
 \int_{\mathbb R}|K_N(x,x)-\sigma(x)|\,dx\le C\log N,\qquad
 |\psi(x)|\le C q(x)^{-1/4},\quad |\psi'(x)|\le C q(x)^{1/4}
                      \quad(x\in J_N).                           \tag{A}
$$

### 6.2. Varianza de una cuenta

Para $N_t=\#\{i:z_i\le t\}$, las intensidades de uno y dos puntos y $K_N^2=K_N$ como operador dan
$$
       \operatorname{Var}(N_t)=\int_{x\le t<y}|K_N(x,y)|^2\,dx\,dy .
$$
La parte con alguna coordenada fuera de $J_N$ cuesta $O(1)$ por proyección y la traza exterior. Dentro de $J_N$, en $y-x\le N^{-1/2}$ basta $|K_N(x,y)|^2\le K_N(x,x)K_N(y,y)\le C N$ por (A) y la fórmula diagonal. El área cruzando el corte en esa región es $O(1/N)$.

Para el resto usamos $s\le y-x\le2s$ con $s$ diádico desde $N^{-1/2}$ hasta $4\sqrt N$. Por la fórmula de §6.1 y (A),
$$
 |K_N(x,y)|^2\le
  \frac C{s^2}\left(\sqrt{\frac{q(x)}{q(y)}}+
                    \sqrt{\frac{q(y)}{q(x)}}\right)
                 +C|\psi(x)|^2|\psi(y)|^2.
$$
El último sumando integra $O(1)$ en total por ortonormalidad. Para los otros se tiene $x,y\in J=J_N\cap[t-2s,t+2s]$ y
$$
 \sqrt{q(x)/q(y)}\le C(1+\sqrt{s/d(y)}),\qquad
               \int_J d(y)^{-1/2}\,dy\le C\sqrt s .
$$
La primera cota usa que $d$ es Lipschitz de constante uno. La segunda se obtiene separando según el signo de $y$ y acotando por dos integrales desde cero de longitud $4s$. De ahí que cada cociente integre $O(s^2)$ en la región correspondiente. Sumando,
$$
              \sup_{t\in\mathbb R}\operatorname{Var}(N_t)
                                                \le C\log N.       \tag{B}
$$

### 6.3. De las cuentas a la rigidez

Para el semieje de $N_t$ la cuenta tiene ley de suma independiente de Bernoulli de parámetros los valores propios de la matriz de Gram restringida. En efecto, cambiar $e^{-1}$ por $u\ge0$ en [81, §3] da la generadora $\det(I+(u-1)M)$ con $0\le M\le I$. Si $Y$ es una de esas Bernoulli centrada, por $|Y|\le1$ se tiene $\log\mathbb E e^{\pm Y}\le C\mathbb E Y^2$ por Taylor. Así (B) implica
$$
 \Pr\{|N_t-\mathbb E N_t|>b\}\le 2e^{-b+C\log N}
 \qquad(b>0).
$$
En $t_r=\sqrt N\,\gamma(r/N)$ para $r=0,\ldots,N$, se tiene $\int_{-\infty}^{t_r}\sigma=r$. Por (A), para $B\ge C_2\log N$ con $C_2$ suficientemente grande, simultáneamente para esos $r$,
$$
                   |N_{t_r}-r|\le B
$$
salvo fallo $\le C e^{-c B}$, incluyendo la unión sobre $r$.

Tomo $B$ entero y $B=o(N)$. Por [81, (1)] a radio $U=B^{2/3}$ y simetría, los dos extremos $z_1,z_N$ están en $[-T-UN^{-1/6},T+UN^{-1/6}]$ con el mismo tipo de fallo. También se puede obtener esta cola directamente con la suma de [76, §2]. Para $x_0=T+UN^{-1/6}$ y $l=\eta\sqrt U\,N^{-1/3}$ con $\eta>0$ chico fijo,
$$
 Nl-\tfrac12 x_0^2\tanh(l/2)
       \le -l U N^{1/3}+C Nl^3
       \le -c U^{3/2}.
$$
Integrar $e^{Nl}G_l(x,x)$ desde $x_0$ hasta infinito cuesta a lo sumo $C e^{-cU^{3/2}}/(l^{3/2}x_0)$ por la integral gaussiana, con $l^{3/2}x_0\ge c$. Esto controla la probabilidad por la media del número de puntos en la cola.

En el acierto de las cuentas, para $3B\le r\le N-3B$,
$$
 t_{r-B-1}<z_r\le t_{r+B}.
$$
En coordenadas del borde la derivada del cuantil es
$$
 a_N'(u)=\frac{\pi}{\sqrt{a_N(u)}\sqrt{1-a_N(u)/(4N^{2/3})}}
                \le C\min(u,N-u)^{-1/3}
                  \qquad(0<u<N).
$$
En la mitad izquierda basta $a_N(u)\ge p_u$ y $a_N(u)\le 2N^{2/3}$, y la otra se trata por simetría. La discrepancia de $x_r^{(N)}$ respecto de $a_N(r)$ queda acotada por $CB\widehat r_N^{-1/3}$ en este rango. Para $r<3B$ se usa $z_1\ge -T-UN^{-1/6}$ y $z_r\le t_{4B}$, con $a_N(4B)\le C B^{2/3}$ por el argumento de §2, que vale para $r=o(N)$. Para $r>N-3B$ se usa $z_N\le T+UN^{-1/6}$ y $z_r>t_{N-4B}$, pues $N_{t_{N-4B}}\le N-3B$. La discrepancia en ambos extremos queda acotada por $C B^{2/3}\le C'B\widehat r_N^{-1/3}$.

Con $B=\lceil(\log N)^2\rceil$ se obtiene el fallo menor que toda potencia inversa, incluso tras la unión temporal de §1. Con $B=\lceil C_D\log N\rceil$ se obtiene el fallo $O_D(N^{-D})$ para un grado elegido, aumentando $C_D$ si hay que pagar también la malla. Esto cierra la verificación de (4a) para el caso utilizado.

## 7. Mejora opcional con logaritmos explícitos

Una variante permite demostrar, con $\Lambda=\log m$ y en el rango de radios de (1a),
$$
 \|\operatorname{Ley}(P_m)-\operatorname{Ley}(\mathcal S)\|_{\rm var}
 \le C(1+R)\big((1+R)^6+\Lambda^2\big)m^{-2/15}\Lambda^{4/5}.
                                                                    \tag{C}
$$
Esta cota usa la estimación de **media de pares** de [81, §2] y la reversibilidad, además de la rigidez con un grado fijo de §6.

### 7.1. Reequilibrar la truncación

Para cada par de tamaños comparables del encadenamiento se usa (4a) con $C\log n$ en vez de $C_\xi n^\xi$, con fallo $O(n^{-4})$ ya incluida la malla. Se toma
$$
 K=\lfloor n^{2/5}(\log n)^{3/5}\rfloor,\qquad L=\lfloor K/8\rfloor .
$$
El cálculo de los cuantiles sigue válido porque $K=o(n)$. Ahora
$$
 K^{4/3}n^{-2/3}\le (\log n)K^{-1/3},\qquad
 Kn^{-2/3}\le(\log n)K^{-2/3}.
$$
Así (4b) y (4c) se conservan con $C\log n$ en el mismo lugar. El principio del máximo da un error $C n^{-2/15}(\log n)^{4/5}$. La suma sobre las duplicaciones lo conserva hasta constante, pues
$\sum_{r\ge0}2^{-2r/15}(\log m+r)^{4/5}\le C(\log m)^{4/5}$. El fallo queda $O(m^{-4})$. El rango de índices de (3) sigue incluido.

### 7.2. Ensayar las brechas sin malla

Sea $X=X^{(j)}$ en el intervalo estacionario $[a,b]=[-8R,8R]$. Para una función suave $f$ acotada de las coordenadas con derivadas acotadas, se aplica Itô en los dos sentidos de tiempo, con la misma deriva de $f$ por reversibilidad. Si $M$ y $\widehat M$ son las martingalas en los sentidos directo e inverso desde sus respectivos orígenes, por sustracción
$$
  2(f(X(t))-f(X(a)))=M_{t-a}-\widehat M_{b-a}+\widehat M_{b-t}.
$$
Las integrales de deriva existen camino a camino por ausencia de colisiones. Las martingalas son de cuadrado integrable y ambas tienen segundo momento final $(b-a)\mathbb E|\nabla f(X(0))|^2$ por estacionariedad y varianza unitaria de los ruidos. Por la desigualdad maximal en $L^2$ en cada sentido se obtiene
$$
 \mathbb E\sup_{t\in[a,b]}|f(X(t))|^2
 \le C\left(\mathbb E f(X(0))^2+R\mathbb E|\nabla f(X(0))|^2\right).
                                                                    \tag{D}
$$

Sea $\chi$ suave entre cero y uno, igual a uno en $[-1,1]$ y nula fuera de $[-2,2]$. Para $0<d\le1/2$, $U$ grande y $2U\le j^{2/3}$, usemos
$$
 f_{i\ell}(x)=\chi(x_i/U)\chi(x_\ell/U)
                        \chi((x_i-x_\ell)/d),\qquad i<\ell.
$$
Si alguna pareja tiene ambas coordenadas en $[-U,U]$ y brecha $\le d$ en algún tiempo, la suma de los supremos temporales de $f_{i\ell}^2$ sobre las parejas es al menos uno. El sumando $f_{i\ell}^2$ está acotado por el indicador de ambas coordenadas en $[-2U,2U]$ y brecha $\le2d$, y $|\nabla f_{i\ell}|^2$ por $C d^{-2}$ veces ese mismo indicador. La suma de las esperanzas de los indicadores es $\le C U^3 d^3$ por la integral de la intensidad de parejas de [81, §2]. Por (D) y Markov se tiene así
$$
 \Pr\{\exists t\in[-8R,8R],\ i<\ell:
  \ X_i(t),X_\ell(t)\in[-U,U],\ X_i(t)-X_\ell(t)\le d\}
       \le C U^3(d^3+Rd)\le C R U^3d.                            \tag{E}
$$
La suma se hace después de estimar cada martingala. No aparecen productos de gradientes de parejas diferentes.

### 7.3. Parámetros finales

Tomamos
$$
 \begin{split}
 k&=\lceil C_0'((1+R)^3+\Lambda)\rceil,\qquad
 U=C_1'((1+R)^2+\Lambda^{2/3}),\\
 \delta&=C_2'm^{-2/15}\Lambda^{4/5},\qquad h=\delta^2/\Lambda^2 .
 \end{split}
$$
Primero se toma $C_0'$ para (4) y (7) de [80], con fallo $O(m^{-2})$. Después $C_1'$ para que $k+1\le c(U/2)^{3/2}$ y para la cota de norma de (6). En efecto $U^{3/2}\ge (C_1')^{3/2}\Lambda$, mientras que $U^2/R\ge (C_1')^2\Lambda$ tanto en $R\le\Lambda^{1/3}$ como en $R\ge\Lambda^{1/3}$. El resto del fallo de (6) se acota con $\delta^2/h=\Lambda^2$. Resulta un costo total $O(m^{-2})$ incluyendo los factores polinómicos de unión. Se conservan $k+1\le\lfloor m^{2/5}/8\rfloor$ y $2U\le m^{2/3}$.

Por último $C_2'$ absorbe el error de §7.1 con margen, por ejemplo hasta $\delta/4$. Se mantiene
$$
  R^2m^{-1/3}/h=O(m^{-3/105}\Lambda^{2/5})=o(1),
  \qquad (R U+R^3)m^{-1/3}=o(\delta).
$$
Así vale (7) de [82] con fallo $O(m^{-2})$. Para (8), fuera del fallo de norma en (6) aplicamos (E) con $d=8\delta$ por (5). Cuesta $C R U^3\delta+O(m^{-2})$. Como $k\le C U^{3/2}$, el costo $kU\delta$ de (9) queda absorbido en $C R U^3\delta$. Por la misma desintegración y el mismo límite de §5 resulta (C). En esta variante se fijó un grado de fallo para la aproximación en norma. El enunciado original (3), con su cuantificador sobre todos los grados, queda demostrado por §§1–3 y 6.
