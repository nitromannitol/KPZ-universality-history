# N326 · Segunda lectura de la separación de Airy

15 de diciembre de 2026. Dictamen sobre [separacion_airy.md](separacion_airy.md), líneas 1–384, versión N326. Revisé la proposición con los cuantificadores de las líneas 3–17. Las referencias a líneas sin nombre de archivo en lo que sigue son de ese corte.

## 1. Dictamen y alcance

**Favorable con los insumos declarados.** Encuentro justificados (Celda-Airy), el intercambio desde espigas, los dos extremos, (Hoja-log) y (Campo-log). No encontré una objeción que exija cambiar los exponentes ni el modelo de muestreo. En §9 doy una elección numérica conservadora del exponente existencial $a$. La prueba de N326 se puede usar sin esa elección.

Revisé especialmente cuatro posibilidades de error.

* Reemplazar los horizontes ya condicionados a que encuadren las espigas invalidaría la ley de las dos derivas. Las líneas 87–97 retienen condiciones necesarias que permiten retirar ese condicionamiento.
* Separar los tres tramos manteniendo el récord sobre todo el pasado daría una independencia falsa. La línea 113 quita precisamente esa restricción. La independencia vale en el mayorante, dados los extremos de la columna.
* Separar el contacto de las dos variaciones exige una versión creciente para **los dos signos en el mismo ensamble**. La construcción bilateral de DV y el orden de las operaciones en 152–163 la proporcionan.
* Para retirar el intervalo inicial se necesita un módulo en la **entrada** del tramo largo de OSBD. Está incluido en (Ventana), en las coordenadas de ese tramo. No hace falta identificar una ley de espigas en la losa corta.

