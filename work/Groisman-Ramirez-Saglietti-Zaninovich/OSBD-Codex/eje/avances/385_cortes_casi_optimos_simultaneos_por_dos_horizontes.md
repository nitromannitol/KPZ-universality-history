# Cortes casi óptimos simultáneos por dos horizontes

**15 de diciembre de 2026. Objetivo B.** Contamos intervalos de un tiempo intermedio que pueden intervenir en un máximo para algún par de extremos de una ventana completa. Al medir la precisión en unidades de la raíz cuadrada del ancho, el costo en cualquier momento sólo crece como un logaritmo del número de intervalos. El cálculo usa exclusivamente el paisaje de referencia. Será útil para decidir en qué puntos de una malla hay que volver a consultar una lámina.

## 1. Resultado

En la ley del directed landscape $\mathcal L$, sean
$$
  F_x(z)=\mathcal L(x,0;z,1/2),\quad G_y(z)=\mathcal L(z,1/2;y,1),
     \qquad H_{x,y}(z)=F_x(z)+G_y(z).
$$
Usamos números $R\ge1$, $a\ge0$ y $0<h\le1$ y una malla trasladada determinista de intervalos cerrados de ancho $h$, con interiores disjuntos. Sea $\mathcal N$ el número de intervalos que contienen algún $z\in[-R,R]$ tal que, para algún $|x|,|y|\le R$,
$$
            H_{x,y}(z)\ge \mathcal L(x,0;y,1)-a\sqrt h .           \tag{1}
$$
La comparación es con el máximo sin recorte. Se puede usar en su lugar el supremo restringido a $[-R-4,R+4]$. Por continuidad las pruebas existenciales en las cajas compactas son medibles.

**Proposición.** Para cada entero $m\ge1$ se cumple
$$
              \boxed{\ \|\mathcal N\|_m
                   \le C_m R^3(1+a)^2\log(2/h).\ }                 \tag{2}
$$
Casi seguramente es finito el conjunto de todos los $z\in[-R,R]$ que dan igualdad en (1) a $a=0$ para algún par de la caja. Las cotas de momentos son para los conteos de intervalos a escala $h$, sin afirmar un control uniforme de todos los momentos del cardinal límite.

