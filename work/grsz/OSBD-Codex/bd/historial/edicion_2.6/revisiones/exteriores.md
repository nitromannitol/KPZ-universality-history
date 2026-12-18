# Frecuencia de los datos exteriores alrededor de una separación en BD bilateral

15 de diciembre de 2026, Santiago de Chile. Propuesta v1 para revisión independiente. Ley ordinaria de BD clásico con adhesión lateral en la recta y perfil de equilibrio minimizante independiente de los relojes futuros, y ley marcada especificada en (BR12) de *revisiones/browniano.md* v1. Todas las constantes son uniformes en un compacto de precios $K\Subset(-r_*,r_*)$, con ampliaciones compactas cuando se perturban precios, y en dos grupos de lecturas de posiciones y premios prescritos. Se admiten velocidades de ambos signos y cero.

El objetivo es producir las cuatro entradas exteriores de *revisiones/barreras_contacto.md*, apartado «Celdas y datos», con salto artificial de hasta cuatro filas en el ensayo de evitación, y la frecuencia solicitada al inicio de §9 de *revisiones/browniano.md*. **La única entrada adicional sobre la bifurcación ordinaria que se supondrá es la frecuencia de una pérdida de cambio de clase de orden $B_S$ en §1.** Damos también la deducción de los controles de perfil necesarios para precisar su alcance. No hará falta suponer por separado que las ramas ya están separadas macroscópicamente ni tener control simultáneo de su ley una vez elegida la separación.

