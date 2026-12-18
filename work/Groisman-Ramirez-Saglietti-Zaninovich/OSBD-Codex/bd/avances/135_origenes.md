# 135 · Dos orígenes y una sola recurrencia para el centro y las fluctuaciones

15 de diciembre de 2026, versión 1. Modelo bilateral clásico de adhesión lateral, en la recta, con Poisson de tasa uno, bajo su ley ordinaria. Las unidades de precio y centro son las de 002 v2. La entrada es afín salvo en §5. Usamos 001 v2 §1, 002 v2 §§1–4, el producto de 003 v1 §5 para listas de marcas disjuntas, y como dato espacial (978) especificado en cada aplicación. El producto se demostró también en el capítulo 02 v1 §5 de la reconstrucción. Se propone un reemplazo de las franjas de 030 y de la iteración de 032 para las estimaciones a corte fijo. Los intervalos de precios están en un compacto de precios interiores con el sentido de (931) o de (4.10). No se necesita la diferenciabilidad de $v$. Se tratarán todos los precios del compacto con las mismas constantes.

## 1. La afirmación común

Sean $T\ge2$, $0<h\le1$, $|c|\le1$, $q$ un precio con $[q-h,q+h]$ en el compacto, y $p\ge2$ real. Para la evolución de la recta $-ri$ denotamos $W_s(r;i)=h_i^r(s)+ri$. Pedimos para todos $r$ del intervalo, $s\ge0$ y $n\ge1$ entero, con $A\ge1$,
$$
  \left\|\max_{|i|\le n}|W_s(r;i)-W_s(r;0)|\right\|_{8p}
       \le A_s\sqrt n+A_s^2,\qquad A_s=A(1+s/T)^{1/8}.
 \tag{978}
$$
Tomamos
$$
 \begin{aligned}
 D&=\max_{\sigma=\pm1}(v(q+\sigma h)-v(q)-\sigma hc),\\
 B&=A^2/h+T D,\qquad R=B/h .
 \end{aligned}
$$
Por convexidad $D\ge0$ y $|v(r)-v(q)-(r-q)c|\le D$ en todo el intervalo, pues el déficit se compara con el exceso en $2q-r$. Con constante absoluta, para $|r-q|\le h/2$, $s\le T$ y destino fijo $y$,
$$
                  \|W_s(r;y)-sv(r)\|_p\le C B .
 \tag{979}
$$
De hecho, se obtiene $C(A^2/h+A\sqrt{TD/h})$. Se incluye el **sesgo** respecto de la forma, a todas las duraciones. Se deduce localización a escala $R$ a cada corte fijado, con penalización en el exceso de premio. No se pide un tiempo suficientemente grande según $h$ o $p$ ni un radio mínimo de precio.

La clave es medir la dependencia de alturas a dos destinos por la intersección de sus conjuntos de ganadores iniciales. No hay que confinar toda la trayectoria en un tubo antes de usar dos copias ni controlar un máximo temporal antes de corregir el sesgo.


## 2. Un desacoplamiento a partir del conjunto de orígenes

Fijemos la duración $s>0$ y el precio real $r$ de signo cualquiera. Sea $\mathcal O_y$ el conjunto de orígenes óptimos a $y$. Si $\mathcal O_0\cap\mathcal O_n$ es vacío, cualesquiera dos óptimas son disjuntas en marcas. De encontrarse, intercambiar los prefijos conservaría la suma de las lecturas y cada nueva lectura tendría que alcanzar también su máximo, dando dos orígenes comunes. Así para cualquier par de sucesos de exceso de las lecturas en cero y en $n$, la probabilidad de su intersección no supera el producto de sus probabilidades más $\mathbb P(\mathcal O_0\cap\mathcal O_n\ne\varnothing)$. En efecto en ausencia de origen común ambas listas son certificados disjuntos crecientes. Se admiten umbrales estrictos y no estrictos, pues las listas pueden omitir toda marca adicional.

Sea $M$ una mediana de la ley común de las lecturas corregidas $W_s$ y sea
$$
                   Z=\max_{x\in\mathcal O_0}|x+cs|.
