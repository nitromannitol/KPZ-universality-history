# La presión desde tres fronteras en unidades propias

Examen de [E, §§10.1–10.6](../../../notas/E/OSBD_limite_singular.md), [I.23](../../objetivo_2/coeficiente.md) y [III.103 §2](../../objetivo_2/forma/aplicacion.md). Damos una prueba para OSBD que separa el argumento de fronteras de la prueba de (CU) y de la identificación del paisaje. La notación de presiones es la de [Dual-presión](presion.md). En particular $P(b,r)=\Phi(b,br)$, $\Delta_b(r)=P(b,r)-bv(r)$ y $L_c(b)$ es la presión de la semilla con avance por tiempo $c$. Al exponenciar se da peso cero a la falta de acceso, con $b>0$. Bajo la ley ordinaria los relojes futuros son independientes de la entrada.

## 1. El promedio local

Sea $r\in K\Subset I$, $c=v'(r)$, $\chi=\chi(r)$, $w_b=w_b(r)=v'(r+b)-v'(r-b)$. Para todo $U<\infty$,
$$
 \sup_{\substack{r\in K\\|\theta|\le U}}
 \frac{\left|P(b,r+b\theta)
   -b\int_{-1/2}^{1/2} v(r+b\theta+\chi b y)\,dy\right|}{b^2 w_b(r)}
          \longrightarrow0 \qquad(b\downarrow0).
 \tag{Prom-propio}
$$
Los insumos son [Radios y Reloj](../prueba/22_escalas.md), [Multiescala](../prueba/25_excesos.md), [Bernstein y Bernstein-máximo](../prueba/27_bernstein.md), [Dual-presión y el techo de Orden-presión](presion.md) y (IB) cualitativo con coeficiente continuo positivo, válido a precios deterministas móviles. Bastan las estimaciones y el perfil anteriores a (CU). No se precisa identificar la ley de ningún campo límite. Las ampliaciones compactas de $K$ se hacen dentro de $I$.

Con $z$ en la ampliación el techo y la supermultiplicatividad dan para todo $s>0$ y $\lambda$ positivo pequeño
$$
 \log\mathbb E e^{\lambda(W_s^x(z)-s v(z))}
       \le s\Delta_\lambda(z),\qquad
 0\le\Delta_\lambda(z)\le C\lambda^2 w_\lambda(z).
 \tag{Techo-variable}
$$
Si se toma (CU), se tienen directamente las hipótesis (CS), (BE), (UC) de [E]. Las secantes se integran para (CS), (Bernstein) vale para las diferencias espaciales a cada tiempo determinista, y $w_\lambda(z)\le C\lambda$ da (UC) incluso sin término mixto. La malla de (IB) con paso $b^2$ se obtiene tomando $n_b=\lfloor b^{-2}\rfloor$, multiplicando la altura por $b\sqrt{n_b}$ y evaluando en $y/(n_b b^2)$. La convergencia local uniforme en ley permite este cambio con pisos e interpolación.


## 2. Tres tubos y estimación de sus fallos

Fijamos $T\ge1$ y $A$ grande. Primero se toma $b\downarrow0$ con ambos fijos. Usamos
$$
 \begin{aligned}
 t&=\frac{T}{b^2 w_b(r)},\qquad n=\lfloor ct\rfloor,\qquad N=\lceil b^{-2}\rceil,\\
 D&=\lceil A T N\rceil,\quad M=8D,\quad
 a=\epsilon A^{1/\beta},\quad K_* =4\kappa a A T .
 \end{aligned}
$$
Aquí $\beta>1$ es el exponente superior de (Radios). Si se supone (CU), se puede usar $\beta=1$. Las constantes $\kappa,\epsilon>0$ se fijarán pequeñas, en ese orden. Luego se tomará $A$ suficientemente grande para tener $a\ge1$. En el equilibrio ordinario de precio $r$ definimos
$$
 X_j=b[h_{j+n}(t)-h_j(0)+rn-tv(r)].
