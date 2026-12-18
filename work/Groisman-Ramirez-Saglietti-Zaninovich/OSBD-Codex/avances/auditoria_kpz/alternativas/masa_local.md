# Masa de contacto con exterior fijado

## 1. La desigualdad

Fijemos $r$ en un compacto interior y el equilibrio ordinario bilateral. El fondo es el producto $\lambda$ de la ley de los relojes, Lebesgue en $u$ y conteo en $i$. El perfil a cada corte se calcula con los relojes pasados como en [34](../prueba/34_palabra.md). Tomemos dos destinos deterministas $F,G$ (también designan sus alturas), de filas y épocas cualesquiera. Se traslada a cero la época anterior. Las constantes son locales en el precio y uniformes en los dos destinos. No usamos (CU).

Fijemos $a_0,\delta>0$ y sea $m\ge2$ el parámetro que crece. Sean $\mathcal D$ una región determinista de puntos $(i,u)$ con $u<0$ de volumen $\le m^{a_0}$ y $U$ otra región determinista que para cada $(i,u)\in\mathcal D$ contiene
$$
        \mathcal B_{m^\delta}(i,u)
        =\{(x,t):|x-i|\le m^\delta,\ u-m^\delta<t<u\}.
$$
Pueden ignorarse fronteras deterministas de volumen nulo. Sea $A$ un único suceso medible respecto de los relojes de $U^c$, común a todos los puntos. En los eventos de contacto se usan las dos inserciones virtuales de [09](../prueba/09_intercambio.md), con $j_1=i+1$, $m_i=f_i+f_{j_1}$ y $K_i$ el conteo de antecesoras en la última unidad. Para algún $d>0$, cierta constante $C_0$ y cada $p>0$ fijo se tiene
$$
  \int_{\mathcal D}\mathbf1_A
      \mathbf1_{\{X_F>0,\ d_G>d_F\}} e^{d(m_i+K_i)}\,d\lambda
       \le C_0\mathbb P(A)+C_{p,a_0,\delta}m^{-p}.
  \tag{Contacto-local}
$$
El término $C_0$ es independiente de $p,a_0,\delta$. También se permite información independiente adicional en el exterior. Es esencial que quede sitio para renovar una caja anterior al punto. La conclusión admite una excepción aditiva de todo orden inverso y no afirma control para cada exterior.

Basta tratar dominios temporales acotados por monotonía. Trabajamos desde las pruebas de [14](../prueba/14_testigos.md) y [15](../prueba/15_aristas.md). La estacionariedad que permite retroceder en (Consulta) puede perderse con $\mathbf1_A$. La sustituimos mediante cajas renovadas a tiempo final fijo.

## 2. Consultar relojes sin desplazar el corte

En $\mathcal D$ sean $P_k,Q_k$ los premios futuros, $J_i$ la condición de acceso y desigualdad estricta, y $D_i$ el déficit de 15, dados por
$$
 \begin{gathered}
 J_i=\{P_i,Q_{j_1}>-\infty,\ P_i+Q_{j_1}>P_{j_1}+Q_i\},\\
 b_{i,k}=\max(P_k-P_i,Q_k-Q_{j_1}),\qquad
 D_i=\max_k(h_k(u)+b_{i,k})-h_i(u)\qquad\text{en }J_i.
 \end{gathered}
$$
Sólo $D_i$ consulta la entrada. Escribimos
$$
 \mu_A(E)=\int_{\mathcal D}\mathbf1_{A\cap J_i\cap E}\,d\lambda,\qquad
 B=1024,\quad w(z)=\exp[(\log(2+z))^B],\qquad
 \Lambda=\sup_{z\ge0}\frac{\mu_A(D_i\le z)}{w(z)}<\infty .
$$
La finitud es inmediata por volumen. En adelante $\mathfrak e$ denota una cantidad acotada por $\exp(-m^\omega)$ para $m$ grande con algún $\omega>0$ que se puede reducir en cada paso, dependiente de $\delta$. Los umbrales para $m$ pueden depender de los parámetros fijos.

