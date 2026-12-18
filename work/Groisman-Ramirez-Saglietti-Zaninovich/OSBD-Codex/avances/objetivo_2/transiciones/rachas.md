# Probabilidad de no observar fallos en una sucesión corta de dependencias

## 1. Una identidad

Sean $X_1,\ldots,X_N$ indicadores de fallo, de una ley $A$, e $Y_1,\ldots,Y_N$ indicadores de una ley $R$. En cada ley se supone independencia de subfamilias cuyos conjuntos de índices disten al menos dos. Llamaremos a esta propiedad dependencia de alcance uno. Para $I$ un intervalo no vacío de índices ponemos
$$
           w_A(I)=(-1)^{|I|}\mathbb P_A\{X_i=1,\ i\in I\},
       \quad Z_A(I)=\mathbb P_A\{X_i=0,\ i\in I\}
$$
y análogamente en $R$. Para intervalos vacíos tomamos $Z=1$. Entonces
$$
 \begin{split}
  Z_A([1,N])-Z_R([1,N])
    =\sum_{1\le i\le j\le N}
       Z_A([1,i-2])\big(w_A([i,j])-w_R([i,j])\big)
                                          Z_R([j+2,N]).
 \end{split}
 \tag{Rachas}
$$
Para verlo, se expande el producto de los indicadores de ausencia de fallo. El término de una sublista se factoriza como producto de $w$ sobre sus rachas máximas de índices consecutivos por la independencia. Se resta término a término y se abre la diferencia de productos en el orden de las rachas, usando los factores de $A$ a la izquierda y los de $R$ a la derecha de la diferencia. Si la racha de la diferencia es $[i,j]$, los índices $i-1,j+1$ no se seleccionaron. Al sumar en las dos partes restantes se obtienen exactamente los $Z$ de la fórmula. Así los factores que acompañan a cada diferencia tienen módulo a lo sumo uno.

## 2. Sólo se precisan ensayos en intervalos cortos

Fijemos $a,b\ge1$. Existen $K,M$ que dependen sólo de $a,b$ con la propiedad siguiente. Para $H$ entero suficientemente grande, sea $N\le e^{aH}$. Si para toda sublista $S$ contenida en un intervalo de a lo sumo $K H$ índices se cumple
$$
     \left|\mathbb P_A\{X_i=0,\ i\in S\}
              -\mathbb P_R\{Y_i=0,\ i\in S\}\right|\le e^{-M H},
$$
entonces
$$
                      |Z_A([1,N])-Z_R([1,N])|\le e^{-b H}.
 \tag{RachasCortas}
$$

Sea $L=4(b+1)$. Basta $K$ entero con $K\ge 2 e^4 L$ y $K\ge 2a+2b+2$, y después $M> K\log 2+2a+2b+2$. Si alguna suma de las probabilidades marginales de fallo supera $LH$, la otra es al menos $LH-Ne^{-MH}$. En cada ley alguna paridad lleva al menos la mitad de su suma y los indicadores de esa paridad son independientes. Por $1-p\le e^{-p}$ ambas probabilidades de ausencia son $\le e^{-bH}$.

En el caso restante, en una racha de longitud $l>KH$ se toma la paridad con al menos $l/2$ índices. El producto de las marginales de fallo allí está acotado por $(2LH/l)^{l/2}\le e^{-2l}$ por media geométrica y aritmética. Esto acota cada uno de los módulos de $w$ para esa racha. Para $l\le KH$ la diferencia de los dos $w$ vale en módulo a lo sumo $2^l e^{-MH}$ al desarrollar por inclusión y exclusión sobre sucesos de ausencia de fallo. Se suman ambos errores en (Rachas), con a lo sumo $N^2$ sumandos, y se obtiene (RachasCortas).

La conclusión permite aproximaciones de los indicadores por otros de alcance uno. Se necesita en tal caso una cota de la probabilidad de que alguno cambie, tanto al pasar a esos indicadores en las pruebas de sublistas como al regresar al conjunto completo. No se aplicará (Rachas) directamente a una familia que sólo tenga independencia aproximada.

