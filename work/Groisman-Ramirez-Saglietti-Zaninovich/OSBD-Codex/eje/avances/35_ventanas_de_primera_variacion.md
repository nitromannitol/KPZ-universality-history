# Una inserción de alcance finito entre dos perfiles libres

**13 de diciembre de 2026.** Se prueba la estimación de primera variación para un modelo recortado, **bajo** las condiciones de ajuste de [34, (6)]. Se justifica la elección de las ventanas de remuestreo y la separación de las restricciones exteriores. Las escalas de las dos franjas se toman iguales en las unidades normalizadas. No se han verificado las hipótesis de recorte y ajuste para OSBD.

## 1. Hipótesis

Se usa $N$ grande, con $K$ factores polilogarítmicos distintos de una línea a otra como en [30, §1]. Primero se toma suficientemente grande el número de filas de cada franja según $N$. Las dos caras libres independientes de [31, §1] se escriben, en las unidades de la celda de [34],
$$
 H(x)=N H_0(x/N^2),\qquad C(x)=N C_0(x/N^2),\qquad
 Y=H+C,\quad W=H-C.
$$
Los perfiles de entrada de $H_0,C_0$ son los de [31], deterministas o condicionados de antemano, con soporte en las ventanas allí especificadas. Las dos primeras líneas y los máximos hasta la segunda se reescalan igual. Trabajamos en un intervalo $I$ con puntas enteras y longitud $\le K N^2$. Los datos de [30]–[31] estarán disponibles en una ampliación por $4N^2$ a ambos lados. Pedimos el siguiente margen terminal, que corresponde a colocar las puntas lejos de los maximizadores para los perfiles de interés,
$$
 \Pr\left\{\max_{\{x\in I:\ {\rm dist}(x,\partial I)\le 2N^2\}}Y(x)
                            \ge\max_I Y-2\right\}\le N^{-A}.      \tag{1}
$$
Basta tomar $A$ fijo suficientemente grande según los exponentes de la hipótesis de distancia más abajo. Alternativamente se puede considerar sólo la suma de los términos con marca a distancia $\ge 2N^2$ en §2, sin exigir (1).

Sean $P,Q$ dos leyes de núcleos $D$ en $\mathbb R^2$, independientes conjuntamente de ambas franjas y de sus entradas, e invariantes por traslación simultánea. En cada ensayo se conserva la ley elegida del núcleo al condicionar en las entradas y las dos franjas, como precisa [revisión de 35, §6](revision_35.md). Sus máximos sobre intervalos compactos son medibles frente a perfiles continuos. Supongamos

* $D(u,u)\ge-\delta/8$, $D(u,v)\le\delta/8$ y $D(u,v)=-\infty$ para $|u-v|>\rho$, con $0<\rho\le\log(2+N)^{-4}$. Las restricciones a cuadrados sobre intervalos separados por distancia $\ge 1$ son independientes conjuntamente para cualquier familia finita de tales intervalos.
* En todo intervalo de longitud entera $l\ge1$ se tiene [34, (1)] con lado derecho $d(1+l)^p$, $p\ge0$ fijo. Se usa [34] con $\alpha=p$ y $\delta>0$ fijo suficientemente pequeño para esa nota y §3 de la presente. Si se necesita, multiplicar $d$ por una constante según $p$. Las dos constantes de [34, (6)] se anulan para las leyes de las restricciones.

**Conclusión.** Uniformemente sobre umbrales reales $b$ y perfiles en estas condiciones,
$$
 \left|(\mathbb E_Q-\mathbb E_P)
       \left(\sup_{u,v\in I}(H(u)+D(u,v)+C(v))-b\right)_+\right|
                               \le K d\, N^{-2}.                 \tag{2}
$$
Las esperanzas incluyen ambas caras. Si las alturas de los perfiles de entrada son aleatorias y no integrables, se interpreta la diferencia condicionando primero en los perfiles. La constante puede depender de los exponentes fijos. Se toma por ejemplo $A>30+4p$ en (1).

## 2. Partición por la holgura y marca

Fijados los dos perfiles comparamos las funciones de distribución del máximo con nivel $t$, e integramos con signo opuesto en $t\ge b$. Sea
$$
                       X=t-Y-\delta.
