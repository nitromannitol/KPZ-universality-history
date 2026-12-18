# Ventana crítica para las medidas empíricas

**13 de diciembre de 2026.** Para datos geométricos deterministas podemos identificar el umbral exacto de convergencia en probabilidad. En la escala crítica aparece una medida aleatoria dada por un solo paisaje. La identificación se hace también para campos completos.

## 1. Enunciado y ley puntual de referencia

En [171, §1] y [172, §1] tomemos $T$, el origen y el intervalo de índices $I_0=\{j,\ldots,j+L-1\}$ deterministas. Aquí no se exige $Q\ge1$ ni $Q_f\ge1$. Sea
$$
                           D=L/j^{2/3}.
$$
Los perfiles y las perturbaciones pueden seguir siendo funciones medibles de los relojes. Tomemos la medida empírica **conjunta** en $\mathbb R\times C(U_*)$
$$
              \Pi=\frac1L\sum_{k\in I_0}
                              \delta_{(X_k',\widehat Y_k')}.
$$
En caso de no finitud usamos la convención de [170, §1]. Esto es irrelevante en el límite. Se usa convergencia débil de medidas de probabilidad, y los siguientes límites para esas medidas aleatorias:

* Si $D\to\infty$, $\Pi$ converge en probabilidad a la ley de $(\mathcal L(0,0;0,1),\mathcal L)$.
* Si $D\to d<\infty$, $\Pi$ converge en distribución a la medida aleatoria
$$
     \int_0^1
       \delta_{(\mathcal L(0,0;v,1)+v^2,\ 
                    \mathcal U_{1,0,0,v}\mathcal L)}\,du ,
                          \qquad v=-d\,u/2,                          \tag{1}
$$
con la notación de [166, (1)]. Aquí $v$ es el producto de $-d/2$ y la variable de integración $u$.

En particular, para la marginal puntual sola y para la de campos sola, la convergencia en probabilidad a la ley determinista correspondiente tiene lugar si y sólo si $D\to\infty$. La primera convergencia vale en distancia de Kolmogorov. Usamos la malla y unidades de [172, §1], con la misma extensión cualitativa a mallas decrecientes y unidades equivalentes uniformes de esa nota.

Recordamos aquí un hecho que permitirá distinguir los límites y estimar una cola en la próxima aplicación. Con ciertas constantes $c,C>0$,
$$
                      1-F_2(y)\ge c\exp(-C y^{3/2})
                                      \qquad(y\ge1).              \tag{2}
$$
En efecto, por [65, (2)] la distribución es el determinante de $I-A\diamond_y A$ con $A=\operatorname{Ai}$. Esta función no trivial satisface $A''(x)=xA(x)$ y decae en el semieje positivo por [65, (3)]. No se anula allí, pues en un cero una derivada no nula obligaría a alejarse de cero por convexidad o concavidad y si ambas se anulan hay unicidad de la solución nula. Cambiando el signo si hace falta, tomamos $A>0$. Para $x\ge1$, $u(x)=\exp(-x^{3/2})$ cumple $u''\ge xu$, así que $A(x)\ge A(1)u(x)/u(1)$ por el principio del mínimo. La diferencia es cero en $1$ y tiende a cero en infinito, y en un mínimo negativo su segunda derivada sería estrictamente negativa.

El operador es el cuadrado del simétrico de Hilbert–Schmidt con núcleo $A(y+x+z)$ en $x,z\ge0$, por lo que tiene traza $\int_0^\infty t A(y+t)^2\,dt$. Ésta tiende a cero por la cota superior de [65], pero es al menos $c\exp(-C y^{3/2})$ integrando en $[1,2]$. Para $y$ grande los autovalores están en $[0,1)$ y el determinante es a lo sumo la exponencial de menos la traza. Se deduce (2) para $y$ grande y por monotonía en todo el rango ajustando $c$.

## 2. Identificación en ventanas acotadas

Para todo $k$ se puede leer $X_k'$ en el campo de OSBD con origen común, unidades nominales $w_k(T)=2(T/k)k^{2/3}$ y $s_k(T)=\sqrt{T/k}\,k^{1/3}$, en
$$
                z_k=(0,0;1/(2k^{2/3}),1-1/k).
