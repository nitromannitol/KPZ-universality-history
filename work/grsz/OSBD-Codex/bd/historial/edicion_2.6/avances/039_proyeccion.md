# 039 · Varianza multiescala y predicción lineal

14 de diciembre de 2026, versión 1. BD lateral bilateral sobre $\mathbb Z$ con tasa uno, ley ordinaria en el equilibrio minimizante $\nu^r$. Se desarrollan las adendas al dictamen de 034. Se usan 001 v2 §§1–4 y 6, 004 v1 §4, 005 v2 §1, 007 v2 §§2–3, 010 v2 §2, 016 v1 §2, 019 v1 §1, 025 v2, 031–032 v1 y 034 v1. Las alturas se anclan en cero al comienzo de cada experiencia. Cuando la suma de los coeficientes es cero la ley de la lectura es independiente del ancla y de la edad en equilibrio.

## 1. Localización de la respuesta media

Consideremos un destino $y$ a edad $T\ge2$, $F_y=h_y(T)+ry$, y sea $D_{i,s}F_y$ la ganancia al insertar una marca en $(i,s)$, $0<s<T$. Uniformemente para $r$ en compactos interiores y $p\ge1$ fijo,
$$
               \int_0^T\sum_i\mathbb E(D_{i,s}F_y)^p\,ds\le C_p T .
 \tag{230}
$$
Lo probamos primero para una recta de pendiente $r$ iniciada en $-b$, $b\ge0$ entero. Basta borrar marcas entre cero y $T$. La pérdida por borrado está acotada por su actividad anterior y una marca esencial figura en cualquier óptimo en la losa final desde el perfil a tiempo cero. Por tanto basta (26) para los pesos de ese tramo, incluyendo el conteo en cada celda, con constante independiente de $b$.

En detalle, se usan los testigos (25) desde $-b$, válidos uniformemente en $r$ por 010 §2. Sus vecindades de radio $C R'$ para nivel diádico $R'$ pueden llegar antes del tiempo cero. Las vecindades disjuntas siguen utilizando relojes independientes. La lista de primeras visitas **dentro** de la losa tiene variación espacial a lo sumo la longitud máxima $L_T$ de esa losa y variación temporal $\le T+1$. Las sublistas de $m$ celdas en $L_T\le D T$ admiten el mismo conteo $[C_D(1+T/m)^2]^m$ de 005 §1. La unión en el recinto cuesta $O(T^2)$ celdas, sin contar como celdas visitadas los soportes de los testigos. Se aplica entonces (26) con orden $p+1$ para incluir el conteo. La fórmula de adición de un punto para las marcas borradas de la losa da (230) a edad previa $b$.

Por (39) se acopla la entrada de edad previa $b$ con un equilibrio, independientemente del futuro, con convergencia de los gradientes en primera media en cada conjunto finito. Para cada inserción prefijada, tanto el cono original como el modificado son finitos. Al truncarlos y anclar en cero se obtiene convergencia en probabilidad de las diferencias de máximos, por continuidad respecto de las entradas en la caja. Se retira el recorte con los alcances de 001. La semicontinuidad de los momentos y Fatou sobre sitio y tiempo dan (230).

Tomemos ahora los compactos con margen para (168), $c\in\partial v(r)$ y $(T,R)$ de (175) o (182) a pendiente $r$. Para $a\ge1$ sea
$$
              E_y(a)=\{(i,s): |i-y+c(T-s)|\le aR,\ 0<s<T\}.
$$
Usamos $d(i,s)$ para conteo por tiempo. Para todo $p\ge1$ fijo,
$$
        \int_{E_y(a)^c}\mathbb E D_{i,s}F_y\,d(i,s)
                            \le C_p T a^{-p}.
 \tag{231}
$$
El complemento se toma en la losa. Por Mecke, la integral de la probabilidad de respuesta estrictamente positiva en ese dominio es la esperanza del número de marcas esenciales fuera de la franja. Es cero ese número cuando existe un óptimo contenido en la franja, y siempre es $\le L_T$. Por Cauchy y la localización a orden $4p$ su media es $\le C_p T a^{-2p}$. Usando Cauchy otra vez en el producto de sitio, tiempo y probabilidad, con (230) a orden dos, se prueba (231). El paso por el borrado incluye las inserciones que crearían un ganador nuevo.