$$
Aplicando lo anterior a los sucesos $W_s(r;0)>M+t$, $W_s(r;n)>M$, la probabilidad del primero por $1/2$ es a lo sumo la de una diferencia de módulo mayor que $t$ más la del origen común. Para la otra cola se usan $W_s(r;0)\ge M-t$ y $W_s(r;n)\ge M$. La probabilidad de $W_s(r;0)< M-t$ por $\mathbb P(W_s(r;n)\ge M)$ es a lo sumo la misma suma. Por traslación, un origen común exige un desvío de al menos $n/2$ para alguna de las dos llegadas. Se sigue para $t>0$
$$
   \mathbb P(|W_s(r;0)-M|>t)
   \le4\mathbb P(|W_s(r;0)-W_s(r;n)|>t)+8\mathbb P(Z\ge n/2).
 \tag{980}
$$

Si $b\ge\max(1,A_s^2,\|Z\|_p)$, tomemos $n=\lceil4u^{3/2}b\rceil$, $t=8u A_s\sqrt b$, $u\ge1$. Por (978) y Markov el primer término es $\le4 u^{-2p}$ y el segundo $\le8u^{-3p/2}$. Integrando y cambiando mediana por media $m_r(s)$ mediante Jensen,
$$
          \|W_s(r;0)-m_r(s)\|_p\le C A_s\sqrt b .
 \tag{981}
$$
Se conserva el mismo orden de momento que se pide para $Z$. Esto permitirá cerrar por supremo incluso a órdenes que crecen.

## 3. Los precios vecinos y el sesgo

Usamos $d_s=1+s/T$, $J_j=[q-h(1-2^{-j-1}),q+h(1-2^{-j-1})]$, $\lambda_j=h2^{-j-2}$ y
$$
         U_j=\sup_{r\in J_j,\ s>0}
                    \frac{\|W_s(r;0)-sv(r)\|_p}{d_s}.
$$
El supremo de los $U_j$ es finito a parámetros fijos por (9) de 002 y el cono para tiempos cortos. No estimamos su valor con la cota de (9).

Para $r\in J_j$ pongamos $\lambda=\lambda_j$, $U_*=U_{j+1}+T D$ y
$$
        b_0=U_*/\lambda+A^2/\lambda^2 .
$$
A cada ganador de la recta en $r$ le aplicamos las dos lecturas a $r\pm\lambda$. Al cambiar el precio sólo se modifica la corrección por desplazamiento. Se tiene
$$
 \begin{aligned}
 \lambda Z&\le \max_{\sigma=\pm1}
          \{W_s(r+\sigma\lambda;0)-\sigma\lambda cs\}-W_s(r;0),\\
             \|\lambda Z\|_p&\le C d_s U_* .
 \end{aligned}
 \tag{982}
$$
En efecto los precios vecinos están en $J_{j+1}$ y el error determinista de sus centros relativos cuesta $\le 2s D$. Podemos usar (981) con $b=C d_s b_0$ y obtenemos $C A d_s^{5/8}\sqrt{b_0}$.

**Corrección de la media.** Leemos ahora una duración $2s$ hacia cero. En el último tramo de largo $s$ ponemos $C_i=H_{s,2s}(i,0)-ri$, $W=\max_i C_i$ y
$$
       V=\max_{\sigma=\pm1} \{W_{s,2s}(r+\sigma\lambda;0)
                              -\sigma\lambda cs\}-W\ge0 ,
$$
donde los dos subíndices temporales indican el uso de esa misma losa. Vale $\|V\|_p\le C d_s U_*$. Para $0<\theta\le1$ y $l$ entero más próximo a $-cs$ se cumple para todo $i$
$$
         C_i\le W+\theta(V+\lambda)-\theta\lambda|i-l|.
$$
Es la interpolación entre las cotas $C_i\le W$ y $C_i+\lambda|i+cs|\le W+V$.


Para $0<\delta\le1$ en la losa inicial,
$$
   \left\|\sup_{i\in\mathbb Z}\big\{|W_s(r;i)-W_s(r;l)|
                        -\delta |i-l|\big\}\right\|_p
                        \le C A_s^2/\delta .
 \tag{983}
