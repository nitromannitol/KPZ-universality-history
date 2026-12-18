# Rango de factorización en el álgebra de máximo y suma

**Hipótesis y convenciones.** (CU) en $I$, con $\rho\in K\Subset I$, $c=v'(\rho)$ y $T\ge1$, $R=T^{2/3}$, $B=T^{1/3}$. En una losa ordinaria de OSBD, $H(i,j)$ es el premio desde la fila $i$ del corte inicial hasta la fila $j$ del final. Vale $-\infty$ sin acceso. Para una matriz $P$ con entradas enteras o $-\infty$, definimos $r(P)$ como el menor número de términos en una representación
$$
                         P(i,j)=\max_{1\le l\le r}
                                     \{u_l(i)+w_l(j)\}
 \tag{Factores}
$$
con valores enteros o $-\infty$ en las dos funciones. Se admite el máximo vacío. En matrices finitas se puede elegir una factorización mínima medible por enumeración. Es el rango de factorización en el álgebra max-plus. Usamos sólo su definición. En la versión real para funciones continuas permitimos factores reales. Añadir términos afines de las coordenadas y multiplicar por un escalar positivo conserva la representación con la transformación correspondiente de los factores en la versión real.

## 1. Resultado

Sean $X,Y$ dos ventanas enteras incluidas respectivamente en los intervalos de radios $D R$ centrados en $x_0,x_0+cT$ con $x_0$ real, $D\ge1$. Para cada $p\ge1$,
$$
               \boxed{\quad
             \|r(H|_{X\times Y})\|_p\le C_{K,p}(1+D)^3 .
                 \quad}
 \tag{Rango}
$$
Para $D\le e_K B$, con $e_K>0$ suficientemente chico, se puede sustituir la potencia tres por dos. Las ventanas pueden ser deterministas arbitrarias en esos intervalos. Se obtiene una representación exacta de los premios, incluidos los empates. Para el paisaje dirigido en una losa de tiempo uno se obtiene también en cada rectángulo compacto una representación casi seguramente finita por máximos de sumas de **funciones continuas** con momentos de todo orden para el número de términos. La prueba discreta de (Rango) usa la uniformidad de (Paisaje) para pendientes móviles en la exclusión de tres ramas. Una vez obtenido (Rango) localmente uniforme, para transferirlo al paisaje basta la conclusión de (Paisaje) en una pendiente.

Dos propiedades inmediatas son que el rango de un producto por máximo y suma es a lo sumo el menor de los dos rangos y que el rango de una matriz por bloques es a lo sumo la suma de los de los bloques. Para la primera basta sustituir una representación y permutar los dos máximos. Para la segunda se extienden los factores por $-\infty$ fuera de los índices del bloque. Toda matriz finita tiene rango a lo sumo la menor de sus dimensiones usando las filas o las columnas por separado.

## 2. Ajuste del rango en una ventana fija

Por restricción basta considerar intervalos completos y ahora $D$ fijo. El acceso en todas las parejas tiene fallo exponencial en $T$ para $T$ grande, por los conos desde las filas finales y la dirección interior. En ese éxito, escribamos $P_y(i)=H(i,y)$ como función de la fila inicial. Si $a<y<b$, se cumple que $P_y-P_a$ y $P_b-P_y$ son no decrecientes, por intercambio en los cruces. Y se cumple
$$
        P_y(i)\ge\max\{P_a(i)+d_1,\ P_b(i)+d_2\},
        \qquad d_1=\min_X(P_y-P_a),\qquad d_2=\min_X(P_y-P_b).
 \tag{Columnas}
$$
Si para alguna fila $i$ la desigualdad es estricta en ambos términos, hay tres óptimos estrictamente disjuntos, desde las filas $\min X,i,\max X$ a los destinos $a,y,b$, respectivamente. En efecto los dos mínimos de la definición se logran a la izquierda y a la derecha, respectivamente. La desigualdad estricta para el primero implica
$$
           H(\min X,a)+H(i,y)>H(\min X,y)+H(i,a)
$$
y la segunda da la desigualdad análoga con $i,\max X$ y $y,b$. En particular las filas son distintas. En cada par adyacente cualquier encuentro permitiría un intercambio y contradiría la desigualdad estricta. En las dos ramas exteriores podemos usar los elegidos inferior y superior.

