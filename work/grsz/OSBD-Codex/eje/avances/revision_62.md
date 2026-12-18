# Revisión independiente de la proyección por ocupación

**13 de diciembre de 2026. Dictamen favorable a [62, (1)](62_densidad_por_ocupacion.md) en altura finita y al descarte de la deducción uniforme.** Rehice las estimaciones para todos los óptimos, incluyendo empates, duraciones nulas en filas individuales y tiempos de entrada negativos. La proyección con estas bandas da una densidad acotada por $C m^{1/6}$. La primera pérdida que impide deducir una constante absoluta por esta vía está en el volumen de la banda central. La pérdida afecta la estimación y deja abierta por sí sola la magnitud de la densidad verdadera.

## 1. Ley y normalización

Fijé perfiles semicontinuos superiores con máximos reales y usé la ley de los $m$ movimientos brownianos estándar de dos lados de [28, (1)](28_suavizado_browniano.md). Si $h=2x_*m^{-1/3}$, $\tau=1+2(y_*-x_*)m^{-1/3}$ y $(x',y')=((x-x_*)/\tau,(y-y_*)/\tau)$, los procesos
$$
       B'_j(s)=\frac{B_j(h+\tau s)-B_j(h)}{\sqrt{\tau}}
$$
vuelven a tener esa ley. Para su núcleo $P'_m$ resulta exactamente
$$
 P_m(x,y)=\sqrt{\tau}P'_m(x',y')
     -m^{2/3}(\sqrt{\tau}-1)^2
     +2m^{1/3}(\sqrt{\tau}-\tau)(y'-x').
$$
El último término se reparte entre perfiles. Al dividir por $\sqrt\tau$ la anchura pasa a $u/\sqrt\tau\le\sqrt2\,u$. Aunque el término lineal crezca con $m$, sólo se exige que los máximos de los perfiles transformados sean reales. No interviene su tamaño. Las dos semilongitudes pasan a ser $\le1$. En estas coordenadas basta $m\ge4096$ para que toda trayectoria atraviese $J=[1/4,3/4]$.

La optimización se puede tomar sobre el compacto de puntas en $[-1,1]^2$ y cortes ordenados entre ellas. El peso es semicontinuo superior y por lo menos una trayectoria tiene peso finito. Variar los movimientos en norma uniforme en el intervalo abarcador cambia el máximo a lo sumo en $2m^{7/6}$ veces el máximo error por fila. La misma continuidad vale para cualquier restricción fija de los parámetros sobre la que algún peso sea finito. En caso contrario el valor es idénticamente $-\infty$.

## 2. Un solo control de ocupación para todas las puntas

