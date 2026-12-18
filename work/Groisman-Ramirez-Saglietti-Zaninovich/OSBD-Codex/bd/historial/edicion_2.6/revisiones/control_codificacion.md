# Control de la codificación multiescala de dos perfiles

2026-12-15 05:49:51 -0300, Santiago. **Dictamen favorable para (C1)** y para la consecuencia en normas fijas, en esta última con una precisión de dependencia en §5. Revisé la [adenda C.1–C.5](control_entrada_cuantitativa.md), SHA-256 `3c6718534e0d593f098252d150f898d2278c51fd15ad665ed91fb6ba79d5626e`. Es una mejora efectiva simultánea de la precisión y de la probabilidad de fallo de (E31).

**Independencia.** La construcción de la adenda es de otro investigador. Son míos los insumos (E2), (E3), (E27), (E28) y la comparación anterior (E31) de [entrada_cuantitativa.md §§1–3 y 13](entrada_cuantitativa.md), SHA-256 `bfaa1b8cd9658657852f9c3593bcf52c15dd62165a73d3051bdfce4d44398d91`. Este dictamen comprueba el argumento nuevo a partir de sus enunciados. No cuenta como auditoría independiente de esos insumos. Uso además (829) de [113 v1 §§1–2](../avances/113_referencia.md).

Se comparan las parejas de entrada y salida en una losa de duración física $T$ del BD clásico bilateral en equilibrio minimizante y de la referencia estacionaria, con las coordenadas, redondeos y correcciones de (E1) y §13. El nivel de salida se mide contra el ancla de entrada. Se fija $D\ge1$ y la cota es uniforme en el compacto de precios interiores y la fase, con acoplamiento permitido según esos datos. No se obtuvo un acoplamiento simultáneo de núcleos, de precios ni de horizontes.


## 1. Leyes que se comparan y anclas

En (E28) la dimensión queda libre. Conviene verificar que así se usarán todos los ortantes, pues la malla fina conjunta puede tener orden $(\log T)^2$ de coordenadas. Bajo cada ley el mismo uniforme $U$ se suma a la salida y se resta de la entrada de signo cambiado. Toda sublista determinista con algún dato de salida queda en (E28). Si la sublista omite la salida, la diferencia de probabilidades es cero. La comparación por ortantes sólo se hará con las columnas brownianas de entrada. El regreso al par verdadero de BD requiere (E27) al final del argumento.

El primer browniano auxiliar es el negativo de los incrementos de $\beta$ respecto de $-D$. Para el segundo, (E3) en $u=0$ con ancla $-D$ da un acoplamiento en el compacto para el BD con entrada $\beta$. En la referencia se aplica (829) y se cambia el ancla. Se adjuntan por desintegración, conservando el nivel absoluto y la dependencia interna de la pareja. Los perfiles de BD son escalones sobre una partición determinista finita en el compacto y las funciones brownianas y de referencia son continuas. En particular basta trabajar en espacios estándar borelianos. El fallo de (C2) por Markov vale a lo sumo $C_{D,e}T^{-\omega}m^{3/4}$ porque $a m^{-1/4}=m^{-3/4}$. Se usa el ancla auxiliar sólo en diferencias de suma de coeficientes cero. En particular ni (E3) ni la independencia del uniforme autorizan independizar el primer valor y los incrementos de una columna.

## 2. Preimágenes, umbrales y costes gaussianos

La cuantización inicial al entero $d$ usa la celda $(d-1/2,d+1/2]$ en unidades de $a$. En nodos nuevos, tras centrar en el predictor y dividir por $a$, el cero usa $(-t_k,t_k]$. Los enteros $-1$ y $1$ usan $(-3/2,-t_k]$ y $(t_k,3/2]$. Los demás no nulos usan sus celdas usuales. Esto da una partición incluso en empates deterministas. El error de la reconstrucción previa en el promedio de extremos es $\le t_{k-1}a$. Toda violación del cero, incluido el empate en $-t_k$, implica (C3). Se puede elegir $e\le c_*2^{-1/4}/4$ porque $2^K<2m$.

