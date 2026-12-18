# Factorización uniforme sin cota sobre los conos físicos

**14 de diciembre de 2026. Objetivo B.** Cerramos la comparación de [305, (1)] en las unidades de [307]. Se omite la losa inicial de la exploración de [323] restando su deriva y se localizan los orígenes en dos problemas de equilibrio. El procedimiento permite distancias sin restricción respecto de $M$, incluso en esta estimación de factorización.

## 1. Estimación

Escribimos $M=c^{-1/2}$, $p=r(c)/M$, $j_p=v(r(c))$, $N=\log_2 n$ con $n$ la distancia en filas. Usamos [304, §1] para los pesos de contacto y las alturas físicas enteras a época cero. Para toda función acotada $\Phi$ de una lista finita de esas alturas, invariante por suma común, en filas de módulo a lo sumo $n^2$, sean $L_z$ sus costos Lipschitz por coordenada. Para $M,n$ suficientemente grandes,
$$
 \boxed{\displaystyle
  |\mathbb E(\mathcal I_{0n}\Phi)-\mathfrak m_n\mathbb E\Phi|
         \le C e^{-d N^{1/5}}
                \left(\|\Phi\|_\infty+M\sqrt n\sum_z L_z\right).}    \tag{1}
$$
No se exige cota sobre el número de argumentos. La esperanza aquí es ordinaria.

Partimos del esquema de `../avances/auditoria_kpz/prueba/51_factorizar.md`, f89b4836e4b2742a, líneas 2–52, con la revisión en `lecturas/parada.md`, 031c7d588cc22c4f, §5, y la ampliación de las listas verificada en `lecturas/browniano.md`, 6d142f9c97972021, línea 13, consultadas el 14 de diciembre. En el eje, la duración física a borrar es de orden $M^2 n^{2/5}$ y el alcance del cono crudo de tiempos posteriores puede costar un factor $M^2$ en la unión. El argumento siguiente sustituye ambas estimaciones utilizando [278], [282], [306]–[308] y [323].

## 2. Un test exterior

Normalicemos a uno o menos el paréntesis de (1). Tomamos $j_0=\lfloor 2N/5\rfloor$, el radio de [323] y la información $G_{j_0}$ de la celda del punto en [322]. Existe $\widehat\Phi$ medible en ese dato, de módulo $\le1$, con
$$
           \mathbb E_{\nu_n}|\Phi-\widehat\Phi|
                          \le C\exp(-d\log n/\log\log n).           \tag{2}
$$
Por [307, (1)] y [308, (7)] basta considerar los puntos $(i,u)$ en tiempo reducido tales que
$$
                     n\le-u\le n^2,\qquad |i-u|\le n^{3/2}.
$$
En efecto $T_n$ está entre $d n^{1/(2\Theta)}$ y $C n^{1/(2\theta)}$ y se toma el exponente de [308] suficientemente pequeño. La lista de celdas que pueden contener esos puntos en el índice dado es determinista de cardinal polinómico en $n$. Los cortes inferior y superior de sus recintos son épocas reducidas $t_-<t_+<0$ con $t_+-t_-=4S=O(n^{2/5})$ y $n/2\le-t_+\le2n^2$.

En cada una de esas celdas anclamos las alturas físicas a cero en la fila cero a época reducida $t_-$. Llamemos $h^-$ y $h^+$ a los perfiles en los cortes, con esa única ancla. Aquí el superíndice indica el corte. Para simular desde $t_+$ al presente se usa como entrada artificial
$$
                     \widehat h^+=h^-+j_p M^2(t_+-t_-)
$$
y se conservan todos los relojes posteriores a $t_+$. El test $\widehat\Phi$ es el de las alturas terminales así obtenidas en la celda observada. Si el test sólo está definido en alturas enteras, se lo extiende mediante
$$
 \widetilde\Phi(x)=\int_0^1\Phi(\lfloor x+u\mathbf1\rfloor)\,du .
$$
Conserva el acotamiento y los costos, pues la media de la distancia de los pisos de dos coordenadas es su distancia. Es invariante por sumas reales comunes por periodicidad del integrando en $u$. Para evaluarlo se puede por tanto omitir el sumando constante y mantener alturas enteras. Es exterior por la causalidad de [306] y la invariancia por suma común. Fuera de la lista lo ponemos a cero.

Para cada celda determinista de la lista, en la **ley ordinaria**, los dos perfiles de entrada a $t_+$ tienen incrementos de equilibrio y son conjuntamente independientes de los relojes posteriores a ese corte. No es preciso que sean independientes entre sí. Para cada destino $|y|\le n^2$, en cada evolución todos los orígenes óptimos a $t_+$ están en filas de módulo $\le n^4$ salvo costo $O_h(n^{-h})$ para todo $h>0$ fijo. En efecto por [282, (4)] a paso $1/(2B_{-t_+})$ y [307, (1)] están concentrados alrededor de $y+t_+$ en radio $R_{-t_+}\le C n^{4\Theta}$ con cola de todo orden fijo. La constante aditiva y el posible reanclaje del perfil no afectan la elección.

