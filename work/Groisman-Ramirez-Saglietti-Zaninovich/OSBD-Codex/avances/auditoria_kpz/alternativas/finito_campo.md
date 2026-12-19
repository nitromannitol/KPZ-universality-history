# Comparación antes del límite · VI. Una tasa local para el campo de cuatro variables

El paso V es [el intercambio de losas](../lecturas/intercambio_cuantitativo.md), con la hipótesis individual probada en [IV](finito_perfil.md). En esta nota se usa sobre todo su conclusión (Hoja finita). Damos la reducción con un exponente general para que sea posible mejorar por separado el paso de identificación.

## 1. Enunciado

Trabajamos en las coordenadas de [III](finito_barreras.md) con núcleo crudo $A$, versión final $A^{\rm fin}$ con el piso $H^+=\max(H,0)$ antes de centrar, interpolación $\widetilde A$ de [61](../prueba/61_conversion.md) y referencia $R=\mathcal L$. Sea $\mathcal K$ un compacto de $\{(x,s;y,t):s<t\}$. Los precios son deterministas en un compacto interior, con fase común determinista arbitraria, y todos los supremos en estos parámetros son exteriores.

Enunciamos la hipótesis de hoja de duración uno al tiempo físico $S$. Para algún $a>0$, $v$ suficientemente grande y $S\ge\exp(\exp(v^a))$, se pide que en toda lista de $k\le v$ parejas de coordenadas deterministas de módulo $\le v$,
$$
 d_{\rm BL}\big(\operatorname{Ley}((A_{0,1}^{\rm fin}(x_i;y_i))_{i\le k}),
                  \operatorname{Ley}((R_{0,1}(x_i;y_i))_{i\le k})\big)
               \le C/v . \tag{Matriz}
$$
La distancia usa pruebas de módulo y constante Lipschitz a lo sumo uno para la norma máxima. Se admiten repeticiones. En V se obtiene $a=13$.

Para cada $1\le p<\infty$ y cada
$$
       0<\theta<\frac1{a\max(16,3+p)}
$$
se tiene
$$
 W_p\big(\operatorname{Ley}(\widetilde A|_{\mathcal K}),
          \operatorname{Ley}(R|_{\mathcal K})\big)
       \le C_{\theta,p,\mathcal K}(\log\log T)^{-\theta}.
 \tag{Campo finito}
$$

La distancia usa la norma uniforme en $\mathcal K$. En el acoplamiento vale el mismo orden en norma $p$ del supremo para $A^{\rm fin}$. El campo sin piso coincide con él salvo un evento de probabilidad $\le C_{\mathcal K} e^{-c_{\mathcal K}T}$ de falta de acceso en alguna pareja. En particular en acceso simultáneo se tiene el control del supremo y fuera de él no se afirma finitud de la distancia cruda. Se usan relojes ordinarios, extendidos a tiempos negativos si el compacto lo requiere. No se presupone la ley de ningún límite de OSBD.

## 2. Elección de la red y enlace uniforme

Tomemos $\delta>0$ pequeño, menor que $1/12$, y $\beta>\max(16/3+2\delta,1+p/3)$. Para $n$ entero grande ponemos
$$
 d=1/n,\qquad h=n^{-8/3},\qquad D=n^\delta,\qquad
 v=n^\beta,\qquad S=T/n .
$$
Por ahora $S\ge\exp(\exp(v^a))$. En una caja temporal fija que cubra a $\mathcal K$ con margen de una unidad tomamos los tiempos $d\mathbb Z$ y en espacio los puntos de $h\mathbb Z$ de módulo $\le 2D$. Los tiempos extremos se eligen fuera de $\mathcal K$ por ambos lados. Para cada consulta de $\mathcal K$ se redondean las posiciones y tiempos a los vecinos inferiores. Las consultas así obtenidas quedan en un compacto fijo $\mathcal K'$ de duraciones separadas de cero, también con margen para las celdas de redondeo.

Para cualquiera de las dos leyes, el error de esta operación para el campo final, en cada norma $p$ del supremo, es
$$
               O_{\mathcal K,p,\delta}(n^{-1/3+\delta}).
 \tag{Redondeo}
