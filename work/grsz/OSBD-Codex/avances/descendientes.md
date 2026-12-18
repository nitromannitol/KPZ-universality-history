# Dos cortes, tiempos de salida y eliminación de un intervalo de antepasados

**Resultados parciales bajo (CU).** Para la recta en equilibrio ordinario, [objetivo.md](objetivo.md) §20 reduce el problema a la supervivencia en dos futuros de un mismo origen. Aquí se traduce esa probabilidad a dos intervalos de tiempo en una fila fija. Los §§2–3 prueban una primera cota logarítmica en un solo futuro. Los §§4–6 controlan las duraciones largas en un récord de fallo. El §7 demuestra una cota de potencia en un solo futuro, y el §8 estima la probabilidad en dos futuros promediando la distancia entre los orígenes. La estimación en el mismo sitio de (DosArboles) sigue pendiente.

## 1. Formulación por filas

Anclamos las alturas enteras en $(0,0)$ y trabajamos en el equilibrio ordinario de pendiente $r$ con $\eta_i=h_{i-1}-h_i$. En cada marca elegimos la rama del vecino anterior en caso de empate. Llamemos $F_j(s)$ a la posición en tiempo $s$ del corte iniciado en $j$ al tiempo cero. Avanza en una marca del sitio donde se encuentra si el gradiente anterior a la marca es no negativo. Es la primera fila con origen al menos $j$, por la regla recursiva del antepasado. En particular
$$
I(s)=[F_0(s),F_1(s))\cap\mathbb Z
$$
es el intervalo de descendientes del origen cero. Una vez vacío permanece vacío. Denotamos por $q_0(h,s)$ su probabilidad condicional de ser no vacío dada la entrada $h$, y ponemos
$$
\lambda(s)=\mathbb E_r q_0(h,s),\qquad Q_r(s)=\mathbb E_r q_0(h,s)^2 .
$$
En todas las estimaciones con (CU) dejamos un margen fijo en un compacto ampliado de pendientes. En particular $c=v'(r)$ está acotada lejos de cero y uno.

Para cada fila $j\ge0$ sea
$$
\tau_j(a)=\inf\{u>a:\ u\in N_j,\ h_{j-1}(u-)\ge h_j(u-)\}.
$$
Estas marcas son exactamente las que terminan con $W=1$ en [A] §5.2 (Lind), incluso si la ganancia fue sólo uno. Las aplicaciones $\tau_j$ son no decrecientes. Casi seguramente están bien definidas a todo tiempo finito. De hecho sin ninguna de esas marcas desde un tiempo entero, la altura de la fila crecería en lo sucesivo como su reloj, en contradicción con la ley fuerte de corriente $v(r)>1$.

Definimos
$$
A_0=0,\quad B_0=\tau_0(0),\qquad
A_j=\tau_j(A_{j-1}),\quad B_j=\tau_j(B_{j-1})\quad(j\ge1).
$$
En la fila $j$ el intervalo de tiempos con antepasado cero es exactamente $[A_j,B_j)$. En efecto $A_j$ es la salida del corte derecho hacia $j+1$ y $B_j$ la del izquierdo, con los extremos obvios para $j=0$. La fila $j$ tiene antepasado cero si y sólo si el corte derecho ya la pasó y el izquierdo todavía no. El uso de $u>a$ no causa ambigüedad porque las llegadas a una fila usan marcas de la fila anterior. En particular $B_j>A_j$ equivale a que al menos una marca de la lista de $\tau_j$ esté en $(A_{j-1},B_{j-1}]$, para $j\ge1$. Así los sucesos son decrecientes en $j$.

Escribamos
$$
u_j(h)=\mathbb P\{B_j>A_j\mid h\},\qquad Q_r^{\rm fila}(j)=\mathbb E_r u_j(h)^2.
$$
**Proposición.** Existen $a>0$ y $C,d>0$ localmente uniformes tales que
$$
\boxed{\quad
 Q_r^{\rm fila}(\lceil2s\rceil) - C e^{-ds}
 \le Q_r(s)\le Q_r^{\rm fila}(\lfloor a s\rfloor)+C e^{-ds}
 \qquad(s\ge1).\quad}
\tag{FilaArbol}
$$
En particular el orden $O(s^{-q})$ en (DosArboles) equivale al orden $O(j^{-q})$ en la formulación de las colas, para cualquier $q>0$. Los cuadrados corresponden siempre al mismo perfil inicial y dos futuros independientes. No se fijan las historias temporales completas de las entradas de las colas.

**Prueba.** Si $B_j>A_j$ pero $I(s)$ está vacío, el corte derecho ya pasó la fila $j$ antes de $s$. Para $j=\lceil2s\rceil$ la cadena de primeras marcas desde $1$ acota esa probabilidad por $Ce^{-ds}$. Para el otro sentido tomamos $0<a<\inf c/2$. Si $I(s)$ no está vacío y $F_1(s)>\lfloor as\rfloor$, hay un descendiente en $F_1(s)-1\ge\lfloor as\rfloor$ y por tanto se llegó a la fila $\lfloor as\rfloor$.

Para acotar el error, $F_1(s)\le y=\lfloor as\rfloor$ exigiría un óptimo hacia $y$ desde algún $x\ge1$. Excepto por un suceso de probabilidad $Ce^{-ds}$, las alturas iniciales corregidas $h_x(0)+rx$ para $1\le x\le y$ están entre $\pm\epsilon s$ por [F] (EspP) y unión. Además $h_y(s)+ry\ge sv(r)-2\epsilon s$ salvo el mismo orden de error por la desviación lineal de la corriente [G] (LinQ) y traslación. Por otra parte, para $b>0$ fijo pequeño, el premio más $r$ por el desplazamiento $n=y-x\le as$ de todos esos caminos es a lo sumo
$$
W_s^y(r-b)+bas\le sv(r)-(c-a)bs+C b^2s+\epsilon s ,
$$
salvo un error exponencial por [F] (ColPu). Aquí $W$ corresponde a la recta inicial corregida en el destino. Elegimos $b$ pequeño y luego $\epsilon$ pequeño para excluir esos óptimos. Aplicando ambas comparaciones en los dos futuros y uniendo los errores se obtiene (FilaArbol). La equivalencia en potencias usa monotonía y cambios de escala por constantes fijas.

### 1.1. Masa temporal y espera final

Para $j\ge1$ se tiene, casi seguramente en la entrada,
$$
\mathbb P(B_j-A_j>x\mid h)\ge e^{-x} u_j(h),\qquad x\ge0 .
\tag{EsperaCorte}
$$
En efecto se conocen $A_{j-1},B_{j-1}$ al revelar, dada la entrada, todos los relojes futuros a la izquierda de $j$. Se revela el reloj de $j$ hasta $B_{j-1}$. El suceso $B_j>A_j$ ya es conocido y en él $A_j\le B_{j-1}$. Para $B_j$ hay que esperar al menos la primera marca posterior a $B_{j-1}$, a distancia exponencial independiente de esa información. La desigualdad también vale para $j=0$ directamente.

La masa media satisface
$$
\sum_{j=0}^m\mathbb E_r(B_j-A_j)=\mathbb E_r B_m\sim m/c .
\tag{MasaCorte}
$$
Por traslación $A_j$ tiene la ley de $B_{j-1}$ para $j\ge1$. Para la asíntota, $\{B_m>s\}=\{F_0(s)\le m\}$. Por traslación y la misma prueba que en (FilaArbol), la probabilidad de $F_0(s)\le(c-\epsilon)s$ es exponencialmente pequeña para todo $\epsilon>0$ fijo. Para el otro signo, a $y=\lfloor(c+\epsilon)s\rfloor$ un origen $x<0$ exigiría desplazamiento al menos $(c+\epsilon)s$. Usamos entonces $r+b$ en vez de $r-b$, restringiendo antes a desplazamientos $\le 3s$ por el cono de [A] (Cam). Se obtiene la misma cota exponencial. Así $B_m/m\to 1/c$ en probabilidad y las colas para $s\ge C m$ se pagan por $Ce^{-ds}$ con las constantes de (FilaArbol), también para $m$ fijo. Esto da integrabilidad y la asíntota localmente uniforme. (EsperaCorte) sólo permite acotar $u_j(h)$ por la media condicional de la longitud. (MasaCorte) no controla el segundo momento de esa media.

## 2. Un evento que elimina un bloque completo

