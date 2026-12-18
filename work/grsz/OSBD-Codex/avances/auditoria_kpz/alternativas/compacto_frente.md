# Todos los premios accesibles en la ventana difusiva del frente

## 1. La conclusión, condicional a precio extremo finito

Suponemos $r=r_*=\lim_{c\uparrow1}r(c)<\infty$ y escribimos $v=v(r)$, $\beta=G(1-)=v-r$. Usamos [N251](critica_colas.md), [N259](escala_extrema.md), [N266](fila_exacta.md) y su [segunda lectura](../lecturas/fila_exacta.md). Se trata de los relojes ordinarios de tasa uno en la recta, con las marcas de $(a,b]$ y los mismos relojes en todos los reinicios. No se usa (CU). Ponemos
$$
  E(i,a;j,b)=H_{a,b}(i,j)+r(j-i)-v(b-a).
$$
Tomamos $T\ge1$ y dos constantes $A>0$, $0<d\le1$. Las puntas inicial y final están en el tubo
$$
  0\le a<b\le T,\qquad
  |i-a|\le A\sqrt T,\qquad |j-b|\le A\sqrt T .
$$
Se admiten traslaciones comunes deterministas en tiempo y fila. Sean $P_{a,b}(i)$ la última fila alcanzable desde $i$ y $B_{a,b}(j)$ la primera fila desde la que se alcanza $j$.

**Proposición.** Para todo $1\le p<\infty$,
$$
 \left\|\sup_{\substack{\text{puntas en el tubo},\ b-a\ge dT\\
                         H_{a,b}(i,j)>-\infty}}
                    |E(i,a;j,b)|\right\|_p=o(\sqrt T).
 \tag{Tubo-frente}
$$
El supremo vacío es cero. No se elimina la restricción de acceso. Se permite elegir las puntas entre las accesibles después de conocer la muestra. Se cumple además
$$
 \left\|\sup_{\substack{0\le a<b\le T\\|i-a|\le A\sqrt T}}
          |E(i,a;P_{a,b}(i),b)|\right\|_p=o(\sqrt T)
 \tag{Todas-puntas}
$$
sin restricción sobre el extremo final ni la duración. Vale lo mismo hacia atrás para $E(B_{a,b}(j),a;j,b)$ si $|j-b|\le A\sqrt T$.

Para precisar la diferencia entre las dos afirmaciones, el premio de permanecer en una fila durante $\sqrt T$ tiene media $\sqrt T$. Si se admitieran esas dos puntas en (Tubo-frente) con tiempo corto, el centrado cobraría $v\sqrt T$, con $v>1$. El error inferior ya no sería despreciable.

## 2. Última fila en una ventana de inicios a tiempos fijos

Trabajamos en el sentido directo o en el inverso con el eje espacial negado, siempre con el tiempo de exploración creciente. Denotemos por $D_t(x)$ la parte negativa de $E$ para la conexión hasta la última fila en ese sentido, empezando en $x$. Denotemos por $P_t(x)$ su punto final en las coordenadas de exploración. Para cualquiera de los dos sentidos, N266 implica $a_p(t)=\|D_t(0)\|_p/\sqrt t\to0$. Para cualquier $C>0$ fijo afirmamos
$$
     h_p(t)=\frac1{\sqrt t}
        \left\|\max_{|x|\le C\sqrt t}D_t(x)\right\|_p\longrightarrow0 .
 \tag{Inicio-variable}
$$
Por homogeneidad esto vale en ventanas con centro entero cualquiera.

En dos losas de duración $t$ se puede concatenar por la punta de la primera, cualquiera sea $x$. Así
$$
      D_{2t}(x)\le D_t(x)+D'_t(P_t(x))
$$
con primas para los relojes de la segunda losa. Si $\Lambda$ son los enteros de $[-C\sqrt{2t},C\sqrt{2t}]$, el número de elementos de $P_t(\Lambda)$ es uno más el número de parejas adyacentes cuyas puntas rápidas siguen sin encontrarse. Por reflexión para dos caminatas,
$$
              \mathbb E\# P_t(\Lambda)\le 1+C_1 C,\qquad t\ge1 .
