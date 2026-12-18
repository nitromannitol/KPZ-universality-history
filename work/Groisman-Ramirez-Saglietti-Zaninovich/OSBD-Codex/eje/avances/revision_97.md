# Revisión independiente de las llegadas canónicas y su ley local

**13 de diciembre de 2026. Dictamen favorable a los resultados con dos correcciones en la demostración.** Revisé [97](97_llegadas_de_la_canonica_y_datos_exteriores.md), huella SHA-256 de prefijo 4a61d821b4e54b4f, contra la versión 545722a6baa0a6fa de [96](96_ley_armonica_en_la_terna.md). Encontré dos afirmaciones falsas, con contraejemplos en §§1 y 4 de este dictamen.

* En [97, §4, después de (5)] la variación de la primera diferencia se acota por $40R$ con las hipótesis dadas. La cifra $20R$ puede fallar. El margen $1000R$ sigue dando más de $500R$.
* En [97, §5] el paso de los tests de módulo $\le k$ al test $c$ requiere una corrección. En una llegada efectiva, $c$ puede ser arbitrariamente negativo. Esto afecta también el cobro por llegada mala del final de [99, §5](99_masa_de_los_dos_empates.md). Recomiendo usar en [97, §2] el test $\widehat c=\max(0,\min(k,m_R^-,1+m_R^+))$. Coincide con el original en las llegadas buenas y en la ley armónica. En §6 pruebo además (3) para el $c$ original y doy la corrección en [99] si se prefiere conservarlo.

Las dos reparaciones mantienen los exponentes. Verifiqué la regla de desempate, los cambios de masa, la independencia en la desintegración y la afirmación simultánea para todas las cadenas con déficit $\le B$. El resultado se refiere a la esperanza de la suma de llegadas en una caja determinista, también restringida a cualquier subconjunto determinista medible de $\mathcal A$.

## 1. Una llegada en que falla la cota por $k$

Tómense $i$ interior, $j=i+2$, un tiempo $t$ del dominio y un entero $n>k+1$. Antes de insertar la marca, pidamos toda la palabra siguiente en $(t-R,t)$ y ninguna otra marca en la caja,
$$
                  (i+1)^n\ (i-1)^{n+1}\ i.
$$
Es un suceso de probabilidad positiva para cada $t$ admisible, también si se exige $i$ en la zona de [99, §1]. Se tiene $X_{i-1}=n+1$, $X_i=X_{i+1}=X_j=n+2$, $Y_a=0$ para todo $a$. Valen $E_i,W_{i,2}$. Al insertar $j$ la cadena canónica recoge la marca tras $i$. En la lectura izquierda de la terna aparece primero $P$ y luego $n$ veces $N$. Por tanto $m_R^-=1-n$, $m_R^+=+\infty$ y
$$
                         c=1-n<-k .
$$
Incluso $n=k+2$ permite que se cumpla $\mathcal C$ para $\ell$ grande. El empate final de las tres alturas puede provenir de la alimentación por la fila $i-1$. La hipótesis de evolución sin esa alimentación es esencial en [96, (1)]. En este ejemplo se interpretan $I,J$ por las fórmulas de contadores de [96, §1] sobre cualquier palabra. Si sólo se definen hasta la muerte del proceso, se debe extender el test a las palabras que no sobreviven, por ejemplo por cero. Las dos interpretaciones coinciden en los usos locales de las llegadas buenas.

## 2. Etiqueta canónica y pesaje por llegadas

En una palabra finita sin simultaneidades, para cada corte todas las sumas $X_a+Y_a$ se alcanzan por concatenación. Toda cadena admite algún índice de corte compatible y su peso queda acotado por la suma correspondiente. De aquí el máximo global. Al excluir una letra de fila $r$, los perfiles que cambian cuando se la incorpora al pasado o al futuro son respectivamente
$$
 X_a^{\rm post}=\begin{cases}
 X_a&a<r,\\ \max(X_a,X_r+1)&a\ge r,
 \end{cases}
 \qquad
 Y_a^{\rm pre}=\begin{cases}
 \max(Y_a,1+Y_r)&a\le r,\\ Y_a&a>r.
 \end{cases}
$$
Sea $b$ el primer índice que da $M$ y $d$ el primero de la meseta de $X_r$ como en [97, §1]. Se comparan $M$ y $z=X_r+1+Y_r$.

