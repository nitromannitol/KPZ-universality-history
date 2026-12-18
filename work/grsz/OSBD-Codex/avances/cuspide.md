# Energía al desplazar una cúspide por niveles de discrepancia

**Resultado parcial bajo (CU).** Se usa la identidad de [objetivo.md](objetivo.md) §67 para interpretar el producto de los dos registros como un área. Cada nivel de discrepancia define una entrada con dos pendientes, tomando un mínimo. Al cambiar el nivel en $k$ unidades, la suma de los cuadrados de las diferencias de las respuestas promediadas en una máscara de pendiente intermedia es a lo sumo $C k(s-r)^2$ en media de Palm. En particular el costo de desplazar el nivel en $1/(s-r)$ unidades ya tiene el orden $s-r$. Esta afirmación sobre las diferencias no controla todavía la energía de un solo nivel.

## 1. La operación en una marca

Sean $r<l<s$ en un compacto interior, $\delta=s-r$. Se usan los dos directos $h^r,h^s$ de la recta en orden de gradientes y en los mismos relojes, y la máscara $b^l$ de la referencia, con anclas enteras. Fijamos
$$
 D_j=h_j^r-h_j^s,\quad L_j=D_j-D_{j-1}=\eta_j^s-\eta_j^r,\qquad
 g_j^\alpha=\min(h_j^r,h_j^s+\alpha),\qquad
 M^\alpha=\max_j(g_j^\alpha+b_j^l).
$$
El índice $\alpha$ será entero salvo al mencionar la integral de un área. $D_j$ crece en sentido amplio de $-\infty$ a $+\infty$ casi seguramente. Para posiciones negativas suficientemente lejanas se usa $h^r$ en el mínimo, para las positivas $h^s+\alpha$. Los puntajes tienden a $-\infty$ en ambos sentidos y el máximo está bien definido, por las pendientes y [F] (EspP) a la potencia previa. Vale en todo intervalo de tiempo acotado con un conjunto finito de sitios candidatos para cada $\alpha$ fijo, como en §67.2 de la referencia.

En una marca de la fila $i$ tomamos los directos anteriores y los datos reflejados posteriores. Escribimos $A_i=A_i^{s,l}$, $B_i=B_i^{*,r,l}$ en la notación de §67. 
El cambio $Z_i^\alpha$ de $M^\alpha$ en la marca es no negativo. Con $L_-,H_-$ los de esa referencia,
$$
 \begin{aligned}
 Z_i^\alpha
 &= \big[\min(h_i^r+1+b_i^l,h_{i-1}^s+1+b_i^l+\alpha)
                       -\max(L_-,H_-+\alpha)\big]^+,\\
 \boxed{\displaystyle\sum_{\alpha\in\mathbb Z} Z_i^\alpha}
 &= A_i B_i
         =\int_{\mathbb R} Z_i^\alpha\,d\alpha .
 \end{aligned}
 \tag{AreaCuspide}
$$
En particular $Z_i^\alpha=0$ salvo si $\eta_i^r<0<\eta_i^s$ y $D_{i-1}<\alpha<D_i$.

**Prueba.** Por trasposición el máximo previo coincide con el obtenido al actualizar $g^\alpha$ directamente en $i$, conservando la máscara posterior. El cambio real proviene de actualizar primero los dos perfiles completos y tomar después el mínimo. La altura en el sitio $i$ de esta última versión es al menos la de la primera porque
$$
 \min(\max(h_i^r,h_{i-1}^r),\max(h_i^s,h_{i-1}^s)+\alpha)
                       \ge \max(g_i^\alpha,g_{i-1}^\alpha).
$$
Sólo puede haber diferencia si las dos listas prefieren estrictamente sitios distintos y si el mínimo usa ramas distintas entre esos dos sitios, sin empate en ninguno. El orden obliga al signo y a la ventana indicados. En esa ventana, todos los candidatos de índices $<i$ usan $h^r$, los de índices $\ge i$ usan $h^s+\alpha$. El máximo previo es $\max(L_-,H_-+\alpha)$ y la nueva altura en $i$ más la máscara es el mínimo de la primera línea si se dan los signos estrictos.

Por otro lado el miembro derecho propuesto es la longitud de la intersección de los intervalos
$$
         (L_-,h_i^r+1+b_i^l],\qquad
         (H_-+\alpha,h_{i-1}^s+1+b_i^l+\alpha],
$$
admitiendo intervalos vacíos. Si es positivo ambos son no vacíos, lo cual exige los signos estrictos. Y como $L_-\ge h_{i-1}^r+1+b_i^l$ y $H_-\ge h_i^s+1+b_i^l$, la intersección positiva también exige la ventana estricta. Así la fórmula es válida sin condiciones adicionales. El primer intervalo mide $B_i$, el segundo $A_i$. Integrar en la traslación $\alpha$ da el producto de sus longitudes por Tonelli. La suma entera cuenta las parejas de niveles de los dos intervalos sin trasladar, cada una para la única traslación entera que las alinea. Esto prueba (AreaCuspide).

Por (DosRegistros) de §67,
$$
      \mathbb E\sum_{\alpha\in\mathbb Z} Z_i^\alpha
        =\int_l^s\!\int_r^l(v'(x)-v'(y))\,dy\,dx
        =\delta\,d_l,\qquad
      d_l=\frac{l-r}{\delta}v(s)+\frac{s-l}{\delta}v(r)-v(l).
 \tag{MediaArea}
$$
Por (CU), $d_l\asymp_K(s-l)(l-r)$. Estas esperanzas son a datos mixtos ordinarios de la inserción, es decir, directos y máscara independientes en el corte.

## 2. Ley de Palm y evolución

Para $\alpha\in\mathbb Z$ sea $X_\alpha$ el único índice $i$ con $D_{i-1}<\alpha\le D_i$. Al inicio anclamos $h_0^r=h_0^s=0$ y marcamos un nivel de Palm según
$$
           \mathbb E_* f=\frac1\delta
                   \mathbb E \sum_{D_{-1}<\alpha\le D_0} f(h^r,h^s,\alpha).
 \tag{PalmCuspide}