$$
Dada la primera losa, se puede acotar la potencia $p$ del máximo de la segunda por la suma de las potencias en los puntos distintos. El costo en norma es a lo sumo $(1+C_1 C)^{1/p}a_p(t)\sqrt t$. Para $t$ grande se cubre $\Lambda$ por dos ventanas trasladadas de radio $C\sqrt t$. La primera losa cuesta a lo sumo $2^{1/p}h_p(t)\sqrt t$. Por tanto
$$
    h_p(2t)\le 2^{1/p-1/2}h_p(t)
                       + 2^{-1/2}(1+C_1 C)^{1/p}a_p(t).
$$
Para $p>2$ el coeficiente es menor que uno, y en toda banda inicial de tiempos acotados mayores que uno el máximo tiene momentos acotados por la cota del alcance. Iterando como en N266 §3 se obtiene la tesis. Para órdenes menores se aumenta $p$.

Para la parte positiva de **cualquier conexión** que termine en $j$ físico, en una losa de duración $t$ se tiene
$$
        E(i,a;j,b)^+\le (W_t^{(-j)}(r)-vt)^+,
$$
donde $W$ es el máximo en la exploración inversa en esa losa. Aquí y en lo sucesivo $(-\infty)^+=0$. Por (Recta-extrema) de N259 el máximo de este techo para $j$ en una ventana de radio $C\sqrt t$ cuesta también $o(\sqrt t)$ en toda norma, en cualquier traslación determinista. En estas estimaciones de norma el cociente por $\sqrt t$ está además acotado para todo $t\ge1$, por (Palabras) y el alcance en bandas acotadas.

## 3. Envolver los tiempos de inicio y final

Para $m\ge A+4$ consideremos desde tiempo cero las puntas más rápidas de los enteros que redondean hacia afuera $-m\sqrt T$ y $m\sqrt T$. Con excepción de probabilidad $\le C e^{-c m}$, cada una se aparta de su recta de velocidad uno a lo sumo $m\sqrt T/2$ en todo $[0,T]$. Basta la desigualdad maximal exponencial para el Poisson centrado, con exponente $c\min(m^2,m\sqrt T)$, aflojando constantes. La misma comparación se hace en sentido inverso desde $T$ comenzando en los redondeos de $T\pm m\sqrt T$.

Si $m\ge 4(A+2)$ y estas cuatro condiciones se cumplen, toda punta rápida desde un inicio cualquiera del tubo queda dentro de la banda de radio $2m\sqrt T$. En efecto, al arrancar se encuentra entre las dos puntas extremas correspondientes y éstas no se cruzan después. En los tiempos de salto se usan las posiciones ya actualizadas en la dirección de exploración. Para los cortes físicos, puede haber una discrepancia de una fila al atravesar la marca del corte, absorbida por el margen. Asimismo cualquier camino entre dos puntas del tubo está dentro de esa banda, por comparación con la punta derecha en sentido directo y la izquierda en el inverso. La prueba es simultánea y no requiere que los instantes de inicio sean tiempos de parada. Se necesita una segunda banda para acotar el premio de la conexión a una punta rápida. Aunque se haya localizado la punta final, el óptimo hasta ella puede separarse del camino más rápido. Imponemos las mismas cuatro condiciones con radio $4m$ además de las de radio $m$. Una pareja de (Todas-puntas), en cualquiera de los dos sentidos, ya tiene sus dos extremos en el tubo de radio $2m\sqrt T$. Una de las puntas directas del segundo par de control queda por la derecha de su inicio y una de las inversas por la izquierda de su destino en los tiempos respectivos, con margen de al menos $2m\sqrt T-1$ respecto del centro. Por tanto todo camino que conecte esos extremos permanece en la banda de radio $8m\sqrt T$. El mismo argumento de orden admite cualquier pareja con extremos en el tubo de radio $A\sqrt T$. Podemos tomar el primer entero $m=\mathcal M$ a partir del umbral anterior para el que se satisfacen las ocho condiciones. Entonces
$$
                 \mathbb P\{\mathcal M>m\}\le C_A e^{-c m}.
 \tag{Marco-frente}
$$

