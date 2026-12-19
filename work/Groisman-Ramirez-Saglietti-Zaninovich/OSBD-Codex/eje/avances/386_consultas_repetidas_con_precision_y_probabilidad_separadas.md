# Consultas repetidas con precisión y probabilidad separadas

**15 de diciembre de 2026. Objetivo B.** Comparamos listas deterministas en una lámina con una precisión de potencia y una probabilidad de fallo exponencial. Para una búsqueda adaptativa importa que el exponente de fallo pueda crecer como el número de orígenes, incluso si cada uno se combina con muchos destinos. Usaremos la comparación de una entrada para controlar columnas enteras y reservaremos la inclinación simultánea de varias curvas para capturar las dependencias entre columnas.

## 1. Enunciado

Sean $A,R$ como en [382], con horizonte reducido $K$ y unidades exactas. Tomemos $n$ grande, $b,J>0$ fijos, $1\le h\le n^b$ y una lista de $m\le n^b$ pares deterministas de coordenadas de módulo $\le n^b$. Sean $x_1<\cdots<x_k$ sus orígenes distintos, $1\le k\le m$, $y_e$ el destino de la consulta $e$, $i(e)$ su índice de origen y
$$
             D=1+\max_e|x_{i(e)}-y_e|,\qquad
             E_0=k^3+k^2(h+D^3).
$$

**Proposición.** Existe $C$ según $b,J,c_0$ tal que si
$$
                        \log\log K\ge C(\log n)^4 E_0,             \tag{1}
$$
las dos listas de respuestas con piso admiten un acoplamiento con
$$
      \Pr\left\{\max_e|A^+(x_{i(e)};y_e)-R(x_{i(e)};y_e)|>n^{-J}\right\}
                              \le e^{-h}.                         \tag{2}
$$
También vale con el crudo contando la falta de acceso como fallo. Se admiten fases deterministas y $0<c\le c_0<1$. Se puede usar el número de destinos distintos en lugar del de orígenes. No se concluye por ahora nada para listas aleatorias consultadas según las respuestas.

El argumento combina [377]–[378] y [381]–[384] con el costo por filas de N323, `../avances/auditoria_kpz/alternativas/cuspides.md`, versión 4ed9301e1474127a, §§1–6 leídos el 15 de diciembre. El intento de esa versión se refería a compactos interiores y a un costo de potencia en distancia acotada Lipschitz. Lo usamos como idea, sin depender de su revisión. De allí tomamos la separación de tramos que pasaron el pico y la suma armónica. Aquí mantenemos las derivas originales entre cero y uno, usamos una ventana mucho mayor y separamos el precio de la precisión del precio del fallo. Rehacemos las estimaciones. No utilizamos [385].

## 2. Columnas y reflexión

Escribamos
$$
                   U=(\log K)^{1/400},\qquad N=U^4.
$$
En particular $K\ge\exp(N^{50})$. Para todo $|y|\le n^b$, la columna $A^+(\cdot;y)$ sobre $[-U,U]$ se puede acoplar con la correspondiente de $R$ a costo en primera norma del supremo
$$
                             \le C U^{-2}.                        \tag{3}
$$
En efecto reflejamos el tiempo respecto del medio de la losa y negamos las filas, con los mismos relojes reflejados para todas las parejas. Si $i,j$ son las filas originales y $j>i+1$, vale la identidad de los dos máximos de [288, §2], incluyendo el piso. Esta condición rige en toda la ventana pues $K\gg U K^{2/3}$ y $n^b\le U$. El campo reflejado a argumentos $(-y;-x)$ tiene fase $\{-\theta-K\}$. Tras sumar el entero común $\lfloor-\theta-K\rfloor$ a sus filas se obtienen las partes enteras de los negativos de los argumentos originales de los pisos finales e iniciales respectivamente. Esto da $-j,-i$ a una fila de error. Usando las primeras opciones de la identidad con el mismo centro de avance y las perturbaciones de filas, el cambio en las alturas normalizadas queda dominado por una constante por la suma de los módulos espaciales de ambos campos con piso a distancias $3/(\omega K^{2/3})$, más $C/B$ por los centros, $B=K^{1/3}$. Esto también controla el cambio de una opción por el máximo de ambas. Por [383] la primera norma cuesta $\le C U^{-10}$ para $K$ grande.

