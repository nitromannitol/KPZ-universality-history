# 001 · Una inserción y dos futuros

14 de diciembre de 2026, versión 2. Modelo bilateral clásico en la recta, perfil plano, sitio terminal cero, tiempo real determinista $T>0$. Ley ordinaria de los relojes independientes de tasa uno. Todos los centros de varianza son las medias exactas. Las constantes son independientes de $T$ salvo subíndice explícito.

## 1. Construcción y límite

Cada marca en $i$ aplica $U_i h$ que sólo cambia la coordenada $i$ a $\max(h_{i-1},h_i+1,h_{i+1})$. Un camino sobre $(a,b]$ puede quedarse y cobrar uno al sonar su propia columna, saltar a un vecino al sonar **el destino** y cobrar cero, u omitir una marca. Es continuo por la derecha. Se cuenta una marca de corte en el primer tramo. Se admiten libremente retornos con los mismos relojes. $H_{a,b}(x,y)$ es el máximo desde $x$ hasta $y$ con dato cero sólo en $x$ y $-\infty$ fuera. Una conexión ausente recibe $-\infty$, también al sumarle una constante finita. Sólo se usa $H^+=\max(0,H)$ cuando se indica. La composición por máximo más suma sigue por separar las listas de marcas usadas.

En $[-R,R]$ ignoramos vecinos exteriores y prohibimos salir. Denotamos por $B_T^R$ la lectura plana y por $B_T$ la de la recta. Sea $L_T$ la mayor longitud de una lista de marcas utilizables que termina en cero, contando también saltos. Tomar sus últimas $n$ marcas y sumar los momentos factoriales para sitios sucesivos a distancia a lo sumo uno da
$$
 \mathbb P(L_T\ge n)\le 3^{n-1}T^n/n!,\qquad
 \|1+L_T\|_p\le C_p(1+T)\quad(1\le p<\infty).
$$
Los momentos factoriales se obtienen en una caja condicionando en el conteo y ordenando puntos independientes uniformes. No se necesita que los sitios sean distintos. El origen y las posiciones de la lista quedan a distancia a lo sumo su longitud del destino. El cono es finito casi seguramente y
$$
 0\le B_T-B_T^R\le L_T\mathbf1_{\{L_T>R\}},\qquad
 \|B_T-B_T^R\|_2\le C(1+T)\mathbb P(L_T>R)^{1/4}.
$$
La última cota es exponencial para $R\ge 6\mathrm e (1+T)$. Los mismos controles en traslaciones y horizontes enteros construyen el proceso simultáneamente en sitios y tiempos acotados. El cono hacia adelante desde una semilla tiene la misma cota salvo un factor tres. En dimensión uno la frontera derecha avanza con esperas de tasa uno por la propiedad de Markov fuerte, y análogamente la izquierda. Visto desde un destino hacia atrás, la primera ampliación hacia la derecha ocurre al sonar el propio destino y las siguientes al sonar el extremo derecho actual. En ambos sentidos los alcances marginales son Poisson de media la duración. No se postula independencia entre ambos alcances.

## 2. Respuesta exacta, sin desempate

Para un tiempo de prueba $s$ sin anillo, $h=h(s-)$, $K_j=H_{s,T}(j,0)$ y $M=\max_j(h_j+K_j)=B_T$. Definamos
$$
 a_i(h)=\max(1,h_{i-1}-h_i,h_{i+1}-h_i),\qquad
 D_{i,s}B_T=(h_i+K_i+a_i-M)^+ .
 \tag{1}
$$
La segunda igualdad es la variación al aplicar $U_i$ justo antes del futuro. Sólo cambia ese término del máximo y el máximo no disminuye. Si $K_i=-\infty$ la respuesta es cero. En empate por el primer lugar vale $a_i$ y con déficit $d>0$ vale $(a_i-d)^+$. Por ejemplo, con tres marcas previas en $-1$, ninguna en $0,1$ y ningún anillo posterior en cero, insertar en cero gana al menos tres. Para ver un perdedor estricto que gana, tomemos antes del corte cuatro marcas en $-2$ y después una en $0$ seguida de otra en $0$, sin otras en $[-3,3]$ durante todo el ensayo. La inserción en $-1$ gana tres frente a la altura ordinaria dos, pues $h_{-1}+K_{-1}=1$. No interviene un desempate. En la caja se omiten los vecinos ausentes.

## 3. Representación directa

