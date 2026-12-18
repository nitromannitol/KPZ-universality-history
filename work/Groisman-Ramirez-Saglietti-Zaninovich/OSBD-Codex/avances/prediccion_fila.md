# Lo que predice una corriente sobre la tasa de salida de una fila lejana

**12 de diciembre de 2026.** Se trabaja bajo (CU) en un intervalo abierto. Todos los controles se entienden localmente uniformes, dejando un compacto interior ampliado para desplazar las pendientes. El muestreo es el de un instante ordinario del equilibrio estacionario bilateral de [A], sin sesgo de Palm. Los tests de §§1–6 se formulan con una sola pendiente. La pareja acoplada interviene en la prueba de suficiencia y en la versión de Palm de §7.

## 1. Enunciado

Sea $J_i^r(u,v]=h_i^r(v)-h_i^r(u)$ la corriente de altura en la fila $i$ para la pendiente $r$. La corriente bilateral se ancla en cero. Denotamos por $\mathcal A_i^r$ la sigma-álgebra de todos sus incrementos. Con $\eta_i=h_{i-1}-h_i$, $f(x)=1+x^+$ y $m\ge1$, definimos
$$
q_m^r(u)=\mathbb E[f(\eta_m^r(u-))\mid\mathcal A_0^r],\quad
a_m(r)=\mathbb E|q_m^r(0)-v(r)|,\quad
b_m^r=\mathbb E[J_m^r(0,1]\mid\mathcal A_0^r].
$$
Es la orientación de [G] §11.5 trasladada para dejar fija la fila de entrada. El índice $m$ mide distancia en filas. En particular $q_m$ es la **tasa de masa** predicha, mientras que la tasa de las marcas es uno.

**Teorema.** Para $2<p\le3$, escribamos
$$
\zeta=\frac{p-1}{2p},\qquad \xi=1-\zeta,\qquad
\gamma=\frac{\xi}{\zeta}=\frac{p+1}{p-1}.
$$
Son equivalentes los siguientes controles en cada compacto interior $K$.

1. $\Delta_b(r)\le C_K b^p$ para $b>0$ pequeño.
2. $\sup_{r\in K}a_m(r)\le C_K m^{-\zeta}$.
3. La familia $m^\zeta(q_m^r(0)-v(r))$ es ajustada para $r\in K$ y $m\ge1$.
4. La familia $m^\zeta(b_m^r-v(r))$ es ajustada en el mismo sentido.

Con $p=3$ esto caracteriza (Objetivo) de [I] por una predicción escalar a escala $m^{-1/3}$. No se deduce aún esa tasa de (CU). El paso de 3 o 4 a 1 evita toda hipótesis de integrabilidad uniforme a la escala postulada.

## 2. El operador de una fila y la información disponible

Sea $\mathcal F_i$ la sigma-álgebra de los relojes completos de las filas $j\le i$. Por [A] §3 y unilateralidad, $\mathcal A_i^r\subset\mathcal F_i$ módulo nulos. En efecto, al condicionar en las marcas de una losa pasada desde un arranque estacionario independiente, la distribución de un gradiente en $i$ sólo utiliza las filas hasta $i$. Al extender la losa se recuperan los indicadores del gradiente por la construcción como función del pasado. Se aplica primero en instantes racionales.

Dada la corriente de entrada $A$, [A] (Cola) da en una fila de reloj independiente $N$
$$
U_N A(t)=\sup_{s\in N,\ s\le t}\{A(s)+1+N(s,t]\},\qquad
\mathcal Q_N A(t)=U_N A(t)-U_N A(0).
$$
La diferencia $A(t)-U_N A(t)$ es el gradiente de esa fila. Es invariante al sumar una constante a la entrada. Para la ley estacionaria $\pi_r$ de la corriente anclada, pongamos
$$
Kg(A)=\mathbb E_N g(\mathcal Q_N A),\qquad
\phi(A)=\mathbb E_N f(A(0)-U_N A(0)).
$$
Se tiene $\pi_r K=\pi_r$ por traslación, $\pi_r\phi=v(r)$ por compensación y
$$
q_m^r(0)=K^{m-1}\phi(J_0^r),\qquad
a_m(r)=\|K^{m-1}(\phi-v(r))\|_{L^1(\pi_r)}.
\tag{Fila}
$$
Aquí $J_0^r$ en un argumento de función indica la trayectoria anclada. Se itera con relojes nuevos en cada fila. En particular $a_m$ es no creciente. Para un predictor a tiempo $u$ se traslada el ancla a $u$. Sólo hacen falta los incrementos hasta $u$.

