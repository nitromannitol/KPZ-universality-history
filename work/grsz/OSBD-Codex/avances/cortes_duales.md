# Una ventana mayor sin cortes de la máscara al estimar la difusión

**Resultado parcial bajo (CU).** Partimos de una cota local de presión de potencia $2<p<3$ en una ampliación compacta de las pendientes. Usamos $p$ para la potencia disponible aunque el fallo que se ensaya sea el del extremo cúbico. Escribimos
$$
\xi=(p+1)/(2p),\qquad \nu=2/(p+1),\qquad
\alpha=(5-p)/(p+1).
$$
Bajo el fallo de la potencia cúbica obtenemos la reducción (SecanteEtiqueta) de [multilineas.md](multilineas.md) §29.3 en todos los radios $R$ con
$$
R=o\big((H^2/P)^\beta\big),\qquad
1<\beta<1/\alpha .
\tag{RadioDual}
$$
Aquí $P\asymp\sqrt{tH}$ y $H/\sqrt P\to\infty$ son las escalas de (Separar). La mejora sobre el radio anterior $o(H^2/P)$ usa la proyección de las ganancias tras un tiempo corto antes de pagar la cercanía de una etiqueta de la máscara. No produce por sí sola una mejora de la potencia de presión.

## 1. Energía desde una máscara determinista para tiempos cortos

Con $r=k/P$ en el compacto de trabajo sean $h,b$ el directo y la máscara ordinarios independientes de torsiones $-k,k$. Escribimos $M(h,b)=\max_i(h_i+b_i)$ y $p_i(h,b)=M(\Phi_i h,b)-M(h,b)$. Si $b(s)$ es el resultado de aplicar marcas traspuestas durante $s$ desde una máscara $b$, con relojes nuevos $\omega$, sea
$$
A(s)=\mathbb E_{h,b}\sum_i(\mathbb E_\omega p_i(h,b(s)))^2.
$$
Para $1\le s\le \sqrt P$ se tiene
$$
A(s)\le C s^{2/p-1}.
\tag{ProyCorta}
$$

En efecto usamos [objetivo.md](objetivo.md) §19.1 (EnergiaExtremos), que da el decrecimiento de $A$ y
$$
s A(s)\le\int_0^s A(u)\,du
=\mathbb E_{h,b}\operatorname{Var}_\omega M(h(s),b)
$$
donde ahora evoluciona el directo. Estos dos hechos también siguen de Jensen aplicado al semigrupo en $b$ con su ley de gradientes estacionaria, y de la isometría de revelación cronológica de los relojes directos. En la isometría, dados los perfiles de entrada, el salto previsto para la marca en $i$ a tiempo $s-u$ es la esperanza de $p_i$ en el directo actual y la máscara obtenida trasponiendo los relojes restantes de duración $u$. Es válida para todo período, sin requerir paridad.

Verificamos la extensión de [multilineas.md](multilineas.md) §18.1 (TiempoMascara) al rango $1\le s\le\sqrt P$ para la cota de esa varianza. Sea $w$ una máscara determinista de torsión $k$ y
$$
F_d(s)=\max_i(h_{i+d}(s)+rd+w_i),\quad d=\lfloor s v'(r)\rfloor,\quad
Z=F_d(s)-F_0(0)-s v_P(r).
$$
Basta $\|Z\|_2\le C s^{1/p}$, pues para la varianza se toma $w_i=b_{i+d}$ y el término inicial es conocido. En la prueba de la nota citada la limitación $P\le400s$ interviene al pagar la falta de puente para la cola negativa. En su lugar, para todo $n$ ponemos $m_n=F_n(0)$, con la misma fórmula para cualquier índice, y tenemos
$$
(m_n-m_{n+1})^+\le 1+|r|+
\max_i p_i\big(h(0),w^{[n+1]}\big),
\qquad w^{[l]}_j=w_{j-l}.
$$
Se toma el ganador para $m_n$ y se usa como rama anterior en la marca de la fila siguiente para el máximo de $m_{n+1}$. Por [objetivo.md](objetivo.md) §8.1 (Mascara) a potencia dos la segunda norma del lado derecho es uniforme. En el fallo de acceso para el puente desde el ganador inicial, de probabilidad condicional $O_B(s^{-B})$ dado el directo inicial, la parte negativa de $Z$ se acota por
$$
s v_P(r)+(m_0-m_d)^+,
$$
de segunda norma $O(s)$ por telescopado. La contribución al segundo momento es por tanto $O_B(s^{2-B})$. En el éxito se tiene la estimación de (Ban) con momentos de todo orden. En este rango $P\ge K s^\xi$ para $P$ grande.

