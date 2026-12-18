# Persistencia de tres perfiles y probabilidades de Gibbs

**Resultado parcial bajo (CU).** En la ley ordinaria de las tres rectas de [objetivo](objetivo.md) §70, el criterio de potencia se puede escribir con una sola probabilidad de igualdad entre dos máximos y un tercer máximo. También admite la coincidencia de dos sitios sorteados independientemente, a temperatura positiva fija, con pesos proporcionales a la exponencial de los puntajes. La comparación no pierde exponentes. El precio de admitir rivales cercanos o sumarlos a la normalización es una constante uniforme en el tamaño de la lista. La cota final para la potencia tres sigue abierta.

## 1. Momentos del número de candidatos vistos desde un ganador

Tomamos $I\subset\mathbb Z$ finito no vacío, una lista real determinista $(g_i:i\in I)$ y un perfil reflejado ordinario $a$ de pendiente $s$ en un compacto interior. Escribimos $x_i=a_{i+1}-a_i$. Admitimos las dos convenciones $b_i=a_i$ o $b_i=\max(a_i,a_{i+1})$. En toda la lista se usa la misma. Sea
$$
    S_i=g_i+b_i,\quad M=\max_{i\in I} S_i,\quad
    C_i(z)=\{M-S_i\le z\},\quad
    N_z=\sum_{i\in I}\mathbf1_{C_i(z)},\quad
    W_z=\sum_{i\in I}w_i\mathbf1_{C_i(z)}.
$$
Elegimos un ganador medible $J$ a partir de los puntajes. Los pesos positivos satisfacen (PesoEspacial) de [coincidencia espacial](coincidencia_espacial.md) §1, es decir,
$$
       \sum_{i\in I:\,|i-k|\le u} w_i\le C_w(1+u)^m w_k
                      \qquad(k\in I,\quad u\ge0),\qquad m\ge1.
$$
Para todo entero $r\ge1$ existe $d_r<\infty$ tal que
$$
    \boxed{\displaystyle
       \mathbb E_a[W_z N_z^{r-1}]
                    \le C_r(1+z)^{d_r}\,\mathbb E_a w_J
                   \qquad(z\ge0).}
    \tag{CandidatosConPeso}
$$
Las constantes pueden depender de $r,m,C_w$, del compacto y de la potencia previa $p_0>2$ de [G] (Pol) en una ampliación. No dependen de $I,g$ ni de los pesos por otra vía. La ley del reflejado no se condiciona en un máximo. En particular para $w_i=1$ se controlan los momentos ordinarios de $N_z$.

En la prueba ponemos $\xi_0=(p_0+1)/(2p_0)$, $\gamma_0=(p_0+1)/(p_0-1)$, $\xi_0<\alpha<1$, $\kappa>2/(1-\alpha)$. Sirven $d_1>\max(2m\gamma_0,m\alpha\kappa)$ y, para $r\ge2$, $d_r>\kappa(1+3d_{r-1})$.

### 1.1. Fallos relativos a una lista de candidatos

Para la lista fija y $d=d_r$ escribimos
$$
  A=\sup_{z\ge0}\frac{\mathbb E_a[W_zN_z^{r-1}]}{(1+z)^d},\qquad
  H_{\mathbf i}(z)=\bigcap_{\nu=1}^r C_{i_\nu}(z)
                     \quad(\mathbf i\in I^r).
$$
El número $A$ es finito, aunque todavía puede depender de la lista. Para todo evento $E_{\mathbf i}$ definido usando sólo los últimos $L\ge1$ tiempos de relojes de la evolución reflejada y un auxiliar independiente, con probabilidad $\le\delta$ para cada tupla, vale
$$
 \mathbb E\sum_{\mathbf i} w_{i_1}\mathbf1_{H_{\mathbf i}(z)}
                  \mathbf1_{E_{\mathbf i}}
      \le C_r\sqrt\delta\, (1+L)^{d+2}(1+z)^d A .
 \tag{RecienteTupla}
$$
No se exige que los eventos de distintas tuplas sean independientes.

Verificamos la extensión de (RecientePonderado) de la referencia. Fijamos $q>d+2$ y sustituimos en un primer paso $A$ por
$$
 B=\sup_{z\ge0,\ f:I^r\to\mathbb Z}
 \frac{\mathbb E\sum_{\mathbf i}w_{i_1}
               \mathbf1_{H_{\mathbf i}(z)} (1+|x_{f(\mathbf i)}|)^q}{(1+z)^d}.
$$
Es finito por los momentos locales y la finitud de la lista, y $A\le B$. La probabilidad de que el mayor número de marcas cobrables hacia las $r$ filas de la tupla o sus vecinas exceda $u\ge16L$ es $\le C_r e^{-cu}$ por la cuenta de palabras de [premio espacial](premio_espacial.md) §1. En la clase donde ese número es a lo sumo $u$, cada fila final $i_\nu$ usa orígenes entre $i_\nu$ e $i_\nu+u+1$. Al conservar el ancla de las alturas, $M$ no decrece. Se deduce que $H_{\mathbf i}(z)$ exige, en el corte de entrada, $H_{\mathbf i}(z+u+(u+1)Y_{\mathbf i})$, donde
$$
             Y_{\mathbf i}=\max_{\nu\le r,\ 0\le j\le u}
                                    |x_{i_\nu+j}(-L)|.
$$
Para $Y_{\mathbf i}\le1$ usamos $A$ al déficit aumentado. Si $2^{l-1}<Y_{\mathbf i}\le 2^l$, $l\ge1$, pagamos en la suma a lo sumo
$$
 r(u+1)2^{-q(l-1)} (1+z+u+(u+1)2^l)^d B,