$$
Luego fijamos ese número $\alpha$ en el tiempo y evolucionamos las dos alturas sin reanclar. Los observables se leen vistos desde $X_\alpha$, conservando las alturas relativas. Al restar una constante $u_r$ al primer perfil y $u_s$ al segundo hay que reemplazar $\alpha$ por $\alpha-u_r+u_s$. 

En esta convención la ley es estacionaria en el tiempo y en el nivel, en este último caso reemplazando $\alpha$ por $\alpha+k$ y recentrando en $X_{\alpha+k}$ para cualquier $k$ entero. Para verlo, en el producto no sesgado enviamos desde cada sitio $i$ con $X_\alpha(0)=i$ a $X_{\alpha+k}(t)$ el valor de un observable no negativo de los datos finales recentrados allí y con nivel $\alpha+k$. Sumamos en todos los niveles de cada sitio. El envío es covariante en las traslaciones espaciales, pues cambiar las anclas iniciales sólo renumera todos los niveles por la misma constante entera. Así la media enviada desde cero es la recibida en cero, por suma sobre los desplazamientos y traslación. Esta última se calcula con la ley original de los gradientes directos y recorre una vez cada nivel final de la fila cero, pues se empareja $\alpha$ con $\alpha+k$ biyectivamente. Dividiendo por $\delta$ se obtiene la afirmación. Es posible incluir en los datos finales la máscara vista en ese corte, por independencia y estacionariedad de sus gradientes. En el tiempo inicial el sesgo no mira las marcas físicas posteriores.

En la trayectoria con la máscara leída hacia atrás, $M^\alpha$ no decrece. Para los niveles enteros,
$$
          U_\alpha=M^{\alpha+1}-M^\alpha\in\{0,1\}.
$$
En una marca física cambia en $Z_i^{\alpha+1}-Z_i^\alpha$. Así hay conservación local de las ocupaciones binarias con flujo desde niveles altos hacia los bajos. La fórmula de flujo permite transferencias simultáneas, y no afirma una tasa de saltos de Markov para las ocupaciones observadas solas.

## 3. Energía entre dos niveles

A perfiles directos fijos ponemos $V^\alpha=\mathbb E_a M^\alpha$, con $a$ ordinaria reflejada de pendiente $l$ e independiente, anclada en $a_0=0$. En los cálculos sólo se usan las diferencias del potencial. Definimos
$$
 \begin{aligned}
   p_i^\alpha
       &=\mathbb E_a\big(1+\max(g_i^\alpha,g_{i-1}^\alpha)+b_i^l-M^\alpha\big)^+,\\
   e_i^\alpha&=\mathbb E_a Z_i^\alpha,\qquad
       e^\alpha=\sum_i e_i^\alpha=e_{X_\alpha}^\alpha,\qquad
   q_i^\alpha=\partial_i V^\alpha=p_i^\alpha+e_i^\alpha .
 \end{aligned}
$$
Aquí la esperanza del primer renglón integra la parte positiva. La derivada $\partial_i$ es una diferencia de inserción, actualizando sólo los dos directos en $i$ antes de calcular el potencial. La última descomposición es precisamente la diferencia de los dos modos de actualizar de §1. Se tiene
$$
          \sum_i p_i^\alpha=v(l),\qquad
          \mathbb E_*e^\alpha=d_l .
 \tag{DerivaCuspide}
$$
La segunda afirmación es (MediaArea), pues en la suma de Palm a tiempo cero sólo puede intervenir $i=0$ y (AreaCuspide) ya está soportada en esos niveles. Para la primera usamos trasposición y estacionariedad de los gradientes de la máscara, como en (DerivaMascara) de §56.1 de la referencia, pero aquí sin borde.

En detalle, para los máximos en $[-m,m]$ la suma de las ganancias esperadas al actualizar la máscara en cada fila es $v(l)$. Esto se obtiene compensando la evolución de la máscara, pues la media de cualquier altura aumenta a esa tasa y la diferencia entre el máximo y un ancla de la máscara tiene ley estacionaria. En las filas $-m+1,\ldots,m$ las ganancias coinciden por trasposición con las de actualizar directamente $g^\alpha$. En las filas de borde $-m,m+1$ las ganancias de la máscara son a lo sumo $1+x_i^+$ y sólo pueden contribuir si uno de los extremos del intervalo alcanza tras actualizar el puntaje original en cero. Estos términos tienden a cero en media y los términos interiores convergen en suma. Para comprobarlo se usan los límites $g_i^\alpha\le h_i^s+\alpha$ a derecha y $g_i^\alpha\le h_i^r$ a izquierda. La separación lineal respecto a la pendiente $l$ y [F] (EspP) dan probabilidad menor que toda potencia inversa de $|i|$ de alcanzar el candidato cero, incluso después de añadir el costo local de una marca. Se usan los momentos locales de todos los órdenes, también para $g_{i-1}^\alpha-g_i^\alpha$ que está entre los dos gradientes originales. Basta integrar en ambas orientaciones y aplicar Hölder para el peso $L_0/\delta$ y los corrimientos verticales, que para $\alpha$ de Palm o $\alpha+k$ son de módulo $\le L_0+|k|$ en las anclas iniciales. Así se obtiene la identidad tras integrar sólo la máscara, para casi todo dato directo de Palm.

Sea $k\ge1$ entero y $W_k=V^{\alpha+k}-V^\alpha\in[0,k]$. Las dos respuestas en cada fila se comparan en las **mismas posiciones físicas**, sin trasladar una de ellas a la otra cúspide. Entonces
$$
  \boxed{\begin{aligned}
    \mathbb E_*\sum_{i\in\mathbb Z}(q_i^{\alpha+k}-q_i^\alpha)^2
                  &=2\mathbb E_*[W_k(e^\alpha-e^{\alpha+k})]
                          \le 2k d_l,\\
    \mathbb E_*\sum_{i\in\mathbb Z}(p_i^{\alpha+k}-p_i^\alpha)^2
                  &\le (2k+4v(l))d_l.
  \end{aligned}}
 \tag{EnergiaCuspide}
$$

**Prueba.** La deriva total por las marcas es
$$
             \sum_i\partial_i W_k=e^{\alpha+k}-e^\alpha.
$$
El observable $W_k$ es invariante al recentrar en posición y anclas como en §2, pues el cambio de ancla de la máscara resulta común. Por estacionariedad bajo (PalmCuspide) y la regla del cuadrado,
$$
      0=2\mathbb E_*[W_k(e^{\alpha+k}-e^\alpha)]
                     +\mathbb E_*\sum_i(\partial_i W_k)^2 .