Se usan la simetría por transposición con inversión temporal de [Dauvergne y Virág, proposición 14.1](https://arxiv.org/pdf/2104.08210#page=108), la estacionariedad temporal de [Dauvergne, Ortmann y Virág, lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=54) y la ley del horizonte de [Busani, Seppäläinen y Sorensen, v8, definición D.1](https://arxiv.org/pdf/2203.13242v8#page=63) con su [teorema 2.1](https://arxiv.org/pdf/2203.13242v8#page=7). La primera simetría hace que $x\mapsto F_x(\cdot)$ e $y\mapsto G_y(\cdot)$ sean dos copias independientes del mismo núcleo orientado hacia el corte. Se necesita mantener en ambas la orientación creciente de la **misma** variable $z$. No reducimos esta propiedad a la igualdad unidimensional de las columnas.

## 2. Envolventes de incrementos

Para cada uno de los dos núcleos usamos una pareja auxiliar con la ley conjunta del horizonte en los parámetros $-D/2,D/2$, independiente del núcleo, con $D\ge C_0R$, $C_0$ absoluto grande. Se toma una pareja independiente para cada mitad. Denotamos por $L_i,U_i$ las salidas reancladas de menor y mayor deriva, $i=1,2$ según la mitad. Por los resultados citados las parejas son independientes y en cada una se tiene, salvo constantes de anclaje,
$$
             L_i(t)=B_i(t),\qquad
             U_i(t)=B_i(t)+\sup_{v\le t}\{C_i(v)-B_i(v)\},          \tag{3}
$$
con cuatro brownianos bilaterales independientes de varianza dos, $B_i$ de deriva $-D$ y $C_i$ de deriva $D$. Es una expresión en ley. Ambas coordenadas marginales reancladas son brownianas de sus respectivas derivas.

Salvo fallo de probabilidad $C_jD^{-j}$ a cualquier orden, para $v<w$ en $[-R-4,R+4]$ se tiene a la vez para $|x|,|y|\le R$
$$
    L(w)-L(v)\le H_{x,y}(w)-H_{x,y}(v)\le U(w)-U(v),
               \quad L=L_1+L_2,\quad U=U_1+U_2.                   \tag{4}
$$
En efecto para cada núcleo bastan un origen óptimo de la entrada mayor en el destino $-R-4$ a derecha de $R$, y uno de la entrada menor en $R+4$ a izquierda de $-R$. Para la primera entrada el centro de la parábola más la deriva queda en $-R-4+D/4$, y para la segunda en $R+4-D/4$. Por [289, (2)], restando el valor browniano en el centro, el máximo queda a distancia menor que $D/8$ de ese centro salvo el costo indicado. Para verlo, en los intervalos unitarios numerados por $k$ desde el centro el error del núcleo compensado tiene norma uniforme y el incremento browniano máximo tiene norma $O_j(\sqrt{1+|k|})$. Comparar al centro y sumar Markov frente a la pérdida cuadrática en $|k|$ da el error a cualquier orden, y asegura la existencia de los máximos.

La desigualdad de cuatro puntos, con suma ordenada mayor o igual a la cruzada, vale simultáneamente. Una comprobación es pasar al límite en [360, (2)] en dirección interior fija, primero en puntos racionales y después por continuidad. En OSBD, en acceso, los caminos con destinos cruzados se encuentran y admiten intercambio de sufijos. Los pisos están inactivos con probabilidad tendiente a uno y la corrección de centro se cancela. De la desigualdad resulta que se puede seleccionar un origen de la entrada mayor a derecha de $R$ en todo el intervalo de destinos. Si una opción más a izquierda lo superara en un destino posterior, ya lo superaría en el extremo izquierdo. Se obtiene el control opuesto para la menor. Para cada incremento entre $v,w$ se usa en el mayorante el origen de la entrada mayor en $v$, y en el minorante el de la menor en $w$. Así se obtiene (4), sin unir sobre los extremos $x,y$.

La condición necesaria en el acierto de (4) para que un intervalo $I=[t,t+h]$ sea contado es que algún $z\in I\cap[-R,R]$ satisfaga
$$
 \begin{aligned}
 U(v)-U(z)&\le a\sqrt h &&(-R-4\le v\le z),\\
 L(w)-L(z)&\le a\sqrt h &&(z\le w\le R+4).
 \end{aligned}                                                       \tag{5}
$$
Esto es una prueba sólo de los dos pares de horizontes. Al estimar su probabilidad podemos usar (3) sin imponer ninguna condición sobre los orígenes óptimos.

## 3. Una rama con el pasado truncado

Para el lado derecho de (5) rige la estimación de barrera de una rama browniana. Para el lado izquierdo nos interesa un control local porque ese lado de (3) usa máximos desde menos infinito. Damos el cálculo para una longitud $0<r\le1$. Para cada una de las dos parejas, sobre $[t-2r,t]$ quitamos lo anterior a $t-2r$ en el máximo de (3). Al mismo tiempo aumentamos la deriva de $C_i$ dejando la de $B_i$ y haciendo la diferencia de derivas
$$
                            \gamma=\max(2D,r^{-1/2}).
$$
El cambio se hace sumando una función afín a los mismos incrementos. La nueva curva alta, denotada $U_i^*$, tiene incrementos hacia la derecha **mayores o iguales** a los de $U_i$. En efecto el incremento del máximo de una función entre $v,w$ con $v<w$ es la parte positiva de la diferencia entre el supremo en $[v,w]$ y el supremo anterior hasta $v$. Eliminar pasado o sumar una función creciente favorece el primer supremo en esa comparación. Esta construcción sólo usa incrementos en $[t-2r,t]$.

En $t-r$, el máximo corrido desde $t-2r$ menos el valor actual de la diferencia tiene ley del supremo $Q_r$ hasta tiempo $r$ de un browniano de varianza cuatro con deriva $-\gamma$, por inversión de incrementos. Es independiente de los incrementos siguientes. La densidad de $Q_r$ está dominada por una constante absoluta por la densidad exponencial de tasa $\gamma/2$. En efecto por reflexión con deriva, para $x\ge0$, con $\Phi_0$ y $\phi_0$ la función de distribución y la densidad normales estándar,
$$
  \Pr(Q_r\le x)=
      \Phi_0\!\left(\frac{x+\gamma r}{2\sqrt r}\right)
      -e^{-\gamma x/2}\Phi_0\!\left(\frac{\gamma r-x}{2\sqrt r}\right).
$$
El valor en cero es cero. Al derivar, los dos términos gaussianos se suman a
$r^{-1/2}e^{-\gamma x/2}\phi_0((\gamma r-x)/(2\sqrt r))$ y el restante cuesta $\le(\gamma/2)e^{-\gamma x/2}$. Basta $\gamma\sqrt r\ge1$. La ley exponencial es exactamente la que se obtiene con pasado infinito, tomando el límite de la misma fórmula. Los incrementos de $U_i^*$ en la última mitad dependen sólo de esta variable y de los incrementos posteriores. Por tanto su ley allí es dominada por una constante por la de la curva alta estacionaria de derivas $-D,\gamma-D$, que es browniana de varianza dos y deriva $\gamma-D$ después de reanclar. Usamos la definición D.1 para estos parámetros distintos, sin condición de simetría.

Se sigue para $u\ge0$ que
$$
 \Pr\left\{\sup_{t-r\le v\le t}
        \sum_{i=1}^2\big(U_i^*(v)-U_i^*(t)\big)\le u\right\}
                    \le C u(D+r^{-1/2}).                           \tag{6}
$$
En la ley dominante se invierte una suma browniana con deriva $2(\gamma-D)$ y se usa la misma fórmula de reflexión, con densidad acotada por $C(r^{-1/2}+\gamma)$. Para $L(w)-L(t+h)$ en la rama derecha de largo $r$ se obtiene (6) directamente, con deriva $-2D$ y varianza cuatro. El papel del primer medio intervalo en el lado alto consiste en dar una densidad de inicio acotada respecto de la estacionaria.

## 4. Varios intervalos y suma

Sea $N_D$ el número de los intervalos que pasan (5). Separamos los índices pares e impares de la malla. Para una lista creciente de $j$ índices de un mismo color, con intervalos $I_i=[t_i,t_i+h]$ ahora numerados según su lugar en la lista, sea
$$
  r_0=r_j=1,\qquad
       r_i=\min(1,(t_{i+1}-t_i-h)/4),\quad 1\le i<j .
$$
Los bloques a izquierda de $I_i$ de largo $2r_{i-1}$ y los de derecha de largo $r_i$ son disjuntos en interiores entre sí y con todos los intervalos. Quedan dentro de $[-R-4,R+4]$ pues sólo se consideran celdas que tocan la ventana.

En cada $I_i$ podemos dominar las oscilaciones de $L,U$ por $Z_i\sqrt h$, con $Z_i$ función sólo de los incrementos de los cuatro conductores en la celda y
$$
                 \|Z_i\|_2\le C(1+D\sqrt h).
$$
En efecto el cambio de un máximo corrido no supera la oscilación local de su argumento. Basta usar la suma de oscilaciones de los conductores, multiplicada por una constante. Los $Z_i$ son independientes entre sí y de los incrementos en los bloques laterales.

Para un acierto de (5) en $I_i$ se requiere la prueba de (6) a izquierda de $t_i$, con $r=r_{i-1}$ y $u=(a+Z_i)\sqrt h$, pues el aumento de incrementos relaja la condición. También se exige su análoga derecha desde $t_i+h$ hasta distancia $r_i$, al mismo umbral. Condicionando sólo en los incrementos dentro de las celdas de la lista, todas las pruebas necesarias sobre los bloques son independientes. Para $D\sqrt h\le1$ resulta
$$
  \Pr\{\text{pasa toda la lista}\}
     \le \left(C h(1+a)^2 D^2\right)^j
                                      \prod_{i=1}^{j-1} r_i^{-1}.   \tag{7}
$$
En efecto por cada $i$ se usa $\mathbb E(a+Z_i)^2\le C(1+a)^2$ y $D+r^{-1/2}\le2D r^{-1/2}$. Para $D\sqrt h>1$ la cota es trivial.

Por color hay $O(R/h)$ primeras celdas. Fijada una, la suma de $r_i^{-1}$ sobre todos los índices posteriores posibles cuesta $C h^{-1}(R+\log(2/h))$, sumando primero los recíprocos de las separaciones hasta cuatro y luego las unidades. Por lo tanto se obtiene
$$
  \begin{aligned}
    \mathbb E N_D&\le C R(1+a)^2 D^2,\\
    \|N_D\|_m&\le C_m R(1+a)^2 D^2\,\log(2/h)^{1-1/m}.
  \end{aligned}                                                       \tag{8}
$$
Para la segunda línea se separan los términos del momento de cada color según sus $j\le m$ índices distintos, usando (7), y se aplica la triangular.

En el mismo experimento del paisaje tomamos las parejas de §2 por separado para $D_l=2^l C_0 R$, $l=0,1,\ldots$. Sea $I$ el primer índice para el que se cumple (4). Es finito casi seguramente y, para $l>0$, $\Pr(I=l)\le C_b D_{l-1}^{-b}$ a cualquier orden, sin independencia entre las pruebas. Sobre $I=l$ se tiene $\mathcal N\le N_{D_l}$. Usando Hölder con el momento $2m$ de (8) y tomando $b>4m$, la suma en $l$ da (2).

Para el enunciado de finitud fijemos $a=0$ y cada $D_l$. El primer momento de (8) es acotado uniformemente al tomar $h=2^{-n}$. Por Fatou el límite inferior de esos conteos es finito casi seguramente. El conjunto de puntos de (5) a umbral cero es independiente de la malla. Si tuviera cardinal mayor que el límite inferior, una selección finita de puntos distintos, separados por una distancia positiva, obligaría a un conteo mayor en toda malla suficientemente fina. Así ese conjunto es finito para cada $l$ simultáneamente. En el acierto de (4) contiene los puntos de igualdad de (1). Esto concluye la prueba. $\square$

En esta estimación no se tomó una unión sobre pares de extremos ni se condicionó el paisaje en una elección de corte. El término logarítmico proviene de dos ramas en un mismo hueco, cada una de costo inversamente proporcional a la raíz de su largo.