Para precisar el uso de la cola positiva de (TiempoMascara), allí se prueba $\mathbb P(Z>x s^{1/p})\le C x^{-p+2\lambda}$ para $x$ grande, $0<\lambda<\min(1/4,(p-2)/3)$, cuando $P\ge K(s x^{p-\lambda})^\xi$. Se prueban incrementos espaciados por $3s x^\lambda$ hasta $s x^{p-\lambda}$, cobrando los que exceden el umbral mediante (BajaN). El error en las conexiones posibles requiere sólo la primera norma de los giros y el ancho de los puentes hasta esa duración. Cuando $P<K(s x^{p-\lambda})^\xi$, el rango inicial cuesta $C_q P^\nu\le C_q s^{1/p} x^{1-\lambda/p}$ en norma $q$ por (GlobalN). El máximo de la recta requiere $O(1+P/s^\xi)$ ventanas y por (Clon), (VenN) su exceso positivo cuesta $C_q s^{1/p}(1+\log(2+x))$ en norma $q$. Además $s(v-v_P)\le C s^{1/p}$ por (Anillo) y $P\ge s^\xi$. Ninguna de estas cotas exige un mayorante de $P/s$. Se integran las dos colas tomando $q$ suficientemente grande. Así queda (ProyCorta).

## 2. Etiqueta del anillo vista en una ventana corta

En masas $k,k+1$ y perfiles estacionarios enteros ordenados con relojes comunes, sea $F(u)$ la ubicación levantada de la unidad que pasa de la masa menor a la mayor. Se sigue desde el instante ordinario cero hasta $s$. Afirmamos que para todo $\epsilon>0$ y $N$ fijo se tiene, uniformemente para $1\le s\le\sqrt P$,
$$
\mathbb P\left\{
 |F(s)-F(0)-s v'(r)|> s^{\xi+\epsilon}\mid F(s)\equiv y
\right\}
\le C_{\epsilon,N}s^{-N}.
\tag{CarrilDual}
$$
La condición es por ubicación en un tiempo ordinario. Por simetría cíclica de la ley conjunta y del desplazamiento, esta probabilidad coincide con la no condicionada y también con la condicionada por $F(0)\equiv y$. La estimación evita perder un factor $P$ al elegir un destino dependiente de la entrada.

### 2.1. Encaje en escalas geométricas

Basta considerar $\epsilon$ pequeño y $s$ grande. Fijemos $0<\zeta<\min(\epsilon,(1-\xi)/2)$, $a=s^{\xi-1+\zeta}$ y $c=v'(r)$. Usaremos el encaje de [multilineas.md](multilineas.md) §10.2 con tolerancias dadas por la potencia de presión. Para una fila final determinista $y$, necesitamos el encaje de los gradientes del perfil inferior al tiempo cero en $[y-4s,y+1]$, en el levantamiento. Tomamos historias estacionarias en un tramo suficientemente largo antes de cero. En cada marca la evolución del perfil inferior usa sólo su propio estado.

Sean $S=P/10$, $s_j=L^j s$, $a_j=\vartheta^j a$, con $0<\vartheta<1/2$ pequeño según las constantes de (CU) y $L$ grande fijo con
$$
d_*=\log(1/\vartheta)/\log L<1/100 .
$$
Paramos en el primer $J$ con $s_J\ge S/L$ y fijamos $s_{J+1}=S$, $a_{J+1}=\vartheta^{J+1}a$. Para $P$ grande $s<S/L$. En la losa pasada de duración $S$ los conos hacia los sitios necesarios están en $[y-\lfloor P/2\rfloor,y+1]$ salvo error $C P e^{-c_1P}$ por la cadena de primeras marcas. Identificamos los relojes en ese intervalo con los de la recta y completamos los demás con auxiliares independientes.