En la orientación reflejada se aplica [384, (1)] a la espiga de nivel cero en $-y$, con el $N$ indicado. Para retirar el recorte se usa [383] a radio $2U$. La forma allí cuesta $O(U^2)$ y la fluctuación tiene normas fijas $\le C_q U^{1/8}$. Las colas más allá de $U^4$ cuestan en primera norma $\le C U^{-10}$ tomando orden grande. El fallo de acceso se paga por la exponencial de [383] con el recorte y el momento segundo del supremo con piso. La ley de la referencia vuelve a la original por [Dauvergne, Ortmann y Virág, lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=54) y estacionariedad temporal. Esto prueba (3). Al tener que comparar listas mediante reflexión después de demostrar (2), basta el costo de reflexión inicial sin el recambio por la espiga. Las leyes se pueden empalmar por los valores en el espacio separable con las particiones y sus reflexiones. Se admiten los puntos sueltos en las fronteras.

## 3. Pruebas de acciones

Sea $B_j$ la familia de curvas de [378] para los $k$ orígenes con derivas $j/(k+1)$. Usaremos
$$
      Z_{P,e}=(P U_{i(e)}^B)(y_e),\qquad P=A,R.
$$
Son finitas casi seguramente, incluso en OSBD por [381, §5]. Si $u$ es el parámetro de [377] y $n^b\le u$, rige el error de [377, (2)] con $m^4$ en lugar de $k^4$. Para verificarlo tomamos por cada consulta su propio $G_e$, máximo y conjunto activo $E_e$ de [377, §2]. En el pegado de §3 las consultas de la misma curva copian exactamente los mismos incrementos y nunca entran en conflicto. Los conflictos entre consultas de curvas distintas se pagan por parejas de consultas con el orden de **curvas**, usando la elevación del dato de índice menor y su destino. Los cálculos de [377, §§4–5] sólo requieren para esa pareja la proyección de dos curvas distintas y el destino de la menor. Por tanto el costo de la unión lleva $m^2$, y Taylor se aplica a los $m$ argumentos con precio $m^2$ al segundo orden. En el término lineal de comparación hay a lo sumo $m$ sumandos. No se necesita invariancia de una pareja de derivas iguales.

En consecuencia para $\epsilon=1/12$, el entero $n_0=\lfloor(\log K)^{1/202}\rfloor$ en lugar de $n$ en [377] cumple $u=n_0^{1/12000}\ge n^b$ por (1). Usando [384, §5] se obtiene en los tests suaves indicados allí, con la entrada incluida,
$$
        |\mathbb E \varphi_B(Z_A)-\mathbb E\varphi_B(Z_R)|
                   \le C m^4 n_0^{-1/4}\le C e^{-c_2\log\log K}.   \tag{4}
$$
Los tests pueden ser medibles en $B$, de módulo y derivadas parciales de primer y segundo orden acotados por uno. Esta dependencia también permite un peso común acotado de las curvas.

## 4. Desplazamientos de las curvas

Fijemos $A_0=100(1+b+J)$, $T_0=n^{A_0}$, $\rho=n^{-A_0}$. Sea $H_0=h+\log n$, y pongamos en $[-T_0,T_0]$
$$
       Q_j(t)=(|t-x_j|+\rho)^{-1/2},\qquad Q_*(t)=\max_j Q_j(t),
           \qquad V_0=\sqrt{k}+\sqrt{H_0}+D^{3/2}.
$$
Con $W=C_3\log n$, donde $C_3$ es suficientemente grande según $b,J$, tomamos las primitivas $\phi_j$ nulas en cero con derivadas
$$
    \phi'_j(t)=W\left(\operatorname{sgn}(x_j-t)V_0 Q_*(t)
                +\sum_{a\le j}\mathbf1_{\{t<x_a\}}Q_a(t)\right)    \tag{5}
$$
en esta ventana y cero fuera. Los valores en los propios puntos de corte son irrelevantes. Por $Q_*^2\le\sum Q_j^2$ y Cauchy–Schwarz para las sumas,
$$
    E=\sum_j\|\phi'_j\|_2^2\le C W^2(k^2 V_0^2+k^3)
                              \log(1+2T_0/\rho)
                         \le C(\log n)^4 E_0.                       \tag{6}
