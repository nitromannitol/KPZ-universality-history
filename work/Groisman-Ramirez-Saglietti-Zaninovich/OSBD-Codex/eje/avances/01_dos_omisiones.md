# Dos omisiones y el precio completo de la separación

**13 de diciembre de 2026.** Prueba de la mejora de [E15, (ParS), (DosA), (ChP), (UnP)] a partir de los insumos precisados abajo. La ley es la de los relojes de Poisson independientes de intensidad uno en una caja **determinista**. Los enunciados de esperanza son uniformes en los parámetros indicados. No son estimaciones condicionales dada la selección de la caja.

## 1. Notación y alcance

Sea $M\ge\ell^{1+c}$, $c>0$ fijo, de orden a lo sumo polinómico en $\ell$, y $t=M\lambda$, $\lambda\asymp\ell$. Sea $\Lambda=\log(2+Mt)$, $D=\sqrt\lambda$, $s_h=Dh^{1/3}$, $w_h=s_h^2$, $q_M=M/\lambda$, $m=\lceil\Lambda^{12}\rceil$. La notación $K$ permite cambiar la constante y la potencia fija de $\Lambda$. Las excepciones de probabilidad $O_A(\ell^{-A})$ para cada $A$ se absorben eligiendo $A$ antes de las uniones y usando los momentos polinómicos del total de marcas.