## 2. Una cantidad arbitraria de sitios

Sean $y_j$ puntos de un conjunto finito a distancia mutua $\ge n$ y $u_j$ reales. Escribamos $Y=\sum_j u_j F_{y_j}$. Usamos las normas euclídea y máxima de los coeficientes. Para $N$ real grande definimos
$$
    h_N=A\ell(N)^{3/2}/\sqrt N,\qquad \omega_N=\mu([r-h_N,r+h_N]).
$$
Con $A,N_0$ fijos suficientemente grandes y $\sum_j u_j=0$,
$$
       \operatorname{Var} Y\ge
             c\|u\|_2^2\!\!\sum_{\substack{k\ge0\\N=n2^{-k}\ge N_0}}
                                     1/\omega_N .
 \tag{232}
$$
Las constantes son independientes de la cantidad de sitios, que puede crecer arbitrariamente. También para $u\ne0$, $b\ge0$, $a\ge1$ y $2aR<n$ con el tiempo y radio de (231),
$$
   \sup_x\mathbb P\{Y\in[x,x+b]\}
        \le C_p a^{-p}+
               C\,\frac{b+\|u\|_\infty}{\|u\|_2}\sqrt{aR/T}.
 \tag{233}
$$

Para una sola losa sea $Z_j$ el conteo compensado de $E_{y_j}(a)$ en la mitad de edades $[T/2,T)$, o sea en $0<s\le T/2$. Con $j_0=v(r)\ge1$ la matriz $C_{ij}=\mathbb E F_{y_i} Z_j$ satisface
$$
 \begin{aligned}
       C_{ij}&=\int_{E_{y_j}(a)\cap\{s\le T/2\}}
                        \mathbb E D_{k,s}F_{y_i}\,d(k,s)\ge0,\\
       C_{ii}&\ge j_0 T/2-C_p T a^{-p},\\
       \max_i\sum_{j\ne i} C_{ij}+\max_j\sum_{i\ne j} C_{ij}
                                  &\le C_p T a^{-p}.
 \end{aligned}
$$
La masa media de respuesta en cada corte es $j_0$ por 016 §2. Para cada fila las otras franjas son disjuntas y están fuera de la propia. Para cada columna trasladamos todos los destinos a cero en sus respectivas esperanzas. Las respuestas son invariantes en ley bajo esa traslación pues el ancla se cancela. Para $j$ fijo las franjas desplazadas según $y_j-y_i$ son disjuntas y para $i\ne j$ quedan fuera de la de cero. Esto justifica ambas sumas por (231).

Para $a$ fijo grande, $2|u_i u_j|\le u_i^2+u_j^2$ da
$$
        \mathbb E Y\sum_j u_j Z_j\ge T\|u\|_2^2/4,\qquad
        \operatorname{Var}\left(\sum_j u_j Z_j\right)
                        \le 3aRT\|u\|_2^2 .
$$
Elijamos $A$ grande y $\gamma$ pequeña como en 034 §2, con $T_N=\gamma N/\omega_N$, $R_N=\ell(T_N)^3/h_N^2+T_N\omega_N$ y $2aR_N<N$ para $N\ge N_0$. Trabajamos en una realización única de equilibrio desde la edad $T_n$ hasta el presente si $n\ge N_0$. En cada losa final de duración $T_N$ la media de la inserción es la misma que al anclar en cero al comienzo de esa losa. Dado que $h_N$ es decreciente para $N$ grande, $T_{N/2}\le T_N/2$ para las escalas consecutivas admitidas. Los conteos combinados de las mitades más antiguas de esas losas son por tanto ortogonales en segunda media. La proyección sobre ellos da la suma de sus covarianzas al cuadrado con $Y$ divididas por sus varianzas, como piso de la varianza de $Y$. Como $T_N/R_N\ge c/\omega_N$ y la ley de $Y$ no depende de la duración por la suma cero, resulta (232).

