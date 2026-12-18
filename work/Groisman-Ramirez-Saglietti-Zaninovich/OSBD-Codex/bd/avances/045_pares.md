# 045 · Adelantamientos entre dos clases de discrepancias

14 de diciembre de 2026, versión 1. BD bilateral lateral a tasa uno en la recta, con tres equilibrios minimizantes ordenados y conjuntamente estacionarios bajo los mismos relojes. Usamos 001 v2 §§1 y 4, 007 v2 §§1–3, 016 v1 §1, 022 v1 §1, 024 v1 §1 y 025 v2 §§1–4. Se adapta el argumento de avances/objetivo_2/forma/adelantar.md §§1–2 de la línea a densidad fija, copia del 14 de diciembre. Aquí hay desplazamientos de ambos signos y dos clases pueden cruzarse simultáneamente en una sola marca.

## 1. Movimiento de las etiquetas

Fijemos $r_1<r_2<r_3$ en un compacto interior. Los tres equilibrios se obtienen conjuntamente como funciones del mismo pasado por 007, con orden de gradientes. Sean
$$
 \begin{aligned}
    a_i&=\eta_i^2-\eta_i^1,\qquad b_i=\eta_i^3-\eta_i^2,\\
    \alpha&=r_2-r_1,\quad \beta=r_3-r_2,\quad
    u_a=\frac{v(r_2)-v(r_1)}\alpha,\quad
    u_b=\frac{v(r_3)-v(r_2)}\beta .
 \end{aligned}
$$
Hay $a_i,b_i$ unidades de dos clases en cada sitio de gradientes $i$. Al sonar la columna $i$ usamos la notación
$$
    A=f_i^2-f_i^1,\qquad B=f_i^3-f_i^2,\qquad
         f_i^j=\max(1,\eta_i^j,-\eta_{i+1}^j) .
$$
Aquí los superíndices indican el perfil. Un flujo positivo de unidades va de $i$ a $i+1$ y uno negativo vuelve de $i+1$ a $i$. Se tiene
$$
 \begin{aligned}
   -a_{i+1}\le A\le a_i,\qquad &-b_{i+1}\le B\le b_i,\\
   A>0\ \Longrightarrow B=b_i,\qquad
                  &B<0\ \Longrightarrow A=-a_{i+1}.
 \end{aligned}
 \tag{264}
$$
Las cotas son la dependencia unilateral de cada argumento del máximo. Si $A>0$ la entrada de la izquierda del segundo perfil debe dar un máximo estricto sobre el coste uno y sobre el término de la derecha del primer perfil. Sigue dando el máximo para el tercero. Si $B<0$ se usa de igual modo el término de la derecha del segundo perfil, que sigue dominando para el primero.

Fijadas anclas enteras al comienzo de una losa se mantienen las alturas sin reanclar. Con
$$
        K_i^a=h_i^1-h_i^2,\qquad K_i^b=h_i^2-h_i^3
$$
las etiquetas enteras de clase $a$ en $i$ son $(K_{i-1}^a,K_i^a]$ y análogamente para $b$. Las coordenadas $K_i^a,K_i^b$ decrecen en cantidades con signo $A,B$ al sonar $i$. Por tanto las etiquetas mayores de una clase salen primero hacia la derecha y las menores primero hacia la izquierda. La definición es simultánea en tiempos de una losa acotada. En efecto al inicio las fronteras tienden a $\pm\infty$ en los extremos respectivos con pendientes $\alpha,\beta$ por la ley de grandes números espacial de 007. Las variaciones en cada sitio durante una duración fija se acotan por sumas de corrientes con momentos uniformes de orden dos y por ello son $o(|i|)$ casi seguramente cuando $|i|\to\infty$, por suma de probabilidades. No hace falta monotonía temporal de las fronteras.

