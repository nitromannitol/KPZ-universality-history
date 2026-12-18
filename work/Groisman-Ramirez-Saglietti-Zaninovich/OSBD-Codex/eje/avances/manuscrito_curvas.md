# Trayectorias de OSBD cerca del eje

**Acción, confluencia y saltos de las geodésicas del directed landscape**

**Manuscrito de investigación · Tomo IV · 14 de diciembre de 2026**

## Resumen

Una altura máxima puede ser estable aunque cambie mucho el camino que la realiza. Para estudiar este fenómeno comparamos las cadenas de OSBD con todas las curvas de acción casi máxima de un mismo directed landscape. El régimen es el de los tres primeros tomos. La escala de columnas $K$ y la duración por columna $\ell$ tienden a infinito con $K\le\ell^\nu$ para un grado fijo. Se incluyen todos los exponentes $0<a<1$ en $K=T^{a+o(1)}$ y el centrado por la forma física.

La comparación da una tolerancia explícita tanto en el déficit como en las posiciones. Para puntas y umbral deterministas obtenemos convergencia de los conjuntos de curvas al mismo umbral. Cuando se mueven las puntas, la prueba conserva el límite variacional de los déficits. En el paisaje acotamos la probabilidad de encontrar varias curvas disjuntas casi óptimas entre dos ventanas, incluso si sus tamaños son muy distintos.

Fijando una punta y variando la otra a tiempo fijo, las geodésicas forman una familia ordenada con saltos. Damos una aproximación simultánea del grafo de todas ellas, incluyendo las dos alternativas en cada salto. Bajo las reglas de elección de la última parte se obtiene además convergencia de Skorokhod de trayectorias completas. Estos resultados se acoplan con el campo de alturas del tomo I.

## Modelo y comparación principal

**Coordenadas.** En cada columna entera un reloj de Poisson de tasa uno actualiza $h_i\leftarrow 1+\max(h_i,h_{i-1})$, con independencia entre columnas. Sean $B\ge2$ fijo y $z=(x,s;y,t)\in[-B,B]^4$ con $t-s\ge1/B$. Con $T=K\ell$, $w=2\ell K^{2/3}$ y $s_K=\sqrt\ell K^{1/3}$ observamos la caja de extremos
$$
           (Ts+w x,\lfloor Ks\rfloor),\qquad
           (Tt+w y,\lfloor Kt\rfloor).
$$
Reiniciamos en la caja con perfil comprendido entre la semilla y el plano. Las dos columnas extremas se incluyen. El centro de la altura es $K g(\ell)(t-s)+b_\ell w(y-x)$, con $g$ la forma física de [Vol] y $b_\ell$ cualquier apoyo superior determinista en $\ell$.

**Déficits.** Para cada cadena admisible, $d$ es la diferencia entre la altura máxima de ese perfil y el premio de la cadena, dividida por $s_K$. Su curva $f$ se obtiene al interpolar los tiempos de corte entre columnas, restar la recta característica y ajustar las puntas como en [185, §1]. Para una curva continua $\gamma$ en el paisaje, $a$ es la diferencia entre el valor $\mathcal L(z)$ y la acción de $\gamma$ definida en [183, §1].

**Teorema A. Aproximación bilateral.** Sea $R=K^\epsilon$ con $\epsilon>0$ suficientemente pequeño según el grado, como en [184]. Escribamos
$$
          E_R(q)=\sqrt{q/R}+R^{-2/3}\log^{2/3}(2+R).
$$
Para cada $D\ge1$ fijo, en el acoplamiento de [87] y salvo probabilidad $O(R^{-100})$ se tiene lo siguiente.

* Para toda cadena con $d\le D$ y cada elección de cortes existe una curva de déficit $a\le d+C R^{-3}$ a distancia uniforme de $f$ a lo sumo $C E_R(d)$.
* Para toda curva con $a\le D$ hay una cadena que visita todas las columnas, con $d\le a+C R^{-3}$ y alguna representación a distancia uniforme de $\gamma$ a lo sumo $C E_R(a)$.

Las cotas valen simultáneamente en las cajas del dominio y los perfiles, con las perturbaciones de [184, §1]. Al sustituir $w$ por $\tau$ en las puntas se usa $b_\ell\tau(y-x)$ en el centro de la altura. En la dirección de recuperación, una geodésica se aproxima por cadenas con pérdida permitida. El capítulo [190] precisa cuándo se puede conservar un umbral exacto.

## Tabla de alcances

| Resultado | Elecciones y alcance | Prueba |
|---|---|---|
| Acción | Todas las curvas con déficit acotado, puntas en un compacto, perfiles y cortes elegibles | [183]–[185] |
| Diámetro | Una pareja determinista, con error lineal en la tolerancia para cada radio fijo | [186]–[187] |
| Subniveles | Convergencia variacional en puntas variables. Distancia de Hausdorff al mismo nivel para datos deterministas | [188]–[190] |
| Curvas disjuntas | Ventanas deterministas. Extremos dentro de ellas elegidos con el paisaje | [191]–[194], [204] |
| Confluencia | Dos orígenes deterministas y un destino determinista común. Separación máxima y sus momentos | [195]–[196] |
| Puntas móviles | Centro determinista con perturbaciones incluso elegidas después de ver el campo | [197] |
| Plazos múltiples | Identidad para toda palabra finita con prefijos ordenados. Repulsión en el modelo de Poisson | [198]–[203] |
| Grafo y saltos | Intervalo y punta inmóvil prefijados. El cambio de parámetro usa una selección ordenada | [205]–[207] |

En [Vol], [Forma] y [Obs] están respectivamente los resultados sobre el campo, la expansión del centro y las simetrías y leyes conjuntas que se usan aquí. La numeración de los capítulos es común a la colección. Los enlaces de capítulos anteriores remiten a la ficha del tomo correspondiente. Los números de fórmulas se reinician en cada capítulo.

**Dos parámetros espaciales.** En este tomo el índice de columna, a escala $K$, sirve de parámetro de tiempo del paisaje. La posición aleatoria en esa representación se lee en los tiempos de las marcas. Al pasar a las columnas de un camino a tiempo físico fijo hay que cambiar de coordenadas. Esa comparación se aborda por separado en el capítulo 209 del tomo siguiente.

## Acción, diámetros y estabilidad

Para $z=(x,s;y,t)$ la acción es el ínfimo sobre particiones finitas,
$$
       W_z(\gamma)=\inf_{s=t_0<\cdots<t_m=t}
          \sum_{j=1}^m\mathcal L(\gamma(t_{j-1}),t_{j-1};
                                                \gamma(t_j),t_j).
$$
Las curvas unen las dos puntas. El conjunto $\mathcal C_z(a)$ de las de acción al menos $\mathcal L(z)-a$ es compacto para todo $a\ge0$, simultáneamente en las puntas. Para una pareja determinista hay una sola geodésica $\Gamma_z$ casi seguramente.

**Teorema B. Puntas móviles.** Alrededor de un $z$ determinista del dominio del teorema A consideremos todas las $z'$ obtenidas moviendo cada posición en a lo sumo $\delta\le1$ y cada tiempo en a lo sumo $\eta\le 1/(10B)$. Para $0<r\le1$ y $0\le a\le1$, con las trayectorias parametrizadas linealmente en $[0,1]$,
$$
 \begin{split}
 &\Pr\left\{\sup_{z'}\ \sup_{\gamma\in\mathcal C_{z'}(a)}
                         \|\gamma-\Gamma_z\|_\infty>r\right\}\\
 &\qquad\le C_B\min\left\{1,
       \frac{\delta+\eta^{2/3}\log^{2/3}(2/\eta)}r+
                  \frac a{r^2}\log^2(2/r)\right\}.
 \end{split}
$$
Se toma el valor continuo en $\eta=0$. Ésta es [197, (1)]. Para tiempos y destino comunes, si se desplaza el origen en $d>0$ y $H=t-s$, la probabilidad de separación máxima mayor que $r$ es comparable con $\min(1,d/r)$ hasta $r=c_0 H^{2/3}$ por [196]. Las constantes de esa última comparación son absolutas.

**Mecanismo.** Para las curvas casi óptimas de una misma pareja, [186] inclina el premio en una partición de tiempos. La invariancia de los residuos parabólicos da un cálculo de segundas diferencias. Para cambiar de puntas, [197] compara con curvas en los extremos de la ventana. Se recorta el camino en dos instantes a la vez para controlar un incremento, sin acumular el déficit de todos los nodos.

## Repulsión entre ventanas desiguales

Fijemos dos tiempos deterministas $s<t$, $H=t-s$, $0\le e\le f\le1$ y $a\ge0$. En esos tiempos se fijan intervalos de radios $e H^{2/3},f H^{2/3}$ en cualquier orden. Para $k\ge2$ entero sea $\mathcal A$ el evento de existencia de $k$ curvas entre esas ventanas, disjuntas en posiciones en todos los tiempos interiores y con suma de déficits a lo sumo $a H^{1/3}$. Cada déficit se mide entre las puntas de la propia curva. Se permiten coincidencias en los dos extremos.

**Teorema C. Desigualdad asimétrica.** Sean $m=k(k-1)/2$, $\alpha=\max(a,\sqrt e)$ y $F=\max(f,\alpha^2)$. Para $0<\alpha\le1/2$,
$$
        \Pr(\mathcal A)\le C_k\log^{C_k}(2/\alpha)
                                \alpha^m F^{(k^2-1-m)/2}.
$$
Para $\alpha=0$ la probabilidad es cero. También se tiene la cota
$$
        \Pr(\mathcal A)\le C_k\big(a+\sqrt{f\log(2/f)}\big)^{k^2-1}
$$
con el valor continuo en $f=0$. Si ambas ventanas son puntos esto da $C_k a^{k^2-1}$. Para tres curvas y una sola ventana que se estrecha, la primera desigualdad conserva la potencia tres en $\alpha$.

La primera parte de la prueba usa la repulsión de varias filas de la correspondencia de Robinson–Schensted–Knuth y la prolongación de cadenas libres. En [202] se identifica la pérdida de premio al exigir plazos individuales mediante una tabla triangular de brechas. La tabla y las estimaciones de puentes permiten tratar las dos escalas en [203]. Para el pasaje al paisaje, [204] aplica la comparación en una dirección auxiliar, con umbrales de tamaño que pueden depender de los radios.

[BGH] estudia geodésicas disjuntas con restricciones sobre las puntas. Las estimaciones de [194] y [204] permiten también déficit positivo. Las conclusiones cualitativas sobre ausencia de ciertas configuraciones se sitúan respecto de [Dau] y [DP] en [204].

## Saltos y convergencia de las familias de trayectorias

Fijemos $s<t$, un destino $(y,t)$ y un intervalo determinista compacto de posiciones iniciales $I$ de longitud positiva. Para todos los $x\in I$ a la vez, las geodésicas desde $(x,s)$ al destino son las dos versiones $\Gamma_x^-,\Gamma_x^+$ de [205]. En cada punto determinista coinciden casi seguramente. Los puntos donde difieren forman un conjunto numerable denso en el interior. Las dos funciones del origen toman valores en $C([s,t])$ con norma uniforme.

**El grafo.** Al considerar todas las curvas como pares de origen y trayectoria, el límite incluye ambas versiones. Para las comparaciones discretas de [206] se puede usar una cadena por origen, incluso cambiando el perfil de una caja a otra. Basta disponer de representantes en una malla suficientemente fina como se precisa en [206, §3]. Para déficit $O(R^{-3})$ la distancia de Hausdorff entre el cierre del conjunto discreto así formado y el grafo límite es $O(R^{-3/8})$ salvo probabilidad $O(R^{-3/8}\log^C(2+R))$.

**Teorema D. Alineamiento.** Para el origen variable usamos la semilla. Si se varía la posición final y se fija el origen, puede usarse un perfil común entre semilla y plano. Las columnas son las mismas para todo el intervalo y las inclusiones en tiempos físicos son $(u,v]$. Con la elección exacta de [207], continua a derecha y con límites izquierdos, sea $F_K$ la función de la posición variable. En las condiciones de [207, §1],
$$
       \Pr\{ d_J(F_K,\Gamma^+)> C R^{-3/8}\}
                   \le C R^{-3/8}\log^C(2+R).
$$
Aquí $d_J$ toma el ínfimo, sobre biyecciones crecientes $\lambda$ de $I$, del máximo entre la desviación uniforme de $\lambda$ de la identidad y la distancia uniforme entre $F_K$ y $\Gamma^+\circ\lambda$. Es una sola $\lambda$ para toda la trayectoria. La prueba parte del orden exacto de cortes y descarta una tercera rama durante cada transición. Los límites por la izquierda se tratan al final de [207].

## Dependencias y alcance de las comparaciones

**Relojes.** Los capítulos [184] y [185] parten del acoplamiento de [87], construido con la forma física completa y en un dominio creciente. En cada tamaño hay una misma realización para todas las cajas del evento de comparación. La extracción de [190] puede usar un nuevo acoplamiento entre tamaños distintos. Los resultados se refieren al régimen de un grado polinómico fijo y no afirman una tasa común cuando ese grado diverge.

**Acción.** La correspondencia de [185] da tolerancia en los dos sentidos y se aplica a caminos escogidos tras observar el ambiente. A fin de comparar al mismo nivel, [189] controla la variación de los subniveles en una punta y un nivel elegidos de antemano. [190, §3] incluye umbral cero y da la cota de fallo para la distancia de Hausdorff. La afirmación para extremos arbitrarios de [190, §2] es la de compacidad y convergencia variacional por extracción.

**Geometría.** La ley del residuo parabólico de cada hoja y los cambios de coordenadas se usan a través de [87] y [166]. Las curvas entre puntos aleatorios se controlan por eventos simultáneos o por restricciones a intervalos deterministas. En particular la unicidad para puntas prefijadas no se aplica a una selección de puntas que podría detectar un salto.

**Cadenas libres.** En [192]–[194] y [198]–[204] se usan palabras de Poisson como herramienta para estimaciones en el paisaje. Las condiciones explícitas sobre el número de filas, la duración y los radios figuran en [203, §1]. La prueba de [204] puede enviar primero el tamaño auxiliar a infinito con los radios fijos. [202] establece su identidad para palabras finitas arbitrarias.

**Relación entre las dos investigaciones.** Los capítulos [206] y [207] adaptan ideas de [DFP]. Los costos en los relojes se deducen de los capítulos de este eje. La numeración de capítulos de densidad fija es propia de aquella colección. Las rutas que empiezan por dos puntos se leen desde la carpeta del eje.

## Bibliografía

* **[Vol]** *Deposición balística unilateral cerca del eje. Fluctuaciones Tracy–Widom GUE y convergencia localmente uniforme al directed landscape*. Tomo I de la investigación cerca del eje, diciembre de 2026.

* **[Forma]** *La forma física de OSBD cerca del eje. Costo de las visitas, pendiente y tres correcciones al centro*. Tomo II de la investigación cerca del eje, diciembre de 2026.

* **[Obs]** *OSBD en un mismo ambiente cerca del eje. Direcciones, acoplamiento y leyes empíricas de las alturas y los campos*. Tomo III de la investigación cerca del eje, diciembre de 2026.

