# Qué se pierde al conservar sólo las normas de los núcleos de contacto

**Obstrucción demostrada para núcleos auxiliares.** En [objetivo.md](objetivo.md) §36 se definen $f_P(z)$ y $g_P(z,w)$ para contactos de OSBD. Aquí probamos que (CompararContactos) no se deduce de (DosGrados), la positividad, las simetrías, las dos masas marginales deterministas y el costo acotado de los contactos, aun haciendo nulos todos los grados positivos hasta una potencia de $P$. Los ejemplos se construyen en relojes de Poisson ordinarios, sin variables externas. Fallan las identidades de conmutación de inserciones. **No son ejemplos de OSBD** y dejan abierto (Objetivo).

## 1. Un primer ejemplo

Tomamos $P$ impar y las filas en $\mathbb Z/P$. Sean $A,B$ las filas de la marca más próxima a cero en el pasado y en el futuro, respectivamente. Para dos realizaciones con tasa común $z$ en el pasado, la ley de sus etiquetas $A,A'$ es la mezcla de una uniforme repetida y dos uniformes independientes, con peso en la primera componente
$$
                   x=\kappa(z)=\frac z{2-z}.
$$
En efecto, en la unión de ambos ambientes la primera marca es compartida con esa probabilidad. Si es privada, la otra etiqueta se obtiene de una marca distinta y es uniforme independiente. En el futuro vale lo mismo con $y=\kappa(w)$ para las etiquetas $B,B'$.

Definimos
$$
 p_i=\mathbf1_{\{A=i\}}+\mathbf1_{\{B=i\}}
                    +\mathbf1_{\{(A+B)/2=i\}} .
$$
La división es modular. Se tiene $\sum_i p_i=3$ en todo estado y $u_i=\mathbb E[p_i\mid N^-]=\mathbf1_{\{A=i\}}+2/P$. El indicador del promedio, al restarle $1/P$, es centrado en cada variable y su producto medio con la réplica, sumado en $i$, vale $(1-1/P)xy$. Esto se ve condicionando en las dos elecciones de compartir las etiquetas. Si falta una, los dos promedios modulares son independientes uniformes. Los demás términos centrados son ortogonales también entre réplicas, por las mismas medias condicionales. Así
$$
 \begin{aligned}
 f_P(z)&=9/P+(1-1/P)x,\\
 g_P(z,w)&=9/P+(1-1/P)(x+y+xy)
                    =\frac{zf_P(z)-wf_P(w)}{z-w}.
 \end{aligned}
$$
La identidad se extiende por continuidad a la diagonal. Comparando series de Poisson como en §36 se obtiene (DosGrados) exactamente. Para $z$ separado de cero falla (CompararContactos) a toda potencia $q>1$ cuando $P\to\infty$.

Este ejemplo viola incluso la conmutación en dos inserciones de (CambiarMarca). Sean los dos sitios insertados $i=0,j=1$ a tiempos $s<t$ sin marcas ordinarias en medio. Si $A$ es la última fila antes de $s$ y $B$ la primera después de $t$, las diferencias deberían cumplir
$$
                 p_i(A,j)-p_i(A,B)=p_j(i,B)-p_j(A,B).
$$
Con $A=3,B=0$ y $P\ge7$ impar, el primer miembro es $-1$ y el segundo cero. Esto ocurre con probabilidad positiva para cada $s<t$.

## 2. Obstrucción con un grado mínimo divergente

El defecto del primer ejemplo se puede detectar ya en el grado uno. El siguiente desplaza toda la masa relevante fuera del alcance de cualquier estimación de grados bajos.

**Proposición.** Sea $P$ primo impar y $16\le m<P-1$. Existen $p_i$ enteros no negativos construidos en los relojes de las $P$ filas a ambos lados de cero, equivariantes por rotación de filas y por reflexión simultánea en espacio y tiempo en ley. Para constantes absolutas $C,c>0$ cumplen

- $\sum_i\mathbb E[p_i\mid N^-]=\sum_i\mathbb E[p_i\mid N^+]=V$ casi seguramente, con $2\le V\le C$.
- $V\le\mathbb E\sum_i p_i^2\le C$ y $\mathbb E\exp(c\sum_i p_i)\le C$.
- Para toda lista determinista de menos de $m$ marcas adicionales en total entre los dos semiejes, $\mathbb E p_i(Q)=V/P$ y el momento exponencial anterior sigue acotado. En particular se satisface (ListaAnillo) de §37 para $m>\log P$.
- Valen (DosGrados), (ContactoRuido) y
$$
              f_P(z)=V^2/P+\frac4m(1-1/P)\kappa(z)^m .
