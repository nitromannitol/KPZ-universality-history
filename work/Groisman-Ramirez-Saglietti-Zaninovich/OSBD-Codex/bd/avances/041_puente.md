# 041 · Predicción no lineal desde el exterior de un intervalo

14 de diciembre de 2026, versión 1. BD lateral clásico en la recta, ley ordinaria de los gradientes del equilibrio minimizante $\nu^r$ a pendiente interior. Usamos 001 v2 §§1–3, 007 v2 §§1–3, 016 v1 §§1–2, 019 v1 §§1–2, 025 v2 y 031–034 v1. La información exterior incluye la diferencia total entre los dos extremos del intervalo. Se estima la altura de un punto interior. Los predictores pueden ser funciones medibles arbitrarias de esa información.

## 1. Experimento de predicción

Para $n\ge1$ fijemos $h_0=0$ y $h_i$ con los gradientes de equilibrio. Escribimos
$$
 \begin{aligned}
             X_n&=h_n+rn=-S_n^r,\qquad
          \mathcal E_n=\sigma(h_i:\ i\le0\ \text{o}\ i\ge2n),\\
               p_n&=\mathbb E\sup_z\mathbb P(X_n=z\mid\mathcal E_n),\\
               V_n&=\mathbb E\operatorname{Var}(X_n\mid\mathcal E_n).
 \end{aligned}
$$
El soporte de $X_n$ está en $rn+\mathbb Z$. Así $p_n$ es la mejor probabilidad de acertar el valor exacto desde el exterior. En efecto se elige el primer maximizador en una enumeración fija de ese conjunto. También es la esperanza de la función $\mathcal Q$ de 019 aplicada a la ley condicional, pues un intervalo de longitud $b$ contiene a lo sumo $1+b$ átomos posibles. El error $V_n$ es el menor error cuadrático medio sin restricción de linealidad.

Si $[\alpha_-,\alpha_+]=\partial v(r)$ y $D=\alpha_+-\alpha_-$, entonces
$$
  \limsup_{n\to\infty}p_n\sqrt{\log n}
                       \le \sqrt{D/(2\pi)},\qquad
  \liminf_{n\to\infty} V_n/\log n
                       \ge v(r)^2/D .
 \tag{245}
$$
Se entiende infinito en la segunda fórmula si $D=0$. Esto incluye la pendiente cero, donde $D=2c_*$. Las cotas con $\partial v(r)$ de la pendiente límite son válidas también para pendientes interiores convergentes a $r$.

## 2. Separación de las observaciones

Realicemos el perfil por evolución desde el equilibrio hasta un tiempo $T$, con ancla al inicio, y al final restemos $h_0(T)$ para formar los datos exteriores. En una región determinista $A$ de la losa reemplacemos los relojes por copias frescas. Con una tilde indicamos las lecturas en la copia, donde se conservan la misma entrada y todos los relojes fuera de $A$. Si $Z$ es una función de los datos exteriores con ancla final, pongamos $Z'$ igual a $\widetilde h_0(T)$ más esa función evaluada en los datos de la copia. La variable $Z'$ es independiente de los relojes originales en $A$. En el evento donde coinciden las alturas de todos los sitios exteriores **antes de reanclar**, se tiene
$$
                 X_n-Z=h_n(T)+rn-Z'.
 \tag{246}
$$

Para (245) tomemos $T=n/8$ y $A=\{|i-n|\le n/3,\ 0<s\le T\}$. La probabilidad de fallo de la coincidencia es exponencial en $n$. En efecto, para alterar una de las alturas hace falta en al menos una de las dos realizaciones un camino desde esa banda hasta cero o hasta $2n$ en duración $\le T$. Basta llegar a una de esas fronteras, aun cuando el sitio de lectura esté mucho más lejos. Por los alcances de Poisson de 001 §1, incluso partiendo en tiempo cero desde cualquiera de los sitios de la banda, la probabilidad total es $C e^{-b n}$. El mismo argumento incluye empates y cambios de acceso.

