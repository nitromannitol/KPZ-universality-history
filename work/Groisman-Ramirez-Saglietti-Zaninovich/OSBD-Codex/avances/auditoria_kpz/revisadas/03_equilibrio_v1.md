# Equilibrio y ruido temporal

## Gradientes, densidad y orden

Escribimos $\eta_i=h_{i-1}-h_i$, $f(x)=1+x^+$, $R(x)=x-f(x)=\min(x,0)-1$. En una marca de $i$ se envía $f(\eta_i)$ a $i+1$ y queda $R(\eta_i)$ en $i$. Ambas funciones son no decrecientes. Para la corriente $J_i(t)=h_i(t)-h_i(0)$,
$$
 \eta_i(t)=\eta_i(0)+J_{i-1}(t)-J_i(t).
 \tag{Conservación}
$$
En gradientes enteros con la topología producto la dinámica es Feller. Para un número finito de coordenadas finales sólo importa un intervalo inicial aleatoriamente finito, por el alcance. La convergencia de estados iniciales implica la de los finales casi seguramente en acoplamiento común y se aplica convergencia dominada a funciones continuas acotadas.

Consideremos leyes invariantes por traslaciones y por esta evolución, de primer momento absoluto finito. Con media $m$ y flujo $j'=\mathbb E f(\eta_0)$ se tiene $\mathbb E J_0(t)=tj'$ por compensación. Dado el ambiente posterior al corte, la esperanza del máximo sobre la entrada anclada domina el máximo con la entrada media. Así $j'\ge v_t(m)$ para todo $t$ y
$$
 \mathbb E\mathcal C_c(\eta_0)=j'-cm\ge v(m)-cm\ge G(c),
 \quad \mathcal C_c(x)=1+(1-c)x^++cx^- .
 \tag{Costo}
$$
La densidad espacial de Birkhoff es común a ambos semiejes y se conserva casi seguramente en cada tiempo fijo. En efecto, $J_{\pm n}(t)/n\to0$ casi seguramente por integrabilidad, traslación y suma de colas en (Conservación). Al condicionar en la densidad se conserva por tanto la invariancia, primero en cilindros de una familia numerable y tiempos racionales y después por continuidad por la derecha. La media condicionada es esa densidad. En igualdad en (Costo) cada componente minimiza casi seguramente, luego tiene densidad $r=r(c)$ por unicidad del apoyo. Recíprocamente en una ley de densidad determinista $r$, $J_0(t)/t\to v(r)$ en probabilidad por (Caminos). Los incrementos unitarios estacionarios integrables dan por Birkhoff el mismo límite casi seguro y en media, hacia el futuro y, en una realización bilateral, hacia el pasado cambiando de signo. La monotonía interpola los tiempos. Así $j'=v(r)$.

Dos o más de esas leyes se pueden acoplar en equilibrio de relojes comunes. Se promedian los estados en el tiempo partiendo del producto. Hay ajuste por las marginales y todo límite es invariante por Feller y por el desplazamiento del promedio. Para dos copias, $\delta_i=\eta_i-\xi_i$, $L_i=f(\eta_i)-f(\xi_i)$, las partes enviada y retenida tienen el mismo signo débil. En cualquier acoplamiento invariante por traslación la compensación da
$$
 \mathbb E|\delta_0(t)|-\mathbb E|\delta_0(0)|
   =-\int_0^t\mathbb E\{|L_0|+|\delta_1|-|L_0+\delta_1|\}(s)\,ds .
 \tag{Cancelación}
$$
En equilibrio casi seguramente no hay cancelaciones en ningún salto. Si hubiera signos contrarios en $i<j$ fijamos los valores en un cilindro de masa positiva de $i-1$ a $j$. Congelamos $i-2$ y $j$. Para $l=i,\ldots,j-1$ hacemos sonar $l-1$ hasta que en $l$ ambas componentes sean positivas y entonces hacemos sonar $l$. Cada envío agrega al menos uno. Sin cancelación previa la discrepancia de $i$ conserva su signo y viaja íntegra hasta $j$, donde forzaría cancelación. La lista finita prescrita, sin otros anillos en la banda, tiene probabilidad positiva. Se sigue el orden global. Densidades deterministas distintas fijan la orientación. A igual densidad la media espacial de $|\delta|$ es cero y por Birkhoff hay igualdad. Esto prueba unicidad al realizar la densidad.

Para una ley ya realizada, dos copias independientes con futuro común satisfacen $\mathbb E|\delta_0(t)|\downarrow0$. En efecto los límites del promedio son diagonales y hay integrabilidad uniforme por las marginales fijas. En la dinámica bilateral estacionaria construida por consistencia en ventanas, condicionalmente a los relojes de $(-t,0]$ las dos copias desde $-t$ dan en cero muestras independientes de la misma ley condicional. Para cada indicador de valor en una coordenada, el promedio de su varianza condicional tiende a cero. La convergencia de martingalas muestra que el estado es función del pasado de los relojes. La representación conmuta con traslaciones por unicidad condicional. Podemos usar versiones así para cualquier lista finita de pendientes, ordenadas por el argumento anterior.