Sea $L$ un entero grande fijo. Dividimos $Y$ por una malla de a lo sumo $L+1$ destinos, incluidos los extremos y con separación $\le 2DR/L+2$. Si no hay una terna como la anterior con los tres destinos separados en total por a lo sumo esa cantidad, todas las columnas se obtienen como en (Columnas) con igualdad a partir de las dos columnas de malla que las encierran. Entonces el rango es $\le L+1$.

La probabilidad de existencia de cualquiera de esas ternas tiende a cero en el orden $T\to\infty$, $L\to\infty$. Se aplica la prueba del §1 de [tres ramas](ramas.md) con las dos entradas deterministas concentradas en $\min X,\max X$, respectivamente. En detalle, de fallar esa conclusión se extraería $T_l,L_l\to\infty$ con tres óptimos disjuntos de probabilidad separada de cero, en ventanas fijas en unidades transversales y con las puntas finales a distancia total $o(R)$. Los dos exteriores se toman elegidos desde esos dos orígenes deterministas hacia **todos** los destinos, y el tercero es arbitrario. No se requiere el paso estacionario de recorte y conteo de listas. Los insumos posteriores allí se aplican directamente. El confinamiento y el módulo son los de (ModuloCamino). El rival entre ambos no puede permanecer a distancia $o(R)$ de un exterior en un subintervalo fijo, por (SinParCercano) para esas dos entradas, cada una con todos los destinos. La convergencia conjunta con el paisaje daría una estrella inversa de tres ramas a un tiempo determinista, excluida en esa nota por [Dauvergne, lemas 3.3(2), 5.1 y teorema 1.5](https://arxiv.org/pdf/2302.07802). No se paga el número $L$ de intervalos de la malla. Se excluye una terna en cualquier lugar del compacto.

Se concluye para cada $D$ fijo
$$
 \lim_{k\to\infty}\ \sup_{T\ge1,\,\rho\in K,\,x_0}
             \mathbb P\{r(H|_{X\times Y})>k\}=0 .
 \tag{AjusteRango}
$$
En duraciones acotadas basta la cota por las dimensiones. Los intervalos degenerados admiten un solo término, y una ventana vacía no exige ninguno.


## 3. Amplificación por cortes independientes

Damos la mejora a momentos sin usar tasa en (AjusteRango). Basta primero el radio unitario $D=1$. Fijamos un intervalo compacto de trabajo $K$ y otro $K^+$ ligeramente mayor, contenido en $I$. Para $k$ grande sea $K(k)$ la ampliación de $K$ por $k^{-1/4}$ a cada lado, dentro de $K^+$. Llamemos $p(k)$ al supremo de la probabilidad de rango $>k$ en ventanas de radio unitario, admitiendo las pendientes de $K(k)$, cualquier fase y $T\ge1$. Podemos considerar los intervalos completos. Para esa cola basta $2R+1>k$ por la cota de dimensión. En particular $B\ge c_0\sqrt k$.

Sea $k_0$ grande, $k\ge k_0$, $A=(k/k_0)^{1/10}$. Con probabilidad de fallo $\le C_q A^{-q}$ para cada $q$ se puede hacer la composición en tiempo medio **sólo** sobre una ventana $W$ de radio $C A R$ alrededor de $x_0+cT/2$, con $C$ fijo. Basta el acceso y (Tubo) de [anticoncentración §1](../anticoncentracion.md) para los dos pares extremos con el encaje allí probado. El radio usado está en el rango porque $A\le k^{1/10}=o(B)$. La composición restringida tiene rango a lo sumo el de cada una de las dos matrices parciales sobre $X\times W,W\times Y$. Estas dos matrices son independientes cuando se calculan sin imponer el éxito.

En cada mitad dividimos la ventana original correspondiente en un número acotado de grupos de radio $\le R_{T/2}$ y $W$ en $O(A)$ de esos grupos. La dirección exacta entre centros de cualquier par de grupos difiere de $c$ en $O(A/B)$, de manera que la pendiente que la realiza se desplaza en $O_K(A/B)$ por (CU). Hay una constante $C_1\ge2$ tal que se necesitan a lo sumo $C_1 A$ bloques en cada mitad. Ponemos $k'=k/(C_1 A)$. Si $k'\ge k_0$, la dirección corregida se puede usar en la definición de $p(k')$. En efecto
$$
   (k')^{-1/4}-k^{-1/4}\ge(2^{1/4}-1) k^{-1/4},
          \qquad A/B\le C k^{-2/5}.
$$
Fijamos $k_0$ suficientemente grande según las constantes geométricas. Ésta es la reserva para los cambios sucesivos de pendiente.

Si en cada bloque de una mitad el rango es $\le k'$, esa matriz parcial tiene rango $\le k$. Uniendo en los bloques y multiplicando entre las dos mitades sin condicionar, queda
$$
              p(k)\le C_q A^{-q}+
                              \big[C_1 A\,p(k')\big]^2 .
 \tag{Amplificar}
$$
Para $P\ge1$ arbitrario probaremos $p(k)\le(k_0/k)^P$ para todo $k\ge k_0$. Elegimos $q>10(P+1)$. Si se dispone de la cota en $k'$, la derecha de (Amplificar), con $z=k/k_0$, es a lo sumo
$$
                 C_q z^{-q/10}
                  + C_1^{2+2P} z^{-2P+(2+2P)/10}.
$$
Como $2P-(2+2P)/10>P$, existe $L$ fijo suficientemente grande para que a $z\ge L$ la suma sea $\le z^{-P}$ y $k'\ge k_0$. Ahora elegimos $k_0$ tan grande que a $k\in[k_0,Lk_0]$ la probabilidad sea $\le L^{-P}$, posible por (AjusteRango) en $K^+$. La inducción en rangos diádicos vale porque $k'\le k/2$. Se tienen por tanto todos los momentos en ventanas de radio uno. En este razonamiento sólo se usa $k\ge k_0$ para recurrir, así que las reservas de pendiente no exigen un número fijo de niveles.

Para $D\ge1$ general y $D\le e_K B$ con $e_K$ suficientemente pequeño, dividimos ambas ventanas en $O(1+D)$ grupos de radio $R$. El desplazamiento de dirección entre centros es $O(D/B)$, admisible dentro de un compacto interior fijo. Sumamos las normas de los rangos de los bloques por lo ya probado en ese compacto. Cuando $D>e_K B$ usamos la dimensión de la matriz, a lo sumo $C D R\le C_K D^3$. Esto concluye (Rango).

## 4. Factorización continua

Consideremos una función real continua $P$ en un rectángulo compacto no vacío. Admitir $k$ factores continuos como en (Factores) es una condición cerrada en norma uniforme. En efecto para cada término se puede sustituir sucesivamente
$$
        u_l(x)\gets\min_y(P(x,y)-w_l(y)),\qquad
        w_l(y)\gets\min_x(P(x,y)-u_l(x)).
$$
Los aumentos preservan la representación y dan a los dos factores los módulos respectivos de $P$ como mayorantes de sus oscilaciones. Esto vale también en conjuntos finitos de índices y para factores iniciales con valores $-\infty$, descartando términos nulos. Tras normalizar $u_l$ en un mismo punto mediante constantes opuestas, los dos factores quedan uniformemente acotados en función de $\|P\|_\infty$. Se repiten términos para completar una lista de $k$ y se usa Arzelà–Ascoli.

En (Paisaje) a tiempo unitario y en rectángulo compacto fijo, (Rango) da momentos de cada orden para el número de factores en la malla. Se aplica después del acceso simultáneo en ese rectángulo ampliado ligeramente, con fallo de probabilidad tendiente a cero. Se pueden usar exactamente los índices de malla que cubren el rectángulo mediante la función piso en ambas coordenadas. Los premios reescalados se representan en ellos por transformación afín de los factores. Extraemos un límite conjunto de las interpolaciones y del número de factores, con ese número tomado uno y el campo modificado a cero en caso de fallo de acceso en el rectángulo. El error de aproximación a los valores originales en la malla, extendidos por pisos, tiende a cero en probabilidad, así que se incluye también ese error. En una realización con convergencia casi segura, el número entero se estabiliza y los valores por pisos convergen uniformemente a la función continua del paisaje. La normalización precedente en la malla da funciones de las dos variables por separado con oscilaciones acotadas por los módulos del límite más dos veces la distancia uniforme al límite. Se pueden extraer subsecuencias uniformemente convergentes a factores continuos, por redes finitas cada vez más finas. El mínimo número de términos en el límite es medible por la condición cerrada y queda acotado por el límite de los números enteros. Fatou prueba los momentos. Se puede agotar la recta espacial por compactos enteros para una misma losa de tiempos prefijados.

Para este último paso, dados los momentos de (Rango), se usa (Paisaje) para una sola pendiente. El ajuste del número de columnas representativas por sí solo no da momentos del rango en el modelo discreto. Se usó la independencia entre dos mitades para pasar de (AjusteRango) a (Rango).