$$
usando sucesivamente las funciones $f(\mathbf i)=i_\nu+j$. La suma de estas cotas iniciales cuesta $\le C_r (1+u)^{d+1}(1+z)^d B$. Es independiente del cálculo de los eventos recientes para cada tupla por separado. Las clases de $u$ son la inicial con cota $\lceil 16L\rceil$ y las que duplican la anterior. Se multiplica por $\delta$ en la inicial y por $C_r\sqrt\delta e^{-c'u}$ en cada clase siguiente.

Para recuperar $A$, si $|x_{f(\mathbf i)}|>y$ con $y$ grande, usamos los testigos recientes de [premio espacial](premio_espacial.md) §1.1. Son un número acotado por nivel $l$ y duran a lo sumo $C L_0^{l+1}y$, con probabilidad $\le C(1+L_0^l y)^2 e^{-c y2^l}$. Su aplicación en la desigualdad recién obtenida da
$$
 \mathbb E\sum_{\mathbf i} w_{i_1}\mathbf1_{H_{\mathbf i}(z)}
               \mathbf1_{\{|x_{f(\mathbf i)}|>y\}}
            \le C_r e^{-c'y}(1+z)^d B .
$$
Al integrar desde un umbral suficientemente grande se absorbe $B/2$ en la definición de $B$, y hasta ese umbral basta un múltiplo de $A$. Así $B\le C_r A$ y vale (RecienteTupla). El mismo argumento de los testigos en un corte anterior da, para $t\ge0$,
$$
 \mathbb E\sum_{\mathbf i} w_{i_1}\mathbf1_{H_{\mathbf i}(z)}
               \mathbf1_{\{|x_{f(\mathbf i)}(-t)|>y\}}
            \le C_r(1+t)^{d+2}e^{-c'y}(1+z)^d A .
 \tag{GradienteTupla}
$$
En efecto al aplicar (RecienteTupla) a cada testigo se añade $t$ a la longitud de la losa.

El evento $F_j(T)$ excluye que todos los óptimos desde $-T$ hacia $j$ o $j+1$ permanezcan dentro de $|x-j-v'(s)u|\le D T^\alpha$ en cada edad $u\in[0,T]$. Se elige $D$ como en (TuboPonderado) de [coincidencia espacial](coincidencia_espacial.md) §1.1. Con $j=i_r$,
$$
 \mathbb E\sum_{\mathbf i} w_{i_1}\mathbf1_{H_{\mathbf i}(z)}
                    \mathbf1_{F_j(T)}
       \le C_{r,b}T^{-b}(1+z)^d A
       \quad(b>0).
 \tag{TuboTupla}
$$
La misma cobertura por pruebas de [premio espacial](premio_espacial.md) §2 se aplica ahora con (RecienteTupla). Sus costos son polinomios de $T$ por $e^{-cT^{1-\beta_0(1-\alpha)}}$ en la losa, $\beta_0=2p_0/(p_0-1)$, y polinomios de $T,L_0^l$ por $e^{-c2^l T^{1-\beta_0(1-\alpha)}}$ en los testigos de la entrada a nivel $l$. El exponente de $T$ en la exponencial es positivo y la suma vence cualquier potencia, también después de tomar las raíces y añadir los factores de duración.

### 1.2. Elevar un candidato y conservar los restantes

Para $r=1$ se usa (PremioPonderado) de la referencia. En la versión $b=a$ se escoge sólo la fila $i$ y su óptimo al elevar el candidato en §1.2 de esa prueba. El control de un fallo de los tubos se mantiene pidiendo ambos extremos y el resto es idéntico.

Tomemos $r\ge2$ suponiendo (CandidatosConPeso) para $r-1$. Elegimos
$$
    T=\lceil T_*(1+z)^\kappa\rceil,\qquad
    \lambda=8(1+z)/T
$$
con $T_*$ grande por fijar. Para cada tupla añadimos un proceso de Poisson independiente de tasa $\lambda$ en el tubo de $j=i_r$, separadamente para cada ensayo. Aumentamos $D$ de antemano si hace falta para incluir ambas filas en su corte final. El volumen $V_j$ del tubo es $O(T^{1+\alpha})$, $\lambda^2 V_j\le C T^{-\chi}$ con $\chi=1-\alpha-2/\kappa>0$. La densidad del ambiente aumentado respecto del original es $Z_j=e^{-\lambda V_j}(1+\lambda)^{P_j}$ con $P_j$ el conteo original del tubo. Como en (DensidadPremio) de [premio espacial](premio_espacial.md),
$$
                 \mathbb P(Z_j>2)\le C e^{-c T^\chi},
             \qquad \mathbb E Z_j^a\le C_a\quad(a\ge1).
 \tag{DensidadTupla}
$$

En $H_{\mathbf i}(z)$ fuera de $F_j(T)$ elegimos el extremo que da $b_j$ y un óptimo original hacia él. El número de puntos nuevos en su trayectoria ocupada tiene ley de Poisson de media $8(1+z)$ a datos originales fijos. Las marcas son cobrables allí. Con probabilidad condicional al menos $1/2$ el máximo sube estrictamente. Por ello todo óptimo nuevo hacia el extremo ganador debe tocar el tubo.

También podemos exigir las tres condiciones siguientes. La suma ponderada del costo de sus fallos sobre $H_{\mathbf i}(z)$ es $O_{r,b}(T^{-b})(1+z)^d A$ para cualquier $b>0$.
   
1. Todo camino del ambiente aumentado que toque el tubo termina a tiempo cero en una fila a distancia a lo sumo $C_0T-1$ de $j$.
2. Hacia cualquier fila a distancia a lo sumo $C_0T+1$ de $j$ se pueden cobrar a lo sumo $C_1 T$ marcas en la losa aumentada desde $-T$.
3. Para todas las filas a distancia a lo sumo $(C_0+C_1+3)T$ de $j$ se tiene $|x_i(-T)|\le T$.

En efecto, la losa aumentada está dominada por una de tasa dos. Para el primer fallo se puede comenzar al principio de la losa en cada una de las $O(T)$ filas que cubren el tubo, permanecer hasta el instante de visita y usar el cono de Poisson para el avance posterior. Tomamos $C_0$ grande. Para el segundo se usa la cuenta de palabras en cada extremo, con $C_1$ grande. Estos fallos de probabilidad exponencial usan sólo la losa y los auxiliares de la adición, y se aplica (RecienteTupla). Para el tercero se aplica (GradienteTupla) y unión sobre $O(T)$ desplazamientos.

En los éxitos exigidos, el ganador nuevo $k$ cumple $|k-j|\le C_0T$ y el nuevo máximo está a lo sumo $C_2 T^2$ sobre el original. Para esto el extremo que realiza $b_k$ usa en la losa a lo sumo $C_1T$ marcas y un origen que dista a lo sumo $C_1T$ de ese extremo. El candidato de $k$ en el máximo antiguo valía al menos $g_k$ más la altura en ese extremo al tiempo $-T$. La tercera condición y la suma de gradientes dan la cota, que no requiere acotar ningún $g_k$. Por monotonía las otras alturas no han bajado. Por tanto los candidatos iniciales pasan a estar todos a déficit a lo sumo
$$
                       z'=z+C_2T^3
$$
en la lista nueva. Se usó aquí una potencia mayor para simplificar las elecciones.

### 1.3. Cobro en el ganador nuevo

Olvidamos todos los requisitos originales tras conservar los eventos recién obtenidos en el ambiente aumentado. Si $\mathbf i'=(i_1,\ldots,i_{r-1})$, la comparación de probabilidades por la densidad da
$$
 \tfrac12\mathbb E[W_z N_z^{r-1}]
   \le C_{r,b}T^{-b}(1+z)^d A+
        \mathbb E\sum_{\mathbf i\in I^r} w_{i_1}
               Z_{i_r}\mathbf1_{H_{\mathbf i'}(z')}
                          \mathbf1_{\{|J-i_r|\le C_0 T\}} .
$$
Para $Z_{i_r}\le2$ el último término cuesta a lo sumo
$$
         C T\mathbb E[W_{z'}N_{z'}^{r-2}]
                 \le C_r T^{1+3d_{r-1}}\mathbb E w_J
$$
por la inducción. Para $Z_{i_r}>2$ sumamos en $h=i_r-J$ con $|h|\le C_0T$, y en las tuplas $\mathbf j=(\mathbf i',k)$ donde $k=J$. El evento del sumando exige $H_{\mathbf j}(z')$. Para $x\ge2$ se aplica (RecienteTupla) a $Z_{k+h}>x$ descartando la exigencia de ser el ganador y con la tupla $\mathbf j$ de candidatos. Se paga
$$
        C_r(1+T)^{d+2}(1+z')^d A
                 \min\{C e^{-cT^\chi},C_a x^{-a}\}^{1/2}.
$$
Se integra en $x$ incluyendo el término de borde en dos, usando la media geométrica y $a>4$. Tras sumar en $h$ el costo es $O_{r,b}(T^{-b})A$ a orden arbitrario. Dividiendo por $(1+z)^d$ resulta
$$
 A\le C_r(1+T_*)^{1+3d_{r-1}}\mathbb E w_J
                          +C_{r,b} T_*^{-b} A .
$$
Se fija $T_*$ grande y queda probado (CandidatosConPeso).

## 2. Temperatura positiva

A $u>0$ fijo definimos
$$
               Z_u=\sum_{j\in I} e^{-u(M-S_j)},\qquad
               G_j=\frac{e^{uS_j}}{\sum_{k\in I}e^{uS_k}}.
$$
Se tiene $1\le Z_u$ y, para todo $q\ge1$ fijo,
$$
       \mathbb E_a[W_z Z_u^q]\le C_{q,u}(1+z)^{d_{\lceil q\rceil+1}}
                                   \mathbb E_a w_J.
 \tag{Normalizacion}
$$
En efecto $Z_u\le\sum_{l\ge0} e^{-ul}N_{l+1}$. Elevamos al entero $\lceil q\rceil$, usamos Jensen con la normalización de la serie geométrica y aplicamos (CandidatosConPeso) al déficit $z+l+1$.

Para todo $b>0$ fijo,
$$
   \boxed{\displaystyle
      c_{u,b}\mathbb E_a w_J\le
      \mathbb E_a\sum_{j\in I} w_j G_j^b
             \le C_{u,b}\mathbb E_a w_J.}
 \tag{GibbsConPeso}
$$
Para el segundo lado basta $G_j^b\le e^{-ub(M-S_j)}$ y (CandidatosConPeso) a $r=1$. Para el primero conservamos el sumando con $j=J$, que vale $w_J Z_u^{-b}$. Por (Normalizacion) con $z=0$, en la ley sesgada por $w_J$ la variable $Z_u$ tiene primera media uniformemente acotada. Usamos Jensen para $x^{-b}$. Todas las constantes anteriores pueden tomarse uniformes en compactos interiores de $(0,\infty)$ para $u,b$. No se afirma uniformidad en el extremo de temperatura infinita.

## 3. La diferencia de tres máximos

Sean $h,h^1,h^2$ tres perfiles de equilibrio ordinario independientes a pendiente $s$ como en [objetivo](objetivo.md) §70. Usamos $S_j^a=h_j+h^a_{-j}$ para $a=1,2$ y la ventana $I_n=[-2n,2n]\cap\mathbb Z$. Ponemos
$$
 \begin{aligned}
   M_n^a&=\max_{j\in I_n} S_j^a,\qquad
   D_n=M_n^1+M_n^2-\max_{|j|\le n}(S_j^1+S_j^2),\\
   G_j^a&=\frac{e^{u S_j^a}}{\sum_{k\in I_n} e^{u S_k^a}}
                    \qquad(j\in I_n).
 \end{aligned}
$$
Así $D_n$ es no negativo y entero. Es cero si y sólo si hay un sitio interior que gana ambas competencias, permitiendo empates. En las dos leyes de Gibbs, las máscaras son independientes condicionalmente en $h$. El corte interior es parte de la definición.

**Teorema.** Bajo (CU), para $2<p\le3$, $\gamma=(p+1)/(p-1)$, cada cota por separado equivale a la potencia $p$, con la uniformidad local en las pendientes de §70. Se toma $u,b>0$ fijo arbitrario.
$$
 \boxed{\begin{aligned}
       \mathbb P(D_n=0)&\le C n^{1-3/\gamma},\\
       \mathbb E e^{-uD_n}&\le C_u n^{1-3/\gamma},\\
       \mathbb E\sum_{|j|\le n} (G_j^1 G_j^2)^b
                                  &\le C_{u,b} n^{1-3/\gamma}.
 \end{aligned}}
 \tag{IgualdadInterior}
$$
La tercera expresión con $b=1$ es la probabilidad de coincidencia en el interior al sortear dos sitios independientemente dados los puntajes. Para $b=1/2$ es la contribución interior a la afinidad de Hellinger. La potencia tres corresponde a $n^{-1/2}$ para las tres cotas. Sigue abierta.

**Prueba.** Escribimos $e_n=\mathbb P(E_n)$ del criterio (DosSumas), con un ganador común en cero en la ventana de radio $n$. Si $P_j(z;h)$ es la probabilidad condicional en $h$ de que el candidato $j$ de la primera lista en $I_n$ esté a déficit a lo sumo $z$, y $\pi_j(h)$ la de que sea último ganador, tenemos
$$
 P_j(z;h)\le C (1+z)^{d_1}\sum_{k\in I_n}(1+|k-j|)^{-2}\pi_k(h)
$$
por §1, $w_i=(1+|i-j|)^{-2}$. La misma cota sin $(1+z)^{d_1}$ vale para $\mathbb E[(G_j^1)^b\mid h]$ por (GibbsConPeso), con constante según $u,b$. Si $|k|\le 3n/2$, por estrechamiento y traslación $\mathbb E_h \pi_k^2\le e_{\lfloor n/2\rfloor}$ para $n\ge2$. Para $|j|\le n$, los demás sumandos cuestan $O(n^{-2})$ por la suma uno de $\pi$. Aplicando la desigualdad triangular en segunda norma, sumando los cuadrados y usando independencia condicional de las máscaras,
$$
 \begin{aligned}
   \mathbb P(D_n\le z)&\le\sum_{|j|\le n}\mathbb E_h[P_j(z;h)^2]
      \le C(1+z)^{2d_1}\big(n e_{\lfloor n/2\rfloor}+n^{-3}\big),\\
   \mathbb E\sum_{|j|\le n}(G_j^1G_j^2)^b
      &\le C_{u,b}\big(n e_{\lfloor n/2\rfloor}+n^{-3}\big).
 \end{aligned}
 \tag{SuperiorInterior}
$$
En la primera línea, $D_n\le z$ exige un sitio central a déficit a lo sumo $z$ en ambas listas. Integrando contra $u e^{-u z}$ y usando (DosSumas), resultan las tres cotas de (IgualdadInterior).

Para el regreso, tomamos ahora $|j|\le n/2$. El evento simple de que $j$ gane en $I_n$ incluye el evento de que gane en la ventana de radio $3n$ centrada en $j$. Por tanto $\mathbb E_h[P_j(0;h)^2]\ge e_{3n}$. A su vez
$$
 \begin{aligned}
       P_j(0;h)
         &\le C\sum_k (1+|k-j|)^{-2}\pi_k(h),\\
       P_j(0;h)
         &\le C_{u,b}\sum_k (1+|k-j|)^{-2}
                         \mathbb E[(G_k^1)^b\mid h],
 \end{aligned}
$$
por (CandidatosConPeso) y la cota inferior de (GibbsConPeso) con esos mismos pesos. En ambas líneas los términos con $|k|>n$ cuestan en total $O_{u,b}(n^{-2})$. En la segunda se usa además la cota superior de (GibbsConPeso) con pesos constantes. Al elevar al cuadrado y sumar en $|j|\le n/2$ se usa la norma uno del núcleo de convolución, obteniendo
$$
 \begin{aligned}
    n e_{3n}
       &\le C\left(n^{-3}+\sum_{|k|\le n}\mathbb E_h\pi_k^2\right)
        \le C\left(n^{-3}+\mathbb P(D_n=0)\right),\\
    n e_{3n}
       &\le C_{u,b}\left(n^{-3}+
                      \mathbb E\sum_{|k|\le n}(G_k^1G_k^2)^b\right).
 \end{aligned}
 \tag{InferiorInterior}
$$
En la primera, la suma de cuadrados promediados mide la coincidencia de los últimos ganadores en el interior, lo que exige $D_n=0$. Además $\mathbb P(D_n=0)\le\mathbb E e^{-uD_n}$. Cada hipótesis de (IgualdadInterior) devuelve la cota de (DosSumas) a radio $3n$, y a todos los radios por monotonía. $\square$

**Dificultad.** El conteo ponderado relativo en §1 permite variar la temperatura y la potencia del peso de Gibbs sin pérdida en el exponente. No permite sustituir el segundo momento del peso promediado en la máscara por el cuadrado de su primer momento. La identidad de la ley espacial que se busca demostrar en el extremo sigue requiriendo un control cuantitativo de la probabilidad de igualdad de los tres máximos.

## 4. Información de un cuadrante y un prefijo sublineal

**Resultado parcial bajo (CU).** Se puede reducir la información común de las dos competencias. Escribimos $h$ para el directo ordinario bilateral anclado en $h_0(0)=0$, $s$ para su pendiente y $c=v'(s)$. El reflejado ordinario $a$ de la misma pendiente es independiente y usamos $b_j=\max(a_j,a_{j+1})$. A tiempo cero ponemos
$$
 S_j=h_j+b_j,\qquad M_n=\max_{|j|\le n} S_j,\qquad
 p_n=\big(1+\max(h_{-1},h_0)+b_0-M_n\big)^+,\qquad
 P_n(h)=\mathbb E_b p_n.
$$
Son las convenciones de [objetivo](objetivo.md) §69. Elegimos $6/7<\theta<1$ y $L=\lfloor n^\theta\rfloor$. Se admiten por separado las dos informaciones siguientes, con $N$ los relojes del directo.
$$
\begin{aligned}
 \mathcal A_n&=\sigma\left((h_j(0))_{-n\le j\le L},
    \ \left(h_0\big(-(j+1/2)/c\big)\right)_{L<j\le n}\right),\\
 \mathcal B_n&=\sigma\left(N\big|_{\{x\le0,\ u<0\}},
               \ N\big|_{\{1\le x\le L,\ -L<u<0\}}\right).
\end{aligned}
$$
En la segunda opción se conoce el cuadrante sudoeste del punto $(0,0)$ y una caja de lado $L$ inmediatamente a la derecha de ese cuadrante. Las alturas ancladas de las filas no positivas a tiempos no positivos son medibles en el cuadrante por la construcción unilateral de [A] (Cola), como en [objetivo](objetivo.md) §71.1.

**Teorema.** Para $\mathcal D_n=\mathcal A_n$ o $\mathcal B_n$ y $2<p\le3$, $\gamma=(p+1)/(p-1)$, con uniformidad local en la pendiente,
$$
 \boxed{\displaystyle
    \text{potencia }p\quad\Longleftrightarrow\quad
     \mathbb E\Big(\mathbb E[P_n(h)\mid\mathcal D_n]\Big)^2
                                      \le C_{K,p,\theta} n^{-3/\gamma}.}
 \tag{PrefijoSublineal}
$$
La cota equivale a la misma con dos copias independientes condicionalmente en el dato, una para cada $P_n$, promediando el producto. Seguimos usando la ley ordinaria. La necesidad es (CentroRecta) y Jensen. Para la suficiencia no se supondrá la potencia buscada. El mecanismo consiste en que la incertidumbre de una altura lejana al conocer el dato es menor que la escala natural de la competencia a esa distancia. Hacen falta estimaciones de los rivales en la **segunda norma de la respuesta promediada**, ya que el primer momento de esa competencia tiene otra escala.

## 5. Cobrar rivales de la recta en un récord

Suponemos el fallo de la potencia $p$ en un compacto interior y tomamos el récord de [I] §7, sobre un intervalo compacto ampliado, con sus parámetros $H,t,R=\sqrt{tH}$, $s=\rho$ y las escalas $B_u,R_u$ de (EscBi). En particular $H^2<t\le H^p$, $R^{4/3}\le t\le R^{3/2}$ para el récord avanzado y $c$ tiene cota inferior positiva. Trabajamos con $d$ entero en
$$
             c_1 R^\theta\le d\le R
$$
para cierta constante $c_1>0$. Sea $W$ la duración real tal que $R_W=d$. Se cumplen
$$
 d^{4/3}\le W\le d^{3/2},\qquad
 \frac{B_d}{B_W}\le \min\left\{\frac{W}{d^{3/2}},
                               (d/W)^{1/3}\right\}\le d^{-1/8}.
 \tag{EscalasRival}
$$
En efecto $u^{1/3}\le B_u\le\sqrt u$ para $1\le u\le t$, $B_W=d^2/W$ y $B_d/B_W\le(d/W)^{1/3}$ por (EscBi). Las dos cotas se cruzan en $W=d^{11/8}$.

Para $N_*\ge 20d$ y $z\ge0$ definimos
$$
   E_d(z)=\{\exists j\in[d,2d]\colon S_j\ge M_{N_*}-z\}.
$$
Para $0<\varepsilon<1/10$ fijo, el siguiente control vale uniformemente en esos parámetros desde el récord suficientemente avanzado.
$$
 \boxed{\displaystyle
   \mathbb E_h\Big(\mathbb E_b[
        (p_{N_*}\wedge a_*)\mathbf1_{E_d(z)}]\Big)^2
              \le C_\varepsilon (a_*+z)^2\frac{d^\varepsilon}{dW}
                \qquad (a_*>0).}
 \tag{RivalRecta}
$$
La prueba es una adaptación de [rival móvil](rival_movil.md) §§3–4. El factor $1/d$ viene de cobrar simultáneamente los candidatos de una parte central de la caja. Por trabajar en la recta se usa la protección de [objetivo](objetivo.md) §71.2. La duración se toma algo menor que $W$ para poder usar los tubos estacionarios sin controlar los óptimos sobre el borde de la caja.

### 5.1. Una caja protegida y un suplemento

Trabajamos en $[0,T]$, $T=Wd^{-\varepsilon}$, con $k(u)=\lfloor cu\rfloor$, $m=4d$ e $I_u=[k(u)-4m,k(u)+4m]\cap\mathbb Z$. El directo ordinario inicial y la máscara ordinaria terminal son independientes entre sí y de los relojes interiores. En cada corte determinista tenemos por trasposición la ley original de $h,b$ con gradientes independientes. Sea $G$ el éxito conjunto de los ensayos de §71.2 borrando la banda $|x-k(u)|\le m$ sólo para los ensayos. Para $G$ se tienen las propiedades siguientes.

* Es invariante por inserción en la banda.
* Su complemento tiene probabilidad $\le C_{\varepsilon,q}d^{-q}$ para todo $q$ fijo. En las pruebas de (DosProtecciones) se usa (TubBi) de [I] y la versión para el récord de (TuboMascara) de [objetivo](objetivo.md) §57.3. En efecto $T\ge H^{1/1000}$ y $R_T\le d^{1-2\varepsilon/3}$ por (EscBi).
* En $G$, en todo corte y todo sitio con $|x-k(u)|\le2m-1$, se realizan simultáneamente los valores del directo y de la máscara por caminos restringidos a $I$ en sus respectivos tramos. La sustitución de excursiones exteriores por las barreras se hace en la configuración real, como en (ProtegerCentro).

Sea $M$ el máximo entre los caminos restringidos a $I$ en $[0,T]$, con pesos del directo a la entrada y de la máscara al final. Sea $M_v^A$ ese máximo con un suplemento
$$
          A f((y-cv)/d),\qquad A=z+a_*,
$$
en la fila $y$ ocupada a tiempo $v$. Usamos $f$ determinista de valores en $[0,1]$, nula fuera de $[1/2,3]$, igual a uno en $[3/4,9/4]$ y afín en los dos intervalos de transición. Ponemos $V_v=\mathbf1_G(M_v^A-M)$, definido como cero fuera de $G$. En $G$ hay candidatos por la propiedad del centro y $0\le V_v\le A$.

Para dos cortes deterministas $v,v+w$ con $w\ge1$ en el intervalo se tiene
$$
 \|V_v-V_{v+w}\|_2\le
 \begin{cases}
    C_\varepsilon A(w/T)^{2/3}, & w\ge H^{1/1000},\\
    C A (w+\log(2d))/d, & 1\le w<H^{1/1000}.
 \end{cases}
 \tag{PasoRivalRecta}
$$
En efecto para acotar $V_v-V_{v+w}$ por arriba basta considerar $V_v>0$. Todo ganador con suplemento en $v$ pasa entonces por el interior protegido en $v$, ya que $f$ es positiva allí. Su sufijo realiza la máscara completa desde esa fila, por optimalidad y la tercera propiedad. Por tanto en $[v,v+w]$ es óptimo hacia la máscara de tiempo $v+w$. Lo evaluamos en el otro corte y perdemos a lo sumo la constante de Lipschitz de $f$ por $A/d$ por el apartamiento respecto del avance $cw$. En la otra dirección se usa el prefijo de un óptimo con suplemento en $v+w$, óptimo del directo hacia la fila elegida. Las estimaciones ordinarias se aplican antes de elegir la fila, tomando el máximo sobre $O(d)$ posibilidades. Para la máscara la conversión en óptimo del reflejado de §57.3 sirve para toda elección óptima. La lista de cobros y la última fila que realiza la prima determinan esa conversión, sin que se use el desempate.

Cuando $w\ge H^{1/1000}$, los apartamientos máximos tienen norma dos a lo sumo $C_\varepsilon d^{\varepsilon/3}R_w$. Se toma un momento de orden mayor que $3/\varepsilon$ en (TubBi) y se suma sobre filas. Ahora $R_w\le R_T(w/T)^{2/3}$, lo que da la primera cota. Para el segundo rango se usa el máximo de las cadenas de primeras marcas desde las filas fijadas en el sentido explorado. Para cada una el número de avances está dominado por una Poisson de media $w$ y la norma dos del máximo es $O(w+\log(2d))$, por la unión de las colas exponenciales. El retroceso en el directo vale por el mismo argumento.

### 5.2. Prueba previsible y ganancia por la inserción

Escribimos $\mathcal F_{u-}$ por el directo inicial y los relojes de $[0,u)$, sin la máscara terminal. Para la partición diádica de $[0,T]$ de paso en $[1,2)$ sea $e(u)$ el extremo derecho de la celda de $u$. Con $\Delta_{x,u}$ la diferencia por inserción, se tiene
$$
     \int_0^T\sum_{|x-cu|\le d/8}
     \mathbb E\left(\mathbb E[
           \Delta_{x,u}V_{e(u)}\mid\mathcal F_{u-}]\right)^2du
              \le C_\varepsilon A^2 .
 \tag{ProyectarRivalRecta}
$$
En efecto, para una prueba previsible acotada $r_x(u)$ en esa región, sea $Z$ su integral contra los conteos compensados. En el nivel diádico $l$ formamos la suma de $V_b(Z_b-Z_a)$ sobre las celdas $(a,b]$. Al último nivel la esperanza es el producto de $r$ con la proyección, por Mecke y previsibilidad. Al inicial está acotada en módulo por $A\|Z_T\|_2$. La diferencia de dos niveles sucesivos se forma, por cada celda del padre con punto medio $h$, con $(V_h-V_b)(Z_h-Z_a)$. Su esperanza queda acotada en módulo por
$$
         2^{(l-1)/2}\|Z_T\|_2
               \sup_v\|V_v-V_{v+T2^{-l}}\|_2 .
$$
Usamos Cauchy–Schwarz en las celdas y la isometría. El primer rango de (PasoRivalRecta) es sumable porque $2/3>1/2$. El segundo cuesta, sin $C A\|Z_T\|_2$, a lo sumo
$$
        \frac{\sqrt T}{d}\big(H^{1/2000}+\log(2d)\big)\le C ,
$$
por $T\le d^{3/2}$, $H\le R^{2/3}$ y $d\ge c_1 R^\theta$. La dualidad da (ProyectarRivalRecta). Sólo se integran diferencias de funcionales acotados y los indicadores de protección se han incorporado antes de proyectar.

Trasladamos $p_{N_*}, E_d(z)$ a $(x,u)$ con $|x-cu|\le d/8$ usando $h(u-),b(u)$ antes de insertar. En $G$, el máximo restringido en el corte $u$ está acotado por $M_{N_*}$, pues $I_u$ queda en la ventana de radio $N_*$ desde $x$. La trayectoria que usa la inserción puede cobrar óptimamente su prefijo desde $x-1$ o $x$ y su sufijo desde $x$, por la protección. Así $\Delta_{x,u} M\ge p_{N_*}$. Hasta $e(u)$ transcurren a lo sumo dos unidades. Salvo un fallo de probabilidad $O_q(d^{-q})$ a cualquier orden, todos los caminos desde $I_u$ tras la inserción se apartan del avance característico en menos de $d/16$ en ese tramo, por las cadenas de primeras marcas. Por tanto todo camino que cobre la inserción tiene suplemento cero en $e(u)$. Los que no la cobren no mejoran el máximo suplementado previo. De aquí
$$
       -\Delta_{x,u} V_{e(u)}
                    \ge \min\{V_{e(u)},\Delta_{x,u}M\}
$$
en $G$ fuera del fallo. Si además hay rival en $[x+d,x+2d]$ a déficit $z$ respecto de $M_{N_*}$, se realiza su puntaje en $u$ sin insertar, por la protección en ambos sentidos. Su trayectoria cobra el suplemento completo en $e(u)$, de modo que $V_{e(u)}\ge a_*$. El error en la desigualdad
$$
        (p_{N_*}\wedge a_*)\mathbf1_{E_d(z)}
                    \le -\Delta_{x,u} V_{e(u)}
$$
es en general a lo sumo $2A$ y sólo se necesita en $G^c$ o en el fallo del tramo corto. Sus costos son de orden arbitrariamente pequeño tras proyectar por Jensen. La máscara $b(u)$ es independiente de $\mathcal F_{u-}$ en gradientes. Tomando así la proyección, sumando e integrando y usando (ProyectarRivalRecta), el costo por estacionariedad es a lo sumo $C_\varepsilon A^2/(dT)$, como queríamos en (RivalRecta).

## 6. Reemplazo del exterior del prefijo

Continuamos en el mismo récord. Por [objetivo](objetivo.md) §69.5, a cierta ventana $N_*\asymp R$ se tiene, con constantes independientes del índice,
$$
               \mathbb E P_{N_*}^2\ge c_2 \frac{H^2}{tR}.
 \tag{CostoGrande}
$$
Se usa la construcción de (SenalCentro), con el entero de concatenaciones $J$ grande fijo antes de avanzar en el récord. Tomemos $n=\lfloor\min(R,N_*/40)\rfloor\asymp R$ y $L=\lfloor n^\theta\rfloor$. Hagamos dos copias $h,h'$ independientes condicionalmente en el dato $\mathcal D_n$. En la prueba de comparación usamos la **misma** máscara $b$ para las dos copias, independiente de los directos. La coincidencia de sus alturas en $[-n,0]$ es exacta en ambas versiones del dato.

Sea $c_0>0$ una cota inferior de $c$ en el compacto ampliado, con $c_0<1$. Hasta $j=\lfloor c_0 L/4\rfloor$ las alturas positivas también coinciden, salvo una excepción de probabilidad $O_q(R^{-q})$ a cualquier orden. Esto es exacto con $\mathcal A_n$. Para $\mathcal B_n$, a tiempo $-L$ las alturas de las filas no positivas coinciden. En las dos copias los óptimos hacia esos destinos parten de filas no positivas a tiempo $-L$, salvo una excepción del orden dicho. Se usa (TubBi), $R_L\le L^{3/4}$ y unión sobre los destinos. Desde tales orígenes sólo usan relojes comunes, de donde se sigue la igualdad por comparación en ambos sentidos.

Para los $j$ restantes de $[1,n]$ los valores $h_0(-u_j)$ son comunes, $u_j=(j+1/2)/c$, o bien ya conocemos $h_j=h'_j$ si el dato es $\mathcal A_n$ y $j\le L$. Por (CarBi) en ambas copias, $\lfloor c u_j\rfloor=j$, y $B_{u_j}\le C B_j$, resulta que para $\lfloor c_0 L/4\rfloor\le d\le n$
$$
      \max_{d\le j\le \min(2d,n)} |h'_j-h_j|
                    \le d^\varepsilon B_d
 \tag{CopiaRival}
$$
salvo probabilidad $O_{\varepsilon,q}(R^{-q})$ a cualquier orden. Se tomaron los momentos altos antes de unir sobre los sitios. Todos los horizontes usados aquí superan $H^{1/1000}$. Tampoco se condicionó (CarBi) en el dato común.

Cubrimos desde $d_0'=\lfloor c_0 L/4\rfloor$ hasta $n$ con los intervalos $[d,2d]$ donde $d$ duplica sucesivamente a $d_0'$ mientras $d\le n$. Escribamos $z_d=d^\varepsilon B_d$. Fuera de las excepciones anteriores y de $1+(h_{-1}-h_0)^+>(d_0')^\varepsilon$, se tiene
$$
     p_{N_*}(h,b)
        \le p_n(h',b)+\sum_d
                (p_{N_*}(h,b)\wedge d^\varepsilon)\,
                        \mathbf1_{E_d(z_d)} .
 \tag{CambiarPrefijo}
$$
En efecto la parte de la ganancia determinada por las dos alturas de entrada al sitio cero es común. Si el máximo de la copia en radio $n$ supera el máximo antiguo en radio $N_*$, tiene que hacerlo en algún sitio modificado, y por (CopiaRival) allí había rival. El recorte no modifica la ganancia original porque $p_{N_*}\le1+(h_{-1}-h_0)^+$. La última excepción tiene la misma cota a todo orden por los momentos del gradiente, y en todas ellas basta el mismo mayorante de la ganancia.

Promediamos (CambiarPrefijo) en la máscara. El cuadrado de la norma dos de cada término de la suma, dividido por $H^2/(tR)$, queda acotado por (RivalRecta) y (EscalasRival) como sigue.
$$
\begin{aligned}
 C d^{3\varepsilon}\frac{R}{d}\frac{t}{W}\frac{B_d^2}{H^2}
   &=C d^{3\varepsilon}
              \left(\frac dR\right)^3
              \left(\frac tW\right)^3
              \left(\frac{B_d}{B_W}\right)^2\\
   &\le C d^{3\varepsilon-1/4}(R/d)^{3/2}.
\end{aligned}
$$
Se usó $B_W/H=(d/R)^2(t/W)$ y $t/W\le(R/d)^{3/2}$. Como $d\ge c_1R^\theta$, elegimos $\varepsilon>0$ con $3\varepsilon<7\theta/4-3/2$, posible exactamente en el rango elegido de $\theta$. La suma de las raíces de los costos relativos es $o(1)$, incluso contando todos los $O(\log R)$ términos. Las excepciones tienen costo menor que toda potencia por Hölder.

Multiplicamos la desigualdad promediada por $P_{N_*}(h)$ y tomamos esperanza. Por Cauchy–Schwarz y (CostoGrande) obtenemos
$$
 \begin{aligned}
   (1-o(1))\mathbb E P_{N_*}^2
      &\le \mathbb E[P_{N_*}(h)P_n(h')]
       \le \mathbb E[P_n(h)P_n(h')]\\
      &=\mathbb E\Big(\mathbb E[P_n(h)\mid\mathcal D_n]\Big)^2 .
 \end{aligned}
$$
La segunda desigualdad es por estrechamiento de la ventana y la igualdad es por independencia condicional de las dos copias. En la comparación se pudo usar la misma máscara porque se integró **antes** de multiplicar. Finalmente $H^2/(tR)=(H/R)^3$ y $n(H/R)^\gamma\to\infty$ por (RecBi). Esto contradice la cota de (PrefijoSublineal) en el compacto ampliado de pendientes y prueba la suficiencia. Para $p=3$ la equivalencia con (Objetivo) usa [I] (Vacio) como en [objetivo](objetivo.md) §69.5. $\square$

**Límite del argumento.** El costo del rival se compara con la energía de la ventana grande mediante $(R/d)^{3/2}d^{-1/4}$. Esto impide por ahora descender a un prefijo de tamaño acotado. Tampoco se ha probado la estimación de persistencia para el dato reducido.

## 7. Iteración a partir de una potencia disponible

**Mejora de (PrefijoSublineal).** Se puede tomar
$$
                 \frac{3p}{3p+2}<\theta<1,
$$
en particular $\theta>9/11$ en el extremo. Se puede también cambiar $P_n$ por la probabilidad de victoria **sin vecino**
$$
          U_n(h)=\mathbb P_a\{h_0+a_0=\max_{|j|\le n}(h_j+a_j)\mid h\}
$$
en (PrefijoSublineal), admitiendo todos los empates. Y además de $\mathcal A_n,\mathcal B_n$ de §4 se puede usar cualquiera de los siguientes datos finitos con $L=\lfloor n^\theta\rfloor$.
$$
\begin{aligned}
 \mathcal C_n&=\sigma\left((h_j(0))_{|j|\le L},
         \left(\left\lfloor h_0\big(\pm(k^3+1/2)/c\big)/k^{3/p}
                        \right\rfloor\right)_{1\le k\le n^{1/3}}\right),\\
 \mathcal D_n^{\rm esp}&=\sigma\left((h_j(0))_{|j|\le L},
         \left(\left\lfloor h_{\pm k^3}(0)/k^{3/p}
                        \right\rfloor\right)_{1\le k\le n^{1/3}}\right).
\end{aligned}
$$
Cada signo representa una observación. Así, con $U_n$ y el último dato, bastaría probar $O_K(n^{-3/2})$ para la probabilidad de **dos victorias en cero**, en dos experimentos independientes condicionalmente en los valores comunes de $O(n^\theta)$ alturas interiores y $O(n^{1/3})$ observaciones exteriores redondeadas de un solo perfil. Cada experimento emplea además su propio reflejado ordinario independiente. Se puede usar el dato temporal sin consultar ninguna fila lejana en el corte fuera de la ventana interior.

El resultado no presupone la mejora de la potencia. Se deduce usando (RivalRecta) con escalas ordinarias y obteniendo sucesivamente cotas de presión intermedias **bajo la hipótesis de persistencia en el dato reducido**. Los §§5–6 ofrecen una prueba directa en el récord para el rango más corto allí indicado.

### 7.1. Costo en las escalas ordinarias

Sea $2<q\le p$ una potencia ya disponible en la ampliación compacta que se esté usando. Escribamos
$$
     \xi_q=(q+1)/(2q),\quad \alpha_q=2/(q+1),\quad
     \nu(q)=1+1/\xi_q-2/q,\quad \beta(q)=3(q-1)/(q+1).
$$
Para $d\ge1$, $N_*\ge20d$, (RivalRecta) vale con $W=d^{1/\xi_q}$. En efecto, repetimos §5 con $R_w=w^{\xi_q}$ y $B_w=w^{1/q}$ para toda duración $w\ge1$, por (TubDos) y (TuboMascara). Al tomar $T=Wd^{-\varepsilon}$ se tiene $R_T\le d^{1-2\varepsilon/3}$. Sólo se necesita el primer rango de (PasoRivalRecta), sin cota inferior para $w$ aparte de $w\ge1$. Es admisible también el intervalo de rivales $[-2d,-d]$ usando $f(-x)$ en vez de $f(x)$ en el suplemento. Los desplazamientos se estiman en ambas direcciones como en §5.1, sin invertir el sentido de la dinámica. Se ajusta la constante para tamaños acotados usando $(p_{N_*}\wedge a_*)\le a_*$.

Denotamos por $E_d^\pm(z)$ la unión de los eventos de rival en ambas direcciones. Con $a_*=d^\varepsilon$ y $z\le C d^{1/q+\varepsilon}$ obtenemos, para cada $\varepsilon>0$ pequeño,
$$
    \mathbb E_h\Big(\mathbb E_b[
          (p_{N_*}\wedge d^\varepsilon)\mathbf1_{E_d^\pm(z)}]\Big)^2
                      \le C_\varepsilon d^{-\nu(q)+3\varepsilon}.
 \tag{RivalOrdinario}
$$

### 7.2. Copias que comparten los datos finitos

Para cualquiera de los cuatro datos, al tomar copias condicionalmente independientes se cumple, fuera de una excepción de probabilidad $O_{\varepsilon,r}(n^{-r})$ para todo $r$,
$$
 \begin{aligned}
       h'_j=h_j &\quad (|j|\le c_0 L/4),\\
       |h'_j-h_j|\le C |j|^{1/q+\varepsilon}
                      &\quad(c_0L/4\le |j|\le n).
 \end{aligned}
 \tag{CopiaOrdinaria}
$$
Para $\mathcal A_n,\mathcal B_n$ se repite la prueba de (CopiaRival) con (TubDos) en vez de (TubBi) y (CarBi), también en el argumento de los orígenes a tiempo $-L$.

Para los datos finitos, a $j$ exterior corresponde $k=\lfloor|j|^{1/3}\rfloor$, de modo que $||j|-k^3|\le C|j|^{2/3}$. Para el dato espacial ambos valores en la fila muestreada difieren en menos de $k^{3/p}$ y los dos incrementos espaciales centrados entre esa fila y $j$ cuestan $O_r(|j|^{2\alpha_q/3})$ en norma $r$ por [F] (EspP). Para el dato temporal se usa además (TubDos) en duración $(k^3+1/2)/c$ para el avance $k^3$. Si $j>0$ ese tramo va desde la fila cero en el pasado hasta $k^3$ ahora, y si $j<0$ va desde $-k^3$ ahora hasta la fila cero en el futuro. Cuesta $O_r(|j|^{1/q})$ por copia al centrar. Los términos deterministas del centrado coinciden para las dos copias y la precisión del valor común redondeado es $k^{3/p}$. Usamos $1/p\le1/q$ y $2\alpha_q/3\le1/q$ por $q\le3$. Markov a orden suficientemente alto y unión sobre todos los sitios dan (CopiaOrdinaria). Las copias de las alturas se toman de sus leyes bilaterales correspondientes, para poder evaluar los controles antes de condicionar.

### 7.3. Ganancia en la potencia bajo la cota proyectada

Para el dato elegido escribimos $\mathcal D_n$ y $F_n=P_n$ o $U_n$. Probaremos para todo $\delta>0$ fijo
$$
 \boxed{\displaystyle
     \mathbb E F_{80n}^2\le
            2\mathbb E\Big(\mathbb E[F_n\mid\mathcal D_n]\Big)^2
                    + C_\delta n^{-\theta\nu(q)+\delta}.}
 \tag{PasoPrefijo}
$$
Para $P_n$ se repite la comparación (CambiarPrefijo) con $N_*=80n$, rivales en ambas direcciones y $z_d=C d^{1/q+\varepsilon}$ por (CopiaOrdinaria). Las coronas empiezan en $\lfloor c_0 L/4\rfloor$ y duplican hasta $n$ como en §6. El error promediado en la máscara es, por (RivalOrdinario), de norma dos a lo sumo $C_\delta n^{(-\theta\nu(q)+\delta)/2}$ al tomar $\varepsilon$ suficiente pequeño antes de sumar las normas. Se incluyen las excepciones por los momentos del gradiente y Hölder. Al multiplicar por $P_{80n}(h)$, la contribución principal se acota por el cuadrado proyectado como en §6. El error se acota por Cauchy y $2xy\le x^2+y^2$, absorbiendo la mitad de la energía original. Esto da (PasoPrefijo).

Para $U_n$ se usa la misma comparación con los puntajes $h_j+a_j$ y las indicadoras de victoria en cero. Si la victoria se pierde en la copia de radio $n$, alguna fila modificada delataba un rival. La estimación del error por la misma potencia está en §8. No se necesita la excepción por la amplitud central en este caso.

Supongamos ahora la cota proyectada $C_K n^{-\beta(p)}$ localmente uniforme con cualquiera de los datos y una de las dos variables. Si $q$ es admisible, por (PasoPrefijo) se deduce toda potencia $q'\le p$ con $\beta(q')<\theta\nu(q)$. En efecto se elige primero $\delta$ positivo menor que la brecha. Se usa monotonía en el radio y (CentroRecta) o (DosSumas) de [objetivo](objetivo.md) §§69–70, respectivamente. La ganancia de exponente está garantizada por
$$
     \theta\nu(q)-\beta(q)
           =\frac{q-1}{q(q+1)}
                         \big((3q+2)\theta-3q\big)>0 .
$$
La brecha tiene mínimo positivo para $2\le q\le p$ por la elección de $\theta$. Se puede aumentar $\beta$ en la mitad de ese mínimo o alcanzar $\beta(p)$ si queda menos. Se requieren por tanto sólo un número finito de pasos. Para cada compacto interior se prevén de antemano las ampliaciones compactas necesarias dentro del abierto, se inicia en la mayor con [G] (Pol) y se usan las implicaciones hacia los compactos menores. Si [G] ya da la potencia deseada no se necesita iterar. Las constantes pueden depender de esas ampliaciones y del número de pasos. La necesidad en todas las versiones es Jensen aplicado a (CentroRecta) o (DosSumas) directamente.

## 8. Un rival en la competencia sin vecino

Sea $N_*=80n$, $c_1 n^\theta\le d\le n$ y $z\le C d^{1/q+\varepsilon}$. Usamos
$$
      S_j^a=h_j+a_j,\qquad M^a=\max_{|j|\le N_*} S_j^a.
$$
El costo que queda de §7.3 es
$$
 \boxed{\displaystyle
 \mathbb E_h\Big(
      \mathbb P_a\{S_0^a=M^a,\ \exists j,\ d\le|j|\le2d,\
                                    S_j^a\ge M^a-z\mid h\}\Big)^2
                    \le C_\varepsilon d^{-\nu(q)+5\varepsilon}.}
 \tag{RivalSinVecino}
$$
Para una cota con holgura en la potencia sí podemos pagar la amplitud máxima de los gradientes de la máscara. La restricción $d\ge c_1n^\theta$ permite que las excepciones de probabilidad muy pequeña a escala $d$ sean también pequeñas a escala $n$.

**Prueba.** Fijamos $h$, hacemos evolucionar el reflejado estacionario en su tiempo propio hacia el corte cero y ponemos $b_j=\max(a_j,a_{j+1})$. Sean $\xi_q<\lambda_0<1$, $0<\tau<\min(\varepsilon,1/(3q))$, $t_*=d^\tau$ y $y=(1+\log n)^2$. Fuera de una excepción de probabilidad $O_r(n^{-r})$ para todo $r$, se tiene $M_{N_*}\le M^a+y$ para el máximo con vecino, por [F] (EspP) a longitud uno y unión sobre la ventana. Añadimos un Poisson de tasa $8(1+y)/t_*$ en el tubo de radio $D t_*^{\lambda_0}$ de la característica del reflejado hacia la fila cero en los últimos $t_*$ tiempos. La densidad $Z$ del ambiente aumentado respecto del original es la de §1.2. El producto de la tasa al cuadrado por el volumen es $O((1+\log n)^4 t_*^{\lambda_0-1})$, por lo que $\mathbb E[Z\mathbf1_{Z>2}]=O_r(n^{-r})$ a todo orden por Chernoff y Cauchy como en (DensidadTupla).

Salvo excepciones de probabilidad $O_r(n^{-r})$ pueden imponerse todos los siguientes sucesos.

* Los óptimos originales hacia cero permanecen dentro del tubo por (TubDos).
* En el ambiente aumentado todo camino que toque el tubo termina dentro de $C_0t_*-1$ filas de cero. Los que terminan dentro de $C_0t_*+1$ filas cobran a lo sumo $C_1t_*$ marcas en ese tramo. Los gradientes iniciales a distancia $\le(C_0+C_1+3)t_*$ tienen módulo $\le t_*$.

Los últimos controles son los de §1.2 por el cono de primeras marcas, la cuenta de palabras en una losa dominada por tasa dos y la cota ordinaria de gradientes. Se aplican en probabilidad absoluta bajo la máscara y el proceso de adiciones, con errores uniformes en $h$.

Cuando se gana en cero sin vecino y valen los primeros controles originales, al cobrar los puntos añadidos en un óptimo hacia cero se supera estrictamente $M_{N_*}$ con probabilidad al menos $1/2$ dados los datos originales. Se usa la Poisson de media $8(1+y)$ en la trayectoria y $M_{N_*}\le M^a+y$. En ese evento, todo ganador nuevo con vecino tiene que usar alguna adición al realizar el valor de su fila o de su vecina, luego está en una fila $k$ con $|k|\le C_0t_*$. El aumento del máximo con vecino es a lo sumo $C_2t_*^2$, comparando el origen del óptimo nuevo con la altura inicial en la fila que realiza la rama ganadora, como en §1.2. Así el rival $j$ cumple en la lista aumentada con vecino
$$
             S'_j\ge S_j^a\ge M'_{N_*}-(z+y+C_2t_*^2).
$$
Queda a distancia entre $d/2$ y $3d$ del ganador. Se integra el éxito y se aplica el cambio de medida con $Z$, descartando los requisitos sobre el ambiente antiguo. La probabilidad dentro del cuadrado de (RivalSinVecino) queda acotada por $O_r(n^{-r})$ más cuatro veces la probabilidad, en la lista ordinaria **con vecino**, de tal ganador y tal rival. El factor cuatro viene de la probabilidad de elevar y la restricción $Z\le2$.

Al sumar sobre $k$ se estrecha la ventana al radio $40n$ desde $k$. Se conserva tanto la victoria como el rival, pues ambos pertenecen a la ventana menor. En el sitio ganador la ganancia sin promediar es al menos uno. Se usan las coronas de radios $\lfloor d/2\rfloor,d,2d$ en (RivalOrdinario), con déficit $z+y+C_2t_*^2\le C' d^{1/q+\varepsilon}$ y traslación del directo al candidato $k$. El radio $40n$ alcanza para las tres y la ley del directo en gradientes se conserva. Sumamos las segundas normas sobre $O(d^\tau)$ valores de $k$ y elevamos al cuadrado, pagando $d^{2\tau}\le d^{2\varepsilon}$. Esto da (RivalSinVecino), y al elegir $5\theta\varepsilon<\delta$ antes de sumar las coronas de §7.3 queda probado (PasoPrefijo) también para $U_n$. $\square$

**Estado.** El paso a partir de una potencia disponible requiere además una cota de persistencia en las copias con datos comunes. No se obtuvo una ganancia incondicional de exponente. En el extremo sigue pendiente demostrar $O_K(n^{-3/2})$ para el cuadrado de la predicción con cualquiera de los datos indicados.

## 9. Rival a escala exacta, también en el récord

**Mejora de (RivalRecta).** Se puede retirar el factor $d^\varepsilon$. Usamos los puntajes $S_j=h_j+b_j$ de §4 y el evento
$$
    E_d^\pm(z)=\{\exists j\colon d\le |j|\le 2d,\ S_j\ge M_{N_*}-z\}.
$$
El radio $N_*$ es entero, $N_*\ge20d$. Para todo $a_*>0$ y $z\ge0$,
$$
 \boxed{\displaystyle
     \mathbb E_h\Big(\mathbb E_b[
        (p_{N_*}\wedge a_*)\mathbf1_{E_d^\pm(z)}]\Big)^2
                    \le C\frac{(a_*+z)^2}{d W}.}
 \tag{RivalExacto}
$$
Se admiten los dos regímenes siguientes.

* Si $2<p\le3$ es una potencia disponible en una ampliación compacta, $d\ge1$ entero, $R_w=w^\xi$ y $W=d^{1/\xi}$, $\xi=(p+1)/(2p)$. La constante es localmente uniforme en $s$.
* En el récord bilateral de [I] §7 para el fallo de esa potencia, $s=\rho$, $c_1R^{3/7}\le d\le R$ entero, $R_W=d$ en las escalas de (EscBi). La constante puede depender de $c_1>0$ fijo y de los compactos elegidos. Es uniforme desde un índice suficiente del récord. En particular $W\ge t(d/R)^{1/\xi}$, pues $R_W/R\le(W/t)^\xi$ por la primera rama de (EscBi).

En ambos casos $d^{4/3}\le W\le d^{3/2}$ y $R_w/d\le(w/W)^{2/3}$ para $1\le w\le W$. Alcanza considerar la corona positiva como en §5 y usar $f(-x)$ para la negativa, sumando las dos segundas normas. Podemos suponer $d$ grande, ajustando la constante por la acotación del recorte en el primer régimen.

### 9.1. Las barreras y el costo de transportar el suplemento

Trabajamos en $[0,W]$ con las mismas entradas ordinarias y las bandas, $m=4d$, $k(u)=\lfloor cu\rfloor$, $I_u$, $f$ y $A=z+a_*$ de §5.1. Sea $u_*=1$ en el primer régimen y $u_*=H^{1/1000}$ en el segundo. En particular $u_*\le C d^{1/500}$ porque $H\le R^{2/3}$ y $d\ge c_1 R^{3/7}$ en el récord. Usamos todos los intervalos diádicos $D$ de $[0,W]$ con largo $T_l=W2^{-l}\ge u_*$, donde $l$ es la profundidad.

Sea $G_D$ el éxito conjunto de las barreras de [objetivo](objetivo.md) §71.2 en $D$. Las entradas son el directo en el extremo izquierdo y la máscara en el derecho, y se usan las barreras después de borrar la misma banda $|x-k(u)|\le m$ de los ensayos en cada intervalo. Las trayectorias y premios del máximo $M_D$ usan todas las marcas en $D$, con restricción a $I$. Se define $M^A_{D,v}$ añadiendo al premio el suplemento de §5.1 en el corte $v\in D$. Por la prueba de (DosProtecciones) con (TubDos) o (TubBi) y (TuboMascara),
$$
        \mathbb P(G_D^c)\le C_q (R_{T_l}/d)^q\le C_q2^{-2ql/3}
$$
para cualquier orden fijo. Sean $G_{D^-}^c$ el fallo del padre, tomado como todo el espacio para $l=0$, y
$$
       V_{D,v}=\mathbf1_{G_D}\mathbf1_{G_{D^-}^c}
                                 (M^A_{D,v}-M_D).
$$
El producto se define como cero cuando se anula algún indicador. Los indicadores son invariantes por insertar una marca en la banda en $D$, incluyendo el del padre porque la banda es la misma durante el tramo y las entradas del padre no usan esa marca. Las entradas de $D$ tampoco la usan en sus gradientes. Las anclas en la diferencia de máximos se cancelan.

Se tiene $\|V_{D,v}\|_2\le C_b A 2^{-bl}$ para todo $b>0$ fijo, por la probabilidad del fallo del padre. Para $v,v+w\in D$ deterministas, $w\ge1$, se tiene también
$$
  \|V_{D,v}-V_{D,v+w}\|_2\le C_b A 2^{-bl}
  \begin{cases}
       (w/W)^{7/12}, & w\ge u_*,\\
       (w+\log(2d))/d, & 1\le w<u_* .
  \end{cases}
 \tag{PasoRivalExacto}
$$
Como en (PasoRivalRecta) sólo hay que controlar los apartamientos de los óptimos completos de duración $w$ hacia o desde las filas del soporte del suplemento. Cuando la diferencia tiene un signo, se usa el ganador con suplemento en el corte de mayor valor y se evalúa en el otro. En $G_D$ su tramo hacia el otro corte es óptimo para el problema completo por la protección y el hecho de que el soporte está en el interior protegido. La comparación cuesta a lo sumo $C A/d$ por el mayor apartamiento en módulo respecto de $cw$. Trabajamos con la norma cuatro de este mayor apartamiento sin condicionar. El factor $2^{-bl}$ surge por Hölder con la probabilidad del fallo del padre a potencia $1/4$.

Para $w\ge u_*$ tomamos una malla de filas de paso $\lceil R_w\rceil$ que encierra el soporte del suplemento en cada uno de los dos cortes, con $O(1+d/R_w)$ puntos. En el corte posterior probamos los orígenes de todos los óptimos del directo hacia los puntos de la malla. En el corte anterior probamos los destinos de todos los óptimos desde los puntos de la malla hacia la máscara. Por (TubDos) o (TubBi) y la conversión de trayectorias de §5.1 válida para toda elección óptima, los apartamientos en cada punto tienen norma ocho a lo sumo $C R_w$.

Para las filas intermedias, los orígenes de todos los óptimos del directo quedan entre los orígenes extremos correspondientes a los vecinos de malla. Si, por ejemplo, el origen de algún óptimo fuese mayor que el origen máximo hacia el vecino superior, intercambiando los caminos en un encuentro se daría a ese vecino un óptimo con origen aún mayor. Se usa que ambos prefijos son óptimos al vértice de encuentro, incluido el lado de una marca en que se encuentran. La misma prueba con los sufijos óptimos da el orden de los destinos en el problema de la máscara. Por consiguiente se paga sólo el paso de malla adicional. La norma cuatro del mayor apartamiento queda acotada por
$$
       C R_w(1+d/R_w)^{1/8}\le C d (w/W)^{7/12}.
$$
Para $1\le w<u_*$ se usa la norma cuatro del máximo de las cadenas de primeras marcas de las $O(d)$ filas, que cuesta $C(w+\log(2d))$ en cualquiera de los sentidos. Esto prueba (PasoRivalExacto).

### 9.2. Suma de las proyecciones

Sea $e(u)$ el extremo derecho de la celda de $u$ en la partición diádica de $[0,W]$ de paso en $[1,2)$. Esta partición refina todos los $D$, incluso en el récord. Para la misma filtración física de §5.2 se tiene
$$
    \left(\int_D\sum_{|x-cu|\le d/8}\mathbb E
       \left(\mathbb E[\Delta_{x,u} V_{D,e(u)}
                                \mid\mathcal F_{u-}]\right)^2du\right)^{1/2}
             \le C_b A 2^{-bl}.
 \tag{ProyeccionRivalExacto}
$$
En efecto se repite la prueba previsible de (ProyectarRivalRecta) en $D$, sin suponer que $V_{D,v}$ sea medible en los datos de $D$ ni adaptado. El costo inicial es la norma dos del valor terminal. En el paso de refinamiento $j\ge1$ se paga la cota de (PasoRivalExacto) para $w=T_l2^{-j}$ multiplicada por $2^{(j-1)/2}$. Quitando el factor común $C_b A 2^{-bl}$, el primer rango da una suma acotada por $\sum_{j\ge1}2^{-j/12}$, y el segundo a lo sumo
$$
              C\frac{\sqrt{T_l}}d(\sqrt{u_*}+\log(2d))\le C
$$
por las cotas de $W,u_*$. La aplicación de Mecke se hace en el ambiente entero, con las diferencias de los funcionales ya multiplicados por sus indicadores.

En la banda $|x-cu|\le d/8$ trasladamos $p_{N_*}$ y el evento de rival positivo al corte $(x,u)$ como en §5.2. En cada $D$ que contiene a $u$, en $G_D\cap G_{D^-}^c$, fuera del fallo del tramo de longitud a lo sumo dos entre $u$ y $e(u)$,
$$
        -\Delta_{x,u} V_{D,e(u)}
                      \ge(p_{N_*}\wedge a_*)\mathbf1_{E_d(z)}.
$$
Es exactamente la comparación de los caminos de §5.2. La fila del rival pertenece al centro protegido, la inserción cobra suplemento cero y el rival cobra $A$. Donde se anula algún indicador la diferencia es cero. En la cadena de intervalos que contienen a $u$, si hay algún éxito se puede usar el primero. Por tanto la suma de las diferencias con signo negativo mayoriza el término del lado derecho, excepto en el fallo del tramo corto o en el fallo de la última protección. En general el error está acotado por $C A(1+\log d)$ porque hay $O(1+\log d)$ niveles. La última protección tiene duración en $[u_*,2u_*)$ y $R_{2u_*}\le C u_*^{3/4}$, por lo que ambos fallos tienen probabilidad $O_r(d^{-r})$ para todo $r$ fijo.

Se proyecta en $\mathcal F_{u-}$ y se suma en norma dos, incluyendo la integral temporal y el conteo de filas. Los fallos cuestan $O_r(A d^{-r})$ a orden arbitrario por Jensen y $Wd\le d^{5/2}$. Los intervalos de cada profundidad son disjuntos salvo extremos, por lo que (ProyeccionRivalExacto) da costo total
$$
                       C_b A\sum_{l\ge0}2^{l/2-bl}\le C A
$$
con $b>1/2$. En el lado de la ganancia se ha integrado sólo la máscara por independencia de sus gradientes respecto de $\mathcal F_{u-}$. El conteo de la banda y la estacionariedad del directo dan un factor al menos $c\sqrt{dW}$ en norma. Esto prueba (RivalExacto). $\square$

## 10. Retirar el vecino en la cota exacta de rivales

**Resultado bajo (CU).** En cualquiera de los dos regímenes de §9, para $N_*\ge41d$, ponemos $S_j^a=h_j+a_j$, $M^a=\max_{|i|\le N_*}S_i^a$. Entonces
$$
 \boxed{\displaystyle
  \mathbb E_h\Big(\mathbb P_a\{S_0^a=M^a,\ \exists j\colon
                   d\le|j|\le2d,\ S_j^a\ge M^a-z\mid h\}\Big)^2
                  \le C\frac{(1+z)^2}{dW}.}
 \tag{RivalExactoSimple}
$$
La eliminación sin pérdidas usa dos listas anidadas. Para una lista fija y una sublista, el déficit entre sus máximos se mantiene como un parámetro, separado de la tolerancia con la cual se exige un candidato en cada lista. De este modo se evita un costo polinómico adicional en $z$.

### 10.1. Comparación relativa para dos listas

Sean $I\subset\mathbb Z$ finito, $\varnothing\ne J\subset I$, $g_i$ reales deterministas y $a$ el reflejado ordinario. Para $e=a$ o $b$ con $b_i=\max(a_i,a_{i+1})$, ponemos
$$
       S_i^e=g_i+e_i,\quad M_D^e=\max_{i\in D} S_i^e
             \quad(D=I,J),\qquad G^e=M_I^e-M_J^e.
$$
Fijamos $z\ge0$ y usamos pesos $w_i$ como en §1 con parámetros $m,C_w$. Sea $K$ el último ganador de $M_I^b$, y fijemos $\lambda>1$. Definimos
$$
         B_z=\sup_{v\ge0}
           \frac{\mathbb E_a[w_K\mathbf1_{\{G^b\le z+v\}}]}
                     {(1+v)^\lambda}.
$$
Probaremos
$$
   \boxed{\displaystyle
       \mathbb E_a\sum_{i\in I}w_i
           \mathbf1_{\{S_i^a=M_I^a,\ G^a\le z\}}\le C B_z.}
 \tag{TransferirRival}
$$
Las constantes son independientes de $I,J,g,z$, y dependen de los parámetros fijos, del compacto y de la potencia previa en una ampliación.

Para el perfil con vecino omitimos el superíndice $b$. Para $u\ge0$ definimos
$$
 \begin{aligned}
   A_i(u)&=\{M_I-S_i\le u,\ G\le z+u\},\\
   A_{ij}(u)&=A_i(u)\cap\{M_J-S_j\le u\},
                   \qquad i\in I,\ j\in J,\\
   D_1&=\sup_{u\ge0}(1+u)^{-e_1}
                  \mathbb E\sum_{i\in I}w_i\mathbf1_{A_i(u)},\\
   D_2&=\sup_{u\ge0}(1+u)^{-e_2}
              \mathbb E\sum_{i\in I,\ j\in J}w_i\mathbf1_{A_{ij}(u)} .
 \end{aligned}
$$
Utilizamos $\xi_0<\alpha<1$ y $\kappa>2/(1-\alpha)$ de §1 y elegimos $e_1>\kappa(m+3\lambda)$, $e_2>\kappa(1+3e_1)$. Ambos supremos son finitos a listas fijas.

**Fallos relativos.** Las tres estimaciones (RecienteTupla), (GradienteTupla) y (TuboTupla) de §1.1 valen para la suma en $(i,j)\in I\times J$ con indicador $A_{ij}(u)$ y peso $w_i$, sustituyendo $(1+z)^d A$ por $(1+u)^{e_2}D_2$ y $d$ por $e_2$ en las potencias de la duración. Se puede usar el tubo hacia cualquiera de las dos filas. Detallamos el cambio necesario en el razonamiento del corte anterior. Si el incremento de cada una de las dos alturas relevantes cuesta a lo sumo $V$, en el corte anterior los dos candidatos tienen déficit a lo sumo $u+V$ respecto de sus respectivos máximos, por monotonía. Además
$$
        M_I^{\rm anterior}-M_J^{\rm anterior}
          \le M_I-S_j+V\le z+2u+V.
$$
Por tanto se exige $A_{ij}(2u+V)$ en el corte anterior. Para la clase con a lo sumo $r$ marcas cobrables hacia cada fila o su vecina se toma $V=r+(r+1)Y_{ij}$ con el máximo de gradientes iniciales de §1.1. Al dividir según el tamaño de $Y_{ij}$ aparece sólo un factor adicional constante, pues $1+2u+V\le 2(1+u)(1+V)$. Con $q>e_2+2$ se obtiene la misma suma convergente en niveles del gradiente, usando sucesivamente los mapas $f(i,j)$ de ambas filas y sus traslados. Las pruebas de testigos, absorción, losa anterior y cobertura del tubo se aplican entonces sin otro cambio. En particular para cualquier $f:I\times J\to\mathbb Z$,
$$
       \mathbb E\sum_{i,j}w_i\mathbf1_{A_{ij}(u)}
                 \mathbf1_{\{|x_{f(i,j)}|>y\}}
           \le C e^{-c y}(1+u)^{e_2}D_2 .
 \tag{GradienteRival}
$$
También podemos controlar fallos en la suma con $A_i(u)$ por esas cotas y el mismo $D_2$, pues siempre existe un ganador en $J$ que completa la pareja.

### 10.2. Elevaciones sucesivas

Usamos dos veces el ensayo de §1.2 con tiempo $T=\lceil T_*(1+u)^\kappa\rceil$ y tasa $8(1+u)/T$, primero para controlar $D_2$ por $D_1$ y luego $D_1$ por $B_z$. Los dos tamaños de partida $T_*$ se eligen por separado. Se aplican todas las condiciones de éxito de §1.2. Al elevar la fila $j$ del candidato en $J$ se pide aumento estricto de $M_J$, y al elevar $i$ se pide aumento estricto de $M_I$. En cualquiera de los ensayos, con probabilidad condicional al menos $1/2$ se obtiene el aumento deseado en ausencia del fallo original de tubo. Los demás fallos se restan con las estimaciones relativas recién probadas. El nuevo ganador de la lista elevada queda a distancia a lo sumo $C_0 T$ del candidato elevado. Los máximos $M_I,M_J$ aumentan en cantidades entre cero y $C_2 T^2$. Para esta última afirmación, si un máximo cambia, el ganador nuevo de esa lista tiene que realizarse usando alguna adición. Así los mismos controles sobre los orígenes, premios y gradientes de §1.2 acotan cada aumento, aunque sólo se haya pedido aumento estricto de una lista.

En el ensayo hacia $j$ se conserva por tanto $A_i(u')$ con $u'=u+C_2 T^3$, y el último ganador de $J$ está a distancia $\le C_0T$ de $j$. En el ensayo hacia $i$ se conserva $G\le z+u'$ y el último ganador $K$ de $I$ queda a distancia $\le C_0T$ de $i$. Al pasar a la ley original con densidad $Z_j$ o $Z_i$ de (DensidadTupla), la parte con densidad a lo sumo dos cuesta en el primer ensayo
$$
              C T(1+u')^{e_1}D_1
$$
por la suma en $j$, y en el segundo
$$
              C(1+T)^m(1+u')^\lambda B_z
$$
por la suma de los pesos en $i$ a distancia $\le C_0T$ de $K$.

Los errores de cada ensayo, incluidas las densidades mayores que dos, cuestan $\le C_r T^{-r}(1+u)^{e_2}D_2$ a cualquier orden $r$. Para precisar el cobro de la densidad en el primero, sumamos en el desplazamiento del candidato $j$ respecto del ganador $k$ de $J$. Conservamos $A_{ik}(u')$ y usamos (RecienteTupla) para la densidad del tubo de $k$ más ese desplazamiento. En el segundo, con $k=K$, sumamos en $i-k$ y en el ganador $l$ de $J$. Conservamos $A_{kl}(u')$ y cambiamos $w_i$ por $C(1+T)^m w_k$. Son $O(T)$ desplazamientos en ambos ensayos y el factor $(1+u')^{e_2}$ es de crecimiento polinómico en $T$. La integración en los niveles $x\ge2$ de la densidad usa el mínimo entre $C e^{-cT^\chi}$ y $C_a x^{-a}$ con $\chi=1-\alpha-2/\kappa>0$, como en §1.3. Se absorben todas las potencias de $T$ aumentando el orden de la cota.

Tras normalizar y tomar supremos se obtiene primero
$$
         D_2\le C(1+T_*)^{1+3e_1} D_1+C_r T_*^{-r}D_2 .
$$
Fijamos $T_*$ grande para concluir $D_2\le C' D_1$. En el segundo ensayo dividimos por $(1+u)^{e_1}$. Elegimos el orden de los errores mayor que $(e_2-e_1)/\kappa+r$ antes de tomar el supremo. Así, con su nuevo $T_*$,
$$
         D_1\le C(1+T_*)^{m+3\lambda} B_z+C_r T_*^{-r}D_2 .
$$
Fijamos el nuevo $T_*$ en función de $C'$ y concluimos $D_1+D_2\le C B_z$.

### 10.3. Una espera común para las dos listas

Para volver de $a$ a $b$ usamos (TransferirVecino) de [objetivo](objetivo.md) §70.1 con un ensayo simultáneo. En el tiempo propio del reflejado, a tiempo $-k$, $k\ge1$, seleccionamos un ganador con vecino en cada lista. Pedimos que ambos relojes marquen durante $(-k,-k+1]$. Dado el pasado hasta $-k$, la probabilidad es al menos $(1-e^{-1})^2$, permitiendo que los relojes coincidan. Sea $K_*$ el menor $k$ que acierta. Por condicionamiento en orden cronológico,
$$
              \mathbb P(K_*=k\mid\mathcal F_{-k})\le C e^{-c k}.
$$
La misma cuenta de fallos prueba finitud casi segura. En $K_*=k$ se tiene $M_D^a(0)\ge M_D^b(-k)+1$ para **ambas** listas $D=I,J$.

En el sumando de (TransferirRival) completamos $i$ con un ganador $j$ de $M_J^a(0)$. Acotamos por la suma sobre todas esas parejas. Para cada una, sea $r$ el máximo de los números de marcas cobrables hacia $i,j$ en $(-k,0]$. Como en (EsperaVecino), la probabilidad condicional dados los datos hasta $-k$ de $K_*=k$ y ese valor de $r$ es $\le C e^{-c(k+r)}$. Para $r\le16k$ se usa la cota de la espera y en el resto la cuenta de palabras hacia ambos extremos. Si $Y$ es el máximo de los módulos de los gradientes en tiempo $-k$ hasta $r$ filas a la derecha de $i,j$, las alturas de ambas filas en cero son a lo sumo sus valores en $-k$ más $V=r+(r+1)Y$. Por las dos desigualdades de máximos, en el corte $-k$ tenemos $A_{ij}(V)$ con vecino. En efecto cada déficit de candidato es a lo sumo $V$, y para el déficit entre máximos se usa $M_I^b(-k)-M_J^b(-k)\le M_I^a(0)-S_j^a(0)+V\le z+V$.

En $y\le Y<y+1$ tomamos $u=r+(r+1)(y+1)$ y usamos (GradienteRival) para cada una de las $2(r+1)$ posiciones posibles, con ajuste de la constante para incluir igualdad. Por estación de los gradientes, el costo total queda acotado por
$$
       C D_2\sum_{k\ge1,\ r,y\ge0}
             e^{-c(k+r+y)}(r+1)(1+r+(r+1)(y+1))^{e_2}\le C' B_z .
$$
Esto prueba (TransferirRival). En la espera no se ha supuesto que las dos listas tengan ganadores independientes.

### 10.4. Aplicación a la corona

En (TransferirRival) tomamos $I=[-N_*,N_*]\cap\mathbb Z$, $J=\{j\colon d\le|j|\le2d\}$, $g=h$ fijo y $w_i=(1+|i|)^{-3}$. Conservamos sólo el sumando de cero. El supremo en $B_z$ se mayoriza por
$$
            C_\lambda\sum_{l\ge0} 2^{-l\lambda}
                    \mathbb E_a[w_K\mathbf1_{\{G^b\le z+2^l\}}],
$$
dividiendo el parámetro $v$ en $[0,1]$ y las clases diádicas siguientes. En cada esperanza el costo con $|K|>d/4$ es a lo sumo $C d^{-3}$. Para $K=k$, $|k|\le d/4$, estrechamos al radio $40d$ desde $k$. Se conservan la victoria y un rival a déficit a lo sumo $z+2^l$ y distancia entre $3d/4$ y $9d/4$. Al usar las tres coronas de radios $\lfloor d/2\rfloor,d,2d$, en el sitio ganador $p_{40d}\wedge1=1$. Por traslación del directo y (RivalExacto), la norma dos en $h$ de la probabilidad para cada $k$ es a lo sumo
$$
                         C (1+z+2^l)/\sqrt{d W}.
$$
Los tamaños acotados se absorben en la constante. En el récord, los radios de las tres coronas están en $[c_1R^{3/7}/3,2R]$ para el índice avanzado. La prueba de §9 sigue válida hasta $2R$ porque (EscBi) conserva $w^{1/3}\le B_w\le\sqrt w$ y $R_w/R_W\le(w/W)^{2/3}$ para $1\le w\le W$, y (TubBi) sigue disponible para esos horizontes. No se usa el comentario sobre $W\ge t(d/R)^{1/\xi}$ cuando el radio supera $R$. Los tiempos correspondientes a las tres coronas son comparables a $W$ por (EscBi).

Sumamos en $k$ con los pesos integrables y luego en $l$, usando $\lambda>1$. El costo de $|K|>d/4$ queda absorbido pues $W\le d^{3/2}$. Resulta la cota en norma dos $C(1+z)/\sqrt{d W}$, como se afirmó en (RivalExactoSimple). $\square$

## 11. Costo relativo de un rival, uniforme en la lista fija

**Resultado bajo (CU).** En este apartado se puede tomar $b_i=a_i$ o $b_i=\max(a_i,a_{i+1})$ en las definiciones de §1. El directo es ahora una lista determinista $g$ cualquiera. Supongamos disponible en una ampliación compacta la potencia $q>2$ y pongamos
$$
             \xi_q=\frac{q+1}{2q},\qquad
      0<\sigma<\frac{1/\xi_q-1}{2}=\frac{q-1}{2(q+1)} .
$$
Para $d\ge1$ entero, $u,z\ge0$, sea
$$
 F_i(u,z,d)=\{S_i\ge M-u,\ \exists j\in I\colon
                               d\le |j-i|\le2d,\ S_j\ge M-z\}.
$$
Con los pesos y el ganador $J$ de §1 se cumple
$$
 \boxed{\displaystyle
    \mathbb E_a\sum_{i\in I} w_i\mathbf1_{F_i(u,z,d)}
         \le C(1+u)^D(1+z)d^{-\sigma}\,\mathbb E_a w_J .}
 \tag{RivalRelativo}
$$
Las constantes $C,D$ pueden depender de la potencia disponible, los compactos, $\sigma,m,C_w$, y son independientes de $g,I,d,u,z$. La cota complementa (RivalExacto). En la lista aleatoria de los tres perfiles, cuando $d$ es pequeño frente al tamaño global de la ventana, la ventaja ahora es la comparación con la probabilidad de ganar en la ventana global.

### 11.1. Ensayo en una banda separada

Tomamos $1+2\sigma<\tau<1/\xi_q$ y $\xi_q<\alpha<1/\tau$. Es suficiente tratar $d$ grande, pues para tamaños acotados se usa (CandidatosConPeso) con $r=1$. Trabajamos en el tiempo propio del reflejado, con tiempo terminal cero,
$$
    T=\lceil d^\tau\rceil,\qquad \lambda=d^\sigma/T.
$$
Consideramos primero la corona a la derecha de $i$. En el tramo de edad $0\le w\le T$ usamos la banda de puntos $(x,-w)$ dada por
$$
                  d/2\le x-i-v'(s)w\le5d/2.
$$
Su volumen $V$ es a lo sumo $C d T$. La corona izquierda usa el intervalo $[-5d/2,-d/2]$. Para cada $i$ hacemos un ensayo separado, con entrada ordinaria a tiempo $-T$ y relojes normales fuera de la banda. En la banda asignamos a cada marca de un Poisson de tasa uno una etiqueta uniforme independiente en $[0,1]$. Para $0\le r\le\lambda$ retenemos allí sólo las marcas de etiqueta mayor que $r$. Las anclas de la entrada se mantienen. El ambiente de parámetro $r$ tiene densidad respecto del ordinario
$$
             Z_i(r)=e^{r V}(1-r)^{N_i},
$$
con $N_i$ el conteo ordinario de la banda. Como $\lambda^2 V\le C d^{1+2\sigma-\tau}$, uniformemente en $r$ se cumple para algún $\chi>0$
$$
   \mathbb P\{Z_i(r)\notin[1/2,2]\}\le C e^{-c d^\chi},
       \qquad \mathbb E[Z_i(r)^a]\le C_a\quad (a\ge1).
 \tag{DensidadRival}
$$
Para el primer control se centra $\log Z_i(r)$, cuya media es $O(\lambda^2 V)$ en módulo. Si $r>0$, la desviación requiere $|N_i-V|\ge c/r$, y se usa la cota de Poisson con exponente $c\min((r^2 V)^{-1},r^{-1})$. Para $r=0$ la densidad es uno. El segundo control se sigue directamente de la transformada de Poisson.

Al éxito $F_i(u,z,d)$ con la corona elegida le añadimos que todos los óptimos a las filas $i,i+1$ eviten la banda y que todos los óptimos a las filas $j,j+1$ de esa corona estén dentro de la banda durante toda la losa. Denotemos por $A_i(r)$ el suceso reforzado en el ambiente de parámetro $r$. Las exigencias de tubo adicionales a $r=0$ cuestan, en la suma con pesos sobre $C_i(u)$, a lo sumo
$$
                  C_b d^{-b}(1+u)^{D_0}\mathbb E_a w_J
                    \qquad(b>0),
 \tag{FalloBandaRival}
$$
donde $D_0$ es un exponente de §1 para $r=1$ en la notación de los momentos. En efecto $D' T^\alpha+2<d/2$ para $D'$ fijo y $d$ grande. Se aplica (TuboTupla) con una tupla de longitud uno y se usa (CandidatosConPeso) para su constante $A$. En esa estimación también se puede probar el tubo hacia $i+v,i+v+1$ con cualquier $v$ determinista, conservando $C_i(u)$ en la suma. La cobertura de testigos de §1.1 sólo traslada las pruebas recientes de esa fila, y (RecienteTupla) admite cualquier evento reciente de probabilidad dada para cada $i$. La potencia previa en el argumento de tubos se toma aquí igual a $q$, admisible por hipótesis. Se suman $O(d)$ desplazamientos elevando antes el orden. Esto prueba (FalloBandaRival).

Los eventos $Z_i(r)<1/2$ sobre $C_i(u)$ cuestan lo mismo por (DensidadRival), (RecienteTupla) a duración $T$ y (CandidatosConPeso). También se tiene esa cota para el costo con factor $Z_i(r)\mathbf1_{\{Z_i(r)>2\}}$, integrando los niveles de la densidad como en §1.3. Uniformemente para cada $r$ fijo resulta
$$
 \begin{aligned}
   \mathbb E\sum_i w_i\mathbf1_{F_i^{\rm der}(u,z,d)}
       &\le 2\sum_i w_i\mathbb P(A_i(r))
                       + C_b d^{-b}(1+u)^{D_0}\mathbb E_a w_J,\\
     \sum_i w_i\mathbb P(C_i^{(\lambda)}(u))
       &\le C(1+u)^{D_0}\mathbb E_a w_J .
 \end{aligned}
 \tag{CambiarTasaRival}
$$
El superíndice $\mathrm{der}$ restringe la corona a la derecha y $C_i^{(\lambda)}$ usa el ambiente de tasa disminuida del propio ensayo de $i$. En la primera desigualdad se ha aplicado el cambio de medida al evento reforzado completo, incluyendo la condición de tubos. No se usa una cota sobre todas las densidades simultáneamente.

### 11.2. Duración de la competencia al variar la tasa

Pongamos $L_i=\int_0^\lambda\mathbf1_{A_i(r)}\,dr$, con el mismo Poisson etiquetado para todos los parámetros del ensayo de $i$. Si $A_i(r)$ ocurre, para todo $r'\ge r$ el puntaje en $i$ es el mismo. En efecto al borrar más puntos de la banda se conserva su trayectoria óptima y ningún puntaje aumenta. Por tanto
$$
                     \{L_i>0\}\subset C_i^{(\lambda)}(u).
$$
Estos eventos son medibles pues a lista y escala fijas la banda contiene un número finito de marcas.

Si $0\le r'<r\le\lambda$, condicionamos en la entrada, el exterior y los datos de etiquetas mayores que $r$ dentro de la banda. En $A_i(r)$ elegimos un rival a déficit $z$ y un óptimo hacia la fila que realiza su valor, ambos según esos datos. Al pasar a $r'$ se recupera sobre la trayectoria ocupada de ese óptimo un número Poisson de marcas de media $T(r-r')$, condicionalmente en dichos datos. Los puntos son cobrables allí por permanencia y la trayectoria está en la banda durante todo el tramo. Si además ocurre $A_i(r')$, el puntaje de $i$ coincide en ambos ambientes por el argumento anterior aplicado a $r'$. El rival en $r$ valía al menos ese puntaje menos $z$, y en $r'$ vale a lo sumo ese puntaje más $u$. En consecuencia,
$$
    \mathbb P(A_i(r')\cap A_i(r))
        \le \mathbb P(A_i(r))\,
                   \mathbb P\{\operatorname{Pois}(T(r-r'))\le u+z\}.
$$
La integral de $\mathbb P\{\operatorname{Pois}(x)\le u+z\}$ sobre $x\ge0$ vale $1+\lfloor u+z\rfloor$ por integración de la serie finita. Por Fubini
$$
             \mathbb E L_i^2\le
                   \frac{2(1+u+z)}{T}\ \mathbb E L_i.
$$
Aplicamos Cauchy–Schwarz con $\{L_i>0\}$ para obtener
$$
        \mathbb E L_i\le
                    \frac{2(1+u+z)}{T}\mathbb P(C_i^{(\lambda)}(u)).
$$
Al integrar la primera cota de (CambiarTasaRival) sobre $r$ y dividir por $\lambda$, usamos la segunda y $\lambda T=d^\sigma$. Sumando ambas orientaciones se prueba (RivalRelativo) con $D=D_0+1$. $\square$

### 11.3. Dos máscaras en una ventana grande

Escribamos $\pi_n(h)$ para la probabilidad dada $h$ de que cero sea el último ganador en $[-n,n]$ con una máscara ordinaria independiente, en cualquiera de las dos convenciones. Sea
$$
        f_n=\mathbb E_h\pi_n(h)^2.
$$
Se puede usar también la probabilidad de ganar permitiendo todos los empates en cero. Para $n$ grande y $r\in[1,n]$ entero escribimos $Q_{n,r,z}(h)$ para la probabilidad condicional de que cero gane y haya un rival a distancia entre $r$ y $2r$ a déficit $z$, en la misma ventana. Entonces para cualquier $m>1$ fijo
$$
       \boxed{\displaystyle
          \|Q_{n,r,z}\|_2\le C (1+z) r^{-\sigma}
                              \big(\sqrt{f_{\lfloor n/2\rfloor}}+n^{-m}\big).}
 \tag{RivalDosEscalas}
$$
En efecto, a $h$ fijo usamos (RivalRelativo) con $u=0$, $w_i=(1+|i|)^{-m}$ y conservamos el sumando de cero. El último ganador en $k$, $|k|\le n/2$, lo sigue siendo al estrechar al radio $\lfloor n/2\rfloor$ desde $k$. Por traslación del directo se paga en cada uno la misma norma $\sqrt{f_{\lfloor n/2\rfloor}}$ como máximo. Para los demás basta que el peso sea $\le C n^{-m}$ y que el último ganador sea único. La suma de los pesos y la desigualdad triangular dan la cota, válida aun si en $Q$ se admite cualquier empate central.

## 12. Un concurso de máximos por bloques

**Reducción bajo (CU).** Combinamos los dos precios del mismo rival. El control relativo se usa para radios pequeños y el absoluto para radios grandes. El resultado reduce la cantidad de información de [objetivo](objetivo.md) §75 y admite tanto la versión con vecino como la de tres perfiles originales sin vecino. Escribamos
$$
 \begin{aligned}
   \beta(q)&=3(q-1)/(q+1),&\quad \alpha_q&=2/(q+1),\\
   s_q&=(q-1)/(2(q+1)),&\quad \lambda_q&=1+s_q=(1+1/\xi_q)/2,\\
   \rho_q&=\frac{\beta(q)}2(1-s_q/\alpha_q)
                  =\frac{3(q-1)(5-q)}{8(q+1)},&
   \rho_*&=\max_{2\le q\le p}\rho_q .
 \end{aligned}
$$
Para $2<p\le3$, fijamos
$$
                    \rho_*<\theta<1/2 .
$$
En particular $\rho_*\le3-3\sqrt3/2<0.402$. Se deriva $-q+7-12/(q+1)$ para localizar el máximo de $(q-1)(5-q)/(q+1)$ en $q=\sqrt{12}-1$ sobre $[2,3]$.

### 12.1. Una partición determinista y tres palabras

Sea $L=\lceil n^\theta\rceil$. En $[-L,L]$ los bloques son los sitios individuales. Para $d=2^l L<n$, $l\ge0$, en cada rama de $d<|j|\le\min(2d,n)$ hacemos bloques de
$$
                              \ell_d=\lceil d/L\rceil
$$
sitios consecutivos desde el interior hacia afuera, con el último eventualmente más corto. Hay $O(n^\theta\log(2+n))$ bloques en total.

Las tres listas son $h_j,b_j^1,b_j^2$ como en [objetivo](objetivo.md) §75, o bien $h_j,h^1_{-j},h^2_{-j}$ como en §70. Se usan perfiles ordinarios independientes de la misma pendiente $s$. Se ancla cada lista por separado en cero, restándole su valor allí. Al directo anclado le sumamos $\lfloor sj\rfloor$ en el sitio $j$. A las otras dos listas ancladas les restamos $\lfloor sj\rfloor$ en ese sitio. Las sumas en una fila y el ancla central se conservan.

Cada lista comunica los máximos **después de ese centrado** en todos los bloques, con una palabra de excepción si el módulo de alguno supera $n^2$. El número de bits por lista está acotado determinísticamente por $C n^\theta\log^2(2+n)$. Se pueden guardar los máximos como enteros con signo y un indicador de excepción. La probabilidad de excepción es $O_r(n^{-r})$ para todo $r$, uniformemente en el compacto, por [F] (EspP) y unión sobre los sitios. Para la lista con vecino basta aplicar esa cota al reflejado hasta radio $n+1$.

Una excepción determina fracaso. En ausencia de excepciones añadimos en cada bloque el máximo del directo y el máximo de la segunda lista, y luego hacemos la otra prueba con el mismo directo y la tercera lista. En la versión sin vecino se pide que **todas esas sumas sean no positivas**. En la versión con vecino se exige además desigualdad estricta en los bloques de sitios estrictamente positivos, para elegir el último ganador. Es decir, se permite que en un mismo bloque los dos máximos se realicen en filas diferentes.

**Teorema.** Bajo (CU), en cada una de las dos versiones, con la partición fija elegida arriba y con uniformidad local,
$$
      \boxed{\displaystyle \text{potencia }p\quad\Longleftrightarrow\quad
                \mathbb P\{\text{éxito en las dos pruebas}\}
                            \le C_{K,p,\theta} n^{-\beta(p)}.}
 \tag{ConcursoPorBloques}
$$
En el extremo se puede tomar $\theta$ estrictamente entre $3-3\sqrt3/2$ y $0.402$ para tener **$O(n^{0.402})$ bits por lista** y la estimación buscada $O_K(n^{-3/2})$. Esto describe la cantidad de información transmitida. Para producir los máximos se puede tener que recorrer todas las filas.

### 12.2. Prueba mediante los dos controles de rivales

Con $\pi_n$ de §11.3 elegimos los empates como en el concurso, todos en la versión sin vecino y el último ganador en la versión con vecino. Ponemos $\bar\pi_n(h)$ para la probabilidad de éxito de la primera prueba dado el directo, contando el fracaso por excepción en cualquiera de las dos listas. Por independencia condicional la probabilidad de éxito de las dos pruebas es $\|\bar\pi_n\|_2^2$. Tenemos $\bar\pi_n\le\pi_n$, pues el máximo de la suma en un bloque no supera la suma de los máximos. La necesidad se deduce de (DosSumas) o (TresRectas) de [objetivo](objetivo.md) §§69–70.

Para la suficiencia, sea $2<q\le p$ una potencia disponible en una ampliación compacta. Sean $\epsilon>0$ pequeño y
$$
           z_d= C n^\epsilon\ell_d^{\alpha_q}
                    \le C' n^{\epsilon-\theta\alpha_q} d^{\alpha_q}.
$$
Excepto en un suceso de probabilidad $O_r(n^{-r})$ para todo $r$, en cada bloque del tramo de radio $d$ la oscilación del directo centrado $h_j+sj$ y la del reflejado centrado $a_j-sj$ son $\le z_d$. Se usa [F] (EspP) para las parejas de sitios a distancia a lo sumo $\ell_d$ y unión sobre $O(n^2)$ parejas. Vale también para $b_j-sj$, por los dos vecinos. El centrado entero de §12.1 da por tanto oscilaciones a lo sumo $z_d+1$ en cada bloque.

Si el directo y una máscara ganan originalmente en cero a radio $80n$ y falla su prueba a radio $n$, fuera de las excepciones debe haber un bloque exterior donde la suma de máximos alcanza por lo menos cero. Esto incluye el empate decidido contra el origen. En la fila que realiza el primer máximo el puntaje original era al menos $-z_d-1$ porque el segundo máximo pierde a lo sumo $z_d+1$ en el bloque. En el centro las listas se leen exactamente. Por tanto
$$
     \|(\pi_{80n}-\bar\pi_n)^+\|_2\le C_r n^{-r}
           +\sum_{d=2^lL<n}\|Q_{80n,d,z_d+1}\|_2 ,
 \tag{PerdidaBloques}
$$
por Jensen en las excepciones y la desigualdad triangular. Las banderas de excepción y los datos del concurso no dependen de $q$ ni de $\epsilon$.

Para cada $0<\sigma<s_q$ el sumando está acotado por
$$
        C n^{\epsilon-\theta\alpha_q} d^{\alpha_q}
                     \min\{ d^{-\sigma} n^{-\beta(q)/2},\
                                       d^{-\lambda_q}\}.
 \tag{DosPrecios}
$$
La primera cota es (RivalDosEscalas), con $f_{40n}\le C n^{-\beta(q)}$ por la potencia disponible. Para la segunda se usa (RivalExactoSimple) si no hay vecino o (RivalExacto) con $a_*=1$ si lo hay, ya que en una victoria el incremento es al menos uno. Se cumplen $80n\ge41d$ y $W=d^{1/\xi_q}$. Los términos constantes del déficit se absorben en $z_d$.

Sea $\Delta=\theta-\rho_*>0$. En $d\le n^{\beta(q)/2}$ se usa la primera cota. La potencia de $d$ es positiva y al sumar en $d$ diádicos se paga a lo sumo
$$
    C n^{-\beta(q)/2}\,
      n^{\epsilon-\alpha_q(\theta-\rho_q)
                         +(s_q-\sigma)\beta(q)/2}.
$$
En $d\ge n^{\beta(q)/2}$ se usa la segunda. Ahora la potencia de $d$ es negativa y se paga lo mismo sin el término $(s_q-\sigma)\beta(q)/2$, porque $\lambda_q=1+s_q$. Elegimos $\epsilon>0$ y $s_q-\sigma>0$ tan pequeños que su suma sea menor que $\Delta/4$, usando $\beta(q)/2\le3/4$ y $\alpha_q\ge1/2$. Resulta
$$
          \|(\pi_{80n}-\bar\pi_n)^+\|_2
                           \le C n^{-\beta(q)/2-\Delta/4}.
 \tag{GananciaBloques}
$$
En particular, bajo la cota de (ConcursoPorBloques) se obtiene
$$
    \|\pi_{80n}\|_2\le C\left(n^{-\beta(p)/2}
                           +n^{-\beta(q)/2-\Delta/4}\right).
$$
Por monotonía en el radio y (DosSumas) o (TresRectas), se puede pasar a la potencia $q'$ que cumple $\beta(q')=\min\{\beta(p),\beta(q)+\Delta/2\}$. El número de pasos es finito y se acota en términos de $p,\theta$. Se reservan las ampliaciones compactas desde el principio, se arranca con [G] (Pol) y se itera como en §7.3. Queda demostrado (ConcursoPorBloques). $\square$

### 12.3. Sólo lecturas en sitios deterministas del directo

Si interesa la información del directo común en dos réplicas, en lugar de comunicar máximos de bloques se puede consultar en cada bloque solamente la altura anclada del primer sitio en orden espacial. Sea $\mathcal S_n$ la información de estos valores exactos. Se puede también sustituir toda la palabra por una palabra de excepción si algún valor tiene módulo mayor que $n^2$. En cualquiera de los casos
$$
    \boxed{\displaystyle
       \text{potencia }p\quad\Longleftrightarrow\quad
        \mathbb E\Big(\mathbb E[\pi_n(h)\mid\mathcal S_n]\Big)^2
                           \le C_{K,p,\theta} n^{-\beta(p)} .}
 \tag{MuestraPorBloques}
$$
Aquí todas las máscaras son ordinarias y se integran sin codificarlas. La necesidad es Jensen. Para la suficiencia tomamos dos directos $h,h'$ condicionalmente independientes dado $\mathcal S_n$, y comparamos los concursos con la misma máscara, como en §6. A potencia disponible $q$, fuera de excepciones de costo arbitrariamente pequeño, en todo bloque de la corona de radio $d$ las dos alturas difieren en cada fila a lo sumo en $2z_d$ por la lectura común y las oscilaciones centradas de §12.2. Coinciden en el centro. Así
$$
    \pi_{80n}(h)\le \pi_n(h')+E,\qquad
           \|E\|_2\le C n^{-\beta(q)/2-\Delta/4}
$$
por (PerdidaBloques)–(GananciaBloques) con $2z_d$ en el déficit. Multiplicando por $\pi_{80n}(h)$, tomando esperanzas y usando $\pi_{80n}(h)\le\pi_n(h)$ en el primer producto de la derecha, resulta
$$
       \|\pi_{80n}\|_2^2
       \le \mathbb E\Big(\mathbb E[\pi_n(h)\mid\mathcal S_n]\Big)^2
                     +\|\pi_{80n}\|_2 C n^{-\beta(q)/2-\Delta/4}.
$$
Se absorbe la mitad de la energía y se itera igual que en §12.2. La versión con excepción tiene $O(n^{0.402})$ bits deterministas al elegir $\theta$ como en §12.1.

**Alcance.** La mejora de la potencia en §12.2 es condicional a una estimación de persistencia para las palabras cortas. En el extremo, la potencia tres implicaría (Objetivo) por [I] (Vacio). No se conoce aún la cota $O_K(n^{-3/2})$ para el concurso ni para la proyección en esta muestra.

## 13. Primeras pérdidas de una victoria y una obstrucción browniana

**Intento descartado como argumento general.** Para las probabilidades condicionales $\pi_n$ del concurso ordinario de §11.3, definimos $D_n=\pi_n-\pi_{n+1}\ge0$. El evento de primera pérdida tiene un competidor en uno de los dos bordes nuevos. En principio permite estudiar un sitio concreto de la corona en lugar de preguntar por cualquier rival. Para OSBD, $f_n=\mathbb E\pi_n^2$ tiende a cero por [G] (Pol) y [objetivo](objetivo.md) §§69–70. Se tiene exactamente
$$
       f_n=\sum_{k\ge n}\mathbb E[(\pi_k+\pi_{k+1})D_k].
$$
Si se pudiera usar
$$
               \sum_{n\le k<2n}\|D_k\|_2\le C n^{-3/4},
 \tag{SumaPerdidas}
$$
la desigualdad triangular en norma dos y la suma diádica darían $\sqrt{f_n}\le C'n^{-3/4}$. Bastaría en particular $\mathbb E D_k^2\le C k^{-7/2}$. El riesgo es que el cuadrado de la probabilidad de **dos pérdidas simultáneas** tenga un comportamiento distinto del producto en la fórmula exacta.

### 13.1. Tres procesos bilaterales independientes

Sean $H,A^1,A^2$ movimientos brownianos estándar bilaterales e independientes, con valor cero en el origen y semiejes independientes. En este apartado usamos
$$
      \pi_n(H)=\mathbb P\{H(v)+A^1(-v)\le1
                         \text{ para todo }|v|\le n\mid H\}.
$$
Usamos una tolerancia unitaria para el concurso en tiempo continuo. En esta ley auxiliar
$$
       \boxed{\displaystyle
          \mathbb E\pi_n^2\asymp n^{-3/2},
           \qquad \mathbb E(\pi_n-\pi_{n+1})^2\asymp n^{-13/4}.}
 \tag{PerdidasBrownianas}
$$
Por tanto la suma de (SumaPerdidas) es del orden de $n^{-5/8}$ y excede el orden pedido en un factor $n^{1/8}$. El ejemplo no es un equilibrio de OSBD. Muestra que la cota de persistencia buscada por sí sola no da esa cota para las primeras pérdidas, incluso en un ejemplo con incrementos gaussianos independientes.

### 13.2. Supervivencia y retorno en el ángulo

Al desintegrar el cuadrado en las dos máscaras independientes, en cada semieje las dos diferencias $1-H(v)-A^i(-v)$ tienen matriz de covarianza por unidad de tiempo
$$
                   \Sigma=\begin{pmatrix}2&1\\1&2\end{pmatrix}.
$$
Tras aplicar $\Sigma^{-1/2}$ se obtiene un browniano estándar plano $B$ desde $x=\Sigma^{-1/2}(1,1)^\top$ en el cono $C=\Sigma^{-1/2}(0,\infty)^2$, de ángulo $\vartheta=2\pi/3$. Las normales interiores unitarias tienen producto escalar $1/2$. Denotamos por $\tau$ la salida. Los contactos exactos con el borde se tratan por continuidad y la salida inmediata de un semiplano desde su frontera. Los dos semiejes son independientes, por lo que $f_n=\mathbb P_x(\tau>n)^2$.

Ponemos $b=\pi/\vartheta=3/2$, $\mathcal H(r,\phi)=r^b\sin(b\phi)$ en polares desde un borde. Como en [tercer contacto](tercer_contacto.md) §3, por la ecuación armónica y la regla de Itô,
$$
  \mathbb E_y[\mathcal H(B_t)\mathbf1_{\tau>t}]=\mathcal H(y),\qquad
  \mathbb E_y[\mathcal H(B_t)|B_t|^2\mathbf1_{\tau>t}]
                =\mathcal H(y)(|y|^2+(2+2b)t).
$$
Se localiza en anillos y se pasa al límite por los momentos gaussianos del máximo a horizonte fijo y la anulación continua de $\mathcal H$ en el borde. La segunda fórmula muestra que, desde $x$ fijo, para $t\ge1$ y $D$ grande queda al menos $\mathcal H(x)/2$ de la primera esperanza con $|B_t|\le D\sqrt t$. Por tanto $\mathbb P_x(\tau>t)\ge c t^{-b/2}$.

Para el sentido superior escribimos $a(y)$ para la distancia mínima a las dos rectas que soportan los bordes del cono. Se tiene $\mathcal H(y)\ge c a(y)^b$ en el cono por la expresión angular, pues $\sin(b\phi)$ domina una constante por la distancia angular al borde y $b\ge1$. La contribución de $a(B_t)\ge\epsilon\sqrt t$ a la probabilidad de supervivencia es a lo sumo $C\epsilon^{-b}t^{-b/2}\mathcal H(y)$ desde $y$. En el complemento se requiere supervivencia hasta $t/2$, y desde cualquier posición allí la probabilidad de quedar a distancia $\le\epsilon\sqrt t$ de alguna recta a tiempo $t$ es $\le C\epsilon$ por la densidad normal. Resulta
$$
 \mathbb P_y(\tau>t)\le C\epsilon^{-b}t^{-b/2}\mathcal H(y)
                          +C\epsilon\,\mathbb P_y(\tau>t/2).
$$
Tomando $2^{b/2}C\epsilon<1$ se itera indefinidamente hasta obtener $\mathbb P_y(\tau>t)\le C' t^{-b/2}\mathcal H(y)$. Esto prueba la primera estimación de (PerdidasBrownianas).

Sea $q_t(y,z)$ la densidad de transición en el cono con absorción. Es la densidad gaussiana libre por la probabilidad de supervivencia de un puente entre los dos puntos. Esta representación da simetría y la identidad de composición, por reversión y desintegración en tiempos intermedios. Por composición en $t/2$ y Cauchy–Schwarz en la bola de radio $D\sqrt t$ de la estimación anterior,
$$
         q_t(x,x)=\int_C q_{t/2}(x,y)^2\,dy
               \ge \frac{c\mathcal H(x)^2}
                           {\int_{C\cap\{|y|\le D\sqrt t\}}\mathcal H(y)^2\,dy}
               \ge c' t^{-1-b}.
$$
Para $v\in C$, $|v|\le1$, la supervivencia de un puente de $x$ a $x+v$ domina la de un puente de $x$ a $x$, pues se le añade la función $u\mapsto uv/t$ y el cono es convexo y cerrado bajo sumas. La razón de las densidades libres es $\exp(-|v|^2/(2t))$. En particular $q_t(x,x+v)\ge c t^{-1-b}$ para $t\ge1$ en esa región de área positiva.

### 13.3. Dos pérdidas en el mismo paso

En un semieje, la probabilidad de supervivencia conjunta hasta $n$ y pérdida de **ambas** restricciones en el tramo siguiente de longitud uno es del orden de $n^{-1-b}$. Para la cota inferior basta terminar en la región $x+v$ recién indicada. Desde ese conjunto acotado hay probabilidad separada de cero de que ambas coordenadas originales sean negativas una unidad después. Para la cota superior, componiendo en tres partes iguales, con la densidad gaussiana libre en la central, se obtiene
$$
       q_n(x,y)\le \frac Cn
               \mathbb P_x(\tau>n/3)\mathbb P_y(\tau>n/3)
                 \le C n^{-1-b}\mathcal H(y).
$$
Desde $y$ la probabilidad de perder ambas restricciones en tiempo uno es a lo sumo $C e^{-c|y|^2}$, por la norma de $\Sigma^{1/2}y$, la positividad de sus dos coordenadas y la cola del máximo browniano. Al integrar se obtiene la cota anunciada.

Para cubrir también las pérdidas en semiejes distintos, la probabilidad de supervivencia conjunta hasta $n$ y de perder **alguna** restricción en ese semieje durante el paso siguiente es a lo sumo $C n^{-1-b/2}\sqrt{\log(2n)}$. En efecto en la estimación por tres tramos se puede usar $\mathbb P_y(\tau>n/3)\le C a(y)/\sqrt n$ por reflexión en el semiplano más próximo. A partir de $y$, salir en tiempo uno cuesta $\le C e^{-c a(y)^2}$. En $|y|\le D\sqrt{n\log(2n)}$ se integra el producto usando coordenadas paralela y normal a la recta más próxima. El factor $a(y)e^{-c a(y)^2}$ es integrable en la normal y la longitud paralela es $O(\sqrt{n\log(2n)})$. El exterior tiene costo menor por la cola gaussiana libre tomando $D$ grande fijo.

En la expansión de $\mathbb E D_n^2$ ambos concursos tienen que sobrevivir hasta $n$ en los dos semiejes. Si las dos pérdidas se producen en el mismo semieje el costo es del orden de $n^{-1-b}n^{-b/2}=n^{-13/4}$, suficiente también para el minorante. Si se producen en semiejes distintos, la cota anterior al cuadrado da $O(n^{-2-b}\log(2n))$, de orden menor. Se concluye (PerdidasBrownianas). $\square$

**Consecuencia para el método.** Para obtener la tasa por las primeras pérdidas convendría controlar directamente el producto de una victoria y una pérdida, con las dos máscaras. El reemplazo de su esperanza por el producto de las dos segundas normas ya pierde potencia en este ejemplo.
