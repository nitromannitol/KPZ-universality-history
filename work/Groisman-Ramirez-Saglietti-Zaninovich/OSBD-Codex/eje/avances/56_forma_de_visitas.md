# Forma de las visitas obligatorias y duraciones de media prescrita

**13 de diciembre de 2026.** Se define un centro sin parámetros auxiliares en términos del modelo crudo de [44, §2]. Esta construcción no usa la comparación en ley de [55]. Se prueba aquí la existencia de la forma. El error al reemplazar el centro finito por ella se estudiará aparte.

## 1. Enunciado

Sea $K_r(0,V)$ el máximo crudo con visitas obligatorias en $r\ge1$ filas de procesos de Poisson independientes de tasa uno, con tiempos crecientes en $[0,V]$, valor $-\infty$ en inviabilidad. Escribamos $K_r^0=\max(K_r,0)$ y $P_r^{\rm lib}$ para el libre de Poisson. Para $\lambda>1$ pongamos
$$
  g(\lambda)
   =\sup_{r\ge1}\ \sup_T \frac{\mathbb E K_r(0,T)}{r},           \tag{1}
$$
donde $T\ge0$ es una variable medible, $\mathbb E T\le r\lambda$, y hay viabilidad casi segura. Puede usar todas las filas de la franja y una fuente independiente de aleatoriedad. No se pide que sea tiempo de parada. El conjunto y el valor de la optimización son deterministas.

**Proposición.** La función $g$ es finita, no decreciente y cóncava en $(1,\infty)$. Se tiene $g(\lambda)\ge\lambda$. Para cada $\lambda>1$,
$$
       K_d^0(0,d\lambda)/d\longrightarrow g(\lambda)
                 \quad\text{en }L^1,\qquad d\longrightarrow\infty . \tag{2}
$$
En particular las esperanzas de los lados izquierdos convergen al lado derecho. El límite en (2) sirve para cualquier sucesión determinista de pendientes que converge a $\lambda$.

## 2. Finitud y concatenación

Para $T_r$ el tiempo de completar la primera cadena de una visita por fila, eligiendo cada vez la primera marca posterior, se tiene la ley de suma de $r$ exponenciales estándar independientes. La construcción es mínima por inducción en el número de visitas realizadas. En particular $\mathbb E T_r=r$. Usando $T=T_r+r(\lambda-1)$ se completa la cadena y se recogen además las marcas siguientes en la última fila durante el tiempo añadido. Por independencia de los incrementos posteriores a la primera llegada en esa fila se obtiene $g(\lambda)\ge\lambda$.

Para todo $r$,
$$
  \Pr\left\{\sup_{V\ge0}\big(P_r^{\rm lib}(0,V)-C(r+V)\big)>z\right\}
                     \le C' e^{-r-z}\quad(z\ge0)                \tag{3}
$$
con constantes absolutas. En efecto, si $N=\lfloor V\rfloor$, redondeamos hacia abajo los cortes de una trayectoria entre las filas. Tomamos $0=n_0\le n_1\le\cdots\le n_r=N$. En la fila $i$ encerramos todas las marcas utilizadas en $[n_{i-1},n_i+1]$. Por cada secuencia fija, la cuenta total es de Poisson de media $N+r$. Hay a lo sumo $2^{N+r}$ secuencias por la cuenta de composiciones débiles. La exponencial de parámetro uno para las cuentas y la suma sobre $N$ dan (3) con $C$ grande. Es una estimación simultánea en la duración, por lo que vale también para toda elección de $T$ en (1). Resulta $g(\lambda)\le C(1+\lambda)+C'$.

Si en dos conjuntos disjuntos de filas se aplican sucesivamente dos reglas de (1), la segunda después de trasladar su origen por la duración de la primera, las parejas de duración y peso son independientes, de las leyes deseadas. En efecto, condicionalmente a todo lo usado en la primera regla, el ambiente de filas nuevas trasladado conserva su ley y se usa aleatoriedad auxiliar independiente. El peso con ambas duraciones sumadas en la franja conjunta domina a la suma por [44, (2)]. Esta concatenación se hace en filas consecutivas y no exige que la primera regla decida su duración mirando únicamente el pasado. Se pueden tomar versiones de las reglas sobre las configuraciones localmente finitas y una variable uniforme, con la traslación de los procesos de Poisson de la recta.

La monotonía de $g$ se deduce del conjunto admisible. Repitiendo las dos reglas tantas veces como sea necesario se pueden combinar sus cantidades de filas en cualquier proporción racional, pues si tienen longitudes $r,s$ podemos usar $a s$ copias de la primera y $b r$ de la segunda para la proporción $a/(a+b)$. Al tomar supremos se obtiene la desigualdad de concavidad para combinaciones racionales. Aproximando la proporción de modo que la combinación de pendientes sea menor o igual a la deseada se obtiene por monotonía la misma desigualdad para pesos reales. Así $g$ es cóncava y por finitud es continua en el intervalo abierto.
## 3. Volver a una duración determinista

Dada $\lambda>1$ y $\varepsilon>0$, tomemos $1<\mu<\lambda$ tal que $g(\mu)>g(\lambda)-\varepsilon$. Fijemos una regla de (1) de longitud $r$ y duración media $\le r\mu$ con peso medio por fila $\ge g(\mu)-\varepsilon$. Para $d=kr+j$, $0\le j<r$, concatenemos $k$ copias de la regla y luego las primeras visitas a las $j$ filas restantes. El último costo de tiempo está acotado en probabilidad, uniformemente en $d$, pues $r$ es fijo. Por la ley de los grandes números aplicada a los pares independientes de §2, con probabilidad que tiende a uno se respeta el presupuesto $d\lambda$ y se recoge un peso al menos $d(g(\lambda)-3\varepsilon)$. En el acierto también se tiene esa cota en el intervalo determinista, por inclusión. Esto prueba la cota inferior en probabilidad. La aleatoriedad auxiliar se elimina porque el evento de que el máximo determinista en duración cumpla la cota depende sólo de las filas.

En sentido contrario, a altura $d$ la duración
$$
                            \max(d\lambda,T_d)
$$
es admisible en (1) para $\lambda_d=\lambda+d^{-1}\mathbb E(T_d-d\lambda)_+$. Se tiene $\lambda_d\to\lambda$ por la ley de los grandes números en media para las exponenciales. El peso obtenido es al menos $K_d^0(0,d\lambda)$ incluso en el caso de inviabilidad del intervalo original. Por continuidad,
$$
         \limsup_{d\to\infty} d^{-1}\mathbb E K_d^0(0,d\lambda)
                                              \le g(\lambda).
$$
La parte negativa de $K_d^0/d-g(\lambda)$ es acotada y tiende a cero en probabilidad, luego en media. La cota superior sobre la media da lo mismo para la parte positiva, lo que demuestra (2). El caso de pendientes variables se sigue por encierro entre dos pendientes fijas y continuidad de $g$.

En particular la forma de (1) se puede definir enteramente por esperanzas de tiempos deterministas. La argumentación no divide una suma de pesos con valor $-\infty$ por el tamaño de la caja ni usa superaditividad de los pesos con piso.