## Tándem con entrada simple

Fijemos $r=r(c)$, $j=v(r)>1$. En la fila cero usemos como altura una entrada de Poisson bilateral de tasa $j$ y saltos unitarios anclada en cero. En las siguientes filas usemos relojes independientes de tasa uno, independientes de la entrada. Definimos
$$
 h_k(t)=\sup_{s\in N_k,\ s\le t}\{h_{k-1}(s)+1+N_k(s,t]\},\qquad k\ge1 .
 \tag{Tándem}
$$
Para cada $k$ fijo las diferencias con la entrada son estacionarias en tiempo y tienen colas exponenciales. Por abajo, seguir las últimas marcas da $h_k(t)\ge h_0(t-\Gamma_k)+k$, donde $\Gamma_k$ es una suma de $k$ exponenciales independientes de tasa uno, independiente de la entrada. Por arriba, para $t-s\in[l,l+1)$ un candidato menos $h_0(t)$ es a lo sumo
$$
 h_{k-1}(t-l)-h_0(t-l)+1+N_k(t-l-1,t]
                     -[h_0(t)-h_0(t-l)] .
$$
Las alturas son no decrecientes por la fórmula. Por inducción el primer término de diferencia tiene cola exponencial y los conteos tienen medias $l+1,jl$. La probabilidad de exceder $z\ge0$ es $\le C_k e^{-d_k(l+z)}$ repartiendo entre los errores la tolerancia $z+(j-1)l-2$ y aplicando Chernoff. El mismo cálculo con umbral $-(j-1)l/2$ para $l$ grande muestra que el máximo se alcanza. Se construye en tiempos enteros y entre ellos por la recursión en las marcas. La estacionariedad de las diferencias se sigue por traslación. Son causales, aunque el ancla de la altura sea posterior. Para $k\ge1$ la regla de salto es la original. De la media constante de $h_k-h_0$ y compensación,
$$
 \mathbb E[h_k(t)-h_k(0)]=jt,\qquad \mathbb E f(\eta_k)=j .
 \tag{Tasa}
$$

## Límite espacial del tándem

Tenemos $\mathbb E h_n(0)/n\to-r$. Para el minorante, a tiempo $-t=-n/c$ se tiene $h_1(-t)\ge h_0(-t-E)+1$ con $E$ la edad exponencial de la fila uno. Se prosigue con la semilla de uno a $n$. Por (Forma) y la ley de la entrada el límite inferior en probabilidad es $\ge(-j+G(c))/c=-r$. La parte negativa dividida por $n$ está acotada en $L^2$ por el argumento con $\Gamma_n$.

Toda opción nace en la fila cero a tiempo $-u$ al pasar a la primera. Para $m-1\le u<m$ se prolonga hacia atrás por permanencia en cero usando allí un reloj auxiliar independiente de tasa uno. Completando la recta hacia la izquierda, para cualquier elección determinista $z_m$ tenemos
$$
 h_n(0)\le\sup_{m\ge1}\{h_0(1-m)+W_m^{(n)}(z_m)-z_m n\}
$$
con $W^{(n)}$ el máximo afín al destino $n$. Para $m\ge Dn$ usemos $z<r$, de modo que $v(z)<j$ por la positividad de las subderivadas. Por (Forma) y Chernoff los términos tras sumar $rn$ son negativos salvo error $Ce^{-dm}$ para $D$ grande. Sus partes positivas tienen norma segunda $\le C(m+n)$ por (Palabras), luego su aporte a la media del máximo positivo es $o(1)$. Para $m<Dn$ usemos $z_m=r$. En $[\delta n,Dn]$ las mismas estimaciones con tolerancia arbitraria $\epsilon m$ dan un aporte $\le 2\epsilon Dn+O(1)+o(1)$. Para $m<\delta n$ basta el máximo de marcas en duración $\lceil\delta n\rceil$ al mismo destino multiplicado por $1+|r|$, de media $O(\delta n+1)$. Se hacen tender a cero $\epsilon,\delta$.

Veamos el sistema desde una fila uniforme entre uno y $n$, completando las filas no positivas originales con gradientes cero. El costo medio en el origen es
$$
 j+c\,\mathbb E h_n(0)/n\longrightarrow G(c).
