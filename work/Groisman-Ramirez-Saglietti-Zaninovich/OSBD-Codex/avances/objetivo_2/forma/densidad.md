# Una tasa de potencia para el número de antepasados

**Sin (CU), uniforme en compactos de $r<r_*$.** Se considera $\mu_r$ ordinaria, con los relojes posteriores al corte independientes. Usamos [encaje](encaje.md), en particular (GradExp) y (OrigenLog) a una separación fija. El resultado mejora el mero confinamiento en una banda sublineal para el problema de la coalescencia. La potencia de [Objetivo 1, §22](../../objetivo.md) bajo hipótesis de forma era mayor. Aquí se cuenta en promedio en un rectángulo grande y se aprovecha la energía de una martingala para las diferencias.

Para el destino $y$ a tiempo cero sea $I_y(t)$ su menor antepasado óptimo en el corte $-t$ con la propia entrada estacionaria. Los empates en cada marca se resuelven a favor de la fila izquierda mirando hacia el pasado. Este desempate da el menor antepasado, pues desde dos filas ordenadas los caminos que se cruzan se pueden intercambiar, y las listas de mínimos se mantienen no decrecientes al actualizar un sitio. La misma conclusión para el mayor se obtiene eligiendo la derecha. Probaremos para cualquiera de las dos reglas
$$
     \boxed{\quad
     \lambda(t)=\mathbb P\{I_0(t)\ne I_1(t)\}
             =\mathbb P\{\exists y:\ I_y(t)=0\}\le C(1+t)^{-1/9} .
     \quad}
 \tag{DensidadLibre}
$$
La igualdad es por traslación. Cada origen con descendientes se asigna al último destino de su intervalo. Casi seguramente los intervalos son finitos por el cono de Poisson hacia adelante, y cada cambio da precisamente una de estas asignaciones. Las trayectorias con la misma regla en los mismos relojes coinciden desde su primer encuentro hacia el pasado. Como usamos la evolución estacionaria en todos los cortes, $\lambda$ es no creciente.

## 1. Energía de dos destinos vecinos

Fijadas las marcas en $(-t,0]$, sea $A^y_i(t)=H_{-t,0}(i,y)$ el premio futuro sin la altura de entrada. Escribimos $p_i^y(t)$ para el incremento de $V(A^y(t))$ al añadir una marca inversa en $i$, donde $V$ es la esperanza del máximo con la entrada estacionaria de [conectores §1](conectores.md). La lista $A^y$ tiene soporte viable finito no vacío casi seguramente. Se tiene
$$
   p_i^y(t)\ge \mathbb P\{I_y(t)=i\mid \text{relojes en }(-t,0]\},
   \qquad \sum_i p_i^y(t)=v(r)=j .
 \tag{Asignar}
$$
En efecto en el perfil directo se actualiza sólo la fila $i$ justo antes de la losa. Si $i$ realizaba el máximo éste aumenta al menos en uno, incluso en empate. La suma se verificó en (UnDestino) por estacionariedad.

Al revelar los relojes hacia atrás, $V(A^0(t))-V(A^1(t))$ es la proyección de $\eta_1(0)$ en esos relojes. Se usa el mismo ancla al principio de la losa y se promedia el perfil anterior independiente. Las derivas se cancelan y las diferencias de los saltos son $p_i^0-p_i^1$. La isometría para la martingala compensada da, con
$$
          E(t)=\mathbb E\sum_i (p_i^0(t)-p_i^1(t))^2 ,
 \qquad
          \int_0^\infty E(t)\,dt\le\operatorname{Var}_{\mu_r}\eta_1\le C .
 \tag{EnergiaVecinos}
$$
Basta primero una duración finita, donde la suma de cuadrados está acotada por $4j^2$ y la lectura tiene cono finito. Pasamos por monotonía. El segundo momento es uniforme por (GradExp). El argumento no requiere medir la velocidad de convergencia de la proyección.

