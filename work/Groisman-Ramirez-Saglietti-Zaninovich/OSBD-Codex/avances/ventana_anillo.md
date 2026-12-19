# Restricción a una mitad y acoplamiento de los dos anillos

**Resultado parcial sin (CU).** La diferencia de velocidades admite un balance bajo una ley estacionaria con relojes comunes en una mitad móvil. Un salto positivo del observable comparado requiere que la mitad elegida sea la única que minimiza cierto máximo y que, en sus dos extremos exteriores, sobre margen para efectuar dos actualizaciones distintas. El costo exacto de estos márgenes se da en (Borde). No está acotado a la escala crítica.

## 1. Dos perfiles directos y una elección predecible

Sean $N\ge2$, $r\in\mathbb R$, $Nr\in\mathbb Z$. Usamos dos perfiles enteros **directos** $h,q$ con torsiones respectivas $-2Nr,-Nr$ y períodos $2N,N$. Las etiquetas de sitio viven en $\mathbb Z/(2N\mathbb Z)$, con el levantamiento habitual de las alturas. Definimos
$$
D_j=h_j-q_j,\qquad x_j=q_{j-1}-q_j,\qquad y_j=h_{j-1}-h_j.
$$
El campo $D$ tiene período $2N$. Para $I_i=\{i,\ldots,i+N-1\}$ escribimos
$$
M_i=\max_{j\in I_i}D_j,\qquad F=\min_i M_i .
$$
Las variables $M_i-F$ y $F-D_0$ dependen sólo de los gradientes.

En el perfil largo usamos $2N$ relojes de Poisson independientes de tasa uno. Antes de cada marca elegimos una ventana $I_s$ minimizante con los gradientes previos. Por ejemplo, fijamos un orden de desempate y usamos el primer mínimo. Si suena $i\in I_s$, también actualizamos $q$ en su residuo módulo $N$. Si suena $i\notin I_s$ dejamos $q$ fijo. La regla no elige la ventana tras conocer el sitio que suena. En cada estado previo hay exactamente un representante seleccionado por residuo. Condicionalmente en el pasado, el próximo sitio del anillo largo es uniforme, independiente del intervalo exponencial de tasa $2N$ hasta la marca. El siguiente símbolo en el anillo corto tiene por tanto probabilidad $1/(2N)$ para cada residuo y $1/2$ para el símbolo vacío. Esas probabilidades no dependen del pasado. Iterando se obtienen relojes de Poisson independientes de tasa uno dentro del anillo corto, también independientes de los perfiles iniciales.

Hay una ley estacionaria conjunta en gradientes con las marginales estacionarias enteras de [multilineas.md](multilineas.md) §1 y [objetivo.md](objetivo.md) §3.2. Para verlo, se parte de dichas marginales, por ejemplo independientes. Se conservan en todo tiempo y los promedios temporales están ajustados por las dos marginales. El espacio conjunto es numerable y discreto, así que una subsucesión converge en variación total y la ley límite es estacionaria por la propiedad de semigrupo. Se puede hacer la selección equivariante, eligiendo al azar uniformemente entre los mínimos **con independencia del próximo sitio**, para conservar la invariancia cíclica conjunta. Esto equivale a usar una moneda independiente al comienzo de cada intervalo entre marcas.

Todos los balances que siguen usan la ley ordinaria en un instante fijo. La tasa total de marcas es constante. En particular no se condiciona en que la marca elegida cambie $F$.

## 2. Qué puede hacer una sola marca

