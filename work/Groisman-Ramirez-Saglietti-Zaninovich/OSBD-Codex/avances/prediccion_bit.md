# Qué grados de la caja predicen el bit de un puente

**Resultado parcial bajo (CU).** Se puede restringir (UnBit) de [un bit del puente](bit_puente.md) a un intervalo de grados de Poisson, sin cambiar la mediana, el tamaño de la caja ni los extremos deterministas del puente. Una dificultad es que un salto arbitrariamente pequeño del premio puede cambiar el bit. Usaremos una comparación de las dos predicciones ordenadas, la del bit y la de un recorte Lipschitz. Para el recorte controlamos la energía de un puente desde una semilla y la cantidad de sitios de déficit pequeño en un corte intermedio. Los controles de §2 no usan la potencia de presión buscada.

## 1. Enunciado

Con las convenciones de [un bit del puente](bit_puente.md) §1 sean $s$ una pendiente de un compacto interior, $c=v'(s)$, $m=\lfloor cT\rfloor$, $2<p\le3$, $\xi=(p+1)/(2p)$. Ponemos
$$
 Y_j=H^+_{0,T}(j-m,j),\quad X_j=\mathbf1_{\{Y_j>b_*\}},\quad
 \mathcal B_j=\{(i,u):0.49T\le u\le 0.51T,\quad
                    n\le i-j+c(T-u)\le 2n\},
$$
donde $b_*$ es la mediana entera inferior de $Y_0$. El premio es cero en falta de acceso. Sean $\mathcal G_j$ los relojes de $\mathcal B_j$, y $\mathcal P_k$ la proyección de grado $k$ en los relojes físicos de la recta según [objetivo](objetivo.md) §37. Los datos se toman en la ley ordinaria sin sesgo de Palm. Definimos
$$
            V_k=\|\mathcal P_k\mathbb E[X_0\mid\mathcal G_0]\|_2^2 .
$$
Bajo (CU) existe $b>0$ suficientemente pequeño tal que para todo $a>0$ fijo **la potencia $p$ equivale** a
$$
 \boxed{\displaystyle
       \sum_{b\log T< k\le a T^{1-2/p}} V_k=o(1)
       \quad\text{si}\quad T^\xi=o(n),\quad n=o(T).}
 \tag{GradosBit}
$$
Se pide la cota en cada compacto con la uniformidad en $s$ de la referencia. El $b$ se puede disminuir. Puede depender del compacto ampliado, y no depende de $a$. En particular para $p=3$ se puede tomar un múltiplo positivo arbitrariamente pequeño de $T^{1/3}$ como corte superior.

Hay dos variantes. Basta en ambas pedir el régimen más restringido $T^\xi=o(n)$, $n=o(T^{3/4})$.

* Se puede usar $A T^3/n^4$ en lugar de $a T^{1-2/p}$ si se pide la estimación para **todo** $A>0$ fijo.
* Tomemos dos copias compartiendo sólo un proceso de tasa $1-\lambda$ en $\mathcal B_0$ y completadas independientemente allí y fuera. Basta y es necesario que la covarianza de sus dos bits sea $o(1)$ con $\lambda=a T^{2/p-1}$ para un $a>0$ fijo, o con $\lambda=a n^4/T^3$ para un $a>0$ fijo.

Las pruebas se dan abajo. Ninguno de esos pequeños órdenes está demostrado en el extremo. Los supremos sobre pendientes se toman en compactos interiores con margen de ampliación como en [I] §7.

## 2. Dos estimaciones para una semilla

Escribimos $x=(i,u)$, $\mu$ conteo por Lebesgue y $\Delta_x$ para la diferencia por añadir la marca $x$. Se cumple para todo $q\ge1$ fijo
$$
       \boxed{\displaystyle
       \int_{\mathcal B_0}\mathbb E|\Delta_x Y_0|^q\,d\mu(x)\le C_q T .}
 \tag{EnergiaSemilla}
$$
Además, para una lista determinista $Q$ de a lo sumo $1+\log T$ puntos de $\bigcup_{0\le j\le n/8}\mathcal B_j$ a tiempos distintos,
$$
       \boxed{\displaystyle
       \mathbb E\sum_{0\le j\le n/8} [Y_j(N+Q)-Y_j(N)]
                             \le C(1+\log T)^C .}
 \tag{ListaSemilla}
$$
Aquí $N$ son los relojes físicos y se identifica una lista con la medida que suma sus átomos. Basta $n/T$ suficientemente pequeño y $T$ grande. Las cotas valen uniformemente en esos parámetros. Usamos la hipótesis (CU) en una ampliación del compacto y [C] (Gauss), cuya prueba se revisa en [auditoría del vacío](auditoria_vacio.md) §8.

### 2.1. Comparación con rectas de horizontes sucesivos