## 2. Localización mediante las aristas estrictas

Elegimos $0<u<v<1$ de modo que todas las velocidades del compacto estén separadas de ambos bordes de $[u,v]$. En esta sección $v$ sin argumento es una cota de velocidad. Escribimos $A_i^y=A_i^y(t)$ y, con los cuatro accesos,
$$
            D_{iy}=A_i^y+A_{i+1}^{y+1}-A_i^{y+1}-A_{i+1}^y .
$$
Es entero no negativo por Monge. Sea $b_{iy}$ la indicadora de los cuatro accesos, $ut\le y-i\le vt$ y $D_{iy}\ge1$. Entonces
$$
                         \mathbb E\sum_i b_{i0}\le C .
 \tag{AristasMedia}
$$
Para $t$ grande se divide la franja $[u,v]$ en un número fijo de intervalos $[u',v']$ de longitud a lo sumo $\zeta$, con $10\zeta<\min(u,1-v)$. Se suma también sobre los destinos $1\le y\le\lfloor\zeta t\rfloor$. Para una de las subfranjas se cubren todas las aristas con un rectángulo de índices de lados $O(t)$, filas de origen desde $\lfloor1-v't\rfloor$ hasta $\lceil\zeta t-u't\rceil+1$ y destinos desde $1$ hasta $\lfloor\zeta t\rfloor+1$. Todos los desplazamientos divididos por $t$ quedan en un compacto interior. La probabilidad de falta de algún acceso es $\le Ct^2 e^{-dt}$. En el éxito la suma de los indicadores está acotada por la suma de los $D_{iy}$ en todo el rectángulo de aristas, que telescopa a cuatro premios de las esquinas. Su esperanza sobre ese suceso cuesta $O(t)$ por (Cam). En el fallo se usa la cota determinista $C t^2$ para los indicadores sumados. Dividir por el número de destinos y aplicar traslación da (AristasMedia). La demostración no divide por una variación de pendiente de la forma.

Para enteros $R\ge1$ definimos
$$
       a_{ky}=\mathbf1_{\{\exists i\in[k,k+R-1]:b_{iy}=1\}},
          \qquad M_k=\sum_y a_{ky}.
$$
Son variables de los relojes de la losa solamente y
$$
                  \mathbb E M_0=\mathbb E\sum_k a_{k0}\le C R .
 \tag{Cercanas}
$$

Sea $q_k^y$ la probabilidad condicional en esos relojes de que $I_y=k<I_{y+1}$, la diferencia sea a lo sumo $R$, y se cumplan las siguientes condiciones. En todas las filas de origen entre los dos antepasados, inclusive, hay acceso a ambos destinos y se tiene $ut\le y-i\le vt$. La exclusión de estas últimas condiciones en el cálculo de $\lambda(t)$ cuesta $Ce^{-d t^{1/4}}$ para $t$ grande, por (OrigenLog) a dos destinos con una separación prefijada pequeña y la unión sobre posibles orígenes para el acceso. La exclusión de la diferencia $>R$ cuesta $\le1/R$ porque $\mathbb E(I_{y+1}-I_y)=1$ por traslación, monotonía e integrabilidad por el cono. Tenemos
$$
 \lambda(t)\le \mathbb E\sum_k q_k^0+1/R+Ce^{-dt^{1/4}},\quad
 0\le q_k^y\le a_{ky}p_k^y,\quad
                         \sum_y q_k^y\le 1 .
 \tag{Perder}
$$
En efecto si los orígenes son $k<l$, al comparar las dos opciones una desigualdad es estricta por el desempate, en $y+1$ para la elección del mínimo y en $y$ para la del máximo. Al sumar se cancelan las alturas de entrada y se obtiene $\sum_{i=k}^{l-1}D_{iy}\ge1$. Así $a_{ky}=1$ y se usa (Asignar). Para la última desigualdad, en una sola realización $k$ se pierde a lo sumo una vez al avanzar en la lista de destinos. Se puede condicionar toda la lista a la vez. Esta desigualdad se refiere a las probabilidades de transición $q$, mientras que el control de energía se refiere a los costos $p$.