$$
Así $H(u)+D(u,v)+C(v)\le t$ equivale a la segunda línea de [34, (2)]. Las celdas son los intervalos $[i,i+1]$ de extremos enteros dentro de $I$. La celda es libre si $\min X\ge0$ sobre ella. Las series son las componentes consecutivas de celdas no libres. Si $X<-2\delta$ en algún punto, el ensayo completo falla por la diagonal. En el resto cada serie satisface la primera línea de [34, (2)].

Exceptuando una probabilidad arbitrariamente pequeña en potencias de $N^{-1}$, se tiene
$$
           |W(v)-W(u)|\le \delta/2\qquad (|v-u|\le\rho).         \tag{3}
$$
En efecto por [30, (1)] basta el módulo de movimientos de varianza dos y derivas acotadas por $K/N$ en las unidades presentes. Se cubre por intervalos de longitud $2\log(2+N)^{-4}$ y se usa reflexión. En (3), para cualquier subintervalo compuesto de celdas completas, la función de distribución del máximo es el producto de las probabilidades de los ensayos internos a las series si $\min X\ge-2\delta$, y cero en caso contrario. Para ver esto, las series deben satisfacer $X\ge-\delta-\delta/8$ por la diagonal. Para un par con un punto libre y el otro cumpliendo esa condición, el miembro derecho del ensayo es $\ge 2\delta-\delta-\delta/8-\delta/2>\delta/4$. Dos series distintas están separadas por una unidad y usan restricciones independientes. El caso sin series da el producto vacío. Las celdas que se tocan sólo en un extremo son compatibles con esta lectura.

Telescopemos de izquierda a derecha en el sentido de dejar $P$ antes de la marca y $Q$ después. Definimos para **todos** los perfiles $\mathcal D_i(t)$ por las siguientes reglas. Es cero si $\min_I X<-2\delta$ o si no comienza una serie en $i$. En otro caso es el producto de probabilidades internas con las leyes anteriores y con la diferencia $Q-P$ en la serie que comienza en $i$. Sea
$$
                       V_i=\int_b^\infty\mathcal D_i(t)\,dt.
$$
Se tiene la cota determinista
$$
                      |V_i|\le C d(1+|I|)^{p+1}.                \tag{4}
$$
En efecto el nivel $t$ se particiona en a lo sumo $C(1+|I|)$ intervalos por los máximos de $Y$ en las celdas más $\delta$, por la condición global de mínimo y por $b$. En cada intervalo la partición en series es fija. Los factores de probabilidad restantes forman entonces una función monótona entre cero y uno, y la integral de la diferencia de funciones de distribución de la serie en cualquier subintervalo se acota por $2d(1+|I|)^p$ como en [34, §1]. Integrar por partes da (4). La misma cota, salvo el factor del número de cortes adicionales, sirve con restricciones en $t$ por intervalos o por clases de la partición. Todo $t$ que contribuya cumple además
$$
                \max_I Y-\delta\le t
                   <\max_{[i,i+1]}Y+\delta.                     \tag{5}
$$
El intervalo efectivo tiene longitud $\le2\delta$.

En (3) la suma de los $V_i$ da la diferencia buscada salvo el signo. En el complemento, para esa diferencia condicionada se usa $d(1+|I|)^p$ por hipótesis y para cada término (4). Esto cuesta $\le d N^{-4}$ eligiendo la potencia de fallo grande. También se pueden omitir las marcas con celdas dentro del margen (1) por (4)–(5). En el argumento que sigue basta que la celda restante tenga margen $2N^2-2$.

## 3. Control en una ventana muy corta

Con probabilidad de fallo arbitraria, para **todo** nivel $t$ ninguna serie con (5) y $\min X\ge-2\delta$ tiene más de $J=K$ celdas. Se puede tomar $J$ una potencia entera redondeada de $\log(2+N)$ tan grande como sea necesario. Probemos una versión más local. No existen $J$ celdas consecutivas con todos sus máximos de $Y$ en un intervalo de longitud $2\delta$.

Por [30, (1)] se puede escribir en el evento de comparación, usando los movimientos inferiores orientados en cada franja,
$$
                         Y=B_0+T_1+T_2