Para la diagonal $x=y=a$ se traslada $2a m^{-1/3}$ y queda duración uno. Con filas numeradas según el recorrido, fijar el corte $i$ en tiempo trasladado $w$ separa las primeras $i$ filas y las $m-i$ restantes. En estas últimas se invierten tanto el orden de filas como el tiempo, con procesos $B(1)-B(1-s)$ después de la traslación. Para todos los $w\in[0,1]$ simultáneamente, el óptimo con ese corte tiene como peso sin centrar la suma de las primeras líneas de dos melones independientes en $w$ y $1-w$. Esto se obtiene de la definición de $WB$ y de [Dauvergne, Ortmann y Virág (DOV), (16), p. 21](https://arxiv.org/pdf/1812.00309v7#page=21) para una trayectoria. Basta esa identidad funcional. No interviene una construcción por condicionamiento a evitar intersecciones.

Cada corte de un óptimo pertenece al conjunto de maximizadores de esa suma. [DOV, Lema 9.3, p. 47](https://arxiv.org/pdf/1812.00309v7#page=47) controla la salida de **algún** maximizador del intervalo cerrado centrado en $i/m$, uniformemente en $1\le i<m$. Con radio de parámetro $z/2$, el radio físico es estrictamente menor que $zm^{-1/3}$ por el factor $\min(i/m,1-i/m)^{1/3}$. Se obtiene [62, (3)] con el signo $\ge$ aun si hubiera empates en el borde.

Para dos trayectorias con entradas y salidas ordenadas, en cada corte el mínimo y el máximo sólo permutan las dos evaluaciones de cada movimiento en ese corte. Ambos vectores son ordenados y la suma de pesos queda fija. Si los originales son óptimos, las dos desigualdades de optimalidad tienen que ser igualdades. En cada diagonal, para obtener un óptimo mínimo se toma por coordenada un óptimo con esa coordenada mínima, existente por compacidad, y luego el mínimo de la familia finita. Se procede igual con el máximo. Las coordenadas extremas son medibles, pues el suceso de que alguna óptima tenga la coordenada en una semirrecta cerrada se reconoce por igualdad de dos óptimos en compactos fijos. Comparar con estas extremas encierra a toda óptima de cualquier par de puntas del cuadrado. La comparación es determinista para toda realización continua.

Escribo $t_i^+$ para los cortes de la máxima diagonal de $a=1$ y $t_i^-$ para los de la mínima de $a=-1$. Para $s\in J$, $r\ge4$ pongo $q=m^{-1/3}$. Si una trayectoria óptima con puntas del cuadrado pasa en su fila $j$ por $s>j/m+rq$, entonces $j\le i=\lfloor m(s-rq)\rfloor<m$ y el corte superior extremo satisface
$$
        t_i^+ - (i/m+2q)\ \ge\ s-i/m-2q\ \ge\ (r-2)q.
$$
Si pasa por $s<(j-1)/m-rq$, se tiene $1\le i=\lceil m(s+rq)\rceil\le j-1$ y
$$
        (i/m-2q)-t_i^-\ \ge\ i/m-2q-s\ \ge\ (r-2)q .
$$
En cada caso $i$ sólo depende de $s,m,r$. Cuando el índice sale de rango el caso correspondiente es imposible. Se integran los indicadores de la unión de ambas desviaciones sobre $J$. Los instantes de corte y las filas de duración cero tienen medida temporal cero para cada trayectoria, de modo que la integral domina $1/2-O_{D(r)}$ simultáneamente. Tonelli y $r-2\ge r/2$ prueban [62, (2)]. Una unión previa sobre todos los índices habría introducido una pérdida innecesaria.

## 3. Proyección, selección y ley de la normal

Para conjuntos borelianos $D_j\subset J$ las primitivas $A_j(t)=\int_0^t{\bf1}_{D_j}(s)\,ds$ son Lipschitz. Por ello $O_D=\sum_j(A_j(t_j)-A_j(t_{j-1}))$ es continua en los cortes y puntas. Imponer $O_D\ge a$ da una restricción compacta como en §1. Si $V_D>0$, la coordenada $Z$ de [62, §3] es normal estándar y $\operatorname{Cov}(B_j(t),Z)=A_j(t)/\sqrt{V_D}$ incluso para $t<0$, donde ambos lados se anulan. La independencia del resto se obtiene primero en conjuntos finitos de tiempos y luego por continuidad.

Fijo el resto, cada trayectoria de puntuación real tiene una recta de pendiente $\sigma=m^{1/6}O_D/\sqrt{V_D}$. Para óptimas en $z_1<z_2$, sumar las dos desigualdades de comparación da $(z_2-z_1)(\sigma_2-\sigma_1)\ge0$. Así, basta una óptima testigo en $z_1$ de ocupación $\ge a$ para que todas las óptimas en $z_2$ cumplan ese umbral. El suceso $E_D(a)$ es una semirrecta superior $H$ posiblemente vacía o total, determinada por el resto. En ella dos valores de $Z$ que den máximos en el intervalo de prueba distan a lo sumo $u\sqrt{V_D}/(a m^{1/6})$.

**Precisión editorial en [62, §3].** El supremo usado es el de la densidad original $\phi$ restringida a $H$, sin dividir por la probabilidad de $H$. La densidad condicional dada la pertenencia a $H$ no satisface esa cota. Para origen $z\ge0$ de la semirrecta y $\gamma$ la medida normal estándar,
$$
 \gamma(H)\ge\phi(z+1),\qquad
 \frac{\phi(z)^2}{\phi(z+1)}
    =(2\pi)^{-1/2}e^{-z^2/2+z+1/2}\le C.
$$
Para origen negativo basta $\gamma(H)\ge1/2$. Esto permite multiplicar el diámetro por $C\sqrt{\gamma(H)}$. Al promediar sólo se usa $\mathbb E\sqrt{\gamma(H)}\le\sqrt{\Pr(E_D(a))}$. Se obtiene [62, (4)] sin condicionar después de seleccionar la trayectoria ni requerir unicidad.

## 4. Balance de potencias y alcance

Las bandas disjuntas cubren $J$ en cada fila y $\sum_{k\ge0} a_k=\pi^2/48<1/2$. Una banda de volumen cero no puede servir de testigo. Para $k\ge1$, el testigo de $E_{D^k}(a_k)$ ocupa fuera de $D(r_{k-1})$ un tiempo al menos $a_k$. Por §2 y Markov, el factor de probabilidad en [62, (4)] es a lo sumo $C a_k^{-1/2}\exp(-c r_{k-1}^{3/4})$. Se suma junto al factor $a_k^{-1}\sqrt{r_k}\,m^{1/6}$, y la serie converge. Para $k=0$ basta la cota de probabilidad uno. Las probabilidades de todos los intervalos quedan dominadas por $C m^{1/6}$ veces su longitud, de donde se obtiene también la afirmación sobre la densidad.

En efecto, cada fila aporta a lo sumo $1/m+2r_km^{-1/3}$ al volumen. En la banda central, para $m$ suficientemente grande las filas con $j/m\in[3/8,5/8]$ aportan cada una al menos $r_0m^{-1/3}$. Por tanto
$$
       V_{D^0}\asymp m^{2/3},\qquad
       \frac{\sqrt{V_{D^0}}}{m^{1/6}}\asymp m^{1/6}.
$$
Esto identifica la primera estimación inválida de la estrategia uniforme descartada. Con $D_j=J$ para todas las filas el mismo cociente sería de orden $m^{1/3}$. Ninguno de estos cálculos da una minoración de la densidad del máximo.

Finalmente, las restricciones a intervalos cerrados conservan la semicontinuidad superior. Se omiten las de máximo $-\infty$ y se suman a lo sumo $(1+\lceil R\rceil)^2$ estimaciones bajo la condición local sobre los centros. Para datos aleatorios se fija su realización antes de muestrear el núcleo, o se condiciona por independencia conjunta. La cota se refiere a cada ley así fijada. El control simultáneo de §2 se refiere a las trayectorias y no autoriza adaptar los perfiles al núcleo en §3.
