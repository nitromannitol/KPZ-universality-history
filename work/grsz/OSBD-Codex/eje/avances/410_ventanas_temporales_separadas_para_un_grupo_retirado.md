# Ventanas temporales separadas para un grupo retirado

**15 de diciembre de 2026. Objetivo A.** Para las retiradas de orden del hueco y $H\le\ell$, el conteo de [389] se puede hacer con fallo arbitrario. Se conserva además el precio de la media. Lo usamos para dar a la suma simple el factor $(R/H)^{1/3}$ también donde sólo se utilizaba su norma uniforme.

## 1. Enunciado

Tomamos el marco de [367, §1] y [368, §2] en la raíz determinista de $M=\lceil\ell^{120}\rceil$ filas de Poisson ordinarias de tasa uno y tiempo $M\lambda$, $\lambda\asymp\ell$. Conservamos los márgenes macroscópicos, $A^+=A,A^-,J$ intervalos de tamaños entre $H/4$ y $H$, $I=A\setminus A^-$ las últimas $R$ filas de $A$, al menos $m$ filas libres a cada lado de $f$ y los extremos lejanos a distancia $O(H)$ de $f$. En lugar de los exponentes de tamaño de esas notas pedimos
$$
 \ell^\eta\le m\le H/4,\qquad H\le\ell,\qquad
   m\le R\le C_0m,\qquad f-\max A\le C_0R,\qquad m^3/H\ge\ell^\eta
$$
para $C_0\ge1,\eta>0$ fijos. Los conjuntos de filas y las mallas son deterministas. Sean
$$
 \begin{gathered}
  s_h=\sqrt\ell h^{1/3},\quad w_h=s_h^2,\quad q_h=h/\ell,\quad
      z=(R/H)^{1/3},\\
 b=B=\lceil\ell^\xi\rceil,\quad 0<\xi<1/100,\qquad
       \sqrt\ell\,\ell^\eta\le d\le s_m\ell^{-\eta},\quad
                T_d=b s_H/d^2\le1,\qquad L_H=b^2q_H^2/s_m .
 \end{gathered}
$$
En la lista de [156, §2] se retiran $p_0=\max J-f+m$ filas como en [348, §5]. Sea $N_R$ el número de intervalos de la partición de [389, §2], de ancho $w_R$, con algún nodo seleccionado donde $C^->C^+$, los dos óptimos respectivos del prefijo. Se cuenta la unión sobre las particiones de selección, en número fijo. Para cada $\epsilon,A_*>0$ se tiene
$$
 \boxed{\displaystyle
    \mathbb E N_R\le C_\epsilon\ell^\epsilon q_H z,\qquad
    \Pr(N_R>\ell^\epsilon)\le C_{\epsilon,A_*}\ell^{-A_*}.}          \tag{1}
$$

Sea $\mathcal V$ cualquier cota para el costo de la duración en las dos expansiones, incluyendo su coeficiente, tomadas por separado. Para $n\ge2$ entero fijo,
$$
 \boxed{\begin{aligned}
 &|\mathbb E(\delta(A^+,J)-\delta(A^-,J))|\\
 &\ \le C_{\epsilon,n}\ell^\epsilon\bigg[
   q_H T_d\frac{d}{s_m}
       \left\{ q_H z^2 H^{-2/3}
               + z\widetilde Z_H(q_H z)/s_H\right\}\\
 &\hspace{17mm} +q_H T_d^2(q_H H^{-2/3}+1/s_H)
       + L_H\{z^3((d/s_m)^4+b/d)+T_d^n\}+\mathcal V\bigg].
 \end{aligned}}                                                       \tag{2}
$$
Se usa $\widetilde Z_H$ de [390, (3)]. Como en [405, §3], bastan $W_H$ o la estimación con otra malla cuando se cumplan sus respectivas condiciones. Se mantienen los signos y las convenciones de [117]. La prueba de (1) y (2) no depende de la elección de esa segunda malla.

## 2. El precio en media

Sea $V$ la banda obtenida agregando a $I$ por cada lado $\lfloor m/2\rfloor$ filas. Está en el prefijo, su tamaño $h$ es comparable con $R$ y cada fila de $I$ es interior en proporción fija. Todo nodo $x_j$ del corredor es extremo de un prefijo de pendiente $\lambda_j=x_j/f$ con error relativo frente a $\lambda$ a lo sumo $K M^{-1/3}$, con $K$ polilogarítmico variable. Como en [367, §2], simultáneamente salvo fallo arbitrario, un óptimo con $A^-$ allí tiene déficit libre en el prefijo a lo sumo $\ell^\delta$ para cualquier $\delta>0$ pequeño prefijado. En efecto [138, (1)] vale para intervalos $\le\ell$, la pérdida puede tomarse menor que $\delta$ y el centro es acotado. Esto asegura también la viabilidad del problema con $A^+$. Si hay cambio, el óptimo con $A^-$ omite alguna fila de $I$.