Sea $h^{j,\sigma}$ el perfil a tiempo cero desde la recta de pendiente $r+\sigma a_j$ iniciada en $-s_j$, $\sigma=\pm1$. Salvo un evento $E_j$ de relojes y auxiliares en $[-s_{j+1},0]$ de probabilidad $\le C_M s_j^{-M}$ para todo $M$,
$$
\eta^{j,-}_x\le\eta^{j+1,-}_x,\qquad
\eta^{j,+}_x\ge\eta^{j+1,+}_x
\quad (y-4s\le x\le y+1).
\tag{EnlaceDual}
$$
En efecto aplicamos el argumento de [palm_unidades.md](palm_unidades.md) §2 (Orden) para destinos vecinos con tolerancia $b s_j a_j^2$, $b>0$ fijo pequeño. Detallamos por qué cabe sustituir (Gauss). En las rectas para duraciones entre $s_j$ y $Ls_j$, los excesos sobre el tiempo por la velocidad a esa tolerancia tienen probabilidad menor que cualquier potencia inversa de $s_j$ por [multilineas.md](multilineas.md) (P) y (VenN). Lo mismo para el déficit por el puente casi característico de (P) con cualquier momento fijo. Se tiene
$$
s_j a_j^2/s_j^{1/p}
=s^{2\zeta}(L^{1-1/p}\vartheta^2)^j\ge s_j^{2\zeta}
$$
reduciendo $\zeta$ si hace falta. Los tramos de duración menor que $s_j$ requieren sólo el mayorante de (VenN), válido también para ellos. La lista de destinos y de posibles cortes de la trayectoria larga en $-s_j$ es polinómica en $s_j$, por la cota del cono de $3s_j$ hacia atrás en ese tramo final. Las pendientes auxiliares entran en un compacto ampliado.

En concreto tomamos $0<k_0<K_0$ que minoran y mayoran la separación cuadrática entre la curva $v$ y su tangente. Sobre el éxito de las cotas, el desplazamiento $n$ del óptimo corto satisface
$$
\sigma(n-cs_j)\ge (k_0-2b)a_j s_j ,
$$
comparando con la recta de pendiente $r$. El tramo de duración $s_j$ del óptimo largo, de desplazamiento $n'$, se compara en las pendientes $r+\sigma a_{j+1}\pm\vartheta a_j$ y la parte anterior en $r+\sigma a_{j+1}$. Se obtiene
$$
\vartheta a_j|n'-cs_j|\le (4K_0\vartheta^2+3b)s_j a_j^2 .
$$
Se eligen primero $\vartheta$ y luego $b$ para separar los desplazamientos en más de uno. Al comparar hacia destinos vecinos se cruzan las opciones requeridas en el tramo común. Para el signo positivo usamos el óptimo corto hacia $x$ y el largo hacia $x-1$ y para el signo negativo los destinos opuestos. Intercambiando los tramos posteriores al encuentro se obtiene (EnlaceDual).

Se encaja de la misma manera el perfil del anillo a tiempo cero entre $h^{J+1,-},h^{J+1,+}$ en gradientes, salvo error $C_M P^{-M}$ para todo $M$. En efecto el rango corregido de la entrada del anillo en $-S$ cuesta $C_q P^\nu$ en norma $q$ por (GlobalN), mientras que
$$
P a_{J+1}^2\ge c_2 P^{1-2d_*}s^{-2(1-\xi)}
\ge c_2 P^{\xi-2d_*}\gg P^\nu .
$$
La última separación es por una potencia ya que $\xi-\nu=(p-1)^2/(2p(p+1))\ge1/12$. Así ese rango es menor que $b S a_{J+1}^2$ salvo el error admitido. Se usa en todo el cono la recta de pendiente $r$ anclada a la entrada, pagando el rango en la comparación inferior y en la superior. La comparación de desplazamientos con $r\pm\vartheta a_{J+1}$ da $|n'-c S|\le k_0 a_{J+1} S/4$ reduciendo $b,\vartheta$ si hace falta. Los errores de las rectas en este horizonte siguen siendo de orden menor que cualquier potencia inversa de $P$, pues $P^{1/p}\le P^\nu$. Intercambiamos colas con el mismo orden de antes. El fallo de identificación con la recta ya se incluyó.

### 2.2. Tramo observado y elección de la fila

En la losa pasada de longitud $s$ para los dos perfiles $h^{0,\sigma}$ pedimos, simultáneamente en todos los sitios de la ventana, que los valores corregidos por su respectiva pendiente difieran de $s v(r+\sigma a)$ en a lo sumo $s a^2$. Su fallo de probabilidad $O_M(s^{-M})$ es de relojes y auxiliares de esa losa, por las mismas estimaciones. En el éxito, por telescopado del encaje de los gradientes, para los sitios $x,z$ de la ventana se cumple en el directo inferior
$$
|h_x(0)-h_z(0)+r(x-z)|\le 2s a^2+a|x-z| .
\tag{EntradaDual}
$$
Ahora consideramos el destino $y$ a tiempo $s$, el candidato desde $z=y-\lfloor cs\rfloor$ y los óptimos del anillo desde la entrada a tiempo cero. Salvo un fallo de los relojes de $[0,s]$ de probabilidad $O_M(s^{-M})$, el cono no sale de la ventana, el candidato cuesta un déficit $\le s a^2$ por (Ban) y el máximo de las dos rectas inclinadas por $r\pm2a$ se acota por su velocidad por $s$ más $s a^2$ por (Clon), (P). Para cualquier desplazamiento óptimo $n$, comparando con la recta en $r+2a\,\operatorname{sign}(n-cs)$ y usando (EntradaDual), obtenemos
$$
2a|n-cs|\le C s a^2 +a(|n-cs|+1),
\qquad |n-cs|\le C' s^{\xi+\zeta}.
$$
La misma comparación con destino $y-1$ usa la misma ventana.