Sea $E=E_{i,u}$ un evento de los relojes de $\mathcal B_L(i,u)$, $1\le L\le m^\delta/2$, con posibles auxiliares privados independientes de todos los relojes y de los auxiliares del exterior, de probabilidad ordinaria $\le b$ para cada punto determinista. Entonces
$$
 \mu_A(D_i\le z,E)
 \le C\Lambda w(z)\exp[C(\log(2+L))^B]\sqrt b+\mathfrak e .
 \tag{Consulta-local}
$$
Se admite fijar una prueba de entre varias en función del futuro posterior a $u$ con la misma cota uniforme condicionada en el futuro, aunque bastarán pruebas deterministas. Si se usan además auxiliares conservados en el exterior para escoger la prueba, la cota debe valer también al fijarlos.


### Estabilidad de la renovación

Para un entero grande $R$ renovamos los relojes de $\mathcal B_R(i,u)$ con los de una copia fresca ordinaria. La entrada a $u-R$ se conserva, usando la misma ancla. Sean buenas las siguientes condiciones en el fondo original.

1. Todo camino en las últimas $R$ unidades hacia cada fila a distancia $\le100R$ de $i$ cobra a lo sumo $16R$ veces.
2. En $u-R$ los gradientes en ese mismo radio son de módulo a lo sumo $R$.

Basta exigir en la copia fresca completa la primera condición. Su probabilidad supera $1/2$ para $R$ grande por (Palabras). En tal caso, si el fondo original era bueno, las alturas originales y renovadas en $u$ difieren en norma uniforme a lo sumo en $C R^2$.

En efecto en cualquier camino en el ambiente renovado que cobre dentro de la caja, las filas de los cobros son no decrecientes y se separan en tres listas consecutivas, a la izquierda, dentro y a la derecha. Cada lista es realizable en su medio de origen como tramo. Puede prolongarse verticalmente al tiempo $u$ y desde $u-R$ sin perder los cobros del tramo. Para la primera lista, de ser no vacía, su último cobro queda en $i-R-1$ por pasos unitarios. La segunda termina en la caja. La tercera no puede tener $16R+1$ cobros, pues al truncarla tras éstos su extremo distaría a lo sumo $R+16R+1$ de $i$. Así las tres listas suman a lo sumo $48R$ cobros. Lo mismo vale en el fondo original. La fila inicial y la terminal distan a lo sumo $49R$ de $i$ y la diferencia de sus alturas iniciales es de módulo $\le48R^2$. En ambos ambientes el valor hacia la fila terminal domina la altura inicial allí por permanencia. Por otro lado, todo camino sin cobros dentro de la caja sigue siendo realizable en el otro ambiente, con posibles ganancias verticales. La comparación en ambos sentidos prueba lo afirmado y permite pagar $C R^2$ en el déficit, ajustando $C$.

### Cubrir los fallos y recuperar independencia

Sea $R_0=\max(R_{\min},\lceil L\rceil)$ y $R_j=2^j R_0$. Para cada $R_j$ cubrimos la mala condición original por una unión de testigos de relojes anteriores a $u$, asignando a cada testigo un radio de soporte $H\ge R_j$ de su caja centrada en $(i,u)$.

- El fallo por cobros sólo consulta los últimos $16R_j+1$ cobros de las palabras posibles, en radio $\le120R_j$, y tiene probabilidad $\le C e^{-dR_j}$ por la unión sobre las filas.
- Para cada gradiente en $u-R_j$ se usa (Testigo) de [07](../prueba/07_encaje.md) a umbral $R_j$ y duración $v\gtrsim R_j$, con $H=C(v+R_j)$ y costo $\le C\exp[-d R_j(v/R_j)^{2/9}]$. Hay un número acotado por intervalo diádico de $v$ y por fila.

