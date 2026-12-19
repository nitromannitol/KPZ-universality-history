# Revisión independiente de [343] · Anticoncentración con dos premios

**15 de diciembre de 2026 UTC. Dictamen favorable a la deducción de (1) desde [342, (1)].** Revisé [343, §§1–3](343_anticoncentracion_del_libre_con_premios_en_los_dos_extremos.md), SHA-256 `5a8ec9e37e632f404209d92908a23b16c8c952ba7b26a5251e97ff2e796d5afa`. Cotejé el cambio de §3 respecto de la versión que empezaba por `0d65c0172fceff2d`. La precisión sobre la subdivisión del premio tras el recorte resuelve mi única observación. No encontré una objeción pendiente.

Tomo como entrada [342, §1, (1)](342_anticoncentracion_de_una_entrada_arbitraria_con_un_nivel_en_la_cola.md) `9be1630a1aa1ab6e`, cuya prueba tiene auditoría separada. Verifiqué la reducción usando [341, §§1 y 3](341_cruces_canonicos_exactos_y_omisiones_con_extremos_moviles.md) `a312217bfff95b6e`, [07, §1, (B3)](07_tres_brazos.md) `8ccef29692a96d46`, [08, §§1–2, (2)](08_geometria_minima.md) `e290b22afb1755c4` y la convención de [02, §§1–2](02_induccion_cajas.md) `c96ff8c783388a64`. Son prefijos SHA-256. En [343] basta el mecanismo de recorte. No se precisa ninguna cota para el número de cruces distintos de un óptimo con premio.

## 1. Ley, elección de óptimos y alcance uniforme

Se fija la terna $(A,B,a)$, independiente en conjunto de los $n$ relojes de tasa uno. Los tres datos pueden depender entre sí. Se usa la ley producto original de esas filas. La afirmación uniforme da una constante común al prefijar los datos, incluso si sus magnitudes y el número finito de divisiones dependen de $\ell$. Por desintegración vale casi seguramente al condicionar en la terna aleatoria medible. El suceso con el nivel elegido después de observar el libre de las $n$ filas queda fuera del enunciado. También queda fuera un supremo de indicadores sobre todas las ubicaciones posibles de las dos celdas. El nivel real, los premios y $b$ carecen de restricciones de tamaño. Para $1+b\ge s_n$ basta la cota uno.

La separación inicial de $I$ y $J$ es estricta para $\ell$ grande por $w_n/(n\lambda)=O(n^{-1/3})$ y el grado logarítmico fijo. Si ambos premios tienen algún valor finito, $P$ y todos los $P_z$ son finitos. Se incluyen las dos caras de cada salto y los extremos cerrados en el orden de cortes. Las marcas y los puntos de división de ambos premios, incluyendo los dos extremos que se estén comparando, dan una palabra finita. En cada componente sin cambios se pueden retrasar cortes empatados hasta el extremo superior, preservando su orden. Se alcanzan los máximos y se seleccionan mediblemente los últimos cortes. No entra una unión probabilística sobre las divisiones de los premios.