La misma iteración justifica sustituir $\mathcal A_0^r$ por $\mathcal F_0$ o por las dos corrientes de entrada de pendientes acopladas cuando predecimos una salida marginal. Las filas $1,\ldots,m$ son independientes de **toda** $\mathcal F_0$. En la filtración que revela esa sigma-álgebra y las marcas de las filas siguientes hasta el presente, el integrando con el gradiente izquierdo es predecible. Compensando primero con el integrando truncado y aplicando convergencia monótona,
$$
\mathbb E[J_m^r(u,u+w]\mid\mathcal F_0]
=\int_u^{u+w}q_m^r(z)\,dz.
\tag{Comp}
$$
La condición 2 implica 3 y 4 por estacionariedad, (Comp) y Markov. En una pareja ordenada $r_0<r_1$, la diferencia $Q_m=q_m^{r_1}-q_m^{r_0}$ es no negativa y de media $\nu=v(r_1)-v(r_0)$, pues las dos proyecciones admiten la misma sigma-álgebra.

## 3. De la presión a la tasa de predicción

Supongamos 1. Tomemos $s=m/4$ y dos perfiles de equilibrio independientes de pendiente $r$ en $-s$, el verdadero y una copia independiente de todo. Propaguemos ambos hasta cero con **todos** los mismos relojes futuros. Denotemos los gradientes finales por $\eta,\widehat\eta$. Por [G] (DisM), en el segundo régimen, para un intervalo $I$ de longitud $\lceil s^\xi\rceil$,
$$
\mathbb E\sum_{i\in I}|\eta_i-\widehat\eta_i|\le C s^{1/p}.
$$
Aquí y en lo que sigue basta $s\ge1$. Recordamos por qué se aplica ese paso. Las escalas de [G] son $B_s=s^{1/p}$, $R_s=s^\xi$ y $\alpha_s=R_s/s$. La cota (EspP) de [F] da oscilación centrada de norma $l$ a lo sumo $C_l n^{2/(p+1)}$ sobre $n$ sitios, incluyendo el máximo por división diádica y elección de un momento auxiliar grande. En particular vale $C_l B_s$ en $I$. El control de orígenes (OriM) se obtiene comparando las inclinaciones $r\pm\epsilon k \alpha_s$ con $r$ mediante [F] (DosC). En los anillos de radio $2^j kR_s$ se absorben las oscilaciones de orden $(2^jk)^{2/(p+1)} B_s$ en el costo de orden $2^j k^2 B_s$. Se obtiene error $C_l k^{-l}$ para todo $l$.

Para ver el paso a la suma se pueden tomar como comparadores dos equilibrios de pendientes $r\pm D k \alpha_s$ con los mismos relojes, $D$ grande fijo. Hasta $D k \alpha_s$ pequeño se aplica (OriM) también a ellos por uniformidad de 1. Por la curvatura inferior, el origen del comparador superior en el extremo derecho queda a la izquierda de los de las dos versiones en el extremo izquierdo, y simétricamente para el inferior, salvo error $C_l k^{-l}$. Se incluyen los dos extremos de las alturas cuyos incrementos forman $I$. La monotonía de los orígenes extremos y el intercambio de colas al cruzarse dan el encajonamiento de cada gradiente. La suma de las diferencias queda dominada por la suma de los anchos, de segunda norma $\le C(1+k)B_s$ por (EspP) y el cambio de media. Se suma por primer éxito en $k$ diádico usando Cauchy–Schwarz. En el fallo final se usa la cota $C|I|$ de segunda norma y $l$ grande. Esta variante usa la uniformidad en un entorno.