$$
Para justificar la compensación se parte del proceso marcado al inicio de §2 y se mantienen las anclas físicas iniciales durante el intervalo $[0,1]$. El nivel inicial marcado no cambia. Reemplazamos los dos máximos en $W_k$ por sus restricciones a $[-m,m]$. 
Los observables truncados están entre cero y $k$ y sólo cambian en las filas de esas restricciones. Se compensa con las tasas originales, pues la información inicial es independiente de las marcas posteriores. Al hacer $m\to\infty$, se puede pasar por dominación en la suma integrada de las diferencias del cuadrado. En efecto, el mismo control por separación lineal usado para (DerivaCuspide) sigue siendo válido en cada tiempo $u\in[0,1]$ a constantes uniformes en $u$ para $r,l,s,k$ fijos. Además de los corrimientos iniciales se incluyen los dos crecimientos de la fila cero desde el inicio, acotados por los crecimientos hasta tiempo uno y de momentos de todo orden por las leyes ordinarias y Hölder con $L_0$. El cambio de cada mínimo en una marca se acota por el mayor entre los dos cobros directos. Así las contribuciones de las filas grandes son sumables uniformemente en $m,u$, y en las filas fijas hay convergencia por los momentos de los cobros. El observable completo del comienzo y fin tiene la misma media del cuadrado y la suma de las diferencias del cuadrado tiene media estacionaria, al ser invariante también bajo las traslaciones espaciales. Esto justifica la igualdad. La primera cota de (EnergiaCuspide) usa ahora $W_k\le k$ y (DerivaCuspide).

Para la segunda, denotando por $\Delta$ la diferencia entre niveles y usando el producto escalar espacial,
$$
    \|\Delta p\|_2^2=\langle\Delta p,\Delta q\rangle-
                      \langle\Delta p,\Delta e\rangle
        \le \tfrac12(\|\Delta p\|_2^2+\|\Delta q\|_2^2)
                    +v(l)(e^\alpha+e^{\alpha+k}).
$$
Se usó que cada componente no negativa de $p$ está acotada por $v(l)$. Se absorbe y se toma esperanza usando estación en el nivel. Esta forma de quitar $e$ evita exigir que su segundo momento sea de orden $d_l$.


## 4. Criterio para un único nivel

Tomamos $r=l-\epsilon$, $s=l+\epsilon$, $\epsilon>0$ pequeño, $\delta=2\epsilon$. Todas las cotas se piden localmente uniformes en $l$ en compactos interiores, con las ampliaciones necesarias. Seguimos en la ley (PalmCuspide). Para $2<p\le3$ escribimos $\gamma=(p+1)/(p-1)$ y $\chi=\gamma+1$.

**Teorema bajo (CU).** La potencia $p$ de presión equivale a la cota
$$
        \boxed{\displaystyle
            \mathbb E_*\sum_i (p_i^\alpha)^2\le C_K\epsilon^{\,3-\gamma}.}
 \tag{UnaCuspide}
$$
Equivale igualmente a esa cota para $q_i^\alpha$ o a
$$
      \mathbb P_*(J_1^\alpha=J_2^\alpha)\le C_K\epsilon^{\,3-\gamma},
 \tag{DosCuspides}
$$
con dos últimos ganadores de la **misma** lista $g^\alpha$, en máscaras de pendiente $l$ independientes entre sí y de los directos. En (DosCuspides) elegimos un solo nivel de Palm para las dos búsquedas.

La comparación de $p$ y $q$ sigue de que
$$
           \mathbb E_* (e^\alpha)^2\le C\epsilon^{3/2}.
$$
En efecto $\mathbb E_* e^\alpha\le C\epsilon^2$ y $\mathbb E_* (e^\alpha)^7\le C/\epsilon$ por (PalmCuspide), los momentos locales de ambos gradientes y la cota de la ganancia extra por el mayor de los dos cobros directos. Usamos Hölder con pesos $5/6$ y $1/6$. Por otro lado (RespuestaEspacial) de [coincidencia espacial](coincidencia_espacial.md) se aplica en toda la recta con idéntica prueba, sin el término de borde. Condicional en el perfil $g^\alpha$, el costo cuadrático de $p$ es comparable con la suma de los cuadrados de la ley del último ganador. 
Se usó allí sólo una potencia previa de [G] (Pol). Para el resto de la prueba trabajamos con $q$.

### 4.1. La deriva y la martingala

En tiempo físico, con promedios sobre máscaras ancladas en cero a cada tiempo y sin descontar ninguna deriva de sus anclas, ponemos
$$
 Y_u=V^\alpha(u)-V^\alpha(0)-u v(l)
          =\mathcal L_u+\mathcal A_u,\qquad
 \mathcal A_u=\int_0^u e^\alpha(w)\,dw,\qquad
 \mathbb E_*\mathcal L_T^2=T\,\mathbb E_*\sum_i(q_i^\alpha)^2 .
 \tag{PotencialCuspide}
$$
En efecto por (DerivaCuspide), $\mathcal L$ es la martingala de los relojes físicos compensados con integrandos $q_i^\alpha$ en las posiciones físicas previas, incluyendo los cambios del mínimo. Se usa estación bajo (PalmCuspide) al sumar los cuadrados. La compensación vale en cualquier intervalo finito y a separación fija. Para justificarla se truncan los máximos en $[-m,m]$ como en §3. Los mayorantes a separación fija para la suma de las diferencias en una marca son integrables en segunda norma por la misma prueba, subiendo los momentos y aplicando la desigualdad triangular a la suma. De aquí la convergencia en segunda norma de las derivas integradas y, por isometría y Doob, la de las martingalas en la norma del máximo temporal. Los potenciales convergen a tiempos fijos por las mismas colas. Se puede usar la versión con continuidad a derecha de la identidad, que basta también para el supremo de la parte negativa.

La dificultad en usar (PotencialCuspide) al revés de la presión es el signo positivo de $\mathcal A$. En un fallo se impondrán puentes altos a distancia de la cúspide, comparando con el mismo ambiente sin las marcas de esa región. Donde las alturas de la cúspide no cambian, agregar marcas allí sólo puede disminuir la deriva, por aumento de las alturas competidoras.

