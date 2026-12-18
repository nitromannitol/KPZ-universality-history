# Admisibilidad antes de una ventana temporal

## 1. Enunciado y reducción

Usamos [cortes](cortes.md). Con las mismas condiciones que para (Admisibles), para algún $\beta>0$ en la lista sesgada temporal se tiene
$$
       \mathbb P_{\rm sesgo}\big\{\#\{0\le j<m:
                C_j\text{ no admisible a tiempo }s_{C_j}\}>m/5\big\}
                                    \le C b^{-\beta m}.
 \tag{AdmisiblesTiempo}
$$
Para $C=(a,a+R_j]$, la entrada consiste en los dos perfiles a tiempo $s_C$ centrados por la pendiente $\rho$, en coordenada $x_C$ de (CorteMovil) y unidades de altura $\sqrt{R_j}$, con ancla en la fila más próxima al centro y empate hacia abajo. Denotamos por $f^+,f^-$ esos perfiles. Usamos los tres requisitos de [muestreo §3](../microscopico/muestreo.md) con
$$
            D=2 b^{1/1000},\qquad L=2 b^{1/4000},\qquad d_0=d_*/2 ,
$$
donde $d_*$ es el umbral fijo de (Admisibles) espacial para el $b$ elegido. Es decir, $\left|f^\pm(x)\right|\le L(1+|x|)$, y el aumento de $f^--f^+$ en $[-D,D]$ es positivo y al menos $d_0$. Los cambios por constantes fijas no afectan las construcciones [entradas](../microscopico/entradas.md) a [empalme](../microscopico/empalmar.md), que fijan estos parámetros antes de las demás elecciones.

Por [cortes §2](cortes.md) basta trabajar con el sesgo espacial por la masa en $(-R_0,0]$ y una celda final elegida proporcionalmente a su masa al instante cero. En este modelo los antecesores espaciales son $(-a-R_j,-a]$ y sus cortes originales $-S_j$. En ellos se aplica (Admisibles) de [hijas](../microscopico/hijas.md) con los parámetros $D/2,L/2,d_*$. Mostraremos que salvo probabilidad $\le C b^{-m}$ bajo el sesgo espacial de la raíz, toda celda admisible de este modelo tiene entrada admisible en su correspondiente corte temporal. La prueba funciona a la vez en todo el árbol.

## 2. Cobrar pruebas anteriores a la observación

Abreviamos $N=R_0$. Un evento $F$ de los relojes desde $-t$ en adelante, con $t\ge N^{3/2}$, en la ley con densidad $Z_{(-N,0]}(0)/(\delta N)$, donde $Z$ aquí es la masa espacial en ese bloque, tiene costo
$$
       \le C \left(1+(t^{2/3}+\delta t)/N\right)^{1/4}
                                                    \mathbb P(F)^{1/4}.
 \tag{CobrarRaiz}
$$
En efecto se usa Cauchy–Schwarz, el segundo momento espacial $\le C\delta N^{3/2}$ y (Raro) de [bloque](../bloque.md) a tiempo cero en el suceso de masa positiva. En particular toda prueba de costo ordinario $\le C_p N^{-p}$ de cualquier orden, medida desde $-C N^{3/2}$ para $C$ fijo, conserva esa propiedad. Para pruebas que se extienden una duración aleatoria hacia atrás se sumarán por separado las cotas sobre los horizontes deterministas de su recubrimiento.

Primero, en toda celda del árbol y todas las filas $i$ con $|x_C(i,s_C)|\le N$ pedimos para los dos signos
$$
  \left| h_i^\pm(s_C)-h_{i-a}^\pm(-S_j)
                     +\rho a-v(\rho)a/c\right|\le N^{5/12}.
 \tag{MoverCorte}
$$
Se usan alturas con la misma ancla en la diferencia temporal. La identidad $x_C(i,s_C)=x_C(i-a,-S_j)$ es exacta porque $a$ es entero. Si $a=0$ la condición se cumple automáticamente.