En el orden espacial de las dos clases ponemos cada $b$ a la derecha de todas las $a$ de su sitio. Una $b$ que ya está a la derecha de una $a$ nunca vuelve a quedar detrás. En efecto dos unidades en el mismo sitio no pueden invertir ese orden al separarse por (264), ni puede haber simultáneamente flujo positivo de $a$ y negativo de $b$ a través de la misma arista. Los únicos adelantamientos posibles son por tanto los de una $b$ en $i$ respecto de una $a$ en $i+1$. O bien la $b$ va a la derecha o bien la $a$ va a la izquierda, incluyendo el caso de ambos movimientos. Su número por marca es
$$
             N_i=B^+a_{i+1}+ A^-(b_i-B^+),\qquad
                     A^-=\max(0,-A).
 \tag{265}
$$
Se resta el producto solapado porque cuando ambas unidades saltan en sentidos opuestos sólo se cuenta un adelantamiento.

## 2. Identidad de frecuencia

Bajo la ley ordinaria de las tres muestras en un sitio prefijado y con (265) calculado antes de una marca hipotética,
$$
                        \mathbb E N_0=\alpha\beta (u_b-u_a).
 \tag{266}
$$
En particular para $r_1=-h,r_2=0,r_3=h$,
$$
                       v(h)-v(0)=\frac{\mathbb E N_0}{2h}.
 \tag{267}
$$

Para probarlo seguimos todas las etiquetas $a$ inicialmente en cero. Denotemos por $X_k(T)$ la posición final de una de ellas. Las etiquetas $b$ estrictamente detrás al inicio son las de número $\le K_{-1}^b(0)$ y al final las de número $\le K_{X_k(T)-1}^b(T)$. Como cada par cambia de orden a lo sumo una vez y siempre en la misma dirección, la cantidad de adelantamientos sufridos por esa $a$ es la diferencia de los dos umbrales. Tomando esperanzas,
$$
 T\mathbb E N_0=
 \mathbb E\!\!\sum_{K_{-1}^a(0)<k\le K_0^a(0)}
               \left(K_{-1}^b(0)-K_{X_k(T)-1}^b(T)\right).
 \tag{268}
$$
En efecto, al asignar cada cruce a la posición inicial de su $a$, la cantidad media asignada por sitio coincide con la cantidad media contada en la columna de la marca, por traslación y Tonelli. La numeración de etiquetas cambia con el ancla pero el traslado de las unidades conmuta con las traslaciones. La compensación a tasa uno y la estacionariedad temporal dan el primer miembro. Es finito por (265) y los momentos de los gradientes.

Anclemos las tres alturas en cero al inicio. Para $j=a,b$, escribamos $\lambda_a=\alpha,\lambda_b=\beta$. Para todo $C$ fijo y toda norma $p$ fija se tiene
$$
   \frac1T\left\|\max_{|i|\le C T}
        |K_i^j(T)-\lambda_j(i-u_j T)|\right\|_p
                           \longrightarrow0 .
 \tag{269}
$$
En cero espacial se usa (137) para las dos corrientes. Desde allí se aplica (140) en el instante final, para ambos lados por traslación y resta de prefijos. Para un $d>0$ pequeño fijo, después de dividir por $T$ y hacer $T\to\infty$ el coste restante es $\le C_p(v(0)-g(d))/d$. Este cociente tiende a cero por $g'(0)=0$. No se requiere (168) cerca de cero.

Sea $R_T$ el mayor módulo de la posición final de las etiquetas seguidas, cero para la colección vacía. La probabilidad de $R_T\ge m$ es $\le 2^m T^m/m!$, pues los primeros $m$ saltos de una etiqueta exigen una lista de marcas en posiciones de arista especificadas por una sucesión de $m$ signos, y en un mismo reloj se usa el momento factorial para los tiempos estrictamente ordenados. La unión es sobre los itinerarios posibles, sin multiplicar por el número de etiquetas. Así se puede usar (269) incluso para el máximo sobre $|i|\le R_T+1$. En efecto, a radio $qT+2$ la norma $2p$ del máximo sin normalizar es $\le C_p(1+q)T$ para $T\ge2$ por suma de gradientes y las corrientes. Se divide en los eventos $qT\le R_T<(q+1)T$ para enteros $q$ grandes y se usa Cauchy con la cola anterior, exponencial en $qT$.

