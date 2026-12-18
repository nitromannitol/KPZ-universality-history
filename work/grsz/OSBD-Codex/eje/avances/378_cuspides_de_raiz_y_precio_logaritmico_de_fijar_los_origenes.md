# Cúspides de raíz y precio logarítmico de fijar los orígenes

**15 de diciembre de 2026. Objetivo B.** Damos la versión cuantitativa de la recuperación de la lámina desde las acciones estacionarias. En dimensión fija la energía necesaria en este argumento es a lo sumo cuadrática en el logaritmo de la precisión. Para controlar el error de localización de las espigas en el modelo aproximante se usa orden y comparación escalar. Los módulos espaciales sólo se estiman en el paisaje.

## 1. Comparación

Sean $P=A,R$ núcleos en duración uno, con $R$ la lámina del directed landscape. Se admiten las convenciones de [377] sobre supremos y falta de acceso. Fijemos $k$ pares deterministas $(x_i,y_i)$ con $x_1\le\cdots\le x_k$, permitiendo repeticiones. Escribimos
$$
    Q_{P,i}=P(x_i;y_i),\qquad Z_{P,i}=(P U_i^B)(y_i),
        \qquad D=1+\max_i|x_i-y_i|,
$$
con los $B$ de [376, (2)], independientes del núcleo, de derivas $i/(k+1)$. La distancia $d_{\rm BL}$ usa tests de módulo y constante de Lipschitz $\le1$ para la norma uniforme, extendidos por cero cuando alguna coordenada vale $-\infty$. Es una comparación de las leyes finitas como subprobabilidades.

Supongamos que la diferencia de esperanzas para $Z_A,Z_R$ cuesta $\le\Delta$ en los tests de [377, (2)], incluidos los que dependen de $B$. Pongamos $\delta_0=\max_i d_{\rm BL}(Q_{A,i},Q_{R,i})$. Para $l\ge1$ sea
$$
       h=l+\log(2+k+D),\quad V=h+k+D^3,\quad E=k^3 Vh .
$$
Entonces, con constante absoluta,
$$
 \boxed{\displaystyle
 d_{\rm BL}(Q_A,Q_R)
    \le C e^{-l}+C k(h+D^2)\delta_0+e^{C E}\Delta .}                \tag{1}
$$
En particular, con $k,D$ acotados y $\Delta\to0$ se obtiene un costo $C\exp(-d\sqrt{\log(1/\Delta)})$ más $C(1+\sqrt{\log(1/\Delta)})\delta_0$. No hace falta una separación mínima de las abscisas. Para $\Delta=0$ se mantiene la fórmula (1) a todo $l$ finito.

La concentración simultánea de [376, §3] y las rampas analizadas en la [lectura de horizonte](../../avances/auditoria_kpz/lecturas/horizonte.md) de densidad fija motivan la construcción. De esta última se consultaron el inicio y los enunciados sobre el costo de densidad, versión a19bd033d8727e01, el 15 de diciembre. No se usa como hipótesis ningún resultado cuantitativo de esa línea.

## 2. Desplazamientos ordenados

Fijemos $b=e^{-16h}$, $T=C_0 k^2 V$ y $W=C_1\sqrt V$ con $C_0,C_1$ grandes elegidos en ese orden. Para cada origen definimos
$$
          \rho_i(z)=\frac{\mathbf1_{\{|z-x_i|\le T\}}}
                              {\sqrt{b+|z-x_i|}} .
$$
Sean $\phi_j$ las primitivas nulas en cero con
$$
    \phi'_j(z)=W\left(
       \sum_{m\le j}\rho_m(z)\mathbf1_{\{z<x_m\}}
              -\sum_{m\ge j}\rho_m(z)\mathbf1_{\{z>x_m\}}\right).
                                                                    \tag{2}
$$
Son acotadas y localmente absolutamente continuas. Por Cauchy–Schwarz,
$$
           \sum_{j=1}^k\int|\phi'_j|^2\le
            C W^2 k^3 \log(1+T/b)\le C E .                         \tag{3}
$$
Las diferencias de derivadas consecutivas son no negativas. Más precisamente al pasar de $j-1$ a $j$ se gana la porción izquierda de la cúspide $j$ y se recupera la porción derecha de la $j-1$, ambas con factor $W$. A izquierda de $x_i$ la derivada de $\phi_i$ es al menos $W\rho_i$ y a derecha es a lo sumo $-W\rho_i$ por el orden de los centros.

Para cualquier lista $p_1\ge\cdots\ge p_i$, con $L_f$ de [376, (2)], sea $r=\max_j|p_j-x_i|$. Afirmamos que
$$
 \begin{aligned}
 \phi_i(x_i)-L_\phi(p)
   &\ge W\int_{p_i\wedge x_i}^{p_1\vee x_i}\rho_i(z)\,dz\\
   &\ge 2W\big(\sqrt{b+\min(r,T)}-\sqrt b\big).                    \tag{4}
 \end{aligned}