## 3. Promedio en los destinos

Tomamos $B,L$ enteros positivos. Por traslación y (Perder),
$$
   \mathbb E\sum_k q_k^0\mathbf1_{\{M_k>B\}}
     =\mathbb E\sum_y q_0^y\mathbf1_{\{M_0>B\}}\le CR/B .
$$
En el complemento usamos $a_{k0}p_k^0$, sustituyendo $p_k^0$ por $L^{-1}\sum_{l=1}^L p_k^l$. El resultado de la sustitución es a lo sumo
$$
 \begin{aligned}
 \frac1L\sum_{l=1}^L
 \mathbb E\sum_k\mathbf1_{\{M_k\le B\}}a_{k0}p_k^l
      &=\frac1L\mathbb E\sum_k\mathbf1_{\{M_k\le B\}}
                                   p_k^0\sum_{l=1}^L a_{k,-l}\\
      &\le jB/L .
 \end{aligned}
$$
El error en esa sustitución se acota por Cauchy–Schwarz, (Cercanas) y la triangular para las diferencias consecutivas en la norma cuadrática con integración sobre los relojes y suma en $k$. Es a lo sumo
$$
       \frac{(CR)^{1/2}}{L}\sum_{l=1}^L
            \left(\mathbb E\sum_k |p_k^0-p_k^l|^2\right)^{1/2}
                 \le C\sqrt R\,L\sqrt{E(t)} .
$$
No se requiere independencia entre la detección de una arista y las respuestas de la martingala. Tomando $B=R^2$, $L=R^3$ queda
$$
                \lambda(t)\le C/R+C R^{7/2}\sqrt{E(t)}
                                      +C e^{-d t^{1/4}}.
$$
Promediamos en $[T/2,T]$ por (EnergiaVecinos) y monotonía de $\lambda$. Elegir $R=\lceil T^{1/9}\rceil$ prueba (DensidadLibre).

## 4. Extinción de una inserción

Añadimos una marca en la fila cero a tiempo cero, en el equilibrio ordinario. Sea $M(t)$ el máximo sobre las filas del incremento en las alturas a tiempo $t$ (símbolo distinto del conteo $M_k$). Entonces
$$
                            \mathbb E M(t)\le C(1+t)^{-1/12}.
 \tag{ExtincionLibre}
$$
Verificamos la deducción de [extinción de marca, §1](../../extincion_marca.md). Este máximo es no creciente por el acoplamiento y está acotado por la amplitud inicial. Para $t\ge3$, $u=t-1$, promediamos el tiempo de inserción en $[-1,0]$ con lectura en $u$. Por monotonía y Mecke la media en el enunciado es a lo sumo la media de la suma, sobre las marcas reales de la fila cero de esa unidad, de la pérdida máxima al retirar cada una. Si hay pérdida positiva, todo óptimo ordinario hacia algún destino de tiempo $u$ cobra la marca, porque de otro modo quedaría un camino con el mismo premio al retirarla. En particular el del desempate mínimo pasa por alguna fila entre $0$ y $\lceil\log t\rceil$ al tiempo cero, salvo que el cono de avance desde la fila cero a tiempo $-1$ supere esa longitud antes de cero. Esto último cuesta menos que toda potencia de $t^{-1}$ por la cola de Poisson. Se usa entonces (DensidadLibre) a cada origen posible en el corte cero y la unión, sin condicionar en el recorrido. La probabilidad total es $\le C(1+\log t)t^{-1/9}$. La suma de las amplitudes en la fila durante la unidad tiene décima norma acotada por Cauchy–Schwarz, Mecke, el conteo de Poisson y (GradExp) al orden veinte. Hölder da (ExtincionLibre).