Para (233), sin copias nuevas, tomemos $M=\|u\|_\infty$ y $f(z)=\min\{b+2M,(z-x+M)^+\}$. En la franja completa de $j$ usamos el peso $u_j$ y evaluamos primero la variación de $f(Y)$ al cambiar sólo $F_{y_j}$. El producto por $u_j$ es no negativo. Si $Y\in[x,x+b]$ y hay un óptimo a $y_j$ en la franja, la inserción a cada corte sobre esa ruta aporta al menos $u_j^2$ al producto, aun con coeficiente negativo por los dos márgenes del recorte. El coste de los fallos se suma con pesos $u_j^2$. Al restituir las otras variaciones el error cuesta a lo sumo $\sum_{i\ne j}|u_i u_j|D_{k,s}F_{y_i}$. Por la misma cuenta de filas y columnas en las franjas completas y (231), el coste integrado es $\le C_p T a^{-p}\|u\|_2^2$. Por la identidad de adición de punto con peso firmado y Cauchy, como en (106),
$$
   T\|u\|_2^2(\mathbb P\{Y\in[x,x+b]\}-C_pa^{-p})
                        \le C (b+M)\sqrt{aRT}\,\|u\|_2 .
$$
Así queda probado (233).

## 3. La respuesta en frecuencias

Para un gradiente estacionario a tiempo cero, sea $g_s(k)$ la media de respuesta de la **altura** en cero a una inserción en $k$ a edad $s$. Sólo se necesita equilibrio antes del corte y relojes frescos después. Se tiene $g_s\ge0$ y $\sum_k g_s(k)=j_0$ por 016 §2. Definamos para $-\pi\le\theta\le\pi$, $\theta\ne0$,
$$
 G_s(\theta)=\sum_{k\in\mathbb Z}g_s(k)e^{\mathrm i k\theta},\qquad
 W(\theta)=|1-e^{\mathrm i\theta}|^2\int_0^\infty |G_s(\theta)|^2\,ds .
$$
El valor en cero es irrelevante. Para coeficientes reales de soporte finito y $P(\theta)=\sum_k b_k e^{\mathrm i k\theta}$ se tiene
$$
     \operatorname{Var}\left(\sum_i b_i(\eta_i-r)\right)
            \ge \int_{-\pi}^{\pi}|P(\theta)|^2 W(\theta)
                                           \frac{d\theta}{2\pi}.
 \tag{234}
$$
En efecto, hasta una edad $T$ la respuesta media de la combinación es
$$
              w(k,s)=\sum_i b_i\big(g_s(k-i+1)-g_s(k-i)\big).
$$
Al proyectar la combinación sobre el conteo compensado con este peso, su varianza domina $\int_0^T\sum_k w(k,s)^2\,ds$. Se justifica por adición de punto y Cauchy con recorte espacial, que se retira por $\sum_k |w(k,s)|\le 2j_0\sum_i|b_i|$. Expandiendo las series absolutamente convergentes e integrando las exponenciales se obtiene la expresión de (234) con $s$ limitado a $T$. La ley de los gradientes es la misma para cada $T$. Se aumenta hasta infinito por monotonía, y el caso de un solo coeficiente muestra que $W$ es integrable.

Para toda pendiente en un compacto interior, aun sin (168), vale
$$
                           W(\theta)\ge c_2|\theta| .
 \tag{235}
$$
En primer lugar, $g_s(0)\ge j_0 e^{-s}$ por el silencio de esa columna después de la inserción, independiente de la amplitud inicial. Así $|G_s|\ge j_0(2e^{-s}-1)$ para $s$ pequeño, lo que basta para las frecuencias separadas de cero. Para las pequeñas, condicionando en los relojes posteriores, la masa que puede quedar fuera de $[-D,D]$ es cero si todo el cono está dentro y en todo caso $\le j_0$ por 016 §2. Para $0\le s\le T$, $D=\lceil 3T\rceil$, esto da masa media exterior $\le C e^{-c_3T}$ por los frentes de 001. Se toma $T=1/(8|\theta|)$ de modo que $\cos(k\theta)\ge1/2$ en esa banda a $T$ grande. Entonces $\operatorname{Re} G_s\ge 1/4$ para todo $s$ de ese intervalo y la integración prueba (235).

Con los supuestos de §2 se tiene además, para $|\theta|$ pequeño, $N=1/|\theta|$,
$$
                    W(\theta)\ge c_4 |\theta|/\omega_N .
 \tag{236}