$$
Restringimos todos los caminos al tubo $|x-j-cs|\le D$ a tiempo $s\in[0,t]$, incluyendo su origen. Denotamos el resultado por $X_j^\circ$ y su proyección a $[-K_*,K_*]$ por $\widehat X_j$, con valor $-K_*$ si el máximo restringido es vacío. El ancla sigue siendo $j$. Probaremos
$$
     \limsup_{b\downarrow0}\sup_{r\in K}
           \mathbb P\{X_j\ne\widehat X_j\}
                     \le C e^{-d a^2 A T}.
 \tag{Recorte-variable}
$$
El costo es el de una sola frontera con centro determinista trasladable.

### Premios altos en una ventana de salidas

Para una trayectoria de duración $t$ sea $O(\pi)$ su oscilación transversal **en filas** respecto de la velocidad del precio $z$, y $Z_z(\pi)$ su premio más $z$ por avance menos $tv(z)$. Para $z=r$ y $L=1/(a b)$ tenemos $t\ge t_r(L)$ y
$$
       m_0=t/t_r(L)=T a^2 w_{a b}(r)/w_b(r)
                     \le C T a^{2+\beta}.
$$
La salida dada pertenece a una celda de ancho $R_t(r)$. En (Multiescala) el término de oscilación es $kO(\pi)/L^2$ con $k>0$ local. Escojamos $\kappa<k/32$. Tomemos $\epsilon$ tan pequeña que $C_0m_0\le\kappa a^2 A T/2$, usando $a^\beta=\epsilon^\beta A$. Con $u=\kappa a^2 A T/2$ en esa desigualdad, salvo probabilidad $C e^{-d a^2 A T}$, toda trayectoria al destino cumple
$$
               b Z_r(\pi)\le \kappa a A T-k a b^2 O(\pi).
 \tag{Pérdida-tubo}
$$
Aquí $a$ y $A$ son fijos al tomar $b$ pequeño, así $L$ es admisible.

También usaremos, para cada $q>0$ y $C_1<\infty$ fijos, $|z-r|\le C_1 b$ y toda ventana de $N$ filas consecutivas $J$,
$$
        \log\mathbb E\exp\left\{q b\max_{x\in J}
                          (W_t^x(z)-tv(z))\right\}\le C_{q,C_1}T .
 \tag{Ventana-variable}
$$
En efecto $t_z(1/b)\asymp t_r(1/b)$ por comparación de centros. Así $R_t(z)\ge d_{C_1} b^{-2}$ por (Reloj), y $J$ cabe en un número acotado de celdas. Aplicamos (Multiescala) al precio $z$ con $L=1/(a_1 b)$ y $a_1$ fijo suficientemente grande según $q,C_1$. Por (Radios) se tiene $1\le t/t_z(L)=T a_1^2 w_{a_1b}(z)/w_b(r)\le C_{a_1,C_1} T$. La cota en el exceso en unidades de $L$ es exponencial de tasa $d_0>0$. Quitamos el término de oscilación, unimos en las celdas e integramos la cola a parámetro $q/a_1<d_0/2$, lo que da la fórmula. Para $0<d\le q$ la misma cota a parámetro $d$ es $\le C_{q,C_1}dT/q$ por Hölder.


### Ruido de entrada y colas

Para $Y(i)=h_{j+i}(0)-h_j(0)+ri$, (Bernstein-máximo) en las dos direcciones implica
$$
 \mathbb P\left\{\sup_i(|Y(i)|-\lambda|i|)>y\right\}
                  \le C e^{-d\lambda y},
             \qquad 0<\lambda\le1,\quad \lambda y\ge1 .
 \tag{Ruido}
$$
En efecto en el radio $\lceil y/\lambda\rceil$ la cola al umbral $y$ tiene ese exponente. En los anillos exteriores de radios dobles el umbral crece como $2^l y$ y el exponente como $2^l\lambda y$. Se suman las colas. Con $\lambda=k a b/4$ y $y=\kappa a A T/b$, salvo costo $C e^{-d a^2 A T}$,
$$
        bY(i)\le\kappa a A T+(k/4)a b^2 |i| \qquad(\text{todo }i).