$$
salvo constantes, donde $B_0$ es browniano de varianza cuatro y deriva de tamaño $\le K/N$, y cada $T_i$ es monótono en alguna de las dos orientaciones. Las dos elecciones auxiliares son independientes entre franjas. No se necesita independencia entre los $T_i$ y $B_0$. En cualquier intervalo de $J$ celdas, la variación total de los $T_i$ juntos es a lo sumo $K'\sqrt J$ salvo fallo arbitrario, con $K'$ que se puede fijar antes de la potencia de $J$. En efecto se acota por los incrementos de las diferencias entre los movimientos superiores e inferiores de cada franja, usando colas gaussianas y una unión sobre los intervalos. El término de deriva $KJ/N$ es despreciable.

Agrupemos celdas en pares adyacentes disjuntos. En todos menos $K'\sqrt J/\delta$ de los pares la variación total de los $T_i$ es $\le\delta$. En esos pares los dos máximos de $B_0$ en celdas distintas deberían diferir en módulo a lo sumo $3\delta$. En cada par esto cuesta $\le C\delta$: dados los incrementos en la primera celda, el máximo relativo en la segunda tiene densidad acotada para $N$ grande por reflexión con deriva acotada. Los eventos de los pares son independientes, pues sólo usan sus respectivos incrementos. Para $J$ suficientemente grande al menos $J/3$ pares deberían pasar. La unión sobre subconjuntos cuesta $\le 2^J(C\delta)^{J/3}$ por intervalo. Tomando $\delta$ pequeño y $J$ grande resulta lo pedido.

Para perfiles que cumplen este control y (3) mejora (4) a
$$
                              |V_i|\le K d.                      \tag{6}
$$
En efecto, fijada la longitud $l\le J$ de la serie en $i$, los niveles que imponen esa serie, las dos celdas libres a sus lados cuando existen, $\min X\ge-2\delta$ y $t\ge b$ forman un intervalo. En él los productos de las series anteriores y posteriores se pueden leer como las funciones de distribución de los máximos correspondientes en la parte izquierda hasta $i$ y la parte derecha desde $i+l$, respectivamente. Las celdas libres adyacentes pertenecen a esas partes. Se usa (3) por separado en cada una. Se ponen factores uno para partes vacías. El producto es monótono en ese intervalo. Se paga $C d(1+l)^p$ por la integración de §2. Sumar en $l$ da (6). Esta mejora evita que el número de cambios lejanos en la partición cueste una potencia al tratar las ventanas fallidas.
## 4. Mayor ventana apta para el remuestreo

Fijemos una marca restante $i$. Usemos radios enteros $q=q_0,2q_0,4q_0,\ldots\le N^2/4$, con $q_0$ polilogarítmico suficientemente grande y $q_0\gg J$. Se detallan los tamaños necesarios en §5. Escribamos $I_q=[i-q,i+q]$. En cada cara, y en su orientación de lectura, sean $A_1,A_2,X_2$ los objetos de [31, §1] en las unidades actuales. Para la primera sea $U=H-A_1$ y sea $u$ su valor en el comienzo de $I_q$. Se dice que la cara pasa en $q$ si

1. $U$ es constante en $I_q$.
2. La cuerda de $A_1$ entre las puntas de $I_q$ está en todo ese intervalo a altura por lo menos $D_0\sqrt q$ sobre
$$
                         \max(A_2,X_2-u),
$$
con $D_0$ una potencia suficientemente grande del logaritmo.

Se hace la misma prueba en la otra cara, leyendo al revés y sustituyendo $H$ por $C$. Se selecciona el mayor $q$ en que ambas pasan, si existe.

### 4.1. Ley condicionada

Para un radio determinista $q$ se fijan en ambas franjas todas las líneas desde la segunda, y la primera fuera del interior de $I_q$, incluidas sus puntas. Esto fija $X_2$ en las dos caras y $u$ en cada una, por la representación ordenada de [31]. Por [28, §1] y [31, (1)], la condición 1 se obtiene imponiendo a la primera línea el piso $X_2-u$ además de $A_2$. En la segunda condición sólo figuran los datos fijados. **Bajo** la condición 1, el perfil y el regulador $U$ fuera de $I_q$ se reconstruyen con el valor constante en la ventana y la recursión de máximos al salir. En la comprobación de cualquier radio mayor, la condición 1 se puede decidir entonces desde el exterior y las dos puntas, y la condición 2 también. Así el evento de selección de $q$ es, sobre las dos constancias, un evento exterior. No se condiciona en la ubicación del máximo ni en el resultado de ningún ensayo de nivel.