$$
La modificación es no decreciente entre derivadas de índices consecutivos. La derivada propia tiene el signo de $x_j-t$. Por [378, §2] o por la identidad de las diferencias de derivadas, para cualquier lista ordenada $p_1\ge\cdots\ge p_i$,
$$
          \mathcal D=\phi_i(x_i)-L_\phi(p)\ge0,\quad
 L_f(p)=f_i(p_i)+\sum_{j<i}\big(f_j(p_j)-f_j(p_{j+1})\big).
$$

Sea $W_j(t)=B_j(t)-jt/(k+1)$. Fijamos un suceso $\mathcal G$ **sólo de estas curvas**, de probabilidad al menos $1/2$, en el que se cumplen las dos cotas siguientes con constantes fijas según $b,J$.
* En toda la ventana $[-T_0,T_0]$ y en todas las curvas
$$
          |W_j(t)-W_j(s)|
                  \le C\sqrt{\log n}\,(\sqrt{|t-s|}+\sqrt\rho).
$$
  Es la cota por reflexión en intervalos solapados a todas las escalas diádicas desde $\rho$ hasta $4T_0$, con una unión polinómica en $n$.
* En toda lista de cualquier $i\le k$, con $r_*=\max_j|p_j-x_i|\ge T_0/2$,
$$
           |L_{W_\cdot}(p)-W_i(x_i)|
                     \le C\sqrt{r_*(k+\log n+\log(2+r_*))}.
$$
  Es [378, (5)] en radios diádicos desde $T_0/2$ con el parámetro de fallo una constante grande por $\log n$ más el índice de escala, uniendo sobre $i$.

En lo que sigue se toma la ley de $B$ condicionada en $\mathcal G$ y desplazada por $\phi$. Se conserva independencia respecto del núcleo. La condición sólo impone un factor dos al cambio de medida. Esto evita tener que pagar en cada oscilación de las curvas independientes un umbral que crezca como $\sqrt h$.

## 5. Control de la lámina en las consultas

Para $P=R$ y $P=A$, salvo probabilidad $\le e^{-3h}/100$ para $n$ suficientemente grande, se cumplen simultáneamente las cotas siguientes para $i=i(e)$, $y=y_e$ y todas las consultas. Se tiene acceso a $P(x_i;y)$ y, para $|x|\le U$, $l=|x-x_i|$,
$$
 \begin{aligned}
    P(x;y)-P(x_i;y)
       &\le -l^2+2D l+
            C\sqrt{(l\vee\rho)(H_0+\log(2+l))},\\
            |P(x_i;y)|&\le U^{1/4}+C D^2 .                        \tag{7}
 \end{aligned}
$$
En la referencia, la primera cota se obtiene por [378, (5)] en radios $2^j\rho$, $j\ge0$, con parámetro de fallo $C'(h+\log n)+j$. La segunda se sigue de las colas usadas en [378, §4], pues $U$ domina toda potencia fija de $n$ por (1). En OSBD se usa para **cada destino por separado** (3), con umbral $\rho$ en el supremo de la columna, y [383] para el acceso en toda la caja. Se aumenta la constante en la primera línea y se usa antes $U^{1/4}/2$ en la segunda. El costo de la unión es a lo sumo $C n^b U^{-2}/\rho$ además de los fallos de la referencia y de acceso. Es menor que cualquier múltiplo fijo de $e^{-3h}$ para $n$ suficientemente grande por (1). No se ha pedido en (3) un acoplamiento conjunto de varias columnas.

Para $|x|>U$ usamos en cambio
$$
                         P(x;y)\le-10|x| .                          \tag{8}
$$
Por [361] el descuento para $A$ es al menos $c |x|\min(U,B)$, con peso del error sólo en el destino $y$. Se puede exigir que el control de momentos de [361] sea $\le U^{1/4}$. En el paisaje se usa [289, (2)] en cajas unitarias con peso $(1+|x|+|y|)^{1/4}$ como en [384, §3] y el mismo umbral para el coeficiente. Con momentos altos el costo de excluir el fallo de (8) sigue dentro del anterior presupuesto. Se reducen los costos parciales eligiendo $C'$ grande y luego el umbral de $n$. La cota superior incluye posibles $-\infty$.

## 6. Costo de una lista frente al pico