Para un entero $m$ determinista, descompongamos $[0,T]$ en las mallas diádicas de longitudes $s=T2^{-k}\ge1$. En cada intervalo de cada malla tomemos los tres máximos del §2 para la banda de radio $8m\sqrt T$ en el instante pertinente. Se toma el techo positivo en el extremo terminal físico, y las dos partes negativas relativas a la última fila desde cada extremo en su sentido respectivo. Cada ventana se cubre por a lo sumo $C(m+1)2^{k/2}$ ventanas de radio $2\sqrt s$ con centros enteros deterministas. Por el §2, si $Y_{k,m}$ es el mayor de los máximos de toda esa generación,
$$
    \frac{\|Y_{k,m}\|_p}{\sqrt T}\le
       C_p(m+1)^{1/p}2^{-k(1/2-3/(2p))}\epsilon_p(T2^{-k}),
 \tag{Generación}
$$
con $\epsilon_p$ acotada en $[1,\infty)$ y tendente a cero en el infinito. Se ha contado el factor $2^k$ de intervalos dentro de la potencia $p$, sin independencia.

Un intervalo arbitrario se descompone en a lo sumo dos intervalos por generación y dos recortes en intervalos finales de longitud menor que dos. En los recortes para la parte negativa de una conexión viable se usa que el premio es no negativo. Para ambas partes, el número de avances está acotado por el número de marcas pagadas. Desde cualquier fila en la banda, todo premio de subintervalo se acota hacia atrás por el máximo con extremo fijo en la misma fila terminal al final del intervalo entero, extendiendo por permanencia antes y después. En todos estos intervalos y todas las filas necesarias hay $O((m+1)T^{3/2})$ pares de fila e intervalo, y por (Palabras) el máximo de los costos de los recortes, $Y_{*,m}$, tiene norma a lo sumo $C_p\log(2+(m+1)T)$.

Para la cota superior se suma por el camino óptimo, dividiendo su premio en las piezas de la descomposición. Para la inferior en (Todas-puntas) se concatenan los óptimos de las piezas que unen **las posiciones de la trayectoria más rápida**. El extremo que determina cada pieza es exactamente la última fila a partir de su entrada en esa pieza. Por tanto, cuando $\mathcal M=m$, para (Todas-puntas) en los dos sentidos y la parte positiva de (Tubo-frente) incluso sin restricción de duración, un único control es
$$
       Y_m=2Y_{*,m}+2\sum_{k\ge0:\,T2^{-k}\ge1}Y_{k,m}.
$$
Para $p>3$, (Generación) es sumable en $k$. Por convergencia dominada $\|Y_m\|_p/\sqrt T\to0$ a $m$ fijo, con cota polinómica en $m$ uniforme en $T$. Para el índice aleatorio se usa $\|Y_m\mathbf1_{\{\mathcal M=m\}}\|_p\le\|Y_m\|_{2p}\mathbb P(\mathcal M=m)^{1/(2p)}$ y (Marco-frente). Esto completa (Todas-puntas) y la cota superior, sin condicionar en la banda al aplicar el §2.

## 4. Corregir el destino en un último tramo

Fijemos primero $m$ y trabajemos en $\mathcal M=m$. Queremos un error menor que $\epsilon\sqrt T$ fuera de una excepción que tiende a cero. Para todas las parejas del enunciado con acceso, sea $s=B\sqrt T$, con $B>4(2m+A+1)$ fijo que aumentaremos. Para $T$ grande se tiene $s<dT$. Tomemos
$$
            k=P_{a,b-s}(i),\qquad u=(j-k)/s.
$$
Entonces $|u-1|\le(2m+A)/B$, en particular $j\ge k$. El destino sigue siendo accesible desde $k$ en $b-s$. En efecto el camino más rápido alcanza a tiempo $b$ una fila al menos $j$ y, tras llegar a $j$, se puede permanecer en ella. Esta observación evita elegir un origen aleatorio con los relojes de la última losa y aplicarle después una cota para orígenes fijos.

Por (Todas-puntas) el primer tramo tiene exceso acotado en valor absoluto por $o_{L^p}(\sqrt T)$ simultáneamente. En el segundo necesitamos
$$
                 H_{b-s,b}(k,j)\ge vs-r(j-k)-\epsilon\sqrt T .
 \tag{Último-tramo}