El par es invariante por traslación espacial, luego
$$
\mathbb E|\eta_m-\widehat\eta_m|\le C s^{1/p-\xi}=C s^{-\zeta}.
$$
La copia $\widehat\eta_m$ todavía puede depender de $\mathcal F_0$ por las marcas comunes. En la **copia** reemplazamos sólo los relojes de filas $i\le0$ en la losa por otros independientes y llamamos $\widetilde\eta_m$ al resultado. Este último es independiente de $\mathcal F_0$. Para que cambie el gradiente en $m$ se requiere una cadena de al menos $m-1$ filas desde la punta en tiempo $s$, de probabilidad $O(e^{-c_1m})$ por el cono de Poisson. Los segundos momentos de las dos copias son acotados por (EspP). Por contracción condicional y la propiedad de Lipschitz de $f$,
$$
a_m(r)\le\mathbb E|f(\eta_m)-f(\widetilde\eta_m)|\le C m^{-\zeta}.
$$

## 4. De una predicción ajustada a la presión

Supongamos que 1 falla. Usamos [auditoria_vacio.md](auditoria_vacio.md) §§1–5, con el siguiente cambio de letra para reservar $m$ al número de filas. A lo largo del récord,
$$
M_*=\Delta_b(\rho)/b^p\longrightarrow\infty,\quad
H=1/b,\quad t=H^p/M_*,\quad R=\sqrt{tH},\quad d=H/R\to0 .
$$
Para constantes fijas $l,h,\pi>0$, con $r_0=\rho$, $r_1=\rho+ld$, las dos corrientes de entrada coinciden en todos los incrementos de $(0,w]$, $w=\lfloor hR/2\rfloor$, con probabilidad al menos $\pi$. En efecto se traslada (1) de esa nota al bloque que termina en cero y se usa el cono de §7. Llamemos $E$ al evento de coincidencia de las corrientes. El evento $E$ es medible en las entradas. Se tiene $\nu w\ge c_2 H$ por (CU).

Fijemos $0<\epsilon<1$, $s=\epsilon t$, $m=\lfloor v'(\rho)s\rfloor$. Para $r=r_0,r_1$ y $u$ determinista,
$$
Y_r(u)=h_m^r(u+s)-h_0^r(u)+rm-v(r)s,\qquad
\mathbb E Y_r(u)=0,\qquad
\|Y_r(u)\|_1\le C\epsilon^{1/3}H.
\tag{Puente}
$$
Las alturas no se reanclan dentro de la losa. En acceso, la parte negativa se controla con el puente desde $(0,u)$ y (2) de [auditoria_vacio.md](auditoria_vacio.md). Basta esa cota en $\rho$, con error de redondeo $O(1/s)$. En efecto, al cambiar el centrado a $r_1$ el costo adicional es
$$
|s(v(r_1)-v(\rho))-(r_1-\rho)m|\le C(s d^2+d)\le C(\epsilon H+d).
$$
En falta de acceso, el camino vertical en $m$ y la suma de los gradientes iniciales hasta $m$ dan costo medio $O(se^{-c_3s})$ por independencia de los relojes de la losa. Se usa $H^+$ sólo para momentos. La media cero convierte el control de la parte negativa en el de primera norma. La constante es uniforme en $\epsilon$, una vez avanzado el índice según $\epsilon$.

Por resta exacta,
$$
J_m^r(s,s+w]=J_0^r(0,w]+Y_r(w)-Y_r(0).
$$
Multiplicamos la diferencia de estas identidades por $\mathbf1_E$, tomamos medias y aplicamos (Comp). Resulta
$$
0\le\mathbb E\left[\mathbf1_E\int_s^{s+w}Q_m(z)\,dz\right]
\le 4C\epsilon^{1/3}H.
\tag{Salida}
$$
Fijamos $\epsilon$ pequeño para que la última cota sea a lo sumo $\pi\nu w/4$. Integrando $\mathbf1_{\{Q_m(z)>\nu/2\}}\le 2Q_m(z)/\nu$ sobre $E$ y usando luego estacionariedad **sin** el indicador de $E$ se deduce
$$
\mathbb P\{Q_m(0)\le\nu/2\}\ge\pi/2.
\tag{Baja}
$$
Idéntico argumento para los $w$ promedios sobre intervalos unitarios consecutivos da $\mathbb P\{b_m^{r_1}-b_m^{r_0}\le\nu/2\}\ge\pi/2$. La no negatividad es esencial en ambos pasos. En particular alguna de las dos marginales se aparta de su media al menos $\nu/4$ con probabilidad al menos $\pi/4$. Pero
$$
m^\zeta \nu\asymp_\epsilon t^\zeta d
=\left(H^p/t\right)^{1/(2p)}=M_*^{1/(2p)}\longrightarrow\infty .
$$
Se contradice tanto 3 como 4. Primero se fijaron los parámetros del hueco, después $\epsilon$ y por último el índice. No se ha condicionado el puente en un evento de las corrientes. Esta dirección usa el puente bajo las cotas del récord, sin la potencia buscada, sin (Pol) y sin el control de tubos.

