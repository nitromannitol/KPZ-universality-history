# Promedios de campos y compactos separados de la fila cero

**13 de diciembre de 2026.** Mejoramos la condición suficiente para el límite empírico de [172]. En compactos que no cruzan ni tocan el nivel del origen el costo se reduce más. En ambos resultados el origen es común en los relojes originales.

## 1. Dos condiciones suficientes

Usamos $\mu^f_{I_0}$ de [172, §1] y la notación de [170]. Sean $B\ge2$ y $F:C(\mathcal D_B)\to[-1,1]$ fija de constante de Lipschitz $\le1$. Para todo $A>0$ y $\eta>0$ hay $C$ según los parámetros fijos tal que, con fallo $O_A(n^{-A})$,
$$
             |\mu^f_{I_0}F-\mathbb E F(\mathcal L)|\le \eta
               \qquad\text{si}\qquad L\ge C K^{2/3}\Lambda^2.
                                                                    \tag{1}
$$
Para $0<\rho<1$ fijo pongamos
$$
     \mathcal D_{B,\rho}=\mathcal D_B
                             \cap(\{t\le-\rho\}\cup\{s\ge\rho\}).
$$
Con $F$ de la misma clase en las restricciones a $\mathcal D_{B,\rho}$ basta
$$
                           L\ge C K^{2/3}\Lambda                  \tag{2}
$$
con posible dependencia adicional de $C$ en $\rho$. En ambas afirmaciones los datos permitidos de la muestra y la simultaneidad son los de [172, §1]. La prueba fija puede depender del compacto, y el acierto puede depender de la prueba.

En particular, en una única realización de los relojes casi seguramente valen (2)–(3) de [172], para todos los datos de esa nota, bajo la condición más débil
$$
                         \frac{L}{K^{2/3}\log^2(2+n)}\to\infty .
                                                                    \tag{3}
$$
Para convergencia sobre compactos de $\{s<t<0\}\cup\{0<s<t\}$ basta un solo logaritmo en (3).

## 2. El compacto general

Tomamos los índices de cada intervalo de la muestra en clases de residuos módulo $\lceil K^{2/3}\rceil$. Su número de elementos $J$ es al menos $L/(4K^{2/3})$ en el rango indicado para $n$ grande. En cada clase usamos [181] con $2B$ y una precisión $0<\xi<1$ a fijar, conservando en cada copia exactamente la región de (1) de esa nota. Al interpolar sobre $\mathcal D_B$ basta el control de los vértices en $\mathcal D_{2B}$. Por tanto los promedios de $F$ en las interpolaciones canónicas y en las de las copias difieren en módulo a lo sumo en $3\xi$ salvo probabilidad $O_{A'}(n^{-A'})$ cuando $J\ge C_1\Lambda^2$. Fijamos $A'$ antes de aplicar [181] suficientemente grande para permitir las uniones polinómicas de [179, §3].

Ahora separamos los rangos en la clase módulo $\lceil C_2\Lambda^{1/3}\rceil$ para asegurar independencia de las copias en cada subclase por [181, §1]. En cada una hay al menos $c_2 J/\Lambda^{1/3}$ índices. Usando [171, (5)] con $x=C_3\Lambda$ para las pruebas acotadas, restando sus medias, todo promedio en las subclases difiere de su media a lo sumo en $\xi$ salvo probabilidad de orden arbitrario eligiendo $C_3$ grande y después $n$ grande. En efecto $J/\Lambda^{1/3}\ge C_1\Lambda^{5/3}$ y no se condicionó en la comparación de los originales y las copias. Las medias de las pruebas en las copias de un mismo índice son las canónicas, y difieren de $\mathbb E F(\mathcal L)$ en $o(1)$ por [172, (5)].

Se hacen las uniones finitas sobre las escalas $K$, intervalos, residuos, subclases y orígenes enteros en sus rangos polinómicos. El resultado para los promedios canónicos depende sólo de los relojes originales. Se usan [170, (4)] e interpolación para las selecciones permitidas, a costo $o(1)$ simultáneo. Se deduce (1) eligiendo inicialmente $5\xi<\eta$, y $C$ suficientemente grande después de las constantes de [181].

## 3. Una sola escala de filas lejos del origen

Para las interpolaciones en $\mathcal D_{B,\rho}$ trabajaremos sobre $\mathcal D_{2B,\rho/2}$ en los vértices. Las visitas canónicas de esa región en la dirección $k$ tienen $i=\lfloor ks\rfloor$, $j=\lfloor kt\rfloor$ con
$$
       j-i\ge k/(4B),\quad |i|,|j|\le(2B+1)k,\qquad
       \rho k/3\le|r|\le(2B+1)k\quad(i<r\le j).