$$
En $u<1$ se tiene $G(u)=v-ru+o(1-u)$ cuando $u\uparrow1$, porque $G'(u)\to-r$ y $G(1-)=\beta$. Fijamos $B$ tan grande que
$$
          G(u)\ge v-ru-\epsilon/(4B)
                   \qquad(1-(2m+A)/B\le u<1).
$$
En $1-(2m+A)/B\le u\le1-\delta$ con $\delta>0$ después fijado, se usa la cota inferior de (Forma) con tolerancia $\epsilon/(4B)$. Se puede acortar el intervalo a $[\lceil b-s\rceil,\lfloor b\rfloor]$ y permanecer al principio y al final. Los redondeos cuestan $o(s)$ uniforme por continuidad en un compacto interior ligeramente ampliado. Una unión sobre un número polinómico en $T$ de elecciones enteras deja un costo exponencial en $s$.

Para $u\ge1-\delta$ aplicamos (Accesibles) de N251 §6 con tolerancia $\epsilon/(4B)$, eligiendo $\delta$ suficientemente pequeño, en particular $|r|\delta\le\epsilon/(4B)$. La uniformidad sobre relojes de todo el horizonte se obtiene tomando bloques de longitud $2s$ que empiezan en múltiplos de $s$, con traslaciones correspondientes en filas por la parte entera del tiempo inicial del bloque. Cada último tramo está contenido en uno de ellos, sus filas están a distancia $O_{m,A}(s)$ del centro de referencia y la unión cuesta a lo sumo $C(1+T/s)e^{-c s}$. Si $u>1+\delta$, salvo una excepción de este mismo orden no hay acceso, por la cota de Poisson para el alcance extendiendo el intervalo a extremos enteros y la unión polinómica. Para $|u-1|\le\delta$ queda la estimación pedida por $v-ru=\beta+r(1-u)$. Esto prueba (Último-tramo) y la negligibilidad en probabilidad del error inferior a $m$ fijo.

Para la integrabilidad uniforme, en vez de una precisión $\epsilon$ tomemos $B=5(2m+A+1)$. Si $s<dT$ se puede seguir el mismo camino y acotar la pérdida en el último tramo por $|v|s+|r|(s+(2m+A)\sqrt T)$ sin exigir más que el acceso. Si $s\ge dT$, en todo el intervalo usamos $H\ge0$ y $T\le B\sqrt T/d$. Así la pérdida total dividida por $\sqrt T$ está acotada por el costo de (Todas-puntas) en esas unidades más $C_{v,r,A,d}(1+\mathcal M)$, con momentos uniformes a todo orden. (Marco-frente) da primero la convergencia en probabilidad retirando el corte en $m$, y luego la convergencia en cada norma de (Tubo-frente).

Los supremos son medibles. En una banda determinista de filas durante $[0,T]$ hay finitas marcas y las decisiones de acceso y premio sólo dependen de qué marcas están en cada intervalo. En (Todas-puntas) se agotan las bandas usando (Marco-frente). Entre tiempos de marcas los centrados son afines y se pueden tomar supremos en las piezas de intervalos definidas también por las restricciones lineales de tiempo y banda, conservando los lados incluidos en los extremos.

## 5. Dos consecuencias a velocidad uno

Para $m=t+x\sqrt t+o(\sqrt t)$ entero, $x$ fijo, sea $I_t$ el indicador de acceso de $(0,0)$ a $(m,t)$. Al mismo tiempo que $\mathbb P(I_t=1)\to1-\Phi(x)>0$ por el conteo de la punta, (Tubo-frente) da
$$
  \frac{H^+_{0,t}(0,m)-\beta t I_t}{\sqrt t}
                         + r x I_t\longrightarrow0
                     \quad\text{en todo }L^p\text{ finito}.
$$
En la ley condicionada al acceso la primera fracción converge a $-r x$ en los mismos órdenes. El factor $I_t$ no se puede omitir con el piso. Con ventana transversal difusiva acotada, la misma aproximación de las pérdidas vale simultáneamente para todo el campo restringido a acceso en compactos de duración positiva. No se establece continuidad del indicador de acceso.