### 4.2. Dos controles de las alturas ordinarias

Usaremos las escalas $t,R,H,d$ en dos situaciones distintas.

1. Con la potencia $p$ supuesta, $t=\epsilon^{-\chi}$, $R=\epsilon^{-\gamma}$, $H=\epsilon^{1-\gamma}$, $d=\epsilon$.
2. En un fallo, $t,R,H,d$ son los de [I] §7 (RecBi), (EscBi), $l$ es la pendiente del récord, $R=\sqrt{tH}$, $d=H/R=R/t$, $t=o(H^p)$, y usaremos $0<\epsilon\le d$.

En ambos casos $R=\sqrt{tH}$, $H\ge t^{1/3}$ para índices avanzados y $d^2t=H$. Con $c=c_l$, para $b=r,s$ y todo $q$ fijo tenemos
$$
  \begin{aligned}
  \left\|\max_{|i|\le BR}|h_i^b(0)-h_0^b(0)+bi|\right\|_q
                  &\le C_q B^{2/3}H,\qquad B\ge1,\\
  \left\|\sup_{0\le u\le T}
      |h_{x+\lfloor cu\rfloor}^b(u)-h_x^b(0)+b\lfloor cu\rfloor-uv(b)|
        \right\|_q &\le C_q (T/t)^{2/3} H,\qquad T\ge t .
  \end{aligned}
 \tag{OscCuspide}
$$
Estas son leyes ordinarias, la segunda con $x$ determinista arbitrario. Vale la primera también para la máscara con el signo de pendiente correspondiente y costo local del vecino. Se puede cambiar la parte entera de la segunda por cualquier redondeo entre los dos enteros vecinos.

En el primer caso el control espacial sigue de [F] (EspP) y encadenamiento diádico como en [cola independiente](cola_independiente.md) §2, con exponente $2/(p+1)\le2/3$. En el segundo se elige la duración $u$ con $R_u=BR$ 
y se aplican (EspBi) y (EscBi), con $B_u\le B^{2/3}H$. En ambos casos la oscilación en un intervalo de longitud menor se controla por la de uno más grande.

Para el segundo control escribamos $B_v=v^{1/p}$ y $R_v=\sqrt{v B_v}$ en el primer caso, y usemos las escalas de (EscBi) en el otro. En un incremento de duración $v$ se tiene desplazamiento $c_b v+O(1+d v)$ por (CU). Entre $t^{1/10}$ y $t$, el incremento centrado con el desplazamiento real tiene norma $\le C_q B_v\le C_q(v/t)^{1/3}H$, por [I] (TubDos) primera línea o (CarBi) y el control espacial en una cantidad acotada de ventanas de tamaño $R_v$, pues $dv\le R_v$. A partir de $t$, se tiene $B_v\le(v/t)^{1/2}H$ y el control espacial de la primera línea a radio $C(v/t)R$ da costo total $\le C_q(v/t)^{2/3}H$.

En los cortes diádicos de $[0,T]$ sumamos las normas del peor incremento adyacente en cada nivel mientras $v=2^{-j}T\ge t^{1/10}$. El costo es $\le C_q 2^{j/q}2^{-j/3}(T/t)^{2/3}H$, sumable subiendo primero $q$. En los intervalos finales de duración $<2t^{1/10}$ basta costo $C_q t^{1/10}$ por intervalo para el supremo, usando los momentos locales de los gradientes y los incrementos en tiempo unitario. En detalle se pasan los instantes enteros y los cambios de fila por la malla del redondeo, en cantidad lineal en la duración más uno. Dentro de cada tramo de duración a lo sumo uno en fila fija la altura crece y los incrementos tienen norma uniformemente acotada por compensación y momentos locales. Para permitir ambos redondeos se incluyen ambos sitios y sus diferencias en los extremos. El costo del máximo de esos intervalos finales es $\le C_q T^{1/q} t^{1/10}$, absorbible. 

Para las estimaciones bajo Palm usaremos la siguiente forma de tomar el nivel. A todo observable invariante por traslación con sus anclas le corresponde
$$
           \mathbb E_* f=\frac1{\delta m}
                     \mathbb E\sum_{\alpha=1}^{D_m(0)} f_\alpha
 \tag{VentanaCuspide}
$$
para cualquier entero $m\ge1$, con $h_0^r(0)=h_0^s(0)=0$. Se suma (PalmCuspide) desde los sitios $1,\ldots,m$ por traslación. Al usar esta fórmula se sigue evaluando el observable con el origen trasladado a su cúspide inicial, o directamente en coordenadas físicas si la expresión es invariante. En particular
$$
 \|D_m(0)\|_q\le\delta m+C_q (1+m/R)^{2/3}H.
$$

### 4.3. La presión implica (UnaCuspide)

Usamos el primer régimen de §4.2 y (VentanaCuspide) con $m=\lceil R\rceil$. El peso total $D_m(0)/(\delta m)$ tiene normas uniformemente acotadas pues $\delta R=2H$. Afirmamos que
$$
 \left\|\sup_{0\le u\le t}Y_u^-\right\|_{2,*}
                    +\|Y_t\|_{2,*}\le C_K H.
 \tag{NegativoCuspide}
$$
Justificaremos las cotas en las alturas ordinarias con todos los niveles del intervalo de (VentanaCuspide) simultáneamente, con normas ordinarias de orden cuatro para aplicar después Cauchy con el peso total.

En las anclas de esta ventana se tiene $0\le V^\alpha(0)\le D_m(0)+V^0(0)$. El primer signo usa el candidato en el sitio cero. Para el máximo a nivel cero usamos $h^s$ a derecha y $h^r$ a izquierda, lo que deja derivas $-\epsilon |j|$ en ambos lados del sitio cero. Las oscilaciones espaciales de las dos alturas y de la máscara se suman en coronas diádicas desde el radio $R$, con costo $O_q(H)$ del máximo a todo orden fijo. 
En efecto en $BR\le |j|\le 2BR$ el costo de la parte positiva en norma $q$ es $\le C_{q,k} H B^{1-k/(3q)}$ por (OscCuspide) con orden $k>3q$ y $\epsilon R=H$. La misma cota sigue por Jensen al promediar en la máscara.