* Si $M>z$ el primer índice es $b$ en ambos cortes. Su altura pasada está intacta, ya que una contribución nueva a esa altura daría peso total $\le z$.
* Si $M<z$ los primeros índices son $d,r$ antes y después.
* Si $M=z$, se toman $\min(b,d)$ antes y $\min(b,r)$ después. Como $M_r=z-1$, $b\ne r$. Si $b<r$ se tiene $b\le d$, pues en $(d,r]$ se comparte $X_d$ y $Y$ es no creciente. Si $b>r$ se toman $d,r$.

Aplicar la convención cero a una altura pasada nula deja en el primer caso y en el empate con $b<r$ la misma etiqueta. En los otros casos la nueva etiqueta es $r$, la previa es $d$ o cero y la altura pasada aumenta exactamente en uno. Por inducción la etiqueta positiva es siempre la última marca recogida, el peso al final es $L$ y la cadena es no decreciente. Esto incluye la palabra vacía y las llegadas sin cambio de fila.

Más precisamente se recoge la letra si y sólo si $z\ge M$ y $z>M_a$ para todo $a<r$. Para que el predecesor positivo sea $i$ hace falta $X_r=X_i>X_{i-1}$. Si $r>i$, la desigualdad estricta en $i$ y la integralidad fuerzan $Y_r=Y_i$. Las dos mesetas hacen automáticas las desigualdades estrictas entre $i$ y $r-1$ y queda justamente $E_i$. Para $r=i$ se lee $E_i$ directamente. Esto verifica la equivalencia de [97, (1)] en las dos direcciones sin requerir una ley del perfil marcado.

Para cada fila de llegada fija, distinguir uno de sus puntos en la caja y usar la ley de los tiempos uniformes condicional a la cuenta da la medida $dt$ por la de los demás relojes ordinarios. En efecto el número de elecciones cancela el factor correspondiente del factorial y la densidad $1/T$ cancela una potencia de $T$. Así [97, (2)] evalúa el test sobre la caja **con** la marca distinguida y los dos perfiles sobre la caja **sin** ella. Para $h=2$, dos saltos diferentes omiten filas diferentes. [92, (1)](92_cota_de_la_perdida_sin_logaritmos.md) para el máximo de omisiones de todos los óptimos da $\langle1\rangle_{2,\mathcal A}\le Cq$ en el rango de [97]. Esta aplicación no comporta condicionar en la llegada.

## 3. Cambios de masa para los seis márgenes

A $t$ fijo se usan los dos tableaux independientes de [69, §2](69_bordes_colas_superiores.md). El nivel del índice $a$ es $a$ en el pasado y $m+1-a$ en el futuro con tiempos y letras invertidos. En $E_i\cap W_{i,2}$ los seis márgenes son $\ge-1$. En particular $X_i=X_j\ge X_{j+1}^{[2]}$ y $Y_j=Y_i\ge Y_{i-1}^{[2]}$. El primero da una cota inferior para $X_i-X_{i-1}$ pues $X_i-X_{i-1}\ge M_i-M_{i-1}$, y análogamente el segundo controla $Y_j-Y_{j+1}$.

En el orden creciente de niveles, sumar $e\ge1$ a la primera longitud desde un nivel hasta el final preserva todas las desigualdades de entrelazamiento. En los márgenes primero y quinto de [97, (4)] el cambio de $X$ en $a\ge i$ beneficia frente a los competidores a izquierda y preserva las diferencias a derecha. En el segundo y sexto el cambio de $Y$ en $a\le j$ beneficia frente a los de la derecha. En los dos cambios dobles de [97, §3] cada suma sube exactamente $e$. En los cuatro tipos de modificación se conserva $X_i>X_{i-1}$ y se mantienen los empates de la terna. El margen específico aumenta en $e$, incluidos los dos que involucran una segunda longitud, pues ésta queda fija.

En cada lado de duración $u\ge m\ell^{49/50}$ se puede descartar $z_1>u+\Lambda^2(\sqrt{mu}+m)$ por [91, (2)](91_dos_tableaux_y_el_indice_del_salto.md). El costo después de integrar y sumar sigue siendo de potencia arbitraria, pues $mT\le\ell^5$. El cociente de masa nueva sobre vieja en [69, (4)] es
$$
          \prod_{r=1}^e\frac{u}{z_1+r}
             \prod_{a=2}^m\left(1+\frac{e}{z_1-z_a}\right).
