# El horizonte como proceso de la pendiente

Se supone (CU) con la uniformidad y los factores $\sigma,\tau$ de [OSBD](osbd.md). El sentido de $\xi$ es opuesto al de la pendiente física. El resultado refuerza [horizonte §1](horizonte.md), donde se identificaron listas finitas.

## 1. Enunciados

En la notación de esa nota
$$
 \rho_\xi=\rho-\frac{2\sigma\xi}{\tau T^{1/3}},\qquad
 F^T_\xi\left(\frac{i}{\tau T^{2/3}}\right)
       =\frac{h_i^{\rho_\xi}(0)-h_0^{\rho_\xi}(0)+\rho i}{\sigma T^{1/3}}.
$$
Interpolamos en el espacio y tomamos la versión continua por la **derecha en $\xi$** de [saltos §1](saltos.md). Los perfiles se observan en un sitio y tiempo ordinarios. Fuera del rango de pendientes de un compacto interior con margen alrededor del compacto de trabajo se puede prolongar el proceso por constantes, reteniendo los valores de los extremos. Este ajuste no afecta a los compactos de $\xi$ para $T$ grande.

En cada intervalo compacto de $\xi$ se tiene
$$
 \boxed{\qquad
        F^T\ \Longrightarrow\ G
 \quad\text{en }D\big([\xi_0,\xi_1], C_{\rm loc}(\mathbb R)\big)
               \quad\text{para la topología }J_1 ,
 \qquad}
 \tag{Proceso}
