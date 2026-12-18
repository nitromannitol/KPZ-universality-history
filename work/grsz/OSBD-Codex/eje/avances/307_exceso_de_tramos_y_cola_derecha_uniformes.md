# Exceso de tramos y cola derecha uniformes

**14 de diciembre de 2026. Objetivo B.** Desarrollamos la geometría para comparar los pesos de contacto sin usar la curvatura puntual. La ganancia a una escala fija en unidades del reloj proviene directamente del paisaje de [290]. Esto evita tener que transportar al eje los pasos de concentración cerca del máximo que en el interior preceden a la comparación.

## 1. Unidades características

Hasta nuevo aviso en las estimaciones de trayectorias tomamos
$$
     M=c^{-1/2},\quad r=r(c),\quad p=r/M=p_M\to-1,\quad
            c'=M^2 v'(r)=1,\qquad j=v(r).
$$
Para aplicar los resultados en [305] con precio físico $r=M_0 z$, $z$ en el compacto negativo, se elige así $M=v'(M_0 z)^{-1/2}\asymp M_0$ por [282]. Todas las comparaciones entre tamaños a un mismo precio usan entonces las mismas unidades. El cambio sólo cuesta una constante en los radios de normalización y se puede aumentar el exponente inferior de $M_0$ en [305, (1)] para cubrir una exigencia de distancia $\ge M^{P_0}$.

Las épocas se miden en unidades de $M^2$, las alturas en unidades de $M$ y la posición transversal a tiempo reducido $u$ es $i-u$. En una losa de duración reducida $T\ge1$ ponemos
$$
 B_T=B_p(T),\quad R_T=B_T^2,\quad t(b)=4b^2/w_{1/b}(p),\qquad
       \theta=8/25,\quad\Theta=7/20 .
$$
Se usa la convención inicial constante de [285, §2]. Para $1\le s\le T$,
$$
           d(T/s)^\theta\le B_T/B_s\le C(T/s)^\Theta .             \tag{1}
$$
La cantidad $Z(\pi)$ es $Z_p(\pi)$ de [282, (1)] para la duración del tramo en cuestión, sin dividir por $B_T$. $\mathcal H_s(i,k)$ es su máximo en toda una losa de duración $s$ con puntas $i,k$, igual a $-\infty$ si falta acceso. La oscilación de la posición transversal de un camino se denota por $\mathcal D(\pi)$ en filas. Las celdas transversales de ancho $R_T$ usan intervalos $[aR_T,(a+1)R_T)$ de índice $a$ entero con traslación determinista común arbitraria. Se incluyen ambos lados de las marcas y los cambios de época de la losa son deterministas. Se usa la ley de Poisson ordinaria.

Se adaptan los capítulos siguientes de `../avances/auditoria_kpz/prueba/` leídos el 14 de diciembre. `01_modelo.md`, 93ea5f5cd5d0db5a, líneas 121–134, da la desigualdad BK para certificados por cobros, revisada en `lecturas/recta.md`, 86f363b18a89c2c3. De `25_excesos.md`, 4ef92aba93c3821e, usamos el esquema de líneas 3–63, modificado en §2. `lecturas/multiescala.md`, 89dba1964f47de10, verifica la versión f91aedeb0e5e6b2e con la precisión de duración y celda de toque que mantenemos. De `32_derecha.md`, cebbca950e542dcb, revisado en `lecturas/derecha.md`, f823645f15915fc3, usamos la tasa de las líneas 3–21 y el argumento de 57–64, ajustando el factor cuatro y dando una prueba distinta de la cota inferior. El uso del paisaje de [290] sólo presupone el reloj a radio positivo. Es anterior a la hipótesis de [305].

## 2. Dividir en éxitos con cobros disjuntos

