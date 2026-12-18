# Campo estacionario bilateral y separación de características

Suponemos (CU) en $I$. Los parámetros centrales $\rho=\rho_T$ varían en $K\Subset I$. Usamos [OSBD](osbd.md) con $c=v'(\rho)$, $\sigma^3=v''(\rho)\chi(\rho)^2/2$ y $\tau=2\sigma^2/\chi$, de modo que $\tau^2=2\sigma v''(\rho)$. Escribimos $B=T^{1/3},R=T^{2/3}$. Para un intercepto entero determinista $x_T$, sea
$$
             i(y,t)= x_T+\lfloor cTt+\tau R y\rfloor.
$$
En los relojes bilaterales ordinarios usamos (Paisaje) con esas filas en los dos extremos y con los mismos centrados y unidades. Llamamos $A_T$ al campo obtenido. Se permiten tiempos positivos y negativos. En este marco tomamos también todos los equilibrios de [proceso](proceso.md), incluyendo su evolución hacia el pasado con el ancla en tiempo cero. Sea
$$
  \rho_\xi=\rho-\frac{2\sigma\xi}{\tau B},\qquad
  V^T_\xi(y,t)=
    \frac{h^{\rho_\xi}_{i(y,t)}(Tt)-h^{\rho_\xi}_{x_T}(0)
                 +\rho(i(y,t)-x_T)-Tt\,v(\rho)}{\sigma B}.
$$
Adoptamos la versión continua por derecha en $\xi$, es decir, desde pendientes físicas menores. Como en esa nota se puede prolongar por constantes fuera de las pendientes interiores con margen fijo. Las convergencias de campos se enuncian tras interpolación común en espacio y tiempo.

## 1. Un solo marco, con todo el pasado

Se tiene conjuntamente
$$
              (A_T,V^T)\Longrightarrow(\mathcal L,V)
 \tag{Bilateral}
$$
con la convergencia de (Paisaje) y para el segundo campo en la topología $J_1$ local del índice $\xi$ con valores en $C_{\rm loc}(\mathbb R^2)$. El proceso $V$ es una función medible del paisaje. En particular para cada $\xi$ determinista y $q=(y,t)$,
$$
         V_\xi(q)=\lim_{s\to\infty}
            \{\mathcal L(\xi s,-s;q)-\mathcal L(\xi s,-s;0,0)\}.
 \tag{Lejos}
