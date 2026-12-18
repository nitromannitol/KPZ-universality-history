# Localización de los contactos usando el incremento de un hueco

Alternativa a (Lugar) de [71](../prueba/71_barreras.md). La prueba da una cota uniforme para la complejidad espacial y el diámetro de los puntos cercanos al máximo de un browniano más una función determinista arbitraria. En particular admite espigas aisladas. El único insumo probabilístico para el lema es la descomposición de un browniano sobre un intervalo en su incremento y su puente.

## 1. Lema de los puntos cercanos al máximo

Sea $B$ un browniano bilateral anclado en cero, con varianza $\sigma^2>0$ por unidad de longitud. Sea $f$ semicontinua superior, finita al menos en un punto, con valores en $[-\infty,\infty)$ y $-\infty$ fuera de un compacto. Para $u\ge0$ definimos
$$
 H=f+B,\qquad M=\max H,\qquad E_u=\{x:H(x)\ge M-u\}.
$$
Para $R>0$, sea $P_R$ el máximo número de puntos de $E_u$ a distancias mutuas al menos $R$. Es una variable finita. Para todo $p\ge1$ fijo, con constantes independientes de $f$ y del tamaño de su soporte,
$$
 \begin{aligned}
  \|P_R\|_p &\le C_p\big(1+u^2/(\sigma^2 R)\big),\\
  \mathbb P\{\operatorname{diam} E_u\ge R\}
      &\le C\min\{1,u/(\sigma\sqrt R)\}.
 \end{aligned}
 \tag{Empaquetamiento}
$$
Asimismo, para la longitud de Lebesgue del entorno de radio $b>0$,
$$
          \big\|\,|E_u+[-b,b]|\,\big\|_p
                       \le C_p(b+u^2/\sigma^2).
 \tag{Entorno}
$$
Estas cotas valen condicionalmente para formas aleatorias independientes del browniano. Si se reemplaza la hipótesis de soporte compacto por $H(x)\to-\infty$ casi seguramente cuando $|x|\to\infty$, se aplican a las restricciones a $[-n,n]$ suficientemente grandes, que coinciden finalmente en máximos y conjuntos $E_u$. Basta Fatou. Para los parámetros de probabilidad se entienden datos medibles a través del hipógrafo cerrado.

La dependencia de la segunda línea de (Empaquetamiento) es óptima en el conjunto de las barreras. Para dos espigas de igual altura separadas por $R$, se obtiene $\mathbb P\{|N(0,1)|\le u/(\sigma\sqrt R)\}$. En particular para $u=0$ hay unicidad casi segura del máximo.

## 2. Modificar sólo el salto entre dos ventanas

Tomemos dos intervalos cerrados $I=[a,b]$, $J=[c,d]$, $b<c$, y $K=[a,d]$. Condicionamos en los incrementos de las dos regiones exteriores al hueco $(b,c)$ y en el puente en ese hueco, es decir en
$$
       B(x)-B(b)-\frac{x-b}{c-b}\big(B(c)-B(b)\big),
                       \qquad b\le x\le c.
$$
En cada exterior se usan sólo los incrementos de ese lado. Queda libre $t=B(c)-B(b)$, normal centrado de varianza $\sigma^2(c-b)$, por independencia de incrementos y covarianza nula con el puente. Al reanclar en $b$, operación que no afecta a los puntos de máximo, el perfil tiene la forma $H_t=H_0+t\psi$, con $\psi$ nula a la izquierda del hueco, uno a la derecha y lineal entre ambos extremos. Esto vale incluso cuando el ancla inicial está dentro del hueco.

Si $E_u(t)$ toca $I$ y $J$, entonces
$$
              |\max_I H_0-\max_J H_0-t|\le u .
$$
Con algún máximo $-\infty$ el suceso es imposible. En caso contrario el conjunto de estos parámetros tiene medida gaussiana a lo sumo $2u/(\sigma\sqrt{2\pi(c-b)})$. Además, al aumentar $t$ cada punto de $E_u(t)$ a la derecha, incluido $c$, sigue siendo admisible. En efecto su valor aumenta por todo el incremento del parámetro y el máximo global por a lo sumo ese incremento. Al disminuir $t$ vale lo mismo a la izquierda, incluido $b$. En particular si ambas ventanas eran tocadas para algún $t$, el tramo $K$ es tocado para **todo** parámetro.

Fijemos $R$ y escribamos $P(t)=P_R(t)$. Sea $A(I,J)$ el suceso de que además de tocar ambas ventanas se puedan elegir al menos $P(t)/4$ puntos $R$-separados de $E_u(t)$ en cada uno de los dos exteriores. Entonces, para todo $h\ge0$,
$$
  \mathbb E[P_R^h\mathbf1_{A(I,J)}]
    \le \frac{C\,4^h u}{\sigma\sqrt{c-b}}\,
       \mathbb E[P_R^h\mathbf1_{\{E_u\cap K\ne\varnothing\}}].
 \tag{Transferencia-hueco}