$$
En la referencia es la [proposición 10.5 de DOV v7](https://arxiv.org/pdf/1812.00309v7#page=57) en caja fija, pues la parábola es Lipschitz allí y el factor logarítmico del módulo queda absorbido por $n^\delta$. El supremo del campo en el compacto tiene todas las normas finitas por la misma proposición y (Par), cubriendo por cajas pequeñas.


Para OSBD usamos (Malla-E) e (Interpolación) de [60](../prueba/60_compacidad.md), con las unidades acotadas junto con sus inversas. En la interpolación la seminorma de Hölder de exponente $1/3-\delta$ en el compacto tiene momentos uniformes de todo orden. En efecto, con $p'>\max(p,4/\delta)$, en el nivel diádico $m$ el máximo de las aristas vecinas tiene norma $p'$ a lo sumo $C_{p'}2^{-m(1/3-4/p')}$. Se suman estas normas multiplicadas por $2^{m(1/3-\delta)}$. Para dos puntos a distancia $r$ se encadena hasta la escala comparable con $r$, con un número acotado de aristas por nivel. Por debajo del último paso la estimación lineal proviene de la interpolación multilineal. Se trabaja en cajas fijas dentro de $s<t$ y se usan los momentos del supremo a distancias grandes. La fase cabe en las mismas cotas, pues desplaza las dos abscisas por la misma cantidad constante $O(T^{-2/3})$ y no afecta la separación de las mallas ni el argumento de los conectores. El error entre el interpolado y $A^{\rm fin}$ cuesta $O_{p,\mathcal K'}(T^{-1/40})$. Esto prueba (Redondeo), incluido el paso directo del interpolado a los valores con piso en la red, y da momentos uniformes de los dos supremos.

## 3. Ventana de las posiciones intermedias

En cada ley nos interesa un suceso que falle a costo $\le C_m n^{-m}$ para todo $m$ fijo. Se usa aquí la ley original, con uniformidad exterior. Para toda consulta redondeada y todo corte interior en la red temporal se puede restringir a $[-D,D]$ la posición en el corte en la composición exacta. La restricción vale simultáneamente en todos los cortes.

En efecto, el piso para la consulta completa es $-n^{\delta/4}$ salvo un fallo con ese costo, por las estimaciones de supremo anteriores y acceso al compacto para OSBD. Para posición $z$ en el corte, en OSBD aplicamos (Tramo) con horizonte una constante por $T$ al prefijo, con peso en el origen, y al sufijo, con peso en la salida. Los extremos de la consulta están en $\mathcal K'$. Para una pareja con acceso la suma está acotada por
$$
                       C(1+Z)-c|z|
$$

con $Z$ de momentos uniformes de todo orden. La duración relativa es acotada superiormente y el descuento de (Tramo) está separado de cero. El error de redondeo de las posiciones en ese descuento se absorbe en la constante pues cada duración relativa es $\ge c/n$. En la referencia se usa (Global) de [70](../prueba/70_interfaces.md) a las duraciones del prefijo y sufijo. Se absorbe el término $C Z(1+|z|)^{1/4}$ en parte del descuento cuadrático. El control resultante conserva todos los momentos uniformes. No se precisa un supremo en tiempos continuos para (Global). Hay a lo sumo $O(n^2)$ intervalos deterministas que controlar. En ambos campos se exige que los controles sean $\le n^{\delta/4}$ a costo del orden anunciado por Markov y unión.

Así, una cadena que use en algún corte una posición $|z|>D$ da estrictamente menos que el piso con margen creciente. Se usaron los **dos intervalos completos** a los lados del corte. Sumar un control de los $O(n)$ intervalos elementales para excluir el exterior no daría este radio. Para OSBD se conserva $-\infty$ en la composición y la parametrización de cada corte recorre todas las filas de la red física, con las mismas celdas a ambos lados. La restricción simultánea se sigue incluso para supremos no alcanzados, pues el margen excluye toda cadena que sale.

## 4. Módulo de una hoja elemental

Para cada intervalo elemental pasamos a tiempo físico $S$ y unidades propias de duración $d$. Las coordenadas espaciales se multiplican por $n^{2/3}$ y las alturas por $n^{1/3}$. Al cambiar el origen temporal la nueva fase es $\{\theta+cTs\}$ y se trasladan las filas por $-\lfloor\theta+cTs\rfloor$ en el tramo de inicio $s$. Es la correspondencia exacta del final de IV. En esas unidades, en el cuadrado de radio $2Dn^{2/3}$ pedimos acceso y
$$
      |P(x;y)-P(x';y')|\le C n^{-1+\delta}
          \quad ( |x-x'|+|y-y'|\le 2n^{-2} )
       \tag{Elemental}
$$
para el núcleo $P$ de tiempo uno de cada ley. El costo de fallo es $\le C_m n^{-m}$ para cada $m$ aun tras la unión sobre los tramos.


En $R$ la parte compensada por la parábola satisface esto por la proposición 10.5 citada. Basta una caja polinómica a duración uno, con cola de la constante acotada por una potencia de $n$ por una exponencial decreciente de su potencia $3/2$. Se usa un umbral $n^{\delta/2}$. La variación de la parábola es $O(Dn^{2/3}n^{-2})$.

Para $A$ cubrimos el cuadrado por cuadrados de tamaño fijo, de modo que toda pareja de puntos a esa distancia quede en alguno. Para el de centro $(x_0,y_0)$, escribiendo $\theta_s$ para la fase,
$$
 \begin{aligned}
 c'&=c+\tau S^{-1/3}(y_0-x_0),&
 r'&=(v')^{-1}(c'),&
 K&=\lfloor\theta_s+\tau S^{2/3}x_0\rfloor .
 \end{aligned}
$$
Aquí $v'$ es la derivada de la velocidad. Por las secantes $|r-r'|\le C D n^{2/3} S^{-1/3}$ y $r'$ está en un compacto interior ampliado. Las coordenadas
$$
 \hat x=\frac{\theta_s+\tau S^{2/3}x-K}{\tau(r') S^{2/3}},
 \qquad
 \hat y=\frac{\theta_s+cS+\tau S^{2/3}y-K-c'S}
                   {\tau(r') S^{2/3}}
$$
son acotadas y uniformemente Lipschitz. Producen exactamente las filas físicas trasladadas por $-K$, con nueva fase cero. A precio $r'$ aplicamos (Ventana) de [la prueba de semilla](semilla_tasa.md) con $u=n^{2\delta}$ y $T$ allí sustituido por $S$. La restricción en $u$ vale por la elección del horizonte y el paso $\Delta$ allí es menor que $n^{-2}$. El costo de fallo es $C\exp(-c n^{2\delta})$. El módulo se acota por $C n^\delta n^{-1}$, también al volver de $\sigma(r')$ a $\sigma(r)$.

 Al variar la pareja, la diferencia de centrados en unidades de la hoja cambia en a lo sumo
$$
 C S^{-1/3}|r-r'|(1+S^{2/3}n^{-2})
   \le C D n^{2/3}(n^{-2}+S^{-2/3}),
$$
por contar las filas. La unión polinómica en los cuadrados y en los intervalos de tiempo da (Elemental). El cambio de precio es importante. Aplicar directamente (Ventana) a toda la región con el precio original pediría un $u$ mucho mayor y perdería la estimación del módulo.

En la composición redondeamos las posiciones intermedias de $[-D,D]$ a los vecinos inferiores de $h\mathbb Z$, que quedan en la red de radio $2D$. Cada extremo de la hoja elemental se mueve en sus unidades a lo sumo $h n^{2/3}=n^{-2}$. El error por hoja al volver a la escala del campo es $C n^{-4/3+\delta}$. Se compara por abajo usando cadenas arbitrariamente próximas al supremo y por arriba usando que las cadenas de la red eran admisibles en el problema original. Por acceso en el cuadrado se pueden incluso usar las matrices con piso en el cálculo discreto. Obtenemos un error uniforme $O(n^{-1/3+\delta})$ para todas las consultas redondeadas a la vez, salvo un costo $\le C_m n^{-m}$ en probabilidad para cada $m$. La cantidad de sumandos de cada cadena es $O(n)$.

## 5. Acoplamiento de las matrices y vuelta a los campos

En cada intervalo elemental tomamos la matriz en la red espacial de radio $2D$ en las unidades de ese intervalo. Hay $O(n^{16/3+2\delta})\le v$ entradas y las posiciones en módulo son $\le 2D n^{2/3}\le v$. Para los valores de OSBD usamos el piso **sólo** en la matriz comparada. Dadas dos matrices $X,Y$ con los mismos índices ponemos $\rho(X,Y)=1\wedge\|X-Y\|_\infty$. Por (Matriz) hay un acoplamiento por intervalo con
$$
                     \mathbb E\rho(X,Y)\le C/v .
$$


Precisamos este uso de transporte. Podemos cuantizar en un conjunto finito común con error esperado en $\rho$ a lo sumo $1/v$ por ley, truncando primero en un cubo grande y redondeando dentro. Para las dos masas finitas la dualidad de programación lineal da el costo mínimo como supremo de la diferencia de medias de una función $1$-Lipschitz para $\rho$. En efecto, si $f(x)+g(y)\le\rho(x,y)$, la envolvente $H(x)=\min_y(\rho(x,y)-g(y))$ domina $f$, es $1$-Lipschitz y $-H$ domina $g$. La misma fórmula extiende la función a todas las matrices. Su oscilación es a lo sumo uno y podemos restar una constante. Por (Matriz) y el costo de la cuantización, el mínimo es $\le C/v$. Esto sólo usa dualidad finita.

Tomamos el producto de las tablas de transporte de todos los intervalos. En cada lado las matrices cuantizadas eran independientes por independencia de las losas. Dados los dos códigos completos se sortean los campos completos según sus respectivas leyes restringidas y normalizadas a esos códigos, omitiendo las entradas de masa cero. Al proyectar se restituyen las leyes originales completas, incluidos los relojes fuera del interior de la malla y la interpolación en tiempos reales. Por desigualdad triangular las matrices sin cuantizar cumplen la estimación precedente. No se requiere independencia entre un suceso geométrico y el código que lo acompaña.

Sea $E_n$ el suceso en que se cumplen las localizaciones y los controles elementales en ambas leyes. Fuera de él el costo en probabilidad es $\le C_m n^{-m}$ para cada $m$. Sea $X_n$ el máximo de las diferencias absolutas de los **valores finales en las consultas redondeadas**, y
$$
   V_n=\sum_{\text{intervalos}}\rho(X,Y).
$$
Se tiene $\mathbb E V_n\le C n/v$. En $E_n\cap\{V_n<1\}$ la diferencia de los dos máximos de sumas en la red es a lo sumo $n^{-1/3}V_n$, por comparar cada cadena consigo misma. Así,
$$
                 X_n\le C n^{-1/3+\delta}+n^{-1/3}V_n
                      \quad\text{en ese suceso}.
$$


En el complemento se usan las normas de $X_n$ de todo orden, uniformemente acotadas por el control de los supremos en $\mathcal K'$ de §2. El costo en probabilidad es $\le C n^{1-\beta}$ eligiendo $m$ grande. Por Hölder, para $p'>p$ suficientemente grande,
$$
 \|X_n\|_p\le C n^{-1/3+\delta}
       + C_{p'} n^{-(\beta-1)(1/p-1/p')}
 \le C' n^{-1/3+\delta}.
$$
Se usó $\beta>1+p/3$. Esto paga también el riesgo de un gran desacuerdo en una entrada de la matriz. El control de los momentos se emplea sobre los campos originales en compacto, sin una estimación del tamaño de las matrices en el suceso malo.

## 6. Elección final y alcance

Por (Redondeo) el mismo orden vale para la norma $p$ de la diferencia uniforme de los campos de §1 en el acoplamiento construido. Tomamos
$$
            n=\left\lfloor
                 \big(\tfrac12\log\log T\big)^{1/(a\beta)}
              \right\rfloor .
$$
Así $v^a\le\tfrac12\log\log T$, lo que implica $T/n\ge\exp(\exp(v^a))$ para $T$ grande. El exponente obtenido es $(1/3-\delta)/(a\beta)$. Hacer $\delta$ tan pequeño como sea necesario y $\beta$ próximo por arriba a $\max(16/3+2\delta,1+p/3)$ prueba (Campo finito).

Para $a=13$ esto implica, por ejemplo, cada exponente estrictamente menor que $1/208$ en primera norma. El resultado es local en el espacio de cuatro variables y el orden de Wasserstein es fijo. La pareja de campos del acoplamiento puede depender del compacto, del orden y de los demás parámetros. No se afirma una tasa simultánea sobre toda la diagonal temporal ni un acoplamiento único en varias pendientes. La ley límite de OSBD se obtiene aquí a partir de (Matriz), sin una extracción de subsucesiones.