Para $a>0$ es una comparación a distancia temporal $a/c\le N/c$ de un equilibrio con su perfil anterior. Damos los costos de las pruebas para usar (CobrarRaiz), pues no basta aplicar (TransporteRaro) con el evento de masa en un tiempo posterior. Para cada consulta fija usamos la demostración de [tiempo §§2–3](../unidades/tiempo.md), con tamaño $N$, $\epsilon=1/24$ y origen temporal $-S_j$ trasladando la fila. El cambio de la pendiente central $\rho+\delta/2$ a $\rho$ para el desplazamiento $a$ y tiempo $a/c$ cuesta $O(N\delta^2)$ por (CU). Los pisos, techos, accesos y conos cortos son pruebas desde $-S_j$ con costo ordinario de todo orden en $N^{-1}$. Los fallos en la localización de orígenes y la oscilación de la entrada se cubren por las pruebas de [celdas §3](../celdas.md). Específicamente, para cada índice $k\ge0$ usan relojes desde al menos
$$
                      -S_j-C\,2^k N^2
$$
en adelante y cuestan $\le C_p N^{-p}2^{-kp}$ en Poisson ordinario para todo $p$, por las tolerancias $N^{\epsilon/2}$ y $2^{k/12}$ de la prueba de (TransporteRaro). En la oscilación el horizonte es $\le C2^k N^{\epsilon/2}(N^{2/3+\epsilon})^{3/2}$, que cabe. Se permite aumentar $p$ antes de cualquier unión. Las cotas dan error $C N^{1/3+1/24}+O(1)\le N^{5/12}$ en el éxito. Con $t=N^{3/2}+C2^k N^2$ el factor previo en (CobrarRaiz) se acota por $C N 2^{k/4}$. Se suma en $k$ y en las consultas, en número polinómico pues hay $\le 2 b^m$ celdas y $O(N^2)$ filas por celda. Esto impone (MoverCorte) al costo solicitado.

## 3. Filas lejanas y conclusión

En cada corte temporal pedimos acotación para $|x|>N$ directamente, aunque la celda no sea admisible en el corte espacial. Si falla en $U\le |x|\le2U$, $U=2^i N$ con $i\ge0$, se requiere una oscilación del perfil centrado por su propia pendiente de al menos $c_1 U\sqrt{R_j}$ en radio $3U R_j$ alrededor del ancla. En efecto la deriva de la otra pendiente en las coordenadas y unidades de la celda es a lo sumo $|x|+1$ y $L$ es grande. Por [celdas §3](../celdas.md) el fallo se cubre por pruebas de costo $\le C_p U^{-p}2^{-kp}$ en cada índice $k\ge0$ a horizonte $\le C2^k U^2 S_j$ antes de $s_C$. Se usó parámetro proporcional a $\sqrt U$. Para aplicar (CobrarRaiz) basta tomar $t=(1+C2^k U^2)N^{3/2}$. El factor previo es $\le C 2^{k/4} U^{1/2}$ pues $\delta\sqrt N\le1$. Se suma en las celdas y en $i,k$ con costo de todo orden en $N^{-1}$.

Finalmente $R_j\ge N^{49/50}$ pues $N=n'b^{50m}$. En el éxito de (MoverCorte), al restar cada ancla y dividir por $\sqrt{R_j}$, la diferencia entre los datos anteriores y los nuevos es $\le2N^{5/12-49/100}=o(1)$ en $|x|\le N$, uniformemente en todos los niveles. Esto permite duplicar el margen de crecimiento lineal, y un aumento $\ge d_*$ en $[-D/2,D/2]$ conserva al menos $d_*/2$ en $[-D,D]$ desde $m$ grande. Incorporando el control lejano y la comparación de sesgos de §1 se obtiene (AdmisiblesTiempo).