Suponemos ahora $\Delta_b\le C b^p$ en la ampliación compacta, $2<p\le3$. Bajo (CU) se dispone de algún $p>2$ por [G] (Pol). Para $H$ grande sea
$$
n=H^p/(K\log H)^{p-1},\qquad L=\lfloor\sqrt{nH}\rfloor
$$
con $K$ fijo suficientemente grande. Llamamos buena a una entrada si
$$
\max_{1\le i\le 2L}|h_i(0)-h_0(0)+ri|\le \epsilon H .
\tag{BuenaCorte}
$$
Con $\epsilon$ pequeño fijo que se determina abajo, por [F] (EspP),
$$
\mathbb P_r(\text{entrada mala})\le C L\exp(-d_\epsilon K\log H)\le L^{-2}
$$
al elegir $K$ grande. Se usa $H^2/L^{4/(p+1)}$ elevado a $(p+1)/(2(p-1))$, comparable a $K\log H$.

**Lema.** Desde cualquier entrada buena, con probabilidad al menos $e^{-C H}$ sobre relojes posteriores, ningún destino al tiempo $n$ tiene un óptimo con origen en $[1,L]$.

**Prueba.** Anclamos $h_0(0)=0$ y corregimos en cada destino $y$ sumando $ry$. Escribimos $d=\lfloor cn\rfloor$ y elegimos los destinos $d$ y $d+2L$. El sector de orígenes $[1,L]$ no consulta el reloj de la fila cero. Para todos los destinos $d\le y\le d+2L$ el premio inclinado a $r$ de cualquier camino de ese sector está acotado por $n v(r)+H$ con probabilidad que tiende a uno. Usamos el máximo de la recta por destino para acotar **la probabilidad** de la excedencia y unimos $2L+1$ sitios, por [F] (ColPu) con $(H/n^{1/p})^{p/(p-1)}=K\log H$. La exigencia sobre los caminos mismos sólo usa filas estrictamente positivas.

En $d+2L$, todo desplazamiento desde el sector es al menos $cn+L-1$. Comparando con el premio inclinado a $r+b$, $b=\theta L/n$, con $\theta>0$ pequeña fija, se obtiene como mayorante del premio inclinado a $r$,
$$
n v(r) - b(L-1)+ C n b^2+\epsilon H
\le n v(r)-5\epsilon H ,
$$
salvo un suceso de probabilidad que tiende a cero por la misma cota. Elegimos $\theta$ primero para que el término lineal domine, después $\epsilon>0$ pequeño, finalmente $K$ grande. El candidato desde $2L$ tiene allí premio inclinado a $r$ al menos $nv(r)-\epsilon H$ con probabilidad que tiende a uno por [multilineas.md](multilineas.md) §3 (P) en la recta y la cola de falta de acceso. Al agregar la altura corregida de las entradas, (BuenaCorte) muestra que este candidato supera estrictamente a todos los del sector.

Para vencer en $[d,d+2L]$ desde el cero, pedimos al menos $C_0 H$ marcas de cero en el intervalo $[0,H]$. Por la masa puntual de Poisson este evento tiene probabilidad $\ge e^{-C H}$ para cada $C_0$ fijo. Es independiente de las pruebas anteriores y de los relojes posteriores a $H$. De $(0,H)$ hacia todos los destinos de $[d,d+2L]$ al tiempo $n$ existen simultáneamente caminos de premio inclinado a $r$ al menos
$$
(n-H)v(r)-C_1 H
\tag{AbanicoCorte}
$$
con probabilidad que tiende a uno. Se justifica esta última afirmación enseguida. Basta entonces tomar $C_0$ mayor que $C_1+\sup v+3$, y quedarse en cero hasta $H$ para cobrar las marcas pedidas. Por independencia de la primera prueba en cero y unión de los demás errores, el costo total es a lo sumo un cambio en la constante del exponente.

Quedan los destinos exteriores. Desde cualquier origen en $[1,L]$, un camino hacia $y<d$ cruza al testigo desde cero hasta $d$. Al intercambiar las partes posteriores al encuentro, la desigualdad estricta en $d$ da una mejora estricta en $y$. Lo mismo hacia $y>d+2L$ con el testigo desde $2L$ hasta $d+2L$. Los caminos se encuentran en una fila en el mismo corte de tiempo porque los avances son unitarios y casi seguramente no hay marcas simultáneas. Esto prueba el lema.