En el acierto anterior y en $\mathcal G$, fijemos $i=i(e)$, $y=y_e$, $p_1=x$. Vamos a probar
$$
          L_{B+\phi}(p)-(B_i+\phi_i)(x_i)+P(x;y)-P(x_i;y)
                                         \le n^{-J}/20             \tag{9}
$$
a la vez para todas las listas. Siempre el costo de las derivas originales en la diferencia es
$$
     \sum_{j=1}^i(p_j-x_i)/(k+1)
                 \le l-(x_i-p_i)_+/(k+1),\qquad l=|x-x_i|.
$$

Si $r_*\ge T_0/2$ usamos sólo $\mathcal D\ge0$. En $|x|\le U$, sumando el costo en (7) al de las derivas y de las curvas centradas, queda a lo sumo
$$
   C\sqrt{r_*(k+h+\log n+\log(2+r_*))}
               +C D^2-l^2/2-(x_i-p_i)_+/(k+1).
$$
Para $r_*=l$ se absorbe por el cuadrado y de lo contrario por $r_* /(k+1)$, pues $T_0$ se eligió con $A_0>10(1+b)$. Para $|x|>U$ usamos (8) y la segunda línea de (7). En ese caso el descuento restante después de la deriva $l$ es al menos $4l$ además de $(x_i-p_i)_+/(k+1)$ y cubre la cota browniana por la misma separación. Así (9) se cumple en todos estos casos.

Si $r_*<T_0/2$ la lista queda dentro de la ventana de (5). Damos la cuenta de las longitudes porque cobrar $\sqrt k$ en toda la suma de derivadas de (5) perdería una potencia. Sea $r=(x_i-p_i)_+$, $r_+=(x-x_i)_+$. Desde $p_i$ hasta $x$ la lista recorre sucesivamente las filas $i-1,\ldots,1$ en los intervalos $[p_{j+1},p_j]$. Para medir la pérdida frente a la diagonal se considera además la fila $i$ hasta $p_i$, y derivada cero al terminar en $x$. Se compara al recorrido de la fila $i$ hasta $x_i$, continuado con derivada cero. La diferencia de las integrales es $\mathcal D$. En todo punto la pérdida es no negativa por el orden y los signos de (5).

Cuando $r>0$, en $[p_i,x_i]$ se recorren primero los tramos con fila $j<i$ y argumento $t<x_j$, de longitudes $l_j$, y luego un tramo terminal de longitud $r_0$ que puede incluir el período después de terminar la lista. Esto se debe a que los picos de las filas recorridas son no crecientes. Si $r=0$ estas cantidades son cero. Escribamos
$$
        S=\sum_{j<i}(i-j)l_j,\qquad r=r_0+\sum_{j<i}l_j .
$$
En cada tramo anterior al pico la pérdida de derivadas es al menos $W(i-j)/\sqrt{r+\rho}$, pues $t<x_j\le x_a\le x_i$ para $j<a\le i$. En el tramo terminal y en $[x_i,x]$ si $x>x_i$ se pierde al menos $W V_0 Q_i(t)$ por unidad. Para $p_i>x_i$ esto incluye el recorrido de la misma fila $i$ a la derecha de su pico. Resulta
$$
     \mathcal D/W\ge S/\sqrt{r+\rho}
         +2V_0(\sqrt{r_0+\rho}+\sqrt{r_++\rho}-2\sqrt\rho).
$$
En particular
$$
     \sqrt r+\sqrt S+V_0(\sqrt{r_0}+\sqrt{r_+})
                           \le C(\mathcal D/W+V_0\sqrt\rho).       \tag{10}
$$
En efecto si $r_0<r/2$ y $r>\rho$ entonces $S\ge r/2$ paga $\sqrt r$. En el resto se usa $r_0$ o $\rho$. Basta después $2\sqrt S\le S/\sqrt{r+\rho}+\sqrt{r+\rho}$.

La parte browniana centrada de (9) incluye el cambio de fila $i$ desde $x_i$ a $p_i$, de costo de raíz $\sqrt r$ si $p_i\le x_i$, y en caso contrario dentro del tramo derecho. En los intervalos de longitudes $l_j$ se tiene
$$
        \sum_{j<i}\sqrt{l_j}
                      \le C\sqrt{\log(2k)}\sqrt S.
