# Sincronización del anillo en una escala de fallo

**13 de diciembre de 2026. Resultado parcial bajo (CU).** Si falla una potencia $p\in(2,3]$ de la presión, existen anillos en que una losa de duración $o(P^{2p/(p+1)})$ borra toda dependencia de los gradientes respecto de la entrada con probabilidad separada de cero. La misma losa sirve simultáneamente para un intervalo de pendientes. Se deduce una condición equivalente con dos destinos fijos en **un único futuro**, desde una recta determinista. En §§12–13 se obtiene además una condición estática con dos orientaciones independientes. Si falla la potencia tres, en un intervalo de mucho más que $\sqrt P$ masas enteras hay probabilidad separada de cero de que todas las masas tengan el mismo ganador único del máximo directo más máscara. La cota inferior crítica para la duración de la sincronización y la exclusión independiente de ese evento siguen abiertas.

## 1. Operador de una losa y enunciado

En un anillo de $P$ sitios con relojes independientes de tasa uno consideramos la altura de torsión $-Pr$, corregida como $h_i+ri$. Un camino en una losa de duración $S$ puede permanecer en su fila, cobrando las marcas de ésta, o avanzar al vecino derecho en una marca del destino. Sean $G(\gamma)$ su premio y $n(\gamma)$ su desplazamiento en el levantamiento. El premio corregido es $G(\gamma)+r n(\gamma)$. Escribimos
$$
 K^r_S(x,y)=\max_{\gamma:x\to y}\big(G(\gamma)+r n(\gamma)\big),
 \qquad W_S(r)=\max_{x,y}K^r_S(x,y),
$$
con **residuos** como extremos y valor $-\infty$ en falta de acceso. Al actuar sobre la entrada corregida $a_x$, la salida corregida es $\max_x(a_x+K^r_S(x,y))$. Los pesos corregidos se suman al concatenar caminos incluso al pasar de un representante a otro. Cuando una matriz tiene todas sus entradas finitas y
$$
 K(x,y)=A_x+B_y
$$
decimos que tiene rango uno en el álgebra del máximo y la suma. Esto equivale a la igualdad de las dos sumas diagonales en cada submatriz $2\times2$, por resta respecto de una fila y columna de referencia. La acción directa y la traspuesta determinan entonces las respectivas salidas salvo constantes, independientemente de la entrada no idénticamente $-\infty$. La propiedad persiste al prolongar la losa en cualquiera de sus dos extremos porque en cada nueva losa hay caminos verticales en todos los sitios.

Suponemos (CU) en un intervalo abierto y fallo de $\Delta_b(r)=O(b^p)$ en algún compacto interior, con la convención de uniformidad local. Usamos la selección de [multilineas.md](multilineas.md) §2 y [cruces.md](cruces.md) §2. Sus pendientes $\rho$ están en un compacto interior ampliado. En sus escalas
$$
 H\to\infty,\qquad c_0 H^{p_0}\le t=H^p/m,\qquad m\to\infty,\qquad
 2<p_-<p_0<p,\qquad R=\sqrt{tH},\qquad c=v'(\rho).
$$
Elegimos $A$ suficientemente grande **fijo** y tomamos $P$ entero con $P/R\to A$, que puede elegirse par.

**Teorema.** Existen constantes $C_A,\delta_A,\epsilon_A>0$ y un evento de los relojes de duración $S=C_A t$ con probabilidad al menos $\epsilon_A$ en cada récord suficientemente avanzado, tales que para todo
$$
 |r-\rho|\le \delta_A H/P
\tag{VentanaSinc}
$$
se cumplen simultáneamente las propiedades siguientes.

1. La matriz $K_S^r$ tiene rango uno.
2. Cualquier par de caminos maximizadores entre sus propios extremos en residuos, incluso a dos pendientes distintas de la ventana, tiene una marca cobrada en común en el anillo.
3. En cada pendiente, para cualquier entrada, al elegir en cada marca una rama maximizadora de modo compatible con el período, todos los destinos tienen el mismo origen módulo $P$. Vale para cualquiera de las dos reglas de desempate de [objetivo.md](objetivo.md) §20.

La prueba del rango uno para todas las entradas utiliza una selección del umbral de premio en §4. En §3 se da un argumento corto para la coalescencia a entrada fija. En §5 se precisan las consecuencias para las etiquetas.

## 2. Insumos y comparación por ocurrencia disjunta

Por (PuenteAlto) de [multilineas.md](multilineas.md) §24.3 hay $\tau,z,\pi>0$ fijos y un desplazamiento entero $n=\tau tc+O(R)$ tales que en tiempo $\tau t$ se conecta un origen dado con su trasladado en $n$ con premio corregido a $\rho$ al menos $\tau t v(\rho)+z H$ con probabilidad $\ge\pi$. Aquí se usa el confinamiento del puente alto en una banda de radio fijo por $R$, trasladable al anillo por la elección de $A$. Distintos levantamientos de un residuo utilizan intervalos temporales disjuntos al restringir a esa banda. Concatenando en $J$ losas independientes desde cualquier origen dado, con $T=J\tau t$, se obtiene
$$
 \mathbb P\{\text{hay camino desde ese origen con premio a }\rho
              \ \ge Tv(\rho)+zJH\}\ge\pi^J .
\tag{AltoSinc}
$$
El entero $J$ se escogerá grande y fijo antes de avanzar en el récord.

La cota superior es (TodoAnillo) de [objetivo.md](objetivo.md) §18.3. Para $w/t\ge1$ fijo, $B_w=H(w/t)^{1/p_-}$, $R_w=\sqrt{w B_w}$, vale
$$
 \mathbb P(W_w(r)-wv(r)>b B_w)
 \le C(1+P/R_w)e^{-b},\qquad b\ge0 ,
\tag{MaxSinc}
$$
en particular para $r=\rho,\rho\pm H/P$. La constante no aumenta al elegir el múltiplo $w/t$ grande y fijo y luego avanzar lo suficiente. Es el uso de (R) a parámetros menores que $1/H$ en [cruces.md](cruces.md) §2. La cota superior no exige $P\ge K R_w$. En (MaxSinc) se usa el máximo de la recta por destino, (Clon) para su excedencia y (VenN) en ventanas del ancho indicado. La variable $W_w$ sólo agrega el máximo sobre esas ventanas.

En una losa de preparación o salida de duración $2t$ podemos exigir, con probabilidad $\ge 7/8$,
$$
 |K_{2t}^\rho(x,y)-2t v(\rho)|\le B H\qquad\text{para todos los residuos }x,y,
\tag{BordesSinc}
$$
con $B=B(A)$ fijo independiente de $J$. Para la cota inferior conectamos todos los orígenes a un sitio fijo al tiempo $t$, y éste a todos los destinos al tiempo $2t$. Damos el uso exacto de los puentes simultáneos. En cada mitad, los extremos variables se toman en una ventana de radio $P+2=O_A(R)$ centrada a desplazamiento característico desde el fijo en la orientación correspondiente. Se usa el árbol de [cruces.md](cruces.md) §3, con tiempo $t$, ancho permitido por $P\ge K R$, y desplazamientos positivos al leer los caminos en sentido directo. Para construir desde un destino fijo hacia varios orígenes se coloca la primera arista en la mitad final de la losa y se ramifica hacia atrás, manteniendo cada puente directo entre los dos nodos deterministas. En ambos sentidos a duración $u=t2^{-j}$ hay $O(2^j)$ enlaces con error de desplazamiento $O_A(2^{-j}R+1)=O_A(R_u)$, donde hasta $t$ se usa $B_u=\min(\sqrt u,H(u/t)^{1/p})$, $R_u=\sqrt{u B_u}$. Por (Ban) y la ampliación de tolerancia mediante ajuste de pendiente de [cruces.md](cruces.md) §2, el máximo de los costos de esos enlaces tiene norma de orden $q>p$ acotada por $C_{A,q} 2^{j/q}B_u$. Se suma usando $B_u\le H 2^{-j/p}$. Al quedar una duración entre $t^{1/4}$ y $2t^{1/4}$ la cadena más rápida permite llegar a cada extremo salvo error exponencial en $t^{1/4}$, pues $c$ está en un compacto de $(0,1)$ y el ancho residual es $o(t^{1/4})$. El costo final es $O(t^{1/4})$. Las faltas de acceso en las aristas suman $o(1)$ tomando en (Ban) un orden suficientemente alto. Así se aplica Markov al déficit simultáneo. Para la parte superior se usa (MaxSinc).

La desigualdad de van den Berg y Kesten se usa como en [D] §1.2 (BK). Dados dos eventos de existencia de caminos que superan sendos umbrales, permitiendo primas iniciales deterministas sobre los residuos, la probabilidad de que haya certificados de ambos con **listas disjuntas de marcas cobradas** es a lo sumo el producto de las dos probabilidades. Cada camino ya es un certificado, puesto que agregar marcas permite mantener el trayecto sin disminuir el premio. El conteo de avances no cambia al agregar cobros de permanencia. En el anillo se discretiza el tiempo por fila en celdas independientes de Bernoulli y se fija un orden determinista para los empates. Casi seguramente al refinar se conserva la palabra completa de las marcas en la losa, con sus relaciones de disjunción. Se aplica (BK) antes de pasar al límite. Las copias de una marca en el levantamiento cuentan siempre como una sola marca. Dos caminos que no se encuentran en residuos tampoco cobran una misma marca, porque ambos estarían en su fila justo después.

## 3. Coalescencia de antepasados para una entrada dada

Fijemos en la pendiente $\rho$ cualquier entrada corregida $a$ con $\max a=0$, permitiendo $-\infty$ salvo en al menos una coordenada. En la primera losa de duración $T$ sean
$$
 E(a)=\{\max_{x,y}(a_x+K^\rho_T(x,y))\ge Tv(\rho)+zJH\},\qquad
 F=\{W_T(\rho)\ge Tv(\rho)+zJH/2\}.
$$
Por (AltoSinc) desde un máximo de la entrada se tiene $\mathbb P(E(a))\ge\pi^J$. Por (MaxSinc) se elige $J$ grande de modo que $\mathbb P(F)\le1/4$ y $2B\le zJ/2$. Condicionalmente en $E(a)$, la probabilidad de certificados disjuntos de $E(a)$ y $F$ es $\le1/4$. En una losa posterior de duración $2t$ exigimos (BordesSinc), independiente.

En el éxito elijamos un destino ganador de la primera losa y su trayectoria por los antepasados compatibles. En la losa completa, en cada destino el premio corregido con entrada es al menos $(T+2t)v(\rho)+(zJ-B)H$ por prolongación de ese ganador. Cualquier trayectoria seleccionada hacia ese destino logra en la primera losa con la entrada al menos $T v(\rho)+(zJ-2B)H$. Sin la entrada certifica $F$, porque $a\le0$. Si su origen difiriera del del ganador elegido, los dos trayectos de la primera losa no se encontrarían, por compatibilidad de los antepasados. Quedarían entonces dos certificados disjuntos, excluidos en el éxito. La probabilidad de coalescencia de todos los antepasados es así al menos $\pi^J/2$ uniformemente en $a$. Este argumento por sí solo fija primero la entrada, y el evento de éxito puede depender de ella.