* **[DOV]** Duncan Dauvergne, Janosch Ortmann y Bálint Virág. [*The directed landscape*](https://arxiv.org/pdf/1812.00309v7), Acta Mathematica 229 (2022), 201–285. Usamos la normalización y las propiedades del campo indicadas en [87, §6].

* **[BGH]** Erik Bates, Shirshendu Ganguly y Alan Hammond. [*Hausdorff dimensions for shared endpoints of disjoint geodesics in the directed landscape*](https://arxiv.org/pdf/1912.04164#page=16), teorema 1.16. Antecedente de [194].

* **[Dau]** Duncan Dauvergne. [*The 27 geodesic networks in the directed landscape*](https://arxiv.org/pdf/2302.07802#page=7), teorema 1.5. Véanse también el lema 4.5 y la figura 7 sobre entrelazamiento.

* **[DP]** Duncan Dauvergne y Oliver Scott Pankratz. [*Geodesic networks and the disjointness gap in the directed landscape*](https://arxiv.org/pdf/2602.09859#page=13), lema 2.13.

* **[DFP]** OSBD a densidad fija. Tomo II, capítulos 32, 42 y 45. Se identifican los archivos, versiones y dictámenes al final de [206] y [207]. Se cotejaron las construcciones del grafo y del cambio de parámetro.

## Índice de la demostración

### I. Acción y trayectorias discretas

- [183 · Curvas de acción casi máxima en el paisaje](#capitulo-183)
- [184 · Omisión inicial y módulo de todas las trayectorias de déficit acotado](#capitulo-184)
- [185 · Aproximación bilateral de las curvas por acción](#capitulo-185)

### II. Estabilidad y convergencia variacional

- [186 · Inclinaciones y diámetro de incrementos](#capitulo-186)
- [187 · Localización cuantitativa en la geodésica única](#capitulo-187)
- [188 · Cubrimiento por coeficientes de las curvas](#capitulo-188)
- [189 · Variación de las curvas al cambiar el déficit](#capitulo-189)
- [190 · Convergencia variacional y de subniveles](#capitulo-190)

### III. Confluencia y separación

- [191 · Control local sin logaritmo del horizonte](#capitulo-191)
- [192 · Repulsión conjunta de bloques de partículas](#capitulo-192)
- [193 · Prolongación de cadenas con tiempos distintos](#capitulo-193)
- [194 · Curvas disjuntas casi óptimas en dos ventanas](#capitulo-194)
- [195 · Confluencia hasta un tiempo fijo](#capitulo-195)
- [196 · Separación máxima de geodésicas](#capitulo-196)
- [197 · Estabilidad en puntas elegidas y tasa puntual](#capitulo-197)

### IV. Repulsión y plazos múltiples

- [198 · Repulsión condicional en puentes de muchas líneas](#capitulo-198)
- [199 · Paquetes seleccionados en las primeras líneas de RSK](#capitulo-199)
- [200 · Varias brechas en un mismo puente](#capitulo-200)
- [201 · Brechas pequeñas en una lista de tiempos](#capitulo-201)
- [202 · Identidad de brechas para salidas múltiples](#capitulo-202)
- [203 · Cadenas disjuntas entre ventanas desiguales](#capitulo-203)

### V. Ventanas y saltos de las trayectorias

- [204 · Ventanas del paisaje y ausencia de brazos](#capitulo-204)
- [205 · Geodésicas hacia un destino fijo](#capitulo-205)
- [206 · Aproximar todas las trayectorias hacia un destino común](#capitulo-206)
- [207 · Un cambio de parámetro para toda la trayectoria](#capitulo-207)

---

<a id="capitulo-183"></a>

## [183] Curvas de acción casi máxima en el paisaje

Para pasar de la convergencia de valores a la de las trayectorias, probamos una cota sobre el diámetro de la familia de curvas casi óptimas. La única ley de referencia será la del directed landscape del primer tomo. Usamos la invariancia de [166] y un cálculo de segundas diferencias de un máximo con inclinación.

### 1. Acción y trayectorias

Sea $\mathcal L$ un directed landscape con las convenciones de [87, §6]. Para $z=(x,s;y,t)$, $s<t$, y $\gamma:[s,t]\to\mathbb R$ continua con extremos $x,y$, definimos
$$
 \begin{split}
        W(\gamma)&=\inf_{\pi}
                \sum_{j=1}^m \mathcal L(\gamma(t_{j-1}),t_{j-1};
                                                        \gamma(t_j),t_j),\\
       \mathcal C_z(a)&=\{\gamma:\ W(\gamma)\ge\mathcal L(z)-a\}
                                   \qquad(a\ge0),
 \end{split}
$$
donde $\pi$ recorre las particiones $s=t_0<\cdots<t_m=t$. Por composición los refinamientos disminuyen débilmente la suma y $W$ puede valer $-\infty$. Las geodésicas son las curvas de $\mathcal C_z(0)$. Denotemos el diámetro de $\mathcal C_z(a)$ en norma uniforme por $D_z(a)$.

Casi seguramente, simultáneamente para todas las puntas, estas familias son compactas no vacías. Para cada $B\ge2$ y $a\le1$ daremos un módulo de continuidad común cuando $z\in\mathcal D_B=[-B,B]^4\cap\{t-s\ge1/B\}$. Para **cada $z$ determinista** en ese dominio la geodésica es única casi seguramente y para $0<a\le1/2$, $0<r\le1$,
$$
     \Pr\{D_z(a)\ge r\}
               \le C_B\min(1,a\,r^{-7/2}\log(2/a)).
                                                                    \tag{1}
$$
La constante es uniforme en la elección determinista. No se afirma unicidad en todas las puntas de una realización. Se puede extender la conclusión por condicionamiento a una pareja aleatoria de extremos si la pareja completa es independiente del paisaje.

### 2. Un módulo común

Por [87, §6] podemos trabajar en el evento de probabilidad uno de continuidad y composición con todos los tiempos, con una variable $M\ge1$ de cola $\Pr\{M>u\}\le C e^{-c u^{3/2}}$ tal que para toda $p=(x',s';y',t')$ y $h=t'-s'>0$,
$$
    |J(p)|=\left|\mathcal L(p)+\frac{(x'-y')^2}{h}\right|
      \le M h^{1/3}\left(\log(2+\|p\|)
                              +\log\frac{2(2+\|p\|)}h\right)^{2/3}.
                                                                    \tag{2}
$$
Usamos aquí directamente la suma de logaritmos demostrada al final de esa sección.

En una lista finita de puntos entre las puntas de $z$ supongamos que la suma de valores en los tramos es $\ge\mathcal L(z)-a$. Entonces toda sublista con las mismas puntas verifica la misma cota. Además toda porción contigua de la lista tiene suma a distancia $\le a$ del máximo entre sus propios extremos, pues sustituir su suma por ese máximo no puede llevar el total por encima de $\mathcal L(z)$.

Sea $l$ la interpolación lineal entre las posiciones $x,y$ de $z$. Para cualquier punto interior $(w,u)$ de la lista se cumple
$$
    \left(\frac1{u-s}+\frac1{t-u}\right)(w-l(u))^2
          \le a+|J(z)|+|J(x,s;w,u)|+|J(w,u;y,t)|.
                                                                    \tag{3}
$$
Es la identidad de las tres parábolas junto con la cota para la sublista. Por (2) el lado derecho es a lo sumo $a+C_B M(1+\log(2+|w|))^{2/3}$, pues $h^{1/3}|\log h|^{2/3}$ está acotado cuando $0<h\le2B$. Por tanto
$$
            |w|\le C_B(1+M+\sqrt a).                              \tag{4}
$$
Por ejemplo se puede mayorar el factor del logaritmo por $C(1+|w|)$ y resolver la desigualdad cuadrática. En particular los máximos por composición a tiempos fijos se alcanzan, también por coercividad en (2).

Apliquemos ahora (3) en cualquier tramo de longitud $h$ de la lista a su punto medio si pertenece a la lista, usando (4) en los tres puntos. La diferencia de su posición con el promedio de las otras dos tiene módulo a lo sumo
$$
     C_B\left(\sqrt a\,h^{1/2}
          +\sqrt M\, h^{2/3}
             \log^{1/3}\!\left(\frac{C_B(2+M+\sqrt a)}h\right)\right).
                                                                    \tag{5}
$$
Se fija la constante dentro del logaritmo para que éste sea $\ge2$ en $0<h\le2B$.

Para construir una geodésica, en cada tramo entre las puntas se elige un máximo en el tiempo medio por composición y se reitera. Las listas en todos los niveles alcanzan la igualdad de pesos. Con $a=0$ la diferencia entre interpolantes lineales de dos niveles consecutivos es sumable en norma uniforme por (5). El límite es continuo y da la igualdad de pesos para toda partición diádica relativa al intervalo y para toda sublista de aquélla. Se aproxima cualquier partición pasando al límite por continuidad. Se obtienen así geodésicas para todos los $z$ en el mismo evento.

Para toda curva de $\mathcal C_z(a)$ y $h=|u-v|>0$, usando (5) en cada nivel resulta
$$
    |\gamma(u)-\gamma(v)|
       \le C_B\left(\sqrt a\,h^{1/2}
          +\sqrt M\, h^{2/3}
             \log^{1/3}\!\left(\frac{C_B(2+M+\sqrt a)}h\right)\right).
                                                                    \tag{6}
$$
En efecto la interpolación inicial tiene pendiente acotada según $B$. La contribución del cambio de interpolantes para un nivel de longitud de tramo $d$ al incremento es a lo sumo dos veces el límite de (5) a escala $d$ por $\min(1,h/d)$. Si $d\ge h$ se suma una serie geométrica creciente hasta la escala más cercana a $h$, acotando el logaritmo por el de $h$. Si $d<h$ la serie decrece geométricamente salvo un factor a lo sumo polinómico en el número de pasos. La continuidad de la curva da el paso al límite.

La familia es cerrada por las condiciones para cada partición y compacta por (4) y (6). Los resultados para $z$ en todo el dominio se obtienen por agotamiento. Toda lista de déficit a lo sumo $a$ se puede completar a una curva de $\mathcal C_z(a)$ concatenando geodésicas de sus tramos. En efecto cualquier partición de esa curva admite un refinamiento que incluye las junturas y tiene la suma de la lista original.

### 3. Dos posiciones en un corte

Sea ahora $z$ fijo y $s<u<t$ determinista. Pongamos
$$
         A=\frac1{u-s}+\frac1{t-u},\qquad
         P(w)=J(x,s;w,u)+J(w,u;y,t).
$$
Como proceso en $w$, $P$ es estacionario. En efecto las dos partes son independientes por [87, §6] y cada una es estacionaria. Para la primera usamos el cambio de coordenadas de [166, (1)] con $r=1$, $d=0$ y desplazamiento espacial afín nulo en tiempo $s$ y prescrito en tiempo $u$. Tras sumar la parábola no queda ningún término adicional. Esa transformación conserva la ley por [166, §4]. Se realiza allí fijando escalas iguales y modificando el origen y la pendiente según [165, (1)] con parámetros acotados. Para la segunda se usa un desplazamiento nulo en $t$. La independencia permite aplicar los dos argumentos por separado.

Sea
$$
            N(b)=\max_{w\in\mathbb R}
                    \{P(w)-A(w-l(u))^2+b(w-l(u))\}.
$$
Por (2) el máximo existe y es integrable para cada $b\in\mathbb R$. Para una cota superior se absorben los términos lineal y de crecimiento logarítmico con parte del cuadrado, quedando una función polinómica de $M$ a parámetros fijos. Para una inferior basta $w=l(u)$. Completando cuadrados y usando estacionariedad,
$$
               \mathbb E[N(b)+N(-b)-2N(0)]=b^2/(2A).             \tag{7}
$$
El integrando es no negativo por convexidad.

Si dos curvas de $\mathcal C_z(a)$ están a distancia al menos $r$ en tiempo $u$, por composición sus posiciones dan en $N(0)$ valores a lo sumo $a$ por debajo del máximo. Usando la mayor posición en $N(b)$ y la menor en $N(-b)$ con $b>0$, se obtiene $N(b)+N(-b)-2N(0)\ge b r-2a$.
Por tanto para $a>0$, con $b=4a/r$,
$$
     \Pr\{\operatorname{diam}\{\gamma(u):\gamma\in\mathcal C_z(a)\}
                                      \ge r\}\le\frac{4a}{A r^2}. \tag{8}
$$
Esta cota usa sólo la ley en un corte fijo. Por inclusión de las familias cuando $a\downarrow0$ y por continuidad en una intersección numerable de tiempos densos, se deduce unicidad de la geodésica para ese par fijo de puntas.

Las variables aquí consideradas son medibles en la completación. Por ejemplo se representan las curvas en $[0,1]$ mediante el cambio afín de tiempos y basta imponer la definición de la familia en las particiones de parámetros racionales, por continuidad. La existencia de dos curvas que alcanzan la separación es una proyección de condiciones borelianas, y el diámetro se alcanza por compacidad. La geodésica única para puntas deterministas se puede elegir mediblemente tomando en la construcción diádica el menor maximizador en cada paso, que es medible por continuidad y coercividad.

### 4. De un corte a todos los tiempos

Es suficiente probar (1) para $r\ge a^{2/7}$, pues en otro caso el mínimo es uno. Pongamos $L=\log(2/a)$ y pidamos $M\le C_* L^{2/3}$ con fallo $O(a^2)$ por su cola, eligiendo $C_*$ suficientemente grande. Tomamos una malla determinista de $[s,t]$ con puntos extremos incluidos, paso a lo sumo $h_0=c_B r^{3/2}/L$ y a lo sumo $2+(t-s)/h_0$ puntos.
Por (6) en ese acierto toda curva de $\mathcal C_z(a)$ tiene oscilación a lo sumo $r/4$ a distancias $\le h_0$ eligiendo $c_B$ pequeño. Para el primer término se usa $\sqrt a\, r^{3/4}\le r$. En el segundo, el logaritmo en $h_0$ es $\le C_B'(L+|\log c_B|)$ y $h^{2/3}\log^{1/3}(C/h)$ crece en el rango usado. Así se absorbe también ese término al hacer pequeño $c_B$.

Si $D_z(a)\ge r$, algún punto de la malla tiene diámetro de las posiciones $\ge r/2$. Se aplica (8) con $1/A\le(t-s)/4$ y unión sobre esa malla. Sumando el fallo $O(a^2)$ resulta (1).

---

<a id="capitulo-184"></a>

## [184] Omisión inicial y módulo de todas las trayectorias de déficit acotado

Trabajamos en el acoplamiento del primer tomo sin cambiar los relojes de las cajas. Descomponemos la pérdida de una cadena de OSBD y controlamos sus cortes. No suponemos una cota inferior de potencia para el crecimiento del número de columnas en función de la pendiente.

### 1. Cajas, perfiles y déficit

Sean $K,\ell\to\infty$, $K\le\ell^\nu$ con $\nu\ge1$ fijo. Tomamos $w=w_K=2\ell K^{2/3}$, $s_K=\sqrt\ell K^{1/3}$, $T=K\ell$, $b_\ell\in\partial^+g(\ell)$ determinista y $c_\ell=g(\ell)-\ell b_\ell$. Usamos el acoplamiento de [87, (1)] con $R=K^\epsilon$. Disminuimos $\epsilon$ si hace falta para tener $K^{1/10},\ell^{1/10}\ge R^{1000}$. Tomamos todas las cajas $z=(x,s;y,t)\in\mathcal D_B$ de [183, §1] para $B\ge2$ fijo. Sea $i=\lfloor Ks\rfloor$, $j=\lfloor Kt\rfloor$.

En OSBD usamos las columnas de $i$ a $j$, su número $m=j-i+1$, y los tiempos físicos
$$
       u=Ts+\tau x+\delta_1,\qquad v=Tt+\tau y+\delta_2 .
$$
Aquí $|\tau/w-1|+|\sigma/s_K-1|\le B_0\ell^{-1/2}$ y $|\delta_i|\le B_0\log(2+\ell)$, con cualesquiera de las inclusiones en las puntas y $B_0$ fijo. El centro nominal es $\chi=K g(\ell)(t-s)+b_\ell\tau(y-x)$. Sea $H$ la altura cruda en la última columna desde cualquier perfil de [59, §1].

Una cadena admisible $\gamma$ para ese perfil parte de una columna con dato inicial $G_0>-\infty$ y tiene peso $G_0+\#\gamma$, con las reglas de [59, §2]. Si toma marcas, visita un sufijo $(l,j]$ de las columnas, sin omisiones dentro de él. Escribimos $h=l-i+1$ para el número de columnas anteriores a la primera marca. Para la cadena vacía $h=m$. Sea
$$
                d=\frac{H-G_0-\#\gamma}{s_K}
$$
su déficit. Para la estimación de pérdidas usamos siempre $s_K$. Con el divisor $\sigma$ el déficit se multiplica por $s_K/\sigma$.

Fijemos $D<\infty$. Salvo probabilidad $O_{B,D,\nu,B_0}(R^{-100})$, simultáneamente en todos los datos y las cadenas de déficit $d\le D$, los valores son finitos, se tiene $h\le K^{1/2}$ y
$$
     \left|d-\frac{K^{\rm raw}_{(l,j]}(u,v)-\#\gamma}{s_K}
              -\frac{c_\ell h}{s_K}+\frac{G_0}{s_K}\right|
                                                \le C R^{-4}.     \tag{1}
$$
Las visitas usan extremos cerrados en $(u,v)$ como par de argumentos, es decir el intervalo $[u,v]$. En particular las tres pérdidas
$$
     \frac{K^{\rm raw}_{(l,j]}(u,v)-\#\gamma}{s_K},\quad
              \frac{c_\ell h}{s_K},\quad -\frac{G_0}{s_K}
$$
son no negativas para $K,\ell$ grandes y $h\le C K^{1/3}(d+R^{-4})$. Se incluye en el evento el control de [87, (1)] y los controles del paisaje indicados en §2. Se permiten las selecciones según los relojes.

También usaremos una caja de visitas completas con $l=i$, $m=j-i$, $h=0$, $G_0=0$, $u=i\ell+w x$, $v=j\ell+w y$, columnas $(i,j]$, centro $\chi=m g(\ell)+b_\ell w(y-x)$ y $H=K^{\rm raw}_{(i,j]}(u,v)$. Para esa opción (1) es identidad.

### 2. Estimación de las pérdidas

Además de [87, (1)], pedimos en [183, (2)] que $M\le C_*\log^{2/3} R$ con $C_*$ suficientemente grande para que el fallo sea $O(R^{-100})$. En las veces que se usa [87, (8)] se pide también el acierto de esa cota, que cuesta fallo de orden arbitrario en $R$ por su §6. En particular para dos consultas en $\mathcal D_R$ cuyas cuatro coordenadas difieran a lo sumo en $R^{-40}$ se tiene error $\le R^{-5}$ al cambiar las puntas del paisaje. Se usan los mismos sucesos antes de elegir las consultas. Tomando $R$ del tamaño original de [87] o repitiendo el módulo de su §6 para el radio reducido se conserva esta afirmación.

En el acierto y en los compactos fijos de las consultas,
$$
               (H-\chi)/s_K=\mathcal L(z)+O(R^{-4}).              \tag{2}
$$
En efecto se usa [87, (1)] y la posible diferencia entre $\sigma$ y $s_K$ cuesta $O_B(\ell^{-1/2}\log^{2/3}R)$ en esas unidades. El paisaje en el compacto tiene módulo $O_B(1+\log^{2/3}R)$ por [183, (2)].

Para OSBD excluimos $h>K^{1/2}$ por el argumento de [59, §§4–5]. Detallamos la probabilidad. La ampliación de la ventana y la presencia de una marca en cada intervalo de longitud $\ell^{1/4}$ cuestan fallo de potencia arbitraria en $\ell$ por unión polinómica. Al anteponer $\lfloor h/2\rfloor$ visitas como allí, se usa el origen $u_0$ de [59, §5] en la estimación [59, (7)]. Las puntas físicas pueden variar en $O_B(w)$ dentro de la ventana ensayada, incluidas las perturbaciones y las dos unidades espaciales permitidas, puesto que $\log(2+\ell)=o(w)$. Hay $O_B(K^3)$ ternas de índices. La cota [59, (7)] con momento $q_0$ frente al nivel $K^{1/12}$ da probabilidad total de fallo $O_{q_0}(K^{3-q_0/12})$, que podemos tomar $O(R^{-100})$. Se obtiene la cota superior de esa sección para el número de marcas menos $\chi$, dividido por $s_K$,
$$
       -c\, h/K^{1/3} + K^{1/12}
                        +O_B(K^{-1/3}+\log(2+\ell)/s_K).
$$
El costo $\lfloor h/2\rfloor b_\ell \ell^{1/4}$ se absorbió en la pérdida de filas, usando [57, (2)]. Esta cota cubre también la opción vacía y es incompatible con (2), $G_0\le0$ y $d\le D$ porque $h/K^{1/3}>K^{1/6}$.

Si $h\le K^{1/2}$, ponemos
$$
             X=\frac{u-l\ell}{w},\qquad
             Y=\frac{v-j\ell}{w}.
$$
Los datos $(X,l/K;Y,j/K)$ difieren de $z$ en $O_B(K^{-1/6}+\ell^{-1/2}+\log(2+\ell)/w)$, menor que $R^{-40}$ para $K$ grande.
Por [87, (1)] y el módulo usado al principio,
$$
         \frac{K^{\rm raw}_{(l,j]}(u,v)-c_\ell(j-l)-b_\ell(v-u)}
                   {s_K}=\mathcal L(z)+O(R^{-4}).                 \tag{3}
$$
Como $j-l=m-h$, la diferencia del centro aquí sustraído con $\chi$ es $-c_\ell h+O_B(\sqrt\ell+\log(2+\ell))$ por [57, (2)]. Restando (2) y (3) se obtiene (1). Se usó $c_\ell\sim\sqrt\ell$ para el corolario sobre $h$.

Las comparaciones simultáneas se hacen en la realización común para todas las puntas reales. Cuando se consulta un nivel entero $l$ mediante el campo de [58] en tiempo $l/K$ se tiene exactamente $\lfloor K(l/K)\rfloor=l$, también para índices negativos.

### 3. Módulo a escala de la comparación

Para el sufijo de una cadena del enunciado elegimos cortes $u=v_l\le\cdots\le v_j=v$ que encierran en $[v_{r-1},v_r]$ las marcas de cada fila $r$. Sean
$$
                  e_r=(v_r-r\ell)/w,\quad l\le r\le j,
                        \qquad L_R=\log(2+R).
$$
En el mismo acierto, simultáneamente en todos los cortes de esas cadenas,
$$
              |e_{r'}-e_r|
                \le C L_R^{2/3}\sqrt{|r'-r|/K+R^{-1}} .           \tag{4}
$$
De hecho vale para **cualquier** cadena con visitas a todas las filas $(l,j]$ cuyos datos inicial y final en esas coordenadas estén a distancia $\le R^{-40}$ de un $z\in\mathcal D_B$ y cuyo valor
$$
                    Z=\frac{\#\gamma-c_\ell(j-l)-b_\ell(v-u)}{s_K}
$$
sea $\ge\mathcal L(z)-D-1$. Nuestras cadenas satisfacen esta condición por (1) y (3). Se permiten asimismo las de la segunda opción de §1.

Para la prueba pongamos $q=\lceil 2K/R\rceil$. En consultas a niveles enteros $a<b$, posiciones $X',Y'$, duraciones reescaladas $h=(b-a)/K$ en $[1/R,4B+5]$, tiempos de módulo $\le 2B+4$ y $|X'|,|Y'|\le R/2$,
$$
   \left|\mathcal H(X',a/K;Y',b/K)+\frac{(Y'-X')^2}{h}\right|
                                               \le C L_R^{4/3}.    \tag{5}
$$
Se usó (2) de [183] con el evento de §2 y la comparación de [87]. Aquí $\mathcal H$ es el campo de [58, (1)] en sus unidades exactas. Un enlace de $q$ filas con posiciones iguales tiene en particular valor normalizado $\ge-C L_R^{4/3}$.

Primero todos los cortes y marcas tienen posición de módulo $\le R^{1/4}$. En caso contrario se hace el recorrido continuo de [164, §2], paralelo primero al eje de filas hasta la nueva fila y luego al de tiempos hasta el próximo corte. Se corta cuando la posición alcanza por primera vez el módulo $R^{1/4}$. Se añade al inicio un enlace de $q$ filas en la posición inicial y al final otro de $q$ filas en la final. Ambas piezas extendidas tienen duraciones reescaladas entre $1/R$ y $4B+5$ y en el corte sus posiciones distan en módulo de $R^{1/4}$ a lo sumo $\ell/w$. Si se corta dentro de una fila se asigna a uno solo de los lados la eventual marca en el corte. La posible aparición de esa fila en ambas piezas cuesta a lo sumo $|c_\ell|/s_K$ en la comparación de centros, como en [164, (5)]. Por (5) de esta nota y tras restar los enlaces,
$$
                        Z\le -c_B R^{1/2}+C_B L_R^{4/3}
                                                  +|c_\ell|/s_K,
$$
imposible por la hipótesis sobre $Z$ y la cota de $\mathcal L(z)$.

Tomemos $r<r'$ en la lista de cortes. Separamos el prefijo hasta $r$, el tramo de $r$ a $r'$ y el sufijo restante. Para cada pieza no vacía anteponemos un enlace de $q$ filas en su posición inicial. Por concatenación en esa pieza y (5), su valor normalizado sin el enlace es a lo sumo
$$
                   C L_R^{4/3}-\frac{(e_b-e_a)^2}{(b-a+q)/K}
$$
si $a,b$ son sus niveles. Es irrelevante que un enlace interseque las filas de otras piezas porque sólo se usa para acotar un valor por vez. Sumando, descartando los cuadrados exteriores y usando la cota inferior de $Z$ se obtiene (4).

### 4. Incluir las columnas sin marcas

Para OSBD extendemos los cortes al intervalo entero $[i-1,j]$ tomando $v_r=u$ si $i-1\le r\le l$. La variación de $e_r$ en la parte que se agrega es $\le h\ell/w=O(K^{-1/6})$. Por (4) la misma cota de módulo allí demostrada vale en todo el intervalo ampliado, ajustando la constante. En particular todas las marcas de una fila tienen posiciones que difieren de la de su corte final en
$$
                O\big(L_R^{2/3}R^{-1/2}+\ell/w\big).
$$
En efecto se sitúan entre los dos cortes de la fila y el paso de nivel cuesta $\ell/w$. Esta estimación se refiere a la representación gráfica de una cadena. Los cortes anteriores a la primera marca codifican las columnas sin visitas y no añaden ninguna marca a la trayectoria de OSBD.

---

<a id="capitulo-185"></a>

## [185] Aproximación bilateral de las curvas por acción

Usamos el acoplamiento cuantitativo de [87] y las estimaciones de [183] y [184]. Se comparan conjuntos completos de curvas, incluso cuando las puntas admiten más de un óptimo en el paisaje. El error de posición disminuye al reducir el déficit.

### 1. Representación de una cadena y resultado

Sean $B\ge2$, $D\ge1$ y $\nu,B_0$ fijos. Mantenemos el régimen, el evento y las convenciones de [184, §1] para ambos tipos de observación. En particular $z=(x,s;y,t)\in\mathcal D_B$, $K,\ell\to\infty$, $K\le\ell^\nu$, $R=K^\epsilon$, $s_K=\sqrt\ell K^{1/3}$, $w=2\ell K^{2/3}$ y el déficit discreto $d$ se divide por $s_K$. Usamos el evento para $D+2$ en vez de $D$ y $L_R=\log(2+R)$.

En OSBD sean $m_0=i-1$, $m=j-m_0$ y $l=m_0+h$ con la omisión $h$ de [184]. En las visitas completas sean $m_0=l=i$, $m=j-i$. Para una cadena no vacía tomemos los cortes $v_r$ y las posiciones $e_r$ de [184, §§3–4], incluyendo la parte inicial con $v_r=u$ si $m_0\le r\le l$. Se interpola linealmente con valores $e_r$ en
$$
                     p_r=s+\frac{r-m_0}m(t-s),
                                 \quad m_0\le r\le j,
$$
y se añade la función afín en $[s,t]$ necesaria para tener valores extremos $x,y$. La función obtenida se denota por $f$. La corrección afín es de norma a lo sumo $R^{-40}$ por [184, §2] con $m_0$ en lugar de $l$. Cuando hay una cadena vacía se la puede representar por la recta entre las puntas.

Para $\gamma$ continua entre las mismas puntas se escribe $a=\mathcal L(z)-W(\gamma)$, según [183, §1]. Pongamos
$$
       E_R(q)=R^{-1/2}\sqrt q+ R^{-2/3}L_R^{2/3}\qquad (q\ge0).
$$

**Teorema.** Salvo probabilidad $O(R^{-100})$, simultáneamente en todos los datos de [184, §1], valen las dos afirmaciones con $C$ fijo según $B,D,\nu,B_0$.

* Para toda cadena con $d\le D$ y cada elección de sus cortes existe una curva $\gamma$ con
$$
                  a\le d+C R^{-3},\qquad
                  \|f-\gamma\|_\infty\le C E_R(d).                 \tag{1}
$$
* Para toda curva $\gamma$ con $a\le D$ existe una cadena de visitas completas y una elección de sus cortes con
$$
                  d\le a+C R^{-3},\qquad
                  \|f-\gamma\|_\infty\le C E_R(a).                 \tag{2}
$$
En OSBD la cadena de (2) puede partir con dato cero en la primera columna y respetar las inclusiones de las puntas físicas. Para igualdad de esas puntas sirve la misma cadena para todos los perfiles y convenciones de inclusión.

Se comparan déficits con tolerancia. Cuando hay varios máximos, (2) aproxima cada uno por una cadena de déficit pequeño, sin exigir que también sea máxima. Se permite elegir las curvas, los datos y los cortes después de observar el acoplamiento. Todas las implicaciones que siguen son simultáneas en el evento de [184] y en el evento de ausencia de coincidencias temporales de marcas distintas.

### 2. Control entre dos cortes

Pongamos $q=\lceil 2K/R\rceil$. En el sufijo visitado de una cadena con $d\le D+1$, sean $l\le r_0<r_1\le j$ con
$$
                      2/R\le H=(r_1-r_0)/K\le 10/R.
$$
Sea $p$ la función afín de la variable nivel, que interpola $e_{r_0},e_{r_1}$ en $r_0,r_1$. Probamos que
$$
                 |e_r-p(r)|\le C E_R(d)
                          \qquad(r_0\le r\le r_1).                \tag{3}
$$

Para una cadena sobre $(a_0,a_1]$ con cortes físicos $b_0,b_1$ llamamos valor centrado al número de marcas menos $c_\ell(a_1-a_0)+b_\ell(b_1-b_0)$, todo dividido por $s_K$. Es aditivo al concatenar. En todo el sufijo, por [184, (1)] y la no negatividad de las pérdidas, la diferencia con el máximo para visitas completas con los cortes extremos cerrados es a lo sumo $d+C R^{-4}$ en esas unidades. En el tramo entre $r_0,r_1$ la diferencia con su máximo de visitas completas también es a lo sumo $d+C R^{-4}$. En efecto sustituir ese tramo por el óptimo da otra cadena de visitas completas en el mismo sufijo. Las filas de tramos consecutivos son disjuntas y dos marcas en filas diferentes no pueden coincidir en el tiempo. El argumento usa el problema de visitas cerrado incluso si la cadena original viene de OSBD en una caja semiabierta.

En todas las consultas entre posiciones de módulo a lo sumo $R/2$, tiempos reescalados en $[-2B-4,2B+4]$ y separaciones temporales $h'\in[1/R,20/R]$, el máximo centrado de visitas completas entre niveles enteros con diferencia $K h'$ y posiciones $x',y'$ es
$$
                -\frac{(x'-y')^2}{h'}+O(R^{-1/3}L_R^{4/3}).        \tag{4}
$$
Basta aplicar [87, (1)] y [183, (2)] en el evento de [184]. Por [184, §3] los $e_r$ del sufijo tienen módulo $\le R^{1/4}$.

Supongamos $r_0<r<r_1$. Anteponemos un enlace óptimo desde el nivel $r_0-q$ con posición $p(r_0-q)$ hasta $r_0$ y añadimos otro desde $r_1$ hasta $r_1+q$ con posición final $p(r_1+q)$. La posición en un nivel $b$ determina el tiempo físico $b\ell+w p(b)$ en esos extremos. Ambos enlaces, los dos tramos extendidos separados en $r$ y el tramo original entre $r_0,r_1$ caen en (4). En efecto $q/(r_1-r_0)\le2$ y las posiciones extrapoladas tienen módulo $\le5R^{1/4}$. Sea $Z$ el valor centrado en el tramo original.

Por (4) en las dos partes extendidas y por sustracción del valor de los dos enlaces se tiene
$$
      Z\le-\frac{(e_{r_1}-e_{r_0})^2}{H}
            -\left(\frac K{r-r_0+q}+\frac K{r_1+q-r}\right)(e_r-p(r))^2
                   +C R^{-1/3}L_R^{4/3}.
$$
Es la identidad de las parábolas con extremos prolongados en la misma recta. Por (4) en el tramo original,
$$
     Z\ge-\frac{(e_{r_1}-e_{r_0})^2}{H}-d-C R^{-1/3}L_R^{4/3}.
$$
El coeficiente del cuadrado en la cota superior tiene módulo $\ge c R$. Resulta (3), que vale asimismo para el interpolante en niveles reales.

### 3. De una cadena a una curva del paisaje

Fijemos $N=\lfloor (t-s)R/4\rfloor$ y $t_b=s+b(t-s)/N$, $0\le b\le N$. A esos tiempos les asociamos los niveles
$$
     r_0=l,\qquad r_b=m_0+\lfloor b m/N\rfloor\ (0<b<N),
                                      \qquad r_N=j .
$$
Por $h\le K^{1/2}$ de [184] los tramos cumplen las condiciones de §2 para $K$ grande. Se tiene $|r_b/K-t_b|+|p_{r_b}-t_b|\le C_B K^{-1/2}$ para todos los nodos y $O_B(K^{-1})$ salvo quizá en el primero. Ponemos $x_0=x$, $x_N=y$ y $x_b=e_{r_b}$ en los demás.

El valor centrado de la cadena en el sufijo es $\ge\mathcal L(z)-d-C R^{-4}$ por [184, (1), (3)]. En cada tramo su valor centrado es a lo sumo
$$
        \mathcal L(x_{b-1},t_{b-1};x_b,t_b)+C R^{-4}.
$$
En efecto usamos el máximo de visitas completas en las filas del tramo entre los cortes dados. Se aplica [87, (1)] en las posiciones físicas reescaladas con sus niveles exactos y luego [87, (8)] como en [184, §2], pues las cuatro diferencias con los datos del nodo son $\le R^{-40}$. La separación temporal queda en $[2/R,10/R]$ y el módulo de las posiciones es $\le R/2$. 

Por aditividad y $N=O_B(R)$, la suma de los valores del paisaje en esta partición es $\ge\mathcal L(z)-d-C R^{-3}$. Concatenamos geodésicas de los tramos según [183, §2] y obtenemos una curva $\gamma$ de déficit $a\le d+C R^{-3}$.

En los tiempos $p_{r_b}$, el valor $f(p_{r_b})$ dista de $x_b$ a lo sumo $2R^{-40}$. Por [183, (6)], en cualquier intervalo de longitud $\le12/R$ la oscilación de $\gamma$ es $\le C E_R(a)\le C' E_R(d)$. Así, entre $p_{r_{b-1}}$ y $p_{r_b}$, cualquier combinación convexa de los dos valores de $f$ en las puntas dista de $\gamma$ a lo sumo $C E_R(d)$. La estimación (3) controla la diferencia con esa interpolación, ya que la corrección afín se cancela. Antes de $p_{r_0}$ se usa [184, §4] con el error $O(K^{-1/6})$ y la misma cota de oscilación desde $x$. Esto da (1).

### 4. De una curva a una cadena

Con la misma malla de tiempos, elegimos ahora $r_0=m_0$ y los demás niveles como en §3. Tomamos $x_b=\gamma(t_b)$ y en los nodos interiores fijamos los cortes físicos
$$
                        v_{r_b}=r_b\ell+w x_b .
$$
En los extremos usamos $u,v$ para las visitas, y $u+1,v-1$ para construir la cadena de OSBD. Por [183, (4)] y la cota de $M$ de [184], las posiciones de la curva son de módulo $\le R/4$ para $R$ suficientemente grande. Las posiciones físicas reescaladas en los extremos distan de $x,y$ a lo sumo $R^{-40}$ también después del cambio por una unidad, según las estimaciones de [184, §2]. En particular los tiempos físicos son crecientes. Esto también se sigue de la finitud de las consultas de [87, (1)].

Concatenamos máximos de visitas entre los nodos consecutivos. Es admisible la concatenación por ausencia de coincidencias. En OSBD comienza por visitar la primera columna y se usan las reglas de [59, §2] con $G(1)=0$. Retomamos los cortes extremos $u,v$, que siguen encerrando las marcas de las filas respectivas. Los cortes que fijamos en los nodos interiores se conservan al completar el resto.

Aplicando [87, (1), (8)] como en §3 se obtiene para el valor centrado en el intervalo original la cota inferior
$$
         \sum_{b=1}^N\mathcal L(x_{b-1},t_{b-1};x_b,t_b)
                             -C R^{-3}\ge \mathcal L(z)-a-C R^{-3}.
$$
El cambio de los cortes extremos cuesta a lo sumo $2|b_\ell|/s_K$. La diferencia entre $m c_\ell+b_\ell(v-u)$ y el centro $\chi$ de [184] cuesta $O((\sqrt\ell+\log(2+\ell))/s_K)$ una vez dividida por $s_K$. Ambos errores se absorbieron o pueden absorberse en $C R^{-3}$. Se resta de [184, (2)] y resulta $d\le a+C R^{-3}\le D+1$. Se aplica (3) a todos los tramos de esta cadena y se compara con [183, (6)] exactamente como al final de §3, ahora con $E_R(d)\le C E_R(a)$. Se obtiene (2).

El argumento no impone independencia entre los datos y el campo, ni requiere que los cortes pertenecientes a una familia distinta de cadenas se elijan de manera compatible. La cuantificación simultánea se obtiene usando un solo evento previo para todos los datos.

---

<a id="capitulo-186"></a>

## [186] Inclinaciones y diámetro de incrementos

Se mejora [183, (1)] inclinando a la vez en varias secciones. Para dos tiempos cercanos, la segunda diferencia en esperanza del máximo para una inclinación del incremento contiene un factor proporcional a su separación. Esto permite sumar sobre una malla utilizando diferencias entre niveles.

### 1. Una cota para cualquier funcional lineal a tiempos fijos

Tomamos $z=(x,s;y,t)$ determinista en $\mathcal D_B$, las curvas de $\mathcal C_z(a)$ de [183], $a>0$, y una partición determinista $s=u_0<u_1<\cdots<u_n=t$. Sean $h_i=u_i-u_{i-1}$ y $H=t-s$. Denotamos por $l$ la interpolación afín entre las puntas de $z$. Para $\xi\in\mathbb R^{n-1}$, prolongado con $\xi_0=\xi_n=0$, escribimos
$$
              Q(\xi)=\sum_{i=1}^n\frac{(\xi_i-\xi_{i-1})^2}{h_i}.
$$
Para una forma lineal $\lambda$ en esas variables sea $V_\lambda=\sup_{Q(\xi)\le1}|\lambda(\xi)|^2$. Evaluando $\lambda$ en $\xi_i=\gamma(u_i)-l(u_i)$, tenemos para $r>0$
$$
    \Pr\left\{\operatorname{diam}
          \{\lambda(\xi):\gamma\in\mathcal C_z(a)\}\ge r\right\}
                              \le 4a V_\lambda/r^2.                \tag{1}
$$

En efecto, pongamos $w_i=l(u_i)+\xi_i$ y
$$
       P(\xi)=\sum_{i=1}^n J(w_{i-1},u_{i-1};w_i,u_i)
$$
con $J$ de [183, (2)]. Este proceso es estacionario en $\xi$ bajo toda traslación determinista. Para cada hoja, el cambio afín de posición que tiene en los extremos de su intervalo los dos desplazamientos requeridos preserva la ley de $J$ por [166, (1), §4] como en [183, §3]. Las hojas de esos intervalos son independientes. Se permite un cambio afín distinto en cada una porque se empezó fijando una partición determinista.

Para $b$ real sea
$$
           N(b)=\max_\xi\{P(\xi)-Q(\xi)+b\lambda(\xi)\}.
$$
A partición fija $Q$ es definida positiva por los extremos nulos. Se puede usar la cota [183, (2)] para obtener existencia e integrabilidad como en [183, §3], con constantes dependientes de la partición. La composición y la descomposición de la energía en la de $l$ y la de $\xi$ dan $N(0)=J(z)$. El valor de $P-Q$ en los nodos de una curva de la familia está entre $N(0)-a$ y $N(0)$.

En el producto escalar asociado a $Q$ escribimos $\lambda(\xi)=\langle v,\xi\rangle_Q$, de modo que $Q(v)=V_\lambda$. Completando cuadrados, $N(b)$ tiene la ley de $N(0)+b^2 V_\lambda/4$. La variable no negativa $N(b)+N(-b)-2N(0)$ tiene por tanto media $b^2 V_\lambda/2$. Si ocurre el evento de (1), es al menos $br-2a$ para $b>0$. Tomando $b=4a/r$ resulta (1), con la medibilidad justificada como en [183, §3].

Para $s\le u<u'\le t$, $h=u'-u$, se deduce
$$
 \Pr\left\{\operatorname{diam}
       \{\gamma(u')-\gamma(u):\gamma\in\mathcal C_z(a)\}
                   \ge r\right\}
                          \le 4a\,h(1-h/H)/r^2 .                  \tag{2}
$$
En efecto tomamos esos tiempos y los extremos, sin duplicados. Para la diferencia de posiciones centradas, $V_\lambda=h(1-h/H)$ por Cauchy en el intervalo y en su complemento, con igualdad para pendiente constante en el intervalo y otra constante en el complemento. Si $h=H$ es trivial.

### 2. Una estimación para los incrementos grandes

En vez de truncar el módulo de continuidad en un evento de probabilidad pequeña, promediamos la segunda diferencia sobre una familia de inclinaciones. Para $0<a\le1$, llamando $Y_{u,u'}$ al diámetro de los incrementos de (2), obtendremos
$$
       \Pr\{Y_{u,u'}\ge r\}
          \le C_B\, a h\, r^{-2}
                    \exp\{-c_B(r/\sqrt h)^{3/2}\},\quad r>0.       \tag{3}
$$
El caso $h=H$ es inmediato. Usamos la misma partición de (2) con $\lambda$ la diferencia de posiciones centradas.

Para $\theta\in\mathbb R$ sea $Y(\theta)$ el diámetro de $\lambda(\xi)$ entre los $\xi$ tales que
$$
              P(\xi)-Q(\xi)+\theta\lambda(\xi)
                                             \ge N(\theta)-a.
$$
Por [183, §2] estos nodos se pueden unir por geodésicas. De aquí $Y(0)=Y_{u,u'}$. Para cada $\theta$ determinista $Y(\theta)$ tiene la misma ley que $Y(0)$, pues por el cambio $\xi=\xi'+\theta v/2$ la familia de los nodos cerca del máximo tiene la ley de una traslación determinista de la inicial. El cambio en $\lambda$ es una constante. El diámetro es alcanzado por compacidad. La medibilidad conjunta necesaria para integrar puede verse tomando extremos en nodos racionales con umbral estricto $N(\theta)-a-1/m$ y pasando al límite por continuidad y coercividad.

Para $|\theta|\le2/\sqrt h$ todo nodo de esa familia verifica
$$
                       |\lambda(\xi)|\le C_B\sqrt h\,(1+M),       \tag{4}
$$
con $M$ de [183, (2)] común a todos los parámetros. En efecto, por [183, §2] aplicado al unir sus posiciones, se obtiene una curva de déficit $d=N(0)-P(\xi)+Q(\xi)\ge0$. Sea $\xi^*$ un máximo sin inclinación. Por la definición de la familia,
$$
       d\le a+|\theta|\,(|\lambda(\xi)|+|\lambda(\xi^*)|).
$$

Por [183, (6)] y la cota para la pendiente de $l$,
$$
      |\lambda(\xi)|/\sqrt h
            \le C_B\left(1+\sqrt d
                   +\sqrt M\, h^{1/6}
                   \log^{1/3}\!\left(\frac{C_B(2+M+\sqrt d)}h\right)\right)
            \le C_B'(1+\sqrt d+M).
$$
Se usa la acotación de $h^{1/6}\log^{1/3}(C_B/h)$ y $\sqrt M\,\log^{1/3}(2+M+\sqrt d)\le C(1+M+\sqrt d)$. En $\xi^*$ usamos la misma cota con $d=0$. Así $d\le C_B(1+\sqrt d+M)$ y se obtiene (4). En particular en ese intervalo $N$ es Lipschitz de constante $C_B\sqrt h(1+M)$, comparando los valores en los máximos de ambas inclinaciones.

Sea $T_0=1/\sqrt h$ y $b=4a/r$. Si $b>T_0$, entonces $r/\sqrt h<4a\le4$ y basta (2). En otro caso para $|\theta|\le T_0$ se tiene
$$
 \begin{split}
  2a\,{\bf1}_{\{Y(\theta)\ge r\}}
      &\le {\bf1}_{\{C_B(1+M)\sqrt h\ge r\}}
                  (N(\theta+b)+N(\theta-b)-2N(\theta)).
 \end{split}
$$
En efecto se usa (4) para el indicador de la derecha, con constante duplicada, y luego $br-2a=2a$ como en §1. Para una función convexa $F$ de constante de Lipschitz $A$ en $[-2T_0,2T_0]$ se tiene
$$
       \int_{-T_0}^{T_0}
          (F(\theta+b)+F(\theta-b)-2F(\theta))\,d\theta
                                                           \le 2A b^2.
$$
Basta cancelar los integrales en la parte común, quedando en cada extremo una diferencia integrada sobre longitud $b$ entre valores separados por $b$.

Promediando primero sobre el intervalo y luego en el paisaje y usando la identidad en ley para el diámetro, obtenemos
$$
    2a\,\Pr\{Y(0)\ge r\}
       \le C_B b^2 h\,\mathbb E
              [(1+M){\bf1}_{\{C_B(1+M)\sqrt h\ge r\}}].
$$
La cola de $M$ da (3).

### 3. Norma uniforme

Para $0<r\le1$, $0<a\le1$, mejoramos [183, (1)] a
$$
             \Pr\{D_z(a)\ge r\}
                  \le C_B\min\{1,a r^{-2}\log^2(2/r)\}.           \tag{5}
$$

En la partición de $[s,t]$ en $2^n$ intervalos iguales de longitud $h_n$ tomemos el máximo $V_n$ de los diámetros de los incrementos en esos intervalos. Por (3) y unión,
$$
     \Pr\{V_n\ge b\}\le C_B a b^{-2}
                 \exp\{-c_B(b/\sqrt{h_n})^{3/2}\}.
$$
Se tiene $D_z(a)\le\sum_{n\ge1}V_n$ por continuidad, aproximando cada tiempo interior por sus vecinos diádicos izquierdos y telescopando la diferencia de dos curvas, nula en $s$.

Sea $n_0$ el primer entero $n\ge1$ para el que $h_n\le r^2$. Para $n=n_0+k$ con $k\ge1$ pedimos $V_n\le c_* r 2^{-k/4}$ con $c_*>0$ tal que la suma de los umbrales sea $\le r/2$. La probabilidad de que falle alguno es a lo sumo
$$
     C_B a r^{-2}\sum_{k\ge1}2^{k/2}
                            \exp(-c_B'2^{3k/8})
                                     \le C_B''a r^{-2}.
$$
Para los niveles $n\le n_0$, en cualquier evento $E$ de probabilidad $p$ se tiene
$$
     \mathbb E[V_n {\bf1}_E]
         \le\int_0^\infty\min\{p,C_B a/b^2\}\,db
                                             \le C_B'\sqrt{a p}.
$$

Aplicándolo al evento $\sum_{n=1}^{n_0}V_n\ge r/2$ resulta $p r/2\le C_B' n_0\sqrt{a p}$. Como $n_0\le C_B\log(2/r)$ se obtiene (5).

La estimación (3) evita perder en (5) un factor que crezca con $1/a$ a $r$ fijo. Ni (1) ni (5) se aplican directamente cuando los extremos de la curva se eligen después de observar el paisaje.

---

<a id="capitulo-187"></a>

## [187] Localización cuantitativa en la geodésica única

Para puntas deterministas, la distancia de todas las cadenas casi óptimas a la geodésica del paisaje admite una cota de potencia. Se usa una partición con a lo sumo tres tramos cada vez. Así el costo en déficit no se multiplica por el tamaño de la malla de observación.

### 1. Enunciado

Usamos el acoplamiento, las unidades y los perfiles de [184, §1] y la representación $f$ de [185, §1]. Sea $z\in\mathcal D_B$ determinista y $\Gamma_z$ la geodésica casi seguramente única de [183, §3]. Para $0\le d_0\le 1/2$ sea
$$
         X_z(d_0)=\sup_{d\le d_0}\|f-\Gamma_z\|_\infty .
$$
Se incluyen todos los perfiles, las perturbaciones físicas, las convenciones de inclusión, las cadenas y sus cortes de [184], y la opción de visitas. Se puede dar valor infinito si una observación no es finita. El suceso de exceso se mide en la completación o por probabilidad exterior. Los parámetros geométricos de la carta de [184] se mantienen fijos.

Sea $L_R=\log(2+R)$ y $E_R(q)=\sqrt{q/R}+R^{-2/3}L_R^{2/3}$. Para $0<r\le1$ se tiene
$$
  \Pr\{X_z(d_0)>C E_R(d_0)+r\}
      \le C R^{-100}
          +C\min\{1,(d_0+R^{-4})\,r^{-2}\log^2(2/r)\}.            \tag{1}
$$
Como en [185] las constantes pueden depender de $B,B_0,\nu$. En particular para $d_0\le R^{-4}$,
$$
   \Pr\{X_z(d_0)>C R^{-2/3}L_R^{2/3}\}\le C R^{-8/3}L_R^{2/3}.    \tag{2}
$$
La dependencia en $z$ sólo es a través de $B$. No se permite maximizar sobre todas las puntas de $\mathcal D_B$ en (1).

### 2. Comparación separada de los incrementos

Trabajamos en el evento de [185] con $D=1$. Fijamos el mayor entero $m_*$ tal que $H_*=(t-s)2^{-m_*}\ge4/R$, de modo que $H_*<8/R$. En la partición de $[s,t]$ en $2^{m_*}$ intervalos iguales, asociamos a cada nodo $u'$ un nivel y una posición como en [185, §3] con $N=2^{m_*}$. A las dos puntas corresponden $l,j$ y posiciones $x,y$, y a los nodos interiores los niveles $m_0+\lfloor m (u'-s)/(t-s)\rfloor$ con posiciones $e_r$ en esos niveles, para $m_0,m$ de [185, §1]. Escribimos $X(u')$ para la posición asignada en una cadena y elección de cortes.

Tomemos dos nodos $u_1<u_2$ cualesquiera de la partición. Aplicamos [185, §3] conservando únicamente los extremos y esos dos nodos, sin duplicados. Cada separación temporal consecutiva es $\ge4/R$ y las consultas físicas reescaladas siguen en $\mathcal D_R$. La comparación superior para la suma de los valores centrados de la cadena sólo usa [87, (1), (8)] en cada par consecutivo. Por tanto existe una curva de $\mathcal C_z(a_*)$ que pasa por los dos nodos con sus posiciones $X(u_1),X(u_2)$, donde
$$
                       a_*=d_0+C_0 R^{-4}.
$$
La constante es común a todas las parejas. El error $C_0 R^{-4}$ incluye la pérdida en [184, (1), (3)] y la de a lo sumo tres comparaciones, sin acumular errores de los nodos descartados.

De aquí obtenemos, con $Y_{u_1,u_2}$ de [186, §2] a nivel $a_*$,
$$
     |X(u_2)-\Gamma_z(u_2)-(X(u_1)-\Gamma_z(u_1))|
                                               \le Y_{u_1,u_2}.
$$
El uso de esta cota no requiere que la curva elegida para una pareja pase por los demás nodos.

Sea $V_n$ el máximo de los $Y$ entre puntos sucesivos del nivel diádico $n$ para $1\le n\le m_*$. Telescopando desde $s$ como en [186, §3],
$$
        \max_{u'} |X(u')-\Gamma_z(u')|\le\sum_{n=1}^{m_*}V_n .
$$
La prueba completa de [186, §3] acota el evento $\sum_{n\ge1}V_n\ge r$ por el segundo término de (1) con una constante ajustada, usando la misma definición de $V_n$ en todos los niveles. Se usa $a_*\le1$ para $K$ grande.

Entre niveles de la malla más fina, la separación en filas dividida por $K$ cae en $[2/R,10/R]$. Por [185, (3)] el error con la interpolación de los nodos cuesta a lo sumo $C E_R(d_0)$, incluida la corrección afín. En la parte anterior a $l$ se usa [184, §4]. En $\Gamma_z$ se usa [183, (6)] con déficit cero y distancias $\le 12/R$ para incluir el desfase en los nodos como en [185, §3]. De aquí se obtiene (1) sumando el fallo de [185]. Con $r=R^{-2/3}L_R^{2/3}$ se deduce (2).

### 3. Consecuencias

Sea $u_*=d_0+R^{-4}$. Para $0<u_*\le1/2$, integrando (1) hasta uno y cortando la integral en $\sqrt{u_*}\log(2/u_*)$, se obtiene
$$
       \mathbb E^*[\min\{1,X_z(d_0)\}]
          \le C\left(R^{-2/3}L_R^{2/3}
                          +\sqrt{u_*}\log(2/u_*)\right),           \tag{3}
$$
con esperanza exterior si es necesaria. En efecto fuera del evento de acierto se paga uno y en él hay una mayorante medible por §2. Para la integral por encima del corte se usa que $\log(2/r)$ decrece. 

Para una lista finita determinista de $N_*$ parejas, se puede usar (2) para todas a la vez con fallo
$$
                    C R^{-100}+C N_* R^{-8/3}L_R^{2/3}.
$$
Al sumar sólo los fallos relativos a los diámetros no hace falta repetir el costo del evento común. Esto permite seleccionar la pareja según los relojes en esa lista. Para una lista fija, usando [87, (1)] se obtiene también la convergencia conjunta en ley de los valores normalizados y las curvas óptimas al paisaje y sus geodésicas, con la norma uniforme tras parametrizar cada curva en $[0,1]$. Para las curvas se hace cualquier elección medible, con valores auxiliares fijos en inviabilidad. La misma afirmación vale para $d_0\to0$ por (1).

En particular se cubre $K=T^{a+o(1)}$ para todo $0<a<1$ fijo. En la caja puntual física de $k$ columnas con tiempo final $T$ se pueden usar $K=k$ y $z_k=(0,0;1/(2k^{2/3}),1-1/k)$ con $\tau=w$ como en [173, §2] y la convención de [59, §1]. Este par varía determinísticamente con $k$. La geodésica del paisaje entre esas puntas converge casi seguramente, tras el cambio afín de tiempos, a la de $(0,0;0,1)$. En efecto por [183, (4), (6)] toda subsucesión tiene una subsucesión convergente y la igualdad de acción en cada partición se conserva por continuidad. El límite es único por [183, §3]. La diferencia de centros en esa observación es $c_\ell=O(\sqrt\ell)$ por [57, (2)], que desaparece al dividir por $s_K$. Así la altura puntual y las trayectorias correspondientes tienen el límite conjunto, para todos los perfiles y ambos redondeos de [59].

---

<a id="capitulo-188"></a>

## [188] Cubrimiento por coeficientes de las curvas

Para comparar dos umbrales de déficit muy próximos se necesitará cubrir las curvas de acción acotada inferiormente. La parte del módulo con exponente $1/2$ en [183, (6)] da por sí sola un costo excesivo. Mostramos cómo contabilizarla según las pérdidas locales.

### 1. Resultado

Tomamos $z=(x,s;y,t)\in\mathcal D_B$, $B\ge2$. Sea $M\ge1$ la variable de [183, (2)] y $A\ge1$ fijo. Para $m\ge1$ y $0<r\le1$ sean
$$
      N_*(m,r)=m^{3/4} r^{-3/2}\sqrt{\log(2m/r)}.
$$
En $C([s,t])$ con norma uniforme hay una familia **determinista** de a lo sumo
$$
                      \exp\{C_{B,A} N_*(m,r)\}                    \tag{1}
$$
bolas de radio $r$ que cubre $\mathcal C_z(A m)$ siempre que $M\le m$. Los centros pueden depender de $z,B,A,m,r$. No se usan las realizaciones particulares del paisaje para elegirlos.

En particular, para toda partición determinista con esas puntas, los vectores de posiciones que dan una suma de valores en la partición a distancia $\le A m$ del máximo tienen un cubrimiento en norma del máximo de ese mismo tamaño, independiente del número de tiempos. Basta completar las listas por geodésicas según [183, §2] y evaluar los centros en la partición.

### 2. Las pérdidas locales

Para una curva $\gamma$ de déficit $d$ finito y un subintervalo cerrado $I\subset[s,t]$ no trivial escribimos $d_I$ para el déficit de la restricción entre sus propias puntas. La acción es aditiva en intervalos consecutivos. En efecto podemos restringir el ínfimo de [183, §1] a particiones que incluyan las juntas, y los refinamientos en los distintos intervalos son independientes como elecciones deterministas. Si una acción local fuera $-\infty$ lo sería la total. Por composición resulta
$$
           \sum_{I\in\mathcal P} d_I\le d
$$
para los intervalos de toda partición $\mathcal P$.

Tomemos los intervalos diádicos relativos $I$ de nivel $n\ge0$ y longitud $h_n=(t-s)2^{-n}$. Sean $b_I$ las diferencias entre $\gamma$ en el centro de $I$ y la semisuma en las puntas. Bajo $M\le m$, $d\le A m$, por [183, (4)] toda la curva es de módulo $\le C m$. Aplicando la identidad de tres parábolas al intervalo $I$ como en [183, (5)] se obtiene
$$
            |b_I|\le C\left(2^{-n/2}\sqrt{d_I}
                       +\sqrt m\,2^{-2n/3}\log^{1/3}(C m 2^n)\right).
                                                                    \tag{2}
$$
En la segunda parte se usó la cota global de posiciones para estimar las tres consultas de [183, (2)]. Las constantes dependen sólo de $B,A$.

La suma de la recta inicial y las funciones triangulares, de soporte $I$ y de altura con signo $b_I$ en su centro, representa $\gamma$. En efecto las sumas parciales son interpolaciones diádicas más y más finas. Al cambiar las alturas en el nivel $n$ en módulo a lo sumo $e_n$, el cambio en norma uniforme de su contribución es a lo sumo $e_n$.

### 3. Redondeo en cada nivel

Sea $n_0$ el menor entero no negativo con $N=2^{n_0}\ge C_0 N_*(m,r)$, donde $C_0$ es suficientemente grande según $A,B$. Elegimos
$$
               e_n=c_0 r\,2^{-|n-n_0|/4}
$$
con $c_0>0$ absoluto tal que $\sum_{n\ge0}e_n\le r$. Redondeamos $b_I/e_n$ al entero más cercano $j_I$, usando una regla fija en los empates. Tomamos como centros los interpolantes con coeficientes $e_n j_I$. Para contar las posibilidades escribimos $J_n=(j_I)_I$.

**Niveles gruesos.** Si $n=n_0-k\ge0$ con $k\ge0$, entonces
$$
 \begin{split}
    \|J_n\|_2^2
       &\le C r^{-2}2^{k/2}
               \big(m\,2^{-n}+m\,2^{-n/3}\log^{2/3}(C m 2^n)\big)\\
       &\le C N\,2^{3k/2}.
 \end{split}                                                      \tag{3}
$$
La primera desigualdad usa $|j_I|\le2|b_I|/e_n$, (2) y la suma de pérdidas. Para la segunda usamos
$$
             m r^{-2}\le C N^2,\qquad
      m r^{-2}\log^{2/3}(C m N)\le C N^{4/3}.
$$
En efecto $m\ge1$, $r\le1$ y $\log(C m N)\le C'\log(2m/r)$ para $C_0$ fijo. Por Cauchy, $\|J_n\|_1\le C N\,2^{k/4}$.

Los vectores de $p$ enteros cuya suma de módulos es a lo sumo $L$ son en cantidad a lo sumo
$$
                    2^{\min(p,\lfloor L\rfloor)}
                       \binom{p+\lfloor L\rfloor}{p}.
$$
Se cuentan las asignaciones de módulos por suma y los signos únicamente en las entradas no nulas. Con $p=N 2^{-k}$, $L=C N 2^{k/4}$, el logaritmo de la cota es a lo sumo $C N 2^{-k}(1+k)$ por $\binom{p+l}p\le(e(1+l/p))^p$.

**Niveles finos.** Para $n=n_0+k$, $k\ge1$, la segunda parte de (2), incluida la constante, es $\le e_n/4$ tomando $C_0$ suficientemente grande. En efecto su cociente con $e_n$ se acota por
$$
   C C_0^{-2/3}(1+\log(2+C_0))^{1/3}
                             (1+k)^{1/3}2^{-5k/12}.
$$
Si $j_I\ne0$, la primera parte de (2) es entonces al menos $e_n/4$ y $|j_I|\le C2^{-n/2}\sqrt{d_I}/e_n$. Por la suma de pérdidas,
$$
   \|J_n\|_1\le\|J_n\|_2^2
       \le C m 2^{-n}/e_n^2 \le C N 2^{-k/2}.
$$
La primera desigualdad usa que las entradas son enteras. Para contar, usamos ahora $p=N 2^k$, $L=C N 2^{-k/2}$ y $\binom{p+l}l\le(e(1+p/l))^l$ para $l\ge1$. El logaritmo es $\le C N 2^{-k/2}(1+k)$, pues $l\log(e(1+p/l))$ crece en $l$. Cuando $L<1$ sólo hay un vector posible.

Sumando las dos series de logaritmos se obtiene (1). Los centros son funciones continuas por la anulación de las entradas de niveles suficientemente finos. El error total en norma uniforme es $\le\sum_n e_n$.

El argumento da el costo de la potencia $3/2$ en $1/r$ incluso con déficits positivos. No establece que el logaritmo sea necesario ni que la potencia sea óptima.

---

<a id="capitulo-189"></a>

## [189] Variación de las curvas al cambiar el déficit

Para puntas deterministas controlamos la probabilidad de que al bajar muy poco el déficit permitido se pierdan todas las aproximaciones a alguna curva. Esto permitirá comparar los problemas discreto y continuo con el mismo umbral. La prueba sólo inclina en dos tiempos cada vez. No supone que todo máximo local de la acción sea global.

### 1. Enunciado

Sean $B\ge2$, $D\ge1$ fijos y $z\in\mathcal D_B$ determinista. Usamos las familias $\mathcal C_z$ de [183, §1], la distancia de Hausdorff $d_{\rm H}$ para la norma uniforme y
$$
       N_*(m,r)=m^{3/4}r^{-3/2}\sqrt{\log(2m/r)},\qquad m\ge1 .
$$
Para $0<\delta\le q\le D$, $0<r\le1$, todos deterministas, escribimos
$$
          E(q,\delta,r)=
      \{d_{\rm H}(\mathcal C_z(q),\mathcal C_z(q-\delta))>r\}.
$$
Entonces, con constantes según $B,D$,
$$
 \Pr(E(q,\delta,r))\le C\delta\exp(C r^{-3}\log(2/r)),        \tag{1}
$$
$$
\Pr(E(q,\delta,r))\le C e^{-c m^{3/2}}
                               +C\delta\exp(C N_*(m,r)).           \tag{2}
$$
La primera conserva un factor lineal en $\delta$ a precisión fija. La segunda permite, por ejemplo, tomar $r=\log^{-1/2}(1/\delta)$ y $m=\log\log(1/\delta)$ cuando $\delta\downarrow0$. Con esos parámetros el lado derecho de (1) no tiende a cero.

Como consecuencia, para cada $q>0$ determinista, casi seguramente $\mathcal C_z(q)$ es la clausura de la unión de $\mathcal C_z(q')$ con $0\le q'<q$. Daremos también una consecuencia simultánea para todos los $q$ de un conjunto determinista de medida nula.

### 2. Reducción a listas finitas y a un incremento

Sea $J\ge1$ entero. En la partición de $[s,t]$ en $2^J$ intervalos iguales usamos las coordenadas centradas $\xi$ de [186, §1], con cero en las dos puntas, y $F=P-Q$. Por [183, §2], el conjunto de posiciones centradas de las curvas de $\mathcal C_z(q)$ en esa partición es exactamente
$$
          A(q)=\{\xi:\ F(\xi)\ge\max F-q\}.
$$
La afirmación es para todas las particiones simultáneamente. Las listas se completan por geodésicas. Para las dos familias anidadas, la distancia de Hausdorff entre sus proyecciones en norma del máximo crece débilmente con $J$ hacia la distancia uniforme de Hausdorff. En efecto para cada curva de la familia mayor, al calcular su distancia a la menor se puede extraer por compacidad un límite de aproximantes minimizantes de las distancias proyectadas. En cada tiempo diádico fijo el error queda acotado por el límite de esas distancias. Se usa continuidad y luego se toma el supremo en la curva inicial. Basta probar (1) y (2) para las proyecciones con constantes uniformes en $J$.

Las listas de nivel $n$, $1\le n\le J$, se obtienen reteniendo los nodos de la subdivisión en $2^n$ intervalos iguales. Sea $\lambda$ la diferencia en dos nodos sucesivos de nivel $n$, en orden creciente. Hay $2^n$ pruebas en ese nivel. Si un $\xi$ de $A(q)$ está a distancia $>r$ de $A(q-\delta)$, dista más de $r$ de cualquier $\xi^*$ que maximice $F$. Comparando desde el extremo izquierdo por los niveles diádicos, para alguna de las pruebas
$$
            |\lambda(\xi)-\lambda(\xi^*)|>b_n,\qquad
                            b_n=c_* r/n^2,                        \tag{3}
$$
con $c_*$ absoluto tal que $\sum_{n\ge1} b_n<r$.

Fijada la prueba $\lambda$, sea $F_\theta=F+\theta\lambda$, $N(\theta)=\max F_\theta$ y $A_\theta(q)=\{\xi:\ F_\theta(\xi)\ge N(\theta)-q\}$. Para $|\theta|\le1$ se considera el evento de que existan
$$
      \xi\in A_\theta(q),\qquad \xi^*\in A_\theta(0)
$$
que cumplan (3) y $\operatorname{dist}(\xi,A_\theta(q-\delta))>r$. Por [186, §1] al completar cuadrados, la lista conjunta de conjuntos $A_\theta$ en todos esos umbrales tiene la ley de la de $A$ trasladada en $\theta v/2$, donde $v$ representa a $\lambda$ en el producto escalar de $Q$. En particular el evento tiene probabilidad constante en $\theta$ para cada $\lambda$ fija.

Todos estos eventos admiten integración. En dimensión finita las funciones $F_\theta$ son continuas, coercivas hacia $-\infty$ uniformemente en $|\theta|\le1$ para cada realización, con máximos medibles y conjuntos de nivel compactos. Se puede expresar la condición de distancia $>r$ como que el máximo de $F_\theta$ en la bola cerrada de centro $\xi$ y radio $r$ es estrictamente menor que $N(\theta)-q+\delta$. Este máximo es continuo en centro y parámetro y se puede tomar sobre un conjunto denso de desplazamientos. Las condiciones de máximo y pertenencia son cerradas, y las estrictas se agotan por condiciones con márgenes cerrados. Restringiendo las variables de existencia a cajas compactas crecientes, se prueba la existencia con esas condiciones por el mínimo cero de la suma de violaciones continuas no negativas en la caja. También se puede añadir la pertenencia de $\xi$ a una unión finita determinista de bolas cerradas.

### 3. Longitud del conjunto de inclinaciones

Fijado el paisaje y $\lambda$, supongamos que se buscan testigos $\xi$ en un conjunto fijo $U$ de diámetro $\le r$ en norma del máximo y de oscilación de $\lambda$ a lo sumo $b_n/2$. Si $U$ es no vacío, pongamos
$$
              G_U(\theta)=N(\theta)-\sup_{\eta\in U} F_\theta(\eta).
$$

Para $\theta$ con testigo en $U$, **todas** las listas de $U$ están fuera de $A_\theta(q-\delta)$ por la separación $>r$ del testigo. Por consiguiente
$$
                        q-\delta\le G_U(\theta)\le q.
$$
Si el testigo admite $\lambda(\xi^*)>\lambda(\xi)+b_n$, para todo $\theta'>\theta$ se tiene
$$
         G_U(\theta')\ge G_U(\theta)+(\theta'-\theta)b_n/2 .
$$
Se compara $N(\theta')$ usando $\xi^*$ y se acota el cambio del supremo en $U$ con la mayor pendiente posible en $U$. La diferencia de pendientes es al menos $b_n/2$. En consecuencia dos inclinaciones que tienen este tipo de testigo en $U$ distan a lo sumo $2\delta/b_n$. El caso del signo inverso da lo mismo hacia la izquierda. Para una celda $U$ el conjunto de inclinaciones admisibles tiene longitud exterior a lo sumo $4\delta/b_n$.

### 4. Promedio en la inclinación

Probamos primero (1). Por §2 y unión, basta acotar la esperanza de la suma de las longitudes de los conjuntos de inclinaciones en $[-1,1]$ para cada prueba y dividir por dos. Los conjuntos de testigos pueden cambiar con la inclinación. Para calcular cada longitud construiremos celdas como en §3 válidas simultáneamente para todas las inclinaciones de esa prueba.

Sea $m=\lceil M\rceil$, con $M$ de [183, (2)]. Si $\xi\in A_\theta(q)$, su déficit $d=\max F-F(\xi)$ cumple
$$
                     d\le D+|\lambda(\xi)|+|\lambda(\xi^0)|,
                                    \qquad \xi^0\in A(0).
$$
Al completar por geodésicas y usar [183, (4)] se obtiene $d\le D+C_B(1+M+\sqrt d)$ y de aquí $d\le C_{B,D} m$. Esto vale para todos los $\xi,\xi^*$ y todas las pruebas con $|\theta|\le1$.

Por [183, (6)] con las constantes ajustadas a $D$,
$$
                    |\lambda(\xi)|\le C m\,2^{-n/2}.
$$
Lo mismo vale para $\xi^*$. Para que se cumpla (3) es necesario $2^{n/2}\le C m n^2/r$ y por tanto $2^n\le C(m/r)^4$. El número total de pruebas posibles está acotado por un polinomio en $m/r$.

Por [188, (1)] todas las listas posibles de testigos están cubiertas por $\exp(C N_*(m,r))$ bolas de radio $r/4$ en norma del máximo después de centrar. Para cada prueba dividimos cada bola según los intervalos de longitud $b_n/2$ que ocupa $\lambda$ dentro de ella. Se necesitan a lo sumo $C(1+r/b_n)$ celdas por bola porque $\lambda$ es $2$-Lipschitz. Aplicamos §3 en cada celda. La suma de las longitudes sobre todas las pruebas es a lo sumo
$$
                           C\delta\exp(C N_*(m,r)).                \tag{4}
$$
Se absorbieron los factores polinómicos en $m/r$ y los factores $1/b_n$ en la exponencial, usando la restricción del número de niveles. Las coberturas pueden elegirse con el $m$ aleatorio porque se está acotando la longitud para **una realización fija** y para el intervalo completo de inclinaciones.

Por la cola de $M$ de [183, (2)],
$$
             \mathbb E\exp(C N_*(\lceil M\rceil,r))
                                  \le C'\exp(C' r^{-3}\log(2/r)).
$$
En detalle, para $m\le r^{-4}$ se usa $\log(2m/r)\le5\log(2/r)$ y $C N_*(m,r)\le \eta m^{3/2}+C_\eta r^{-3}\log(2/r)$ por el producto de dos factores. Para $m>r^{-4}$ se acota $N_*(m,r)\le C m^{9/8}\sqrt{\log(2m)}\le\eta' m^{3/2}+C_{\eta'}$. Tomamos los coeficientes del exponente $3/2$ suficientemente pequeños. Esto prueba (1).

### 5. Condición de cubrimiento a escala fija

Para (2) se fija ahora $m$ determinista y se paga una vez el fallo $M>m$. En $M\le m$, a inclinación cero, basta buscar los testigos para $2^n\le C(m/r)^4$ y en uniones de a lo sumo $\exp(C N_*(m,r))$ bolas deterministas de radio $r/8$ de [188], con el mismo centrado. Quitamos después la condición sobre $M$ y consideramos sólo los eventos con esas restricciones de niveles y bolas.

Para cada prueba, la probabilidad a inclinación cero con $\xi$ en la unión es igual a la probabilidad a inclinación $\theta$ con $\xi$ en la unión trasladada en $\theta v/2$ por §2. El conjunto de todas esas traslaciones para $|\theta|\le1$ se cubre por $C_B/r$ bolas de radio $r/8$ en norma del máximo. En efecto $\|v\|_\infty\le\sqrt{(t-s)Q(v)}$ por Cauchy y $Q(v)\le t-s$ por [186, (2)] y su prueba. Por consiguiente, para una prueba dada los testigos a todas las inclinaciones caen en una misma unión determinista de bolas de radio $r/4$ de cardinal a lo sumo $(C_B/r)\exp(C N_*(m,r))$. La primera traslación es de la familia de centros por el vector común a todas las listas en la ley inclinada. No se supone que el evento $M\le m$ quede invariante.

Se usa el argumento de celdas de §4 y se obtiene (4) con $m$ determinista para esas búsquedas, absorbiendo también $C_B/r$. Se añade la cola de $M$ y se obtiene (2).

### 6. Niveles de discontinuidad

En el evento de compacidad de [183], $q\mapsto\mathcal C_z(q)$ es continua por la derecha para la distancia de Hausdorff por compacidad de los conjuntos anidados en un intervalo acotado y porque su intersección al bajar hacia $q$ es $\mathcal C_z(q)$. En $q>0$ el límite izquierdo es la clausura de la unión inferior, por la misma compacidad. Hay un salto en $q$ precisamente cuando existe una curva de déficit $q$ que es un mínimo local, en sentido no estricto, del déficit en la norma uniforme. En efecto hay salto si y sólo si alguna curva de $\mathcal C_z(q)$ está a distancia positiva de todas las de déficit estrictamente menor que $q$.

Para todo conjunto determinista $S\subset(0,\infty)$ de medida de Lebesgue cero, con probabilidad uno **no hay saltos en $S$**. Para verlo se restringe $S$ a $[1/j,j]$ y se fijan $j\ge1$ entero y $0<r\le1$. Se cubre la restricción por intervalos abiertos $(q_i-\delta_i,q_i)$ de suma de longitudes arbitrariamente pequeña, con extremos en $(0,j+1)$. Un salto de tamaño $>r$ en la restricción implica alguno de los eventos $E(q_i,\delta_i,r)$ por inclusión. Aplicando (1) y luego tomando la unión numerable en $j$ y en $r$ racional se obtiene la afirmación. Así los posibles valores positivos de mínimos locales evitan simultáneamente cualquier conjunto nulo prefijado.

El argumento trata puntas deterministas y no excluye saltos en niveles aleatorios. Las dos probabilidades de (1) y (2) son uniformes en los parámetros deterministas indicados.

---

<a id="capitulo-190"></a>

## [190] Convergencia variacional y de subniveles

Presentamos la convergencia de los déficits de las trayectorias de OSBD y de las visitas completas al déficit en el directed landscape. Para puntas y nivel deterministas obtenemos convergencia de los conjuntos de curvas con ese mismo nivel de déficit. Se incluye el nivel cero.

### 1. Espacio común

Usamos los datos de [184, §1] y las representaciones de [185, §1], con $K,\ell\to\infty$, $K\le\ell^\nu$ y $B,\nu,B_0$ fijos. Todos los caminos continuos entre las puntas de $z=(x,s;y,t)$ se representan en $\mathcal X=C([0,1])$ leyendo el valor en $s+(t-s)b$ para $b\in[0,1]$. Siempre se usa la norma uniforme. Para cada observación y sus puntas definimos
$$
 \begin{split}
     I_{K,z}(f)&=\inf\{d:\ f\text{ representa una cadena de déficit }d\},\\
     I_z(f)&=\mathcal L(z)-W_z(f).
 \end{split}
$$
El costo se fija en $+\infty$ para una representación imposible o en una caja inviable, y también en el segundo renglón si los extremos no coinciden o la acción es $-\infty$. La acción $W_z$ es la de [183, §1] en los tiempos físicos del paisaje, antes de parametrizar por $b$. En el primer renglón se incluye cualquier elección de los cortes de la cadena, con la corrección afín de [185]. Mantenemos la dependencia de $I_{K,z}$ en los perfiles y las otras elecciones implícita. Escribimos
$$
          \mathcal C_{K,z}(q)=\{I_{K,z}\le q\},\qquad
          \mathcal C_z(q)=\{I_z\le q\}.
$$
A parámetros y datos físicos fijos, los subniveles finitos discretos son compactos. Hay finitas cadenas con dato inicial finito por finitud local, y para cada una se elige en un compacto de cortes cerrados con representación continua. Las inclusiones en las puntas se imponen sobre la cadena antes de elegir los cortes.

### 2. Límite variacional para puntas variables

Para cada sucesión elegimos el acoplamiento de [87, §1] con un mismo paisaje. De toda subsucesión se puede extraer otra en la cual, casi seguramente, valen las propiedades siguientes **para todas las elecciones** de los datos discretos de [184] y todas las sucesiones $z_K\to z$ en $\mathcal D_B$, incluso si dependen del acoplamiento.

1. Las familias de representaciones de déficit uniformemente acotado son relativamente compactas a lo largo de la sucesión. Para cualquier $f_K\to f$,
$$
                          I_z(f)\le\liminf_K I_{K,z_K}(f_K).
                                                                    \tag{1}
$$
2. Para cada $f\in\mathcal X$ existe una sucesión $f_K\to f$ tal que
$$
                          \limsup_K I_{K,z_K}(f_K)\le I_z(f).
                                                                    \tag{2}
$$

Esta es la convergencia en probabilidad en el sentido de extracción para la $\Gamma$-convergencia de los déficits, con compacidad en sucesiones de subniveles acotados. No se afirma que las realizaciones discretas de escalas diferentes del acoplamiento sean los mismos relojes.

Para la prueba, extraemos una subsucesión con fallos de [185] sumables para cada entero $D\ge1$. Es posible por diagonalización, eligiendo en el paso $n$ probabilidad de fallo $\le 2^{-n}$ para la unión hasta $D=n$. Trabajamos donde los aciertos son eventuales para cada $D$ y valen los resultados simultáneos de [183, §2]. El mapa $(z,f)\mapsto I_z(f)$ es semicontinuo inferiormente. En efecto se usa que los extremos imponen una condición cerrada y se toma el supremo de la diferencia entre $\mathcal L(z)$ y la suma para cada partición fija en $[0,1]$. La compacidad de las familias con $I_z\le D$ sobre $\mathcal D_B$ se obtiene además por [183, (4), (6)]. Por [185, (1)] cada representación discreta de costo acotado se aproxima por una de esas curvas a costo a lo sumo $I_{K,z_K}(f_K)+o(1)$. Esto prueba la compacidad en sucesiones y (1), restringiendo para esta última a una subsucesión que realice un límite inferior finito si existe.

Para (2) basta considerar $I_z(f)<\infty$. Para $0<h<(t-s)/3$ se conserva la curva correspondiente a $f$ en $[s+h,t-h]$ y se añaden geodésicas entre sus posiciones en esas dos puntas interiores y los extremos de $z_K$, para $K$ grande. A $h$ fijo la suma de las acciones de las dos piezas nuevas converge a la suma de los valores de $\mathcal L$ desde y hasta las puntas originales, con los mismos dos cortes interiores. Esta suma es al menos la suma de las acciones de las partes de $f$ suprimidas. Por aditividad de la acción [188, §2] y continuidad de $\mathcal L(z_K)$, el déficit de la curva nueva es a lo sumo $I_z(f)+o_h(1)$ donde el error tiende a cero en $K$ para $h$ fijo. Por diagonalización se puede elegir $h\downarrow0$ con ese error tendiendo a cero. Tras parametrizar, las curvas convergen uniformemente a $f$. En el interior hay convergencia punto a punto por continuidad de $f$, y los déficits acotados dan compacidad hasta las puntas. Se aplica [185, (2)] con un entero $D>I_z(f)+1$.

### 3. Subniveles al mismo umbral

Sea $z\in\mathcal D_B$ determinista, que puede cambiar con $K$, y $0\le q\le D$ determinista, $D\ge1$ fijo. Denotemos por $Z_z(q)$ el supremo, en los datos discretos de [184, §1] con esas puntas, de
$$
                    d_{\rm H}(\mathcal C_{K,z}(q),\mathcal C_z(q)).
$$
Como en [187] se usa probabilidad exterior si hace falta y se da distancia infinita en inviabilidad. Para todo $0<r\le1$ se tiene
$$
  \Pr\{Z_z(q)> C E_R(q)+2r\}
       \le C R^{-100}+C R^{-3}\exp(C r^{-3}\log(2/r)).            \tag{3}
$$
Aquí $E_R(q)=\sqrt{q/R}+R^{-2/3}\log^{2/3}(2+R)$ como en [185] y los $C$ dependen de $D,B,\nu,B_0$. 

Se admite también, para $m\ge1$, la cota
$$
       C R^{-100}+C e^{-c m^{3/2}}+C R^{-3}\exp(C N_*(m,r))         \tag{4}
$$
para el mismo evento, con $N_*$ de [188, §1].

En el acierto de [185] para $D+1$, sea $\eta=C_0 R^{-3}$ con $C_0$ suficiente en (1) y (2) de esa nota. Todo elemento discreto de nivel $q$ dista a lo sumo $C E_R(q)$ de $\mathcal C_z(q+\eta)$. Si $q\ge\eta$, todo elemento de $\mathcal C_z(q-\eta)$ dista a lo sumo $C E_R(q)$ del subnivel discreto de nivel $q$. Se aplica [189, (1)] o [189, (2)] al par de niveles $q+\eta,q-\eta$.

Si $q<\eta$, tomamos cualquier óptimo discreto. Por [185, (1)] tiene una curva cercana en $\mathcal C_z(\eta)$. Por [189, (1) o (2)] al par $q+\eta,0$, fuera del fallo admitido toda curva de $\mathcal C_z(q+\eta)$ está a distancia $\le r$ de la única geodésica en esas puntas por [183, §3]. Por tanto el diámetro de esa familia es $\le2r$. Se obtiene la conclusión en ambos sentidos, también en el caso $q=0$, en el cual (2) de [187] da una tasa más fuerte.

En particular para $r$ fijo la probabilidad en (3) es $O_r(R^{-3})$. Se obtiene además, con $\Lambda=\log R$ y $\Lambda_2=\log(2+\Lambda)$, para cada $A>0$,
$$
   \Pr\{Z_z(q)>C_A(\Lambda_2/\Lambda)^{2/3}\}
                                           \le C_A\Lambda^{-A}.    \tag{5}
$$
En (4) se toma $m=C'_A \Lambda_2^{2/3}$ y $r=C''_A(\Lambda_2/\Lambda)^{2/3}$. Entonces $C N_*(m,r)\le \Lambda$ para $C''_A$ suficientemente grande y $R$ grande, después de fijar $C'_A$ para la cola. El término $E_R(q)$ queda absorbido.

### 4. Umbral fijo con datos convergentes

En la extracción de §2, las propiedades (1) y (2) implican convergencia de Hausdorff para toda sucesión $z_K\to z$ y $q_K\to q\ge0$, $q_K\ge0$, en los casos siguientes.

* Si $q>0$ y no hay salto en $q$ para las puntas $z$, el límite es $\mathcal C_z(q)$. En efecto todas las curvas de déficit $<q$ admiten aproximantes discretos de déficit $\le q_K$ eventualmente. Son densas en $\mathcal C_z(q)$ por [189, §6]. Esta aproximación se hace uniforme tomando una red finita de tales curvas. La inclusión opuesta en el límite se sigue de la compacidad y (1).
* Si $q=0$ y la geodésica de $z$ es única, basta la inclusión opuesta anterior y la existencia eventual de un óptimo discreto. Si hay varias geodésicas, todo límite de una sucesión convergente de curvas de las familias discretas es geodésica. No se concluye en general la aproximación simultánea de todas al nivel exacto cero.

Para $z,q$ fijos deterministas las condiciones se cumplen casi seguramente por [183] y [189]. Esto incluye la sucesión de puntas de la altura puntual en [187, §3]. Por el criterio de subsucesiones se tiene entonces la convergencia de Hausdorff en probabilidad en el acoplamiento, para selecciones medibles. La conclusión también vale con divisor del déficit $\sigma$ tal que $\sigma/s_K\to1$, pues el umbral $q$ pasa a $q\sigma/s_K$ en las unidades de esta nota. En OSBD con $\tau/w\to1$ se trasladan las posiciones de las puntas a $x\tau/w,y\tau/w$ en la carta nominal, y se aplica §2 en un dominio fijo algo mayor. La diferencia entre las dos correcciones afines en las representaciones tiende a cero. Si se usa $\tau$ en lugar de $w$ para las posiciones de los cortes, basta además la acotación uniforme de los interpolantes de costo acotado a lo largo de la extracción.

Se pueden reunir finitas observaciones de este tipo en el mismo acoplamiento con la convergencia de los campos de [59]. Para cualquier elección medible, esto da en ley la convergencia conjunta de los campos interpolados en la topología uniforme sobre compactos y de sus conjuntos de curvas en distancia de Hausdorff, dando un compacto fijo auxiliar a una observación inviable. El resultado vale en particular para $K=T^{a+o(1)}$ con cualquier $0<a<1$ fijo. No se ha usado una hipótesis de continuidad en todos los niveles de todas las puntas.

---

<a id="capitulo-191"></a>

## [191] Control local sin logaritmo del horizonte

Para comparar las trayectorias al mover una punta conviene una cota transversal inicial independiente de la duración total. La obtenemos por contracción en una sucesión de cajas a distintas escalas. Usamos la forma de la parábola, la invariancia de [166] y [183, §2].

### 1. Abanico de trayectorias

Trabajamos con un mismo directed landscape en todas las escalas. Fijemos $B\ge2$. Para toda punta inicial $(x,s)$ con $|x|,|s|\le B$, toda duración $H\ge1$ y todo $y$ con $|y-x|\le B H$, consideramos las curvas entre $(x,s)$ y $(y,s+H)$. Hay una variable $U\ge1$ con
$$
                         \Pr\{U>u\}\le C e^{-c u^{3/2}}
$$
tal que, simultáneamente para todas esas puntas, todas las curvas de déficit finito $a$ satisfacen
$$
       \sup_{0\le v\le\min(B,H)}|\gamma(s+v)-x|
                                       \le C_B(U+\sqrt a).        \tag{1}
$$
Vale a la vez la afirmación mirando hacia atrás desde una punta final $(x,s)$ en la misma ventana, con la otra punta $(y,s-H)$ y la misma restricción de pendiente.

En particular para posiciones y tiempos centrales deterministas $x_0,s_0$, escala $d>0$ y pendiente de referencia $p$ determinista, si
$$
 \begin{split}
       |s-s_0|&\le B d,\qquad |x-x_0-p(s-s_0)|\le B d^{2/3},\\
       H&\ge d,\qquad |(y-x)/H-p|\le B d^{-1/3},
 \end{split}
$$
entonces, con una variable de la misma cola y uniformemente en esas puntas y curvas,
$$
      \sup_{0\le v\le\min(Bd,H)}
            |\gamma(s+v)-x-pv|
                          \le C_B(d^{2/3} U+\sqrt{a d}).           \tag{2}
$$

La variable de (2) puede cambiar con la escala y los parámetros de referencia. En la versión hacia atrás, $p$ sigue siendo el cambio de posición por unidad de tiempo en sentido creciente, así que se reemplaza $(y-x)/H$ por $(x-y)/H$ y se estima $|\gamma(s-v)-x+pv|$. Para ver (2) se aplica (1) al paisaje transformado con $r=d$ en [166, (1)], traslación temporal $s_0$, traslación espacial $x_0$ y parámetro de inclinación $pd$. Por [166, §4] tiene la misma ley. El déficit se divide por $d^{1/3}$, pues los términos afines se suman exactamente en toda partición y se cancelan al tomar el déficit. El mismo argumento da la versión hacia atrás a partir de la respectiva afirmación de (1).

### 2. Cajas diádicas

Sea $D_j=2^j$, $j\ge0$. Denotemos por $M_j$ la variable de [183, (2)] para el paisaje
$$
        \mathcal L_j(X,S;Y,T)=D_j^{-1/3}
                        \mathcal L(D_j^{2/3}X,D_j S;
                                   D_j^{2/3}Y,D_j T).
$$
Cada uno es un directed landscape por [166, §4]. Tomamos $U=\max(1,\sup_j M_j/(1+j))$. Una unión sobre $j$ da la cola enunciada.

Fijemos una curva de §1 y $D_j\le L\le 2D_j$ con $L\le H$. Trabajamos en el tramo de longitud $L$ desde la punta inicial. Su déficit es a lo sumo $a$ por [188, §2]. Sea $l(v)=x+v(y-x)/H$ y
$$
             A_L=\frac{|\gamma(s+L)-l(L)|}{L^{2/3}}.
$$
En el paisaje de escala $D_j$ el tramo tiene duración en $[1,2]$ y déficit $\le aD_j^{-1/3}$. Los módulos de las coordenadas de sus dos extremos son a lo sumo $C_B(1+D_j^{1/3}+A_L)$. Sea
$$
       Z=\frac{|\gamma(s+v)-x-(v/L)(\gamma(s+L)-x)|}{D_j^{2/3}},
                               \quad 0<v<L .
$$

Por la identidad [183, (3)] para ese tramo en las nuevas unidades, junto con [183, (2)], tenemos
$$
     Z^2\le C_B\left(aD_j^{-1/3}
              +M_j(1+j+\log(2+A_L+Z))^{2/3}\right).
$$
En efecto en el lado izquierdo de la identidad el coeficiente de $Z^2$ es al menos dos y en el derecho los aportes de duraciones pequeñas están acotados por la acotación de $u^{1/3}\log^{2/3}(4/u)$ en $(0,2]$. Para cualquier $\eta>0$ obtenemos
$$
            Z\le \eta A_L+
                       C_{B,\eta}\big(\sqrt a+(1+j)U\big).        \tag{3}
$$
Basta estimar el factor tras $M_j$ por $C(1+j+A_L+Z)$ y absorber los productos $M_j Z$ y $M_j A_L$ con una fracción de $Z^2$ y una fracción arbitrariamente pequeña de $A_L^2$, respectivamente, a costo de $C_{B,\eta} M_j^2$.

Sea ahora $n$ tal que $D_n\le H<2D_n$. Con $L=H$ y $v=D_n$ en (3) se tiene $A_H=0$ y
$$
               A_{D_n}\le C_B(\sqrt a+(1+n)U).
$$
Si $D_n=H$ esto es directo. Con $L=D_j$ y $v=D_{j-1}$ para $1\le j\le n$,
$$
      A_{D_{j-1}}\le (2^{-1/3}+2^{2/3}\eta)A_{D_j}
                        +C_{B,\eta}(\sqrt a+(1+j)U).
$$
El factor $2^{-1/3}$ viene de interpolar al punto medio y cambiar la unidad de posición. Tomando $\eta$ fijo con coeficiente total $\rho<1$ y sumando $\sum_{k\ge0}\rho^k(1+j+k)$ resulta
$$
                 A_{D_j}\le C_B(\sqrt a+(1+j)U).
$$

Para cubrir el tramo inicial de longitud $\min(B,H)$ se toma $L$ igual a la menor potencia de dos $\ge B$ si cabe en el horizonte, y en otro caso $L=H$. Se aplica (3) con $j$ acotado según $B$ y se suma la distancia a $x$ dada por la interpolación, controlada por la última desigualdad y la pendiente de $l$. Se obtiene (1). Para la versión hacia atrás, se trabaja con los tramos finales de longitud $L$ y posiciones $\gamma(s-v)$, aplicando la misma identidad de las parábolas a la terna de tiempos en orden creciente. Todos los controles de $M_j$ están disponibles en esa orientación. No se necesita independencia entre escalas ni una inversión aleatoria del paisaje.

---

<a id="capitulo-192"></a>

## [192] Repulsión conjunta de bloques de partículas

Extendemos la estimación de [113, (2)] a un número fijo arbitrario de longitudes consecutivas. Separamos el bloque en dos partes con una partícula común y cobramos a la vez todos los factores de Vandermonde que cruzan esa partícula.

### 1. Resultado

Usamos las partículas $X_i=\lambda_i+n-i$ de [113, §1] para una palabra de $n$ filas de Poisson, duración determinista $t\ge n$, con $s=\sqrt t\,n^{-1/6}$. Para cada $J\ge1$ fijo, $n\ge J$, $1\le i\le i+k-1\le J$ y $d\ge1$,
$$
         \Pr\{X_i-X_{i+k-1}\le d\}
                     \le C_J\min\{1,(d/s)^{k^2-1}\}.             \tag{1}
$$
Se usará también para $\lambda_i-\lambda_{i+k-1}\le d$ sin escalera estricta, cambiando $d$ a $d+k-1$.

### 2. Un corte interior

Para $k=1$ la cota es trivial y para $k=2$ está en [113, (2)]. Supongamos $k\ge3$ y tomemos $j$ estrictamente entre $i$ y $i+k-1$. Sean $p=j-i$, $q=i+k-1-j$. Restando $X_j$ escribimos las diferencias dentro del bloque como
$$
               U=(X_a-X_j)_{i\le a<j},\qquad
               V=(X_b-X_j)_{j<b\le i+k-1}.
$$
Todas las entradas de $U$ son positivas y las de $V$ negativas. Sea $P(u,v)$ la masa de este par. Afirmamos que
$$
              \frac{P(u,v)}
                   {\prod_{a<j<b}(u_a-v_b)^2}                    \tag{2}
$$
es MTP$_2$ en el producto de los $p$ semiejes positivos y los $q$ negativos. Aquí y abajo los pares $(a,b)$ del producto están dentro del bloque. Se usa masa cero fuera del orden estricto.

En efecto, en [113, (3)] usamos las variables $z_a=X_a+b$ en todas las posiciones y el entero $b$, y fijamos $z_j=0$. Como en [113, §6], la masa sin los factores del denominador de (2) es MTP$_2$. Se preservan todas las restricciones de orden, y cada factor restante es logcóncavo en una diferencia con soporte intervalo, incluido el factor de Poisson de $z_a-b$ por partícula. En los cuadrados de Vandermonde se entiende el soporte de diferencias estrictamente positivas. La masa es sumable después de fijar $z_j$, ya que $b=-X_j$ y los factores retirados son al menos uno en el soporte. Sumando en $b$ y todas las posiciones no retenidas se obtiene (2) por la propiedad de marginalización demostrada en [113, §6].

### 3. Comparación con una configuración separada

Por [113, §6] o por (1) de esa nota y su cota de brechas consecutivas, existen $c_J,C_J>0$ tales que con probabilidad al menos $1/2$ todas las diferencias con signo positivo entre dos de las primeras $J$ partículas pertenecen a $[c_Js,C_Js]$. Basta controlar la extensión de las primeras $J$ partículas con las colas exteriores y cada brecha inferior por [113, (2)], siendo automática la cota inferior si $c_Js<1$.

Supongamos $d<c_Js/2$, pues para $d\ge c_Js/2$ basta aumentar la constante en (1). Tomemos $(u,v)$ con entradas de módulo $\le d$ y $(u',v')$ con todas las entradas de módulo en $[c_Js,C_Js]$. Se tiene $u\le u'$ y $v\ge v'$. Por (2),
$$
 \begin{split}
   P(u,v)P(u',v')
     &\le P(u,v')P(u',v)
        \prod_{a<j<b}
       \left(\frac{(u_a-v_b)(u'_a-v'_b)}
                    {(u_a-v'_b)(u'_a-v_b)}\right)^2\\
     &\le C_J(d/s)^{2pq} P(u,v')P(u',v).
 \end{split}
$$

Sumamos en esas dos clases de pares. El lado izquierdo domina la mitad de la probabilidad en (1) porque la condición de extensión $\le d$ implica las dos cotas por $d$ en las entradas. Al sumar a la derecha podemos relajar las restricciones de los vectores con prima. Queda
$$
     \Pr\{X_i-X_{i+k-1}\le d\}
           \le C_J(d/s)^{2pq}\Pr\{X_i-X_j\le d\}
                                     \Pr\{X_j-X_{i+k-1}\le d\}.
$$
Se aplica inducción en la longitud de bloque. La suma de exponentes es
$$
             2pq+((p+1)^2-1)+((q+1)^2-1)=(p+q+1)^2-1 .
$$
Esto da (1) en todo el régimen de [113]. No se ha supuesto independencia de los dos bloques de una misma configuración.

---

<a id="capitulo-193"></a>

## [193] Prolongación de cadenas con tiempos distintos

Probamos una desigualdad de concatenación para un número arbitrario de cadenas disjuntas en marcas. En una banda independiente será suficiente controlar longitudes RSK de varios prefijos a tiempos fijados por la banda vecina.

### 1. Prefijos y topes

Sea $W$ una palabra finita en un alfabeto totalmente ordenado. Para $j\ge1$ escribimos $\lambda_j(W)$ para la longitud sin escalera de la fila $j$ de la inserción RSK por filas de [69, §2], igual a cero si falta esa fila. Una cadena es una subsucesión débilmente creciente. Se permiten cadenas vacías y se exige disjunción en posiciones de la palabra. Usamos la identidad de Greene, demostrada para todo $j$ en el segundo tomo [07, §1] en el apartado sobre sumas de Greene y ley de puentes. El máximo total en $j$ cadenas sin otras restricciones es
$$
                           G_j(W)=\sum_{i=1}^j\lambda_i(W).
$$

Fijamos $k-1$ topes $a_1,\ldots,a_{k-1}$ y cada cadena etiquetada $i$ tiene que usar sólo letras $\le a_i$. Sea $P$ el máximo total bajo esas condiciones y $P^+$ el máximo al permitir, además, una cadena sin tope. Entonces
$$
                         P^+\ge P+\lambda_k(W).                   \tag{1}
$$

Basta que cada tope determine un segmento inicial del alfabeto, incluido el total. Agregamos al final de la palabra un bloque de $N$ copias de una letra nueva por cada tope, con $N>|W|$. Las letras nuevas son distintas, cada una colocada en el orden inmediatamente después del segmento inicial respectivo en las letras originales. Para topes equivalentes se elige cualquier orden de las letras nuevas que les corresponden. Los bloques se anexan por **orden estrictamente decreciente** de sus letras. Llamemos $W'$ a la palabra ampliada.

Ninguna cadena puede tomar letras de dos bloques distintos. Para $j=k-1,k$ se tiene
$$
        G_{k-1}(W')=(k-1)N+P,\qquad G_k(W')=(k-1)N+P^+.
$$
Las cotas inferiores son por anexión. Para las superiores, un óptimo debe tocar cada bloque, pues si falta uno la pérdida de $N$ no se recupera con las letras originales. Se elige por bloque una cadena que lo toca y se asignan a ella todas sus copias. Esto deja intactas sus letras de $W$ y también las de cualquier otra cadena a la que se retiren letras del bloque, ya que todas las letras originales preceden a todos los bloques. Quitados los bloques, las cadenas elegidas satisfacen sus respectivos topes. Esto da las identidades. Si $k=1$ se toma $G_0=P=0$.

Por resta, $P^+-P=\lambda_k(W')$. Al insertar letras al final de una palabra la forma crece por adición de una celda por letra, así que $\lambda_k(W')\ge\lambda_k(W)$ y se prueba (1).

### 2. Diferentes tiempos de salida

Para $0\le u_1\le\cdots\le u_k\le |W|$ enteros, escribimos $W[u]$ para el prefijo de longitud $u$. Sea $P_k(u_1,\ldots,u_k)$ el máximo total en $k$ cadenas disjuntas, debiendo estar la $i$ en $W[u_i]$. Entonces
$$
 \begin{split}
       P_k(u_1,\ldots,u_k)
              &\ge P_{k-1}(u_2,\ldots,u_k)+\lambda_k(W[u_1])\\
              &\ge \sum_{i=1}^k\lambda_{k-i+1}(W[u_i]).
 \end{split}                                                      \tag{2}
$$
Tomamos un óptimo en las últimas $k-1$ cadenas y fijamos sus porciones estrictamente posteriores al prefijo $W[u_1]$. Cada una impone en el prefijo un tope igual a su primera letra posterior, con ausencia de tope si dicha porción es vacía. Son las únicas restricciones adicionales para concatenar. Aplicando (1) al prefijo con estos topes se obtiene la primera desigualdad. La segunda resulta por inducción.

Por inversión del orden de la palabra y del alfabeto se obtiene la versión de entradas variables y final común. En efecto se preservan todas las $G_j$ y por resta también las longitudes individuales. La desigualdad no exige que las cadenas que resuelven los distintos prefijos sean compatibles.

### 3. Bandas independientes

Sea $n$ entero, $\ell\ge2$, $s_n=\sqrt\ell\,n^{1/3}$, $w_n=2\ell n^{2/3}$. Tomemos una banda de $b$ filas de relojes independientes de Poisson de tasa uno, desde un tiempo de inicio común. Fijemos $k\ge1$, $0<e\le1$, $A\ge1$, y supongamos
$$
       b\asymp n e^{3/2},\qquad b\ge k,\qquad
       T_i=b\ell+d_i,\qquad |d_i|\le A e w_n,\qquad
                      b\ell/2\le T_i\le 2b\ell .
$$
Las duraciones $T_i$ y el inicio pueden ser aleatorios si el **vector completo es independiente de esta banda**. Condicionalmente a esos datos y salvo fallo $\le C_k\exp(-c_k u^{3/2})$, $u\ge1$, existen $k$ cadenas disjuntas en marcas en sus respectivos intervalos, de peso total al menos
$$
    \sum_{i=1}^k\big(b(\ell+2\sqrt\ell)+(1+\ell^{-1/2})d_i\big)
                                  - C_{k,A}\,u\sqrt e\,s_n.       \tag{3}
$$
Las constantes admiten dependencia de las de comparabilidad de $b$. Son cadenas libres, sin exigir visitas a cada fila.

Ordenamos las duraciones y usamos (2) en la palabra hasta la mayor de ellas. El prefijo de cada duración tiene la ley de [113, (1)] con $T_i\ge b$. Ese resultado y unión en $i$ dan para cada longitud necesaria la cota inferior
$$
                T_i+2\sqrt{bT_i}-u\sqrt{T_i}\, b^{-1/6}.
$$

En el costo aleatorio se tiene $\sqrt{T_i} b^{-1/6}\le C\sqrt e\,s_n$. Al reemplazar $T_i+2\sqrt{bT_i}$ por su tangente en $b\ell$ se paga a lo sumo
$$
                    C\frac{d_i^2}{b\ell^{3/2}}
                         \le C_A\sqrt e\,s_n .
$$
Esto prueba (3). Vale asimismo hacia atrás desde un final común y para entradas variables, por la inversión ya indicada y la ley de los relojes. No se usa independencia entre los prefijos de esta banda. Si las duraciones se eligen en una banda central y deben extenderse por ambos lados, para aplicar la estimación condicionalmente a todos los datos de la selección central hay que verificar que cada banda exterior conserva su ley bajo ese condicionamiento.

### 4. Verificación finita

El programa $\,\mathrm{verificar\_prolongacion.py}$ contrasta (1) y (2) en palabras cortas usando programación dinámica en las cadenas etiquetadas y la inserción por filas por separado. No interviene en las demostraciones.

---

<a id="capitulo-194"></a>

## [194] Curvas disjuntas casi óptimas en dos ventanas

Derivamos una cota para un número fijo de curvas disjuntas de déficit pequeño entre dos intervalos cortos del paisaje. Usamos la recuperación de [185] y dos bandas adicionales en el modelo de Poisson. Los tiempos de entrada y salida de las cadenas en la banda central se seleccionan utilizando únicamente sus propios relojes.

Como antecedente, [Bates, Ganguly y Hammond, teorema 1.16](https://arxiv.org/pdf/1912.04164#page=16) obtienen una cota de exponente principal $(k^2-1)/2$ para geodésicas con posiciones extremas en un conjunto numerable prefijado. Aquí admitimos curvas de déficit positivo y puntas arbitrarias en los intervalos. La pérdida sobre la potencia en el radio es logarítmica. El resultado citado no se usa para la demostración.

### 1. Cota en el paisaje

Fijemos $k\ge2$, tiempos $s<t$, $H=t-s$, centros $x,y\in\mathbb R$ y $0<e\le1$, $a\ge0$. Sean los dos intervalos de radio $e H^{2/3}$ centrados respectivamente en $x,y$ a esos tiempos. Consideramos la existencia de $k$ curvas continuas entre los intervalos, dos a dos disjuntas y de déficit total a lo sumo $a H^{1/3}$. El déficit de una curva se calcula respecto del valor del paisaje para **sus propias puntas** como en [183, §1]. Exigimos que las posiciones de cualesquiera dos curvas sean distintas en todos los tiempos, incluidas las puntas. Sea $\mathcal E$ ese evento. Entonces
$$
       \Pr(\mathcal E)\le C_k\min\left\{1,
              \left(a+\sqrt{e\log(2/e)}\right)^{k^2-1}\right\}.    \tag{1}
$$
No se presupone que las puntas tengan geodésicas únicas ni que se determinen antes que el paisaje.

El evento es medible en la completación por proyección como en [183, §3]. Puede usarse unión sobre separaciones mínimas $\ge1/m$ y sobre cotas enteras para la variable de [183, (2)]. Para la separación se utiliza la continuidad de las curvas en un intervalo compacto.

Por [166, (1) y §4] tomamos $s=x=y=0$, $t=1$, aplicando el cambio temporal y el desplazamiento afín que lleva los centros a cero en las nuevas coordenadas, como en [191, §1]. Basta considerar $e$ pequeño según $k$ y $a\le1$. Escribimos
$$
            L=\log(2/e),\qquad \rho=\sqrt{e L},\qquad
            h=e^{3/2} L^{-1/2}.
$$

### 2. Una banda central y dos ampliaciones

Usamos $n\to\infty$ entero a $e,a$ fijos. Elegimos $K=n$, $\ell=n^{80}$, $S=\sqrt\ell n^{1/3}$, $w=2\ell n^{2/3}$, $A=\ell+2\sqrt\ell$ y $\beta=1+\ell^{-1/2}$. La banda central tiene filas $1,\ldots,n$. Añadimos $b=\lfloor nh\rfloor$ filas antes y otras tantas después. Sean $L_0,L_+$ los máximos libres en las filas y tiempos siguientes,
$$
 \begin{array}{c|c|c}
      &\text{filas}&\text{tiempos}\\ \hline
     L_0&(0,n]&[0,n\ell]\\
     L_+&(-b,n+b]&[-b\ell,(n+b)\ell].
 \end{array}
$$
Aquí libre significa sin visitas obligatorias, sobre la palabra de las marcas.

Usamos [87, (1)] y [185] para las visitas completas, con un mismo paisaje a lo largo de $n$. Los máximos de visitas en la banda central entre tiempos $w x'$ y $n\ell+w y'$, $|x'|,|y'|\le1$, al centrar por $n A+\beta w(y'-x')$ y dividir por $S$, se comparan con $\mathcal L(x',0;y',1)$ con error uniforme $o_{\mathbb P}(1)$. En la caja ampliada el centro correspondiente es $(n+2b)A$ y las puntas del paisaje $(0,-b/n;0,1+b/n)$.

En efecto ambas alturas de caja $d=n,n+2b$ son menores que $m_0=\lceil\ell^{1/50}\rceil$ para $n$ grande. Por [57, (1)] y los centros de base de [55, §1], $d|g(\ell)-A|/S+w|b_\ell-\beta|/S=o(1)$, puesto que $d\asymp n$.

Para $L_0,L_+$ podemos sustituir visitas por libre con costo $o_{\mathbb P}(S)$. Lo verificamos. En la ventana de esas filas y tiempos, con probabilidad tendiente a uno todo intervalo de longitud $c\log n$ de cada fila contiene una marca y todo intervalo de longitud $\le C n\log n$ contiene $O_C(n\log n)$ marcas, para $c$ suficientemente grande. Se usan intervalos interiores o exteriores con extremos enteros, colas de Poisson y unión polinómica. Dados cortes de una cadena libre en $d$ filas, se hace una combinación convexa con los de partición en $d$ tiempos iguales de longitud $\ell$, con peso $2c\log n/\ell$ en la partición igual. Cada nuevo tramo contiene una marca en su interior y los cortes se desplazan a lo sumo $2cd\log n$. Se toman las marcas interiores de todos los tramos, perdiendo a lo sumo $O(n^2\log n)=o(S)$ en los bordes de los tramos. Cualquier cadena libre admite cortes antes del cambio, incluso con filas vacías, por el orden de las marcas.

Por continuidad de $\mathcal L$ y las comparaciones anteriores, en el acoplamiento
$$
 \begin{split}
      (L_0-nA)/S &= \mathcal L(0,0;0,1)+o_{\mathbb P}(1),\\
      (L_+-(n+2b)A)/S &=\mathcal L(0,-h;0,1+h)+o_{\mathbb P}(1).
 \end{split}                                                      \tag{2}
$$

### 3. Eventos de la banda central

Fijamos $P>k^2$. Para un $C_P$ suficientemente grande,
$$
 \begin{split}
 \Pr\left\{\sup_{|x'|,|y'|\le e}
     |\mathcal L(x',0;y',1)-\mathcal L(0,0;0,1)|> C_P\rho\right\}
      &\le C_P e^P,\\
 \Pr\{\mathcal L(0,-h;0,1+h)-\mathcal L(0,0;0,1)> C_P\rho\}
      &\le C_P e^P .
 \end{split}                                                      \tag{3}
$$
Para la primera desigualdad se usa la cola gaussiana a escala de raíz de distancia de los incrementos espaciales de $J$ a tiempos fijos de [87, §6]. En el cuadrado se consideran las mallas diádicas con pasos $e2^{-j}$, $j\ge0$. A lo sumo $C4^j$ aristas por nivel requieren control con umbral $C'_P\sqrt{e 2^{-j}(L+j)}$ cada una. Los fallos suman $O_{P}(e^P)$ y por aproximación sucesiva y continuidad los errores suman $O_{P}(\rho)$, donde las constantes dependen de $P$. Para la parábola se paga a lo sumo $4e^2$. La segunda desigualdad sigue de [87, (12)] sobre la recta de posición cero y $h^{1/3} L^{2/3}=\rho$. Se puede tomar el límite desde tiempos diádicos por continuidad.

En los relojes de la **banda central** se define ahora $\mathcal B_n$, la existencia de $k$ cadenas libres disjuntas en marcas en sus respectivos intervalos $[u_i,n\ell+v_i]$, $1\le i\le k$, con $u_i,v_i$ enteros de módulo $\le ew+1$, tales que
$$
          \sum_i \#\gamma_i
            \ge k L_0+\beta\sum_i(v_i-u_i)
                                      -(a+C_{P,k}\rho)S .          \tag{4}
$$
Con la constante suficientemente grande,
$$
               \Pr(\mathcal E)\le\liminf_n\Pr(\mathcal B_n)
                                                    +C_P e^P.     \tag{5}
$$

Para probar (5) extraemos de una subsucesión para el límite inferior otra con convergencias casi seguras en §2 y acierto eventual de [185] para $D=1$ y $B=2$. Es posible por (2) y las probabilidades de los controles uniformes. Si ocurre $\mathcal E$ elegimos entonces las $k$ curvas. Por [185, (2)] y la comparación de sus máximos de visitas con el paisaje, se pueden tomar cadenas de visitas que convergen uniformemente en la representación de [185] a esas curvas, con peso total al menos
$$
      k n A+\beta w\sum_i(y_i'-x_i')
                          + S\left(\sum_i \mathcal L(x_i',0;y_i',1)-a-o(1)\right),
$$
para los $x_i',y_i'$ de las curvas. Estas cadenas están en las mismas filas y tienen las mismas abscisas de interpolación $r/n$ en los cortes. Por [184, §4] cada marca seleccionada se sitúa en posición reescalada a distancia $o(1)$ de la de su corte final de fila. Como las curvas tienen separación mínima estrictamente positiva, las cadenas son disjuntas en marcas para $n$ suficientemente grande.

En el acierto de la primera línea de (3) se obtiene (4) por (2), tomando $u_i=\lfloor w x_i'\rfloor$, $v_i=\lceil w y_i'\rceil$. El cambio de centro es a lo sumo $2k\beta=o(S)$. Las desigualdades estrictas necesarias para absorber los $o(1)$ se garantizan aumentando $C_{P,k}$, pues $e$ se fijó antes de pasar al límite. El evento de la izquierda de (5) salvo el fallo de (3) implica así $\mathcal B_n$ eventualmente a lo largo de la extracción. Esto da (5). No necesitamos seleccionar las curvas mediblemente en esta implicación.

### 4. Ampliaciones independientes y repulsión

En $\mathcal B_n$ elegimos un testigo de (4) usando sólo los relojes de las filas $1,\ldots,n$, por ejemplo el primero en un orden sobre las listas de enteros e índices de marcas de la ventana finita. En particular, no se usa para la selección el paisaje del acoplamiento. Condicionalmente a todos los relojes de la banda central las dos bandas adicionales conservan su ley producto.

En la banda anterior requerimos duraciones $b\ell+u_i$ desde $-b\ell$ y en la posterior $b\ell-v_i$ hasta $(n+b)\ell$. Prolongamos como en [193, (2) y §3]. En cada banda se usan $k$ longitudes RSK de prefijos o sufijos fijados por la central, con duraciones en $[b\ell/2,2b\ell]$ para $n$ grande. Con probabilidad condicional al menos $1/2$ se consigue en las dos bandas juntas el peso total
$$
                \ge 2kb A+\beta\sum_i(u_i-v_i)-C_k\rho S .         \tag{6}
$$
En detalle, en [113, (1)] se toma un parámetro de cola suficientemente grande según $k$ y se hace unión sobre esas $2k$ consultas. Las cotas en torno a la tangente de [193, §3] se aplican con el tamaño de banda actual. Sus dos errores son
$$
        C_k \sqrt\ell\, b^{1/3}\le C_k h^{1/3} S,\qquad
        C_k\frac{(ew+1)^2}{b\ell^{3/2}}
                         \le C'_k \frac{e^2}{h} S.
$$
Ambos son $O_k(\rho S)$, puesto que $b\ge nh/2$ y $e^2/h=\rho$. No se usa una constante uniforme de [193, (3)] para razones de tamaños que varían con $e$. Se usan sus cotas anteriores a la comparación de escalas.

Las cadenas se emparejan por las etiquetas de sus respectivos tiempos en cada ampliación, ordenando esas etiquetas por separado a cada lado. Por la disjunción de las filas basta la admisibilidad temporal al concatenar. No hay coincidencias entre marcas de filas distintas, y no se exigen visitas a todas las filas. La suma de (4) y (6) da, por Greene para la caja ampliada, con sus longitudes $\lambda_i^+$,
$$
       \sum_{i=1}^k\lambda_i^+
            \ge kL_0+2kb A-(a+C'_{P,k}\rho)S.                     \tag{7}
$$
En particular la probabilidad de (7) es $\ge\Pr(\mathcal B_n)/2$.

Por (2) y (3), $\lambda_1^+=L_+\le L_0+2b A+C_P'\rho S$ salvo fallo $O_P(e^P)+o(1)$ en probabilidad, a $e$ fijo. Es una cota incondicional. Se paga su fallo por separado, sin exigirla condicionalmente a (4). En el resto, (7) implica
$$
            \lambda_1^+-\lambda_k^+
              \le \sum_{i=1}^k(\lambda_1^+-\lambda_i^+)
                                         \le (a+C''_{P,k}\rho)S .
$$
Aplicamos [192, (1)] en la caja ampliada de puntas deterministas. Su escala es $\sqrt\ell(n+2b)^{1/3}\asymp S$ con constantes absolutas. Por tanto
$$
     \tfrac12\Pr(\mathcal B_n)
         \le C_{P,k}(a+\rho+k/S)^{k^2-1}+C_P e^P+o(1).
$$
Pasando al límite en (5) y absorbiendo $e^P$ en $\rho^{k^2-1}$ se obtiene (1).

La comparación de posiciones de las marcas de §3 exige disjunción estricta en el intervalo cerrado. La extensión hacia bandas adicionales en §4 es una operación sobre cadenas de Poisson. No se ha supuesto una propiedad de extensión de geodésicas del paisaje a puntas prefijadas.

---

<a id="capitulo-195"></a>

## [195] Confluencia hasta un tiempo fijo

Deducimos de [191] y [194] controles de momentos para el número de posiciones de las geodésicas en una sección. Para dos puntos de partida y un destino común deterministas se acota por ambos lados la probabilidad de no haberse unido todavía. No se presupone una ley de confluencia.

### 1. Número de pasos disjuntos

Consideremos dos tiempos deterministas a distancia uno y dos intervalos deterministas de longitud uno, uno en cada tiempo. Sea $N$ el supremo del número de geodésicas entre esos intervalos, de puntas arbitrarias, disjuntas dos a dos incluso en las puntas. Para todo $p\ge1$ hay $C_p$ uniforme en los intervalos y tiempos tal que
$$
                              \mathbb E N^p\le C_p .              \tag{1}
$$
En efecto sea $m$ grande y dividamos cada intervalo en $l=\lfloor m^{1/3}\rfloor$ partes iguales. Si $N\ge m$, en alguno de los $l^2$ pares de partes hay al menos $k$ geodésicas disjuntas, con $k$ fijado de antemano y $m$ suficientemente grande según $k$. Los extremos comunes de las partes pueden asignarse a una sola de ellas. Por [194, (1)] con $a=0$, radio $1/l$ y unión,
$$
                   \Pr\{N\ge m\}
                     \le C_k l^2\big(\log(2l)/l\big)^{(k^2-1)/2}.
$$
Eligiendo $k$ grande según $p$ obtenemos (1). La medibilidad se entiende como en [194, §1]. Por el mismo argumento, si se permite déficit $\le m^{-1/6}$ a cada curva, la probabilidad de encontrar $m$ disjuntas en la caja es $O_A(m^{-A})$ para todo $A>0$, pues el déficit de las $k$ elegidas es $\le k m^{-1/6}$.

### 2. Un destino común

Sean tiempos deterministas $s<t$, $H=t-s$ y destino $(y,t)$ fijo. Para entradas deterministas $x_0<\cdots<x_m$ a tiempo $s$ denotemos por $\Gamma_i$ sus geodésicas a ese destino. Usamos el evento de unicidad para esas parejas de [183, §3].

Si dos de estas geodésicas se encuentran, coinciden hasta el final. En efecto las partes hasta y desde ese punto son óptimas entre sus propias puntas por la definición de acción. Intercambiando los dos sufijos se obtendrían dos geodésicas con las mismas puntas que las originales. La unicidad de las originales da la coincidencia. En particular las posiciones están ordenadas en todo tiempo por continuidad. Se usa aquí la aditividad de la acción de [188, §2].

Para $0<h\le H$ sea $D_h$ el número de posiciones distintas de esas curvas en $s+h$. Si $x_m-x_0\le h^{2/3}$,
$$
           \mathbb E D_h^p\le C_p,\qquad
           \mathbb E\left(\Gamma_m(s+h)-\Gamma_0(s+h)\right)^p
                                          \le C_p h^{2p/3}
                                          \qquad(p\ge1).          \tag{2}
$$
Por [166, (1) y §4] se puede tomar $s=0$, $h=1$, $x_0=y=0$, restando la recta entre esos dos puntos y usando las unidades correspondientes a $h$. El horizonte en estas coordenadas es $H/h\ge1$. La cota [191, (1)] da simultáneamente
$$
                        \max_i|\Gamma_i(1)|\le C U .
$$
Esto prueba la cota de la diferencia. Escogemos una geodésica por posición distinta en tiempo uno. Sus porciones en $[0,1]$ son disjuntas por la propiedad de coincidencia anterior. Denotando por $N_j$ el número máximo de (1) desde $[0,1]$ a $[j,j+1]$, se tiene
$$
                D_1\le\sum_{j\in\mathbb Z}
                                  {\bf1}_{\{|j|\le1+C U\}}N_j .
$$

La desigualdad triangular en $L^p$, Cauchy y (1) con $2p$ dan una suma finita por la cola de $U$. Esto prueba (2) sin exigir independencia entre $N_j$ y esa cola. Por monotonía el mismo control vale para cualquier lista determinista numerable en dicho intervalo.

### 3. Probabilidad de no coincidencia

Para dos puntos de partida $x,x+d$ con $d>0$ y el mismo destino, con datos deterministas, sea
$$
              V_h=\Gamma_{x+d}(s+h)-\Gamma_x(s+h)\ge0 .
$$
Para $0<h\le H$,
$$
            \Pr\{V_h>0\}\le C\min\{1,d/h^{2/3}\}.
                                                                    \tag{3}
$$
Para $0<h\le H/2$ hay además una constante absoluta $c>0$ tal que
$$
            \Pr\{V_h>0\}\ge c\min\{1,d/h^{2/3}\}.                  \tag{4}
$$

Suponemos primero $d\le h^{2/3}$. Se toma la lista $x_i=x+i d$, $0\le i\le m=\lfloor h^{2/3}/d\rfloor$. Todos los incrementos entre posiciones sucesivas de las geodésicas tienen la ley de $V_h$, incluso como procesos en el tiempo de observación. En efecto se puede desplazar el origen espacial en el tiempo inicial en un múltiplo de $d$ dejando fijo el destino por una transformación de [166, (1)] con escala uno. La corrección a las posiciones de las geodésicas es la misma función afín en los dos miembros del incremento porque el déficit es invariante bajo ese cambio de escala uno.

La suma de los indicadores de incremento no nulo es $D_h-1$. Por (2),
$$
           m\,\Pr\{V_h>0\}\le C,\qquad
           m\,\mathbb E V_h^p\le C_p h^{2p/3},\quad p\ge1,        \tag{5}
$$
usando para la segunda cota que una suma de potencias de incrementos no negativos es a lo sumo la potencia de la suma. Así se obtiene (3) y
$$
                         \mathbb E V_h^2\le C d h^{2/3}\qquad(d\le h^{2/3}).           \tag{6}
$$

Por la invariancia ante un desplazamiento afín de tamaño $d$ en el inicio y cero al final, y la integrabilidad de [183, (4)],
$$
                          \mathbb E V_h=d(1-h/H).                 \tag{7}
$$
En particular para $h\le H/2$ el lado derecho es $\ge d/2$. Por Cauchy y (6) resulta (4). Para $d>h^{2/3}$ se reduce a separación $h^{2/3}$ por orden con un punto intermedio determinista. La cota superior es entonces inmediata.

Estas estimaciones se aplican también con origen común y posiciones de destino distintas a tiempo $t$, midiendo hacia atrás desde ese tiempo. En efecto se intercambian prefijos en lugar de sufijos. Se usa la versión hacia atrás de [191] en (2), contando con (1) entre los tiempos $t-h,t$, y para (3)–(7) se usa el cambio afín que deja fijo el origen y desplaza el destino. Las constantes son uniformes en las parejas deterministas. No se afirma lo mismo al elegir los puntos de partida tras observar las geodésicas.

---

<a id="capitulo-196"></a>

## [196] Separación máxima de geodésicas

Para geodésicas con un destino común, la cola de la separación en el trayecto completo tiene orden $d/r$, con $d$ la separación inicial y $r$ el umbral. La prueba de la cota superior cuenta intervalos disjuntos en una misma realización, lo que también sirve para estudiar la variación de las trayectorias como función del origen.

### 1. Enunciado

Con la notación de [195], para $x,d,y,s,t$ deterministas, $H=t-s>0$, $d>0$, sea
$$
            S_d(x)=\sup_{s\le v\le t}
                           |\Gamma_{x+d}(v)-\Gamma_x(v)|.
$$
Existen $c,C,c_0>0$ absolutos tales que para $0<r\le c_0 H^{2/3}$,
$$
        c\min(1,d/r)\le \Pr\{S_d(x)>r\}\le C\min(1,d/r).          \tag{1}
$$
La cota superior vale para todo $r>0$ y, si $r\ge 8d$,
$$
        \Pr\{S_d(x)>r\}\le C(d/r)\exp(-c r^{3/2}/H).              \tag{2}
$$
Los mismos resultados valen con origen común y variando el destino. Las estimaciones son uniformes en los parámetros deterministas. Para $d\le H^{2/3}$ implican
$$
 \begin{split}
      \mathbb E S_d(x)&\asymp d(1+\log(H^{2/3}/d)),\\
      \mathbb E S_d(x)^p&\asymp_p d H^{2(p-1)/3}\qquad(p>1).
 \end{split}                                                      \tag{3}
$$

### 2. Conteo sobre una misma ventana

En un intervalo determinista $I$ de longitud $r/4$ tomemos un conjunto numerable determinista de entradas, añadiendo las dos puntas de $I$. Para todas ellas trabajamos en el evento de unicidad y orden de [195, §2]. Sea $N_r(I)$ el supremo del número de subintervalos con interiores disjuntos, extremos en esa lista, cuyas geodésicas extremas llegan a separarse más de $r$ en algún instante. Para cada $p\ge1$ se cumple
$$
                \|N_r(I)\|_p\le C_p\exp(-c_p r^{3/2}/H).         \tag{4}
$$

Sea $D_h$ el número de posiciones distintas en $s+h$ para la lista de $I$, $0<h\le H$. Por [195, (2)] y subdivisión de $I$ en tramos de longitud $\le h^{2/3}$,
$$
                      \|D_h\|_{2p}\le C_p(1+r/h^{2/3}).
$$
Para toda familia como en la definición de $N_r(I)$, los subintervalos que tienen separación $>r$ en **algún** momento de $[s+h,t]$ son a lo sumo $D_h-1$. En efecto sus dos geodésicas deben ser distintas en $s+h$ por la coincidencia tras cualquier encuentro de [195, §2]. La lista de posiciones es no decreciente y cada tal par consume un incremento estricto distinto.

Sea $h_0=\min(H,r^{3/2})$. Los sucesos a partir de $s+h_0$ cuestan a lo sumo $D_{h_0}-1$ en este conteo, de norma $L^p$ acotada para $h_0=r^{3/2}$ y nulos para $h_0=H$. Para los anteriores se usan intervalos $[s+h_j,s+2h_j]$ con $h_j=2^{-j}h_0$, $j\ge1$. Para que haya una separación $>r$ en uno de ellos es necesario que las geodésicas de las dos puntas de $I$ alcancen esa separación en él, por orden. Llamemos $E_j$ a este último evento.

Las rectas desde las dos puntas al destino distan a lo sumo $r/4$ en todo el intervalo. Aplicando [191, (2)] a escala $h_j$ con la pendiente de cada recta por separado, y déficit cero,
$$
                     \Pr(E_j)\le C\exp(-c r^{3/2}/h_j).
$$
No hay exigencia de coincidencia de los dos sucesos de módulo ni de independencia. Los subintervalos con separación en ese tramo son a lo sumo $D_{h_j}{\bf1}_{E_j}$. Por Cauchy su número tiene norma $L^p$ a lo sumo
$$
                C_p(1+r/h_j^{2/3})\exp(-c_p r^{3/2}/h_j).
$$
Como $r^{3/2}/h_j=2^j\max(1,r^{3/2}/H)$, la suma de esas cotas está acotada por el lado derecho de (4) ajustando las constantes. En el instante inicial la separación es $\le r/4$. Se obtiene (4) pues todos los conteos se hicieron simultáneamente sobre las familias de subintervalos.

### 3. Una pareja

Para $d\le r/8$ se toman $m=\lfloor r/(4d)\rfloor$ pares sucesivos con puntos $x+i d$, $0\le i\le m$, dentro de $I=[x,x+r/4]$. Por la invariancia bajo movimiento afín de las entradas de [195, §3] y linealidad de la esperanza,
$$
                m\,\Pr\{S_d(x)>r\}\le\mathbb E N_r(I).
$$
Esto prueba (2) y la cota superior de (1), usando uno como cota si $r<8d$.

Para la cota inferior tomamos primero $d\le r$. Sea $h=(A r)^{3/2}$ con $A\ge1$ fijo suficientemente grande y pidamos $h\le H/2$ eligiendo $c_0$ pequeño. Para $V_h$ de [195, §3], por (3), (6) y (7) de esa nota,
$$
      \mathbb E V_h\ge d/2,\qquad
      \mathbb E[V_h{\bf1}_{\{V_h\le r\}}]
             \le r\Pr\{V_h>0\}\le C d/A,\qquad
      \mathbb E V_h^2\le C A d r.
$$
Eligiendo $C/A\le1/4$, por Cauchy tenemos
$$
             \Pr\{S_d(x)>r\}\ge\Pr\{V_h>r\}
                                    \ge\frac{(d/4)^2}{C A d r}.
$$
Para $d>r$ basta considerar el instante inicial. Así se obtiene (1).

Para (3) se integra $p r^{p-1}\Pr\{S_d(x)>r\}$ en $r>0$. Si $d<c_0 H^{2/3}/2$, usar $[0,d]$ y $[d,c_0 H^{2/3}]$ da las dos cotas inferiores. Para las superiores se usa el mínimo de (1) hasta $8H^{2/3}$ y la cola (2) desde allí, cuyo costo es $O_p(d H^{2(p-1)/3})$, también para $p=1$. En $c_0 H^{2/3}/2\le d\le H^{2/3}$ basta añadir que $S_d(x)\ge d$. Esto da (3) con constantes según $p$.

Todos los argumentos en orientación inversa usan el final de [195, §3] y la versión hacia atrás de [191, (2)]. No requieren elegir una versión con unicidad simultánea en todas las puntas.

---

<a id="capitulo-197"></a>

## [197] Estabilidad en puntas elegidas y tasa puntual

A partir de una pareja determinista controlamos simultáneamente todas las trayectorias casi óptimas para las puntas vecinas. Como consecuencia, en la altura puntual de OSBD obtenemos una tasa de localización respecto de la geodésica entre las puntas límite.

### 1. Extremos móviles en el paisaje

Usamos $B\ge2$ fijo, $z=(x,s;y,t)\in\mathcal D_B$ determinista y la parametrización de [190, §1] en $[0,1]$. Para $\delta,\eta\ge0$ tomamos todas las puntas $z'=(x',s';y',t')$ que cumplen
$$
      |x'-x|,|y'-y|\le\delta,\qquad |s'-s|,|t'-t|\le\eta
                       \quad(\delta\le1,\ \eta\le 1/(10B)).
$$
Sea $0\le a\le1$ y $0<r\le1$. Escribimos $l(u)=\log(2/u)$ para $0<u\le1$ y usamos cero para los productos de potencias positivas de $u$ con logaritmos en $u=0$. Entonces
$$
 \begin{split}
  &\Pr\left\{
       \sup_{z'}\sup_{\gamma\in\mathcal C_{z'}(a)}
                                  \|\gamma-\Gamma_z\|_\infty>r\right\}\\
  &\qquad\le C_B\min\left\{1,
     \frac{\delta+\eta^{2/3}l(\eta)^{2/3}}r+
                    \frac{a}{r^2}l(r)^2\right\}.                 
 \end{split} \tag{1}
$$
El evento se interpreta en la completación como en [183, §3]. Para $\eta=a=0$ la dependencia en $\delta/r$ es óptima hasta constantes para $0<r\le c_0(t-s)^{2/3}$ y $r\le1$ por [196, (1)], variando solamente la primera posición.

### 2. Orden y cambio de posiciones

Sean $\gamma,\pi$ dos curvas de acción finita en los mismos tiempos, con extremos ordenados en ambos lados, $\gamma$ a la izquierda de $\pi$ en las puntas. Con mínimo y máximo punto a punto se tiene
$$
            W(\gamma\wedge\pi)+W(\gamma\vee\pi)
                                          \ge W(\gamma)+W(\pi).
                                                                    \tag{2}
$$
Dada una partición, en cada tramo en que el orden en las dos puntas del tramo se invierte estrictamente, agregamos un tiempo interior donde las curvas se encuentran. En los nuevos tramos, las sumas de los dos valores del paisaje para las dos curvas originales y para mínimo y máximo son las mismas, por el orden igual en las puntas o por igualdad en alguna punta. La suma antes del refinamiento para mínimo y máximo es mayor o igual. Se toma el ínfimo sobre las particiones comunes, que da la suma de las acciones pues dos particiones cualesquiera admiten refinamiento común. Esto prueba (2) y la finitud de las dos acciones de la izquierda.

Supongamos $\eta=0$ y $\pi=\Gamma_+$ la geodésica entre los dos extremos con desplazamientos $+\delta$. Por (2), para toda $\gamma\in\mathcal C_{z'}(a)$, la curva $\gamma\vee\Gamma_+$ tiene déficit a lo sumo $a$ entre las puntas de $\Gamma_+$. En efecto el déficit entre las otras puntas para el mínimo es no negativo. Lo mismo vale con la curva $\gamma\wedge\Gamma_-$ para la geodésica con desplazamientos $-\delta$. De aquí
$$
      \|\gamma-\Gamma_z\|_\infty
        \le\max_{\pm}\left(
               D_{z_\pm}(a)+\|\Gamma_\pm-\Gamma_z\|_\infty\right),
$$
donde $z_\pm$ denota las puntas extremas y $D$ el diámetro de [183, §1]. Se aplica [186, (5)] a las dos parejas deterministas extremas, o unicidad a nivel cero. En cada una de las diferencias de geodésicas se intercala una pareja con sólo la primera posición cambiada para usar [196, (1)] en cada sentido. Resulta (1) a $\eta=0$. El mismo argumento vale para $\delta$ acotado por cualquier constante fija ajustando el compacto de las pruebas.

### 3. Cambio de tiempos

Si $\eta>0$, restringimos todas las curvas y $\Gamma_z$ al intervalo $[s+\eta,t-\eta]$. Por [188, §2] las restricciones tienen déficit $\le a$ entre sus propias puntas. En [183, (2)] pedimos $M\le C_* l(\eta)^{2/3}$ con fallo $\le C\eta^2$. Por [183, (6)] las curvas originales tienen oscilación en distancias temporales de hasta $2\eta$ a lo sumo
$$
             b=C_B\left(\sqrt{a\eta}+
                              \eta^{2/3} l(\eta)^{2/3}\right).
$$
En efecto usamos el compacto ampliado de todas las puntas originales, que sigue separado de la diagonal.

Las posiciones extremas de todas las restricciones distan de $x,y$ a lo sumo $\delta+b$. La representación en $[0,1]$ de una curva y la de su restricción difieren en norma uniforme en $\le b$, puesto que los dos cambios afines de tiempo difieren en $\le2\eta$. Aplicamos §2 en el intervalo común tomando como pareja determinista la de posiciones $x,y$ en sus tiempos extremos, y ventana de radio $\delta+b$. Se comparan tanto las restricciones de las curvas elegidas como la de $\Gamma_z$ con esa misma geodésica. Si $r\ge4b$, basta usar el umbral $r/4$ en §2. Si $r<4b$ se paga $4b/r$ como cota de uno. Así en ambos casos la probabilidad se acota por
$$
                  C_B\left(\eta^2+(\delta+b)/r
                                         +a r^{-2}l(r)^2\right).
$$
Como $\sqrt{a\eta}/r\le (a/r^2+\eta)/2$ se obtiene (1). La prueba usa el intervalo común sólo para el orden, y la comparación final es sobre las parametrizaciones completas, incluidas las partes retiradas.

### 4. Estimación en los relojes

Sea $0\le d_0\le1/2$ y mantengamos los parámetros y las observaciones de [184, §1], para todas las cajas $z'$ anteriores en un mismo acoplamiento. Sea $Y$ el supremo de $\|f-\Gamma_z\|_\infty$ en todas las cajas, datos, perfiles y cadenas de déficit $d\le d_0$, con la representación de [185] parametrizada en $[0,1]$ y el convenio de inviabilidad de [187]. Entonces
$$
 \begin{split}
  \Pr\{Y>C E_R(d_0)+r\}\le C R^{-100}
      + C\left(\frac{\delta+\eta^{2/3}l(\eta)^{2/3}}{r}
                       +(d_0+R^{-4})r^{-2}l(r)^2\right).         
 \end{split} \tag{3}
$$
Se permite probabilidad exterior. Las constantes dependen de $B,B_0,\nu$ y $E_R$ es la función de [185, §1].

La aplicación directa de [185, (1)] y (1) de esta nota daría $R^{-3}$ en lugar de $R^{-4}$ en el último paréntesis. Para mejorarla trabajamos con dos cortes por vez como en [187, §2], aplicando el orden a las curvas de cada pareja. Damos los detalles porque el control simultáneo de los cortes no se deduce de una cota para un par de puntas deterministas de referencia sin esta adaptación.

**Malla común.** Usamos el evento de [185] para $D=2$ en el compacto ampliado, el de §3 si $\eta>0$, y pongamos
$$
           a_*=d_0+C_0R^{-4},\qquad
           b_*=C_B\big(\sqrt{a_*\eta}+\eta^{2/3}l(\eta)^{2/3}\big)
$$
con $b_*=0$ para $\eta=0$. En el intervalo $[S,T]=[s+\eta,t-\eta]$ tomamos la partición diádica relativa más fina de paso $\ge5/R$, con paso por tanto $<10/R$. Para cada nodo interior $u$ asociamos el corte de la cadena con tiempo de interpolación $p_j$ de [185, §1] más cercano a $u$, con desempate fijo. 

Escribimos $X(u)$ para la posición $e_j$ de ese corte. Como $u-s',t'-u\ge5/R$, el corte pertenece al sufijo visitado y el nivel está estrictamente entre los del primer y el último corte, por [184, §1]. Tenemos $|p_j-u|+|j/K-u|\le C_B/K$.

**Una pareja de nodos.** Para cualesquiera dos nodos de esa malla, se retienen los que son interiores y se agregan las dos puntas originales de $z'$. Por la prueba de [187, §2] existe una curva $\gamma$ entre las puntas de $z'$ con déficit a lo sumo $a_*$ y que en los nodos retenidos vale $X(u)$. En efecto se separa la cadena en a lo sumo tres tramos entre los cortes elegidos y las puntas de su sufijo. Las separaciones de tiempos de las consultas de [87] son $\ge4/R$ y se admiten los ajustes en los nodos y los de los extremos originales por [184, §2]. Se toma $C_0$ suficientemente grande y $K$ grande para $a_*\le1$. Si no se retuvo ningún nodo basta una geodésica.

La restricción de esa curva al intervalo común tiene déficit $\le a_*$ y sus posiciones extremas distan de $x,y$ a lo sumo $\delta+b_*$, por §3. Sea $\Gamma_+$ la geodésica en $[S,T]$ con posiciones extremas $x+\delta+b_*$, $y+\delta+b_*$, y $\Gamma_-$ la correspondiente a la resta. Todas esas puntas de referencia son deterministas.

En los nodos interiores definimos
$$
       F_+(u)=(X(u)-\Gamma_+(u))_+,\qquad
       F_-(u)=(\Gamma_-(u)-X(u))_+ ,
$$
y en los extremos $S,T$ fijamos ambos en cero. Para la pareja de nodos tomada, $F_+$ coincide en esos dos nodos con la diferencia entre el máximo de la restricción y $\Gamma_+$, y la propia $\Gamma_+$. Esto vale aun en los extremos por el encierro de posiciones. Por (2) ese máximo tiene déficit $\le a_*$ entre las puntas de $\Gamma_+$. Lo mismo vale para el mínimo y $\Gamma_-$, con la diferencia en orden contrario.

Por tanto los incrementos de $F_\pm$ están acotados en módulo por los diámetros de incrementos de [186, §2] con déficit $a_*$ en las respectivas puntas de referencia. Telescopando y sumando por [186, §3] como en [187, §2], obtenemos simultáneamente sobre todas las cadenas
$$
                        \max_{u,\pm}F_\pm(u)\le r/8
$$
salvo fallo adicional $\le C_B a_* r^{-2} l(r)^2$.

**De los nodos a las curvas.** La restricción de $\Gamma_z$ al intervalo común tiene sus extremos en la misma ventana de radio $\delta+b_*$ y es geodésica. Por §2, aplicando (1) a tiempo fijo con $a=0$ desde el par central de extremos $(x,S;y,T)$ y usando la desigualdad triangular, las dos geodésicas $\Gamma_\pm$ distan de ella en norma uniforme a lo sumo $r/8$ salvo fallo $\le C_B(\delta+b_*)/r$. La ventana está acotada por una constante según $B$. Queda $|X(u)-\Gamma_z(u)|\le r/4$ en todos los nodos interiores.

Usamos ahora [185, (1)] para cada cadena completa sólo para controlar su módulo. En el intervalo original $[s',t']$, a distancias temporales $\le 12/R$, la oscilación de $f$ es $\le C E_R(d_0)$ por [183, (6)] con déficit $\le d_0+C R^{-3}$ y el evento de [184, §2]. El mismo módulo vale para $\Gamma_z$. Como $f(p_j)$ y $X(u)$ difieren a lo sumo en $R^{-40}$, y todo punto del intervalo común tiene un nodo interior a distancia $\le10/R$, se concluye allí
$$
                       |f(v)-\Gamma_z(v)|\le C E_R(d_0)+r/4 .
$$

A distancias de hasta $2\eta$ el mismo uso de [185, (1)] y el control de §3 dan para ambas representaciones oscilación $\le C E_R(d_0)+C b_*$. Se ha absorbido el término adicional $O(R^{-3/2}\sqrt\eta)$ en $C E_R(d_0)$. Al cambiar de los tiempos del intervalo común a los de la parametrización completa de cada curva se paga a lo sumo esta cota por curva. Si $C b_*>r/4$ para la constante de esa cota, se usa $4C b_*/r$ como cota de uno. Con las mismas absorciones de §3 y sumando los fallos se obtiene (3).

### 5. Caja de $k$ columnas a tiempo físico fijado

En la aplicación puntual de [187, §3], $K=k$ y con $\tau=w$ usamos $z_k=(0,0;1/(2k^{2/3}),1-1/k)$. En (3) podemos tomar $z=(0,0;0,1)$ y $\delta=k^{-2/3}$, $\eta=1/k$. Se tiene
$$
                \delta+\eta^{2/3}l(\eta)^{2/3}=o(R^{-40})
$$
por la elección de $R$. Con $d_0\le R^{-4}$ y $r=R^{-2/3}\log^{2/3}(2+R)$, bajo los mismos parámetros que en [187], simultáneamente en los perfiles, redondeos y trayectorias admitidas,
$$
         \|f-\Gamma_{(0,0;0,1)}\|_\infty
                          \le C R^{-2/3}\log^{2/3}(2+R)            \tag{4}
$$
salvo probabilidad $O(R^{-8/3}\log^{2/3}(2+R))$.

En el mismo acoplamiento, salvo fallo adicional $O(R^{-100})$, por [87, (1), (8)] y [57, (2)] se tiene
$$
          \left|\frac{h_G(T,k)-k g(\ell)}{s_K}
                           -\mathcal L(0,0;0,1)\right|\le C R^{-4}.
$$
Se elige $\sigma=s_K$ y se usa que $c_\ell/s_K=O(K^{-1/3})$ al corregir el centro. Así la tasa de (4) vale conjuntamente con una tasa para la altura, con las **puntas límite** en las dos observaciones. Ambas son de potencia para $k=T^{a+o(1)}$, $0<a<1$ fijo. Las geodésicas de referencia son aleatorias, determinadas por el paisaje común, y las puntas de referencia son deterministas.

---

<a id="capitulo-198"></a>

## [198] Repulsión condicional en puentes de muchas líneas

Damos una cota para la probabilidad de una brecha pequeña en el centro de un paquete de puentes poissonianos condicionados al orden y a un piso. Permitimos un número de líneas creciente con el parámetro de precisión. Así se puede incluir la tercera línea en la muestra condicional cuando no sirve de piso lejano para las primeras dos.

### 1. Parámetros

Sean $P,A\ge1$ constantes fijas y $L$ suficientemente grande según ambas. Tomamos $2\le j\le L^3$, $\log U\ge L^{12}$ y dos vectores de enteros estrictamente decrecientes $x,y$ de longitud $j$. Para algún $\mu\in[1/2,2]$ suponemos
$$
 \begin{split}
  x_1-x_j,\ y_1-y_j,\ \max_i|y_i-x_i-2\mu U|
                                    &\le L^A\sqrt U,\\
   \min_{i<j}\min(x_i-x_{i+1},y_i-y_{i+1})
                                    &\ge \exp(-P L)\sqrt U.
 \end{split}                                                      \tag{1}
$$
Sean $Z_i$ puentes independientes de Poisson de $x_i$ a $y_i$ en tiempo $2U$. Cada uno da $y_i-x_i$ saltos unitarios positivos, de tiempos uniformes independientes. Se condicionan conjuntamente a orden estricto en todo el intervalo y a que $Z_j$ quede estrictamente encima de un piso determinista $f$ que en $[0,2U]$ cumple
$$
             f(v)\le x_j+(y_j-x_j)v/(2U)-L^6\sqrt U .
$$
Se entiende que es medible la condición, como para una trayectoria de saltos con límites laterales, y se admite la ausencia de piso. Denotamos la ley condicionada por $\mathbb P^*$. Para todo $1\le i<j$ y $l\ge1$ se tiene
$$
      \mathbb P^*\{Z_i(U)-Z_{i+1}(U)\le l\}
                     \le L^{C_A}(l/\sqrt U)^3+\exp(-L^9).         \tag{2}
$$
La aceptación antes de condicionar tiene probabilidad al menos $\exp(-L^8)$. La potencia de $L$ en (2) puede tomarse independiente de $P$.

### 2. Un cociente de determinantes

Para extremos enteros $p,q$ estrictamente decrecientes de longitud $j$, en un intervalo de longitud $T=U$ o $2U$, la probabilidad de orden estricto sin piso es
$$
      R(p,q)=
       \frac{\det[1/(q_b-p_a)!]_{a,b\le j}}
                           {\prod_{a\le j}1/(q_a-p_a)!}.          \tag{3}
$$
Suponemos $q_a\ge p_a$ e interpretamos los factoriales inversos de enteros negativos como cero. Basta aplicar el desarrollo por permutaciones a las probabilidades de transición sin condicionar los extremos. Las trayectorias que se encuentran se cancelan al intercambiar las colas de las dos primeras que se encuentran, con desempate fijo. Los saltos son unitarios y los tiempos distintos casi seguramente, así que sólo puede quedar la asignación ordenada. Las exponenciales y las potencias de $T$ se cancelan al dividir, lo que da (3).

Para $\alpha,\beta$ reales estrictamente decrecientes escribimos
$$
    D(\alpha,\beta)=\det[\exp(\alpha_a\beta_b)]_{a,b\le j},
       \qquad R_0(\alpha,\beta)
                      =e^{-\sum_a\alpha_a\beta_a}D(\alpha,\beta).
$$
En (3) fijamos $z$ real y ponemos
$$
              \alpha_a=(p_a-z)/\sqrt{\mu T},\qquad
              \beta_a=(q_a-z-\mu T)/\sqrt{\mu T}.
$$
Si sus módulos son $\le L^B$ para algún $B$ fijo, entonces para $L$ grande según $B$
$$
                  |R(p,q)-R_0(\alpha,\beta)|
                                           \le\exp(-L^{11}).     \tag{4}
$$
En efecto, para $v=q_b-p_a$ se tiene por Stirling
$$
    \log(1/v!)=c(\mu T)-(v-\mu T)\log(\mu T)
                    -\tfrac12(\beta_b-\alpha_a)^2
                                +O((1+L^{3B})/\sqrt U).
$$

Al tomar el cociente de cada producto con el diagonal, los dos primeros términos se cancelan y el exponente resultante sin el error es $\sum_a\alpha_a(\beta_{\pi(a)}-\beta_a)\le0$ por reordenación. Al sumar el error absoluto cuesta a lo sumo $C j! j (1+L^{3B})/\sqrt U$, lo que prueba (4). Aquí la hipótesis de escala permite trabajar con errores absolutos incluso antes de estimar la aceptación.

### 3. Integración positiva

Denotemos $\Delta(\alpha)=\prod_{a<b}(\alpha_a-\alpha_b)$. El cociente $D(\alpha,\beta)/\Delta(\alpha)$ es una integral positiva de funciones
$$
                           \exp\{\textstyle\sum_a\alpha_a w_a\},
                          \qquad \beta_j\le w_a\le\beta_1,
$$
con medida independiente de $\alpha$. Para verlo se extrae $\exp(\alpha_j\beta_b)$ de cada columna y se resta de cada columna anterior a la última la siguiente original. Al desarrollar por la última fila de ceros y un uno se obtiene
$$
 \frac{D(\alpha,\beta)}{\Delta(\alpha)}
    =\int_{\beta_1>v_1>\beta_2>\cdots>v_{j-1}>\beta_j}
            \exp\!\left(\alpha_j\left(\sum_b\beta_b-\sum_i v_i\right)\right)
        \frac{D(\alpha_{<j},v)}{\Delta(\alpha_{<j})}\,dv.           \tag{5}
$$
Se usó la integral de la derivada en cada columna, que aporta los factores $\alpha_a-\alpha_j$. La diferencia de sumas está entre $\beta_j$ y $\beta_1$. La fórmula se itera hasta una variable, cuando el cociente vale $\exp(\alpha_1\beta_1)$.

De aquí salen las dos cotas necesarias. Primero, si todos los módulos son $\le L^B$, y las brechas consecutivas en ambos vectores son $\ge \delta=\exp(-(P+1)L)$, entonces
$$
                          R_0(\alpha,\beta)\ge\exp(-L^{15/2}).     \tag{6}
$$

Para esta cota, en cada fila de integración de (5) se toma cada variable inmediatamente por debajo de la que ocupa su misma posición en la fila anterior, en un intervalo de longitud $\delta/(4j)$ desde esa variable hacia abajo. El intercalado se conserva porque el desplazamiento acumulado es a lo sumo $\delta/4$. Cada peso $w_a$ se aparta de $\beta_a$ en a lo sumo $Cj\delta$, así que el coste en el exponente después de dividir por $\exp(\sum\alpha_a\beta_a)$ es $\le C j^2 L^B\delta\le1$. El volumen es $(\delta/(4j))^{j(j-1)/2}$ y $\Delta(\alpha)\ge\delta^{j(j-1)/2}$. Esto prueba (6) para $j\le L^3$.

Segundo, si $\alpha'$ se obtiene sumando $b>0$ a las primeras $i$ entradas de $\alpha$ y dejando iguales las demás, la parte exponencial del cociente de las integrales se controla por (5). Se tiene
$$
   R_0(\alpha,\beta)
       \le \exp(2j b L^B)
              \frac{\alpha_i-\alpha_{i+1}}
                   {\alpha_i-\alpha_{i+1}+b}
                    R_0(\alpha',\beta)
                    \qquad(\|\beta\|_\infty\le L^B).             \tag{7}
$$
En efecto, las demás brechas del producto de Vandermonde no disminuyen, y tanto la integral como la normalización varían por factores entre $\exp(-j b L^B)$ y $\exp(j b L^B)$. Por simetría de $D$ y $R_0$ se admite el mismo cambio en el segundo argumento.

### 4. Orden y piso

Aplicamos (4) y (6) al intervalo completo con $z=x_1$, $T=2U$ y $B=A+2$. Por (1) se satisfacen las hipótesis. La probabilidad de orden es al menos $\tfrac12\exp(-L^{15/2})$.

Para un puente libre de $N$ saltos en un intervalo parametrizado por $[0,1]$, si $C(v)$ cuenta los saltos hasta $v$, entonces
$$
      \Pr\{\sup_{v\in[0,1]}|C(v)-Nv|\ge b\}
                             \le 4\exp(-c b^2/N)                 \tag{8}
$$
para $N\ge1$, $b>0$. En $[0,1/2]$ el proceso $(C(v)-Nv)/(1-v)$ es martingala, pues los tiempos restantes son condicionalmente uniformes en el intervalo restante. Las exponenciales de ambos signos multiplicados por $\theta>0$ son submartingalas positivas. Por la desigualdad maximal en una malla y la generatriz binomial en $1/2$, el costo de superar $b$ en módulo para la martingala es $\le2\exp(-\theta b+N\theta^2/2)$. Se optimiza y se pasa a mallas densas. Se trata la otra mitad por inversión, con límites laterales. Esto da (8).

Así, antes de condicionar, cruzar o tocar el piso con la última línea cuesta probabilidad $\le4\exp(-c L^{12})$ pues $y_j-x_j\asymp U$. Si $P_o$ denota la probabilidad de orden, la de orden y piso es $\ge P_o/2\ge\exp(-L^8)$.

### 5. Desplazar el bloque superior

Sea $B=A+10$ y $b_*=\lfloor\sqrt U\,L^{-B-6}\rfloor$. Sin orden ni piso, el vector central $v$ tiene masa $p(v)$ de binomiales independientes con tamaños $y_a-x_a$, parámetro $1/2$ y orígenes $x_a$. Restringimos al evento
$$
                       |v_a-(x_a+y_a)/2|\le L^6\sqrt U
                                       \quad(1\le a\le j),
$$
con pérdida de probabilidad $\le Cj\exp(-c L^{12})$ en esa ley libre. Para $v$ en dicha ventana y estricto, $p(v)R(x,v)R(v,y)$ es la masa con orden impuesto y sin normalizar, sin piso.

Si $l>b_*$ basta uno como cota en (2) aumentando la potencia. En caso contrario para cada vector de la ventana con $0<v_i-v_{i+1}\le l$, y cada entero $b_*\le b\le2b_*$, sumamos $b$ a las primeras $i$ entradas de $v$ y obtenemos $v'$. Este vector sigue siendo estricto y admisible para las dos mitades por (1). Tenemos $p(v)\le C p(v')$. En efecto, la razón de masas binomiales en un paso centrado en la ventana ampliada en $2b_*$ tiene logaritmo de módulo $O(L^6/\sqrt U)$ por el cociente de términos consecutivos. Se multiplican a lo sumo $2j b_*$ cocientes.

En las dos mitades usamos (4) con $B$ como aquí y orígenes espaciales $x_1,x_1+\mu U$, respectivamente. Todos los vectores reescalados tienen entradas de módulo $\le L^B$. Por (7) con desplazamiento $b/\sqrt{\mu U}$ en el argumento central de cada mitad,
$$
            R(x,v) R(v,y)\le C(l/b_*)^2 R(x,v')R(v',y)
                                                 +C\exp(-L^{11}).
$$
En efecto el costo exponencial de (7) es acotado y los cocientes de orden exactos son a lo sumo uno, lo que absorbe los errores absolutos de (4).

Se multiplica por $p(v)$, se promedia en $b$ y se suma en los vectores considerados. Un mismo $v'$ aparece a lo sumo $\lfloor l\rfloor$ veces porque $b=v'_i-v'_{i+1}-(v_i-v_{i+1})$ y el vector original queda determinado con $b$. Al sumar los errores absolutos se usa $\sum_v p(v)\le1$. Así el numerador, descartando el piso e incluyendo el fallo de ventana, es a lo sumo
$$
             C (l/b_*)^3 P_o+C\exp(-L^{11})+Cj\exp(-c L^{12}).
$$
Dividimos por la aceptación de §4. Se obtiene (2) porque $b_*\ge\sqrt U\,L^{-B-6}/2$. La división por una probabilidad pequeña afecta sólo a los errores absolutos. El factor cúbico se compara con el mismo $P_o$ que se usó en el denominador.

Todas las cotas son condicionales a los extremos y al piso de la hipótesis, sin imponer al interior que se cumpla una regularidad adicional. La escala inferior para $U$ permite, por ejemplo, fijar $L$ y llevar $U$ a infinito antes de hacer crecer $L$.

---

<a id="capitulo-199"></a>

## [199] Paquetes seleccionados en las primeras líneas de RSK

Para aplicar [198] a las primeras líneas de un proceso de forma RSK hay que elegir cuántas líneas se remuestrean, asegurar la distancia al piso y desacoplar las pruebas en tiempos exteriores. El evento de regularidad será simultáneo. Se elimina antes de calcular las probabilidades condicionales.

### 1. Parámetros y pruebas

Sea $A\ge2$ fijo. Tomamos $n$ filas de Poisson de tasa uno desde un tiempo inicial cero, con la palabra ordenada por tiempo. Escribimos
$$
 \begin{split}
      &2\le\lambda\le n^A,\quad S=\sqrt\lambda\, n^{1/3},
        \quad W=S^2,\quad \mu=1+\lambda^{-1/2},\\
      &Z_i(v)=\lambda_i(v)+n-i,\qquad G_i(v)=Z_i(v)-Z_{i+1}(v).
 \end{split}
$$
Aquí $\lambda_i(v)$ es la longitud RSK de la fila $i$ del prefijo hasta $v$, sin relación con el uso escalar de $\lambda$. Sea $L\to\infty$ con $\log n\ge L^{14}$. Fijemos $P\ge2$. Trabajaremos en
$$
                 I=[n\lambda-L^A W,n\lambda+L^A W].
$$
Proponemos una lista determinista de a lo sumo $\exp(P L)$ ventanas de centro $v\in I$ y semilongitud
$$
                  U=\rho^2 W/L^{2C_0},\qquad
                        \exp(-P L)\le \rho\le1,                   \tag{1}
$$
con $C_0$ suficientemente grande según $A,P$, fijado en §4.

Hay un evento $\mathcal R$ con $\Pr(\mathcal R^c)\le C_{A,P}\exp(-P L)$ y hay $C_1,C_2$ fijos según $A,P$ tales que se cumplen estas dos propiedades.

* Para todo $1\le i\le J=\lfloor L^3\rfloor$, $v,v'\in I+[-W,W]$, $0\le v'-v\le W$, en $\mathcal R$ se tiene
$$
        |Z_i(v')-Z_i(v)-\mu(v'-v)|
                        \le L^{C_1}(\sqrt{v'-v}+S\exp(-2P L)).     \tag{2}
$$
Se incluyen las dos versiones laterales.
* Sea una sublista fija de ventanas de interiores disjuntos. En cada una se pide $G_{i_v}(v)\le l_v$ para un índice $1\le i_v\le J/2$ y umbral $l_v\ge1$ deterministas. Si $\mathcal F$ es cualquier evento medible respecto del proceso de forma fuera de los interiores de las ventanas de la sublista, entonces
$$
 \Pr\left(\mathcal F\cap\mathcal R\cap
                \bigcap_v\{G_{i_v}(v)\le l_v\}\right)
   \le \Pr(\mathcal F)
             \prod_v\min\left\{1,L^{C_2}
                    \left((l_v/\sqrt{U_v})^3+\exp(-L^9)\right)\right\}.
                                                                    \tag{3}
$$
Se considera una sola prueba por ventana en el producto. Las sublistas y los datos de las pruebas se fijan sin observar los relojes. El acierto $\mathcal R$ sirve para todas ellas. Si se suma sobre muchos ensayos se puede pagar una sola vez el error en $\mathcal R$.

En la prueba se admite en [198] también un techo separado de la cuerda superior por $L^6\sqrt U$. En efecto su cruce o contacto se estima por la misma [198, (8)] para el puente superior y se descarta el techo junto con el piso en el numerador. El cambio de un factor dos en el error de aceptación no modifica [198, (2)].

### 2. Una sección y ley de puentes

Para $t\in I+[-8W,8W]$ sea $E(t)=(\sqrt t+\sqrt n)^2$. Tenemos $t\asymp n\lambda$ y $t\ge n$ para $L$ grande. La escala de [113] es comparable con $S$. Para $L^3\le y\le(\log n)^{10}$, de [113, §§4–5] se deduce
$$
       \Pr\left\{\max_{i\le J}|Z_i(t)-E(t)|>y S\right\}
                                      \le C\exp(-c y^{3/2}).       \tag{4}
$$
En la cota inferior de las posiciones, el intervalo usado en [113, §5] contiene en esperanza al menos $c y^{3/2}$ partículas. Es más de $2J$ para $L$ grande. La cota de Chernoff para la suma de Bernoulli de [113, (4)] da (4). Para la superior basta la de $Z_1$. Las constantes son absolutas ajustando las comparabilidades y usamos que $y=o(n^{2/3})$.

En esa misma región espectral, para cada entero $q$ con $|q-E(t)|\le y S$ la diagonal del núcleo satisface
$$
                           K_n(q,q)\le C\sqrt y/S.                \tag{5}
$$
En efecto $q\ge t$, y se usa la recta de apoyo de [113, (9)] en [113, (6)] con $\theta=n^{-1/3}/y$. La cota superior por esa recta se aplica también del lado inferior del borde como en [113, §4]. El exponente es acotado y el prefactor de orden $\sqrt y/S$. Por la fórmula determinantal de [113, §2] la probabilidad de $k$ sitios especificados distintos ocupados dentro del intervalo es a lo sumo $(C\sqrt y/S)^k$, por Hadamard, pues el núcleo es una proyección ortogonal.

Recordamos la ley de los puentes aquí necesaria. En un horizonte finito, para una lista de tiempos de salto ordenados y un camino de formas dado, la densidad es el factor de Poisson $\exp(-nT)$ por el número de tableaux de inserción de la forma final, siempre que el camino sea admisible. En efecto el tableau estándar de registro está fijado por ese camino. Cada tableau de inserción da una palabra de la misma densidad por [69, §2]. La admisibilidad sólo exige saltos unitarios positivos y orden estricto después de sumar la escalera, desde la escalera inicial.

Por tanto, al fijar el exterior de un bloque de líneas consecutivas en un intervalo determinista, incluidas sus puntas, la ley interior es la de puentes de Poisson independientes condicionados al orden y a las líneas vecinas como piso y techo, omitiendo un borde si falta. Para varios intervalos de interiores disjuntos y elecciones fijas de bloques, las leyes interiores son producto después de fijar todo el exterior. Las densidades anteriores lo muestran en todo horizonte que contenga los intervalos porque la forma final y las restricciones exteriores ya están fijadas y el dominio de integración interior es producto. Vale también para el exterior infinito por extensión desde eventos de horizonte finito.

### 3. Módulo simultáneo

Sea $F_j=\sum_{i\le j}Z_i$, $j\le J$. Repetimos el argumento de secantes de [07, §1] del segundo tomo, precisando el costo en $j$. En un intervalo determinista se fijan los datos exteriores de las primeras $j$ líneas. En los puentes antes de imponer el piso se fija la palabra de las etiquetas de sus $N$ saltos. El orden interno depende sólo de la palabra y de los estados iniciales. Las posiciones de los $N$ tiempos son los estadísticos de orden de tiempos uniformes independientes. Su número en la primera mitad es por tanto binomial de parámetros $N,1/2$.

Dada esa cuenta $k$, se pueden tomar los primeros $k$ tiempos de una lista independiente de uniformes en la primera mitad y los primeros $N-k$ de otra lista independiente en la segunda mitad, ordenándolos después. Al crecer $k$ con las dos listas fijas los tiempos ordenados disminuyen débilmente. Cada altura en cualquier instante aumenta débilmente por lectura de un prefijo más largo de la misma palabra. El piso restringe $k$ por abajo. Así, también después de condicionar por el piso se tiene $k\ge N/2-C\sqrt{Nu}$ salvo probabilidad $\le C\exp(-c u)$ para $u\ge1$. Se cubre $N=0$ directamente.

Para un intervalo de longitud $a\le W$ en $I+[-2W,2W]$ se duplica a derecha para una minoración y a izquierda para una mayoración. A nivel de raíces de las secantes de $F_j$, la raíz en la mitad izquierda es al menos la de la secante grande menos $C\sqrt{u/a}$, y la de la derecha es a lo sumo la de la grande más $C\sqrt{u/a}$. Basta dividir la diferencia de conteos por la suma de sus raíces antes de normalizar la longitud. Para $1/2\le a\le W$ y $1\le u\le(\log n)^2$, se itera hasta longitud en $[W,2W]$ con suma geométrica de errores. La secante final difiere de $j\mu$ en módulo a lo sumo
$$
                    Cj(L^A+L^3+u)/S
$$
salvo probabilidad $C\exp(-cu)$ por (4) en sus dos extremos con $y=L^3+u$, y $|E'(t)-\mu|\le C L^A/S$. En efecto el ancho del corredor es $O(L^A W)$ y $E'(t)=1+\sqrt{n/t}$. Se aplica la suma de fallos sin condicionar en los aciertos de los demás intervalos.

Volviendo a elevar al cuadrado, para un incremento en ese intervalo,
$$
 \begin{split}
       |\Delta F_j-j\mu a|
             &\le C\left(\sqrt{j a u}+u+
                            \frac{aj(L^A+L^3+u)}{S}\right)
 \end{split}                                                      \tag{6}
$$
salvo fallo $C(1+\log(W/a))\exp(-cu)$. Se usó que la secante de escala $W$ es $O(j)$ y que si la minoración de una raíz es negativa se puede reemplazar por cero.

Cubrimos $I+[-W,W]$ con $O(L^A)$ intervalos consecutivos de longitud $W$ y usamos todas las subdivisiones diádicas de cada uno hasta longitud entre $1/2$ y uno. En el nivel $m$ usamos $u=C'(P L+m)$ con $C'$ suficientemente grande. Es admisible pues $\lambda\le n^A$ y por tanto los niveles llegan a $O_A(\log n)$. Por unión en $m,j$ y los intervalos, el fallo total es $\le C_{A,P}\exp(-2P L)$. Se resta en (6) para obtener las líneas individuales.

Para dos puntos a distancia $a'\le W$, el intervalo se cubre, salvo las dos partes de borde de longitud $\le1$, con a lo sumo un número absoluto de intervalos de cada uno de los niveles de longitud $\le a'$. Para los bordes se usa la monotonía y el intervalo entero más fino que los contiene, incluyendo límites laterales por ausencia de marcas en la malla determinista. Sumando las cotas de (6), los términos $u$ y los restos de borde cuestan a lo sumo una potencia fija de $\log n$ y $L$, que es $o(S\exp(-2P L))$. Las raíces y los términos proporcionales a la longitud cuestan para $a'\ge1$ a lo sumo
$$
     C L^C\left[
      \sqrt{a'}\,\big(1+\log(W/a')\big)^{1/2}
                         +(a'/S)\big(1+\log(W/a')\big)\right].
$$

Para $a'\ge W\exp(-4P L)$ esto es $\le L^C\sqrt{a'}$ y para $1\le a'\le W\exp(-4P L)$ queda acotado por $L^C S\exp(-2P L)$, comparando cada producto con su valor en el extremo superior pequeño. Para $a'<1$ sólo se paga el costo del nivel final. Concluimos (2) con $C_1$ fijo según $A,P$.

### 4. Condiciones de separación

Además de (2), para la lista determinista hacemos los siguientes ensayos. Se fijan
$$
                C_0=C_1+40,\qquad y=L^4.
$$
En cada centro y cada punta de las ventanas pedimos que las primeras $J$ partículas estén en $[E(t)-yS,E(t)+yS]$. En las dos puntas pedimos que las brechas entre esas partículas sean $\ge S\exp(-5P L)$. En los centros pedimos que ningún intervalo de longitud $J L^{-20} S$ contenga $\lfloor J/3\rfloor$ de esas partículas.

El primer ensayo cuesta $C\exp(-cL^6)$ por tiempo por (4). Bajo la restricción de posiciones, el fallo de brechas cuesta a lo sumo $C y^2\exp(-5P L)$ por tiempo, por (5) en pares de sitios y por conteo de pares. Para el último ensayo cubrimos la región espectral por intervalos de longitud $2J L^{-20} S$ con paso $J L^{-20} S$ de modo que toda concentración prohibida quede en uno de ellos. Hay $O(1+y L^{20}/J)$ intervalos. Para $k=\lfloor J/3\rfloor$ la probabilidad por intervalo, restringiendo a la región espectral, es a lo sumo
$$
                      (C J L^{-20}\sqrt y)^k
$$
por conteo de sitios y (5). En estas cotas el redondeo a enteros se absorbe ya que $\log n\ge L^{14}$. Sumando en los ensayos obtenemos la probabilidad enunciada para $\mathcal R$, definida por la conjunción de (2) y estas pruebas.

### 5. Elegir, olvidar y condicionar

En una ventana que se ensaya, sea
$$
                          D_\rho=L^{-20}\rho S .
$$
Si $l_v\ge D_\rho$ su factor en (3) es uno y se omite la prueba. En el otro caso, sobre $\mathcal R$ y el suceso de la prueba, formamos el bloque contiguo de partículas en el centro que contiene a $i_v,i_v+1$ y se extiende por toda brecha $<D_\rho$ contigua a ese bloque. El bloque tiene menos de $\lfloor J/3\rfloor$ partículas por §4, y como $i_v\le J/2$ tiene una vecina inferior entre las primeras $J$. En cada borde donde hay línea vecina, la brecha hasta ella en el centro es al menos $D_\rho$.

Usando (2), en esta ventana cada línea de las primeras $J$ está a distancia $\le 2 L^{C_1}\sqrt U$ de la recta de pendiente $\mu$ que pasa por su valor central. En efecto $S\exp(-2P L)=o(\sqrt U)$ por (1). Además
$$
                        D_\rho/\sqrt U=L^{C_0-20}.
$$
Por tanto las cuerdas de las dos líneas de borde del bloque quedan separadas de las vecinas, cuando las hay, en al menos $L^6\sqrt U$ en todo el intervalo. El ancho del bloque en ambas puntas y la diferencia de sus incrementos con $2\mu U$ están acotados por $L^{C_0+10}\sqrt U$, usando $J\le L^3$. Todas las brechas consecutivas de las puntas son al menos $\sqrt U\exp(-5P L)$. Finalmente $\log U\ge L^{12}$ por (1). Estas condiciones sobre extremos y líneas vecinas son exteriores al bloque y son las de [198] con $A'=C_0+10$, $P'=5P$, incluyendo la extensión con techo de §1 de esta nota.

Hacemos ahora unión sobre todas las posibles elecciones de los **índices** del bloque en cada ventana no omitida, a lo sumo $J^2$ por ventana. Para cada elección fija retenemos únicamente las condiciones exteriores que se acaban de especificar, la condición $\mathcal F$ y las brechas pequeñas a ensayar en los centros. En particular se descartan la regla de elección y la parte interior de $\mathcal R$. Al fijar el exterior conjunto de los bloques conservados, las condiciones exteriores son medibles, también $\mathcal F$. Por §2 se tiene producto de puentes con restricciones y [198, (2)] da el precio de cada prueba. Al integrar se tiene como factor a lo sumo $\Pr(\mathcal F)$. Sumando sobre las elecciones se absorbe $J^2$ por ventana en $L^{C_2}$.

Para obtener precisamente los mínimos en (3), se omiten desde el principio también aquellas pruebas cuyo precio tras contar bloques es $\ge1$. Los datos para hacerlo son deterministas. Aunque se descarten, $\mathcal F$ sigue siendo exterior para la lista más corta. Esto prueba (3) y explica por qué el precio de cada factor no requiere un piso lejano prefijado debajo de la segunda línea.

---

<a id="capitulo-200"></a>

## [200] Varias brechas en un mismo puente

Conservamos el precio de repulsión de todos los pares de partículas que se acercan a un mismo tiempo, incluyendo pares no consecutivos. Se admiten umbrales diferentes y una prueba adicional en el exterior de la ventana.

### 1. Resultado

En la notación de [199, §1] tomemos una de las ventanas de la lista, de centro $v$ y semilongitud $U=\rho^2 W/L^{2C_0}$. Sea $F$ un conjunto de índices de brechas en $\{1,\ldots,k-1\}$ con $k$ fijo, y sean $l_i\ge1$ deterministas para $i\in F$. Para un vector positivo $b=(b_i)_{i\in F}$ escribimos
$$
 \mathcal P_F(b)=
       \prod_{i\in F} b_i
         \prod_{\substack{p<q\\{}[p,q)\cap\mathbb Z\subseteq F\\
                                   p,q\in\{1,\ldots,k\}}}
                               \left(\max_{p\le i<q} b_i\right)^2 .
                                                                    \tag{1}
$$
Así $[p,q)$ en enteros comprende todos los índices de brechas entre las partículas $p$ y $q$. Los productos vacíos valen uno. Si $\mathcal F$ es un evento medible respecto del exterior de la ventana en el proceso de forma, se tiene
$$
  \Pr\left(\mathcal F\cap\bigcap_{i\in F}\{G_i(v)\le l_i\}\right)
      \le L^C\,\mathcal P_F\left(
                \left(\min(1,l_i/(\rho S))\right)_{i\in F}\right)
                \Pr(\mathcal F)+C\exp(-P L).                     \tag{2}
$$
Aquí $P,A$ son los parámetros de [199], $C$ puede depender de ellos y de $k$. Se pueden fijar de antemano tan grandes como se necesite los exponentes de las probabilidades de error en esa nota. En particular, si todas las brechas de $k$ partículas tienen un mismo umbral pequeño, la potencia del umbral es $k^2-1$.

### 2. Varios desplazamientos en [198]

Trabajamos primero con un bloque fijo bajo las hipótesis de [198, §1]. Permitimos también el techo de [199, §1]. Dentro del bloque marcamos un conjunto $D$ de a lo sumo $k$ brechas. En el centro, sea el suceso
$$
                      0<z_i-z_{i+1}\le l_i\quad(i\in D),
$$
donde $z$ es el vector de alturas ordenadas. Las letras $p,q$ de (1) pueden recorrerse ahora dentro del bloque completo. Se cumple
$$
       \mathbb P^*\{\text{suceso}\}
          \le L^{C}\,\mathcal P_D
                 \left(\left(\min(1,l_i/\sqrt U)\right)_{i\in D}\right)
                            +\exp(-L^9).                         \tag{3}
$$

Usamos [198, §5]. Si $B$ allí corresponde al parámetro de (1) de [198], tomamos $b_*=\lfloor\sqrt U\, L^{-B-6}\rfloor$. Primero se dejan de ensayar los índices con $l_i>b_*$. Cada factor de brecha retirado y todo par que se pierde al suprimirla tienen en el producto con truncamiento al uno valor al menos una potencia inversa fija de $L$. El número de factores afectados depende sólo de $k$, de modo que su costo se admite en $L^C$.

En los índices retenidos, todavía denotados $D$, se eligen enteros $b_i\in[b_*,2b_*]$ y se cambia el centro del puente a
$$
                        z'_a=z_a+\sum_{i\in D,\ i\ge a} b_i.
$$
Esto aumenta cada brecha de $D$ en su correspondiente $b_i$, conservando las demás. Los desplazamientos son a lo sumo $2k b_*$, así que se conservan la admisibilidad de las dos mitades y la comparación de las masas binomiales centrales de [198, §5], con constantes según $k$. Se sigue restringiendo el vector original a la misma ventana central que en esa sección.

En lugar de usar sólo un factor de Vandermonde en (7) de [198], en la prueba por la integral positiva (5) de esa nota conservamos todos los factores correspondientes a pares conectados por brechas de $D$. El cociente para cada uno es
$$
         \frac{z_p-z_q}{z'_p-z'_q}
                 \le \frac{k\max_{p\le i<q}l_i}{b_*}.
$$
Las demás diferencias no disminuyen. El costo exponencial de la integral y de su normalización sigue acotado puesto que se cambian a lo sumo $j\le L^3$ coordenadas en $O_k(b_*/\sqrt U)$ tras normalizar. Se aplica el argumento en ambas mitades, apareciendo así los cuadrados de (1).

Al promediar sobre los $b_i$ y sumar en $z$, un vector final $z'$ tiene a lo sumo $\prod_{i\in D}\lfloor l_i\rfloor$ preimágenes con sus desplazamientos. En efecto los valores originales de esas brechas determinan todos los $b_i$ y después $z$. Se obtienen los factores $\prod_{i\in D}(l_i/b_*)$, además del producto de cuadrados anterior. Los errores aditivos de las aproximaciones gaussianas se promedian con la masa binomial original y el costo de quitar el piso y el techo en el numerador se calcula como en [198, §§4–5]. Dividiendo por la aceptación y reemplazando $b_*$ por $\sqrt U$ con potencias de $L$ se obtiene (3).

### 3. Bloques que cubren las brechas solicitadas

Pasamos a [199]. De entrada se pueden dejar fuera las condiciones con $l_i\ge D_\rho=L^{-20}\rho S$, por el mismo argumento de supresión del §2 en el producto de (2). Sea ahora $F$ el conjunto restante. Si es vacío basta la cota trivial. Suponemos en adelante que $L$ es suficientemente grande para $k\le J/2$, donde $J=\lfloor L^3\rfloor$.

En $\mathcal R$ sobre el suceso considerado, desde el primer índice de $F$ armamos el bloque de [199, §5], extendiendo mientras las brechas sean menores que $D_\rho$. Puede abarcar también otras brechas de $F$. Para cada elección de índices del bloque, sea $D$ el conjunto de esas brechas de $F$ interiores al bloque. Ningún borde del bloque puede ser una brecha de $F$, pues el umbral de ésta es estrictamente menor que $D_\rho$. Por tanto las pruebas en $F\setminus D$ sólo involucran líneas exteriores y
$$
                        \mathcal P_F=\mathcal P_D\,\mathcal P_{F\setminus D}
$$
con los argumentos restringidos. Sólo se consideran bloques cuyos índices permiten esta separación. El conjunto $D$ no es vacío.

Hacemos unión sobre los índices posibles del bloque. A índices fijos se retienen las condiciones exteriores para aplicar [198] como en [199, §5], pero se descartan la regla de selección y la regularidad interior. La prueba $\mathcal F$ y las brechas de $F\setminus D$ en el centro permanecen exteriores a esas líneas y a la ventana de remuestreo conjunta en el sentido de que sus datos no se remuestrean. Aplicando (3), la probabilidad de las pruebas de $D$ dados los datos exteriores admisibles es a lo sumo
$$
                    L^C\mathcal P_D((l_i/(\rho S))_{i\in D})
                                                   +\exp(-L^9).
$$
Se usó $\sqrt U=\rho S/L^{C_0}$. Para pasar de la probabilidad con $\mathcal R$ a la estimación sin $\mathcal R$ se paga su fallo. En la prueba de [199, §§3–4] ese fallo se acotó de hecho por $C\exp(-2P L)$, al estimar los niveles diádicos con dicho margen y las brechas en las puntas con el exponente $5P$ antes de unir sobre la lista.

Una vez integrada la cota quedan, como factor del precio del bloque, las probabilidades **incondicionales** de $\mathcal F$ con los ensayos de $F\setminus D$. Se reitera el argumento sobre ellas, empezando por volver a imponer $\mathcal R$ con su error. Esto no supone que dos bloques adyacentes tengan leyes interiores independientes. En cada paso sólo se remuestrea un bloque. Hay a lo sumo $k$ pasos por rama de esta iteración y a lo sumo $J^2$ elecciones por paso. Las potencias polinómicas de $L$ en las ramas son absorbidas por $L^C$ y los errores aditivos totales por $C\exp(-P L)$. Resulta (2).

Este resultado da los factores completos de Vandermonde con umbrales de tamaños distintos. Usar sólo una brecha por vez, manteniendo sin más las líneas vecinas, no justificaría su separación de los bordes del puente.

---

<a id="capitulo-201"></a>

## [201] Brechas pequeñas en una lista de tiempos

Acotamos el suceso de que en una ventana de tiempo se acerquen sucesivamente pares de líneas RSK dados. Se admite que los tiempos de las brechas coincidan. Cada familia de tiempos muy próximos fuerza varias brechas pequeñas en un mismo tiempo, donde se puede usar [200]. Esto evita perder una potencia al sumar sobre la posición relativa de las pruebas.

### 1. Listas de índices

Sean $k\ge2$ fijo y $F\subseteq\{1,\ldots,k-1\}$. Definimos
$$
 \begin{split}
    Q(F)&=\#\{(p,q):1\le p<q\le k,\
                             \{p,\ldots,q-1\}\subseteq F\},\\
    B(F)&=|F|+2 Q(F).
 \end{split}
$$
Así $B(F)$ es el grado del producto $\mathcal P_F$ de [200, (1)]. Si las componentes de $F$ en el orden entero tienen longitudes $b_j$, entonces $Q(F)=\sum_j b_j(b_j+1)/2$.

Sea $\omega=(i_1,\ldots,i_m)$ una lista de índices de $\{1,\ldots,k-1\}$, $m\ge1$. Para toda sublista contigua no vacía $D$ de la lista, escribimos $m_D$ para su longitud, $F_D$ para el conjunto de sus índices distintos y $B_D=B(F_D)$. Suponemos que
$$
                         m_D\le Q(F_D)                            \tag{1}
$$
para toda $D$, incluida la lista entera. Por ejemplo $(1,2,1)$ cumple (1) con $B_\omega=8$. En general $m\le k(k-1)/2$.

### 2. Enunciado y redondeo

Tomamos $0<\alpha<1/2$, $L=\log(2/\alpha)$, $n,\lambda,S,W,I$ y $A$ como en [199, §1], en particular $\log n\ge L^{14}$. Fijemos $A'\ge1$ y una ventana determinista $J_0\subset I$ de longitud $\le fW$, $\alpha^2\le f\le1$. Buscamos tiempos $t_1\le\cdots\le t_m$ en $J_0$ tales que
$$
                       G_{i_j}(t_j)\le L^{A'}\alpha S
                                   \quad(1\le j\le m).
$$
Se admiten límites laterales. La probabilidad de que existan se acota por
$$
                      L^C\alpha^m f^{(B_\omega-m)/2},             \tag{2}
$$
con $C$ fijo según $k,A,A'$. Vale la misma cota para una ventana de longitud $\le L^{A'} fW$ cambiando $C$. En particular para $(1,2,1)$ el precio es $L^C\alpha^3 f^{5/2}$.

Fijamos $P=100(k+1)^3$ en [199], agrandando $A$ si hace falta para dejar margen de una unidad $W$ alrededor de la ventana. Redondeamos los tiempos por defecto a una malla de paso $\alpha^2 W$. Se conserva el orden y el número de valores posibles es $\le C L^{A'} f/\alpha^2$. En [199, (2)] el error en la brecha al redondear es $\le L^C\alpha S$ simultáneamente salvo fallo $O(\exp(-P L))$. Para aplicar [199] con una lista de ventanas nos bastarán centros en esta malla y parámetros de semilongitud con $O(L)$ escalas distintas en $[\alpha,1]$ para $\rho$ en [199, (1)]. Todo ello se fija antes de observar el proceso.

### 3. Árbol de una lista de tiempos fijos

Fijemos la lista de malla resultante, todavía llamada $t_1,\ldots,t_m$. Tomamos como escalas $\alpha,2\alpha,4\alpha,\ldots$ hasta antes de uno, y uno. Para un salto de tiempo $d\ge0$ denotemos por $r(d)$ la mayor escala que no excede
$$
                    \min(1,\max(\alpha,\sqrt{d/W})).
$$
Sobre la lista completa se forma un árbol binario de sublistas contiguas. Cada nodo $D$ de longitud al menos dos se divide en la mayor separación $t_{j+1}-t_j$ interna, tomando la primera en caso de empate. Al nodo se asigna $r_D=r(t_{j+1}-t_j)$ y a cada hoja se asigna $\alpha$. La escala no aumenta hacia los descendientes. Todas las ramas, longitudes e índices están fijados por los datos deterministas de la lista de malla.

El representante de $D$ es su primera posición en la lista, digamos $j$. Por el módulo [199, (2)], en su evento simultáneo la búsqueda exige
$$
                     G_i(t_j)\le L^C r_D S\quad(i\in F_D).        \tag{3}
$$
Si $r_D<1$ la distancia entre dos tiempos de $D$ es a lo sumo $4m r_D^2 W$. Para $r_D=1$ es a lo sumo $C L^{A'}W$. En ambos casos se aplica el módulo a una brecha sumando los errores de las dos líneas, con cancelación de sus pendientes, y subdividiendo si la distancia supera $W$. Queda una potencia fija de $L$. Para una hoja basta la prueba en su tiempo redondeado.

Los nodos representados por $j$ están anidados. Llamemos $D(j)$ al mayor de ellos, y $p_j$ a la escala de su padre, con $p_1=1$ si $D(j)$ es la raíz. Para $j>1$, $D(j)$ es hijo derecho y se tiene
$$
              p_j=r(t_j-t_{j-1}).
$$
En particular si $p_j>\alpha$ entonces $t_j-t_{j-1}\ge p_j^2 W$.

### 4. Precio a tiempos fijos

Para cada $i\in F_{D(j)}$ sea $r_{j,i}$ la menor escala de los nodos representados por $j$ que contienen ese índice. Por (3) se pide $G_i(t_j)\le L^C r_{j,i}S$. Conservamos estas pruebas y descartamos el evento de módulo. Se tratan los representantes $j=m,m-1,\ldots,1$ en ese orden.

Cuando $p_j=\alpha$, todas las razones $r_{j,i}/p_j$ son uno y se puede descartar la prueba. En otro caso se aplica [200, (2)] con centro $t_j$ y parámetro $\rho=p_j$. Las condiciones aún no examinadas están en los tiempos $t_b$ con $b<j$, exteriores a la semiventana por la separación de §3. Así como factor del precio de las pruebas restantes se obtiene
$$
               L^C\,\mathcal P_{F_{D(j)}}
                       \big((r_{j,i}/p_j)_{i\in F_{D(j)}}\big),
$$
además del error aditivo $C\exp(-P L)$. Las potencias de $L$ en los umbrales se han absorbido usando el grado acotado del producto. No se exige disjunción entre las ventanas usadas en distintos pasos, pues la prueba ya estimada se elimina de la probabilidad que se tratará a continuación.

Se escribe $p_D$ para la escala del padre de $D$, igual a uno en la raíz. El producto de los factores $\mathcal P$ es exactamente
$$
           \prod_D(r_D/p_D)^{B_D}
                  =\alpha^{3m}\prod_{D\ {\rm interno}}
                                      r_D^{B_D-B_{D_-}-B_{D_+}},  \tag{4}
$$
con $D_-,D_+$ los dos hijos. Para comprobarlo consideremos la rama de nodos representados por $j$, de $D(j)$ a la hoja $j$. En el primer producto de [200, (1)], la razón de cada índice es el producto de las razones sucesivas $r_D/p_D$ hasta el último nodo de la rama cuyo soporte contiene el índice. 

Para un par $p<q$ de partículas conectado en $D(j)$, el máximo de las razones de los índices $p,\ldots,q-1$ corresponde al último nodo de la rama en que se conservan **todos**. Así se obtiene el mismo producto de razones de escalas para el par, con potencia dos. Cada nodo $D$ contribuye con exponente total $|F_D|+2Q(F_D)=B_D$, y cada hoja tiene $B_D=3$. Esto prueba (4), incluyendo la rama de un solo nodo y los casos de escalas iguales.

### 5. Suma sobre las listas

Fijadas la forma del árbol y las escalas de los nodos internos, hay a lo sumo
$$
         L^C(f/\alpha^2)\prod_{D\ {\rm interno}}(r_D/\alpha)^2
$$
listas de tiempos. En efecto la primera posición tiene $O(L^{A'}f/\alpha^2)$ posibilidades y cada uno de los $m-1$ saltos determina el corte de un nodo interno. Si su escala es $r_D<1$, la separación de tiempos es $\le4r_D^2 W$ y se admiten los ceros. Si vale uno hay a lo sumo $C L^{A'}/\alpha^2$ posibilidades. Hay sólo $L^{O_k(1)}$ asignaciones de escalas y de forma de árbol.

Multiplicamos por (4). Para una asignación obtenemos, aparte de las potencias de $L$ y errores aditivos,
$$
              \alpha^m f\prod_{D\ {\rm interno}}r_D^{c_D},
               \qquad c_D=2+B_D-B_{D_-}-B_{D_+}.
$$
Los exponentes individuales no tienen por qué ser positivos. Pero la suma de los exponentes sobre el subárbol de todo nodo interno $D$, contándolo a él, es
$$
        2(m_D-1)+B_D-3m_D=B_D-m_D-2\ge0.                         \tag{5}
$$
La desigualdad usa (1) y $Q(F_D)+|F_D|\ge2$. Como las escalas no aumentan hacia las hojas, cada cociente de escala de un nodo interno distinto de la raíz por la de su padre se puede acotar por uno en el producto, usando como exponente esa suma de subárbol.

La escala raíz es $\le C L^{A'/2}\sqrt f$ y queda elevada a la potencia $B_\omega-m-2$. Se obtiene (2). Si $m=1$ el producto es vacío y $B_\omega-m-2=0$, con el mismo resultado. Los errores $C\exp(-P L)$ pagados en la iteración y el fallo inicial son absorbibles incluso al sumar en todas las listas. En efecto hay a lo sumo $L^C\alpha^{-2m}$ listas, cada iteración tiene longitud $m$, cada precio adicional sin errores es $\le L^C$ y el lado sin logaritmos de (2) es $\ge\alpha^{B_\omega}$.

El cálculo cubre todos los empates de tiempos. La condición combinatoria (1) es suficiente. En la demostración sólo se requiere (5) en los nodos internos y una cota fija de la longitud.

---

<a id="capitulo-202"></a>

## [202] Identidad de brechas para salidas múltiples

Para un número fijo arbitrario de cadenas disjuntas con origen común y distintos tiempos finales probamos una identidad de mínimo sobre una tabla triangular. Sus entradas indican los tiempos de observación de brechas entre longitudes de RSK. Se demuestra directamente para palabras finitas. La lista de brechas que resulta satisface la condición de [201, (1)].

### 1. Identidad

Sea $W$ una palabra finita en $\{1,\ldots,n\}$, con $n\ge k\ge1$. En el prefijo de longitud $t$ denotemos por $\lambda_j(t)$ la longitud de la fila $j$ de RSK sin escalera, con cero en las filas ausentes. Sea $g_j(t)=\lambda_j(t)-\lambda_{j+1}(t)$. Para enteros $0\le y_1\le\cdots\le y_k\le |W|$ tomamos el máximo total $P_k(y_1,\ldots,y_k)$ de las longitudes de $k$ subsucesiones débilmente crecientes, sin posiciones compartidas, con la cadena $r$ contenida en el prefijo $y_r$, como en [193, §2]. Se admite la cadena vacía.

Tomemos los enteros $t_{r,j}$ con $1\le r\le k$, $0\le j<r$, sujetos a
$$
 \begin{split}
     t_{r,0}&=y_r,\\
          t_{r,j+1}&\le t_{r,j}\quad(0\le j< r-1),\\
          t_{r,j}&\le t_{r+1,j+1}\quad(1\le r<k,\ 0\le j<r).
 \end{split}                                                      \tag{1}
$$
En particular todas las entradas están entre $y_1$ y $y_k$. Entonces
$$
         \sum_{r=1}^k\lambda_1(y_r)-P_k(y_1,\ldots,y_k)
              =\min_{(1)}\ \sum_{r=2}^k\sum_{j=1}^{r-1}
                                                    g_j(t_{r,j}). \tag{2}
$$

Para $k=2$ el mínimo es el de $g_1$ entre los dos plazos. Para $k=3$ se recupera [07, (R3)]. La tabla permite iguales plazos y observaciones repetidas de una misma brecha sin separar artificialmente los tiempos.

### 2. Una palabra con las mismas formas de prefijos

El número $P_k$ depende sólo de las formas de los prefijos. Para verlo truncamos después de $y_k$ y, inmediatamente después del prefijo $y_r$ en la palabra original, insertamos un bloque de $N>|W|$ copias de una letra nueva $d_r$, con
$$
                               d_1>\cdots>d_k>n .
$$
En los empates los bloques se colocan en orden creciente de $r$. Una cadena no puede tocar más de un bloque. Por Greene como en [193, §1], el máximo en $k$ cadenas sin plazos en la palabra ampliada es $kN+P_k$. En efecto se pueden agregar los bloques respectivos a cadenas óptimas con plazos, y en un óptimo ampliado hay que tocar cada bloque, por lo que cada cadena toca uno distinto y sus letras originales preceden a ese bloque.

Por la inserción por filas, el subtableau de letras originales no se altera al insertar una letra nueva $d_r$. Cuando se procesa una letra original, su inserción en las filas de letras originales se realiza como si no hubiera bloques. Al crecer ese subtableau en una fila, se desplaza la primera de las letras nuevas de esa fila si la tiene. Esa letra sigue insertándose en las filas siguientes únicamente entre letras nuevas. Por tanto la evolución de las listas de letras nuevas en las distintas filas se determina por el orden de inserción de los bloques y por las filas en que crece la forma original. Junto con la forma original, esas listas determinan la forma ampliada. Por Greene, con la justificación del segundo tomo [07, §1], esto prueba la afirmación.

Sea $i_u$ el índice de la fila que crece en el paso $u$ de la palabra original. Sustituimos la letra del paso $u$ por $n+1-i_u$ para obtener una palabra $\widetilde W$. Tiene las mismas formas en todos los prefijos. En efecto en el tableau de $\widetilde W$ cada columna de altura $b$ lleva de arriba abajo $n-b+1,\ldots,n$. Se prueba por inducción. Si se va a aumentar la altura de la columna $c$ de $i-1$ a $i$, las anteriores tienen altura $\ge i$ y la letra a insertar es $n-i+1$. Al llegar a la fila $j<i$ lleva el valor $n-i+j$, que no es menor que las entradas de las columnas anteriores y es estrictamente menor que la entrada de $c$, igual a $n-i+1+j$. La expulsa y continúa a la fila siguiente. En la fila $i$ agrega $n$ al final. Esto incluye $i=1$ y prueba la inducción. Por lo anterior podemos calcular $P_k$ en $\widetilde W$.

### 3. Recorridos sin letras compartidas

A cada cadena $r$ de $\widetilde W$ le podemos asociar, para $1\le u\le y_r$, una sucesión no decreciente de etiquetas en $\{1,\ldots,n\}$ que coincide con las letras elegidas en la cadena. Fuera de los pasos elegidos se mantiene el valor previo, con uno antes de la primera elección. En cada paso ordenamos las etiquetas de las $l$ cadenas aún activas, $f_1\le\cdots\le f_l$, y como en [07, §2] las reemplazamos por
$$
           b_i=\min\left(n-l+i,\ \max_{p\le i}(f_p+i-p)\right),
                                   \quad 1\le i\le l .             \tag{3}
$$
Las nuevas etiquetas son estrictamente crecientes y conservan la presencia de cada etiqueta distinta que estaba activa. En efecto el máximo interior avanza al menos de uno en uno y, si avanza en más de uno, llega exactamente a $f_i$. Como también es $\ge f_i$, alcanza todo valor de la lista original a más tardar en la posición de ese valor. El tope de (3), si actúa, rellena un sufijo de enteros hasta $n$ y por ello conserva la propiedad.

En pasos sucesivos se retiran algunas cadenas y las etiquetas de las restantes sólo aumentan débilmente. Cada estadístico de orden que subsiste por su índice aumenta débilmente, y el tope $n-l+i$ tampoco disminuye. Así cada $b_i$ de índice fijo es no decreciente mientras existe. Asignamos la etiqueta de rango $k-r+1$ a la nueva cadena $r$ en los pasos $u\le y_r$. Este rango existe porque todos los plazos con índice mayor o igual que $r$ están activos. Al ir retirando cadenas se retiran rangos altos.

Pasando a los índices de fila, hemos obtenido funciones $a_r(u)=n+1-b_{k-r+1}$ no crecientes en $u$ y estrictamente crecientes en $r$ entre cadenas activas, con valores en $\{1,\ldots,n\}$. Se toma en la cadena $r$ la letra del paso $u$ si $a_r(u)=i_u$. No hay coincidencias y toda letra tomada por las cadenas originales de $\widetilde W$ está recogida, quizá en otra cadena. Por tanto $P_k$ es exactamente el máximo del número total de coincidencias $a_r(u)=i_u$ en tales recorridos. La desigualdad opuesta se debe a que cualquier familia de recorridos con esas propiedades da cadenas admisibles.

### 4. El mínimo de brechas

Para un recorrido definimos $s_{r,0}=y_r$ y, para $1\le j<n$,
$$
        s_{r,j}=\#\{1\le u\le y_r:\ a_r(u)\ge j+1\}.
$$
El conjunto contado es un prefijo. Si $p_r$ es el número de coincidencias de la cadena $r$, entonces
$$
              \lambda_1(y_r)-p_r=\sum_{j=1}^{n-1} g_j(s_{r,j}).
                                                                    \tag{4}
$$
En efecto, durante los pasos desde $s_{r,j}+1$ hasta $s_{r,j-1}$ se recogen los incrementos de $\lambda_j$, tomando $s_{r,n}=0$. Al sumar se obtiene la identidad.

Para $0\le j<r$ ponemos $t_{r,j}=s_{r,j}$. La tabla cumple (1) por la monotonía de cada recorrido y por la desigualdad estricta de índices de fila en dos cadenas consecutivas mientras la primera está activa. Descartando los términos no negativos de (4) con $j\ge r$ y tomando recorridos óptimos se obtiene la desigualdad $\ge$ en (2).

A la inversa, dada una tabla con (1), tomamos
$$
               a_r(u)=1+\#\{1\le j<r:\ t_{r,j}\ge u\},
                                    \qquad 1\le u\le y_r .
$$
Son no crecientes en $u$. Si $a_r(u)=b$ y $r<k$, entonces $t_{r,b-1}\ge u$, incluyendo $b=1$, luego $t_{r+1,b}\ge u$. Por tanto $a_{r+1}(u)>a_r(u)$. Estos recorridos realizan la tabla y en (4) todos los términos con $j\ge r$ son cero. Esto prueba la otra desigualdad de (2).

### 5. Orden de las observaciones

En la suma de (2) ordenamos las $m=k(k-1)/2$ entradas con $j\ge1$ según su tiempo $t_{r,j}$, después por $r$ creciente y en último lugar por $j$ decreciente. Sea $\omega$ la lista de sus índices $j$ en ese orden. Para cada $j$ las apariciones están ordenadas por $r$, y entre dos consecutivas con filas $r,r+1$ aparece el índice $j+1$. En efecto,
$$
                   t_{r,j}\le t_{r+1,j+1}\le t_{r+1,j}
$$
y el desempate mantiene el orden indicado. El índice $k-1$ aparece solamente una vez.

En una sublista contigua no vacía consideremos una componente de índices $\{p,\ldots,q\}$ de su soporte. El índice $q$ aparece a lo sumo una vez porque no aparece $q+1$. Después $q-1$ aparece a lo sumo dos veces, y en general $i$ en la componente aparece a lo sumo $q-i+1$ veces, aplicando sucesivamente la propiedad anterior. La longitud aportada por la componente es por tanto a lo sumo $(q-p+1)(q-p+2)/2$. Sumando en las componentes se obtiene exactamente la condición [201, (1)].

Con brechas estrictas de partículas, $G_j=g_j+1$, si las cadenas tienen déficit total a lo sumo $b$ respecto de sus plazos individuales, se obtienen $m$ observaciones de $G_{i_l}\le b+1$ en tiempos ordenados dentro del intervalo entre el menor y el mayor plazo. El orden de índices pertenece al conjunto finito de listas de §5, aun si las cadenas y los plazos se eligen al observar la palabra. En un proceso de Poisson se pueden tomar como tiempos físicos los cortes de los prefijos, admitiendo ambos límites laterales y usando en orden los cortes de los plazos. Cada prefijo intermedio tiene un corte entre los dos extremos.

El programa $\,\mathrm{verificar\_tabla\_rsk.py}$ compara el máximo de las cadenas etiquetadas con el mínimo triangular en palabras cortas. La comprobación es adicional a la prueba determinista.

---

<a id="capitulo-203"></a>

## [203] Cadenas disjuntas entre ventanas desiguales

Combinamos [201] y [202] con una desigualdad de orden para $k$ cadenas en una misma palabra. No se requiere que las conexiones dadas conserven el orden de las entradas y salidas. Se obtiene una cota desde una sola ventana pequeña hasta dos ventanas del mismo tamaño.

### 1. Resultado de Poisson

Sean $k\ge2$, $A\ge2$ fijos, $0<\alpha<1/2$, $L=\log(2/\alpha)$, $\log n\ge L^{14}$, $2\le\lambda\le n^A$, $W=S^2$, $S=\sqrt\lambda\, n^{1/3}$ y $\mu=1+\lambda^{-1/2}$. En una banda de $n$ filas independientes de Poisson consideremos dos intervalos deterministas de tiempos de centros separados por $n\lambda$. El de entradas tiene longitud a lo sumo $L^A\alpha^2 W$ y el de salidas longitud a lo sumo $L^A fW$, con $\alpha^2\le f\le1$. Para $L$ grande el primero está estrictamente a la izquierda del segundo.

Buscamos $k$ cadenas libres disjuntas en marcas, cada una con sus propios extremos en esos intervalos, de déficit total a lo sumo $L^A\alpha S$ respecto de sus propios libres escalares. Son admisibles las dos convenciones laterales en cada extremo, aunque se elijan con los relojes. Sea $\mathcal B$ el evento de existencia. Con $m=k(k-1)/2$ se tiene
$$
          \Pr(\mathcal B)\le L^C\,\alpha^m f^{(k^2-1-m)/2},        \tag{1}
$$
donde $C$ depende sólo de $k,A$ para $L$ suficientemente grande. La misma cota vale si la ventana de salidas es la más corta, por inversión de la palabra y del orden de las filas. En particular para $k=3$ se obtiene $L^C\alpha^3 f^{5/2}$.

### 2. Orden en una palabra finita

Consideramos una palabra sobre $\{1,\ldots,n\}$ con $n\ge k$. Una entrada $a$ y una salida $b$ se representan por longitudes de prefijos. La cadena asociada puede usar las letras de índices $a<u\le b$. Sean $\mathbf a,\mathbf b$ vectores de $k$ entradas y $k$ salidas respectivamente, ambos ordenados en sentido no decreciente, con $a_k\le b_1$. Denotamos por $P(\mathbf a,\mathbf b)$ el máximo total para $k$ cadenas disjuntas con la conexión de $a_r$ a $b_r$ para cada $r$.

Afirmamos que se obtiene ese valor aun permitiendo permutar libremente las conexiones y que se lo alcanza mediante una tabla de prefijos $t_{r,j}$, $1\le r\le k$, $0\le j\le n$, con
$$
 \begin{split}
       t_{r,0}&=a_r,\qquad t_{r,n}=b_r,\\
       t_{r,j-1}&\le t_{r,j},\qquad
                    t_{r,j}\le t_{r+1,j-1}\quad(r<k)
 \end{split}                                                      \tag{2}
$$
para los índices aplicables. Su peso es el número total de letras de valor $j$ en los intervalos de índices $(t_{r,j-1},t_{r,j}]$, sumado en $r,j$. Las tablas definen cadenas disjuntas porque los intervalos de una misma fila son disjuntos.

Partimos de cualquier colección admisible, con cualquier conexión. Completamos cada cadena con etiquetas no decrecientes en el tiempo en que está activa, como en [202, §3]. En cada índice $u$ ordenamos las etiquetas activas y las hacemos distintas por [202, (3)]. Los índices de las nuevas cadenas activas son los $r$ con $a_r<u\le b_r$, en orden inverso de las etiquetas. Si hay $p$ entradas estrictamente menores que $u$ y $q$ salidas estrictamente menores que $u$, los índices activos son $q+1,\ldots,p$ y al índice $r$ se le asigna el rango $p-r+1$ en la lista creciente de etiquetas.

Al pasar de un paso al siguiente, escribimos $\Delta p,\Delta q$ para los aumentos de esas cuentas. Se suprimen algunas etiquetas antiguas, las conservadas no disminuyen y se agregan a lo sumo $\Delta p$ etiquetas nuevas. Por ello el estadístico de orden de rango $i+\Delta p$, si existe, es al menos el antiguo de rango $i$. En efecto a lo sumo $i-1+\Delta p$ etiquetas pueden quedar estrictamente por debajo de ese valor antiguo. En [202, (3)] el máximo interior para el nuevo rango conserva así al menos el antiguo máximo, usando para cada término de índice $j\le i$ el de índice $j+\Delta p$. El tope $n-(p-q)+i$ crece en $\Delta q$. Por tanto la etiqueta de cada cadena nueva de índice fijo es no decreciente, incluso si hay entradas y salidas en un mismo corte. Se conserva la presencia de toda letra activa original y se pueden tomar todas las que coinciden con las nuevas etiquetas.

Para cada cadena nueva $r$, sea $t_{r,j}$ igual a $a_r$ más la cantidad de pasos activos con etiqueta $\le j$. Son prefijos relativos de la actividad. Si $t_{r,j}>a_{r+1}$, en el paso $t_{r,j}$ la cadena $r+1$ está activa y tiene etiqueta $\le j-1$, por el orden estricto y $b_r\le b_{r+1}$. Si $t_{r,j}\le a_{r+1}$ la segunda desigualdad de (2) es automática. Esto prueba las afirmaciones, incluso para cadenas vacías.

Para $\mathbf a\le\mathbf a'$ y $\mathbf b\le\mathbf b'$ coordenada a coordenada y con todas las entradas anteriores o iguales a las salidas, resulta
$$
 P(\mathbf a,\mathbf b')+P(\mathbf a',\mathbf b)
               \le P(\mathbf a,\mathbf b)+P(\mathbf a',\mathbf b').
                                                                    \tag{3}
$$
En efecto mínimo y máximo por coordenadas de las dos tablas óptimas de la izquierda satisfacen (2) con las puntas de la derecha y conservan la suma total. En cada entrada de la tabla el peso usa sólo sumas y diferencias de conteos en el prefijo correspondiente.

### 3. Traslado de las entradas

Usamos (3) en tiempos reales de los relojes, identificando los cortes físicos con los prefijos correspondientes. En los tiempos de marcas se toman los dos cortes con su orden natural. Las puntas de los dos intervalos deterministas no contienen marcas casi seguramente. Sea $u$ el extremo izquierdo del intervalo de entradas y sean $v_-,v_+$ los extremos del intervalo de salidas. Una barra sobre un tiempo denota el vector constante de tamaño $k$. Escribimos $V(a,b)$ para el máximo escalar.

Con fallo $O(\exp(-P L))$ para cualquier $P$ fijo, simultáneamente en todas las entradas $a$ de la ventana y en sus listas ordenadas $\mathbf a$, para $v=v_-,v_+$ se tiene
$$
 \begin{split}
   |V(a,v)-V(u,v)+\mu(a-u)|&\le L^C\alpha S,\\
   |P(\mathbf a,\bar v)-P(\bar u,\bar v)
                                    +\mu\textstyle\sum_i(a_i-u)|
                                               &\le L^C\alpha S .
 \end{split}                                                      \tag{4}
$$
Para verlo invertimos palabra y orden de filas y usamos como origen común $v$. Los plazos son $v-a_i$ con el orden correspondiente. Caen en un corredor de radio $O(L^A W)$ alrededor de $n\lambda$. Aplicamos [199, (2)] en las dos orientaciones invertidas ancladas en $v_\pm$, aumentando su parámetro $A$ para el corredor. Como la longitud de la ventana de plazos es $\le L^A\alpha^2 W\le W$, toda longitud entre las primeras $k$ tiene oscilación tras restarle la pendiente $\mu$ a lo sumo $L^C\alpha S$ en la ventana, incluyendo límites laterales. Esto da la primera cota. Para la segunda se usa [202, (2)]. En la suma de las longitudes superiores se descuenta la misma pendiente y todos los términos de brechas en el mínimo varían a lo sumo $L^C\alpha S$ respecto de sus valores con los plazos comunes $v-u$, por cancelación de la pendiente. El número de términos es fijo. Esto prueba (4).

Para toda pareja $(a,b)$ de las ventanas, la versión escalar de (3) da
$$
       V(a,b)-V(u,b)\ge V(a,v_-)-V(u,v_-)
                               \ge -\mu(a-u)-L^C\alpha S .
$$
En el otro sentido para el máximo conjunto, (3) y (4) dan
$$
 \begin{split}
     P(\mathbf a,\mathbf b)-P(\bar u,\mathbf b)
       &\le P(\mathbf a,\bar v_+)-P(\bar u,\bar v_+)\\
       &\le -\mu\sum_i(a_i-u)+ L^C\alpha S .
 \end{split}
$$
Así, si $\mathcal B$ ocurre en el acierto de (4), entonces para alguna lista de salidas $\mathbf b$ se tiene
$$
                   \sum_i V(u,b_i)-P(\bar u,\mathbf b)
                                                \le L^{C'}\alpha S .
                                                                    \tag{5}
$$
En efecto en la primera desigualdad escalar se usan las parejas **originales** de las cadenas elegidas. En la segunda se usan los dos vectores ordenados por separado, pues por §2 el máximo total con conexión ordenada domina la suma de los pesos de esas cadenas. Los términos de pendiente se cancelan sin emparejar de nuevo los máximos individuales originales.

### 4. Aplicar la tabla

Ahora el origen $u$ es determinista. De (5) y [202, §§1 y 5] sale una lista $\omega$ de $m=k(k-1)/2$ pruebas de brechas estrictas en tiempos no decrecientes en la ventana de salidas desde $u$. Cada umbral es a lo sumo $L^{C'}\alpha S+1\le L^{C''}\alpha S$. Se puede evaluar en los cortes que representan los prefijos de la tabla. El proceso de formas para ese origen fijo tiene la ley necesaria en [201, §2]. La propiedad combinatoria [201, (1)] se verificó en [202, §5] y $B_\omega=k^2-1$. Usamos [201, (2)] en la unión finita sobre todos los órdenes admisibles. Con $P>k^2$ en el fallo de (4), que se absorbe pues $f\ge\alpha^2$, obtenemos (1).

### 5. Recuperar ventanas largas logarítmicas

En [201, §2] y en §§1–4 de esta nota se puede usar en toda la prueba un parámetro de regularidad $L$ mayor que $\log(2/\alpha)$, siempre con $\log n\ge L^{14}$. En efecto en [201] se necesita $\alpha\ge 2\exp(-L)$ para las mallas, los errores aditivos y los mínimos de las escalas. El uso de $L$ en las comparaciones y los conteos de escalas es como mayorante. Para (4) se usó además $L^A\alpha^2\le1$. Si no es así y en general para $\alpha\ge L^{-A/2}$, el enunciado (1) es trivial aumentando su exponente $C$, porque $f\ge\alpha^2$. Todas las potencias de $L$ son independientes de la razón entre $L$ y $\log(2/\alpha)$.

En particular, en las ventanas de [07, §1], las filas satisfacen $n\ge\ell^c$ con $c>0$ fijo y $\lambda\asymp\ell$. Se puede poner $L=\Lambda^{1/20}$, con $\Lambda$ de esa nota, y $\alpha=\sqrt\delta$ para cualquier $\delta\in[\Lambda^{-B},1]$ con $B$ fijo, tratando trivialmente $\alpha\ge1/2$. Para $\ell$ grande, $\log n\ge L^{14}$ y $L\ge\log(2/\alpha)$. Se ajusta $\lambda$ a la diferencia verdadera de centros dividida por $n$, con cambio relativo $O(\Lambda^{C_0} n^{-1/3})$. Los cambios en las escalas son de razón tendiente a uno. Tomando $A$ suficientemente grande independientemente de $B$ se absorben las longitudes de ventana y la tolerancia prefijada de esa nota. Con $f=1$ y $k=3$ obtenemos así
$$
                        \Pr(\mathcal B_3)
                               \le C\Lambda^{C'}\delta^{3/2},
$$
con $C'$ independiente de $B$. Esto mejora la potencia $9/8$ de [07] en ese mismo régimen. No requiere modificar el uso de [07] en la prueba de los primeros coeficientes de la forma.

---

<a id="capitulo-204"></a>

## [204] Ventanas del paisaje y ausencia de brazos

Pasamos [203] al paisaje y permitimos contactos en las puntas. Las curvas pueden tener déficit positivo. Para las geodésicas se recuperan algunas consecuencias conocidas sobre estrellas por un argumento directo de cubrimiento. Los resultados cualitativos de dimensión no se presentan como nuevos.

### 1. Estimaciones para curvas

Sean $s<t$, $H=t-s$ y dos ventanas deterministas en esos tiempos de radios $e H^{2/3},f H^{2/3}$, con $0\le e\le f\le1$, en cualquiera de los dos órdenes. Fijemos $k\ge2$ entero y $m=k(k-1)/2$. Denotemos por $\mathcal A$ la existencia de $k$ curvas entre las ventanas con posiciones distintas dos a dos en **todos** los tiempos interiores y suma de déficits $\le a H^{1/3}$ respecto de sus propias puntas. Se admiten coincidencias en las puntas, incluidas las dos a la vez.

Sea $\alpha=\max(a,\sqrt e)$ con $a\ge0$ y $F=\max(f,\alpha^2)$. Para $0<\alpha\le1/2$ tenemos
$$
          \Pr(\mathcal A)\le C_k\log^{C_k}(2/\alpha)
                               \alpha^m F^{(k^2-1-m)/2}.         \tag{1}
$$
Si $\alpha=0$, la probabilidad es cero. Sin restricción sobre los tamaños salvo los anteriores, también se tiene
$$
       \Pr(\mathcal A)\le C_k
                     \left(a+\sqrt{f\log(2/f)}\right)^{k^2-1},    \tag{2}
$$
con el segundo término interior igual a cero si $f=0$. Para las dos ventanas reducidas a puntos esto da el precio $C_k a^{k^2-1}$ sin pérdida de logaritmos. La medibilidad en la completación se obtiene por proyección como en [194, §1], pues la separación en el intervalo abierto se pide en una familia numerable exhaustiva de intervalos compactos interiores.

### 2. De las palabras al paisaje

Usamos primero disjunción en el intervalo **cerrado** y $0<\alpha\le1/2$. Por [166, (1) y §4] podemos tomar duración uno y los dos centros en posición cero, como en [194, §1]. Simulamos con $K=n$, $\ell=n^{80}$, $w=2\ell n^{2/3}$ y $S=\sqrt\ell n^{1/3}$, sobre las filas $1,\ldots,n$. Para la comparación en [203] se usará $\lambda=\ell$, $W=S^2=w/2$ y $A$ fijo suficientemente grande, al menos $80$.

En esta banda el máximo libre difiere del máximo de visitas en $o_{\mathbb P}(S)$ **uniformemente** para posiciones de las dos puntas de módulo $\le1$. En efecto en [194, §2] se toma la ventana física entera $[-w,n\ell+w]$. Para cada par de puntas la partición igual tiene longitud por fila en $[\ell/2,2\ell]$ para $n$ grande. Se usa el mismo evento de intervalos llenos y control de cuentas, tomando peso $4c\log n/\ell$ en la partición igual. Los cortes se desplazan $O(n\log n)$ y la pérdida total es $O(n^2\log n)$. La comparación sirve incluso para puntas escogidas después de observar todas las filas.

A $\alpha,f$ fijos, tomamos el acoplamiento de [185] con un paisaje común a lo largo de la sucesión, extrayendo para tener aciertos eventuales casi seguros también en el párrafo anterior. Si existen las curvas del evento, se recuperan como en [194, §3] cadenas de visitas entre las puntas correspondientes. La separación estricta sobre el cerrado y [184, §4] dan disjunción en marcas para $n$ suficientemente grande. La suma de déficits respecto de los **libres** en sus puntas es a lo sumo $(a+o(1))S$ por [185, (2)] y el párrafo anterior.

Esas ventanas físicas tienen longitudes $4e W,4f W$. El evento discreto se acota por [203, (1)] con parámetros $\alpha,F$ para $L=\log(2/\alpha)$ grande según $k$ y $n$ suficientemente grande según $L$. Esto cubre los factores cuatro de los anchos y el error en el déficit. Si $L$ no es grande se usa la cota uno aumentando $C_k$. Tomando probabilidades del límite inferior de los eventos discretos obtenemos (1) con disjunción cerrada. Para $\alpha=0$ se puede incrementar $a$ y luego llevarlo a cero. En (2) basta [194] con dos radios iguales a $f$, por límite desde radios positivos si hace falta.

Para retirar la condición en los extremos, conservamos las curvas entre $s+u$ y $t-u$ con $u\downarrow0$ determinista. Los déficits de las restricciones son a lo sumo los originales por [188, §2]. Con las ventanas ampliadas en cualquier constante $\xi H^{2/3}$, $\xi>0$, por continuidad de las curvas el evento buscado implica eventualmente el de las restricciones con disjunción cerrada. En las estimaciones anteriores se utilizan las nuevas unidades de duración $H-2u$. Para evitar una condición en el límite superior del radio, si alguno de los radios normalizados supera uno pero está acotado por dos usamos directamente la misma prueba con compacto mayor, tomando en la simulación posiciones de módulo $\le2$ y aumentando $A$ en [203] para absorber los factores constantes. En (2) si el radio mayor se acerca a uno se usa la cota trivial. Del mismo modo en (1) se usa la cota trivial si $\alpha$ se acerca a $1/2$. Tomando primero $u\downarrow0$ y después $\xi\downarrow0$ concluimos.

### 3. Una prueba cuantitativa para salidas desde un punto

Una estrella de $k$ brazos hacia adelante desde $(x,s)$ consiste aquí en $k$ geodésicas desde ese punto que en $(s,s+\tau]$ tienen posiciones distintas dos a dos para algún $\tau>0$. Se puede cortar al tiempo común $s+\tau$ por aditividad. Hacia atrás se usa la definición correspondiente con tiempo decreciente.

Fijemos $B\ge2$ y restrinjamos los centros a $[-B,B]^2$, exigiendo que las curvas mantengan la disjunción hasta tiempo $s+1/B$, con posiciones allí de módulo $\le B$. Si en vez de geodésicas tomamos curvas de déficit total hasta ese instante $\le b$, escribimos $S_{k,B}(b)$ para el conjunto de sus posibles puntos comunes de partida. Todo centro de estrella hacia adelante está en algún $S_{k,B}(0)$ con $B$ entero suficientemente grande.

Para $0<d<1/2$ consideremos un rectángulo determinista
$$
                Q=[z,z+d^2]\times[v,v+d^3]
$$
en posición y tiempo respectivamente. Para $0\le b\le d$ se tiene
$$
        \Pr\{S_{k,B}(b)\cap Q\ne\varnothing\}
               \le C_{k,B} d^m\log^{C_{k,B}}(2/d).               \tag{3}
$$
Para ello tomamos $d$ suficientemente pequeño según $B$ y los dos tiempos deterministas $v+2d^3$ y $v+1/(2B)$, ambos interiores al tramo de disjunción de toda curva que se ensaya en $Q$. Los déficits en la restricción tienen suma $\le b$.

Tomamos en [183, (2)] $M\le C_k\log^{2/3}(2/d)$ con fallo $\le C_k d^{m+1}$. Por [183, (6)] y $b\le d$, las posiciones en el primero de esos tiempos distan de $z$ en a lo sumo $C_{k,B}d^2\log^{2/3}(2/d)$. En el segundo, por [183, (4)] sus módulos son a lo sumo $C_{k,B}\log^{2/3}(2/d)$. El origen $z$ está acotado según $B$ en los rectángulos relevantes y la duración entre los cortes es comparable con uno según $B$. Se puede aplicar la prueba de §2 con $\alpha=d$, $F=1$, absorbiendo los logaritmos en $L^A$ de [203].

Para precisar esta última aplicación, tras el cambio de escala y de centros de [166], los radios a ensayar son a lo sumo $C_{k,B}d^2 L^{2/3}$ y $C_{k,B} L^{2/3}$, $L=\log(2/d)$, y el déficit es $\le C_B d$. Para cada $d$ fijo se usa ese compacto fijo en [185] y §2 y se lleva $n$ a infinito. Se toma $A$ suficientemente grande en [203] de forma independiente de $d$. El fallo en el acoplamiento va a cero para cada $d$, de modo que no queda en (3) ninguna constante de acoplamiento dependiente de $d$. Así se prueba (3) y lo mismo vale en orientación inversa tomando los dos tiempos anteriores a toda la ventana.

### 4. Aplicaciones cualitativas

En la métrica
$$
             d_*((x,s),(y,t))=|x-y|^{1/2}+|s-t|^{1/3}
$$
los conjuntos de estrellas de dos y tres brazos tienen dimensión de Hausdorff a lo sumo $4$ y $2$ respectivamente, y no hay estrellas de cuatro brazos, casi seguramente y en ambos sentidos. En una recta temporal determinista $s$ fija no hay centros de tres brazos casi seguramente. Los centros de dos brazos en ella tienen dimensión euclídea a lo sumo $1/2$.

En efecto, cubrimos la ventana acotada por $O_B(d^{-5})$ rectángulos como en (3), $d=2^{-j}$. El número esperado de los que tocan $S_{k,B}(0)$ es $\le C d^{m-5}\log^C(2/d)$. Su diámetro en $d_*$ es $\le2d$, luego para todo $\beta>5-m$ positivo la suma de los costos de exponente $\beta$ es sumable en esperanza sobre $j$. Si $m>5$, ya es sumable el número de rectángulos y no puede haber puntos. Para una recta de tiempo fijo sólo se usan $O_B(d^{-2})$ rectángulos de diámetro espacial $d^2$. Sale la dimensión euclídea indicada y la ausencia de tres brazos. Se toma la unión en los $B$ enteros y la intersección de sucesos de probabilidad uno para exponentes racionales suficientes. Una familia con más brazos contendría una de cuatro.

Las dimensiones exactas y la ausencia de cuatro brazos forman parte de [Dauvergne, teorema 1.5](https://arxiv.org/pdf/2302.07802#page=7). Véanse también la tabla de entrelazamiento del [lema 4.5 y la figura 7](https://arxiv.org/pdf/2302.07802#page=36) y, para tiempos fijos, [Dauvergne y Pankratz, lema 2.13](https://arxiv.org/pdf/2602.09859#page=13). La deducción anterior de las cotas superiores es independiente de esas citas y se basa en (3), que incluye déficits positivos.

---

<a id="capitulo-205"></a>

## [205] Geodésicas hacia un destino fijo

Mantenemos los tiempos y el destino deterministas. Describimos el conjunto de todas las geodésicas al variar la posición de partida. La ausencia de estrellas de tres brazos en el tiempo inicial excluye terceras posibilidades en las discontinuidades. También damos el índice de variación en norma uniforme de la aplicación que lleva la posición de partida a su trayectoria.

### 1. Las dos versiones

Fijemos $s<t$ y $y\in\mathbb R$. En esta nota las curvas se pueden leer en $[s,t]$ o mediante la parametrización común en $[0,1]$. Usamos $\|\cdot\|$ para la norma uniforme. Casi seguramente hay dos funciones de $x\in\mathbb R$, con valores en ese espacio de curvas,
$$
                x\longmapsto \Gamma_x^-,\qquad
                x\longmapsto \Gamma_x^+ ,
$$
no decrecientes punto a punto, tales que
$$
         \mathcal C_{(x,s;y,t)}(0)=\{\Gamma_x^-,\Gamma_x^+\}
                        \qquad\text{para todo }x.                 \tag{1}
$$
La segunda es continua a derecha y tiene como límite izquierdo la primera. La primera es continua a izquierda y tiene a la segunda por límite derecho. Para cada $x$ determinista ambas coinciden casi seguramente. En cada realización del acierto, los puntos de diferencia forman un conjunto numerable denso.

En efecto, para los orígenes racionales tomamos las geodésicas únicas $\Gamma_x$ de [183, §3], ordenadas por [195, §2]. Por compacidad simultánea según [183, (4), (6)] los límites por racionales a izquierda y a derecha en cada $x$ existen en norma uniforme. Toda subsucesión convergente debe dar el mismo límite puntual por monotonía. Son geodésicas por continuidad de $\mathcal L$ en las sumas de cada partición. Esto da las funciones del enunciado con las propiedades laterales indicadas, pues también sobre sucesiones de posiciones reales que se aproximan por un lado se pueden encerrar los valores por los de posiciones racionales de ese lado.

Toda geodésica desde $x$ queda entre esos límites. En efecto no puede cruzar una de origen racional diferente, porque tras el primer encuentro debe seguir todo su sufijo, por intercambio y unicidad para el racional. Hay otra consecuencia de [195, (2)]. En cada intervalo acotado de orígenes, para una sucesión determinista $h_j\downarrow0$ con $0<h_j<t-s$, las geodésicas de los orígenes racionales tienen sólo un número finito de posiciones en cada tiempo $s+h_j$, casi seguramente. Basta cubrir el intervalo por subintervalos de longitud $h_j^{2/3}$ y usar el conteo numerable de esa nota. Se toma un agotamiento numerable en el intervalo de orígenes.

Por tanto para todo $x$ y cada $j$ las dos versiones en $s+h_j$ coinciden, cada una, con alguna posición de una geodésica de origen racional. Desde ese tiempo hasta el final sus sufijos son los de esas geodésicas por unicidad para las racionales. En particular **cualquier** geodésica con el mismo destino que toque una de las versiones a tiempo estrictamente posterior a $s$ coincide desde ese instante con ella. Se toma $h_j$ anterior al contacto y se intercambia con la geodésica de origen racional correspondiente.

Si las dos versiones son distintas y existe una tercera geodésica diferente de ambas, en todo instante interior esta última está entre las dos. En algún instante debe ser estrictamente intermedia. En efecto si sólo tocara una u otra, al tocarlas en tiempos arbitrariamente próximos a $s$ y por la propiedad de sufijos tendría que coincidir con una de ellas en todo el intervalo. En un tiempo de posición estrictamente intermedia las tres geodésicas difieren y no pueden haberse tocado en ningún instante anterior estrictamente posterior a $s$. Esto contradice [204, §4] sobre los centros de tres brazos en el tiempo determinista $s$. Queda probado (1) simultáneamente.

### 2. Variación

Para un intervalo compacto $I$ de longitud positiva y $p\ge1$ sea
$$
        V_p(I)=\sup_{\pi}\sum_{i}
              \|\Gamma_{x_i}^+-\Gamma_{x_{i-1}}^+\|^p,
$$
con las particiones de $I$ en orden. Se usa la suma de potencias, sin tomar la raíz. Sean $J(x)=\|\Gamma_x^+-\Gamma_x^-\|$ y $D=\{x:J(x)>0\}$. Entonces, casi seguramente, en todo intervalo de longitud positiva,
$$
        \sum_{x\in D\cap I} J(x)=\infty,\qquad
        V_p(I)<\infty\quad(p>1),\qquad V_1(I)=\infty.              \tag{2}
$$
Para la finitud de $V_p$ se entiende que el intervalo es compacto. Para cada compacto determinista, $V_p$ para $p>1$ tiene momentos finitos de todo orden.

Primero, en cada $s+h_j$ la función $x\mapsto\Gamma_x^+(s+h_j)$ es escalonada con un número finito de valores en un intervalo acotado, por §1. Sus saltos son
$$
             \Gamma_x^+(s+h_j)-\Gamma_x^-(s+h_j).
$$
Todo $x$ con $J(x)>0$ es un punto de salto en alguna de esas secciones, por coincidencia de los sufijos tras un contacto. Esto prueba la numerabilidad. Para cualquier $a<b$, la suma de los saltos de la sección en $(a,b]$ es
$$
                 \Gamma_b^+(s+h_j)-\Gamma_a^+(s+h_j)
                                  \longrightarrow b-a .
$$
Cada sumando, entendido como cero si no hay salto en la sección, tiende a cero para $x$ fijo porque las dos curvas salen de la misma posición. Si los $J(x)$ fueran sumables en $(a,b]$, el límite de la suma sería cero por convergencia dominada en la lista numerable. Esto prueba la divergencia y la densidad. La variación total domina la suma sobre cualquier conjunto finito de saltos interiores, usando límites por la izquierda. Luego $V_1(I)=\infty$.

Para $I=[a,b]$ determinista se puede calcular $V_p$ en la lista numerable de racionales interiores y los extremos, por continuidad a derecha. En esa lista las geodésicas son únicas casi seguramente. Para $0<r\le1$ sea $N(r)$ el supremo del número de incrementos de norma $>r$ en una partición de la lista. Dividimos $I$ con paso $r/4$ usando un último trozo posiblemente más corto. A lo sumo $C(1+(b-a)/r)$ incrementos tienen en su interior un punto de división. El número de los demás se acota sumando los $N_r$ de [196, (4)] en los trozos, ampliando el último a longitud $r/4$. Se toma en cada trozo la lista determinista correspondiente con sus dos puntas. Para todo $q\ge1$,
$$
                             \|N(r)\|_{L^q}\le C_{q,I}/r.
$$
Sólo necesitamos $r$ diádico y uno. Por monotonía puntual la norma de cualquier incremento es a lo sumo $Z=\|\Gamma_b^+-\Gamma_a^+\|$, con momentos de todo orden por [183, (4)]. Por tanto
$$
          V_p(I)\le Z^p N(1)
                           +\sum_{j\ge0}2^{-pj} N(2^{-j-1}).
$$
La desigualdad triangular y Cauchy en el primer producto dan los momentos afirmados para $p>1$. La finitud simultánea en todo compacto y todo $p>1$ se sigue por agotamiento y por exponentes racionales que bajan a uno, separando los incrementos mayores que uno. La misma prueba intercambiando los lados de los límites sirve para $\Gamma^-$.

Todos los resultados tienen versiones con origen común y posición de destino variable por [195], [196] y [204] en el sentido inverso. Se trata de la variación respecto de una punta espacial, dejando fija la otra, no de la variación de una geodésica en su propio tiempo.

---

<a id="capitulo-206"></a>

## [206] Aproximar todas las trayectorias hacia un destino común

Dos controles locales dan una comparación del grafo completo, conservando los dos valores en los empates. Las cadenas que se usan para aproximar las geodésicas pueden ser óptimas aun si se prescribe cómo desempatar.

### 1. Un intervalo de orígenes

Sean $s<t$, $y$ e $I=[u_0,u_1]$ deterministas, $u_0<u_1$, con $z_x=(x,s;y,t)\in\mathcal D_B$ para todo $x\in I$. Trabajamos con las curvas de [183, §1] y las geodésicas de [205, (1)], en norma uniforme sobre $[s,t]$. En cada punto de una malla determinista finita de $I$ que incluye ambos extremos, $\Gamma_x=\Gamma_x^-=\Gamma_x^+$ casi seguramente. Tomemos $0<d\le1/2$ y una malla con paso a lo sumo $d$ y a lo sumo $C_B/d$ puntos, por ejemplo en $\lceil |I|/d\rceil$ partes iguales. Para $0\le a\le\sqrt d$, $0<r\le1$, salvo probabilidad
$$
        C_B\log^{C_B}(2/d)\left(
              \frac{\sqrt d}{r^{3/2}}+\frac{a}{d r^2}\right),       \tag{1}
$$
se cumplen simultáneamente las dos propiedades siguientes.

* En los nodos $x_i$ toda curva de $\mathcal C_{z_{x_i}}(a)$ dista a lo sumo $r$ de $\Gamma_{x_i}$.
* Para cada celda $[x_i,x_{i+1}]$, todo $x$ de la celda y toda $\gamma\in\mathcal C_{z_x}(a)$,
$$
         \min\big(\|\gamma-\Gamma_{x_i}\|,
                      \|\gamma-\Gamma_{x_{i+1}}\|\big)\le r.       \tag{2}
$$

La selección de celda, origen y curva puede usar todo el paisaje. En (2) la alternativa se elige una sola vez para la trayectoria entera.

### 2. Encuentro o tres trayectorias

Podemos suponer $d\le r^3$ y $d$ suficientemente pequeño, pues en los otros casos (1) basta con una constante mayor. Sea $L=\log(2/d)$. Imponemos $M\le C_B L^{2/3}$ en [183, (2)], con fallo a lo sumo $C_B d^2$. Por [186, (5)], salvo la segunda parte de (1), vale el control de los nodos aun con radio $r/2$. Para $a=0$ usamos la unicidad en la lista.

Fijemos $h=c_B r^{3/2}/L$ con $c_B>0$ suficientemente pequeño para que $h<(t-s)/2$. Por [183, (6)] toda curva en prueba, incluidas las geodésicas de los nodos, se aleja a lo sumo $r/4$ de su posición inicial hasta el tiempo $s+h$. En detalle, las dos contribuciones se acotan, salvo constantes de $B$, por
$$
       d^{1/4} h^{1/2}\quad\text{y}\quad
       L^{1/3}h^{2/3}\big(L+|\log c_B|\big)^{1/3}.
$$
El cociente por $r$ se hace pequeño con $c_B$ uniformemente porque $d\le r^3$, $L\ge1$.

Si una curva de la celda toca una de las dos geodésicas de borde en ese tramo, le anteponemos al sufijo de la curva el prefijo de esa geodésica hasta el contacto. El resultado es de déficit a lo sumo $a$ para el nodo. El sufijo reemplazado era óptimo y el entrante tiene pérdida a lo sumo $a$ entre las mismas puntas por [188, §2]. En ese sufijo se aplica el control del nodo. Antes del contacto la distancia es a lo sumo $d+r/2\le r$, reduciendo si hace falta la cota superior para $d$ pues $d/r\le d^{2/3}$. Esto incluye el contacto en el inicio.

Si no hay contacto, las tres curvas quedan estrictamente ordenadas por continuidad, incluida la posición en $s+h$. En $[s,s+h]$ sus déficits suman a lo sumo $a$. Los orígenes están en un intervalo determinista de longitud $d$ y las salidas a distancia $\le d+r/4$ de $x_i$. Con
$$
                  \alpha=\sqrt{d}/h^{1/3}
$$
en las unidades de duración uno, los radios están acotados por $\alpha^2$ y $C_B L^{2/3}$ y el déficit por $\alpha$. Aquí $\alpha\le C_B d^{1/3} L^{1/3}$, de modo que $\alpha<1/2$ y $\log(2/\alpha)$ es comparable con $L$. Usamos [204, §§2–3] con $k=3$. Al igual que en el último párrafo de su §3, la segunda ventana puede tener ese radio logarítmico. Para cada $d,r$ fijos se toma el límite de las palabras usando el compacto que contiene ambas ventanas reescaladas por $h$ y trasladadas, y en [203] se toma $f=1$ y una potencia fija de $\log(2/\alpha)$ que cubre la ampliación. Así la constante es uniforme. La probabilidad por celda es a lo sumo
$$
                C_B L^{C_B}\alpha^3
                  \le C_B L^{C_B} d^{3/2}r^{-3/2}.
$$
La unión sobre las celdas da (1). Los controles se pueden imponer mediante los eventos de [183], [186] y [204] para una lista fija. También son universalmente medibles los sucesos de existencia de una curva infractora, por proyección, usando particiones relativas racionales.

### 3. Aproximación del grafo en OSBD

Sea
$$
          \mathcal G=\{(x,\Gamma_x^\pm):x\in I\}
                    \subset I\times C([s,t]).
$$
Este compacto se toma con la distancia máxima de las coordenadas. Usamos el régimen de [184, §1] y el acoplamiento de [185], con $K,\ell\to\infty$, $K\le\ell^\nu$, $R=K^\epsilon$, $w=2\ell K^{2/3}$, $s_K=\sqrt\ell K^{1/3}$. Se incluyen los dos formatos de caja de esa nota, en los relojes ordinarios. En OSBD se admiten todos los perfiles entre semilla y plano, ambas inclusiones en cada punta y todos los errores físicos permitidos allí. Tomamos $g,\partial^+g$, centrado y normalizaciones de [184]. En particular se usa el déficit **respecto de la altura del propio perfil** dividido por $s_K$. Sea $\mathcal G_K$ una familia de pares $(x,f)$, $x\in I$, con $f$ la interpolación corregida de [185, §1] de cualquier cadena de déficit a lo sumo $q$, $0\le q\le 1/2$. Se exige que haya alguna en cada nodo de la malla para el $d$ siguiente. Se puede tomar cualquier selección en cada $x$ de $I$, incluso si se cambia de perfil según $x$.

Pongamos $a=q+C R^{-3}$ con $C$ de [185], $a^2\le d\le1/2$, $0<r\le1$. Con error de probabilidad a lo sumo (1) más $C R^{-100}$,
$$
     d_{\rm H}(\overline{\mathcal G_K},\mathcal G)
           \le d+2r+C E_R(q),\qquad
         E_R(q)=R^{-1/2}\sqrt q+ R^{-2/3}\log^{2/3}(2+R).          \tag{3}
$$
Todas las familias admisibles verifican (3) sobre un mismo acierto para esos parámetros. Para una selección sin hipótesis de medibilidad se entiende que el acierto medible está contenido en el conjunto donde (3) vale para toda familia admisible. Los cierres son compactos pues en cada escala sólo se interpola en un número finito de nodos y las coordenadas de los cortes están acotadas.

En efecto por [185, (1)] cada $f$ dista a lo sumo $C E_R(q)$ de una curva del paisaje de déficit $\le a$. Por (2) sirve una de las geodésicas de borde, con costo adicional $r$ en curva y $\le d$ en posición. Recíprocamente a cada geodésica del grafo se le aplica (2) y se escoge una cadena del nodo correspondiente, a distancia $\le r+C E_R(q)$ de la geodésica del nodo. Esto prueba (3). En la segunda inclusión sólo se han necesitado las cadenas de la malla. En particular no se ha deducido optimalidad exacta de una comparación de valores con tolerancia.

Para $q\to0$ se puede tomar $a^{1/5}\le r\le1$ y $d=a^{2/3}r^{-1/3}$ para $a$ pequeño. El costo en (1) se acota por $C_B \log^{C_B}(2/a)a^{1/3}r^{-5/3}$. Para $q=O(R^{-3})$, $r=R^{-1/2}$, $d=R^{-11/6}$, la distancia es a lo sumo $C R^{-1/2}$ con probabilidad de fallo $\le C R^{-1/6}\log^C(2+R)$. Tomando en cambio $r=R^{-3/8}$, $d=R^{-15/8}$, se obtiene el exponente $3/8$ tanto para la distancia como para la probabilidad salvo logaritmos. El acoplamiento conserva simultáneamente la aproximación de alturas de [87, (1)].

### 4. Comparación con la línea a densidad fija

Se cotejó el tomo II de densidad fija, archivo `../avances/objetivo_2/manuscrito_paisaje.md`, versión del 14 de diciembre consultada con prefijo SHA-256 `08402d919997f285`, caps. 32 §4 y 45 §1, y `../avances/objetivo_2/paisaje/revision.md`, `fd6cfdfdbc8191df`, §§4, 9, 14. Las revisiones son favorables a esos pasos bajo los supuestos de los capítulos. Allí se usa (CU) en compactos interiores. En el cap. 32 se consideran listas finitas de puntas fijas, y en el cap. 45 hay una cota cualitativa sobre tres caminos, con calibración de los exteriores, para excluir estrellas al pasar al límite. Este último paso y la distinción entre órdenes estricto y amplio sugieren el test de §2. En nuestra prueba las tres curvas ya están en el paisaje. Las dos exteriores tienen el mismo destino y la central puede perder premio. Se usa la normalización parabólica $-(y-x)^2/(t-s)$ y las ventanas se reescalan por $h^{2/3}$ en espacio y $h^{1/3}$ en premio. La ausencia cualitativa de tres brazos en un tiempo determinista no basta para la suma en (1).

No se emplea ninguna constante de esos capítulos, ni la deducción discreta de la ausencia de tres ramas. La única aproximación de OSBD en (3) viene de [185] con los cuantificadores allí probados. En particular son uniformes las constantes para $K\le\ell^\nu$ con $\nu$ fijo, de modo que en la escala física $K/T=1/\ell\downarrow0$ no se requiere una extrapolación desde compactos interiores. La ventana puede escogerse para cada exponente fijo $0<a_{\rm eje}<1$ tomando $\nu>a_{\rm eje}/(1-a_{\rm eje})$, $\nu\ge1$. La demostración no usa resultados de la línea superior que remitan a [130] o [204].

---

<a id="capitulo-207"></a>

## [207] Un cambio de parámetro para toda la trayectoria

Usamos el control de dos alternativas de [206] para alinear los saltos en la topología $J_1$. La selección discreta se construye por un argumento de cortes enteramente en los relojes originales.

### 1. Enunciado

Sean $s<t$ deterministas, una punta espacial fija determinista y la otra, $\xi$, recorriendo un intervalo determinista $I$ como en [206]. Escribimos $\Gamma_\xi^+$ para la versión de [205] continua por la derecha en $\xi$ con valores en $C([s,t])$. Si se varía el destino, se usa el último párrafo de [205]. Interesa la siguiente distancia que induce la topología $J_1$ sobre las funciones continuas a derecha con límites a izquierda,
$$
       d_{J}(F,G)=\inf_\lambda\max\left\{
                     \|\lambda-\operatorname{id}\|_\infty,
                        \sup_{\xi\in I}\|F(\xi)-G(\lambda(\xi))\|
                                        \right\},
$$
con el ínfimo sobre biyecciones crecientes de $I$ y norma uniforme en $[s,t]$.

En los relojes ordinarios de [184, §1] tomamos OSBD con inclusión $(u,v]$ de las puntas físicas, sin cambiar de columnas $i=\lfloor Ks\rfloor$, $j=\lfloor Kt\rfloor$. Se permiten en la punta móvil tiempos físicos no decrecientes, continuos a derecha en $\xi$, dentro del margen de [184], lo cual incluye los pisos y los pisos más un paso. El tiempo de la otra punta debe ser el mismo en toda la familia. Para cada elección se fija $\tau$ de [184]. Consideramos dos situaciones.

* Varía el origen y se usa la semilla.
* Varía el destino y se fija cualquier perfil entre semilla y plano. El perfil puede usar los relojes pero debe ser el mismo para todos los valores de $\xi$.

En ambas se puede elegir en cada caja una cadena óptima exacta con cortes tales que la interpolación corregida $F_K(\xi)$ de [185] sea continua por la derecha con límites a izquierda y, en el acoplamiento de [185],
$$
       \Pr\{d_J(\Gamma^+,F_K)>C R^{-3/8}\}
                        \le C R^{-3/8}\log^C(2+R).                \tag{1}
$$
Las constantes se toman para $B,B_0,\nu$ fijos y $R=K^\epsilon$ como en [184]. Fijados de antemano los tiempos, la punta inmóvil en coordenadas del paisaje y el intervalo $I$, se puede tener simultáneamente para todas las elecciones discretas indicadas en cada situación, en el sentido de una cota en un evento común, con una $\lambda$ por elección. El resultado es conjunto con el campo de [87, (1)]. Aquí y en adelante, en falta de acceso o de un óptimo no vacío para algún parámetro se completa la familia entera por las rectas entre las puntas, en un evento de probabilidad $O(R^{-100})$ por [184, (1)]. Para tratar parámetros aleatorios suponemos medibles los datos. Si se quiere la versión por la izquierda de una familia con el otro convenio de inclusión, basta considerar por separado los límites laterales según se explica en §4.

### 2. Selección discreta

Casi seguramente las marcas en columnas distintas no coinciden y las cajas en prueba consultan una lista finita. Tomamos $K$ grande para tener $j>i$. Sea $p$ la primera columna en que se toma una marca. El mayor premio inicial compatible con ella es
$$
       A_p=\max\{G_p,G_{p-1}\},\quad
       G_p=G(p-i+1),\quad G_{i-1}=-\infty .
$$
En efecto se entra en $p$ desde $p-1$ o desde $p$, y a partir de allí se visita cada columna hasta $j$, por [59, §2]. Un óptimo no vacío toma ese premio. Desempatamos la procedencia inicial por el índice menor.

Representamos una cadena por
$$
          u=v_{i-1}\le v_i\le\cdots\le v_j=v.
$$
En $r<j$ tomamos $v_r=u$ si $r<p$ y en otro caso el tiempo de la última marca tomada en $r$. Llamemos normales a estos cortes. Para un óptimo todas las marcas de $r$ en $(v_{r-1},v_r]$ se toman, pues una que faltase se podría añadir sin violar el orden. Este convenio realiza cortes admisibles para [185], incluso en las columnas iniciales omitidas. Entre los óptimos no vacíos escogemos el vector normal mínimo en orden lexicográfico. Su existencia se sigue por finitud. Veremos que este vector crece coordenada a coordenada al aumentar la punta móvil.

Dados dos parámetros en orden creciente, formamos el mínimo y el máximo coordenada a coordenada de los cortes de sus óptimos. Tienen extremos los de la primera y segunda caja, respectivamente. Para cada $r$ la suma de ambos conteos de marcas se conserva. Es la diferencia de la suma de los conteos acumulados hasta los extremos derechos y la de los acumulados hasta los izquierdos, desde un tiempo común anterior. Si las dos cadenas debían visitar $r$ y la visitaban, siguen visitándola. En el mínimo basta mirar el intervalo original que termina antes, pues su inicio sólo se anticipa, y en el máximo el que comienza después, pues su final sólo se retrasa.

Si varía el origen con semilla, esto vale para todo $r>i$ y en $i$ cualquier conteo sirve. El premio inicial siempre es cero. Si varía el destino con $u$ común y primeros índices $p_1,p_2$, el mínimo tiene primer índice $\max(p_1,p_2)$ y el máximo tiene $\min(p_1,p_2)$. En efecto antes del último de los dos índices el mínimo sigue en $u$, y en todas las filas entre el primero inclusive y el último exclusive el máximo reproduce ambos cortes de la cadena que empezó antes en índice, pues la otra sigue en $u$. Cuando el primero es $j$ se aplica la propiedad de ambas visitas. Se conserva por tanto la suma de los premios iniciales. En los dos casos tenemos cadenas admisibles y la suma de los valores óptimos. Cada una es óptima en su caja. Sus cortes se pueden normalizar sin aumentarlos, usando las mismas marcas. El mínimo normalizado es coordenada a coordenada menor o igual al vector elegido para la primera caja. Por minimalidad lexicográfica coincide con él. Queda probado el orden.

Para tiempos móviles constantes por tramos el selector se obtiene por comparación finita. En general en cada vecindad derecha suficientemente pequeña no cambia la lista de marcas permitidas, por la convención $(u,v]$ y la continuidad a derecha con monotonía. El orden de los cortes normales tampoco varía allí, pues el tiempo $u$ precede estrictamente a todas las marcas de la lista. Los vectores tienen límites izquierdos por monotonía y son continuos por la derecha. La descripción prueba la medibilidad en parámetros fijos y con ella la del proceso, pues las evaluaciones en un denso numerable y el extremo derecho generan la estructura medible usual de $D$. La condición para usar la compleción en §1 también se detecta así, por la constancia local de la lista hacia la derecha.

Al restar $r\ell$ y dividir por $w$, el orden se conserva, y también tras interpolar pues los nodos de [185, §1] no varían con $\xi$. La corrección afín de esa nota es de norma $\le R^{-40}$. En consecuencia en el acierto
$$
     F_K(\xi)(b)\le F_K(\eta)(b)+2R^{-40}
                    \qquad(\xi\le\eta,\ s\le b\le t).            \tag{2}
$$
La corrección es a su vez continua a derecha con límites a izquierda en el parámetro.

### 3. Alinear las transiciones grandes

Usamos una partición uniforme de $I$, de paso $d_*\le d$, con $\lceil |I|/d\rceil$ celdas. Sean $P_i=\Gamma_{\xi_i}$ las geodésicas únicas de sus nodos, ordenadas punto a punto. Consideremos dos funciones $F,G$ de $I$ en $C([s,t])$, continuas por la derecha con límites a izquierda, tales que para un $b_0>0$ ambas cumplen (2) con error a lo sumo $b_0$ en lugar de $2R^{-40}$. En los nodos ambas distan a lo sumo $b_0$ de $P_i$ y dentro de cada celda distan a lo sumo $b_0$ de alguna de las dos curvas de borde. Supongamos que la última celda tiene $\|P_{i+1}-P_i\|\le 5 b_0$.

En cada celda con $\|P_{i+1}-P_i\|>5 b_0$ las dos bolas cerradas de radio $b_0$ están separadas. Pasar de la de la derecha a la de la izquierda es imposible, aplicando el orden con error en un tiempo de distancia máxima. Cada función hace entonces un único cambio de bola en $(\xi_i,\xi_{i+1}]$, con el valor en ese cambio dentro de la bola derecha. Esto se sigue de la continuidad a derecha y los valores de borde, y se refiere sólo al cambio de bola, no al resto de los saltos.

Hacemos coincidir los cambios de $F$ con los de $G$ mediante una $\lambda$ lineal por tramos que fija los extremos de $I$. Las fechas de cada lista están estrictamente ordenadas y son interiores, por la hipótesis sobre la última celda. Se tiene $\|\lambda-\operatorname{id}\|_\infty\le d_*$. En la misma celda las dos evaluaciones $F(\xi)$ y $G(\lambda(\xi))$ distan a lo sumo $7 b_0$, pues si hay transición grande las dos están del mismo lado de ella. Si están en celdas vecinas, ambas distan a lo sumo $6 b_0$ del borde común. En efecto, en la celda de la izquierda una transición grande ya debió ocurrir para la evaluación que queda en ella, por alineación y porque la otra evaluación ya alcanzó el borde común. En la derecha una transición grande aún no pudo ocurrir por el argumento inverso, pues es estrictamente posterior al borde común. Para una celda pequeña se suma $5b_0$ al radio. El paso uniforme permite siempre escoger celdas iguales o vecinas. Así
$$
                  d_J(F,G)\le\max(d_*,12 b_0).                    \tag{3}
$$

### 4. Aplicación y lados

Aplicamos [206, §§1–3] con $q=0$, $a=C R^{-3}$, $d=R^{-15/8}$, $r=R^{-3/8}$. Su prueba vale idénticamente para la punta final variable. En ese caso se intercambian los prefijos en el contacto y se usa la versión de [204, (1)] con la ventana chica al final. La transferencia en [185, (1)] tiene la misma orientación discreta de siempre.

Tomamos $F=\Gamma^+$, $G=F_K$. Las hipótesis de §3 se verifican con $b_0=r+C E_R(0)$ por [206, (2)], [185, (1)], [205, (1)] y (2) de esta nota, para $K$ grande. Para la última celda imponemos que su variación de borde no exceda $5 b_0$, con fallo adicional $\le C d/r$ por [196, (1)]. Es menor que el orden del error de [206]. Se sigue (1) de (3). También se pueden tomar listas finitas de los dos tipos de familias con el mismo campo y con cambios de parámetro separados.

Si los tiempos móviles son continuos a izquierda y se usa $[u,v)$, la selección es continua a izquierda y tiene límites derechos por el mismo argumento de listas. En §2 basta hacer la selección y comparar en el orden lexicográfico de pares (tiempo, etiqueta), con etiqueta cero para las dos puntas físicas y uno para cada marca. Los cortes internos son la punta inicial o la última marca recogida en la columna correspondiente. En ese orden el intervalo abierto a izquierda y cerrado a derecha incluye exactamente las marcas físicas de $[u,v)$, y cada marca tomada es estrictamente posterior a la punta inicial. Esto prueba el orden (2) al olvidar las etiquetas, pues los cortes resultantes encierran las marcas como se pide en [185]. Con tiempo móvil no decreciente y continuo a izquierda se tiene constancia local de las listas a izquierda. Para comparar con $\Gamma^-$ se refleja el parámetro y se niegan ambas funciones, de modo que vuelven a ser continuas a derecha y ordenadas con el mismo error. Se aplica §3 imponiendo ahora la cota de variación a la primera celda. Así (1) vale también a izquierda con la correspondiente distancia.

### 5. Procedencia y alcance

Se empleó la idea del cambio lineal por tramos del cap. 42 §2 del tomo II de densidad fija, `../avances/objetivo_2/manuscrito_paisaje.md`, SHA-256 `08402d919997f285` abreviado, consulta del 14 de diciembre. Dictámenes favorables en `../avances/objetivo_2/paisaje/revision.md`, `fd6cfdfdbc8191df`, §§8 y 14. Allí se parametriza por una pendiente transformada y se consideran perfiles de equilibrio ordinario anclados con cambios exactos en ventanas espaciales. El control de dos cambios usa (CU) y pendientes en un compacto interior. Su formulación para el horizonte no da (1) al hacer tender $c$ a cero. En particular [205, (2)] excluye aquí una aproximación basada en la finitud del número de saltos de las trayectorias completas.

En §3 se demostró la variante determinista que sólo alinea cambios entre bolas separadas. No hay constantes de densidad en ese argumento. Todos los insumos estocásticos son de esta línea, con las escalas y uniformidad de [206, §4]. No se necesita un horizonte estacionario ni una transferencia cuya prueba use a su vez el resultado de esta nota. Tampoco se ha establecido orden para un perfil arbitrario cuando cambia el origen. Para ese caso [206] sigue dando el resultado del grafo.