Tomo como entradas (Una) de [N318](../alternativas/finito_perfil.md), (Ventana) de [N314](../alternativas/semilla_tasa.md), los controles de 60–61 y los enunciados externos que indico al usarlos. En particular, para tres caminos usé como caja negra el [teorema 6.1 de Agarwal, Sarkar y Virág, v1, p. 27](https://arxiv.org/pdf/2611.18360v1#page=27). Comprobé su enunciado y la aplicación. Este informe no certifica su demostración interna, la cota sin pérdida de exponente ni una eventual prueba alternativa. Tampoco reabre toda la cadena que conduce a (Una). La separación de referencia en §§2–5 se verifica sin supuestos sobre OSBD.

## 2. Unidades, cruces y probabilidades de excepción en la referencia

En [DOV v7, definición 10.1 y lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=54) la hoja de duración $s$ se obtiene multiplicando alturas por $s^{1/3}$ y dividiendo las posiciones por $s^{2/3}$ en el argumento de la hoja unitaria. La composición es simultánea. Las losas de intervalos con interiores disjuntos son independientes. La inclinación y las traslaciones dan estacionariedad en ambas variables espaciales a duración fija después de sumar la parábola. Para $p_1\le p_2$, $u_1\le u_2$ se tiene
$$
 R_{0,s}(p_1;u_1)+R_{0,s}(p_2;u_2)
 \ \ge\ R_{0,s}(p_1;u_2)+R_{0,s}(p_2;u_1)
$$
por [DOV, lema 9.1](https://arxiv.org/pdf/1812.00309v7#page=46), simultáneamente por continuidad. Esto cubre también los orígenes seleccionados a partir del campo. Con la convención de 74–77, a mayor origen corresponden mayores incrementos hacia la derecha.

Para 29–53 conviene explicitar una potencia que se pueda mantener durante la elección de $B$. En todo el informe se puede tomar $B_0=1000$ para $V$ suficientemente grande. Usaré el símbolo $e_V$ para un costo que, para cada $m$ fijo, es $O_m(V^{-m})$. Las constantes son uniformes en los parámetros deterministas de la celda, incluida la separación de orígenes. No tomo un evento común sobre todos los valores posibles de esos parámetros.

Para una de las curvas $H_i,G$ y duración $s'$ entre $V^{-1}$ y 1, en unidades de tiempo uno cubro la ventana por $O(1+V^{2/3})$ cajas solapadas de tamaño fijo que contengan cualquier par a distancia a lo sumo uno. En cada una traslado las coordenadas del compensado a una caja fija. Por [DOV, proposiciones 10.5 y 10.6](https://arxiv.org/pdf/1812.00309v7#page=57) exijo constante de módulo y supremo del compensado $\le C V$, a costo $e_V$ después de la unión. Para una distancia $b$ con $q\le b\le (s')^{2/3}$ resulta
$$
 C V(s')^{1/3}\sqrt{b/(s')^{2/3}}
 \sqrt{\log(C(s')^{2/3}/b)}\le C V^{3/2}\sqrt b.
$$
A mayor distancia basta la cota de supremo $C V(s')^{1/3}\le C V\sqrt b$. La variación de la parábola cuesta $C V^2 b$ en la ventana original. Para $0<b\le 10q$ se puede usar $C V^2\sqrt q$ en conjunto, por el supremo del módulo a distancias menores que $q$ y $\log(1/q)\le V$. Para brownianos de varianza dos y deriva de módulo $\le V^6$ sirve $C V^6\sqrt b$ si $q\le b\le1$ y $C V^6\sqrt q$ por debajo de $10q$. Basta exigir en las aristas diádicas de nivel $j$ incrementos sin deriva $\le C V\sqrt{1+j}\,2^{-j/2}$ y sumar las colas gaussianas y luego las aristas a partir de la escala del incremento. En particular
$$
 C V^6\sqrt q/\alpha=C V^6 q^{0.01}\le C V^{-4}.
$$
Se obtiene la excepción rápida de 53 incluso cuando $q$ sea mucho menor que una potencia inversa de $V$. La unión sobre $O(L/q)$ celdas de la aplicación se hará sólo para $q$ de orden de una potencia fija de $v$.

### Encajonar las espigas, líneas 59–79

Dado un horizonte de entrada independiente del paisaje, el [teorema 2.1 de BSS v8](https://arxiv.org/pdf/2203.13242v8#page=7) da invariancia conjunta a tiempo $s$ tras restar a cada salida su valor en cero. Por [(D.1), definición D.1 y observación D.2](https://arxiv.org/pdf/2203.13242v8#page=63), a los parámetros $\pm\lambda/2$ corresponden varianza dos y derivas $\pm\lambda$. Los incrementos de las dos salidas tienen la representación de 61–63. El término constante de normalización de la segunda salida se cancela. Sólo se necesitan parámetros deterministas para cada $V$, sin una estimación de velocidad de convergencia al horizonte.

Si el dato inicial es un browniano con deriva $a$, la parte determinista de la puntuación hacia $u$ es
$$
 a p-(p-u)^2/s=a u+a^2 s/4-(p-u-as/2)^2/s.
$$
El signo del corrimiento es positivo para la deriva positiva. Para cada una de las cuatro combinaciones de signo y destino extremo $u=z\pm1$, sea $p_0=u+as/2$. En las bandas unitarias de índice entero $n$ respecto de $p_0$, el browniano centrado respecto de su valor en $p_0$ y el compensado respecto del suyo están acotados por $C V(1+|n|)$ salvo $e_V$ en total. Para el primero se usa reflexión hasta distancia $|n|+2$. Para el segundo se usan $O(1+V^{2/3})$ cajas por banda y [DOV, proposición 10.6](https://arxiv.org/pdf/1812.00309v7#page=58), sumando los fallos en $n$. La penalización cuadrática excluye $|p-p_0|\ge V^2$. Hay coercividad para todo destino intermedio por el mismo control en cajas, o por (Global) de [70, líneas 44–51](../prueba/70_interfaces.md) y el crecimiento browniano.

Si dos orígenes mínimos para un perfil estuvieran invertidos, el cruce y las dos optimalidades darían igualdad y un origen menor para la primera salida. Por tanto basta el control en los dos extremos. Como $V^4s/2\ge V^3/2$ y $s^{2/3}\lceil V^6/s^{2/3}\rceil\in[V^6,V^6+1]$, los orígenes mínimos de $h_-$ quedan entre $x_-$ y $x_i$, y los de $h_+$ a la derecha de $x_j$. Para acotar un incremento de $h_-$ por arriba se elige el óptimo en el destino derecho y se ensaya ese origen también en el izquierdo. Para acotarlo por abajo se elige el óptimo en el izquierdo. La desigualdad de cruce compara los incrementos resultantes con los de las espigas de ambos lados. Esto prueba (Orden) con pérdida $e_V$. No se usa independencia entre las dos entradas del horizonte.

## 3. Leyes de puentes y asociación que se usan en las dos ramas

Revisé por separado el paso de 103 y el de 167–184. En cada uso se realiza la curva de la columna como primera curva de Airy parabólica, con la escala y traslación necesarias. La [proposición 14.1 de DV v4](https://arxiv.org/pdf/2104.08210v4#page=108) da el intercambio de los dos argumentos de la hoja. Por tanto se puede tomar
$$
 G(u)\ \stackrel{\rm ley}=\ w^{1/3}\widehat A_1((u-y)/w^{2/3}),
$$
con ensamble independiente del pasado. En §5 se usará también $H_i(u)=s^{1/3}A_1((u-x_i)/s^{2/3})$. Son las líneas **parabólicas**, sin sumarles el cuadrado durante el remuestreo. La [propiedad de Gibbs en Dauvergne v4, §2.2](https://arxiv.org/pdf/2302.00097v4#page=12) especifica puentes de varianza dos y orden estricto al fijar el exterior y las líneas inferiores. La escala espacial y la vertical conservan esa varianza por unidad. Si sólo se fija la segunda línea completa además del exterior de la primera, se obtiene la misma fórmula por esperanza iterada. El núcleo de remuestreo de la primera no depende de las demás líneas inferiores.

Condicionar además en un valor interior o en uno o varios tramos interiores es legítimo en las leyes regulares condicionales. Antes de exigir orden, la propiedad de Markov del puente da el producto de los puentes de los intervalos complementarios dados esos datos. El indicador de orden es entonces el producto de los indicadores de esas piezas, con el factor de lo fijado ya igual a uno casi seguramente. Normalizar da el producto de las leyes con orden en cada pieza. Las probabilidades de aceptación son positivas por soporte del puente y separación estricta de los extremos con respecto a la barrera continua. Para dos ensambles independientes la información fijada se divide en dos grupos independientes y sus leyes condicionales se multiplican. Todas las afirmaciones condicionales que siguen son para casi todo exterior, sin uniformidad puntual sobre versiones arbitrarias en exteriores nulos.

Para el orden puntual en las trayectorias, reconstruí la asociación empleada en 184.

1. El núcleo de transición de varianza dos en tiempo $h$ satisface $\partial_{xy}^2\log p_h(y-x)=1/(2h)>0$. El producto en tiempos sucesivos es log-supermodular. Los límites inferiores coordenada a coordenada mantienen la desigualdad de retículo. En cajas finitas de alturas discretas el soporte admisible es un producto de cadenas, al que se aplica [Fortuin, Kasteleyn y Ginibre, proposición 1](https://math.bme.hu/~balint/oktatas/perkolacio/percolation_papers/fortuin_kasteleyn_ginibre.pdf#page=3). Las sumas de Riemann y el aumento de las cajas dan el resultado para pruebas continuas crecientes acotadas de la interpolación lineal de los nodos. La prueba funciona para varios puentes juntos.
2. En mallas anidadas densas, con margen positivo fijo inferior a las brechas en los extremos, los indicadores de admisibilidad de los nodos descienden a la restricción continua con margen débil. Las interpolaciones convergen uniformemente casi seguramente. Hay probabilidad positiva en el límite para cada margen así elegido. Al bajar el margen a cero por una sucesión se recupera la brecha estrictamente positiva en todo el compacto. En ambos pasos se puede dividir por la probabilidad del condicionamiento antes de pasar al límite.
3. Para extender la asociación a un conjunto creciente boreliano $U$ se aproxima desde dentro por compactos $K$ en el espacio polaco de las trayectorias con extremos prescritos. El conjunto de trayectorias que dominan a algún elemento de $K$ es cerrado por compacidad, creciente y contenido en $U$. La distancia uniforme a él disminuye al aumentar el argumento. En efecto si $f\le g$ y $a$ pertenece al cerrado, $a\vee g$ también pertenece y $\|g-a\vee g\|_\infty\le\|f-a\|_\infty$. Las exponenciales de menos un entero por esa distancia aproximan su indicador por funciones crecientes continuas acotadas. Esto basta para ambos indicadores en la desigualdad, tomando complementos si uno es decreciente.
4. En particular la ley libre asociada, al exigir orden sobre una barrera fija, aumenta estocásticamente. Un suceso decreciente tiene probabilidad condicionada a lo sumo la libre. La asociación de la propia ley con barrera del paso 2 es necesaria además para separar dos sucesos de signos opuestos bajo esa ley. La sola dominación de la ley libre no justificaría esa primera separación.

## 4. Rama de coincidencia, líneas 83–123

El incremento nulo en $[z-\delta,z]$ identifica todos los incrementos allí por (Orden). Hacia la derecha desde $z$ se conserva un minorante de los incrementos de $H_i$ usando $h_-$. Hacia la izquierda el signo cambia y se puede usar $h_+$. Por otro lado $\Delta_I(h_+-h_-)\ge\Delta_I(H_j-H_i)>0$. Así la intersección buscada queda incluida en las tres pruebas de 90–94. A partir de aquí se descartan la localización y las espigas. Se puede usar la ley conjunta ordinaria de los incrementos de los dos horizontes, independiente de $G$.

Escribamos $D=C_2-C_1$. Como $D$ tiene deriva positiva, $\sup_{u\le x}D(u)$ es finito. Si aumenta en $I$ y las oscilaciones de cada $C_j$ allí son $\le\alpha$, resulta
$$
 \sup_{u\le z}(D(u)-D(z))\le 2\alpha.
$$
Se puede descartar el control de oscilación tras pagar su fallo. Para la continuación sólo retengo esta desigualdad en $[z-\delta,z]$.

Al fijar la información de $G$ de 103, incluidos $G(z)$ y ambos extremos, las pruebas de contacto son decrecientes en el interior. La tercera todavía está anclada en $z$. Por §3 sirven los puentes libres para mayorar. Las pendientes desde $z$ hacia cada extremo tienen módulo $\le V^6$ salvo $e_V$ por §2. Es una condición sobre los tres valores fijados. Para un puente de longitud uno sin la cuerda, en el intervalo desde su inicio hasta $R_*$ la densidad respecto de un browniano libre es
$$
 \frac{p_{1-R_*}(-B(R_*))}{p_1(0)}
 \le(1-R_*)^{-1/2}\le\sqrt2 .
$$
Se repone la cuerda como deriva. El producto cuesta a lo sumo dos. A exterior fijado, los dos brownianos del mayorante son independientes entre sí y de $C_1,C_2$. Que las pendientes de las cuerdas puedan ser dependientes antes de fijarlas no afecta la estimación uniforme posterior.

Con $c=z-\delta$, **después** del cambio de ley se reemplaza la tercera prueba por
$$
 h_+(u)-h_+(c)+G(u)-G(c)\le C V^6\sqrt\delta
                  \qquad(z-R_*\le u\le c).
$$
En efecto basta restar los dos incrementos hasta $c$, en módulo $\le C V^6\sqrt\delta$ salvo $e_V$ por las marginales, y usar $\alpha\le\sqrt\delta$. Se quitan las condiciones sobre esos incrementos. Reanclar antes del remuestreo habría hecho perder la monotonía en $G$.

Ahora, con ramas hacia atrás recorridas desde el ancla correspondiente, se tienen las siguientes condiciones necesarias en el mayorante.

| Tramo | Orden de los incrementos, con huecos iniciales | Duración |
|---|---|---|
| Desde $z$ a izquierda | $C_2^-,C_1^-,-G^-$ con dos huecos $C\alpha$ | $\delta$ |
| Desde $z$ a derecha | $C_1^+,-G^+$ con un hueco $C\alpha$ | $R_*$ |
| Desde $c$ a izquierda | $h_+^-,-G^-$ con un hueco $C V^6\sqrt\delta$ | $R_*-\delta$ |

La primera comparación contiene justamente $D(u)-D(z)\le2\alpha$ y la de $C_1$ con $-G$. Se pueden aumentar los huecos para que las desigualdades sean estrictas. La comprobación delicada es la de independencia del último tramo. Para $u\le c$,
$$
 h_+(u)-h_+(c)
 =C_1(u)-C_1(c)+\sup_{a\le u}(D(a)-D(c))-\sup_{a\le c}(D(a)-D(c)).
$$
Depende sólo de los incrementos anteriores o iguales a $c$. Es independiente de los incrementos posteriores de ambos $C_j$, incluso si el origen del browniano bilateral está en otro tramo. Su propia ley de incrementos es browniana por BSS. Las dos partes de la rama izquierda de $G$ ya son incrementos de un browniano libre con deriva fija. Aquí se usa que se descartó el récord del pasado anterior a $c$. En consecuencia se pueden multiplicar las tres cotas condicionalmente a los extremos de la columna.

Tras reescalar cada tiempo a uno, las derivas en módulo son $\le V^6\sqrt{R_*}\le1$. Verifiqué el argumento de [N297, 191–197](../revisadas/72_unicidad_v1.md) y [N310, 333–339](horizonte.md). Para $n=2,3$ curvas con datos iniciales $(j-1)h$ y densidad gaussiana $p_1$ de varianza dos, el intercambio de colas en la primera colisión cancela las permutaciones opuestas, quedando en la cámara ordenada $\det[p_1(b_i-(j-1)h)]$. La factorización de las gaussianas deja el Vandermonde de $e^{h b_i/2}$. Si $h\le1$, cada diferencia está dominada por $C h(1+|b_i|+|b_j|)e^{|b_i|+|b_j|}$. A extremos fijados las derivas no cambian los puentes y multiplican la densidad de llegadas a lo sumo por $C e^{C\sum_i|b_i|}$. La integración contra las gaussianas da $C h^{n(n-1)/2}$. Para $h>1$ basta uno. Por tanto esta rama cuesta
$$
 C\left(\frac{\alpha}{\sqrt\delta}\right)^3
 \frac{\alpha}{\sqrt{R_*}}
 \frac{V^6\sqrt\delta}{\sqrt{R_*-\delta}}+e_V
 \le C V^{36} q^{4(0.49)-0.39}+e_V
 = C V^{36}q^{1.57}+e_V .
$$

## 5. Rama con dos variaciones, líneas 129–208

### 5.1. Geometría de los tres caminos y cuantificadores de ASV

En la rama restante, por suma de incrementos no negativos se tiene
$$
 \Delta_{[z-\delta,z]}(H_i-H_-)\ge
 \Delta_{[z-\delta,z]}(H_i-h_-)>0.
$$
Queda junto a $E_+$ un evento de tres espigas deterministas. Los tres pares ordenados de 134 tienen geodésicas continuas casi seguramente por [DOV, §12, teorema 12.1](https://arxiv.org/pdf/1812.00309v7#page=64). Si las dos primeras se encontraran, cortar en el encuentro y recombinar daría
$$
 H_-(z)+H_i(z-\delta)\ge H_-(z-\delta)+H_i(z),
$$
contra la primera variación estricta. Análogamente para la segunda y la tercera. En ningún instante la primera o la tercera pueden pasar al otro lado de la segunda, por continuidad y orden inicial estricto. Son disjuntas incluso en los extremos. Si $x_j=x_i$ se descarta directamente la prueba vacía.

En [DV, (14.1)](https://arxiv.org/pdf/2104.08210v4#page=108) la inversión vale como ley del campo completo, de modo que se pueden invertir también las trayectorias y sus particiones. La traslación al centro $z$ y el reescalamiento dan entradas en $[-X,X]$ y destinos en $[-Y,Y]$ a tiempos 0 y 1, donde sirven
$$
 X=\delta s^{-2/3},\qquad Y=4V^{20/3}.
$$
En efecto, $q<\delta$ y la distancia máxima de los orígenes viejos a $z$ es $\le V^6+1+2V$. El [teorema 6.1 de ASV v1](https://arxiv.org/pdf/2611.18360v1#page=27) acota la probabilidad de existencia de tres geodésicas disjuntas entre esas ventanas por $C_\eta X^{3/2-\eta}Y^3$ para $X>0$, $Y\ge1$, con una sola constante para ambas escalas. La forma de [su teorema 1.7](https://arxiv.org/pdf/2611.18360v1#page=5) permite $Y>1$, que también se cumple. No pide una separación mínima ni intervalos de duración variable en el teorema ya normalizado. Así con $\eta=0.01$ se obtiene
$$
 \mathbb P(\text{Dos variaciones})\le C V^{20+(2/3)1.49}\delta^{1.49}
 \le C V^{21}\delta^{1.49}.
$$
Cada $E_J$ es subconjunto del evento anterior por monotonía, incluso cuando $J$ no toca $z$. La partición termina con el último $b_0\in[q,2q)$, incluyendo la posibilidad $b_0=q$. La suma telescópica es exacta en los extremos compartidos. Hay $O(1+\log(1/q))=O(V)$ intervalos. La geometría se usa **antes de condicionar**. Nunca se asigna esta cota a la ley de tres geodésicas dados trozos de una curva.

### 5.2. Una versión creciente, incluidos los dos sentidos de lectura

Contrasté la construcción con [DV v4, §2.1, (2.1)–(2.3)](https://arxiv.org/pdf/2104.08210v4#page=25), [§3, definición 3.3](https://arxiv.org/pdf/2104.08210v4#page=31) y [teorema 14.2, (14.3)–(14.4)](https://arxiv.org/pdf/2104.08210v4#page=108). Este último define ambas familias de incrementos racionales estabilizados a partir de $A$ y $A^*(u)=A(-u)$ en una realización, y recupera una hoja con $S(0,\cdot)=A_1$. Restando (14.4) en dos destinos racionales, el término de centrado se cancela y la diferencia es el incremento estabilizado de (14.3), por aditividad en las tres coordenadas de destino que intervienen en la resta. La estabilización para toda la colección racional se obtiene por intersección numerable.

Tras centrar en $x_i$ y cambiar la escala de duración, para $a>0$ racional, $b_n=-\sqrt{n/(2a)}$ y $b_n\le t$ escribo
$$
 A[(b_n,n)\to(t,1)]
 =A_1(t)+\max_{b_n\le u\le t}
       \{A[(b_n,n)\to(u,2)]-A_1(u)\}.
$$
Se escoge el último tiempo de salto. Los tiempos sucesivos pueden ser iguales y las curvas son continuas, por lo que no aparece término de salto ni excepción en $u=t$. El primer valor dentro de las llaves depende sólo de las curvas de índices $2,\ldots,n$. El máximo es medible, por ejemplo usando el simplex compacto de tiempos ordenados, parametrizado linealmente entre los extremos. Para cada $t_1<t_2$ racionales interiores a $I'$ se omiten sólo los $n$ iniciales con $n<2$ o $b_n>t_1$.

Al subir $A_1$ fuera de $I'\cup J'$, el máximo anterior hasta $t_1$ sólo puede bajar y el máximo sobre $[t_1,t_2]$ queda fijo. Resulta creciente la condición de que el último supere estrictamente al primero. El límite inferior de los eventos en $n$ es boreliano creciente en todo el espacio de trayectorias libres. Coincide casi seguramente con la variación estricta de la diferencia de las curvas en esos dos puntos, porque hay **igualdad eventual** de los incrementos estabilizados. Una mera convergencia a cero no habría permitido ese límite de indicadores.

La unión sobre pares racionales interiores cubre la variación estricta hasta extremos reales por continuidad y orden de incrementos. Para $a_+>0$ real la aproximación racional desde abajo produce la unión exacta de eventos por cruce y continuidad en el origen. El argumento no pide una cota para el índice de estabilización uniforme en $a_+$. Para $a_-=-\lceil V^6/s^{2/3}\rceil$, negativo racional, en un par de puntos $t_1<t_2$ de $J'$ se tiene la identidad de signos
$$
 \Delta_{[t_1,t_2]}(A_1-S(a_-,\cdot))
 =\Delta_{[-t_2,-t_1]}
       \big(S(a_-,-\cdot)-A_1(-\cdot)\big).
$$
A la derecha se aplica el mismo argumento con el ensamble reflejado y origen $|a_-|$. Subir la curva libre sube también su reflejada en el complemento reflejado. La intersección de las dos versiones es creciente en la **misma** primera curva libre. Sigue siendo una versión al condicionar, por desintegración de la igualdad casi segura. No se exige que la estabilización valga para toda modificación determinista de la primera línea. Tampoco se necesita que la versión creciente coincida con la geometría original bajo una ley de puentes libres.

### 5.3. Cobrar la persistencia sin sesgar las variaciones

La información $\mathcal F$ de 167–171 fija todas las curvas inferiores en ambos ensambles, ambas primeras curvas fuera de $O$, sus anclas en $z$ y los extremos de cada tramo. Dado esto, $E_J$ es creciente por §5.2 y $C_z$ decreciente en el producto de las curvas libres. Por §3, aplicando asociación a $E_J$ y $C_z^c$ y después la dominación de los puentes libres sólo al segundo factor,
$$
 \mathbb P(E_J\cap C_z\mid\mathcal F)
 \le \mathbb P(E_J\mid\mathcal F)\,
       \mathbb P_{\rm libres}(C_z\mid\mathcal F).
$$
Los requisitos de incrementos para usar este mayorante se imponen exclusivamente en los extremos fijados respecto de $z$. Basta el evento de esas comparaciones finitas, medible en $\mathcal F$, con fallo $e_V$. No se condiciona en el módulo de trayectorias interiores.

Cada componente da para la suma un puente de varianza cuatro. A distancias $a,b'\ge0$ de los extremos al techo común, reflexión da $1-\exp(-ab'/(2h))$ para la no superación en longitud $h$. Esto incluye probabilidad cero si una distancia es cero. Si es negativa se descarta la prueba por imposible. Las restricciones ya fijadas en $I,J$ sólo pueden reducir la probabilidad. Pongo $M=V^6$ y $R_0=R_*$ para exhibir los costos. Para $J=[z-2b,z-b]$ las cotas de cada tramo, truncables por uno, son
$$
 \begin{array}{c|c|c}
 \text{tramo} & \text{longitud} &\text{cota}\\ \hline
 \text{izquierdo} & R_0-2b & C M^2(\sqrt b+\alpha)/\sqrt{R_0}\\
 \text{central} & b & C M(\sqrt b+\alpha)\alpha/b\\
 \text{derecho} & R_0-q & C M\alpha/\sqrt{R_0}.
 \end{array}
$$
En la primera fila se usó $2b\le\delta<R_0/4$ y $\alpha\le\sqrt{R_0}$. En la central el extremo $z$ tiene exactamente brecha $c_0\alpha$. En la derecha la oscilación hasta $z+q$ da brecha $\le(c_0+2)\alpha$. Si $b\ge\alpha^2$ se multiplica y cancela $\sqrt b$. Si $b<\alpha^2$ se toma uno en la central. En el último intervalo $[z-b_0,z]$ sólo quedan las dos filas exteriores con $\sqrt{b_0}\le\sqrt{2q}\le\sqrt2\alpha$. La independencia de las piezas de los puentes libres da en todos los casos
$$
 C M^4\alpha^2/R_0=C V^{54}\alpha^2.
$$
Integrar primero contra $\mathbb P(E_J\mid\mathcal F)$, sumar los fallos y aplicar §5.1 cuesta a lo sumo
$$
 C V^{54+1+21}\alpha^2\delta^{1.49}+e_V
 = C V^{76}q^{1.5611}+e_V.
$$
Con §4 y el fallo de (Orden) queda, por ejemplo, la forma uniforme
$$
 \boxed{\ \mathbb P(E_+\cap C_z)\le C V^{80}q^{1.55}+e_V.\ }
$$
Los exponentes del prefactor son independientes del exponente negativo elegido para $q$.

## 6. El paso finito, líneas 214–277

### 6.1. Leyes exteriores y cortes físicos

Uso los relojes ordinarios y la convención de [01, líneas 5–22](../prueba/01_modelo.md). Los cobros en $(Ts,Tt]$ incluyen las permanencias y la marca en un corte corresponde al tramo anterior. Una fila de corte se representa por una celda real semiabierta de la aplicación
$$
 i_s(x)=\lfloor\theta+cTs+\tau T^{2/3}x\rfloor.
$$
Se recorren todos los enteros, con la misma fila a ambos lados del corte para cada $x$. En [N293, 5–15](../alternativas/finito_barreras.md) el sumando afín es $r(i_t-i_s)-T(t-s)v(r)$, aditivo sin residuo. Por ello $A_{s,t}$ se compone con $A_{t,1}$ mediante supremo sobre **una única coordenada** en el corte, siempre con el crudo. La composición de $R$ es simultánea por DOV. En 227–239 el primer caso se reduce a $Y^s$ maximizando primero en $z$ y el segundo a $Y^t$ maximizando primero en $x$. No se invoca una identidad entre las leyes de los dos núcleos para esa reducción.

Para $0<s<1$ el tramo $A_{s,1}$ hacia una fila física fija admite casi seguramente sólo un número finito de orígenes posibles por el alcance de Poisson. Al menos la permanencia da uno. Sus celdas son acotadas y $H_i$ es continua y finita. El supremo mixto es real. En $s=0$ puede usarse directamente $Y^0=A^{\rm fin}_{0,1}$ al evaluar el test, comprobando la identidad con la composición cruda en el evento de acceso. En §8 cuantifico el descarte.

Para una losa de inicio $s$ y duración $w$, defino $S=Tw$, $j=\lfloor\theta+cTs\rfloor$ y $\vartheta=\theta+cTs-j$. En tiempo local $u$,
$$
 i_{s+wu}(w^{2/3}x')-j
   =\lfloor\vartheta+cSu+\tau S^{2/3}x'\rfloor .
$$
Las alturas en unidades originales son $w^{1/3}$ por las nuevas. Es la línea **89** de [N318](../alternativas/finito_perfil.md), que convendría incluir en el rango de líneas de la tabla de N326, donde la entrada de N318 acaba en 87. Esta precisión de la referencia no cambia la prueba. El precio, la dirección y la fase son deterministas, con uniformidad exterior en compactos interiores para el precio y en todo el intervalo de fases.

La independencia del exterior tiene dos usos diferentes. Para la comparación en el centro se fija $(R_{0,s},A_{t,1})$, independiente de cada una de las losas de prueba. Para sustituir la columna futura, el exterior admisible es el pasado $R_{0,s}$, sin la losa $A_{t,1}$. En ambos casos se aplica la **desigualdad de medias** de [N318, 17–29 y 78–89](../alternativas/finito_perfil.md) a cada exterior admisible. Los acoplamientos para entradas diferentes no precisan ser conjuntos ni medibles en el exterior. Si el tamaño de los datos excede el permitido se paga con la cota de los tests y la probabilidad de ese exceso en la ley exterior.

Para toda caja de posiciones de radio polinómico $D_0$ y duración $w\ge d$, la velocidad necesaria entre cualquier par de filas es
$$
 c+O\big((1+T^{2/3}D_0)/(Tw)\big).
$$
Queda en un compacto de $(0,1)$ para los horizontes elegidos. El fallo de acceso cuesta $C e^{-c' Tw}$ por pareja, por la cola inferior de un Poisson de media $Tw$. El número de parejas de filas en dos ventanas de esa caja es $O((1+T^{2/3}D_0)^2)$. Esta unión y las uniones polinómicas en $v$ se absorben en el costo exponencial a duración física mínima $dT$. Las demás excepciones estimadas sólo por potencias de $v$ se suman por ventanas macroscópicas, sin multiplicarlas por el número de filas.

### 6.2. Techos, pisos diagonales y exclusión del exterior

Comprobé 243–261 con [60, 24–71 y 97–117](../prueba/60_compacidad.md), [61, 13–48](../prueba/61_conversion.md) y [70, 44–51](../prueba/70_interfaces.md). En las unidades de duración uno del tramo, (Tramo) da el techo $Z-32|x'-z'|$ para **todo** origen en la recta y todo destino en una ventana final unitaria. Se traslada el eje a la ventana. Se tiene $\delta_{\rm tramo}=1+1/S$, el redondeo de las posiciones cuesta $O(S^{-2/3})$ y se puede elegir el descuento de (Tramo) suficientemente grande usando las cotas de $\tau,\sigma$ y sus inversas. La diagonal en toda la ventana tiene piso $-Z$ por (Puente-E), quitando la falta de acceso. Aquí $Z$ admite momentos uniformes de todos los órdenes. En $R$ basta trasladar la ventana y absorber el crecimiento sublineal de (Global) en la parábola. Sólo se usan tramos deterministas y uniones sobre ellos.

Para destino fijo ya basta la ventana que lo contiene. Para origen fijo y destino libre, si $n$ indexa las ventanas finales respecto de ese origen, exigir $Z\le v(1+|n|)^{1/4}$ cuesta $O_m(v^{-m})$ en total, por Markov de orden mayor que $\max(m,4)$. Como $|n|\le 1+|x'-z'|$, al absorber parte del descuento se pierde a lo sumo $C(v+v^{4/3})$. Se deduce (Un extremo) en ambas orientaciones al multiplicar por $w^{1/3}$. Para el centro, $d^{1/3}=\sqrt\ell$. Con $n$ relativo a cero,
$$
 \sqrt\ell(1+|z|/\ell)^{1/4}\le (1+|z|)^{1/4}.
$$
En las $O(1+L/\ell)$ ventanas finales locales se exige directamente $Z\le Cv$, eligiendo el orden de Markov después de $B$. Quedan las tres afirmaciones de (Centro), incluida la segunda con $x$ libre.

En el interior $s,1-t\ge\gamma\ge v^{-200}$. Para el competidor $x=z=y_i$ las dos posiciones en $H_i(y_i)$, al dividir por $s^{2/3}$, tienen módulo $\le v^{1+400/3}\le v^{135}$. [N314, (Ventana), 7–22](../alternativas/semilla_tasa.md) con $u=v^{300}$ da piso $-C v^{300}$. Las otras contribuciones son diagonales. El techo global de la suma se puede tomar
$$
 C v^2 + C v(1+|z|)^{1/4}
               -8|x-x_i|-8|z-y_i|.
$$
Absorbiendo la potencia de $|z|$ se obtiene fuera del radio $L/2$ para cualquiera de las coordenadas un valor menor que el piso con margen creciente. Lo mismo para $H_i+G_i$ con $x=z$. El argumento usa supremos y no depende de seleccionar puntos de realización. Para las alturas en las ventanas de radio $4L$ sirve $u=v^{1600}$ en (Ventana), pues $4L v^{400/3}=4v^{600+400/3}<v^{800}$ para $v$ grande. Los fallos son del orden admitido para el tiempo elegido en §9.

### 6.3. Localización uniforme en los pegados

Para las celdas que tocan $[-2L,2L]$ se tiene $|z|\le V$ en el extremo izquierdo para $v$ grande. El control de §2 en cada una cuesta $e_V$ y se une sobre $O(kL/q)$ consultas. El extremo del argumento al que se aplicará (Celda-Airy) usa $w=1-t\ge\gamma$, no la duración $d$ central. Para $D$ de 267, cualquier pegado permitido y cada $H_i|_D$ satisfacen
$$
 |f(x)-f(z)|\le C V^6\sqrt q\,(2+|x-z|/q),\qquad x\in D,\ |z|\le L.
$$
Lo da el número de interiores de celdas recorridos. Los pegados anclados tienen por tanto tamaño a lo sumo $C L V^6/\sqrt q$ en valor absoluto. El control es simultáneo, sin una unión sobre todos los pegados.

Para $x\in D$, el exceso sobre $f(z)$ queda acotado por
$$
 C V^6\sqrt q+C v\sqrt\ell
       -\left(8/\sqrt\ell-C V^6/\sqrt q\right)|x-z|.
$$
Las comparaciones de potencias necesarias son
$$
 V^6\sqrt{\ell/q}=V^6\ell^{0.005}=o(1),\quad
 v\ell/q=v\ell^{0.01}=o(1),\quad
 V^6\sqrt q/\alpha=V^6 q^{0.01}=o(1),\quad
 v\sqrt\ell/\alpha=v\ell^{0.0149}=o(1).
$$
El competidor diagonal tiene exceso $\ge-C v\sqrt\ell$. Por eso se excluye $|x-z|\ge q$ y la desviación del supremo respecto de $f(z)$ es menor que $\alpha/3$. Para $H_i$ completo y $x$ fuera de $D$, el techo $C v^2$ para $H_i(x)$ y el piso $-C v^{1600}$ para $H_i(z)$ son dominados por $8L/\sqrt\ell$ al aumentar $B$. Esto verifica (Localizar) aun para el dato sin recortar.

## 7. Actividad, sustitución de columna y suma, líneas 281–335

### 7.1. Celdas físicas y celdas del pegado

Las celdas de $q\mathbb Z$ son cerradas para construir $D,D_i$ y decidir actividad. Las celdas físicas de $i_t$ siguen siendo semiabiertas al calcular valores. En una intersección cerrada con $[-L,L]$ se toma el supremo sobre las piezas físicas reales, con el valor efectivo en cada extremo incluido. Un extremo común de dos celdas de pegado puede contarse dos veces con el **mismo** valor efectivo. Un intervalo físico que sólo toque la consulta por su extremo excluido no aporta siquiera un candidato. En cada pieza de interior no vacío se pueden usar puntos densos para el supremo de las partes continuas más una constante y añadir aparte los extremos incluidos y los cortes de malla. Esto cubre también el test que combina una salida continua de $R$ con una columna escalonada. Los supremos en toda la recta se obtienen por exhaustión de intervalos acotados. La elección de los activos y del índice menor entre ellos es medible por comparaciones finitas. Los $D_i$ son uniones finitas de compactos a posiciones conocidas.

Si hay acceso en la caja, $D_i$ contiene al menos una de las intersecciones que dan el máximo de los supremos de las celdas. En los controles, el supremo de $H_i+G_i$ sobre $D_i$ es $m_i$ y fuera de $D_i$ en la ventana se pierde al menos $\alpha$. El cambio al añadir $P$ cuesta menos de $\alpha/3$ en ambos lados, así que la pérdida no se recupera. Esto da (Activos), con $|V_i(P)-m_i|\le\alpha$. No hace falta que un máximo se alcance sobre una pieza semiabierta.

### 7.2. Retirar la columna conservando el evento correcto

Si $i$ está activo en $I$, hay una intersección que forma parte de $D_i$ a distancia $\le q$ de $I$. Su diámetro es $\le q$, por lo que está **entera** en $I+[-2q,2q]$. Además $|z|\le L+3q$ para el extremo izquierdo de $I$. Al levantar el dato en $2\alpha$ sobre esa intersección queda un supremo de al menos $m_i+\alpha$, frente a $m_i$ sobre $J_0$ sin levantarlo. El recorte por $K=v^{400}$ es inactivo en los controles de OSBD, por el techo $C v^2$ de la suma y el piso $-C v^{300}$. Fuera de esos controles sigue siendo cierto que $0\le\Delta(P')\le2\alpha$ por monotonía y contracción del recorte. Las dos acciones tienen el mismo soporte de entrada, así que si ambas valen $-\infty$ se envían al mismo extremo del recorte.

La primera cota de 298–301 se obtiene en la ley original, pagando el fallo de los controles. Para la segunda se integra por separado cada media recortada a pasado fijo, contra $\mathbf1_{E_+}$. La cota de las entradas en $J_0$ y la restricción $E_+$ sólo usan $R_{0,s}$. Antes de invocar (Una) se han quitado las exigencias sobre $A_{t,1}$, en particular la actividad y el éxito del recorte. No se compara un test de la diferencia de dos acciones conjuntas. La linealidad de la esperanza y la cota individual bastan. El costo de las dos medias se divide por $\alpha$ una vez. Se puede aplicar luego $0\le\Delta(R_{t,1})\le2\alpha$ en la medida ordinaria de referencia.

Un incremento positivo después de recortar obliga a un incremento estricto del supremo sin recortar. Por tanto algún punto de $I+[-3q,3q]$ da un valor de $H_i+G$ a lo sumo $2\alpha$ por debajo del supremo en $J_0$. Está a distancia $\le4q$ de $z$. Las dos oscilaciones de §2, cada una a lo sumo $\alpha$, prueban $C_z$ con $c_0=4$ ya que $[z-R_*,z+R_*]\subset J_0$. Sólo se ha conservado la actividad de $i$ como paso previo. La variación $E_+$ coincide con la de §5 y $G$ es una columna independiente de referencia. Por la cota final de ese apartado y la unión,
$$
 \mathbb P(\text{incompatible})
 \le C v^2 L V^{80} q^{0.55}+\mathfrak e.
$$
Las posiciones repetidas no aportan variación. Esta comparación no pide regularidad de la diferencia de dos salidas de OSBD ni separación de sus coordenadas.

### 7.3. Cambio de una losa

En compatibilidad, si $z'\in D_i$ todas las celdas que tocan $[z'-q,z'+q]$ tienen activo $i$. En cada una el índice elegido tiene los mismos incrementos que $H_i$, por monotonía de la diferencia y variación nula. Por continuidad en las uniones, $F-H_i$ es constante en ese intervalo completo. El exterior determina $F$ y la elección de compatibilidad. Por (Localizar) y (Activos) se obtiene 319–321. La aplicación a la salida única $PF$ es 1-Lipschitz para la norma uniforme, incluso con esos costos exteriores escalonados. Se evalúa para toda realización de la losa, rellenando salidas sin acceso de manera medible. El costo de haber usado la identidad sólo en un evento bueno se paga por ley marginal.

En incompatibilidad el término constante de Taylor es exterior. Cada término de primer orden se calcula con una sola entrada $H_i|_D$ y el recorte de 328–329. El recorte coincide con $V_i(P)-m_i$ en los controles y la comparación individual es Lipschitz. La derivada del test suavizado en una coordenada es de módulo $\le1$. En cada error de sustitución sobre el fallo se paga a lo sumo $2+k$ por el tamaño de los tests. El acoplamiento usado para comparar una entrada individual no se transfiere a las demás. Todos los costos de fallos anteriores se pueden estimar incondicionalmente.

Al convolucionar como en [N317, 280–286](intercambio_cuantitativo.md) el desplazamiento en norma máxima es $\le1/v$ independientemente de $k$. La norma integral de dos derivadas de la densidad producto es $\le C v^2$, tanto sobre el mismo factor como sobre dos distintos. El error de Taylor en incompatibilidad y buen control queda acotado por $C v^2 k^2\alpha^2$. Su esperanza se estima con la probabilidad **exterior** de incompatibilidad, sin dividir por la probabilidad de control. Los errores del suavizado sólo se agregan en los extremos del telescopio. Así el costo interior principal, sumado en $l$ pasos como máximo, es
$$
 C v^6 L V^{80}\ell^{-3/2}q^{0.55}\alpha^2
 = C v^{49406}\ell^{-1.5+0.5445+0.9702}
 = C v^{49406}\ell^{0.0147}.
$$
La cuenta incluye ambas uniones, en celdas y en pares, y el factor de dimensión del resto. Los costos de las comparaciones individuales y de los fallos se controlan en §9.

## 8. El intervalo inicial y el final, líneas 339–345

Para no apoyar la prueba en un límite en el tiempo cero, hice el cálculo directamente. Con $\gamma=\lceil l v^{-200}\rceil/l$ se tiene $\gamma\in[v^{-200},2v^{-200}]$ cuando $B>200$. Los tiempos $\gamma,1-\gamma$ pertenecen a la malla y entre ellos hay exactamente $l-2\lceil l v^{-200}\rceil$ pasos.

En el primer extremo dejo común $Q_i(z)=A_{\gamma,1}(z;y_i)$. La pareja de vectores a comparar, en acceso de la consulta directa de OSBD, está dada por las expresiones
$$
 \sup_z\{P_{0,\gamma}(x_i;z)+Q_i(z)\},\qquad P=A,\ R .
$$
La primera es el valor crudo directo por composición física, con $i_\gamma(z)$ idéntica en ambos términos. La segunda es exactamente $Y_i^\gamma$. La fase del núcleo largo es $\{\theta+cT\gamma\}$ en unidades propias. El competidor común $z=x_i$ usa la fila **del corte** $i_\gamma(x_i)$, que generalmente es distinta de $i_0(x_i)$. No se ha mantenido fija la fila inicial a lo largo del intervalo. La diferencia de filas del corto es $cT\gamma+O(1)$, como corresponde a su diagonal. Si dos $x_i$ distintos comparten una fila inicial, siguen siendo válidos los argumentos para cada uno con sus respectivos competidores, y se unen las excepciones en $k$.

En el otro extremo se toma $Q_i(z)=R_{0,1-\gamma}(x_i;z)$ común y el término corto es $P_{1-\gamma,1}(z;y_i)$ para $P=A,R$. El competidor se toma en $z=y_i$. Así se comparan $Y^{1-\gamma}$ e $Y^1$. En las dos comparaciones se puede realizar la pareja con la losa larga común y los núcleos cortos independientes de ella. En el primer caso los dos tramos de OSBD usan las mismas convenciones de marca y celdas de §6.1. En el segundo, la composición de dos losas de referencia es la de DOV.

Denotando el competidor por $a_i$ y el término corto por $P_i(z)$, las cotas obtenidas en §6.2 dan
$$
 \begin{aligned}
 P_i(z)&\le C v^2\gamma^{1/3}-8\gamma^{-1/3}|z-a_i|,&
 P_i(a_i)&\ge-C v^2\gamma^{1/3},\\
 Q_i(z)&\le C v^2,& Q_i(a_i)&\ge-C v^4 .
 \end{aligned}
$$
Para el piso largo basta (Ventana) con $u=v^4$, pues $w=1-\gamma>1/2$ y las posiciones en unidades de esa losa tienen tamaño $O(v)$. El término $\gamma^{-1/3}v^{-40}\ge 2^{-1/3}v^{80/3}$ domina $v^4$. Por eso se excluye $|z-a_i|\ge v^{-40}$ con margen, aun si algún valor lejano es $-\infty$.

En el intervalo que sobrevive la distancia espacial en unidades largas es $\le 2^{2/3}v^{-40}$. En [N314, 7–22 y 52–58](../alternativas/semilla_tasa.md), el módulo para OSBD alcanza la coordenada de **entrada** por inversión con vecino y el módulo para $R$ vale en ambas. La malla inferior $\Delta\le e^{-v^4}$ es despreciable frente a $v^{-40}$ y se usa $b(r)=v^2(\sqrt r+r)$ a $r=2^{2/3}v^{-40}$. Multiplicando de vuelta por $w^{1/3}$,
$$
 |Q_i(z)-Q_i(a_i)|\le C v^{-18}.
$$
En particular, los cruces de bordes de celdas en la entrada del tramo largo de OSBD ya están cubiertos por (Ventana). En los dos extremos se obtiene
$$
 -C v^2\gamma^{1/3}\le
    \sup_z(P_i(z)+Q_i(z))-Q_i(a_i)
    \le C v^{-18}+C v^2\gamma^{1/3}.
$$
La cota es simultánea en $k\le v$ salvo las excepciones pagadas por unión. No se intenta un remuestreo del campo largo condicionado a que la losa corta haya tenido éxito.

El acceso global de las $k$ evaluaciones directas falla con probabilidad $\le C v e^{-c'T}\le C e^{-c''T}$ por §6.1. En su complemento $H^+=H$. Al pasar entre la ley final real y la ley normalizada sobre el acceso de toda la lista se paga, para un test de módulo uno, a lo sumo dos veces la probabilidad de fallo, descomponiendo la ley real según ese evento. Ningún máximo de caminos se calcula con $H^+$. El efecto de los dos intervalos cortos es $O(v^{-18}+v^{-194/3})+\mathfrak e$, suficiente para (Hoja-log).

## 9. Una elección explícita y el paso al campo, líneas 347–364

### 9.1. Cierre simultáneo de los parámetros

Para que sea verificable la independencia de las potencias de $B$, probé la siguiente elección adicional. No se busca optimizar el exponente. Tomo
$$
 B=10^7,\qquad a=100 B=10^9,\qquad T\ge\exp(v^a).
$$
Con $l=\lceil v^B\rceil$ se tiene $\ell\asymp v^{-2B/3}$, $q\asymp v^{-0.66B}$, $\alpha\asymp v^{-0.3234 B}$. En particular $q\le V^{-1000}$ y $\log(1/q)\le V$ para $v$ grande. Se cumplen todas las comparaciones de §6.3, incluida $L/\sqrt\ell\gg v^{1600}$. En §7.3 la cota principal es
$$
 C v^{49406-0.0098 B}=C v^{-48594}.
$$
La potencia negativa excede lo necesario para $O(v^{-1})$.

En todas las llamadas a (Una) el intervalo tiene duración $w\ge d$. Al pasar a unidades de tiempo uno las posiciones crecen a lo sumo por $O(v^{2B/3})$ y las alturas por $O(v^{B/3})$. Antes del cambio los soportes y posiciones tienen módulo $\le 3L$, las entradas simples tamaño $\le C v^{1600}+2$ y el pegado tamaño $\le C L V^6/\sqrt q$. En particular este último, ya cambiado, cuesta a lo sumo $C v^{4260+(0.33+1/3)B}$. Sirve para todos los datos admisibles de (Una)
$$
 D_{\rm Una}=v^{2B},\qquad u_{\rm Una}=v^{4B+1},\qquad \epsilon=v^{-10B}.
$$
Se verifica $u_{\rm Una}\gg D_{\rm Una}^2+\log(1/\epsilon)$ y
$$
 D_{\rm Una}u_{\rm Una}^3\epsilon^{-2}=v^{34B+3}
 \ll \log(Tw),\qquad \log(Tw)\ge v^a/2 .
$$
Los tests de comparación de una salida en unidades de esa losa tienen constante Lipschitz $\le1$ al incluir el factor $w^{1/3}\le1$, y módulo $\le v^{400}+1$. El error de una media es $\le\epsilon+C(v^{400}+1)e^{-c u_{\rm Una}}$. En el retiro de columnas, el número total de esas comparaciones multiplicado por el peso $\alpha^{-1}$ es a lo sumo
$$
 C l v^2(1+L/q)\alpha^{-1}
 \le C v^{602+1.9834 B}<v^{3B}.
$$
En los pasos compatibles e incompatibles se usan a lo sumo $l(1+k)$ comparaciones. Bastan por tanto las precisiones fijadas, incluso contando ambos signos y todos los recortes.

Los usos de (Ventana) hasta $u=v^{1600}$ cumplen su restricción con ese mismo tiempo. Las uniones de ventanas, celdas, tramos e índices son de orden polinómico fijo una vez escogido $B$. Las cotas geométricas por momentos o por $e_V$ permiten elegir el orden de fallo después de esos conteos, por ejemplo $v^{-20B}$ por estimación antes de las uniones polinómicas. Sólo el acceso emplea una unión que crece también con $T$, con la cola exponencial física de §6.1. Esta cuenta necesita una precisión polinómica finita de (Una). La notación $\mathfrak e$ de 223 permite cambiar $a$ si se piden otras precisiones. No se infiere que un único $a$ permita precisiones arbitrariamente altas a partir del cálculo anterior.

### 9.2. Verificación del uso de N319

Revisé [N319, líneas 5–143](../alternativas/finito_campo.md) con la nueva hipótesis de hoja. En la aplicación a $W_p$, $p$ fijo, escribo $\delta'$ para el exponente de la ventana y tomo $\delta'<1/12$ suficientemente pequeño, $\beta>\max(16/3+2\delta',1+p/3)$. El entero
$$
 n=\lfloor(\tfrac12\log T)^{1/(a\beta)}\rfloor
$$
tiende a infinito y, con $v=n^\beta$, se tiene $\log(T/n)\ge\frac12\log T\ge v^a$. También se necesita $n^{2\delta'}\le\sqrt{\log(T/n)}$ en N319, línea 91. Se cumple tomando $4\delta'<a\beta$, automático con el $a$ precedente. Este requisito importa al usar la reducción con un exponente abstracto pequeño.

* La red temporal $1/n$ y espacial $n^{-8/3}$ en radio $2n^{\delta'}$ tiene $O(n^{16/3+2\delta'})\le v$ entradas por matriz y posiciones de módulo $\le 2n^{2/3+\delta'}\le v$ en unidades elementales. Se puede ordenar por origen sin cambiar los tests en norma máxima. El cambio de fase del §6.1 vale también si el tiempo de inicio es negativo.
* En un compacto interior ampliado, el redondeo de consultas cuesta $O(n^{-1/3+\delta'})$ en norma $p$ del supremo por DOV 10.5 y por [60, 171–198](../prueba/60_compacidad.md) con la interpolación de [61, 52–65](../prueba/61_conversion.md). Para el interpolado basta encadenar las aristas con un orden $p'>\max(p,4/\delta')$. Las normas de los máximos a nivel $j$ cuestan $C2^{-j(1/3-4/p')}$ y por debajo de la malla rige la interpolación multilineal. La fase común añade un desplazamiento determinista $O(T^{-2/3})$ a ambas posiciones, admisible en las cotas de aristas y conectores. El error al campo final de $O(T^{-1/40})$ es menor. Hay momentos de los supremos de todo orden.
* En cada corte se usa (Tramo) sobre los **dos intervalos completos** de la consulta que lo rodean, con los pesos en los extremos fijos, o (Global) y la parábola de referencia. El techo $C(1+Z)-c|z|$ excluye $|z|>n^{\delta'}$ frente al piso $-n^{\delta'/4}$ salvo costo $O_m(n^{-m})$ por momentos y unión. El argumento es simultáneo en las consultas redondeadas y cortes, sin sumar $n$ prefactores para decidir el radio.
* Para el módulo de una losa a tiempo físico $S=T/n$ se divide en cajas unitarias solapadas. En la caja de centro $(x_0,y_0)$, cambiar a $c'=c+\tau S^{-1/3}(y_0-x_0)$ y trasladar por el entero $K$ de N319, 79–90, representa exactamente las dos filas. El precio nuevo está en un compacto interior ampliado, a distancia $\le C n^{\delta'+2/3}S^{-1/3}$ del anterior por las secantes. El módulo de (Ventana) con $u=n^{2\delta'}$ a distancia $O(n^{-2})$ cuesta $O(n^{-1+\delta'})$. La diferencia al volver al centrado varía en $O(n^{\delta'+2/3}(n^{-2}+S^{-2/3}))$, menor. Para $R$ se usa DOV 10.5 en caja polinómica y la variación de la parábola. Al deshacer las unidades y redondear cada posición intermedia se paga $O(n^{-4/3+\delta'})$ por hoja, y $O(n^{-1/3+\delta'})$ en total. La comparación por debajo admite cadenas próximas al supremo. Por arriba la cadena discretizada ya era admisible. El piso de las matrices coincide con el crudo en el acceso elemental.
* Para $\rho=1\wedge\|\cdot\|_\infty$, las leyes de matrices se acoplan con costo medio $C/v$ por cuantización finita y la dualidad de N319, 104–112. La envolvente de los potenciales de transporte es 1-Lipschitz con oscilación $\le1$, de modo que (Hoja-log) la controla sin costo de dimensión. El producto de tablas es válido por independencia de los intervalos elementales en cada marginal. Sortear cada campo completo dado su propio código restaura la ley completa. No se necesita independencia entre acoplamiento y controles de la malla.
* La suma $V_n$ de los costos truncados de los intervalos tiene esperanza $O(n^{1-\beta})$. Si $V_n<1$ y hay éxito geométrico, el error adicional entre máximos de cadenas es $\le n^{-1/3}V_n$. Sobre el fallo se aplican los momentos del supremo de los campos originales en el compacto ampliado. El costo en norma $p$ es $O(n^{-(\beta-1)(1/p-1/p')})$ con $p'>p$ tan grande como se quiera. La condición $\beta>1+p/3$ basta.

Se obtiene $(1/3-\delta')/(a\beta)$ como exponente de $\log T$ y, variando los parámetros, todo $\theta<1/(a\max(16,3+p))$ positivo. El acoplamiento puede depender del orden y el compacto. El control en norma para el campo con piso y el interpolado coexiste con el fallo exponencial de acceso simultáneo para el crudo. El valor $-\infty$ impide en general una afirmación de norma cruda incondicional.

## 10. Qué depende de la cota de tres caminos

Con los exponentes escritos en N326, cualquier control de (Tres) de la forma $C V^C\delta^\kappa+e_V$ con $\kappa\ge19/13$ alcanzaría para (Celda-Airy), puesto que $0.98+0.39(19/13)=1.55$. El prefactor explícito y el $a$ numérico de §9 usan la forma de ASV. La existencia de algún $a$ tolera otras potencias fijas del prefactor.

Hay además holgura si interesara sólo (Hoja-log) bajo una estimación más débil. Como observación condicional, supóngase una cota para tres geodésicas entre ventanas a tiempo uno de la forma $C X^\kappa Y^C$ para $0<X\le1$, $Y\ge1$, con cualquier $\kappa>1$ fijo. Escríbase $\alpha=q^p$ con $p<1/2$ cercano a $1/2$, $\delta=q^r$ con $r=2p/(1+\kappa)$ y $q=\ell^\chi$ con $\chi<1$ cercano a uno. Aquí $p$ sólo designa la potencia de la tolerancia. Se conserva $q<\delta$, $\alpha^2\ll\delta$ y la absorción de las oscilaciones al aumentar $B_0$. Los exponentes de las dos ramas pasan a $4p-r$ y $2p+r\kappa$, iguales por elección de $r$. La localización usa $\ell^{(1-\chi)/2}$ y $q^{1/2-p}$ para absorber los prefactores. Tras sumar celdas, Taylor y tiempos, la potencia de $\ell$ es
$$
 \chi(6p-r-1)-3/2\ \longrightarrow\
   \tfrac12-\frac1{1+\kappa}>0
 \qquad (p\uparrow1/2,\ \chi\uparrow1).
$$
Se pueden fijar los parámetros con holgura y luego aumentar $B$ y $a$. Esta variante muestra el umbral suficiente del argumento. No demuestra por sí misma una estimación externa de tres caminos.

## 11. Fuentes locales y límites de la lectura

Leí N326 completa y consulté los tramos indicados debajo bajo `avances/auditoria_kpz/`. Durante la lectura se archivó N297 como N332 y se cambió el archivo vivo a N333. El determinante citado en N326, línea 115, es idéntico en N332, 191–197, y en N333, 208–214. Las horas corresponden a Chile. Las versiones externas y los lugares exactos de los enunciados utilizados están enlazados en los apartados correspondientes.

| Archivo | Líneas | Modificación | SHA-256 |
|---|---|---|---|
| `lecturas/separacion_airy.md` | 1–384 | 2026-12-15T04:35:44.967193-03:00 | `1fe42614bd6b9606ec0314d9d248ab675a2fab9d13acfa2707defd3e0264ae5a` |
| `alternativas/finito_barreras.md` | 5–34 | 2026-12-15T03:33:52.761764-03:00 | `2b3b6fbb61577c13a1c3a564fd97241d2906e63a718600f0487c0a271f89ed0f` |
| `alternativas/semilla_tasa.md` | 1–58 | 2026-12-15T04:03:04.274011-03:00 | `f20b88b06ecd75ab5865be632fa0debaab81a88c14c33aff1f0f7e29cafe54fe` |
| `alternativas/finito_perfil.md` | 1–89 | 2026-12-15T04:07:37.551959-03:00 | `886cded1f8c94c9ba653e1d510b6cd571dc254060ce080214f217092ace7bc51` |
| `alternativas/finito_campo.md` | 1–143 | 2026-12-15T04:12:29.237358-03:00 | `05e64be471630296cb699c293afe782a15a88aa1746cb46c86eebbb2f14d9108` |
| `lecturas/intercambio_cuantitativo.md` | 85–135, 139–164, 193–215, 261–289 | 2026-12-15T04:00:32.808093-03:00 | `b7e92149360b63762d53a124d1919577bcb8c2782954a8a70a7cc0e1217e8ce2` |
| `lecturas/horizonte.md` | 304–347 | 2026-12-15T03:54:10.996287-03:00 | `a19bd033d8727e0191f594f6360c95862afd25157eb0197e9eebf08cdaec640f` |
| `prueba/72_unicidad.md` | 186–202, 208–214, N333 | 2026-12-15T04:49:48.165339-03:00 | `2667900d18ddfd803944a82aa00c3cf90548e1996476fe294756cbad398cddf4` |
| `prueba/00_introduccion.md` | 5, 13, 42–44, 71 | 2026-12-15T03:49:18.607851-03:00 | `d95aeb9adc4b0b744adf86ac4c2664f2a1cf5134927cf89d7e7b756d92c828fe` |
| `prueba/01_modelo.md` | 1–42 | 2026-12-14T18:43:33.111771-03:00 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| `prueba/60_compacidad.md` | 1–145, 171–202 | 2026-12-14T18:25:20.142475-03:00 | `8d40c343c8410f87998bf1d767a26bf0d77da4c72598c377b90a919dd47831b4` |
| `prueba/61_conversion.md` | 1–79 | 2026-12-14T23:02:18.471511-03:00 | `82b19268d97219296e35220523af13fb37c6a93881bbe5490c27785c69b54761` |
| `prueba/70_interfaces.md` | 38–62 | 2026-12-15T00:52:20.153603-03:00 | `8ad3c73df092a9083c8d2be1cce48bbe658807dd9cd88d67559a8ff6b6d09801` |
| `revisadas/72_unicidad_v1.md` | 178–208, N297 conservada como N332 | 2026-12-15T03:47:20.816611-03:00 | `6343eccc7c41dc280954790e4f6afa5ebb2972aa96a2fd17b30f70e369d669d0` |