En la segunda línea se reduce el parámetro de (Testigo) por una constante aditiva respecto del umbral. Reuniendo los testigos de **todos** los $R_j$ con $R_k\le H<R_{k+1}$ se obtiene un evento $V_k$ de $\mathcal B_{R_{k+1}}$ con
$$
                \mathbb P(V_k)\le C e^{-d R_k^{2/9}} .
$$
El número de filas y escalas menores sólo cobra un polinomio en $R_k$. Salvo nulo hay un último $k$ de ocurrencia, o ninguno. Si no lo hay usamos la renovación en $R_0$. Si lo hay usamos la de $R_{k+2}$, buena del lado original pues un fallo allí tendría testigo de un índice mayor. Cuando el radio escogido excede $m^\delta$, el costo es $\mathfrak e$ por la suma ordinaria sobre $R_k>m^\delta/4$ multiplicada por el volumen.

En cada sumando fijamos el radio $R$ correspondiente, antes de integrar. Sobre el evento original considerado, con probabilidad al menos $1/2$ en la copia fresca se cumplen en la realización de llegada
$$
                      A,\quad J_i,\quad D_i\le z+C R^2.
$$
Los dos primeros eventos se conservan porque la renovación está dentro de $U$ y estrictamente antes del corte. El evento original $E$, y en el sumando $k$ también $V_k$, usan sólo los relojes **descartados** y los auxiliares de la prueba. Se olvidan las condiciones originales restantes, incluido que $k$ fuese el último. La llegada tiene ley ordinaria y es independiente de esos relojes descartados. El costo es por tanto a lo sumo
$$
 2 b\,\mu_A(D_i\le z+C R_0^2)
 +C\sqrt b\sum_{k\ge0}e^{-d R_k^{2/9}}\mu_A(D_i\le z+C R_{k+2}^2)
 +\mathfrak e .
