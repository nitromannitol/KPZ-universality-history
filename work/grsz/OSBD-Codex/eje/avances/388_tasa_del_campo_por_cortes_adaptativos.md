# Tasa del campo por cortes adaptativos

**15 de diciembre de 2026. Objetivo B.** Tenemos una tasa en cuatro coordenadas en términos del horizonte reducido $K=cT$, con constantes que admiten cualquier dirección $0<c\le c_0<1$. Usamos los cortes de [385] en las matrices de [386]–[387]. En cada paso de tiempo sólo hay que comparar una banda alrededor de la diagonal, y la búsqueda de [387] ya controla simultáneamente todos sus puntos.

## 1. Resultado

En las condiciones y unidades de [360, (1)], incluyendo una fase determinista $\theta$ común como en [381, §5], para cada compacto $\mathcal C$ de $s<t$, $p\ge1$ finito y $0<\gamma<1/6$, se pueden acoplar el campo de OSBD y un directed landscape de manera que
$$
      \boxed{\displaystyle
       \left\|\sup_{\mathcal C}|A^+-\mathcal L|\right\|_p
                    \le C_{p,\gamma,\mathcal C,c_0}
                              (\log\log K)^{-\gamma}.}              \tag{1}
$$
Se exige $K$ suficientemente grande según estos parámetros. El mismo control vale para el supremo crudo multiplicado por el indicador de acceso simultáneo, poniendo cero en el fallo. El costo de la falta de acceso es $\le C e^{-d M^2 K}$ y están cubiertas a la vez las convenciones de inclusión de las puntas temporales. Se puede tomar un solo acoplamiento de toda sucesión de experimentos con $K\to\infty$ y un solo paisaje para todos los compactos y exponentes fijos. La constante no es uniforme en el orden de momento ni al tomar $\gamma\uparrow1/6$.

En la línea interior se consultó `../avances/auditoria_kpz/lecturas/revisar_campo.md` N322, versión 1177801fe4d62fb2, §7.1, en particular las líneas 218–225 sobre el lado que se conserva al sustituir un paso por la diagonal. Esta parte está verificada en LM12 de `DEPENDENCIAS.md`, versión dddb292947183643, y se cotejaron los enunciados correspondientes de N319 en `alternativas/finito_campo.md` 05e64be471630296. También figura verificada en LC1–4 la versión de N323 citada en [386]. Se adopta la comparación geométrica del lado largo, verificando los costos en las unidades presentes. La obtención de (1) no depende de una tasa de esa línea.

## 2. Restricción de las posiciones

Tomamos $m$ fijo con $\mathcal C\subset\mathcal D_m$ de [383, §1] y usamos la malla de tiempos múltiplos de $1/n$ en $[-m-1,m+1]$. Las consultas de malla interesan para todo par de abscisas de módulo $\le m$, con duraciones $\ge1/(2m)$. Para los intervalos de duración macroscópica se usa el parámetro temporal $8m$ en [383] para cubrir también los prefijos y sufijos largos. Para los pasos vueltos a duración uno basta el parámetro temporal dos. Sea $0<\delta<1/20$ fijo, $0<\xi<\delta/10$, y supongamos
$$
                       \log\log K\ge n^{2+11\delta}.              \tag{2}
$$
Salvo error rápido en $n$ significará con probabilidad de fallo $\le C_j n^{-j}$ para cualquier $j>0$ fijo. Esto admite uniones de tamaño polinómico fijado. En los controles geométricos se trabaja en cada ley por separado sin condicionar en el éxito.

Para $P=A,\mathcal L$ en intervalos entre dos tiempos de malla de duración $w>0$, incluso para posiciones arbitrarias, se tiene salvo error rápido simultáneamente
$$
 P_{s,s+w}(x;y)\le C n^\xi(1+|x|+|y|)^{1/4}
                  -d_1\min\{(x-y)^2/w,K^{1/3}|x-y|\}.             \tag{3}
