# 063 · Déficit lineal y presión negativa de las rectas

14 de diciembre de 2026, versión 1. BD lateral de adhesión bilateral en la recta, ley ordinaria de tasa uno. Usamos 001 v2 §1, 002 v2 §§1–4, 003b v2 §2, 010 v2 §1, 013 v2 §3, 015 v2 §2 y 062 v1 §§1–3. La idea de los dos intervalos para la presión parte de la adenda B del dictamen de 060. Damos un argumento uniforme en compactos de direcciones y sin hipótesis de contacto.

## 1. Desviación grande de una semilla

Pongamos $\ell(t)=\log(2+t)$ y $e(t)=t^{3/4}\ell(t)^{-1/4}$. Para la semilla en cero, de precio $-\infty$ en los demás sitios, con $c=n/T$ en un compacto $K\subset(-1,1)$, tenemos
$$
 \begin{aligned}
     \mathbb P\{H_{0,T}(0,n)<Tg(c)-x\}
        &\le C_K e^{-d_K x}
             \qquad (x_0(T)\le x\le C_0 T),\\
     x_0(T)&=C_K T^{3/4}\ell(T)^{1/4}.
 \end{aligned}
 \tag{379}
$$
Aquí $C_0$ es una constante fija y se permite dependencia en ella. La inaccesibilidad cuenta como fallo. Si $K\subset\mathcal I$, con $\mathcal I$ de 010, se puede tomar $x_0(T)=C_K e(T)$. Ambas cotas son para $T$ grande. Al leer con piso cero rigen para todo $x\ge x_0(T)$, tomando $C_0>v(0)$, pues más allá la probabilidad es cero.

Probaremos que para $z$ entre una constante grande por la escala indicada y $\epsilon T$, con $\epsilon$ fija pequeña, el premio es al menos $Tg(c)-C_1z$ salvo fallo $\le C e^{-d z}$. Se admite aumentar $C_1$ hasta que $C_1\epsilon\ge C_0$, lo que prueba (379) sustituyendo $z=x/C_1$. Sólo usaremos la mejora en $K\subset\mathcal I$ cuando $z\le T^{4/5}$. Definimos $D=\ell(T)$ en ese caso y $D=1$ en todos los demás, y elegimos
$$
           s=z^2 D/T,\qquad
           k=\lfloor b_0 z/s\rfloor ,
 \tag{380}
$$
con $b_0>0$ suficientemente pequeño y $\epsilon$ aún menor. Entonces $k\ge b_0 z/(2s)$ y $s\ge T^{1/2}$ a $T$ grande. En ambos rangos se cumple $s\le z$.

## 2. Corredores paralelos

Reservamos $z$ unidades de tiempo en cada extremo. En $[z,T-z]$ colocamos las $k$ rectas
$$
                    f_j(t)=ct+200 j s\qquad(1\le j\le k)
$$
con tubos de radio $60s$. En $z,T-z$ y en los cortes intermedios tomamos el entero más cercano al valor de la recta con desempate fijo. Como $k s\le b_0 z$ y $K$ tiene margen respecto de los frentes, $b_0$ pequeño garantiza que las conexiones terminales con $(0,0)$ y $(T,n)$ tienen desplazamientos de módulo $\le(1-d_0)z$. Se piden sin restricción espacial y con premio no negativo. El fallo de alguna conexión terminal cuesta $\le C k e^{-d z}\le C'e^{-d' z}$ por los accesos monótonos.

Dividimos la duración central en $m=\lfloor(T-2z)/s\rfloor$ tramos iguales de longitud $l\in[s,2s]$. En cada recta, los premios centrales de los tramos con extremos redondeados y restricción al tubo se miden en relojes disjuntos. La independencia se conserva también entre rectas. Para estimar la probabilidad de que falle una recta, comparemos en sus mismos relojes con los premios irrestrictos con piso al leer $F_i$, $1\le i\le m$. Si $d_i$ es el desplazamiento del tramo, $|d_i-cl|\le1$. En cada tramo hay acceso y algún óptimo irrestricto se mantiene en su tubo salvo fallo $\le C e^{-d s}$. En efecto el cono hacia atrás de radio $40s$ desde el destino contiene todas las listas salvo fallo exponencial, y desde el destino al eje en cualquier instante del tramo la distancia es $\le 2s+1$. Para el acceso basta (10). En el éxito los premios restringidos coinciden con los $F_i$ y se concatenan. La probabilidad de algún fallo en esta comparación de una recta es $\le C m e^{-d s}\le C' e^{-d' s}$. Las $F_i$ de esa recta son independientes por disjunción temporal. La comparación no requiere independencia espacial de los premios irrestrictos.