En tiempo $u$ usamos como candidato $x_u=\lfloor c u\rfloor$ y $g_{x_u}^\alpha(u)\ge\min(h_{x_u}^r(u),h_{x_u}^s(u))$. El centrado de cada uno de los términos, al añadir $l x_u-uv(l)$, deja un residuo $\le C(1+t\epsilon^2)$ en módulo por (CU). Con (OscCuspide) esto controla la primera norma en (NegativoCuspide). Para la parte positiva terminal de $Y_t$ usamos $V^\alpha(t)\le D_m(0)+V^0(t)$. Repetimos la estimación en coronas centrando ahora en $x_t$ y usando $h^s$ a su derecha y $h^r$ a su izquierda. Los dos valores de altura en $x_t$, centrados como antes, se acotan en cuarta norma por $C H$. El ancla de la máscara en $x_t$ tiene media $l x_t$ y sólo se usan sus incrementos relativos dentro del máximo. Esto prueba (NegativoCuspide).

Aplicando la regla del cuadrado a (PotencialCuspide),
$$
 \|\mathcal L_t\|_{2,*}^2
     =\|Y_t\|_{2,*}^2-2\mathbb E_*\int_0^t Y_u\,d\mathcal A_u
     \le C H^2 +C H\|\mathcal A_t\|_{2,*}
     \le C H^2 +C H\|\mathcal L_t\|_{2,*}.
$$
Se usaron la monotonía de $\mathcal A$ y (NegativoCuspide). La identidad se justifica también por la regla de producto entre la martingala de segunda norma y $\mathcal A$, continua con segundo momento finito en el horizonte fijo. 
Basta usar sumas de Riemann y que $\mathbb E_*(\mathcal L_t\mid\mathcal F_u)=\mathcal L_u$ al integrar contra la densidad adaptada de $\mathcal A$, con $\mathcal F_u$ la historia física y los datos iniciales. Así $\|\mathcal L_t\|_{2,*}\le C H$, dando el teorema en esta dirección pues $H^2/t=\epsilon^{3-\gamma}$.

## 5. Detección de un fallo en una cúspide de Palm

En este apartado usamos el segundo régimen de §4.2. Tomamos los parámetros $z,\pi,D,\tau$ y el desplazamiento $m_0$ de (PremioEnBanda) de [objetivo.md](objetivo.md) §60 para la pendiente de récord $l$. Elegimos un entero $J$ grande fijo antes de avanzar en el récord y ponemos
$$
       \epsilon=J^{-1/3}d,\qquad A=J^{5/4},\qquad
       T=J\tau t,\qquad n=\lceil AR\rceil,\qquad y=3n .
$$
Llamamos $o_J(1)$ a cantidades que tienden a cero al tomar primero el límite superior en el récord, después $J$ grande. Todos los argumentos pueden hacerse con $T\ge t$.

En los datos de (VentanaCuspide) con $m=\lfloor n/2\rfloor$ se tiene
$$
      \delta m\asymp J^{11/12}H,\qquad
      \|D_m(0)\|_q\le C_q\delta m .
$$
En efecto $A^{2/3}=J^{5/6}$. Por ello al pedir sucesos simultáneos para todos los niveles $1\le\alpha\le D_m(0)$, los errores de probabilidad ordinaria $o_J(1)$ siguen siendo $o_J(1)$ bajo el peso de la ventana. El experimento de §5 se realiza en este marco. En concreto se sesga por $D_m(0)/(\delta m)$ y se elige uniformemente el nivel en ese intervalo. El marco fijo conserva las coordenadas de la ventana original. 

Reservamos $\widehat{\mathbb P}$ y $\widehat{\mathbb E}$ para esta realización. La ley de los observables intrínsecos como $Y_T,\mathcal L_T,\mathcal A_T$ es la de Palm, aunque la banda que usaremos es fija en las coordenadas de la ventana.

### 5.1. El ensayo alto y la región que no consulta

Sea $E$ la intersección de $J$ éxitos de (PremioEnBanda), concatenados desde $y$ hasta $y+Jm_0$. Es creciente en las marcas, tiene probabilidad $\ge\pi^J$ y sólo consulta la región
$$
       \mathcal B=\{(x,u): 0<u\le T,\quad
                         11n/4<x-cu<13n/4\}.
$$
En efecto la desviación respecto de la recta por $y$ es a lo sumo $(J+1)D R$, menor que $n/4$ para $J$ grande. La entrada independiente hace que la probabilidad sea la misma bajo $\widehat{\mathbb P}$.

Existe un evento $F$ de la entrada con $\widehat{\mathbb P}(F)=1-o_J(1)$ tal que
$$
                Y_T\ge z JH/2 \qquad\text{en }F\cap E .
 \tag{PuentesCuspide}
$$
Para verlo, $V^\alpha(0)\le D_m(0)+V^0(0)$. Ahora la deriva en los perfiles directos a ambos lados del origen es $-\epsilon |j|$ y $\epsilon R=J^{-1/3}H$. La prueba de §4.3 da $\|V^0(0)\|_q\le C_q J^{2/3}H$ en ley ordinaria. En efecto hasta radio $JR$ usamos (OscCuspide) y desde allí la corona de radio $BJR$ tiene costo $\le C_q (BJ)^{2/3}H$ antes de descontar $B J^{2/3}H$. Sumamos con orden alto. 
Por otra parte $g_y^\alpha(0)+ly\ge\min(h_y^r(0),h_y^s(0))+ly$ tiene parte negativa acotada en norma $q$ ordinaria por $C_q(A^{2/3}H+\epsilon n)=o_J(JH)$. Basta elegir $F$ con $V^\alpha(0)+(g_y^\alpha(0)+ly)^-\le zJH/2$. En $E$ un mismo camino se prolonga desde esa fila en ambos perfiles, dando
$$
         g_{y+Jm_0}^\alpha(T)\ge
                     g_y^\alpha(0)+Tv(l)-l Jm_0+zJH.
$$
Para el potencial terminal basta ese candidato con el valor medio de $a_{y+Jm_0}$, igual a $l(y+Jm_0)$. Esto prueba (PuentesCuspide).

