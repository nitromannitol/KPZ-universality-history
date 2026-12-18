# Identificación del paisaje con reloj a radio finito

**14 de diciembre de 2026. Objetivo B.** Usamos el teorema abstracto de comparación de la línea de densidad fija. Se trata de un insumo sobre campos continuos con prueba propia y lectura independiente. Podemos verificar la mayor parte de los requisitos de la referencia tomando un solo régimen ya cubierto por el tomo I del eje. Indicamos también la referencia directa. La conclusión no requiere el teorema de convergencia de OSBD en el interior.

## 1. Teorema en tiempo físico

Con la notación de [288], a lo largo de toda sucesión determinista $M,T\to\infty$, $p\to-1$, sea $B=B_p(T)$ y
$$
 \begin{aligned}
 i&=\lfloor C_M(p)Ts+2B^2 x\rfloor,\qquad
 j=\lfloor C_M(p)Tt+2B^2 y\rfloor,\\
 F_T(x,s;y,t)&=\frac{H^+_{M^2Ts,M^2Tt}(i,j)+Mp(j-i)-M^2T(t-s)v(Mp)}
                       {MB}.
 \end{aligned}
$$
Entonces en $\mathcal D=\{s<t\}$,
$$
     \boxed{\displaystyle\widetilde F_T\ \Rightarrow\
            \mathcal L\quad\text{en } C_{\rm loc}(\mathcal D).}      \tag{1}