Las etiquetas iniciales consideradas tienen módulos $\le a_0(0)$, de todas las normas finitas. Como $K_{X_k(T)-1}^a(T)<k\le K_{X_k(T)}^a(T)$, por (269) la máxima diferencia $|X_k(T)/T-u_a|$ sobre ellas tiende a cero en cada norma fija, para las tres pendientes fijas. Sustituyendo ahora en (269) para $b$, cada sumando de (268) dividido por $T$ difiere de $\beta(u_b-u_a)$ en una cantidad cuyo máximo tiende a cero en segunda media. Por Cauchy con $a_0(0)$ y su media $\alpha$ queda (266). La simetría de $v$ da (267).

## 3. Separación en un intervalo

Sea $W=\alpha\beta(u_b-u_a)$. Para $n\ge1$ miramos la configuración a tiempo cero en $(0,n]$ y definimos el número de pares ya ordenados
$$
       P_n=\sum_{1\le i\le j\le n}a_i b_j .
$$
Incluimos las coincidencias de sitios. Sea $\mathcal H$ el evento de que los destinos $0,n$ del perfil intermedio tienen a tiempo $-T$ el mismo antepasado con desempate izquierdo. Podemos construir la losa desde $-T$ con las tres entradas conjuntas de equilibrio y anclarlas allí. Entonces
$$
 \begin{aligned}
   \mathbb P(\mathcal H^c)&\le C n(1+T)^{-1/6},\\
   \mathbb E[P_n\mathbf1_{\mathcal H}]&\le nT W .
 \end{aligned}
 \tag{270}
$$
En efecto, la primera desigualdad es (88) y una unión sobre las aristas. En $\mathcal H$ denotemos el antepasado común por $z$. Usando los óptimos del segundo perfil como opciones en los otros dos obtenemos
$$
    K_0^a(0)\ge K_z^a(-T),\qquad
    K_n^b(0)\le K_z^b(-T).
$$
Todas las $a$ del intervalo provienen entonces de sitios $>z$ y todas las $b$ de sitios $\le z$. Por tanto cada par contado por $P_n$ tuvo un adelantamiento en la losa. Al asignar cada adelantamiento al sitio **final** de su $a$, por traslación y compensación el número esperado asignado a los $n$ sitios es $nTW$, incluyendo todos los ambientes.

Por integridad y optimización en $T$ resulta
$$
      \mathbb P(P_n>0)\le C n W^{1/7},\qquad
      \frac{\mathbb E P_n}{n^2}
             \le C_q (n^5 W)^{q/(6+q)}\quad (0<q<1).
 \tag{271}
$$
Para la probabilidad se usa $T=W^{-6/7}$. Para la media, la norma $1/(1-q)$ de $P_n$ es $\le C_q n^2$ por los momentos uniformes de las tres marginales. El error normalizado en el complemento de $\mathcal H$ es $\le C_q(n T^{-1/6})^q$. Se toma $T=n^6 (n^5 W)^{-6/(6+q)}$. Cuando $W=0$ se hace $T\to\infty$ directamente. Por ejemplo, para $-h,0,h$ obtenemos la desigualdad
$$
      v(h)-v(0)\ge \frac{c}{h}
        \left(\frac{\mathbb P(P_n>0)}{n}\right)^7 .
 \tag{272}
$$
En particular, si en cada $h$ pequeño hubiera $n\le h^{-k}$ con probabilidad $\ge h^k$ de ese orden dentro de la ventana, se tendría la cota inferior $c h^{14k-1}$. Las probabilidades son siempre bajo la ley conjunta ordenada con los mismos relojes del pasado. El orden en (271) importa. Muchas $b$ a la izquierda seguidas por muchas $a$ a la derecha sin coincidencia no producen ningún par en $P_n$.

La ley de grandes números espacial sólo asegura esa probabilidad para $n$ suficientemente grande a $h$ fijo. Intentar hacerla cuantitativa por (140) con $d=(v(h/2)-v(0))/(h/2)$ cuesta ya una longitud del orden de $1/(h^2 d)$ salvo logaritmos, usando la opción de pendiente $h/2$ para acotar el término de forma y ajustando la fracción de $h$ si hace falta. Como $d\le (v(h)-v(0))/h$, la sustitución en (272) de una longitud tan grande no da el piso polinómico buscado.