$$
Tomemos $R_0$ suficientemente grande según $B,\rho$ y $R=2^lR_0$, $l\ge0$, hasta alcanzar por primera vez $C_{A'}\Lambda^{1/3}$. Para cada nivel conservamos los relojes de la dirección $k$ en
$$
           \rho k/3\le|r|\le(2B+1)k,\qquad
                            |t_*-r\ell_k|\le R w_k.                \tag{4}
$$
Se usa $t_*$ para tiempo físico relativo al origen. El evento malo en esa dirección y nivel es que para alguna consulta del dominio ampliado falte toda cadena en el tubo, o exista una cadena óptima entre las confinadas a (4) que use una marca con $|t_*-r\ell_k|> R w_k/2$. Esto se mide sólo con los relojes de (4) como en [176, §1].

Fijamos $C_{A'}$ suficientemente grande para que por [168, (4)] con fallo $O_{A'}(n^{-A'})$ todos los óptimos estén en el tubo del último nivel y haya viabilidad por [167]. En cada nivel la probabilidad del evento malo satisface
$$
                              \Pr(\mathrm{malo})\le C e^{-cR^3}.    \tag{5}
$$
En efecto se usa (4) de [176] para el campo sin restricciones en las posiciones $|x|,|y|\le R+2$, con error $\varepsilon R^2$, tiempos de módulo $\le 2B+3$ y separación entre $1/(4B)$ y $4B+5$. La misma prueba cubre estas constantes, pues la red sigue siendo de cardinal polinómico en $R$, las colas de $J$ de [87, §6] tienen constantes que dependen sólo del rango de duraciones y $R^3\le C\log k$. Aquí y sólo en esa referencia $J$ denota el paisaje con parábola sumada.

Si una cadena sale del radio $R/2$, se corta en la primera igualdad como en [176, §3], añadiendo $k$ filas al inicio y $k$ al final con las mismas posiciones de las puntas respectivas. Las dos posiciones en el corte tienen módulos $\ge R/2-1$ y las puntas originales módulos $\le 2B$. Los dos tramos extendidos tienen duraciones normalizadas entre $1$ y $4B+5$. Así el valor original centrado y escalado de esa cadena es a lo sumo
$$
             -2(R/2-1-2B)^2/(4B+5)+4\varepsilon R^2
                                                   +O(k^{-1/3}).
$$
El óptimo sin restringir tiene valor al menos $-64 B^3-\varepsilon R^2$. Eligiendo primero $\varepsilon$ pequeño y después $R_0$ grande se excluyen esas cadenas del óptimo. Por tanto el óptimo restringido existe y coincide con el no restringido, sin óptimos que usen marcas fuera del radio $R/2$. Esto prueba (5), sin usar los enlaces externos en el evento malo.

## 4. Frecuencia de las salidas

En una clase de $J$ índices como en §2, a nivel $R$ separamos sus rangos módulo $\lceil C_{\rho} R\rceil$, de modo que las regiones (4) sean disjuntas dentro de cada subclase por la distancia de sus rectas. Para $R_0$ grande, si $I$ indica un evento malo, (5) da
$$
                \mathbb E e^{c R^3 I/2}\le
                                  \exp(C'e^{-c R^3/2}).
$$
Aplicando independencia y Markov en cada subclase y sumando las cotas, con fallo de orden arbitrario el número de índices con un evento malo a nivel $R$ es a lo sumo
$$
               C'e^{-c R^3/2}J+C_{A'}'\Lambda/R^2 .
$$
Se hizo una unión polinómica sobre todos los datos enteros, incluyendo los radios de la lista geométrica. Al sumar en $R$ se obtiene una proporción a lo sumo $\xi$ tomando $R_0$ suficientemente grande y después $J\ge C''\Lambda$.

Para los restantes índices, en el acierto del último nivel, todo óptimo original está en el tubo de radio $R_0$. En efecto es óptimo en la restricción mayor y, al no darse el evento malo, cabe en la siguiente restricción de radio mitad, donde sigue siendo óptimo. Se repite hasta el primer nivel. Esto prueba igualdad de los valores en todas las consultas del dominio ampliado entre el campo original y el restringido al primer tubo.

Aplicamos el mismo argumento a una familia que conserva los originales en los primeros tubos y completa con relojes privados e independientes fuera de ellos para cada $k$. Los eventos de nivel $R$ siguen siendo independientes en las subclases indicadas, por la observación sobre restricciones disjuntas de [180, §1]. La comparación con las copias es por tanto exacta en el dominio ampliado salvo en una proporción $\le 2\xi$ de índices. Los promedios de pruebas de las interpolaciones cuestan a lo sumo $4\xi$ al pasar a las copias.

Las copias son independientes por rangos módulo $\lceil C_\rho R_0\rceil$, número ahora fijo. Por el mismo argumento de §2 los promedios concentrados dan la precisión requerida con fallo de orden arbitrario para $J\ge C'''\Lambda$ si la constante es suficientemente grande y $6\xi<\eta$. Se usan luego [170, (4)] y los promedios ponderados de clases, lo que demuestra la suficiencia de (2).

## 5. Convergencia casi segura

Se usan $A>1$, las pruebas numerables y el argumento de [172, §4]. En el segundo caso los compactos $\mathcal D_{B,1/B}$, $B$ entero grande, tienen interiores que agotan el dominio indicado, y se trabaja en sus ampliaciones con $B$ mayor. La interpolación y el cambio de unidades usan también el módulo de [172, (4)], deducido para todas las cajas y todos los $k$ sin ninguna condición sobre $L$. Así la cota de [172, (2)] se conserva con sus hipótesis de unidades y malla. Para la convergencia débil se mantienen las extensiones cualitativas de esa nota.