Los cortes se completan entre filas, con los dos límites laterales para $(x,y]$. La canónica $\pi$ es la de menor etiqueta y último cruce de [34, §3]. El déficit de una cadena de peso $W$ es $L-W$. Sea $b=\ell^\delta$, $0<\delta<1/10$. Una fila es evitable si alguna cadena de déficit $\le b$ la omite. Escribimos $V_{r,r'}$ para la evitabilidad de dos filas distintas, posiblemente por cadenas distintas. Para un corte determinista $f$ entre filas y $\ell^{1/8}/2\le h\le 2\ell$, sea $T_f(d)$ la existencia de dos cadenas de déficit $\le d$ que en $f$ pasan a distancia temporal $\ge w_h/\Lambda^3$. Exigimos márgenes de al menos $\ell$ filas para $r,r',f$ y distancia en filas de $f$ a cada una de $r,r'$ mayor que $100m$.

**Proposición 1.** Para todo $\eta>0$,

$$
\Pr(V_{r,r'})\le K b^{10}\ell^{-2},\qquad
\Pr(V_{r,r'}\cap T_f(b))
 \le C_\eta b^{11}\ell^{-2+\eta}/s_h.                 \tag{1}
$$

El primer enunciado no usa $f,h$. Se puede multiplicar el umbral de separación por una constante positiva fija. En la aplicación con $h$ comparable a $\ell$ se pueden imponer márgenes de $10\ell$. La ganancia sobre [E15, (ParS)] es $h^{-1/3}$. Se obtiene conservando un casi empate después de la variación del número de marcas y cambiando luego sólo los relojes de las bandas de omisión.

Usamos como insumos [34, (Dur), (Sep), (AC1), (SP)], [T, (MC)] para el perfil libre, el remuestreo del puente de [34, §§4 y 6.1] y [D, (Par1), (Par2)]. A continuación se detallan las adaptaciones de [E15, §§6,12]. [34, (AC1)] se necesita para el costo uno y, al final, con portadora canónica y costo en una de las caras. Los cambios entre $\ell$ y $\lambda$ sólo afectan constantes. En las longitudes polilogarítmicas se usa (Dur) con el parámetro $\lambda$.

## 2. Qué queda fijo al cambiar una tercera banda

Si $|r-r'|>4m$, tomamos dos bandas disjuntas de $2m+1$ filas, centradas en $r,r'$. En otro caso usamos una de $12m$ filas con ambas a distancia al menos $3m$ de sus extremos. Denotemos la unión por $B$ y su exterior por $\mathcal E$. Reordenamos $r<r'$. Se obtienen listas $\mathcal I_1,\mathcal I_2$, medibles en $\mathcal E$, de intervalos de longitud $\lambda\Lambda^{K_0}$ con las propiedades siguientes.

* Salvo excepción de potencia arbitraria, para **toda** cadena de déficit $\le2D$ su entrada en la primera banda y su salida de la última están en las respectivas listas.
* Si $Z_j$ son sus cardinalidades, $\mathbb E Z_j^p\le K_p$ para todo entero fijo $p$. Lo mismo vale para la entrada a una sola banda de $m$ filas con márgenes $\ge\ell/2$.
* Existe un suceso $\mathcal B$ de ensayos en $B$ con ventanas indicadas por las dos listas tal que
$$
\Pr(\mathcal B\mid\mathcal E)\le K Z_1 Z_2 b^{10}\ell^{-2}.       \tag{2}
$$
En un entorno regular con $V_{r,r'}$ se satisfacen los ensayos en cualesquiera celdas de las listas que cubran los cortes respectivos de los testigos. Si se añaden a lo sumo $D$ marcas fuera de $B$, los ensayos siguen siendo válidos en la nueva caja siempre que sus listas cubran esos cortes. Los umbrales de los gradientes se mantienen en $b,b+1$.

**Verificación de las listas.** Se reemplaza el libre en cada banda de $a$ filas y duración $v$ por $(1+1/D)v+aD$ con las restricciones deterministas de (Dur) en las bandas, el primer prefijo y el último sufijo. El tramo entre bandas, si existe, conserva su libre y no necesita restricción de duración. Las longitudes controladas en filas son $\gtrsim m$ y $2D\le s_{m/10}$ para $\ell$ grande. La sustitución cuesta $\le KD$ simultáneamente. Basta incluso la concentración de las cuentas de cada fila en intervalos de longitud $O(m\lambda)$, pues hay $O(m)$ filas y la cadena puede recoger todo el intervalo en una fila. La cota superior se obtiene sumando las fluctuaciones de las filas a lo largo de una partición del intervalo. Se usa una malla unitaria y redondeo por monotonía. La longitud total de los intervalos de la partición es $v$.

Al optimizar en todos los tiempos salvo la primera entrada $x$, la función sustituta toma la forma $A(x)+F(x)$, donde $A$ es el perfil del primer prefijo, independiente de $F$. La regularidad de las dos vecinas de cada celda se exige como en [E15, §6.1]. Su total de saltos es comparable con la longitud y su desequilibrio es $\le K\sqrt{\lambda\Lambda^{K_0}}$ por (MC). Aquí el factor logarítmico de regularidad se fija antes que $K_0$ y $\lambda\Lambda^{K_0}\ll w_{\lfloor\ell/2\rfloor}$. El corredor del extremo permite ambas vecinas. Retenemos las celdas regulares cuyo supremo dista a lo sumo $H=KD$ del global, con $H$ mayor que el doble del error de sustitución más $2D$. La inversión temporal y de filas da la lista de salida.

Para un número fijo $j$ de índices separados entre sí por al menos ocho, desplazamos a la vez los puentes en las ampliaciones disjuntas de esas celdas. En cada una se transfieren $\lceil2H\rceil+2$ saltos de la segunda vecina a la primera usando las listas uniformes del puente. El piso se respeta por monotonía y el cociente binomial es acotado inferiormente por una constante para $K_0$ grande. Dados los índices y las listas auxiliares, el cambio es inyectivo. El supremo central de cada celda modificada supera ahora el máximo original y fuera de las ampliaciones el perfil es el mismo. Se recuperan los índices salvo multiplicidad acotada eligiendo una celda máxima, eliminando las celdas a distancia $\le3$ de ella y repitiendo. Sólo se elimina una ampliación pertinente por vez. Al sumar sobre las $j$-tuplas se obtiene la cota de momentos factoriales en cada clase módulo ocho y luego la de momentos ordinarios. Esta comparación se hace en la ley ampliada de los puentes, con restricción de piso incluida en el peso, como en (AC1).

**Verificación de (2).** Tomamos la marca a la que llega el salto que cruza cada fila omitida. (Dur) impide saltos de longitud $\ge m/4$ en los testigos, completando cortes con duración cero en un subtramo sin marcas recogidas. Hay marcas a ambos lados y las llegadas están a distancia $\ge c_1m\lambda$ de ambos tiempos extremos de sus bandas. Para un par de celdas exterior fijo, se buscan las llegadas en dos ventanas deterministas de longitud $K\lambda$, usando sólo las bandas de cada una. Para un salto de $i$ a $j$ al tiempo $u$ son necesarios
$$
 A_j(u-)-A_i(u-)\le b,\qquad C_i(u)-C_j(u)\le b+1
$$
en el rectángulo local entre los cortes de su testigo, por reemplazo de prefijo y sufijo. Son sumas de gradientes no negativos. La monotonía de [D, §9] permite reiniciar los gradientes a cero más cerca de la llegada. El suceso $\mathcal B$ es la unión sobre pares de celdas presentes en las dos listas y sobre las posibilidades de saltos. Para un salto largo se exige el ensayo de esa sola llegada dentro de esa unión. Para dos saltos de longitud dos cercanos en una banda común, los gradientes de cada testigo se reinician directamente en los extremos comunes que se especifican abajo. Se exigen en las respectivas llegadas antes de retirar las marcas de Mecke. El alcance máximo desde cada llegada es $3c_1m\lambda/4$, permitido para ambos. No se deduce un ensayo con reinicio lejano de un ensayo con reinicio más cercano. No se vuelve a comprobar que el camino siga teniendo déficit $\le b$ al cambiar otra banda.

Si un salto tiene longitud al menos tres, se exigen tres gradientes por lado en intervalos adyacentes de longitud $c_1 m\lambda/4$. Mecke y (Par1) dan un costo por ventana $\le K b^6\ell^{-2}$. Para dos saltos de longitud dos, en lecturas disjuntas cada test cuesta $\le K b^4\ell^{-2}$ por unidad de tiempo. En una banda común, con $u<v$, $a=v-u<c_1m\lambda/2$, se usa Mecke doble con aumento de dos en los umbrales al retirar las marcas. El intervalo común de reinicio es $[u-c_1m\lambda/4,v+c_1m\lambda/4]$. Se reduce $c_1$ desde el inicio para que esté permitido. En cada exterior se exigen dos gradientes y, si $a\le\lambda$, uno adicional de cota $K b\sqrt{1+a}$ transportado desde la otra llegada. Los pares de gradientes son distintos. El transporte usa incrementos $a+O_{\log}(\sqrt{1+a})$ en cada nivel. Aquí basta la cota por fila de Poisson, usando $O(m)$ filas y la partición del intervalo para la cota superior. La excepción se quita antes de usar independencia. Así, los dos exteriores cuestan juntos
$$
 K b^6\ell^{-2}\min(1,(1+a)/\lambda).
$$
En cada tercio extremo de $(u,v)$ se reinician los dos gradientes de la llegada contigua en sentido opuesto al exterior, a costo $K b^2/(1+a)$ por tercio. Para $a/3<256\cdot 12m$ se aumenta el factor logarítmico y se usa uno. Los intervalos son disjuntos. Se concluye integrando
$$
 K b^{10}\ell^{-2}\lambda
 \int_0^\infty\frac{\min(1,(1+a)/\lambda)}{(1+a)^2}\,da
 \le K' b^{10}\ell^{-2}.
$$
Las otras separaciones temporales admiten intervalos disjuntos de longitud $c_1m\lambda/10$. Las opciones de filas de los saltos y las dos ordenaciones sólo cuestan factores logarítmicos. Esto prueba (2), también cuando las dos celdas proceden de cadenas diferentes. Las excepciones en los cálculos de Mecke se pagan en la ley ordinaria de las bandas, independientemente de las listas. Se pueden incorporar en la definición del ensayo usando directamente las condiciones reiniciadas. Integrando (2) se obtiene la primera cota de (1).

## 3. Mantener un casi empate en la imagen

Sea $U$ la banda de $m$ filas inmediatamente posterior a $f$, disjunta de $B$. En $T_f(b)$ uno de los testigos entra en $U$ en una celda $I=[z,z+m\lambda)$ de una partición fija y dura allí entre $m\lambda/2$ y $2m\lambda$, por (Dur). El otro atraviesa $U$ fuera de $J_I=[z-m\lambda,z+4m\lambda]$ ya que $w_h/\Lambda^3\gg m\lambda$. Los márgenes y (Dur) permiten ese intervalo. Fijemos $I$ y el exterior de $U\times J_I$. Representemos el interior por los primeros $n$ puntos de una lista infinita de puntos uniformes independientes del exterior, con $n$ independiente de la lista de ley de Poisson de media $\xi=5m^2\lambda$. Sea $P_n$ el óptimo sobre las cadenas con entrada en $I$ y duración en $U$ en el intervalo anterior. El óptimo $P_*$ con cruce de $U$ fuera de $J_I$ no depende de $n$. Es necesario $|P_n-P_*|\le b$.

Salvo excepción de potencia arbitraria se tiene $|n-\xi|\le K_1\Lambda\sqrt\xi$. Para cada índice de ese rango fijamos un óptimo con cortes, medible en el exterior y el prefijo de la lista. Cada nuevo punto cae en la fila activa en su instante con probabilidad condicional $\ge1/(10m)$, y todos los puntos favorables se pueden añadir a la vez. Para $l=\lceil m^3 b\rceil$, Chernoff y unión polinómica dan $P_{n+l}>P_n+2b$ simultáneamente, salvo excepción de potencia arbitraria de la lista. Por monotonía hay a lo sumo $l$ índices contribuyentes regulares.

De cada uno usamos las imágenes $n+d$, $1\le d\le\lfloor D\rfloor$. El cociente de pesos de Poisson está acotado inferiormente por una constante, pues $D\Lambda/\sqrt{\xi}=o(1)$. El libre aumenta en a lo sumo $d$. Las cuatro cadenas originales siguen disponibles con déficit $\le 2D$, conservando sus cortes. En particular en la imagen se cumple **también** $T_f(2D)$. Como no se tocó $B$, allí se conserva $\mathcal B$ si las listas de imagen incluyen los cortes requeridos. Finalmente la lista de entrada a $U$ en la imagen debe intersectar $I$. Sea $Z$ el número de celdas de longitud $m\lambda$ intersectadas por esa lista. Se tiene $\mathbb E Z^p\le K_p$ por §2.

Para cada $I$ la multiplicidad inversa por índice imagen es a lo sumo $l$. Se vuelve a la ley original en cada sumando y se suman las $I$. Las excepciones de listas se pagan en esa ley con una unión polinómica. Resulta
$$
\Pr(V_{r,r'}\cap T_f(b))
 \le \frac{C l}{D}\,\mathbb E[Z\,{\bf1}_{\mathcal B}{\bf1}_{T_f(2D)}]
 + O_A(\ell^{-A}).                                                  \tag{3}
$$
La comparación no usa que las listas sean invariantes bajo la adición de marcas.

## 4. Volver a muestrear las bandas de omisión

Dado el entorno de la esperanza de (3), se hace una copia independiente **sólo de $B$**, dejando $\mathcal E$ fijo. El nuevo entorno tiene la ley original. Escribimos $\widetilde T_f$ en ese entorno. Para ambas realizaciones, salvo probabilidad de potencia arbitraria, el libre en cada banda cambiada, en cualquier intervalo de duración $v\le C m\lambda$, pertenece a $[v-KD,v+KD]$. Es la estimación elemental por filas de §2. También se cumple (Dur) para los testigos originales de $T_f(2D)$ y la nueva canónica. Por tanto sus tiempos en las bandas son de ese rango. Pasando la nueva canónica al entorno viejo, con los mismos cortes exteriores a las bandas y reoptimizando dentro de cada una, se obtiene $\widetilde L\le L+KD$. Pasando los dos testigos viejos al nuevo se obtienen pesos al menos $L-2D-KD$. Como $f$ es exterior, sus tiempos en $f$ no cambian. Esto prueba en la ley conjunta
$$
T_f(2D)\ \Longrightarrow\ \widetilde T_f(KD)
$$
fuera de dicha excepción. Se aumenta una vez $K$. Las cotas de excepciones son incondicionales.

Fijado $\eta>0$, se pueden truncar $Z,Z_1,Z_2$ en $\ell^{\eta/8}$ con error de potencia arbitraria en (3), por los momentos de todos los órdenes de §2. Condicionalmente a $\mathcal E$, el nuevo suceso es independiente de los ensayos en las bandas viejas. Con $R=\ell^{\eta/8}$, después de acotar $Z$ por $R$ y retirar su condición y la de regularidad conjunta, la mayoración intermedia es
$$
R\,\mathbb E\left[{\bf1}_{\{Z_1,Z_2\le R\}}
\Pr(\mathcal B\mid\mathcal E)\Pr(\widetilde T_f(KD)\mid\mathcal E)\right]+O_A(\ell^{-A}).
$$
Por (2),
$$
\begin{aligned}
\mathbb E[Z\,{\bf1}_{\mathcal B}{\bf1}_{T_f(2D)}]
 &\le K\ell^{3\eta/8} b^{10}\ell^{-2}
        \Pr(\widetilde T_f(KD))+O_A(\ell^{-A})\\
 &\le K'\ell^{3\eta/8} b^{10}\ell^{-2}\frac{D}{s_h}
       +O_A(\ell^{-A}).
\end{aligned}
$$
Se descartó $Z$ después de acotarlo, antes de la independencia. La última línea es (AC1) con peso uno pues $KD/s_h=K h^{-1/3}$ baja como potencia. Usando (3) y absorbiendo logaritmos se obtiene (1). El segundo cambio de entorno evita tener que conservar un ensayo a cada lado del corte al modificar una cara del libre en (AC1).
## 5. Los dos signos de las excursiones de hasta $\ell$ filas

Fijemos $u=\lceil\ell^{1/8}\rceil$ y $L_0=\lceil\ell\rceil$. Para una omisión canónica $r$ a distancia $\ge 20\ell$ de los bordes, se pide una rival de déficit $\le b$ y un arco entre dos marcas comunes consecutivas con filas $i<r<j$ (extremos ficticios $0,M+1$ admitidos). Se incluye $r$ en $\mathcal X$ si hay tal testigo con $a=j-i\ge L_0$ o con otra fila evitable a distancia $\le6\max(a,u)$ de $r$. Para cada $\epsilon>0$ y $\delta>0$ suficientemente pequeño en función de $\epsilon$,
$$
\mathbb E|\mathcal X|\le C_\epsilon q_M\ell^{-5/6+\epsilon}.       \tag{4}
$$

En efecto, cada fila interior a distancia $\ge\ell$ tiene probabilidad de omisión $\le K/\ell$, usando una banda de $2m+1$ filas con su lista y un único ensayo de dos gradientes por lado con umbral constante. Para $a\ge L_0$ se toma una malla en bloques de $\lfloor h/32\rfloor$ filas en la escala $h\le a<2h$. Como en [D, (AL)], (Sep) en el interior del arco produce un corte determinista de la malla, a distancia $\gtrsim h$ de los bordes, con separación $\ge w_h/\Lambda^3$. Se aplican (Dur) a la canónica y (Sep) a los tramos originales disjuntos en marcas, de déficit local $\le b$. En cada corte se usa (AC1) con portadora canónica, cobrando a un lado por vez las omisiones interiores a distancia $\le3h$. Cada fila se cuenta $O_{\log}(1)$ veces por escala. El costo es $\le K q_M b/s_h$, sumable desde $h\ge L_0/2$ con resultado $\le K q_M b\ell^{-5/6}$.

Para $a<u$ la primera cota de (1) da $K M u b^{10}\ell^{-2}$. Para $u\le a<L_0$ se usan escalas $h\le a<2h$. Dentro de los tramos del arco correspondientes a las fracciones $[1/8,1/4]$, $[7/16,9/16]$, $[3/4,7/8]$ se colocan tres bloques enteros de una malla fija de paso $\lfloor h/100\rfloor$. Por (Sep) hay en cada uno un corte separado. Al menos uno dista más de $100m$ de las dos filas ensayadas. Hay $O_{\log}(1)$ cortes candidatos por fila y $O(h)$ opciones de segunda fila. Ambas filas y el corte quedan a distancia $\ge\ell$ de los bordes. La segunda cota de (1) da por escala
$$
 C_\eta K M h b^{11}\ell^{-2+\eta}/s_h
 \le C_\eta K q_M b^{11}\ell^{-5/6+\eta}.
$$
Esto prueba (4), por ejemplo tomando $\eta=\epsilon/4$ y $\delta<\min(1/100,\epsilon/50)$.

**Ahorro interior.** Sea $J$ un intervalo con márgenes $\ge\alpha M$, $\alpha>0$ fijo. Sea $D_J$ el costo de visitar simultáneamente sus filas, infinito si no se puede. Sean $c_r$ los costos individuales de [E15, §1] y $S_J=\sum_{r\in J}c_r$. En la descomposición entre marcas comunes de $\pi$ y un óptimo de las visitas a $J$, denotemos por $S_e$ la suma de $c_r$ en $J\cap(i,j)$ y por $d_e$ la pérdida del arco. La suma siguiente se pone a cero si la restricción es inviable. Entonces
$$
 \mathbb E\sum_{e:\ j-i\le2\ell}(S_e-d_e)_+
   \le C_\epsilon q_M\ell^{-5/6+\epsilon}.                       \tag{5}
$$
Para un arco positivo, $d_e\ge c_r$ en cada fila asignada porque el injerto aislado la visita, por lo que se requieren al menos dos omisiones. En el evento regular todos los $c_r$ son $\le K$. En efecto se puede insertar una marca de la fila omitida a distancia $O(\Lambda)$ del cruce y suprimir las marcas del intervalo intermedio. Los huecos máximos y la concentración por fila son los de [M, Lema 12.1] con constante ajustable. Por (Dur) en $m$ filas, en un intervalo temporal tan corto la canónica usa a lo sumo $O(m)$ filas, ya que si dos de sus marcas distan más de $m+1$ filas la duración del tramo interior de $m$ filas sería demasiado pequeña. Esta prueba vale también en ventanas polinómicas uniformemente en las cajas de pendiente comparable y altura al menos $\ell$. Por (SP) con exponente $\delta/2$, $d_e<S_e\le K\ell^{\delta/2}\le b$ en estos arcos. Cada omisión cobrada está en $\mathcal X$ y se cobra una sola vez. Aplicando (4) con $\epsilon$ algo menor se obtiene (5).

**Exceso físico.** En el acoplamiento reflejado de [M, §2], para $M=k$, $\lambda=\ell$, $Q=k/\ell$, $k=\ell^{\nu+o(1)}$, $\nu\ge 3$ fijo, se tiene
$$
 \boxed{\ \mathbb E(E_k-S_k)_+
 \le C_\epsilon\big(\ell^{1+\epsilon}+Q\ell^{-5/6+\epsilon}\big).\ }           \tag{6}
$$
La misma demostración vale para cualquier $\nu>1$ fijo con el término de borde escrito. Se trabaja en el evento regular de [M, §12] en el que las rachas de la reparación (12.2) tienen longitud menor que una constante $c_*$ elegida según el grado polinómico y la potencia de excepción. Es suficiente un error $O((kt)^{-6})$ por momentos del total de marcas. Alternativamente, basta usar (Dur) para ver que la longitud de una racha es menor que $m$ para $\ell$ grande. En efecto, si las primeras $m$ filas de una racha van de $i$ a $i+m-1$, sus cortes libres satisfacen $v_{i+j}\le u_{i+j-1}+w$ por ausencia de marcas entre esos dos tiempos cuando el primero es mayor. Por (12.2), $u_{i+j}\le u_{i+j-1}+2w$ y $u_{i-1}\le v_{i-1}$. La duración libre de esas $m$ filas sería $\le2mw$, imposible por (Dur). Se admite $w=K_1\Lambda$ y $m\ll u$. Esto permite también la versión con excepciones de potencia arbitraria.

Descartamos las omisiones a distancia $<20\ell$ de un borde y las de $\mathcal X$. Para cada omisión conservada $r$ se elige un óptimo que visita $r$ y se conserva sólo su arco que la encierra. Su pérdida es $c_r$ por no negatividad de las otras pérdidas y por el propio injerto. Sus extremos son reales. Con $a_r$ su longitud y $d_r=\max(a_r,u)$, se tiene $a_r<L_0$ y no hay otra fila evitable a distancia $\le6d_r$. Por ello el injerto visita todas las filas estrictamente intermedias. Una que faltara sería evitable por el injerto aislado. Los intervalos $[r-2d_r,r+2d_r]$ son disjuntos y la canónica visita en ellos todas las demás filas.

Usamos los cortes libres en la última marca canónica de cada fila visitada antes de la final y repetimos el corte previo en cada omitida. Recogen la misma cadena por maximalidad. En ambos extremos de cada intervalo la reparación (12.2) tiene ese mismo corte. En efecto la cabeza de toda racha mala es una omisión canónica y no hay una a menos de $m$ de tales extremos. En una fila visitada buena con corte libre $<t$ la regla (12.2) usa ese corte. Se coloca entre los dos cortes reparados el tramo canónico con el injerto, saliendo en la última marca elegida de cada fila. Los extremos son compatibles con la concatenación y las marcas adicionales sólo aumentan el peso. Fuera se conserva la reparación. Por [M, prueba de (12.3)], las pérdidas exteriores se cobran sólo a las rachas que comienzan en omisiones descartadas y a sus sucesoras, a costo $O_{\log}(1)$ por racha. Las que pudieran empezar en una conservada y sus sucesoras están dentro del intervalo sustituido. La cadena obtenida es admisible para el plano, también si termina antes de la última fila. De aquí
$$
 E_k\le S_k+K\big(40\ell+2+|\mathcal X|\big)
$$
en el evento regular. Esto y (4) prueban (6). No se ha identificado el defecto del plano con el de imponer todas las visitas.

## 6. Consecuencias y límites de la prueba

Con [E15, (B)] la cota (6) da el signo inferior para la altura hasta $\nu<7/2$, es decir $a<7/9$, en la banda $\nu\ge3$. En efecto $Q\ell^{-5/6}/\sigma=k^{2/3}\ell^{-7/3}$. Para el enunciado bilateral falta el ahorro en arcos mayores y el paso a la caja completa. El precio de (4) se maximiza para los pares a distancia del orden de $\ell$, donde el factor $h/\ell$ en su conteo deja de ser pequeño. La prueba no da una estimación $Q/\ell$.

La revisión debe distinguir la ley de los ensayos locales, la de las imágenes en (3) y la copia independiente de §4. No basta aplicar (AC1) a dos costos situados uno a cada lado del corte. La cuenta de §4 utiliza que el ancho de las bandas de omisión es polilogarítmico en filas.

**Dictamen independiente.** [Revisión 01](revision_01.md) no encontró una falla en (1)–(6) bajo los insumos enumerados. Se incorporaron las precisiones sobre los ensayos de banda común y la factorización condicional. Las reconstrucciones alternativas del dictamen no se necesitan como hipótesis nuevas.