$$
En cada uno de los dos tramos restantes se usa Cauchy–Schwarz con a lo sumo $k$ filas, de costo $\sqrt{k r_0}+\sqrt{k r_+}$. Partir intervalos en sus dos fronteras cuesta sólo una constante en el número de piezas por fila. Por $\mathcal G$ el total se acota por
$$
         C\log n\left(\sqrt r+\sqrt S+\sqrt{k r_0}
                                           +\sqrt{k r_+}+k\sqrt\rho\right).
$$
A ello se suma (7) con la deriva $l$, que cuesta a lo sumo $C V_0(\sqrt l+\sqrt\rho)$ pues $\log(2+l)\le C\log n$ y $(1+2D)l-l^2\le C D^{3/2}\sqrt l$. Aquí $l\le r_0+r_+$, ya que si $x<x_i$ la parte después de terminar pertenece al tramo terminal. Por (10), tomando $C_3$ grande, las ventajas sumadas son a lo sumo
$$
                   \mathcal D/2+C\log n\,(k+V_0)\sqrt\rho .
$$
La pérdida $-\mathcal D$ da (9), por la elección de $A_0$.

## 7. Cambio de ley y acoplamiento

Escribamos $\widehat U$ para el horizonte construido con las curvas $B+\phi$ bajo el condicionamiento en $\mathcal G$. Casi seguramente todos los supremos que lo definen son finitos por las derivas estrictas y la modificación constante en cada cola. Para $P=A,R$ sea
$$
          S_{P,e}=(P\widehat U_{i(e)})(y_e)
                                   -\widehat U_{i(e)}(x_{i(e)}).
$$
En el acierto de §5 se tiene
$$
            0\le S_{P,e}-P(x_{i(e)};y_e)\le n^{-J}/20 .
$$
La primera desigualdad usa el competidor $x_{i(e)}$. Para la segunda, la lista constante en $x_{i(e)}$ es admisible en el valor que se resta, antes de anclar. Se aplica (9) a las listas del primer supremo. La pérdida de probabilidad procede únicamente de §5 en cada ley.

Por Cameron–Martin como en [378, §4] la densidad $Z$ del cambio de ley, incluyendo el condicionamiento **antes** de trasladar, tiene segundo momento $\le4e^{E/2}$. Truncamos a $4000\, e^{4h}\mathbb E Z^2$, con pérdida de primera media $\le e^{-4h}/4000$. Para cualquier test boreliano acotado por uno en la lista $S_P$ se agrega a sus argumentos un ruido independiente por coordenada con densidad suave soportada en $[-n^{-J}/20,n^{-J}/20]$, dilatación de una densidad fija. El test convolucionado tiene todas las derivadas parciales de órdenes uno y dos acotadas por $C n^{2J}$ por integración de las derivadas de la densidad. En particular no se multiplica por una potencia exponencial en $m$.

En la ley sin el cambio se aplica (4) trasladando el argumento del test suavizado por el vector negativo de los valores de $U^B$ en los orígenes. Se permite el peso de las curvas dado por la densidad truncada, dividiendo por su tope, y se divide el test por $C n^{2J}$. Los vectores de acciones con el ruido y la resta en la ley modificada tienen entonces distancia de variación total a lo sumo
$$
         e^{-4h}/2000+C n^{2J}\exp(4h+E/2-c_2\log\log K)
                              \le e^{-3h}/100.
$$
En la última desigualdad se aumenta la constante de (1) usando (6). Se acoplan estas listas por la masa común y se levantan a las respuestas originales usando las leyes condicionales de los vectores finitos. Salvo la excepción de esta comparación y los dos fallos de §5, la diferencia de respuestas en supremo es $\le n^{-J}/5$. Esto deja margen para (2), incluyendo el piso o bien la falta de acceso en el fallo.

Para usar los destinos como orígenes se aplica lo probado a los pares reflejados $(-y_e,-x_{i(e)})$ en la fase de §2. El costo anterior de reflexión de la lista de OSBD es menor que $n^{-J}/5$ salvo probabilidad $o(e^{-3h})$ por Markov, mientras la referencia se refleja en ley. Queda (2) en ambas orientaciones. $\square$

El exponente de fallo $h$ se eligió antes de comparar las listas. La prueba no suma un error de tamaño $n^{-J}$ por cada posible lista, aspecto que hará falta al usar (2) con decisiones de refinamiento.
