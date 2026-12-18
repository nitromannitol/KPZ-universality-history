# 062 · Presión negativa y causa de los déficits grandes en la vertical

14 de diciembre de 2026, versión 1. BD bilateral lateral en $\mathbb Z$, marcas independientes de tasa uno bajo la ley ordinaria, horizonte determinista. Usamos 001 v2 §1, 002 v2 §1, 010 v2 §1, 013 v2 §3 y 015 v2 §2. Desarrollamos la adenda A del dictamen de 060 con una separación de las dos semirrectas en la última marca. Los resultados son incondicionales para el modelo original.

## 1. Resultados para el plano y la semilla

Sean $v_0=v(0)$, $G_T$ la altura plana $B_T=h_0(T)$ o $H_{0,T}(0,0)$ desde una sola semilla de valor cero en el origen, con precio $-\infty$ en el resto de la entrada. En el último caso hay acceso por espera y coincide con $H^+$. Escribamos
$$
            \ell(T)=\log(2+T),\qquad
               E_T=T^{3/4}\ell(T)^{-1/4}.
$$
Para todo $T\ge2$ y todo $\lambda\ge0$,
$$
    0\le\log\mathbb E e^{-\lambda G_T}
            +T\min(\lambda v_0,1)\le C E_T .
 \tag{373}
$$
Para $0\le x\le v_0 T$ se cumple
$$
     \frac{e^{-x/v_0-1}}{1+T}
       \le\mathbb P\{G_T\le v_0T-x\}
       \le\exp\{-x/v_0+C E_T\}.
 \tag{374}
$$
Sea $R_T$ el tiempo desde la última marca de cero, igual a $T$ si no hubo ninguna. Para $z\ge0$,
$$
 \mathbb P\{|R_T-x/v_0|\ge z\mid G_T\le v_0T-x\}
                       \le C\exp\{C E_T-z/2\}.
 \tag{375}
$$
En particular si $x_T/E_T\to\infty$ y $x_T\le v_0T$, el logaritmo de la probabilidad de déficit dividido por $x_T$ converge a $-1/v_0$. Bajo ese condicionamiento $R_T/x_T\to1/v_0$ en probabilidad y en toda norma fija. La pendiente de la presión negativa cambia en $1/v_0$. El resultado no determina la tasa en desviaciones de tamaño comparable con la desviación estándar.

## 2. Premio en una semirrecta

Usamos sólo las columnas $1,2,\ldots$ y permitimos esperar sin cobrar en cero al inicio. Sea $Y(t)$ el premio máximo desde cero hasta uno en duración $t$, saltando a uno en alguna marca de uno y permaneciendo después en la semirrecta positiva. Se toma piso cero al leer si falla el acceso. Afirmamos que para $0\le p\le3/(4v_0)$
$$
        \log\mathbb E e^{-pY(t)}
                     \le-p t v_0+C(1+E_t)\qquad (t\ge0),
 \tag{376}
$$
con $E_0=0$. Basta probarlo a $t$ grande. Pongamos
$$
    s=(t\ell(t))^{1/2},\quad w=\lceil50s\rceil,\quad
    N=\left\lceil\frac{\sqrt s}{\ell(s)}\right\rceil,
    \quad i_j=1+w+j(2w+1)\quad(0\le j<N),\quad L=i_{N-1}.
$$
Los $N$ intervalos enteros de radio $w$ alrededor de $i_j$ son disjuntos y positivos. Sea $X$ el premio de una ruta óptima de duración $s$ de un centro al mismo centro, restringida a su intervalo. Por espera siempre hay acceso. Para el correspondiente premio irrestricto $Z$, por el cono de 001, $\mathbb P(X\ne Z)\le C e^{-d s}$, uniformemente en el centro. Por (84), $\mathbb E Z\ge s v_0-C\sqrt s$, pues la dirección cero pertenece a $\mathcal I$. Por (74) con $\epsilon=1/4$, ya que $p/N\le s^{-1/4}$ para $s$ grande,
$$
    \mathbb E e^{-pX/N}
       \le \exp\left(-\frac{p s v_0}N+\frac{C p\sqrt s}N
                        +\frac{C p^2 s}{N^2\ell(s)}\right)
                  + C e^{-d s}.
$$
El primer término es al menos $e^{-s/N}$, por lo que el último añade a lo sumo $C e^{-d s/2}$ al logaritmo para $s$ grande. Por $N\ge\sqrt s/\ell(s)$ resulta
$$
         N\log\mathbb E e^{-pX/N}\le -p s v_0+C\sqrt s .
 \tag{377}
$$

Desde cero avancemos hasta $L$ saltando en la primera marca de cada nueva columna. Llamemos $U$ al tiempo requerido. Cuando $U<t$ exploremos en $(U,t]$ desde el destino uno hacia atrás hasta incluir $L$. En este sentido cada salto al siguiente sitio usa la columna que se deja. Reservamos las marcas de llegada de la primera exploración y las de salida en la segunda sólo para los accesos. Si la duración $V$ requerida hacia atrás no cabe en la losa restante, prolongamos esa exploración en relojes auxiliares independientes. Si $U\ge t$ generamos $V$ en auxiliares. Así
$$
           S=U+V\quad\text{tiene ley }\operatorname{Gamma}(2L-1,1).