**Justificación de (AbanicoCorte).** Sea $w=n-H$, $B=w^{1/p}$ y $R=\sqrt{wB}$. Cubrimos los destinos por $O(1+L/R)=O(1+\sqrt{H/B})$ ventanas de radio $R$. Para cada centro entero $y$ usamos la pendiente $r'$ con $v'(r')=y/w$. Existe en la ampliación compacta por (CU) y $|r'-r|=O(L/n)$, pues $H=o(L)$. El paso de premio inclinado a $r'$ a premio inclinado a $r$ cuesta $O(L^2/n)=O(H)$ frente a las velocidades de esas pendientes, uniformemente en todos los destinos de la ventana.

En una ventana, el máximo de los déficits simultáneos para la pendiente $r'$ cuesta $C_a B$ en cada norma fija $a>3$, salvo un fallo de acceso de probabilidad menor que toda potencia inversa de $w$. Para precisar este uso del árbol de [cruces.md](cruces.md) §3 en la recta, conectamos el origen al centro de la ventana a medio tiempo, siguiendo la característica. En cada nivel posterior dividimos los intervalos de destinos por la mitad y conectamos al centro de cada hijo retrocedido según la misma característica al tiempo de su nivel. A duración $u=w2^{-j}$ hay $O(2^j)$ enlaces con error de desplazamiento $O(R2^{-j}+1)=O(u^{(p+1)/(2p)})$. Como los extremos son deterministas se usa (P) a potencia $p$, con tolerancia fija ampliada por (CU) o ajuste de pendiente. Se suman los máximos de déficits por nivel, de normas $O_a(2^{j/a} B2^{-j/p})$ tomando $a>p$. Al quedar tiempo entre $w^{1/4}$ y $2w^{1/4}$, cada destino se alcanza con alta probabilidad por la cadena más rápida porque $c$ queda en un compacto de $(0,1)$ y el error de redondeo y ancho residual es $o(w^{1/4})$. Se paga $O(w^{1/4})$ de déficit. La unión de fallos de acceso de los enlaces y del nivel final cuesta menos que cualquier potencia inversa de $w$. Con umbral $H$ el error al unir las ventanas es por tanto a lo sumo $C_a(1+\sqrt{H/B})(B/H)^a+o(1)=o(1)$. No se condicionan los puentes en el éxito de las pruebas del sector.

## 3. De la eliminación a una densidad de supervivientes

**Proposición.** Para $s$ grande,
$$
\boxed{\displaystyle
 Q_r(s)\le \lambda(s)\le
 C\frac{(\log\log s)^{(p-1)/2}}{(\log s)^{(p+1)/2}} .}
\tag{EliminaCorte}
$$

En efecto $\mathbb E_r |I(u)|=1$ a cualquier tiempo $u$. Los cortes vecinos tienen la misma ley de desplazamiento por traslación y los desplazamientos son integrables por la cadena de primeras marcas. Luego el costo de $|I(u)|>L$ en probabilidad es a lo sumo $1/L$.

Cuando $0<|I(u)|\le L$, queremos aplicar el lema con cero trasladado a $F_0(u)-1$. Aunque el corte está sesgado por los relojes anteriores, la probabilidad de entrada mala en ese punto **y** de $I(u)$ no vacío es a lo sumo $L^{-2}$. En efecto cada origen que conserva algún descendiente manda una unidad al sitio inmediatamente anterior al primer descendiente si allí la entrada es mala. Por traslación, las medias enviadas y recibidas por sitio coinciden, sumando las contribuciones no negativas sobre todos los desplazamientos. Se recibe a lo sumo una unidad porque los intervalos de descendientes de orígenes distintos son disjuntos, y sólo si la entrada es mala en ese sitio. En el sitio fijo la ley a tiempo $u$ sigue siendo la ordinaria.

Los relojes posteriores a $u$ están frescos. El lema elimina todos los posibles orígenes en el corte intermedio de los descendientes de cero. Como los antepasados son compatibles, con $a_H=e^{-C H}$ resulta
$$
\lambda(u+n)\le (1-a_H)\lambda(u)+a_H(1/L+L^{-2}).
$$
Iterando $\lfloor s/n\rfloor$ veces, el término inicial queda acotado por $\exp(-a_H\lfloor s/n\rfloor)$. Elegimos $H=\gamma\log s$ con $0<\gamma<1/(2C)$ fijo. El término inicial es entonces $o(1/L)$ porque $n$ es a lo sumo polinómico en $\log s$. La monotonía del suceso de supervivencia y $q_0^2\le q_0$ dan (EliminaCorte).

**Alcance.** La transferencia de entradas malas no necesitó una cota de la ley del ambiente visto desde un corte que sobrevive. El costo principal de esta prueba es generar una ventaja de orden $H$ en una única fila con probabilidad $e^{-CH}$. Además se descartó la independencia de los futuros después de fijar la entrada, al acotar $Q_r$ por $\lambda$. No se justifica usar $\lambda(s)^2$ como mayorante de $Q_r(s)$.

## 4. Densidad a tiempos largos en un récord mediante caminos disjuntos

**Resultado condicional al fallo.** Suponemos (CU) y fallo de la potencia de presión $2<p\le3$. Tomamos la selección bilateral de [I] §7 (RecBi), coincidente con [multilineas.md](multilineas.md) §2. Usamos su pendiente $r=\rho$, sus escalas $H=1/b$, $t=H^p/m$, $R=\sqrt{tH}$ y $2<p_-<p_0<p$ donde $p_0$ es una potencia disponible. En particular $t\le H^p$, $H=o(\sqrt t)$, $R\le H^2$ y $c=v'(r)$. Son escalas distintas de las de §2. Para todo orden fijo $a>0$, uniformemente en esos récords suficientemente avanzados y $S\ge t$, se cumple
$$
\boxed{\displaystyle
 \lambda(S)\le C/R+C_a(t/S)^a .}
\tag{DensidadBK}
$$
En particular para cualquier $\epsilon>0$ fijo se tiene $Q_r(tH^\epsilon)\le\lambda(tH^\epsilon)\le C/R$. Esta cota a tiempos largos no da ese orden a duración $\epsilon_1 t$ de (SupervivenciaSinPeso). Incluso allí, $1/R$ sería mayor que $1/t$.

### 4.1. Una losa con sesgo hacia abajo en una ventana

Sea $W_s^y(r)$ el máximo del premio inclinado a $r$, con entrada libre a tiempo cero y destino $y$ en $s$. Es el máximo desde la recta corregido en el destino. Usamos [I] (PuBi) y (EspBi) en §7, y [multilineas.md](multilineas.md) (SesN). Recordamos los insumos precisos. A todo tiempo $u$ mayor que un múltiplo fijo positivo de $t$ usamos
$$
 B_u=H\max\{(u/t)^{1/p},(u/t)^{1/p_-}\},\qquad R_u=\sqrt{uB_u}.
$$
La rama $\sqrt u$ del mínimo de [I] ya es inactiva en este rango por $H=o(\sqrt t)$. El déficit del puente $H^+$ en dirección característica con tolerancia $O(R_u)$ cuesta $C_q B_u$ en cualquier norma fija, y el exceso de $W_u^y$ sobre $uv$ tiene cola $C e^{-z}$ a umbral $z B_u$ simultáneamente en una ventana de largo $R_u$. Para el equilibrio ordinario, el máximo de los módulos de los incrementos espaciales corregidos respecto de un sitio a distancia $\le R_u$ cuesta $C_q B_u$ en cualquier norma fija. Se admiten en las estimaciones de puentes y de $W$ cambios de pendiente $O(H/R)$ porque $H/R=o(H^{-1/10^8})$ frente al margen del récord. La extensión a $u\gg t$ en estas tres cotas es la de [I] §§7.2–7.3. Para la espacial se usa la comparación de horizontes en $u,Lu,\ldots$ de (OrdBi) con tolerancias decrecientes de pendiente y cociente frente a $B_u/R_u$ creciente, seguida del paso al equilibrio y la subdivisión diádica del intervalo de sitios. Los errores de orden arbitrario de esa prueba permiten cualquier orden fijo de norma. Aquí no se necesita un estimado de óptimos en un tubo.

Por (SesN) hay $\tau,d_0>0$ fijos con $\mathbb E W_{\tau t}^0(r)\le\tau t v(r)-d_0 H$. Para $\zeta>0$ fija pequeña tomamos
$$
 w=(\tau-\zeta)t,\qquad l=\lfloor R_{\zeta t}\rfloor .
$$
En cualquier ventana $V$ de $l$ sitios, $Z=\max_{y\in V}W_w^y(r)-wv(r)$ cumple $\mathbb E Z\le-d_0 H/2$. En efecto, prolongamos el ganador hasta el centro de $V$ más $\lfloor c\zeta t\rfloor$ en un tramo fresco de duración $\zeta t$. En el acceso, el déficit esperado de la prolongación es $\le C B_{\zeta t}=C\zeta^{1/p} H$, con constante uniforme en $\zeta$ fija al avanzar en el récord por (PuBi). La falta de acceso cuesta $o(H)$ por su probabilidad exponencial, la segunda norma $O(H)$ de $Z$ por (PuBi) y la misma cota para el máximo final centrado en el sitio determinista. Se fija $\zeta$ pequeña. Por Cauchy–Schwarz se concluye que para $d=d_0/8$ hay $\pi>0$ fijo con $\mathbb P(Z\le-2dH)\ge\pi$.

Para una trayectoria $\gamma$ en esta losa de duración $w$, sean $n(\gamma)$ su desplazamiento y $G(\gamma)$ su premio sin altura de entrada. Introducimos
$$
 U(\gamma)=G(\gamma)+r n(\gamma)-wv(r)+\alpha |n(\gamma)-cw|,
 \qquad \alpha=\theta H/R ,
$$
con $\theta>0$ pequeño fijo. Para $z\ge0$ denotamos por $p_z$ la probabilidad de que exista una trayectoria que termine en $V$ con $U(\gamma)>-dH+zH$. Se tiene
$$
 p_z\le \min(1-\pi/2,\ C e^{-c_1 z}).
\tag{BKBloque}
$$
En efecto para $\theta\le1$ la comparación con $W_w^y(r\pm2H/R)$ según el signo del desvío, usando (CU), da
$$
 U(\gamma)\le \max_{y\in V,\ \sigma=\pm1}
 \big[W_w^y(r+2\sigma H/R)-wv(r+2\sigma H/R)\big]
 +C H-(H/R)|n(\gamma)-cw|.
$$
Se obtiene la cola exponencial para $z$ grande y se excluyen a costo $\le\pi/2$ todos los candidatos de $U>-dH$ y desvío $>D R$ eligiendo $D$ grande. Para desvíos menores basta $\theta D\le d$ y $Z\le-2d H$ para excluir todos los candidatos restantes. Esto prueba (BKBloque).

### 4.2. Cuánto pueden ganar todas las trayectorias disjuntas

Para cualquier familia aleatoria de trayectorias disjuntas que terminan en $V$,
$$
\mathbb E\sum_\gamma [U(\gamma)+dH]^+\le C H .
\tag{ExcesoBK}
$$
En efecto si al menos $k$ trayectorias de la familia superan el umbral de (BKBloque), las listas de marcas que cobran son certificados disjuntos del mismo suceso creciente. Las filas y el desplazamiento del certificado se fijan con la trayectoria y se pueden agregar marcas sin perder premio. Por la desigualdad de van den Berg y Kesten como en [D] §1.2 (BK), la probabilidad es a lo sumo $p_z^k$. En detalle, se restringe primero a una caja finita de filas, se discretiza el tiempo por celdas de Bernoulli y se itera la desigualdad para $k$ ocurrencias. Al refinar se recuperan casi seguramente el orden de las marcas y los certificados. Luego se retira la caja por unión creciente. La lista vacía no puede certificar aquí el suceso porque $p_z<1$. Sumando en $k$ e integrando en $z$ se paga $H\int_0^\infty p_z/(1-p_z)\,dz\le C H$. La familia puede elegirse con información externa a su losa o de todo el experimento.

### 4.3. Pagar la altura de entrada una vez

Sea $S=Jw$ con $J$ entero y $S\ge t$. De cada origen que conserva descendientes a tiempo $S$ elegimos el primero y la trayectoria de antepasados que llega a él. Estas trayectorias no se encuentran en ningún corte temporal porque los antepasados elegidos desde un mismo sitio y tiempo son únicos. A cada origen se le asigna en cada losa de duración $w$ el exceso $[U+dH]^+$ de su segmento, y cero si no conserva descendientes. Las selecciones son covariantes por traslación. Por transporte desde el origen al sitio de la trayectoria al final de esa losa y por (ExcesoBK) en $l$ destinos consecutivos, el exceso medio por origen es a lo sumo $C H/l\le C' H/R$. No se restringió la familia a trayectorias que permanecieran en una ventana.

Escribimos $A$ para el suceso de supervivencia del origen $x=0$, $y$ para su destino elegido en $A$, $d_S=\lfloor cS\rfloor$ y
$$
 P_y=\left[S v(r)-r d_S-H^+_{0,S}(y-d_S,y)\right]^+,
 \qquad
 E_x=\sup_{j\in\mathbb Z}
 \big[ h_x(0)-h_{x+j}(0)-rj-\alpha |j|\big]^+ .
$$
En $P_y$ se usa el puente entre los sitios indicados, con la convención de premio cero en falta de acceso. Si hay acceso, la suma de los $U$ de la trayectoria es al menos $-P_y-E_x-\alpha$. En efecto la altura terminal es óptima desde la entrada, en particular domina al candidato desde $y-d_S$. La suma de los desvíos absolutos es al menos $|y-d_S-x|-1$. En falta de acceso reemplazamos $P_y$ por $P_y+ [S v(r)+h_{y-d_S}(0)-h_y(0)-r d_S]^+$, sólo en ese suceso. Con esta adición la desigualdad se conserva por la trayectoria vertical desde $y$ y $P_y\ge0$. Denotemos por $P_y^*$ esta variable modificada.

Para todo $q$ fijo se tiene $\|P_y^*\|_q\le C_q H J^{1/p_-}$ en un sitio fijo por (PuBi), pues la modificación tiene costo exponencial salvo factores polinómicos en $S$ por los momentos locales, la independencia de la entrada y la cota del cono. Además $\|E_x\|_q\le C_q H$. En efecto en $|j|\le R$ se usa (EspBi) y en $2^i R\le |j|\le 2^{i+1} R$ se usa la misma cota a escala $R_u=2^{i+1}R$. Allí el máximo sin penalización cuesta $C_k H 2^{2i/3}$ en norma $k$ por (EscBi), y la penalización es al menos $\theta H2^i$. Por $(z-a)_+^q\le |z|^k a^{q-k}$, el costo en norma $q$ es $\le C_{k,q} H 2^{i(1-k/(3q))}$, sumable tomando $k>3q$.

Sumando los excesos y pasando a esperanzas se deduce para $q>1$
$$
 dJH\lambda(S)\le C JH/R+C_q H J^{1/p_-}\lambda(S)^{1-1/q}.
$$
Para justificar el término aleatorio $P_y^*$ se transporta primero a los destinos. La probabilidad de recibir una trayectoria en un sitio fijo es $\lambda(S)$ por inyectividad y traslación, por lo que se aplica Hölder allí con el momento ordinario a sitio fijo. Para $E_x$ se usa Hölder en el origen. Si el primer término no paga la mitad del miembro izquierdo, queda $\lambda(S)\le C_q J^{-q(1-1/p_-)}$. Se elige $q$ grande según $a$ y se obtiene (DensidadBK). Los $S$ no múltiplos se tratan por monotonía y para $S$ acotado por un múltiplo fijo de $t$ se amplía la constante.


## 5. Amplificación en el cociente de tiempos

Mejoramos el término de error de (DensidadBK). En las mismas condiciones
$$
\boxed{\displaystyle
\lambda(S)\le C/R+C\exp(-c_2 S/t),\qquad S\ge t .}
\tag{DensidadExp}
$$
Así para $S\ge C_2 t\log R$ ya se obtiene $C/R$. Para el observable de [objetivo.md](objetivo.md) §21 en un solo futuro resulta
$$
 B_L(S)\ge \frac{L}{1+(L-1)\lambda(S)}
 \ge\frac{L}{1+C L/R}
 \qquad(S\ge C_2t\log R).
\tag{FamiliaLarga}
$$
En efecto, el número $N_L$ de orígenes distintos de $L$ destinos consecutivos es uno más el número de cambios entre destinos vecinos por monotonía de los orígenes. La probabilidad de un cambio en una arista fija es $\lambda(S)$, identificando su extremo derecho como primer descendiente de algún origen y transportando de cada origen a su primer descendiente. Luego $\sum_i D_i^2\ge L^2/N_L$ y se usa Jensen. (FamiliaLarga) da una **cota inferior** para la coincidencia en el mismo futuro. No implica una comparación entre los dos futuros.

### 5.1. Déficit de puentes característicos y de la recta

Usamos $B_u,R_u$ de [I] (EscBi), ahora también antes de $t$, con la rama $\min(\sqrt u,H(u/t)^{1/p})$ para $u<t$. Para $u\ge u_0=H^{1/1000}$, $y$ en el margen de (PuBi) y $|n-u v'(y)|\le1$, tomamos como $D_u$ cualquiera de los déficits
$$
 (u v(y)-yn-H^+(u,n))^+,\qquad
 (u v(y)-W_u^x(y))^+,
 \qquad \widetilde B_u=B_u+u_0^{3/4}u^{1/4}.
$$
El término adicional sirve para iniciar una inducción sin hipótesis de puentes a tiempos pequeños. Se tiene $\widetilde B_u\le2B_u$ para $u\ge t$ porque $B_u\ge u^{1/3}$ y $t\ge H^2$. Como en [F] (AmpPu), para alguna $b_1>0$ fija,
$$
 \mathbb E\exp\{b_1 D_u/\widetilde B_u\}\le 2 .
\tag{PuenteExp}
$$
En $[u_0,2u_0]$ basta $D_u\le C u$. Para el paso diádico con puente dividimos el desplazamiento entre sus dos mitades enteras, a distancia $\le1$ de $uv'(y)/2$. En el éxito de ambos accesos el déficit se acota por la suma de los de los dos puentes independientes. El fallo cuesta $Ce^{-c_3u}$ en probabilidad y en él usamos $D_u\le C u$. Para la recta se prolonga hacia atrás desde el origen del ganador de la segunda losa, lo que da la misma desigualdad sin excepciones con copias independientes por traslación. Para $1<l<2^{1/4}$ se tiene $\widetilde B_{u/2}\le\widetilde B_u/l$. Así la inducción para las mitades da una cota $5$ para el momento a parámetro $l b_1$ al tomar $b_1$ pequeño. Para $D_u\le A\widetilde B_u$ el momento a parámetro $b_1$ restringido a ese suceso se acota por $e^{b_1 A}$. En el complemento cuesta a lo sumo $5^{1/l}(C/A)^{1-1/l}$ por Hölder y la primera media de (PuBi). Se fija primero $A$ grande y luego $b_1$ pequeño para cerrar la inducción.

Para $u\ge t$, $0<h\le1$ y $\beta=2p_-/(p_--1)$ obtenemos
$$
 \mathbb P\{D_u> h^2 H u/t\}
 \le C\exp\{-c_3 h^\beta u/t\}.
\tag{Amplifica}
$$
En la versión de puente pedimos de momento $u\le t^2$. Basta tratar $h^\beta u/t$ grande. Se toma $m_1=\lfloor\gamma h^\beta u/t\rfloor$ con $\gamma>0$ fijo pequeño, y se concatena en $m_1$ partes iguales. En la versión de puente se usan desplazamientos que suman $n$ y son pisos o techos de $uv'(y)/m_1$. Cuando este último número es entero, se permite un segmento de desplazamiento vecino si hace falta. En caso de acceso en todos los tramos, al superar el umbral la suma de los déficits lo supera también. El fallo cuesta $C m_1\exp(-c_4 u/m_1)$ por la cadena de acceso, acotado por $C e^{-c_5 u/t}$ pues $u\le t^2$ y $m_1\le u/t$. En la recta no hay costos de acceso. El costo de la suma por Chernoff y (PuenteExp) es
$$
 \exp\{m_1\log 2-b_1 h^2 H(u/t)/(2 B_{u/m_1})\}.
$$
El segundo término en módulo dividido por $m_1$ es al menos $(b_1/2)\gamma^{-(1-1/p_-)}$ por la elección de $\beta$, lo que prueba (Amplifica).

Para el exceso positivo de la recta se obtiene el mismo lado derecho para todo $u\ge t$, incluso si se toma el máximo sobre una ventana determinista de largo $R_u$. En un punto se aplica [A] (Sand) con parámetro $\gamma h^{2/(p_--1)}/H$, usando la rama de potencia $p_-$ de (RecBi) y tomando $\gamma$ fija pequeña. En la ventana, el costo de prolongar al ganador en una nueva losa de longitud $u$ hacia el centro desplazado en $\lfloor u v'(y)\rfloor$ es $\le C B_u$ con probabilidad condicional al menos $1/2$ por (PuBi). Como $h^2 H(u/t)/B_u=(h^\beta u/t)^{1-1/p_-}$, para $h^\beta u/t$ grande la prolongación permite usar el resultado de un punto a duración $2u$ reduciendo $h$ a la mitad. Para $h^\beta u/t$ acotado basta aumentar $C$.


### 5.2. Una pendiente lineal en la estimación de la entrada

Para cada $\theta_0>0$ fijo y $z\ge1$ se tiene
$$
 \mathbb P_r\left\{\sup_j
 \big(|h_j(0)-h_0(0)+rj|-\theta_0(H/R)|j|\big)> z H\right\}
 \le C_{\theta_0}\exp(-c_{\theta_0}z).
\tag{EntradaExp}
$$
Primero fijamos un sitio $n$ con $1\le n\le zR$ y una tolerancia $\epsilon zH$, $\epsilon>0$ pequeña fija. En (OrdBi) de [I] tomamos $a=\epsilon_1 H/R$ con $0<\epsilon_1<\epsilon/4$ fijo y $s=A zt$ con $A$ fijo suficientemente grande para $n\le\kappa a s/4$, donde $\kappa>0$ minora la separación de $v$ de la tangente dividida por la distancia al cuadrado. Como en esa prueba, para comparar un horizonte arbitrario $T\ge L_0s$ escribimos $T=L_0^m s_*$, $s\le s_*<L_0s$. En los enlaces usamos
$$
 s_j=L_0^j s_*,\qquad a_j=\vartheta^j a\quad(0\le j<m),\qquad a_m=0 ,
$$
con $\vartheta>0$ suficientemente pequeño según (CU), y luego $L_0$ fijo suficientemente grande para $L_0\vartheta^4\ge2$. Las pendientes quedan en el margen de (RecBi) y (PuBi). La comparación de cada enlace de [I] vale ahora con error
$$
 C\exp(-c_6 z 2^j).
\tag{EnlaceExp}
$$
Para verificarlo, las tolerancias de los premios de la recta son múltiplos positivos fijos de $s_j a_j^2$ en duraciones $s_j,L_0s_j$ y $(L_0-1)s_j$. Por (Amplifica) y la cota positiva posterior, en cada sitio el exponente de error es al menos una constante por
$$
 \frac{s_j}{t}\left(\frac{a_j R}H\right)^\beta
 \ge c_7 z(L_0\vartheta^\beta)^j\ge c_7 z2^j .
$$
Aquí $\beta<4$. En efecto la comparación con la recta de pendiente $r$ fuerza desplazamiento del óptimo corto en el sentido del signo de perturbación de por lo menos $3\kappa s_j a_j/4$ respecto de $c s_j$. Para el largo, las dos rectas de pendiente trasladada en $\pm\vartheta a_j$ dan penalización $\vartheta a_j |d-cs_j|$ para el desplazamiento $d$ en el tramo corto, salvo el costo $C\vartheta^2 s_j a_j^2$ y la tolerancia. Así, si $|d-cs_j|$ está entre $i\kappa s_j a_j/4$ e $(i+1)\kappa s_j a_j/4$ con $i\ge1$, la losa anterior debe tener exceso al menos $c_8 i s_j a_j^2$ eligiendo primero $\vartheta$ y luego el coeficiente de tolerancia suficientemente pequeños. Para este exceso el costo es $\le C\exp(-c_9 i z 2^j)$ por ventana de longitud $R_{(L_0-1)s_j}$. Para el factor $i$ se mantiene el parámetro exponencial del caso $i=1$ en la prueba positiva de §5.1. Cada corona usa a lo sumo $C(1+s_j a_j/R_{s_j})$ ventanas, cantidad polinómica en $z,L_0^j$, absorbida al reducir $c_6$. Esto fuerza los desplazamientos relativos para el cruce de caminos de (OrdBi) y prueba (EnlaceExp). Ninguno de estos pasos usa (Amplifica) para puentes a tiempos mayores que $t^2$.

Los errores de todos los enlaces suman $Ce^{-c_{10}z}$. En los dos extremos de las rectas cortas de duración $s_*$ se usa otra vez (Amplifica) y su versión positiva a tolerancia $\epsilon zH/4$. Sumando el error $na\le\epsilon zH/4$ y pasando al equilibrio como en [I] §7.3, se obtiene
$$
 \mathbb P_r\{|h_n(0)-h_0(0)+rn|>\epsilon zH\}
 \le C_\epsilon e^{-c_\epsilon z}\qquad (|n|\le zR).
\tag{SitioExp}
$$
En ese paso se redondea con fase uniforme a costo a lo sumo dos y se promedia en $T$ antes de tomar el límite. Para $n<0$ se usa traslación.

Para el máximo sobre $|n|\le zR$ evitamos un factor $R$. A radio entero $1\le l\le R$ las oscilaciones respecto de un sitio determinista tienen norma de orden $q$ acotada por $C_q H (l/R)^{1/4}$. En efecto, si $l\ge R_{u_0}$ se aplica (EspBi) con $R_w=l$ y $B_w/H\le(l/R)^{1/2}$. En caso contrario basta $C_q l$ por los momentos locales, pues $R_{u_0}\le H^{1/1000}$ y $R\le H^2$. Usamos una malla de paso $\max(1,\lfloor R e^{-\gamma z}\rfloor)$ para $\gamma>0$ fijo pequeño. Hay $O(1+z e^{\gamma z})$ sitios y se aplica (SitioExp) a tolerancia $\epsilon z H/2$. Si el paso es mayor que uno el costo de los intervalos restantes a la misma tolerancia es
$$
 C_{q,\epsilon}(1+z e^{\gamma z})z^{-q}e^{-q\gamma z/4}
$$
por Markov y el control de oscilaciones recién probado. Con $q>8$ y $\gamma$ pequeño queda una cota exponencial para ese máximo. Aplicando el resultado con $2^i z$ en lugar de $z$ y $\epsilon\le\min(1,\theta_0/2)$ queda (EntradaExp) por coronas.

### 5.3. Conclusión

Volvemos a §4.3 con $S=Jw$, $t\le S\le t^2$. Por (EntradaExp), $\mathbb P(E_x>dJH/8)\le Ce^{-c_{11}J}$. Por (Amplifica), y la probabilidad exponencial del fallo de acceso, lo mismo vale para $P_y^*$ a sitio fijo. En las dos aplicaciones se pueden reducir los umbrales a un múltiplo fijo más pequeño. Usando sus segundas normas de §4.3 y Cauchy–Schwarz, la contribución a la media de cada variable por encima del umbral cuesta $O(H J e^{-c_{12}J})$. Como en §4.3, para $P_y^*$ se hace primero el transporte al destino y se retiene a lo sumo una trayectoria por sitio. Por tanto
$$
 dJH\lambda(S)\le C J H/R+(dJH/4+\alpha)\lambda(S)
 +C JH e^{-c_{12}J}.
$$
Se absorbe la parte central. Tomando el múltiplo inferior de $w$ y usando monotonía se obtiene (DensidadExp) hasta $t^2$. A ese tiempo la exponencial es $o(1/R)$, lo que permite prolongar el resultado a todos los tiempos posteriores por monotonía.


## 6. Combinar con Monge y conservar el factor de densidad

En los mismos récords se obtiene
$$
\boxed{\displaystyle
 \lambda(S)\le \frac{C}{R}\left(1+H e^{-c_2S/t}\right)\qquad(S\ge t).}
\tag{MongeBK}
$$
El interés del factor $H/R$ es que a tiempos del orden de $t$ ya no se pierde el costo de contar los orígenes en el récord. El número $H$ del paréntesis sigue creciendo a ese orden de tiempos.

### 6.1. Dos conteos locales

Sea $l=\lfloor R\rfloor$. A duración $t$ tenemos en una ventana de $l$ destinos consecutivos
$$
 \|K_l(t)\|_q\le C_q H,\qquad
 \left\|\#\{x\in[1,l]: x\text{ tiene descendencia a tiempo }t\}\right\|_q\le C_q H
 \qquad (q\ge1).
\tag{DosConteos}
$$
Para la primera cota aplicamos [objetivo.md](objetivo.md) §22 (CobroMonge). Recordemos la verificación del costo en el récord. Para un destino fijo $y$, por [I] (TubBi) el origen dista de $y-ct$ más de $kR$ con probabilidad $\le C_m k^{-m}$ para cada $m$ fijo. Aquí sólo hace falta el control de los orígenes, anterior al argumento de subdivisión temporal de (TubBi). Se obtiene con la penalización por dos pendientes $r\pm H/R$ en (PuBi), el déficit del puente desde $y-\lfloor ct\rfloor$ y (EspBi) en coronas. Uniendo los fallos en los destinos extremos se encierran todos los orígenes por monotonía. Para $k$ diádico tomamos el rectángulo de [objetivo.md](objetivo.md) §22.2 con $R_s=R$, hasta el último $k\le H^{1/10}$. En sus esquinas se tiene desplazamiento $ct+O(kR)$. El ajuste de pendiente para que ese desplazamiento sea característico cuesta $O(kH/R)=O(H^{-2/5})$, dentro del margen del récord. Para cada esquina (PuBi) en la nueva pendiente y la vuelta al centrado en $r$ dan una norma de orden $2q$ del error en acceso a lo sumo $C_q(1+k^2)H$. Todos los pares del mayor rectángulo son accesibles salvo fallo de probabilidad exponencial por la cadena de acceso y unión polinómica. La diferencia de cuatro términos paga cada cambio de origen por integralidad, Monge y el desempate por menor origen. Se suma sobre el primer $k$ que encierra, como en §22.2 de la nota citada. El fallo de la última prueba se paga con la cota $l\le H^2$ y eligiendo $m$ suficientemente alto.

Para la segunda cota se toman todos los destinos $y$ con $y-\lfloor ct\rfloor$ en $[1-\lceil k R\rceil,l+\lceil kR\rceil]$. Con probabilidad $\ge1-C_m k^{-m}$, todos los descendientes de $[1,l]$ están en esa ventana. Basta que los destinos inmediatamente exteriores tengan orígenes estrictamente a la izquierda y a la derecha del intervalo de prueba respectivamente, lo que se verifica por el control de orígenes recién recordado. La norma de orden $2q$ del número de orígenes de la ventana de destinos cuesta $O_q((1+k)H)$ por recubrimiento y la primera cota. Sumando según la primera ventana diádica suficiente, con Hölder y $m$ grande, se obtiene la segunda cota.

Para $S\ge t$ los orígenes supervivientes en una ventana de entrada están incluidos en los que sobrevivieron hasta $t$. Los destinos elegidos en una ventana final tienen antepasados **distintos** al comenzar la última losa de duración $t$ pues provienen de orígenes distintos a tiempo cero. En particular por estacionariedad y (DosConteos), en las dos fronteras las cantidades de trayectorias seleccionadas en cada ventana de $l$ sitios cuestan $O_q(H)$, incluso si se seleccionó usando todo el intervalo.

### 6.2. Sumar los costos de frontera por ventanas

Tomamos $S=Jw$ como en §4.3, $t\le S\le t^2$. En una ventana de entrada $[x_0,x_0+l)$ el máximo de $E_x$ verifica
$$
 \mathbb P\left\{\max_{x_0\le x<x_0+l} E_x> z H\right\}\le C e^{-c_3 z}
 \qquad(z\ge1).
$$
En efecto al cambiar el ancla a $x_0$ en su definición basta sumar el máximo de las oscilaciones respecto a $x_0$ en esa ventana, $E_{x_0}$ y $\alpha l$. Se aplica (EntradaExp).

En una ventana de destinos $[y_0,y_0+l)$ se compara la altura terminal corregida con la del sitio fijo $y_0$ y ésta con la del puente desde $y_0-d_S$. Sea
$$
 O_{y_0}=\max_{y_0\le y<y_0+l}|h_y(S)-h_{y_0}(S)+r(y-y_0)|.
$$
El mismo cálculo que en §4.3 da para cada trayectoria seleccionada desde $x$ hasta $y$ en esa ventana
$$
 \sum_{\rm losas} U\ge -E_x-P_{y_0}^*-O_{y_0}-\alpha(l+1).
$$
Se ha usado que la suma de desvíos absolutos es al menos $|y_0-d_S-x|-l-1$. Por (EntradaExp) a tiempo $S$, y por §5.3 para la prueba fija en $y_0$, el costo $P_{y_0}^*+O_{y_0}$ excede $dJH/8$ con probabilidad $\le C e^{-c_4J}$. Además $\alpha(l+1)\le dJH/8$ para $J$ mayor que una constante fija.

Se conserva el transporte por origen de §4.3. Para los términos de error se cobra en cada ventana la cantidad de trayectorias seleccionadas por el costo común en el fallo de su prueba. Por Hölder con exponentes $2,4,4$ para el conteo, el costo y el indicador, su esperanza es a lo sumo
$$
 C H\cdot C JH\cdot C e^{-c_5J}.
$$
Se usan (DosConteos) y los momentos de §§4–5. Para realizar el transporte elegimos en cada frontera una partición independiente en ventanas de largo $l$ con fase uniforme antes de asignar los costos comunes. La ley conjunta es invariante por traslación. Para la entrada se promedian los cargos sobre los $l$ orígenes y para la salida se transporta antes de sumar sobre los $l$ destinos. En ambos casos el promedio por sitio es la esperanza en una ventana fija dividida por $l$.

Al absorber las contribuciones por debajo de $dJH/8$ obtenemos
$$
 (dJH/2)\lambda(S)\le C JH/R+C JH^2 e^{-c_5J}/R .
$$
Se obtiene (MongeBK) igual que en §5.3, usando (DosConteos) para los $J$ acotados. La iteración en una misma escala produce un costo de entrada exponencialmente pequeño en el número de losas. No se ha probado que a todas las escalas menores exista una ventana con el sesgo de (BKBloque) en su propia escala de altura.


## 7. Mejora de potencia en un futuro por un cuantil de la primera losa

**Teorema bajo (CU).** Volvemos a la hipótesis de presión disponible, sin suponer fallo. Tomamos $2\le p\le3$ con $\Delta_b\le C b^p$ en el compacto ampliado. Usamos las notaciones de [objetivo.md](objetivo.md) §§20–22, y
$$
 U=s^{1/p},\qquad R=\sqrt{sU},\qquad W=\sqrt{s/R}.
$$
Para $1\le L\le R+1$, $s\ge2$, en un solo futuro,
$$
\boxed{\displaystyle
 \mathbb E_r K_L(s)\le C\,\frac U W\,(\log s)^{9/4},
 \qquad
 Q_r(s)\le\lambda(s)\le C s^{-3(p-1)/(4p)}(\log s)^{9/4}.}
\tag{CuantilBK}
$$
Es una mejora de la cota de primera media de (DensidadMonge). No suponemos ni deducimos la potencia tres. La hipótesis de presión cuadrática y [G] (Pol) permiten tomar respectivamente $p=2$ y algún $p>2$. Con $p=3$ el exponente de esta primera media de supervivencia sería $1/2$, todavía con logaritmos. El segundo momento de la probabilidad de supervivencia condicional en la entrada no queda controlado a la potencia doble.

La primera losa será independiente de la partición de los destinos. En cada pieza las trayectorias de distintos orígenes tendrán certificados disjuntos para un mismo máximo a un costo de altura $w$. La cota elemental determinista sobre el número de esas trayectorias es $1+w$. Para mejorarla se usa un cuantil inferior con probabilidad comparable al inverso del número de trayectorias y un cambio de intensidad relativo a esa probabilidad.

### 7.1. Un máximo en una región determinista

Sea $u=s/2$. Fijemos un tubo determinista en $[0,u]$ con a lo sumo $C_0 D R$ filas en cada instante, de volumen $V\le C_0 s D R$. Usamos tubos en bandas alrededor de una recta y un número finito de filas. Tomamos $D=A\sqrt{\log s}$ con $A>0$ fijo y $s$ grande. Consideramos trayectorias que permanecen en el tubo toda la losa con alturas de entrada enteras y suplemento terminal entero, ambos deterministas, admitiendo excluir filas de entrada o destino. Sea $M$ el máximo del premio total, $-\infty$ sin acceso. Escribimos
$$
 w=\left\lfloor \frac{W}{\sqrt{D\log s}}\right\rfloor .
$$
Es un entero que crece al menos como una potencia positiva de $s$ porque $R\le s^{3/4}$. Para $F(z)=\mathbb P(M\le z)$ se tiene, para todo entero $z$,
$$
 F(z+w+1)\le C(F(z)+s^{-5}).
\tag{CuantilLosa}
$$

**Prueba.** Sea $\mathbb P_+$ la ley con intensidad $1+b$, $b=8w/s$, dentro del tubo. En la realización por adición de un Poisson independiente, el ganador antiguo cuando existe puede cobrar las marcas nuevas que ocurren en su fila actual sin cambiar de posición. La cantidad añadida tiene distribución condicional de Poisson con media $bu=4w$. Por tanto, incluso con la convención sin acceso,
$$
 \mathbb P_+(M\le z+w+1)\le F(z)+C e^{-c_1 w}.
$$
Para el retorno, con $a=\log s\ge2$, el cociente de verosimilitud respecto de $\mathbb P_+$ es $Z=e^{bV}(1+b)^{-N}$, siendo $N$ el número total de marcas del tubo. Se tiene
$$
 \frac1a\log \mathbb E_+ Z^a=
 \frac Va\left[ab+(1+b)^{1-a}-(1+b)\right]
 \le C V a b^2\le C' .
$$
Se usó Taylor en $b\ge0$ y $D R w^2\log s\le s$. Aplicar Hölder da la cota por $C(F(z)+s^{-5})^{1-1/a}$ porque $w\gg\log s$. Como la base es al menos $s^{-5}$, se obtiene (CuantilLosa).


Para los certificados permitimos que un camino omita marcas de su fila cuando no cambia de sitio. El máximo $M$ es el mismo porque siempre se pueden incorporar esas marcas. Sea $N_w$ la máxima cantidad de trayectorias con listas disjuntas de marcas certificadas y premios certificados al menos $M-w$, igual a cero sin acceso. Sólo se requiere que esas listas sean disjuntas. Así las nuevas marcas pueden omitirse simultáneamente incluso donde coinciden dos recorridos. Para $1\le k\le w+1$ se tiene
$$
 \mathbb P(N_w\ge k)\le C/k,\qquad
 \mathbb E[N_w\wedge(w+1)]\le C\log s .
\tag{CasiDisjuntos}
$$
En efecto para cada entero $z$, el evento creciente de que haya $k$ listas disjuntas con premios estrictamente mayores que $z$ tiene probabilidad a lo sumo $(1-F(z))^k$ por BK, con la aproximación por celdas de §4.2. Se permiten celdas con cortes también en los instantes en que cambian las filas admitidas del tubo. La entrada y el suplemento son fijos y la lista de una trayectoria certifica la cota inferior, pues agregar marcas nunca reduce el premio. Un certificado vacío sólo puede existir si $F(z)=0$, y en ese caso basta la cota uno. Por asociación de Poisson, al intersectar con $\{M\le z'\}$ se obtiene el mayorante $F(z')(1-F(z))^k$ para todo $z'$, puesto que este último evento es decreciente. Esto usa la desigualdad de Harris para las celdas independientes y el mismo límite.

En acceso pongamos $P_*=F(M-w-1)$, y fijemos $k\ge2$. Para $1/k\le p_*<1$ la probabilidad de acceso con $P_*\le p_*$ es a lo sumo $C p_*$ por (CuantilLosa) en el último entero $z$ con $F(z)\le p_*$. Si no hay ninguno el suceso es vacío. Con esto se paga $P_*\le1/k$. Para $p_*<P_*\le2p_*$ y $p_*=2^j/k<1$, tomamos el primer entero $z_0$ con $F(z_0)>p_*$. Si no hay primero se puede tomar un entero suficientemente negativo para que $F(z_0)>p_*$ y $z_0\le M-w-1$ en todo acceso, pues el premio tiene cota inferior determinista en acceso. En esta capa, $N_w\ge k$ implica $k$ listas disjuntas que superan $z_0$. Por la cota con Harris anterior y la restricción superior $P_*\le2p_*$ se paga $C p_* e^{-k p_*}$, omitiendo la restricción si $2p_*\ge1$. En efecto para intersectar usamos el suceso decreciente $M\le z+w+1$ con $z$ el último entero de la prueba para $2p_*$, que ya incluye la falta de acceso. Si no existe tal entero la capa es vacía. La suma da $C/k$ y la suma en $k$ prueba (CasiDisjuntos).


### 7.2. Restringir la primera mitad a un tubo

Ponemos $c=v'(r)$ y $Y=[1,L]\cap\mathbb Z$. Salvo probabilidad $O(s^{-4})$, las trayectorias elegidas hacia todos los destinos de $Y$ están, durante la primera mitad, en
$$
 \mathcal T=\{(i,v):0\le v\le u,\ |i+c(s-v)|\le 3D R\}
\tag{TuboCuantil}
$$
si $A$ es suficientemente grande en $D=A\sqrt{\log s}$. Por orden a tiempos intermedios basta controlar las trayectorias de los destinos extremos. Se prueba para cada uno en una malla temporal determinista de paso a lo sumo uno, con $O(s)$ puntos incluidos los extremos de la primera losa. Entre puntos alcanza la monotonía del camino, pues la recta de referencia se desplaza a lo sumo uno por paso.

Damos el control a un tiempo de la malla para justificar el costo logarítmico. Queda una duración $s_1\in[s/2,s]$ hasta el final. La posición de un óptimo hacia el destino $y$ en ese tiempo es un origen óptimo desde la altura en el corte, de ley ordinaria independiente de los relojes restantes. Para $m=\lfloor cs_1\rfloor$, el candidato desde $y-m$ tiene premio inclinado a $r$ al menos $s_1 v(r)-\epsilon D^2 U$ salvo error $Ce^{-c_4D^2}+Ce^{-c_5 s}$. En efecto se usa la prueba de (PuenteExp) con escala $w^{1/p}$ a toda duración $w\ge w_0$ para una constante fija $w_0$ grande, sin término auxiliar y sin récord. La primera media en las mitades sale de [F] (Pu) y (ParPu) en la elección de [multilineas.md](multilineas.md) §3, también válida para $p=2$. El paso diádico incluso con $H^+$ es exactamente el de §5.1 y se inicia por el costo determinista $C w$ en $[w_0,2w_0]$. La excepción de acceso en $s_1$ se incluye por separado.

Por las dos rectas de pendiente $r\pm b$, $b=\kappa D R/s$, el premio inclinado a $r$ desde cada $y-n$ es a lo sumo
$$
 s_1 v(r)+C\kappa^2D^2 U+\epsilon D^2 U-b|n-m|+b
$$
salvo error $Ce^{-c_4D^2}$ por [A] (Sand) a parámetro $1/U$ y (CU). Se fija $\kappa>0$ pequeño y luego $\epsilon$ mucho menor. Para $k=|n-m|\ge DR$ el déficit frente al candidato es entonces al menos $b k/2$. Basta tomar $n\le3s$ por el cono, con error exponencial. Para cada uno de esos $n$ la probabilidad de que el incremento corregido de entrada compense el déficit es a lo sumo $C e^{-c_6D^2}$ por [F] (EspP). En efecto con $\nu=2/(p+1)$ se tiene $R^\nu=U$, y
$$
 \min\{(bk/k^\nu)^{1/(1-\nu)},bk\}\ge c_7D^2
 \qquad(k\ge DR).
$$
Las uniones sólo cuestan factores polinómicos en $s$. Esto da (TuboCuantil).

### 7.3. Una partición que sólo mira la segunda mitad

Fijemos el intervalo $Z$ de posiciones del tubo al tiempo $u$ y escribamos $G(z,y)=H_{u,s}(z,y)$ para $z\in Z,y\in Y$. Hay acceso en todos esos pares salvo error exponencial por el cono y unión, pues sus desplazamientos son $cu+O(DR)$ y $DR=o(s)$. En ese éxito $\mathcal C$ formamos la diferencia rectangular de §22 de [objetivo.md](objetivo.md),
$$
 \mathcal R(Z;i,j)=G(z_-,i)+G(z_+,j)-G(z_-,j)-G(z_+,i)
 \quad (z_-=\min Z,\ z_+=\max Z,\ i\le j\text{ en }Y).
$$
Es no negativa, aditiva al subdividir y monótona al ampliar cualquiera de los dos intervalos. Además
$$
 \mathbb E[\mathbf1_{\mathcal C}\mathcal R(Z;1,L)]\le C D U .
\tag{EsquinasCuantil}
$$
Para cada esquina el desplazamiento $n$ satisface $|n-cu|\le C D R$. Centrándolo por $u g(n/u)$, su error en primera norma en acceso cuesta $C U$. Se escoge la pendiente $r'$ con $v'(r')=n/u$, a distancia $O(DR/s)$ de $r$. Se usa [F] (Pu) en la dirección exacta y la recta en $r'$ con [A] (Sand) para la cola superior. Para la contribución determinista se añade $rn$ a cada premio, lo que no cambia $\mathcal R$. La función $u g(n/u)+rn$ tiene derivada en $n$ de módulo $\le C D R/s$ en este rango, por dualidad y (CU). La variación entre $1,L$ para cada uno de los dos sitios iniciales está acotada por $C D R^2/s=C D U$. Esto da (EsquinasCuantil).

En $\mathcal C$ agrupamos los destinos por el entero $\lfloor \mathcal R(Z;1,y)/w\rfloor$. Se obtienen a lo sumo $1+\mathcal R(Z;1,L)/w$ intervalos no vacíos y en cada uno el costo rectangular de sus extremos es $\le w$. Todo esto se fija con los relojes de la segunda losa, sin usar los óptimos desde la entrada. Condicionamos en aquellos relojes y en $h(0)$, sin condicionar en el éxito del tubo de §7.2.


### 7.4. Casi máximos con una misma máscara

En un intervalo de la partición, sea $y_*$ su menor destino. En el éxito del tubo las trayectorias elegidas hacia ese intervalo pasan en $u$ por sitios de $Z$. Entonces su número de orígenes distintos en cero es a lo sumo $1+w$. En efecto, en la segunda losa se usa el perfil efectivo $h(u)$ como entrada. Por (CobroMonge) se tienen a lo sumo $1+w$ orígenes en $u$ porque el costo rectangular de la pieza es a lo sumo $w$. A su vez los caminos desde cada sitio intermedio tienen un único antepasado elegido en cero.

Para cada origen distinto en cero se toma un destino de la pieza que lo utiliza. Las trayectorias seleccionadas son disjuntas durante toda la primera losa, y en particular no comparten marcas. Hacia un destino $y$ de la pieza, el prefijo de la trayectoria elegida maximiza en el tubo la altura de entrada más el premio durante la primera losa más $G(z,y)$ en su sitio de corte $z$. Al sustituir el suplemento por $G(z,y_*)$ pierde a lo sumo $w$ con respecto al nuevo máximo. En efecto la oscilación sobre $z\in Z$ de $G(z,y)-G(z,y_*)$ es $\mathcal R(Z;y_*,y)\le w$. Por tanto, con el máximo en el tubo de la primera losa y el suplemento **común** $G(z,y_*)$, el número de orígenes en la pieza multiplicado por el indicador del éxito de (TuboCuantil) es a lo sumo $N_w\wedge(1+w)$.

En esta comparación el máximo con cada suplemento se calcula usando sólo relojes del tubo. Al promediar sobre la primera losa, (CasiDisjuntos) da $C\log s$ por pieza, uniformemente en los datos condicionados. Así, sumando las piezas y pagando las dos excepciones por $K_L\le L$,
$$
 \mathbb E K_L(s)
 \le C\log s\left(1+\frac{D U}{w}\right)+O(Ls^{-4})
 \le C'\,\frac U W\,(\log s)^{9/4}.
$$
La relación $\mathbb E K_L(s)=1+(L-1)\lambda(s)$ de [objetivo.md](objetivo.md) §22 da (CuantilBK) tomando $L=\lfloor R\rfloor+1$, pues $U/(WR)=(R/s)^{3/2}$. Los tiempos acotados se absorben en las constantes.



## 8. Dos futuros al promediar la distancia entre los orígenes

Mantenemos las hipótesis y la uniformidad de §7. Escribimos
$$
 \xi=\frac{p+1}{2p},\qquad a=\frac{3(p-1)}{4p},\qquad
 \gamma=\frac a\xi=\frac{3(p-1)}{2(p+1)} .
$$
Usamos una entrada ordinaria y futuros independientes condicionados en ella. Para todo intervalo determinista $I$ de $d\ge1$ sitios y todo $N>0$,
$$
 \mathbb P_r\!\left\{\sup_{s\ge d^{1/\xi}}
 \sum_{i\in I}q_i(h,s)> C_N d^{1-\gamma}\log^{11/4}(2d)\right\}
 \le C_N d^{-N}.
\tag{CondicionalBK}
$$
En particular, con $s_1\ge0$ y $s_2\ge d^{1/\xi}$,
$$
\boxed{\displaystyle
 \frac1d\sum_{i\in I}\mathbb E_r[q_0(h,s_1)q_i(h,s_2)]
 \le C_N \lambda(s_1)d^{-\gamma}\log^{11/4}(2d)+C_Nd^{-N}.}
\tag{DistanciaBK}
$$
El primer factor puede provenir de un suceso que use la entrada y un futuro independiente del segundo dado el perfil. Se reemplaza en ese caso $q_0$ por la probabilidad condicional del suceso y $\lambda(s_1)$ por la probabilidad sin condicionar. En particular para $s_1=s_2=s\ge2$ y $d=\lfloor s^\xi\rfloor$, el miembro izquierdo de (DistanciaBK) es a lo sumo
$$
 C s^{-2a}\log^5(2s).
$$
El exponente $2a$ es el de (DosArboles). Esta cota es sobre un promedio de orígenes y no implica la cota puntual de aquella proposición.

**Prueba.** Basta estimar la suma en (CondicionalBK) a tiempo $s=d^{1/\xi}$ por monotonía. Tras una traslación usamos $I=[1,d]\cap\mathbb Z$. Para $d$ grande ponemos $U,R,W$ como en §7, de modo que $R=d$, y $D=A_N\sqrt{\log s}$ con $A_N$ suficientemente grande. Sea $Y$ el intervalo de destinos con $|y-cs|\le 4 D R$. Pedimos los dos controles siguientes en el experimento de una entrada ordinaria y un futuro.

1. Todos los descendientes en $s$ de los orígenes de $I$ están en $Y$.
2. Los óptimos elegidos hacia $Y$ se mantienen en $|i-cv|\le 8 D R$ a tiempos $0\le v\le s/2$.

Para 1 basta que los destinos inmediatamente exteriores a $Y$ tengan orígenes a izquierda y a derecha de $I$, respectivamente. Para 2 se controlan los destinos extremos de $Y$. En cada uno de esos cuatro destinos deterministas se aplica §7.2 en torno a su propia recta característica. El error es $O_N(s^{-2N-10})$ al ajustar $A_N$, ya que las uniones son polinómicas y las colas son exponenciales en $D^2$. Esto es una cota **sin condicionar**. Luego salvo un conjunto de entradas de probabilidad $\le C_N s^{-N-5}$, el error condicional dada $h$ es $\le s^{-N-5}$ por Markov.

En el acierto se mayoran los supervivientes en $I$ por el número de orígenes distintos elegidos hacia $Y$. Se aplica §7.3 en la segunda mitad tomando $Z$ como la sección en $s/2$ del tubo de 2. Tanto $Y$ como $Z$ tienen ahora largo $O(DR)$. La diferencia rectangular de todo $Z\times Y$ en el acierto de acceso cuesta $C D^2 U$ en primera media. En efecto en (EsquinasCuantil) la derivada sigue acotada por $C DR/s$ y la longitud del intervalo de destino es ahora $O(DR)$. La falta de acceso cuesta exponencialmente poco y es independiente de la entrada.

Las piezas construidas con esa diferencia rectangular y $w$ de §7.1 se fijan con la segunda mitad. Según §7.4 el número de orígenes por pieza multiplicado por la indicadora de 2 se acota por $N_w\wedge(1+w)$ para el suplemento al primer destino de aquella pieza. La esperanza de este mayorante sobre los relojes de la primera mitad es $\le C\log s$ para **toda** entrada fijada, por (CasiDisjuntos), sin condicionar en los aciertos. Por tanto para cada entrada fuera del conjunto excepcional
$$
 \sum_{i\in I}q_i(h,s)
 \le C \log s\,(1+D^2 U/w)+ O_N(d s^{-N-5}+d e^{-c_0 s})
 \le C_N (U/W)\log^{11/4}s .
$$
Como $U/W=s^{\xi-a}=d^{1-\gamma}$ y $s\ge d$, se obtiene (CondicionalBK), ajustando la constante para $d$ acotado. La pérdida logarítmica adicional frente a §7 proviene del costo de incluir todos los destinos potenciales de $I$. Multiplicando por $q_0(h,s_1)$, dividiendo por $d$ y promediando sobre la entrada se obtiene (DistanciaBK), pues cada probabilidad condicional es a lo sumo uno. La última cota usa (CuantilBK) con $N$ suficientemente alto.

**Por qué la escala de la diagonal no se obtiene promediando.** Ya en campos estacionarios de probabilidades condicionales sobre $\mathbb Z$, sin ninguna dinámica de alturas, puede haber exactamente la ganancia de potencia anterior para el promedio y ninguna ganancia para el mismo sitio. Por ejemplo, fijamos un horizonte $s$ grande, $l=\lceil s^a\rceil$, y una fase $J$ uniforme módulo $l$ común a ambos experimentos. Dada $J$, en cada futuro declaramos activo con probabilidad $1/2$ cada sitio congruente con $J$ e inactivo el resto, usando variables independientes. Entonces la primera media vale $1/(2l)$, y el segundo momento en el sitio fijo vale $1/(4l)$. En cualquier intervalo de largo $1\le d\le s^\xi$ la suma de las probabilidades condicionales queda acotada por $(1+d/l)/2\le d^{1-\gamma}$ determinísticamente, incluso sin logaritmos. Las cotas espaciales de (DistanciaBK) valen por la misma cuenta. Este ejemplo aislado no modela los árboles de OSBD. Muestra que para estimar $Q_r(s)$ hace falta usar cómo influye la entrada en la posición fina de los supervivientes o una restricción adicional sobre los árboles.