$$
Se usó la media geométrica de las cotas para $E$ y $V_k$ y se extendió la suma positiva. La misma cuenta vale condicionando primero en el futuro para escoger la prueba, al estar los dos factores de probabilidad acotados uniformemente. Finalmente
$$
      w(z+C R^2)\le Cw(z)\exp[C'(\log(2+R))^B]
$$
por la desigualdad de 14, o distinguiendo $z\ge(C R^2)^2$ y su complemento. La suma está acotada uniformemente después de pagar estos factores por el ahorro en $R_k^{2/9}$. Esto prueba (Consulta-local).


## 3. Contabilidad de los soportes

Para una fila $k$ y antigüedad $\ell\ge0$ deterministas con $\ell+|k-i|\le m^\delta/10$, (Testigo) como en 14 da
$$
 \mu_A(D_i\le z,\ |\eta_k(u-\ell)|>x)
 \le C\Lambda w(z)
       \exp[C(\log(2+\ell+|k-i|))^B-dx]+\mathfrak e .
 \tag{Sitio-local}
$$
En efecto se usa (Consulta-local) con $L=\ell+|k-i|+C v$, siendo $v$ la duración de la prueba. Si $L>m^\delta/2$ el costo ordinario para $x$ grande es $\le C\exp(-d v^{2/9})$, sumable a partir de $v\ge d' m^\delta$ aun con el factor de volumen. Si cabe la prueba hay $O(\log m)$ posibles duraciones. Al sumar se absorbe el factor $\exp[C(\log(2+v))^B]$ en el ahorro de orden $x(v/x)^{2/9}$ en el exponente, pues $v\gtrsim x$. Para $x$ acotado se usa la definición de $\Lambda$.

Para aplicar el conteo de 15 se restringe primero a
$$
             0\le z\le z_*=\exp[(\log m)^{1/512}].
$$
Sea $h=r_0\lceil1+z\rceil$, $r_0$ entero fijo grande. Usamos $P,W,Z,L,a,S$ exactamente como en (Duraciones) de 15. Para cada $r_0$ y $m$ grande
$$
 \log(2+S)\le C(\log h)^{64}\le C'(\log m)^{1/8},
 \qquad
 \exp[C_1(\log(2+S))^2]=m^{o(1)}
$$
para cada $C_1$ fijo. En lo que sigue un error admisible está acotado para cada $b>0$ a $h$ suficientemente grande por
$$
                  C_b\Lambda e^{-(\log h)^b}+\mathfrak e .
$$
Pedir al comienzo exponentes mayores permite multiplicar por cualquier potencia fija de $S,w(Z)$, ya que sus logaritmos están acotados por potencias fijas de $\log h$ y toda potencia fija de $\log m$ es $o(m^\omega)$. La parte con $\Lambda$ admite constantes independientes de $m,a_0,\delta,r_0$.

Con $D_i\le Z$ se pueden imponer a tal costo los controles de 15 en las últimas $S$ unidades y radio $O(S)$.

1. Para pruebas de relojes en una caja de estas dimensiones basta (Consulta-local) con $L$ allí de orden $S$. En particular se admiten los conteos de las cajas, las pruebas con aumento de tasas con sus auxiliares y las excepciones por exceso de alcance o número de cobros. Para el alcance y los cobros, una infracción se detecta al llegar al umbral y basta extender el radio por un factor fijo. Para los gradientes mayores que $h$ en los cortes designados se usa (Sitio-local).
2. Para un incremento de la entrada de longitud $l\le C_2 s$ en $u-\ell$ a distancia $O(S)$ con $0\le\ell\le S$, $s=P,L,a,S$, se repite (Intervalo) de 14 con $\delta'=s^{-4}$, $T=\exp[C_3\log^2(C_3/\delta')]$. El primer encaje tiene fallos (Local) de 07 de costo ordinario $\le C\exp(-dT_j^{5/12})$ en cajas de radio $O(S+T_{j+1})$, $T_0=T$, $T_{j+1}=T_j^{3/2}$. Para las que no caben en (Consulta-local) se usa $T_j\ge d' m^{2\delta/3}$ y el costo ordinario, sumado con el volumen, es $\mathfrak e$. En las restantes se paga la raíz del costo con la pérdida de logaritmo de la duración, absorbida porque $\log S\le C(\log s)^{16}$ para las escalas elegidas y $T_j\ge T$. Las rectas primeras se pueden medir hasta una excepción exponencial en $T$ en una caja de radio $O(S+T)$ declarando fallo al salir del cono de radio $5T+4$ respecto de cada destino. Su costo ordinario de exceso de $\sqrt l(\log s)^{C_4}$ sobre el centro $rl$, en las direcciones peligrosas, es a lo sumo $C\exp[-(\log s)^{b_1}]$ con $b_1$ arbitrario fijado antes que $C_4$. Para ello se usan el **segundo** encaje ordinario de 14 y (Lista), con error de centros $O(l(\delta')^{1/3})$. Ya es un evento de relojes de radio $m^{o(1)}$. Escogiendo $b_1$ grande se absorben $w(Z)$, el costo logarítmico del radio, las listas de longitud polinómica en $S$ y la potencia solicitada de $\log h$.
3. Para (Ahorro) de [13](../prueba/13_bandas.md) a duración $s$ y finales prefijados, las pruebas de relojes de su primera línea se truncan al alcance $3v$ en cada duración $v=s$ o entera en $[\sqrt s,s]$. Esto incluye los máximos afines y al competidor de desplazamiento $\lfloor cv\rfloor$. La cota anterior del incremento en el corte correspondiente da error $o(v^{2/3})$ en longitudes $\le3v+1$. Los desvíos transversales se acotan así igual que en 13. El máximo con piso restringido a la banda es local y su desviación ordinaria de orden $a_s$ se transfiere por (Consulta-local). Las entradas respecto del origen de referencia en la banda inicial se controlan a costo $a_s$, pues $\sqrt{R_s}(\log s)^{C_4}=o(a_s)$ en la notación de 13. La comparación de ambos puntajes da para todo óptimo de equilibrio la tolerancia $\sqrt s/L_s^2$ en la segunda línea. Si se necesitan duraciones a partir de $\sqrt s$ en el segundo punto, basta ajustar las constantes de comparación de logaritmos. En estas aplicaciones se piden previamente todas las filas posibles de los cortes de llegada en radio $3S$, con un número polinómico de pruebas.