Todo tramo de ese óptimo de longitud $j'\asymp R$ tiene duración
$$
                         j'\lambda+O(K w_R)                        \tag{3}
$$
por [08, (2)] con $\delta<1/4$, pues el error por $\lambda_j$ queda cubierto por $K w_R$. En particular, para los cortes de entrada y salida en $V$ y para el corte de entrada y el nodo se tiene (3), ya que $f-\max A\le C_0R$. Entre los cortes en $V$ el déficit local es $\le\ell^\delta$ por sustitución en el libre del prefijo. Al imponer todas las visitas en $I$ a la pendiente del propio tramo se obtiene también [367, (2)] por [138, (1)].

En la raíz reducida de $M-p_0$ filas, como en [152, §2], un nodo seleccionado permite continuar ese prefijo con déficit $\le K s_H$ respecto del libre reducido. Se usa el mismo corredor con extremos auxiliares. La regularidad y la lista de [152, §2] sólo usan $p_0\asymp H$, el margen sobre $b$, las cotas de [08] para subbandas de altura de potencia y los márgenes macroscópicos. La raíz reducida tiene ley ordinaria porque se retiró un intervalo determinista y se trasladó el origen de la parte posterior en $p_0\lambda$.

Reemplazamos $V$ en la caja reducida por una copia independiente. El óptimo libre de la copia también satisface (3) en $V$ por [08, (2)]. Entre los cortes considerados los dos libres locales difieren a lo sumo en $K s_R$ por [113, §1], con redondeos y unión polinómica. Reoptimizar en la copia conserva por tanto los cortes a déficit $\le K's_H$ en ella, pasando también su óptimo al sistema anterior para comparar los máximos. En la entrada de $V$ se cubren las posiciones a ese déficit a paso $w_H\ell^\delta$ y se subdivide hasta ancho $w_R$. Por [119, (3)], Markov de orden alto y (3), se pueden truncar las listas de pares de entrada y salida a
$$
                         K\ell^{2\delta}(H/R)^{2/3}
$$
pares de celdas de ancho $w_R$. En efecto en la malla gruesa hay a lo sumo $\ell^\delta$ celdas salvo fallo arbitrario, y por cada celda de entrada subdividida se usan $K$ de salida.

En la banda original se requiere omisión de alguna de las $R$ filas con déficit local $\le\ell^\delta$ para extremos en uno de esos pares. Por [341, (2)] y unión en filas el precio por par es $\le C_\delta\ell^{5\delta}q_R$. Después de quitar las regularidades, la lista de la copia es independiente de la banda original. Por (3), cada par sólo puede explicar $K$ intervalos en el conteo de $N_R$. Así el precio en media es $\le K'\ell^{7\delta}q_R(H/R)^{2/3}$ más error arbitrario. El número de nodos de partida es polinómico y $q_R(H/R)^{2/3}=q_H z$. Esto da la primera parte de (1).

## 3. Muchas ventanas con cambio

En esta parte usamos los relojes originales y los intervalos deterministas de ancho $w_R$ en la partición temporal **antes** de seleccionar. Para uno de ellos con punto medio $t$ tomamos en las dos fronteras de $V$, de índices $a$ y $a+h$, las ventanas
$$
         |v_l-(t-(f-l)\lambda)|\le K_1 w_R,
                                      \qquad l=a,a+h .
$$
Contienen los cortes de los óptimos hacia nodos con cambio de ese intervalo por (3), con $K_1$ polilogarítmico adecuado. Restrinjamos también, en cada fila $l$ de $V$, todos los tiempos usados en ella, incluidas la entrada y la salida, a
$$
                    |v-(t-(f-l)\lambda)|\le K_2 w_R.               \tag{4}
$$
Para las ventanas que intersectan el corredor, $K_2$ se puede fijar polilogarítmico de manera que, salvo fallo arbitrario, **todo** óptimo libre local entre dos extremos en las ventanas y toda cadena local de déficit $\le\ell^\delta$ allí cumplan (4). En efecto las pendientes locales difieren en relativo de $\lambda$ a lo sumo en $C K_1 R^{-1/3}$ y son comparables. Aplicamos [08, (2)] a cada segmento desde la entrada o hasta la salida con longitud al menos $h/2$, de modo que cada corte interior se controla desde uno de los dos extremos. El cambio de pendiente acumulado cuesta $\le C'K_1 w_R$, y la variación de una fila en la recta de referencia cuesta $\lambda=O(w_R)$. Así se controla todo el intervalo entre los dos cortes de cada fila. Las regularidades se toman simultáneas en la ventana polinómica.