Damos los detalles para los dos usos de la comparación. Por traslación tomemos la semilla $-m$. En $u\in[0.49T,0.51T]$ y $|i+c(T-u)|\le 4n$ ponemos $z=(v')^{-1}((i+m)/u)$, en el compacto ampliado si $n/T$ es pequeño. Para esta prueba conservamos el valor $-\infty$ de las alturas $h_i(u-)$ desde la semilla cuando no hay acceso. Sea $G(i,u)\ge1$ el menor número $g\ge1$ para el que
$$
              1+\max(h_i(u-),h_{i-1}(u-))\le h_i(u-)+g .
$$
Vale uno si ambas alturas son $-\infty$, e infinito si sólo la de $i$ lo es. Los relojes que se examinan siempre son los **anteriores** a $u$.

Para $y_0\le y\le T$ el evento $G(i,u)>y$ se puede cubrir por una unión de pruebas, una por nivel $l\ge0$, de probabilidades a lo sumo $C(1+\Lambda^l y)^C e^{-c_1 y 2^l}$. Cada prueba usa sólo relojes a distancia espacial y temporal a lo sumo $C \Lambda^{l+1} y$ de $(i,u)$, con $\Lambda>1$ fijo. Otro uso de la comparación dice que para $1\ll L\le u$ entero, salvo probabilidad $\le C(1+L)^C e^{-c_1\sqrt L}$, todos los óptimos desde la semilla hacia $(i,u-)$ quedan, durante los últimos $L$ tiempos, en
$$
                  |x-i+v'(z)w|\le C L^{7/8},
                        \qquad 0\le w\le L,
 \tag{UltimoTubo}
$$
a edad $w$. Si no hay acceso este último enunciado es vacuo.

Para comprobar las afirmaciones usamos el argumento de (Orden) de [Palm por unidades](palm_unidades.md) §2, con cierre en la semilla. Sean $L_l=\Lambda^l L$ hasta $L_J\le u<\Lambda L_J$, y $L_{J+1}=u$. Sea $a_l=\theta^l a$ con $\theta>0$ pequeño fijo y $\Lambda\theta^4\ge 2$. Tomamos hacia $i$ e $i-1$ los perfiles lineales de pendiente $z\pm a_l$ a horizonte $L_l$. Aquí $a>0$ es pequeño y para los dos usos $L_l a_l$ es suficientemente grande en todos los niveles.

Escribimos $\kappa,K$ para las constantes inferior y superior de la separación cuadrática entre $v$ y sus tangentes. Salvo probabilidad $C(1+L_l)^C\exp(-c_2 L_l a_l^4)$ se dan las siguientes comparaciones en el paso $l\to l+1$.

1. Todo óptimo corto a cualquiera de los extremos tiene desplazamiento $d$ con $\pm(d-v'(z)L_l)\ge 3\kappa a_l L_l/4$ para el signo correspondiente. Se compara el premio con el de la recta de pendiente $z$, con errores menores que $\epsilon L_l a_l^2$ para $\epsilon$ pequeño. Se usa la parábola inferior.
2. Todo óptimo largo en los últimos $L_l$ tiempos tiene desplazamiento $d$ con $|d-v'(z)L_l|\le\kappa a_l L_l/4$. Para $z'=z\pm a_{l+1}$, la cota superior del tramo final con su inclinación $z'$ es
$$
    L_l v(z')+(4K\theta^2+\epsilon)L_l a_l^2
                    -\theta a_l |d-v'(z)L_l|
$$
por comparación con $z'\pm\theta a_l$. La parte anterior con la misma inclinación se acota por su forma más $\epsilon L_l a_l^2$ para cada $0\le d\le 3L_l$. El total es al menos su forma menos ese error. Se eligen primero $\theta$ y luego $\epsilon$ con $4K\theta^2+3\epsilon<\kappa\theta/4$. Para $d>3L_l$ basta el cono de Poisson.
3. En el paso final se exige además el punto 1 para el horizonte $u$ con $a_{J+1}$ en vez de $a_l$. Así los orígenes de esos óptimos hacia $i$ en tiempo cero encierran a $-m$. La probabilidad de fallo tiene la cota del paso $J$, cambiando la constante del exponente.

Los errores declarados se obtienen por [C] (Gauss) a horizontes entre uno y $\Lambda L_l$, con la tolerancia indicada, y para horizontes menores que uno por la cuenta factorial de caminos y el camino vertical. Las pruebas pueden restringirse al rectángulo de radio $C \Lambda L_l$ incluyendo como fallo que un cono de los extremos considerados llegue al borde. Se detecta esto último dentro del mismo rectángulo y el costo es exponencial en $L_l$. Se incluyen los $O(1+L_l)$ extremos intermedios del punto 2.

Para el gradiente se toma el signo positivo. El óptimo corto hacia $i$ empieza su tramo a la izquierda del óptimo largo hacia $i-1$ en el mismo corte. Intercambiando en un encuentro se obtiene que la altura en $i-1$ menos la de $i$ para el perfil largo no supera esa diferencia para el perfil corto. En el último horizonte el óptimo lineal hacia $i$ empieza a la izquierda de la semilla. La misma comparación vale con el óptimo desde la semilla hacia $i-1$ si existe, y en ese caso implica también acceso hacia $i$. Así $G(i,u)$ es a lo sumo uno más la parte positiva del gradiente lineal corto. Tomamos $a$ fijo y $L=\lfloor c_0 y\rfloor$ con $c_0>0$ pequeño. Para la primera recta basta el camino vertical hacia $i$ y la cota superior hacia $i-1$ por su altura inicial más $1+|z+a|$ veces la máxima cantidad de marcas cobrables hacia ese extremo. La probabilidad de superar $y$ en $G$ cuesta a lo sumo $C e^{-c_3y}$, pues para $k$ marcas la cuenta de palabras da $2^k L^k/k!$. También se localiza esta prueba, incluyendo el cono. Con $L_l a_l^4\ge c_4 2^l y$ quedan los testigos afirmados.

Para (UltimoTubo) tomamos $a=L^{-1/8}$. En el tránsito de un horizonte al siguiente todos los óptimos del horizonte mayor hacia $i$ están entre los óptimos extremos del menor, de signos positivo y negativo, en su tramo común. En efecto si alguno pasa a la izquierda de todos los óptimos positivos en un instante, ya se había encontrado con uno de ellos por el orden de partida en el corte más reciente. Intercambiar en ese encuentro da un óptimo positivo que pasa por la fila en cuestión, absurdo. El otro lado es igual. Se usa el mismo argumento con la semilla al cerrar. Para los primeros dos perfiles, de horizonte $L$, todo óptimo está en la banda declarada salvo el error indicado. En cada edad entera $w\le L$ basta repetir la comparación del punto 2 para $z'=z\pm a$ con perturbación $\pm a$ y error $L a^2$ en ambas partes y en el total. El mayorante del tramo final lleva entonces la penalización $-a|d-v'(z)w|$ más $O(L a^2)$ sobre la forma. Se usa la unión sobre $O((1+L)^2)$ pruebas y la monotonía de la posición entre edades enteras. Los errores suman la cota de (UltimoTubo), pues $L_l a_l^4\ge 2^l\sqrt L$.

### 2.2. Cobro a lo largo de una trayectoria

Fijemos $y_0\le y\le T$ y un nivel $l$ de las pruebas de §2.1. En cada celda de una fila $i$ y un intervalo temporal $[v,v+1)$, $v$ entero, contamos las marcas de $\mathcal B_0$ que dan fallo en la prueba de ese nivel a tiempo inmediatamente anterior a la propia marca. Llamemos $M_{i,v}$ al conteo. Por Mecke y porque la marca no figura en los datos de prueba,
$$
     \mathbb P\{M_{i,v}\ge1\}\le\mathbb E M_{i,v}
          \le p_l=\min(1,C(1+\Lambda^l y)^C e^{-c_1 y 2^l}).
$$
Por la cota de Poisson de media uno y la media geométrica, $\mathbb P(M_{i,v}\ge h)\le C p_l^{1/2} e^{-c_2 h}$ para todo entero $h\ge1$. Dividimos las celdas en clases según los residuos de ambas coordenadas módulo $\lceil C_0 \Lambda^{l+1} y\rceil$. Para $C_0$ grande los conteos de celdas distintas en cada clase son independientes por la localización de §2.1, incluso cuando los parámetros de las pruebas varían según la marca.

En una clase, el número de celdas distintas visitadas por un camino, de conteo al menos $h$, tiene máximo sobre todos los caminos de esperanza a lo sumo
$$
                       C T p_l^{1/4}e^{-c_3 h}.
$$
En efecto, para alcanzar $k$ celdas se requieren $k$ pares distintos de coordenadas en orden no decreciente en ambas. Como la caja está en un rectángulo de lados $O(T)$, $k\le C T$ y hay a lo sumo $\binom{\lceil C T\rceil+k}k^2$ listas, acotadas por $(C'T/k)^{2k}$. La unión y la independencia dan cola a lo sumo $\min(1,(A/k)^{2k})$ con $A=C'' T p_l^{1/4}e^{-c_3 h}$. La suma de esas cotas es $O(A)$, separando en $k\le2A$ y $k>2A$ y usando la serie geométrica directamente para $A<1/2$.

Sumamos sobre $h$, las clases y los niveles $l$. La potencia fija de $\Lambda^l y$ se absorbe en la exponencial de $y2^l$. Resulta
$$
 \mathbb E\sup_\pi \sum_{x\in N\cap\mathcal B_0:\,x\text{ cobrada por }\pi}
                          \mathbf1_{\{G(x)>y\}}
                            \le C T e^{-c_4 y},
 \tag{CaminoTestigo}
$$
donde se toma cualquier camino permitido. Sin el indicador el mismo argumento de celdas, con una clase y la cola de Poisson, da $C T$.

Por Mecke el lado izquierdo de (EnergiaSemilla) es
$$
 \mathbb E\sum_{x\in N\cap\mathcal B_0}
                 (Y_0(N)-Y_0(N-\delta_x))^q .
$$
Cada término positivo procede de una marca cobrada en **un mismo** óptimo elegido cuando hay acceso. En efecto quitar una marca que ese camino no utiliza no le quita premio ni acceso. Si $G(x)<\infty$, la pérdida al quitarla es a lo sumo $G(x)$ por comparación de los perfiles en el corte de la marca y monotonía más conmutación con sumas constantes. Se conserva el acceso en ese caso. Para $G(x)\le T$ se integra (CaminoTestigo) y para $G(x)>T$ se cobra a lo sumo $Y_0^q$. La probabilidad de alguna de estas últimas marcas en el óptimo es $\le CT e^{-c_4 T}$. El número de marcas cobradas es $Y_0$, de normas de orden fijo $O(T)$ por la cuenta de palabras. Cauchy–Schwarz da un costo despreciable y queda probado (EnergiaSemilla).

### 2.3. Cuántos sitios puede usar un camino de premio casi óptimo

Para $u$ en el intervalo central y $|i+c(T-u)|\le4n$ decimos que $i$ es candidato si hay un camino desde $(-m,0)$ hasta $(0,T)$ que pasa por $i$ en $u$ y logra premio al menos $Y_0-z_*$, con $0\le z_*\le C_*(1+\log T)^2$. Uniformemente en $u$ el número medio de candidatos cumple
$$
              \mathbb E\,\#\{\text{candidatos}\}
                          \le C(1+\log T)^C .
 \tag{CandidatoSemilla}
$$
Se sigue la idea de [premio espacial](premio_espacial.md) §3. Fijamos $L=\lceil(1+\log T)^{80}\rceil$, eventualmente menor que $u$. Para cada $i$ hacemos un ensayo distinto añadiendo un Poisson independiente de tasa $8(1+z_*)/L$ en el tubo determinista de (UltimoTubo) de ese sitio durante los últimos $L$ tiempos antes del corte. Si $i$ es candidato, se puede usar un prefijo óptimo hacia $i$. Fuera del fallo de (UltimoTubo) los puntos añadidos en la trayectoria ocupada de ese prefijo son cobrables y tienen ley de Poisson de media $8(1+z_*)$ a datos originales fijos. Con probabilidad condicional al menos $1/2$ se eleva estrictamente el máximo. Todo nuevo ganador debe tocar el tubo.

Para $\lambda=8(1+z_*)/L$ y $V$ el volumen del tubo, $\lambda^2 V=O((1+\log T)^{-6})$, $\lambda V\ge 1$ para $T$ grande. La densidad $Z$ de los datos de salida respecto de los originales es $e^{-\lambda V}(1+\lambda)^{N_{\rm tubo}}$. Tiene segunda norma acotada y $\mathbb P(Z>2)$ decrece más rápidamente que cualquier potencia inversa de $T$ por Chernoff, como en (DensidadTupla) de [persistencia](persistencia_ventana.md). Tras cambiar de medida se conserva sólo que un óptimo prefijado toque el tubo, evento vacío en falta de acceso. Sumando en $i$, el costo de $Z>2$ y los fallos de (UltimoTubo) es despreciable por Cauchy–Schwarz y $O(T)$ sitios.

Con $Z\le2$ basta contar los tubos tocados por el mismo óptimo. Salvo probabilidad $O(T e^{-c_5 L})$, todos los caminos hacia cualquiera de las filas entre $-m$ y cero al tiempo $u$ avanzan a lo sumo $C L$ filas en ese último tramo. Basta la unión sobre las filas y el cono hacia atrás. En ese éxito el sitio de paso del óptimo en $u$ queda a distancia $O(L)$ de cada $i$ cuyo tubo toca. En la excepción basta contar $O(T)$ sitios. Esto prueba (CandidatoSemilla).

### 2.4. Una lista fija de adiciones

En (ListaSemilla) fijamos $j$ y trabajamos primero con el puente correspondiente. Todos los puntos de $Q$, trasladados por $-j$, cumplen la condición de uso de §2.1. Salvo probabilidad $O(T^{-12})$ sus $G$ en el ambiente original están acotados por $C_0(1+\log T)$ para $C_0$ grande. En ese éxito cada prefijo de adiciones en orden cronológico altera el perfil a lo sumo en la suma de esos $G$ hasta el corte correspondiente. Se conservan también los sitios accesibles. Es una inducción por monotonía y conmutación con la suma de constantes, usando la definición de $G$ para la siguiente marca. Fijamos $z_*=C_*(1+\log T)^2$ mayorante de la suma.

Si la lista mejora el premio, un óptimo mejorado usa alguna adición. Sea $(i,u)$ la última que usa. El prefijo mejorado en ese corte vale a lo sumo la altura original en $i$ más $z_*$. El resto del camino, sin más adiciones usadas, está disponible en el ambiente original. Por ello $i-j$ es candidato en el ensayo trasladado sin adiciones. La ganancia está acotada por $z_*$. Para $(i,u)$ fijo al sumar en $j$ las probabilidades de esa candidatura, por traslación resultan sitios distintos de la prueba de §2.3 en la misma ley. La suma está acotada por (CandidatoSemilla). Se suma sobre las a lo sumo $1+\log T$ adiciones. En el fallo de las cotas de $G$ basta observar que el premio mejorado no supera el número total de marcas en $[j-m,j]\times[0,T]$ más la longitud de la lista, de segunda norma $O(T^2)$. Cauchy–Schwarz y suma sobre $O(T)$ traslados dan costo $O(T^{-3})$. Queda probado (ListaSemilla).

## 3. Grados de una predicción con recorte

Sea $h\ge1$ una escala auxiliar y $\ell=1+\lfloor n/8\rfloor$. Usamos el promedio de los traslados $0\le j<\ell$,
$$
    U_j=\min\{1,(Y_j-b_*)^+/h\},\qquad
    B=\frac1\ell\sum_{j<\ell}\mathbb E[U_j\mid\mathcal G_j],\qquad
    A=\frac1\ell\sum_{j<\ell}\mathbb E[X_j\mid\mathcal G_j].
$$
En particular $0\le B\le A\le1$ y $\mathbb E A\le1/2$. Todas las proyecciones se realizan en el mismo ambiente físico, con el exterior de la caja respectiva integrado en cada término. Se tienen las cotas
$$
 \boxed{\begin{aligned}
     \sum_{k\ge1} k \|\mathcal P_k B\|_2^2&\le C T/h^2 ,\\
     \sum_{1\le k\le b\log T}\|\mathcal P_k B\|_2^2
                               &\le C_\epsilon T^{1+\epsilon}/(n h^2).
 \end{aligned}}
 \tag{RecorteBit}
$$
En la segunda, para cada $\epsilon>0$ fijo se elige $b>0$ suficientemente pequeño. Se va a usar $\epsilon=1/6$.

La primera desigualdad es la fórmula de energía de Poisson para $B$, Jensen para el promedio y cada esperanza condicional, y (EnergiaSemilla) con $q=2$. En efecto, la inserción no cambia la predicción fuera de la caja, y dentro se integra la diferencia respecto del exterior. La función de recorte es $1/h$-Lipschitz. Para recordar la fórmula, el núcleo $f_k(F)$ de §37.1 de [objetivo](objetivo.md) al distinguir un punto $x$ coincide con el de orden $k-1$ de $\Delta_x F$. Así $\int\mathbb E(\Delta_x B)^2d\mu(x)=\sum k\|\mathcal P_k B\|_2^2$ por la isometría con factorial. Aquí todos los funcionales son acotados, en una región de medida finita.

Para la segunda sea $Z_x=\ell h\Delta_x B$ con $x$ en $\mathcal U=\bigcup_{0\le j<\ell}\mathcal B_j$. Se verifica para toda lista $Q$ de a lo sumo $\log T$ puntos de $\mathcal U$ con tiempos distintos entre sí y del de $x$,
$$
           \|Z_x(N+Q)\|_1\le C(1+\log T)^C,\qquad
           \|Z_x(N+Q)\|_2\le C T^3 .
$$
Para cada $j$ sólo intervienen las adiciones de $Q$ en $\mathcal B_j$. Tras integrar el exterior y promediar en el ambiente, por monotonía y Lipschitz el costo en primera media de ese término multiplicado por $h$ es a lo sumo
$$
       \mathbb E\big[Y_j(N+Q+\delta_x)-Y_j(N)\big].
$$
Se usa que la diferencia entre una lista ampliada y una parcial no supera la de la primera con el ambiente sin añadir puntos. La suma tiene la cota de (ListaSemilla). Para la segunda norma basta el conteo de marcas de §2.4 y la desigualdad triangular.

Aplicamos (GradosNormalizados) de [objetivo](objetivo.md) §37.1 a $Z_x$ en $\mathcal U$. Si $q$ es par y $q'=q/(q-1)$, la interpolación da para las normas de orden $q'$ la cota $C(1+\log T)^C T^{6/q}$. El factorial en ese lema controla directamente la norma del componente de grado $j$, con costo $(4 e q)^m$ si $j\le m$ y se permitieron $m$ puntos adicionales. Se elige primero $q$ grande fijo y después $b>0$ pequeño para que $12/q+2b\log(4 e q)<\epsilon$. Usando $m=\lfloor b\log T\rfloor$ resulta
$$
              \sum_{j=0}^{m-1}\|\mathcal P_j Z_x\|_2^2
                      \le C_\epsilon T^\epsilon .
$$
La cota vale para casi todo $x\in\mathcal U$ con la misma constante. Integramos y dividimos por $\ell^2 h^2$, con $\mu(\mathcal U)\le C n T$. Distinguir un punto como en la primera parte da en el lado izquierdo la suma con factor $k$ hasta grado $m$ para $B$. Al retirar el factor queda (RecorteBit).

## 4. Transferir al bit sin cambiar la mediana

Bajo la potencia, (UnBit) implica las cotas de §1 por ortogonalidad. Para la versión con dos ambientes la covarianza es
$$
                         \sum_{k\ge1}(1-\lambda)^k V_k
 \tag{RuidoBit}
$$
por independencia de los exteriores y la isometría de Poisson en los relojes comunes, como en [objetivo](objetivo.md) §34.2. La misma fórmula se obtiene primero en conteos compensados sobre celdas disjuntas, donde la covarianza de cada par es $1-\lambda$ por el volumen, y luego por densidad.

En caso de fallo usamos exactamente el récord y la construcción de [un bit del puente](bit_puente.md) §4. Recordamos los datos y la pequeña modificación necesaria al trasladar. Para el centro $s=\rho$ del récord y su parámetro de presión $b_{\rm rec}$,
$$
 H=1/b_{\rm rec},\qquad M_*=\Delta_{b_{\rm rec}}(\rho)/b_{\rm rec}^p\to\infty,
 \qquad t=H^p/M_*,\qquad R=\sqrt{tH}.
$$
En particular $H/\sqrt t\to0$ por [G] (Pol). Hay $\tau,z,\pi,D>0$ fijos y $k=c\tau t+O(DR)$ con $|k-c\tau t|\le D R$ de modo que un camino en una banda de radio $D R$ desde un origen determinista alcanza en tiempo $\tau t$ el desplazamiento $k$ con premio al menos $\tau t v(s)-sk+zH$ con probabilidad al menos $\pi$. Es la señal de [auditoría del vacío](auditoria_vacio.md) §3 localizada por (TuboBit). Se fija un entero $J$ suficientemente grande, $r=J^{7/4}$,
$$
        T=(2r+J\tau)t,\qquad n=\lceil8(D+1)JR\rceil,\qquad
        h=JzH/4 .
$$
Se cumple $T^\xi=o(n)$ y $n=o(T^{3/4})$, por $H/t^{1/p}\to\infty$ y $H/\sqrt t\to0$. En $[rt,T-rt]$ tomamos $J$ éxitos concatenados empezando en la fila más próxima a $-c(T-rt)+3n/2$. El suceso $E$ tiene probabilidad $\ge\pi^J$ y es medible en **cada** $\mathcal G_j$ del promedio. En efecto $|i+c(T-u)-3n/2|\le 1+J D R$ en las bandas usadas y $0\le j\le n/8$, con el intervalo temporal contenido en el de la caja.

Para cada $j$ se enlazan $j-m$ y $j$ a la concatenación con dos tramos de duración $rt$. Los desplazamientos difieren de $crt$ en $O(n)$ con constante uniforme en $j,J$. Se tiene $R_{rt}\ge J^{7/6}R$, $B_{rt}\le J^{7/8}H$ y $B_T\le\sqrt{2r+J\tau}\,H$ por [I] (EscBi). Por (PuBi) y el cono, los dos tramos pierden en total a lo sumo $JzH/2$ respecto de la forma inclinada y tienen acceso salvo probabilidad $O(J^{-1/8})+o(1)$. Se usa $n/R_{rt}=O(J^{-1/6})$ después de avanzar en el récord. Los relojes de esos tramos son independientes de $E$, aunque la caja pueda incluir parte de ellos. No se pide éxito simultáneo sobre todos los $j$. Además $b_*\le Tv(s)-sm+C B_T$ por la cota superior lineal en (PuBi). Elegimos $J$ de modo que la mediana esté a lo sumo $JzH/4$ sobre $Tv(s)-sm$ y la probabilidad de fallo de los enlaces sea menor que $1/8$, para el récord suficientemente avanzado. En el éxito junto con $E$ se tiene $Y_j\ge b_*+h$. Por tanto
$$
             \mathbb E[B\mid E]\ge7/8,\qquad
             \mathbb P(B>3/4)\ge \pi^J/2 .
$$

Las variables $A,B$ son crecientes en los relojes por la construcción de sus proyecciones, pues se puede integrar un exterior independiente en cada caja. Por asociación de Poisson las covarianzas entre los indicadores $\mathbf1_{\{A>u\}},\mathbf1_{\{B>v\}}$ son no negativas. Para recordar la justificación basta proyectar los indicadores en conteos de particiones finitas refinantes de $\mathcal U$. Las proyecciones son crecientes en los conteos por la representación de los puntos uniformes en las celdas. Se usa la desigualdad de asociación para variables independientes, obtenida por condicionamiento e inducción desde la covarianza en una coordenada, y se pasa a segunda norma. En el rectángulo $9/16<u<5/8$, $11/16<v<3/4$ se tiene $\{B>v\}\subset\{A>u\}$ y $\mathbb P(A>u)\le(1/2)/u$. Así la covarianza de esos indicadores es al menos $\pi^J/18$. Integrando en los dos umbrales,
$$
                          \operatorname{Cov}(A,B)\ge c_J>0 .
 \tag{OrdenBit}
$$
El paso usa el orden de los dos recortes **después de proyectar**. La sola existencia de un evento que elevara ambas medias no justificaría una cota inferior de covarianza.

Por (RecorteBit), la suma de los grados de $B$ entre uno y $b\log T$ cuesta $o(1)$ en varianza, pues $h\asymp_J H$, $n\asymp_J R$ y $1+1/6-\xi-2/p\le-1/6$. Por la primera línea de esa cota la varianza en grados $>A_0 T^3/n^4$ es a lo sumo $C_J/A_0$ ya que $n^4\asymp_J T^2 H^2$. Se elige $A_0$ fijo suficientemente grande según $c_J$. Por Cauchy–Schwarz y $\operatorname{Var}(A)\le1$, esos dos rangos contribuyen a (OrdenBit) en módulo menos que $c_J/2$ para el récord avanzado. Queda
$$
   \sum_{b\log T<k\le A_0 T^3/n^4} V_k
    \ \ge\sum_{b\log T<k\le A_0 T^3/n^4}
                      \|\mathcal P_k A\|_2^2\ \ge c_J^2/4 .
$$
La primera comparación se debe a Jensen y la invariancia por traslación de la ley y del grado. La segunda usa nuevamente Cauchy–Schwarz y $\operatorname{Var}(B)\le1$. Como $T^3/n^4=o(T^{1-2/p})$, esto contradice (GradosBit) para cada $a>0$ fijo. En (RuidoBit) los pesos en estos grados tienen ínfimo separado de cero con cualquiera de las dos elecciones de $\lambda$ y $a>0$ fijo. Quedan probadas también las variantes. $\square$

**Obstáculo.** (RecorteBit) por sí sola no acota la suma intermedia del bit. El costo $(4 e q)^m$ de las secciones en (GradosNormalizados) compite con una potencia de $T$ y sólo llega a $m$ logarítmico. Por el otro extremo la estimación lineal de energía retira grados mayores que un múltiplo de $T^3/n^4$ cuando se ensaya el fallo. En el caso $p=3$ quedan órdenes que pueden crecer casi como $T^{1/3}$. La vuelta de la potencia a (Objetivo) es [I] (Vacio), como en la referencia del bit. Esta reducción no da aún una mejora de potencia.

## 5. Grados simultáneos en cajas disjuntas

**Refuerzo bajo (CU).** Basta pedir la extinción de una componente que necesite simultáneamente datos de varias cajas elegidas de antemano. Para un entero $q\ge2$ fijo y números reales fijos $r_i$, $1\le i\le q$, tomamos intervalos $[r_i,r_i+1]$ a distancia positiva entre sí y de cero. Se pueden elegir a ambos lados, por ejemplo $[-2,-1]$ y $[1,2]$. Sean
$$
   \mathcal C_{i,j}=\{(x,u):0.49T\le u\le0.51T,\quad
            r_i n\le x-j+c(T-u)\le(r_i+1)n\}.
$$
Para una lista de cajas disjuntas $\mathcal C=(\mathcal C_1,\ldots,\mathcal C_q)$ y un conjunto de enteros positivos $I$, sea $\Pi_{\mathcal C,I}$ la proyección ortogonal sobre los núcleos de Poisson que usan **sólo** puntos de la unión y cuyo número de argumentos en cada caja pertenece a $I$. Se entiende la suma sobre todos esos grados. Es la proyección producto de las proyecciones en cada una de las cajas y la esperanza en el complemento, por independencia. El convenio equivale a restringir los núcleos simétricos a esos conjuntos de argumentos, como se comprueba en productos de conteos compensados en celdas disjuntas y luego por densidad. En particular, al ampliar las cajas manteniéndolas disjuntas, el espacio proyectado sólo crece.

Para cada disposición anterior la potencia $p$ equivale a
$$
  \boxed{\displaystyle
    \|\Pi_{(\mathcal C_{i,0})_{i=1}^q,I} X_0\|_2^2=o(1),
    \qquad I=\{k:b\log T<k\le aT^{1-2/p}\},}
 \tag{CajasSimultaneas}
$$
para $a>0$ fijo arbitrario y $b>0$ suficientemente pequeño, en $T^\xi=o(n)$, $n=o(T^{3/4})$, localmente en pendientes. También se admite el extremo superior $A_0 T^3/n^4$ si se pide el pequeño orden para todo $A_0>0$ fijo. En ambos casos se trata de una sola mediana de un puente. El criterio con $q=2$ no pide siquiera que desaparezca la información de cada caja por separado.

**Prueba.** Bajo la potencia la unión completa está fuera del tubo de (TuboBit) a $D$ fijo para el índice suficientemente avanzado. Se reemplazan sus relojes por una copia independiente como en (ExteriorBit). Esto da incluso el pequeño orden para la varianza de la predicción en toda la unión.

Supongamos un fallo. Tomamos los parámetros de §4 con $J$ suficientemente grande según la disposición de cajas y $q$. Para cada $i$ fijamos la caja interior
$$
    \mathcal C_i^-=\{(x,u):0.49T\le u\le0.51T,\quad
      (r_i+1/4)n\le x+c(T-u)\le(r_i+3/4)n\}
                     \ \subseteq\ \bigcap_{0\le j<\ell}\mathcal C_{i,j},
$$
y sea $\mathcal H_i$ su información. Usamos
$$
   \bar X=\ell^{-1}\sum_{j<\ell} X_j,\quad
   B_i=\mathbb E\left[\ell^{-1}\sum_{j<\ell} U_j\ \bigg|\ \mathcal H_i\right],
      \qquad \mathbb E[\bar X\mid\mathcal H_i]\ge B_i .
$$
El uso de la **misma** caja interior para todos los traslados en esta proyección asegura la última comparación. Sea $\delta=2^{-q-4}$. La concatenación de §4 se sitúa para cada $i$ con centro $(r_i+1/2)n$ en la coordenada $x+c(T-u)$. Cabe en $\mathcal C_i^-$ pues $1+JDR<n/4$. El error de desplazamiento al conectar es $O(n)$ con constante dependiente de los $r_i$. Por tanto, eligiendo $J$ fijo suficientemente grande y avanzando en el récord,
$$
       \mathbb E[B_i\mid E_i]\ge1-\delta/8,
       \qquad \mathbb P(B_i>1-\delta/4)\ge\pi^J/2 ,
$$
donde $E_i$ es el evento de concatenación en la caja respectiva. Sólo se usa este argumento para una caja a la vez.

Tomamos $R_i=B_i^L$ con $L$ entero suficientemente grande fijo. Entonces $\mu_i=\mathbb E R_i\ge(1-\delta/4)^L\pi^J/2>0$ uniformemente, y
$$
      \frac{\mathbb E[\bar X R_i]}{\mu_i}
             \ge\frac{\mathbb E[B_i^{L+1}]}{\mu_i}\ge1-\delta .
$$
En efecto la contribución de $B_i<1-\delta/2$ en la ley ponderada por $R_i$ es a lo sumo $2\pi^{-J}((1-\delta/2)/(1-\delta/4))^L$. El resto pierde a lo sumo $\delta/2$.

Para todo subconjunto no vacío $S\subseteq\{1,\ldots,q\}$ se tiene
$$
              1-\delta\le
         \mathbb E\left[\bar X\prod_{i\in S}R_i/\mu_i\right]\le1 .
$$
Los $R_i$ son independientes por las cajas disjuntas y crecientes. Para el lado inferior fijamos una de las cajas de $S$ y condicionamos en sus relojes. En los relojes restantes aplicamos asociación a $\bar X$ y el producto de los demás pesos, que tiene media uno tras normalizar. Después se integra en la primera caja con su propio peso. Para $S$ vacío la esperanza es a lo sumo $1/2$. Al expandir el producto queda
$$
   \left|\mathbb E\left[\bar X\prod_{i=1}^q(R_i-\mu_i)\right]\right|
       \ge \left(\tfrac12-(2^q-1)\delta\right)\prod_i\mu_i
       \ge c_{J,L,q}>0 .
 \tag{ContrasteCajas}
$$

Cada $R_i$ verifica (RecorteBit) con constantes que pueden depender de $L,q,r_i$. Para verlo, la función $x\mapsto x^L$ en $[0,1]$ es creciente y $L$-Lipschitz. Tanto la energía como las dos normas de $Z_x(N+Q)$ de §3 reciben como máximo ese factor en norma. Las pruebas de §2 se usan con $4n$ reemplazado por $C n$ en el margen espacial y con adiciones en $\mathcal C_i^-$, lo que sólo requiere que $n/T$ sea suficientemente pequeño según la disposición fija. Así podemos retirar en cada $R_i-\mu_i$ los grados hasta $b\log T$ y los grados mayores que $A_0 T^3/n^4$ con error arbitrariamente pequeño en segunda norma, eligiendo primero $A_0$ grande según las constantes y luego avanzando en el récord. En el producto el error en segunda norma es a lo sumo la suma de esos errores por telescopía, independencia de las cajas y normas de los demás factores a lo sumo uno.

El producto que queda tiene norma dos a lo sumo uno y pertenece al subespacio de $\Pi_{(\mathcal C_i^-)_{i=1}^q,I}$ con $I$ entre los dos cortes. Su producto escalar con $\bar X$ sigue separado de cero por (ContrasteCajas). Finalmente,
$$
  0<c'\le \|\Pi_{(\mathcal C_i^-)_{i=1}^q,I}\bar X\|_2^2
   \le \ell^{-1}\sum_{j<\ell}
             \|\Pi_{(\mathcal C_{i,j})_{i=1}^q,I}X_j\|_2^2
   =\|\Pi_{(\mathcal C_{i,0})_{i=1}^q,I}X_0\|_2^2 .
$$
Se usó Jensen, la inclusión de subespacios y la traslación de los relojes. Otra vez $A_0 T^3/n^4=o(T^{1-2/p})$. Esto prueba (CajasSimultaneas). $\square$

**Alcance.** La prueba da un contraste de cualquier orden fijo entre regiones separadas. No exige que una sola trayectoria pase por todas las regiones. Un máximo puede depender de varias opciones incompatibles entre sí y la alternancia en (ContrasteCajas) detecta precisamente que elevar cualquiera de ellas ya basta para forzar el bit. Los parámetros $J,L,A_0,c'$ no son uniformes en la cantidad de cajas. Por eso la ortogonalidad de las componentes sobre distintas listas de cajas no da todavía el pequeño orden requerido.

## 6. Obstrucción al uso aislado de los costos de inserción

**Ejemplo auxiliar demostrado.** Las estimaciones (EnergiaSemilla) y (ListaSemilla), la monotonía e incluso la posibilidad de recoger las marcas decisivas de un máximo en un solo camino con muy alta probabilidad no bastan para ir más allá de un múltiplo del logaritmo en la exclusión de grados. Damos un ejemplo en los mismos relojes. Su funcional **no es** el premio $H^+$ de OSBD. Omite del puntaje las marcas cobradas para enlazar los tramos y sólo compara una familia prefijada de listas de filas.

Fijamos $1/3<\beta<1/2$ y una disposición de $q\ge2$ cajas de §5. Ponemos
$$
     H=T^\beta,\qquad n=\lfloor\sqrt{TH}\rfloor,\qquad
     m_0=\lfloor n/4\rfloor,\qquad M=\lfloor H^2\log T\rfloor .
$$
Para $p=3$ ésta es una escala admisible en (CajasSimultaneas), y $T^3/n^4\asymp T/H^2$ crece como potencia estricta. Usamos $M$ intervalos de tiempo de duración uno, con comienzos
$$
               u_k=0.495T+(k-1)T/(100M),\qquad 1\le k\le M .
$$
Son disjuntos para $T$ grande. La lista $(i,l)$ con $1\le i\le q$, $1\le l\le m_0$ recoge en el intervalo $k$ los puntos de una fila fija
$$
          x_{k,i,l}=\lfloor-c(T-u_k)+(r_i+1/3)n\rfloor+l .
$$
Esos datos están en $\mathcal C_{i,0}$ y las listas son disjuntas. Si $W_{i,l}$ es su conteo total, los $W_{i,l}$ son independientes de ley $\operatorname{Pois}(M)$. Sean
$$
        Y'_0=\max_{i,l} W_{i,l},\qquad
        X'_0=\mathbf1_{\{Y'_0>b'\}},
$$
con $b'$ la mediana entera inferior de $Y'_0$. Los traslados $Y'_j$ se obtienen añadiendo $j$ a todas las filas.

Por Mecke la integral en todos los puntos de $\mathbb E|\Delta_x Y'_0|^a$, para $a\ge1$, cuesta a lo sumo $\mathbb E Y'_0=O(M)=O(T)$. Las pérdidas son cero o uno y toda marca decisiva pertenece a una misma lista ganadora. La cota de la media resulta integrando la unión de las colas de Poisson por encima de $2M$. Además, salvo probabilidad menor que cualquier potencia inversa de $T$, **cada lista** se puede cobrar en un camino admisible entre $(-m,0)$ y $(0,T)$. En efecto se permanece en la fila indicada durante cada intervalo. Los avances necesarios hacia el siguiente se realizan con las primeras marcas posibles en las filas sucesivas, aprovechando que la distancia es $cT/(100M)+O(1)$ y el tiempo disponible $T/(100M)-1$. La probabilidad de fallo es $\le C e^{-c_1 T/M}$ por el cono de Poisson, pues $c$ está separado de uno. Los dos enlaces extremos tienen tiempo de orden $T$ y velocidad requerida $c+O(n/T)$, con margen a ambos extremos de $(0,1)$. Se usa la unión sobre todas las listas y todos los enlaces. El mismo control simultáneo sirve para los $O(n)$ traslados de §2. Las marcas adicionales de esos enlaces pueden ser imprescindibles para los caminos, aunque no aparecen en los conteos $W_{i,l}$.

Para una de las cajas o para todas ellas, la probabilidad de que una lista dada esté a déficit $\le 2+\log T$ de su máximo respectivo es $\le C/n$. En efecto, sea $Z\sim\operatorname{Pois}(M)$ y $d=\lceil 2+\log T\rceil$. Para todo entero $v$,
$$
                \mathbb P(Z\ge v-d)\le C\mathbb P(Z>v)+T^{-10}.
$$
Para comprobarlo se descarta $Z>M+C_1\sqrt{M\log T}$ con costo menor que $T^{-10}$ para $C_1$ grande. En el resto
$$
 \frac{\mathbb P(Z=k)}{\mathbb P(Z=k+d+1)}
    =\prod_{h=1}^{d+1}\frac{k+h}{M}
       \le \exp(C_2(d+1)\sqrt{\log T/M})\le C .
$$
Se suma y se toma $v$ igual al máximo de las demás listas, independiente de la observada. La probabilidad de victoria estricta de la observada es a lo sumo el inverso de la cantidad de listas por simetría. Esto prueba la cota. En un traslado fijo una adición de $Q$ en (ListaSemilla) afecta a lo sumo una lista. Una mejora por todas las adiciones exige que una de las listas afectadas esté en el déficit indicado y la mejora no excede $|Q|$. Al sumar en los traslados el costo esperado es $O(|Q|^2)$, como requiere (ListaSemilla).

Sin embargo para ciertas constantes $0<b_0<B_0<\infty$,
$$
   \boxed{\displaystyle
     \liminf_{T\to\infty}
      \big\|\Pi_{(\mathcal C_{i,0})_{i=1}^q,\,
                 [b_0\log T,B_0\log T]\cap\mathbb Z} X'_0\big\|_2^2>0 .}
 \tag{EjemploGrados}
$$

Para probarlo sea $A_i=\mathbf1_{\{\max_l W_{i,l}>b'\}}$. Se tiene
$$
     \mathbb P(A_i=0)\longrightarrow 2^{-1/q},
   \qquad
     \mathbb P\{b'<\max_l W_{i,l}\le b'+\epsilon H\}\le C\epsilon,
              \qquad 0<\epsilon\le1 .
$$
En efecto $b'\le M+C_1\sqrt{M\log T}$ por la unión de las colas y $q m_0\mathbb P(Z>b')\le\log 2$ por la definición de la mediana. Para cada $k$ entre $b'$ y $b'+H$, los siguientes $\lfloor H\rfloor$ valores de la masa de Poisson son al menos una constante por la masa en $k$. Esto se ve con el mismo producto de cocientes, pues $H\sqrt{\log T/M}=O(1)$. De aquí $\mathbb P(Z=k)\le C\mathbb P(Z>b')/H$. Por unión el átomo de $Y'_0$ en $b'$ es $O(1/H)$ y se obtiene la segunda cota. La primera sigue de la mediana, ese átomo y la independencia de las cajas.

Aproximamos $A_i$ por
$$
        F_i=\min\{1,(\max_l W_{i,l}-b')^+/(\epsilon H)\},
        \qquad \|F_i-A_i\|_2^2\le C\epsilon .
$$
Para $\epsilon>0$ fijo, la energía de $F_i$ es a lo sumo $C_\epsilon M/H^2=O_\epsilon(\log T)$ por el mismo argumento de quitar una marca en un ganador. Retira los grados $>B_0\log T$ con costo $C_\epsilon/B_0$ en varianza.

En el otro extremo, para cada $x$ y lista $Q$ con $|Q|\le\log T$,
$$
      \|\Delta_x F_i(N+Q)\|_{4/3}
                    \le (\epsilon H)^{-1} (C/n)^{3/4} .
$$
La diferencia sólo puede ser positiva si la lista que contiene a $x$ ya estaba a déficit a lo sumo $2+\log T$ en los datos sin modificar. Su tamaño es a lo sumo $1/(\epsilon H)$. Aplicamos (GradosNormalizados) con exponente cuatro como en §3. Al integrar sólo intervienen las $m_0$ listas originales de volumen total $m_0 M$. Así para $0<b_0<1$ suficientemente pequeño,
$$
       \sum_{1\le k\le b_0\log T}\|\mathcal P_k F_i\|_2^2
       \le C_\epsilon (1+\log T)(16 e)^{2b_0\log T}
                         \frac{m_0 M}{H^2 n^{3/2}}=o(1).
$$
Por la varianza límite positiva de $A_i$, tomando primero $\epsilon$ pequeño y luego $B_0$ grande, se obtiene masa positiva uniforme en los grados intermedios de $A_i$. Finalmente $X'_0=1-\prod_i(1-A_i)$. Al proyectar en los grados de (EjemploGrados) en cada caja sólo queda, salvo signo, el producto de las proyecciones de los $A_i$ en sus respectivas cajas. Su norma cuadrática es el producto de las masas por independencia. Esto da (EjemploGrados). $\square$

La limitación afecta a una inferencia concreta. Un argumento que sólo usa los dos costos de inserción para un funcional creciente y la existencia de una trayectoria capaz de recoger sus marcas decisivas, admitiendo errores menores que toda potencia, no puede descartar masas intermedias de este tipo. Para usar la optimización real de OSBD habría que explotar, por ejemplo, la sensibilidad a los tramos de enlace que el ejemplo deja sin cobrar.

## 7. Comparar los premios en dos ambientes independientes

**Resultado bajo (CU).** Se puede conservar una sola observación de cada tramo interior, su premio de puente sin ninguna barrera. La siguiente equivalencia se expresa con cuatro premios y sus signos de comparación. Las hipótesis son las de §1, con el régimen
$$
                T^\xi=o(n),\qquad n=o(T^{3/4}).
$$
Fijemos $0<\alpha<\beta<1$ y $\sigma\ne0$. En el mismo ambiente ordinario de la recta se calculan
$$
 \begin{aligned}
      Y&=H^+_{0,T}(-m,0),\qquad m=\lfloor cT\rfloor ,\\
      Z&=H^+_{\alpha T,\beta T}(j-k,j),\\
      j&=\lfloor-c(1-\beta)T+\sigma n\rfloor,\qquad
      k=\lfloor c(\beta-\alpha)T\rfloor .
 \end{aligned}
$$
En particular se admite $\alpha=1/3$, $\beta=2/3$, $\sigma=1$. En un ambiente independiente se repiten **los dos** cálculos, dando el par $(Y',Z')$. Tomamos $\operatorname{sgn}(0)=0$.

**Teorema.** Para cada elección fija de estos parámetros la potencia $p$ equivale, con uniformidad local en $s$, a
$$
     \boxed{\displaystyle
         K=\mathbb E[\operatorname{sgn}(Y-Y')
                          \operatorname{sgn}(Z-Z')]=o(1).}
 \tag{KendallPuente}
$$
El signo de $K$ siempre es no negativo. Así basta que la probabilidad de dos comparaciones estrictas concordantes exceda en $o(1)$ la de dos discordantes. Esta observación no usa la mediana ni una elección de umbral en función de la ley de los premios.

### 7.1. Rangos y asociación

Para una variable entera $Q$ con masas $p_j$ escribimos su rango aleatorizado como
$$
         \mathfrak r(Q)=\sum_{j<Q}p_j+\zeta p_Q ,
$$
con $\zeta$ uniforme en $[0,1]$ independiente. Usamos un uniforme distinto e independiente por cada variable y cada repetición. El rango es uniforme por partición del intervalo unidad, y no decrece en $Q$ y en $\zeta$. Sean $U=\mathfrak r(Y)$, $V=\mathfrak r(Z)$ y $C(x,y)=\mathbb P(U\le x,V\le y)$. Los dos premios son crecientes en los relojes. Por asociación, justificada en §4 y aplicada también a los uniformes independientes,
$$
                     C(x,y)\ge xy .
$$
Condicionalmente en los cuatro premios, la media del producto de los signos de las diferencias de rangos es el producto de los signos originales. En cada empate se promedian dos uniformes independientes en el mismo intervalo, de manera independiente del otro desempate. No hay empates entre rangos de dos ensayos independientes. Por tanto
$$
     K=4\mathbb E C(U,V)-1\ge4\operatorname{Cov}(U,V)\ge0 .
 \tag{KendallOrden}
$$
En efecto la probabilidad de que ambos rangos originales superen a sus respectivas copias es $\mathbb E C(U,V)$ y la orientación contraria tiene la misma probabilidad.

Bajo la potencia, (TuboBit) en el puente largo y en el corto permite sustituirlos, salvo error arbitrariamente pequeño en probabilidad, por los premios restringidos a sendos tubos de radio $D T^\xi$ y sus análogos en la segunda copia. Los tubos en cada ambiente son disjuntos para $D$ fijo y el índice avanzado, porque la distancia de los ejes en el intervalo común es $|\sigma| n+O(1)$. Así los premios restringidos son independientes. La media de cada signo es cero por simetría entre ensayos y se concluye tomando luego $D\to\infty$.

### 7.2. Un nivel alto del subpuente

Presentamos el argumento simultáneamente para cualquier lista finita fija $(\alpha_i,\beta_i,\sigma_i)$ como arriba. Por ahora no se requiere separación de los intervalos. Denotamos por $Z_i$ los distintos premios interiores, por $V_i$ sus rangos y por $j_i,k_i$ los parámetros enteros de cada uno. En un fallo de potencia, para cualquier $\epsilon>0$ fijo, existe una sucesión en el régimen del teorema y $p_*>0$ fijo tales que
$$
          \boxed{\displaystyle
          \mathbb E[U\mid V_i>v]\ge1-\epsilon
                    \qquad(1-p_*<v<1)}
 \tag{TramoAlto}
$$
simultáneamente para cada uno de los índices $i$ y todos los umbrales indicados.

Usamos $H,t,R,\tau,z,\pi$ y la señal de §4, con desplazamiento $k_{\rm sig}=c\tau t+O(R)$, premio al menos $\tau t v(s)-s k_{\rm sig}+zH$ y probabilidad al menos $\pi$. Tomamos ahora
$$
                 T=J^{7/4}t,\qquad n=\lceil R\rceil
$$
para $J$ grande fijo según los parámetros y $\epsilon$. Se conserva $T^\xi=o(n)$, $n=o(T^{3/4})$. Para cada $i$ hay, en su propia losa, probabilidad al menos $\pi^J/2$ de
$$
       Z_i\ \ge\ (\beta_i-\alpha_i)T v(s)-s k_i+JzH/2 .
 \tag{AltoInterior}
$$
En efecto reservamos dos tramos de duración
$$
         w_i=\big((\beta_i-\alpha_i)T-J\tau t\big)/2
$$
cada uno, antes y después de $J$ ensayos concatenados. La primera conexión avanza $\lfloor c w_i\rfloor$ desde $j_i-k_i$ y la última completa el desplazamiento hasta $j_i$. El error de desplazamiento de cada una respecto de $cw_i$ es $O(JR)$. Por (EscBi), $R_{w_i}\ge c_1 J^{7/6}R$ y $B_{w_i}\le C J^{7/8}H$ para $J$ grande. Se aplican (PuBi) y el cono como en §4, con constantes independientes de $J$ para el récord suficientemente avanzado según ese $J$. Hay acceso y una pérdida conjunta a lo sumo $JzH/2$ frente a los premios lineales salvo probabilidad $O(J^{-1/8})+o(1)$. Los dos enlaces son independientes de la concatenación. La probabilidad de los $J$ éxitos es al menos $\pi^J$.

El mismo argumento en los dos tramos **exteriores** de duraciones $\alpha_iT$ y $(1-\beta_i)T$ enlaza el puente largo con el subpuente de premio $Z_i$. Los errores de desplazamiento son ahora $O(n)$ y se puede pedir que la pérdida total sea a lo sumo $JzH/4$, con el mismo orden de fallo. Los relojes usados son independientes de $Z_i$ y de su desempate. Como el nivel de (AltoInterior) es positivo para el récord avanzado, al alcanzarlo hay acceso y en el éxito de los enlaces se tiene
$$
                     Y\ge Tv(s)-sm+JzH/4 .
$$
Aquí la positividad del centro para cada puente resulta de la forma $g(c)=v(s)-sc>0$ en el compacto interior, o de la cota por los avances obligatorios con acceso y el límite de forma. Por (PuBi) para el máximo lineal y $B_T\le J^{7/8}H$, la probabilidad de que una copia independiente de $Y$ alcance ese nivel es $\le C e^{-c_2 J^{1/8}}$. Así en el éxito exterior y (AltoInterior) se tiene $U\ge1-C e^{-c_2 J^{1/8}}$.

Elegimos $J$ fijo para que los dos errores exteriores sumen menos que $\epsilon$ después de avanzar en el récord. Con $p_*=\pi^J/2$, cada $\{V_i>v\}$ del enunciado exige (AltoInterior) salvo nulidad, pues éste contiene al menos esa fracción de la cola superior del rango aleatorizado. La independencia exterior da (TramoAlto) sin dividir ningún error por $p_*$.

Para un solo subpuente tomamos $\epsilon=1/8$. Por asociación en todos los umbrales y por (TramoAlto) en los superiores,
$$
   \operatorname{Cov}(U,V)
      =\int_0^1 \operatorname{Cov}(U,\mathbf1_{\{V>v\}})\,dv
      \ge \frac38\int_{1-p_*}^1(1-v)\,dv
      =\frac{3p_*^2}{16}.
$$
Por (KendallOrden) esto contradice (KendallPuente). $\square$

### 7.3. Una interacción entre tramos temporalmente separados

Fijamos ahora $q\ge2$ intervalos cerrados disjuntos $[\alpha_i,\beta_i]\subset(0,1)$ de longitud positiva, y $\sigma_i\ne0$ fijos, incluso de igual valor. Los $V_i$ son independientes por las losas respectivas. Definimos
$$
  D(v_1,\ldots,v_q)=\mathbb E\left[
      (U-1/2)\prod_{i=1}^q
          \left(\mathbf1_{\{V_i>v_i\}}-(1-v_i)\right)\right].
$$
La potencia $p$ equivale también al pequeño orden
$$
       \boxed{\displaystyle
             \int_{[0,1]^q} D(v_1,\ldots,v_q)^2\,dv_1\cdots dv_q=o(1).}
 \tag{TramosSeparados}
$$
Una manera de evaluarlo con dos ensayos completos independientes, con los rangos de la ley correspondiente, es
$$
     \mathbb E\left[(U-1/2)(U'-1/2)
         \prod_{i=1}^q
            \left(\frac13-\max(V_i,V'_i)
                         +\frac{V_i^2+(V'_i)^2}{2}\right)\right].
$$
Basta integrar el producto de los dos factores centrados de cada coordenada en el mismo umbral. El criterio usa solamente los premios de subpuentes y del puente largo, con el desempate uniforme. Se eliminan en cada coordenada los términos que no necesitan el premio de ese tramo.

**Prueba.** Bajo la potencia se usa el mismo reemplazo por tubos disjuntos que en §7.1, con error uniforme en los umbrales. Las funciones de rango se mantienen fijas usando las masas originales al ensayar el reemplazo. En los datos restringidos el rango del puente largo es independiente de los demás. Su media difiere de $1/2$ a lo sumo en la probabilidad de cambio.

En un fallo la construcción de §7.2 se hace con $\epsilon=2^{-q-3}$. Para $v_i>1-p_*$ y cualquier subconjunto no vacío $S$,
$$
           \mathbb E[U\mid V_i>v_i,\ i\in S]\ge1-\epsilon .
$$
En efecto se fija una de las losas de $S$ con su desempate. En las restantes, por asociación, imponer las otras exigencias crecientes sólo eleva la media de $U$. La probabilidad de esas exigencias no depende de la losa fijada. Al integrar en la primera condicionada en su propio evento basta (TramoAlto). No se intenta unir por un solo camino los ensayos de todas las losas. Para $S$ vacío la media es $1/2$. Por independencia de los $V_i$ la expansión alternada da
$$
        |D(v_1,\ldots,v_q)|\ge
           \left(\frac12-(2^q-1)\epsilon\right)
                         \prod_i (1-v_i).
$$
La integral de su cuadrado en $(1-p_*,1)^q$ es al menos $(1/2-(2^q-1)\epsilon)^2(p_*^3/3)^q>0$. Esto prueba la equivalencia. $\square$

**Límite del método.** Para (KendallPuente) hace falta controlar la cancelación entre concordancia y discordancia en dos ambientes. Para (TramosSeparados) hace falta sólo una componente que involucre todos los tramos, pero no se ha acotado esa interacción. La restricción a intervalos disjuntos hace que el ejemplo de §6, si se observa únicamente en su intervalo central de recolección, no proporcione una señal de las demás losas. Ninguna de las equivalencias aporta por sí sola la potencia que falta.


## 8. Una identidad positiva para la covarianza con la actividad

**Resultado parcial bajo (CU), independiente de la reducción al bit.** Para dos destinos en la recta, a distancia $n$, el exceso de una covarianza sobre una constante negativa es la integral de un contacto entre respuestas a una y a dos inserciones. Los dos órdenes de inserción se leen en el mismo entorno. El integrando no cambia de signo. Sólo puede ser positivo si dos ramas futuras desde sitios vecinos hacia los dos destinos tienen una desigualdad de Monge estricta. La identidad da finitud para cada $n$. La cota uniforme en $n$ se demuestra posteriormente en [Objetivo](objetivo.md) §§81–82.

Motivó el cálculo el [preprint de Gu, Quastel y Xian, teoremas 2.1 y 2.3](https://arxiv.org/pdf/2611.33444#page=6). Para el paisaje dirigido con recompensa terminal plana, su teorema 2.1 expresa la diferencia espacial de la covarianza de alturas mediante probabilidades de coalescencia. Su prueba utiliza integración por partes gaussiana en un modelo browniano. Esos resultados no se aplican a OSBD. Aquí se mueve una marca de Poisson en tiempo y se contabiliza su intercambio de orden con marcas vecinas.

### 8.1. Variables y fórmula

En un equilibrio ordinario bilateral de pendiente $s$ en un compacto interior consideramos las alturas directas a tiempo cero
$$
      F=h_0(0),\qquad G=h_n(0),\qquad Q=F-G-sn,\qquad
      C_n=\mathbb E[Q f(\eta_0(0))],\qquad f(z)=1+z^+ ,
$$
con $n\ge1$. La diferencia $Q$ es de media cero. En cada intervalo finito en que se varíen las marcas se anclan las alturas al principio del intervalo y se mantienen esas anclas al realizar todas las comparaciones.

Para un tiempo $v<0$ definimos $F_i$ mediante una marca adicional a ese tiempo en $i$ y $F_{i,j}$ mediante dos marcas en $i,j$ a ese tiempo, procesadas en ese orden. Para $j=i+1$ ponemos
$$
      A_i^F=F_i-F,\qquad g_i^F=A_{i+1}^F-A_i^F,\qquad
      d_i^F=F_{i,i+1}-F_{i+1,i}.
$$
Se define lo mismo para $G$. El tiempo $v$ se omite en los símbolos. Las $A_i$ y las $d_i$ son no negativas. En el orden $j,i$ la ganancia es el máximo de las dos ganancias simples, pues no hay un camino cobrando primero $j$ y luego $i$. En el orden $i,j$ se puede cobrar además esa pareja.

Con $a^-=\max(0,-a)$ se tiene
$$
  \boxed{\displaystyle
   C_n+\frac12\mathbb E f(\eta_0)^2
   =\int_{-\infty}^0
       \mathbb E\sum_{i\in\mathbb Z}
       \int_0^{(d_i^G-d_i^F)^+}
           \min\{(g_i^F)^-,(g_i^G)^-+z\}\,dz\,dv .}
 \tag{DeslizarActividad}
$$
En particular una cota superior uniforme en $n$ y localmente en la pendiente para esta integral implicaría (Objetivo). En efecto para $c_j=\operatorname{Cov}(f(\eta_0),\eta_j)$, $C_n=\sum_{j=1}^n c_j$. La suma hasta $L$ en (SumaActividad) de [borde y actividad](borde_actividad.md) es $\sum_{j\ge1}\Gamma(j/2^L)c_j$ por telescopía. Los pesos son no negativos, no crecientes, de soporte finito y acotados por $\Gamma(0)$. Por suma por partes basta la cota superior de $C_n$. El paso de (SumaActividad) al objetivo usa la comparación (FlujoActividad) de esa nota y [G] (Pol).

### 8.2. Mover la inserción a través de las marcas

Para funciones $\Psi:[0,\infty)^2\to\mathbb R$ continuas de crecimiento a lo sumo cuadrático y $\Psi(0,0)=0$ escribimos
$$
  L_v^F=\sum_i A_i^F,\qquad
  P_v=\sum_i\Psi(A_i^F,A_i^G).
$$
Sea, en una arista $j=i+1$, $x=g_i^F,y=g_i^G,d=d_i^F,e=d_i^G$, y
$$
 \mathcal D\Psi_i=
 \Psi(x^++d,y^++e)-\Psi(x^+,y^+)
           -\Psi(x^-+d,y^-+e)+\Psi(x^-,y^-).
$$
Para $-T\le a<b\le0$ la diferencia de las esperanzas al pasar de $a$ a $b$ cumple
$$
 \begin{aligned}
  \mathbb E[Q(L_b^F-L_a^F)]&=\int_a^b\mathbb E\sum_i d_i^F(g_i^G-g_i^F)\,dv,\\
  \mathbb E[P_b-P_a]&=\int_a^b\mathbb E\sum_i \mathcal D\Psi_i\,dv .
 \end{aligned}
 \tag{IntercambiarMarca}
$$
Se entiende $v=0$ como inserción inmediatamente antes de la lectura terminal.

En efecto en la configuración real, al mover una marca de prueba de izquierda a derecha en tiempo, sólo cambia su efecto al pasar una marca real de alguna de las dos filas vecinas. Las actualizaciones en la misma fila conmutan entre sí y también con las de filas a distancia mayor que uno. Se suman los cambios y se integra la marca real por Mecke. Si la marca real es de $i$ y la prueba es de $j$, en las variables del ambiente con esa marca real retirada, la respuesta de $F$ pasa de
$$
       F_{j,i}-F_i=x^+\quad\text{a}\quad F_{i,j}-F_i=x^++d .
$$
Si la real es de $j$ y la prueba de $i$, se pasa en cambio de $x^-+d$ a $x^-$. Para $G$ se usan $y,e$. Esto da la fórmula de $P_v$. En la primera línea de (IntercambiarMarca) hay que conservar el valor de $Q$ **con** la marca real. En el primer caso es $Q+A_i^F-A_i^G$, en el segundo es $Q+A_j^F-A_j^G$. La diferencia se multiplica por $d$ y da el integrando anunciado.

Para justificar la suma y Mecke, en una losa finita se puede truncar primero la suma en las filas de prueba y contabilizar los dos vecinos de cada una. Por la cuenta de palabras, una fila que está a distancia $m$ a la izquierda de un destino requiere al menos $m-2$ cobros ordinarios para poder influir en él después de una o dos inserciones, salvo el caso $m\le2$. La probabilidad tiene cola factorial para $m$ grande a $T$ fijo. Puede usarse también el cono hacia atrás, con las dos filas de la inserción tratadas como pasos gratuitos. El efecto de una marca es a lo sumo $f(\eta_i(v-))$ y el de las dos está acotado por la suma de esos dos costos originales por monotonía y conmutación con constantes. Los momentos de todo orden de un gradiente están disponibles por [F] (EspP). Por Hölder las esperanzas absolutas en Mecke, incluidas las multiplicadas por $Q$, son sumables e integrables a $n,T$ fijos. Esto justifica pasar al intervalo completo y reagrupar por aristas.


### 8.3. Cancelación y signo

Tomamos
$$
  \Psi(a,b)=\tfrac12(b^2-a^2)-\tfrac12((b-a)^+)^2 .
$$
Escribimos $h_i=h_i(v-)$, $H_i=1+\max(h_{i-1},h_i)$. Para $\ell=i,j$ sea $B_\ell^F$ el premio futuro desde $\ell$ hasta el destino de $F$, menos $F$, con $-\infty$ en falta de acceso. Ponemos
$$
 a_F=H_i+B_i^F,\qquad b_F=H_j+B_j^F,\qquad \tau=1+H_i-H_j
$$
y usamos variables análogas para $G$. Entonces
$$
 A_i^F=a_F^+,\quad A_j^F=b_F^+,\qquad
 d=\left(\tau+b_F-\max(0,a_F,b_F)\right)^+ .
$$
En efecto, la única opción nueva con la pareja es cobrar primero $i$ y luego $j$, quedando a altura $1+H_i$ en $j$. Para $G$ se obtiene la fórmula de $e$. Siempre $0\le d,e\le\tau^+$. Además
$$
 a_F+b_G\ \ge\ b_F+a_G .
$$
Si el segundo miembro es finito, dos caminos óptimos cruzados necesariamente se tocan, y se permutan las colas en un encuentro. Si alguna de esas dos conexiones falta, la desigualdad es automática.

Pongamos $r=e-d$. Si $r>0$ se cumple $x\le0$, porque $x>0$ haría $d=\tau^+$. Si $r<0$ se cumple $y=0$. En efecto $y>0$ es imposible por $e=\tau^+$. En el caso $y<0$ se tiene $a_G>\max(0,b_G)$ y es finito $b_F$ por $d>0$. Las cuatro conexiones existen entonces, y $a_F-b_F\ge a_G-b_G>0$ implica
$$
    d\le(\tau-(a_F-b_F))^+
        \le(\tau-(a_G-b_G))^+=e,
$$
contradicción.

Expandiendo los cuadrados y usando la primitiva de $w^+$ queda
$$
  d(y-x)-\mathcal D\Psi_i
   =\int_0^r\big\{-y+(y^+-x^++z)^+-(y^--x^-+z)^+\big\}\,dz .
$$
Para $r<0$ el integrando es cero entre $r$ y cero, por $y=0$. Para $r>0$ y $0\le z\le r$ se reduce a $\min(x^-,y^-+z)$ por $x\le0$. Así (IntercambiarMarca) aplicada a $Q L_v^F-P_v$ da exactamente la integral no negativa de (DeslizarActividad) entre los tiempos de corte. Falta evaluar los extremos.

## 9. Eliminación del corte inicial

### 9.1. Costo total de las inserciones y extinción hacia el futuro

Uniformemente en $v<0$ y localmente en $s$, para todo entero $b\ge1$ vale
$$
                   \mathbb E[(L_v^F)^b]\le C_b .
 \tag{MomentosCorte}
$$
Esto también vale para cualquier otro destino fijo, por traslación. Condicionamos en los relojes posteriores al corte. La lista de orígenes con acceso es finita casi seguramente y sus premios futuros son deterministas en esta condicional. Los puntajes son las alturas del corte más esos premios. Si $A_i^F>0$, el déficit del puntaje de $i$ respecto del máximo $F$ es menor que $f(\eta_i(v-))$ y $A_i^F\le f(\eta_i(v-))$. Aplicamos (CandidatosConPeso) y (GradienteTupla) de [persistencia en ventana](persistencia_ventana.md) §1 en la versión $b_i=a_i$ y peso uno, invirtiendo el índice espacial. En el desarrollo de la potencia de la suma se agrupan las tuplas según $k\le\max_{\ell\le b}f(\eta_{i_\ell})<k+1$. Todos los déficits son a lo sumo $k+1$ y en alguna coordenada el módulo del gradiente supera $k-2$. El costo para $k$ grande es a lo sumo $C_b(1+k)^{d_b+b}e^{-c_b k}$ por (GradienteTupla) con tiempo cero y unión sobre esa coordenada. Aquí la cantidad $A$ de esa estimación es acotada por (CandidatosConPeso). Para $k$ acotado basta esta última estimación sola. Sumando se obtiene (MomentosCorte).

En la misma ley ordinaria añadimos una marca en el origen a tiempo cero. Sean $U_i(t)$ la diferencia de alturas en la fila $i$ al tiempo $t\ge0$ y $M(t)=\sup_i U_i(t)$. El soporte es finito a cada tiempo por el cono desde el origen. Cada actualización en $i$ deja la diferencia entre sus valores previos en $i-1$ e $i$. Por tanto $M$ es no creciente y cada conjunto $\{i:U_i(t)\ge k\}$ con $k$ entero positivo sigue siendo un intervalo, acaso vacío. En efecto, si cambia el indicador en una fila, copia el de su vecina izquierda. Por capas,
$$
      \sum_i|U_i(t)-U_{i-1}(t)|=2M(t).
$$
Se tiene, para cada pendiente del compacto,
$$
                    \mathbb E M(t)\longrightarrow 0 .
 \tag{ExtincionMarca}
$$

Para probarlo, por estacionariedad y traslación en el espacio, usando los gradientes del sistema sin la marca artificial,
$$
 \begin{aligned}
  \mathbb E\sum_i U_i(t)&=\mathbb E L_{-t}^F\le C,\\
  \mathbb E\sum_i U_i(t)|\eta_i(t)|
                &=\mathbb E[L_{-t}^F|\eta_0(0)|]\le C .
 \end{aligned}
$$
Si $\mathbb P(M(t)>0)$ tuviese límite positivo, habría un $K$ fijo tal que, con probabilidad uniformemente positiva a todo tiempo determinista, el soporte fuese un intervalo no vacío $[I,R]$ con longitud, $M(t)$ y suma de $|\eta_i(t)|$ en ese intervalo acotadas por $K$. Esto se deduce de las dos cotas anteriores por Markov y la integralidad de las diferencias. En la unidad siguiente de tiempo, condicionando en el pasado, se puede exigir que en $[I-1,R+1]$ caigan sólo $2K+1$ marcas en $I-1$, seguidas de una marca por fila en $I,\ldots,R$ en ese orden. La probabilidad está acotada inferiormente por una constante positiva que depende sólo de $K$. Al terminar el primer grupo la altura común de $I-1$ supera ambas alturas iniciales de cada fila afectada. Las siguientes marcas propagan la igualdad, y no se deja escapar la diferencia por $R+1$. Esto da una cota inferior positiva para $\mathbb P(M(t)>0)-\mathbb P(M(t+1)>0)$, imposible. La dominación por $M(0)=f(\eta_0(0-))$ concluye la prueba.

### 9.2. Los dos términos iniciales

Escribimos $L_{-t}^{h_x(u)}$ para el costo total de inserciones a tiempo $-t$ medido en el destino $(x,u)$, y análogamente para $A$. Por la misma traslación y la fórmula de variación total, para $u>-t$,
$$
 \mathbb E\sum_i
 |A_i^{h_x(u)}(-t)-A_i^{h_y(u)}(-t)|
      \le 2|y-x|\mathbb E M(t+u).
 \tag{DosDestinosMarca}
$$
La suma está acotada en todas las normas fijas por (MomentosCorte). A destinos fijos converge a cero también en segunda norma por interpolación. Como $|\Psi(a,b)|\le C(a+b)|a-b|$, esto prueba $\mathbb E|P_{-t}|\to0$.

Para $u>0$ fijo tomamos $Q_u$ igual a la esperanza condicional de $Q$ dados los relojes de $(-u,0]$. El equilibrio de [A] §3 es función de los relojes pasados, luego $Q_u\to Q$ en segunda norma cuando $u\to\infty$. Para $t>u$, la variable $L_{-t}^{h_0(-u)}$ es independiente de $Q_u$. Además,
$$
        \|L_{-t}^F-L_{-t}^{h_0(-u)}\|_2\longrightarrow0
                    \qquad (t\to\infty).
$$
En efecto, cuando todos los orígenes a tiempo $-u$ con acceso al destino $F$ pertenecen a $[-K,0]$, la respuesta de $F$ a cada marca está entre las respuestas extremas de las alturas de esa lista. Por tanto la diferencia de las sumas en valor absoluto se acota por
$$
    \sum_{j=-K}^0\sum_i
       |A_i^{h_j(-u)}(-t)-A_i^{h_0(-u)}(-t)|.
$$
A $K$ fijo esto tiende a cero en primera norma por (DosDestinosMarca). El complemento tiene probabilidad que tiende a cero con $K$, uniformemente en $t>u$. Basta aplicar (MomentosCorte), primero para eliminar este complemento y luego para interpolar. Como $Q_u$ es centrada, se deduce $\mathbb E[Q_uL_{-t}^F]\to0$ a $u$ fijo. Por Cauchy y (MomentosCorte), al hacer $u\to\infty$ resulta $\mathbb E[Q L_{-t}^F]\to0$.

Finalmente $L_0^F=f(\eta_0)$ y $P_0=-f(\eta_0)^2/2$, pues $n\ge1$, $\Psi(a,0)=-a^2/2$ y $\Psi(0,b)=0$. El límite por convergencia monótona en la integral de §8.3 prueba (DeslizarActividad). No se necesita uniformidad en la velocidad de extinción para obtener la identidad en todo el compacto. $\square$

## 10. Separación de las ramas por una palabra artificial

**Consecuencia determinista.** Si el término de una arista de (DeslizarActividad) es estrictamente positivo, entonces $x<0$, $e>d$. El sitio $i$ eleva $F$ con una marca, y el par $i,j$ eleva $G$ estrictamente más que cualquiera de las marcas por separado. Se cumple la desigualdad estricta
$$
                  a_F+b_G>b_F+a_G .
$$
En efecto $a_F>0$ y $b_G$ es finito. Si los dos accesos cruzados existen y hay igualdad, se tiene $a_F-b_F=a_G-b_G>0$ y
$$
       d=(\tau-(a_F-b_F))^+\ge e ,
$$
imposible. En particular ningún óptimo futuro desde $i$ al destino de $F$ se toca con un óptimo futuro de $j$ al de $G$, porque se podrían permutar las colas.

En el instante del corte procesemos ahora la palabra
$$
                         i,\ j,\ \underbrace{i,\dots,i}_{d}.
$$
Hay óptimos de los dos destinos que pasan por la primera marca y se separan en la segunda sin volver a encontrarse. Para verlo, $e>0$ exige $\tau>0$ y por tanto $H_i>h_j$. Después de la palabra las alturas en $i,j$ son $H_i+d$ y $1+H_i$. Para $F$ el premio vía $i$ supera al original en $a_F+d$ y alcanza el máximo por la definición de $d$ y $x<0$. Para $G$ el premio vía $j$ supera al original en $\max(A_i^G,A_j^G)+e>A_i^G+d$, y gana estrictamente. Se toman los caminos que pasan de la primera marca a esos dos sitios. La desigualdad estricta anterior impide cualquier reencuentro posterior. La longitud de la palabra está acotada por $2+f(\eta_i)$ porque $\tau\le H_i-h_i$.

**Obstáculo.** La separación demostrada se refiere a una modificación del ambiente en un instante fijo. No habilita a contar la integral como una única separación de los caminos en los relojes originales. Las palabras en un instante fijo tienen probabilidad cero en la ley de Poisson. Aun si se permite una pequeña duración, la densidad de la modificación y la necesidad de conservar las comparaciones para todos los otros sitios son cuestiones pendientes. Los momentos uniformes en un corte de §9.1 no proporcionan la integrabilidad requerida al sumar todos los tiempos.


## 11. El último origen común y una inserción sola

**Resultado parcial.** Se usa aquí la versión de los premios futuros $B_i^F,B_i^G$ sin restar las alturas terminales, como en [objetivo](objetivo.md) §79. Para $j=i+1$ escribimos $\mathcal E_i(v)$ para las condiciones, antes de añadir marcas,
$$
 \begin{aligned}
 &h_i\ge h_j,\qquad B_i^F,\ B_j^G\ \text{finitos},\\
 &B_i^F>1+B_j^F,\qquad B_i^G<1+B_j^G,\\
 &F=h_i+B_i^F,\qquad G\le1+h_i+B_j^G .
 \end{aligned}
$$
Con la ley ordinaria de los apartados anteriores,
$$
                \int_{-\infty}^0\mathbb E\sum_i
                             \mathbf1_{\mathcal E_i(v)}\,dv\le1 .
 \tag{UltimoOrigen}
$$

Insertamos **sólo la marca en $j$**. Ahora el destino $F$ conserva su altura por la desigualdad estricta de sus premios. El destino $G$ alcanza $G'=1+h_i+B_j^G$. Justo antes de la inserción los dos destinos tienen un origen óptimo común en el sitio $i$. Justo después, si un sitio $k$ fuera origen óptimo común, debería tener los dos premios finitos y satisfacer
$$
          B_k^G-B_k^F=G'-F=1+B_j^G-B_i^F.
$$
Por Monge y las desigualdades estrictas, para $k\le i$ la diferencia es estrictamente menor y para $k\ge j$ estrictamente mayor. Tampoco puede haber origen común después, pues de haberlo se podría anteponer un mismo prefijo óptimo para obtener un origen común al corte posterior a la marca. En los relojes ordinarios hay a lo sumo un instante de marca con origen común inmediatamente antes y sin él después. Por Mecke en un intervalo finito y después por monotonía resulta (UltimoOrigen).

Si $I_i(v)$ designa el integrando de arista de (DeslizarActividad), se deduce
$$
 \int_{-\infty}^0\mathbb E\sum_i I_i(v)
       \mathbf1_{\{f(\eta_i)=1,\ B_i^F>1+B_j^F\}}\,dv
                                     \le \frac12 .
 \tag{AmplitudUnoEstricta}
$$
En efecto si $I_i>0$ y $f(\eta_i)=1$, se tiene $e=1,d=0$, $x^- =1$, pues $e\le\tau^+\le f(\eta_i)$ y $x^-\le A_i^F\le1$. Así $H_i=h_i+1$, $h_j\le h_i$, $F=h_i+B_i^F$, y $G\le1+h_i+B_j^G$ por la ganancia al menos uno con la pareja. La misma ganancia sobre la marca $i$ sola obliga a $B_i^G\le B_j^G$. El sitio pertenece a $\mathcal E_i(v)$ bajo la desigualdad estricta impuesta. Además $A_i^G=(h_i+1+B_i^G-G)^+\le(h_i+1+B_j^G-G)^+=A_j^G$, luego $y^-=0$ e $I_i=1/2$.

**Caso faltante aun a amplitud uno.** La igualdad $B_i^F=1+B_j^F$ permite que $j$ sea un origen común justo después de la inserción. Ya no vale el cobro único anterior. La extensión a amplitud mayor también exige controlar el caso en que la altura previa $h_i$ no alcanza los umbrales de $\mathcal E_i(v)$. Para esos términos sigue disponible [objetivo](objetivo.md) §79 con la pérdida logarítmica.


## 12. Cancelación de todos los términos de amplitud uno

**Identidad exacta.** Se puede eliminar la contribución de la amplitud uno, incluidos los empates de §11, cambiando el potencial de §8.3. Con la misma ley y notación,
$$
 \boxed{\displaystyle
  C_n+\tfrac12\mathbb E[f(\eta_0)(f(\eta_0)-1)]
   = \int_{-\infty}^0\mathbb E \sum_i
         \sum_{z=0}^{(e-d)^+-1}\min\{x^-,y^-+z\}\,dv.}
 \tag{DeslizarEntero}
$$
El sumando interior es nulo si $f(\eta_i(v-))=1$. Por diferencia con (DeslizarActividad),
$$
 \int_{-\infty}^0\mathbb E\sum_{i}
                 \min\{(x^--y^-)^+,(e-d)^+\}\,dv
             =\mathbb E f(\eta_0).
 \tag{BordeEntero}
$$
En particular la integral del indicador de $e>d,\ x^->y^-$ es a lo sumo $v(s)$, por integralidad. Estas cotas son uniformes en $n$ y localmente en $s$.

**Prueba.** En (IntercambiarMarca) usamos
$$
 \Psi(a,b)=\tfrac12(b^2-a^2)-\Phi(b-a),\qquad
              \Phi(m)=\tfrac12m^+(m^+-1) .
$$
Para $m$ entero, $\Phi(m+1)-\Phi(m)=m^+$. En vez de la integral de §8.3 entre cero y $r=e-d$ se tiene la suma orientada de cero a $r-1$ del mismo integrando en valores enteros. Si $r<0$ se resta la suma de $r$ a $-1$, nula por $y=0$. Si $r>0$, $x\le0$ y se obtiene el mínimo indicado. El potencial sigue verificando $|\Psi(a,b)|\le C(1+a+b)|a-b|$ y la frontera del pasado se anula como en §9. En el presente la esperanza de $P_0$ es $-\mathbb E\Phi(f(\eta_0))$ por estacionariedad. Para $f(\eta_i)=1$ y $r>0$ necesariamente $d=0,e=1$, $H_i=H_j$ y $B_i^G\le B_j^G$ como en §11. Así $y^-=0$ y el único término de la suma es nulo. Esto no requiere $B_i^F>1+B_j^F$.

En cada intervalo de longitud uno de extremos enteros el mínimo de (DeslizarActividad) es lineal o constante. La diferencia entre su integral y su valor al extremo izquierdo es la mitad de la diferencia de sus dos valores. Se telescopa al sumar en $z$, con diferencia total $\frac12\min\{(x^--y^-)^+,(e-d)^+\}$. Restando ambas identidades finitas se obtiene (BordeEntero). $\square$

**Alcance.** (BordeEntero) permite controlar el número medio integrado de los contactos con $x^->y^-$, incluyendo los empates de amplitud uno. Los contactos con $x^-=y^->0$ aún pueden contribuir a (DeslizarEntero), incluso cuando $e-d=1$. Tampoco se ha controlado el peso adicional de los contactos con $x^->y^-$.

