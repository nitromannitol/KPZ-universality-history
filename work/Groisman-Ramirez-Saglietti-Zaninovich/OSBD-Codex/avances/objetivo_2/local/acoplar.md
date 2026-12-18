# El campo y la geodésica en un mismo acoplamiento

## 1. Variables

Usamos los datos de [leyes](leyes.md) y sus constantes $\sigma,\tau$. Para perfil extenso suponemos que la entrada, incluidos el error de redondeo y el perfil previo a ese error, es independiente del conjunto de relojes futuros. Medimos el campo en $\mathcal K_R^+=\mathcal K_R\cap\{s\ge0\}$ para $R>1$ fijo. Con semilla se puede usar toda $\mathcal K_R$. Denotamos por $E_T$ la interpolación en $[-R,R]$ de las alturas iniciales más $\rho i$, divididas por $\sigma B$ en $x_i=i/(\tau B^2)$, y por $E$ la función $F+\lambda\beta$ de (DatoLocal). En semilla omitimos esta coordenada y en la optimización continua permitimos sólo el origen cero a precio cero.

Sean $X_T$ de [leyes](leyes.md) y $Z_T$ cualquier trayectoria óptima interpolada como en [observables §2](observables.md), con $x_0=0$. En semilla se puede definir el camino nulo sin acceso. En el continuo escribimos
$$
      X=\max_x\{ E(x)+\mathcal L(x,0;0,1)\}
$$
y $Z$ para la geodésica del origen ganador al destino $(0,1)$. El paisaje se toma independiente del dato continuo. Para algún $\kappa>0$, poniendo $J=\exp(\kappa(\log T)^{1/40})$, hay un acoplamiento tal que
$$
 \mathbb P\left\{\left\|(\mathcal A_T,E_T,Z_T,X_T)
                     -(\mathcal L,E,Z,X)\right\|>J^{-1}\right\}
                                                  \le C J^{-1}.
 \tag{CampoCamino}
$$
La norma es el máximo de las uniformes en los compactos indicados, de la uniforme en $[0,1]$ y del módulo del valor. Se permiten los mismos rangos de pendientes, perturbaciones y constantes Lipschitz de [leyes](leyes.md). La referencia usa el mismo $F$ que la entrada discreta, incluso cuando varía en la familia.

## 2. Localización y unicidad en el continuo

