# 065 · Presión negativa exacta a toda pendiente

14 de diciembre de 2026, versión 1. BD lateral bilateral de tasa uno en $\mathbb Z$, dato afín $h_i(0)=-ri$, lectura $W_T(r;0)$ en la ley ordinaria. Usamos 001 v2 §1, 002 v2 §§1–4, 010 v2 §1, 013 v2 §3, 015 v2 §2, 062 v1 y 063 v1 §§2–4. Desarrollamos la propuesta de desplazamiento común del dictamen de 063. Para iniciar los caminos utilizamos el lado que da antes todos los accesos. La aproximación por tiempo menor de (11) permite incluir las pendientes cuyo apoyo puede ser un frente.

## 1. Fórmula

Por reflexión escribimos $r\ge0$. Sean $v_0=v(0)$, $I(a)=1-a+a\log a$ para $a\in(0,1]$, $I(0)=1$ y $f_r(a)=\max_{0\le d\le a}\{g(d)+rd\}$. Para todo $\lambda\ge0$,
$$
 \begin{aligned}
     \chi_r(\lambda)&=\min\left\{1,\min_{0\le a\le1}
                                  (I(a)+\lambda f_r(a))\right\}\\
                  &=\min\left\{1,\min_{0\le q\le r}
                         \left(\lambda v(q)+1-e^{-\lambda(r-q)}\right)\right\}.
 \end{aligned}
 \tag{394}
$$
Con $\chi_r$ la presión de 063 §3, para $T\ge2$ uniformemente en $\lambda\ge0$ y en compactos de precios reales,
$$
  0\le\log\mathbb E e^{-\lambda W_T(r;0)}+T\chi_r(\lambda)
                \le C T^{5/6}.
 \tag{395}
$$
Si el compacto está en el interior $|r|<r_*$ se puede reemplazar el exponente por $3/4$. En el caso del plano ya se tiene (373).

Sea $b$ el segundo miembro de la primera igualdad de (394). En (383)–(385) se demostró que las dos expresiones son iguales entre sí y que $\chi_r\le b$. Por la expresión como supremo sobre tiempos, el lado izquierdo de (395) es no negativo. Para $\lambda\ge1/v_0$ se conoce la igualdad en (394) por (383) y se tiene (395) por la opción de semilla vertical y (373). Nos queda controlar el momento para $0\le\lambda\le1/v_0$, con $b$ en lugar de $\chi_r$ a la izquierda. El paso al límite dará la igualdad.

## 2. Premios dentro de un intervalo de columnas

Fijemos una duración entera grande $L$ y escribamos
$$
       (k,B)=
       \begin{cases}
          (\lceil\sqrt L\rceil,\sqrt L)
                                  &\text{en el caso interior},\\
          (\lceil L^{2/3}\rceil,L^{2/3})
                                  &\text{en el caso general}.
       \end{cases}
$$
Para $0\le m\le L$ entero elegiremos $0\le n_m\le m$ entero. Sea $F_n$ el premio de semilla de $-n$ a cero en duración $L$, restringido a $[-40L,40L]$, con piso cero al leer. Con $p=\lambda/k$ afirmamos que siempre se puede lograr
$$
       \mathbb E e^{-p F_{n_m}}
          \le\exp\{-p(L f_r(m/L)-r n_m)+C B/k\}.
 \tag{396}
$$
El cono hacia atrás de 001 contiene todas las listas en el intervalo salvo fallo $\le C e^{-d L}$.

En el caso interior, para $a=m/L$ hay un maximizador $d$ de $f_r(a)$ en un compacto de direcciones contenido en $\mathcal I$ y con margen uniforme. En efecto puede tomarse el menor entre $a$ y un apoyo no negativo de $r$, por concavidad. Las pendientes cubiertas entre cero y dicho apoyo están entre cero y $r$. Tomamos $n_m=\lfloor Ld\rfloor$. La diferencia entre $L g(n_m/L)+r n_m$ y $L f_r(a)$ es acotada. Por (74) y (84) el momento sin la restricción espacial satisface (396) con un coste de exponente
$$
                 C(p+p\sqrt L+p^2 L/\ell(L))\le C' B/k.
$$
Aquí $p\le L^{-1/4}$ a $L$ grande. El error de restricción se absorbe aumentando la constante, pues se suma a lo sumo $C e^{-d L}$ y el exponente negativo del mayorante tiene módulo $O(L/k)$.

Para cubrir el caso general, tomamos $u=A L^{1/3}$ en la prueba de (11), con $A$ fijo grande. Allí $u$ es el parámetro del fallo y $L$ nuestra duración. Sea
$$
     l=L-C_0 \sqrt{L(\log(\mathrm e+L)+u)}\ge L-C_A L^{2/3}.
$$
Tomamos $n_m=\lfloor l d\rfloor$ con cualquier maximizador de $f_r(a)$. Por (11) y el cono, salvo probabilidad $\le C e^{-A L^{1/3}}+C e^{-d_0 L}$, hay acceso en la región y
$$
       F_{n_m}+r n_m\ge l g(n_m/l)+r n_m
                        \ge l f_r(a)-r\ge L f_r(a)-C'_A B .
$$
La segunda desigualdad usa que $g$ es no creciente en $[0,1]$, de modo que sirve incluso en el extremo. En el fallo se usa $F_{n_m}\ge0$. Como $p L f_r(a)\le C L^{1/3}$ con constante fija en el compacto, elegir $A>C+1$ da (396). No se ha pedido una desviación gaussiana a dirección uno ni un control de la pendiente de $g$ en el frente.