$$
Se obtiene el mismo límite en cualquier coordenada fija por diferencia de sumas hasta índices desplazados. Como $0<c<1$ hay ajuste en cada coordenada y en el producto numerable. Todo límite es invariante por traslación y por la evolución. Para esta última, a tiempo positivo fijo truncamos el cono de dependencia por la cola de Poisson. Con probabilidad tendiente a uno las filas de la ventana truncada están en el interior del tándem y se aplica estacionariedad temporal. Fatou y (Costo) implican igualdad, y por el primer apartado existe un único límite $\mu_r$ de densidad determinista $r$. Convergen los primeros momentos absolutos en cada fila por convergencia de las esperanzas de los costos y truncación. Por el mismo corte en el cono convergen conjuntamente las alturas relativas en listas finitas de espacio y tiempo. Sus corrientes no negativas tienen medias $jt$ que convergen a la media límite, por tanto también hay integrabilidad uniforme.

En la recta, los incrementos bilaterales de la altura de $i-1$ son independientes de todo $N_i$. Basta construir en una ventana que comience antes de los dos tramos consultados y usar la dependencia unilateral. En (Caminos), en la fila $i$, la opción de permanecer desde $-T$ hasta tiempo $t$ tiende a $-\infty$ por la ley bilateral de corriente y $j>1$. Se recupera (Tándem) en cada fila. En particular la transformación de una entrada temporal de equilibrio por un reloj independiente preserva la ley de los incrementos. No se supone independencia entre los saltos de esa entrada.


## Mover una inserción

En el tándem tomemos $F=h_p(t)$, $G_0=h_q(0)$, $1\le p\le q$, $t>0$, y $Q(t)=F-G_0$. Para $\Phi$ convexa Lipschitz en los enteros y $\phi(x)=\Phi(x+1)-\Phi(x)$ probaremos
$$
 \mathbb E[\Phi(Q(t)+f(\eta_p(t)))-\Phi(Q(t))]
             \ge j\mathbb E\phi(Q(t)).
 \tag{Generador}
$$
La comparación es a tiempos deterministas. El siguiente cálculo por capas será útil también para otros pares de destinos.

Anclamos la entrada antes de la ventana de inserciones. Cambiar el ancla traslada las dos alturas por igual. Sea $h=(F,G_0)$ y $h^i$ el par con una marca añadida en la fila $i$ a tiempo $u\le t$, con respuesta $A=h^i-h\ge0$. Por monotonía y contracción en norma supremo, ambas coordenadas están acotadas por $f(\eta_i(u-))$ en el interior, por uno en la entrada. Definamos
$$
 \begin{aligned}
 P(h,A)&=\sum_{w=1}^{A_F}
  \phi\big(F+(A_F-w)^+-G_0-(A_G-w)^+\big),\\
 K(u)&=\mathbb E\sum_{i=0}^q\lambda_i P(h,h^i-h),
              \qquad \lambda_0=j,\quad\lambda_i=1\ (i\ge1).
 \end{aligned}
 \tag{Capas}
$$
Recorremos $w$ en orden decreciente. En cada paso que agrega uno en $F$ se lee $\phi$ antes del incremento. Para $u>0$ se tiene $A_G=0$ y la suma telescopa. En $u=t$ sólo la fila $p$ influye y se obtiene el primer miembro de (Generador). En el paso por cero se quita la respuesta en $G_0$ con variación no negativa por monotonía de $\phi$. El intercambio con esperanza en el corte se justifica por la cota $1+(h_{i-1}(1)-h_i(-1))^+$ para el tamaño interior a distancia de tiempo $\le1$ de cero, integrable por (Tándem).

**Cruzar una arista.** Dentro de cada intervalo sin lecturas movemos la inserción hacia tiempos crecientes. Los operadores en filas no contiguas conmutan y en una misma fila son idénticos. Sólo cambian las respuestas al cruzar marcas de filas adyacentes. Para la arista $i,l=i+1$ integramos la marca real por (Inserción), en el fondo sin ella. Los superíndices se leen por orden de aplicación. Escribimos, coordenada a coordenada,
$$
 H=h^{li}=h^i\vee h^l,\qquad U=H-h^i,\quad X=H-h^l,\quad d=h^{il}-H .
$$
En el primer orden no se pueden usar ambas marcas en un solo camino, en el segundo se puede además transmitir la nueva altura de $i$ a $l$ ganando uno. Vale también para la entrada que sube una unidad. En particular $d\ge0$. La variación de $K$ es la integral de la suma sobre aristas de $\lambda_i\lambda_l$ por la esperanza de
$$
 P(H-U,U+d)-P(H-U,U)-P(H-X,X+d)+P(H-X,X).
 \tag{Intercambio}
$$
La inserción en $l$ al cruzar $i$ pasa del orden $li$ a $il$, la de $i$ al cruzar $l$ hace lo contrario. La fórmula se obtiene sumando los saltos entre los tiempos de lectura. Los costos de dos inserciones son a lo sumo la suma de los dos incrementos simples en sus filas por contracción. En un tándem finito (Tasa) justifica la integración absoluta. Para $u>0$ el telescopado en el único destino activo da cero.