$$
En efecto la diferencia es
$$
   \phi_i(x_i)-\phi_i(p_1)+
       \sum_{j=2}^i\int_{p_j}^{p_1}(\phi'_j-\phi'_{j-1})(z)\,dz .
$$
El primer término cubre el segmento entre $p_1$ y $x_i$. Si $p_i<\min(p_1,x_i)$, el término $j=i$ cubre además $[p_i,\min(p_1,x_i)]$ gracias a la porción izquierda de la cúspide $i$. Esto prueba (4) también para $i=1$ y para centros iguales.

## 3. Oscilaciones en la referencia

Escribamos $\bar B_j(x)=B_j(x)-jx/(k+1)$ y $K(x;y)=R(x;y)+(x-y)^2$. Para cada $i$, cada radio $t>0$ y $v\ge1$, salvo probabilidad $C e^{-v}$ se tiene
$$
 \begin{aligned}
   \sup_{\max|p_j-x_i|\le t}
                |L_{\bar B}(p)-\bar B_i(x_i)|&\le C\sqrt{t(i+v)},\\
   \sup_{|x-x_i|\le t}|K(x;y_i)-K(x_i;y_i)|&\le C\sqrt{t(1+v)} .
 \end{aligned}                                                       \tag{5}
$$
Se conserva el orden en el primer supremo. Damos detalles para que la dependencia en $k$ sea explícita.

En una lista fija, el primer incremento es la suma de los incrementos de las curvas $j$ desde $p_{j+1}$ hasta $p_j$, poniendo $p_{i+1}=x_i$. Su varianza es dos veces $p_1-p_i+|p_i-x_i|$, a lo sumo $6t$. La diferencia de los valores en dos listas a distancia uniforme $\le s$ tiene varianza $\le8is$, sumando por curvas independientes y usando la desigualdad cuadrática para los dos cambios de cada curva.

En el nivel $m\ge0$ redondeamos los puntos hacia abajo en una malla de paso $t2^{-m}/i$ desde $x_i-t$. Hay a lo sumo $\binom{2i2^m+i}{i}\le\exp(Ci(m+1))$ listas por el orden. Al pasar del nivel $m$ al siguiente se tiene varianza de la diferencia a lo sumo $8t2^{-m}$. La cola gaussiana y la unión en las listas del nivel más fino permiten acotar a la vez esas diferencias por
$$
     C\sqrt{t2^{-m}\{i(m+1)+v+m\}}