Cada intervalo padre tiene longitud $4Da^2 2^{-k}$. El residuo browniano es la semidiferencia de incrementos independientes sobre sus mitades. Varianza dos por unidad da $2Da^2 2^{-k}$ y los residuos de una columna y un nivel son independientes. Los anclajes no alteran ese cálculo. Si se fijan $r$ nodos en ambas columnas se conserva la columna con al menos $r/2$ de ellos, elegida según los índices. En éxito de (C2), la obligación gaussiana en cada uno cuesta a lo sumo $2\exp(-c_D 2^{k/2})$. Se multiplica en la ley marginal **sin condicionar** en (C2), el precio de su fallo se suma una vez por test. Así se obtiene (C4). No hay garantía de esa cota gaussiana condicionada en las otras marcas, en el código ni en la otra columna y no se emplea tal garantía.

## 3. Presupuesto de los códigos

La convención de contar las dos columnas da $n_k=m2^k$. Para $k>k_1$ y $k\le K$ se tiene $m2^{-k/3}\gtrsim m^{2/3}$ y $n_k/(r_k+1)\le2^{4k/3}$. La desigualdad $\binom n j\le(en/j)^j$ y la monotonía de $j\log(3en/j)$ para $1\le j\le n$ dan (C5), con el sumando de orden cero incluido. En la unión sobre posiciones para (C6) se paga el fallo común de (C2) sólo una vez y luego la parte gaussiana de (C4). El exponente de esta parte tiene tamaño al menos $c_D m2^{k/6}$ frente a $Cm(1+k)2^{-k/3}$ de la elección. Esto justifica fijar $k_1$ antes de cotar el número de códigos.

Para un nivel y columna, la suma de cuadrados de residuos divididos por $a$ es $2D2^{-k}$ veces una chi cuadrado de $m2^{k-1}$ grados de libertad. El momento exponencial a parámetro $1/4$ de esta última vale $2^{m2^{k-1}/2}$. A umbral $C_D m$ para la suma, el fallo es $\le \exp(-c_D m2^k)$. Para los incrementos iniciales la suma tiene ley $4D$ veces una chi cuadrado de $m$ grados de libertad. Cada entero no nulo cuesta $\le 2+2e m^{-1/4}+|R(W_i)|/a$. Se aplica Cauchy a las posiciones elegidas mediante el total de cuadrados de **todas** las posiciones. La posible selección dependiente de los residuos no perjudica la cota.

La suma de $r_k+\sqrt{mr_k}$ sobre los niveles es $O_{k_1}(m)$ y cubre el coste de registros, con $O_D(m)$ adicional para las diferencias iniciales. Los primeros enteros de módulo $\le2e^m/a$ bastan salvo coste $O_D(e^{-m})$ por (E2) y $\beta$. Un conjunto de $N=O_{k_1}(m)$ posiciones para los demás enteros con coste absoluto total $\le J=\lfloor C_0m\rfloor$ admite a lo sumo $2^N\binom{J+N}N$ opciones. Por (C5) también la elección de posiciones cuesta sólo exponencial lineal en $m$. Todo extremo de celda queda en $[-3e^m,3e^m]$ por convexidad de las predicciones y el presupuesto de los enteros. Así se fijan (C6) y $C_1$ sin usar $k_2$.

## 4. Inclusión y exclusión

Para un código conservado los predictores son deterministas por cálculo con sus propias etiquetas. Los intervalos iniciales de cada columna quedan fijados por suma acumulada de sus diferencias. Al multiplicar todas las condiciones por coordenada se recupera exactamente el evento de ese código. Es importante mantener los predictores prefijados aun al evaluar muestras que fallan alguna condición. Sólo se les exigirá aproximar el promedio verdadero de extremos donde todas las condiciones anteriores estén efectivamente cumplidas.

El reemplazo en orden decreciente de $k$ produce en el error del nivel $k$ el factor
$$
 {\bf1}_F\Big(\prod_{j<k} G_j\Big)(G_k-\widetilde G_k)
                    \Big(\prod_{j>k}\widetilde G_j\Big).