\tag{EjemploMarginal}
$$

En particular $c_j=0$ para $1\le j<m$ y $f_P(1)\asymp 1/m$. Dado $1<q\le2$, sea $d=(q-1)/q$ y elijamos $m=\lfloor P^\alpha\rfloor$ con $0<\alpha<d$. En todo $1-2P^{-d}\le z\le1-P^{-d}$ se tiene $\kappa(z)^m\to1$ uniformemente, luego
$$
 \sup_z \frac{g_P(z,z)}{P^{q-1} f_P(z)^q}
        \le C_q\,m^q/P^{q-1}\longrightarrow0 .
$$
Se permite imponer previamente un mayorante $f_P(1)=O(P^{-d_0})$ con cualquier $d_0<d$, tomando $\alpha>d_0$.

### 2.1. Variables independientes en los relojes

En cada semieje necesitamos una cantidad finita de variables independientes, cada una un par formado por una etiqueta uniforme en $\mathbb Z/P$ y un color uniforme en $[0,1]$ independiente de ella. Para las dos réplicas se pide que el par se repita con probabilidad $x$ en cada variable de pasado y $y$ en cada variable de futuro, y que en el resto de los casos sean dos pares independientes. Todas estas mezclas se piden independientes entre las variables.

Se obtienen separando cada intervalo de antigüedades $[n,n+1)$ en tantos subintervalos iguales como variables se necesitan. Para cada subintervalo se reescala a $[0,1)$ y se desdoblan sus cifras binarias pares e impares en dos uniformes independientes bajo la medida de Lebesgue, omitiendo los nulos de ambigüedad. La primera uniforme más $n$ es la nueva antigüedad y la segunda el color. El proceso de cada variable en esa coordenada es Poisson de tasa constante por fila, con colores uniformes independientes. Se verifica en conjuntos disjuntos por sus preimágenes y se preservan las partes compartidas y privadas de los relojes. Se lee el par de la primera marca en la nueva antigüedad. La misma carrera de §1 prueba la propiedad pedida. Usamos el mismo orden de subintervalos en todas las filas.

Para $k,l\ge0$, $1\le k+l<P$, se llama $U_{kl}$ al promedio modular de las etiquetas de $k$ variables pasadas y $l$ futuras. Es uniforme, incluso dadas todas las demás etiquetas salvo una de las usadas. Podemos formar también $Z_{kl}$, la suma módulo uno de los colores, uniforme independiente de las etiquetas, con el mismo carácter de uniformidad dada cualquier lista menos un color. Cada uso que indique variables nuevas toma conjuntos disjuntos de los anteriores.