Para cada $t$ ensayamos la existencia de extremos en esas ventanas y de una cadena con (4), que omita alguna fila de $I$ y tenga pérdida $\le\ell^\delta$ frente al **máximo restringido por (4)** con los mismos extremos. Exigimos que el problema restringido sea viable. El ensayo es medible en las marcas de (4), por exploración de las listas finitas de tiempos con ambos lados y las restricciones deterministas sobre los cortes. Por la regularidad anterior, salvo excepción de potencia arbitraria, los máximos restringidos coinciden con los libres y cualquier ventana con cambio debe dar ensayo positivo. Cubriendo cada ventana de extremos por $K$ celdas de ancho $w_R$ y usando [341, (2)] obtenemos probabilidad por ensayo
$$
                   \le C_\delta K\ell^{5\delta}q_R+O_A(\ell^{-A}).
$$
Para calcular esta probabilidad se usó el libre sin restricción en la regularidad. Para combinar ensayos usamos los indicadores restringidos **sin** imponer ninguna regularidad.

En cada clase de índices de intervalos módulo $\lceil 4 K_2+10\rceil$ los ensayos son independientes, porque en cada fila las ventanas de (4) son disjuntas. En una celda determinista de ancho $w_H$ de [156, §2] hay a lo sumo $C(H/R)^{2/3}$ intervalos que la tocan y por tanto en cada clase el número medio de éxitos es $\le C_\delta K'\ell^{5\delta}$, ya que $q_H z\le1$. Por la cota exponencial de Bernoulli independientes el número no supera $\ell^{6\delta}$ salvo fallo arbitrario. Por unión polinómica vale para todas las clases y celdas en las particiones usadas. Como la cantidad de celdas seleccionadas es $\le\ell^\delta$ salvo fallo arbitrario por [152, §2], se tiene $N_R\le K''\ell^{7\delta}$ con la misma convención. No se requiere independencia respecto de la selección. Tomar $8\delta<\epsilon$ en ambos argumentos concluye (1).

## 4. Aplicación al residuo

Para los dos grupos por separado se tiene [348, (7)] con sus pruebas intermedias. En efecto son los márgenes de [152] y [348, §5], con altura mínima de potencia y $m^3/H\ge\ell^\eta$. El cargo de los dos grupos de la izquierda es cero y los desplazamientos y la selección son los de [368, §2]. Por [409] el precio de malla en la resta lleva $q_R/Q_H=z^3$ en vecino y nodo malo, como en (2). Para verificar el uso de [409] bajo los presentes márgenes observemos que su §2 sólo requiere [408, (1)], el módulo de [07] y el déficit $\le\ell^{9/20}$ del prefijo, aquí $\le\ell^\delta$ por §2. La banda de $9r$ de [408] queda en el prefijo y se obtiene también allí déficit local $\le\ell^\delta$ con $\delta$ tan pequeño como haga falta. Los §§3–4 de [409] usan [156, §§2–4], los topes de cada signo y la misma selección. En $H\le\ell$ la razón de amplitudes es uno. Se cumplen los márgenes de [136] y el resto de orden $n$ se paga en cada signo por [348, §5]. Esto justifica la extensión de [409, (1)] usada aquí.

Sea $U$ la diferencia de sumas simples seleccionadas en una de las particiones con sus filtros. Por [389, §3], en cada intervalo de ancho $w_R$ con cambio cuesta en módulo a lo sumo
$$
        C_\alpha\ell^\alpha
            \left\{z T_d(d/s_m)+z^2T_d^2\right\}
$$
salvo excepción arbitraria. En detalle aplicamos [346, (6)] a **cada signo** con $R$ en lugar de $H$. Aquí $R\ge m$, las hipótesis de [338, §1] se mantienen, se usa el mismo corredor, y cada intervalo corta a lo sumo dos celdas de ancho $w_H$ con un número acotado de segmentos de filtros. La longitud en índices por segmento es $\le 2+w_R/d^2$ y $b s_R/d^2=z T_d$. En un intervalo sin cambio se anula la diferencia pues los pesos son iguales donde hay selección.

Se puede truncar $U$ al tope determinista
$$
            C_\alpha'\ell^{2\alpha} z T_d(d/s_m+zT_d)
$$
sin costo apreciable en medias con variables de normas de orden dos polinómicas, por la segunda parte de (1) con exponente $\alpha$ y los topes polinómicos. El test truncado sigue leyendo sólo hasta $f$ y desde $\max J+m+1$, y su soporte tiene probabilidad $\le C_\alpha\ell^\alpha q_H z$ por la primera parte de (1). Se aplica [372, (3)] con [390, (3)] al test normalizado por ese tope, para el residuo $X_J$ de [348, (1)]. Puesto que $|J|\asymp H$ y $0<z\le1$, el precio es el de los dos primeros sumandos del corchete de (2), absorbiendo las pérdidas pequeñas y usando $\widetilde Z_H(q_H z)\le C$. En los productos de orden $\ge2$ se paga cada signo con el mismo segundo sumando por [348, §5]. No se insertó el indicador de un ensayo privado en los pesos. La duración se mantiene con las sumas originales antes de seleccionar para $X_J$, como en [368, §4]. Esto concluye (2). $\square$
