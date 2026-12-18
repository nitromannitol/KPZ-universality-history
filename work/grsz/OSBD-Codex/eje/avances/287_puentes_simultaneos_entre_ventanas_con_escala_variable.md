# Puentes simultáneos entre ventanas con escala variable

**14 de diciembre de 2026. Objetivo B.** Completamos la cota superior de [286] con una cota inferior obtenida por cruce de dos comparadores estacionarios. Para pagar eventos muy raros, la trayectoria de primeras llegadas se prolonga en la última fila. Esto permite trabajar con momentos del campo con piso sin una relación de crecimiento entre $M$ y $T$.

## 1. Dos ventanas

Escribimos $\mathcal H_p^{\rm fin}$ para la variable de [286] con $H^+=\max(H,0)$ en lugar de $H$. Usamos $B=B_p(T)$, $R=B^2$, $c'=C_M(p)$, con $p$ en un compacto de precios negativos, $T$ tiempo reducido y $M$ suficientemente grande. Para todo $D>0$ fijo y $T$ grande según $D$, sean
$$
       I=\{i\in\mathbb Z:|i|\le DR\},\qquad
       J=\{j\in\mathbb Z:|j-c'T|\le DR\}.
$$
Con constantes independientes de $T,M$ y cada $q\ge1$ fijo,
$$
 \boxed{\displaystyle
  \left\|\max_{i\in I,\,j\in J}|\mathcal H_p^{\rm fin}(i,0;j,T)|\right\|_q
                   \le C_{q,D} B,\qquad
  \Pr\{\text{falta acceso en alguna pareja}\}\le C_D e^{-d M^2 T}.} \tag{1}
$$
El umbral de $M$ puede depender del orden $q$. Se admite trasladar ambos cortes por un mismo tiempo y ambas ventanas por un mismo desplazamiento de filas, todos deterministas, y cambiar $R$ por un múltiplo fijo.

La comparación de puentes usa el argumento de 60, (Puente-E), líneas 81–118, con versión y alcance de la revisión de compacidad en [286]. En este punto la prueba interior usa (CU) para precios inclinados en un múltiplo creciente de $1/B$, y un costo determinista a lo sumo del orden de la duración física para el premio negativo con piso. En [286, (2)] se probaron en su lugar las variaciones de velocidad necesarias. Vamos a obtener el control para el piso en tiempo reducido.

## 2. Un costo inicial sin pérdida de escala

Para cualquier $n=j-i\ge0$ y la pareja determinista, seguimos desde $i$ cada avance en la primera marca disponible de la próxima fila y, tras $n$ avances, todos los cobros de la última fila. Si $n=0$ empezamos con los cobros de la primera. El conteo $P$ hasta el tiempo físico $M^2T$, incluyendo los avances realizados aun si no se completa la cadena, es de Poisson de media $M^2T$. Los tiempos de espera de los primeros $n$ avances son exponenciales independientes de tasa uno por independencia de las filas y los siguientes por la propiedad fuerte de Markov. Se pueden cobrar además otras permanencias, sin disminuir el puntaje. El acceso equivale a $P\ge n$, pues esa cadena minimiza por inducción la época de llegada a cada fila. En toda realización
$$
                        H^+\ge P-n .
$$
En el fallo basta el piso y $P<n$. Para $n\le C_0 T$, con $T\ge1$, se obtiene
$$
   \|(\mathcal H_p^{\rm fin})^-\|_q
     \le \|(P-M^2T)/M\|_q+n/M+|p|n+T V_M(p)
     \le C_{q,C_0} T .                                              \tag{2}
$$
Se usan los momentos de Poisson centrado, por ejemplo por la generadora exponencial a parámetros $\pm1/(M\sqrt T)$, y la acotación de $V_M(p)$ de [208, (5)]. La probabilidad de fallo de acceso es $\le C e^{-d M^2T}$ para $M$ grande según $C_0$.

En las ventanas de (1), por [285, (5)], $R=o(T)$ uniformemente y $c'$ está acotado y separado de cero. Por tanto $1\le n\le C_0 T$ para $T$ grande y hay a lo sumo $C_D T^2$ parejas. La unión da la probabilidad en (1) y (2) da una norma de orden $q$ para el máximo negativo a lo sumo $C_{q,D}T^{1+2/q}$. Para la parte positiva basta [286, (1)] en acceso, pues en el fallo el valor con piso centrado es negativo por $p<0$. 

## 3. Un comparador desde la derecha

Usamos $a_0\le a\le\epsilon B$, con $a_0$ grande según $D$ y $\epsilon>0$ pequeña según la ampliación de precios. Sea $z_-=p-a/B$. Hacia cada $j$ de $J$ elegimos la trayectoria de equilibrio a precio $z_-$ con origen mínimo $i'(j)$ en la entrada. Los orígenes mínimos son no decrecientes en la llegada. Si se invirtieran habría cruce, y el intercambio de sufijos conservaría la suma del premio total con la entrada. Ambas trayectorias modificadas serían óptimas y se habría mejorado la elección de origen mínimo en la llegada menor.

Escribimos $\eta=1/12$ como en [286]. Para cualquier $l>0$ fijo, salvo costo $C_{l,D}a^{-l}$ se cumple simultáneamente
$$
       k a^{1-\eta}R\le i'(j)\le C a^{1+\eta}R,\qquad
       \mathcal H_p(i'(j),0;j,T)\ge-C_D a^{2+\eta} B
                                \quad(j\in J).                      \tag{3}
$$
En efecto, el centro de origen $j-C_M(z_-)T$ está entre dos cotas del primer tipo por [286, (2)]. La norma de las desviaciones en las dos llegadas extremas es $\le C_q a^{2\eta}R$ por la cota de origen de [286, §2], pues $B_{z_-}(T)\le C a^\eta B$. Como $1-\eta>2\eta$ basta elegir $q$ grande según $l$ y usar monotonicidad. Tomamos $a_0$ para que $k a_0^{1-\eta}>D+2$.

En los caminos elegidos, el puntaje corregido a $z_-$ es la diferencia de las alturas $Y_{z_-}$ de [286] en salida y entrada. Para dominarla usamos una llegada de referencia en el centro redondeado de $J$ y un punto de entrada en su característica a ese precio, ligados por un tránsito de norma $\le C_q a^\eta B$. Las oscilaciones espaciales de esos dos cortes en radios $C a^{1+\eta}R$ tienen normas $\le C_q a^{(1+\eta)/2}B$ por [282, (2)]. Esto cubre todas las elecciones anteriores, con el centro de la entrada desplazado dentro de ese radio. El costo de cambiar a $p$ es $\le C_D a^{2+\eta} B$ por [286, (2)] y $|j-i'(j)-c'T|\le C_D a^{1+\eta}R$. Por Markov a orden alto concluimos (3).

## 4. El comparador reflejado

Reflejamos filas y tiempo físico en la losa, y hacemos la misma prueba al precio $z_+=p+a/B$, hacia las filas $-i$, $i\in I$. La ventana de salida ahora está centrada en cero, con filas características de entrada cerca de $-c'T$. La desviación de las entradas del equilibrio reflejado hacia la izquierda de $-c'T$ está entre $k a^{1-\eta}R$ y $C a^{1+\eta}R$ salvo el mismo tipo de fallo, por el otro signo en [286, (2)]. Los puntajes a precio $p$ cumplen la cota de (3). Los dos usos de equilibrio pueden hacerse con entradas auxiliares independientes de los relojes de la losa, sin condicionar uno al éxito del otro.

Una lista de cobros en las filas reflejadas desde $u$ hacia $-i$ empieza con una marca de $u$ o $u+1$ y termina en una de $-i$. Hay al menos un avance en ese evento. Al volver al orden original comienza con una marca de $i$ y termina en $-u$ o $-u-1$. Se realiza como trayectoria desde $i$ a un destino $j'(i)$ de ese par, completando los cobros verticales. No hay marcas en los cortes deterministas. El precio cambia desfavorablemente en a lo sumo $|p|$ por el desplazamiento de una sola fila. Así en la losa original, salvo costo $C_{l,D}a^{-l}$ para cada $l>0$,
$$
  j'(i)>\max J,\qquad |j'(i)-c'T|\le C_D a^{1+\eta}R,\qquad
  \mathcal H_p(i,0;j'(i),T)\ge-C_D a^{2+\eta} B                     \tag{4}
$$
para todo $i\in I$.

## 5. Cruce simultáneo

En el éxito de (3)–(4), para cada $i,j$ de las ventanas se cruzan $i\to j'(i)$ e $i'(j)\to j$, con el convenio de empalmar en el corte posterior si se encuentran por un salto. La coincidencia de una marca en ambos premios se conserva contando una vez en cada trayectoria. Resulta acceso y
$$
   \mathcal H_p(i,0;j,T)
         \ge -2C_D a^{2+\eta} B-\mathcal H_p(i'(j),0;j'(i),T).
$$
La cantidad que se resta a la derecha tiene cota superior $C_D a^{2+\eta}B$ salvo el mismo costo, por [286, (1)] en toda la región de posiciones transversales de radio $C_D a^{1+\eta}$. Aquí se requiere la simultaneidad porque los extremos se eligieron en los relojes.

Queda así una cola $\le C_{l,D}a^{-l}$ para el máximo negativo en unidades $B$ por encima de $C_D a^{2+\eta}$ hasta $a=\epsilon B$. La integral de esta cola controla todos los momentos fijos hasta dicho corte, elevando $l$ según el orden. En la excepción al corte final se usa Cauchy–Schwarz con (2) sumada sobre las parejas, a orden $2q$, y probabilidad $\le C_{l,D} B^{-l}$. Como $B\ge d T^{8/25}$ por [285, (5)], el costo es acotado tras dividir por $B$ tomando $l$ suficientemente grande. La cota depende sólo del momento y de los compactos. Esto demuestra (1). $\square$