Escribimos $\underline h^b$ para la evolución de los dos directos desde los mismos datos iniciales al borrar todas las marcas de $\mathcal B$. Introducimos el evento
$$
 \begin{split}
 G=\big\{\ &h_x^b(u)=\underline h_x^b(u)
                    \quad(b=r,s,\ x\le n+\lfloor cu\rfloor),\\
            &\underline h_{n+\lfloor cu\rfloor}^r(u)
                  -\underline h_{n+\lfloor cu\rfloor}^s(u)\ge\alpha,
                               \quad 0\le u\le T\ \big\}.
 \end{split}
$$
Es medible por tiempos racionales y el extremo final, debido a la continuidad lateral de las alturas y del redondeo. Probaremos
$$
                 \widehat{\mathbb P}(G\mid E)=1-o_J(1).
 \tag{BarreraCuspide}
$$
Primero observamos sus consecuencias para la deriva.

### 5.2. La deriva bajo el éxito

Dados la entrada, el nivel y las marcas exteriores a $\mathcal B$, $G$ es decreciente en las marcas de $\mathcal B$. La segunda condición no las mira y para la primera las alturas son siempre mayores o iguales que las borradas. 
En $G$ la segunda condición asegura $X_\alpha(u)\le n+\lfloor cu\rfloor$. Por ello en dos configuraciones ordenadas que satisfagan $G$, en cada tiempo se tiene la misma posición de la cúspide y las mismas alturas en esa fila y la anterior en los dos directos. Las demás alturas sólo pueden aumentar al agregar marcas. Por (AreaCuspide), la ganancia extra en el sitio de la cúspide sólo puede disminuir, pues los máximos competidores en $L_-,H_-$ sólo aumentan, con máscara fija. Lo mismo vale al promediarla en $e^\alpha(u)$. En los demás sitios el exceso es cero. Así $\mathbf1_G\mathcal A_T$ es no negativa y decreciente en las marcas consultadas por $E$.

Por asociación de Poisson se deduce
$$
        \widehat{\mathbb E}[\mathbf1_{E\cap G}\mathcal A_T]
             \le \widehat{\mathbb P}(E)\,
                      \widehat{\mathbb E}[\mathbf1_G\mathcal A_T]
             \le \widehat{\mathbb P}(E)\,T d_l .
 \tag{CostoDerivaCuspide}
$$
En la primera desigualdad se condiciona como arriba y se usa que la probabilidad de $E$ es determinista. Para justificar la asociación en la región finita $\mathcal B$ se puede truncar el funcional decreciente y condicionar ambas funciones en los conteos de particiones temporales crecientes en cada fila. Las esperanzas respectivas son creciente y decreciente en estos conteos, por adición de puntos uniformes en cada celda. La desigualdad de producto de medias vale para los conteos independientes por inducción en las coordenadas. Se pasa al límite por convergencia de martingalas y luego por monotonía en el truncamiento. El último paso de (CostoDerivaCuspide) usa (DerivaCuspide) y estación.

Como $T d_l\le C J^{1/3}H$, (BarreraCuspide) y la independencia de $E$ y $F$ dan, para $J$ grande fijo y luego el récord avanzado,
$$
      \widehat{\mathbb E}[\mathbf1_{E\cap F\cap G}\mathcal L_T]
         \ge \widehat{\mathbb P}(E)\, z JH/4 .
$$
Cauchy–Schwarz y (PotencialCuspide) implican
$$
       \mathbb E_*\sum_i (q_i^\alpha)^2\ge c_J H^2/t .
$$
Esto contradice la cota de §4 para $q$ porque
$$
              \frac{H^2/t}{\epsilon^{3-\gamma}}
                 = J^{(3-\gamma)/3}
                       (H^p/t)^{1/(p-1)}\longrightarrow\infty .
$$
Queda verificar (BarreraCuspide).

### 5.3. Un camino que protege los dos directos hasta todo instante anterior

Sea $z_T=2n+\lfloor cT\rfloor$. Para $b=r,s$ sea $K_b$ el evento de que existe un camino óptimo en la evolución completa desde la entrada de $h^b$ hasta $(z_T,T)$ que permanece en
$$
       |x-2n-cu|< n/2,\qquad 0\le u\le T .
$$
Si $K_b$ ocurre, se tiene $h_x^b(u)=\underline h_x^b(u)$ simultáneamente para todos los $u$ y $x\le n+\lfloor cu\rfloor$. En efecto el camino protector evita la banda borrada. Un óptimo hacia $(x,u)$ que llega a tocar la banda debe después cruzar al protector para quedar a su izquierda, pues los pasos son unitarios. En un punto común podemos usar el prefijo del protector, también óptimo desde el mismo perfil de entrada. Basta cortar en el último cruce posterior a la última visita a la banda. En una marca se usa el punto de llegada común o el de salida común según corresponda. Así hay siempre un óptimo que evita la banda. Basta el argumento a tiempos racionales y en $T$ para concluir la igualdad.

Afirmamos
$$
              \widehat{\mathbb P}(K_r\cap K_s\mid E)=1-o_J(1).
 \tag{ProtectorCuspide}
$$

Admitiendo (ProtectorCuspide) basta controlar la segunda condición de $G$, independiente de $E$. En los datos completos sin el condicionamiento, la diferencia en $x_u=n+\lfloor cu\rfloor$ verifica
$$
  D_{x_u}(u)=\delta n+O_K(\delta+\epsilon^2 T)
                         +\text{error de fluctuación},
$$
donde el supremo del módulo del error tiene norma ordinaria de orden dos $\le C (A^{2/3}+J^{2/3})H=o_J(\delta n)$ por (OscCuspide) desde $n$ y la entrada. El término determinista usa $|v(s)-v(r)-c\delta|\le C_K\epsilon^2$. Además $D_m(0)=\delta m+o_J(\delta n)$ en segunda norma ordinaria. Por tanto, con probabilidad $1-o_J(1)$ en la ventana, $D_{x_u}(u)\ge\alpha$ siempre. En la ley sin condicionar, $K_r\cap K_s$ también tiene probabilidad $1-o_J(1)$ por [I] (TubBi) en los dos extremos, pues $R_T\le C J^{3/4}R$, $\epsilon T=O(J^{2/3}R)$ y $n\asymp J^{5/4}R$. La igualdad protegida extiende así el control a las alturas borradas. Como éstas no miran $E$, queda demostrada (BarreraCuspide) una vez probado (ProtectorCuspide).