Por [F] (EspP) y el sentido difícil de [auditoria_vacio.md](auditoria_vacio.md), 1 equivale al ajuste de $\delta^\gamma J_\delta$. Por tanto, en particular para $\gamma=2$, bastaría excluir (Baja) cuando $\delta m^\zeta\to\infty$ localmente uniformemente.

**Promedios en una longitud por escala.** En 4 se puede reemplazar $b_m^r$ por
$$
L_m^{-1}\mathbb E[J_m^r(0,L_m]\mid\mathcal A_0^r],\qquad 0<L_m\le C_0 m^\xi
$$
para cualquier sucesión determinista común a las pendientes. En el sentido directo se usan (Comp) y Jensen. En la contradicción, $w/m^\xi\asymp_\epsilon M_*^{1/(2p)}\to\infty$. Caben $\lfloor w/L_m\rfloor$ ventanas completas en $(s,s+w]$. Por positividad de $Q_m$ se descarta el resto en (Salida) y se pierde un factor $1+o(1)$ en la proporción de tiempo cubierta. La misma prueba da (Baja) para el promedio con probabilidad al menos $\pi/3$.

## 5. Basta un dato binario de la entrada

Se puede eliminar del test tanto el condicionamiento bilateral como el par de entradas. Para un entero $w\ge1$ sea
$$
X_r(w)=J_0^r(0,w]-v(r)w,\qquad
C_r(m,w,z)=\mathbb E\left[
\mathbf1_{\{X_r(w)>0\}}(f(\eta_m^r(z-))-v(r))\right],
$$
donde el único dato de entrada es si el incremento supera su media. Por proyección y (Fila), $|C_r(m,w,z)|\le a_m(r)$. Recíprocamente, para obtener 1 basta una cota **superior** de orden $m^{-\zeta}$ sobre $C_r$ incluso si se exige sólo en
$$
m^\xi\le w\le D m^{3/4},\qquad
|z-m/v'(r)|\le 2w .
\tag{Ventana}
$$
Se pide para cada $D$ fijo, con constante que puede depender de $D$.

En las escalas de §4, la igualdad de las dos entradas sobre $E$ da
$$
\mathbb E|X_{r_0}(w)|+\mathbb E|X_{r_1}(w)|\ge \pi\nu w .
$$
Para la marginal con mayor primera norma, $\mathbb E X_r(w)^+=\tfrac12\mathbb E|X_r(w)|$ por centrado. Así (Comp) y (Puente) implican
$$
\int_s^{s+w} C_r(m,w,z)\,dz
\ge \tfrac12\mathbb E|X_r(w)|-2C\epsilon^{1/3}H\ge c_4 H
$$
si $\epsilon$ es suficientemente pequeño. Como $|s-m/v'(r)|\le C(1+\epsilon R)$, podemos fijarlo para que todo el intervalo cumpla la condición en $z$. Además $w/m^\xi\asymp_\epsilon M_*^{1/(2p)}\to\infty$. La cota cuadrática da $w=O_\epsilon(m^{3/4})$. Para obtener $w\le m^{3/4}$ eventualmente basta [G] (Pol), que da $t/H^2\to\infty$. Sin usar (Pol) se elige simplemente $D$ según el $\epsilon$ ya fijado. En ambos casos el promedio es al menos $c_4 H/w\gg m^{-\zeta}$, contradicción.