Usamos $z^-=\max(-z,0)$ y $f(z)=1+z^+$. Con $F'_i$ denotamos el resultado de insertar una marca en el sitio $i$ según la regla de §1, con la selección efectuada. Se cumple la identidad puntual
$$
\boxed{\displaystyle
(F'_i-F)^+=U_i,\qquad
U_i=\left[\min\big\{D_{i-1}-x_i^-,\,D_{i+N}-f(x_i)\big\}-M_i\right]^+.}
\tag{Borde}
$$
En particular el lado derecho no depende del desempate.

**Prueba.** Si la marca no se sincroniza, deja intacta la ventana elegida y por tanto $F'_i\le F$. Si se sincroniza, en los dos representantes del residuo tenemos
$$
D'_i=\max\{D_i-x_i^+,D_{i-1}-x_i^-\},\qquad
D'_{i+N}=D_{i+N}-f(x_i).
$$
Los demás valores quedan fijos. En cualquier ventana que minimizaba y que no contiene $i$, la única variación posible es una disminución en $i+N$. Si una ventana minimizante contiene $i$ e $i-1$, entonces $D'_i\le F$ y dicha ventana sigue teniendo máximo a lo sumo $F$. Para que $F$ suba, toda ventana minimizante debe entonces contener $i$ sin contener $i-1$. La única posible es $I_i$.

Si $I_i$ es la única minimizante, la marca en $i$ se sincroniza necesariamente. Toda ventana de largo $N$ contiene exactamente uno de los dos sitios $i,i+N$. La ventana $I_i$ tiene los restantes $N-1$ valores a lo sumo $F$, y $I_{i+1}$ tiene los mismos $N-1$ valores. De ahí que la parte positiva del cambio sea exactamente $[\min(D'_i,D'_{i+N})-F]^+$, lo que da (Borde) al sustituir $F=M_i$.

Falta descartar que el lado derecho sea positivo sin esa unicidad. Si $U_i>0$, ambos valores $D_{i-1}$ y $D_{i+N}$ superan $M_i$. Toda ventana distinta de $I_i$ contiene al menos uno de esos dos sitios. En efecto el complemento de los dos sitios consta de $I_i$ y un intervalo de largo $N-2$. Así $I_i$ es la única minimizante y la fórmula queda demostrada en todos los casos.

**Consecuencias locales.** A lo sumo un $U_i$ puede ser positivo. En esa posición, por $M_i\ge D_i,D_{i+N-1}$,
$$
U_i\le
\big[\min\{y_i-x_i^+,\, -1-y_{i+N}-x_i^-\}\big]^+ .
\tag{Signos}
$$
En particular hacen falta $y_i\ge1$ e $y_{i+N}\le-2$. En términos de $u_j=h_j+rj$, $d_j=u_j-u_{j+N}=D_j-D_{j+N}$, un salto de tamaño al menos $a>0$ exige
$$
d_{i-1}\ge a+x_i^- ,\qquad -d_i\ge a+f(x_i).
$$
Estas restricciones siguen de (Borde) usando de nuevo los extremos interiores de la ventana.

## 3. Criterio por marcas en una costura

Por estacionariedad de la variable integrable $F-D_0$, la media del incremento de $F$ por unidad de tiempo es $v_{2N}(r)-v_N(r)$. Al compensar con los valores izquierdos y usar (Borde) resulta
$$
0\le v_{2N}(r)-v_N(r)
=\mathbb E\sum_{i=1}^{2N} U_i
-\mathbb E\sum_{i=1}^{2N}(F-F'_i)^+ .
\tag{Corte}
$$
Aquí la no negatividad es (Clon) de [multilineas.md](multilineas.md), aplicado al paso de $N$ a $2N$. La integrabilidad a período fijo se obtiene de los momentos marginales de §1, pues las sumas son finitas y todos los cambios están acotados por las sumas de incrementos de alturas.

Bajo (CU) bastaría por [objetivo.md](objetivo.md) §3.2 probar, localmente uniformemente en $r$ de torsión entera y para $N$ diádico,
$$
\mathbb E\max_i U_i\le C/N.
\tag{Unica}
$$
La equivalencia allí usada entre la cota de velocidad y (Objetivo) se funda en (Anillo) de [multilineas.md](multilineas.md). (Unica) es sólo suficiente. Al descartar el término negativo de (Corte) se pierde una posible cancelación. Para la ley cíclica, el lado izquierdo de (Unica) coincide con $2N\mathbb E U_0$.

## 4. Por qué la unicidad sola no da el factor buscado

En una configuración auxiliar de pendiente cero pongamos $q_j=0$, $D_0=2$, $D_{N+1}=3$ y las demás $D_j=0$ en el período largo, con $h=D$. Rotamos ambas configuraciones simultáneamente por una posición uniforme. En la configuración sin rotar $I_1$ es la única minimizante, $F=0$ y $U_1=2$. El salto positivo en $1$ lleva los valores de $D_1,D_{N+1}$ a $2,2$. En cualquier otra marca el mínimo no disminuye, pues todas las diferencias en la mitad elegida se mantienen no negativas y cada ventana contiene uno de sus sitios, salvo la mitad complementaria. En ésta el sitio $0$ o el sitio $N+1$ sigue teniendo valor positivo. Por consiguiente la deriva total de $F$ es dos en todas las rotaciones. La tasa marginal media de $h$ menos la de $q$ es en cambio $O(1/N)$, pues los gradientes no nulos se limitan a lo sumo a cuatro sitios y están acotados por tres.

El ejemplo tiene simetría cíclica, torsiones correctas y gradientes acotados. La posición del único mínimo es uniforme, pero la probabilidad de que exista un mínimo único es uno y el costo positivo de (Borde) tiene media dos. La ley no es estacionaria bajo la regla de §1, como también se comprueba por el desacuerdo de derivas para $N$ grande. Por tanto el ejemplo sólo impide pagar un segundo factor $1/N$ usando la rotación uniforme y los tamaños locales. Falta un control dinámico de los dos márgenes simultáneos, o del balance con la parte negativa.