$$
Aquí $\mathcal L$ es el directed landscape en la normalización de [Dauvergne, Ortmann y Virág, definición 10.1](https://arxiv.org/pdf/1812.00309v7#page=53). Hay acoplamiento de todos los experimentos de la sucesión con un solo paisaje, de forma que $F_T$ y su versión sin piso se aproximan al paisaje uniformemente en todo compacto en probabilidad. En la versión con piso hay convergencia en cada norma fija del error en ese acoplamiento.

## 2. Comparación abstracta que se usa

Las referencias locales de esta sección parten de `../avances/auditoria_kpz/` al consultar desde la raíz del eje el 14 de diciembre. Indicamos los 16 primeros caracteres SHA-256 de las pruebas leídas.

| Archivo en prueba | Versión | Uso |
|---|---|---|
| 70_interfaces | 1cf4752eab6f1feb | Hipótesis, teorema de comparación, (TV) |
| 71_barreras | 34052a0a5bb94c28 | (Barreras) y (Lectura) |
| 72_transicion | facb095b5bc658a2 | (Paso), (Losa), (Transición) y caracterización |
| 73_referencia | f04608ef9a2e3e78 | (Adj) por inversión de TASEP |
| 75_tubos | b8f4c029dc71e30d | Ruta alternativa de la referencia, (Cinco) y (Copias) |

El [dictamen de la auditoría](../../avances/auditoria_kpz/DICTAMEN.md), corte 6a3f4c124fae1a2c, verifica la implicación L01–L16 y la referencia R01–R07, con las [lecturas de la losa](../../avances/auditoria_kpz/lecturas/losa.md), d3e1b556ecdbc404, y [de la referencia](../../avances/auditoria_kpz/lecturas/referencia.md), 39511ecb3f973a3b. La revisión integral de su aplicación interior estaba abierta. Las letras $A,R$ en esta sección distinguen la ley candidata de la de referencia, y $P_t h(y)=\sup_x\{h(x)+P(x,0;y,t)\}$.

**Insumo.** Dos campos continuos $A,R$ con las propiedades 1 a 4 de [289, §1] tienen, para cada duración $t>0$ y para cada perfil $f$ finito en una lista finita no vacía e inactivo fuera de ella, la misma ley de $P_t f$ en $C_{\rm loc}(\mathbb R)$, si además la referencia satisface, con $\mu$ la ley de $z+\beta$ integrada en $dz$ de Lebesgue,
$$
 \int\mu(dh)\,\mathbb E\Psi(h,R_t h)
     =\int\mu(dk)\,\mathbb E\Psi(-R_t(-k),k)                       \tag{2}
$$
para todo test boreliano no negativo. En cada integral el núcleo es independiente del perfil.

Verificamos el alcance del insumo al trasladarlo. En 70 se piden (Par) a todas las duraciones y (Est), (Tubos) sólo para duraciones hasta uno, siempre en las coordenadas de la losa de esa duración. Se cumple esto para $A$ por [289] aunque $A$ todavía no se sepa invariante por cambios de escala. La difusividad es 2 y la respuesta media a una entrada de deriva $2u$ es $+u^2$. En el cómputo de momentos de 70, el cambio de precio de entrada corresponde a esa deriva, y la identidad (Salto) tiene exponente $(p_1^3-p_2^3)/3$ en sus dos variables formales. Requiere la ley conjunta de los incrementos de salida y la respuesta para derivas en un intervalo. La independencia en [289, (4)] es para grupos enteros y el reemplazo es exacto salvo excepción. Esto permite tests borelianos de los incrementos intermedios en (Huecos), incluso para listas crecientes. El paso a (TV) usa la convolución por los incrementos gaussianos exteriores, con radio de localización de orden raíz de la longitud de cada hueco.

En 71 la lista localizada se fija antes de las decisiones de lectura. En particular, no se utiliza un acoplamiento distinto para cada salida elegida en la marcha. La restricción de un tramo al evento de las decisiones se estima como medida sin normalizar y sólo se suma sobre sus finales posibles. Los cambios de perfil usan auxiliares al menos a dos celdas de los del prefijo, con distancia mayor que el doble del radio. La cota de (Barreras) es para cuatro traslaciones promediadas. Con $l=d^{2/3}$, en un paso de duración $d$, el exponente tras el pago vertical y la unión en celdas es $6(0.4851)-1-0.02-2(0.01+0.9702)/100=1.870996>9/5$ en $l$. En 72 sólo se requiere el supremo exterior de esos promedios a lo largo de la partición. El costo total a duración $t$ fija queda $O_t(d^{1/5})$. Se quitan los promedios por continuidad tras el telescopio. La igualdad de leyes de salida procede de la desintegración en niveles de masa finita y el soporte pleno de $\mu$ en la norma ponderada por $1/(1+|x|)$ sobre los perfiles sublineales continuos, seguido de aproximación decreciente de las entradas singulares. No se toma todavía una ley conjunta en entradas diferentes.

## 3. Referencia y nivel absoluto

Tomamos $R$ con la ley del directed landscape. Para obtener las cuatro propiedades de [289] en la referencia basta escoger una sucesión testigo $M\to\infty$, $p=p_M$, $T=M^2$, luego $\ell=M^2$, $K=T$ en [209]. En este caso $B/T^{1/3}\to1$ por [285, (8)]. En el campo de [209, (1)] con semilla y tiempos abiertos a izquierda se reemplazan las coordenadas espaciales por las originales multiplicadas por $B^2/T^{2/3}$ y la altura por $T^{1/3}/B$. Son exactamente las filas y el centro de este capítulo, sin piso. El acoplamiento de [209, (2)] se aplica en cualquier compacto algo mayor. El paisaje reflejado tiene la misma ley por [Dauvergne y Virág, proposición 14.1](https://arxiv.org/pdf/2104.08210#page=108). Con el acceso y la interpolación de [288], la ley obtenida es la de $R$. Así [289] se aplica a $R$. Esta verificación usa el acoplamiento de [87] en un único régimen de grado uno, que no depende de esta identificación. Para las propiedades que requiere 70, basta también la verificación directa en 73 y los cinco premios de 75 para la referencia, con último paso browniano y su límite conjunto. En esa vía sólo se requiere la ley de incrementos de salida a deriva nula, además de la media en cero para las distintas derivas.

Resta (2). Reseñamos la verificación de 73 porque la invariancia de incrementos por sí sola perdería la información del nivel. En TASEP de pendientes simétricas $\pm1$, cada máximo local baja dos a tasa uno. Escribamos $H_s^\circ=H_s-H_s(0)$ y $C_s=H_s(0)-H_0(0)$. En un anillo par con igual cantidad de cada signo, la ley uniforme es invariante por igualdad del número de máximos y mínimos. Revertir las transiciones y negar el perfil recupera la dinámica y conserva la cantidad de intercambios en el origen. Por tanto
$$
  (H_0^\circ,H_s^\circ,C_s)
        \ \stackrel{\rm ley}=(-H_s^\circ,-H_0^\circ,C_s).
$$
En la recta se obtiene la misma identidad partiendo de incrementos independientes simétricos y $H_0(0)=0$. A $s$ fijo, la localización en una ventana cuyo radio crece se justifica por la suma de $C_0(Cs)^m/m!$ sobre las posibles longitudes $m$ de cadenas de influencia que llegan del exterior. Las pendientes iniciales en ventanas finitas convergen por muestreo sin reemplazo.

Con $s=2\varepsilon^{-3/2}t$, espacio $2x/\varepsilon$, se suma $\varepsilon^{-3/2}t$ a la altura final y se multiplica la altura por $\sqrt\varepsilon$. La entrada reescalada converge al browniano de varianza 2 en la norma sublineal del §2. Basta el principio de invariancia en compactos y la cota maximal en coronas diádicas de radios $\ge2^J$, de probabilidad $\le C\eta^{-2}2^{-J}$ para superar $\eta$ en el cociente ponderado. Mediante representación casi segura en ese espacio se tiene una envolvente lineal común, por lo que hay convergencia en el espacio de hipógrafos de [Matetski, Quastel y Remenik, §3, teorema 3.8 y definición 3.12](https://arxiv.org/pdf/1701.00018v3#page=19). Aplicando ese teorema condicionalmente en cada sucesión de entradas convergente y la [representación del punto fijo de KPZ, Dauvergne y Zhang, (6)](https://arxiv.org/pdf/2412.13032v3#page=4), la entrada y la salida convergen en listas finitas conjuntamente a $(\beta,R_t\beta)$ con el núcleo independiente de $\beta$. En efecto, se integra la convergencia condicional de las esperanzas de tests continuos acotados contra los tests de entrada.

Incluyendo el origen en las listas de salida, para $X=(R_t\beta)(0)$ y $\gamma=R_t\beta-X$ se concluye
$$
                  (\beta,\gamma,X)\stackrel{\rm ley}=(-\gamma,-\beta,X).
$$
La tercera componente se centra del mismo modo a ambos lados. En el miembro izquierdo de (2) esto sustituye $(z+\beta,z+X+\gamma)$ por $(z-\gamma,z+X-\beta)$. Cambiando a $w=z+X$ en Lebesgue a realización fija se obtiene $(w-R_t\beta,w-\beta)$. Con $k=w-\beta$ se tiene $w-R_t\beta=-R_t(-k)$, lo que prueba (2) por Tonelli sin suponer independencia de $\gamma$ y $X$.

## 4. Del operador al campo

Para todo límite $A$ de [288] el insumo da $A_t f\stackrel{\rm ley}=R_t f$ para cada entrada finita del §2. Aplicamos [Dauvergne y Zhang, teorema 1.3](https://arxiv.org/pdf/2412.13032v3#page=5), como en 72. Para tiempos racionales $s\le t$ tomamos los operadores de $A$ en las entradas de soporte activo racional finito y alturas racionales, usando la identidad a tiempos iguales. Las salidas cumplen la condición de crecimiento de (2) de ese artículo por la cota parabólica de [289, §3] trasladada a cada par racional. Son continuas a duración positiva. Las leyes para cada entrada son las requeridas por estacionariedad y el resultado precedente. Los operadores en intervalos disjuntos son independientes. Si $s\le u<t$ y $g\le A_{s,u}f$, la composición y el orden implican $A_{u,t}g\le A_{s,t}f$. Se conmuta con adición de constantes racionales.

El teorema representa todos esos operadores simultáneamente por un mismo paisaje. Las entradas de una sola espiga recuperan el núcleo en todas las cuádruplas racionales, lo que identifica la ley continua. Se tiene así (1) por ajuste y unicidad a lo largo de cualquier sucesión.

Finalmente usamos representación de Skorokhod en $C_{\rm loc}$ y, condicionalmente en cada interpolación, recuperamos los relojes con su ley condicional regular. Se puede hacer conjuntamente a lo largo de la sucesión por producto condicional, pues el espacio de las configuraciones de Poisson en filas numerables es boreliano estándar. Se conservan las leyes de cada experimento, sin exigir independencia entre experimentos. Por [288, (2)] el error de interpolación tiende a cero en cada norma fija en todo compacto y los momentos superiores de los supremos de las interpolaciones están acotados. Por tanto la convergencia uniforme de las interpolaciones en el acoplamiento vale también en esas normas. La falta de acceso tiene probabilidad tendiente a cero y eso da la afirmación sin piso. $\square$

La altura física obtenida en general usa $MB_p(T)$ y las filas usan $2B_p(T)^2$. La identificación de la ley a estas escalas es independiente del equivalente absoluto de $B_p(T)$ fuera del alcance de [285, (8)].