Esta prueba también funciona con el incremento de salida centrado en un intervalo unitario, sumando sobre los mismos $w$ intervalos de §4. Es importante que la ventana de entrada sea anterior a la observación de salida, como ocurre para $m$ grande en (Ventana) ya que $v'(r)$ está separado de cero y uno.

## 6. Una pregunta sobre el ruido nuevo de la cola

Denotemos $g_m=K^{m-1}(\phi-v(r))$ y $x^\pm=\max(\pm x,0)$. La caída de primera norma tiene una fórmula de un paso,
$$
a_m-a_{m+1}=2\int\min\{K(g_m^+),K(g_m^-)\}\,d\pi_r=:D_m(r).
\tag{Canc}
$$
En efecto $\pi_r K|g_m|=\pi_r|g_m|$ y la resta entre la suma y el valor absoluto de la diferencia de dos números positivos es dos veces su mínimo. Dadas las entradas, el mínimo mide cuánta masa de ambos signos se obtiene variando únicamente un nuevo reloj.

Una **estimación suficiente abierta** para $\gamma=2$ es
$$
D_m(r)\ge c\,a_m(r)^4
\quad\text{si}\quad m^{1/3}a_m(r)\ge C_0 .
\tag{Ruido}
$$
Bastaría en promedio en el siguiente sentido. Si el objetivo falla, hay pendientes y enteros $n\to\infty$ con $n^{1/3}a_n\to\infty$. En la mitad final $\lceil n/2\rceil\le m<n$ se tiene uniformemente $m^{1/3}a_m\to\infty$. Sin embargo,
$$
3\sum_{m=\lceil n/2\rceil}^{n-1}\frac{D_m}{a_m^4}
\le\sum_{m=\lceil n/2\rceil}^{n-1}(a_{m+1}^{-3}-a_m^{-3})
\le a_n^{-3}=o(n).
$$
Por tanto una cota inferior positiva para el promedio de esos cocientes en el régimen indicado ya excluye el fallo. Con $4$ reemplazado por $\gamma+2$ y $1/3$ por $1/(\gamma+1)$ la misma prueba da la potencia correspondiente para $2\le\gamma<3$.

Hay una prueba suficiente por dos réplicas de una fila. Si $\widetilde A,\widehat A$ son salidas de dos relojes independientes con la misma entrada $A\sim\pi_r$, el integrando condicional
$$
\mathbb E\!\left[\min\{|g_m(\widetilde A)|,|g_m(\widehat A)|\}
\mathbf1_{\{g_m(\widetilde A)g_m(\widehat A)<0\}}\mid A\right]
$$
es a lo sumo $2\min\{K(g_m^+),K(g_m^-)\}$, separando los dos órdenes de los signos. Un minorante de su media de orden $a_m^4$ en el régimen de (Ruido) sería suficiente.

**Límite del argumento.** En la orientación con salida fija, $a_m$ es la norma de la proyección de $f(\eta_0^r)-v(r)$ sobre $\mathcal F_{-m}$. Por trivialidad de la cola de los relojes independientes tiende a cero para cada $r$, sin tasa. Por [G] (Pol) y §3 se obtiene localmente $O(m^{-(p_0-1)/(2p_0)})$, con $2<p_0<3$. El cociente $B_s/R_s$ en §3 reproduce exactamente ese exponente. La normalización en (Canc) muestra la ganancia requerida. La independencia del nuevo reloj no da por sí sola un minorante de la masa de signos opuestos.

## 7. Ley de la entrada vista desde una unidad transmitida aguas abajo

En esta sección la entrada consiste en **ambas** corrientes estacionarias con los mismos relojes, de pendientes $\rho,\rho+\delta$. Su ley ordinaria es $\Pi$. Escribamos $\Pi^{*,m}$ para la ley de esas mismas entradas, centradas en el tiempo de una transmisión de la fila $m$ muestreada por **unidad de discrepancia**. Entonces
$$
Z_m=\frac{d\Pi^{*,m}}{d\Pi}=\frac{Q_m(0)}{\nu},\qquad
\nu=v(\rho+\delta)-v(\rho).
\tag{Dens}
$$
Para una prueba acotada de las entradas trasladadas a la marca, la definición de Palm suma sus valores multiplicados por las unidades que salen en cada marca de $(0,1]$ y divide por $\nu$. Se compensa en la filtración de §2, en la que la totalidad de la entrada ya está revelada. Integración y estacionariedad dan (Dens). No se elige una marca uniformemente entre las que transmiten.