$$
con fallo $\le C e^{-v-m}$, y el nivel inicial por $C\sqrt{t(i+v)}$ con fallo $\le C e^{-v}$. La suma converge con la primera cota de (5) por continuidad. Para $K$, la cola del incremento dividido por la raíz de la distancia es subgaussiana uniforme por [Dauvergne, Ortmann y Virág, lema 10.4, prueba en tiempos iguales](https://arxiv.org/pdf/1812.00309v7#page=56). Se aplica primero en diádicos y se extiende por continuidad. Las mismas mallas para un solo punto dan la segunda cota.

Tomamos $t=2^m b$, $m\ge0$, con $v=40h+m$ y unimos también en $i$. De (5) se obtiene a la vez en todas las listas, salvo probabilidad $C e^{-30h}$,
$$
 \begin{aligned}
 &L_B(p)-B_i(x_i)+R(p_1;y_i)-R(x_i;y_i)\\
 &\quad\le C\sqrt{(r\vee b)(h+k+\log(2+r))}
   -|p_1-x_i|^2+(1+2D)|p_1-x_i|
                    -\frac{(x_i-p_i)_+}{k+1}.                     \tag{6}
 \end{aligned}
$$
En efecto basta el menor radio de la lista diádica que cubre $r$, con $m\le C(h+\log(2+r))$. El aporte de las derivas es $\sum_{j\le i}(p_j-x_i)/(k+1)$, a lo sumo $|p_1-x_i|-(x_i-p_i)_+/(k+1)$. Los dos términos del cambio de la parábola llevan los signos indicados.

Para $r\ge T$ el lado derecho de (6) es no positivo si $C_0$ es suficientemente grande. Si $r=|p_1-x_i|$ basta el cuadrado. De lo contrario $r=x_i-p_i$ y el cuadrado más el término lineal se acotan por $C D^2$. Se tiene
$$
        C\sqrt{r(h+k+\log(2+r))}+C D^2\le r/(k+1)
$$
comprobándolo en $T=C_0 k^2 V$ y usando la monotonía al dividir por $r$. Para $r\le T$, la suma del cuadrado negativo y del término lineal es a lo sumo $C D^{3/2}\sqrt r$, por maximización después de dividir por $\sqrt{|p_1-x_i|}$ si la distancia es positiva. En consecuencia (6) es a lo sumo $C\sqrt{V(r\vee b)}$ en ese rango. Por (4), tomando $C_1$ suficientemente grande, se absorbe todo el costo para $b\le r\le T$. Para $r<b$ queda a lo sumo $C\sqrt{V b}\le C e^{-6h}$.

Sea ahora
$$
          S_{P,i}=(P U_i^{B+\phi})(y_i)-U_i^{B+\phi}(x_i).
$$
Por el competidor $x_i$ se tiene $S_{P,i}\ge Q_{P,i}$ en todo modelo. Por [376, (2)] el denominador que se resta en la expresión del máximo sin anclar es al menos $B_i(x_i)+\phi_i(x_i)$, usando la lista constante. Por (4)–(6) obtenemos
$$
      0\le S_{R,i}-Q_{R,i}\le C e^{-6h}
               \quad(1\le i\le k)
          \quad\text{salvo probabilidad } C e^{-30h}.              \tag{7}
$$
No se requirió una estimación conjunta de varias columnas de la lámina.

## 4. Cambio de ley y uso del orden

Para el vector $S$ de acciones restadas, afirmamos
$$
                  d_{\rm BL}(S_A,S_R)\le
                           C e^{-6h}+e^{C E}\Delta=:\varepsilon_* .\tag{8}
$$
En efecto sea $Z$ la densidad del cambio de $B$ a $B+\phi$ en las curvas iniciales. Por Cameron–Martin bilateral con varianza dos y (3),
$$
          \mathbb E Z^2=\exp\left(\tfrac12\sum_j\|\phi'_j\|_2^2\right)
                                \le e^{C E}.
$$
Se recorta $Z$ a $e^{10h}\mathbb E Z^2$, con pérdida en primera media $\le e^{-10h}$. Para un test acotado Lipschitz de $S$ se resta primero en sus argumentos el vector $(U_i^B(x_i))_i$, por lo que el test de las acciones depende de la entrada. Se suaviza en el espacio de las $k$ alturas por una gaussiana de desviación $e^{-10h}$ por coordenada. La modificación uniforme es a lo sumo $k e^{-10h}$ y todas las derivadas de órdenes uno y dos cuestan $\le C e^{20h}$ por las normas integrales de las derivadas de esa densidad. Los tests conservan el valor cero en falta de acceso. La hipótesis para $\Delta$, tras dividir la densidad recortada por su tope y el test por la cota de derivadas, da (8). Se usó independencia del núcleo respecto de las curvas antes y después de la ponderación.

Elijamos $M=C_2(D^2+h)$ con $C_2$ absoluto grande. Por las colas a un punto de la referencia,
$$
           \Pr(|Q_{R,i}|\ge M-1)\le C e^{-20h}.
$$
Se usa, por ejemplo, [Dauvergne, Ortmann y Virág, lema 10.4, estimación de una altura](https://arxiv.org/pdf/1812.00309v7#page=57), tras la corrección parabólica de la lámina estacionaria. Escribimos $[z]_M$ para la proyección a $[-M,M]$ incluyendo $[-\infty]_M=-M$. Para el modelo $A$, el fallo de finitud de $Q_{A,i}$ cuesta $\le\delta_0$ por el test constante uno, y el de alguna componente de $S_A$ cuesta $\le\varepsilon_*$ del mismo modo. Por una rampa de ancho uno se obtiene
$$
           \Pr\{|Q_{A,i}|>M\}\le C e^{-20h}+2\delta_0
$$
contando también la falta de acceso. Para las medias de los recortes se usan los tests divididos por $M$. Aunque el test vectorial se anula al faltar alguna coordenada, el error por esta convención es a lo sumo $M$ por la probabilidad de ese fallo. Por (7), (8) y el orden, para cada $i$,
$$
 \begin{aligned}
  \mathbb E\big|[S_{A,i}]_M-[Q_{A,i}]_M\big|
       &=\mathbb E[S_{A,i}]_M-\mathbb E[Q_{A,i}]_M\\
       &\le C e^{-6h}+C M(e^{-30h}+\varepsilon_*+\delta_0).
 \end{aligned}
$$
Si todos los $Q_{A,i}$ están en $[-M,M]$, entonces $S_A$ es finito. Para comparar un test de $Q_A$ con el de la proyección de $S_A$ basta pagar la suma de estos errores, más dos veces la probabilidad de la excepción. La comparación con la proyección de $S_R$ cuesta a lo sumo $\varepsilon_*$ para el test extendido por cero en la excepción de finitud, con costo adicional $\le\varepsilon_*$ si se completan los valores faltantes. La comparación final con $Q_R$ se sigue de (7) y de las colas. Al sumar, $kM e^{-6h}\le C e^{-l}$ y los factores polinómicos de $e^{CE}\Delta$ se absorben aumentando $C$. Esto prueba (1). $\square$

Como aplicación condicional, si los errores de [377, (2)] y los de una espiga dan $\Delta,\delta_0\le N^{-\eta}$ a $k,D$ fijos con $\eta>0$, el precio conjunto es $C\exp(-d\sqrt{\log N})$. Para obtener un límite de campo con tasa hay que comprobar los errores para listas crecientes y controlar la composición y los módulos entre las consultas. La hipótesis cuantitativa para OSBD queda separada.