## 3. Mover juntos los sitios de llegada

Consideremos una losa de duración $L$ y $k$ sitios finales $y_i$ sucesivos separados por $100L$. Para cada uno sea $N_i$ el alcance a la izquierda en la exploración retrospectiva, es decir, el máximo $n\ge0$ tal que hay acceso de $y_i-n$ a $y_i$. La construcción por primeros avances da ley Poisson de media $L$, y al esperar se tiene acceso para todos los enteros intermedios. Las variables truncadas $N_i\wedge L$ se miden en los relojes dentro del radio $L$ respectivo. Escribimos
$$
 \begin{aligned}
       M&=\min(L,\min_i N_i),\qquad n=n_M,\\
       Z&=rn+\frac1k\sum_{i=1}^k H(y_i-n,y_i).
 \end{aligned}
$$
Se toman premios irrestrictos en la losa. Todos son accesibles porque $n\le M$. Aunque $n$ se elige en el ambiente, los nuevos sitios $y_i-n$ conservan la separación anterior. Probaremos
$$
                          \mathbb E e^{-\lambda Z}\le e^{-b L+C B}.
 \tag{397}
$$

En el suceso $M=m<L$ se puede cobrar el coste de una sola restricción $N_h=m$. Desechamos el premio no negativo de ese índice $h$. Para $i\ne h$, $H(y_i-n_m,y_i)$ domina la copia $F_{i,n_m}$ de (396) porque se tiene acceso irrestricto en el suceso original. Tras la sustitución se puede retirar el resto de condiciones, incluidas las de acceso. Por independencia de las cajas de radio $40L$,
$$
 \begin{aligned}
  \mathbb E[{\bf1}_{\{M=m\}}e^{-\lambda Z}]
   &\le \sum_{h=1}^k e^{-\lambda r n_m}
            \mathbb P(N_h=m)\prod_{i\ne h}\mathbb E e^{-p F_{i,n_m}}\\
   &\le k\exp\{-L I(m/L)-\lambda L f_r(m/L)+C B\}.
 \end{aligned}
$$
En la última cota se usó Chernoff para la Poisson, incluido $m=0$, y que omitir una fila en (396) cuesta a lo sumo $C L/k\le C B$ en el exponente. En $M=L$ se toman las $k$ copias y se retiran las condiciones tras la sustitución, con $I(1)=0$. Sumando los $L+1$ términos se obtiene (397). Los premios irrestrictos no tenían por qué medirse en conjuntos disjuntos.

## 4. Preparación desde el destino único

Extendemos la exploración hacia atrás desde cero con relojes auxiliares antes del tiempo inicial si hace falta. Para disponer de $k$ sitios en un lado basta el alcance
$$
                         D=(k-1)100L.
$$
La primera espera retrospectiva en cero es $X$ exponencial de tasa uno. En esa marca se abren ambos lados. Desde entonces las duraciones requeridas para alcanzar $D$ en cada lado se obtienen usando las columnas $1,\ldots,D-1$ y $-1,\ldots,-(D-1)$, respectivamente. Por tanto cuando $D\ge2$ la parada para tener todos los sitios en el primer lado que lo logra es
$$
                S=X+\min(Y_+,Y_-),
$$
con $Y_+,Y_-$ independientes de ley $\operatorname{Gamma}(D-1,1)$, independientes de $X$. La elección del lado no modifica la ley de los relojes aún más antiguos. Por $\min(Y_+,Y_-)\le(Y_++Y_-)/2$,
$$
                  \mathbb E e^{S\wedge T}\le(1+T) 4^{D-1}.
 \tag{398}
$$

En el éxito $S<T$ elegimos en ese lado los $k$ sitios empezando en cero, separados por $100L$. Todos conectan con el destino por la exploración realizada. Los últimos segmentos tienen premio no negativo y su desplazamiento en módulo no supera $D$. En la duración restante se realizan $J=\lfloor(T-S)^+/L\rfloor$ pasos de §3 hacia atrás, con los mismos $k$ sitios trasladados en cada etapa, y se espera en la duración sobrante. Al cortar se reserva la marca de la parada para las conexiones preparatorias. Por Markov fuerte en $S$ y por independencia de los incrementos de Poisson, (397) se aplica condicionalmente en lo expuesto hasta el inicio de cada paso. Los sitios están determinados por las losas ya expuestas. Esta propiedad se puede comprobar primero para todas las colecciones finitas de columnas de los incrementos restantes, caracterizando así la ley de los relojes a la izquierda del corte.

El máximo de los premios afines de las $k$ rutas domina su promedio, que está acotado por abajo por $\sum_{j=1}^J Z_j-rD$. La misma cota vale en fallo $S\ge T$ por la espera con $J=0$. En consecuencia usando (397), $L J\ge T-S\wedge T-L$ y (398),
$$
 \begin{aligned}
   \mathbb E e^{-\lambda W_T(r;0)}
        &\le e^{\lambda rD}\mathbb E e^{-bLJ+C B J}\\
        &\le\exp\{-bT+C'(D+L+T B/L+\ell(T))\}.
 \end{aligned}
$$
Aquí $T-S\wedge T$ significa $T-\min(S,T)$. Tomando $L=\lfloor\sqrt T\rfloor$ a $T$ grande se tienen los dos errores de (395). En tiempos acotados se usa que la lectura es no negativa y $b\le1$. Esto prueba (394) y (395).