Aún bajo $r_*<\infty$, escribimos $s,t$ para los tiempos, $D_{s,t}^j=j-B_{s,t}(j)$ para el alcance y $W_{s,t}^{\,j}$ para el máximo afín hacia $j$. Para $0\le s<t\le T$, $|j-t|\le A\sqrt T$, sin restricción inferior de duración, se tiene simultáneamente para $\delta\ge0$,
$$
 W_{s,t}^{\,j}(r+\delta)-(t-s)v(r+\delta)
        =\delta(D_{s,t}^j-(t-s))+o_{L^p}(\sqrt T).
 \tag{Cara-móvil}
$$
En esta expresión $W$ maximiza $H_{s,t}(i,j)+(r+\delta)(j-i)$ sobre $i$. La cota inferior es (Todas-puntas) inversa. Para la superior a precio $r$ no basta el techo ya probado para dos puntas en el tubo, pues el otro extremo es libre. Se justifica a continuación.

Sea $\mathcal V_{s,t}^j$ la media sobre la entrada de gradientes $U$ independiente en $s$ de la altura en $j$ a tiempo $t$, menos la altura inicial en $j$ y menos $(t-s)v$. En este promedio se fijan los relojes de la losa. Se cumple
$$
       W_{s,t}^{\,j}(r)-(t-s)v \le \mathcal V_{s,t}^j
$$
por Jensen. Para cada terminal $j$ fijo a tiempo $T$, la variable $\mathcal V_{T-u,T}^j$ es una martingala en $0\le u\le T$ con la filtración común de los relojes explorados hacia atrás. Es (Martingala) de [04](../prueba/04_listas.md), válida aquí por el primer momento, la invariancia de $U$ y $1+\mathbb E U^+=v$. También se ve integrando primero la entrada y la parte añadida de la losa. La salida reanclada tiene los gradientes de $U$ y el ancla tiene el crecimiento medio correspondiente, sin precisar independencia entre salida y ancla. En los tiempos de salto se toma la versión lateral de martingala y se conservan ambos lados en el supremo.

Para cada entero fijo $m\ge1$, por Doob aplicado al máximo de los módulos, que es submartingala, a $p>1$,
$$
 \left\|\sup_{0\le s\le T}\max_{|y-T|\le 2m\sqrt T}
                |\mathcal V_{s,T}^y|\right\|_p
 \le\frac p{p-1}\left\|\max_{|y-T|\le 2m\sqrt T}
                |\mathcal V_{0,T}^y|\right\|_p=o(\sqrt T).
$$
La última estimación es la versión de (Recta-extrema) para entrada promediada. El cociente por $\sqrt T$ se acota por $C_p(m+1)^{1/p}$ por cubrimiento con ventanas fijas trasladadas.

Desde $j$ en $t$ prolongamos por un óptimo a $y=P_{t,T}(j)$, usando $y=j$ si $t=T$. Por composición a entrada fija y luego promedio,
$$
           \mathcal V_{s,t}^j\le
                 \mathcal V_{s,T}^y-E(j,t;y,T).
$$
Las dos alturas iniciales en los anclajes tienen diferencia media $r(y-j)$, que aporta exactamente el centrado espacial del término restado. Por (Marco-frente) y (Todas-puntas) podemos usar la estimación de Doob en la banda $m=\mathcal M$, pagando el mismo Hölder y la suma de colas que antes. Queda un techo simultáneo $o_{L^p}(\sqrt T)$ para $\mathcal V_{s,t}^j$ y por tanto para el máximo afín al precio crítico centrado. Como $v(r+\delta)=v+\delta$ y ningún candidato excede el alcance, el error superior de (Cara-móvil) es a lo sumo ese techo para todo $\delta\ge0$. El inferior se obtuvo usando la propia punta. Esto prueba la afirmación.

Como consecuencia, para cualquier $\delta_0>0$, todos los orígenes óptimos a precios $\ge r+\delta_0$ están a distancia $o_{L^p}(\sqrt T)$ de la primera fila accesible en estas mismas ventanas. En efecto, si $m$ es el avance elegido, $\delta(D_{s,t}^j-m)$ es a lo sumo la diferencia entre el techo al precio crítico y la puntuación centrada de la primera fila. Al precio crítico mismo sólo se afirma la aproximación para el premio.