En particular no es necesario conocer a partir del exterior un instante donde se certifique el encaje. Se cubren los fallos por todos sus testigos.


## 4. Conteo en una región protegida

Rehacemos los pasos de 15 que dependen de la medida. En los cambios de relojes a punto fijo se conserva la indicadora $\mathbf1_A$ en ambos miembros. La cuenta final se hace en una sola realización sin cambiar los relojes.

**Aumento.** Para el evento $E$ de (Separar-filas) se obtiene
$$
                     \mu_A(D_i\le z)\le C\mu_A(E)+\text{error}.
$$
La banda hacia $(i,u)$ donde se agrega tasa $12h/P$ está enteramente dentro de $\mathcal B_{3P}$. El óptimo original está dentro de la banda salvo el error del §3. Gana al menos $6h$ con probabilidad $\ge3/4$. Los fallos de densidad, alcance, conteo de cobros y gradientes de 15, líneas 71–74, son de los tipos del §3 con auxiliares independientes. Se aplican en el original con $D_i\le z$. Los precios no cambian. En la llegada se obtiene $E$ y la densidad en la banda es a lo sumo dos, salvo esos fallos. Para comparar integrales se descartan las condiciones del original. Este paso no desplaza un tiempo ni cambia el punto.

**Lista elegida.** Usamos las listas de prioridad de 15 y la losa de duración $S$. Consideramos sólo listas regulares y contenidas en radio $10S$ de $i$, con sus dos caras en cada avance. El resto bajo $E$ es un error por $D_i\le Z$ y (Ahorro) de §3 hacia $i$ y hacia todos los extremos de tramo requeridos para la regularidad. A punto fijo condicionamos en todos los relojes fuera del rectángulo de las últimas $S$ unidades y radio $10S$. Esto fija $A,J_i$, la entrada a $u-S$ y los precios. El interior tiene la ley de Poisson ordinaria antes de elegir. En dicho interior se aplica (Inserción) múltiple a las listas contenidas, incluida la vacía. Para una lista insertada $\pi$ fija, el evento $E_\pi$ de que se la elija y valga $E$ sigue siendo decreciente en el fondo interior. Incluso los competidores que usen el exterior conservan sus certificados al agregar puntos. El valor de la lista es fijo y las condiciones sobre las demás alturas son cotas superiores. Por unicidad, reintegrar estas probabilidades con el exterior, las listas y los puntos da $\mu_A(E)$ restringida a las listas consideradas.

**Parte lejana.** Para $Q_\pi$ de 15 el cambio de tasa $40Z/S$ en $\mathcal R_\pi$ se hace enteramente en el interior indicado. Un certificado de $Q_\pi$ puede usar otros relojes pero siempre admite los cobros ganados durante la ocupación de $\mathcal R_\pi$. Al ganar más de $3Z$ deja de valer $E_\pi$. Sigue siendo válida la desigualdad de 15, líneas 94–99, con el condicionamiento anterior. En la lectura de la densidad, la cuenta total en $\mathcal R_\pi$ no contiene marcas de $\pi$. Los conteos de $\mathcal B$ y de cada caja se piden en la realización total *antes* de seleccionar la lista por §3. La cota de 15, líneas 102–113, da densidad $\ge1/2$ allí, al restar a lo sumo $C S/L$ cajas. Así
$$
                 \mu_A(E)\le4\mu_A(E,Q_\chi^c)+\text{error}
$$
pues $e^{-dZ}\mu_A(E)\le e^{-dZ}\Lambda w(Z)$ es un error.

