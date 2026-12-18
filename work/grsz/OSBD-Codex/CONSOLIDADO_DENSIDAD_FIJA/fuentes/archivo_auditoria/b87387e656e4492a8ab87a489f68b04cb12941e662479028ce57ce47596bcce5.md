# Revisión adversarial de la cota exacta para tres geodésicas

**15 de diciembre de 2026. Dictamen favorable.** Revisé [N330, §§1–6](../alternativas/triple_exacto.md), SHA-256 6625494baca9303cdda822f03a9c1a5d79f36156c2a48f8bf2cf009245161a19, contra [N324](../alternativas/columna_gibbs.md), [N327](../alternativas/tres_puentes.md), [N328](disjuntas.md) y [N331](puentes_gibbs.md). Verifiqué las versiones locales en VERSIONES.tsv. No encontré una brecha en la recurrencia ni en su uso de N328. En §5 doy otra justificación del paso a la primera ventana que permite prescindir de la identificación del paisaje extendido para la cota superior completa.

En la ley ordinaria del paisaje dirigido estándar, para tiempos deterministas de diferencia $d>0$ y dos intervalos espaciales de centros deterministas y radios $H,V\ge0$, la conclusión es
$$
 \mathbb P\{\text{tres geodésicas disjuntas dos a dos en el interior}\}
             \le C\,\max(1,Vd^{-2/3})^3\,(Hd^{-2/3})^{3/2}.