Para aplicar las cotas en la fila de la etiqueta final, recordemos el argumento de (EtiqExp) de [multilineas.md](multilineas.md) §10.2. Si un fallo $E$ consulta sólo los relojes de duración $U$ hasta $s$ y los auxiliares, entonces
$$
\mathbb P(E\mid F(s)\equiv y)\le C(1+U)\sqrt{\mathbb P(E)} .
$$
Desde $y$ se siguen hacia atrás los posibles avances, con esperas en las sucesivas filas anteriores, dando un número de predecesores posibles acotado por uno más una variable de Poisson de media $U$. La posición al comienzo de la losa es uniforme independiente de esos relojes y auxiliares. Se condiciona en ellos y se usa Cauchy–Schwarz. Para cada $E_j$ aplicamos esta cota con $U=s+s_{j+1}$, y para los dos controles de la escala inicial con $U\le 2s$. Al sumar los fallos se conserva el error $O_N(s^{-N})$ para todo $N$, tomando $M$ suficientemente grande. Sólo el último encaje con el anillo usa datos de entrada, y allí se admite pagar $P$ sobre $C_M P^{-M}$.

Por la descripción de la frontera en [etiqueta_marcador.md](etiqueta_marcador.md) §4, al condicionar en $F(s)\equiv y$, los dos desplazamientos hacia $y-1,y$ encierran $F(s)-F(0)$, usando los trasladados apropiados. Como $\zeta<\epsilon$, esto demuestra (CarrilDual).

## 3. Cortes de las máscaras

Sean $j$ y $j+G$ masas enteras de prueba, $1\le G\le C P^\nu$, y tomemos máscaras estacionarias ordenadas de todas las masas intermedias, independientes del directo. Escribimos $B_i$ para el evento de que $b^{j+G}-b^j$ sea constante en $[i-R,i+R]$. Para cualquiera de las dos masas $m=j,j+G$ afirmamos que, con $1\le s\le\sqrt P$, $R\ge1$ y $\epsilon>0$ fijo,
$$
\boxed{\displaystyle
\mathbb E_h\sum_i
\left|\mathbb E_b[p_i(h^m,b^m)\mathbf1_{B_i^c}]\right|^2
\le C_\epsilon\,\frac{G}{P}(R+s^{\xi+\epsilon}) s^{2/p-1}.}
\tag{CorteDual}
$$
La ley del directo para esta estimación es la ordinaria de la misma masa $m$. Se admite que $s$ y $R$ no sean comparables.

**Prueba.** Generamos las máscaras corriendo las traspuestas durante tiempo $s$ desde entradas ordinarias $b_*^x$, $j\le x\le j+G$. Se usa el acoplamiento por reflejados $a^x$ con $b_n^x=\max(a_n^x,a_{n+1}^x)$, de modo que el valor omitido de la constante de anclaje no afecta los gradientes ni los cortes. Denotemos por $Y_x$ el sitio de incremento de $b^{x+1}-b^x$ y por $Y_{x,*}$ su posición a la entrada. Se eligen los levantamientos de acuerdo con el movimiento hacia la izquierda en tiempo traspuesto. El sitio de incremento de $a^{x+1}-a^x$ es $1-F$ en los índices reflejados, y el de la máscara es éste o su vecino inmediatamente a la izquierda. Por tanto las diferencias de desplazamientos respecto de la etiqueta reflejada cuestan a lo sumo dos sitios. Además para $c_j=v'(j/P)$
$$
s|v'(x/P)-c_j|\le C s P^{\nu-1}\le C s^\xi
$$
por $s\le\sqrt P$ y $\xi>\nu$. Así (CarrilDual) da, con $C_0$ fijo suficientemente grande,
$$
\mathbb P(|Y_{x,*}-Y_x-c_j s|>C_0 s^{\xi+\epsilon})\le C_N s^{-N}
$$
para todo $N$. El desplazamiento levantado es independiente de $Y_x$ módulo $P$ por simetría cíclica. Esto último no afirma que la posición sea independiente del perfil final.