## 4. Un evento para todas las entradas y pendientes

La losa consta ahora de preparación, centro y salida con duraciones $2t,T,2t$. En cada borde se exige (BordesSinc). En el centro ponemos
$$
 q(b)=\mathbb P\{W_T(\rho)\ge T v(\rho)+b H\},\qquad L=4B+1.
$$
Por (MaxSinc) existe $b_0=C'_A J^{1/p_-}$ con $q(b_0)\le1/4$ para $J$ grande. Por (AltoSinc) se tiene $q(zJ)\ge\pi^J$. Para $J$ grande existe $a$ en la malla $b_0+lL$, $1\le l\le\lfloor(zJ-b_0)/L\rfloor$, tal que
$$
 q(a-L)^2\le q(a)/2 .
\tag{ElegirSinc}
$$
En efecto, si fallara en toda la malla, tendríamos $2q(b_0+lL)<(2q(b_0))^{2^l}$ en ella. En el último índice, de orden $J$ para $A$ fijo, esto contradice $q(b_0+lL)\ge\pi^J$. Se fija $J$ suficientemente grande según las constantes. El umbral de la malla puede depender del índice del récord, y se elige a partir de la ley antes de observar los relojes.

Pedimos en el centro que el máximo alcance el umbral $a$, pero no existan dos trayectorias con listas disjuntas que alcancen ambas el umbral $a-L$. Por (BK) y (ElegirSinc) la probabilidad es al menos $\pi^J/2$. Por independencia de los bordes, el costo conjunto conserva probabilidad $\ge\pi^J/4$.

Queda asegurar que **todos** los óptimos del problema completo, incluso en pendientes próximas, alcancen en el centro ese segundo umbral a $\rho$. Sea $S=4t+T$, $d=H/P$ y
$$
 Z(\gamma)=G(\gamma)+\rho n(\gamma)-S v(\rho),\qquad
 x(\gamma)=n(\gamma)-c S
$$
para los caminos completos. Se exige además
$$
 Z(\gamma)\le M H-d|x(\gamma)|\qquad\text{para todo }\gamma .
\tag{ConoSinc}
$$
Se logra con probabilidad de fallo $\le\pi^J/8$ para $M=M(A,J)$ fijo suficientemente grande. Basta (MaxSinc) en $\rho\pm d$ por (CU) y $S d^2=O_{A,J}(H)$. Se quita el fallo en probabilidad absoluta. Las constantes que siguen se fijan con ese $M$, y el éxito total tiene probabilidad al menos $\pi^J/8$.

Para cada par de extremos podemos prolongar en los dos sentidos un ganador alto del centro, obteniendo un testigo $\gamma_0$ con $Z(\gamma_0)\ge(a-2B)H$. Por (ConoSinc), $d|x(\gamma_0)|\le(M+2B)H$. Si $|\beta|\le\delta d$, $\delta<1/2$, y $\gamma$ es óptimo entre esos extremos para $r=\rho+\beta$, entonces
$$
 M H-(1-\delta)d|x(\gamma)|
 \ge Z(\gamma)+\beta x(\gamma)
 \ge [a-2B-\delta(M+2B)]H .
$$
En particular $d|x(\gamma)|\le3(M+2B)H$. Elegimos $\delta=\delta_A$ tan pequeño que $4\delta(M+2B)\le1$. Resulta $Z(\gamma)\ge(a-2B-1)H$. Al retirar la preparación y la salida pagando sus respectivos máximos en (BordesSinc), el tramo central alcanza $T v(\rho)+(a-L)H$ a pendiente $\rho$.

Ahora cualquier par de estos óptimos tiene una marca cobrada en común en el centro. Para una misma pendiente y cuatro residuos $x,x',y,y'$ tomamos óptimos de $x$ a $y$ y de $x'$ a $y'$. Intercambiando las colas al encuentro se obtiene
$$
 K_S^r(x,y)+K_S^r(x',y')\le K_S^r(x,y')+K_S^r(x',y).
$$
Los desplazamientos totales sumados se conservan, incluso si hubo que trasladar las colas por períodos opuestos. La desigualdad inversa se obtiene del otro par de óptimos por el mismo argumento. Todas las conexiones existen por los testigos, de modo que se tiene rango uno. Además cada trayectoria seleccionada desde una entrada arbitraria es óptima entre sus propios extremos, y dos trayectorias con distintos orígenes módulo el período no pueden encontrarse por compatibilidad. Esto demuestra el teorema con $C_A=4+J\tau$. Los eventos utilizados consultan únicamente los relojes de la losa, no los auxiliares de las pruebas de puentes.

## 5. Tiempo de sincronización y etiquetas

Para una pendiente fija sea $\mathcal S_P(r)$ el primer tiempo desde cero en que la matriz tiene rango uno. Se alcanza en una época de marca si se alcanza en tiempo finito. En el régimen de §1,
$$
 \mathbb P\left(\sup_{r\text{ en }(\mathrm{VentanaSinc})}\mathcal S_P(r)>l C_A t\right)
 \le (1-\epsilon_A)^l,\qquad l\in\mathbb N .
\tag{ColaSinc}
$$
En efecto probamos los bloques disjuntos consecutivos hasta el primero exitoso. La condición simultánea es medible por continuidad en la pendiente donde hay acceso, pues en un horizonte finito hay un número finito de marcas. Para antepasados de cada perfil dado, en un bloque exitoso todos los destinos comparten un único origen al comienzo del bloque y por tanto al comienzo de la historia completa. La propiedad persiste hacia el futuro. También se sincronizan en gradientes todas las máscaras de entrada por la traspuesta, leyendo las marcas del bloque en orden inverso.

Para **masas enteras consecutivas** $j,j+1$ con ambas pendientes en la ventana, se puede añadir una unidad de gradiente en cualquier sitio inicial de un perfil de masa $j$. Si $F$ es su sitio, éste avanza en una marca de su posición con $\chi_F=\mathbf1_{\{\eta_F\ge0\}}$ en el perfil inferior, por la identidad local de [etiqueta_marcador.md](etiqueta_marcador.md) §1. Al salir del bloque exitoso los dos vectores de gradientes quedan determinados por los relojes del bloque y sus respectivas masas. Su diferencia no negativa suma uno. Por tanto la posición de la unidad **módulo $P$** queda determinada por esos mismos datos, simultáneamente para todas las elecciones de perfil inferior entero y posición de entrada. Esto sincroniza a la vez cada una de las etiquetas definidas por dos masas consecutivas de la ventana, también si se usa una cadena ordenada entera de todas las masas. La versión de eliminación de una unidad se lee con la desigualdad estricta en el perfil superior.

No se afirma que etiquetas de clases diferentes salgan juntas. Para dos extremos a distancia $G>1$ también quedan determinadas las multiplicidades de discrepancias en todos los sitios. Si se numeran físicamente las $G$ unidades en orden cíclico, las multiplicidades por sí solas no especifican la fase de esa numeración. Tampoco se ha fijado un representante en la recta levantada ni un número de vueltas independiente de la posición inicial.

## 6. Un criterio con dos destinos desde la recta

Tomamos $P$ par, $k\in\mathbb Z$, $r=k/P$ y la entrada determinista $h_x(0)=-rx$. Puede tener alturas no enteras, y la forma corregida es cero. En un mismo futuro directo escribimos $\mathcal A_y(s)$ para el origen seleccionado del destino $y$ en residuos. Sirve cualquiera de las dos reglas de desempate por las ramas de la actualización. Para $2<p\le3$ y $\xi=(p+1)/(2p)$ son equivalentes bajo (CU), localmente en la pendiente,

* $\Delta_b(r)=O(b^p)$.
* Para todo $s=o(P^{1/\xi})$, $\mathbb P(\mathcal S_P(r)\le s)\to0$.
* Para todo $s=o(P^{1/\xi})$,
$$
 \boxed{\displaystyle \mathbb P\{\mathcal A_0(s)=\mathcal A_{P/2}(s)\}\longrightarrow0 .}
\tag{Opuestos}
$$

En las dos últimas condiciones basta exigir un límite superior estrictamente menor que uno en toda sucesión de la ventana $P^{4/3}=o(s)$, $s=o(P^{1/\xi})$. Es suficiente también que en cada compacto interior exista $\delta>0$ con $\mathbb P(\mathcal S_P(r)>\delta P^{1/\xi})\ge1/2$ para todos los períodos pares suficientemente grandes y masas admisibles. La potencia obtenida se exige en todas las pendientes reales de cada compacto.

**Necesidad.** Bajo la potencia $p$ en una ampliación compacta, a un destino determinista y desde la recta, con probabilidad tendiente a uno todos los desplazamientos óptimos están en
$$
 |n-s v'(r)|<P/8 \qquad\text{si }s=o(P^{1/\xi}).
$$
Si $s$ queda acotado basta el cono de acceso hacia atrás. Si $s\to\infty$, ponemos $U=s^{1/p}$, $B=s^\xi$, $d=U/B$. Tenemos $B=o(P)$. Por (Ban) en la versión de potencia de [multilineas.md](multilineas.md) §3, desde el origen a desplazamiento $\lfloor sv'(r)\rfloor$ hay una conexión de premio inclinado al menos $s v(r)-O_{\mathbb P}(U)$, con probabilidad de acceso tendiente a uno. Para el mayorante de todos los caminos hacia ese destino se comparan las dos pendientes $r\pm d$. Por (Clon) para la excedencia del máximo desde la recta y [A] (Sand), en cada una de ellas el exceso sobre el tiempo por la velocidad es $O_{\mathbb P}(U)$, porque $s\Delta_{1/U}(r\pm d)\le C$. Por (CU) todo camino hacia el destino tiene entonces premio inclinado a $r$ a lo sumo
$$
 s v(r)+O_{\mathbb P}(U)-d|n-s v'(r)| .
$$
Así todos los desplazamientos óptimos están a distancia $O_{\mathbb P}(B)$ de la característica, lo que prueba lo pedido. Para los dos destinos opuestos, los conjuntos de orígenes óptimos son disjuntos con probabilidad tendiente a uno. Si la matriz tuviera rango uno, tendrían exactamente el mismo conjunto de orígenes óptimos desde la recta. Esto prueba ambas necesidades, sin usar que rango uno implique una regla particular de desempate. Para la versión con $\delta$ fijo se elige primero un múltiplo grande de $B$ dando probabilidad de error menor que $1/4$ para cada destino, y luego $\delta$ pequeño para que ese múltiplo de $B$ sea menor que $P/8$ y se cumpla el ancho de (Ban).