$$
Para $A$ se aplica [361, (1)] en un marco determinista que contiene todos estos tiempos, de horizonte reducido $C_m K$, con su traslado inicial de filas. La duración regularizada es comparable con $w$ pues $K/n$ es grande. Las unidades tienen factores acotados en ambos sentidos, incluido el cambio de horizonte. En la separación los dos pisos cuestan $O(K^{-2/3})$ y a esa distancia el término cuadrático es acotado incluso para $w=1/n$. La fase se absorbe en el peso y no afecta la cota. Para el paisaje se usan pares de intervalos unitarios en coordenadas divididas por $w^{2/3}$ y [289, (2)], sumando con peso $(1+|i|+|j|)^{1/4}$ en los índices. En unidades totales el peso gana el factor $w^{1/3}w^{-1/6}$ para $w$ pequeño. La unión sobre los pares de tiempos sigue siendo polinómica.

En la duración completa de las consultas, para las abscisas acotadas hay acceso y un competidor de valor $\ge-C n^\xi$ por [383]. En una cadena de pasos con valor a distancia $\le n^{-2}$ del máximo global, cualquier posición de corte $z$ debe satisfacer
$$
                                |z|\le n^\delta .                  \tag{4}
$$
De lo contrario en el prefijo y sufijo completos hasta y desde esa posición, (3) da una pérdida de orden al menos $|z|$ que domina las dos tolerancias y el costo del competidor. Se puede usar el valor completo de esos intervalos porque la composición es por supremo. La comparación vale a la vez para todas las consultas y cadenas en el suceso de control.

## 3. Separación en un paso