$$
Con $n>r_k$ violaciones el módulo de la diferencia central es $\binom{n-1}{r_k}\le\binom{n}{r_k+1}$, con menos o igual es cero. Se suma sobre conjuntos prefijados de $r_k+1$ ceros violados. Por el factor exacto inicial, los extremos de los padres sí cumplen su reconstrucción. De ahí (C3) para el conjunto y la posibilidad de olvidar las condiciones exactas restantes al pasar a (C4). El factor final, de signo libre, se acota por el producto de sumas de binomiales. Su logaritmo y el gasto de elegir las violaciones suman a lo sumo $Cm$ por (C5), uniformemente en $k_2\ge k_1$. Sumando los códigos se obtiene (C7). Esta vez se permite pagar el fallo de (C2) exponencialmente muchas veces en $m$. Antes de desarrollar los intervalos exactos se elige $k_2$ para absorber $e^{C_2m}$ con la parte gaussiana de los niveles más finos.

Los intervalos semiabiertos se comparan por restas de dos umbrales superiores. Las violaciones se desarrollan como uno menos esa resta. La suma absoluta de coeficientes por casilla es así a lo sumo dos o tres, respectivamente. Cada producto es un ortante de una sublista determinista. El término constante se cancela. Esto da el coste de (C8) con $C_3$ ahora dependiente de $k_2$. Es válido fijar $c_2>0$ al final, menor que $\min(\zeta,\omega/(2 C_2),\zeta/(2 C_3))$. Los factores $K,m^{3/4},1/a$ quedan absorbidos y tanto (C6) como (C8) son menores que $C_D T^{-b}$ para algún $b>0$.

## 5. Del código a la pareja completa

Se empareja la masa mínima de cada código conservado usando las leyes de las muestras completas restringidas al código y normalizadas. Se completa por producto de los restos normalizados, ponderado por la masa restante si es positiva. Cada marginal, con sus auxiliares, queda intacta. La masa sin acuerdo es a lo sumo la de los códigos descartados más la suma de diferencias absolutas de los conservados. La oscilación de un browniano en cada intervalo final de longitud $\le2D/m^2$ excede $a$ con probabilidad $\le C e^{-c_Dm}$ por reflexión desde el extremo izquierdo a umbral $a/2$. La unión sobre $O(m^2)$ intervalos se aplica por marginal **después** de emparejar. Sumando (C2), cada columna tiene oscilación $\le2a$ incluso entre nodos, con el fallo indicado. El gasto por columna es $\le 2a$ en los nodos y $\le6a$ en el compacto. Deshacer el suavizado y los signos cuesta a lo sumo $2a$ por columna.

Para adjuntar la pareja de BD en equilibrio se usa (E27) por desintegración a partir de la pareja de entrada browniana y salida BD. Su error uniforme excede $a$ con probabilidad $O_D(T^{-\omega}/a)$. Los recortes microscópicos de (E1) ya figuran en este insumo. Se obtiene (C1) con los dos perfiles y el nivel de salida absoluto respecto del ancla de entrada.

**Precisión de dependencia para la última frase de C.5.** (E2) controla corrientes y confinamiento. (E27) es un coste de primer momento. Para concluir en toda norma fija conviene citar también (559) de [085 v1 §§4–6](../avances/085_exterior.md) con [086 v1 §13](../avances/086_activacion.md), ya incluido en las hipótesis de §1 de mi nota. En efecto,
$$
 \Big\|\|B_r\|_{[-D,D]}\Big\|_{2p}
      \le C_p\frac{\sqrt{\lceil D L_T\rceil+2}}{D_T}\le C_{D,p}.
$$
La salida se acota por la entrada más (E2) en una cantidad fija de intervalos unitarios. Para la referencia basta el máximo de $\beta$ junto con (E2). Por Hölder, sobre el fallo de (C1) el coste en $L^p$ es $\le C_{D,p}T^{-b/(2p)}$. Completa la tasa afirmada sin modificar la construcción ni necesitar una comparación de ortantes para la pareja verdadera de BD.