Usamos 001 v2 §1, 007 v2 §§1–3, 016 v1 §1, 085 v1 §6 con 086 v1 §13, 087 v1 §4, 088 v1 §§1 y 6, 089 v1 §1 y 091 v1 §§1–4. En la transferencia usamos (BR1)–(BR7) y §8.1 de *revisiones/browniano.md*, copia v1 de 723 líneas y SHA-256 abreviado e841a324dc38, incluidas las precisiones de §13. En las puertas se usa únicamente (Puerta), el tamaño finito de las listas de ensayos deterministas y su separación temporal entre opciones. Se adapta *../eje/avances/* 318 §§1–5 del 14 de diciembre, con la cobertura de 314 §§1–4 y los intervalos de 315 §§1–5. La regla unilateral y el parámetro de tasa de esa línea no se usan como resultados de BD.

## 1. Dos grupos y una hipótesis ordinaria

Sea $r\in K$, $c=v'(r)$. En los relojes de tasa uno sea $h_i(t)$ la altura física. Se usa una sola constante de anclaje para todos los cortes del horizonte, irrelevante al tomar diferencias. La altura compensada y el premio de un tramo de duración $t'-t$ desde $i$ a $i'$ con premio físico $Q_{\rm tr}$ son
$$
       H_i(t)=h_i(t)+ri-tv(r),\qquad
       Z=Q_{\rm tr}+r(i'-i)-(t'-t)v(r).
$$
En los cortes temporales se lee la cara posterior de una marca salvo especificación expresa. En el argumento se emplea la versión estacionaria de los gradientes en toda la recta temporal, obtenida por consistencia de la ley invariante con incrementos futuros de Poisson independientes. Sobre cualquier horizonte finito se puede fijar la constante del perfil al comenzar. El pasado suplementario usado en la prueba de §3 sólo sirve para acotar probabilidades ordinarias.

A tiempo cero sean $F_1,F_2$ los máximos de $h_y(0)$ más premios enteros arbitrarios sobre dos grupos finitos no vacíos en $[-n^2,n^2]$, el primero a la izquierda del segundo y a distancia al menos $n^{4/5}$. Los precios físicos futuros $P_t^e(i)$ desde $(i,t)$, $e=1,2$, son los correspondientes máximos de los núcleos más premios, con $-\infty$ sin acceso. Se usan los ganadores mínimos de §3 de *browniano.md*. Sus posiciones a tiempo $t$ se denotan $X_t,Y_t$, y su separación efectiva en sentido del tiempo se escribe $(i_*,u)$, con $X_u=i_*,Y_u=i_*+1$ tras esa marca. Desde la separación hasta cero se tiene $X_t<Y_t$. La pérdida por cambiar la rama derecha al primer destino es
$$
       L_{21}(t)=F_1-h_{Y_t}(t)-P_t^1(Y_t),\qquad u\le t\le0 .
$$
Es no negativa y no decreciente, incluidos valores $+\infty$. En efecto entre dos cortes se puede seguir la rama derecha con aumento de altura exactamente igual al premio físico de ese trozo y a continuación intentar el primer destino. Análogamente se define $L_{12}(t)$ siguiendo la izquierda hacia el segundo. Nos basta $L(t)=L_{21}(t)+L_{12}(t)$, de modo que el control de una sola de las pérdidas es suficiente.

Ponemos $N=\log_2 n$, $S_j=2^j$, $B_j=B_{S_j}(r)=1/h_{S_j}(r)$ y $R_j=B_j^2$ como en (620) y (654). Para un índice determinado omitimos $j$ y escribimos $S,B,R$. La hipótesis ordinaria es la siguiente. Para cada $\eta>0$ fija hay $\delta,\kappa>0$ tales que, salvo probabilidad $\le C n^{-\kappa}$,
$$
       \#\{j\in I:\ L(u+S_j)<\delta B_j\}\le\eta |I| .              \tag{E1}
$$
Aquí $I$ es un intervalo de índices consecutivos de longitud $\asymp N$ como en §2. Se puede imponer (E1) en $[N/4,N/2]\cap\mathbb Z$ con presupuesto $\eta' N$ arbitrariamente pequeño y después restringir a $I$. También se puede usar $u+\rho S_j$ con $0<\rho\le 5/4$. Si se dispone de un desplazamiento mayor pero fijo del índice o de una constante temporal positiva fija cualquiera en la prueba, se desplaza la escala de aplicación hacia abajo un número fijo de índices para quedar en este caso. Las unidades $B$ cambian por un factor constante por (654) y se suprimen, si hace falta, un número acotado de índices extremos.

Cambiando $D_*$ fijo y grande podemos restringirnos, con excepción $O(n^{-4})$ en la ley ordinaria, a
$$
          n^{2/3}\le -u\le n^{D_*},\qquad |i_*|\le n^{D_*+2}.
                                                                    \tag{E2}
$$
En el extremo antiguo se aplica (604) al número de cambios de antepasado mínimo entre todos los sitios de $[-n^2,n^2]$. En el reciente los conos de las dos familias separadas no pueden encontrarse en esa duración salvo error factorial por 001. La frontera espacial se trata por la cota de largo en ese horizonte con todos los terminales posibles. (E2) asegura la disponibilidad de los cortes posteriores a $u$ aquí consultados. No se requiere localización más fina de la época o de la fila de separación.


## 2. Jerarquía determinista en un eje móvil

Tomamos por ejemplo $I=[\lceil N/4\rceil,\lfloor N/3\rfloor]\cap\mathbb Z$. Más generalmente basta exigir, para $I=[j_-,j_+]\cap\mathbb Z$, $j_-\asymp N$, $|I|\asymp N$, $2^{j_+}\le n^{1/2-\epsilon}$ y $2^{j_+-j_-}=o(R_{j_-})$. Son las condiciones de §8.2 de *browniano.md*. Se redondea $c$ al múltiplo más próximo $c_*$ de $2^{-j_-}$, con desempate fijo, como en *browniano.md*. Se puede usar en todos los pasos el múltiplo más próximo de $2^{1-j_-}$ para que además sean enteros los centros físicos de los cortes principales. Ambas convenciones dan $|c-c_*|S=o(R)$ uniformemente en $I$ y basta la misma convención en los dos experimentos. Para un precio y un parámetro de comparación $n$ se utiliza la misma pendiente redondeada en todas las escalas.

Se particiona el plano de coordenadas $t$ e $i-c_*t$ en intervalos diádicos cerrados a izquierda y abiertos a derecha, con longitudes $S$ y $d_j=2^{\lfloor\log_2 R_j\rfloor}$ y extremos múltiplos de esas longitudes. Para una celda $C$ con centro $(t_C,x_C)$ en dichas coordenadas, se usan
$$
       s=(t-t_C)/S,\qquad x=(i-c_*t-x_C)/R,\qquad
       U_C=\{|s|\le2,\ |x|\le W\}.
$$
El ancho de la celda en $x$ pertenece a $(1/2,1]$. A un mismo índice los desplazamientos entre centros de dos celdas corresponden a traslaciones temporales en múltiplos de $S$ y espaciales en **filas enteras**, pues la corrección $c_* S$ es entera. Se identifican también las subdivisiones menores, incluso si se repite $d_j$. Con la segunda regla de redondeo $c_* S$ es par y se tiene una fila en $x=0$ a $s=0,\pm2,3$. Con la primera regla se elige la más próxima, desempatando siempre a izquierda. Esa fila es el ancla de cada corte que la necesita.

Las celdas son anidadas por divisibilidad. Los recintos también lo son para $W$ grande fijo. Para comprobarlo, sea $h=1/B_{2S}$ y $\varepsilon=B_{2S}/B_S-1\ge0$. Si $\varepsilon<1$, el intervalo de radio $(1+\varepsilon)h$ añade dos trozos de longitud $\varepsilon h$ al de radio $h$. Por (619), aplicando la razón de radios en cada centro de los trozos y luego inclusión en el intervalo concéntrico con $r$ de radio $3h$, la medida de los dos trozos es $\le C\varepsilon^\alpha U(r,h)$ donde $U(r,h)=v'(r+h)-v'(r-h)$. La ecuación (620) da $2\le(1+\varepsilon)^2(1+C\varepsilon^\alpha)$. Por tanto $R_{2S}/R_S\ge1+d_*$ con $d_*>0$ uniforme. El movimiento transversal del centro de la hija inmediata es $\le R/2$ en las unidades físicas de la madre y el temporal $\le S/2$. Basta $1/2+W/(1+d_*)<W$ para la inclusión espacial y $1/2+2/2<2$ para la temporal. En particular, a distancia de $l$ índices, $q=2^{-l}$,
$$
         U_D\subset U_C,\qquad
         \#\{D\subset C\text{ de índice }j-l\}
                 =2^l d_j/d_{j-l}\le C q^{-(1+2\Theta)}
                                                                    \tag{E3}
$$
por (654).

Se asignan al recinto los relojes de su borde cerrado, usando el exterior estricto para las pruebas de evitación. Una marca en una fecha determinista fija es nula casi seguramente, aun uniendo sobre todos los sitios y todas las celdas. Cuando $c_*=0$ una columna entera puede pertenecer a un borde espacial. No se descarta su reloj. La asignación anterior conserva independencia entre el interior y el exterior y respeta las traslaciones. Las rutas de evitación no pueden tocar el recinto por ninguna de sus dos caras en un salto ni durante una espera. Al permitir un salto artificial se requiere asimismo que sus dos caras estén fuera.

En la ley ordinaria interesa controlar simultáneamente las celdas $C_j(i,v)$ que contienen
$$
             |i-i_*|\le A\log n,\qquad |v-u|\le A\log n              \tag{E4}
$$
con $A$ fijo. Para cada centro entero candidato $(i_0,u_0)$ de (E2), con los bordes ampliados en dos unidades, se toman de antemano todas las celdas de los puntos con $|i-i_0|,|v-u_0|\le A\log n+2$. Son a lo sumo cuatro por índice para $n$ suficientemente grande según $A$, ya que $S$ y $d_j$ crecen al menos como una potencia de $n$. Sus centros están a distancias $\le S/2+O_A(\log n)$ en tiempo y $\le R/2+O_A(\log n)$ transversalmente del centro entero. Se ensayan **todas** las candidatas del índice antes de conocer la separación y se reserva una unión final sobre el número polinómico de centros enteros. Tomando después $i_0=i_*$ y $u_0=\lfloor u\rfloor$ se cubre el centro de tiempo real. En particular en cada candidata el corte $s=2$ cae después de $u+5S/4$ y el corte $s=3$ antes del tiempo cero. Para (BR7) basta $i=i_*$ y $u\le v\le u+C_0\log n$.

Denotamos por $\mathcal O_C$ toda la información exterior al recinto, incluyendo la entrada de equilibrio en un tiempo determinista anterior a todos los cortes e independiente de los relojes posteriores. Se la puede dar en gradientes con ancla fija. Todas las pruebas de probabilidades condicionales en esa información integran **Poisson ordinario** en $U_C$, también cuando se evalúan después sobre datos elegidos por la ley marcada.


## 3. Control de las alturas desde una historia acotada

Damos una prueba que permite emplear los perfiles controlados sin suponer una ley conjunta de las escalas del equilibrio. Para $\ell$ grande, definamos
$$
 \mathcal S_r(d)=\frac{1}{d^2 U(r,d)},\qquad T_r(\ell)=\mathcal S_r(1/\sqrt\ell).
$$
Así $R_{T_r(\ell)}(r)=\ell$. Para un intervalo determinista de diámetro $\ell$ de sitios enteros a un tiempo $t_0$ determinista y $b\ge b_0$ grande, casi seguramente
$$
 \begin{gathered}
 \{\operatorname{osc}_{i\in I_\ell} H_i(t_0)>b\sqrt\ell\}
                          \subset \bigcup_{k\ge0} E_k,\\
 s_k=2^k b^2 T_r(\ell),\qquad
 E_k\in\sigma\{\text{relojes en }[t_0-2s_k,t_0]\},\qquad
          \mathbb P(E_k)\le C_p (b2^k)^{-p}\quad(p>0).               \tag{E5}
 \end{gathered}
$$
La prueba usa el margen $2\Theta<1$ en (654) en el tiempo natural **del radio de cada inclinación**. Esto permite comparar rectas sin conocer una potencia exacta para la medida de velocidades.

Fijemos $0<\gamma<1/(2(2+\kappa_0))$ con $\kappa_0$ el exponente inferior de radios de (619). A edad $s_k$ iniciamos las rectas de precios $z_k^\pm=r\pm d_k$ con $d_k=\ell^{-1/2}2^{-\gamma k}$ en los mismos relojes finales. En este apartado $d_k$ sólo designa el incremento de precio. Para $z=r,r\pm d_k,r\pm d_{k+1}$ se tiene $U(z,d_k)\asymp U(r,d_k)$ por inclusión y duplicación en ambos centros. Por (619)
$$
 a_k=s_k/\mathcal S_r(d_k)
       \ge c b^2 2^{k(1-\gamma(2+\kappa_0))}
       \ge c b^2 2^{k/2}.
$$
En particular $2s_k\ge\mathcal S_z(d_k)$ para $b_0$ grande. Por (654) aplicado en el precio $z$,
$$
                R_{2s_k}(z)\le C d_k^{-2} a_k^{2\Theta}.
$$
En cada comparación de precios consecutivos de un mismo signo y en cada comparación del precio $z_k^\pm$ con $r$ se tiene en cambio
$$
       s_k|v'(z)-v'(z')|\ge c_\gamma s_kU(r,d_k)
                            =c_\gamma d_k^{-2}a_k .                 \tag{E6}
$$
Para las parejas consecutivas se toma un intervalo central contenido entre los precios, de longitud proporcional a $d_k$, y se lo amplía por un factor fijo hasta cubrir $[r-d_k,r+d_k]$. Se usa (619) en su propio centro. Esto prueba (E6) sin una densidad de $v''$.

A cada extremo de $I_\ell$ se consideran los óptimos mínimos de las dos rectas de edad $s_k$, de las dos de edad $2s_k$ y del equilibrio de precio $r$ en la última edad $s_k$. Por (609) al paso natural del precio respectivo y por (654), el desvío desde la característica de su destino en el corte $t_0-s_k$ cuesta a lo sumo una fracción pequeña de $c_\gamma d_k^{-2}a_k$, salvo probabilidad $C_p(b2^k)^{-p}$ tomando orden suficientemente grande. En efecto el cociente de ese umbral por la cota de radio es $\ge c a_k^{1-2\Theta}$ y la cota de (609) sobre todos los tiempos incluye el corte intermedio de la recta más antigua. Al aumentar $b_0$ el margen de (E6) domina también $\ell\le d_k^{-2}$. Por tanto las posiciones de los óptimos del precio mayor quedan a la izquierda de las del menor a edad $s_k$ en cada comparación. Al comprobarlo en las dos puntas extremas basta el orden de los antepasados mínimos por destino dentro de cada evolución para cubrir todos los destinos de $I_\ell$.

Sea $i<i'$ un par de destinos del intervalo. La ruta del precio mayor hacia $i'$ se encuentra con la del menor hacia $i$ por el orden invertido en las puntas de la losa común. Al intercambiar las colas, incluso si los dos perfiles se iniciaron a tiempos distintos, se obtiene que el incremento de altura entre $i,i'$ para el precio mayor es menor o igual que para el menor. En BD clásico un salto que cruza una posición vecina sin otra marca simultánea da un encuentro. El intercambio conserva la suma de los premios físicos incluidos los prefijos. Se pueden compensar ambos perfiles con el mismo $r$. Así los incrementos entre las dos rectas de cada nivel forman intervalos anidados al aumentar $k$, siempre que pasen las comparaciones consecutivas.

En $E_k$ se incluyen los fallos de esas comparaciones **entre rectas**, que sólo requieren los relojes especificados. Las comparaciones con el equilibrio, de coste sumable en $k$, pasan casi seguramente para todo $k$ suficientemente grande. Si no fallan las de rectas, todo incremento del equilibrio a tiempo $t_0$ queda por tanto encerrado entre los incrementos de las rectas de nivel cero. Agregamos a $E_0$ el fallo de la cota de oscilación $b\sqrt\ell$ en esas dos rectas al compensar con $r$. Por (559), uniforme a toda edad y precio de la ampliación, y el cambio de deriva $\ell d_0=\sqrt\ell$, la probabilidad de ese fallo es $\le C e^{-cb}$. Queda (E5), con sucesos que no examinan la entrada de equilibrio.


## 4. Frecuencia ordinaria y fondo condicional

Fijemos una tolerancia $\eta>0$ y una potencia $H_*>0$ arbitraria para los fallos. Cada uno de los argumentos siguientes admite un presupuesto de excepciones $<\eta |I|$ con la constante que haga falta. Se reparte el presupuesto entre una cantidad fija de argumentos. Para cada centro entero de §2 usemos en los tiempos $|t-u_0|\le4S$ la posición
$$
                      y=(i-i_0-c(t-u_0))/R .
$$
En cada celda candidata de ese centro la coordenada $x$ difiere de $y$ en una cantidad acotada y sus diámetros difieren a lo sumo en $|c-c_*|t'/R\le C t'/S$ sobre un tramo de duración $t'$. Las potencias de $1+|x|$ y $1+|y|$ son comparables, con ajuste fijo. En el descuento de (655) el error del diámetro se absorbe por $\Delta^{1-\theta}\le C\Delta^{3\theta/4}$ para $\Delta=(1+t')/S\le9$, ya que $\theta\le1/4$.

### 4.1. Anillos temporales y el fondo condicionado

Se prueba simultáneamente en todos los centros y, salvo el presupuesto de índices por centro, que en la caja $|t-u_0|\le4S$ se tiene (655) y sus enlaces con constante $V_0$ fija, con coste de fallo $\le C n^{-H_*}$. Para todo $p_0>0$ prefijado se obtiene en las mismas condiciones de frecuencia, en **cada** celda candidata,
$$
 \Pr\{\text{en } |s|\le2 \text{ se cumplen (655) y sus enlaces
                 con constante } V_0\mid\mathcal O_C\}\ge1-p_0 .
                                                                    \tag{E7}
$$
La constante se elige según $p_0$, el presupuesto y la potencia de fallo, independientemente de $W$.

En torno a $u_0$ tomamos la pieza $|t-u_0|\le1$ y los dos intervalos por índice $k\ge1$ a distancias entre $2^{k-1}$ y $2^k$. La pieza central tiene índice cero. A escala $2^k$, sea $V_k$ una constante para (655) y los enlaces en las piezas de ese índice, usando el eje de velocidad $c$ que pasa por $(i_0,u_0)$. Se toma una versión medible por los relojes de esas piezas con normas de todo orden, por 091 v1 §2, aumentando el factor fijo en las escalas acotadas. Para el índice $j$ con $0\le k\le j+2$, escribimos $g=j+2-k$ y pedimos
$$
 V_k\le L_0 2^{\epsilon_1 g},\qquad
 \Pr\{V_k>L_0 2^{\epsilon_1 g}\mid \mathcal O_C\}\le p_0\,2^{-g-1}
 \quad\text{para cada candidata } C .                              \tag{E8}
$$
Tomamos $0<\xi<\theta/8$ en (655) y $\epsilon_1$ fijo con $\epsilon_1+2\Theta\xi<\theta/4$.

Primero, si las pruebas ordinarias pasan, partimos un tramo cualquiera de la caja en los anillos. El argumento sirve también para enlaces por concatenación de los enlaces de las piezas en orden directo o inverso. Sea $D$ la oscilación total en unidades de $R$ y $y_0$ una punta de referencia. El error en (655) en unidades $B$ de una pieza está acotado por
$$
  C L_0(1+|y_0|+D)^\xi\,
   2^{-g(\theta-\epsilon_1-2\Theta\xi)}
                    \min(1,2^g\Delta)^{3\theta/4}.
$$
En efecto se multiplican el premio por $B_{2^k}/B$ y el radio de la referencia espacial por $R/R_{2^k}$. Se aplica (654) y se ajustan las constantes para $k>j$. El factor de descuento de su oscilación en unidades $R$ es al menos
$$
        c(B/B_{2^k})\min(1,2^g\Delta)^{-\theta}
                                  \ge c'\Delta^{-\theta}.
$$
El exponente $\theta-\epsilon_1-2\Theta\xi>3\theta/4$ deja una suma de errores $\le C L_0\Delta^{3\theta/4}(1+|y_0|+D)^\xi$. Las oscilaciones de las partes pagan $D$. Se absorbe la potencia en $D$ en la mitad del descuento y en una constante mayor. Se obtiene (655) y los enlaces en la caja y por cambio de centro también en todas las candidatas. En cada realización de los relojes el argumento es determinista. Sumando las cotas condicionales de (E8) en $k$ para cada exterior se obtiene por ello (E7).

La probabilidad ordinaria de un fallo en (E8) a $k,j$ fijos, uniendo sobre las candidatas, es
$$
             \le C_m p_0^{-1}L_0^{-m} 2^{-g(m\epsilon_1-1)}
$$
para cada orden fijo, por Markov y la torre. Aunque la información $\mathcal O_C$ es grande, la probabilidad condicional en (E8) tiene una versión que sólo usa los relojes de las piezas de $k$ exteriores a $U_C$. Esto se sigue integrando las restricciones independientes de Poisson en la intersección, con $C$ determinista. Para cada $k$ tomamos $Y_k$ el máximo de $1+g$ entre sus ensayos fallidos y cero si no falla ninguno. Los $Y_k$ son independientes y $\sum_k Y_k$ domina el número de índices $j$ con algún fallo. A cada $\lambda$ fijo grande, tomando $m$ suficientemente grande y después $L_0$ suficientemente grande, $\sup_k\mathbb E e^{\lambda Y_k}$ puede dejarse arbitrariamente cerca de uno. Como hay $O(N)$ términos, el coste de exceder el presupuesto es menor que cualquier potencia de $n^{-1}$ prefijada por Chernoff. Se incluye la unión polinómica en los centros. No se necesita una frecuencia condicionada en un punto de separación.


### 4.2. La misma ancla de alturas en toda la caja

Con el mismo tipo de frecuencia por centro y coste $O(n^{-H_*})$ se tiene, para una misma ancla aleatoria $b_*$ en toda la caja y una constante $D_1$ fija,
$$
        |H_i(t)-b_*|\le D_1 B(1+|y|)^{3/4},
                           \qquad |t-u_0|\le4S .                   \tag{E9}
$$
Se admite cualquier cara de cada marca. Basta probarlo al inicio $t_0=u_0-4S$ con el ancla dada por la altura compensada del sitio más cercano al eje en ese corte. Se toman intervalos centrados en esa fila de diámetros enteros pares $\ell_m\asymp 4\cdot2^m R$, $m\ge0$, y se usa (E5) con $b=L_0 2^{m/4}$. La oscilación admisible es $O(L_0 B2^{3m/4})$, suficiente en el menor intervalo que contenga cada sitio.

Por (654), $T_r(\ell_m)\le C 2^{m/(2\theta)}S$. El evento de (E5) al índice $k$ sólo inspecciona el pasado en una longitud
$$
             C\,2^k L_0^2 2^{m(1/2+1/(2\theta))}S
$$
antes de $t_0$. Asociémosle el intervalo de índices $[j,j+l]$ con
$$
             l=\left\lceil C'+k+2\log_2 L_0+
                           (1/2+1/(2\theta))m\right\rceil .
$$
Para $C'$ fijo grande esa ventana de relojes está a distancias de $u_0$ entre $4\cdot2^j$ y $4\cdot2^{j+l}$ en el pasado. Las ventanas asociadas a intervalos de índices disjuntos son disjuntas. A $j,l$ fijos se unen todas las parejas $k,m$ correspondientes, cuyo número es polinómico en $l+1$. Por (E5) se tiene para esa unión probabilidad $\le C_p2^{-p(l+1)}$ para cualquier $p$ fijo, pues $l+1\le C''(1+k+\log_2 L_0+m/4)$ y se puede aumentar el orden inicial. Siempre $l\ge\log_2 L_0$.

Si hay más de $\eta' |I|$ índices defectuosos para el centro se escoge un intervalo testigo por índice. Seleccionando iterativamente uno de mayor longitud y descartando los que lo intersecan, los descartados en cada paso quedan cubiertos por la dilatación triple del elegido. La suma de cardinales de la subfamilia disjunta elegida excede $\eta' |I|/3$. En cada familia disjunta prefijada los costes se multiplican por independencia. Por unión y ponderación con $2^{a(l+1)}$ el fallo total está acotado por
$$
         2^{-a\eta'|I|/3}
           \left(1+\sum_{l\ge\log_2 L_0}
                         C_p 2^{-(p-a)(l+1)}\right)^{|I|}.
$$
Tomamos primero $a$ grande, luego $p>a+1$ y al final $L_0$ grande, incluyendo el coste polinómico de los centros. Esto prueba la afirmación al inicio de la caja.

Para propagar hasta una punta $y$ de cualquier fecha usamos el máximo sobre los orígenes, con el techo y los enlaces de §4.1. Un origen a oscilación $D$ del destino tiene posición de módulo $\le |y|+D$ y el descuento lineal absorbe $C D^{3/4}$ tanto al estimar el techo del máximo como al acotar la pérdida de la conexión hacia esa punta. Esto prueba (E9) en toda la caja. Para una trayectoria de una punta a otra definimos el déficit compensado $\operatorname{def}=H_{\rm fin}-H_{\rm inicio}-Z$, no negativo y aditivo al cortar. Por §4.1 y (E9), toda trayectoria con una punta en un compacto y déficit $\le A'B$ permanece en un compacto mayor, uniforme según $A'$ y el primero. En efecto $D\le C(1+A')+C'(1+D)^{3/4}$. En sus subtramos el déficit sigue siendo $\le A'B$ y por (655)
$$
       D_{\rm sub}\le C_{A'}\big((1+t_{\rm sub})/S\big)^\theta .
                                                                    \tag{E10}
$$
Esto vale en coordenadas de centro entero y en las de las celdas candidatas con cambios fijos de constantes.

### 4.3. Pruebas a un lado del centro

Se pueden añadir, con presupuestos de excepciones tan pequeños como se quiera, una cantidad fija de familias de ensayos. Dentro de cada familia se consultan sólo relojes en un mismo lado de $u_0$ a distancias temporales entre $d S$ y $D S$, con $0<d<D$ fijos. Se requiere que a $j$ fijo el fallo tenga probabilidad $\le p$ que pueda dejarse suficientemente pequeña manteniendo $d,D$. Si hay varias consultas por las celdas candidatas, se unen primero a ese índice. En cada clase de índices módulo $l_0$ con $2^{l_0}>D/d$ las ventanas son disjuntas. La probabilidad de más de $\eta' |I|$ fallos en un centro es $\le l_0 2^{|I|}p^{\eta' |I|/l_0}$. Tomando $p$ pequeño vale otra vez el coste prefijado, incluida la unión en centros. Los ensayos y su éxito se verifican para centros deterministas. Las referencias aleatorias y los sucesos de otros grupos no forman parte de su ley de muestreo.


## 5. Las listas y los dos puntos de salida

Para una candidata $C$ llamamos $t_l=t_C+lS$ a los cortes $l=-2,2,3$. En este apartado $t_0=t_C$. Para la prueba ordinaria normalizamos con el ancla $b_*$ de §4.2,
$$
   H_l(x)=\frac{H_i(t_l)-b_*}{B},\qquad
   P^0_{e,l}(x)=\frac{P^e_{t_l}(i)-ri+t_l v(r)}{B},
   \qquad F_e^0=\frac{F_e-b_*}{B},
   \quad x=(i-c_*t_l-x_C)/R .
$$
Se deja $-\infty$ si no hay acceso. Las tres listas exteriores son
$$
       f(x)=H_{-2}(x)-H_{-2}(0),\qquad
       P_e(x)=P^0_{e,2}(x)-P^0_{e,2}(0),\qquad (P_1,P_2)=(P,Q).
$$
El cero designa la fila ancla, aun con redondeo. Se exige que los dos anclajes superiores tengan acceso. El ancla de prueba $b_*$ desaparece al formar las listas. La entrada en $-2$ sólo usa el pasado exterior y las dos listas en $2$ sólo el futuro exterior. Cuando $t_2\ge0$ se declara inadmisible la celda.

### 5.1. Accesos y cotas de premios

Trabajamos en la separación de (E2), en un índice que verifica §§4.1–4.2 y para cada candidata de (E4). Sus cortes $t_{-2},t_2,t_3$ están en la caja de §4 pues $|t_C-u_0|\le S/2+O_A(\log n)$. Las ramas de los dos ganadores parten a tiempo $u$ de un radio acotado en unidades de $R$. Tienen déficit cero hasta cualquier corte posterior por optimalidad de los prefijos. Así (E10) y la cota de confinamiento anterior dejan ambas en $[-D_2+3,D_2-3]$ a los cortes $2,3$, para una constante $D_2$ fija. No se ensaya un perfil condicionalmente en los sitios elegidos por las ramas.

Usamos (657) para pedir acceso y premio compensado normalizado de módulo $\le C_2$ de toda fila de $[-D_2,D_2]$ a tiempo $t_2$ a toda fila de esa ventana a $t_3$. Las fechas de las dos puntas son deterministas para una candidata. La probabilidad de fallo se puede hacer arbitrariamente pequeña con $C_2$ fijo grande, eligiendo primero el radio de continuidad pequeño y después $n$ suficientemente grande. El eje de (657) se puede cambiar a $c_*$ por la primera sección de 091, o bien aumentar el compacto una unidad y usar desplazamientos exactos en el eje $c$. Esta prueba sólo consulta el intervalo $[t_2,t_3]$, situado entre $u_0+S$ y $u_0+4S$, luego es admisible en §4.3.

Para toda fila de $[-D_2,D_2]$ al corte $2$ hay ahora una conexión a la posición de la rama correspondiente en $3$. Al continuar por ella y usar (E9) en ambos cortes se obtiene para cada $e$
$$
          0\le F_e^0-H_2(x)-P^0_{e,2}(x)\le C_3 .                  \tag{E11}
$$
En particular $|F_e^0-P^0_{e,2}(0)|\le C_4$ y las dos listas son finitas y acotadas en módulo en el compacto. Fuera de él el máximo global siempre da $P_e(x)\le C_4-H_2(x)$. En consecuencia, con constante $D_0$ grande fija,
$$
                |f(x)|,\ P(x),\ Q(x)\le D_0(1+|x|)^{3/4}
                                                                    \tag{E12}
$$
en todos los sitios. Para todo recorrido entre $s=-2,2$ sin salto artificial y con cualquiera de las dos listas,
$$
           f(x_{\rm ini})+Z/B+P_e(x_{\rm fin})
              \le F_e^0-P^0_{e,2}(0)-H_{-2}(0)\le C_5 .
                                                                    \tag{E13}
$$
Se ampliará la constante de (E12) para cubrir el requisito de evitación.

### 5.2. Módulo y separación de los puertos

Para toda continuación óptima desde $x$ en el compacto de §5.1 hacia el grupo $e$, sea $y$ su sitio en el corte $3$. El tramo hasta $y$ tiene déficit $\le C_3 B$ por (E11) y la desigualdad $H_3(y)+P^0_{e,3}(y)\le F_e^0$. Por §4.2 todos esos $y$ están en un mismo compacto mayor $[-D_3,D_3]$ y en $[-D_2,D_2]$
$$
        P^0_{e,2}(x)=\max_{|y|\le D_3}
             \{K^{\rm nor}_{2,3}(x,y)+P^0_{e,3}(y)\},
$$
donde $K^{\rm nor}$ usa el máximo de $Z/B$ en la losa sin imponer restricción transversal. Cada lista hereda el módulo de la primera variable de ese núcleo, ya que las filas de salida se han recortado a una **misma** lista y hay al menos una oferta finita. El módulo en el compacto ampliado y los accesos son otra prueba lateral por (657), en las mismas fechas. Por tanto para cada $\lambda_0>0$ fijo se puede exigir una longitud fija $\rho(\lambda_0)>0$ tal que las dos listas tengan oscilación $\le\lambda_0$ al comparar cualesquiera dos sitios del compacto inicial a distancia $\le\rho(\lambda_0)$.

Sean $\alpha_*,\beta_*$ las posiciones de $X_{t_2},Y_{t_2}$ en coordenadas de la candidata. Se cumple $\alpha_*<\beta_*$ y, restando los dos premios cruzados de los dos propios,
$$
    (P-Q)(\alpha_*)-(P-Q)(\beta_*)=
                            L(t_2)/B\ \ge\ \delta .                  \tag{E14}
$$
Aquí se usa (E1) y monotonía pues $t_2\ge u+5S/4$. Si se usó otro índice de (E1), se reduce $\delta$ por el factor fijo del cambio de escala. Esta desigualdad, con las pérdidas vivas en el **mismo** corte determinista para todos los sitios de una candidata, da el sentido requerido de las dos clases.

Tomemos primero $\lambda_0=\delta/8$. Por (E14) las posiciones distan más de $\rho(\delta/8)$, ya que en una distancia menor la diferencia del lado izquierdo sería a lo sumo $\delta/4$. Fijamos $d>0$ menor que $\delta/2$ y que $\rho(\delta/8)/2$. Aumentamos $D_0\ge D_2$ para cubrir (E11)–(E13), con margen dos para (E13). Dada ahora $\lambda>0$ con $100\lambda<\min(1,d)$ pedimos el módulo a tolerancia $\lambda_1=\min(\lambda,\delta/8)$, reduciendo de ser necesario $\rho(\lambda_1)$ por debajo de $\rho(\delta/8)$ y de uno. En $[-D_2+1,D_2-1]$ tomamos una malla fija de paso menor que $\rho(\lambda_1)/10$ y $\zeta=\rho(\lambda_1)/10$. Se eligen $T^-,T^+$ de la malla próximos a las posiciones respectivas. Se leen las ofertas en las filas más próximas, con error de posición $\le1/(2R)$. Para $n$ grande los puntos elegidos distan al menos $d$, las ventanas de radio $\zeta$ tienen acceso, módulo absoluto $\le D_0$ y oscilación $\le\lambda$. Con los cuatro errores de (E14) a lo sumo $\delta/8$ cada uno, queda
$$
                (P-Q)(T^-)-(P-Q)(T^+)\ge d.                         \tag{E15}
$$
Sólo se retiene la existencia de esa pareja en la malla, verificable por ambas listas exteriores y sin identificar en los datos las posiciones interiores de las ramas que dieron la prueba.


### 5.3. Evitación incluso con un salto artificial

Se permite en (E13) un salto artificial de cero a cuatro filas en módulo en cualquier fecha $s\in[-1/2,1/2]$ y en cualquier columna. Su premio físico es cero y su contribución a $Z$ es $r$ por el desplazamiento con signo. Para ver el efecto de ese salto, tomemos una realización ordinaria y un camino entre los cortes con una oferta superior finita. Se adjunta una continuación que realice la lista superior, y hasta el salto se parte de la altura verdadera en la punta inferior. Interrumpimos el camino en la cara anterior al salto artificial. El premio físico acumulado no supera la altura verdadera en la fila anterior en esa cara. Se lo puede sustituir por la altura verdadera en la fila posterior en la **misma** cara, perdiendo a lo sumo cuatro veces el máximo de gradientes físicos unitarios en ese segmento. La continuación física ya es realizable hasta la lectura. Todas las correcciones afines en la concatenación original, incluyendo el salto, se cancelan al comparar los premios físicos. Si el salto se sitúa en una marca, se aplica el argumento en la cara en la cual se hace, antes o después del uso físico de la marca como corresponda.

Estos gradientes son simultáneamente $\le(\log n)^2$ salvo probabilidad menor que cualquier potencia inversa de $n$ en la ley ordinaria. Damos los detalles para los sitios y fechas no prefijados. En todo el horizonte de (E2) ampliado por un factor fijo se incluyen todas las filas que puedan tener una continuación a alguno de los terminales. Dado un largo $m$ la esperanza del número de listas invertidas de ese largo a un terminal fijo se acota por $(C T)^m/m!$ en un horizonte de longitud $T$ por 001. Se puede agregar un único salto artificial de hasta cuatro filas pagando el número de posiciones $m+1$ y las nueve opciones de desplazamiento. Se omite en ese conteo la época del salto, pues sólo interesa la existencia de una lista ordenada de marcas físicas y el desplazamiento acumulado. Se prolonga por espera al empezar antes de la primera marca, si es necesario. Esto permite restringir a un radio polinómico fijo alrededor de los terminales, sumando también sus cantidades polinómicas y tomando $m$ mayor que una constante grande por $T+n^2$. Se añaden seis filas al margen. En cada arista las alturas sólo cambian al sonar una de sus dos columnas. En el inicio determinista la cola exponencial es la de (559) en longitud uno. Antes de cada marca la misma cota se usa por Mecke en la ley ordinaria. Después de actualizar, el nuevo módulo de un gradiente es a lo sumo uno más una suma de módulos de gradientes vecinos anteriores por la fórmula de actualización. Se hace unión sobre aristas y se integran las tasas en el horizonte polinómico. Quedan controladas ambas caras y todos los tiempos intermedios. Ningún punto aleatorio de lectura se ha tratado como un sitio de ley no sesgada.

Como $B\ge c S^{1/4}$ en todos los índices, la pérdida normalizada es $o(1)$. Se conserva por tanto la cota con $D_0$ en (E13), ampliada en §5.2. Como condición de la celda conservamos **sólo** el enunciado para trayectorias que evitan el recinto e incluyen, si se desea, el salto con ambas caras en su exterior. Ésta es información de $\mathcal O_C$ porque las listas ancladas lo son y sólo se consultan marcas exteriores. Su medibilidad se ve también agotando por conos y cajas finitas. Dentro de una caja las opciones físicas son listas finitas, y para verificar que cabe el salto en una espera se intersecta el intervalo temporal admisible con las desigualdades afines de evitación para sus dos filas. Las alternativas que coinciden con una marca se ensayan en las dos caras mencionadas. Se conserva la exigencia en los sitios de borde aun si una columna entera permanece en él.

## 6. Probabilidades de premios locales en el exterior

Tomamos tres opciones deterministas de fechas de puertas de *barreras_contacto.md* en $[-2,2]$ según sus apartados de conectores y de elección de premios. Los intervalos de opciones diferentes tienen distancia al menos $\sigma_0>0$ fija en unidades de $S$. Para cada puerta hay una lista determinista finita de ensayos $(E,G_0)$ con la ley de (Puerta), a saber
$$
             \mathbb P(E)\ge p_\sigma>0,\qquad
             \mathbb P(G_0^c\mid E)\le\pi .
$$
El primero depende únicamente de relojes en los radios locales de esa puerta, contenidos en $U_C$, y el segundo de la misma losa temporal completa. Las listas ya incluyen todas las elecciones posibles de los dos puntos de malla y de las alturas discretizadas de referencia. Su tamaño se fija antes de reducir $\pi$ y la duración $\sigma$ de la puerta. A un mismo índice, se trasladan entre celdas las opciones y los ensayos, usando las mismas reglas deterministas de redondeo.

Para toda celda candidata determinista,
$$
 \mathbb E\!\left[\mathbb P(G_0^c\mid E,\mathcal O_C)\right]\le\pi,
 \qquad
 \mathbb P\{\mathbb P(G_0^c\mid E,\mathcal O_C)>\sqrt\pi\}\le\sqrt\pi .
$$
En efecto la primera probabilidad condicional es la media de $\mathbf1_{G_0^c\cap E}$ dados los relojes exteriores dividida por el número determinista $\mathbb P(E)$, por independencia de $E$ y del exterior. Sólo se consultan en ella las partes de esa losa temporal exteriores a $U_C$. No se paga un factor adicional $1/p_\sigma$.

Para cada candidata de un centro entero a lo sumo una opción puede tener alguna puerta a distancia menor que $\sigma_0 S/3$ de $u_0$. Para las demás se unen los ensayos de todas las puertas alejadas, precios y posiciones, separando las losas anteriores y posteriores a $u_0$. Cada grupo usa sólo tiempos entre $\sigma_0 S/3$ y $4S$ de su lado. Los fallos por grupo e índice tienen probabilidad $\le C_{\rm lista}\sqrt\pi$, incluyendo la cantidad acotada de candidatas. Se elige $\pi$ suficientemente pequeña para §4.3 manteniendo la separación $\sigma_0$ fijada antes. Por tanto salvo el presupuesto fijado de índices por centro, en cada candidata al menos dos opciones pasan en todos sus ensayos la prueba
$$
               \mathbb P(G_0^c\mid E,\mathcal O_C)\le\sqrt\pi .
                                                                    \tag{E16}
$$
La condición exterior que se conserva es la existencia de dos opciones, sin mención del centro entero ni de la opción descartada en la prueba. En dos exteriores admisibles hay al menos una opción común, que se puede elegir antes del sorteo de la referencia.


## 7. Parámetros y transferencia a la ley marcada

Fijados el compacto, la fracción $\eta$ y el parámetro común $n$, se llama admisible una celda con $t_2<0$ que verifica (E12), (E13) con constante $D_0$ en la versión de evitación de §5.3, la condición de dos puertos de §5.2 incluida (E15), el fondo condicional (E7) y las dos opciones de (E16). Sólo se usan esas condiciones exteriores. No se retienen la identidad de las ramas, los perfiles de los cortes $2,3$, el éxito de ninguna conexión en el recinto, los gradientes en la muestra original o los auxiliares usados para probar su frecuencia.

Para claridad, el orden de elección de las constantes es el siguiente.

1. Se reparte $\eta |I|$ entre un número fijo de presupuestos para (E1), §§4.1–4.2, las pruebas laterales de acceso y módulo y las dos orientaciones de §6. Se usa en todas las pruebas ordinarias salvo (E1) y los bordes una potencia de fallo prefijada grande, por ejemplo $H_*=6$ después de la unión en centros. Se toma $\delta$ de (E1). Las cajas de prueba ordinaria necesitan una constante de §4.1 que se puede fijar sin el fondo condicional. Así se fijan los compactos $D_2,D_3$, la cota exterior $D_0$ independiente del radio del recinto, la separación $d$, y luego para cualquier $\lambda$ suficientemente pequeña la malla, el radio $\zeta$ y los módulos.
2. Para el fondo se usa $p_0=p_c/100$ donde $p_c$ es la probabilidad de reunión para el radio propio dos de las puertas. Vale para cualquier $p_0>0$ fijo. Se vuelve a aplicar §4.1 con un presupuesto propio para obtener (E7) con $V_0$ independiente de $W$. El parámetro de reunión se obtiene en *barreras_contacto.md* antes de la preparación de la referencia común. Si se precisan constantes distintas en las aplicaciones de §4.1 se aumentan localmente en la prueba pertinente. No hace falta volver a elegir los puertos.
3. En la preparación se toman las opciones de fechas, compactos de pruebas y listas con el orden de *barreras_contacto.md*. Se fija $\sigma_0$ y se elige $\pi$ tan pequeña que sirva también al coste de §6. Se toma la duración pequeña después. El radio $W$ se elige fijo suficientemente grande para el anidamiento, los radios de consulta, las restricciones de la referencia y la estimación de masa de *browniano.md* §8 o §11, que sólo usa $D_0$ como dato exterior. Todas las cotas de frecuencia valen para cada $W$ fijo así elegido. No se pide una realización común para todos los $W$.
4. El valor de $A$ en (E4) puede ser cualquier constante fija. Aumentarlo sólo cambia el umbral de $n$ para que haya una cantidad acotada de candidatas y para los márgenes temporales. Las potencias de fallo anteriores se pueden fijar antes de elegir ese margen de tiempo.

Al unir las excepciones se obtiene en la ley ordinaria, para algún $\kappa_1>0$,
$$
 \Pr\{\text{para más de }\eta |I|\text{ índices, alguna celda de (E4)
                         es inadmisible}\}\le C n^{-\kappa_1}.      \tag{E17}
$$
Esto incluye la excepción global del rango de (E2) si se la añade a la izquierda. Los parámetros son uniformes en el precio y los dos grupos, para cada elección determinista de éstos. Los éxitos simultáneos sobre los centros deterministas no imponen un evento común sobre todos los precios ni sobre todas las listas.

En la medida de (BR12), la condición de que el ensayo marcado $(k,v)$ tenga más de $\eta|I|$ índices inadmisibles es una condición de los exteriores de los recintos que contienen ese par. Las aristas están indexadas por su fila inferior $k$ después de la separación, cualquiera sea la columna actualizada. En cada recinto el margen entre la celda y el complemento del recinto es al menos $3S/2$ en tiempo y $(W-1/2)R$ transversalmente. Por tanto contiene con holgura los dos emplazamientos de la inserción para $\Pi$, así como **todas las traslaciones posibles** del rectángulo y las cuatro columnas de ajuste del redibujo de §6 de *browniano.md* para cada $\tau>0$ fijo. El radio y la duración de las sustituciones y el desplazamiento de la característica en ellas son $O_\tau(\log n)$, menores que los márgenes en todas las escalas consideradas. Los perfiles al corte inferior y los premios futuros al superior no cambian. Tampoco cambian los caminos que evitan el recinto ni las probabilidades condicionales leídas en esos exteriores. Se pueden elegir sus versiones de una vez para la familia numerable de celdas. No se exige que el nuevo punto de separación permanezca dentro de la misma **celda** cuando se usa (BR7).

Para la parte $\Pi$ de la medida se aplica Mecke. Al insertar la marca hay una separación ordinaria en $(k,v)$ y se conserva el fallo de los exteriores originales. Su masa está acotada por (E17) por unicidad de la separación. Para la parte $H^\flat$ se aplica (BR7) con su variante de §8.1. El suceso de imagen se elige como el de (E17) con $A\ge C_0+1$, $h=C_0\log n$ en el redibujo. En efecto la nueva separación tiene la misma fila $k$ y época $u\in[v-h,v]$. Así el punto original $k,v$ está cubierto por (E4) respecto del nuevo punto, incluso si hay un borde de celda entre ambos. Se fija primero el exponente $\kappa_1$ y luego $\tau>0$ tan pequeño que $\tau C_0<\kappa_1/2$. Queda un coste
$$
       C_\tau n^{-\kappa_\tau}
              +C_\tau(1+C_0\log n)^4 n^{\tau C_0-\kappa_1}.
$$
Por (BR12) la masa total es comparable con uno. Por ello para algún $c_1>0$
$$
      \mathbb P_*\{\#\{j\in I:\ C_j(k,v)\text{ inadmisible}\}>
                       \eta |I|\}\le C n^{-c_1}.                   \tag{E18}
$$
Esto alcanza la hipótesis de frecuencia de *browniano.md* §9, tanto para el argumento básico como para la tasa de §11.2. Las potencias pequeñas debidas a la ley de la bifurcación y al redibujo son suficientes. Los argumentos de anillos y ensayos de un lado se aplicaron exclusivamente en la ley ordinaria.

## 8. Alcance

El paso externo usa (E1) en la ley ordinaria y no lo prueba. Con las cotas ya numeradas hasta 091, (E5)–(E10) no requieren (E1). La pérdida de (E1) se usa en (E14) para obtener los dos puertos, sin suponer separación transversal previa ni la continuidad del perfil de equilibrio a priori. El enlace entre los relojes de dos recintos y la construcción de (Puerta) son insumos independientes para la comparación, descritos en *revisiones/barreras_contacto.md*. Ninguna prueba de probabilidad condicional aquí utiliza la ley marcada para rellenar el recinto. Las versiones con lista de un sitio o con varias etiquetas obedecen los mismos pasos, sin coste en la magnitud de los premios enteros.