Existe $k_0>0$ tal que para cualquier celda determinista de ancho $R_T$ y $l\ge1$,
$$
 \boxed{\displaystyle
   \Pr\left\{\exists\pi:\quad
       Z(\pi)/B_T+k_0\mathcal D(\pi)/R_T\ge l\right\}\le C e^{-d l}.} \tag{2}
$$
Se consideran caminos en **cualquier subintervalo** de la losa que empiezan en esa celda, o bien se terminan en ella.

Usaremos la desigualdad BK en esta forma. Si $E_1,\ldots,E_m$ son ensayos crecientes por adición de marcas en una región finita, la probabilidad de que se verifiquen con sublistas disjuntas es a lo sumo $\prod_i\Pr(E_i)$. Recordamos la prueba de 01. En bits independientes con parámetros $\le1/2$, para dos ensayos se condiciona en el último bit de parámetro $p_0$. Con probabilidades de secciones $a_0,a_1,b_0,b_1$, la sección cero de la ocurrencia disjunta es la de las dos secciones cero. La sección uno se incluye en la unión de las ocurrencias disjuntas para las parejas de secciones $(1,0),(0,1)$, y su intersección contiene la de $(0,0)$. Por inducción el costo es
$$
 (1-2p_0)a_0 b_0+p_0(a_1 b_0+a_0 b_1)
       \le ((1-p_0)a_0+p_0 a_1)((1-p_0)b_0+p_0 b_1).
$$
Se itera usando la unión de los certificados previos. Para Poisson, condicionar en una configuración de intensidad multiplicada por $m_0\ge2$ y retener cada marca con probabilidad $1/m_0$ aplica el resultado de bits. Las probabilidades condicionales convergen en segunda norma a las ordinarias cuando $m_0\to\infty$, porque dos retenciones condicionalmente independientes tienen parte común con intensidad original dividida por $m_0$. Al sustituirla por dos copias privadas la probabilidad de cambio tiende a cero y las partes exclusivas ya son independientes. Se pasa así al límite en el producto.

Para $k_0$ suficientemente chico, por [286, (1)] la probabilidad de algún tramo desde la celda $a$ hasta $a'$ con el lado izquierdo del umbral de (2) al menos $l$ es $\le C_q(1+l+|a-a'|)^{-q}$ a todo orden fijo $q$. Usamos el marco centrado en la primera celda o en la última. Basta $\delta\le2$ en esa nota y $\mathcal D/R_T\ge |a-a'|-1$. Fijamos $l_0$ de modo que tanto la suma por fila como la suma por columna de estas probabilidades a $l_0$ sean $\le1/2$.

El puntaje $Z/B_T+k_0\mathcal D/R_T$ es subaditivo al partir una trayectoria y asignar cada marca al tramo correspondiente. Siguiendo el camino desde el extremo prescrito, el aumento en una marca es a lo sumo $(M^{-1}+|p|)/B_T+k_0/R_T$, acotado por una constante $C_0$. Entre marcas el puntaje evoluciona continuamente. Se corta cada vez que el puntaje en el fragmento desde el último corte alcanza $l_0$, del lado que incluya la marca de cruce cuando la haya. Por subaditividad si el puntaje total llega a $m(l_0+C_0)$ se obtienen al menos $m$ fragmentos con puntaje $\ge l_0$, explorando también desde la salida si es el extremo prescrito. El último corte y el inicio del fragmento siguiente usan una misma posición y un mismo lado de la marca. El argumento se puede hacer con épocas partidas.

A una sucesión fija de índices en los cortes corresponden ensayos de tramos con épocas libres cuyos certificados son los cobros disjuntos. Conservarlos mantiene el camino y el puntaje, añadir marcas no perjudica pues se puede permanecer en la fila. Los recintos son finitos a índices fijados por monotonía de las filas y duración acotada. Se puede verificar la medibilidad enumerando marcas de salto y cobro y los dos extremos que dan la oscilación, con desigualdades afines en las épocas libres para cada elección. Por BK y suma en los índices desde el no prescrito se obtiene $2^{-m}$. Esto demuestra (2).