$$
En el acierto su logaritmo es al menos $-e(\Lambda^2(\sqrt{mu}+m)+e)/u=-o(1)$ para $e\le\ell^{47/100}$, ya que $e\sqrt{m/u}\le\ell^{-1/50}$. Se aplica dos veces en los cambios dobles. Fijados el tipo y el índice $i$ retenido en la imagen, el margen inicial en $[-1,1000R]$ deja $O(R)$ elecciones de $e$ y cada una determina toda la preimagen. El resultado algo más fuerte que usaremos es
$$
 \int_{\mathcal A}\Pr(E_i\cap W_{i,2},\ \text{falla algún margen de (4)})\,d(i,t)
                    \le Cq R\ell^{-47/100}
                    = Cq\ell^{-37/100}.                         \tag{R1}
$$
Se absorbió la excepción y se usó $d(i,t)$ para conteo en $i$ por Lebesgue en $t$. Las imágenes se cobran a la propia medida de llegadas del §2, pues el índice y el tiempo pertenecen al mismo dominio determinista y $E_i,W_{i,2}$ se mantienen. No se exige en la imagen la cota de $z_1$ usada en la partida.

## 4. Incrementos durante el borrado y primera corrección

Para $v=t-3R$, $v'=t+3R$, se tiene $v/m\gtrsim\ell^{49/50}$, también al reflejar el tiempo. En la construcción de [91, §1] con tasa dos, la salida de cada fila tiene incrementos Poisson de tasa dos por reversibilidad de la diferencia con las marcas retenidas en cero. Se pueden construir simultáneamente todas las filas en las mismas marcas que los libres. A tiempo $v$ el valor de cualquier trayectoria que comienza en las filas está acotado por $\sum_{a=1}^m Q_a+L_m(v)$. Por Chernoff para la suma de geométricas y [91, (2)] para el libre, ese valor es $\le v+o(v)$ salvo fallo de potencia arbitraria. La fuente de media $2v$ lo supera con el mismo control, pudiendo extenderse a cualquier fila en tiempo $v$.

