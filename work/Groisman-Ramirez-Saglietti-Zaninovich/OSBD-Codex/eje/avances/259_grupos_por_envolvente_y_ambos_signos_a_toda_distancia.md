# Grupos de visitas por envolvente y los dos signos a toda distancia

**14 de diciembre de 2026. Objetivo A.** Damos una expansión finita de la pérdida de la raíz completa, con una elección de grupos que elimina la enumeración exponencial de subconjuntos. La separación por sí sola no produce un corte de la expansión.

## 1. Diferencias de cualquier orden

En $m$ filas de Poisson independientes de tasa uno durante un intervalo determinista de longitud $V$, la palabra se lee en el orden de las marcas, con letras en $[m]=\{1,\ldots,m\}$. Sea $L_T$ la longitud máxima de una subsucesión débilmente creciente que contiene al menos una copia de cada letra de $T$, con $L_T=-\infty$ si no existe, y $L_\varnothing=L$. Definimos
$$
      D_T=L-\max(L_T,0),\qquad
      u(T)=\sum_{A\subseteq T}(-1)^{|T|-|A|}D_A .
$$
Usamos piso cero **en cada máximo por separado**, para que $D_{[m]}=L-K_m^0$ incluso en inviabilidad. En el suceso de viabilidad completa son las pérdidas de [117, §1]. La ausencia de viabilidad completa, que se mide aparte en §4, no afecta las identidades algebraicas. $D_\varnothing=u(\varnothing)=0$. En la ley de cada palabra, por inversión de la suma finita,
$$
                      D_U=\sum_{T\subseteq U}u(T).
$$
Para $1\le i<j\le m$, $S=(i,j)\cap\mathbb Z$ y $\delta$ definida por la segunda línea de [117, (1)] con nuestros $D$, obtenemos
$$
 \boxed{\displaystyle
       \sum_{\min T=i,\ \max T=j}u(T)
       = D_{[i,j]}-D_{[i,j-1]}-D_{[i+1,j]}+D_S
       =-\delta(i,j\mid S).}                                      \tag{1}
$$
En efecto la diferencia de cuatro términos retiene precisamente los subconjuntos del intervalo que tocan ambos extremos. Cada grupo se clasifica por el intervalo mínimo que lo contiene, que llamamos su envolvente. La contribución de los grupos de un solo elemento es $D_{\{i\}}=c_i$. La de las envolventes de dos filas es $-Z_i$, donde $Z_i=c_i+c_{i+1}-D_{\{i,i+1\}}$ se evalúa con los pisos de esta nota. Coincide con [142] en viabilidad completa. Para la palabra $2\,1$ de dos filas da $Z_1=-1$ mientras la anulación conjunta daría cero. A distancia mayor se han sumado **todos** los tamaños sobre esas puntas, incluida la pareja desnuda. Así la fórmula de [142, (2)] vale para la raíz con la nueva convención. Las exigencias intermedias en (1) no se pueden olvidar al evaluar una pareja lejana.

## 2. Criterios de anulación

Aquí trabajamos con viabilidad completa. Se siguen, entre otros, los criterios siguientes.

- Si para una letra $i\in T$ y cada $A\subseteq T\setminus\{i\}$ algún óptimo para $A$ ya cobra $i$, entonces $u(T)=0$. Se anula cada diferencia de añadir $i$.
- Si una marca de una fila $p$ estrictamente intermedia entre las puntas de $T$ puede cobrarse por un óptimo para cada $A\subseteq T$, siempre la **misma marca**, entonces $u(T)=0$. En efecto se descompone el máximo en dos máximos independientes como optimizaciones, antes y después de la marca, más uno. El primero se restringe a filas $\le p$ y el segundo a filas $\ge p$. Los requisitos en $p$ quedan satisfechos por la marca. La diferencia mixta que usa una fila a cada lado se anula. No se supone independencia de los relojes a los dos lados de un corte elegido.
- Para anular el grupo completo (1) alcanza una verificación más débil. Si algún óptimo de $S$ y alguno de $S\cup\{i,j\}$ se encuentran en una marca de fila intermedia, y también se encuentran en una marca intermedia sendos óptimos de $S\cup\{i\}$ y $S\cup\{j\}$, entonces (1) vale cero. Las dos intersecciones pueden ser distintas. Intercambiando las colas en la primera se obtiene $\delta\le0$ y con la segunda $\delta\ge0$ como en [117, §1].

Estos criterios sólo usan optimalidad para los conjuntos indicados. En particular la presencia de una marca en una geodésica libre elegida no fuerza el segundo criterio.

## 3. Contraejemplos extensibles

Las palabras siguientes tienen probabilidad estrictamente positiva a todo volumen finito y duración $V>0$ en su número de filas. No se infiere de ello un tamaño asintótico de sus probabilidades.

**Todos los tamaños sin decaimiento en una palabra.** Sea $T_0=\{2,\ldots,m\}$, $m\ge3$, y tómese la palabra
$$
                         1\,2\cdots m\,1^a,\qquad a>m.
$$
El óptimo libre tiene longitud $a+1$. Todo subconjunto no vacío de $T_0$ obliga a descartar las últimas $a$ copias de $1$ y deja longitud $m$. En consecuencia para cada $\varnothing\ne T\subseteq T_0$,
$$
                    u(T)=(-1)^{|T|+1}(a+1-m).