## 3. Subdivisión de una losa

Para $T=ms$ con $m\ge1$ entero, $s\ge1$, $u\ge0$ y una celda prescrita de ancho $R_T$, se tiene
$$
 \Pr\{\exists\pi:\quad Z(\pi)/B_s+
                    k_1\mathcal D(\pi)/R_s\ge C_1 m+u\}
                         \le C e^{-d(m+u)} .                      \tag{3}
$$
Se consideran sólo trayectorias de **duración completa** que tocan la celda en algún instante, incluidos los extremos.

En cada una de las $m$ losas de duración $s$ se toman celdas de ancho $R_s$. Por (2) con $k_1$ y $\lambda$ pequeños positivos, para caminos del índice $a$ al $a'$,
$$
    \mathbb E\exp\left(\lambda\sup_\pi
          (Z(\pi)/B_s+k_1\mathcal D(\pi)/R_s)\right)
                          \le C e^{-d'|a-a'|}.
$$
Se integra la cola en (2), reservando parte del descuento para la distancia entre índices. En una losa donde se exige el toque de la celda grande se obtiene además el factor $e^{-d'\operatorname{dist}(a,J)}$ reduciendo $d'$, pues $\mathcal D/R_s\ge\operatorname{dist}(a,J)-1$ si $J$ es esa celda en unidades $R_s$ y se usan los mismos orígenes de coordenadas. La exponencial con conjunto vacío vale cero. Por independencia de las losas y subaditividad de la oscilación, se multiplican las cotas a itinerario fijo. La suma hacia los dos extremos desde la losa del toque cuesta $C^m$, y la elección de esa losa y su índice de entrada se paga por $C m(1+R_T/R_s)\le C' m(1+m^{2\Theta})$. Markov con $C_1$ grande da (3).

Para $b\ge B_0$ de [285, §2] con $t(b)\le T$, se deduce
$$
 \Pr\{\exists\pi:\quad Z(\pi)/b+
                 k_2\mathcal D(\pi)/b^2\ge C_2 T/t(b)+u\}
                  \le C e^{-d(T/t(b)+u)}                          \tag{4}
$$
con la misma condición de duración y toque. Podemos tomar $t(B_0)\ge1$. Usamos $m=\lfloor T/t(b)\rfloor$, $s=T/m$, de modo que $1\le Q=B_s/b\le C_3$ por (1). Dividir la desigualdad del evento por $Q$ deja $Z/B_s$ y el coeficiente $k_2 Q$ en $\mathcal D/R_s$. Basta $k_2C_3\le k_1$, $C_2\ge C_1 C_3$.

## 4. La tasa a la derecha

Para $D\ge1$ fijo y $T$ grande, $|n-T|\le D R_T$, hay $a_0>0$ tal que para $B_T\le x\le a_0 T$,
$$
 \boxed{\begin{aligned}
   e^{-C N_T(x)}
      &\le\Pr\{\mathcal H_T(0,n)\ge x\}\le e^{-d N_T(x)},\\
   \Pr\{\exists\pi:\ Z(\pi)\ge x\}
      &\le C e^{-d N_T(x)} \quad\text{con la condición de (3)},\\
    x&=T b/t(b),\qquad N_T(x)=T/t(b)=x/b .
 \end{aligned}}                                                   \tag{5}
$$
Los umbrales y las constantes pueden depender de $D$. Hay un único $b\in[B_0,B_T]$ por continuidad y monotonía estricta de $b/t(b)=w_{1/b}(p)/(4b)$ y la cota inferior de esta expresión a $B_0$. En particular $N_T(B_T)=1$. Por [285, (3)], para alguna $\omega>0$,
$$
       d\lambda^{1+\omega}\le N_T(\lambda x)/N_T(x)
                \le C\lambda^{2-\omega}
                                                                    \tag{6}
$$
si $\lambda\ge1$ y ambos argumentos están en el intervalo. En efecto con $b'$ para el umbral mayor, $\lambda$ está entre constantes por $(b/b')^{2-\eta}$ y $(b/b')^{2+\eta}$ con $\eta=1/12$, y el cociente de tasas vale $\lambda b/b'$.

Para la segunda línea de (5) tomamos $b'=C_* b$ con $C_*$ fijo grande. Si $b'>B_T$ la tasa $T/t(b)$ está acotada por [285, (3)] y basta aumentar el prefactor. En el resto $T/t(b')\le C_*^{-2} T/t(b)$ por monotonía de $w$. Así en (4) a $b'$ el primer sumando del umbral se cubre con $x/(2b')$, y se toma $u=x/(2b')$.

Para la cota inferior, existen $p_0,\eta_0>0$ tales que, para $M,s$ suficientemente grandes, uniformemente para $|a-s|\le\eta_0 R_s$,
$$
                   \Pr\{\mathcal H_s(0,a)\ge B_s\}\ge p_0.         \tag{7}
$$
En efecto [290, (1)] se aplica con $p=p_M$ y divisor físico $MB_s$. El límite en desplazamiento cero tiene probabilidad positiva de superar dos por [291, §3] y [Tracy y Widom, ecuaciones (22) y (24)](https://arxiv.org/pdf/solv-int/9901004v2#page=7). La integral en (24) es estrictamente positiva por el comportamiento de la solución en (22). Por continuidad del paisaje el ínfimo en una ventana suficientemente pequeña supera $3/2$ con probabilidad positiva. Se pasa a esa ventana en [290], incluido el control de acceso. La uniformidad para $M,s$ suficientemente grandes se sigue por contradicción en sucesiones que divergen en ambas variables.

Partimos $T$ en $m=\lceil C_4 N_T(x)\rceil$ losas iguales de longitud $s=T/m$. En las puntas pedimos las filas $\lfloor i n/m\rfloor,\ 0\le i\le m$. Cada avance $a$ verifica
$$
     |a-s|/R_s\le D R_T/(mR_s)+1/R_s
                   \le C D m^{2\Theta-1}+1/R_s.
$$
Por (1), con $T/t(b)=N_T(x)$ y $s=t(b)N_T(x)/m$, se tiene
$$
                 m B_s\ge c_0 (m/N_T(x))^{1-\Theta}x .
$$
Elegimos $C_4$ suficientemente grande y después reducimos $a_0$ para que $s$ sea suficientemente grande, pues $b$ se puede hacer uniformemente grande según la cota inferior de $w_{1/b_0}(p)$ a cada $b_0$ fijo. Entonces $m B_s\ge x$ y el desplazamiento es admisible en (7). La concatenación independiente de los $m$ enlaces cuesta $p_0^m\ge e^{-C N_T(x)}$.

Finalmente el premio con piso de [287], $Y=\mathcal H_p^{\rm fin}(0,0;n,T)$, tiene segunda norma $\le C_D B_T$ y media no positiva. En efecto con acceso se domina por el incremento corregido hacia $n$ en el equilibrio desde una entrada anclada en cero, de media cero, por la opción de partir de cero. Sin acceso ese argumento solo no bastaría. En cambio, dado el ambiente de la losa, el promedio de dicho incremento sobre la entrada es al menos el premio de la trayectoria vertical desde $n$, pues el valor medio corregido de esa entrada en $n$ es cero. En el fallo $Y=pn-MjT\le -MjT$ y la opción vertical cubre ese valor. Así se tiene la dominación tras promediar la entrada en los dos casos. La cota inferior ya probada en $x=B_T$ da $\mathbb E Y^+\ge d B_T$, luego $\Pr(Y<0)\ge d'>0$ por Cauchy–Schwarz. La combinación con la segunda línea de (5) permite quitar el prefactor para la pareja fija, reduciendo $d$. $\square$
