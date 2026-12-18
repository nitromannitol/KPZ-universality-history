# Grados bajos de la respuesta de una marca y del pasado espacial

**Resultado parcial bajo (CU).** Usamos la ley ordinaria de gradientes estacionarios en la recta con pendiente $r$ en un compacto interior ampliable. Las constantes son localmente uniformes. Para los promedios espaciales $F_{n,l}$ y las masas de Poisson $V_k(n,l;S)$ de [objetivo.md](objetivo.md) §34 se tiene
$$
 \boxed{\displaystyle
 \sum_{k=1}^m V_k(n,l;S)
 \ \le\ \frac{S}{l}\big[C_K m\log(2+S)\big]^{C_K m}}
 \qquad (n,l,m\ge1,\ S\ge1).
 \tag{GradosCortos}
$$
Así para cualquier $\epsilon>0$ y $S$ suficientemente grande, la suma hasta $m=\lfloor c_{K,\epsilon}\log S/\log\log S\rfloor$ cuesta a lo sumo $S^{1+\epsilon}/l$. En una sucesión de fallo de potencia, esta parte del espectro de la losa de (GradosFallo) es despreciable cuando $l$ es proporcional a $n$. La demostración combina tres hechos.

1. La respuesta total de una inserción tiene primera norma acotada. Para los promedios, se puede recuperar el factor $1/l$ agrupando los destinos en intervalos disjuntos con signos arbitrarios.
2. Para una perturbación por puntos fijos adicionales en el pasado de la inserción, el cambio de ley en las funciones del orden de los relojes se controla por los conteos en componentes de filas contiguas. En general esa perturbación produce una ley singular en el espacio de tiempos.
3. Los momentos altos de una integral múltiple de Poisson se acotan usando las segundas normas del núcleo con algunas variables fijas. Se estiman todas a la vez, tratando las variables fijadas como perturbaciones adicionales.

## 1. Una inserción y perturbaciones del pasado

Pongamos una marca adicional en $(0,0)$ y observemos las alturas a tiempo $s\in[0,S]$. Para cada $z\in\mathbb Z$, sea $U_z(s)$ su aumento en la fila $z$, usando la misma altura de entrada para las dos evoluciones justo antes de la marca. Definamos
$$
    Y=\sum_z U_z(s),\qquad Y_b=\sum_z b_z U_z(s),\qquad |b_z|\le1
$$
para cualquier sucesión real determinista. Tenemos
$$
    |Y_b|\le Y,\qquad
    \mathbb E Y=v(r),\qquad
    \|Y\|_4\le C_K(1+S).
 \tag{NormasRespuesta}
$$
La primera relación es por monotonía. La segunda es (FlujoInsercion) de [flujo_insercion.md](flujo_insercion.md), por conservación de la suma de respuestas medias. Para la tercera, por contracción del máximo, cada respuesta es a lo sumo $1+\eta_0^+$ con el gradiente de la entrada a tiempo cero. El número de destinos afectados se acota por uno más el número de avances sucesivos que admite el cono hacia delante en los relojes posteriores, de ley $\operatorname{Pois}(s)$ e independiente del gradiente. Se usa la cuarta norma local del gradiente, por ejemplo por [F] (EspP) con [G] (Pol).

En adelante $N$ representa los relojes ordinarios. Se usará la expansión de Poisson sólo en
$$
        E=\mathbb Z\times(-\infty,0)
$$
con medida $\mu$ de conteo por Lebesgue, integrando los relojes posteriores. Para un conjunto $Q$ de $a$ puntos deterministas distintos de $E$, escribimos $Y(Q)$, $Y_b(Q)$ para las variables evaluadas en $N+\sum_{x\in Q}\delta_x$, antes de comparar las evoluciones con y sin la inserción en $(0,0)$. Esto se puede hacer simultáneamente para casi todos los tiempos de esos puntos. Basta evolucionar desde el equilibrio anterior a todos ellos y anclar allí. Por Mecke, en las integrales de inserciones se conservan las identidades casi seguras de la versión construida desde el pasado.

### 1.1. El orden de marcas en una celda temporal