### 5.4. Protección aun al condicionar los puentes de la derecha

Para cada $b=r,s$ se puede pedir en la entrada
$$
           |h_j^b(0)+bj|\le J H+\epsilon |j|
                     \qquad(j\in\mathbb Z).
 \tag{EntradaCuspide}
$$
La probabilidad de la excepción es $o_J(1)$ en la ventana, también condicionando en $E$. Por (OscCuspide) en radios $B R$ con $B\ge1$ el cociente de la norma del máximo sobre el umbral en la corona es a lo sumo $C_q B^{2/3}/(J+J^{-1/3} B)$. 
Tiene máximo de orden $J^{-1/9}$ y decrece geométricamente en las escalas diádicas a ambos lados de $B\asymp J^{4/3}$. El centro se incluye con el término $JH$.

En (EntradaCuspide) obtenemos, salvo probabilidad condicional $o_J(1)$,
$$
             h^b_{z_T}(T)+b z_T-Tv(b)\ge -4 JH.
$$
Usamos desde $2n$ el puente de desplazamiento $\lfloor cT\rfloor$, que difiere de $c_b T$ en $O(1+\epsilon T)=O(R_T)$ por (EscBi). Por [I] (PuBi), incluyendo el acceso por el cono, el premio inclinado del puente es al menos $T v(b)-JH$ salvo probabilidad $o_J(1)$, pues $B_T\le C J^{1/2}H$. Es un evento creciente de los relojes futuros y condicionar en $E$ no reduce su probabilidad. Se usa la asociación como en §5.2, pudiendo restringir a las filas entre los extremos del puente. El costo de la entrada es $\le JH+2\epsilon n$ y $\epsilon n=o_J(JH)$.

Para probar la protección basta excluir que un camino de valor centrado al menos $-4JH$ toque alguno de los dos lados de la banda de §5.3. Si no hay camino óptimo dentro de la banda, uno que termina en $z_T$ alcanza alguna posición $k$ en un tiempo racional $u$ con
$$
         |k-2n-cu-\lambda n/2|\le3
                      \qquad\text{para algún }\lambda=\pm1 .
$$
Esto incluye empezar fuera y volver a entrar, por los pasos unitarios y la constancia de cada fila entre saltos. Se pueden incluir también los extremos temporales.

Con $\sigma=b\pm\epsilon$ y un camino completo desde $j$ de premio $P$, (EntradaCuspide) da
$$
  h_j^b(0)+P+b z_T-Tv(b)
    \le JH+\max_{\sigma=b\pm\epsilon}
              \{P+\sigma(z_T-j)-Tv(\sigma)\}
                      +C_K (\epsilon n+\epsilon^2 T+\epsilon).
$$
En el máximo se usó el signo que cubre $\epsilon |j|$. El último costo, común a los dos signos, sale de la expansión de $v$ y $z_T=2n+cT+O(1)$ con $|c_b-c|\le C_K\epsilon$.

Para $0\le v<w$ denotamos el máximo de entrada lineal al sitio $x$ por
$$
         W_{v,w}^x(a)=\max_i\{H_{v,w}(i,x)+a(x-i)\},
$$
con la misma notación de premios de §60 de la referencia. Lo usaremos también comenzando a tiempo negativo, con relojes auxiliares independientes cuando se indique. En el corte $u,k$ ponemos $\sigma'=\sigma-\lambda a_* n/T$ con $a_*>0$ pequeño fijo. Entonces
$$
   -\lambda\big(z_T-k-c_\sigma(T-u)\big)\ge n/3
$$
para $J$ grande, pues $\epsilon T=o_J(n)$. Por (CU) la parte del premio inclinado centrado correspondiente al sufijo está acotada por
$$
       W_{u,T}^{z_T}(\sigma')-(T-u)v(\sigma')-c_1 J^{3/2}H,
$$
con $c_1>0$ fijo. La ganancia de la inclinación en el mayorante es al menos $(a_*/3-C_K a_*^2)n^2/T$ antes de ajustar constantes. Para el prefijo se usa simplemente $W_{0,u}^k(\sigma)-u v(\sigma)$. Así, en el cruce propuesto, uno de estos dos máximos lineales centrados debe superar $c_1 J^{3/2}H/3$.

El costo de esta última excepción es $o_J(\pi^J)$ **sin condicionar y sin consultar la entrada**, por la parada de [objetivo.md](objetivo.md) §60.4 que precisamos para estos dos máximos. En duración $2T$ y cualquier extremo fijo la cota
$$
      \mathbb P\{W^x_{w,w+2T}(a)>2T v(a)+yH\}
                       \le C\exp(C_2 J-y)
$$
se aplica a $a=\sigma,\sigma'$. En efecto sus distancias a $l$ son a lo sumo $C_J d$. Se usa Chernoff con $1/H$, [A] (Sand) y $t\Delta_{1/H}(a)\le2$ de (RecBi), como en (LibreExponencial). Para $W$ con extremo fijo no hace falta el paso de prolongación para una ventana.

Consideramos primero cualquier lista finita de tiempos y fijamos los signos y pendientes.

