# Estimación global en la referencia GUE

**13 de diciembre de 2026.** Obtenemos la tasa de la referencia puntual hasta Tracy–Widom GUE para todos los umbrales. El insumo asintótico sobre las funciones de Hermite es [Johnstone y Ma, *Fast approach to the Tracy–Widom law at the edge of GOE and GUE*, Prop. 1](https://arxiv.org/pdf/1110.0108v2#page=8), en adelante [JM]. Su Teorema 1 enuncia la cota de distribución para $s\ge s_0$ con constante que depende de $s_0$. Aquí probamos la extensión que se necesita para no perder potencia a la izquierda. También estimamos la variación total con pesos. Esta nota se refiere sólo a la referencia continua.

## 1. Resultado y operadores

Sea $\pi_N$ la ley de $P_N(0,0)$ de [28, (1)] y $\pi_\infty$ la ley GUE de Tracy–Widom. Existen constantes $c,C>0$ tales que
$$
     \int_{\mathbb R} e^{c|s|}\,|\pi_N-\pi_\infty|(ds)
                               \le C N^{-2/3}\qquad (N\ge1).     \tag{1}
$$
Las barras designan la medida de variación. En particular las distribuciones acumuladas distan a lo sumo $C N^{-2/3}$ en norma uniforme y las medias difieren en $O(N^{-2/3})$.

Por [28, §1] y la realización matricial de [31, §2.1], la densidad de los valores propios sin escalar es proporcional al cuadrado del Vandermonde por $\exp(-\sum x_i^2/2)$ en la cámara. Tras dividir los valores propios por $\sqrt 2$ es la convención de [JM, §§1–2]. Así $\pi_N$ es la ley del mayor valor de [JM] menos $\mu=\sqrt{2N}$ y dividido por $\tau=2^{-1/2}N^{-1/6}$.

Denotemos por $\phi_j$ las funciones de Hermite de [JM, §2], con el factor $e^{-x^2/2}$, y por $A$ la función de Airy $\operatorname{Ai}$. Escribamos
$$
  \begin{aligned}
  p_+(s)&=\tau(2N)^{1/4}\phi_N(\mu+\tau s),\qquad
  p_-(s)=\tau(2N)^{1/4}\phi_{N-1}(\mu+\tau s),\\
  \varepsilon&=N^{-1/3},\qquad
  G=(p_++p_-)/2,\qquad D=(p_+-p_-)/2.
 \end{aligned}
$$
Para funciones reales $a,b$ pongamos en $L^2(0,\infty)$
$$
       (a\diamond_s b)(x,y)=\int_0^\infty a(x+s+z)b(y+s+z)\,dz .
$$
Por [JM, (18)–(25)], las dos distribuciones acumuladas en $s$ son respectivamente $\det(I-K_N(s))$ y $\det(I-K_\infty(s))$, donde
$$
 \begin{split}
    K_N(s)&=\tfrac12(p_+\diamond_s p_-+p_-\diamond_s p_+)
                       =G\diamond_s G-D\diamond_s D,\\
    K_\infty(s)&=A\diamond_s A .
 \end{split}                                                       \tag{2}
$$
Se trasladó el semieje $(s,\infty)$ al semieje positivo. La segunda igualdad de la primera línea es expansión bilineal directa. Conviene usarla para evitar una errata en [JM, p. 11] después de (26). En la expresión de $8(K_N-K_\infty)$ la contribución de $(p_+-p_-)\diamond_s(p_+-p_-)$ lleva coeficiente $-2$, donde allí se imprime $-1$. Se ve multiplicando por ocho la contribución $-D\diamond_s D$ de (2). El operador $K_N(s)$ es una contracción positiva por ser una compresión, con cambio unitario de escala, de la proyección sobre las primeras $N$ funciones de Hermite. La misma propiedad para $K_\infty(s)$ se deduce por convergencia en norma de traza para cada $s$ fijo, que se comprueba abajo.

## 2. De un semieje fijo a un extremo izquierdo móvil

Con $R_N=N^{1/32}$, las siguientes cotas valen para $N$ grande y $t\ge -R_N$,
$$
 \begin{split}
  |A(t)|+|G(t)|&\le C e^{-t_+/2},\\
  |D(t)|&\le C\varepsilon (1+t_-)^3 e^{-t_+/2},\\
  |G(t)-A(t)|&\le C\varepsilon^2 (1+t_-)^4 e^{-t_+/2}.
 \end{split}                                                       \tag{3}
$$
Aquí $t_+=\max(t,0)$, $t_-=\max(-t,0)$. Primero consideremos $t\ge-1$. Por [JM, Prop. 1] en el semieje desde $-2$, se puede sustituir $p_\pm(t)$ por $A(t+h_\pm)$ con error $\le C\varepsilon^2 e^{-t/2}$ y lo mismo para la primera derivada. Con $\mu$ exactamente como arriba, los desplazamientos valen
$$
     h_\pm=\frac{\mu-\sqrt{2N\pm1}}{\tau}
                 =\mp\varepsilon/2+O(N^{-4/3}).
$$
Por Taylor y [JM, (14)], esto da (3) para $t\ge-1$, y en $t=-1$ da las mismas cotas para las primeras derivadas. Para el resto de Taylor de la derivada basta $A'''=A+tA'$ cerca de $-1$.

En el lado izquierdo usamos la ecuación de Hermite [JM, (5)]. Para $1\le x\le R_N$, $u_\pm(x)=p_\pm(-x)$ satisface
$$
     u_\pm''+q_\pm u_\pm=0,\qquad
     q_\pm=x\pm\varepsilon/2-\varepsilon^2 x^2/4.
$$
En este intervalo $q_\pm\ge x/2$ y $q_\pm'\ge0$ para $N$ grande. Para una solución real de $u''+qu=0$ con tales coeficientes, $u^2+(u')^2/q$ es no creciente por derivación. Se obtiene una cota constante para $u_\pm$, y lo mismo para $A(-x)$ usando $q=x$.

Para $u''+xu=f$ en $x\ge1$ se tiene
$$
 \sqrt{u(x)^2+u'(x)^2/x}
       \le \sqrt{u(1)^2+u'(1)^2}+
                       \int_1^x\frac{|f(y)|}{\sqrt y}\,dy .
$$
Basta derivar el cuadrado, mayorar el término con $f$ y, antes de tomar la raíz, regularizar con una constante positiva que luego se envía a cero. Para $D(-x)$ el término derecho de la ecuación es $-\varepsilon G(-x)/2+\varepsilon^2 x^2 D(-x)/4$. La cota constante de las dos funciones ya obtenida da $|D(-x)|\le C\varepsilon(1+x)^3$. Para $G(-x)-A(-x)$ el término derecho es $-\varepsilon D(-x)/2+\varepsilon^2 x^2 G(-x)/4$, de módulo $\le C\varepsilon^2(1+x)^3$. Se obtiene la última línea de (3) y concluye la extensión. Las potencias de $1+x$ sólo se usan como mayorantes polinómicas.
## 3. Norma de traza y variación de determinantes

Escribamos $a_s(x)=a(s+x)$ para $x\ge0$. Se tiene
$$
   a\diamond_s b=\int_s^\infty a_v\otimes b_v\,dv,\qquad
       (a\diamond_s b)'=-a_s\otimes b_s
$$
en norma de traza, por continuidad de las traslaciones en $L^2$ y decaimiento a derecha. La norma de traza del producto exterior es el producto de las normas de $L^2$. De aquí, o de Cauchy–Schwarz en la integral, si
$$
     |a(t)|\le A_0 (1+t_-)^j e^{-t_+/2},\qquad
     |b(t)|\le B_0 (1+t_-)^l e^{-t_+/2}\qquad(t\ge s),
$$
entonces tanto la norma de traza del operador como la de su derivada son $\le C_{j,l}A_0B_0(1+s_-)^{j+l+2}e^{-s_+}$. En efecto $\int_s^\infty\|a_v\|_2^2\,dv=\int_s^\infty (t-s)|a(t)|^2\,dt$ y para la derivada se usa sólo $\|a_s\|_2$ y $\|b_s\|_2$.

De (2)–(3), para $s\ge-R_N$, resulta
$$
 \begin{split}
 \|K_N-K_\infty\|_1+\|K_N'-K_\infty'\|_1
                   &\le C\varepsilon^2(1+s_-)^8 e^{-s_+},\\
 \|K_\infty'\|_1   &\le C(1+s_-)^2 e^{-s_+}.
 \end{split}                                                       \tag{4}
$$
En efecto se desarrolla $G\diamond_s G-A\diamond_s A$ usando una diferencia en cada término. El otro producto contiene dos factores $D$. Para cada $s$ fijo se justifica así la afirmación sobre positividad y contracción de $K_\infty$. En todo el rango de (4) el primer mayorante es $o(1)$, pues $8/32<2/3$. Además
$$
 \operatorname{tr}K_\infty(s)=\int_s^\infty(t-s)A(t)^2\,dt
                                             \ge c_1 s_-
$$
para un $c_1>0$, integrando sobre $[0,1]$ cuando $s\le0$. Luego en el mismo rango
$$
  \min(\operatorname{tr}K_N,\operatorname{tr}K_\infty)
                                              \ge c_1 s_- -1 .   \tag{5}
$$

Precisamos la ventaja de la positividad. En dimensión finita, para una contracción autoadjunta positiva $B$ y $F(B)=\det(I-B)$ se tiene
$$
 \begin{split}
    |DF(B)[H]|&\le e^{1-\operatorname{tr}B}\|H\|_1,\\
    |D^2F(B)[H,J]|&\le e^{2-\operatorname{tr}B}\|H\|_1\|J\|_1 .
 \end{split}                                                       \tag{6}
$$
Por multilinealidad y descomposición en valores singulares basta probarlo con direcciones de rango uno $u v^*,w z^*$ de norma uno, con vectores unitarios. En una base que diagonaliza $B$, para la primera derivada se suman los productos $-u_i\overline{v_i}$ por $\prod_{j\ne i}(1-\lambda_j)$ con $\lambda_j$ los valores propios de $B$. Para la segunda derivada se suman sobre $i<j$ los productos
$$
   (u_i w_j-u_j w_i)\overline{(v_i z_j-v_j z_i)}
                           \prod_{k\not\in\{i,j\}}(1-\lambda_k) .
$$
Esto se obtiene extrayendo el coeficiente mixto en el determinante. Las sumas de módulos de los coeficientes vectoriales son $\le1$ por Cauchy–Schwarz y la cota de la norma del producto exterior de dos vectores unitarios. Los productos de valores propios complementarios se mayoran usando $1-\lambda\le e^{-\lambda}$ y omitiendo a lo sumo dos factores. Esto demuestra (6), incluso si hay un valor propio uno.

Para dos curvas diferenciables $B(s),C(s)$ de tales matrices y $m(s)=\min(\operatorname{tr}B,\operatorname{tr}C)$ se deduce
$$
  |(F(B)-F(C))'|\le e^{2-m(s)}
          \big(\|B'-C'\|_1+\|B-C\|_1\|C'\|_1\big).              \tag{7}
$$
Se aplica el primer renglón de (6) a la diferencia de derivadas y se integra el segundo en el segmento de $C$ a $B$, que sigue en las contracciones positivas.

## 4. Paso a las medidas

Tomamos las compresiones de $K_N,K_\infty$ en una sucesión común creciente de subespacios finitos con unión densa. Para cada $s$ las trazas convergen y los determinantes convergen a los de (2). En detalle, para cada operador positivo de traza finita las trazas de las compresiones convergen por suma en una base adaptada. Por el principio variacional, cada valor propio ordenado de la compresión es menor o igual que el correspondiente del operador. Completando con ceros, la suma de las diferencias es justamente el defecto de traza. Los productos de los factores $1-\lambda_i$ difieren a lo sumo en esa suma, por telescopía, y representan los determinantes de Fredholm.

En cualquier intervalo compacto de $[-R_N,\infty)$ integramos (7) para las compresiones y pasamos al límite. Las normas de traza de diferencias y derivadas están mayoradas por las del espacio original y el factor exponencial por $e^2$ antes de tomar el límite, lo que permite usar convergencia dominada en el mayorante. En el límite se pueden usar (4) y (5). Con $F_N,F_\infty$ las dos distribuciones acumuladas, queda para $-R_N\le a<b$
$$
 \begin{split}
  |(F_N-F_\infty)(b)-(F_N-F_\infty)(a)|
     &\le C N^{-2/3}\int_a^b
             (1+s_-)^{10} e^{-s_+-c_1s_-}\,ds\\
     &\le C' N^{-2/3}\int_a^b e^{-c_2|s|}\,ds
 \end{split}
$$
para $c_2>0$. En particular la diferencia es localmente absolutamente continua en este semieje y el último integrando con su prefactor acota su variación allí, excluyendo si se quiere la punta izquierda.

Para $s\le-R_N$, [DOV, Teos. 2.3 y 2.5] dan
$$
           (\pi_N+\pi_\infty)((-\infty,s])\le C e^{-c_3|s|^{3/2}}
$$
para $N$ grande. Al integrar con peso $e^{c|s|}$ en esta región se obtiene $o(N^{-2/3})$ por $R_N=N^{1/32}$. Usando $0<c<c_2$ en la región restante se concluye (1). El número finito de tamaños excluidos se incorpora por las mismas colas a ambas puntas. La ganancia en (7) evitó la dependencia creciente en la traza que produciría la estimación general para operadores sin signo.
