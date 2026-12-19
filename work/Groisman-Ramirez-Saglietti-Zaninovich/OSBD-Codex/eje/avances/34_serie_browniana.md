# Leyes de contacto y un puente con una marca interior

**13 de diciembre de 2026.** Se verifican las hipótesis de [33] para el modelo de series de [32]. El cálculo incluye el desplazamiento del segundo movimiento, las dos densidades del denominador y los extremos desiguales. Se tratan las leyes locales de la franja como datos. No se supone una tasa de aproximación en variación total.

## 1. Datos de una serie

Las dimensiones son las de una celda de [32, §2] después de dividir por $L$ en el argumento y $\sqrt L$ en la altura. Sea $0<\delta<1$ el umbral $B/\sqrt L$. En cada intervalo $[0,l]$, $l\ge1$ entero, se dan dos leyes $P_l,Q_l$ de un núcleo $D$ independiente de los movimientos, con máximo medible frente a perfiles continuos. Se permiten pares prohibidos y valores iguales a $-\infty$ allí, exigiendo que el máximo frente a todo par de perfiles continuos sea real e integrable. Se pide para un $\alpha\ge0$ fijo y $d\ge0$
$$
 \sup_{f,g\ \mathrm{continuos},\, t\in\mathbb R}
     \left|(\mathbb E_{Q_l}-\mathbb E_{P_l})(f\star D\star g-t)_+\right|
                         \le d e^{\alpha l}.                    \tag{1}
$$
Aquí $f,g$ tienen dominio $[0,l]$. Se presupone la medibilidad conjunta de los máximos con los perfiles de entrada. No hace falta consistencia entre las leyes de distintos $l$ para el cálculo de esta nota.

Sean $B,W$ movimientos independientes desde cero de varianza cuatro, $X=x+B$. Una serie de $l$ celdas impone
$$
 \begin{split}
       &-2\delta\le\min_{[i-1,i]} X<0 \qquad (1\le i\le l),\\
       & 2D(u,v)\le 2\delta+X(u)+X(v)+W(v)-W(u)
                                      \qquad (u,v\in[0,l]).
 \end{split}                                                     \tag{2}
$$
Denotemos por $A_l^J(\zeta)$, $J=P,Q$, la medida en $x,y\ge0$ que resulta de integrar en $dx$, imponer $y=X(l)\ge0$, exigir (2) con $D$ de ley $J_l$, y multiplicar por
$$
                      \exp(\zeta W(l)-2\zeta^2l).
$$
Se usa la orientación de [33, §1]. En la medida inclinada para $\zeta$ real el movimiento $W$ tiene deriva $4\zeta$. En consecuencia (2) tiene la misma ley que con $\zeta=0$ y $D(u,v)$ cambiado por $D(u,v)-2\zeta(v-u)$.