$$
Los extremos de cada lado pueden coincidir. Las posiciones testigo se eligen en las ventanas, posiblemente usando todo el paisaje. La constante es uniforme en los parámetros de las ventanas y tiempos, con los factores mostrados. También se puede condicionar por datos independientes que fijen estos parámetros. El enunciado no da uniformidad simultánea sobre centros escogidos mirando el paisaje, ni una cota inferior del mismo orden. La mejora respecto de [Agarwal, Sarkar y Virág, v1, teorema 6.1](https://arxiv.org/pdf/2611.18360v1#page=27) se obtiene sin presuponer ese teorema ni una tasa para OSBD.

## 1. Cuantificadores sobre caminos y losas

En [Dauvergne y Zhang v5, DZ, definición 1.1, (7)](https://arxiv.org/html/2102.00954v5#S1), el dominio consiste en dos vectores del mismo tamaño en orden creciente débil. Las curvas deben tener valores distintos en **cada** tiempo interior. Una familia de testigos se ordena en un solo tiempo interior y la continuidad fija entonces el orden en todo el interior y el orden débil en ambas puntas.

Los [teoremas 1.4, 1.6 y 1.7 de DZ, §§1.5–1.6](https://arxiv.org/pdf/2102.00954v5#page=9) se usan de tres maneras diferentes.

* El 1.4 da continuidad, ley conjunta de hoja extendida a escala $d^{1/3}$ e independencia de las hojas extendidas en intervalos de tiempo abiertos disjuntos. Esto admite compartir una cara temporal. El 1.6 identifica ese proceso con el definido por las longitudes de caminos.
* La primera afirmación de 1.7 da existencia de un optimizador disjunto casi seguramente **para todos los extremos**. La unicidad allí es sólo para extremos prefijados. Basta existencia. Si el déficit es cero y el óptimo se alcanza, cada sumando alcanza su cota escalar. La implicación inversa viene de los testigos mismos. Así $A(h,v)$ es el evento de que el mínimo del déficit continuo en el compacto de extremos sea cero. Lo mismo vale en los intervalos finales que se usarán en la recurrencia.
* La composición múltiple en 1.4 está formulada puntualmente. La prueba de N330 no depende de aplicarla sin más en datos aleatorios. En §5 de N330 alcanza concatenar caminos disjuntos en un corte estrictamente ordenado. La longitud de una concatenación suma las de las partes, porque al refinar una partición por el corte la suma sólo puede bajar y se puede aproximar el ínfimo en cada parte por separado. Para los cortes escalares vale la composición simultánea de [Dauvergne, Ortmann y Virág v7, DOV, definición 10.1, lema 10.8 y teorema 10.9](https://arxiv.org/pdf/1812.00309v7#page=60). El lema incluye la compacidad de los conjuntos de maximizadores con extremos en compactos.

Por [DOV, lema 10.2, pp. 54–55](https://arxiv.org/pdf/1812.00309v7#page=54), se alinean los centros por traslación e inclinación, con corrección afín que telescopa, y se normaliza la duración. Al pasar a $v=\max(1,Vd^{-2/3})$ sólo se agranda la segunda ventana. En la recurrencia ya se parte de $v\ge1$.

## 2. Déficit desde el origen común y eliminación de los recortes

La [proposición 5.9 de DZ, (62), pp. 47–48](https://arxiv.org/pdf/2102.00954v5#page=47) vale simultáneamente para todos los destinos ordenados y todo tamaño. Sólo se usa su identidad de valores, independiente de la segunda afirmación sobre óptimos semiinfinitos. Para tres destinos se minimiza la suma de brechas $g_1(u)+g_2(r)+g_1(w)$ con
$$
             q_1\le u\le q_2\le w\le q_3,\qquad u\le r\le w .
$$
Las restricciones salen de mantener separadas las trayectorias en los tramos horizontales de las líneas 1 y 2. Para los empates también se puede usar continuidad, desplazando los destinos y proyectando las variables de salto en los nuevos intervalos. El déficit pequeño obliga a tres acercamientos en orden débil, sin exigir un espaciamiento mínimo.

El punto delicado al aplicar N328 es que en su §7 se había recortado la amplitud de las puntas y la cota de (Ventanas) no incluye directamente esa amplitud. Para N330 hacen falta sólo los §§1–2 y 5–6 de N328 y el argumento adicional del §2 de N330. Revisé los siguientes pasos.

1. En [Corwin y Hammond v2, CH, definición 2.3 y lemas 2.6–2.7, pp. 6–7](https://arxiv.org/pdf/1108.2291v2#page=6) la condición sobre un conjunto $A$ impone en él tanto el orden mutuo como la barrera inferior. El lema 2.7 permite un conjunto medible, en particular la unión de los dos tramos cerrados exteriores a $I$. La comparación usa extremos estrictamente decrecientes y sobre la barrera, tanto antes como después de elevarlos. La barrera es continua y las aceptaciones son positivas. El [teorema 3.1, p. 12](https://arxiv.org/pdf/1108.2291v2#page=12) da Gibbs para el ensamble parabólico, con varianza dos antes de multiplicar por $2^{-1/2}$.
2. Los controles de N328 §5 sólo usan las cuatro primeras líneas. Para las colas en un punto, en [Dauvergne y Virág v4, *Bulk properties*, teorema 3.1, (5)–(6), p. 11](https://arxiv.org/pdf/1812.00311v4#page=11) se fija la desviación y luego se hace tender el número de líneas a infinito mediante [DOV, teorema 2.1, p. 15](https://arxiv.org/pdf/1812.00309v7#page=15). El rango de desviación permitido allí basta. La cota inferior de aceptación para (O1) requiere sólo huecos $\sqrt r$ tras bajar los extremos. La reflexión da el determinante de no colisión y para huecos iguales el Vandermonde da la potencia $k(k-1)/2\le6$. Con $T=a/(8r)$, la media condicional de la caída libre es $\le a/4$ en el exterior bueno y la varianza $\le 2r$. El exterior excluido cuesta $\le C\exp(-c(aT/r)^{3/2})\le C\exp(-c'a^2/r)$ porque $a/r^2$ está separado de cero. En (O2) el umbral de $B$ absorbe las potencias generadas por la unión diádica. En particular, para $l\ge1$ la parte aleatoria de la oscilación sólo cuesta $\sqrt l$ por una variable con cola gaussiana uniforme, además de un término determinista $O(l^2)$.
3. En (Aceptación), los tramos exteriores bajo la ley de orden completo pesan $Z_I/\mu(N)$ respecto de los correspondientes bajo $\mu$. Al integrar $m_I^9 Z_I^{-1}$ contra la primera ley queda $\mu(m_I^9)/\mu(N)$. La pendiente de las cuerdas no es un obstáculo para (Empuje). La traslación de los dos cortes en el mismo vector mantiene las fluctuaciones en cada tramo y el cociente de densidades se minora con las seis cotas superiores de N328. Se obtiene una cota del exponente de la forma $C_K t^3+C'K^{-1/2}U^2$. El factor de $U^2$ se hace pequeño antes de fijar la longitud máxima $T_*=3(2K+1)^2$. Esto permite un sexto momento uniforme del inverso de $\mu(N)$, sin afirmar un sexto momento de $Z_I^{-1}$.
4. El diámetro aumentado $m_I$ por sí solo no es creciente. Sí lo es su mayorante $1+B_1(t)-f(t)$ con cuarta línea fija. Tras subir los extremos y retirar el orden exterior se toma el valor absoluto del mayorante o su parte positiva para integrar. Se obtiene $C(1+M+y_1-f(S))^9$ en las coordenadas de N328, con todos los momentos. La prueba detallada con $0\le r\le9$ está en [N331 §2](puentes_gibbs.md). Cauchy–Schwarz da una norma tres del promedio condicional ponderado. La independencia para ampliaciones disjuntas se obtiene desintegrando por sus intervalos intermedios. Hölder para a lo sumo tres promedios es suficiente.
5. La fusión de ventanas es determinista para cada lista, preserva el margen uno y deja bloques consecutivos del patrón de huecos. La misma lista final con puntas dadas admite N327 con $c=1/(2T_*)$ tras cambiar las unidades. La amplitud final está acotada por $m_I\ge1$, de modo que $m_I^{3j_I}\le m_I^9$. El producto de los anchos contando las tres pruebas es a lo sumo $\epsilon^3$. Como se conserva el orden completo en los numeradores, el mayorante de N327 es el adecuado. La unión de $O(v^3)$ listas da (Déficit) para todo $\epsilon>0$.

Estos pasos no invocan el corolario 1.3 ni el teorema 3.8 de la nota de densidades de Wiener. Tampoco usan las coberturas de ASV. Se conserva el orden de expectativas necesario para aplicar (Déficit) a un umbral determinista.

## 3. Salida de la primera ventana

Para el control transversal, si
$$
                F_{p,q}(z)= S_{0,t}(p,z)+ S_{t,b}(z,q),
$$
al aumentar ambos extremos la diferencia de las funciones es no decreciente en $z$. Basta el cuadrángulo escalar. Se prueba por intercambio en el primer encuentro de los caminos cruzados, o se pasa la desigualdad cerrada de LPP browniano por [DOV, teorema 1.3](https://arxiv.org/pdf/1812.00309v7#page=3) en una lista densa de extremos y luego por continuidad. Si un maximizador de los extremos menores estuviera por encima del maximizador mayor de los extremos mayores, la diferencia de funciones exigiría que el primero fuera también maximizador de los extremos mayores, contradicción. Para el extremo inferior se usa el argumento simétrico. Esto acota simultáneamente **todos** los maximizadores en una caja por dos pruebas deterministas, aun habiendo empates.

La traslación y cizalla eliminan el segmento recto. La cota de [DOV, lema 2.4, p. 16](https://arxiv.org/pdf/1812.00309v7#page=16) vale para toda distancia. El cambio de escala y el encadenamiento de N324, justificados en [N331 §3.2](puentes_gibbs.md), valen también para la fila por la simetría de DOV. En un anillo con radio exterior $a=2^{j+1}Rt^{2/3}$ el costo de la parábola es al menos $a^2/(4t)$. Al dividir por $\sqrt a$ queda una constante por $(2^jR)^{3/2}$. La suma de las colas gaussianas de los dos módulos es $\le Ce^{-cR^3}$ para $R$ grande. No se usa independencia dentro del anillo ni se introduce un factor dependiente de la posición de los extremos. Con esto queda (Transversal).

Comprobé los factores de (Salida) con $x=hv^2\le1/8$, $h>0$. Se tiene $t_0 v^3=x^{3/2}<1/4$, $1/(8v^3)<t_J\le1/(4v^3)$ y
$$
 H_j/t_j^{2/3}=M2^{j/6},\qquad
 \frac{H_j-h/2-H_{j+1}/2}{t_j^{2/3}}
       \ge (1-2^{-1/6}-1/(2M)) M2^{j/6}.
$$
Por tanto el margen para el control transversal del punto medio es positivo y de orden $M2^{j/6}$ con constante independiente de $M$ grande. En el extremo superior $j=J$ se puede restar $h+vt_J\le2t_J^{2/3}$. La cota $(2^J)^{-N/6}\le C_N x^{N/4}$ es correcta.

Si falla $U_j$ y vale $U_{j+1}$, se toma un corte fallido $z$ y un óptimo adicional $u$ entre ese corte y el final, en tiempo $t_{j+1}$. Al componer, el valor vía $z,u$ coincide con el óptimo total y no puede aumentarse sustituyendo el tramo inicial por el óptimo de $p$ a $u$. Así $u$ es un corte total y $z$ es un óptimo a tiempo medio en la losa inicial correspondiente. En particular $|u|\le H_{j+1}$. Este argumento usa sólo composición simultánea escalar. El evento $B_j$ de la prueba local puede medirse con las dos hojas de $[0,t_j]$ y $[t_j,t_{j+1}]$. Para exigir igualdad con el óptimo se puede comparar con todos los competidores racionales, maximizando en compactos y agotando la región $|z|>H_j$ con margen positivo.

La inclusión usada es entonces
$$
  A\cap U_j^c\cap U_{j+1}\ \subset\ B_j\cap A'_{j+1}.
$$
El lado derecho tiene probabilidad producto por independencia de las hojas de intervalos abiertos disjuntos. Se descarta $U_{j+1}$ antes de calcular el producto. Si se usara el mero evento $U_j^c$ como primer factor no habría esa independencia. La unión sobre el último fallo o el fallo de $U_J$ da exactamente (Salida).

## 4. Interior y cierre

En la primera losa de longitud $t_0=h^{3/2}$, las escalas espacial y vertical son $h$ y $\sqrt h$. El par de supremos dividido por $\sqrt h$ de N330, líneas 101–108, tiene una ley fija a $M$ fijo. Es finito por continuidad. Así $\varepsilon_M(K_0)\to0$ sin exigir una tasa. La independencia de la losa restante sí vale después de descartar $U_0$ y reemplazar $A$ por $A'_0$ en el término con $E^c$.

En el término bueno hay que comparar dos cortes diferentes. Para la diferencia $S(0,q_i)-S(p_i,q_i)$ interesa el corte óptimo desde cero a $q_i$, que también cubre $U_0$. Usándolo como competidor desde $p_i$ se paga a lo sumo $2K_0\sqrt h$. Para el término triple se conservan los cortes **de los testigos**, estrictamente ordenados porque $t_0$ es interior. La concatenación con el óptimo múltiple inicial es admisible incluso si hay empates en $p$ o $q$. La contribución restante es a lo sumo $(3+1)K_0\sqrt h$. De ahí el factor $3\cdot2+4=10$. Se aplica (Déficit) en ley ordinaria a ese umbral, descartando el evento bueno de la primera losa. Esto prueba (Interior).

El parámetro de la recurrencia vale exactamente
$$
          x_i=M2^{5i/6}(1-t_i)^{-2}x .
$$
Como $(1-t_i)^{-2}\le16/9$ y $M\ge2$, todos los parámetros de la derecha caen en una región ya cubierta por la inducción descendente. Con $N=18$ la serie de (Salida) tras dividir por $x^{3/2}$ es una constante por $\sum_{j\ge0}2^{-7j/4}$. El término terminal lleva $x^{N/4-3/2}=x^3$. Se puede, en ese orden, fijar $M$ por el coeficiente $O(M^{3/2-N})$, fijar $K_0$ por $M^{3/2}\varepsilon_M(K_0)$ y tomar $C_0$ suficientemente grande para la parte libre y para $x\ge1/8$. La inducción se hace sobre las franjas $[2^{-k-1}/8,2^{-k}/8]$ consecutivas, uniformemente en $v$. El caso $h=0$ sigue por inclusión. No se presupone acotación del cociente que se trata de demostrar.

## 5. Otra prueba del paso de la primera ventana sin identificar el paisaje extendido

La siguiente variante permite comprobar el exponente incluso si se deja en suspenso la identificación de DZ 1.6 y la existencia simultánea de optimizadores múltiples de DZ 1.7. Se conservan los insumos para el paisaje **ordinario** y para las primeras líneas del ensamble de Airy. Se usan valores triples auxiliares sólo desde el origen común y sólo en un conjunto numerable de tiempos. No se les atribuye ninguna convergencia de sus optimizadores.

### 5.1. Acoplamiento auxiliar por filas disjuntas

Fijemos $h,v$ en la región de la recurrencia. Sea $\mathcal T$ un conjunto numerable denso de $[0,1]$ que contiene $0,1,t_0,\ldots,t_J$, una sucesión determinista $b_k\uparrow1$ en $[1/2,1)$ y todas las subdivisiones diádicas de $[t_0,b_k]$. Las ventanas son deterministas. Usamos $n$ brownianos bilaterales independientes de varianza uno en el modelo finito, numerados en el orden de [DOV, (9)–(12), pp. 12–13](https://arxiv.org/pdf/1812.00309v7#page=12). Se permiten saltos en la abscisa inicial. Para una trayectoria desde $(x,\ell)$ a $(y,m)$ se toma $\pi(x^-)=\ell$, $m\le\pi(x)\le\ell$ y $\pi(y)=m$, con índices no crecientes y trayectoria continua por la derecha. Esta es la convención formal de [DZ, comienzo del §2](https://arxiv.org/html/2102.00954v5#S2) y la que usa DOV en el lema 5.1. La lectura textual de [DOV, p. 11](https://arxiv.org/pdf/1812.00309v7#page=11) da $\pi(x)\ge\ell$, incompatible con los saltos iniciales si se toma literalmente.

Para $a<b$ en $\mathcal T$ pongamos $a^{[n]}=\lfloor an\rfloor/n$, $b^{[n]}=\lfloor bn\rfloor/n$ y $d_n=b^{[n]}-a^{[n]}$. Usamos sólo las filas
$$
          n-\lfloor an\rfloor,\ n-\lfloor an\rfloor-1,\ldots,
                 n-\lfloor bn\rfloor+1
$$
entre las abscisas $a^{[n]}+2pn^{-1/3}$ y $b^{[n]}+2qn^{-1/3}$. Esta convención deja conjuntos de filas disjuntos en losas sucesivas. Al concatenar en la abscisa correspondiente al corte se baja el índice en una unidad, con peso cero. Para el valor escalar se resta $2d_n\sqrt n+2(q-p)n^{1/6}$ y se multiplica por $n^{1/6}$. Para el triple desde $a=p=0$ hasta un vector $q$ se suma el centrado de los tres escalares. Esos centrados son aditivos en cada concatenación. Se considera cada lista finita de coordenadas para $n$ suficientemente grande, de modo que haya al menos tres filas por intervalo y todos los inicios precedan a todos los finales en cada losa. Para fines de ajuste en un conjunto numerable se pueden asignar ceros provisionales a las coordenadas aún no definidas.

* Para la hoja escalar $S^n_{a,b}$, al dividir las abscisas relativas por $d_n$ y tomar $m=nd_n$ filas, se obtiene el modelo de [DOV, teorema 1.3, pp. 3–4](https://arxiv.org/pdf/1812.00309v7#page=3) en las posiciones $d_n^{-2/3}p,d_n^{-2/3}q$. La escala de altura tras el centrado es $d_n^{1/3}$. Por tanto cada marginal de hoja escalar converge a la de la losa correspondiente.
* Llamemos $T^n_b(q)$ al valor triple desde el origen común. Por [DOV, proposición 4.1, lema 5.1 y (25), pp. 23–26](https://arxiv.org/pdf/1812.00309v7#page=23), se reemplaza el ambiente desde cero por su transformado de RSK y se usan solamente las tres primeras curvas hasta el primer destino. Después sólo se salta hacia índices menores. Los saltos iniciales no cuestan nada y los tres restantes dan el mínimo de (Brechas) de N328. Así, simultáneamente con el escalar desde cero, el triple es un funcional continuo de las tres primeras curvas en los compactos necesarios. Por [DOV, teorema 2.1](https://arxiv.org/pdf/1812.00309v7#page=15), en el límite para cada $b\in\mathcal T$ positivo la curva escalar desde cero es la primera línea y el déficit
$$
           D_b^0(q)=\sum_i S_{0,b}(0,q_i)-T_b(q)
$$
tiene la representación de tres brechas en las líneas del ensamble a escala $b^{1/3}$. La convergencia de los mínimos para destinos móviles sigue aproximando los tiempos factibles por proyección sucesiva de $u,w$ en sus intervalos y luego de $r$ en $[u,w]$. En particular $T_b$ es continuo en el vector $q$, también en la frontera de la cámara. Se aplica el cálculo de N331 §§1–2 a esas líneas usando la fórmula finita anterior. Para $b\in\mathcal T\cap[1/2,1]$ queda
$$
       \mathbb P\{\min_{q\in[-v-1,v+1]^3_{\le}} D_b^0(q)
                       \le\epsilon\}
              \le C v^3\epsilon^3 .
 \tag{Auxiliar}
$$
El radio normalizado es $(v+1)b^{-2/3}$ y el umbral $\epsilon b^{-1/3}$, de donde la uniformidad.

Para construir todo conjuntamente basta tomar las coordenadas espaciales racionales de todas esas hojas y triples. Son ajustadas en el producto numerable por ajuste marginal, escogiendo un compacto por coordenada con fallos sumables de suma arbitrariamente pequeña. En una subsucesión convergente cada hoja y cada triple admite extensión espacial continua por su ley marginal. Las losas escalares en intervalos abiertos disjuntos son independientes por la convención de filas. El par $(S_{0,t_0},T_{t_0})$ es asimismo independiente de **toda** la colección de hojas escalares posteriores a $t_0$.

La ley conjunta de las hojas escalares es la del paisaje ordinario restringido a $\mathcal T$. En efecto, para cada partición finita en tiempos de $\mathcal T$, la hoja de un intervalo que agrupa varias piezas domina la suma por cualquier elección racional de los cortes. Esta desigualdad cerrada pasa al límite desde la concatenación finita. Al tomar el supremo racional resulta la composición de las hojas escalares de las piezas, por continuidad. Este supremo tiene la misma ley marginal que la hoja grande por la definición del paisaje y la independencia de las piezas. Una variable real que domina casi seguramente a otra de la misma ley coincide con ella casi seguramente. Se obtiene igualdad simultánea en coordenadas racionales. De este modo, para cualquier lista finita de tiempos, las leyes de las evaluaciones escalares conjuntas son las del paisaje. Por densidad y continuidad se recupera una versión del paisaje ordinario completo. La independencia del par de la primera losa y del paisaje ordinario posterior se preserva al extender por continuidad.

### 5.2. Desigualdad de concatenación

Para una partición $t_0=a_0<a_1<\dots<a_m=b$ de tiempos en $\mathcal T$ tomemos vectores **estrictamente** crecientes $z^j$ de tres componentes. Requerimos, para cada tramo $[a_j,a_{j+1}]$ y cada par de índices vecinos, que en la hoja escalar la suma con las parejas en orden sea estrictamente mayor que con las dos salidas intercambiadas. Entonces, casi seguramente a la vez para todas esas elecciones que satisfacen el requisito,
$$
 T_b(z^m)\ \ge\ T_{t_0}(z^0)
                 +\sum_{j=0}^{m-1}\sum_{i=1}^3
                    S_{a_j,a_{j+1}}(z_i^j,z_i^{j+1}) .
 \tag{Concatenar}
$$
Para coordenadas racionales, un fallo junto con todas las desigualdades estrictas es abierto en una lista finita de evaluaciones. En el modelo finito tiene probabilidad cero para $n$ grande. En efecto, dos óptimos vecinos no pueden encontrarse ni siquiera en sus gráficos con los saltos verticales rellenados, pues se podrían permutar sus continuaciones con la misma suma. La orientación de las entradas y salidas ordena entonces las tres trayectorias y separa también la primera de la tercera. Se concatenan en cada corte con el óptimo triple inicial, o con una sucesión que se aproxima a su valor.

Para precisar la disjunción finita, mientras dos caminos se encuentran en el mismo bloque de filas se conserva el orden de [DOV, §2.1, p. 13](https://arxiv.org/pdf/1812.00309v7#page=13). Cuando se encuentran en bloques distintos, el de índice de trayectoria menor ya avanzó al bloque de filas de numeración menor, pues todas las abscisas de corte están estrictamente ordenadas. La continuidad por la derecha de los caminos finitos da la desigualdad también en un corte interior. Esta comprobación es la razón para no duplicar la fila común. El centrado aditivo preserva la desigualdad.

Por Portmanteau el fallo tiene probabilidad cero en el límite. Se toma la intersección numerable sobre todas las listas racionales y todas las particiones finitas con cortes en $\mathcal T$ y luego se extiende por continuidad a los vectores reales con las pruebas estrictas. Esta última extensión permite usar después las posiciones de caminos aleatorios sin estimar una probabilidad condicional a esos caminos.

### 5.3. Recorte temporal y paso a los testigos

En el paisaje ordinario el evento de existencia de caminos de $A$ es universalmente medible sin la caracterización por déficit. Se proyecta una condición boreliana sobre extremos y curvas continuas. Para geodésicas bastan las particiones en tiempos densos y para la disjunción se exige separación positiva en cada compacto interior de una exhaustión numerable. En particular $A'_0$ es medible en la completación del paisaje posterior y la independencia ya probada se aplica. Esta observación vale en cada losa de la recurrencia.

En (Interior) definimos ahora $E$ con el triple auxiliar $T_{t_0}$ en lugar del valor del paisaje extendido. Las dos marginales de los supremos normalizados dependen sólo de $M$ y dan $\mathbb P(E^c)\le\varepsilon_M(K_0)\to0$ por unión, sin necesidad de identificar su ley conjunta. Se mantiene la independencia respecto de $A'_0$.

Tomemos testigos $\pi_i$ de $A$ en el evento $U_0\cap E$ y pongamos $z_i=\pi_i(t_0)$, $q_i^k=\pi_i(b_k)$. En $[t_0,b_k]$ hay una separación mínima positiva entre curvas vecinas para cada $k$ fijo. En todas las subdivisiones diádicas suficientemente finas de ese intervalo las posiciones de las tres geodésicas cumplen las pruebas estrictas de (Concatenar). En efecto, para entradas $x<x'$ y salidas $y<y'$ en un tramo de longitud $r$, la parte parabólica de la diferencia cruzada es
$$
                     2(x'-x)(y'-y)/r .
$$
El producto de las dos separaciones tiene cota inferior positiva para las posiciones indicadas en el compacto. Los cuatro términos compensados son uniformemente $o(1/r)$ por [DOV, corolario 10.7, p. 59](https://arxiv.org/pdf/1812.00309v7#page=59), en cualquier caja acotada que contenga las curvas. Se toma una colección numerable de cajas crecientes.

También se puede obtener la última prueba estricta sólo con el cuadrángulo y las colas de un punto. Para cada rectángulo espacial fijo de lados positivos con vértices racionales, la probabilidad de que falle el signo estricto en algún tramo de una partición regular de paso $r$ es $\le C r^{-1}\exp(-c/r^2)$, con constantes del rectángulo y del intervalo. Se aplican [DOV, teorema 2.3](https://arxiv.org/pdf/1812.00309v7#page=15) y la escala $r^{1/3}$ a cada uno de los cuatro términos que podrían cancelar una fracción fija de $1/r$. Se suma sobre niveles diádicos, se intersecta sobre rectángulos racionales y sobre $k$. En una caja de posiciones acotadas, todo rectángulo de lados separados de cero contiene uno de una lista finita de rectángulos de una malla racional suficientemente fina. La diferencia cruzada es aditiva por subdivisión y no negativa en cada parte, así que hereda el signo estricto.

Al aplicar (Concatenar) y sumar por optimalidad escalar de las restricciones,
$$
              T_{b_k}(q^k)\ge T_{t_0}(z)
                          +\sum_i S_{t_0,b_k}(z_i,q_i^k) .
$$
En consecuencia
$$
 \begin{aligned}
 D_{b_k}^0(q^k)
 &\le \sum_i\big[S_{0,b_k}(0,q_i^k)-S_{0,b_k}(p_i,q_i^k)\big]\\
 &\qquad +\sum_i S_{0,t_0}(p_i,z_i)-T_{t_0}(z) .
 \end{aligned}
$$
El segundo renglón es $\le4K_0\sqrt h$. El primero converge por continuidad **escalar** a la suma en el tiempo uno, acotada por $6K_0\sqrt h$ usando $U_0$ exactamente como en §4. Para todo $k$ suficientemente grande las salidas $q_i^k$ pertenecen a $[-v-1,v+1]$. Se concluye la inclusión
$$
 A\cap U_0\cap E
   \subseteq \liminf_k
         \left\{\min_{q\in[-v-1,v+1]^3_{\le}}D_{b_k}^0(q)
                             \le11K_0\sqrt h\right\}.
$$
Se usa $K_0>0$ y $h>0$. Por Fatou y (Auxiliar) el costo es $\le C K_0^3 v^3 h^{3/2}$. La inclusión es trayectoria por trayectoria, sin elegir un testigo medible ni suponer continuidad temporal de los triples auxiliares. Permite el contacto de las curvas en el destino final. El término con $E^c$ y el resto de la recurrencia son los de §§3–4. Con ello se vuelve a obtener (Triple) sin el teorema de identificación de DZ ni una aproximación de geodésicas aleatorias por geodésicas finitas.