Para $u<0$ escribamos $b_i',b_l'$ para las alturas que producen las respectivas marcas simples en sus filas, $P_i^a$ para el premio desde $i$ hasta el destino $a=F,G_0$ en el futuro, permitiendo $-\infty$ y usando en cero el conteo de la entrada. Entonces
$$
 L_a=b_i'+P_i^a,\quad R_a=1+b_i'+P_l^a,\quad
 X_a=(L_a-h_a^l)^+,\qquad d_a=(R_a-H_a)^+ .
$$
Se tiene $d_a\le D=(1+b_i'-b_l')^+$, con igualdad si $U_a>0$ porque entonces $H_a=b_l'+P_l^a$. Las capas $w>D$ de $U+d$ recorren exactamente $U$ en ambas coordenadas y las restantes recorren $d$ desde $H$. Esto sigue de $(U_a+d_a-w)^+=(U_a-(w-D))^+$ para $w>D$ y $=U_a+(d_a-w)^+$ para $w\le D$. Por tanto (Intercambio) vale
$$
                  P(H-X,X)+P(H,d)-P(H-X,X+d).
 \tag{Resto-X}
$$
Si $d_F>0$ y $X_G>0$ hay caminos de $l$ a $F$ y de $i$ a $G_0$. En cero el primero está a la izquierda de $q$ o en $q$, ya que $p\le q$. Por cruce existen también las otras dos conexiones y $R_F-L_F\le R_G-L_G$. Luego $d_F\le(R_F-L_F)^+\le(R_G-L_G)^+=d_G$ por $X_G>0$. Así
$$
                       d_F>d_G\quad\Longrightarrow\quad X_G=0.
 \tag{Orden-X}
$$
Antes del paso en $F$ desde el nivel $H_F+z$ para $-X_F\le z<d_F$, las alturas de la otra coordenada menos $H_G$ en el recorrido separado y en el conjunto son
$$
 C(z)=\begin{cases}\max(-X_G,z),& z<0,\\
                (d_G-d_F+z)^+,& z\ge0,\end{cases}
 \qquad A(z)=\max(-X_G,d_G-d_F+z).
$$
Si $d_G\ge d_F$ se tiene $C\le A$. En el otro caso son iguales por (Orden-X). Al restar la otra coordenada y usar $\phi$ creciente resulta (Resto-X) no negativo.

**Pasado remoto.** Para $\phi=1$ la variación total es nula, también al pasar por cero. Por (Tasa) la masa media total de las respuestas en $F$ es $j$ en todo tiempo. Cuando $u\to-\infty$, una marca de la entrada produce finalmente uno en ambos destinos casi seguramente. Basta tomar caminos que realizan (Tándem) y abandonan la entrada después de $u$, y usar la cota por uno. Podemos cambiar el ancla al retroceder porque $Q$ y las respuestas calculadas desde antes de la inserción son invariantes por ese cambio. La entrada agota por sí sola la masa media en el límite. La contribución de las demás filas tiende a cero por acotación de $\phi$. Así $K(-\infty)=j\mathbb E\phi(Q(t))$, lo que demuestra (Generador).

## Orden convexo y cota inferior

Sea $\Pi_j$ un proceso de Poisson de tasa $j$ independiente. Aplicamos (Generador) en el tiempo $u$ al test $\Phi_u(x)=\mathbb E\Phi(x+\Pi_j(t-u))$, convexo con la misma cota de Lipschitz. Como $\partial_u\Phi_u=-j\Delta\Phi_u$ para la diferencia hacia adelante, por compensación $\mathbb E\Phi_u(Q(u))$ es no decreciente en $0\le u\le t$. La integrabilidad se sigue de (Tasa) y los tiempos de lectura fijos no son marcas casi seguramente. Las medias coinciden por (Tasa). Promediamos sobre $1\le p\le n$, $q=p+m$ a $m\ge0$ fijo. Pasamos al límite con los primeros momentos ya justificados. En la recta bajo $\mu_r$, para $Q(t)=h_0(t)-h_m(0)$ resulta
$$
          Q(t)\ \ge_{\rm cx}\ Q(s)+\Pi_j(t-s),\qquad 0\le s\le t .
 \tag{Poisson-cx}
$$
El orden es para tests convexos Lipschitz, con igualdad de medias. Usando $m=s=0$ y el módulo centrado,
$$
 \mathbb E|J_0(t)-jt|\ge\mathbb E|\Pi_j(t)-jt|
                    \sim\sqrt{2jt/\pi}.
 \tag{Ruido}
$$
El equivalente usa el límite normal y la cota de segundo momento normalizado. La construcción no requirió segundos momentos de los gradientes de la recta.