$$
Si la trayectoria parte de $j+i$ y termina en $j+n$, se tiene $|i|\le O(\pi)+1$. Por (Pérdida-tubo) su contribución a $X_j$ es a lo sumo
$$
               3\kappa a A T-(3k/4)a b^2 O(\pi).
$$
Se absorbió el error de una fila para $b$ pequeño. El resultado es menor que $K_*$ y si hubo una salida, $O(\pi)\ge D-1$, queda estrictamente por debajo de $-K_*$. Por tanto
$$
 \mathbb P\{X_j>K_*\text{ o }(X_j^\circ\ne X_j,\ X_j\ge-K_*)\}
                      \le C e^{-d a^2 A T}.
 \tag{Altos}
$$

Para todo $q>0$ fijo también tenemos
$$
              \log\mathbb E e^{q X_j}\le C_q T,\qquad
                      \mathbb E X_j^-\le C T .
 \tag{Positivos}
$$
En efecto tomamos $\lambda=L_0 b$ en (Ruido) con $dL_0>2q$. Así $b\sup_i(|Y(i)|-\lambda|i|)$ tiene momento exponencial a parámetro $q$ uniformemente acotado. El resto del ruido está dominado por $\lambda |n-i-ct|+\lambda$ antes de multiplicar por $b$. La parte lineal en valor absoluto se absorbe cambiando a los dos precios $z=r\pm\lambda$, pues
$$
     0\le bt[v(z)-v(r)-c(z-r)]\le bt\lambda w_\lambda(r)\le C_{L_0}T.
$$
Se usa (Techo-variable) a parámetro $qb$ en ambos precios y (Radios), con independencia del ruido de entrada. Esto da la primera cota y $\mathbb E X_j^+\le C T$ por $e^{X_j^+}\le1+e^{X_j}$. La segunda sigue de $\mathbb E X_j=0$.

### El signo negativo

Tomamos los tubos de centros $0$ y $M$. En el segundo usamos primero una entrada independiente de todos los datos con la misma ley de equilibrio. El resultado restringido $\widetilde X_M^\circ$ es independiente de $X_0^\circ$ por disjunción de relojes. Por (Positivos), Markov y (Altos) su probabilidad de ser al menos $-K_*/8$ supera $1/2$ para $A$ grande y $b$ pequeño. Al restituir en el segundo tubo la entrada original, se obtiene entonces $X_M\ge-K_*/4$ salvo si en alguna de las dos entradas el ruido sobre el tubo, relativo al centro y multiplicado por $b$, supera $K_*/16$ en módulo. Basta usar el mismo origen y la misma trayectoria. Por (Bernstein-máximo) ambas excepciones cuestan juntas $\le C e^{-d a^2 A T}$ ya que $K_*^2/(b^2D)\asymp a^2 A T$ y $K_*/b$ es aún mayor para $b$ pequeño.

Si $X_0^\circ<-K_*$ y $\widetilde X_M^\circ\ge-K_*/8$, fuera de esas excepciones o se produjo el fallo de (Altos) o $X_M-X_0>K_*/2$. Esta última diferencia es la resta de dos incrementos espaciales centrados de longitud $M$, a tiempos $t,0$, multiplicada por $b$. (Bernstein) en la ley ordinaria de ambos instantes da el mismo costo, sin exigir independencia temporal. Dividir por la probabilidad de éxito del segundo tubo independiente da la cota para $\mathbb P\{X_0^\circ<-K_*\}$. Como $X_0^\circ\le X_0$, obtenemos (Recorte-variable) por (Altos) y traslación. Todas las probabilidades anteriores se han estimado antes de inclinar las entradas.


## 3. La inclinación y el balance