$$
En efecto $U$ suma $L$ exponenciales independientes de tasa uno y, por la propiedad fuerte de Markov en $U$, cuando queda duración positiva los procesos invertidos de esa duración son ordinarios condicionando en lo expuesto. Por tanto $V$ suma $L-1$ exponenciales de la misma tasa con independencia de $U$. En $S<t$, después de las dos paradas queda un intervalo central abierto de duración $t-S$ con relojes ordinarios condicionalmente en las dos exploraciones, por la misma propiedad aplicada en sentido inverso. Los relojes de cada columna conservan su identidad. Las dos exploraciones se hacen en sucesión, sin suponer de antemano que sus ámbitos sean disjuntos.

En el éxito todos los centros se alcanzan antes o en $U$ y desde todos se puede llegar al destino con las marcas finales, insertando las esperas necesarias. Así en cada franja caben $k=\lfloor (t-S)^+/s\rfloor$ circuitos consecutivos. La colección de los $Nk$ premios $X_{jh}$ es condicionalmente independiente, todos con ley de $X$, por disjunción de las regiones. En el fallo $k=0$ basta el piso cero. En ambos casos
$$
    Y(t)\ge \max_j\sum_{h=1}^k X_{jh}
                 \ge\frac1N\sum_{j,h}X_{jh}.
$$
Usamos (377) y después el momento de $S$ con exponente $p v_0\le3/4$. Como $t-ks\le S+s$ y $k\sqrt s\le t/\sqrt s$, queda
$$
 \begin{aligned}
   \mathbb E e^{-p Y(t)}
        &\le \exp(-p t v_0+C(s+t/\sqrt s))
                           (1-pv_0)^{-(2L-1)}\\
        &\le \exp(-p t v_0+C' E_t).
 \end{aligned}
$$
Se usó $s+t/\sqrt s+L=O(E_t)$. Esto prueba (376).

## 3. Última marca y presión

El tiempo $R_T$ tiene densidad $e^{-u}$ en $0<u<T$ y átomo $e^{-T}$ en $T$. Dado $R_T=u<T$, pongamos $t=T-u$. En la marca de cero a tiempo $t$ se puede entrar desde ambas semirrectas, con premio lateral cero. Al dejar fija la altura de cero en su valor inicial hasta salir de ella obtenemos
$$
      G_T\ge \max\{Y_+(t),Y_-(t)\}
                    \ge(Y_+(t)+Y_-(t))/2,
$$
donde las dos variables se construyen como en §2 con las dos orientaciones. Su ley condicional es de dos copias independientes. El piso cero en una llegada inaccesible está cubierto por la opción de permanecer en cero. Si $u=T$, el valor de $G_T$ es cero. Por (376), para $0\le\lambda\le3/(2v_0)$,
$$
      \mathbb E[e^{-\lambda G_T}\mid R_T=u]
                  \le \exp(-\lambda v_0 (T-u)+C E_T).
 \tag{378}
$$
Para $\lambda v_0\le1$ se integra usando $\mathbb E e^{R_T}=1+T$. Para $\lambda v_0>1$ se usa monotonía del momento en $\lambda$ y la cota en $1/v_0$. Esto prueba la cota superior de (373). La opuesta se obtiene con el suceso $R_T=T$ y con Jensen, pues la lectura de semilla está dominada por la del plano y ésta tiene media $\le v_0 T$ por 002 §1.

## 4. Condicionamiento

La segunda cota de (374) es Markov en (373) a $\lambda=1/v_0$. Para la primera, sea $b=v_0T-x$. Si $b>v_0$ fijemos $t=b/v_0-1$. Como $\mathbb E B_t\le v_0t$, la probabilidad de $B_t<b$ es al menos $v_0/b\ge1/T$. Silenciar la columna cero en $(t,T]$ cuesta $e^{-x/v_0-1}$ independientemente del prefijo. Para $0\le b\le v_0$ basta el silencio total. Esto da también la misma cota para desigualdad estricta si $b>0$.

Para $z>0$, la probabilidad de $R_T\ge x/v_0+z$ es a lo sumo $e^{-x/v_0-z}$. En el otro sentido, para $u\le x/v_0-z$, aplicamos Markov condicional en (378) con $\lambda=3/(2v_0)$. Multiplicando por la densidad y escribiendo $a=x/v_0$ se obtiene
$$
   \mathbb P\{G_T\le b,\ R_T\le a-z\}
     \le e^{-a+C E_T}\int_0^{(a-z)^+}e^{-(a-u)/2}\,du
     \le 2 e^{-a+C E_T-z/2}.
$$
No interviene el átomo en $T$. Dividiendo por el primer miembro de (374) se obtiene (375) después de absorber $1+T$, y para $z=0$ se usa la cota uno. En particular la norma condicional de orden $p$ de $R_T-x/v_0$ es a lo sumo $C_p E_T$ por integración, probando la última afirmación de §1.