Para $\gamma=2$ obtenemos la equivalencia entre (Objetivo) y la siguiente propiedad localmente uniforme.
En cualquier sucesión $\delta\to0$, $m\delta^3\to\infty$, si unos eventos $E_m$ de las dos entradas satisfacen $\Pi^{*,m}(E_m)\to0$, entonces $\Pi(E_m)\to0$. Es la **contigüidad de la ley ordinaria respecto de la de Palm proyectada**. La dirección de la implicación importa.

En efecto, bajo (Objetivo) el teorema con $p=3$ da incluso
$$
\|\Pi^{*,m}-\Pi\|_{\rm TV}=\tfrac12\mathbb E_\Pi|Z_m-1|
\le C/(\delta m^{1/3}).
$$
En sentido inverso, si falla (Objetivo) falla la potencia tres. En (Salida) se puede exigir $4C\epsilon^{1/3}H\le a\pi\nu w/2$ para cualquier $a>0$ fijo, achicando $\epsilon$ antes de avanzar en el récord. Como en (Baja), esto da $\Pi\{Z_m\le a\}\ge\pi/2$. Para cada $a=1/j$ elegimos un índice suficientemente avanzado para que además $m\delta^3\ge j$, $\delta\le 1/j$. Los eventos $\{Z_m\le1/j\}$ tienen masa de Palm a lo sumo $1/j$ y masa ordinaria al menos $\pi/2$. Esto demuestra la necesidad de una pérdida completa del peso relativo sobre una parte de masa positiva en caso de fallo.

**Una condición suficiente a distancia fija en la escala crítica.** Bastaría demostrar para algún $A>0$ fijo
$$
\lim_{\alpha\downarrow0}\limsup_{\delta\downarrow0}\sup_\rho
\Pi\{Z_{\lceil A\delta^{-3}\rceil}\le\alpha\}=0.
\tag{Pos}
$$
Para verlo, orientemos el tándem con salida fija. En esa realización $Z_k$ es la proyección de $d_0(0)/\nu$ sobre $\mathcal F_{-k}$, con $d_0=f(\eta_0^{\rho+\delta})-f(\eta_0^\rho)$. Por Jensen para $(2a-x)^+$ se tiene para $k\le m$
$$
2a\,\Pi\{Z_k\le 2a\}\ \ge\
\mathbb E_\Pi(2a-Z_k)^+\ \ge\
\mathbb E_\Pi(2a-Z_m)^+\ \ge\
a\,\Pi\{Z_m\le a\}.
$$
El primer miembro domina al último en la sucesión anterior con $k=\lceil A\delta^{-3}\rceil$, lo que contradice (Pos). No se afirma necesidad a $A$ fijo. El control obtenido de [G] (Pol) sólo garantiza la aproximación en variación total cuando $m\delta^{\gamma_0+1}\to\infty$.

**Un límite de esta vía.** Para cada $\delta>0$ y $m$ fijo, $Z_m>0$ casi seguramente. Se comprueba directamente. Dadas las dos entradas, hay infinitas llegadas de unidades en el pasado y la corriente baja tiene tasa asintótica $v(\rho)>1$. En una fila, para obtener $d_1(0)>0$, se puede dejar el reloj sin marcas desde un tiempo $-T$ con una llegada posterior de unidades y con altura alta de entrada en cero superior a la salida alta en $-T$. Con probabilidad positiva en el pasado del reloj esto último ocurre para algún $T$ entero fijo dada la entrada, pues la salida alta tiende a menos infinito hacia el pasado en el anclaje de (Cola). El intervalo sin marcas es independiente del reloj hasta $-T$ y fuerza gradiente alto positivo e inventario positivo. Para $m>1$ se aplica lo mismo a la última fila y se integra sobre las anteriores, cuyas entradas cumplen las propiedades requeridas casi seguramente. Este argumento pierde el factor $e^{-T}$ y no da (Pos). La mera positividad para cada distancia no justifica intercambiar los límites.