Resulta que dados los exteriores y la selección de $q$, las leyes internas son dos puentes independientes de varianza dos condicionados a los pisos indicados, más las constantes correspondientes para obtener $H,C$. Se usa un condicionamiento de probabilidad positiva cuando la cuerda tiene el margen prescrito. Los eventos de mero toque se pueden descartar como en [28, §2], o mantener la desigualdad débil para el segundo piso. La probabilidad de rechazo de los puentes sin pisos es $\le C e^{-cD_0^2}$ por reflexión. Al calcular $V_i$ podemos usar los dos puentes sin pisos con error $C d(1+|I|)^{p+1} e^{-cD_0^2}$ por (4). La cota se aplica incluso a los puentes rechazados en la comparación en variación total.

### 4.2. Costo de seleccionar el radio

Podemos usar simultáneamente las oscilaciones $\le K_0\sqrt q$ en $I_q$ de $H,C$ y las dos primeras líneas de ambas caras, y en la celda marcada a escala uno, salvo fallo arbitrario. Se usan [30, (1)], [31, §2.1] y la unión polinómica. Si las dos caras no pasan en un radio, en alguna de ellas hay un punto del intervalo donde
$$
                    \min(A_1-A_2,H-X_2)\le K\sqrt q              \tag{7}
$$
o la correspondiente expresión para $C$. Si falta constancia se usa [31, (1)] para tener un punto de igualdad $H=X_2$. Si falla la cuerda bajo constancia, su diferencia con $A_1$ es $\le K_0\sqrt q$ y se usa el piso causante del fallo.

Si no hay selección y $V_i\ne0$, por (5) la celda marcada contiene un punto a distancia vertical $\le 2\delta$ del máximo. La falla en $q_0$ y (7) permiten usar [31, (6)] con $r=\sqrt{q_0}/N$, dando probabilidad $\le K q_0^2/N^4$ más fallos arbitrarios. El horizonte de una unidad de las coordenadas de [31] entra en $I$. Por (6), y por (4) para los fallos arbitrarios, el aporte esperado sin selección es $\le K d/N^4$.

Para una selección en $q$ pongamos $Y_-=Y(i-q)$ y exijamos, antes de remuestrear, las condiciones exteriores
$$
 \begin{split}
      &\max_{I\setminus{\rm int}(I_q)}Y\le Y_-+D_1\sqrt q,\\
      & |H(i+q)-H(i-q)|+|C(i+q)-C(i-q)|\le D_1\sqrt q,
 \end{split}                                                     \tag{8}
$$
con $D_1$ polilogarítmico mayor que $4K_0+4$. Si fallan y hay contribución, se ha perdido una de las cotas de oscilación por (5). Se descarta con (4) antes del cambio de ley. El evento de selección en $q$ y (8) tiene probabilidad
$$
                                \le K q^2/N^4 .                  \tag{9}
$$
Para el mayor radio de la lista basta uno. En los demás falla el ensayo en $2q$. Salvo las oscilaciones excepcionales, (8) pone $Y_-$ a $\le K\sqrt q$ del máximo global y existe el punto de (7) en $I_{2q}$. Se usa nuevamente [31, (6)] ahora en el intervalo $I_{2q}$ con $r=\sqrt q/N$. En particular $i-q$ tiene el margen de una unidad en las coordenadas normalizadas. Los intervalos de comparación se toman en la ampliación inicial, y las excepciones se absorben en (9).

La estimación (9) es sobre la ley de los datos **antes** de cambiar los puentes. No se multiplica una probabilidad de mala separación condicionada al máximo por otra probabilidad de puente tratándolas como independientes.
## 5. Ventana de dos puentes con exterior arbitrario

Fijemos los datos de (8) y usemos los puentes sin pisos de §4.1. Vamos a probar
$$
                     |\mathbb E_{\rm puentes} V_i|
                                 \le K d\,q^{-2}.                \tag{10}
$$
Esta estimación es uniforme en los perfiles exteriores. No se presupone (3) en los puentes nuevos. $V_i$ se definió en §2 aun sin esa condición.

Por (8) y las colas de los puentes se puede restringir a
$$
                        |t-Y_-|\le D_2\sqrt q                  \tag{11}
$$
con $D_2$ polilogarítmico suficientemente grande. En efecto fuera del fallo arbitrario de la oscilación $\le (D_2-2)\sqrt q$ de $Y$ en la ventana, (5) y $Y_-\le\max_I Y$ lo garantizan. El costo esperado de suprimir el complemento es $\le d N^{-6}$ por (4), con dos cortes adicionales en el umbral.