$$
En radio $N=\lceil A_s^2/\delta^2\rceil$ basta (978). En la corona de radios $2^k N,2^{k+1}N$ usamos $(x-a)^+\le x^4/a^3$ para $x\ge0$, con $a=\delta 2^k N$. La norma correspondiente cuesta $\le C2^{-k}A_s^2/\delta$ por (978) y se suma.

Por composición $W_{2s}(r;0)=\max_i\{W_s(r;i)+C_i\}$. Descontamos $W_s(r;l)+W$ y usamos (983) con $\delta=\theta\lambda$. Resulta para $\theta=A d_s^{-3/8}/(\lambda\sqrt{b_0})\le1$
$$
   0\le m_r(2s)-2m_r(s)
       \le C\theta(d_s U_*+\lambda)+C A_s^2/(\theta\lambda)
       \le C' A d_s^{5/8}\sqrt{b_0}.
 \tag{984}
$$
La primera desigualdad es superaditividad. Para el sesgo sumamos (984) en $2^k s$ con pesos $2^{-k-1}$ y usamos (1.8) del capítulo 01, equivalente aquí a la definición de 002. La serie converge con el mismo techo salvo constante pues $d_{2^k s}\le 2^k d_s$. No es necesario conocer un umbral de convergencia a la forma.

## 4. Cierre uniforme

La suma de (981) y el sesgo da
$$
       U_j\le C\left[A\sqrt{(U_{j+1}+T D)/\lambda_j}
                                  +A^2/\lambda_j\right].
$$
Sea $U=\sup_{j\ge0}2^{-j}U_j$. Es finito antes del cierre. Entonces
$$
          U\le C A\sqrt{(U+T D)/h}+C A^2/h ,
$$
que da (979) con el techo afinado al absorber la raíz de $U$. Por (982) en $j=0$, todos los orígenes afines para $|r-q|\le h/2$ y $s\le T$ cumplen $\|Z\|_p\le C R$.


## 5. Entradas y cortes

Sea $0\le a\le s\le T$ determinista y $y$ un destino fijo. Escribamos $l_u$ para un entero más próximo a $y-c(s-u)$. Para una entrada $f$ independiente de los relojes posteriores, con
$$
     S_i=f_i-f_{l_0}+q(i-l_0),\qquad
       \left\|\max_{|i-l_0|\le n}|S_i|\right\|_{8p}\le A\sqrt n+A^2 ,
$$
sea $X(u)$ la posición de una lista $\pi$ hacia $y$ desde $X(0)$, y sea $Z_q=P(\pi)+q(y-X(0))-sv(q)$. Entonces
$$
  \left\|\left(\sup_\pi\left\{
       Z_q+S_{X(0)}
         +\tfrac h8(|X(a)-l_a|+|X(0)-l_0|)\right\}\right)^+\right\|_p
                                             \le C B ,
 \tag{985}
$$
y para la evolución desde $f$
$$
           \|h_y(s)-f_{l_0}+q(y-l_0)-sv(q)\|_p\le C B .
 \tag{986}
$$
Para ver el techo tomamos en cada pieza el precio $q\pm h/2$ según el signo de su desplazamiento menos $c$ por su duración. Llamando $b_1,b_2$ a los módulos de estos dos desvíos, el premio corregido de cada pieza se acota por su lectura afín corregida a ese precio hacia su destino, más la duración por $D$, menos $(h/2)b_j$. Para la pieza inicial el destino $X(a)$ se sustituye por $l_a$ pagando $h|X(a)-l_a|/16$ más una variable de norma $\le C B$ por (983) en cada precio. El mismo pago para $S$ en $X(0)$ usa la prueba de (983) con la entrada dada. Como $|X(a)-l_a|\le b_2+1$ y $|X(0)-l_0|\le b_1+b_2+1$, quedan las dos penalizaciones de (985). Las cuatro lecturas ya en sitios fijos se pagan por (979). Para el piso de (986) usamos la oferta de cualquier ganador de la recta de precio $q$ y (983) para la entrada en su origen. Basta sumar el coste de su distancia por $h/16$, pagado por (982) y §4, y la lectura afín de (979).

