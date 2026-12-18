# Transporte en la escala de Euler

**14 de diciembre de 2026.** En tiempo $\ell n$ las alturas tienen un error uniforme de transporte del orden de la escala característica, salvo pérdidas de potencia arbitrariamente pequeñas. Para dos equilibrios ordenados obtenemos además un encierro sin error vertical para las discrepancias.

## 1. Enunciado

Mantenemos $n,\ell\to\infty$, $n\le\ell^\nu$, $M=\sqrt\ell$, $D=M\sqrt{n/2}$, $r=r(1/\ell)$, $v=v(r)$ y $r_\xi=r-2D\xi/n$ de [212]. Las alturas en ley estacionaria ordinaria usan el ancla $h_0^{r_\xi}(0)=0$ y la versión continua a derecha. Para $i=\lfloor nx\rfloor$ y $u=\ell n t$ ponemos
$$
      E_\xi(x,t)=
          \frac{h_i^{r_\xi}(u)+ri-vu}{D}.
$$
Los tiempos pueden ser negativos. Fijamos $B\ge2$, $0<\epsilon<1/6$ y una lista determinista de índices $|\xi|\le B$ de cardinal $\le n^B$. Para todo $p\ge1$, salvo probabilidad $\le C_{p,B,\nu,\epsilon} n^{-p}$, simultáneamente en la lista y $|x|,|t|\le B$,
$$
           |E_\xi(x,t)-F_\xi(x-t)|\le C n^{-1/6+\epsilon}.        \tag{1}
$$
Incluso la norma de orden $p$ del supremo del error es a lo sumo $C_{p,B,\nu,\epsilon} n^{-1/6+\epsilon}$. En particular para listas fijas hay acoplamiento con $G_\xi(x-t)$ con error de potencia en probabilidad en cada compacto por [212]. No se requiere independencia de ese horizonte respecto de las evoluciones temporales del propio campo de Euler.

Para cada pareja $\xi<\eta$ de la lista escribimos
$$
        Z_i(u)=h_i^{r_\eta}(u)-h_i^{r_\xi}(u),\qquad
        \omega_i=\eta_i^{r_\xi}-\eta_i^{r_\eta}\ge0.
$$
Con el mismo tipo de fallo, para $a_n=\lceil n^{2/3+\epsilon}\rceil$ se tiene
$$
 Z_{\lfloor n(x-t)\rfloor-a_n}(0)
          \ \le\ Z_{\lfloor nx\rfloor}(\ell n t)\
          \le\ Z_{\lfloor n(x-t)\rfloor+a_n}(0) .                \tag{2}
$$
No se divide (2) por $D$. La desigualdad retiene información sobre un solo cambio en un gradiente.

## 2. Alturas en la malla

Para cada $r_\xi$ sea $c_\xi$ como en [212] y $v_\xi=v(r_\xi)$, $\ell_\xi=1/c_\xi$. Por [208, (7)] y la prueba de [212, (3)] se tiene uniformemente
$$
       |c_\xi/c-1|\le C_B n^{-1/2},\qquad
       |v_\xi-v-c(r_\xi-r)|
          \le |c_\xi-c|\,|r_\xi-r|\le C_B/(M n).                \tag{3}
$$
La segunda desigualdad usa los dos apoyos en la función convexa. Aquí $c=1/\ell$ y se invoca [208, (7)] sólo para las separaciones polinómicas. Para las más pequeñas se usa el encierro por apoyos vecinos como en [212].

En cada $|m|,|j|\le (B+2)n$ enteros,
$$
  \| h_j^{r_\xi}(\ell m)-h_{j-m}^{r_\xi}(0)-v\ell m+rm\|_q
                                              \le C_{B,\nu,q} M n^{1/3}
                                                \qquad(q\ge1).    \tag{4}
$$
Para $m\ne0$ leemos el incremento desde el tiempo más temprano al más tardío, cambiándole el signo si hace falta. En el sentido positivo el avance es $|m|$. Tomamos $K'=c_\xi\ell |m|$ y $\ell_\xi$ en [217, (1)]. Cuando $K'\ge1$, el término centrado en la característica de esa pendiente tiene norma $\le C M |m|^{1/3}$. El avance adicional respecto de $\lfloor K'\rfloor$ es de módulo $\le C_B(1+\sqrt n)$ por (3), con costo centrado de norma $\le C M(1+n^{1/4})$ por [216, (2)]. El centro se convierte de $v_\xi,r_\xi$ a $v,r$ con error $\le C_B M$ por (3). Los grados polinómicos para estas aplicaciones se amplían a una misma constante fija. Si $K'<1$ sólo queda $|m|=1$ para $n$ grande. En ese caso el máximo de una altura a duración $\ell$ se acota en momentos como se precisa a continuación.

Para todo $\xi$ de la lista, la corriente a un sitio en duración $\ell_\xi$ centrada por $v_\xi\ell_\xi$ tiene norma $\le C_q M$ por [217, (1)] con un avance, restando la oscilación espacial de ese avance en la salida. En duración $2\ell_\xi$ se suman dos incrementos con la misma ley. En un intervalo que comienza a tiempo fijo, la corriente en la columna se escribe como su conteo de Poisson de tasa uno más una suma no decreciente de los excesos $\eta_i^+$ en las marcas. Hasta duración $2\ell_\xi$ el exceso total tiene norma $\le C_q M$, restando el conteo y usando $2\ell_\xi |v_\xi-1|\le C_B M$ por [208, (4)]. Por la desigualdad maximal para el Poisson compensado (tomando un orden mayor que uno) resulta, para cualquier $a$ determinista,
$$
  \left\|\sup_{0\le s\le\ell}
       |h_j^{r_\xi}(a+s)-h_j^{r_\xi}(a)-vs|\right\|_q
                                                   \le C_q M .   \tag{5}