En las posiciones de (4), para $Q=P_{s,s+1/n}$ vale salvo error rápido
$$
 \begin{aligned}
      Q(z;z')&\le C n^{-1/3+\xi}-d_2 n |z-z'|^2,\\
      Q(z;z)&\ge-C n^{-1/3+\xi}.                                  \tag{5}
 \end{aligned}
$$
En efecto se usan [383, (1)–(2)] en las unidades propias del paso, con radio $n^{2/3+\delta}$, tomando $\epsilon$ suficientemente pequeño según $\xi$. Se vuelve a las unidades totales con factor $n^{-1/3}$. El acceso es simultáneo en toda la caja. Para un tramo de malla largo, de duración al menos $1/(8m)$, y para extremos de módulo $\le n^\delta$, vale también el control
$$
     |\Delta P_{\rm largo}|\le C n^\xi\sqrt{r}+C n^\delta r
                \qquad (r\ge n^{-2/3+\delta}),                   \tag{6}
$$
al mover un extremo a distancia $r$ en esa región. En [383] se usa ahora el radio $n^\delta$ con la duración macroscópica, y el módulo en escalas diádicas desde la indicada hasta cubrir el diámetro. En todas ellas $n^{\delta\epsilon}r^{-\epsilon/2}=o(n^{\xi/2})$ para $\epsilon$ pequeño. La derivada de la forma aporta el término lineal. De nuevo se garantiza el acceso.

En una cadena de §2 elijamos un paso $(z,z')$. Uno de los intervalos antes o después del paso tiene duración $\ge1/(8m)$ para $n$ grande. Si lo tiene el sufijo, conservamos las partes de la cadena anteriores al paso y usamos el paso $(z,z)$ con el sufijo completo a partir de $z$. La cadena original se acota por arriba usando el sufijo completo a partir de $z'$. Si lo tiene el prefijo se conserva todo lo posterior, se usa el paso $(z',z')$ y se comparan los prefijos hasta $z'$ y $z$. Es lícito comparar con cualquier cadena, incluso con posiciones fuera de (4), pues el margen $n^{-2}$ es para el supremo global. Por (5)–(6), si $r=|z-z'|\ge n^{-2/3+\delta}$ se tendría
$$
           d_2 n r^2\le C n^{-1/3+\xi}
                        +C n^\xi\sqrt r+C n^\delta r+n^{-2}.
$$
Dividiendo por $nr^2$, a partir de ese umbral cada término tiende a cero, pues en el segundo aparece $n^{\xi-3\delta/2}$ y en el tercero $n^{-1/3}$. Queda demostrada la restricción
$$
                          |z-z'|\le n^{-2/3+\delta}.              \tag{7}
$$
El supremo en cada consulta es pues el supremo sobre las mismas restricciones deterministas (4) y (7) en las dos leyes. Para ello basta usar cadenas que se aproximan al valor sin necesitar una regla de selección de óptimos.

## 4. Empalme de las leyes y elección de escalas

Apliquemos [387] a cada intervalo de la malla en sus propias unidades de duración, con
$$
             Y=n^{2/3+\delta},\qquad D=n^\delta,\qquad \eta=\delta .
$$
La condición se cumple para $n$ grande pues $n^\eta Y^3D^6=n^{2+10\delta}$ y el horizonte es $K/n$. Las fases deterministas de cada paso están comprendidas. Fijamos $J>4+2p$. Podemos tomar el producto de los acoplamientos sobre las losas. En la ley de OSBD se toman las restricciones de los relojes antes de observarlos y en la referencia las restricciones del paisaje a esos intervalos. En ambos casos hay independencia conjunta y la ley de todo el campo se recupera por desintegración en los respectivos espacios de relojes o funciones continuas en compactos. En particular, por composición, en los tiempos de malla los valores entre extremos alejados están determinados por los pasos. Las marcas en esos tiempos deterministas son ausentes casi seguramente en todas las filas.

En el acierto de [387] en todos los pasos, las diferencias sobre cada banda son a lo sumo $n^{-1/3-J}$ en unidades totales. El costo del fallo es $\le C n^{1-J}$. En el acierto geométrico de las dos leyes se comparan exactamente los mismos conjuntos de cadenas. Las sumas en cada cadena difieren en a lo sumo $C_m n^{2/3-J}$. La misma cota vale para los supremos. El error en norma $p$ al incluir todos los fallos cuesta además $C_{p,m} n^{(1-J)/(2p)}$ por Hölder, usando [383] a orden $2p$ para los campos con piso en el compacto de malla. Se toma el orden del fallo rápido al menos $J$. Las estimaciones marginales se siguen aplicando después del empalme.

Por [383, (1)–(2)] en compacto fijo, la vuelta a los tiempos reales a distancia $\le1/n$ con las mismas abscisas cuesta en norma $p$ a lo sumo $C n^{-1/3+\delta}$ tomando $\epsilon$ pequeño. El término $B^{-1+\epsilon}$ se absorbe por (2). El empalme no introduce un condicionamiento de las leyes en los aciertos. El costo total es $O(n^{-1/3+\delta})$. Tomamos
$$
       n=\big\lfloor(\log\log K)^{1/(2+11\delta)}\big\rfloor .
$$
Usando $(1/3-\delta)/(2+11\delta)>\gamma$ con $\delta$ suficientemente pequeño resulta (1), incluida la versión con diferentes convenciones temporales por [383]. La estimación de falta de acceso en el compacto se aplica directamente en la duración larga de las consultas.

Para la simultaneidad elijamos $m_j=p_j=j+2$ y una sucesión estrictamente creciente $\gamma_j\uparrow1/6$. A cada $j$ se puede exigir en $\mathcal D_{m_j}$ el control en norma $p_j$ con constante uno y tasa $(\log\log K)^{-\gamma_j}$ a partir de un umbral determinista $K_j$, aplicando lo probado a un exponente estrictamente mayor. Aumentamos los umbrales para que crezcan estrictamente a infinito. Para cada experimento de la sucesión usamos el acoplamiento del último $j$ con $K_j\le K$ si existe, y cualquier acoplamiento para los restantes. Desintegramos en el paisaje y tomamos el producto condicional numerable de los relojes dado un único paisaje. Para parámetros fijos desde algún índice vale el control correspondiente por inclusión y monotonía de los momentos. $\square$

La estimación concierne a las unidades $\sigma(c)T^{1/3}$ y $\tau(c)T^{2/3}$ y al centro afín de [360]. El cambio a escalas asintóticas del eje exige cobrar también la aproximación determinista de esas unidades. La tasa de (1) no es una tasa de potencia en $K$.
