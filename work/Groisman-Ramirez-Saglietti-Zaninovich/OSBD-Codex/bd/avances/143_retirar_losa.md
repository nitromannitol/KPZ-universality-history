# 143 · Retirar una losa para convertir varianza en déficit de semilla

15 de diciembre de 2026, versión 1. BD bilateral clásico de adhesión lateral en la recta, mismos relojes unitarios en todos los retornos, ley ordinaria de Poisson. Desarrollamos una entrada alternativa a la prueba de potencia de revisiones/control_potencia_previa.md, adenda P1–P8. Permite prescindir del piso de pares de 082 si se busca sólo la mejora de potencia de la varianza.

Usamos 001 v2 §1, 002 v2 §§1–4, 003 v1 §5, 003b v2 §2, 081 v1 hasta (507) y 135 v1 §2. Equivalen aquí a los capítulos 01, 02, 05 §1, 06 y 08 §2 de la reconstrucción, con el control a órdenes fijos del capítulo 06. Los precios varían en un compacto interior con ampliaciones. Interior significa $|p|<r_*=\lim_{x\uparrow1}R(x)$, $R=-g'$ en el interior de las velocidades. Se puede obtener el margen en la vertical por 009 o la proposición 7 del capítulo 04. No se presupone la diferenciabilidad de $v$.

## 1. La estimación

Denotemos $W_t(p;y)=h_y^p(t)+py$ desde la recta $h_i^p(0)=-pi$, $m(t)=\mathbb E W_t(p;0)$, $\ell(t)=\log(2+t)$ y
$$
              D_p(s,n)=\mathbb E(sv(p)-pn-H^+_{0,s}(0,n))^+ .
$$
Los tiempos, precios y sitios de prueba son deterministas. Dados $0<\eta<1$, $T\ge4$, $1\le s$, $2s\le R_0\le T/2$ y $|n|\le(1-\eta)s+2$ entero, para todo $\xi>0$ se tiene
$$
 \frac{\sqrt{\operatorname{Var}W_T(p;0)}}{\sqrt T}
 \le C\ell(T)^{3/2}\sqrt{\frac{R_0}{T}}
      + C_{\eta,\xi} T^\xi
          \left(\frac{1+D_p(s,n)}{\sqrt s}
                      +\frac{\sqrt{sT\ell(T)}}{R_0}\right)^{1/3}.
 \tag{1034}
$$

Por tanto si en una sucesión $T\to\infty$ con precios posiblemente variables se tiene $\operatorname{Var}W_T(p;0)\ge T^{1-o(1)}$, necesariamente para cada $0<\zeta<1/2$
$$
  \inf_{\substack{T^\zeta\le s\le T^{1-\zeta}\\
                  |n|\le(1-\eta)s+2}}
           \frac{D_p(s,n)}{\sqrt s}\ge T^{-o(1)} .
 \tag{1035}
$$
En efecto se toma $R_0=T^{1-\zeta/4}$. Si el cociente fuese menor que $T^{-\epsilon}$ para algún $\epsilon>0$ en una subsucesión, ambas contribuciones a la derecha de (1034) serían pequeñas en potencia para $\xi$ suficientemente pequeño. El ínfimo se entiende en edades reales y sitios enteros, sin un paso a tiempos elegidos según las marcas.

## 2. Acortar la edad y escogerla por promedio

Usaremos para $0\le b\le T$, $1\le u\le T$ y $p_1\ge2$ fijo
$$
 \|W_{b+u}(p;y)-W_b(p;y)-u v(p)\|_{p_1}
                   \le C_{p_1}\sqrt u\,\ell(T)^{3/2}.
 \tag{1036}
$$
En efecto por (507) y descomposición de prefijos en intervalos diádicos, en radio $N\ge1$ a edad $b$ la oscilación respecto del centro cuesta $\le C_{p_1}\sqrt N\,\ell(T)^{3/2}$ en esa norma. Se puede tomar un orden mayor que dos para sumar la serie de razones $2^{1/p_1-1/2}$. Dada la losa final de largo $u$, basta usar ese máximo en torno a $y$ con radio dado por el largo mayor de las listas que allí terminan, aumentado en uno. Es independiente del perfil anterior y tiene norma de todo orden fijo $\le C_{p_1}u$ por el cono. En efecto toda oferta a $y$ usa un sitio de esa ventana y al reemplazar $W_b$ por su valor central sólo queda la lectura de la recta fresca de duración $u$. Esta última menos $uv(p)$ cuesta $C_{p_1}\sqrt{u\ell(T)}$ por (9) y (8). Si $0\le u<1$ se obtiene la misma cota con $\sqrt u$ reemplazada por uno.