Para $|u|,|w|\le U_0$ fijos o móviles tomemos $A$ suficientemente grande según $U_0$. Sea $B_b(i b^2)=b(h_i(0)-h_0(0)+ri)$. Bajo la ley ordinaria $B_b$ es centrado. Denotemos por $\mathbb E_{u,w}$ la esperanza bajo la densidad de entrada
$$
        D_{u,w}=\frac{\exp\{-uB_b(-Mb^2)+w B_b(Mb^2)\}}
                       {\mathbb E\exp\{-uB_b(-Mb^2)+w B_b(Mb^2)\}} .
$$
Por (Bernstein) y Hölder en el numerador y Jensen en el denominador, $\|D_{u,w}\|_p\le e^{C_{p,U_0} A T}$ para $p\ge1$ fijo y $b$ suficientemente pequeño. Al tiempo final, reanclando en $n$, se tiene exactamente
$$
 B_{b,t}(j b^2)=b(h_{n+j}(t)-h_n(t)+rj)
                      =B_b(j b^2)+X_j-X_0.
$$
Por invariancia espacial y temporal de la ley de equilibrio, la nueva densidad de los dos incrementos finales tiene el mismo denominador y la misma norma $p$. Dividir ambas densidades da
$$
               \mathbb E_{u,w} e^{-uX_{-M}+(u-w)X_0+wX_M}=1 .
 \tag{Balance}