Para cada entero $j\ge1$ consideremos el intervalo unitario $(-j,-j+1)$, omitiendo los extremos nulos. Una fila está ocupada en esa celda si tiene al menos una marca. Tomamos las componentes conexas de filas ocupadas para la vecindad por filas consecutivas. Son finitas casi seguramente pues las filas vacías ocurren con probabilidad $e^{-1}$ independientemente en cada fila. Dado el patrón de filas y celdas de $Q$, definimos $Z_Q(N)$ como el número total de marcas ordinarias en la unión, celda por celda, de las componentes de $N$ que contienen alguna de las filas indicadas en esa celda. Ignoramos una fila indicada si está vacía. Se tiene
$$
             \|Z_Q(N)\|_q\le C a q\qquad(q\ge1).
 \tag{ComponentesReloj}
$$
En efecto, para una sola fila designada, dada su ocupación, las longitudes adicionales a derecha e izquierda son geométricas independientes. En cada sitio ocupado el conteo tiene la ley de Poisson unitaria condicionada a ser positiva, independiente entre sitios dados los tamaños de las componentes. La suma tiene momento exponencial a un parámetro absoluto pequeño por la fórmula geométrica. Basta Minkowski en las $a$ designaciones.

Para $a\ge1$ y $d\ge1$ mostramos
$$
           \mathbb E[Y(Q)^d]
              \le \mathbb E[Y^d Z_Q(N)^{2a}].
 \tag{OrdenReloj}
$$
Primero condicionamos en los conteos en todas las filas de las celdas temporales afectadas y en los relojes de las otras celdas. En cada celda afectada usamos ahora las componentes de la configuración **con las inserciones**, determinadas ya por los conteos y el patrón de $Q$. Si $a_j$ puntos se agregan en ella y hay $z_j$ marcas ordinarias en la unión de las componentes que los contienen, se pueden fijar también los tiempos de todas las marcas ordinarias fuera de esa unión. Sólo importa el orden relativo entre las $z_j+a_j$ marcas en esa unión. En efecto hay al menos una fila vacía entre ella y cualquier otra componente, y las actualizaciones en dos filas a distancia mayor que uno conmutan. El estado al final de la celda en una componente se determina por los estados al comienzo, incluida la fila inmediatamente a la izquierda de la componente, y el orden interno. La afirmación vale también para las infinitas filas, al aplicarla a cada componente finita. Como se realizan todas estas operaciones antes del tiempo cero, basta conocer los estados en los extremos de las celdas.

Etiquetando las marcas ordinarias, su orden relativo es una permutación uniforme, independiente de sus tiempos ordenados. A tiempos fijos de las $a_j$ inserciones, dado ese orden relativo puede haber una distribución arbitraria de los lugares que ocupan las inserciones. Al sortear en cambio las $a_j$ coordenadas temporales como uniformes independientes en la celda, toda intercalación etiquetada tiene probabilidad $z_j!/(z_j+a_j)!$. Por tanto el promedio de la variable no negativa $Y(Q)^d$ con los tiempos fijos es a lo sumo su promedio con tiempos sorteados multiplicado dentro de la esperanza por
$$
       \prod_{j:a_j>0}\frac{(z_j+a_j)!}{z_j!}
       \ \le\ \left(\sum_{j:a_j>0}(z_j+a_j)\right)^a.
$$
La suma en el último miembro es exactamente $Z_Q$ en la configuración con las inserciones. Al integrar los nuevos tiempos, la fórmula de Mecke para puntos distintos retira las $a$ inserciones y suma sobre sus posibles elecciones ordenadas en las filas y celdas indicadas de $N$. Todas esas elecciones usan marcas del conjunto contado por $Z_Q(N)$, de modo que hay a lo sumo $Z_Q(N)^a$ de ellas. Esto prueba (OrdenReloj). No se condicionó en el orden de marcas entre componentes distintas.

### 1.2. Costos de integrabilidad