Tomemos como $T'$ un múltiplo de $s$ en $[T-R_0,T]$ tal que
$$
            m(T')-m(T'-s)-sv(p)
                       \le C s\sqrt{T\ell(T)}/R_0 .
 \tag{1037}
$$
Lo hay por telescopía entre el primer y último múltiplo, ya que en ambos extremos el sesgo tiene módulo $\le C\sqrt{T\ell(T)}$ y hay al menos $R_0/(2s)$ términos si incluimos el incremento al primer múltiplo. En este último caso se toma para el extremo inferior el múltiplo inmediatamente anterior, usando la misma cota. La elección sólo depende de las medias. Por (1036) el cambio en desviación típica de $T$ a $T'$ es a lo sumo $C\sqrt{R_0}\ell(T)^{3/2}$.

## 3. La misma comparación para dos ambientes

Sean $F=W_{T'}(p;0)$, $N=T'/s$ y $F_i$ la lectura obtenida al sustituir los relojes en la losa $i$ de las $N$ de duración $s$ por una copia independiente. La configuración completa de una losa se trata como una sola variable. Fijemos $i$ y sea $b=(i-1)s$. Escribamos $A(x)=h_x^p(b)$ y $K(y)=H_{b+s,T'}(y,0)$. Tanto $F$ como $F_i$ se comparan con
$$
                 C_*=\max_x\{A(x)+K(x+n)\}-pn+s v(p).
$$
En efecto el máximo equivale a una lectura sin esa losa, trasladando espacialmente el ambiente futuro en $-n$ y leyendo en $-n$. La corrección afín en esa llegada es $-pn$. Por independencia temporal y traslación espacial,
$$
                     \mathbb E C_*=m(T'-s)+s v(p).
$$
El máximo existe y se puede elegir el menor ganador $x_*$ según los dos exteriores. Es independiente de las dos versiones de la losa. Así, en acceso de $x_*$ a $x_*+n$ en el ambiente original, $C_*-F$ es a lo sumo $sv(p)-pn-H_{b,b+s}(x_*,x_*+n)$.

Podemos suponer $s\ge C_\eta\ell(T)$, pues en el rango menor basta $\operatorname{Var} F\le C T$ y la misma cota a tiempo $T$ por (8), ajustando en (1034) la constante de $T^\xi s^{-1/6}$. En falta de acceso pagamos $|C_*|+|F|$, de segunda norma $\le C T$ por los conos a ambas duraciones. Por (10) o el frente de Poisson, la probabilidad condicional del fallo dados los dos exteriores es $\le C_\eta e^{-d_\eta s}$. Basta tomar $C_\eta$ grande para que Cauchy dé coste acotado. De este modo
$$
                  \mathbb E(C_*-F)^+\le D_p(s,n)+C .
$$
En el éxito hemos usado la lectura con piso de una sola pareja, de ley ordinaria condicionalmente en los exteriores. Tomando las dos comparaciones y (1037),
$$
 \begin{aligned}
       \|F-F_i\|_1&\le 2\mathbb E|F-C_*|\\
          &=2\mathbb E(F-C_*)+4\mathbb E(C_*-F)^+\\
          &\le C_\eta\big(1+D_p(s,n)+s\sqrt{T\ell(T)}/R_0\big).
 \end{aligned}
 \tag{1038}
$$

Para el cuarto momento usamos en cambio los sitios $y$ con $K(y)>-\infty$. Hasta $b+s$ se comparan en cada uno los aumentos desde $b$ en las dos versiones, descontando $sv(p)$ de ambos. Cada uno cuesta en norma de orden fijo $p_1\ge4$ a lo sumo $C_{p_1}\sqrt s\ell(T)^{3/2}$ por (1036). El máximo de los módulos de las diferencias en esos sitios domina $|F-F_i|$ por composición con $K$. El conjunto de sitios es independiente de ambos perfiles y su cardinal medio es $\le C T$ por el cono. Sumando los momentos de orden $p_1$ y tomando raíz de ese orden,
$$
             \|F-F_i\|_4\le C_{p_1} T^{1/p_1}\sqrt s\,\ell(T)^{3/2}.
$$

Finalmente $\operatorname{Var} F\le\sum_{i=1}^N\|F-F_i\|_2^2$ por el argumento de Efron y Stein. En efecto, al revelar las losas en orden, el incremento de la media condicional de $F$ al revelar $i$ es la media condicional de $F-F_i$ dadas las primeras $i$. Se usa Jensen y ortogonalidad. Interpolamos
$$
               \|F-F_i\|_2\le\|F-F_i\|_1^{1/3}\|F-F_i\|_4^{2/3}.
$$
Como $N\le T/s$ y se puede tomar $p_1$ arbitrariamente grande antes de variar $T$, resulta (1034) al reponer el cambio de edad de §2. No se ha usado una cota espacial en una edad seleccionada tras observar los relojes ni la independencia de las dos lecturas de una losa respecto del mismo pasado.

## 4. Un ancho grande a un precio vecino

Supongamos en lo que sigue
$$
              \operatorname{Var} W_T(p;0)\ge T^{1-o(1)} .
$$
Sea $U_p(h)$ la longitud del intervalo de velocidades interiores en que $|R(x)-p|\le h$. Para $h$ pequeño contiene los apoyos de $p,p\pm h$ y tiene extremos en un compacto interior. Afirmamos que hay $K\to\infty$ con
$$
               2^{2K}=T^{1+o(1)},\qquad
               U_p(2^{-K-1})\ge T^{-o(1)} .
 \tag{1039}
$$
En efecto escribamos $V=\operatorname{Var} W_T(p;0)$, $c\in\partial v(p)$ cualquiera y $Z$ el mayor desvío $|i+cT|$ de un origen ganador hacia cero. Por (981) con orden dos y $A=C\ell(T)^{3/2}$ a esta edad por (507), y comparando los dos precios como en (982), se tiene
$$
 \begin{aligned}
 V&\le C\ell(T)^3\big(1+\ell(T)^3+\|Z\|_2\big),\\
 \|Z\|_2&\le C\big(\sqrt{T\ell(T)}/h+TU_p(h)\big).
 \end{aligned}
$$

La segunda usa (9) y que cada secante a ambos lados de $p$ difiere de $c$ en a lo sumo $U_p(h)$. La primera sólo precisa la comparación de certificados de (980), sin control del sesgo a escala mejorada. Escogemos $h=2^{-K-1}$ entre $\sqrt T\ell(T)^5/V$ y el doble. Así $h=T^{-1/2+o(1)}$ por la hipótesis y (8). Las contribuciones a la cota de $V$ que no contienen el ancho son $o(V)$ y se deduce (1039).

## 5. Consecuencia para una familia de precios

Sea $d$ el punto medio del intervalo de velocidades de (1039), $q=R(d)$ y $\beta_k=2^{-k}$ para $K/4\le k\le K$. Tenemos $|q-p|\le2^{-K-1}$. Si probamos a edad $s$ un desplazamiento $n$ entero más próximo a $ds$, hay un margen de acceso $\eta$ uniforme. Al cambiar $p$ a $q$, por Lipschitz de $v$,
$$
                     D_q(s,n)\ge D_p(s,n)-C\,2^{-K}s .
$$
Así en todo $T^\zeta\le s\le T^{1-\zeta}$ para $\zeta>0$ fijo pequeño, $D_q(s,n)\ge T^{-o(1)}\sqrt s$ por (1035) y (1039). Se puede restringir la semilla a cualquier recinto determinista manteniendo el piso cero, porque esto aumenta el defecto.

En particular, para cada $k$ elijamos $0<a_k\le1$ y alguna envolvente determinista $F_k(s)$ que domine a uno y al defecto de ese desplazamiento al precio $q$. Para $\Lambda>1$ fija,
$$
     F_k(s)\le\Lambda \beta_k a_k s
          \quad\Longrightarrow\quad
          s\ge 2^{2k-o(K)}
                       \qquad(K/4\le k\le K).
 \tag{1040}
$$
En efecto $s\ge2^k/\Lambda$ por la unidad. Si $s\le2^{2k-\epsilon K}$ en una subsucesión para $\epsilon>0$ fijo, queda en uno de los rangos de (1035) y el techo es $\le\Lambda 2^{-\epsilon K/2}\sqrt s$, imposible. La afirmación es uniforme en esos índices. Explica por qué en la ruta a la mejora de potencia se puede eliminar el insumo (524) y con él la regla auxiliar de pares.