Elijamos $J'\le K$ grande. Entre las primeras $J'$ celdas de $I_q$ debe haber una libre, y lo mismo entre las últimas, salvo fallo arbitrario para los niveles que contribuyen. Si no, los máximos de $Y$ en una de esas listas pertenecen todos a una banda de longitud $2\delta$. Para un movimiento de varianza cuatro la cota por pares del §3 vale sin las correcciones monótonas. En los primeros $J'$ pasos del puente, la densidad respecto del movimiento con deriva igual a la pendiente de la cuerda es a lo sumo $\sqrt{2q/(2q-J')}$, por el cociente de las densidades de llegada al valor medio de la cuerda. La deriva es de tamaño $\le D_1/(2\sqrt q)$ por (8). Se aplica el mismo argumento desde el otro extremo. Basta $J'$ una potencia del logaritmo grande y $q_0>4J'$ con $q_0\gg D_1^2$. La contribución que se retira usa sólo clases de la partición de §2 y se paga con (4) por el fallo arbitrario.

Enumeremos las posiciones de la **primera** y la **última** celda libre en esas listas. Escribamos $[u,u+1]$ y $[v-1,v]$ para ellas. Para cada una de las $\le (J')^2$ elecciones, imponemos además
$$
                  |Y(u)-Y(v)|+|W(u)-W(v)|\le D_3\sqrt q          \tag{12}
$$
con $D_3$ polilogarítmico grande según $D_1$. La probabilidad de fallo antes de exigir libres las celdas es arbitrariamente pequeña. Para el costo usamos de nuevo (4) sobre las clases de la partición y (11), pues para $u,v$ fijos (12) no depende de $t$. Elegimos $q_0$ mucho mayor que $D_3^2$ y que las demás potencias necesarias. No hay dependencia circular. Las constantes de oscilación para §4 se obtienen uniformemente para todos los radios entre $1$ y $N^2/4$.

Ahora, para cada $t$ en (11) con $t\ge b$, fijamos las partes de los puentes exteriores a $(u,v)$. La condición de no haber celda libre en las listas antes de $u$ y después de $v$ sólo usa estas partes. Lo mismo vale para (12). Exigir que sean libres la primera y última celdas de $[u,v]$ se deja **dentro** de la esperanza de los puentes restantes. Esto separa las series exteriores incluso si atravesaban el extremo original de $I_q$. Sus restricciones de mínimos y probabilidades internas dan factores exteriores de módulo $\le1$. Si los valores $a=X(u), b'=X(v)$ no son ambos no negativos, la prueba vale cero. En otro caso, dadas las puntas, $X$ y $W-W(u)$ en $[u,v]$ son puentes independientes de varianza cuatro. El ensayo interior es exactamente $\mathcal B_{i-u}(a,b',W(v)-W(u);v-u)$ de [34, §3]. En particular las dos celdas libres son parte de ese ensayo, sin renormalización. La marca está a distancia comparable con $q$ de ambas puntas y $v-u\asymp q$. Por (12) se cumplen las condiciones sobre las puntas de [34, (7)]. La esperanza signada tiene módulo $\le K d q^{-5/2}$.

Se integra sobre un intervalo de longitud $\le 2D_2\sqrt q$ y se suman las elecciones de $u,v$. Las desintegraciones e integraciones son legítimas por la medibilidad de las pruebas y el intervalo de integración acotado. Para las estimaciones previas bastó la longitud en (5). Se deduce (10).

## 6. Suma y alcance

El error del cambio a puentes sin pisos, las excepciones de oscilaciones y las otras de potencia arbitraria suman $\le d N^{-4}$ por sitio, tomando márgenes suficientes. Para el resto, por (9) y (10), la selección en cada $q$ cuesta a lo sumo $K d/N^4$ en módulo. Se suma sobre un número logarítmico de radios y se añade el caso sin selección de §4.2. Los $\le K N^2$ sitios restantes dan (2).

Este argumento trata una ley de alcance y amplitud acotados en unidades de la celda. Una cota de cercanía en probabilidad entre el modelo real y un recorte a ese alcance no permite usar (2) al precio relativo $d$ de [27]. El ajuste (6) de [34], el margen terminal (1) y el control de la distancia de las leyes en las ventanas requeridas siguen siendo datos del enunciado.