Sea $Z_i=l g(c)-F_i$. Con $D=1$ se usa (10) y el control Lipschitz de $g$ en un compacto ampliado, de modo que para $0\le a\le1$,
$$
                 \mathbb E e^{a Z_i}
                   \le C(1+s)^C e^{C a^2 s}.
 \tag{381}
$$
Para integrar la cola en (10), en el rango hasta $l$ se completa el cuadrado y hasta $v(0) l$ se usa la cota al nivel $l$ disminuyendo la constante del exponente cuadrático. El cambio de centro cuesta $O(1)$. Con $D=\ell(T)$ los $d_i/l$ permanecen en un compacto interior de $\mathcal I$. Usamos (74), (84) y $\ell(l)\ge c_1 \ell(T)$ para obtener
$$
                 \log\mathbb E e^{a Z_i}
                     \le C(a\sqrt s+a^2 s/D)
                              \qquad(0\le a\le l^{-1/8}).
 \tag{382}
$$
Tomamos $a=zD/T$. En el segundo rango $a\le T^{-1/5}\ell(T)\le l^{-1/8}$. Tenemos $az=s$, $m a^2s/D\le s$. Si $D=1$, $s^2\ge T\ell(T)$ a $T$ grande por la restricción sobre $z$ aun cuando $K\subset\mathcal I$ y $z>T^{4/5}$. Por tanto $m\log(2+s)\le C s$. Si $D=\ell(T)$ se tiene $z\sqrt s\ge T$ y $m a\sqrt s\le s$. Por Markov en ambos casos
$$
              \mathbb P\left\{\sum_{i=1}^m Z_i>C_2 z\right\}
                                      \le e^{-s}
$$
para una constante fija $C_2$ grande.

