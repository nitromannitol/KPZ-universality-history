# Verificación del tubo en el borde y cortes elegidos por los relojes

15 de diciembre de 2026, Santiago. Revisé N273, conservado en N278, y el cambio de las líneas 68 y 74 en N279. Los números de línea sin otra indicación corresponden a N279. En toda afirmación con $r=r_*$ finito escribo $v=v(r)=\beta+r$, sin presuponer el signo. Los relojes son los Poisson ordinarios de tasa uno en las filas físicas. Las consultas de un mismo enunciado simultáneo usan el mismo ambiente. Se conserva $H=-\infty$ en ausencia de acceso. Sólo se aplica el piso en las conclusiones sobre $H^+$.

**Dictamen.** Favorable para N279 bajo $r_*<\infty$. En N273 faltaba encerrar todas las trayectorias que conectan un extremo con su punta rápida. La segunda banda basta. El argumento no necesita (CU), (IB) ni los límites del interior reescalado. El límite para el tubo se extiende hasta duraciones mucho mayores que $\sqrt T$ y esa restricción es óptima si se prescribe sólo una duración mínima. Verifiqué también la cara móvil y la consulta en tiempos de primer acceso.

En los §§6–8 obtengo tres formas adicionales de estudiar el signo. La media del gradiente desde todo infinito asignando cero en los infinitos restantes converge a $r_*$ en sentido extendido. En el caso finito se puede leer el precio en una excursión aún abierta, en el truncamiento de las ya cerradas o en sus colas de orden inverso, y se tiene $G_+'(1+\delta)\to-r_*$ para la pared más rápida de N272. Los dos procedimientos de truncar o cambiar de tasa en una excursión dan correcciones distintas. No obtuve una desigualdad estricta que decida el signo.

## 1. Premisas y la contracción a tiempos fijos

En las líneas 5–31 la puntuación es $E(i,a;j,b)=H_{a,b}(i,j)+r(j-i)-v(b-a)$. N017, líneas 5–22, da composición con la marca de corte asignada al tramo que termina ahí en tiempo físico. La regla se conserva cuando se cambia la orientación de la exploración. En la inversa se niega la fila para escribir avances positivos y se cobra en la fila que se abandona al retroceder. Las líneas 103–109 de N017 justifican $v>1$. La afinidad $v(r+\delta)=v+\delta$ para todo $\delta\ge0$ sale de la convexidad, el límite de las derivadas interiores y la cota de Lipschitz, como en N173 y N251, líneas 125–135.

Se necesitan dos resultados previos a duraciones deterministas. N266, líneas 14–25 y 131–134, da $\|E\|_p=o(\sqrt t)$ en la propia punta rápida en ambas orientaciones. El paso a la directa conserva conjuntamente alcance y premio por N261, líneas 30–67, y N272, líneas 106–110. N259, líneas 13–19 y 116–133, da el máximo sobre una ventana de radio $C\sqrt t$ para la recta inversa y la entrada de equilibrio **promediada**, a precio $r$ y centro $vt$. En el segundo caso los momentos altos son de la variable que ya promedió la entrada. No se atribuyen esos momentos a $U$. No se usó la conclusión de tubo para demostrar estos dos datos.

**Líneas 35–56.** En dos losas el origen de la segunda es $P_t(x)$ y el extremo global es $P'_t(P_t(x))$. La concatenación allí da la cota superior de las pérdidas aunque el óptimo total evite el corte elegido. En cada sentido, puntas rápidas distintas avanzan por relojes distintos de tasa uno hasta tocarse, y tras el encuentro coinciden. La distancia de las vecinas es la caminata simétrica de tasa dos desde uno absorbida en cero. Por N251, líneas 39–43, la probabilidad de seguir distintas es a lo sumo $C_0/\sqrt t$. Para una lista de enteros consecutivos el número de valores distintos del mapa creciente es uno más el número de cambios, incluso cuando éste salta por varias filas de una vez. Por tanto
$$
 \mathbb E\#P_t(\Lambda)
       \le1+(|\Lambda|-1)C_0/\sqrt t\le1+2\sqrt2 C_0 C.
$$
La imagen entera aleatoria es medible en la primera losa. Condicionada ésta,
$$
 \mathbb E\!\left[\max_{y\in P_t(\Lambda)}D'_t(y)^p
                 \,\middle|\,\mathcal F_1\right]
       \le \#P_t(\Lambda)\,t^{p/2}a_p(t)^p .
$$
No se independizan las variables dentro de la segunda losa. Para la primera, dos intervalos de $2\lfloor C\sqrt t\rfloor+1$ enteros cubren $\Lambda$ para $t$ suficientemente grande a $C>0$ fijo. Se usa máximo a la potencia $p$ acotado por suma, y Minkowski entre las losas. El coeficiente $2^{1/p-1/2}$ es estrictamente menor que uno para $p>2$. Se itera desde una base real $[t_0,2t_0)$ con norma acotada por el alcance, haciendo pequeño primero $\sup_{s\ge t_0}a_p(s)$. Para $p\le2$ se pasa desde un orden mayor. La iteración no requiere tasa ni acotación de una esperanza condicionada en un camino seleccionado.

**Líneas 58–62.** A destino físico $j$ el premio de todo camino desde $i$, con el ajuste $r(j-i)$, es a lo sumo el máximo inverso sobre todos los orígenes. A los centros enteros trasladados se aplica N259 en la ventana de destinos. Los cocientes de norma por $\sqrt t$ quedan acotados también sobre cada compacto de tiempos mayores o iguales que uno por (Palabras), la cota de Poisson del alcance y una cantidad acotada de filas. En (Inicio-variable) sólo se acota la parte negativa de las conexiones hasta la punta. El techo de esta segunda comparación cubre todas las conexiones a un destino dado.

## 2. El segundo recinto y la suma de losas