En particular la mayor distancia $|X(a)-l_a|$ entre todas las ganadoras para $f$ tiene norma $p$ a lo sumo $C R$. Este argumento no estima el máximo en el continuo de los cortes. En la desigualdad por covarianza con el conteo de un tubo basta una probabilidad uniforme en cada corte, pues se integra en tiempo.


## 6. Las tres aplicaciones de la misma estimación

**Antes de los contactos.** De (976) vale (978) con
$$
              A=C\sqrt p\,(\log(2+T)+p).
 \tag{987}
$$
En efecto para el máximo hasta $2^m$ descomponemos cada prefijo en incrementos diádicos alineados, a lo sumo uno de cada longitud $2^{m-j}$. Las normas de sus máximos cuestan un factor $\le 2^{j/(8p)}$ frente al coste individual y la suma de $2^{-j/2+j/(8p)}$ está acotada. Para el otro lado se usa traslación y el mismo argumento. La variación en edad se absorbe por $\log(2+s)\le C\log(2+T)d_s^{1/8}$. En particular con $p=\log(2+T)$, ajustando a $p\ge2$, (979) y (985) admiten fallos de cualquier orden de potencia de $T$ cambiando la constante, y un coste $C\log^3(2+T)/h+T D$. Con $p=2$ la potencia de logaritmo es sólo dos.

Para $c\in\partial v(q)$ y $h$ pequeño tenemos, uniformemente,
$$
             v(q+h)+v(q-h)-2v(q)\ge
                          c_1 h^3/\log^6(2/h) .
 \tag{988}
$$
Tomemos $T=J h^{-4}\log^8(2/h)$ con $J$ fijo grande. Si la suma de diferencias es $\le h^3/(J\log^6(2/h))$ entonces $T D\le \log^2(2/h)/h$ pues los dos defectos de apoyo son no negativos. Para $h$ pequeño según $J$ obtenemos $B\le C\log^2(2/h)/h$, con $p=2$ y constante independiente de $J$. Por (985)–(986) con $s=T$ y la recta inicial, en cada fecha determinista hay con probabilidad $\ge1/2$ una lista óptima en ese corte a distancia $\le C B/h$ de la característica. El conteo de Poisson en el tubo determinista de ese radio tiene varianza $\le C T B/h$. Su covarianza con $W_T(q;0)$ es $\ge T/2$ por Mecke, pues en cada corte sin marca una inserción sobre una óptima gana uno y todas las ganancias son no negativas. Por Cauchy y (979) se deduce $T\le C B^3/h$, imposible con $J$ grande. Así queda (988), que permite usar el piso $h^4$ en (A17) de la reconstrucción de contactos.

**Después de los contactos.** Bajo (559) de 085 v1 verificada por 086 v1, se puede tomar $A=Cp$ en (978), también para el control de entrada de (985) en cualquier edad y en equilibrio. Para cada orden fijo eso da (609) a un corte prefijado al usar $c=v'(q)$ y $D\le h U(q,h)$ en la notación de 088 v1. Sin el máximo temporal basta para el cruce de 088 §§3–5 y para localizar los orígenes en 089 v1, incluso con precios vecinos. La misma prueba por conteo da $D\ge c h^3$ tomando $T=J h^{-4}$ para todo apoyo si se dispone de ese insumo.

**Después de la curvatura y de Bernstein.** Bajo (793) de 109 y (941) de 129, ambas v1, se tiene $D\le C h^2$ y podemos tomar $A=C\sqrt p$. Por tanto con $h=(p/T)^{1/3}$ para $2\le p\le c_0T$ resultan
$$
    B\le C p^{2/3}T^{1/3},\qquad R\le C p^{1/3}T^{2/3}.
 \tag{989}
$$
Esto recupera las escalas de cola de 124 para la lectura afín y el equilibrio a posición y tiempos deterministas. No se usa esta aplicación para probar (941). El interés para el argumento lógico en curso es sustituir toda la comparación tripartita de tiempos y pendientes de 030–032 por (980), (982) y (984), sin restricción a pendientes típicas ni constantes que degeneren al tender el precio a cero.

