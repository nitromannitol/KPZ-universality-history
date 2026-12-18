# Potencia angular por dos rectas exteriores

Santiago de Chile, 2026-12-15 01:56:40 -0300, propuesta v1 para revisión adversarial. BD clásico bilateral en la recta, con adhesión lateral y relojes ordinarios independientes de tasa uno. Los tiempos, posiciones y precios de las comparaciones se fijan antes de ver los relojes.

**Resultado condicional en los dos controles espaciales puros.** Se demuestra una contracción uniforme de la masa de $v''$ al reducir un intervalo concéntrico por un factor fijo. En particular se obtiene (282) en todo compacto de pendientes interiores, incluida la vertical, y una mejora de potencia de la varianza en el plano. El argumento trabaja con los orígenes óptimos de dos rectas auxiliares y un único perfil de equilibrio del precio central. Prescinde del algoritmo de segundas diferencias de `revisiones/cota_fpp.md`, de cotas para la semilla con extremo impuesto y de una elección de escalas récord. La cota de partida (540) de 084 v1 permite disponer de la diferenciabilidad de $v$ y alimentar por separado el argumento de activación.

## Hipótesis e insumos

Sean $K\Subset(-r_*,r_*)$ un compacto de pendientes y $K'$ una ampliación compacta que deja margen fijo, incluyendo las reflexiones. Denotamos $c(q)=v'(q)$, $\mu=v''$ en el sentido de medidas y
$$
             U(q,d)=\mu([q-d,q+d])=c(q+d)-c(q-d)
$$
para los intervalos interiores. Por (540) de 084 v1 y la dualidad de 002 v2 §1, $c$ es continua en el abierto de pendientes y $U(q,d)=U_q(\log(1/d))$ para $d$ pequeño. Sólo se usa la continuidad en esta identificación y al asignar derivadas. También $U(q,d)>0$ por (184) de 032 v1, apoyándose para esa versión en (506) de 081 v1. Si algún ancho fuera cero, la contracción para ese intervalo reducido sería inmediata.