$$
donde $G$ es el horizonte estacionario de [BSS](https://arxiv.org/pdf/2203.13242), con esa versión lateral. Vale también la convergencia local en el parámetro. En cada aproximación se permite un único cambio de tiempo del parámetro para todas las coordenadas espaciales.

Sean $a<b$ y las filas enteras obtenidas por los pisos de $\tau T^{2/3}a,\tau T^{2/3}b$. Un salto visible es un cambio de por lo menos uno de los gradientes entre esas filas. En el límite se usa la no constancia espacial del incremento de perfiles en $[a,b]$, equivalente al cambio de $G_\xi(b)-G_\xi(a)$ por orden. Conjuntamente con (Proceso), las medidas de conteo de los saltos visibles en la ventana, con masa uno por parámetro de salto, convergen en ley como medidas finitas en $[\xi_0,\xi_1]$. Se admite cualquier lista finita de ventanas fijas. Si $N_T,N_\infty$ denotan los números respectivos,
$$
       \lim_{T\to\infty}\mathbb E N_T=\mathbb E N_\infty
                  =2\sqrt{2/\pi}\,(\xi_1-\xi_0)\sqrt{b-a}.
 \tag{Intensidad}
$$
Los enunciados son locales uniformes en la pendiente y valen en particular para toda sucesión $\rho=\rho_T\in K\Subset I$. El proceso a tiempo cero es independiente del paisaje **futuro**.

## 2. Aproximación por listas en una malla de pendientes

En una ventana como la del enunciado, a un intervalo $J$ de $\xi$ de longitud $l>0$ le corresponde
$$
 z_T(J)=\frac{2\sigma l}{\tau T^{1/3}}\sqrt{n_T},\qquad
 n_T=\lfloor\tau T^{2/3}b\rfloor-\lfloor\tau T^{2/3}a\rfloor .
$$
Es $\le C_{K,a,b}l$ para $T$ grande y $z_T(J)/l=\sqrt{2\chi(\rho)(b-a)}+o_K(1)$. Por [saltos](saltos.md), (Numero) y (Separados), la cuenta $N_T(J)$ de ese bloque satisface
$$
         \mathbb E N_T(J)\le C l,\qquad
         \mathbb E(N_T(J)-1)^+\le l\,e(l)
                \quad\text{con } e(l)\longrightarrow0\quad(l\downarrow0)
 \tag{MallaSaltos}
$$
uniformemente para $T$ grande. No hay saltos en puntos prefijados. La cuenta sobre un bloque mayor controla la de cualquier subbloque. Para trabajar en $[-A,A]$ con perfiles anclados en cero tomamos un bloque ligeramente mayor, por ejemplo $[-A-1,A+1]$.

Damos las propiedades requeridas del límite sin presuponer control de las fechas de los saltos. A índices deterministas $\xi<\eta$ la diferencia $G_\eta-G_\xi$ es no decreciente en el espacio por el orden discreto. Para un intervalo espacial $[a,b]$, (D.1) de BSS, o (Espera) y (Atomo) de [horizonte](horizonte.md), dan
$$
 \mathbb P\big\{G_\eta(b)-G_\eta(a)\ne G_\xi(b)-G_\xi(a)\big\}
                   =1-S((\eta-\xi)^2(b-a)),
 \tag{CambioG}
$$
con $S(u)=2(1+u)\Phi(-\sqrt u)-2\sqrt u\,\phi(\sqrt u)$, donde $\Phi,\phi$ son distribución y densidad normales estándar. En efecto la separación física es $\delta=2\sigma(\eta-\xi)/(\tau T^{1/3})$, luego $n_T\delta^2/(2\chi)\to(\eta-\xi)^2(b-a)$. Al bajar $u$ a cero
$$
               1-S(u)=2\sqrt{2/\pi}\,\sqrt u+O(u).
$$
Así, en las particiones diádicas de $[\xi_0,\xi_1]$, la cantidad de intervalos con incremento positivo del observable $G_\xi(b)-G_\xi(a)$ es no decreciente con esperanza que tiende a la derecha de (Intensidad). En consecuencia es acotada casi seguramente. Esto implica que en los índices de la unión densa hay sólo una cantidad finita de valores distintos de ese observable, pues toda lista finita de esos índices aparece a un nivel común. Por monotonía, se completa a una función escalonada continua a derecha. En intervalos espaciales que contienen cero, un mismo valor del observable da el mismo perfil restringido por orden y por el ancla. La construcción en los intervalos $[-j,j]$ da una versión compatible en $C_{\rm loc}$, continua a derecha y con límites a izquierda. Coincide con los perfiles en cualquier índice determinista por (CambioG), que también excluye saltos en esos índices. Se puede tomar una lista numerable de dominios de parámetro con extremos enteros para la construcción en toda la recta. Las leyes finitas de (Horizonte) determinan la ley de esta versión. El mismo argumento de particiones en cualquier $[a,b]$ da la media límite indicada en (Intensidad).

Para un nivel fijo de partición del parámetro, la lista de perfiles del modelo y las indicadoras de cambios por intervalo de partición y ventana convergen conjuntamente a sus análogos por (Horizonte) y (Atomo). En la lista del modelo la indicadora entre dos índices fijos es exactamente la de al menos un salto del bloque, por el orden y la ausencia de saltos en índices deterministas. Para las cuentas, el error esperado de reemplazar la cantidad de cambios en cada intervalo por su indicadora se acota en total por la suma de los costos de (MallaSaltos). A paso $l$ esa suma es $\le(\xi_1-\xi_0)e(l)$. Para el límite tiende a cero por la convergencia monótona anterior. Esto prueba (Intensidad) tomando los límites en ese orden. Para la medida de conteo situamos cada salto detectado en el punto medio de su intervalo. El error adicional contra pruebas acotadas Lipschitz de norma uno es a lo sumo $l$ por salto. Esto da la convergencia de las medidas por aproximación.

Para los perfiles hacemos una aproximación también a partir de la lista. En cada intervalo usamos el perfil de su extremo izquierdo antes del punto medio y el del extremo derecho a partir de ahí. Es una aplicación continua de la lista finita para $J_1$ porque las fechas son fijas. Si en el bloque mayor no hay dos saltos en el mismo intervalo, se puede llevar cada fecha real de salto visible a su punto medio mediante una biyección creciente lineal por tramos, fijando los extremos del dominio. La desviación de la identidad es a lo sumo $l$. Tras ese cambio los perfiles aproximados coinciden exactamente con los originales en $[-A,A]$ para todo el intervalo del parámetro. La interpolación espacial del modelo no altera esta afirmación, porque las dos filas vecinas usadas están en el bloque mayor. Por (MallaSaltos) la probabilidad de fallo tiende a cero uniformemente al refinar la partición. Para la versión límite la misma propiedad vale por finitud de la cuenta en el bloque mayor. Puede usarse la métrica usual de $J_1$ con desviación uniforme del cambio de tiempo y la métrica acotada en $C_{\rm loc}$ de suma de distancias truncadas en $[-j,j]$ con pesos $2^{-j}$. El costo de ignorar $|x|>A$ en esta métrica tiende a cero. Se fija primero $A$, luego la partición y se pasa al límite en $T$. Refinando y haciendo crecer $A$ obtenemos (Proceso) conjuntamente con las medidas de conteo. Para la versión local en el índice se agotan los compactos por intervalos con extremos deterministas, donde el límite es casi seguramente continuo en los extremos.

## 3. Evolución conjunta por el paisaje

También se puede guardar el paisaje futuro y para cada $\xi$ la función de $(y,t)$, $t>0$, dada por la evolución desde $F^T_\xi$, en la misma normalización del marco central. Es decir, para $j=\lfloor cTt+\tau T^{2/3}y\rfloor$ se interpola
$$
         \frac{h_j^{\rho_\xi}(Tt)-h_0^{\rho_\xi}(0)+\rho j-Tt\,v(\rho)}
              {\sigma T^{1/3}} .
$$
A $T$ fijo en cada compacto basta un conjunto finito de antepasados a tiempo cero, casi seguramente, por los conos de Poisson en tiempo acotado y las filas terminales en una lista finita. Así las salidas interpoladas pertenecen a $D$ en el índice antes de pasar al límite. El límite en la componente de evolución es
$$
                 \sup_x\{G_\xi(x)+\mathcal L(x,0;y,t)\}.
 \tag{Familia}
$$
La convergencia es conjunta para $J_1$ en el índice con valores en el producto de los perfiles y las funciones continuas locales de $(y,t)$ tras interpolación. La interpolación de salidas se puede tomar en una malla común, con distancia uniforme a los valores originales tendiente a cero en probabilidad en cada compacto de $y,t,\xi$.

En efecto, en todo compacto de índices, por el orden de incrementos y el ancla todos los perfiles quedan en cada punto entre los dos perfiles extremos. Por ello se tiene (Lineal) de [consecuencias §2](consecuencias.md) con una constante común y una variable ajustada común, usando (EspP) para las dos pendientes extremas, incluida la deriva. El recorte (Libre) funciona simultáneamente para todos los índices, utilizando en cero el mismo candidato. En el límite se aplica el mismo argumento con las marginales brownianas con deriva y la cota global del paisaje. En una base espacial compacta el máximo es continuo para la norma uniforme y es compatible con un mismo cambio de tiempo del índice para la entrada y la salida. Más precisamente, tras representar la convergencia conjunta con el futuro, independiente de los perfiles, en cada compacto se puede usar el cambio de tiempo de (Proceso). La convergencia local uniforme resultante de las entradas y del paisaje implica la de los máximos restringidos. Para pasar de la malla espacial al continuo basta la equicontinuidad espacial de todos los perfiles límite en el compacto, consecuencia de que en un intervalo mayor sólo hay una cantidad finita de perfiles allí. Con la aproximación cruda de (Paisaje) los mismos máximos continuos aproximan uniformemente las salidas originales. Se usa un compacto mayor de parámetros de espacio y tiempo con margen para la interpolación. Al retirar las restricciones se obtiene (Familia). No se postula que el horizonte inicial sea independiente del paisaje de los tiempos negativos en el acoplamiento original.