**Lema.** Usemos ahora $E$ con peso exponencial, de norma
$$
                  \sup_{x\ge0} (|f(x)|+|f'(x)|)e^{-x}.
$$
Para todo $\eta>0$ y $\alpha$ fijado, si $\delta$ es suficientemente pequeño se tiene, uniformemente para $|\zeta|\le1$,
$$
 \begin{split}
  \sum_{l\ge1} e^{2l} \iint e^{x+y}|A_l^J(\zeta)|(dx,dy)&\le\eta,\\
  \sum_{l\ge1} e^{2l}\|A_l^Q(\zeta)-A_l^P(\zeta)\|_{E\to E^*}
                                                       &\le C_\alpha d .
 \end{split}                                                     \tag{3}
$$
Lo mismo vale para todo $\zeta=\theta+i\xi$, $|\theta|\le1,\xi\in\mathbb R$, si se reemplaza el factor de inclinación por $\exp(\zeta W(l)-2\theta^2 l)$. Los operadores originales son holomorfos en el interior del disco.

**Prueba.** Sean $m_i=\min_{[i-1,i]}B$. Fijos $B,W$, los valores admisibles de $x$ por la primera línea de (2) y por las puntas forman un intervalo $I$ de longitud $\le2\delta$. Si $I$ es no vacío, todos los $m_i$ están a distancia $\le 2\delta$ de $m_1$. Para $i\ge2$ esto cuesta condicionalmente a los incrementos anteriores $\le C\delta$ por reflexión del mínimo en una unidad de tiempo. Resulta $\Pr(I\ne\varnothing)\le (C\delta)^{l-1}$. En $I$ se tiene
$$
       x\le -m_1,\qquad y\le B(l)-m_l.
$$
Estas dos cotas tienen momentos exponenciales uniformes, aun si $l=1$. Luego
$$
 \mathbb E\left[{\bf1}_{I\ne\varnothing}\sup_{x\in I} e^{x+y}\right]
                          \le C(C\delta)^{(l-1)/2}.
$$
El promedio del módulo de la inclinación es a lo sumo $e^{2l}$ en los dos casos. Esto da la primera cota con un factor adicional $2\delta$.

Para la segunda, fijados los movimientos la prueba sobre $D$ es la función de distribución en $x+\delta$ del máximo con perfiles $(-B+W)/2,(-B-W)/2$. La integral de la diferencia de funciones de distribución en cualquier intervalo es $\le 2d e^{\alpha l}$ en módulo por (1), escribiéndola como diferencia de pruebas en las dos puntas. Para $f,g$ en la bola unidad de $E$, la norma uniforme de $f(x)g(x+B(l))$ en $I$ más su variación es a lo sumo $(1+4\delta)\sup_I e^{x+y}$. Integrar por partes da ahora la segunda cota, sin el factor $2\delta$ pero con $C d e^{\alpha l}$. La suma converge con la elección indicada de $\delta$. Para cada $l$ el dominio de integración antes de la inclinación no depende de $\zeta$. Los momentos gaussianos justifican holomorfía incluso en variación ponderada, y las series de operadores son localmente uniformes. Esto prueba el lema.

## 2. Corrección por las puntas de la brecha

La proposición de [33] y (8) allí valen con este $E$ y con la misma demostración, ya que los polinomios usados en [33, §2] quedan acotados tras multiplicar por el nuevo peso. Precisamos una versión más fuerte. Si $q\ge1,\ n\le q$ y $|\lambda|\le1/2$, cada una de las cotas de [33, (3)] se mantiene al multiplicar su lado izquierdo por
$$
                       e^{\lambda a-2\lambda^2 n}
$$
y su derecho por $C(1+|\lambda|\sqrt q)^C$ para $\lambda$ real. Para las diferencias se usa $n<q$.

En efecto, para $t\ge1$ real y $p,i\ge0$ la derivada $\partial_t^p\partial_u^i\phi_t(u)$ multiplicada por $\exp(\lambda u-2\lambda^2 t)$ está acotada por
$$
          C_{p,i}t^{-1/2-p-i/2}(1+|\lambda|\sqrt t)^{2p+i}.
$$
Se completa el cuadrado en $u-4\lambda t$. En $u=a\pm y$ al usar en cambio $\exp(\lambda a-2\lambda^2t)$ cuesta a lo sumo otro factor $e^{y/2}$, admisible para los argumentos de Taylor de [33, (4)]. Se obtienen así las mismas tres cotas sobre $H_n$ con los factores indicados, integrando también en $[n,n+1]$ para la diferencia. Las cotas de $G_j$ se dejan intactas. Al evaluar la convolución de [33, §3] en $n$ o su diferencia hacia adelante, el peso en $n$ es menor o igual que cualquiera de los pesos que acompañan las cotas previas del segundo factor en esa cuenta. Vale también para el término $Y_{n-b}$ y para las diferencias en el segundo factor. El argumento de contracción funciona en el espacio hasta $q$ con los nuevos pesos. En (7) de [33] y en la suma de diferencias para $l+j\le n/2$ se usa nuevamente que el peso es decreciente. Esto prueba la afirmación e incluye $\|F_n\|\le C(1+|\lambda|\sqrt q)^C e^{-\lambda a+2\lambda^2n}/n$.

En particular, en [33, (8)] para $n+m=q$ y $\gamma q\le n,m$ con $\gamma>0$ fijo, se puede multiplicar el lado izquierdo por
$$
                   e^{\lambda(a-b)-2\lambda^2q}                 \tag{4}
$$
con costo $C_\gamma(1+|\lambda|\sqrt q)^C$ en la cota de la derecha. Se usa $\lambda$ desde $a$ y $-\lambda$ desde $b$. Para $m-l$ el peso en $m$ es sólo menor. La misma demostración sin sustraer el término principal da la cota $C_\gamma d(1+|\lambda|\sqrt q)^C q^{-2}$ en lugar de la de orden $q^{-3}$.
## 3. Una prueba en dos puentes

Se imponen en $[0,q]$ las siguientes reglas. Las celdas libres son las de mínimo de $X$ no negativo. Se exigen libres la primera y la última. Cada serie maximal de $l\ge1$ celdas consecutivas no libres debe satisfacer (2) en sus coordenadas trasladadas, usando incrementos de $W$. Se extrae un núcleo independiente por serie. Fijado un entero $n$ entre $\gamma q$ y $(1-\gamma)q$ se exige que empiece una serie en $n$ (la primera celda de ella es $[n,n+1]$). Se usa $P$ para las series anteriores y $Q$ para las posteriores. Para la marcada se toma la **diferencia** $Q-P$. Sea $\mathcal B_n(a,b,w;q)$ el valor signado de esta prueba para dos puentes independientes $X:a\to b$ y $W:0\to w$ de duración $q$ y varianza cuatro. Las puntas $a,b$ son no negativas.

Con las dos familias $A_l^J(\zeta)$ de §1 y sus $h^P,h^{Q,-}$ de [33, §§1 y 5], formemos
$$
        c(\zeta)=\sum_{l\ge1}
         [(A_l^Q(\zeta)-A_l^P(\zeta))h^P(\zeta)](h^{Q,-}(\zeta)).
                                                                   \tag{5}
$$
Tomemos $\delta$ suficientemente pequeño en función de $\alpha$ para (3), [33] y la cota de frecuencias grandes de abajo.

**Teorema.** Si
$$
                              c(0)=c'(0)=0                       \tag{6}
$$
y $|a-b|\le 2q,\ |w|\le q/2$, entonces
$$
     |\mathcal B_n(a,b,w;q)|
      \le C_{\alpha,\gamma}\, d q^{-5/2}
                 \left(1+\frac{|a-b|+|w|}{\sqrt q}\right)^C .     \tag{7}
$$
El exponente $-5/2$ es por sitio determinista de comienzo de la serie. La suma en cualquier subconjunto del intervalo indicado cuesta $O(q^{-3/2})$ con los mismos factores.

**Prueba.** Escribamos $\lambda=(a-b)/(4q)$ y $\theta=w/(4q)$. El factor (4) es $\exp((a-b)^2/(8q))$. Trabajamos primero con la densidad conjunta en los dos extremos. En la transformada de Laplace del desplazamiento, normalizada por $\exp(-2\zeta^2 q)$, la expresión resultante es exactamente $M_{n,q-n}(\zeta)$ de [33, §5]. Cada tramo de celdas libres tiene densidad $k_j$ en la brecha y transformada normalizada uno para el desplazamiento. Cada serie tiene los operadores de §1 por independencia y traslado. Si se lee el lado derecho en sentido inverso se transpone la medida en los dos valores de la brecha pero se conserva la inclinación en el desplazamiento original. La multiplicación de densidades aquí se puede hacer también directamente para los puentes, dividiendo por $\phi_q(b-a)\phi_q(w)$. En particular la parte libre inicial y la final tienen duración positiva, de modo que para $W$ hay convolución contra una gaussiana de duración al menos dos. Esto identifica la versión de la fórmula por inversión para **todo** $w$. Para la brecha se usa reflexión en cada tramo libre, con valor nulo si una de las puntas exteriores vale cero. Estas fórmulas se obtienen condicionando los movimientos en los extremos de los tramos de cada partición y sumando el número finito de particiones.

En $|\zeta|\le1/2$ se tiene, por §2, [33, (8)], (3) y (6),
$$
 e^{(a-b)^2/(8q)} |M_{n,q-n}(\zeta)|
       \le C d(1+|\lambda|\sqrt q)^C
                   (q^{-3}+q^{-2}|\zeta|^2).                    \tag{8}
$$
En efecto $|c(\zeta)|\le C d$ en el disco unidad y por Cauchy se gana el cuadrado en el disco menor. Para $\zeta=\theta+i\xi$ con $|\xi|\le1/4$ la transformada sin normalizar contiene además un factor de módulo $\exp(2\theta^2q-2\xi^2q)$.

Para $|\xi|\ge1/4$ normalizamos en cambio sólo por $\exp(-2\theta^2 q)$, y llamamos $M^\#(\xi)$ al resultado. Todo tramo libre de $j$ celdas lleva ahora, salvo la fase de módulo uno $\exp(4i\theta\xi j)$, $\exp(-2\xi^2 j)G_j$, o $\exp(-2\xi^2 j)H_j$ en el exterior. Existe $c_0>0$ tal que
$$
     e^{(a-b)^2/(8q)} |M^\#(\xi)|
          \le C d(1+|\lambda|\sqrt q)^C e^{-c_0 q-\xi^2}.       \tag{9}
$$
Para verlo se extrae $e^{-\xi^2}$ de un tramo libre exterior. En cada tramo libre queda por lo menos el descuento $e^{-j/16}$. Se puede multiplicar cada duración total por $e^{c_0 q}$ usando $c_0<1/32$. Los factores exteriores reciben el peso de §2 en su propia duración, cuya pareja domina (4) pues la suma de esas duraciones no excede $q$. La suma sobre duraciones de sus normas es $\le C(1+|\lambda|\sqrt q)^C$ por el descuento restante. Para los tramos libres internos la suma de normas con descuento es una constante. La suma de las normas de los $A_l^J$ con $e^{c_0 l}$ y la normalización real es arbitrariamente pequeña por (3), y la de la diferencia con ese peso es $\le C d$. Soltando la condición de duración total, la serie en ambos lados de la diferencia es geométrica. Esto prueba (9).

Invertimos en la recta de parte real $\theta$. Después de extraer $e^{2\theta^2q-\theta w}=e^{-w^2/(8q)}$, la integral de bajas frecuencias se acota por (8) con el factor $e^{-2\xi^2q}$. Se usa
$$
   \int_{\mathbb R} e^{-2\xi^2q}
          (q^{-3}+q^{-2}(\theta^2+\xi^2))\,d\xi
                   \le C q^{-7/2}(1+w^2/q).
$$
El resto es exponencial por (9). Al dividir por las dos densidades gaussianas se cancelan los factores exponenciales y aparece un factor $8\pi q$. Queda (7).

## 4. Alcance

Se ha probado una cota de probabilidad signada condicionada a **dos celdas exteriores libres como parte del evento**, sin dividir por la probabilidad de ese evento. Se usa el cambio en una única serie, la condición (6) sobre los núcleos y el test (1). Las celdas exteriores deben quedar a una distancia de la marca comparable con la longitud de la ventana. No se ha derivado (6) del modelo, ni se ha probado aquí la desintegración que da tales puentes desde perfiles libres. Falta asimismo enlazar las leyes de series independientes con una única inserción espacialmente dependiente.