Elijamos un entero par $p_*\asymp\log(2+S)$ con $p_*\ge6$ y escribamos $p_*'=p_*/(p_*-1)$. Se tiene para $a\ge0$
$$
  \|Y_b(Q)\|_{p_*'}\le C_K[C_K(1+a)p_*]^{C_K a},
       \qquad \|Y_b(Q)\|_2\le C_{K,a}(1+S).
 \tag{OrdenNormas}
$$
Basta probarlo para $Y(Q)$. Por interpolación de (NormasRespuesta), $\|Y\|_{1+2/(p_*-1)}\le C_K$. Aplicando (OrdenReloj) con $d=p_*'$ se usa Hölder para elevar este exponente hasta $1+2/(p_*-1)$ en $Y$ y pagar $Z_Q^{2a}$ en norma de orden $p_*+1$. Con (ComponentesReloj) sale la primera cota. Para la segunda basta (OrdenReloj) a $d=2$ y Cauchy–Schwarz con (NormasRespuesta). El caso $a=0$ es directo.


## 2. Normas de una integral múltiple desde sus secciones

Para $j\ge1$ escribimos $I_j(f)$ para la integral múltiple compensada de un núcleo simétrico $f$ en $L^2(E^j,\mu^j)$, normalizada por $\mathbb E I_j(f)^2=j!\|f\|_2^2$. Sea
$$
  B(f)=\max_{0\le i\le j}
  \mathop{\rm ess\,sup}_{x_{i+1},\ldots,x_j}
      \|f(\cdot,x_{i+1},\ldots,x_j)\|_{L^2(E^i,\mu^i)} .
$$
Se incluyen $i=0$ para el supremo esencial absoluto e $i=j$ para la segunda norma completa. Para cada entero par $p_*\ge2$ se cumple
$$
         \|I_j(f)\|_{p_*}\le (jp_*)^j B(f).
 \tag{SeccionesPoisson}
$$
Damos la prueba para no requerir una propiedad de hipercontractividad de la medida de Poisson.

Se comienza por funciones simples en una partición finita de un conjunto de volumen finito, nulas cuando dos argumentos están en la misma celda. Por la definición de la integral se multiplican conteos compensados en celdas distintas. Al calcular el momento de orden $p_*$ se suman integrales correspondientes a particiones de $p_*$ grupos de $j$ posiciones. Cada bloque de la partición tiene tamaño $\ge2$ y contiene a lo sumo una posición de cada grupo. Cada bloque da una variable de integración con ley de intensidad $\mu$, usada como argumento en todos los grupos a los que pertenece. El integrando es el producto de $p_*$ copias de $f$ en esos grupos. En efecto, para un conteo compensado en una celda de volumen $v$, el generador exponencial de momentos es $\exp(v(e^t-1-t))$, y al desarrollar resulta precisamente la suma de particiones sin bloques unitarios con peso $v$ por bloque. Por independencia esto vale celda por celda y la anulación en una celda repetida dentro de un grupo deja sólo las particiones indicadas.

En cada integral acotamos el producto en valor absoluto. Integramos las variables en orden de multiplicidades no decrecientes, aplicando en cada variable de multiplicidad $d$ Hölder de exponente $d$ a los $d$ factores que la contienen. Así cada factor queda reemplazado al final por una norma mixta de $f$, con exponentes $2\le d_1\le\cdots\le d_j$ en el orden desde la integral más interna hasta la más externa. Esta norma es a lo sumo $B(f)$. En efecto, escribamos $b_i$ para la segunda norma sólo en las primeras $i$ variables, con $b_0=|f|$. Por simetría todos los $b_i$ están acotados casi en todas partes por $B(f)$. La norma mixta en las primeras $i\ge1$ variables se acota por
$$
                 B(f)^{1-2/d_i}\, b_i^{2/d_i}.
$$
Para $i=1$ es interpolación entre dos e infinito. De $i$ a $i+1$ se usa $d_{i+1}\ge d_i$ y $b_i\le B(f)$ para reemplazar $d_i$ por $d_{i+1}$ en el mayorante, y luego se integra en la nueva variable. Este cálculo justifica la cota de cada integral por $B(f)^{p_*}$. Hay a lo sumo $(jp_*)^{jp_*}$ particiones y esto da (SeccionesPoisson).

Finalmente se restringe $f$ a potencias de conjuntos de volumen finito crecientes y se aproxima por promedios sobre particiones producto, eliminando las coincidencias de celda. Estos pasos no aumentan $B(f)$ por Jensen y la anulación en las coincidencias. Los promedios convergen en segunda norma en una sucesión refinante que genera los borelianos, y se puede hacer tender a cero el costo de eliminar coincidencias por Jensen y no atomicidad. Se aplica la isometría y Fatou en una subsucesión de convergencia casi segura.

## 3. Control uniforme de los núcleos en el pasado de una inserción

Para una variable $Z$ de segunda norma finita escribimos $f_j(Z)$ para el núcleo de grado $j$ en la proyección sobre $N|_E$, con la convención de [H] §10.2,
$$
 f_0(Z)=\mathbb E Z,\qquad
 f_j(Z)(x_1,\ldots,x_j)=\mathbb E[D_{x_1}\cdots D_{x_j}Z],\qquad
 D_x Z=Z(N+\delta_x)-Z(N).
$$
Así la componente de grado $j\ge1$ es $I_j(f_j(Z))/j!$ y su masa es $\|f_j(Z)\|_2^2/j!$. En particular
$$
              \mathbb E[Z I_j(f_j(Z))]=\|f_j(Z)\|_2^2.
 \tag{ProductoGrado}
$$
Para justificar la identificación, en un producto de $j$ celdas disjuntas de volumen finito la integral del núcleo de diferencias es $\mathbb E[Z\prod_{b=1}^j(N(C_b)-\mu(C_b))]$ por Mecke sucesivo. Todas las inserciones son localmente integrables por Cauchy–Schwarz y los momentos de conteos en volumen finito. Los productos simetrizados de este tipo generan por aproximación el espacio simétrico de grado $j$ y determinan el núcleo casi en todas partes fuera de las diagonales nulas. Esto da la fórmula también con variables auxiliares independientes promediadas.

Fijemos $m\ge1$ y pongamos
$$
 B_m=\sup_{\substack{a+j\le m\\a,j\ge0}}
       \mathop{\rm ess\,sup}_{Q:\,|Q|=a}
                    \|f_j(Y_b(Q))\|_2 ,
$$
con valor absoluto para $j=0$ y el supremo esencial en $\mu^a$. Es finito por (OrdenNormas) y la isometría. Entonces
$$
            B_m\le [C_K m\log(2+S)]^{C_K m}.
 \tag{NucleoRespuesta}
$$
En efecto sea $f=f_j(Y_b(Q))$ con $j\ge1$ y $a+j\le m$. Al fijar $j-i$ argumentos de $f$ se obtiene una suma alternada de $2^{j-i}$ núcleos de grado $i$ para la misma variable $Y_b$ con las inserciones de $Q$ y un subconjunto de esos argumentos. Esto es válido casi en todos los argumentos fijos por Fubini y la fórmula con diferencias. Por tanto $B(f)\le 2^j B_m$ para casi todo $Q$. De (ProductoGrado), Hölder, (SeccionesPoisson) y (OrdenNormas) sale
$$
 \|f\|_2^2
 \le C_K[C_K(1+a)p_*]^{C_K a}
                     (2jp_*)^j B_m .
$$
Para $j=0$ se acota uno de los factores por (OrdenNormas) y el otro por $B_m$. Tomando el supremo resulta un mayorante de $B_m^2$ que sólo contiene una potencia de $B_m$ a la derecha. Dividiendo si $B_m>0$ se prueba (NucleoRespuesta), uniformemente en $s\in[0,S]$ y en todos los coeficientes deterministas con $|b_z|\le1$.


## 4. Extraer la longitud del promedio espacial

Para $b\in\mathbb Z$ escribamos ahora $Y_{[b,b+l)}=\sum_{z=b}^{b+l-1}U_z(s)$, y usemos siempre los núcleos de §3 en el pasado de la marca. Para $0\le j\le m$ vale
$$
  \sum_{b\in\mathbb Z}\|f_j(Y_{[b,b+l)})\|_2^2
       \le l [C_K m\log(2+S)]^{C_K m}.
 \tag{PromedioGrado}
$$
En una clase residual de $b$ módulo $l$ los intervalos son disjuntos. Sobre cualquier conjunto finito de esa clase ponemos signos independientes simétricos, uno por intervalo. Para cada elección de signos la suma con esos signos de las variables correspondientes es un $Y_b$ de §1 con coeficientes de módulo a lo sumo uno. Por linealidad, al promediar el cuadrado de la segunda norma de su núcleo se obtiene la suma de los cuadrados de las normas de los núcleos de cada intervalo. Basta aplicar (NucleoRespuesta), agotar cada clase y sumar en las $l$ clases, cambiando la constante.

Para explicitar el paso a los grados del pasado, recordemos
$$
      F_{n,l}=\frac1l\sum_{i=0}^{l-1}
        (h_i(0)-h_{i+n}(0)-rn).
$$
Se consideran todos los relojes de la losa $(-S,0]$ y se integra el pasado anterior. En la fórmula con $k$ diferencias para el núcleo de $F_{n,l}$, fijemos como punto de tiempo más reciente $(i,-s)$ con $0<s<S$. Por simetría y el factor $1/k!$ se obtiene
$$
 V_k(n,l;S)
 =\frac1{(k-1)!}
   \int_0^S\sum_{i\in\mathbb Z}
   \left\|f_{k-1}^{(-S,-s)}
         \big(D_{(i,-s)}F_{n,l}\big)\right\|_2^2\,ds .
 \tag{UltimoGrado}
$$
Aquí el núcleo se toma sólo en las filas y tiempos indicados por la losa $(-S,-s)$ con todas las filas, integrando los demás relojes. Es la restricción del correspondiente núcleo sobre todo el pasado hasta $-s$. Las integrabilidades locales para usar las diferencias salen como en §3 y, con el último punto fijado, (NormasRespuesta) da segunda norma finita.

Tras trasladar el espacio y el tiempo para colocar esa inserción en $(0,0)$, la respuesta se escribe
$$
       \frac{1}{l}\big(Y_{[-i,-i+l)}-Y_{[n-i,n-i+l)}\big).
$$
La diferencia de alturas elimina cualquier constante de anclaje. La traslación preserva el producto de medidas de intensidad y la ley ordinaria. Aplicamos la desigualdad del cuadrado de una diferencia y (PromedioGrado) con $j=k-1$ a cada una de las dos familias de intervalos. Resulta
$$
 V_k(n,l;S)
       \le \frac{4S}{l(k-1)!}
             [C_K m\log(2+S)]^{C_K m}
                 \qquad(1\le k\le m).
$$
La suma da (GradosCortos) ajustando $C_K$.

## 5. Restricción a una sucesión de fallo

Bajo las hipótesis de fallo de [objetivo.md](objetivo.md) §§34.3–4, $2<p\le3$, usamos la losa de duración $S=s\asymp t$, con $t=o(H^p)$, $n\asymp\sqrt{tH}$ y $l$ proporcional a $n$ con la constante fija suficientemente pequeña de (LosaPasado). La estimación (GradosCortos) con $\epsilon=1/6$ y $c_K>0$ suficientemente pequeño da
$$
       \sum_{1\le k\le c_K\log t/\log\log t}
                V_k(n,l;s)
       \le C_K\,t^{7/6}/\sqrt{tH}
       = o(H^2).
$$
En efecto el mayorante es $O(H^{3/2})$ incluso usando sólo $t\le H^3$. Por (GradosFallo) queda, para algún $C_*$ fijo,
$$
 \boxed{\displaystyle
   \sum_{c_K\log t/\log\log t< k\le C_* t/H^2}
       V_k(n,l;s)\ \ge\ c H^2 .}
 \tag{VentanaGrados}
$$
Se ha excluido una cantidad creciente de grados bajos como origen del exceso de varianza. El extremo superior puede crecer como una potencia, pues sólo se dispone a priori de la potencia inicial de [G]. El argumento de §3 cobra un factor que crece exponencialmente en el número de inserciones, con base dependiente del grado y de la duración. Esto no da (AcumularGrados) ni (RelojComun) de §34, y no mejora todavía el exponente de distancia de la primera discrepancia.


## 6. Perturbar los relojes posteriores y promediar el perfil anterior

La variable $Y_s$ de [objetivo.md](objetivo.md) §35 es $\mathbb E[Y\mid N|_{\mathbb Z\times(0,s]}]$ con nuestra notación. Para las proyecciones $\mathcal P_j$ en esos relojes,
$$
     \boxed{\displaystyle
     \sum_{j=0}^{m-1}\|\mathcal P_jY_s\|_2^2
       \le [C_K m\log(2+s)]^{C_K m}}
       \qquad(m\ge1,\ s\ge0).
 \tag{GradosInversos}
$$
Para $s<1$ basta la segunda norma por (NormasRespuesta). Para $s\ge1$ cambiamos $E$ por $\mathbb Z\times(0,s]$ y usamos $S=s$. Dividimos $(0,s]$ en $\lfloor s\rfloor$ intervalos iguales de longitudes en $[1,2]$. Las componentes de filas de §1.1 tienen los mismos controles uniformes por la probabilidad de vacío al menos $e^{-2}$ y los momentos exponenciales uniformes de los conteos positivos. Para cada una de las dos evoluciones, con y sin la marca en cero, alcanza conocer el orden de los relojes en cada componente y los estados en los extremos de las celdas temporales. En (OrdenReloj), los factores de normalización por las longitudes de los intervalos al sortear los tiempos son a lo sumo uno. Así §§1–3 se aplican sin más cambios, ahora con $b_z=1$ en todos los destinos. La isometría para cada $j<m$ y (NucleoRespuesta) prueban (GradosInversos).

En particular en (GradosRespuesta) de la nota principal se pueden retirar del minorante los grados $j\le c_K\log t/\log\log t$, reduciendo la constante del minorante si hace falta. Se usa como en §5 la cota $O_K(t^{1/6})$ frente a $H^{5/2}/\sqrt t\ge H$. Esto no establece la independencia del tiempo pedida en (RespuestaGrados), ni siquiera para dos grados.

## 7. Una obstrucción al método por orden y primera norma

Este ejemplo auxiliar muestra que el rango de orden $\log s/\log\log s$ puede ser crítico si sólo se usan el control por primera norma, cotas polinómicas de momentos y la dependencia del orden en celdas unitarias de §§1–3. El ejemplo no es una respuesta de OSBD ni refuta (RespuestaGrados).

Fijemos $0<d<1$ y $s$ entero que tiende a infinito. Sea $C$ el conteo del reloj cero en $(0,1]$ y
$$
         k=\left\lfloor d\,\frac{\log s}{\log\log s}\right\rfloor,\qquad
         Z_s=\mathbf1_{\{C=k\}}/\mathbb P(C=k) .
$$
Para $k\ge1$, $\mathbb E Z_s=1$, $\mathbb E Z_s^2=e\,k!=s^{d+o(1)}$ y $\|Z_s\|_\infty=s^{d+o(1)}$. Se usa $\log(k!)=k\log k+O(k)$ por comparación con la integral. La dependencia es sólo de un conteo, por lo que la prueba de (OrdenReloj) en las celdas de §6 se aplica a $Z_s$. Sin embargo,
$$
   \sum_{j\le 2(k+1)}\|\mathcal P_j Z_s\|_2^2
               \ge \tfrac12 \mathbb E Z_s^2 .
 \tag{ObstruccionGrados}
$$
En efecto el costo integrado de la diferencia por una inserción es
$$
  \int\mathbb E(D_xZ_s)^2\,d\mu(x)
      =\frac{\mathbb P(C=k)+\mathbb P(C=k-1)}
                   {\mathbb P(C=k)^2}
      =(k+1)\mathbb E Z_s^2 .
$$
Es la suma de las masas por grado multiplicadas por el grado, por la identidad de (CostosGrados) aplicada a $Z_s$, o directamente por la fórmula de núcleos de §3 en $D_xZ_s$. Basta entonces Markov en los grados. También se puede reemplazar $\{C=k\}$ por $\{C\ge k\}$ para tener una prueba creciente, pues el costo dividido por la segunda norma al cuadrado se vuelve $\mathbb P(C=k-1)/\mathbb P(C\ge k)\le k$. Para superar sustancialmente el rango de §6 será necesario usar alguna restricción adicional sobre la respuesta de OSBD.