Exigimos para una recta el acceso restringido y premio total restringido $\ge(T-2z)g(c)-C_2 z$. El fallo cuesta $\le C e^{-d s}$. Ahora sí multiplicamos las probabilidades de los fallos de las $k$ rectas, obteniendo $\le e^{-d' k s}\le e^{-d'' z}$. En el éxito de una recta y de las conexiones terminales se obtiene el premio requerido con $C_1\ge C_2+2v(0)$. Queda probado (379).

## 3. Dos intervalos exactos y una obstrucción por el frente

Por reflexión basta considerar $r\ge0$. Para todo $\lambda\ge0$ existe
$$
       \chi_r(\lambda)=
          -\lim_{T\to\infty}\frac1T
                     \log\mathbb E e^{-\lambda W_T(r;0)} .
$$
La función es creciente en sentido amplio y cóncava en $\lambda$. Para todo precio real no negativo,
$$
 \begin{aligned}
   \max\{\min(\lambda v_0,1),1-e^{-\lambda r}\}
      &\le\chi_r(\lambda)\\
      &\le\min\left\{1,\inf_{0\le q\le r}
                    (\lambda v(q)+1-e^{-\lambda(r-q)})\right\},
                       \qquad v_0=v(0).
 \end{aligned}
 \tag{383}
$$
En particular $\chi_r(\lambda)=1$ para $\lambda\ge1/v_0$. En todo compacto de $|r|<r_*$ hay además $\lambda_0>0$ uniforme tal que
$$
 \begin{aligned}
    \chi_r(\lambda)&=\lambda v(r)
                            &&(0\le\lambda\le\lambda_0),\\
    0\le\log\mathbb E e^{-\lambda W_T(r;0)}
                +\lambda T v(r)&\le C\lambda e(T)
                            &&(0\le\lambda\le\lambda_0,\ T\ge2).
 \end{aligned}
 \tag{384}
$$

En efecto, la elección de un origen óptimo de la última losa de 002 §1 acota el momento negativo de la duración total por el producto de los de las dos losas. El negativo del logaritmo es superaditivo, no negativo por la opción de esperar y a lo sumo $T$ por el silencio total de la columna cero. Dividir en bloques iguales más un resto da la existencia del límite como supremo. Monotonía y concavidad se conservan en el límite. La opción de semilla vertical con retorno a cero da la primera cota por debajo de (383) al usar (373). El extremo más lejano hacia la izquierda en la exploración hacia atrás tiene distancia $N_T$ de ley Poisson de media $T$, y $W_T(r;0)\ge rN_T$. Esto da la otra cota inferior.

Para $0\le q\le r$ se tiene $W_T(r;0)\le W_T(q;0)+(r-q)N_T$. Los dos sumandos son funciones crecientes de las marcas por inclusión de listas, de modo que
$$
   \mathbb E e^{-\lambda W_T(r;0)}
      \ge \mathbb E e^{-\lambda W_T(q;0)}
                        \mathbb E e^{-\lambda(r-q)N_T}.
$$
Justificamos la correlación de las dos funciones decrecientes. En caja finita se particiona el tiempo en intervalos diádicos y se reemplaza cada columna e intervalo por su indicador de presencia, poniendo una marca en tiempo fijo en caso afirmativo y desempatando por sitio. Para un indicador, la covarianza de dos funciones decrecientes es el producto de sus dos diferencias por la varianza del indicador. La inducción sobre los indicadores independientes por condicionamiento conserva el signo. A malla fina casi seguramente se conserva el orden exacto de todas las marcas de la caja y se pasa por acotación de ambas funciones por uno. Al ampliar la caja los conos de 001 dan el mismo paso al límite. Así $\chi_r\le\chi_q+1-e^{-\lambda(r-q)}$. Jensen da $\chi_q\le\lambda v(q)$ y queda (383).

Para (384) elijamos $c\in\partial v(r)$ y $n$ el entero más próximo a $cT$. Las direcciones posibles están en un compacto de $\mathcal I$ con margen por la continuidad de $R=-g'$ y la definición de $r_*$. El precio de la recta domina en acceso al premio de semilla más $rn$. La distancia entre $Tg(n/T)+rn$ y $Tv(r)$ es acotada uniformemente por el redondeo. Por (379) existe $d>0$ uniforme tal que, con $X=Tv(r)-W_T(r;0)$,
$$
             \mathbb P\{X>x\}\le C e^{-d x}
                                \qquad(x\ge C'e(T)).
$$
Basta $x\le Tv(r)$ y para el resto se dispone de la cota trivial en las duraciones acotadas, aumentando $C'$. Integrando $1+\int_0^\infty \lambda e^{\lambda x}\mathbb P(X>x)\,dx$ en los dos rangos obtenemos a lo sumo $e^{\lambda C'e(T)}+C''\lambda$ para $0\le\lambda\le d/2$. Jensen da la otra desigualdad y se concluye.

## 4. Ralentizar el frente puede costar menos que silenciar el destino

Para $r\ge0$ y $0\le a\le1$ definimos
$$
        f_r(a)=\inf_{0\le q\le r}\{v(q)+(r-q)a\}
                  =\max_{0\le d\le a}\{g(d)+rd\}.
$$
La desigualdad de derecha a izquierda vale por el soporte a cada precio $q$. Si alguna dirección de soporte de $r$ está en $[0,a]$, basta $q=r$. En otro caso $a$ está antes del conjunto de apoyo de $r$ y el precio $R(a)$ pertenece a $[0,r]$, lo que da igualdad usando $d=a$. Para $a=1$ siempre ocurre el primer caso.

Pongamos $I(a)=1-a+a\log a$ con $I(0)=1$. Para $0\le b<1$ y $w>(1-b)f_r(a)$,
$$
      \liminf_{T\to\infty}\frac1T
        \log\mathbb P\{W_T(r;0)\le w T\}
                       \ge-b-(1-b)I(a).
 \tag{385}
$$
En efecto en duración $t=(1-b)T$ exigimos $N_t\le at$ y $W_t(q;0)\le(v(q)+\epsilon)t$ para un minimizador $q$, con $\epsilon>0$ pequeño. Por la correlación demostrada en §3, la probabilidad es al menos el producto de ambas, usando allí los indicadores decrecientes. La segunda probabilidad tiende a uno por (9). La primera es al menos la probabilidad del entero $\lfloor at\rfloor$, de logaritmo $-t I(a)+o(t)$ por la fórmula de Poisson y la suma de logaritmos de los enteros. La comparación de §3 y el silencio independiente de cero en las últimas $bT$ unidades dan (385).

La cota superior de (383) equivale a
$$
          \min\{1,\inf_{0\le a\le1}( I(a)+\lambda f_r(a))\}
$$
porque el mínimo de $I(a)+\lambda(r-q)a$ se alcanza en $e^{-\lambda(r-q)}$. En particular para $r>\mathrm e v_0$, tomando $q=0$ y $\lambda=1/v(r)$ en (383),
$$
   \chi_r(1/v(r))\le v_0/v(r)+1-e^{-r/v(r)}<1 .
 \tag{386}
$$
La fórmula vertical con la velocidad reemplazada por $v(r)$ falla para todas esas rectas. Queda abierta la igualdad general en la cota superior de (383).