$$
Hay $2^{m-1}-1$ términos con el mismo valor absoluto. Las parejas a distancia arbitraria pueden tener interacción sin exigencias intermedias. Para las envolventes con interior no vacío y extremos en $T_0$ la suma (1) se anula exactamente en este ejemplo.

**Los dos signos aun con todas las exigencias del medio.** Sea $d\ge1$, $i=1$, $j=d+2$, $p=j+1$ y $U$ la palabra ascendente $2\,3\cdots(d+1)$, con conjunto de letras $S$. Para $a\ge3$ entero se tiene
$$
\begin{array}{c|cccc|c}
 \text{palabra}&L_S&L_{S\cup\{i\}}&L_{S\cup\{j\}}&
          L_{S\cup\{i,j\}}&\delta(i,j\mid S)\\ \hline
 U\, i\, p^a\, U\,j\,p &d+a+1&d+3&d+3&d+3&a-2\\
 U\,j\,p\,i\,U\,p^a\,j\,p &d+a+3&d+a+2&d+a+3&d+3&1-a
\end{array}                                                        \tag{2}
$$
En la primera palabra, tomar del bloque $p^a$ impide cobrar $j$ y obliga, para visitar $S$, a tomar la primera $U$ y omitir $i$. Sin ese bloque las dos copias de $U$ juntas permiten a lo sumo $d+1$ cobros crecientes, pues sólo se puede repetir la fila del corte. Si se cobra $i$ sólo queda la segunda copia y se puede completar con $j,p$. En la segunda palabra, tomar el primer $j$ o el primer $p$ obliga a usar la primera $U$ para $S$ y excluye $i$ y la segunda $U$. Se llega al máximo sumando ambos símbolos y los otros $a+1$ símbolos $p$. Sin esas dos primeras letras $j,p$ se usan a lo sumo $d+1$ marcas hasta la segunda $U$ inclusive. Después se pueden sumar $a+1$ si se omite el requisito de $j$, y dos si se exige el último $j$. Se alcanzan las cuatro entradas de cada fila. Así tampoco se puede atribuir a la envolvente un signo por la distancia. Para las puntas vecinas $i=1,j=2$ en tres filas, las palabras $3\,3\,3\,1\,2\,3$ y $2\,2\,2\,1\,2\,1\,1\,1\,3$ tienen los cuatro valores $(4,3,3,3)$ y $(5,5,5,3)$ respectivamente. En la primera, pedir cualquier punta excluye las tres letras iniciales. En la segunda, pedir ambas obliga a la cadena $1\,2\,3$. Los signos se realizan también a distancia uno, como observa [la revisión](revision_259.md).

## 4. Suma en la caja y redondeo de inviabilidad

Sea $X$ el conteo total, Poisson de media $\mu=mV$. Condicionado a $X=x$, las $x$ letras son independientes uniformes en $[m]$. En toda palabra
$$
        0\le D_A\le x,\qquad
        \sum_{T\subseteq[m]}|u(T)|\le 3^m x,\qquad
        \sum_i c_i+\sum_{i<j}|\delta(i,j\mid(i,j))|\le 2 m^2 x.    \tag{3}
$$
Aquí $(i,j)$ dentro de la condición indica las filas enteras interiores. Se usaron $2^{|T|}$ términos y la cota $2x$ para el valor absoluto de la diferencia de dos sumas de dos pérdidas. Se incluyen así las dos fronteras y no se pasa a una pareja típica en el interior. En particular las sumas finitas admiten esperanza y la suma por número de marcas es absolutamente convergente. Para el último miembro de (3), el error de omitir $X>h$ antes de dividir por $m$, $h$ entero no negativo, es a lo sumo
$$
       2m^2 \mu\,\Pr\{\mathrm{Pois}(\mu)\ge h\}
          \le 2m^2\mu\,\exp(\mu(e-1)-h).                           \tag{4}
$$
Para calcular sólo la suma con signos basta reemplazar $2m^2$ por uno. Se evalúa cada $L_A$ por programación dinámica. Se lleva la mejor longitud para cada última fila $p$, con todas las exigencias hasta $p$ satisfechas, más un estado inicial de longitud cero en $p=0$. Al leer $v$ se conserva lo anterior o se mejora el estado $v$ con uno más el máximo sobre $p\le v$ sin exigencias en $(p,v)$. Al terminar se exige que no falte ninguna letra requerida mayor que la última fila. Esto enumera los predecesores exactos de cada subsucesión admisible. Para (1) y los términos individuales bastan los intervalos, el vacío y la suma sobre posiciones.

En $V=m\lambda$, $\lambda\ge4$, la falta de viabilidad completa tiene probabilidad a lo sumo $2^m e^{-m\lambda/2}$ por [56, §2] y el momento de parámetro $1/2$ del primer tiempo de visitas. Si en ese fallo se anulan a la vez todas las pérdidas como en [142], la suma de los cambios absolutos en las envolventes, incluidos los términos individuales, tiene media a lo sumo
$$
                2m^2(\mu+\sqrt\mu)\,2^{m/2}e^{-m\lambda/4}.
$$
Basta (3) y Cauchy–Schwarz. Para todos los subconjuntos sin agrupar se cambia el factor $2m^2$ por $3^m$. Ambos errores son menores que toda potencia de $\lambda^{-1}$ uniformemente en $m\ge1$ cuando $\lambda\to\infty$. No se requiere esa modificación para la identidad exacta. Las desigualdades de este apartado no justifican una suma infinita de los valores absolutos por tamaño al hacer crecer la raíz. El límite de volumen requiere mantener las cancelaciones.