En $B_i^c$ hay alguna etiqueta en $(i-R,i+R]$ al final del recorrido traspuesto. Por la estimación anterior, salvo un evento $E_i$ de probabilidad $\le C_N (R G/P)s^{-N}$, alguna etiqueta de entrada está a distancia a lo sumo $R+C_0s^{\xi+\epsilon}$ de $i+c_j s$ módulo $P$. Llamemos $C_i$ a esta última condición. Usa sólo las entradas $b_*^x$ y tiene probabilidad a lo sumo $C(G/P)(R+s^{\xi+\epsilon})$. Para el error $E_i$ se tomó la unión de las etiquetas **presentes** en el tramo final y con desplazamiento excesivo, usando su independencia recién señalada.

Por no negatividad de $p_i$ reemplazamos $\mathbf1_{B_i^c}$ por $\mathbf1_{C_i}+\mathbf1_{E_i}$. Con $C_i$ promediamos primero los relojes de la losa, después aplicamos Cauchy–Schwarz en las máscaras de entrada y usamos (ProyCorta). El costo en segunda norma al cuadrado es
$$
\le C(G/P)(R+s^{\xi+\epsilon}) A(s)
\le C(G/P)(R+s^{\xi+\epsilon})s^{2/p-1}.
$$
Con $E_i$ aplicamos Cauchy–Schwarz en todo el experimento de máscaras. La suma media de $p_i^2$ es acotada por (Mascara) a potencia dos al condicionar en la máscara obtenida y promediar el directo independiente. Basta tomar $N=2$. Esto prueba (CorteDual).

## 4. Consecuencia en el fallo cúbico

Tomamos la sucesión y las notaciones de [multilineas.md](multilineas.md) §29. En particular $l-k\asymp H$, los perfiles directos se acoplan para todo el intervalo ampliado allí, $d_i^j=u_i^{j+1}-u_i^j$ y
$$
\mathcal E=\sum_{j=k}^{l-1}\mathbb E\sum_i(d_i^j)^2\asymp H/t .
$$
Las pendientes permanecen en el compacto ampliado. Sea $R$ como en (RadioDual). Podemos elegir $\epsilon>0$ pequeño con
$$
\alpha_\epsilon=1-\frac{1-2/p}{\xi+\epsilon}<1/\beta ,
$$
pues el extremo a $\epsilon=0$ es $\alpha$. Tomamos $s=R^{1/(\xi+\epsilon)}$. La potencia disponible da $t\ge c H^p$ y por tanto $H\le C P^\nu$. Se verifica entonces $s\le \sqrt P$ para los períodos grandes, ya que
$$
\frac{(2\nu-1)}{\alpha\xi}=
\frac{2p(3-p)}{(p+1)(5-p)}<\frac12 .
$$
En (CorteDual) podemos pues tomar ese $s$. Para el ancho de la secante elegimos un entero $G$ tal que
$$
\frac{P}{H}R^{\alpha_\epsilon}\ll G\ll H .
$$
Esto es posible porque $R^{\alpha_\epsilon}=o(H^2/P)$.

Con $A_{j,i},B_{j,i}$ la constancia separada de $h^{j+G}-h^j$ y $b^{j+G}-b^j$ en $[i-R,i+R]$, se cumple
$$
\boxed{\displaystyle
\sum_{j=k}^{l-1}\mathbb E\sum_i\left|
d^j_i-\frac{\mathbf1_{A_{j,i}}}G
 \mathbb E_b[(p_i^{j+G}-p_i^j)\mathbf1_{B_{j,i}}]\right|^2
=o(\mathcal E).}
\tag{SecanteDual}
$$
En efecto el reemplazo por la secante y la restricción a $A_{j,i}$ son los de [multilineas.md](multilineas.md) §29.3. Sólo usan $G=o(H)$, $R=o(P)$, (RefinarEtiqueta) y (HuecoEtiqueta). Para la restricción en las máscaras, por (CorteDual) en cada una de las masas extremas y la desigualdad triangular, el costo en segunda norma al cuadrado por cada $j$ es
$$
\frac1{G^2}\mathbb E\sum_i
\left|\mathbb E_b[(p_i^{j+G}-p_i^j)\mathbf1_{B_{j,i}^c}]\right|^2
\le C\frac{R^{\alpha_\epsilon}}{PG}
=o(H/P^2)=o(1/t).
$$
Se suma en las $O(H)$ masas. Esto demuestra (SecanteDual). El radio conseguido sigue siendo $o(P)$, de modo que esta exclusión no fuerza un rival a distancia proporcional al período.