$$
A la evaluación del campo se le resta $c_{T/k}/s_k(T)=O(k^{-1/3})$ por [165, §4] y [57, (2)]. El cálculo usa las perturbaciones y el perfil que correspondan en la altura, aunque sean distintos de los usados en $\widehat Y_k'$.

Si $D$ está acotado, en [166, (5)] tomamos $j$ como observación principal a tiempo $T$. Los parámetros relativos de $k$ son
$$
     r=k/j=1+o(1),\qquad d_{jk}=e_{jk}=0,\qquad
                           v_k=(j-k)/(2j^{2/3}).
$$
La primera aproximación es uniforme y los $v_k$ permanecen acotados. Podemos acoplar con un mismo paisaje a lo largo de la sucesión, con el significado de [165, §4]. Por [166, (5)] y continuidad uniforme en compactos ampliados, el error de aproximar cada par por
$$
        \big(\mathcal L(0,0;v_k,1)+v_k^2,\
                           \mathcal U_{1,0,0,v_k}\mathcal L\big)
$$
tiende a cero en probabilidad uniformemente en $k$ en la métrica producto, con la del campo de [172, §4]. En efecto, en cada compacto fijo se aplican las fórmulas de [166, (1)] a los vértices vecinos, a las cajas puntuales y a las que se obtienen por el cambio de unidades de [165, §4]. Sus imágenes están en un compacto común y las transformaciones dependen continuamente de los parámetros. Se trunca luego la suma de la métrica. La afirmación en ley no exige compatibilidad de estos acoplamientos entre índices $n$ con la realización original común.

Si $d>0$ entonces $L\to\infty$ y se obtiene (1) por las sumas de Riemann para la función continua del parámetro $v$. Para $d=0$ todos los $v_k$ tienden uniformemente a cero, aunque $L$ sea acotado. En ambos casos se puede usar la métrica acotada de Lipschitz de medidas, pues para dos promedios con el mismo número de puntos basta acotar las distancias de los puntos emparejados. Para la integral se aplica lo mismo emparejando cada sumando con su propio subintervalo de integración.

Casi seguramente la proyección real de (1) tiene soporte compacto por continuidad. En cambio $\pi$ tiene soporte no acotado por (2). Lo mismo distingue la ley aleatoria de campos de la ley del paisaje, evaluando en $(0,0;0,1)$. Las medidas límite son genuinamente aleatorias porque su esperanza es la correspondiente ley determinista, por [166, §4] en cada $v$ e integración, y no coinciden con ella casi seguramente.

## 3. Ventanas de longitud relativa divergente

Sea $f$ una prueba continua acotada del par y $c_f$ su esperanza en el límite determinista de §1. Para $k,k'\in I_0$ con $|k-k'|/j^{2/3}\to\infty$, los dos pares convergen en ley a copias independientes de ese límite por [165, §4], [166, §5] y la identificación en $z_k$ de §2. La observación de altura y la de campo en cada $k$ se leen en un mismo paisaje. Esto también vale con las selecciones permitidas según los relojes, por la simultaneidad de los acoplamientos. Por tanto la esperanza del producto de las dos pruebas menos $c_f$ en cada factor tiende a cero.

En particular la convergencia a cero es uniforme para $|k-k'|\ge\sqrt D\,j^{2/3}$ cuando $D\to\infty$, pues cualquier sucesión infractora se podría tomar como el par anterior. Las demás parejas son de proporción $O(D^{-1/2}+L^{-1})$. Se obtiene $\mathbb E|\Pi f-c_f|^2\to0$. Como en [172, §4] se usa una colección numerable de pruebas que determina convergencia débil, ahora en el espacio producto. De toda subsucesión se extrae diagonalmente otra con convergencia casi segura para todas ellas por la convergencia en probabilidad, y por tanto con convergencia débil casi segura de las medidas a la misma ley. Esto equivale a la convergencia en probabilidad anunciada. Para la proyección puntual la continuidad de $F_2$ da la distancia de Kolmogorov, por una malla finita de cuantiles como en [171, §3].

Si $D$ no tiende a infinito hay una subsucesión convergente a un $d$ finito. Por §2 no hay convergencia en probabilidad a la ley determinista en esa subsucesión, ni para la altura ni para el campo.