En $A$ consideremos el peso $w_i(s)=1/u$ para $u=T-s\in[1,\theta T]$ y $(n-i)/u\in[\alpha_--\zeta,\alpha_++\zeta]$, y cero fuera, con $0<\zeta<1$ y $\theta$ de (108). El peso cabe en la banda. Sea $Z_w$ su conteo compensado. Su varianza es $(D+2\zeta)\log n+O(1)$ y su parte positiva tiene media asintótica a la raíz de esa varianza dividida por $\sqrt{2\pi}$, por el argumento de (107).

Para $Z$ el predictor de acierto máximo, se aplica (106) a $h_n(T)+rn-Z'$ en el intervalo puntual cero, con la función recortada de altura uno. En efecto $Z'$ no cambia al insertar en el soporte del peso y el recorte es creciente. Por (108) la suma integrada de las probabilidades de que un óptimo deje la banda en un corte, con medida $du/u$, es acotada. Pues en ese caso al menos una inserción exterior ganaría una unidad en la altura en ese corte. Se obtiene
$$
        \log(\theta T)(p_n-C e^{-b n})-O(1)
                        \le \mathbb E Z_w^+ .
$$
La primera cota de (245) se sigue dejando $\zeta\downarrow0$.

Tomemos ahora $Z=\mathbb E(X_n\mid\mathcal E_n)$. Al añadir una marca en el soporte de $w$ la diferencia a la derecha de (246) responde igual que la altura en $n$. En cada corte la masa media de respuesta es $v(r)$ por 016 §2. De ahí, por (108),
$$
  \mathbb E[(h_n(T)+rn-Z')Z_w]\ge v(r)\log(\theta T)-O(1).
$$
Para sustituir la diferencia por $X_n-Z$, el coste en la covarianza es exponencialmente pequeño. En efecto las dos diferencias tienen cuarta norma $O(n)$ por los momentos de gradientes, la corriente hasta $T=n/8$ y Jensen condicional, también para el predictor de la copia que tiene la misma ley. Basta Hölder con la segunda norma de $Z_w$ y la probabilidad del fallo. Se aplica Cauchy a $X_n-Z$ y se envía $\zeta$ a cero. Ésta es la segunda cota de (245). La versión secuencial utiliza la de (108) y continuidad de $v$.

## 3. Contribuciones de varias edades

Supongamos (168) en un compacto ampliado como en 032. Para $N\ge N_0$ real tomemos
$$
 \begin{aligned}
 h_N&=A_0\ell(N)^{3/2}/\sqrt N,\quad
       \omega_N=\mu([r-h_N,r+h_N]),\\
 \Sigma(N)&=\sum_{\substack{k\ge0\\N_k=N2^{-k}\ge N_0}}
                         1/\omega_{N_k}.
 \end{aligned}
$$
Con constantes fijas $A_0,N_0$ suficientemente grandes se obtiene, para $n$ grande,
$$
                  V_n\ge c\Sigma(n) .
 \tag{247}
$$
Más precisamente, para $a\ge1$, $N_0\le N\le n$ con $aN\le a_* n$, $p\ge1$ fijo, $b\ge0$,
$$
 \mathbb E\sup_x\mathbb P\{X_n\in[x,x+b]\mid\mathcal E_n\}
         \le C_p a^{-p}+C(1+b)\sqrt{a/\Sigma(N)} .
 \tag{248}
$$
Se puede prefijar $a_*\ge1$ antes de elegir $A_0,N_0$. La constante del primer término es independiente de $a_*$.

Para cada $m=N_k$ tomemos $T_m=\gamma m/\omega_m$ y $R_m=\ell(T_m)^3/h_m^2+T_m\omega_m$. Por (184) los tiempos son grandes y a lo sumo polinómicos en $m$. Como en 034 §2, elegimos $A_0$ grande, $\gamma$ pequeña y $N_0$ grande para que (182) valga a cada escala, $R_m<m/(10a_*)$ y $T_{m/2}\le T_m/2$ al estar ambas incluidas. La última desigualdad sale de la monotonía de $h_m$ para $m$ grande.

Realicemos (246) con $T=T_N$ y
$$
              A=\{(i,s):|i-n+c(T-s)|\le n/3,\ 0<s\le T\}.
$$
Para ambas realizaciones, original y copia, pedimos en cero y $2n$ que los óptimos estén en sus respectivas franjas de radio $aR_N\le n/10$. La probabilidad de fallo es $\le C_p a^{-p}$ por (182). Entonces todos los sitios exteriores conservan sus alturas antes del reanclaje. En efecto, en cada realización por separado se pueden elegir en todos los destinos los recorridos consistentes izquierdos de 016 §1. El elegido para cualquier $i\le0$ nunca está a la derecha del de cero, y el de $i\ge2n$ nunca a la izquierda del de $2n$. Ninguno visita $A$, con ambos lados de cada salto incluidos. Así en cada realización el máximo de cada destino exterior se logra sin usar marcas de $A$, y los máximos restringidos son los mismos. No se emplea una unión sobre la cantidad de destinos exteriores.

Para cada $m$ usemos peso $1/R_m$ en las edades $u=T-s\in[T_m/2,T_m)$ y sitios $|i-n+cu|\le aR_m$. Todos los pesos están en $A$ y las bandas de edades son disjuntas. Escribamos $w$ para su suma y $D_*=\sum_m T_m/R_m$. Se tiene $D_*\ge c\Sigma(N)$ pues $R_m\le m/10$, y $\mathbb E Z_w^2\le C a D_*$. A edad inicial $T_m$ hay un perfil estacionario independiente de los relojes posteriores. Por tanto salvo probabilidad $\le C_p a^{-p}$ hay un óptimo hacia $n$ en esa losa final dentro de su franja de radio $aR_m$ por (182). Tal ruta se prolonga a un óptimo de la experiencia completa hacia el pasado.

Tomemos para $Z$ el extremo izquierdo de un intervalo de longitud $b$ de máxima probabilidad condicional. Existe una elección medible pues se pueden usar inicios en $rn+\mathbb Z$ y las probabilidades tienden a cero al alejarse. Apliquemos (106) al recorte en $[0,b]$ de $h_n(T)+rn-Z'$ como en §2. A cada escala basta restar del éxito de predicción el fallo exterior compartido de (246) y el fallo de la franja a esa escala. Los costes se suman con pesos $T_m/(2R_m)$. No se requiere éxito simultáneo de la localización en todas las escalas. Resulta
$$
 \frac{D_*}{2}\big(\mathbb P\{X_n\in[Z,Z+b]\}-C_p a^{-p}\big)
                         \le C(1+b)\sqrt{aD_*},
$$
lo que prueba (248). La constante $C_p$ sólo usa un número acotado de aplicaciones de (182) por escala y es uniforme en sus parámetros.

Elegimos $p=2$, $a=a_*$ fijo suficientemente grande para que el primer término de (248) sea menor que $1/4$, y $N=n$. Como $\omega_m\le2$, $\Sigma(n)$ tiende a infinito. Se toma $b=\epsilon\sqrt{\Sigma(n)}$ con $\epsilon$ suficientemente pequeña para que el segundo término también sea menor que $1/4$ a $n$ grande. Centrar el intervalo en la media condicional da (247).

Bajo (176) con exponente $\alpha>0$, las secantes como en 034 §3 dan $\Sigma(N)\ge c N^{\alpha/2}\ell(N)^{-3\alpha/2}$. Por (247) y por (248) con $b=0$, $a=n^\delta$ y $N=n/a$, eligiendo primero $\delta>0$ pequeño y luego $p$ grande como en (200), se obtiene
$$
          V_n\ge c n^{\alpha/2}\ell(n)^{-3\alpha/2},\qquad
          p_n\le C_\epsilon n^{-\alpha/4+\epsilon}
                            \quad (\epsilon>0).
 \tag{249}
$$
Así se puede usar $\alpha=1$ en casi toda pendiente interior. Todas las cotas para este experimento se mantienen al dar al predictor menos información, en particular sólo los gradientes de la semirrecta izquierda. Con la información de la semirrecta derecha se traslada o refleja la construcción. Una pregunta distinta es conocer **todos** los gradientes salvo los de un bloque y predecir la suma de ese mismo bloque. En el experimento de esta nota quedan sin observar los gradientes a ambos lados del punto interior, y se conoce la suma de los $2n$ gradientes.