* En el prefijo paramos hacia delante en el primer exceso. Desde el extremo $k$ obtenido se añade un puente hasta el sitio fijo más cercano a $2n+2cT+\lambda n/2$ en el instante $2T$. El desplazamiento se aparta del característico para $\sigma$ en $O(1+\epsilon T)=O(R_T)$. Por (PuBi) con acceso, en la duración restante entre $T$ y $2T$, el costo en premio inclinado centrado es a lo sumo $C B_{2T}$ con probabilidad condicional al menos $1/2$. Los relojes futuros son frescos.
* En el sufijo paramos hacia atrás desde $T$ en el primer exceso y anteponemos un puente desde el tiempo $-T$, usando antes de cero relojes independientes nuevos. Se elige como origen el mejor del máximo en el corte detenido menos el entero más cercano a $c_{\sigma'}(u+T)$. Es un puente con desplazamiento característico y misma probabilidad condicional de respetar el costo, por independencia de los relojes anteriores. En el máximo lineal de duración $2T$ hacia $z_T$ se admiten todos esos orígenes.

El costo $C B_{2T}=O(J^{1/2}H)$ se absorbe y la cota de extremo fijo controla la probabilidad del exceso por $C\exp(C_2 J-c_2 J^{3/2})$ para algún $c_2>0$ fijo. Se suman las elecciones finitas de signos y se agotan los tiempos racionales. Como los relojes de la losa son independientes del sesgo inicial, el costo se mantiene en la ventana y permite dividir por $\mathbb P(E)\ge\pi^J$. 
Con las estimaciones anteriores esto prueba (ProtectorCuspide) y completa (UnaCuspide).


## 6. Los largos de las mesetas en el nivel

Volvemos al origen **ordinario**, sin el sesgo por $L_0$, con $h_0^r=h_0^s=0$ y una máscara ordinaria independiente. Escribimos $J^\alpha$ para el último ganador de $M^\alpha$ y
$$
   I_i(a)=\{\alpha\in\mathbb Z:J^\alpha=i\},\qquad
   \pi_i^\alpha=\mathbb P_a(J^\alpha=i\mid h^r,h^s).
$$
La función $\alpha\mapsto J^\alpha$ es no decreciente, pues $g_j^{\alpha+1}-g_j^\alpha=\mathbf1_{\{D_j>\alpha\}}$ no decrece con $j$. Además $I_i$ si no es vacío contiene $D_i$. En efecto el puntaje de $i$ mejora respecto de todos los competidores al aumentar $\alpha$ hasta $D_i$ y al disminuirlo hasta $D_i$ desde arriba, en sentido amplio en ambos casos. Se preservan las desigualdades estrictas frente a los competidores a la derecha. Así $I_i$ es un intervalo de niveles, y $\pi_0^\alpha$ a directos fijos es unimodal con máximo en cero.

Con dos máscaras independientes dado el directo y $I_i^1,I_i^2$ sus respectivos intervalos, vale
$$
 \boxed{\begin{aligned}
    &\mathbb E |I_0|=\delta,\\
    &\mathbb E |I_0^1\cap I_0^2|
              =\delta\,\mathbb P_*(J_1^\alpha=J_2^\alpha).
 \end{aligned}}
 \tag{MesetasCuspide}
$$
Se transporta en cada nivel desde la cúspide $X_\alpha$ hasta el ganador, exigiendo coincidencia para la segunda identidad. La renumeración de niveles no afecta las sumas, igual que en §2. En particular cada intervalo es finito casi seguramente. La segunda identidad pide en el extremo $O(\epsilon^2)$ para la media del largo de intersección en ley ordinaria.

**Una meseta promediada antes de elevar al cuadrado.** Para un entero $K\ge1$ y $j\in\mathbb Z$ sea
$$
       m_j=\mathbb E_a\big[\,|I_0\cap[jK,(j+1)K)|\,\big|\,h^r,h^s\big]
               =\sum_{\alpha=jK}^{(j+1)K-1}\pi_0^\alpha .
$$
Se tiene
$$
  \boxed{\displaystyle
   \frac{\mathbb E\sum_j m_j^2}{K\delta}
     \le \mathbb P_*(J_1^\alpha=J_2^\alpha)
     \le C\left( K d_l+\frac{\mathbb E\sum_j m_j^2}{K\delta}\right) .}
 \tag{BloquesCuspide}
$$
Para cada $2<p\le3$ y $K=\lceil\epsilon^{1-\gamma}\rceil$ obtenemos por tanto la equivalencia
$$
       \text{potencia }p
            \quad\Longleftrightarrow\quad
        \mathbb E\sum_j m_j^2\le C\epsilon^{5-2\gamma}.
 \tag{CostoMesetas}
$$
La constante es localmente uniforme en las pendientes, con ampliación para la potencia previa. En particular para (Objetivo) basta y es necesario el costo $C\epsilon$ a $K=\lceil1/\epsilon\rceil$. Sería suficiente el control de $\mathbb E(\mathbb E_a[|I_0|\mid h^r,h^s])^2$ por $C\epsilon$, quitando el recorte en bloques. Esta última variante no se afirma necesaria.

**Prueba.** Para el primer lado de (BloquesCuspide) usamos $(\sum_\alpha \pi_0^\alpha)^2\le K\sum_\alpha(\pi_0^\alpha)^2$ en cada bloque y (MesetasCuspide). Para el segundo, promediamos en los niveles siguientes manteniendo las filas físicas fijas,
$$
          \bar p_i^\alpha=\frac1K\sum_{k=0}^{K-1} p_i^{\alpha+k},
          \qquad
          \bar\pi_i^\alpha=\frac1K\sum_{k=0}^{K-1}\pi_i^{\alpha+k}.
$$
Por (EnergiaCuspide) y Jensen, $\mathbb E_*\sum_i(p_i^\alpha-\bar p_i^\alpha)^2\le C K d_l$. Por (RespuestaEspacial) con $m=2$ el costo cuadrático espacial de $\bar p$ es a lo sumo el de $\bar\pi$ salvo constante. Como $\pi_i^\alpha\le p_i^\alpha$ queda controlar $\mathbb E_*\sum_i(\bar\pi_i^\alpha)^2$. El mismo transporte desde $X_\alpha$ a todas las filas $i$ con pesos $(\bar\pi_i^\alpha)^2$ da
$$
          \mathbb E_*\sum_i(\bar\pi_i^\alpha)^2
             =\frac1{\delta K^2}\mathbb E\sum_{\alpha\in\mathbb Z}
                   \left(\sum_{k=0}^{K-1}\pi_0^{\alpha+k}\right)^2
             \le\frac4{\delta K}\mathbb E\sum_j m_j^2 .
$$
En efecto cada ventana que empieza en un nivel del bloque $j$ suma a lo sumo $m_j+m_{j+1}$. Esto prueba (BloquesCuspide). Se usa $d_l\asymp\epsilon^2$ y (DosCuspides) para deducir (CostoMesetas).

**Alcance.** En (AreaCuspide) el producto exacto corresponde a una sola máscara que interviene en las dos listas ordenadas por las pendientes directas. En (CostoMesetas) se promedia una búsqueda completa con esa geometría, pero al formar el cuadrado hay dos máscaras independientes. El valor de la primera media de (MesetasCuspide) no basta para acotar el nuevo segundo momento. No se ha demostrado todavía esa cota con exponente uno.