$$
La igualdad con las diferencias a la derecha es exacta eventualmente, de modo simultáneo en compactos de $q$. Aquí se usa la convención de límite de Busemann desde el pasado. En $t=0$ se tiene el horizonte estacionario de [BSS](https://arxiv.org/pdf/2203.13242). Las diferencias de $V$ dentro de cada semiplano temporal hasta un corte son función del paisaje hasta ese corte, y son independientes del paisaje posterior.

**Ajuste.** Para un compacto de tiempos $[-D,D]$ se inicia la observación a tiempo $-D-1$. Allí se reancla cada equilibrio en $i(0,-D-1)$. Por traslación y estacionariedad su proceso en $\xi$ es el de (Proceso), con el posible ajuste horizontal de una fila por la fase de la malla. El paisaje posterior es independiente del perfil reanclado. (Familia) de [proceso §3](proceso.md) da la convergencia conjunta de las alturas relativas a esa ancla para todos los tiempos de $[-D,D]$ y el paisaje de la parte posterior. Las fases de una fila se absorben por la convergencia local uniforme tras el cambio de tiempo en el índice. Se resta la evaluación en $(0,0)$ de cada altura centrada con la misma ancla anterior. Esto es continuo para el mismo cambio en $\xi$. Así se obtiene el ajuste de las restricciones, incluso con el campo completo por ajuste marginal. Las interpolaciones en mallas comunes pueden tomarse con error uniforme tendiente a cero en probabilidad en cada compacto de $(\xi,y,t)$ por (Familia) en el intervalo ampliado. La justificación no toma el perfil de tiempo cero independiente de su propio pasado.

Se puede agotar por $D$ entero creciente. En cualquier lista finita de cajas cabe usar un único dominio mayor y un único cambio de tiempo. Las leyes límite de las restricciones son compatibles por continuidad de las restricciones espaciales y temporales. En un intervalo compacto de índice, esto da ajuste con valores en $C_{\rm loc}$ mediante la métrica de suma truncada de las distancias en cajas. Por ejemplo se puede prolongar la restricción en una caja a todo el plano proyectando cada coordenada sobre su intervalo. La distancia en esa métrica entre el original y la prolongación es a lo sumo la cola de los pesos de las cajas. Esa aproximación es continua en $J_1$ y permite pasar a la ley conjunta. Para el agotamiento en $\xi$ los extremos prefijados son de continuidad casi segura por (Proceso) en la sección anterior y (Familia). Estos argumentos muestran también que no hay saltos en índices deterministas como función con valores en los campos completos.

**Acoplamiento por semillas remotas.** Dado $D\ge1$ y $|\xi|\le D$ determinista, en todo límite conjunto de los campos, para $L$ suficientemente grande según $D$, salvo probabilidad $\le C_{K,D} L^{-1/3}$ se tiene
$$
 \begin{aligned}
   V_\xi(y,t)
     &=\mathcal L(z,-s;y,t)-\mathcal L(z,-s;0,0)
       && (|y|,|t|\le D),\\
   &\hspace{10mm} L\le s\le 2L,\qquad |z-\xi s|\le D L^{2/3} .
 \end{aligned}
 \tag{LejosExacto}
$$
Se pide simultáneamente para todas las semillas y destinos en esas ventanas, a $\xi$ fijo.

En efecto $c_\xi=v'(\rho_\xi)$ verifica $B(c-c_\xi)=\tau\xi+o_K(1)$ por la continuidad de $v''$. Aplicamos (Local) de [equilibrio local](../equilibrio_local.md) en el marco de $\rho_\xi$, con duración de referencia $LT$, tiempo final $DT$ y centro espacial entero próximo a $x_T+cDT$. El recinto de observación con $n=\lceil C_D R\rceil$ cubre todos los destinos de la fórmula si $C_D$ es suficientemente grande según el compacto de pendientes y $D$, pues el cambio de característica en duración $2DT$ es $O_{K,D}(R)$. Para las semillas la diferencia entre su fila y la característica del comparador trazada hacia atrás desde el centro final es, salvo redondeo,
$$
           \tau R(z-\xi s)+R s\,o_K(1)+O_{K,D}(R).
$$
A $L$ fijo, para $T$ suficientemente grande esto es $O_{K,D}((LT)^{2/3})$ con constante independiente de $L\ge D+1$. Las duraciones vistas desde $DT$ están entre $LT$ y $3LT$. Así el costo en (Local) es $\le C_{K,D}L^{-1/3}$. En el éxito hay acceso y la igualdad de diferencias se mantiene en la escala del marco central, con sus mismos términos afines. La interpolación puede introducir un error que tiende a cero en probabilidad en el compacto con $L$ fijo. En el límite, a ese índice determinista de continuidad, la igualdad simultánea es cerrada por la norma uniforme. Se aplica primero con un error fijo positivo y luego se hace descender a cero, obteniendo (LejosExacto).

Al tomar $L=2^j$ el fallo es sumable, lo que prueba (Lejos). Para una lista densa numerable se deducen los campos de esos índices del paisaje por esta fórmula y la continuidad en $q$. La versión continua por derecha en $\xi$ recupera todos los demás, también en cajas y por agotamiento. Se identifica así el único acoplamiento límite en (Bilateral). Para incrementos de dos puntas anteriores a un mismo corte el término del ancla en (Lejos) se cancela, con lo que bastan los núcleos hasta ese corte. La continuidad por derecha y en las puntas da el enunciado simultáneo para esos incrementos.

## 2. Marcos que se separan

Para una lista finita de marcos indexados por $a$ usamos parámetros centrales $(x_T^a,\rho_T^a)$ deterministas, $c_T^a=v'(\rho_T^a)$, y sus unidades respectivas. Se usa la misma realización de relojes. Si para cada $a\ne b$,
$$
                 \frac{|x_T^a-x_T^b|}{R}
                          +B |c_T^a-c_T^b|\longrightarrow\infty,
 \tag{Separacion}
$$
entonces los pares de (Bilateral) convergen conjuntamente a **copias independientes** del mismo par. Se usa el producto de las topologías de cada marco, con su propio cambio de índice en $J_1$. En particular se admiten varios rayos desde el mismo sitio inicial y direcciones que se aproximan con separación mucho mayor que $T^{-1/3}$.

**Prueba.** Por ajuste marginal basta considerar un límite conjunto. Para cada par los vectores con componentes $(x_T^a-x_T^b)/R$ y $B(c_T^a-c_T^b)$ tienen norma divergente. Extraemos direcciones normalizadas convergentes para todos los pares, con vectores límite $(d_{ab},e_{ab})$ de norma uno. Fuera de los ceros del conjunto finito de funciones $s\mapsto d_{ab}+s e_{ab}$, en cada intervalo temporal compacto que los evite la separación horizontal de las dos rectas centrales en unidades $R$ tiende uniformemente a infinito. Llamamos $F$ al conjunto finito de esos ceros.

Consideremos listas finitas de evaluaciones de los núcleos cuyas dos épocas, con todo el intervalo entre ellas, están en una misma componente de $\mathbb R\setminus F$ para cada evaluación. En tiempo físico se restringen los óptimos a tubos de radio $M R$ alrededor de la recta de su propio marco. Con $M$ grande el costo en probabilidad de cambiar cualquiera de los premios es $\le C_q M^{-q}$ para cada $q$, primero en límite superior en $T$, por (Tubo) de [anticoncentración](../anticoncentracion.md) aplicado con las duraciones correspondientes y con acceso. A $M$ fijo las uniones de tubos de marcos distintos son disjuntas eventualmente, pues basta separar los marcos en los tiempos comunes de la lista. Los premios restringidos en esos grupos son independientes. Se deja crecer $M$ después del límite y se recupera independencia entre marcos para todas las evaluaciones de ese tipo. La interpolación no altera el argumento en la lista finita.

Por una colección densa numerable de esas evaluaciones y la continuidad, se tiene independencia de las restricciones respectivas a todas las losas entre ceros. También están determinados sus valores hasta las fronteras con duración positiva, mediante límites interiores. Para cualquier evaluación cruzando un cero, la composición del paisaje en esos cortes recupera el valor como supremo sobre las filas intermedias reales. El supremo es medible usando las racionales por continuidad. Se usan sólo los ceros estrictamente interiores al intervalo de la evaluación y una cantidad finita de factores. Así cada paisaje completo está determinado por sus restricciones, y los paisajes son independientes. En cada marco $V$ está determinado por su propio paisaje por (Lejos). Esto fija la ley conjunta, aunque se haya extraído la dirección de separación. Se retira la extracción.

## 3. Marcos con separaciones finitas

Para completar el caso de listas de núcleos, si en dos marcos convergen las separaciones
$$
           \frac{x_T^b-x_T^a}{\tau_a R}\to d,\qquad
           \frac{B(c_T^b-c_T^a)}{\tau_a}\to e ,
$$
el segundo paisaje se obtiene del primero por la transformación
$$
 \mathcal L_b(x,s;y,t)=
 \mathcal L_a(x+d+es,s;y+d+et,t)+2e(y-x)+e^2(t-s).
 \tag{Cizalla}
$$
En efecto $\rho_b-\rho_a=\tau_a e/(B v''(\rho_a))+o(B^{-1})$ y los cocientes de unidades tienden a uno. Las puntas en el marco $a$ tienen las coordenadas trasladadas indicadas, hasta errores uniformes nulos en compactos. El término de cambio de centrado es
$$
         \frac{(\rho_b-\rho_a)(j-i)-T(t-s)(v_b-v_a)}{\sigma_b B}
                       =2e(y-x)+e^2(t-s)+o(1)
$$
por desarrollo cuadrático uniforme y $\tau_a^2=2\sigma_a v''(\rho_a)$. Los redondeos se absorben en el módulo de los campos. Por (Lejos) también queda fijado el acoplamiento de sus familias estacionarias, recuperando cada una en su propio paisaje. En una lista general se extraen separaciones convergentes o divergentes por pares. Las de separación acotada dan clases por la desigualdad triangular y las cotas de las unidades. Se aplica (Separacion) a los representantes y (Cizalla) dentro de cada clase.


En particular con separaciones finitas
$$
 V^b_\xi(y,t)=V^a_{\xi-e}(y+d+et,t)-V^a_{\xi-e}(d,0)+2ey+e^2t .
$$
Para cada $\xi$ fijo se sustituyen los núcleos de (Cizalla) en (Lejos). El origen en el primer marco es $(d+(\xi-e)s,-s)$ a antigüedad $s$, cubierto por (LejosExacto) para las dos puntas. La identidad se extiende por continuidad por derecha en el índice desde un denso numerable. En la convergencia conjunta no se exige una única reparametrización en $J_1$ para varios marcos, aun cuando sus índices de salto puedan corresponderse en el límite.