Para cada $|z|\le n^4$, por [278, (1)] a duración física $4M^2S$,
$$
                     \|h_z^+-\widehat h_z^+\|_l
                                  \le C_l M n^{1/5} .
$$
Por tanto salvo costo $O_h(n^{-h})$ uniforme al aumentar $l$, la diferencia absoluta es $\le M n^{9/20}/2$ en todas esas filas. Se une en las celdas de la lista y en las filas de entrada y destino, pagando también los fallos de localización. En el éxito la diferencia de alturas terminales con el ancla indicada es $\le M n^{9/20}/2$ para todas las celdas y destinos. Basta comparar los dos máximos restringidos al mismo intervalo de orígenes. Esto prueba que la probabilidad ordinaria del evento común
$$
            \mathcal A=\left\{\max_{C\text{ de la lista},\ |y|\le n^2}
                  |\text{diferencia terminal en }C,y|>M n^{9/20}/2\right\}
$$
es $\le C_h n^{-h}$.

En la ley marcada consideremos en la celda del punto de la lista una diferencia terminal absoluta $>M n^{9/20}$. Para usar [306, (3)] con $l=\lceil N\rceil$ verificamos la implicación a $\mathcal A$ en el corte $m_i+k_i\le l$. Las operaciones quedan entre los dos cortes por los márgenes de [318, §5]. Preservan el ancla, el perfil inferior y los relojes posteriores al corte superior. La contracción conserva el estado al tiempo de la prueba antes de las inserciones. La primera inserción se puede tomar justo antes de la segunda por vaciamiento de las filas necesarias en [306, §2]. La primera altura cambia en $f_i$ y la de la fila $i+1$ en a lo sumo $f_{i+1}+f_i\le l$ en total por la regla del máximo. Desde allí la diferencia uniforme no aumenta por contracción de la evolución por máximos. Por tanto la entrada artificial da las mismas alturas terminales que antes de las operaciones y las reales cambian en a lo sumo $l$. Para $n$ grande sigue una diferencia $>M n^{9/20}/2$ en una celda de la lista. No se precisó transferir los orígenes de los ganadores, que podrían cambiar.

Por [306, (3)] y $\mathfrak m_n\ge1/2$ el costo marcado de ese fallo en la lista es $\le C e^{-dN}$ usando por ejemplo $h=2$. En el éxito,
$$
          |\Phi-\widehat\Phi|\le M n^{9/20}\sum_z L_z\le n^{-1/20}.
$$
Junto con [308, (7)] esto demuestra (2).

## 3. Factorizar y retirar el sesgo

Por [323, (1)] y (2),
$$
 \begin{aligned}
 |\operatorname{Cov}_{\nu_n}(Z_*,\Phi)|
  &\le\mathbb E_{\nu_n}|g_{j_0}-\mathbb E_{\nu_n} Z_*|
                          +\mathbb E_{\nu_n}|\Phi-\widehat\Phi|\\
  &\le C e^{-d N^{1/5}} .
 \end{aligned}
$$
En el sumando con $\widehat\Phi$ se condiciona en $G_{j_0}$, y en el otro basta $|Z_*-\mathbb E_{\nu_n} Z_*|\le1$. Por [304, (1)] para la función invariante y la definición de [306],
$$
       2\mathfrak m_n\mathbb E_{\nu_n}(Z_*\Phi)
          =\int B_{0n}\Phi\,d\lambda
          =j_p\mathbb E\Phi+O((M\sqrt n)^{-1}).
$$
Como $2\mathfrak m_n\mathbb E_{\nu_n}Z_*=j_p\ge1$ y $\mathfrak m_n\le C$, restar la covarianza da
$|\mathbb E_{\nu_n}\Phi-\mathbb E\Phi|\le C e^{-dN^{1/5}}$.
Se multiplica por $\mathfrak m_n$ y se reescala para obtener (1).

Finalmente para un precio físico $M_0 z$ con $z$ en cualquier compacto negativo tomamos $M=v'(M_0z)^{-1/2}\asymp M_0$ como en [307]. La estimación (1) y [323, (1)] sirven para ese mismo precio en la pareja de tamaños. El error exponencial en $N^{1/5}$ domina toda potencia inversa fija de $\log n$. Esto prueba las dos cotas de [305, (1)], en particular con $P_0=40$ en sus unidades. La exigencia de distancia mínima de potencia que queda en la aplicación de [304] no es necesaria para la factorización misma. $\square$