$$
Como $a R_N<N/2$, en $|k+cs|\le aR_N$ se tiene $\cos((k+cs)\theta)\ge1/2$. Por (231) a la escala $T_N,R_N$,
$$
 \int_0^{T_N}\operatorname{Re}\!\big(e^{\mathrm i\theta c s} G_s(\theta)\big)\,ds
              \ge j_0 T_N/2-C_p T_N a^{-p}\ge T_N/4 ,
$$
tomando $a$ grande antes de elegir los parámetros de §2. Por Cauchy la integral de $|G_s|^2$ hasta $T_N$ es al menos $T_N/16$. Esto prueba (236).

## 4. Distancia a los predictores lineales

Sea $S=\sum_{j=0}^{n-1}(\eta_j-r)$, $n\ge1$. Para todo compacto interior, sin (168), la predicción a partir de un solo lado satisface
$$
       \inf_{(b_j)} \mathbb E\left|S-\sum_{j\ge n} b_j(\eta_j-r)\right|^2
                                         \ge c\log(1+n).
 \tag{237}
$$
Los coeficientes son de soporte finito o se toma la clausura en segunda media. Lo mismo vale usando solamente el lado $j<0$. Para probarlo, con $z=e^{\mathrm i\theta}$ sea $P$ el polinomio de coeficientes de la diferencia en (237). Por (234)–(235) el coste domina un múltiplo de la norma cuadrática en el círculo de $(1-z)^{1/2}P(z)$. Los primeros $n$ coeficientes de este producto son los de $(1-z)^{-1/2}$, a saber $4^{-j}\binom{2j}{j}$ para $0\le j<n$. Se usa la rama de Taylor en el disco de valor uno en cero. Para justificar la comparación por ortogonalidad basta reemplazar $z$ por $\rho z$ en el producto, $0<\rho<1$, conservar los $n$ términos y hacer $\rho\uparrow1$ por dominación. Esos coeficientes son $\ge c/\sqrt{1+j}$, pues valen $\prod_{l=1}^j(1-1/(2l))$ y al tomar logaritmos el error respecto de $-\frac12\sum_{l=1}^j 1/l$ está acotado por $C\sum l^{-2}$. Esto da (237). Para el otro lado se refleja el polinomio respecto del bloque, conservando el módulo sobre el círculo.

Bajo (168) y (176) con $\alpha>0$ se obtiene incluso con los dos lados
$$
  \inf_{(b_j)}
     \mathbb E\left|S-\sum_{j\notin[0,n-1]} b_j(\eta_j-r)\right|^2
                \ge c n^{\alpha/2}\ell(n)^{-3\alpha/2}.
 \tag{238}
$$
En efecto (236), las secantes a radio $2h_N$ y (235) fuera de cero dan
$$
       1/W(\theta)\le C |\theta|^{-1+\alpha/2}
                                   \ell(1/|\theta|)^{3\alpha/2}.
$$
Se tiene $\alpha\le2$ por (185). Sea $D_n(\theta)=\sum_{j=0}^{n-1}e^{\mathrm i j\theta}$. El producto escalar en el círculo del polinomio de la diferencia con $D_n$ vale $n$, y $|D_n|\le C\min(n,|\theta|^{-1})$. Por tanto
$$
     \int_{-\pi}^{\pi}|D_n|^2/W\,\frac{d\theta}{2\pi}
                           \le C n^{2-\alpha/2}\ell(n)^{3\alpha/2}.
$$
En $0<|\theta|\le1/n$ se usa la suma geométrica en los intervalos diádicos hacia cero, con cociente de potencias $2^{-\alpha/2}$ y factor de logaritmo a lo sumo polinómico en el índice. En el resto se acota el logaritmo por $\ell(n)$ y se integra la potencia. Aplicamos Cauchy con pesos $W$ y $1/W$ y usamos (234). Se llega a (238), que en particular excluye para $n=1$ la predicción lineal exacta de un gradiente por todos los demás en casi toda pendiente interior. Estas estimaciones se refieren sólo a predictores lineales. No se ha acotado una varianza condicional respecto de la información completa de los otros gradientes.