Usamos la filtración natural temporal completada de todos los relojes, con futuro independiente. En la caja finita sea $P_u f(h)$ la esperanza al cabo de $u$ empezando en $h$, para $f(h)=h_0$. Su serie condicionada al número total de marcas es diferenciable término a término en intervalos compactos, pues $|f|$ se acota por la norma inicial más el conteo. Así $\partial_u P_u f=\sum_i(P_u f\circ U_i-P_u f)$. Aplicando la regla de la cadena entre marcas a $P_{T-s}f(h(s))$ obtenemos
$$
 B_T^R-\mathbb E B_T^R=\sum_i\int_0^T q_i^R(s)(dN_i(s)-ds),\quad
 q_i^R(s)=P_{T-s}f(U_i h(s-))-P_{T-s}f(h(s-)).
$$
Fuera de la caja el integrando es cero. Es predecible por la continuidad en el parámetro temporal y el uso de los límites por la izquierda, y cuadrado integrable por el conteo. Equivale a la media de (1) sobre un futuro fresco. Para funciones simples predecibles la isometría es la ortogonalidad de incrementos compensados y su varianza condicional igual al largo del intervalo. Por densidad define la integral en el espacio de cuadrado integrable para probabilidad por tiempo por conteo.

Con $T$ fijo, la isometría de diferencias y §1 dan un límite predecible en ese espacio. Para cada $i,s$ fijos las cuatro lecturas que intervienen con y sin marca se estabilizan al agotar las cajas. En efecto, antes de la marca sólo agregamos como posibles ancestros $i,i\pm1$, todos de cono finito. Ambas respuestas, en caja y en la recta, se acotan por $(1+h_{i-1}+h_{i+1})\mathbf1_{\{K_i> -\infty\}}$ con alturas planas de la recta. La convergencia en segunda media para cada coordenada y en tiempo por dominación identifica el límite con $q_i=\mathbb E[D_{i,s}B_T\mid\mathcal F_{s-}]$ casi en todo punto. También el gradiente bruto está en el espacio de cuadrado integrable a $T$ fijo, por independencia de $a_i$ y el acceso, cuya suma de probabilidades es $1+2(T-s)$. Esto prueba la versión necesaria de Clark–Ocone sin teorema de representación externo. En particular
$$
 \operatorname{Var} B_T=\int_0^T\sum_i\mathbb E q_i^2\,ds
  =\int_0^T\sum_i\mathbb E[D_{i,s}^{(1)}B_T\, D_{i,s}^{(2)}B_T]\,ds .
 \tag{2}
$$
Se muestrean una vez todos los relojes anteriores y dos veces, condicionalmente independientes, **todos** los posteriores. La diagonal de un solo futuro da en general sólo una cota superior.

## 4. Masa constante y cota uniforme

En caja, para todo $0\le s\le T$ la suma de las medias de $q_i^R$ vale $\partial_T\mathbb E B_T^R=\mathbb E a_0(h^R(T))$ por la ecuación de semigrupo en el corte. Los límites por la izquierda se reemplazan por el dato inicial en cero. La dominación común por alturas de la recta y acceso del §3 permite sumar al pasar al límite. Por compensación en el sitio cero y continuidad en media de $a_0$,
$$
  \sum_i\mathbb E q_i(s)=b'(T)=\mathbb E a_0(h(T))=:j_T,\qquad b(T)=\mathbb E B_T .
 \tag{3}
$$
Ésta es una identidad de medias sin condicionar. La suma condicionada depende del pasado.

He aquí un control uniforme sin hipótesis de forma. Para $\eta_i=h_{i-1}-h_i$ la transformación de $(\eta_i,\eta_{i+1})=(u,v)$ es $(u-a,v+a)$ con $a=\max(1,u,-v)$. Ambas coordenadas son no decrecientes en ambas variables, como se ve escribiendo la primera como $\min(u-1,0,u+v)$ y la segunda como $\max(v+1,u+v,0)$. Su suma se conserva. Luego las distancias en norma uno no aumentan en el par, por comparación con el mínimo y el máximo coordenados. Para dos procesos en acoplamiento común de ley conjunta invariante por traslaciones espaciales esto da
$$
 \mathbb E|\eta_0(t)-\xi_0(t)|\le \mathbb E|\eta_0(0)-\xi_0(0)|.
 \tag{4}
$$
En efecto, al compensar los dos relojes que tocan la coordenada cero, la derivada es la media del cambio de distancia del par por traslación. Bastan primeros momentos uniformemente acotados en ventanas acotadas, disponibles aquí por el cono. 