**Líneas 66–74.** Para un Poisson centrado en $[0,T]$, la desigualdad maximal de sus exponenciales con los dos signos y parámetro de orden $\min(m/\sqrt T,1)$ da el exponente $c\min(m^2,m\sqrt T)$ a tolerancia $m\sqrt T/2$. Con $T\ge1$ se retiene $Ce^{-c'm}$ ajustando constantes. Se suma sobre las cuatro trayectorias y sus cuatro análogas de radio $4m$. No se pide independencia. Si falla la primera elección de un entero bueno hasta $m$, fallan las condiciones de $m$ mismo.

La comparación más precisa usa que, para radio $m$, las dos trayectorias de control de cada orientación están a cada lado del eje, entre $m\sqrt T/2-1$ y $3m\sqrt T/2+2$ de éste, incluyendo los cortes laterales. Al iniciar una exploración en el tubo de radio $A\sqrt T$ queda entre ellas. Para un camino cualquiera con ambos extremos en ese tubo, el extremo inicial da la barrera derecha directa y el final la izquierda inversa. Esto encierra el camino. Para (Todas-puntas) en N273, la misma comparación localizaba la **punta** a distancia menor que $2m\sqrt T$, pero de ahí no se deducía que el camino óptimo hasta ella estuviera entre las dos barreras elegidas. En particular un óptimo directo podría retrasarse a la izquierda y reunirse al final con la punta. No hacía falta que ese óptimo siguiera la trayectoria rápida para usar una cota inferior por concatenación, pero sí hacía falta ubicarlo para la cota superior.

N279 resuelve el punto. Con radio $4m$ el control de cada lado queda al menos a $2m\sqrt T-1$ del eje y como máximo a $6m\sqrt T+2$. Para $m\ge4(A+2)$ el primer recinto efectivo $3m\sqrt T/2+2$ cabe dentro de los nuevos controles. En todos los cortes se puede comparar antes y después de la marca manteniendo la asignación física de los extremos. En particular la posición inversa $B_{u,b}(j)$ usa $(u,b]$, de modo que al pasar por una marca de $u$ se consulta el otro límite sólo en edades estrictamente mayores. La diferencia en la propia marca es de una fila a lo sumo. Se obtiene el radio $8m\sqrt T$ con holgura. Ésta es una inclusión simultánea para todos los tiempos elegidos, sin usar Markov en esos tiempos.

**Líneas 74–88.** A nivel $k$ hay $2^k$ intervalos de duración $s=T2^{-k}$. En cada extremo pertinente se necesitan $O((m+1)2^{k/2})$ ventanas de radio $2\sqrt s$ con centros enteros deterministas para los tres máximos. La suma de las potencias $p$ y la división por $\sqrt T$ cuestan
$$
 C_p(m+1)^{1/p}2^{3k/(2p)}2^{-k/2}\epsilon_p(s),
$$
con $\epsilon_p$ acotada y tendente a cero por §1. El factor ocho de N279 sólo cambia la constante. Se eligen las piezas diádicas maximales incluidas en el intervalo. A una misma escala hay a lo sumo dos, pues los padres de las piezas maximales deben cortar los extremos. En las celdas más finas, de duración en $[1,2)$, quedan a lo sumo dos recortes. Un camino de cualquier recorte se prolonga por permanencia de ambos lados. El cobro máximo con el destino fijado al fin de la celda domina tanto el premio como el desplazamiento, y
$$
 |E|\le(1+|r|)\,\text{máximo de marcas de la celda}+2|v|
$$
para una conexión viable. Se amplía en dos filas el intervalo de destinos por el cambio del centro en la celda. Son $O((m+1)T^{3/2})$ ensayos. (Palabras), línea 11 de N017, con duración menor que dos, da una cola exponencial a partir de un umbral absoluto. Tras la unión, la norma del máximo es $O_p(\log(2+(m+1)T))$, con constante según $p$.

Para el techo se parte el propio óptimo, se suman puntuaciones y se usa el techo en cada destino físico del corte. Para el piso se parte la trayectoria rápida y se elige en cada pieza un óptimo entre las posiciones así fijadas. Cada pieza termina en la punta rápida de su inicio en el sentido de exploración respectivo, por composición de alcances. Los premios se suman sin pérdida de marcas. Se llega así a $Y_m$ de la línea 86. Para $p>3$ hay sumabilidad geométrica y convergencia dominada a $m$ fijo. La cota polinómica uniforme en $m$ y Hölder con la cola de $\mathcal M$ permiten sumar en el índice aleatorio antes de descender de orden. En particular el argumento cubre simultáneamente todos los subintervalos de **una misma trayectoria rápida** que arrancó en el tubo. Sus cortes siguen en el primer recinto y sus óptimos en el segundo. Usaré esta observación en §§5 y 7.

## 3. El tramo corrector y la duración mínima óptima

**Líneas 92–110.** Sea $L=b-a$. A $m$ fijo la elección $s=B\sqrt T<L$, $B>4(2m+A+1)$, da para $k=P_{a,b-s}(i)$
$$
 |(j-k)-s|\le(2m+A)\sqrt T,\qquad
 k\le j\le P_{b-s,b}(k).
$$
La última desigualdad usa la composición del alcance y el acceso original. Por saltos unitarios se llega a $j$ y se puede permanecer allí. No se presupone que un óptimo anterior pase por $k$. Una búsqueda del destino sin el primer control $k\le j$ sería insuficiente.

Con $u=(j-k)/s$ se usa la derivada lateral de $G$ en uno y la identidad $\beta=v-r$. Si $C=2m+A$, se elige primero $B$ tan grande que el módulo del error en la tangente sea a lo sumo $\epsilon(1-u)/(4C)$ para $1-C/B\le u<1$. La pérdida en premio es a lo sumo $\epsilon\sqrt T/4$. Fijado después $\delta>0$, para $u\le1-\delta$ el paso al intervalo con extremos enteros hacia dentro cambia la velocidad en $O(1/s)$ y mantiene un compacto interior ligeramente mayor. Por la continuidad de $G$ el costo de redondeo es $o(s)$ uniforme a $B$ fijo. El piso de (Forma) en N017, líneas 41–51, admite la unión sobre todos los intervalos y todas las parejas de filas enteras consideradas, en número polinómico en $T$.

Para $u\ge1-\delta$ se usa N251, líneas 164–173. Los bloques tienen horizonte $2s$, duración consultada $s$ y por tanto fracción $1/2$. Se traslada en el tiempo por el inicio del bloque y en la fila por su parte entera. Las filas iniciales quedan en $[-C's,C's]$ con $C'$ fijo a $m,A,B$ fijos. Se puede completar el último bloque fuera de $[0,T]$ por relojes frescos. La cota es simultánea para los extremos reales dentro del bloque y sólo requiere acceso para la pareja concreta. Para $u>1+\delta$ un alcance desde el tiempo redondeado hacia abajo hasta el final redondeado hacia arriba tendría que superar $(1+\delta)s$. La unión polinómica y Chernoff lo excluyen. En el resto se toma $|r|\delta\le\epsilon/(4B)$, conservando la tolerancia de (Accesibles) al disminuir $\delta$. Queda la línea 101. El orden de las elecciones impide exigir a (Forma) una uniformidad hasta velocidad uno.

**Líneas 112–114 y mejora.** Se puede reemplazar $dT$ en la línea 18 por cualquier umbral determinista $\ell_T$ tal que $\ell_T/\sqrt T\to\infty$. En probabilidad basta que $s<\ell_T$ eventualmente a $m,\epsilon$ fijos. Para la cota de momentos tómese $B=5(2m+A+1)$ y compruébese $L>s$ en cada pareja. Si se cumple se concatena hasta $k$ y se cobra sólo la no negatividad del premio restante. En caso contrario la conexión sola da
$$
 E^-\le |v| L+|r|(L+2A\sqrt T)
       \le (|v|B+|r|(B+2A))\sqrt T.
$$
Esto da uniformidad de todos los momentos normalizados, aun sobre las duraciones cortas. Retirando el corte en $m$ mediante (Marco-frente) se obtiene la convergencia en probabilidad y luego en cada norma para la nueva duración mínima. La medibilidad se verifica agotando las bandas de filas y separando los tiempos de marcas como en la línea 114. Se incluyen las piezas unilaterales aunque un extremo coincida exactamente con una marca.

La escala es necesaria para cualquier $A>0$ fijo si sólo se restringe la duración mínima. En una subsucesión con $\ell_T\le C\sqrt T$ elíjanse $K>C+1$, $0<h<\min(A,K/2)$, inicio $(0,0)$ y final $j=\lfloor(K-h)\sqrt T\rfloor$ a tiempo $K\sqrt T$. Están en el tubo para $T$ grande. La velocidad tiende a $c=1-h/K$ interior y el acceso tiene probabilidad tendente a uno. Por (Forma) el cociente $E/\sqrt T$ sobre las conexiones viables tiende en probabilidad a
$$
 K(G(c)+rc-v)<0 .
$$
La desigualdad es estricta porque el precio minimizador en $c$ es interior y menor que $r_*$. Así falla el control aun para una selección determinista. Esto complementa el ejemplo vertical de la línea 31 para radios pequeños.

## 4. Los máximos con un extremo libre

**Líneas 118–124.** Para $m=t+x\sqrt t+o(\sqrt t)$ determinista, el evento de acceso es $\{P_{0,t}(0)\ge m\}$ y su probabilidad tiende a $1-\Phi(x)>0$. El error normalizado en la línea 120 es el del tubo multiplicado por el indicador más $o(1)$ determinista en módulo. En el fallo el piso es cero. Para pasar a la ley condicional se divide el momento por una probabilidad separada de cero, lo que no se extiende automáticamente a sucesos raros ni a una duración seleccionada.

**Líneas 126–154.** Para el techo con origen libre el paso de N279 por la entrada promediada es necesario en su argumento. La banda de las otras estimaciones no incluye todos los orígenes libres de un máximo. A relojes fijos, promediar sobre una copia independiente de $U$ en el comienzo de la losa toma cada incremento inicial $h_i-h_j$ a $r(j-i)$. Jensen da la línea 136. Con el extremo final fijo en $(y,T)$, la media compensada es la martingala de N029, líneas 9–30, con $j_z$ sustituido por $1+\mathbb E U^+=v$. La prueba sólo pide integrabilidad de los envíos, estacionariedad y traslación de la ley. Se puede revelar la losa entera en común para todos los destinos. La compensación vale igualmente al ampliar la filtración por los relojes aún irrelevantes de esa losa. La versión por derecha en edad inversa incluye la marca al descubrirla. Para los extremos físicos de $(s,T]$ se toma el límite correspondiente y el supremo de Doob domina ambos lados.

El máximo de los módulos en un conjunto finito de destinos es submartingala por convexidad. A $m$ fijo se aplica Doob para $p>1$ y N259, líneas 128–133, en la ventana terminal. El costo normalizado está acotado por $C_p(m+1)^{1/p}$, cubriendo por ventanas trasladadas. Para $y=P_{t,T}(j)$ se tiene a cada entrada $h$ la desigualdad $h_y(T)\ge h_j(t)+H_{t,T}(j,y)$. Al restar las anclas y promediar aparece $\mathbb E(h_j(s)-h_y(s))=r(y-j)$, con el signo de la línea 152. La selección de $y$ sólo usa relojes ya fijados en el promedio. Se usa el supremo anterior antes de elegir $y$ o los tiempos. El caso $t=T$ tiene costo de prolongación cero. La cola del primer recinto y Hölder permiten retirar $m$. No se está aplicando muestreo opcional en el tiempo seleccionado.

En particular, si $D=j-B_{s,t}(j)$ y $L=t-s$, se tiene para todo $\delta\ge0$ a la vez
$$
 E(B_{s,t}(j),s;j,t)
 \le W_{s,t}^{\,j}(r+\delta)-Lv(r+\delta)-\delta(D-L)
 \le W_{s,t}^{\,j}(r)-Lv .
$$
El control simultáneo de ambos miembros prueba (Cara-móvil). Para cualquier óptimo con avance $m$ se acota $\delta(D-m)$ por la diferencia entre los miembros extremos. Esto justifica el supremo sobre todos los empates de la línea 156, para $\delta\ge\delta_0>0$. A $\delta=0$ sólo se concluye acerca de los premios.

**También hacia adelante.** Para $\bar W_{s,t}^i(p)=\max_j\{H_{s,t}(i,j)+p(j-i)\}$ y $|i-s|\le A\sqrt T$, la misma conclusión vale con $D=P_{s,t}(i)-i$. Sólo hay que producir el techo a $r$. En el ambiente reflejado $(j,u)\mapsto(-j,T-u)$ se invierte la lista de cobros como en N029, línea 65. Una lista no vacía empieza en $i$ o $i+1$, termina en $j$ y avanza de cero o un sitio entre cobros. La invertida se cobra desde $-j$ hasta $-i$ o $-i-1$ y puede sumar más permanencias. El costo de precio de cambiar el extremo es a lo sumo $|r|$. Si el último cobro original fue en $t$, se incluye la marca correspondiente prolongando por la izquierda el intervalo reflejado una duración arbitrariamente pequeña. En $t=T$ no hay marca en ese tiempo determinista, simultáneamente en las filas enteras. El centro temporal cambia en una cantidad que se deja tender a cero. La lista vacía contribuye a lo sumo cero al exceso. Los dos destinos reflejados caben en la ventana de (Cara-móvil) trasladada por $-\lfloor T\rfloor$ con radio $A+2$. El techo se sigue de esa afirmación en la ley del ambiente reflejado. El piso viene de (Todas-puntas) directa y el resto de la comparación con $\delta$ es idéntico.

## 5. Primer acceso y otras elecciones de tiempo

Sean $T_k$ el primer acceso directo desde cero a la fila $k$, $T_0=0$. Son sumas de las primeras $k$ esperas independientes exponenciales de media uno. Si $r_*<\infty$ se obtiene, en todos los órdenes finitos,
$$
 \left\|\max_{0\le h<k\le n}
 \big|H_{T_h,T_k}(h,k)-\beta(k-h)
       -v\big(T_k-T_h-(k-h)\big)\big|\right\|_p=o(\sqrt n).
 \tag{Primer acceso}
$$
En $T_n\le2n$ se usa la observación final de §2 en el horizonte $2n$, desde la punta que arrancó en cero. El extremo de cada intervalo $[T_h,T_k]$ es el de su propia trayectoria rápida. La marca que activó $h$ queda fuera y la que activa $k$ queda dentro. En $T_n>2n$ todo premio de los tramos indicados es a lo sumo $H_{0,T_n}(0,n)$, por prolongación con la misma punta. En $l<T_n\le l+1$ este último es a lo sumo el máximo con destino $n$ y origen libre en $[0,l+1]$. Para $l\ge2n$ la probabilidad de $T_n>l$ es $O(e^{-cl})$ por Chernoff de Poisson. Cauchy–Schwarz y (Palabras) a orden $2p$ dan una suma exponencialmente pequeña, incluyendo los términos de centrado. Esto prueba la afirmación sin tratar las losas elegidas como si fueran deterministas.

Por ejemplo $(H_{0,T_n}(0,n)-\beta n)/\sqrt n$ converge en ley y momentos a $vZ$ con $Z$ normal estándar, conjuntamente con $(T_n-n)/\sqrt n\Rightarrow Z$. El coeficiente es $v$ porque el tiempo de lectura también se movió. Para una selección de índices o intervalos dentro del máximo sigue valiendo la aproximación. Una selección dependiente de la muestra puede cambiar la ley de la variable de tiempo. En sentido inverso el primer salto a la fila buscada cae justo en el extremo físico **abierto** si se toma la duración exacta de la espera. Hay que incluir expresamente la marca por el límite desde duraciones mayores para tener la fórmula inversa con primer acceso.

## 6. El gradiente desde arriba después de omitir los infinitos

Sea $X_i(t)=U_i^t$ de N251, a tiempo ordinario con edad $t$, y defínase $\widetilde X_i(t)$ igual a $X_i(t)$ si es finito y cero en otro caso. En la losa común hacia los destinos físicos $i$ pongamos
$$
 B_i=B_{0,t}(i),\quad D_i=i-B_i,\quad
 F_i=H_{0,t}(B_i,i),\quad e_i=F_i+rD_i-vt,\qquad I_i=\mathbf1_{\{B_i>B_{i-1}\}} .
$$
En esta notación $B_i$ es la fila inicial mínima. Por N251, líneas 39–43, $I_i$ marca exactamente los infinitos. Si $I_i=0$ se cumple $\widetilde X_i=F_{i-1}-F_i=r+e_{i-1}-e_i$ cuando $r$ es finito. Afirmo
$$
 \boxed{\displaystyle
 \lim_{t\to\infty}\mathbb E\widetilde X_0(t)=r_*
                       \quad\text{en sentido extendido}.}
 \tag{Media sin infinitos}
$$
Si $r_*<\infty$, en el acoplamiento desde el pasado hay además $\widetilde X_0(t)\to U_0$ en $L^1$ y, para cada $C<\infty$ y $1\le p<\infty$,
$$
 \left\|\max_{0\le k\le C\sqrt t}
   \left|\sum_{i=1}^k(\widetilde X_i(t)-r)\right|\right\|_p=o(\sqrt t).
 \tag{Bloques sin infinitos}
$$

Para el conteo $K_n=\sum_{i=1}^n I_i$ se tiene, para $n\le C\sqrt t+1$ y $\theta>0$,
$$
 \mathbb E e^{\theta K_n}
 \le (1+p_0(t)(e^\theta-1))^n=O_{C,\theta}(1),
 \qquad p_0(t)=\mathbb P(I_i=1)\sim(\pi t)^{-1/2}.
$$
En efecto el argumento de N263, líneas 101–118, se extiende a cualquier número de brechas distintas. Para cada una se sigue en la filtración conjunta la probabilidad martingala de que continúe abierta hasta la edad $t$, función creciente de la distancia actual. Mientras el producto sea positivo, las brechas ordenadas tienen interiores disjuntos y una marca común puede mover a lo sumo dos de ellas, en sentidos opuestos. Sus cambios en las probabilidades tienen producto no positivo. Los términos de orden mayor en la fórmula de actualización del producto son cero. Una vez anulada alguna brecha, el producto sigue siendo cero. Por tanto el producto es supermartingala y para cada subconjunto $J$ se cumple $\mathbb E\prod_{i\in J} I_i\le p_0(t)^{|J|}$. La expansión del exponencial da la cota. El equivalente de $p_0$ es el de reflexión de N263.

Se telescopa dentro de cada bloque en que los $B_i$ son constantes. Para $k\le n$,
$$
 \left|\sum_{i=1}^k(\widetilde X_i(t)-r)\right|
 \le 2(K_n+1)\max_{0\le i\le n}|e_i|+|r|K_n .
$$
El máximo de los $e_i$ es $o(\sqrt t)$ en toda norma fija por (Todas-puntas) inversa tras trasladar las filas por un entero. Hölder prueba (Bloques sin infinitos). Por traslación, con $n=\lfloor\sqrt t\rfloor$ se deduce la convergencia de las medias. Las partes negativas están dominadas por $U_0^-$ integrable y convergen casi seguramente. Convergencia de medias y casi segura de las partes positivas da convergencia en primera norma. Si $r_*=+\infty$ se usa directamente Fatou en las partes positivas y la misma dominación en las negativas. Esto prueba (Media sin infinitos) incluso en ese caso. La afirmación es asintótica, sin monotonía de las medias recortadas a tiempos finitos.

En particular se tiene la identidad y el límite
$$
 \mathbb E\widetilde X_1(t)
    =\mathbb E[(F_1-F_0)I_1]
    =p_0(t)\,\mathbb E[F_1-F_0\mid I_1=1]
    \longrightarrow r_* .
 \tag{Dos destinos}
$$
Se usó que las medias ordinarias de $F_1$ y $F_0$ son iguales. Para $r_*<\infty$ se puede precisar incluso la ley en ese contacto. Si $J=B_1-B_0$, entonces $F_1-F_0=r(J-1)+e_1-e_0$. Para $n=\lfloor\sqrt t\rfloor$,
$$
 n\,\mathbb E[(|e_1|+|e_0|)^p I_1]
 \le 2^p\mathbb E\left[K_n\max_{0\le i\le n}|e_i|^p\right]=o(t^{p/2}).
$$
Como $np_0(t)$ tiene límite positivo, el error es $o(\sqrt t)$ en cada norma condicional. Por reflexión de la caminata simétrica de tasa dos desde uno, si $S_t$ es la caminata libre desde cero,
$$
 \mathbb P(J\ge k)=\mathbb P(S_t=k-1)+\mathbb P(S_t=k),\qquad k\ge1 .
$$
Se resta el núcleo desde $-1$ al núcleo desde $1$ y se telescopa. El límite local normal da, bajo $I_1=1$, la convergencia de $J/\sqrt t$ a $R$ de cola $e^{-x^2/4}$ para $x\ge0$. Para verificar el límite local se puede usar la inversión de Fourier de $e^{-2t(1-\cos u)}$ y dominación gaussiana tras $u\mapsto u/\sqrt t$. Para los momentos de la ley condicional, la suma de las colas con pesos $O_p(k^{p-1})$ está acotada por $C_p\mathbb E(1+|S_t|)^{p-1}/p_0(t)=O_p(t^{p/2})$. Tomando órdenes mayores se obtiene convergencia con todos los momentos. En consecuencia
$$
 \left.\left(\frac{J}{\sqrt t},\frac{F_1-F_0}{\sqrt t}\right)
      \ \right|\ I_1=1
      \ \Longrightarrow\ (R,rR).
$$
Aquí el condicionamiento es de probabilidad tendente a cero. La suma simultánea en destinos es lo que permite tratarlo. El enunciado no se sigue por dividir una cota ordinaria por $p_0(t)$.

## 7. Excursiones aún abiertas y primeros retornos

Para la pared de N255 a tasa uno sean $N_t$ su contador, $A_t$ la altura en el borde desde la semilla en cero y $R_t$ la distancia entre la última fila activa y el borde. Aquí $R_t$ denota la distancia del §8 de N272. En cero un salto de la pared mantiene esa distancia y suma uno a $A$. Se sale a uno a tasa uno, escribiendo en la nueva punta la altura de la pared más uno. Desde ahí hasta el retorno, el número de avances de la punta y el de la pared son dos Poisson de tasa uno independientes, parados al encontrarse. Los cobros interiores pueden depender de estos procesos.

A tasa uno y $r_*<\infty$ se tiene
$$
 \left\|\sup_{0\le t\le T}|A_t+rN_t-vt|\right\|_p=o(\sqrt T).
 \tag{Pared en el tiempo}
$$
Para verificar la ley conjunta elíjase el destino físico $\lfloor T\rfloor$ en $T$ en los relojes ordinarios. La curva $b_u=B_{u,T}(\lfloor T\rfloor)$ es la punta inversa rápida en coordenadas físicas. Después de trasladar su fila inicial a cero, sus saltos tienen ley de Poisson ordinario hacia adelante. Condicionalmente a esos saltos, los relojes estrictamente por encima son ordinarios independientes. En efecto, la exploración inversa sólo inspecciona en cada fila la espera más reciente hasta abandonarla y deja sin revelar el tramo anterior a esa marca, donde la fila está por encima del borde. Los tramos no consultados se completan independientemente. Es el acoplamiento de N255, líneas 43–57, sin rechazo. En cada $u<w$, $B_{u,w}(b_w)=b_u$ por composición. Cualquier trayectoria entre esos dos cortes permanece sobre la curva o en ella, pues desde abajo sería imposible llegar a $b_w$. En el borde no se usan marcas ordinarias mientras la fila permanece como borde y en cada salto se cuenta precisamente la de llegada. Resultan así los premios de pared en todos los prefijos en una sola realización. Se aplica §2 a los subintervalos de esa trayectoria inversa. Esta justificación conjunta es necesaria para el supremo en el tiempo.

Iniciemos ahora una excursión **inmediatamente después** de una salida desde cero. Se ancla la pared a altura cero, la primera fila tiene altura uno y las siguientes son inviables. Denotemos por $\mathcal A_u,\mathcal N_u$ el nuevo premio del borde y el conteo de saltos después de esa salida, y por $\sigma$ el primer retorno a distancia cero. Afirmo que para cada $p$ finito y $r_*<\infty$,
$$
 \left\|\sup_{0\le u\le t}
       |\mathcal A_u+r\mathcal N_u-vu|
       \ \middle|\ \sigma>t\right\|_p=o(\sqrt t).
 \tag{Excursión larga}
$$
En la pared original con semilla a tiempo cero, considérese cada salida de cero en $[0,t]$ cuya excursión dure más que $t$. Hay a lo sumo una. El supremo de los incrementos centrados en la duración $t$ siguiente a esa salida es a lo sumo dos veces el supremo de (Pared en el tiempo) hasta $2t$. Por compensación de las salidas de intensidad uno en los contactos, o condicionando en cada salida mediante Markov fuerte, se obtiene para $Z_t=\sup_{u\le t\wedge\sigma}|\mathcal A_u+r\mathcal N_u-vu|$
$$
 \left(\int_0^t p_0(s)\,ds\right)
     \mathbb E[Z_t^p\mathbf1_{\{\sigma>t\}}]
 \le 2^p\mathbb E\sup_{u\le2t}|A_u+rN_u-vu|^p .
$$
La probabilidad de contacto en el tiempo ordinario $s$ es $p_0(s)$ por N263. La supervivencia $\mathbb P(\sigma>t)=p_0(t)$ por reflexión desde uno. El producto de esa probabilidad y la integral tiende a $2/\pi$. Esto prueba (Excursión larga). De igual modo, para $t<\sigma\le2t$ se puede llegar hasta el propio retorno, usando el supremo hasta $3t$ y $p_0(t)-p_0(2t)$ en la normalización.

Se obtiene el precio con una corrección explícita. Para los dos contadores de la caminata libre hasta $t$, sea $K$ su suma de ley $\mathrm{Pois}(2t)$ y sea $D$ la distancia libre iniciada en uno. Sobre $\sigma>t$ se tiene $2\mathcal N_t=K+1-D_t$. Por parada de la caminata absorbida, $\mathbb E[D_t\mathbf1_{\{\sigma>t\}}]=1$. La probabilidad de supervivencia dados $k$ saltos es $g(k)=2^{-k}\binom{k}{\lfloor k/2\rfloor}$ por reflexión. Por la identidad de Poisson,
$$
 \mathbb E[(K-2t)\mathbf1_{\{\sigma>t\}}]
       =2t\,\mathbb E[g(K+1)-g(K)]=O(t^{-1/2}).
$$
En el paso desde $2j$ el valor de $g$ se multiplica por $(2j+1)/(2j+2)$ y desde $2j+1$ se conserva. Se usa $g(k)\le C/\sqrt{k+1}$ y la cola de $K<t$. Por tanto $\mathbb E[(\mathcal N_t-t)\mathbf1_{\{\sigma>t\}}]\to-1/2$. De (Excursión larga) resulta
$$
 \boxed{\displaystyle
 \mathbb E[(\mathcal A_t-\beta t)\mathbf1_{\{\sigma>t\}}]\longrightarrow r/2,
 \qquad
 \frac{\mathbb E[\mathcal A_t-\beta t\mid\sigma>t]}{\sqrt t}
                  \longrightarrow\frac{\sqrt\pi}{2}\,r .}
 \tag{Excursión abierta}
$$

Escribamos $q=\beta-1$. Con $S(u)=\mathbb P(\sigma>u)$ y $h(u)$ de N263, línea 138, la compensación de los saltos de pared hasta $t\wedge\sigma$ incluye el salto de retorno y da
$$
 \mathbb E[\mathcal A_{t\wedge\sigma}-\beta(t\wedge\sigma)]
       =\int_0^t(h(u)-q S(u))\,du=q-b(t).
$$
En el integrando se cuenta la deuda justo antes de la marca, y se utiliza que la ley del instante de retorno no tiene átomos deterministas. Por N263, líneas 146–157, y N266, líneas 124–129, $b(t)\to0$. Restando la contribución de la excursión abierta queda
$$
 \boxed{\displaystyle
 \lim_{t\to\infty}\mathbb E[(\mathcal A_\sigma-\beta\sigma)
                           \mathbf1_{\{\sigma\le t\}}]=q-r/2 .}
 \tag{Retorno truncado}
$$
No se afirma integrabilidad absoluta del exceso a retorno sin truncar. La corrección de la excursión abierta sería invisible si se reemplazara $t\wedge\sigma$ por el corte en los retornos ya completados.

Para comparación, en tasa $\alpha=1+\delta>1$ el retorno de una excursión desde uno tiene media $1/\delta$. Por renovación de un ciclo que espera en cero y después recorre la excursión se obtiene
$$
 G_+(\alpha)=\frac{\alpha+\mathbb E_\alpha\mathcal A_\sigma}{1+1/\delta},
 \qquad
 \frac{G_+(1+\delta)-\beta}{\delta}
   =\frac{\alpha-\beta+
       \mathbb E_\alpha(\mathcal A_\sigma-\beta\sigma)}{\alpha}.
$$
La espera en cero tiene media uno y en promedio $\alpha$ saltos de pared durante ella. La activación de salida deja el premio del borde intacto. Todos los términos son integrables a tasa fija por el argumento de N272, líneas 187–194. Así N272, líneas 196–235, implica
$$
 \lim_{\alpha\downarrow1}\mathbb E_\alpha(\mathcal A_\sigma-\beta\sigma)
      =q-r .
$$
El valor puede diferir del de (Retorno truncado) aunque ambas aproximaciones usen exactamente el mismo estado inicial de excursión.

### El signo en las colas del premio de retorno

El truncamiento de (Retorno truncado) es sustancial. Para $r_*<\infty$ pongamos $Y=\mathcal A_\sigma-\beta\sigma$ y $V=\sigma-\mathcal N_\sigma$. Entonces
$$
 \boxed{\displaystyle
 \lim_{x\to\infty} x\,\mathbb P(Y>x,\ V>0)=\frac{r^+}{2\pi},
 \qquad
 \lim_{x\to\infty} x\,\mathbb P(Y>x,\ V<0)=\frac{r^-}{2\pi}.}
 \tag{Colas a retorno}
$$
Las dos constantes se intercambian para $-Y$. En particular, si $r\ne0$ finito, ambas partes del premio centrado a retorno tienen media infinita.

En efecto, para $X=Y-rV$ la extensión de (Excursión larga) hasta el propio retorno da para $p>1$
$$
 \mathbb E[|X|^p\mathbf1_{\{t<\sigma\le2t\}}]=o(t^{(p-1)/2}).
$$
El aporte de $\sigma\le1$ tiene todos los momentos. Basta la dominación de N272, línea 194, partiendo de las dos alturas iniciales finitas. Sumando en duraciones diádicas hasta $Kx^2$ y usando Markov se obtiene $x\mathbb P(|X|>x,\sigma\le Kx^2)=o(1)$ a $K$ fijo, pues el exponente $(p-1)/2$ es positivo. El resto cuesta a lo sumo $C/\sqrt K$ por la cola de $\sigma$. De ahí $x\mathbb P(|X|>x)\to0$.

Para calcular la ley de $V$, el retorno con $\mathcal N_\sigma=n$ se produce al salto $2n-1$. La sucesión de los $2n-2$ saltos anteriores es un paseo de cero a cero no negativo tras restar uno a la distancia. Restando las rutas que cruzan por debajo mediante reflexión se obtiene
$$
 \mathbb P(\mathcal N_\sigma=n)
  =\frac{1}{n\,2^{2n-1}}\binom{2n-2}{n-1}
  \sim\frac{1}{2\sqrt\pi}\,n^{-3/2}.
$$
Las esperas son independientes de los signos de los saltos, luego $\sigma$ dado $n$ es gamma de forma $2n-1$ y tasa dos. Condicionalmente $V/\sqrt{n/2}$ tiende en ley a una normal estándar y sus momentos absolutos son uniformemente acotados, por las sumas de exponenciales centradas. Para cualquiera de los dos signos, en $a x^2\le n\le b x^2$ la suma de las probabilidades multiplicada por $x$ converge a
$$
 \frac{1}{2\sqrt\pi}\int_a^b
         y^{-3/2}\big(1-\Phi(\sqrt{2/y})\big)\,dy .
$$
Se usó la convergencia uniforme de las funciones de distribución al límite continuo. Las colas de la suma pesan a lo sumo $C_p a^{(p-1)/2}$ por Markov con $p>1$ y $C/\sqrt b$ por el conteo de saltos. Al llevar $a$ a cero y $b$ a infinito, la sustitución $z=\sqrt{2/y}$ da $1/(2\pi)$. Por tanto $x\mathbb P(\pm V>x)\to1/(2\pi)$. El error $X$ ya controlado se excluye a nivel $\epsilon x$ y luego se deja $\epsilon\downarrow0$. Queda (Colas a retorno), incluyendo el caso $r=0$. Una cota inferior estrictamente positiva para el límite superior de $x\mathbb P(Y>x,V>0)$ bastaría para el signo estricto, incluso sin decidir por separado la finitud de $r_*$.

## 8. Derivada de la velocidad desde las tasas mayores

Se puede fortalecer N272, §8.2, de una secante a derivadas ordinarias estrictamente a la derecha. La hipótesis sigue siendo $r_*<\infty$. Para cada entero $k\ge1$ vale
$$
 G_+'(1+\delta)\longrightarrow-r,\qquad
 G_+^{(k)}(1+\delta)=o(\delta^{1-k})\quad(k\ge2).
 \tag{Derivadas}
$$

Fijemos $\delta>0$ pequeña y mantengamos constante la tasa del reloj auxiliar de aceptación en cero, igual a $\delta$, mientras variamos la tasa real del muro a $1+x$, $x>0$. La media del primer tiempo aceptado es $(1+x)/(\delta x)$ por la misma cuenta geométrica de N272. Escribiendo $X_t=A_t+rN_t-vt$ y $\ell_t=\int_0^t\mathbf1_{\{R_u=0\}}\,du$, para $x$ real positivo la identidad de renovación, compensación y cambio de tasa de N272 da
$$
 G_+(1+x)+r(1+x)-v
 =\frac{\delta^2 x}{1+x}\int_0^\infty
   \mathbb E_1\!\left[X_t\mathbf1_{\{R_t=0\}}
                 (1+x)^{N_t} e^{-xt-\delta\ell_t}\right]dt.
$$
El miembro derecho admite una extensión holomorfa a $|x-\delta|<a\delta$ para algún $a>0$ fijo y su módulo en ese disco es $o(\delta)$ uniforme.

En efecto elijamos $p>2$, $s=p/(p-1)$ y $\lambda=|1+x|^s$. Por Hölder y (Contacto exacto) de N272, líneas 162–183, a $t\ge1$ el primer factor cuesta $\sqrt t\,\epsilon(t)p_0(t)^{1/p}$ con $\epsilon(t)\to0$ y acotada. El segundo factor elevado a $s$ vale
$$
 e^{(\lambda-1-s\operatorname{Re}x)t}
      \mathbb E_\lambda[\mathbf1_{\{R_t=0\}}e^{-s\delta\ell_t}].
$$
La comparación de N272, líneas 214–222, usa $\lambda-\sqrt\lambda\le s\delta$, válida para $a<1/2$ y $\delta$ pequeño pues $\lambda-\sqrt\lambda=(s/2)\operatorname{Re}x+O_s(\delta^2)$. El exponente total por unidad de tiempo es a lo sumo
$$
 2(|1+x|^{s/2}-1)-s\operatorname{Re}x
   =-\frac{s(2-s)}4(\operatorname{Re}x)^2
       +\frac{s}{2}(\operatorname{Im}x)^2+O_s(\delta^3)
   \le-c_s\delta^2
$$
para $a$ suficientemente pequeño. Se conserva el factor $p_0(\sqrt\lambda\, t)$. Los dos factores de contacto cancelan la potencia $\sqrt t$ y se obtiene una cota $C\epsilon(t)e^{-c'_s\delta^2t}$ sobre $[1,\infty)$ y una constante en $[0,1]$. El integrando a tiempo fijo es holomorfo por las colas del conteo Poisson y los momentos del premio. La cota integrable en el disco prueba la holomorfía de la integral y da $o(\delta^{-2})$ en módulo al crecer la escala. El prefactor es $O(\delta^3)$. Las estimaciones de Cauchy en radio $a\delta/2$ para el error respecto de la recta prueban (Derivadas).

En particular una sucesión de tasas decreciente a uno con $G_+'(\alpha)$ separado de cero por debajo sería suficiente para $r_*>0$, pues el caso infinito ya da el signo. Una sucesión con derivadas no acotadas excluiría el precio extremo finito. También sería suficiente que el límite inferior de la media de (Excursión abierta) fuese estrictamente positivo, o que el límite inferior de la media de (Retorno truncado) fuese menor que $q$. El criterio (Dos destinos) es equivalente al signo estricto aun en el caso infinito. Ninguno de estos límites ha sido separado de su umbral en esta lectura.

## 9. Cortes de la lectura

Fechas de modificación locales de VERSIONES.tsv y SHA-256 contrastados con los archivos. N273 se comprobó en la copia N278 con el mismo contenido. El cotejo de N278 y N279 sólo mostró cambios en las líneas 68 y 74.

| Archivo | Fecha y huso | SHA-256 |
|---|---|---|
| [N017](../prueba/01_modelo.md) | 2026-12-14 18:43:33-03:00 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| [N029](../prueba/04_listas.md) | 2026-12-14 18:50:29-03:00 | `8498e4198f10e151bcafb624a87c404afacc072d8f365c456a45f5baee257812` |
| [N173](../prueba/06_velocidad.md) | 2026-12-14 23:10:56-03:00 | `965f6e6cf985d7514776d2af7f53c957455f964d7be8af33efec848c178861a9` |
| [N251](../alternativas/critica_colas.md) | 2026-12-15 01:37:38-03:00 | `525b9b25b9283aa3a10a59b898e6a2afeb500c1b231b0a5bf4531a6fb787bd49` |
| [N255](../alternativas/pulso.md) | 2026-12-15 01:49:24-03:00 | `00009d36a05fe05a31761508ec27c8394b5a53dbc68226df0a872a294815d334` |
| [N259](../alternativas/escala_extrema.md) | 2026-12-15 02:09:53-03:00 | `e4f6f24350e868b4e5d7df3865291b09a366706496853f671d613b2674d5ae88` |
| [N261](../lecturas/pulso_dos.md) | 2026-12-15 02:19:25-03:00 | `f9c3934f2033574d4ae4698ffc31af04bd6c815b5913195f24fe536731241618` |
| [N263](../lecturas/escala_extrema.md) | 2026-12-15 02:20:42-03:00 | `da0a63afcdc0ec29a14713647560a9b955a5e49f969e844a11555b73a4dcb584` |
| [N266](../alternativas/fila_exacta.md) | 2026-12-15 02:26:17-03:00 | `643a03b4eee12f400ac0e07d8d3e322f0bd42f91aadb818833a607d1d49c325d` |
| [N272](../lecturas/fila_exacta.md) | 2026-12-15 02:37:02-03:00 | `eb6a26a8bf2ac85965ffe5090d6f3a4d0c28030282d42fb55667b76133de2b14` |
| [N273](../revisadas/compacto_frente_v1.md) | 2026-12-15 02:43:06-03:00 | `52fd061ceded77b174aed5eca1e5cc4890d99cb07562fee8bc7e9f99ce1e8807` |
| [N278](../revisadas/compacto_frente_v1.md) | 2026-12-15 02:43:06-03:00 | `52fd061ceded77b174aed5eca1e5cc4890d99cb07562fee8bc7e9f99ce1e8807` |
| [N279](../alternativas/compacto_frente.md) | 2026-12-15 02:51:18-03:00 | `edef45eb1c13611b77ad2f2e8996f4e07d957ba1b9fa376209c95aaee63cfb6b` |