$$
En efecto para cada parámetro $t$ en ese suceso, **cualquier** reemplazo $t'$ deja $P(t')\ge P(t)/4$ y conserva un contacto dentro de $K$. Integramos primero en $t'$ contra la normal de la misma varianza y después en $t$ en el intervalo ya acotado. Al retirar el condicionamiento queda la desigualdad. Para $h=0$ la cota vale con la mera exigencia de tocar ambas ventanas.

Los eventos usados son medibles. El máximo de $H$ en un compacto se lee en el hipógrafo. Una lista de $l$ puntos con separaciones dadas y niveles al menos $M-u$ se detecta maximizando el mínimo de sus alturas en el compacto de listas admisibles. Equivalentemente se intersecta el hipógrafo con los compactos de restricciones de posición y se aproxima el nivel por abajo. No se condiciona en la lista realizadora.


## 3. Suma de las separaciones

Para cada $s=2^jR$, $j\ge0$, tomamos celdas cerradas de longitud $s/8$ con bordes en múltiplos de esa longitud. Consideramos las parejas $(I,J)$ de celdas cuyos índices difieren entre 7 y 17, en ese orden. El hueco mide al menos $3s/4$. Cualesquiera dos puntos a distancia en $[s,2s)$ pertenecen a alguna de esas parejas. A cada escala,
$$
     \sum_{(I,J)}\mathbf1_{\{E_u\cap K(I,J)\ne\varnothing\}}
                           \le C P_R .
 \tag{Conteo-hueco}
$$
En efecto una lista maximal $R$-separada cubre $E_u$ al poner una bola de radio $R$ en cada punto. Cada bola toca un número acotado de intervalos $K(I,J)$ de la escala porque $R\le s$.

En una realización con $P_R\ge 12$ tomemos una lista creciente de $P_R$ puntos separados. Para cada par consecutivo de índices $i,i+1$, $\lceil P_R/3\rceil\le i\le\lfloor2P_R/3\rfloor$, elijamos la escala según su separación y las celdas que los contienen. Entonces $A(I,J)$ se cumple, pues los puntos hasta $i$ y desde $i+1$ quedan en los respectivos exteriores. Dos pares consecutivos de la lista no pueden dar la misma pareja de celdas a la misma escala. El primer par ya pasa de la primera celda a la segunda. Hay al menos $P_R/4$ pares elegidos. Sin seleccionar mediblemente ningún testigo, queda la desigualdad puntual
$$
             P_R^p\le 12^p+
                4\sum_{j\ge0}\sum_{(I,J)}P_R^{p-1}\mathbf1_{A(I,J)}.
$$
Aplicamos (Transferencia-hueco) y (Conteo-hueco). La suma de $2^{-j/2}$ es finita y obtenemos
$$
           \mathbb E P_R^p\le 12^p+
                       C 4^p\frac{u}{\sigma\sqrt R}\mathbb E P_R^p .
$$
La cantidad a absorber es finita por el soporte compacto determinista. Con $R\ge C_p'u^2/\sigma^2$ queda $\mathbb E P_R^p\le2\cdot12^p$. Si $R$ es menor, recubrir por las bolas a esa escala mayor permite a lo sumo $1+2C_p'u^2/(\sigma^2R)$ puntos separados a distancia $R$ en cada bola. Esto demuestra la primera línea de (Empaquetamiento).

Para el diámetro basta que una pareja de ventanas sea tocada en alguna de esas escalas. La versión con $h=0$ sin requisito de cantidad de puntos da, de nuevo por (Conteo-hueco), una cota $Cu\mathbb E P_R/(\sigma\sqrt R)$. Si $R\ge u^2/\sigma^2$ se usa la primera línea, y para el resto basta uno. Para (Entorno) basta $|E_u+[-b,b]|\le 4b P_b$ por el mismo cubrimiento.

## 4. Barreras opuestas

Retomamos las definiciones de [71, localización de contactos opuestos](../prueba/71_barreras.md). En particular $\beta$ tiene varianza dos por unidad de espacio, $J_x=[x,x+2q]$ y $a$ es uniforme en un intervalo fijo de longitud positiva. Escribimos $E_x(f,a)$ para la condición de (Lugar), reservando $E_u$ de §§1–3 para el conjunto de puntos próximos al máximo. Con $0<q\le\alpha^2$,
$$
      \mathbb E_a\mathbb P(E_x(f,a))
           \le C\alpha^2+C\exp(-c\alpha^2/q).
 \tag{Lugar-hueco}
$$
En efecto por estacionariedad de los incrementos basta integrar en $z=x-a$ la condición para la forma sin traslado. Fijado $z$, salvo el error gaussiano indicado, el browniano oscila desde $z$ en $[z,z+2q]$ a lo sumo $\alpha$. Si se cumple la condición, en un máximo local de $f$ en ese intervalo se tiene un punto de $E_{5\alpha}$ para $H=f-\beta$ por la desigualdad definitoria sobre toda la recta. Así $z$ pertenece a su entorno de radio $2q$. La integral de las probabilidades se acota por (Entorno) con $p=1$, más el costo gaussiano en el intervalo de integración. No hay dependencia en el radio del soporte ni en la altura de las espigas.