Por simetría espacial y traslación, $\mathbb E|\eta_0(t)|\le2j_t$. Como $b(t)\le C(1+t)$, existen tiempos arbitrariamente grandes con $\mathbb E|\eta_0(t)|\le C_0$. Para obtener un control a **todo** tiempo $t$ se elige $u$ tal que $\mathbb E|\eta_0(u)|+\mathbb E|\eta_0(u+t)|\le C_1$, promediando $u$ en $[0,L]$ con $L\ge1+t$. Se compara el plano con la ley a tiempo $u$ y relojes comunes frescos por (4). Así $\mathbb E|\eta_0(t)|\le C_1$, y
$$
                      1\le j_T\le 1+2C_1.
 \tag{5}
$$
El argumento compara igualmente una recta $h_i(0)=-ri$ con el plano, dando $\mathbb E a_0(h^r(t))\le C(1+|r|)$ para todo tiempo y pendiente real. No se usó existencia de un equilibrio.

## 5. Dispersión, extremos y piso

Sea $I=[\delta T,(1-\delta)T]$, $0<\delta<1/2$, $A>1$ y $\lambda>0$. De (2)–(5) se sigue
$$
 \frac{\operatorname{Var}B_T}{T}\le C\lambda+2C\delta A+
 \frac1T\int_I\mathbb E\sum_i q_i^2\mathbf1_{\{a_i\le A,\ q_i>\lambda\}}ds+
 \frac1T\int_0^T\mathbb E\sum_i q_i^2\mathbf1_{\{a_i>A\}}ds .
 \tag{6}
$$
La tercera contribución es a lo sumo $A^2$ por el promedio temporal del número esperado de esos sitios. Basta que ese número promediado sea $o(1)$ a $A,\delta,\lambda$ fijos y que el límite superior de la cuarta contribución tienda a cero cuando $A\to\infty$. Primero se toma $T\to\infty$, después $\delta,\lambda\downarrow0$ a $A$ fijo y por último $A\to\infty$. Equivalentemente para la parte interior basta que $q$ sea pequeño en probabilidad bajo el muestreo de densidad $q_i/(Tj_T)$ contra $ds$, conteo y ley del pasado, restringiendo sin renormalizar a $a_i\le A$ y $s\in I$. Esta ley ya integra uno antes de restringir. No se deduce de una cota sobre $\sup_i\mathbb E q_i$.

Para el piso, con $u=T-s$ y $\epsilon>0$, el acceso desde $|i|>(1+\epsilon)u$ y (5) acotan la masa exterior por $C_\epsilon e^{-c_\epsilon u}$, sumando la cola de una Poisson. En el interior, Jensen y Cauchy dan al menos $(j_T-C_\epsilon e^{-c_\epsilon u})_+^2/(1+2(1+\epsilon)u)$ en el integrando. Integrando y haciendo $\epsilon\downarrow0$,
$$
 \liminf_{T\to\infty}\frac{\operatorname{Var} B_T}{j_T^2\log T}\ge\frac12 .
 \tag{7}
$$
No hace falta suponer que $j_T$ converja.

## 6. Siguiente estimación

Por la fórmula de Mecke (en volumen finito se separa un punto de la serie de Poisson y luego se agotan cajas), para $p\ge1$ el costo bruto integrado $\int\sum_i\mathbb E D_{i,s}^p ds$ es la suma media de las pérdidas a potencia $p$ al borrar cada marca real. Sólo cuentan marcas de cualquier óptimo fijo de la realización original, con pérdida a lo sumo $a_i$ inmediatamente antes. Lo mismo vale con el indicador de $a_i>A$. Una cota $C_p(1+T)$ sobre la suma de esas amplitudes a potencia $p>2$ daría $O(A^{2-p})$ en el último término de (6). La ruta alternativa es aplicar una desigualdad de influencias al promedio espacial tras controlar esas amplitudes sobre caminos elegidos. La nota 002 inicia el control con premios afines.

Antecedentes internos de la construcción, sin asumir sus conclusiones, son la nota de cambios de sentido del 25 de noviembre de 2026, §§2–3, y la sección 12.1 de `../notas/A/OSBD_integrabilidad_bulk.md` en la copia del 14 de diciembre. El argumento de (4)–(5) adapta el de `../avances/objetivo_2/forma/puntual.md` §1 al par bilateral.