$$
Se usó $\ell\le 2\ell_\xi$ y $\ell |v-1|\le C M$. Junto con el costo de un gradiente esto cubre el paso restante de (4). No se pagó el tamaño de la ventana en unidades de tiempo uno, que puede ser mayor que cualquier potencia de $n$.

Al pasar de la malla $(j/n,m/n)$ a cualquier $(x,t)$ se usa (5) desde $a=\ell m$, $m=\lfloor nt\rfloor$, y se mueve la consulta de $F_\xi$ a lo sumo dos sitios. Cada desplazamiento de un sitio cuesta a lo sumo la magnitud de un gradiente más $|r|$ antes de dividir por $D$. Sus normas son $O_q(M)$ por [216]. Para (4) y (5) y los gradientes usados hay $O_B(n^{B+2})$ pruebas. Dividiendo por $D$, sumando sus momentos de orden $q$ y tomando $q$ suficientemente grande según $p,B,\epsilon$ se obtienen la cota de probabilidad y la de norma en (1).

## 3. Orden exacto en tiempo y espacio

Por la evolución y el acoplamiento ordenado de [212], $Z_i(u)-Z_{i-1}(u)=\omega_i(u)\ge0$. En una marca en $i$, $Z_i$ disminuye en
$$
          f(\eta_i^{r_\xi}(u-))-f(\eta_i^{r_\eta}(u-))\ge0,
                           \qquad f(z)=1+z^+ .
$$
En particular $Z$ es no decreciente en espacio y no creciente en tiempo. El orden se puede tomar simultáneo, primero en todos los tiempos racionales y después por continuidad a derecha.

Fijemos un intervalo de tiempos físicos $[\alpha,\beta]$ y un destino $j$ a tiempo $\beta$. Si $i_\xi,i_\eta$ son orígenes de los dos ganadores en el corte $\alpha$,
$$
                  Z_{i_\xi}(\alpha)\le Z_j(\beta)
                                             \le Z_{i_\eta}(\alpha). \tag{6}
$$
Basta evaluar la otra altura en el mismo camino en cada desigualdad. Para los tiempos $\alpha=\ell\min(0,m)$, $\beta=\ell\max(0,m)$ con $m$ entero en el rango de §2, cada uno de estos orígenes está a distancia $\le a_n/8$ de $j-|m|$ simultáneamente en todas las pendientes y $|j|\le (4B+8)n$, con el costo de fallo de §1. Para $K'\ge1$ aplicamos [217, (1)] a $K'$ de §2 con la traslación correspondiente, centrándonos primero en $j-\lfloor K'\rfloor$. La diferencia al centro requerido es $O_B(1+\sqrt n)$ y las normas de cualquier orden del radio son $\le C_q n^{2/3}$. Para $|m|=1$ y $K'<1$ usamos un argumento que no necesita extender [217] por debajo de uno.

En efecto, hacia un sitio fijo $j$ y desde un mismo corte inicial, el origen ganador mínimo sólo puede desplazarse a la izquierda al prolongar la duración. Si un origen anterior en la lista espacial gana en el destino más temprano pero todo ganador del más tardío arranca a su derecha, las dos trayectorias se encuentran a más tardar en el primer destino, pues la que continúa nunca avanza más allá de $j$. El intercambio de prefijos con la misma entrada da una contradicción. Se puede por tanto acotar el retroceso máximo a duración $\ell$ por el de duración $2\ell$, ya cubierto por [217]. En el otro sentido ningún origen está a la derecha de $j$. El caso $m=0$ es inmediato. Markov con orden grande y unión sobre la lista polinómica justifican el costo indicado.

Cuando $m\ge0$ aplicamos (6) directamente. Cuando $m<0$ tomamos destinos en tiempo cero
$$
                    j-m\ \pm\ \lfloor a_n/3\rfloor.
$$
Todos los orígenes desde tiempo $\ell m$ para el destino con signo menos están a la izquierda de $j$ y para el de signo más, a la derecha de $j$. Usamos en (6) la cota superior para el primero y la inferior para el segundo. De ambas maneras se obtiene en la malla el encierro por las posiciones $j-m\pm\lfloor a_n/2\rfloor$ del corte cero. Para pasar a todos los tiempos, $Z_j(\ell n t)$ se encierra entre las consultas en los dos tiempos vecinos de malla por monotonía temporal. La diferencia de las posiciones centrales respecto de $\lfloor n(x-t)\rfloor$ es a lo sumo dos. Aumentando el radio a $a_n$ se prueba (2).

## 4. Fuentes y alcance

Consultas del 14 de diciembre en la línea superior.

* El tomo I `../avances/objetivo_2/manuscrito_equilibrio.md`, `2e10e3e000ea06df`, cap. 26 §1, da el transporte ordinario por el perfil de entrada a tiempos de Euler. Dictamen favorable `../avances/objetivo_2/revision.md` §18, `4621712557d473e9`.
* El tomo VIII `../avances/objetivo_2/manuscrito_saltos.md`, `9566b0e75bf78ac0`, cap. 186 §§1–2, relaciona los signos espaciales y temporales por los caminos de las dos alturas. Dictámenes favorables `../avances/objetivo_2/saltos/revision.md` §§13–14, `c6c8b8635ce08111`.

Los resultados de esos capítulos usan constantes locales en compactos de pendientes y direcciones. En (1)–(2) usamos la lógica del transporte y los índices enteros efectivos, sustituyendo las estimaciones por [216]–[217]. En especial (5) permite una malla con sólo $O(n)$ tiempos a pesar del factor $\ell$ y (6) conserva la masa sin interpolarla. No se ha usado una ley límite de primeras discrepancias para justificar el encierro.