**Parte cercana.** En $Q'_\pi$ y $\widetilde Q_\pi$ de 15 exigimos además que el camino de la mitad quede en radio $10S$ de $i$. Escribimos $Q'_{\pi,\mathrm{int}}$ y $\widetilde Q_{\pi,\mathrm{int}}$ para estas variantes. Retirar la lista en el primero produce un certificado del segundo en el fondo solo. Este último evento es creciente y se mide en el rectángulo interior. Su probabilidad con el exterior fijo está acotada por la de (Delgada) en una extensión ordinaria independiente, ya que se puede quitar la restricción de radio. El conjunto retirado, fijo para esta lista, tiene $\le C R_L\le L_a$ filas en cada sección de la mitad y hay $O(S)$ destinos. La asociación en el fondo interior da para la intersección con $E_\pi$ la cota dada por el producto. Al reintegrar sólo se paga la probabilidad pequeña de (Delgada) por $\mu_A(E)\le\Lambda w(Z)$, además del costo de listas excluidas. Por tanto
$$
                  \mu_A(E,Q'_{\chi,\mathrm{int}})\le\text{error}.
$$
Aplicar asociación sin restringir el test creciente podría hacer depender su cota del exterior.

**Aumento de un máximo.** Ahora rige el argumento determinista de 15, líneas 135–158. Ante dos máximos constantes en la última losa, sus caminos realizan los valores ordinarios hasta filas de llegada en radio $W$. Les aplicamos (Ahorro) por §3, también en cada mitad. Permanecen en $\mathcal B$ y por tanto en radio $10S$. La imposibilidad de los dos órdenes de encuentro obliga a uno a evitar a $\chi$ en una mitad. Si falta $Q_\chi$, su ocupación de las cajas retiradas en esa mitad es al menos $a/2$ y se obtiene precisamente $Q'_{\chi,\mathrm{int}}$. En el complemento de los competidores y fallos pagados, alguno de los máximos aumentó.

**Cuenta.** Para cada realización el corte $u$ y la arista $i$ se cuentan sólo en $\mathcal D$. Sigue habiendo a lo sumo una arista por nivel y corte, a lo sumo $10Z+1$ niveles por realización en torno a $G-F$, y para cada máximo de cada nivel a lo sumo $2Z+1$ aumentos de los últimos niveles, pagados cada uno en una longitud de tiempo a lo sumo $S$. La restricción común $A$ multiplica ahora esta cuenta puntual. Resulta
$$
           \mu_A(D_i\le z)\le C S Z^2\mathbb P(A)
                            + C'\Lambda/h+\mathfrak e .
$$
Se utilizó el error de exponente uno. Elegimos y fijamos $r_0$ grande con $C'/r_0\le1/2$. Como $\log(SZ^2)\le C_{r_0}(1+\log(2+z))^{64}$, al dividir por $w(z)$ la primera contribución es $\le C''\mathbb P(A)$. Para $z>z_*$ usamos simplemente
$$
              m^{a_0}/w(z_*)\le \exp[a_0\log m-(\log m)^2].
$$
Tomar supremo y absorber demuestra, con $C$ independiente de $a_0,\delta,p$,
$$
                  \Lambda\le C\mathbb P(A)+C_{p,a_0,\delta}m^{-p}.
 \tag{Aristas-local}
$$


## 5. Contactos y aplicación simultánea a las celdas

Como en 15, líneas 179–186, el evento de contacto implica $J_i$ y $D_i\le f_i$. En la clase $m_i+K_i=l\le z_*$, cuando $l$ es grande hay un gradiente de módulo $\ge l/4$ en las dos filas o $K_i\ge l/4$. Para los gradientes usamos (Sitio-local). Para el conteo se explora hasta llegar al umbral o agotar la búsqueda, lo que sólo consulta una caja de radio $l+2$, y la cola es exponencial por 09. (Consulta-local) y la absorción de $\exp[C(\log(2+l))^B]$ en esa exponencial dan en ambos casos
$$
                   C\Lambda w(l)e^{-d'l}+\mathfrak e .
$$
En las clases acotadas basta $\Lambda w(l)$. Eligiendo $d$ suficientemente pequeño, la suma ponderada por $e^{dl}$ es $\le C\Lambda+\mathfrak e$ porque $z_*=m^{o(1)}$. Para $l>z_*$ basta (Contacto) de 15 a un exponente mayor que $d$ sin la restricción de exterior. Su costo $C e^{-d''z_*}$ es menor que toda potencia inversa de $m$. Con (Aristas-local) esto demuestra (Contacto-local).

Para el dato de [49](../prueba/49_masas.md) ponemos $m=n$, $\mathcal D=C\cap\{u<0\}$ en coordenadas físicas, $U=U_C$. Aquí $C$ es una celda determinista de [44](../prueba/44_datos.md), $j\in\mathcal J_n$. Su volumen es $\le n^2$ para $n$ grande. Podemos tomar cualquier $0<\delta<\theta/2$ porque el semimargen de tiempo es $\ge S$ y el transversal es $\ge R/2$ con $R\gtrsim n^{\theta/2}$. Mover hasta $n^\delta$ cada coordenada física desplaza a lo sumo $2n^\delta$ la transversal. Se tiene $I_{0n}\le m_i^2\mathbf1_{\{X_0>0,\ d_n>d_0\}}$. Por la definición de $m_C$ y (Contacto-local), para todo $A\in\mathcal O_C$
$$
       \mathbb E[\mathbf1_A m_C]\le C_1\mathbb P(A)+C_p n^{-p}.
$$
Con $A=\{m_C>2C_1\}$ el primer término se absorbe. Queda $\mathbb E[m_C\mathbf1_{\{m_C>2C_1\}}]\le 2C_p n^{-p}$ para **cada** celda, con el mismo $C_1$ a todos los órdenes.

En la ley marcada $\nu_n$ se deduce
$$
      \nu_n\{\exists j\in\mathcal J_n:\ m_{C_j}>2C_1\}
           \le C_p'n^{-p}\qquad(p>0).
 \tag{Masa-acotada}
$$
En efecto para la precisión deseada $p$ se toma en (Zona-potencia) de [tres filas](tres_filas.md) un parámetro $n^b$ con $\alpha b>p$. La ventana $-u\le n^b T_n$, $|i-cu|\le n^{1+b}$ toca sólo un número polinómico de celdas entre todos los índices porque $T_n\le C n^{1/(2\theta)}$. En cada una la probabilidad marcada de la excepción y de que el punto caiga en esa celda es la esperanza anterior dividida por $M_n\ge1/2$. Se elige el orden de esa cota después de fijar $b$. El resultado vale también para $n\le n'\le 2n$ en el rango común. No se está acotando el supremo sobre todos los exteriores de todas las celdas.

## 6. Consecuencia para la comparación

Sin cambiar los ensayos de [50](../prueba/50_acoplar.md), usar $t_*=2C_1$ (se puede aumentar) y $k=\lceil\sqrt N\rceil$, $N=\log_2 n$. Con $j_0,j_1$ de ese capítulo, fuera de un costo $C e^{-d\sqrt N}$ siguen quedando a lo sumo $2\eta N$ excepciones por lista. Para las masas basta (Masa-acotada) y para los exteriores la cota de 44. Sin éxito quedan entonces $\ge d_0\sqrt N$ intentos. La probabilidad condicional de éxito en cada intento existente es al menos $p_*/(2t_*)$ y la cuenta por torre de 50 da $C e^{-d\sqrt N}$ de error. El costo al tener éxito es $\le C N e^{-d k}$ por (Hija-marcada), también absorbible. Las distancias de paso siguen siendo predecibles en la historia conjunta. Así (Etiqueta) y (Etiqueta-inicial) se obtienen con $C e^{-d\sqrt N}$ y lo mismo vale para la comparación de masas, antes de (CU). No se condicionó la cadena en que todas las masas fueran pequeñas.