**Suficiencia de cada condición.** En el fallo tomamos los períodos de §1 y $k$ el entero más cercano a $P\rho$. La pendiente queda en (VentanaSinc) para los índices grandes pues $H\to\infty$. Allí
$$
 \frac{t}{P^{4/3}}\asymp_A(t/H^2)^{1/3}\to\infty,\qquad
 \frac{t}{P^{1/\xi}}\asymp_A (t/H^p)^{1/(p+1)}\to0 .
$$
Eligiendo $l\to\infty$ suficientemente despacio, $s=l C_A t$ sigue en esa ventana. Con probabilidad tendiente a uno algún bloque tuvo éxito, de modo que ya hubo rango uno y los dos orígenes seleccionados coinciden. Esto contradice cualquiera de las condiciones, incluida la de mediana por persistencia del rango uno. Queda probada la equivalencia. Para $p=3$, [I] (Vacio) da el regreso a (Objetivo) con $\gamma=2$ como en [objetivo.md](objetivo.md) §18.6.

## 7. Variación de las posiciones al recorrer las masas

En la misma sucesión de fallo, consideremos una cadena ordenada estacionaria de gradientes enteros de todas las masas desde $a$ hasta $b+1$, en la ventana (VentanaSinc), con $a<b$. Los índices $a,b$ pueden variar en la sucesión. Las diferencias entre masas $j,j+1$ son unitarias y su ubicación se denota por $F_j$ para $a\le j\le b$. Todos los procesos usan los mismos relojes. Las afirmaciones son para la ley ordinaria de esta cadena. Para $a\le j<b$ ponemos
$$
 E_j=[F_{j+1}-F_j]_P,\qquad I_j=[F_j,F_{j+1})_{\rm ciclo}
$$
con residuos en $\{0,\ldots,P-1\}$ y arco orientado a la derecha de longitud $E_j$, vacío si ambas etiquetas coinciden.

Sea $U_j^\sigma$ la ley condicional del marcador de [marcadores.md](marcadores.md) §1 en el directo **intermedio** de masa $j+1$ con máscara independiente de torsión $j+1+\sigma$, $\sigma=\pm1$. La probabilidad de $I_j$ integra la máscara dados los directos y el arco. Para cada $q\in[1,\infty)$ hay una constante uniforme en la cadena tal que
$$
 \boxed{\displaystyle
 \left\|\sum_{j=a}^{b-1}
 \left(\frac{E_j}{P}+ U_j^+(I_j)+U_j^-(I_j)\right)\right\|_q\le C_{A,q}.}
\tag{VariacionSinc}
$$
En particular cuando $b-a\asymp H$, la distancia orientada media por par de etiquetas es $O_A(P/H)$. Esto permite grandes saltos individuales. No se exige que las etiquetas que recorren una vez la lista de masas recorran una vuelta exacta del anillo.

### 7.1. Desplazamiento de cortes en un bloque

Sea $S=C_A t$ la duración del bloque de §4. En una masa $j$ de la ventana con entrada ordinaria, sea $X$ un corte arbitrario que avanza según $\chi^+=\mathbf1_{\{\eta_X^j\ge0\}}$ cuando se actualiza su sitio. Se levanta a la recta sin reducir sus avances. Uniformemente en el corte,
$$
 \|X(S)-X(0)-c S\|_q\le C_{A,q}P,\qquad c=v'(\rho).
