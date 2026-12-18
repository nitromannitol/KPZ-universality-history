# Dos cadenas disjuntas con una salida común

**13 de diciembre de 2026.** El fallo del test de inversión cerca del máximo permite pedir más que una separación en la banda. Las dos cadenas llegan al mismo corte en el otro extremo. Obtenemos una cuarta potencia mediante la identidad de dos salidas de [08, §3], dos techos a escalas distintas y la amplificación con testigo de [119]. Se usan las longitudes RSK sin escalera, salvo en los cocientes de puentes.

## 1. Resultado

En la caja determinista de [119, §1] con $M$ filas, duración $T=M\lambda$, $\lambda\asymp\ell$, se toma una banda de $m$ filas que termina en la frontera $f$. A ambos lados de la banda hay al menos $cM$ filas para $c>0$ fijo. Suponemos para $\eta,P>0$ fijos
$$
         \ell^\eta\le m\le M\le\ell^P,\qquad
         \ell^\eta\le d\le s_m\ell^{-\eta},\qquad
         s_h=\sqrt\ell\,h^{1/3},\quad w_h=s_h^2.
$$
$K$ denota polilogaritmos en $\ell$, que pueden cambiar. Los umbrales escritos $Kd$ pueden elegirse con cualquier polilogaritmo prefijado. Los dos lados de cada tiempo de salto son cortes admisibles, como en [119].

Sea $\mathcal P$ la existencia de dos cadenas del libre de déficit a lo sumo $Kd$ cada una, disjuntas en marcas en la banda y con **el mismo corte** en $f$. No se exige un sufijo común ni disjunción antes de la banda. Afirmamos
$$
                       \Pr(\mathcal P)\le K(d/s_m)^4 .            \tag{1}
$$
También si el corte de salida $y$ es determinista, $|y-f\lambda|\le K w_M$, y sólo se usa la cara de las primeras $f$ filas con extremo $y$, para dos cadenas de déficit $\le Kd$ respecto de ese libre y disjuntas en la misma banda se tiene
$$
                       \Pr(\mathcal P_y)\le K(d/s_m)^2 .          \tag{2}
$$
La orientación reflejada tiene el mismo alcance. Como consecuencia, en [126, (5)] se podrá sustituir $d/s_m$ por $(d/s_m)^4$ **en las dos cotas**.

## 2. Una caja de extremos comunes

Escribamos $n=\lfloor m/2\rfloor$, $k=f-n$. Sean $A(t)$ el libre de las primeras $k$ filas hasta $t$, $F(y)$ el de las posteriores a $f$ desde $y$, y $V(t,y)$ el de las filas $k+1,\ldots,f$ entre esos dos cortes. Denotamos por $V_2(t,y)$ la segunda longitud de esta última palabra, igual a cero si no hay segunda fila. Usamos simultáneamente [08, (2)] y [07, (MC3)] con margen de potencia arbitraria para las excepciones. En $\mathcal P$, cada cadena tiene
$$
           |y-f\lambda|\le K w_M,\qquad |y-a-n\lambda|\le K w_m
$$
si $a$ es su entrada al bloque de $n$ filas. Es la estimación de duración con $Kd\ll s_n$. Para $\mathcal P_y$ la segunda afirmación sigue de la misma estimación con la pendiente $y/f$ de la cara, pues $n|y/f-\lambda|\le K w_m$.