Sea $T_i=\mathbf1_{\{U_{kl}=i,\ Z_{kl}<a\}}$ con $0\le a\le1$. Su media es $a/P$ y
$$
  \mathbb E\sum_i(T_i-a/P)(T_i'-a/P)
                   =a(1-a/P)x^ky^l .
\tag{AporteMixto}
$$
Si falta compartir al menos una de las variables, su par es fresco en las dos réplicas y el producto centrado tiene media cero. Si todas se comparten se obtiene la varianza. Para $k,l>0$ la media dada cualquiera de los semiejes sigue siendo $a/P$.

### 2.2. Dos contribuciones con masas condicionales constantes

Ponemos $\lambda=4/m$, $a=1/(m-1)$, $\rho=\lambda(1-1/P)$. Usando $m$ variables pasadas calculamos $U=U_{m0}$ y el indicador $C$ de que el color de la primera de esas variables es menor que $\lambda$. Independientemente construimos $m-1$ vectores de (AporteMixto) de parámetro $a$, uno para cada $(k,m-k)$ con $1\le k\le m-1$. Sea $T$ su suma. Su media condicional en cualquiera de los semiejes es $1/P$ por sitio. Definimos
$$
             D_i=C\mathbf1_{\{U=i\}}+(1-C)T_i .
$$
Dado el pasado la media suma uno en $i$, y dado el futuro la media es $1/P$ en cada sitio. Al centrar,
$$
 D_i-\frac1P=C\left(\mathbf1_{\{U=i\}}-\frac1P\right)
                     +(1-C)\left(T_i-\frac1P\right).
$$
Como $T$ usa variables nuevas, no hay productos cruzados en la media con la réplica. En el primer término se requiere compartir las $m$ variables para que contribuya, por la uniformidad de $U$ en cada etiqueta y la independencia de los colores. En ese caso $C=C'$ con media $\lambda$. Para el segundo término
$\mathbb E(1-C)(1-C')=(1-\lambda)^2+\lambda(1-\lambda)x$. Obtenemos para la covarianza sumada
$$
 \rho x^m+
       a(1-a/P)\big((1-\lambda)^2+\lambda(1-\lambda)x\big)
                 \sum_{k=1}^{m-1} x^k y^{m-k}.
$$
Sumamos un segundo vector independiente con la misma receta intercambiando pasado y futuro. Las dos contribuciones se permutan en ley al reflejar y cambiar de signo las etiquetas.

### 2.3. Completar exactamente los grados

Aspiramos a que la covarianza sumada total sea
$$
 \rho\left(\sum_{k+l=m}x^k y^l
                      +xy\sum_{k+l=m-1}x^k y^l\right)
       =\rho\,\frac{z x^m-w y^m}{z-w}.
\tag{CompletarGrados}
$$
La igualdad usa $z=2x/(1+x)$ y análogamente para $w$. Los coeficientes sin mezcla ya son los correctos. En los términos mixtos de grado total $m$ la suma de las dos contribuciones de §2.2 no supera $2a$, y en los de grado $m+1$ tampoco, por los factores $\lambda(1-\lambda)$. No hay otros grados en $x,y$. Como $2a\le\rho$ para los parámetros indicados, cada coeficiente mixto restante $b_{kl}$ está en $[0,\rho]$.

Para cada uno agregamos un vector independiente de (AporteMixto) con parámetro $a_{kl}$ tal que $a_{kl}(1-a_{kl}/P)=b_{kl}$. Existe en $[0,1]$ por monotonía y $b_{kl}\le\rho\le1-1/P$. Además $a_{kl}\le2b_{kl}$. Esos vectores no modifican las covarianzas marginales de una sola orientación. La suma de todos los vectores construidos define $p$. Es entera, no negativa, y sus dos sumas de medias condicionales valen
$$
              V=2+\sum_{k,l}a_{kl}
                  \le 2+2(2m-1)\rho\le18 .
$$
Las rotaciones trasladan todos los promedios modulares por la misma cantidad. La simetría de los coeficientes en $k,l$ da la invariancia en ley indicada. El total de los $p_i$ está dominado por dos más una suma de indicadores independientes de media total a lo sumo $2+\sum a_{kl}$. Basta contar los dos vectores $T$ aun cuando no se usen y todos los vectores de esta última etapa. Se obtiene el momento exponencial uniforme y por integralidad los dos controles de segunda norma.

Añadir $V^2/P$ en (CompletarGrados) da $g_P$. Tomando $w=0$ resulta (EjemploMarginal), ya que esa especialización equivale a proyectar en el pasado. La expansión absolutamente convergente de los dos núcleos en $0\le z,w<1$ y la unicidad de coeficientes prueban (DosGrados) como en §1.

Para verificar la afirmación con inserciones, cada nueva marca puede afectar una sola variable en §2.1. Se adoptan convenciones deterministas en los bordes de la partición y en los empates de antigüedades transformadas. Con menos de $m$ inserciones entre ambos semiejes, en cada grupo de (AporteMixto) queda al menos una variable intacta, pues el tamaño del grupo es $m$ o $m+1$. De ahí que el par de promedio modular y suma de colores siga siendo uniforme con componentes independientes. La independencia entre grupos se mantiene. En cada contribución pura de §2.2 el promedio $U$ también sigue siendo uniforme aun dado $C$. Si la variable intacta es la del primer color se usa que la etiqueta de esa variable es independiente de ese color. Por tanto el cambio de ley de $C$ no altera la media $1/P$ de esa contribución. La dominación por dos más la suma de indicadores para el momento exponencial se mantiene sin cambios.


### 2.4. Dónde falla la conmutación

En §2.1 ordenamos las variables situando primera en cada lado la que decide $C$ en la contribución pura de ese lado. Se pueden ordenar por reflexión para las dos orientaciones. En caso de un término restante con $k=l$ se emparejan sus dos listas de variables. Así se conserva también la simetría al desplazar el tiempo de corte.

Elijamos dos tiempos de inserción $s<t$ tales que $t-s$ caiga en el primer subintervalo de $[0,1)$ y allí tenga color inferior a $\lambda$. Es un conjunto de separaciones de medida positiva. No pedimos nada especial de las dos filas insertadas $i,j$. Condicionamos en que no haya marcas ordinarias en $(s,t)$ y que en las dos variables primeras de interés, futuro desde $s$ y pasado desde $t$, la antigüedad transformada de la primera marca ordinaria supere la de la marca nueva y el color ordinario sea inferior a $\lambda$. El evento tiene probabilidad positiva. En efecto se pueden vaciar todos los intervalos de antigüedad hasta uno y pedir el color en los siguientes. Dado ese vacío y las condiciones sobre las marcas elegidas, las etiquetas de las dos listas puras siguen siendo uniformes independientes dentro de cada lista y entre las dos, por separación en tiempos anteriores a $s$ y posteriores a $t$ y porque las filas de Poisson tienen tasas idénticas.

La inserción en $t$ al evaluar $p_i(s)$ sólo cambia en la contribución pura futura su primera etiqueta, reemplazada por $j$. Tanto antes como después la rama activa usa el promedio $U$. La diferencia es por tanto el cambio de $\mathbf1_{\{U=i\}}$ al reemplazar esa etiqueta. Análogamente al evaluar $p_j(t)$ con la inserción en $s$, se cambia en el promedio de la lista pasada la primera etiqueta por $i$. Las dos diferencias son independientes bajo las condiciones anteriores. La primera puede valer uno, pidiendo que el nuevo promedio sea $i$ y que la etiqueta sustituida difiera de $j$. La segunda puede valer cero, por ejemplo si la etiqueta sustituida ya era $i$. La elección de las demás etiquetas se permite porque $m\ge2$. Se viola (CambiarMarca) en dos puntos con probabilidad positiva.


## 3. Para OSBD la primera diferencia media tiene un signo y una magnitud locales

**Resultado bajo (CU).** Volvemos a los auténticos $p_i,K_l,c_j$ de [objetivo.md](objetivo.md) §36. Hay constantes $s_0,c>0$ locales en la pendiente tales que para todo período suficientemente grande y toda masa entera de ese compacto,
$$
  K_2(i+1,i;s)\le -c/P\qquad(0<s\le s_0),\qquad
                            c_1\ge c^2s_0/P .
\tag{ReversaLocal}
$$
Así el hueco de grados positivos del §2 es imposible para OSBD. El resultado no acota la masa de los grados más altos.

### 3.1. Dos vecinos activos con probabilidad uniforme

Escribimos $b_i=\max(a_i,a_{i+1})$ con $a$ reflejado, independiente del perfil directo $h$, y $M=\max_i(h_i+b_i)$. Afirmamos que
$$
        \mathbb P\{\text{algún } i:\ h_i+a_{i+1}=M\}\ge c_* >0.
\tag{VecinoCruzado}
$$

Primero precisamos el control local necesario en un ganador. Se tiene
$$
 \mathbb E\sum_i p_i\mathbf1_{\{|a_i-a_{i+1}|>L\}}
                                    \le C e^{-c'L}.
\tag{GradienteUno}
$$
En efecto la fórmula
$$
 p_i=\left[1+\max(h_i,h_{i-1})+\max(a_i,a_{i+1})-M\right]^+
$$
y la escritura de $M$ con parejas $(h_i,a_i)$ y $(h_i,a_{i+1})$ son invariantes al intercambiar $h,a$ y cambiar el signo de los índices. Basta controlar el gradiente del directo en la fila de ensayo. Para ello se usa (RaroUno) de [afinidad.md](afinidad.md) §7.2 y la descomposición de [multilineas.md](multilineas.md) §§10.1–10.2 empleada en (CorrienteTres). Damos los alcances para el nuevo peso $p_i$.

Para $L\ge b_*P$ se usa directamente (ExpN), integrando antes en la máscara para poner $u_i\le V$. El factor $P$ se absorbe en la exponencial. Para $L<b_*P$ grande se absorbe del mismo modo el fallo inicial del encaje con probabilidad $C\exp(-c\max(L,\sqrt P))$. El resto se cubre por un evento de relojes de duración $L$ y probabilidad $\le Ce^{-cL}$, y los eventos de relojes de los enlaces a duraciones comparables a $s_j=L_*^j L$, de probabilidad $\le C(1+s_j)^2 e^{-c2^j L}$ con $L_*>1$ fijo. Cada prueba sólo requiere los relojes del tramo y los auxiliares de las rectas de comparación. Se usa (RaroUno) para cada una, con el supremo de probabilidad indicado y con el tramo correspondiente. Los traslados de las pruebas se hacen mirando la ventana previa abierta al final, lo que da previsibilidad. Los factores polinómicos en $s_j,2^j L$ se absorben al sumar las exponenciales. Esto prueba (GradienteUno), aumentando la constante para $L$ acotado.

Elegimos en el instante inicial un ganador $I$ por una regla medible. Entonces $p_I\ge1$. Por (GradienteUno) fijamos $L$ entero grande de modo que salvo probabilidad $1/8$ se tenga $|a_I-a_{I+1}|\le L$. También
$$
            h_{I+1}-h_I\le b_I-b_{I+1}\le L
$$
en ese evento. Evolucionamos $h,a$ independientemente en sus orientaciones respectivas durante una duración $\delta>0$ pequeña fija, usando dos familias nuevas de relojes. La esperanza de la subida del máximo es $2\delta V$, por estacionariedad de las diferencias y los incrementos medios de altura de cada orientación. La subida es entera y no negativa. Podemos pedir que sea cero y que no suenen las filas $I,I+1$ en ninguno de los dos procesos, con costo de fallo a lo sumo $2\delta V+4\delta$. Elegimos $\delta$ para que el éxito conjunto con el control de los gradientes tenga probabilidad al menos $1/2$.

En lugar de los dos vacíos en la fila directa $I$ y la reflejada $I+1$ pedimos ahora exactamente $L+1$ marcas de cada una, dejando vacías las otras dos y conservando el éxito de la prueba con esas marcas **suprimidas**. Condicionados los perfiles iniciales, $I$ está fijo y los tramos de los relojes se muestrean independientemente. La probabilidad se multiplica por $\delta^{2L+2}/((L+1)!)^2$. No se modifican otras alturas porque en las dos orientaciones la fila siguiente está vacía. Al final, con primas en las alturas finales, se tiene $h'_I\ge h'_{I+1}$ y $a'_{I+1}\ge a'_I$. El valor $h'_I+a'_{I+1}$ domina a $M$ y a los otros dos candidatos afectados $h'_I+a'_I,h'_{I+1}+a'_{I+1}$. Los demás quedaron acotados por $M$ en el ensayo con supresión. Por estacionariedad se obtiene (VecinoCruzado).

### 3.2. El orden inverso de las dos marcas

Partimos de $h,a$ independientes y de una losa ordinaria de longitud $s$ independiente de ambos. Para las inserciones inicial en $i+1$ y final en $i$, denotamos la segunda diferencia por $Z_{i+1,i}$ como en [nucleo_intervalos.md](nucleo_intervalos.md) §1. La subida del máximo desde $M$ al propagar el directo durante la losa sin inserciones tiene esperanza $sV$, es entera y no negativa. En el éxito de (VecinoCruzado) elegimos una de sus filas $I$ antes de la losa. Salvo costo $sV+2s$, podemos pedir a la vez que el máximo no suba y que no suenen $I,I+1$ en la losa. La inserción inicial en $I+1$ da entonces al menos una unidad, pues se puede usar $h_I$ y terminar en $I+1$ con prima $\ge a_{I+1}$. La final en $I$ también, quedándose en $I$ con prima $\ge a_{I+1}$.

Sin un camino capaz de cobrar las dos inserciones, el premio con ambas es el mayor de los dos premios individuales, por monotonía y porque todo camino usa a lo sumo una. Por tanto $Z_{I+1,I}\le-1$ en ese caso. Para usar ambas se necesitan al menos $P-2$ avances en la losa desde $I+1$. El costo para cada fila fija de esa posibilidad está acotado por $\mathbb P\{\operatorname{Pois}(s)\ge P-2\}$, por la cadena de avances más rápidos. Se puede excluir simultáneamente para las $P$ filas. Además, incluso sin las condiciones de éxito,
$$
 Z_{i+1,i}^+\le (1+(h_i-h_{i+1})^+)
               \mathbf1_{\{\text{existe la cadena desde }i+1\}}.
$$
En efecto la primera inserción no puede alterar ninguna recompensa final en más que su incremento de altura local, por la contracción en norma uniforme. El indicador es independiente de $h$ y la esperanza del factor es $V$.

En consecuencia
$$
 \sum_i\mathbb E Z_{i+1,i}
 \le -c_*+s(V+2)+(1+V)P\,\mathbb P\{\operatorname{Pois}(s)\ge P-2\}.
$$
Tomamos $s_0$ pequeño fijo y $P$ suficientemente grande para que el mayorante sea $\le-c_*/2$. La conmutación de inserciones de §36 identifica cada media con $K_2(i+1,i;s)$ y son todas iguales por rotación. Al integrar los cuadrados en $s\le s_0$ y sumar en $i$ se obtiene (ReversaLocal).