Una trayectoria de la fuente a la fila $a$ en $v$ y una libre hasta esa fila en $v'$ se encuentran. En la rejilla de la palabra, la primera entra en la fila uno a partir del inicio de la segunda y sale de la fila $a$ antes. Si $s_l,r_l$ son los dos sistemas de cortes en esa rejilla, $s_0\ge r_0$ y $s_a\le r_a$. En alguna fila $l$ se tiene $s_{l-1}\ge r_{l-1}$ y $s_l\le r_l$, con un vértice común. Cambiar las dos colas en ese vértice demuestra $L_a(v')-L_a(v)\le F_a(v')-F_a(v)$, respetando las aristas de las marcas. Este último incremento tiene ley marginal Poisson de media $12R$. Se unen el fallo de entrada por la fuente y el exceso de $20R$ en alguna fila, sin condicionar la ley del incremento. La dirección reflejada funciona igual. Las estimaciones de huecos y cuentas de $\mathcal R$ se imponen por malla entera y unión polinómica.

Las segundas longitudes de los tableaux exteriores sólo pueden aumentar al agregar la palabra hasta $t$, porque cada nivel se obtiene por la subpalabra de sus letras y se añaden casillas al final de la lectura. En el empate, $M_i=X_i+Y_j$, por lo que
$$
    0\le M_i-(x+y)\le40R,\qquad
    0\le M_a-(X_a^0+Y_a^0)\le40R .
$$
Por tanto la variación del primer margen al borrar es a lo sumo **$40R$**. Los dos márgenes de una sola dirección varían en a lo sumo $20R$, y en las comparaciones con las segundas longitudes sólo se pierde a lo sumo $20R$. Todo (5) se sigue con holgura. Otra posibilidad es agregar a $\mathcal R$ incrementos $\le10R$ por dirección en cada intervalo de longitud $R$ que se borra, por el mismo argumento de la fuente.

### Ejemplo que distingue $20R$ y $40R$

Doy un ejemplo con $E_i,W_{i,2}$, (4) y la $\mathcal R$ de [97, §4], antes de imponer $\mathcal C$. Sea $R$ entero par grande, $\ell=R^{10}$, $m=R^{15}$, $t=T/2$, $i=2$, $j=4$. Pongamos $A=5000R$, $H=12R$ y $G=2000R$. En la mitad izquierda leída desde tiempo cero hasta $t$ ponemos en cada unidad una copia de la palabra estrictamente decreciente $m,\ldots,1$. Inmediatamente después de la copia dentro de la misma unidad se añaden estas letras.

* En las primeras $A$ unidades se agrega un $2$ en cada una, en las $H$ siguientes un $4$ en cada una y en las $G$ siguientes un $5$ en cada una.
* En las últimas $R$ unidades se agregan doce letras $2$ en cada una.

En la mitad derecha leída desde $T$ hacia $t$ usamos en cada unidad la palabra $1,\ldots,m$ y las mismas adiciones en el mismo orden, con etiquetas físicas $4,2,1,4$ en lugar de $2,4,5,2$. Estos requisitos sobre palabras finitas por unidad tienen probabilidad positiva. Hay marca en toda fila en cada unidad y a lo sumo trece por fila, de modo que valen las cotas de huecos y cuentas, por ejemplo con $C_1\ge15C_0$.

En cada lectura una cadena recoge a lo sumo una letra de cada copia decreciente en el orden correspondiente. Puede tomar una en todas junto con cualquier sublista ordenada de las letras adicionales, eligiendo la fila apropiada en cada copia. Para $b=t-R$, restando la duración a cada coordenada, los perfiles son
$$
\begin{array}{c|ccccc}
       a&1&2&3&4&5,\ldots,m\\ \hline
 X_a^0-b&0&A&A&A+H&A+H+G\\
 Y_a^0-b&A+H+G&A+H&A&A&0\\
 X_a-t&0&A+H&A+H&A+H&A+H+G\\
 Y_a-t&A+H+G&A+H&A+H&A+H&0 .
\end{array}
$$
Entre $t-3R$ y $t+3R$ cada perfil tiene incremento de a lo sumo $6R+H=18R$ en su sentido. En efecto el nivel de la cuarta fila en el pasado puede tomar dos tandas de $H$ entre las tres de etiquetas $4,2,4$ y ya podía tomar una. En niveles desde el quinto conviene conservar los $G$ anteriores, y los demás niveles sólo incorporan a lo sumo $H$ adicionales. Se comprueba lo mismo en la dirección reflejada con las tandas $2,4,2$.

Las segundas longitudes en los dos niveles de (4) son $\le t+H$. Cada copia estrictamente decreciente agrega a lo sumo una caja a la segunda fila por inserción. En efecto, al insertar inmediatamente una letra menor, su posición en la primera fila queda a la izquierda o en la misma columna de la letra previa, y la expulsada es menor que la expulsada previa si la hubo. Esto se repite hasta hacer que la segunda inserción termine en una fila estrictamente más profunda. Por otra parte al nivel fijado la primera longitud final es $t+A+H+G$ y hay $t$ copias y $A+2H+G$ letras adicionales. A lo sumo $H$ de esas letras adicionales pueden haber aumentado otra longitud que la primera. Se obtienen las dos cotas citadas.

Por la tabla se cumplen el pivote, los empates y todos los márgenes de (4). El primer margen conjunto antes de borrar vale $A+H-G$ y el de (5) vale $A-H-G$. La caída es $2H=24R$. El ejemplo deja intacta la conclusión de (5).

## 5. Condicionamiento exacto y ley de las dos ternas

Para $i,t$ fijos sea $\mathcal O$ la información de las **formas exteriores** de [97, §4], exceptuando las cuatro primeras longitudes de (6). Conviene distinguir esta información de observar todos los relojes exteriores, lo que ya determinaría las cuatro longitudes. $\mathcal D_i$ es medible en $\mathcal O$. Por monotonía de $Y_{i-1}^0\ge y$ y $X_{j+1}^0\ge x$ se tienen
$$
                   x-X_{i-1}^0>500R,\qquad y-Y_{j+1}^0>500R .
$$
En $\mathcal D_i$ definamos $A_-=X_{j+1}^0-x$, $A_+=Y_{i-1}^0-y$. Por los entrelazamientos, en cada lado son posibles exactamente los pares enteros $0\le u^\pm\le v^\pm\le A_\pm$. Todas las segundas longitudes que restringirían esos pares quedan por debajo del comienzo $x$ o $y$ por (5) y su monotonía en el nivel. Los niveles terminales permanecen fijos porque $j\le m-1$ e $i\ge2$. Por [69, (4)] y la independencia de las dos partes, la probabilidad condicional de cada cuádrupla admisible es
$$
              \omega=\left[\binom{A_-+2}{2}
                            \binom{A_++2}{2}\right]^{-1}.
$$
Los dos tríos de relojes interiores son independientes de todos esos datos, aun de las longitudes no fijadas, y entre sí antes de imponer el empate.

En $\mathcal D_i\cap\mathcal R$, la entrada a $i$ desde $i-1$ nunca llega a $x$ durante la mitad pasada. Análogamente en el orden reflejado la entrada a $j$ desde $j+1$ nunca llega a $y$. Por eso las alturas extremas son $x+P^-(R)$ e $y+P^+(R)$ y la evolución se calcula sólo con las ternas. Al leer desde el centro hacia afuera se invierte el tiempo de la evolución hacia el empate. En cada lado de [96, §1], si la primera altura inicial es $a$, la última altura final es el máximo de $a$ más el libre de tres filas en orden $Q,N,P$, $a+u+T(R)$ y $a+v+Q(R)$. Para igualar $a+P(R)$ se requiere y basta $E(R)$, $u\le J(R)$, $v\le J(R)+I(R)$. Esto comprueba la orientación y [96, (1)]. Los competidores exteriores están $>500R-40R$ por debajo de $x+y$ en $t$, y se tiene $X_i>X_{i-1}$. Así bajo $\mathcal D_i\cap\mathcal R$ se da $E_i\cap W_{i,2}$ exactamente cuando vale $\mathcal T_i$.

Escribamos $U_i=E_i\cap W_{i,2}$ y $V_i=\mathcal D_i\cap\mathcal C\cap\mathcal T_i$. Por todo lo anterior,
$$
 U_i\triangle V_i\subset
     \mathcal R^c\cup\mathcal C^c\cup
           (U_i\cap\{\text{falla algún margen de (4)}\}).
$$
Al integrar y sumar, (R1) acota la discrepancia por $Cq\ell^{-37/100}$. Para los dos primeros fallos se usó $mT\le\ell^5$, eligiendo la potencia de excepción de $\mathcal R$ suficientemente grande. **Aquí se retira $\mathcal R$ antes de desintegrar.** Una condición de incrementos de los libres con el intervalo vuelto a poner podría sesgar las dos ternas.

Con $\mathcal C$ y $\mathcal T_i$ el valor $v^\pm$ no supera $P^\pm(R)\le2R$. Por tanto todas las opciones de [96, (1)] entran en los rangos de pares de (6) de [97]. En cada lado la suma respecto de la medida de conteo de los pares y la ley ordinaria de relojes es la ley de [96, (2)] con el par uniforme. En efecto se cuentan
$$
       {\bf1}_{E(R)}
       \sum_{u=0}^{J(R)}(1+J(R)+I(R)-u)
          ={\bf1}_{E(R)}(1+J(R))(1+I(R)+J(R)/2)
$$
opciones en supervivencia, y cero en el resto. La masa es uno por la identidad armónica de [96, §1]. Para un test $f$ de los dos tríos y los pares, fijado $\mathcal O$, queda exactamente
$$
       \mathbb E[{\bf1}_{V_i}f\mid\mathcal O]
          ={\bf1}_{\mathcal D_i}\omega
                    \mathbb E^{h\otimes h}[{\bf1}_{\mathcal C}f] .
$$
La fórmula usa dos copias independientes de la ley con pares y se entiende $\omega=0$ fuera de $\mathcal D_i$. El fallo de $\mathcal C$ bajo esa ley es exponencial en $R$ por Chernoff y Cauchy–Schwarz con densidad polinómica en los conteos. Con $\omega\le1$ ese fallo sigue despreciable en toda la integral. Ensayando primero $f=1$ y después un test común a todas las llegadas se obtiene
$$
 \left|\langle f\rangle_{2,\mathcal A}
       -\langle1\rangle_{2,\mathcal A}\mathbb E^{h\otimes h} f\right|
            \le C\|f\|_\infty q\ell^{-37/100}.                  \tag{R2}
$$
Es una comparación de medidas finitas. Condicionar adicionalmente en el valor terminal, escoger un salto por su costo o normalizar por un número aleatorio de llegadas requeriría otra justificación.

## 6. El test y los errores en la suma

Para $\widehat c$ del comienzo, $\|\widehat c\|_\infty\le k$. En las dos leyes armónicas $J$ permanece no negativo, por lo cual $\widehat c$ coincide con la variable truncada de [96, (8)]. Uso esa estimación y [96, (4)] en el alcance verificado en [revisión de 96, §§2–5](revision_96.md). En particular las dos colas a niveles $r,r-1$ se multiplican en la ley producto, se suman hasta $k$ y el error de horizonte cuesta $O(k^2/\sqrt R)$. No hace falta tomar la media del costo sin truncar, que puede ser infinito en una ventana finita. Por (R2),
$$
 \left|\langle\widehat c\rangle_{2,\mathcal A}
                -\kappa\langle1\rangle_{2,\mathcal A}\right|
       \le Cq\left(k\ell^{-37/100}
                         + k^2\ell^{-1/20}+e^{-c'k}\right).
$$
El mismo argumento con el indicador de que falla alguna holgura de (8) de [97] cuesta $Cq(\ell^{-37/100}+(1+B)/\sqrt R)$, pues [96, (4)] usa el par uniforme **dado el trío**. Al retirar también los fallos de (7) de [97] y $\mathcal R$ queda una masa de llegadas malas $O(q\ell^{-1/50})$. Se usa $B=\ell^{3/100}$ y $\sqrt R=\ell^{1/20}$.

**Si se conserva el test original**, calculemos $c$ con los contadores sin matar del §1. Se tiene $c^-=\max(0,-c)=0$ sobre $V_i$ en la notación del §5. Siempre
$$
        c^-\le\max_{\pm}\big(N^\pm(R)+Q^\pm(R)\big),
$$
pues $T(s)\le N(s)+Q(s)$ para $s\le R$. En $\mathcal C$ esto da $4R$. Fuera de $\mathcal C$ su integral se acota por $C mT R e^{-c'R}$ usando el segundo momento de las cuentas y Chernoff. La discrepancia del §5 implica
$$
           \langle c^-\rangle_{2,\mathcal A}
             \le C q R\ell^{-37/100}+C mT R e^{-c'R}
             \le C'q\ell^{-27/100}.                             \tag{R3}
$$
Como $c=\widehat c-c^-$ se obtiene (3) de [97] tal como está enunciada, con holgura sobre $q\ell^{-1/100}$. Incluso usando sólo la discrepancia publicada $O(q\ell^{-1/4})$ en (R3) quedaría un costo suficiente $O(q\ell^{-3/20})$.

Para la aplicación en [99, §5], su $\mathcal A$ queda dentro del dominio aquí, y en ella
$$
 \langle |c|{\bf1}_{\rm mala}\rangle_{2,\mathcal A}
     \le k\langle{\bf1}_{\rm mala}\rangle_{2,\mathcal A}
                            +\langle c^-\rangle_{2,\mathcal A}.
$$
El segundo término no se puede omitir por una cota puntual sobre $|c|$ como muestra §1. Es despreciable por (R3), o nulo usando $\widehat c$ desde la definición. Esto valida el uso de [97] para las llegadas buenas con los exponentes de [99], dejando aparte la evaluación de su masa en esa nota.

## 7. Todos los cortes compatibles y costo físico

En una llegada buena volvamos a insertar la marca central. El empate con las entradas aisladas del §5 da
$$
      X_i=X_j=x+P^-(R),\qquad
      Y_i=Y_j=y+P^+(R).
$$
El valor con la marca es su suma más uno por la selección de §2. Para cualquier tiempo del intervalo $[t-3R,t+3R]$ y cualquier etiqueta $a$ exterior a la terna, el peso de cualquier cadena compatible es $\le X^0_a+Y^0_a+40R+1$. Se aplica el evento de incrementos a cada perfil, contando la marca central a lo sumo una vez. Por (5) este valor es menor que $L-B$. El argumento vale para ambas convenciones en los tiempos de marca y todos los cortes a la vez por monotonía de cada perfil en su sentido. En particular una marca recogida en ese intervalo ha de ser de la terna, pues su propia fila es compatible al cortar junto a ella.

La canónica es no decreciente, con etiqueta $i$ justo antes de la marca y $j$ después. La etiqueta cero antes de la primera marca queda excluida en esta ventana incluso por la prohibición de la etiqueta compatible $1<i$ si el prefijo estuviera vacío. Por tanto permanece en $i$ y $j$ según el lado. Toma todas sus marcas allí por maximalidad y hay marcas en ambos tramos exteriores indicados en [97, §2] porque $2R>C_0\Lambda$.

Sea ahora una cadena cualquiera de déficit $\le B$ y supongamos que admite etiqueta $i+1$ o $j$ en $t-R$. Si es $i+1$, el peso del prefijo hasta ese corte es a lo sumo $x+u^-$, y en la parte hasta $t$ excluido sólo caben $i+1,j$, con libre $T^-(R)$ en la orientación invertida. Si es $j$, las cotas son $x+v^-$ y $Q^-(R)$. Ambas sumas son estrictamente menores que $x+P^-(R)-B$ por (8) de [97]. Para el resto basta $1+Y_i$ por el orden de las etiquetas. Resulta una contradicción con (9). Invirtiendo filas y tiempos se obtiene la misma exclusión en $t+R$, con $u^+,v^+$ y cota $1+X_j$ para el otro lado. La orientación del argumento no exige que la marca central sea elegida por esta cadena.

Así los únicos cortes posibles son $i$ en $t-R$ y $j$ en $t+R$. Como son etiquetas interiores de la caja y casi seguramente no hay marcas exactamente a distancia $R$ de la distinguida, en cada uno de esos cortes la marca anterior y la siguiente de la cadena existen y tienen ambas la etiqueta forzada. De lo contrario el intervalo de etiquetas compatibles contendría otra. Esta consecuencia permite empalmar recorridos de cadenas distintas en esos tiempos.

El libre local de la terna vale $P^-(R)+1+P^+(R)$ por [96, §1] en ambos lados y se alcanza con la canónica. Si se toma alguna marca intermedia a izquierda, fijemos la primera cronológicamente, a distancia $z$ del centro. El mayor peso de la mitad es $P^-(R)-P^-(z)+T^-(z)$. En la lectura invertida $T^-$ aumenta en esa $N$ final, luego se la puede conservar. Se toma la marca central y todas las de $j$ a derecha. Una visita también a derecha no mejora esta cota. Si la intermedia sólo se usa a derecha se pierde la marca central y, fijando la última intermedia a distancia $z$, se alcanza la pérdida $1+J^+(z)$ por la misma identidad. Esto prueba el mínimo sin truncamiento. En la lectura izquierda existe una $N$ a distancia $\le C_0\Lambda$ con $J$ allí $\le P^-(C_0\Lambda)\le C_1\Lambda<k$ para $\ell$ grande. Así el costo real en cada llegada buena coincide con $c$ y con $\widehat c$. Dos llegadas buenas distintas están separadas por más de $2R$ porque la canónica no admite otro salto en el intervalo lateral de longitud $3R$ de cada una.

## 8. Búsqueda finita de contraejemplos

Como control adicional recorrí las 97 656 palabras de cinco letras de longitudes cero a siete. En sus 659 180 posiciones de marca calculé los libres de prefijos y sufijos por la recurrencia de máximo y el primer maximizador en cada corte. Contrasté las etiquetas y los aumentos de altura de §2, la longitud final y el evento $E_i\cap W_{i,r-i}$ para todos los predecesores positivos posibles. No apareció discrepancia.

Para la terna recorrí pares de palabras de longitud total hasta nueve que sobreviven desde el centro hacia afuera, 15 139 pares. Formé la palabra física invirtiendo el tiempo a izquierda y las etiquetas a derecha, con la marca central añadida. El máximo con visita intermedia se calculó por una recurrencia que sólo permite pasar por la tercera fila tras haber tomado la segunda, conservando el estado inviable si no se toma ninguna segunda. Coincidió el costo del §7, incluido el caso sin visita posible. En las 280 483 cuádruplas admisibles de alturas para esos pares verifiqué por las sumas de corte la pérdida mínima impuesta por cada holgura al usar las otras etiquetas en los extremos. En 45 285 las dos holguras mínimas eran positivas. Son controles de las identidades finitas. Las estimaciones de masa usan las pruebas anteriores.