Para una partición $t=(t_0,\ldots,t_{n'})$ de una caja de altura actual $n'$ y salida $z$, el premio antes de cobrar $B(z)$ es
$$
             A(t_0)+\sum_{i=1}^{n'}(N_i(t_i)-N_i(t_{i-1})),
$$
donde $N_i$ usa el lado indicado. Los mínimos y máximos coordenados de dos particiones óptimas con salidas $z_1\le z_2$ conservan juntas esta suma, incluido $A$ por simple permutación de las dos entradas. Ambas particiones resultantes son óptimas para sus respectivas salidas. Con salidas iguales existe por tanto un máximo coordenado de todos los óptimos. Con salidas distintas la partición máxima de las dos últimas canónicas tiene que coincidir con la de $z_2$. Esto prueba el orden, sin monotonía de $A$ y aun con huecos de valor $-\infty$.

## 2. Contacto y nivel exacto

Si el encuentro ocurre en el vértice de la fila $r$ y el tiempo con lado $t$, ambos prefijos son óptimos hasta ese vértice con el mismo premio $A$. Una mejora de valor se concatenaría con cada cola. Una demora de cualquier corte anterior a $r$ que mantuviera el valor contradiría la elección de último óptimo en el problema completo correspondiente. La misma razón vale para la entrada. Así coinciden los prefijos hasta el vértice. Si se parte una arista común se puede usar uno de sus extremos. Al partir en una fila se suma $N_r(t)-N_r(t_{r-1})$ antes y $N_r(t_r)-N_r(t)$ después. Esto también cubre un corte inmediato a una marca, sin añadirla dos veces. Un encuentro en la misma proyección real pero en lados opuestos no se usa como contacto.

Sean $k=\lfloor n'/2\rfloor$, $f=\lfloor n'/4\rfloor$ y $z$ un extremo prefijado. Para el contacto de $\pi_z$ con $\pi_y$ en $r>k$ se conserva el corte $v$ de $\pi_z$ al terminar la fila $k$. Defino
$$
 C(v)=\max_{x\in I}\{A(x)+L_{0,k}(x,v)\},\qquad
 D(v)=\max_{u\in J}\{L_{k,n'}(v,u)+B(u)\}.
$$
La optimalidad y la composición entre cortes fijos dan
$$
 P_z=C(v)+L_{k,n'}(v,z),\qquad P=C(v)+D(v).
$$
En la segunda igualdad se puede cambiar también la salida al reoptimizar. El nivel de [342] debe ser
$$
                  R_z(v)=a-D(v)+L_{k,n'}(v,z).
$$
En el contacto los dos términos de cola son finitos. Fuera de él se aplica la extensión por infinito escrita en [343] si alguno no es finito. Este nivel está definido como función de cualquier corte y las últimas $n'-k$ filas, además de los datos fijos. Es conjuntamente medible por las listas de marcas, los órdenes y los premios. No necesita conocer $y$ ni la entrada que gana. El caso $B(z)=-\infty$ está cubierto porque $P_z$ omite ese premio.

En cada uso de [342, (1)] las distancias $f,k-f,n'-k$ son al menos $n'/5$ para $\ell$ grande. La salida $z$ es determinista en la caja que se estima. Se descarta el indicador de contacto y de selección de la pieza antes de aplicar el lema. La cota de [342] integra también las filas posteriores a $k$, aunque el nivel pueda leerlas. No se aplica condicionada en esas filas ni en el corte $v$.

## 3. Falta de contacto y localización de las tres cadenas

Sea $d_0=\lceil\Lambda\rceil$, $h=\lfloor n/(16d_0)\rfloor$, $n'=n-jh$ para $0\le j<d_0$. Se tiene $n'-h\ge15n/16>k$ y $h\ge\ell^{c/2}$ eventualmente. Se puede usar el exponente $c/2$ para todas las alturas en los lemas de entrada. Los anchos originales siguen siendo $O(w_{n'})$ y $s_{n'}\asymp s_n$.

En una pieza de salidas $[z_-,z_+]$ con $z_-\le y\le z_+$, la ausencia de contacto con ambos flancos en las últimas $h$ filas obliga al orden estricto de los intervalos horizontales en cada fila del borde. En efecto ambos extremos del intervalo de la testigo caen entre los respectivos extremos de los dos flancos. Si los intervalos de los flancos se intersecaran, el intervalo de la testigo incluiría esa intersección. En particular las tres restricciones son disjuntas en marcas. Son óptimas libres entre sus propios extremos por sustitución, incluso si las tres entradas en $I$ son distintas. La lectura inversa invierte filas, tiempo y lados, por lo que cada arista de marca se sigue cobrando una vez. No hace falta que la imagen de una canónica siga siendo la de últimos cruces en el orden invertido.

Escribo $i_0,j_0$ para los centros de $I,J$ y $z_0$ para el de la pieza. Si $x\in I$, $u$ está en la pieza y $t$ es el corte al entrar al borde, [08, (2)] da con déficit cero
$$
 t=(1-h/n')u+(h/n')x+O(Kw_h).
$$
Se usa la pendiente efectiva $(u-x)/n'$ en un compacto ampliado. El error es simultáneo pues $h^{-1/3}\sqrt{\Lambda}=o(1)$. Centrando en $t_0=(1-h/n')z_0+(h/n')i_0$, se absorben $\delta w_h$ y $(h/n')w_n=O(w_h)$. La misma ventana determinista sirve para los tres cortes con la celda inicial entera.

Si $E_j=j_0-i_0-n'\lambda$, el desfase entre los centros en la banda invertida es
$$
 z_0-t_0-h\lambda=(h/n')(E_j+z_0-j_0).
$$
Para cada celda $U$ de la cubierta, de centro $u_0=t_0+O(Kw_h)$, la actualización del error en la parte retenida satisface
$$
 u_0-i_0-(n'-h)\lambda
       =(1-h/n')E_j+O(w_n+K w_h).
$$
Se elige por ejemplo una envolvente para $|E_j|$ sumando $j$ veces ese incremento a la cota inicial. Queda un único grado polilogarítmico independiente de $B_0$ porque $j\le d_0$. Esto justifica las pendientes comparables en todos los pasos, el margen de $z$ para [342] y el desfase $O_{\log}(w_h)$ que permite [07]. El exponente de localización de [08] se toma sobre el compacto de pendientes ampliado, sin depender del desfase acumulado.

La condición ampliada de tres caminos entre la pieza y la ventana lee sólo las $h$ filas finales. Para [07, (B3)] se ajusta $w_h$ a $\lambda h^{2/3}$ por un factor constante, cambiando $\delta$ a una constante por $\delta$ y aumentando si hace falta el exponente permitido para su cota inferior. Con los márgenes precedentes la probabilidad cuesta $K\delta^{9/8}+O_D(\ell^{-D})$ para cada $D$ fijo, con grado de $K$ independiente de $B_0$. Las marcas en los extremos móviles se conservan por el intercambio de lados. Incluso una pérdida acotada de una marca en cada punta de cada cadena cabría en la tolerancia de [07].

## 4. Recorte exacto y condicionamiento

En el rango de la recursión $h\lambda/w_n\gtrsim n^{1/3}/\Lambda$ domina cualquier potencia fija de $\Lambda$. Se tiene $I<U<J$ para toda celda admisible de la cubierta y $\ell$ grande. En la nueva redacción de [343, §3] se subdivide $U$ en todos los tiempos de marca de las filas retiradas dentro de $U$, incluidos sus lados. Para dos cortes de la misma pieza y todo $u\in J$ se dispone de la misma palabra posterior hasta $u$. En consecuencia $B'$ es escalonado con un número finito de piezas, legible en el borde y los datos anteriores. La precisión importa porque puede desaparecer la primera marca de un óptimo al avanzar el corte de entrada sin que cambie la última.

Para $q=n'-h$ escribo
$$
 P^U=\max_{x\in I,\,t\in U}
              \{A(x)+L_{0,q}(x,t)+B'(t)\}.
$$
Se tiene $P^U\le P$ para cada $U$ por concatenación al mismo tiempo con lado. Si $U$ contiene el corte observado de $\pi_y$, al conservar su entrada, salida y corte se obtiene $P^U\ge P$. Por tanto se hereda el mismo evento de nivel, con $a$ y $b$ inalterados. Sólo se transfiere el valor. Se puede elegir de nuevo el último óptimo en el problema recortado.

Para una pieza determinista $p$ y su cubierta determinista $\mathcal U_p$, llamo $E_p$ al evento ampliado de tres brazos, y $\mathscr H$ a los relojes del borde, con los datos exteriores ya fijados. Tras quitar el fallo de localización la parte sin contacto se cubre por la unión de
$$
                  E_p\cap\{|P^U-a|\le b\},
                        \qquad U\in\mathcal U_p .
$$
Se han retirado la regularidad, la elección de la pieza ganadora, la condición de falta de contacto y la de que el corte efectivo pertenezca a $U$. El premio $B'$ comparte información con $E_p$. Para cada término se tiene, sin pedir independencia entre estos dos datos,
$$
  \mathbb E\!\left[
        {\bf1}_{E_p}\Pr\{|P^U-a|\le b\mid\mathscr H\}\right]
              \le \Pr(E_p)F_{j+1}.
$$
En efecto, dado el borde la ley de las primeras $q$ filas sigue siendo la original. El nuevo premio es un dato fijo de la clase permitida y la cota en la caja menor es uniforme sobre esa clase. Esto permite iterar tras cada recorte. En cambio, condicionar en que $U$ contenga el cruce ganador hubiese utilizado información de las filas todavía activas.

## 5. Costos y orden de elección

El número de piezas de un solo borde es $O(1+\Lambda^{2/3}/\delta)$ y por pieza hay dos extremos y $K$ celdas en la cubierta de $t_0$. Sólo el término de contacto paga una pérdida polilogarítmica que puede crecer en exponente con $B_0$. Para el término con recorte queda $K\delta^{-1}\delta^{9/8}=K\delta^{1/8}$. Los errores de localización y de [07] siguen siendo de potencia arbitraria después de estas uniones. No se suman las ubicaciones de los saltos de los premios.

Se fija primero una potencia de excepción que permita un error $o(1/s_n)$ en la ventana polinómica, los grados de localización y los desfases. Se elige luego $B_0$ para que $r=K\Lambda^{-B_0/8}\le\Lambda^{-2}$. Tomando el supremo de probabilidades sobre las celdas permitidas en cada paso, sobre premios y nivel prefijados, la iteración da
$$
 F_0\le
 \frac{K_{B_0} C_{\epsilon'}\ell^{\epsilon'}(1+b)/s_n+
                        O_D(\ell^{-D})}{1-r}+r^{d_0}.
$$
Aquí $F_{d_0}\le1$ y $r^{d_0}\le\exp(-2\Lambda\log\Lambda)$ es menor que toda potencia inversa. Eligiendo $0<\epsilon'<\epsilon$ se absorben los polilogaritmos restantes. El uso de un supremo de probabilidades evita la multiplicación de costos por el número de historias de recorte. Se obtiene [343, (1)] con el alcance indicado.

## 6. Búsqueda finita de contraejemplos

Como contraste de las identidades enumeré en memoria las $6^5=7776$ palabras sobre cinco filas con cinco aristas temporales, cada arista vacía o marcada en una de las cinco filas. Usé cortes $0,\ldots,5$ antes y después de cada arista, $I=\{0,1,2\}$, $J=\{3,4,5\}$, $k=2$ y las dos filas finales como borde. Para cada extremo permití los $26$ perfiles en $\{-\infty,0,1\}^3$ con al menos una entrada finita. Calculé los libres por programación dinámica sobre los cortes y los empates por el último vector, comparando también la propagación al cortar tras la tercera fila.

De las $5\,256\,576$ configuraciones, $1\,557\,476$ tuvieron empate en la salida y $502\,128$ quedaron sin contacto de la canónica ganadora con ambos flancos del intervalo de salidas. Se verificaron el orden, la igualdad de prefijos hasta los contactos, la separación en los casos sin contacto y la identidad de recorte. Para cada flanco tocado se comprobó (2), en total $6\,407\,372$ igualdades, de ellas $1\,306\,879$ con premio de salida $-\infty$ en ese flanco. No hubo fallos. Este contraste cubre identidades de palabras pequeñas. La cota asintótica y la lectura condicional se justifican en §§1–5.