$$
Sobre el fallo de algún recorte, el integrando sin recortar **multiplicado por la densidad de entrada** es precisamente la densidad final. Se acota su integral por Cauchy–Schwarz. Para el integrando recortado se usa el factor $e^{4 U_0 K_*}$ y la densidad inicial. Con (Recorte-variable) el límite superior del costo total es
$$
   \le C e^{-d a^2 A T+C_{U_0} A T+4U_0 K_*}
   \le C e^{-d' a^2 A T},
$$
pues $K_*=4\kappa a A T$ y $a\to\infty$ con $A$. No se ha pedido un momento exponencial negativo sin recortar de cada corriente.

En el tubo central consideremos el ruido de entrada browniano $Z(y)$ en lugar de $B_b(y)$, anclado en cero, de varianza por unidad de longitud $\chi$, pendiente media $\chi u$ en $y<0$ y $\chi w$ en $y>0$. Se toma independiente de las marcas y se evalúa en la malla $i b^2$. Con este ruido y la misma convención de restricción y recorte, definimos
$$
        M_b(u,w)=\mathbb E_{\rm Br}^{u,w} e^{(u-w)\widehat X_0},
                     \qquad F_b(u,w)=\log M_b(u,w).
$$
El contexto fija $r,A,T$. Sólo la ley de los incrementos en el tubo entra en el cálculo.

Para reemplazar la ley de entrada en (Balance) ya recortada, elijamos una sucesión de parámetros y extraigamos una subsucesión con $r,u,w$ convergentes. A $A,T$ fijos las tres ventanas en la malla reescalada caben en un intervalo determinista fijo. Por (IB) móvil la distancia acotada Lipschitz entre la entrada ordinaria y $\sqrt{\chi(r)}\,\mathcal B$ en ese intervalo tiende a cero, donde $\mathcal B$ es browniano bilateral estándar. Cada máximo restringido y recortado es $2$-Lipschitz en esa entrada, incluyendo el movimiento del ancla, o constante sin acceso. Los integrandos recortados son acotados Lipschitz con constantes según $A,T,U_0$ solamente, también al promediar en los relojes. Para incorporar la densidad se trunca su numerador a un nivel fijo y se aplica lo mismo. El truncamiento se retira por las segundas normas uniformes de ambos numeradores a $A,T$ fijos. Sus denominadores son al menos uno. Esto justifica el reemplazo uniforme por el perfil gaussiano inclinado, incluso para funciones que varían con $b$.

La inclinación gaussiana agrega deriva $\chi u$ en $[-Mb^2,0]$, $\chi w$ en $[0,Mb^2]$ y cero fuera de ellos, conservando la independencia de los incrementos. Se comprueba completando el cuadrado en cada incremento gaussiano independiente de una partición que contenga los dos extremos y el origen. El signo a la izquierda usa que $-B_b(-Mb^2)$ es un incremento orientado hacia la derecha. En los tres tubos disjuntos intervienen las parejas $(0,u),(u,w),(w,0)$ de derivas divididas por $\chi$. Al restar cada ancla sólo intervienen incrementos interiores a su tubo. Los relojes también son independientes. En consecuencia
$$
 \limsup_{b\downarrow0}|M_b(0,u)M_b(u,w)M_b(w,0)-1|
                       \le C e^{-d' a^2 A T}.
$$
En este enunciado y en los que siguen el límite superior incluye el supremo en el compacto de precios y en todos los parámetros indicados, manteniendo fijas las longitudes de los intervalos positivos cuando se declare. Tomar logaritmos del producto próximo a uno y restar la misma relación con $w=0$ da
$$
 \limsup_{b\downarrow0}|F_b(u,w)-F_b(u,0)+F_b(w,0)|
                       \le C e^{-d'' a^2 A T}.
 \tag{Aditividad}
$$


## 4. Momentos en una frontera con diferencia positiva de derivas

Sea $d=u-w>0$ fijo, $m=(u+w)/2$, $r_s=r-\chi b s$ y
$$
        Q_b(s)=\frac{v(r_s)-v(r)+c\chi b s}{b w_b(r)} .
$$
Estas funciones son no negativas y uniformemente Lipschitz en compactos, pues su derivada tiene módulo $\chi|v'(r_s)-c|/w_b(r)$, acotado por (Radios). En la ventana $|y|\le M b^2$ tenemos exactamente
$$
              \mathbb E_{\rm Br}^{u,w}e^{dZ(y)}=e^{d\chi m y}.
 \tag{Punto-medio}
$$
Para $y<0$ el logaritmo es $d\chi u y+d^2\chi|y|/2$ y para $y>0$ se usa $w$ en lugar de $u$. Para la entrada ordinaria inclinada y $y=i b^2$ en esa ventana la esperanza es $(1+o_b(1))e^{d\chi m y}$ uniformemente a $A,T$ fijos. En efecto el producto del numerador de la densidad por la exponencial de la evaluación en $i$ tiene segunda norma acotada por (Bernstein) y Hölder. Se repite el truncamiento de §3 y la comparación gaussiana. La referencia tiene mínimo positivo a $A,T$ fijos.

Para $H=H_{0,t}(i,n+x)$ definamos
$$
       C_z(i,x)=b[H+z(n+x-i)-tv(z)] .
$$
La cuenta de centrado exacta es
$$
 C_r(i,x)+\chi m b^2 i=C_{r_m}(i,x)+TQ_b(m)+\chi m b^2(n+x-ct).
 \tag{Cambio}
$$
En particular el último término es $O_{U_0}(b^2)$ si $x=0$.

### Mayorante por la presión

Partimos los orígenes del tubo en $O(1+AT)$ bloques de a lo sumo $N$ filas y separamos las dos ramas en cero. En cada bloque, la esperanza del máximo de $\exp(d[Z(y)-\chi m y])$ está acotada por $C_{U_0}$. En efecto la exponencial en el extremo más cercano a cero tiene media uno por (Punto-medio). Al alejarnos, los incrementos son independientes del valor inicial, y en longitud $Nb^2\le2$ el máximo de los incrementos con deriva acotada tiene momentos exponenciales uniformes por reflexión. Usamos (Cambio) con $x=0$ y permitimos para el segundo sumando aleatorio el máximo libre sin restricción de tubo en todos los orígenes. Este último es independiente del perfil. Sumamos sobre los bloques. El truncamiento superior sólo reduce el integrando y el inferior añade a lo sumo $e^{-d K_*}$. Por (Techo-variable),
$$
      M_b(u,w)\le e^{-d K_*}+C_{U_0}(1+AT)
         \exp\{d T Q_b(m)+C_{U_0}b^2+t\Delta_{db}(r_m)\}.
 \tag{Arriba}
$$

Además, en la ley inclinada,
$$
 \limsup_{b\downarrow0}
    |M_b(u,w)-\mathbb E_{u,w}e^{dX_0}|\le C e^{-k a^2 A T}.
 \tag{Comparar-positivo}
$$
En efecto se reemplaza la entrada para el máximo recortado como en §3. Para retirar el recorte en la ley microscópica se usa (Recorte-variable) con Hölder de pesos $1/4,1/4,1/2$ para la densidad, la exponencial no recortada y el indicador de fallo, usando (Positivos) a parámetro $4d$. Para la parte recortada basta $e^{dK_*}$ y Cauchy–Schwarz. Se elige $A$ grande según $U_0$. También vale la comparación de los logaritmos con otro $k>0$, porque $M_b\ge e^{-dK_*}$ y $dK_*=O_{U_0}(a A T)$.


### El sentido inverso por bloques

Partimos las filas en $I_j=[jN,(j+1)N)\cap\mathbb Z$ y ponemos
$$
         Z_j^*=\max_{i\in I_j,\,x\in I_0}\exp\{d C_{r_m}(i,x)\}.
$$
Sin acceso se usa valor cero en la exponencial. Entonces
$$
                    e^{t\Delta_{db}(r_m)}
                             \le\sum_{j\in\mathbb Z}\mathbb E Z_j^*.
 \tag{Partición}
$$
Para demostrarlo concatenamos $l$ losas de duración $t$ e imponemos sólo una salida fija, $ln$. En tiempo $kt$ usamos las celdas $kn+I_j$. Se suma sobre todas las secuencias de los $l$ índices previos, incluido el índice inicial. Para cada una se relaja la compatibilidad de extremos entre losas, maximizando en cada par de celdas. Las correcciones de precio y tiempo de una trayectoria se suman exactamente. Por independencia temporal y traslación, cada peso esperado depende sólo de la diferencia entre los índices inicial y final de su losa. Tonelli da la potencia $l$ del lado derecho como mayorante del momento a tiempo $lt$ del máximo afín centrado. Se pasa a la raíz de orden $l$ y al límite por (Presiones) a $t,b,d$ y precio fijos.

Para $|j|>2AT$ comparamos con $z=r_m-b\,\operatorname{sgn}(j)$. Cuando hay acceso
$$
 \begin{aligned}
 C_{r_m}(i,x)-C_z(i,x)
   &= b^2\operatorname{sgn}(j)(n+x-i)+bt[v(z)-v(r_m)]\\
   &\le -|j|+C_{U_0}(1+T).
 \end{aligned}
$$
Se resta la parte afín con velocidad $c$ en ambos precios. Los restos se acotan por $C_{U_0} b w_b(r)$ por (Radios). También $b^2 N\ge1$ y la suma de los dos errores de bloque multiplicada por $b^2$ es acotada. Usamos (Ventana-variable) con $q=2U_0$ y el factor $d/q$, y sumamos dos series geométricas para obtener
$$
         \sum_{|j|>2 A T}\mathbb E Z_j^*
               \le C_{d,U_0} e^{(C_{U_0}-2A)dT}.
$$
Todos los términos sin acceso son cero y cumplen directamente la cota superior exponenciada. Se puede fijar $A$ independiente de la diferencia positiva $d$, aunque la constante exterior y el umbral de $T$ dependan de ella. Como el lado izquierdo de (Partición) es al menos uno, para $T$ grande se puede retirar la parte lejana pagando un factor dos en la cota por los bloques cercanos.

Para $|j|\le2 A T$ todo origen de $I_j$ está en $[-M,M]$. Si hay acceso elegimos un par ganador $i,x$ por los relojes, antes de integrar la entrada, y usamos la misma entrada ordinaria inclinada para todos los destinos. Con
$$
        V_b=b\max_{x\in I_0}|h_{n+x}(t)-h_n(t)+rx|
$$
se tiene
$$
       C_r(i,x)+B_b(i b^2)\le X_0+V_b
$$
por la fórmula variacional hasta $n+x$. Por (Punto-medio) para la entrada microscópica, $|b^2(n+x-ct)|$ acotado y (Cambio), integrando primero en esa entrada,
$$
   \mathbb E Z_j^* \le (1+o_b(1))e^{-d TQ_b(m)+C_{U_0}}
                         \mathbb E_{u,w}e^{dX_0+dV_b}.
 \tag{Cercanos}
$$
El error es uniforme en los bloques presentes a $A,T$ fijos. Se usó un máximo espacial y el ancla común en $n$, de modo que no aparece un factor $N$ por los extremos.


Fijemos $0<\delta<1/2$. Con Hölder de pesos $1-\delta,\delta/2,\delta/2$,
$$
\begin{aligned}
 \log\mathbb E_{u,w} e^{dX_0+dV_b}
 &\le (1-\delta)\log\mathbb E_{u,w} e^{dX_0}
     +\tfrac\delta2\log\mathbb E_{u,w} e^{2d X_0}
     +\tfrac\delta2\log\mathbb E_{u,w} e^{2d V_b/\delta}\\
 &\le (1-\delta)\log\mathbb E_{u,w}e^{dX_0}
                +C_{U_0}\delta AT+C_{\delta,U_0}.
\end{aligned}
$$
Los dos últimos momentos se controlan por Cauchy–Schwarz con la densidad en segunda norma y, bajo la ley ordinaria, por (Positivos) y (Bernstein-máximo) al tiempo final. Para $V_b$ la cola es $\le C\exp[-k\min(x^2,x/b)]$ al nivel $x$ en sus unidades, porque $N b^2\le2$. El momento con parámetro fijo según $\delta,U_0$ está acotado independientemente de $T$ al bajar $b$. No hace falta independencia entre $X_0,V_b$.

Usando (Comparar-positivo) en el primer término, $|F_b|\le d K_*$, la suma de $O(1+AT)$ bloques y la cota inversa (Arriba), resulta
$$
\begin{aligned}
 \limsup_{b\downarrow0}
 \left|\frac{F_b(u,w)}{T}
        -d Q_b(m)-\frac{\Delta_{db}(r_m)}{b^2w_b(r)}\right|
 \le C_{U_0}\delta(A+aA)
   +\frac{C_{U_0}\log(2+AT)+C_{\delta,U_0}}{T}
   +C_{U_0}e^{-k a^2 A T}.
\end{aligned}
$$
En (Arriba) se usaron $Q_b,\Delta_{db}\ge0$ para absorber el sumando de recorte inferior. Dejando crecer $T$ con $A$ fijo y luego haciendo $\delta\downarrow0$ se concluye, a cada $d>0$ fijo,
$$
 \lim_{T\to\infty}\limsup_{b\downarrow0}
 \left|\frac{F_b(u,w)}{T}
        -d Q_b(m)-\frac{\Delta_{db}(r_m)}{b^2w_b(r)}\right|=0 .
 \tag{Transferencia}
$$


## 5. Subdivisión sin elegir ventanas crecientes con el tamaño

Subdividamos $[w,u]$ en $p$ intervalos de amplitud $\ell=d/p\le1$, con centros $m_i$. Por (Aditividad) el costo de reemplazar $F_b(u,w)$ por la suma de las funciones de los intervalos es en límite superior $\le C(p+1)e^{-k a^2AT}$. Primero dejamos $p$ fijo y aplicamos (Transferencia) a las $p+1$ funciones, con el mismo $A$. Tras los límites $b\downarrow0$ y $T\to\infty$ se ha comparado
$$
       dQ_b(m)+\frac{\Delta_{db}(r_m)}{b^2w_b(r)}
            \quad\text{con}\quad
       \sum_i\left[\ell Q_b(m_i)+\frac{\Delta_{\ell b}(r_{m_i})}{b^2w_b(r)}\right]
$$
con diferencia que tiende a cero al bajar $b$, dado que estos objetos son independientes de $T$. La suma de las presiones centradas de los trozos está entre cero y
$$
   C\sum_i\ell^2 \frac{w_{\ell b}(r_{m_i})}{w_b(r)}
     \le C_{U_0}p\ell^{2+\alpha}.
$$
Usamos (Techo-variable), (Radios) al mismo centro y la comparación a radio $b$ entre precios separados por $O_{U_0}(b)$. La suma restante es una suma de puntos medios para la integral de $Q_b$ con error $O_{U_0}(d^2/p)$ por el módulo Lipschitz. Hacemos crecer $p$ y obtenemos uniformemente con $d>0$ fijo
$$
       \frac{\Delta_{db}(r_m)}{b^2w_b(r)}
           +d Q_b(m)-\int_w^u Q_b(s)\,ds\longrightarrow0 .
$$
Tomar $d=1$, $m=-\theta/\chi$, con $U_0\ge U/\inf_K\chi+1$, y cancelar las partes afines da (Prom-propio). No se han intercambiado los límites en $b$ y el tamaño de las ventanas inclinadas.

## 6. Dos normalizaciones del coeficiente

Por [Tangente](tangentes.md), prueba que usa sólo la ley de los perfiles y estimaciones anteriores al segundo orden, en la normalización propia
$$
 \frac{P(b,r+b\theta)-b v(r)-c b^2\theta}{b^2 w_b(r)}
         \longrightarrow \int_{-1/2}^{1/2}
                     \frac{(\theta+\chi y)^2}{4}\,dy
         =\frac{\theta^2}4+\frac{\chi^2}{48}.
 \tag{Coeficiente-propio}
$$
La convergencia es uniforme en compactos de ambos parámetros. Por (Dual-presión), el mínimo sobre todos los $\theta$ del lado izquierdo es $(L_c(b)-bG(c))/(b^2 w_b(r))$. La función es convexa en $\theta$. En los dos extremos de un intervalo fijo $[-U,U]$, con $U>0$, el límite excede al del centro por $U^2/4$ uniformemente. Por tanto para $b$ suficientemente pequeño basta minimizar en ese intervalo. La convergencia uniforme y la evaluación en cero dan
$$
        \frac{\Delta_b(r)}{b^2 w_b(r)},\qquad
        \frac{L_c(b)-bG(c)}{b^2 w_b(r)}
              \longrightarrow \frac{\chi^2}{48}.
$$
Además todo minimizador tiene precio $r+o_K(b)$ por unicidad del mínimo del polinomio y su brecha uniforme lejos de cero. Para cualquier $|\theta|\le U$ se puede restar también $bv(r+b\theta)$ obteniendo para $\Delta_b(r+b\theta)$, con el mismo denominador $b^2 w_b(r)$, el mismo límite $\chi^2/48$ en el sentido de error uniforme.

Por (Curvatura) se tiene $w_b(r)/b\to 2v''(r)$, uniformemente en compactos interiores. En consecuencia
$$
       \frac{\Delta_b(r)}{b^3},\qquad
       \frac{L_c(b)-bG(c)}{b^3}
          \longrightarrow
               \frac{\chi(r)^2 v''(r)}{24}=\frac{\sigma(r)^3}{12}.
 \tag{Coeficiente}
$$
También se puede pasar directamente de (Prom-propio) a esta última conclusión por Taylor y la misma minimización, sin (Tangente). El signo y el factor numérico provienen de la media cuadrática del intervalo de longitud uno centrado en cero, y del factor un medio de Taylor. El valor $1/12$ sin $\sigma^3$ corresponde a normalizar el parámetro exponencial de la altura por $\sigma$. La presión de [E] y la de [I] coinciden con la convención de $\Phi(b,br)$. El coeficiente de la presión de la semilla se refiere al premio crudo, con la contribución nula en el fallo de acceso.