Sean $a\le a'$ las dos entradas. Las dos restricciones al bloque son disjuntas en marcas y sus déficits respecto de sus propios libres son $\le Kd$. Al invertir filas y tiempo se obtienen dos cadenas de salida variable desde un origen común. Por [08, §3] o [07, §2] con un único bloque artificial, el máximo de sus sumas es
$$
           V(a,y)+V(a',y)-
                     \min_{a\le t\le a'}(V(t,y)-V_2(t,y)).
$$
La reflexión de la palabra no cambia la suma de las primeras $j$ longitudes por Greene, luego tampoco cambia las longitudes individuales. Usamos en el mínimo todos los cortes de la palabra, incluidos los extremos. Hay así un $t$ entre las entradas con
$$
                         V(t,y)-V_2(t,y)\le Kd .                  \tag{3}
$$

En $\mathcal P$ además
$$
        V(t,u)+F(u)\le V(t,y)+F(y)+Kd\qquad(|u-y|\le2w_m).        \tag{4}
$$
En efecto esto vale con $t$ sustituido por cada una de $a,a'$. Se mantiene el prefijo de su cadena y se reoptimiza desde la entrada, primero hasta $u$ y luego hasta el final. Como la cadena original tenía déficit $\le Kd$, se obtiene la desigualdad. Por cruce de cadenas, $V(t,u)-V(t,y)$ es no decreciente en $t$ para $u\ge y$ y no creciente para $u\le y$. Es la desigualdad cuadrangular del libre, pues se pueden intercambiar las colas de las dos conexiones con orden invertido en una fila y un tiempo común, asignando la marca de encuentro al mismo lado en los dos pasos. También se ve en el grafo de cortes de la palabra. Las dos entradas preceden a todos los $u$ ensayados ya que $n\lambda\gg w_m$. Se concluye (4) sin suponer que una de las cadenas eligió $t$.

Redondeamos $t,y$ a sendas mallas deterministas de paso $d^2$, escribiendo $t_0,y_0$ para los resultados y sin mover el corte $y$ de (2). Podemos exigir
$$
 \begin{split}
   &|y_0-f\lambda|\le K w_M,\qquad
                        |y_0-t_0-n\lambda|\le K w_m,\\
   &V(t_0,y_0)-V_2(t_0,y_0)\le Kd,\\
   &V(t_0,u)+F(u)\le V(t_0,y_0)+F(y_0)+Kd
                                      \qquad (|u-y_0|\le w_m).
 \end{split}                                                       \tag{5}
$$
La última línea sólo se pide en el problema con sufijo. La justificación de la malla es [07, (MC3)] al variar una punta por vez, con inversión de tiempo y filas en la entrada. Las dos primeras longitudes varían con la misma pendiente, salvo $K(1+\sqrt{d^2})$ en estos recorridos. En (4) se cancela la misma pendiente al variar la entrada en $V(t,u)$ y $V(t,y)$, y también al mover $y$ en $V(t_0,y)+F(y)$ por los signos opuestos. Podemos usar $\mu=1+\lambda^{-1/2}$ en todas estas estimaciones, pues los tiempos del bloque pertenecen al corredor de ancho $K w_m$ y los de las caras al de ancho $K w_M$. Una variación de pendiente de tamaño $K/s_m$ en la tasa cuesta a lo sumo $Kd$ en una distancia $d^2$. Para (MC3) simultáneo en el otro extremo variable basta aplicarlo en malla unitaria de anclajes, con uniones polinómicas y redondeo de los extremos. Las longitudes RSK son monótonas al extender cualquiera de las puntas, por inserción en una y por reflexión en la otra. Se incluyen ambos lados por límites.

## 3. Selección de una testigo sin conservar las dos cadenas

Fijamos los polilogaritmos de §2. Llamemos $\mathcal Z$ a la existencia de una cadena de déficit $\le Kd$ en la raíz, con cortes $a$ en $k$ y $y$ en $f$, y un par de malla $t_0,y_0$ que cumple (5) y
$$
                     |a-t_0|\le K w_m,\qquad |y-y_0|\le d^2 .
$$
En el caso sin sufijo se define $\mathcal Z_y$ con el umbral referido al libre de esa cara, omitiendo la última condición de (5). Son sucesos de testigo en la formulación reflejada de [119, §1]. Aparte del déficit de la testigo, las pruebas sólo usan los relojes posteriores a la frontera $k$ y los cortes de la testigo a partir de esa frontera. Se pueden fijar los polilogaritmos de las condiciones y las tolerancias de los déficits por adelantado. La regularidad simultánea que permitió obtenerlos no se agrega a las condiciones del test.

Además de esa testigo hay dos cadenas de déficit $\le Kd$ disjuntas en una banda determinista de altura $\asymp m$ antes de $k$, por ejemplo la comprendida entre distancias $3m/4$ y $7m/8$ de $f$, redondeando. Por [119, (2)] en orientación reflejada
$$
 \begin{split}
      \Pr(\mathcal P)&\le K(d/s_m)\Pr(\mathcal Z)+O_A(\ell^{-A}),\\
      \Pr(\mathcal P_y)&\le K(d/s_m)\Pr(\mathcal Z_y)+O_A(\ell^{-A}).
 \end{split}                                                       \tag{6}
$$
Para el uso en la segunda línea precisemos el alcance: la cara corta del corte en esa banda tiene $\asymp m$ filas en la caja de $f$ filas, no necesariamente una fracción fija de $f$. Se repite [119, §2] en la cara larga, que sí tiene $\asymp M$ filas. Por [08, (2)] con pendiente de referencia $y/f$, la cadena testigo tiene en cada corte de la malla de separación su tiempo en el corredor de la cara larga y a distancia $\gtrsim m\lambda$ de la punta corta. Por [08, §3] se pide separación $\gtrsim w_m/\Lambda^3$ a tolerancia $Kd$. Las celdas con dos vecinas del aumento de la cara larga tienen ancho $c' w_m/\Lambda^3$, con $c'$ pequeño fijo, caben en la duración total y [07, (MC3)] da los mismos controles de saltos que en [119]. Se eleva la celda de la testigo, conservando su propiedad legible desde el sufijo. El número de aumentos de orden hasta $\sqrt{w_m/\Lambda^3}/K$ y la multiplicidad inversa $\le Kd$ de [119, §2] dan $Kd/s_m$, contando los polilogaritmos. No se usa el tamaño de la cara corta para la desintegración en puentes. Este argumento es la versión con testigo del alcance de [08, (4)].

Para $\mathcal Z_y$ hay $O(K w_m/d^2)$ entradas de malla y la brecha en cada una tiene probabilidad $\le K(d/s_m)^3$ por [07, §3] o [113, §6], con desplazamiento de una unidad para la escalera. Se tiene $\Pr(\mathcal Z_y)\le K d/s_m$, lo que prueba (2).

## 4. Un segundo techo en la escala de la raíz

Para $\mathcal Z$ la primera línea de (5) da
$$
                   O\left(K\frac{w_M}{d^2}\frac{w_m}{d^2}\right)
$$
pares de malla. Fijado uno, la existencia de la testigo implica, salvo fallo arbitrario, el techo adicional
$$
       A(t_0+v)+F(y_0+v)\le A(t_0)+F(y_0)+K s_m
                                 \qquad (|v|\le4w_M).             \tag{7}
$$
En efecto la cadena testigo tiene peso $\le A(a)+V(a,y)+F(y)$, que difiere de $A(t_0)+V(t_0,y_0)+F(y_0)$ en a lo sumo $K s_m$ por (MC3) y cancelación de pendientes, pues $|a-t_0|\le K w_m$, $|y-y_0|\le d^2$. El mismo resultado para $V$ se obtiene por la tangente y [113, (10)] pues ambas duraciones difieren de $n\lambda$ en $O(Kw_m)$. En particular
$$
                L\le A(t_0)+V(t_0,y_0)+F(y_0)+K s_m .
$$
Las entradas y salidas trasladadas caben por los márgenes. Para cada $v$ la suma $A(t_0+v)+V(t_0+v,y_0+v)+F(y_0+v)$ es a lo sumo $L$ y el término intermedio varía en $\le K s_m$ por la cota simultánea a la misma duración. Se obtiene (7).

## 5. Precio de los dos techos

En el par fijo $t_0,y_0$, sobre la regularidad de las puntas que se detalla abajo, el precio de (5) y (7) juntos es a lo sumo
$$
                     K(d/s_m)^7(s_m/s_M)^2 .                      \tag{8}
$$
Las tres bandas que producen $A,V,F$ usan filas independientes. $A$ se lee en torno a $t_0$, $V(t_0,\cdot)$ y $F$ en torno a $y_0$. En cada una de las dos orientaciones desde los centros distinguimos las ventanas de distancias $[0,w_m]$ y $[w_m,4w_M]$. Pedimos el techo de (5) sólo en las interiores y el de (7) sólo en las exteriores. Fijemos las puntas en los centros y en las fronteras de las ventanas, el exterior y los pisos como en [08, §4]. En $A$ basta retener la primera línea en las ventanas exteriores, en $V$ las dos primeras líneas en las interiores y en $F$ la primera línea en todas ellas. No hace falta prolongar el proceso $V$ a las ventanas exteriores.

Las condiciones que conservamos de regularidad de puntas son:
* En la ventana interior los incrementos orientados de las tres líneas $V,V_2,F$ en cada lado difieren de $\mu w_m$ en a lo sumo $K s_m$. Se tiene la brecha central de (5).
* Los incrementos orientados de $A,F$ hasta distancia $w_m$ y hasta distancia $4w_M$ en cada lado difieren de la duración por $\mu$ en a lo sumo $K s_m$ y $K s_M$, respectivamente.

Aparte de la brecha se cumplen salvo fallo arbitrario por [07, (MC3)] en los correspondientes corredores. Para multiplicadores fijos de los anchos se subdivide en un número acotado de intervalos. La brecha central de $V$ tiene probabilidad a lo sumo $K(d/s_m)^3$. Sólo se fija aquí información exterior al interior de cada puente retenido. No se fija la regularidad de sus trayectorias.

Por [08, §4] las leyes condicionales en las ventanas son las de puentes de Poisson independientes, condicionados al orden y a los pisos respectivos, leyendo el tiempo en la orientación creciente de cada cara. Los eventos que se piden en los techos son decrecientes en las alturas físicas una vez fijadas las puntas. Podemos quitar los pisos, conservando el orden de $V,V_2$. Las cuatro ventanas son condicionalmente independientes para estos ensayos. En particular el puente de $F$ usado en un ensayo exterior no se usa en el interior, salvo por su altura extrema fijada.

En cada ventana interior el par con escalera $V_2,V+1$ debe quedar por debajo de la tercera línea $V(t_0,y_0)+F(y_0)+K d+3-F(u)$, ampliando y redondeando el umbral. Tras cambiar el signo, el perfil posterior es un puente creciente en la orientación común. Si el orden en los extremos falla, el ensayo cuesta cero en probabilidad. En otro caso hay diámetro $\le Kd$ en el centro y $\le K s_m$ en la otra punta. Todos los desplazamientos cruzados son comparables con $w_m$ pues $K s_m\ll w_m$. Por el cociente de tres puentes de [08, §4] el precio condicional es $\le K(d/s_m)^2$ en cada mitad, como en [05, §4]. Si se invierte la orientación se invierten orden y signo.

En cada ventana exterior se trata de dos puentes después de reflejar $F$ contra el techo de (7), agregando una unidad para el orden estricto. Los diámetros extremos son $\le K s_m$ y $\le K s_M$, los desplazamientos cruzados comparables con la duración $4w_M-w_m\asymp w_M$. Por reflexión el precio condicional es $\le K s_m/s_M$. Para verlo con distancias enteras $a,b>0$ entre los dos puentes en las puntas, primer desplazamiento $p$ en orientación creciente y orden de los puentes de abajo arriba, la probabilidad de orden estricto es
$$
                  1-\prod_{j=1}^a\frac{p-a+j}{p+b-a+j}
                          \le C ab/w_M .
$$
Los desplazamientos cruzados garantizan los denominadores. Las dos mitades dan el cuadrado del cociente de escalas.

Integrando contra la brecha central queda (8). Al sumar los pares de malla se cancela el factor del corredor mayor y se obtiene
$$
        \Pr(\mathcal Z)
             \le K\,\frac{s_M^2s_m^2}{d^4}
                       \left(\frac{d}{s_m}\right)^7
                       \left(\frac{s_m}{s_M}\right)^2
                  +O_A(\ell^{-A})\le K' (d/s_m)^3 .
$$
La primera línea de (6) demuestra (1). Esto explica el papel de la amplificación temprana. El techo pequeño y la brecha se examinaron en la mitad final de la banda de disjunción, de manera que se conservan al amplificar antes de la frontera $k$.

## 6. Aplicación a la malla de [126]

El suceso $\mathcal Z$ de [126, §2] tiene allí una definición distinta. En esa nota, un nodo malo y un corte relevante en su intervalo implican por duplicación dos cadenas de déficit $\le Kd$ disjuntas en las $m$ últimas filas de la cara izquierda y **completadas desde el mismo corte** $y$ al que se aplica Greene. Es exactamente el suceso $\mathcal P$ de aquí. Se admite, si el mínimo se expresa como ínfimo, una aproximación de una unidad en la brecha. Esto prueba la primera mejora de [126, (5)]. Para la segunda se sigue usando el test de [126], la existencia de un corte relevante en un intervalo de nodo malo, legible en la cara izquierda y el corte de una testigo. Sólo para su probabilidad sin condición se utilizó (1). Así [119, (2)] a la derecha conserva el factor $K b/s_m$. La prueba de [126, §§2–3] da entonces
$$
 |\mathbb E\delta_*|\le C_\epsilon\ell^\epsilon
   \left[\frac{b s_M}{d^2}\mathcal D+
       \frac{b^2}{s_m}
          \left(\left(\frac{d}{s_m}\right)^4+\frac{b s_M}{d^2}\right)
   \right] .                                                       \tag{9}
$$
No se multiplicó la probabilidad de dos sucesos de disjunción por una supuesta independencia.