En el equilibrio minimizante $\nu^q$, anclado en $h_0^q(0)=0$ al comienzo de la losa e independiente de sus relojes, escribimos $S_n^q=h_0^q(0)-h_n^q(0)-qn$. Pedimos
$$
 \begin{aligned}
      \big\|\max_{0\le k\le n}|S_k^q|\big\|_p
             &\le C_p\sqrt n && (q\in K',\ n\ge1,\ 1\le p<\infty),\\
                \mathbb E|S_n^q|&\ge d_0\sqrt n
                                  && (q\in K,\ n\ge n_0).
 \end{aligned}                                                       \tag{P1}
$$
Las candidatas para los dos insumos son, respectivamente, (559) de 085 bajo su condición ponderada (558) y (L2) de `revisiones/borrado_piso.md` con (B8) de `revisiones/activacion_contacto.md` para aristas de pares orientadas en ambos sentidos. La primera línea sólo se pide en el equilibrio, incluyendo la vecindad de cada precio de la segunda. Esta última puede ser puntual si se desea el resultado para un solo centro. No se usa (176) para obtener estos insumos.

## Cota local para las dos rectas auxiliares

Para un precio $p$ a distancia de $K$ pequeña según el margen, sea $h>0$ suficientemente pequeño, $4/T\le h$, $T\ge4$, y pongamos $B(p,h,T)=1/h+T h U(p,h)$. Sean $y$ el entero más próximo a $Tc(p)$ e $I$ el menor origen en el máximo
$$
             W_T(p;y)=\max_i\{H_{0,T}(i,y)+p(y-i)\}.
$$
Entonces
$$
  \mathbb E|W_T(p;y)-Tv(p)|\le C B(p,h,T),\qquad
             \mathbb E|I|\le C B(p,h,T)/h.                          \tag{P2}
$$
En efecto se sigue (335) de 056 v1 §1 bajo la primera línea de (P1) en todo el compacto con margen. En (170) se paga $C\sqrt d$ para un radio $d$ y en (172) se usa $\sqrt{sR}\le\sqrt s\,U$ para $b\ge1/h$, $U,R,b$ de 030 v1 §1. La comparación final de dos franjas absorbe $C_a\sqrt{U/h}$ con coste $C_{a,\epsilon}/h+\epsilon U$. Se itera como en 032 §1, con pasos $h\,2^{-l-2}$ y coeficiente $1/4$, para obtener (182) con $B(p,h,T)$ en vez de la escala logarítmica. Integrando la cola para el desvío de un óptimo a orden dos se obtiene $\mathbb E|I-(y-T c(p))|\le C B(p,h,T)/h$. Esto prueba (P2), pues el redondeo cuesta uno. La modificación de (335) no supone de antemano una potencia de $U$, ni separa los precios de cero.

## Contracción uniforme

Verifiqué la versión comunicada por el coordinador después de encontrar independientemente la misma comparación con redondeo en los extremos del intervalo central. Se presenta aquí el redondeo en los apoyos exteriores para minimizar el error de posición.

Sea $A\ge2$ fijo que elegiremos grande. Para $q\in K$, $\beta>0$ pequeño según $A$ y el margen, escribamos
$$
   u=U(q,\beta),\quad h=A^2\beta,\quad Q=A/h,\quad
                  T=Q^2/u,\quad p_\pm=q\pm 2h .
$$
Si $u>0$ y $U(q,4h)\le(1+A^{-2})u$, ambas ventanas $[p_\pm-h,p_\pm+h]$ quedan fuera de la central y tienen masa $\le A^{-2}u$. Se verifica $4/T\le h$ y $T\ge4$ por $u\le2$, y
$$
                 B(p_\pm,h,T)\le2/h=2Q/A .
$$
Trabajamos con el mismo equilibrio de precio $q$ en ambas lecturas $y_\pm$ de (P2). Para $p=p_\pm$, $y=y_\pm$ la variable
$$
                   Z_y=h_y^q(T)+qy-Tv(q)
$$
tiene media cero por estacionariedad y corriente media. El ganador $I$ de la recta da
$$
 Z_y\ \ge\ h_I^q(0)+qI+
        W_T(p;y)-Tv(p)+T(v(p)-v(q))-(p-q)(y-I).
$$
En particular $I$ sólo depende de la losa, luego $\mathbb E|h_I^q(0)+qI|\le C\mathbb E\sqrt{|I|}\le C/h$ por (P1), estacionariedad espacial y (P2). También $|p-q|\mathbb E|I|\le C/h$. La parte determinista del coste satisface
$$
 \begin{aligned}
 0\le (p-q)c(p)-v(p)+v(q)
   &=\int_{[\min(p,q),\max(p,q)]}|s-q|\,\mu(ds)\\
   &\le \beta u + 2h\, A^{-2} u .
 \end{aligned}
$$
Al multiplicar por $T$ cuesta $\le3/h$ y redondear $y$ añade a lo sumo $2h$. Se sigue $\mathbb E Z_y^-\le C/h$ y por centrado $\mathbb E|Z_y|\le 2C/h$ uniformemente, con $C$ independiente de $A$ y de los precios móviles.
Pero $y_+-y_-\ge Tu-1=Q^2-1$ y $Z_{y_-}-Z_{y_+}$ tiene la ley de $S_{y_+-y_-}^q$. Por (P1) se tendría $d_0\sqrt{Q^2-1}\le4C Q/A$ para $\beta$ pequeño, imposible al fijar $A$ suficientemente grande antes de reducir $\beta$. Queda
$$
           U(q,\beta)\le (1+A^{-2})^{-1} U(q,4A^2\beta).
                                                                    \tag{P3}
$$

Como el radio inicial es uniforme, iterando hasta él y usando $\mu(\mathbb R)\le2$ se obtiene (282) con
$$
              \alpha=\frac{\log(1+A^{-2})}{\log(4A^2)}>0.
$$
Tomar $h=T^{-1/(2+\alpha)}$ en (P2), con el control en norma dos de (335), da en particular $\operatorname{Var} B_T\le C T^{2/(2+\alpha)}$ para el plano. La misma cota vale para las lecturas centradas de recta y tránsito de equilibrio de (335) en el compacto. La contracción (P3) implica el enunciado relativo
$$
             U(q,r)\le C (r/s)^\alpha U(q,s)
                   \qquad (0<r\le s\le s_0)
$$
por la misma iteración. No implica por sí sola una comparación de masas de intervalos vecinos.

**Dictamen sobre la comparación exterior.** Favorable con la dependencia (P1) explícita. Las dos posiciones auxiliares redondeadas en $Tc(p_\pm)$ permiten utilizar solamente el coste medio del origen afín y la primera norma superior de (P1) a distancia aleatoria independiente del perfil. No hace falta localizar una geodésica del equilibrio condicionada por la elección de su origen.

## Adenda independiente. No degeneración a la escala de cada pendiente

La siguiente propuesta usa (P1) en todo compacto interior, la duplicación (D1) indicada abajo y la versión de la ganancia en el contacto de `revisiones/borrado_piso.md` para el destino penalizado de `revisiones/fijacion_fpp.md`. En particular esa ganancia permite usar (J) de la segunda nota con constante pura. La deducción no requiere densidad positiva ni finita de $\mu$ en la pendiente elegida.

### Insumo adicional de geometría

En un compacto ampliado con margen se pide
$$
               U(q,2r)\le D U(q,r)\quad(0<r\le r_0).                 \tag{D1}
$$
La propuesta anterior `revisiones/escalas_eje.md` del 15 de diciembre, en «Duplicación con una prueba espacial por signo», deduce (D1) de las dos cotas (P1). Indico cómo las hipótesis de esa propuesta se satisfacen literalmente. Allí se toma $\omega(x)=\sqrt x$, $L=r^{-2}$, $B=\sqrt L$, $\alpha=\beta=1/2$ en la comparación de $\omega$ y cualquier $p_0>4$. El perfil $S_q(i)$ de aquella nota es $h_i(0)+qi$ al anclar en cero y tiene el signo opuesto al de $S_i^q$ para $i>0$. Por (P1) en distancia $n$, su parte positiva y su parte negativa cuestan cada una al menos $d_0\sqrt n/2$ en primera media por centrado. Por traslación, el incremento del otro lado de cero tiene la ley opuesta. Fijando $\epsilon_0>0$ pequeño y $n=\lceil\epsilon_0 L\rceil$, Cauchy y la segunda norma en (P1) dan para ambos signos
$$
         \mathbb P\{h_{\pm n}(0)\pm qn>100\epsilon_0 B\}
                                        \ge d_1>0 .
$$
La primera línea de (P1) cubre los perfiles de las franjas ampliadas y toda la parte temporal se obtiene también por (335) con los pasos locales, como para (P2). En espera de revisión de la prueba de barreras, separo (D1) como hipótesis de lo que sigue. Incluso antes de esa revisión, (P3) y la paridad de $v$ bastan para comparar las masas laterales en cero, pero la prueba de esta adenda usa (D1) también en precios vecinos.

### Escalas y resultado

Fijemos $q\in K$, $c=c(q)$, y para $T$ grande sean
$$
    T h^2 U(q,h)=1,\qquad B=1/h,\qquad L=B^2=T U(q,h).
                                                                    \tag{D2}
$$
El radio existe y es único por continuidad y positividad de $U$. Es pequeño uniformemente al crecer $T$ por el piso (184), que implica $U(q,h)\ge c_2 h^3$ para $h$ pequeño. Por (P3),
$$
         c_3 T^{1/5}\le B\le C T^{1/(2+\alpha)},\qquad L=o(T).
$$
Se puede mejorar el extremo izquierdo a $c_3T^{1/4}$ por la prueba de (336) de 056 §1, usando la primera línea de (P1) en todo el compacto para el paso de radio $h$ a tiempo $M h^{-4}$.

Sea $Y$ una de las siguientes lecturas, con $A_0$ fijo y el precio $q$ elegido antes de la losa.
* Semilla $H^+_{0,T}(x,y)+q(y-x)$ con $|y-x-cT|\le A_0 L$.
* Recta $W_T(q;y)$, que para $q=0$ da el plano.
* Tránsito $Tv(q)+X_q(T,y;c)$ con la convención de 030 v1 §1.

Con $\mathcal G$ el perfil inicial, determinista en los dos primeros casos, proponemos uniformemente
$$
 \mathbb E\operatorname{Var}(Y\mid\mathcal G)\ge d B^2,\qquad
             \|Y-Tv(q)\|_m\le C_m B\quad(1\le m<\infty).           \tag{D3}
$$
Así, cada límite subsecuencial de $(Y-Tv(q))/B$ es no degenerado, con convergencia de todos los momentos fijos en la subsucesión. Para $U(q,r)\asymp r$ a radios pequeños, $B\asymp T^{1/3}$. Cuando $U(q,r)/r\to0$ se tiene $B/T^{1/3}\to0$ y la normalización clásica de potencia pura daría un límite cero en la cota superior. La duplicación por sí sola no resuelve la positividad de la densidad de $\mu$ en casi todo precio.

### Dos rectas móviles para la semilla

Explico la transferencia de (335) a la semilla en (D2), ya que (188) y su versión sin logaritmos a radio $h$ pedirían controlar masas en todos los radios mayores con una mayorante lineal. Eso no sigue inmediatamente de (D1).

Tomemos $b_0\le b\le T^{1/10}$, con $b_0$ grande fijado según $A_0$. Para cada signo usemos $q'=q\pm b h$, $u_b=U(q,bh)$ y $u=U(q,h)$. Por (P3), $u_b/u\ge d_2 b^\alpha$. Por (D1) cada una de las dos masas entre $q$ y $q'$ es al menos $d_3 u_b$. En efecto el intervalo de centro $q\pm b h/2$ y radio $b h/2$ cubre el lado indicado, y al cuadruplicar su radio se cubre $[q-bh,q+bh]$. De nuevo por (P3) y (D1),
$$
          U(q',h)\le C b^{-\alpha} U(q',b h)
                               \le C' b^{-\alpha} u_b .
$$
El precio móvil y sus ventanas quedan en los compactos con margen por $b h\le C T^{-1/10}$. En la localización de (335), con paso exactamente $h$ a precio $q'$, el radio de base es
$$
      B(q',h,T)/h=L+T U(q',h)\le C b^{-\alpha} T u_b.
$$
En cambio la separación de centros es $T|c(q')-c|\ge d_3 T u_b$. Por ello a duración $t\in[T-L,T]$ y extremos $x',y'$ con $|y'-x'-ct|\le (A_0+5)L$, todos los óptimos hacia $y'$ desde la recta $-q'i$ nacen en el lado $(q'-q)(i-x')<0$, salvo probabilidad $C_m b^{-m}$ para cualquier $m$ fijo. En efecto se aumenta $b_0$ para absorber $(A_0+5)L$ en la separación y se aplica la cola de (335) a un múltiplo de $b^\alpha$ con orden mayor que $m/\alpha$. La misma conclusión vale con $q,c$ reemplazados por $-q,-c$ y los precios móviles correspondientes. El paso no requiere elegir una pendiente por maximal.

Necesitamos el control de oscilaciones de las dos alturas afines finales centradas. Se aplica la primera línea de (P1) a la versión de equilibrio si se usan óptimos de equilibrio en el párrafo anterior, válidos por la misma localización de (335). Para evitar cualquier insumo extra, de aquí en adelante se usan estos óptimos de equilibrio. Sus perfiles iniciales son independientes de la losa, se pueden muestrear conjuntamente y las oscilaciones finales tienen la ley estacionaria marginal sin condicionar en la localización.

Tomemos $\tau$ la última marca del destino $y$ en la losa, con $\tau\ge T-L$ salvo error $\le e^{-L}$. Por (54) de 010 v2 §1 el ambiente anterior invertido, condicionalmente en $\tau$, es ordinario y con $\widehat h_j=\widehat H_{0,\tau}(y,j)$ en ese ambiente, se tiene
$$
        H_{0,T}(i,y)=\max_{|j-i|\le1}
                       (\widehat h_j+\mathbf1_{\{j=i\}}).
$$
Si $|y-x-cT|\le A_0 L$, las dos comparaciones anteriores a precio base $-q$ en tiempo $\tau$ y entre $y$ y $x$ cubren la referencia $x$ y sus dos vecinos. En acceso, para $j\le x$ se cruza la ruta de $y$ a $j$ con el óptimo de equilibrio hacia $x$ desde un sitio a la izquierda de $y$ al precio $-q+b h$. Para $j\ge x$ se usa el precio $-q-b h$ y un origen a la derecha. Por intercambio de continuaciones,
$$
           \widehat h_j-\widehat h_x
                       \le g_j(\tau)-g_x(\tau)
$$
con $g$ el perfil de comparación respectivo. Es simultánea para todos los $j$ del lado indicado. El acceso a las referencias en el intervalo de direcciones con margen falla con probabilidad $\le C e^{-c_4 T}$ por (10). En radio $C b L+1$ alrededor de $x$, las oscilaciones respecto de la pendiente de cada comparador tienen norma de orden $m$ a lo sumo $C_m\sqrt b\,B$ por (P1). Se usa el control incondicional en los relojes anteriores a $\tau$ para cada $\tau$ admitido. El coste de la inclinación hasta $-q$ en la ventana es $\le C b^2 B$. Por Markov de orden alto e inversión, salvo probabilidad $C_m b^{-m}$, para todo $|i-x|\le C b L$,
$$
             H_{0,T}(i,y)-H_{0,T}(x,y)-q(i-x)\le C' b^2 B .
$$
Se usó que no se pierde al comparar la marca adicional de $x$ con la del vecino elegido y que el desplazamiento adicional cuesta a lo sumo $|q|$. Por (335) a paso $h$ y precio $q$, la ventana indicada contiene al ganador de la recta hacia $y$ fuera de un fallo del mismo orden. En ese suceso se tiene también $W_T(q;y)\ge Tv(q)-bB$ salvo el mismo tipo de error. Así la parte negativa en (D3) para la semilla tiene cola de orden arbitrario en escala $B$ hasta $b=T^{1/10}$. El resto se paga con la cota determinista $C T$ de esa parte y el error en el extremo, tomando el orden suficientemente alto. La parte positiva se acota por la recta en acceso, y el fallo de acceso se paga con su probabilidad exponencial. Las otras dos lecturas de (D3) tienen la cota superior directamente por (335).

Para $1\le d=|i-x|\le L$, manteniendo $|y-x-cT|\le A_0 L$, se obtiene además
$$
 \big\| H^+_{0,T}(i,y)-H^+_{0,T}(x,y)-q(i-x)\big\|_m
                                       \le C_{m,A_0}\sqrt d .          \tag{D4}
$$
En efecto se repite la comparación invertida para $x$ y luego para $i$ usando $A_0+1$ como margen. El cambio de inclinación es $\le b h(d+1)\le2b\sqrt d$ y la oscilación en cada comparación puntual cuesta $C_m\sqrt{d+1}$ en norma fija. El umbral $C b\sqrt d$ tiene por ello fallo $C_m b^{-m}$ hasta el mismo tope, con orden arbitrario. El resto se paga por Cauchy y las normas crudas $C_m T$ del cono. Para el cambio del destino con origen fijo basta el cruce directo a los precios $q\pm bh$ sin inversión.

### Piso para la semilla y para las dos entradas

Fijemos $m'$ con $|m'-cT|\le A_0 L$. La pendiente $q'=R(m'/T)$ satisface $|q'-q|\le C_{A_0} h$. En efecto las dos masas laterales desde $q$ hasta $q\pm b h$ son al menos $d_2d_3 b^\alpha u$ para $b$ fijo grande. El margen interior se conserva por $L=o(T)$. De la cota superior anterior a radio $(A_0+1)L$ se deduce, para $|k-m'|\le L$,
$$
  \Big|\mathbb E H^+_{0,T}(0,k)+q'k
                         -\big(Tv(q)+(q'-q)m'\big)\Big|
                                               \le C_{A_0}' B .
$$
Esto es (G) de `revisiones/fijacion_fpp.md` con precio $q'$, dirección $m'/T$, $Q=L$ y $\delta=B/L=h$. La prueba de (J) de esa nota, con la ganancia de contacto constante de `revisiones/borrado_piso.md`, se aplica a $w=\lfloor\epsilon L\rfloor$ con $\epsilon$ fijo pequeño. Se tiene $w\ge T^{1/3}$ a tiempo grande por $L\ge c_3^2 T^{2/5}$, y $4w\le L/256$ reduciendo $\epsilon$. El término $C_{A_0}\delta w\le C_{A_0}\epsilon B$ se absorbe frente a $d\sqrt w$ al elegir $\epsilon$ pequeño. Queda
$$
                  \inf_s\mathbb E|H^+_{0,T}(0,m')-s|
                                    \ge d_{A_0} B .                   \tag{D5}
$$
Al pasar de la media al centro libre basta perder un factor dos. Las constantes son uniformes y $A_0$ es cualquier constante elegida antes del tiempo.

Para la recta o el equilibrio se puede usar literalmente la parte «Asociación después de condicionar en el perfil» de `revisiones/fijacion_fpp.md` con $\Lambda=1$, reemplazando $B_0,R_0$ por $B,L$. Detallo la verificación. Sea $b_*=\mathbb E(Y\mid\mathcal G)$, $x_0=y-\lfloor cT\rfloor$ y $S_x=h_x(0)-h_{x_0}(0)+q(x-x_0)$. La lectura verdadera es
$$
               Y=\max_x\{H_{0,T}(x,y)+q(y-x)+S_x\}.
$$
Por la cota superior para $Y$, (335) a paso $h$ y (P1), en un conjunto de entradas de probabilidad al menos $1/2$ se cumplen, con constantes fijas en este orden,
* $|b_*-Tv(q)|\le C_1B$.
* Con probabilidad condicional al menos $1/2$ ninguna oferta desde $|x-x_0|>A_1 L$ alcanza $Tv(q)-(C_1+1)B$. Se toma $A_1$ grande usando el control de casi óptimos de (335) y Markov en la ley de la entrada.
* $|S_x|\le C_2 B$ para todos los sitios del intervalo restante.

A entrada fija de esa familia, dividir el intervalo en a lo sumo $C_{A_1,\epsilon_1}$ bloques de diámetro $\le\epsilon_1 L$, escoger en cada uno un maximizador $x_*$ de $S_x$ y llamar $V$ al premio máximo en el bloque con $H^+$ en vez de $H$. Por (D4), en norma primera la diferencia entre $V$ y la oferta en $x_*$ es $\le C_{A_1}\sqrt{\epsilon_1} B$. Basta descomponer los incrementos en diádicos y usar la cuarta norma para el máximo a cada nivel como en (M) de la adenda citada.
Por (D5) y la elección de $\epsilon_1$ pequeño se tiene $\mathbb E(|V-b_*|\mid\mathcal G)\ge d_4 B$ en cada bloque. Además $(b_*-V)^+$ tiene segunda norma condicional $\le C B$ usando sólo la oferta en $x_*$. En acceso universal interior se cumple $V\le Y$. La oferta con piso en sitios inaccesibles está acotada por $C T$ y el acceso falla con probabilidad exponencial aun después de fijar la entrada. Si $\mathbb E(|Y-b_*|\mid\mathcal G)<d_4 B/4$, entonces $\mathbb E((b_*-V)^+\mid\mathcal G)\ge d_4 B/2$ para todo bloque. Por Cauchy, cada evento $V\le b_*-d_5B$ tiene probabilidad condicional al menos $d_6>0$ con $d_5\le1$ fijo. Éstos y el evento de exclusión exterior son decrecientes en los relojes. Al intersectarlos por asociación de Poisson se obtiene $Y\le b_*-d_5 B$ con probabilidad condicional uniforme positiva. En ambos casos la varianza condicional es $\ge d_7 B^2$ en la familia de entradas elegida, y se concluye (D3).

El alcance probado en esta adenda es condicional en los insumos explicitados. La referencia a (D1) puede reemplazarse en toda la prueba posterior por la sola suposición de duplicación uniforme de $\mu$ con margen. No se ha usado regularidad de segundo orden como sustituto de esa comprobación.