\tag{DesplazarSinc}
$$
La misma cota vale con $\chi^-=\mathbf1_{\{\eta_X^j>0\}}$. Para verificarlo sea $r=j/P$. La oscilación corregida de la entrada cuesta $O_{A,q}(H)$ por (Rango) de [cruces.md](cruces.md) §3, con las perturbaciones admitidas en su §2, o por la prueba de (EscalaAnillo) de [objetivo.md](objetivo.md) §18.3 a orden $q$. El exceso del máximo de todos los premios sobre $S v(r')$ tiene parte positiva de norma $O_{A,q}(H)$ en $r'=r\pm H/P$ por (MaxSinc), con el mismo margen de pendientes. El déficit de los premios desde la recta hacia todos los destinos simultáneamente cuesta $O_{A,q}(H)$ en la pendiente $r$. En efecto se puede dividir $S$ en una cantidad fija de tramos comparables a $t$ y suficientemente cortos para (Ban), aplicando los árboles de §2 en cada uno y concatenando los minorantes hacia todos los destinos. En el fallo de acceso, de probabilidad menor que cualquier potencia inversa de $t$, se usa la trayectoria vertical desde la recta. Por comparación de los óptimos en las pendientes $r\pm H/P$, como en §6 y usando $S(H/P)^2=O_A(H)$, el máximo de $|n-Sv'(r)|$ en todos los óptimos desde la entrada tiene norma $O_{A,q}(P)$. Se puede reemplazar $v'(r)$ por $c$ por (CU). Como los destinos $X(S)-1,X(S)$ tienen orígenes respectivamente menores que $X(0)$ y mayores o iguales que $X(0)$, esto implica (DesplazarSinc). El argumento no pierde un factor por elegir la ubicación del corte.

Para cada $j$, $F_j$ se mueve con $\chi^+$ en el directo inferior de masa $j$ o equivalentemente con $\chi^-$ en el de masa $j+1$. Si se lanzan cortes con la misma regla en varias masas desde posiciones ordenadas en la recta, se mantiene el orden. En una coincidencia lo asegura el orden de gradientes y en posiciones diferentes basta que los avances sean unitarios. En particular, para posiciones iguales al inicio, las de las masas crecientes quedan en orden creciente amplio.

### 7.2. La suma de distancias

Trabajamos con la cadena estacionaria hasta el instante cero y probamos hacia atrás los bloques de longitud $S$. Sea $N$ el primer índice exitoso, de modo que $( -NS,-(N-1)S]$ cumple §4 y $\mathbb P(N>l)\le(1-\epsilon_A)^l$. Para cada entero $l\ge1$ y cada $a\le j\le b$ lanzamos un corte virtual $X_j^{(l)}$ a tiempo $-lS$ en la posición cero, usando $\chi^+$ en la masa $j$. En el suceso $N=l$, al finalizar el primer bloque las posiciones de los cortes virtuales coinciden en residuos con las etiquetas auténticas por §5. Se preserva esa coincidencia hasta cero. Como los levantamientos de los cortes virtuales están en orden,
$$
 \sum_{j=a}^{b-1} E_j(0)
 \le X_b^{(l)}(0)-X_a^{(l)}(0)\quad\text{en }N=l.
$$
En la ley sin condicionar, por (DesplazarSinc) y la desigualdad triangular sobre los $l$ bloques, el lado derecho tiene norma de orden $2q$ a lo sumo $C_{A,q} l P$. Los términos $c l S$ se cancelan. Al multiplicar por $\mathbf1_{\{N=l\}}$, usar Hölder y sumar las normas de orden $q$, se obtiene la primera cota en (VariacionSinc). No se ha usado la ley ordinaria dentro de un bloque condicionado por el éxito.

### 7.3. Cuenta de vueltas y masas de los arcos

Para cada par vecino fijemos levantamientos al inicio de un tramo de modo que $X=F_j$, $Y=F_{j+1}$ satisfagan $0\le Y-X<P$. En el directo de masa $j+1$, $X$ usa $\chi^-$ e $Y$ usa $\chi^+$. Por ello $Y(s)-X(s)$ no puede cruzar ningún múltiplo de $P$ hacia abajo. Se tiene
$$
 Y(s)-X(s)=E_j(s)+P N_j(s)
$$
donde $N_j(s)$ cuenta las vueltas completadas por la segunda unidad sobre la primera en el tramo, incluyendo el instante en que se alcanza el múltiplo positivo siguiente. Las vueltas suman al concatenar tramos. En un bloque estacionario de duración $S$, sumando la identidad de avances sobre $j$ resulta
$$
 P\sum_{j=a}^{b-1}N_j(S)
 =\sum_{j=a}^{b-1}(E_j(0)-E_j(S))
  +F_b(S)-F_b(0)-\big(F_a(S)-F_a(0)\big).
$$
Aquí las diferencias temporales se toman en el levantamiento. Por §7.2 y (DesplazarSinc), $\|\sum_j N_j(S)\|_q\le C_{A,q}$ para cada $q$ fijo. Probamos ahora los bloques hacia el futuro y paramos en el primer éxito en tiempo $\mathcal T$. Por la cola geométrica y Hölder en cada bloque,
$$
 \left\|\sum_j N_j(\mathcal T)\right\|_q\le C_{A,q}.
\tag{VueltasSinc}
$$

En el mismo perfil intermedio, lanzamos desde $X$ un corte virtual $V$ con $\chi^+$. Se cumple $X(s)\le V(s)\le Y(s)$ y $0\le Y(s)-V(s)\le P$, por orden, comparando también con $V+P$. A tiempo $\mathcal T$, $V$ coincide con $Y$ en residuos. El caso $Y(\mathcal T)-V(\mathcal T)=P$ exige $N_j(\mathcal T)\ge1$. La probabilidad condicional de ese caso dados los directos iniciales es $U_j^+(I_j)$. En efecto la masa de marcador del intervalo levantado entre los dos cortes positivos, contando un período completo si la separación es $P$, es una martingala en $[0,1]$ por (Origen) de [marcadores.md](marcadores.md) §1. Cada actualización lleva la masa posterior al intervalo anterior por el mapa de antepasados. La suma de las variaciones sobre las marcas posibles es cero. Se aplica parada acotando primero el tiempo y usando luego convergencia dominada, pues $\mathcal T$ es un tiempo de parada finito. Para $U_j^-$ se lanza desde $Y$ un corte virtual con $\chi^-$ y se usa su separación respecto de $X$.

En consecuencia, para cada signo, $\sum_j U_j^\sigma(I_j)\le\mathbb E[\sum_j N_j(\mathcal T)\mid\text{directos iniciales}]$. Por Jensen y (VueltasSinc) queda (VariacionSinc). En particular, si en el directo intermedio se usa el corrector periódico $\phi$ de [etiqueta_marcador.md](etiqueta_marcador.md) §3 para la etiqueta positiva, su diferencia de valores entre $F_{j+1}$ y $F_j$ es $U_j^+(I_j)-E_j/P$. Así la suma en $j$ de los módulos de esas diferencias también tiene todas las normas de orden fijo acotadas. El perfil de cada resta es uno solo. No se han comparado dos valores de $\phi$ calculados en perfiles de distinta masa.

## 8. Convexidad de los máximos y variación del corrector entre masas

Sea $\phi_j=\phi(h^j,F_j)$ el corrector de [etiqueta_marcador.md](etiqueta_marcador.md) §3, ahora en el **propio perfil de masa $j$**. La diferencia $\phi_{j+1}-\phi_j$ cambia tanto el perfil como la etiqueta y la ley de la máscara. Mostramos en el ámbito de §7 que, para cada orden fijo $q\ge1$,
$$
 \boxed{\displaystyle
 \left\|\sum_{j=a}^{b-1}|\phi_{j+1}-\phi_j|\right\|_q\le C_{A,q}.}
\tag{CorrectorSinc}
$$

### 8.1. Dos levantamientos ordenados en sentidos opuestos

En un instante ordinario levantamos $F_a$ en $\{0,\ldots,P-1\}$ y $F_{j+1}=F_j+E_j$. Ponemos $D_F(x)=1+\lfloor(x-F)/P\rfloor$. Se eligen constantes en las alturas de modo que
$$
 h^{j+1}_x=h^j_x-D_{F_j}(x).
$$
Tomamos una copia independiente de la cadena, con alturas $\widetilde h^j$ y etiquetas levantadas $\widetilde F_j$ de la misma manera. En las máscaras $b^j_x=\max(\widetilde h^j_{-x},\widetilde h^j_{-x-1})$ se tiene exactamente
$$
 b^{j+1}_x=b^j_x+D_{G_j}(x),\qquad
 G_j=P+1-\widetilde F_j-\mathbf1_{\{\widetilde\eta^j_{\widetilde F_j}\ge0\}} .
$$
En efecto $-D_{\widetilde F_j}(-x)=\lfloor(x+\widetilde F_j-1)/P\rfloor=D_{P+1-\widetilde F_j}(x)$. El salto del máximo de los dos vecinos se anticipa una fila si la rama que recibe primero la unidad ya alcanzaba el máximo o lo empataba. Las alturas son enteras. Así $G_{j+1}\le G_j$ porque $\widetilde F_{j+1}\ge\widetilde F_j$ y en igualdad el orden de gradientes preserva el orden de los indicadores. En particular
$$
 0\le G_a-G_b\le\widetilde F_b-\widetilde F_a+1 .
$$

A sitio $x$ fijo, las diferencias consecutivas de $h^j_x+b^j_x$ en la masa $j$ son $D_{G_j}(x)-D_{F_j}(x)$, no decrecientes. Por tanto
$$
 M_j=\max_x(h^j_x+b^j_x),\qquad d_j=M_{j+1}-M_j
$$
satisfacen $d_{j+1}\ge d_j$. Basta evaluar los dos máximos exteriores en un mismo ganador del central. Además $|d_j-(F_j-G_j)/P|\le1$ comparando en los dos ganadores, porque cada diferencia entre escaleras tiene ese margen. Por (PasoEtiqueta) y la cuenta de récords de [etiqueta_marcador.md](etiqueta_marcador.md) §3,
$$
 \phi_j=\mathbb E_b\left[d_j-\frac{F_j-G_j}{P}\right].
$$
Explícitamente, si $X$ es el marcador de $h^j+b^{j+1}$, entonces $P d_j=F_j-G_j+[X-F_j]_P-[X-G_j]_P$. La fórmula permite cualquier elección de los levantamientos.

Escribimos
$$
 Z_j=\mathbb E_b(d_{j+1}-d_j)
 =\phi_{j+1}-\phi_j+\frac{E_j+\mathbb E_b(G_j-G_{j+1})}{P}\ge0 .
\tag{ConvexoSinc}
$$
La suma de los $Z_j$ cuesta a lo sumo $2+(F_b-F_a+\mathbb E_b(G_a-G_b))/P$. Por (VariacionSinc) para las distancias, aplicando la misma cota a la copia independiente, se obtiene (CorrectorSinc). Sólo se usó §7.2. Convexidad y (ConvexoSinc) son identidades a cualquier período, sin (CU).

### 8.2. Dinámica de la segunda diferencia

La variable $Z_j$ no necesita conocer las posiciones del resto de la cadena. Usa únicamente las dos unidades vecinas, sus perfiles y la media determinista del salto entre las dos etiquetas reflejadas. Por la fórmula anterior $0\le Z_j\le4$. Sean $V_j=v_P(j/P)$, $\kappa_j=V_{j+2}-2V_{j+1}+V_j$ y $u^j$ las ganancias armónicas del directo de masa $j$ como en [objetivo.md](objetivo.md) §14. Definimos
$$
 q_i^j=u_i^{j+2}-2u_i^{j+1}+u_i^j
$$
y escribimos $n_i^j\in\{0,1\}$ por la vuelta de $F_{j+1}$ sobre $F_j$ al ensayar una marca en $i$, según §7.3. Entonces, para una actualización común de los directos,
$$
 \nabla_i Z_j=q_i^j-n_i^j,\qquad
 \mathcal L Z_j=\kappa_j-\sum_i n_i^j .
\tag{FlujoSinc}
$$
En efecto por (PasoEtiqueta), el cambio en $\phi_j$ es $u_i^{j+1}-u_i^j$ menos el avance de la etiqueta dividido por $P$. Al restar para $j+1,j$, la diferencia de avances se cancela con el cambio en $E_j/P$, salvo la vuelta descontada. Se usa (MasaTres) al sumar. En particular $\mathbb E\sum_i n_i^j=\kappa_j$ por estacionariedad.

Para todo $d>0$ se obtiene la cota adicional
$$
 \mathbb E\sum_i (q_i^j)^2
   \mathbf1_{\{Z_j\le d,\ Z_j+\nabla_i Z_j\le d,\ n_i^j=0\}}
 \le 2d\,\kappa_j .
\tag{PequenaSinc}
$$
En efecto sea $f$ la función igual a $x^2$ en $[0,d]$ y continuada por su tangente en $d$ hacia arriba. Por estacionariedad de $f(Z_j)$ la esperanza de la suma de los restos convexos de primer orden es $-\mathbb E[f'(Z_j)\mathcal L Z_j]$. Se acota por $2d\kappa_j$ mediante (FlujoSinc) y $0\le f'\le 2d$. En las variaciones indicadas el resto vale exactamente $(q_i^j)^2$. Esta cota sólo concierne a la segunda diferencia de la ganancia. Ni la variación acotada en (CorrectorSinc) ni la pequeña energía en (PequenaSinc) dan la cota buscada de la primera diferencia en (EtiquetasMedias).

## 9. Una misma marca para todos los óptimos

En el evento de §4, para cada pendiente $r$ de (VentanaSinc) existe una **misma marca del tramo central** que pertenece a todo óptimo a esa pendiente entre cualesquiera dos residuos. La marca puede elegirse simultáneamente para todos los $r$ en un intervalo abierto
$$
 ((j-1)/P,(j+1)/P)
$$
si su centro $j/P$ pertenece a (VentanaSinc). El enunciado para el intervalo se refiere a los óptimos entre sus propios extremos en residuos. No afirmamos que haya una sola marca válida en toda (VentanaSinc).

**Prueba.** A $r$ fijo escribimos $K_S^r(x,y)=A_x+B_y$. Añadimos primas $-A_x$ al entrar y $-B_y$ al salir. En el grafo finito de las épocas sucesivas, con un vértice por cada sitio en cada corte, unimos los orígenes a una fuente y los destinos a un sumidero mediante aristas de esos pesos. Los demás pesos son los premios corregidos, con valor $1$ por cobrar una marca quedándose, $1+r$ por cobrarla avanzando y cero por permanecer en una fila no actualizada. Cada par de extremos permite llegar al valor máximo global cero. Por tanto la unión de todos los óptimos es el subgrafo de aristas usadas por algún camino de valor cero de fuente a sumidero. En él cualquier camino completo vale cero. En efecto en cada arista usada el máximo acumulado al vértice de llegada es el del vértice de partida más el peso, pues cualquier mejora de un prefijo mejoraría el camino completo.

En cada época central las aristas de cobro que haya en ese subgrafo desembocan en el mismo vértice. Se las hace pasar por una única arista adicional con capacidad uno, sin cambiar los recorridos posibles. Se pone capacidad dos en todas las demás aristas. En esta red no hay flujo entero de valor dos, pues se descompondría en dos caminos completos de listas disjuntas en el tramo central, en contradicción con §4. Para ver explícitamente el corte, enviamos una unidad por un camino. Consideramos los vértices alcanzables desde la fuente usando aristas con capacidad sobrante hacia adelante y aristas usadas hacia atrás. El sumidero no es alcanzable, pues se aumentaría el flujo en una unidad sobre ese recorrido, restándola en las aristas recorridas hacia atrás. Toda arista que sale del conjunto alcanzable está saturada y ninguna que ingresa lleva flujo. La capacidad saliente es por tanto uno, de modo que consiste en una única arista de cobro central. Su marca es la requerida.

Para extender la afirmación en la pendiente, fijemos los residuos $x,y$. Las funciones afines que se maximizan son $G+rn$, con $G,n$ enteros y todos los $n$ congruentes módulo $P$. Si hay dos óptimos de desplazamientos $n$ y $n+lP$ con $l\ge1$, levantamos ambos desde la misma posición inicial. La diferencia de posiciones pasa de cero a $lP$ con variaciones de a lo sumo una unidad. En el primer corte en que alcanza $P$ se intercambian las colas con sus correspondientes traslaciones. Los nuevos desplazamientos son $n+P$ y $n+(l-1)P$. Se conserva la suma de los premios corregidos y se preservan los extremos en residuos, así que ambos caminos siguen siendo óptimos. Comparar $n$ y $n+P$ prueba $Pr\in\mathbb Z$ por integralidad de $G$. En consecuencia, en cada celda abierta entre masas enteras consecutivas el conjunto de trayectorias óptimas es constante, pues sólo se maximiza una cantidad finita de funciones afines. En el extremo de la celda se conserva por continuidad cada una de esas trayectorias. La marca común en $j/P$ sirve entonces también en el interior de ambas celdas adyacentes.

## 10. Pesos sobre las marcas obligatorias

**Lema determinista.** En una losa central de duración $T$, a pendiente $\rho$, escribimos $W=W_T(\rho)$, premio libre corregido. En este lema y sus aplicaciones se admite que los caminos omitan cobros de permanencia al certificar premios inferiores, reservando la palabra óptimo para los caminos que cobran todas las marcas disponibles. Supongamos que no hay dos caminos con listas disjuntas de cobros y premios ambos al menos $W-D$, con $D>0$. Elegimos un óptimo libre $\gamma_*$. Hay pesos no negativos $\lambda_e$ sobre las marcas $e$ cobradas por $\gamma_*$ tales que
$$
 \boxed{\displaystyle
 \sum_e\lambda_e=D,\qquad
 \sum_{e\notin\gamma}\lambda_e\le W-G(\gamma)-\rho n(\gamma)
 \quad\text{para todo camino }\gamma .}
\tag{PreciosSinc}
$$
Aquí $e\in\gamma$ indica un cobro. En particular, cualquier óptimo libre cobra todas las marcas de peso positivo. Si $W^{\setminus e}$ es el máximo libre al borrar una marca $e$, entonces $\lambda_e\le W-W^{\setminus e}$.

**Prueba.** Usamos el grafo de las épocas como en §9 con primas nulas, incluyendo todas las aristas y dando capacidad uno a la arista compartida de cada cobro y dos al resto. El paso por una arista compartida es obligatorio para los dos tipos de cobro en la marca correspondiente. Denotamos por $p(v)$ el premio máximo desde la fuente hasta el vértice $v$, con $p(\mathrm{fuente})=0$. Para una arista de peso $g$ desde $v$ hasta $w$ usamos el costo
$$
 c(v,w)=p(w)-p(v)-g\ge0 .
$$
La suma de costos en un camino completo es su déficit respecto de $W$. En particular $\gamma_*$ usa sólo aristas de costo cero.

Enviamos una unidad de flujo por $\gamma_*$. Permitimos recorrer hacia adelante las aristas con capacidad sobrante cobrando su costo y hacia atrás las aristas usadas, a costo cero. Cualquier recorrido de la fuente al sumidero en esta red residual tiene costo al menos $D$. De lo contrario se retiran ciclos, se aumenta el flujo sobre el recorrido resultante como en §9 y se descompone en dos caminos de listas disjuntas. La suma de los dos déficits es menor que $D$ y ninguno es negativo, en contradicción con la hipótesis.

Sea $d(v)$ la menor distancia residual desde la fuente, truncada en $D$ y con valor $D$ si no hay acceso. Vale cero en la fuente y $D$ en el sumidero. En cada arista de $\gamma_*$, $d(w)-d(v)\ge0$ porque se puede retroceder gratis. Es cero si queda capacidad, porque también se puede avanzar gratis. Sólo resta una posible subida en las aristas de capacidad uno de $\gamma_*$. Ponemos ese incremento como $\lambda_e$ para la marca correspondiente y cero en todas las demás. La suma a lo largo de $\gamma_*$ es $D$. En cualquier arista se cumple $d(w)-d(v)\le c(v,w)+\lambda_e$, tomando $\lambda_e=0$ si no es la arista compartida de un cobro. Se suma en el camino para obtener (PreciosSinc).

Para el enunciado de borrado hay una precisión. Si una trayectoria óptima sin $e$ pasa por la fila de $e$ en ese instante, al reinsertarlo puede cobrarlo quedándose. Para que el camino que **omite** $e$ también esté en la red se debe permitir la permanencia sin cobro en cada marca. Desde el comienzo se agregan estas aristas de peso cero y capacidad dos. El máximo no cambia. Para aplicar el lema se requiere entonces la hipótesis de disjunción para listas que pueden omitir cobros de permanencia. Es ésta la convención en lo sucesivo. Se justifica con la misma (BK) de §2 porque cada lista certifica el premio aunque omita otras marcas. En particular en el evento de §4 se puede haber prohibido ya dos listas así en el nivel bajo, sin modificar la estimación de su probabilidad. Con esta convención se aplica (PreciosSinc) al óptimo después del borrado y se obtiene la desigualdad afirmada.

## 11. Una misma colección de marcas en un intervalo macroscópico de masas

**Refuerzo bajo (CU), en el fallo.** Se puede elegir $A$ grande fijo y las losas de modo que con probabilidad $\epsilon>0$ uniforme, simultáneamente para
$$
                       |r-\rho|\le H/P,
\tag{IntervaloComun}
$$
todo óptimo entre cualesquiera dos residuos cobre **cada marca** de un conjunto común $\mathcal M$ en la losa central. Más precisamente, para todo $\eta\in(0,1)$ fijo se pueden elegir las constantes para que existan pesos de (PreciosSinc) a pendiente $\rho$ en la losa central con
$$
 \sum_{e\in\mathcal M}\lambda_e\ge(1-\eta)\sum_e\lambda_e\ge H .
\tag{MasaComun}
$$
La duración total sigue siendo un múltiplo fijo de $t$. El conjunto $\mathcal M$ sirve para todo el intervalo, incluyendo las masas enteras. Se usa primero la extensión a un conjunto de pendientes mediante el orden de las trayectorias a extremos fijos y luego una cota del número de vueltas diferentes entre un único par de referencia.

### 11.1. Elección de duraciones

Tomamos un entero $J$ grande, $A=J^{4/3}$, $P/R\to A$ y $T=J\tau t$ en el centro. Sea $K_0$ una constante absoluta respecto de $A,J$, suficientemente grande para (Ban), y
$$
 w=t(A/K_0)^{2p_-/(p_-+1)},\qquad
 U=B_w=H(A/K_0)^{2/(p_-+1)},\qquad R_w=\sqrt{wU}=AR/K_0.
$$
Usamos **dos** bordes, de duración $2w$ cada uno. En particular $U/H=O(J^\alpha)$ con $\alpha=8/(3(p_-+1))<1$. Trabajamos siempre con parámetros fijos al avanzar en el récord. Las constantes que se usan para elegir $J$ se controlan independientemente de su valor, usando la uniformidad para múltiplos fijos de [cruces.md](cruces.md) §2.

En cada borde, con probabilidad al menos $7/8$ se cumplen
$$
\begin{aligned}
 K_{2w}^\rho(x,y)&\ge2w v(\rho)-C U\qquad\text{para todos }x,y,\\
 G(\gamma)+\rho n(\gamma)&\le2w v(\rho)+C U
   -(U/R_w)|n(\gamma)-2cw|
   \qquad\text{para todo camino del borde}.
\end{aligned}
\tag{BordeComun}
$$
La primera usa §2 en tiempo $w$ en las dos mitades, ahora con ancho de ventana $P\le2K_0 R_w$ y por tanto $C$ independiente de $J$. Es el uso de (SimN) en (EscalaAnillo) de [objetivo.md](objetivo.md) §18.3. La segunda usa (MaxSinc) en $\rho\pm U/R_w$ y (CU), con $w(U/R_w)^2=U$. Para $|\beta|\le H/P$ se tiene $|\beta|\le U/(2R_w)$. Comparando con un testigo de la primera línea, todo óptimo a $\rho+\beta$ entre cualesquiera extremos del borde cumple
$$
 |n-2cw|\le C_1 R_w,\qquad
 |G+\rho n-2w v(\rho)|\le C_1 U .
\tag{OptimoBorde}
$$
En efecto el testigo en $\rho$ tiene $|n-2cw|\le2C R_w$ y la pérdida de la penalización lineal en el mayorante es a lo sumo la mitad. Se puede tomar $C_1=10C$ aumentando $C$ a uno si es necesario. Todo óptimo de la losa completa restringido al borde es óptimo entre sus propios residuos allí, porque un reemplazo se concatena ajustando los levantamientos.

### 11.2. Un tubo común en el tramo central

Para un parámetro $C_2$ grande que se fijará independientemente de $J$, repetimos (ElegirSinc) con paso
$$
                 L=C_2 U/H.
$$
A partir de $b_0=C_3(1+\log A) J^{1/p_-}$ se tiene $q(b_0)\le1/4$ por (MaxSinc). Como $b_0=o_J(J)$ y $J/L\gtrsim_{C_2} J^{1-\alpha}\gg\log J$, el mismo argumento de la malla produce $a\le zJ$ con $q(a-L)^2\le q(a)/2$. Con probabilidad al menos $\pi^J/2$, $W=W_T(\rho)\ge Tv(\rho)+aH$ y no hay dos listas disjuntas con premio $\ge W-C_2 U$ cada una. En efecto se excluyen ya dos listas por encima o en el nivel $Tv(\rho)+(a-L)H$, permitiendo omitir cobros de permanencia. Usamos (PreciosSinc) con $D=C_2 U$.

Se puede exigir también el siguiente control de todos los subintervalos con costo de probabilidad absoluta menor que $\pi^J/8$. Sea $e=\theta P/T$, con $\theta$ pequeña fija, y $y=\rho,\rho\pm e$. Para todo camino y todo subintervalo de duración $s$ del centro su premio inclinado a $y$ cumple
$$
                     G_s+y n_s\le s v(y)+C_4 J^{1+1/p_-}H .
\tag{SubComun}
$$
Para verificarlo, como en (SubBanda) de [objetivo.md](objetivo.md) §18.5, en las celdas diádicas de duración $u_l=T2^{-l}\ge t^{1/4}$ pedimos el mayorante de (TodoAnillo) con tolerancia $C_5(J+l+1)B_{u_l}$. La versión para esas duraciones se obtiene de [cruces.md](cruces.md) §2 con las pendientes a distancia $O_J(R/t)$ del récord. La suma de probabilidades de fallo es
$$
 \le C(1+A)\sum_{l\ge0}2^{7l/4}e^{-C_5(J+l+1)}
$$
porque $R_{u_l}\ge2^{-3l/4}R_T$. Tomamos $C_5$ grande según $\pi$. Por $B_{u_l}\le 2^{-l/p}B_T$ y $B_T=O(J^{1/p_-}H)$, el costo de a lo sumo dos celdas por nivel y de los restos de longitud $O(t^{1/4})$ da (SubComun). Se prolonga verticalmente cada resto hasta completar su celda para acotarlo por arriba. En el corte de una marca se usa el cobro sólo en un tramo.

La pérdida transversal para un tramo del centro en que $|n_s-cs|\ge P/10$ es al menos $eP/10-C T e^2$, al comparar con el signo apropiado de la perturbación de (SubComun). Sumando las otras dos partes a pendiente $\rho$, el premio inclinado a $\rho$ de todo el centro resulta a lo sumo
$$
 Tv(\rho)+C J^{1+1/p_-}H-c_1 P^2/T .
$$
Aquí se eligió $\theta$ suficientemente pequeña por (CU). Como $P^2/T\asymp J^{5/3}H$, la pérdida domina al error. Lo mismo ocurre para comparar el premio inclinado a $\rho+\beta$ **menos** $\beta c T$ en el caso de desplazamiento total desviado, porque entonces en la losa completa central se conserva la penalización $(e-|\beta|)|n-cT|$ y $|\beta|=o_J(e)$.

Por tanto el ganador del centro en $\rho$ recorre $cT$ filas salvo error menor que $P/10$. Al prolongarlo en ambos bordes con los testigos de (BordeComun) alcanza cualesquiera extremos y, tras descontar la corrección $\beta c(4w+T)$, su premio a $\rho+\beta$ es al menos
$$
                    4w v(\rho)+W-C_6 U
$$
con constante independiente de $J$. Se usó $|\beta|P\le H$ y $R_w\le 2P/K_0$. Si tomamos un óptimo a $\rho+\beta$ entre los mismos extremos, por (OptimoBorde) su tramo central debe alcanzar al menos $W-C_7 U$ a esa pendiente después de descontar $\beta cT$. El caso de desviación total $\ge P/10$ quedó excluido por el párrafo anterior, pues $W\ge Tv(\rho)$ y $U=o_J(JH)$. Cambiar a $\rho$ cuesta ahora a lo sumo $H/10$ en el centro. Aplicando también la exclusión de desviaciones en subintervalos llegamos, para todo óptimo de la losa completa a toda pendiente de (IntervaloComun), a
$$
 \boxed{\displaystyle
 G_{\rm centro}+\rho n_{\rm centro}\ge W-C_8 U,\qquad
 |n_s-cs|<P/10\quad\text{en cada subintervalo central}.}
\tag{EstrechoComun}
$$
Las constantes $C_6,C_7,C_8$ se eligen antes de $C_2$, pues sólo usaron $W\ge Tv(\rho)$ y los controles de los bordes y de subintervalos. Por (PreciosSinc) cada óptimo pierde a lo sumo $C_8 U$ de peso central. Con $C_2>2C_8$ hay intersección de cualquier par, y por tanto rango uno a cada pendiente por §4. A su vez §9 da una marca común central $m_r$ para todos los óptimos de cada pendiente $r$ por separado. El evento total tiene probabilidad al menos $\pi^J/8$ por independencia de los bordes y el pago absoluto de (SubComun). El orden de elección es $K_0$, los mayorantes fijos y luego $C_2$, después $J$ suficientemente grande y finalmente el avance en el récord.

### 11.3. Dos caminos extremos a cada pendiente

Fijemos una pendiente $r$ de (IntervaloComun) y levantemos todos sus óptimos de la losa completa de modo que coincidan en la misma fila levantada justo después de $m_r$. Por (EstrechoComun), en todo corte central la distancia entre dos de esas trayectorias levantadas es menor que $P/5$. En particular si coinciden en residuos en ese tramo, coinciden en el levantamiento.

Las envolventes inferior y superior de esas trayectorias también son óptimas entre sus propios extremos. Para dos caminos esto se ve intercambiando las colas cada vez que sea necesario. Por los saltos unitarios el orden sólo cambia pasando por una posición común, y en ella se pueden permutar los tramos. Todas las aristas obtenidas pertenecen al grafo óptimo normalizado de §9, así que el camino recombinado conserva valor óptimo entre sus propios extremos. Se itera sobre la familia finita. Al cobrar las dos envolventes una misma marca central, pasan por idéntica fila levantada inmediatamente después, por la cota de distancia. Todo camino intermedio pasa por la misma fila y cobra esa marca. En consecuencia, el costo en peso de las marcas que no son comunes a **todos** los óptimos de una pendiente dada es a lo sumo $2C_8 U$.

### 11.4. Interpolar entre pendientes por una trayectoria de referencia

Fijemos dos residuos de referencia $x_0,y_0$. Supongamos que una trayectoria $\gamma_0$ entre ellos es óptima para todo $r$ en un intervalo cerrado $[r_1,r_2]$ de (IntervaloComun). Si una marca central $e_*$ es común a todos los óptimos en ambas pendientes $r_1,r_2$, entonces lo es en todo $[r_1,r_2]$.

**Prueba.** Basta considerar $r_1<r<r_2$. Se pueden tomar dos pendientes auxiliares $s_1,s_2$ con $r_1<s_1<r<s_2<r_2$ y $P s_i$ no entero, tan próximas a los extremos que todos sus óptimos estén entre los óptimos de los extremos correspondientes. Esto vale por finitud del conjunto de trayectorias. En particular todos cobran $e_*$. Sea $v_*$ el corte inmediatamente posterior a $e_*$.

Primero miramos caminos hasta $y_0$, levantando ese destino de la misma manera para todos. En cada $s_i$, los óptimos hacia $y_0$ pasan en $v_*$ por el mismo levantamiento que $\gamma_0$. Si no, sus tramos desde el residuo de la marca hasta $y_0$ tendrían diferentes desplazamientos óptimos entre los mismos residuos, contradiciendo $Ps_i\notin\mathbb Z$ por §9.

Sea ahora $\gamma$ óptimo a $r$ desde un residuo arbitrario $x$ hacia $y_0$. Entre los mismos residuos tomamos un óptimo $\gamma_1$ a $s_1$. Por comparación de las dos funciones afines, el desplazamiento de $\gamma$ es mayor o igual, así que su inicio levantado es menor o igual. El máximo puntual de los dos caminos sigue siendo óptimo a $s_1$ y el mínimo a $r$. En efecto estos caminos tienen los mismos extremos levantados que $\gamma_1$ y $\gamma$, respectivamente. Sus premios sin corrección suman los anteriores por intercambio en los encuentros, y al mantener los respectivos desplazamientos no hay posibilidad de pérdida en uno sin mejora en el otro. El valor de $\gamma$ en $v_*$ no puede superar al de $\gamma_0$, porque entonces el máximo puntual contradiría la conclusión para $s_1$. Por comparación con $s_2$ usando el mínimo puntual tampoco puede ser menor. Así $\gamma$ cobra $e_*$. Para los óptimos que empiezan en $x_0$ se fija el levantamiento del origen, y ahora el mayor desplazamiento da el destino mayor. Se usan los prefijos hasta $v_*$ para la unicidad del levantamiento en $s_i$ y se aplican el mínimo para $s_1$ y el máximo para $s_2$. Se llega igualmente a la marca $e_*$.

Por último, sea $\gamma$ un óptimo entre cualesquiera dos residuos a $r$. Si $m_r$ es anterior a $e_*$, se empalma en $m_r$ la primera parte de $\gamma_0$ con la última de $\gamma$. Es un óptimo desde $x_0$ por el grafo de §9, de modo que cobra $e_*$ en esa última parte. Si $m_r$ es posterior, se usa el empalme hacia $y_0$. La igualdad de las marcas es inmediata. Esto prueba la interpolación, también para las masas enteras intermedias donde podría haber trayectorias adicionales.

### 11.5. Cantidad de intervalos y peso de la intersección

Por (OptimoBorde) y (EstrechoComun), todos los desplazamientos posibles de óptimos entre $x_0$ e $y_0$ están a distancia $\le 2C_1 R_w+P/10$ de $c(4w+T)$. Son congruentes módulo $P$. Su número está acotado por un entero $N_0$ que depende sólo de $K_0,C_1$, pues $R_w/P\to1/K_0$. Cada desplazamiento que aparece óptimo permite elegir una trayectoria fija de premio máximo con ese desplazamiento. Es óptima en un intervalo cerrado de pendientes, posiblemente un punto, por comparación de funciones afines. Estos intervalos cubren (IntervaloComun).

Aplicamos §11.3 a los a lo sumo $2N_0$ extremos. Fuera de un conjunto de marcas de peso $\le4N_0 C_8 U$ todas se cobran en cada óptimo de todas esas pendientes. Por §11.4 se cobran en todos los óptimos de toda la ventana. Basta elegir $C_2> 2C_8+4N_0 C_8/\eta+2/(1-\eta)$ para concluir (MasaComun). La prueba trabaja trayectoria a trayectoria dentro de un evento determinado por los controles de las losas. No condiciona la ley de los relojes en los extremos aleatorios de esos intervalos de pendientes.

## 12. Una fracción positiva de las marcas de un camino

**Teorema bajo (CU), condicional al fallo de la potencia $p$ de presión.** Sea $\mathcal N_s(r)$ el número de marcas de toda la losa que cobran **todos los óptimos entre sus propios extremos en residuos**, a pendiente $r$. Se cuentan sólo los pares con acceso. En los anillos de §1 hay $s=(2C_A+1)t$ y constantes $c_1,c_2>0$ tales que
$$
 \boxed{\displaystyle
 \mathbb P\big(\mathcal N_s(r)\ge c_1 s\big)\ge c_2
 \qquad\text{para todo }r=k/P\text{ en (VentanaSinc)} .}
\tag{MuchosPivotes}
$$
Más aún, en cada uno de esos anillos hay un intervalo **determinista** dentro de (VentanaSinc), de longitud al menos $c_3 H/P$, donde con probabilidad al menos $c_4>0$ se cobran simultáneamente las mismas $c_1s$ marcas o más en todas las pendientes y todos los pares de extremos. No precisamos que este intervalo contenga a $\rho$. Aquí el control es sobre la cantidad de marcas. No se infiere esa cantidad de una suma de pesos sin controlar los tamaños de éstos.

### 12.1. Borrado de marcas a una sola pendiente

Tomamos **dos** bloques independientes de sincronización de duración $S=C_A t$ como en §4 y entre ellos una losa central de duración $t$. Sea $\mathcal E$ el evento de éxito de los dos bloques, de probabilidad $\ge\epsilon_A^2$. En $\mathcal E$ para cada pendiente de la ventana hay una marca común en cada uno de esos dos bloques por §9. En consecuencia, a la pendiente fijada, la colección de tramos óptimos dentro de la losa central es la misma para todos los pares de extremos de la losa de duración $s$, y también al poner cualesquiera primas iniciales y finales finitas. En efecto todas las trayectorias en cuestión pasan por los dos mismos vértices inmediatamente posteriores a esas marcas. Entre esos vértices todo tramo empleado es óptimo entre sus residuos, y se lo puede reemplazar por cualquier otro óptimo entre los mismos vértices. Los levantamientos se ajustan sin alterar los premios corregidos de los tramos exteriores.

Fijamos una masa $k$ de la ventana. Partimos de un directo ordinario a la izquierda de la losa completa y una máscara traspuesta ordinaria a la derecha, independientes entre sí y de los relojes, con torsiones $-k,k$. Tras el primer bloque en el directo y el último en la máscara, llamamos $h,b$ a los perfiles en los extremos de la losa central. En el muestreo sin condicionar siguen siendo ordinarios en gradientes e independientes entre sí. Aun dados todos los datos exteriores a la losa central, incluidos los bloques y $\mathcal E$, sus relojes internos son nuevos.

En la losa central ponemos
$$
 Y=\max_i\{h_i(t)+b_i\},\qquad p_e=Y-Y^{\setminus e}\ge0
$$
para una marca $e$ de esa losa que se borra al calcular el segundo término. La altura evoluciona desde $h$ sin reanclarse. El precio de borrar la marca es positivo exactamente cuando todos los óptimos de este máximo la cobran. Si alguno la omite se conserva su premio. A la inversa, si el precio fuera cero un óptimo sin ella se realizaría en la losa original sin cobrarla, porque de poder cobrarla quedándose se superaría el máximo original. En $\mathcal E$, estas marcas son por tanto comunes a todos los óptimos entre cualesquiera residuos de la losa completa, por el párrafo anterior.

La primera estimación vale para toda pareja de entradas deterministas en la losa central,
$$
 \mathbb E_\omega\left[\sum_{e\text{ central}}p_e\ \middle|\ h,b\right]\ge t.
\tag{CostoBorrado}
$$
En efecto, si $F(u)=\mathbb E_\omega\max_i(h_i(u)+b_i)$ con las mismas entradas fijas, aumentar todas las intensidades por un factor $1+\epsilon$ equivale a la duración $(1+\epsilon)t$. Derivando en cero se obtiene
$$
 t F'(t)=\mathbb E_\omega\left[(N-Pt)Y\right]
        =\mathbb E_\omega\sum_{e\text{ central}}(Y-Y^{\setminus e}) ,
$$
donde $N$ es el número de marcas centrales. La serie de Poisson de $N$ permite derivar pues el máximo crece a lo sumo linealmente en $N$ a datos fijos. La segunda igualdad es inserción de Poisson, o se obtiene quitando una de las marcas entre $N$ puntos uniformes independientes antes de ordenarlos. A tiempo $t$ el generador suma las respuestas a las marcas posibles, y la marca en cualquier ganador actual aumenta el máximo al menos en uno. Por eso $F'(t)\ge1$.

Para la segunda estimación volvemos a la **ley ordinaria sin condicionar**. Por la misma inserción,
$$
 \mathbb E\sum_{e\text{ central}}p_e^2
 =\int_0^t \mathbb E\sum_i\big(\Delta_{i,v}Y\big)^2\,dv\le C t .
\tag{CuadradoBorrado}
$$
En cada corte determinista $v$ se tiene el directo ordinario con la máscara traspuesta de los relojes restantes, independiente en gradientes. Los cambios son exactamente los de (Mascara) de [objetivo.md](objetivo.md) §8.1, en todo el período y con exponente de momento dos. Ese resultado usa la potencia disponible $p_0>2$ de [G] (Pol). Si las constantes verticales retienen información de los extremos no afectan los incrementos.

Sea $N_*=\#\{e\text{ central}:p_e>0\}$. Por Cauchy–Schwarz, (CostoBorrado) dado el exterior y (CuadradoBorrado),
$$
 t\,\mathbb P(\mathcal E)\le
 \mathbb E[\mathbf1_{\mathcal E}\textstyle\sum_e p_e]
 \le (C t\,\mathbb E[\mathbf1_{\mathcal E}N_*])^{1/2}.
$$
Por consiguiente $\mathbb E[\mathbf1_{\mathcal E}N_*]\ge c t$. Además $N_*$ no excede el número máximo de cobros de un solo camino en la losa central. Este último tiene segunda norma $O(t)$, pues para alcanzar $n$ cobros basta considerar a lo sumo $P2^n$ palabras de las decisiones hacia atrás y la cola $\mathbb P(\operatorname{Pois}(t)\ge n)$ por palabra, como en [objetivo.md](objetivo.md) §17.1. Para $n\ge C t$ la unión es exponencialmente pequeña, usando $P=O_A(t)$ y aumentando $C$. Por otra aplicación de Cauchy–Schwarz, $\mathbb P(\mathcal E,\ N_*\ge c t/2)\ge c'>0$. Esto prueba (MuchosPivotes) **dentro del evento** $\mathcal E$, con marcas del centro. Puede retirarse el azar de los perfiles de frontera, porque la afirmación sobre todas las trayectorias entre residuos sólo usa los relojes.

### 12.2. Pasar a una subventana

Para cada pendiente $r$ llamemos $\mathcal C(r)$ al conjunto de marcas de la losa central comunes a todas las trayectorias óptimas entre cualesquiera dos residuos en la losa completa. Son funciones sólo de los relojes. En $\mathcal E$ se pueden calcular usando únicamente los óptimos de un sitio fijo $x_0$ a otro sitio fijo $y_0$, por los dos empalmes de §12.1. Por (MuchosPivotes) en su versión con $\mathcal E$, la media del número de masas enteras en la ventana con $\mathcal E$ y $|\mathcal C(k/P)|\ge c_1s$ es al menos $c_5 H$, para $H$ suficientemente grande. Como hay a lo sumo $C H$ masas, con probabilidad al menos $c_6>0$ se tiene $\mathcal E$ y hay al menos $c_5 H/2$ de esas masas.

En la losa de duración $s$, salvo probabilidad menor que $c_6/2$, el par $x_0,y_0$ tiene acceso y en toda la ventana sus desplazamientos óptimos son $cs+O_A(P)$, con constante fija. Para justificarlo dividimos $s$ en una cantidad fija de losas de duración comparable a $t$ suficientemente cortas para (Ban), y se predetermina el desplazamiento característico redondeado en cada una, ajustando en la última en a lo sumo $P$ para llegar al residuo elegido. Así se logra desde $x_0$ hacia $y_0$ un premio corregido a $\rho$ de al menos $s v(\rho)-C H$ salvo error de probabilidad arbitrariamente pequeña, por [cruces.md](cruces.md) §2. La cota superior para todos los desplazamientos, simultánea en la ventana, se obtiene comparando con $\rho\pm d$ para $d=2(1+\delta_A)H/P$ mediante (MaxSinc), exactamente como en (ConoSinc). Se pagan los errores en probabilidad absoluta.

Queda entonces un número acotado de desplazamientos óptimos de ese par porque son congruentes módulo el período. Cada uno es óptimo en un intervalo cerrado de pendientes por comparación de funciones afines, y el conjunto de todas las trayectorias óptimas del par es constante en el interior de ese intervalo. En efecto otra función de pendiente distinta no podría alcanzar allí la misma altura sin superarla en uno de los dos lados. Como el número de intervalos y de sus extremos está acotado, en alguno de sus interiores hay una cantidad $\ge c_7 H$ de masas exitosas para $H$ grande. En ese interior, de longitud al menos $c_8 H/P$, se conserva la misma colección $\mathcal C$ y por tanto el minorante $c_1s$.

Finalmente cubrimos la ventana determinista por una malla de paso a lo sumo $c_8 H/(4P)$ con un número acotado de celdas iguales. El intervalo anterior contiene alguna celda cerrada de la malla. Por unión existe una celda determinista de longitud al menos $c_3 H/P$ en que la afirmación tiene probabilidad al menos $c_4$. Así queda demostrada la extensión, sin condicionar en una pendiente elegida por los relojes.

### 12.3. Criterio por cantidad de marcas comunes

En el sentido de §6, bajo (CU) la potencia $p$ equivale también a
$$
 \boxed{\displaystyle
 \frac1s\mathbb E\mathcal N_s(k/P)\longrightarrow0
 \qquad(P^{4/3}=o(s),\quad s=o(P^{2p/(p+1)})).}
\tag{Pivotes}
$$
La suficiencia se sigue de (MuchosPivotes) tomando la masa entera más cercana al centro del récord. Para la necesidad, una marca común a todos los óptimos fuerza que los dos caminos seleccionados en (Opuestos) se encuentren. En el muestreo de la recta determinista son óptimos entre sus respectivos extremos, y las ramas compatibles hasta la marca dan el mismo origen. Se aplica (Opuestos) y Cauchy–Schwarz con el mayorante por el máximo número de cobros en duración $s$, que tiene segunda norma $O(s)$ en esta ventana por la misma cota de palabras. No se deduce del criterio que el número de cobros en un óptimo ordinario sea sublineal. Se requiere la intersección de los cobros de todos los óptimos entre todos los pares de residuos.

## 13. Una prueba estática con dos máximos ordinarios

**Equivalencia bajo (CU).** Usamos una sola observación en dos masas enteras $k<l$ de un anillo par de período $P$. Sean $h^k,h^l$ directos ordinarios enteros en equilibrio conjunto con los mismos relojes. Tomamos independientemente una pareja de máscaras $b^k,b^l$ en equilibrio conjunto para las actualizaciones traspuestas con los mismos relojes. Las dos parejas se muestrean en la ley ordinaria, cada una ordenada en gradientes y cíclicamente invariante. Se puede usar la construcción por reflexión de §8. La independencia es **entre orientaciones**. Las dos máscaras mantienen su dependencia exacta. Para $j=k,l$ ponemos
$$
 L_j=\arg\max_{i\bmod P}(h_i^j+b_i^j),\qquad
 p_i^j=[1+\max(h_i^j,h_{i-1}^j)+b_i^j-\max_x(h_x^j+b_x^j)]^+ .
$$
Consideramos las tres cantidades
$$
 A_{kl}=\mathbb P(L_k\cap L_l\ne\varnothing),\qquad
 A_{kl}^*=\mathbb P(L_k=L_l,\ |L_k|=1),\qquad
 B_{kl}=\mathbb E\#\{i:p_i^k p_i^l>0\}.
$$

Para $2<p\le3$, $\nu=2/(p+1)$, se cumple
$$
\boxed{\displaystyle
 \Delta_b(r)=O(b^p)
 \quad\Longleftrightarrow\quad
 A_{kl}\to0\quad\text{si }P^\nu=o(l-k),\quad l-k=o(P) .}
\tag{GanadorComun}
$$
La uniformidad es local en las dos pendientes $k/P,l/P$. El criterio vale igualmente con $A_{kl}^*$ o $B_{kl}$, y se puede tomar cualquier elección fija de las leyes indicadas. En particular para $p=3$ basta descartar un sitio ganador simultáneo y único con probabilidad macroscópica al separar las masas por mucho más que $\sqrt P$. No se pide una tasa de decaimiento ni se observa ninguna marca en el criterio con $A_{kl}^*$.

### 13.1. Comparación de los tres experimentos

Se tiene, con constantes locales en las pendientes,
$$
 A_{kl}^*\le A_{kl}\le B_{kl}\le C\sqrt{A_{kl}},
 \qquad A_{kl}^*\ge c A_{kl}^2 .
\tag{CompararComun}
$$
La segunda desigualdad usa que una marca en cualquier ganador eleva estrictamente el máximo. Para la tercera, sean $N_j=\#\{i:p_i^j>0\}$ y $W=\mathbf1_{\{L_k\cap L_l\ne\varnothing\}}$. Si $W=0$ y una marca eleva ambos máximos entonces $W$ se vuelve uno. Si $W=1$ sólo se lo puede perder al elevar alguno de los máximos, pues de lo contrario se conservan todos los ganadores antiguos. En una actualización directa de $i$, por tanto,
$$
 \nabla_i W
 \ge\mathbf1_{\{p_i^k p_i^l>0\}}
 -W\big(\mathbf1_{\{p_i^k>0\}}+\mathbf1_{\{p_i^l>0\}}\big).
$$
Se usa estacionariedad de la pareja de directos con la máscara quieta, se suma en $i$ y se aplica Cauchy–Schwarz con $\mathbb E N_j^2\le C$ por [multilineas.md](multilineas.md) §25 (ConteoTres), pues la orientación opuesta es independiente y las ganancias son enteras.

Para la última desigualdad, al inicio de un intervalo de duración $\delta\le1$ en que sólo evolucionan los directos, sobre $W=1$ elegimos un ganador común $x$ por una regla fija. Pedimos que no haya aumentos de ninguno de los dos máximos y que no se actualicen $x,x+1$. La probabilidad conjunta de $W=1$ y esas condiciones es al menos $A_{kl}-C_1\delta$. En efecto el número medio de aumentos está acotado por $\delta\mathbb E(N_k+N_l)$ por compensación y los dos sitios pedidos se fijan con los datos iniciales. Al insertar una marca de $x$ en cualquier instante interior, la única fila que cambia al final es $x$, pues no se actualizó $x+1$. Se obtiene por tanto el mismo ganador único para las dos pendientes. Por inserción de Poisson, la probabilidad de ese resultado al final es al menos $\delta(A_{kl}-C_1\delta)$. Para justificar que se está minorando una probabilidad, en la realización con la marca insertada se suman los posibles borrados que dan el suceso previo. Puede haber a lo sumo uno, ya que el sitio es el ganador único final y sólo se lo actualizó una vez. La distribución final es ordinaria. Esto demuestra la última desigualdad eligiendo $\delta=A_{kl}/(2C_1)$ con $C_1\ge1$.

### 13.2. Necesidad mediante dos velocidades

Bajo la potencia $p$ en una ampliación compacta, escribimos $G=l-k$, $r_j=j/P$, $c_j=v'(r_j)$ y
$$
                   s=\frac{P}{3(c_l-c_k)}\asymp\frac{P^2}{G}.
$$
Se usó (CU). En la ventana de (GanadorComun) se tiene $s/P\to\infty$ y $s=o(P^{2-\nu})$. Montamos los directos desde cero y las máscaras desde $s$, independientes de los relojes de la losa. Ambas orientaciones usan la misma realización de esa losa en sus sentidos respectivos. A todo tiempo determinista $u$ las dos parejas en el corte son independientes entre sí y tienen su distribución estacionaria de gradientes. Denotamos por $L_j(u)$ los conjuntos de ganadores en ese corte. Cada ganador pertenece a una trayectoria óptima completa para el máximo con las dos primas de frontera en la masa $j$. En particular su antecesor inicial puede tomarse en $L_j(0)$.

Para todo $\epsilon>0$ fijo y $s/10^m\le u\le s$ con $m$ fijo, fuera de un evento de probabilidad $o(1)$ uniforme en **cada tiempo determinista** del intervalo, todos los óptimos desde el directo de masa $j$ hacia todos los destinos a tiempo $u$ tienen
$$
                   |n-c_j u|\le\epsilon P \qquad (j=k,l).
\tag{DosVelocidades}
$$
Damos una justificación que no necesita $u^\xi$ comparable a $P$, donde $\xi=(p+1)/(2p)$ y $2-\nu=1/\xi$. El rango corregido de cada entrada tiene norma de orden fijo $O(P^\nu)$ por (GlobalN) de [multilineas.md](multilineas.md) §16.1. Esto es $o(G)$ por hipótesis. Para la parte superior usamos $r_j\pm d$ con $d=\theta G/P$. Los excesos de los máximos globales sobre $u v(r_j\pm d)$ son $o_{\mathbb P}(G)$ uniformemente. De hecho, en ventanas de ancho $u^\xi$ se usa (Clon) para una excedencia y (VenN) a potencia $p$, con escala $u^{1/p}$. Para $b=G/P^\nu\to\infty$ se tiene
$$
 u^{1/p}\asymp_m P^\nu b^{-1/p},\qquad
 1+P/u^\xi\le C_m(1+b^\xi).
$$
La unión sobre las ventanas cuesta sólo esa potencia de $b$, que se paga con la cola exponencial o con cualquier momento fijo suficientemente grande. El déficit hacia todos los destinos desde la recta es también $o_{\mathbb P}(G)$ por los puentes simultáneos a potencia $p$ en cada ventana de radio $u^\xi$. Se usa el árbol directo de §2 con esa escala, tomando el centro opuesto sobre la característica para cada ventana. Se tiene $P/u^\xi\to\infty$, y se unen los fallos de acceso menores que cualquier potencia inversa de $u$ y los costos de norma arbitrariamente alta a escala $u^{1/p}$. El número de ventanas es también polinómico en $u$ porque $u\gg_m P$.

Por (CU), cualquier camino con $|n-c_j u|>\epsilon P$ pierde al menos
$$
 \epsilon dP-C u d^2-o_{\mathbb P}(G)
 \ge (\epsilon\theta-C'\theta^2)G-o_{\mathbb P}(G)
$$
frente al candidato desde la recta, incluso pagando el rango del perfil. Se toma $\theta$ pequeño según $\epsilon$. Esto prueba (DosVelocidades).

En el suceso de (DosVelocidades), si hay ganador común a tiempo $u$ entonces existen $x\in L_k(0),y\in L_l(0)$ tales que
$$
                  d_P(x-y,(c_l-c_k)u)\le2\epsilon P .
$$
No se pide independencia de esos dos conjuntos respecto de los controles durante la losa. Para cada par dado de residuos esta condición ocupa una fracción $\le C\epsilon$ de $[0,s]$, pues $(c_l-c_k)s=P/3$. Integrando primero la inclusión y quitando el indicador de éxito en su mayorante, por estacionariedad en cada corte,
$$
 A_{kl}\le10^{-m}+o(1)+C\epsilon\,\mathbb E\big[|L_k(0)|\,|L_l(0)|\big]
 \le10^{-m}+o(1)+C'\epsilon .
$$
La última cota es de nuevo (ConteoTres) por Cauchy–Schwarz. Después del límite en los períodos se toma $\epsilon\downarrow0$ y $m\to\infty$. Esto prueba la necesidad incluso en presencia de empates.

### 13.3. Suficiencia mediante las marcas comunes

En el fallo tomamos el intervalo determinista de §12.2 y las dos masas enteras más separadas dentro de él, con $l-k\asymp H$. Entonces $l-k=o(P)$ y $P^\nu=o(l-k)$ porque $P\asymp\sqrt{tH}$ y $t/H^p\to0$. En la misma losa completa de duración $s=(2C_A+1)t$ usamos las dos parejas ordinarias independientes en sus fronteras, evolucionadas como en §13.2. Por §12.2, con probabilidad al menos $c_4$ hay al menos $c_1s$ marcas que **todo** óptimo en ambas pendientes debe cobrar. Cada una de esas marcas, al borrarla, disminuye estrictamente los dos máximos con las primas ordinarias. La identidad de inserción de Poisson implica
$$
 c_1c_4s
 \le\mathbb E\sum_{e}
       \mathbf1_{\{Y_k>Y_k^{\setminus e},\ Y_l>Y_l^{\setminus e}\}}
 =\int_0^s\mathbb E\#\{i:p_i^k(u)p_i^l(u)>0\}\,du=s B_{kl},
$$
donde $Y_j$ es el máximo con ambas fronteras en toda la losa. En un corte determinista la ganancia de inserción se calcula con el directo justo antes del corte y la máscara de las marcas posteriores. La ley conjunta es la ordinaria de las dos orientaciones. Así $B_{kl}\ge c>0$ y por (CompararComun) también $A_{kl}^*\ge c'>0$. En realidad se obtienen los mismos minorantes para **cada pareja** de masas del intervalo de §12.2. Esto contradice cualquiera de las tres condiciones y completa (GanadorComun). Para la potencia tres se vuelve a (Objetivo) como en §6. La nueva condición estática sigue sin demostrarse de manera independiente.

### 13.4. Un mismo ganador único para todas las masas intermedias

El evento de §12.2 da una propiedad más fuerte. Supongamos el fallo y tomemos $k,l$ como en §13.3. Construimos en cada orientación una cadena conjunta estacionaria para **todas** las masas de $k$ a $l$, con los mismos relojes dentro de cada cadena y manteniendo la independencia entre orientaciones. Entonces
$$
 \boxed{\displaystyle
 \mathbb P\big(\exists x:\ L_j=\{x\}\text{ para cada }k\le j\le l\big)\ge c_*>0.}
\tag{GanadorBloque}
$$
En consecuencia (GanadorComun) también vale sustituyendo $A_{kl}$ por la probabilidad de (GanadorBloque). La necesidad se sigue por inclusión. Para la suficiencia se necesita uniformidad en el número de masas al pasar del evento de §12.2 a un corte ordinario.

**Prueba.** Trabajamos en la losa completa de duración $s$ de §12.2. Para cada marca de sitio $i$ y tiempo $u$, sea $u'$ el instante siguiente al de la marca en que suena $i$ o $i+1$, truncado al final de la losa. Si la marca es común a todos los óptimos de todas las masas de $k$ a $l$, entonces en **todo** el intervalo $(u,u')$ se tiene $L_j(v)=\{i\}$ para cada una de esas masas. En efecto cada trayectoria óptima con los perfiles de frontera debe cobrar la marca y por tanto estar en $i$ justo después de ella. No puede abandonar esa fila antes de $u'$. Todo ganador del corte se completa a una trayectoria óptima por trasposición. Los intervalos abiertos de las distintas marcas comunes son disjuntos, pues pertenecen sucesivamente a una misma trayectoria y no puede cobrar otro premio antes de $u'$.

Para una constante $\delta>0$ pequeña se tiene con probabilidad $1-o(1)$ que **ninguna** trayectoria cobra $c_1s/2$ o más marcas con $u'-u<\delta$, donde $c_1$ es la constante de §12.2. Basta la siguiente estimación de palabras. Desde un origen fijo, leyendo hacia delante y estando en $i$, se consulta siempre la próxima marca de $i$ o de $i+1$, incluso si se omite. Se codifica por un bit en cada consulta la decisión de avanzar cuando la marca sea de $i+1$, quedándose obligatoriamente si es de $i$. A palabra determinista fija, extendiendo los relojes después de $s$, las esperas entre consultas son independientes de ley exponencial de tasa dos. Esto se obtiene aplicando la independencia de los incrementos después de cada consulta. Para $n=\lceil C s\rceil$ con $C$ grande, la probabilidad de que alguna trayectoria alcance $n$ consultas en la losa es a lo sumo
$$
 P\,2^n\,\mathbb P(\operatorname{Pois}(2s)\ge n)=o(1).
$$
Para las demás trayectorias se consideran las mismas $P2^n$ palabras. Si una de ellas cobra $c_1s/2$ marcas o más con $u'-u<\delta$, al menos $c_1s/2-1$ esperas entre sus primeras $n$ consultas son menores que $\delta$. Sólo se puede perder la última por el truncamiento. La probabilidad queda acotada por
$$
 P\,2^{2n}\,(1-e^{-2\delta})^{\lfloor c_1s/2\rfloor-1}=o(1)
$$
eligiendo $\delta$ suficientemente pequeña, pues $P=O(s)$. Ningún condicionamiento por optimalidad se usa en estos dos cálculos.

Al intersectar con el evento de §12.2 queda probabilidad al menos $c_4/2$ y se cubre una longitud de tiempo $\ge\delta c_1s/2$ por los intervalos abiertos anteriores. En cada corte determinista la ley conjunta de las dos cadenas es la ordinaria independiente entre orientaciones. Integrando el indicador en el tiempo y dividiendo por $s$ resulta (GanadorBloque) con $c_*=\delta c_1 c_4/4$. La misma demostración da ese minorante para toda subcadena determinista de las masas indicadas.