Para $q=\ell^{0.99}$ y $\alpha=q^{0.49}$ de 71 el segundo sumando es menor que cualquier potencia de $\ell$. La asociación de los incrementos orientados hacia afuera desde $x$ da, como en (Opuestos), la cota $C\alpha^4$ para los dos contactos simultáneos con traslaciones horizontales independientes. Si las dos formas se sortean conjuntamente primero, se aplica el argumento a sus valores fijos y luego se promedia. Restituyendo las longitudes de los dos intervalos verticales y el factor del nivel absoluto tenemos en (Costo)
$$
      C M(\ell^3+N\alpha^6)+O(\ell^3)
                         \le C'\ell^{1.8906}.
$$
El producto de probabilidades sólo se usa después de fijar las traslaciones horizontales en la asociación, y al integrar se usa su independencia. No se necesita independencia entre las dos formas.


## 5. Costo de sustitución con potencias ajustables

Para cada $0<\epsilon<1/3$ la misma demostración de 70–72 da, a duraciones pequeñas y con un recorte del nivel adaptado al exponente,
$$
 \begin{aligned}
 \mathbb E_* |K_M^+(A_d;F,G)-K_M^-(R_d;F,G)|
           &\le C_\epsilon d^{4/3-\epsilon},\\
 \sup_{0\le s\le T-d}\mathbb E_* |J_*(s)-J_*(s+d)|
           &\le C_{\epsilon,T,f,g,*}d^{4/3-\epsilon}.
 \end{aligned}
 \tag{Losa-hueco}
$$
La segunda afirmación es para las listas deterministas iniciales de 72 y la primera para las formas del tamaño especificado por el siguiente recorte. Se mantienen las cuatro traslaciones uniformes independientes en intervalos fijos.

En detalle, elegimos $0<\eta<\min(1/100,3\epsilon/22)$ y ponemos
$$
 \ell=d^{2/3},\quad q=\ell^{1-\eta},\quad
 \alpha=q^{1/2-\eta},\quad Q=L=\ell^{-\eta},\quad M=L^2 .
$$
Quedan $N=O(\ell^{-1})$ celdas y $H=O(\ell^{-10-\eta})$ puntos para paso fino a lo sumo $\ell^{10}$. El cociente $\alpha/\sqrt q=q^{-\eta}$ y el cociente $\alpha/\sqrt\ell$ crecen como potencias inversas. Por tanto los errores de oscilación siguen siendo menores que cualquier potencia prefijada al elegir el orden de momentos después de $\eta$. En (Lectura), $D=\sqrt Q/8$ y
$$
    H D^{-j}+(N+2)^2(1+H)Q^{-j}
        \le C_j(\ell^{-10-\eta+j\eta/2}+
                    \ell^{-12-\eta+j\eta})
$$
se hacen $O(\ell^4)$ con $j$ fijo suficientemente grande. Las demás comparaciones de la malla no cambian, salvo las potencias en (Costo). El término de la aproximación vertical es $O(\ell^{3-2\eta})$ y el de los contactos es
$$
                O(\ell^{\,2-11\eta+6\eta^2})
                        =O(d^{4/3-\epsilon}).
$$

En [72](../prueba/72_transicion.md) el retiro espacial de los perfiles y el del corte $|h(x_0)|\le M$ conservan costo de cualquier potencia prefijada usando momentos de orden $m$ con $\eta(m-1)/2$ grande. Las masas se comparan en cada paso sin normalizar por la longitud posible del nivel en los sucesos. Se obtiene (Losa-hueco). Antes de pasar al límite la suma de costos es $O_{\epsilon,T,f,g,*}(T d^{1/3-\epsilon})$. No es una tasa de aproximación del modelo discreto al paisaje. Las dos leyes que se comparan aquí cumplen exactamente las hipótesis de 70.

## 6. Estabilidad ante perturbaciones

Si un criterio de maximización está a distancia uniforme $\delta$ de $H$ en su soporte y es prohibitivo fuera de él, cada punto a distancia vertical a lo sumo $b$ de su propio máximo pertenece a $E_{b+2\delta}$. En consecuencia, con probabilidad al menos
$$
                 1-\min\{1,C(b+2\delta)/(\sigma\sqrt R)\},
$$
todos los puntos así elegidos para todas las perturbaciones admisibles, incluso dependientes de la muestra, están a distancia a lo sumo $R$ entre sí. El supuesto de independencia concierne sólo a $f$ y al browniano original. Para $H(x)=\beta(x)+\mathcal L(x,0;y,t)$, $t>0$ y $y$ deterministas, las hipótesis se verifican condicionalmente al paisaje, usando (Global) de 70. El diámetro tiene así escala superior cuadrática en la tolerancia con cola de exponente $1/2$ en esa escala. El ejemplo de las dos espigas explica por qué no se deduce de este solo argumento una cota universal de primera norma para el diámetro.