Para no presuponer que el óptimo de un origen aleatorio es único, damos un argumento con todos los competidores. Tomemos primero el dato continuo fijo y $u$ grande. Permitimos orígenes de módulo $\le u^{1/32}$, o sólo el origen cero. Consideremos el mismo problema en una duración discreta auxiliar $T'$ que se envía a infinito dejando $u$ fijo. Redondeamos los orígenes hacia adentro, conservando aproximaciones de todos los puntos de la ventana, y muestreamos el dato continuo en esos sitios de la malla, con $\sigma (T')^{1/3}$ como unidad de precio y $\tau (T')^{2/3}$ como unidad de espacio. Para la semilla usamos su único par. No se necesita red entera en altura. El dato puede condicionarse al ser independiente. En la duración auxiliar fijamos una pendiente interior.

Para cada corte determinista de una lista finita, los valores óptimos obligados a pasar por una posición del corte en un compacto, y el valor sin esa obligación, se obtienen de una o dos hojas y el dato. Por (Paisaje) y la composición se puede pasar al continuo en los máximos sobre compactos, con la malla redondeada. El máximo sin obligación usa la hoja completa entre los tiempos cero y uno. Por tanto, si en el continuo hay dos geodésicas del problema recortado que en el corte distan más de $1/u$, entonces para cualquier $h_0>0$ en la aproximación hay dos caminos con pérdida menor que $h_0$ en unidades del precio y separación al menos $1/(2u)$ en unidades de espacio, con el paso por abiertos. Más precisamente se consideran dos puntos de corte en una caja fija con las desigualdades estrictas y se agota la recta por cajas crecientes después de la cota uniforme. En el tiempo inicial se usa sólo una hoja y se distinguen sus orígenes. En el final hay un único destino. Se pueden incluir las restricciones sobre orígenes en los supremos porque el dato en la ventana es continuo, o es la semilla.

Usamos (Franjas) de [franjas](franjas.md), en la duración auxiliar, con $h=h_0\sigma (T')^{1/3}$ y parámetro $u$. Para $u$ grande el radio físico es admisible porque $\tau u^{1/32}\le u^{1/16}$. Fijando primero $u$ y luego $h_0$ suficientemente pequeño, al hacer $T'\to\infty$ y después $h_0\downarrow0$ sólo queda el costo $C_p u^{-p}$ para cada $p$. El recorte en los orígenes pierde probabilidad $\le C e^{-c u^{3/32}}$ por la cota parabólica de la sección y el máximo browniano con deriva, como en [aplicaciones §1](../cuantitativo/aplicaciones.md). Se usa el valor en cero como testigo para el máximo y la misma elección de constantes que en el recorte discreto. Esto asegura existencia de un origen ganador. La existencia de geodésicas simultáneamente entre todas las puntas es la del paisaje dirigido de [Dauvergne, Ortmann y Virág, lema 13.2 y comienzo de la §13](https://arxiv.org/pdf/1812.00309#page=66). Enviando $u$ a infinito en cada corte racional y usando continuidad se obtiene unicidad de la trayectoria completa, incluido el origen. Se puede elegir por los máximos intermedios en esos cortes.

Necesitaremos un control simultáneo de su módulo. En el problema recortado de la duración auxiliar, el elegido discreto converge en posiciones de cualquier lista finita de tiempos al elegido continuo recortado. En efecto la unicidad para ese problema de radio **fijo** se obtiene repitiendo la prueba anterior con parámetro creciente y sin retirar el recorte. Hay ajuste de posiciones en las listas por (Cuerdas) a radio fijo, aumentando su parámetro, y las igualdades de composición en cada corte identifican todo límite. Aplicamos ahora (Cuerdas) con parámetro $u$, tiempo mínimo $T'/u^6$ y exponentes $1/16$ a la ventana de radio $u^{1/32}$. Por apertura en listas finitas y continuidad en el límite se sigue, retirando el recorte con el costo anterior, que salvo costo rápido en $u$,
$$
             \sup |Z|\le C u^{1/16},\qquad
              \sup_{|t-t'|\le u^{-6}}|Z(t)-Z(t')|
                                      \le C u^{1/16-4}.
 \tag{ModuloReferencia}
$$
Se pueden usar múltiplos fijos en la tolerancia temporal, ampliando la constante. Los costos son uniformes en la familia especificada porque (Franjas) y (Cuerdas) lo son y el paso a la referencia se hizo para cada dato por separado.


## 3. Redondear una partición de la geodésica

Sea $L_T$ de (PaisajeConTasa) en [campo](../campo/campo.md). Aplicamos ese acoplamiento a los relojes y el paisaje. Para la entrada, independientemente, se puede pedir que en $|x|\le L_T$ la distancia entre las entradas sea $\le L_T^{-5}$ salvo costo $O(L_T^{-10})$. En efecto para el equilibrio aplicamos (IBFuerte) de [aproximación del perfil](../campo/fuerte.md) a radio $\lceil 2\tau B^2 L_T\rceil$. La varianza del browniano una vez escalado es $\chi\tau/\sigma^2=2$. Se absorben el error de redondeo vertical $C_0/(\sigma B)$, el error Lipschitz y la oscilación browniana en una celda en el caso de interpolar. Para ver la última cota se usa reflexión y unión sobre $O(B^2L_T)$ celdas con umbral $L_T^{-5}/4$. Si hay componentes adicionales de la entrada, se completan por desintegración con sus leyes originales. En las otras entradas basta el control directo de las mismas oscilaciones.

Ponemos $u=L_T^\delta$ con $\delta>0$ pequeño. Se pueden restringir las dos optimizaciones a $|x|\le u^{1/32}$ salvo costo rápido en $u$. Para comparar a través de la frontera de esta ventana exigimos los recortes con la mitad del radio, lo que deja dentro los redondeos. Un origen de red $x_i$ se representa exactamente por la fila $i$ en $A_T$. Para el destino usamos $y_T=(m-cT)/(\tau B^2)$, corrigiendo el redondeo determinista dentro de una fila si hace falta. Por el acoplamiento, el cambio en el precio de extremos de la ventana, incluyendo la entrada, cuesta $\le 2L_T^{-5}$ al mantener coordenadas de red. Para pasar en el continuo de un origen real al más próximo de la red y de la salida cero a $y_T$ usamos (ModuloCuatro) de [cuatro variables](../campo/cuatro.md) a parámetro $n$ de [campo §4](../campo/campo.md), con $n^{1/200000}\asymp L_T$. En efecto las distancias $O(B^{-2})$ entran en la tolerancia espacial, dando costo $O(L_T^{-6})$. Las mismas cotas valen en el conjunto de las parejas sucesivas de una partición regular de $[0,1]$ en $k=\lceil u^6\rceil$ intervalos, para posiciones de módulo $\le C u^{1/16}$, pues $k\le L_T$ si $\delta<1/7$ y $T$ grande. Así $|X_T-X|\le C L_T^{-5}$ en el éxito, por las dos comparaciones de candidatos. La semilla no requiere comparar entradas.

Redondeamos en esos $k+1$ tiempos la geodésica continua a filas físicas, con origen y destino según el párrafo anterior. La concatenación de los $k$ puentes óptimos discretos es viable en el mismo éxito, pues (ModuloReferencia) asegura el radio de la comparación y (PaisajeConTasa) el acceso. Su precio, incluida la entrada, está a distancia $\le C k L_T^{-5}$ de $X$ por la igualdad de composición **a lo largo de la geodésica**. Así es un candidato del problema discreto recortado con tolerancia $h=C\sigma B k L_T^{-5}$ respecto del óptimo de ese problema.

En (Franjas) usamos $\epsilon=1/4$, parámetro $u$ y elegimos $\delta$ suficientemente pequeño para que $(1+h)/B\le u^{-A}$, $A$ el exponente de [franjas](franjas.md). Podemos pedir $A\ge40$. Se cumple el radio de aquella estimación incluso al pasar de las unidades con $\tau$ a las unidades sin esa constante. La probabilidad de que en algún punto de la partición haya dos candidatos separados por $B^2/u$ es
$$
            \le C_p k u^{-p}+C k u^4(u^2 u^{-A})^{3/4}
                                      \le C u^{-2}
$$
para $p$ grande. Es una cota en la ley original de OSBD, antes de imponer el acoplamiento. Para el ganador discreto se usa además (Cuerdas) con parámetros de (ModuloReferencia) en la duración $T$ con fallo rápido. Por lo tanto las dos trayectorias están a distancia $\le C/u$ en la malla temporal y en todo el intervalo por los módulos en las dos muestras. El campo interpolado tiene el mismo control en la caja fija por [campo §2](campo.md). Disminuyendo la constante del exponente de $J$ se obtiene (CampoCamino). En particular cualquier regla medible de desempate da la misma comparación.

