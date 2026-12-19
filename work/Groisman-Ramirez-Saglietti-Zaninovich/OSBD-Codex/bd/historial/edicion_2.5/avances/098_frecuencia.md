# 098 · Frecuencia de pérdidas y recuperación de las franjas

15 de diciembre de 2026, versión 1. BD bilateral clásico de adhesión lateral en $\mathbb Z$, en la ley ordinaria del equilibrio minimizante con relojes de Poisson unitarios. Usamos 001 v2 §§1–4, 007 v2 §§1–3, 091 v1 §1, 092 v1 §3, 093 v1 §§1–3, 095 v1 §§1–6, 096 v1 §§5–6 y 097 v1 §§1–6. El procedimiento de recuperación por los últimos encuentros adapta ../avances/auditoria_kpz/prueba/43_recuperar.md y ../eje/avances/317_frecuencia_de_perdidas_pequenas_al_cambiar_de_destino.md del 14 de diciembre. Incluimos los cambios para premios en dos grupos de terminales, los dos desempates extremos y las constantes de crecimiento de la escala de 091.

## 1. Pérdida al cambiar de grupo

Con los datos y la notación de 097, tomemos $0<a<b<\beta/(2\Theta)$ y $\eta>0$. Hay $\delta,\kappa>0$ fijos tales que, con probabilidad $\ge1-C n^{-\kappa}$ para $n$ suficientemente grande,
$$
 \begin{aligned}
  u+2^{bN}&<0,\qquad N=\log_2 n,\\
  \#\{j\in[aN,bN]\cap\mathbb Z:\ D(u+S_j)<\delta B_j\}&\le\eta N .
 \end{aligned}
 \tag{711}
$$
Se puede pedir simultáneamente la misma propiedad para la pérdida del cambio inverso, $F_2-H(t,X_t)-P_t^2(X_t)$, con el mismo centro de separación. En efecto la reflexión espacial conserva el modelo, intercambia los grupos e invierte la convención extrema. Basta demostrar el primer resultado para ambos desempates, usando el compacto de pendientes y su reflejado y pagando la unión al final. Para que el número de índices que falla en alguna de las direcciones quede bajo $\eta N$, se aplica el resultado con $\eta/2$ a cada una. La ley es uniforme en las listas deterministas con las cotas espaciales de 097 §1.

Sea $\gamma=(1/2-\Theta)/\Theta>0$. Fijamos
$$
               0<\epsilon<\min(\eta/4,\gamma\theta\eta/100)
$$
y todas las constantes de 097 con ese presupuesto, incluyendo $w_0,\omega,\zeta,\rho,p_*,C,H_*$. Podemos tomar $\eta<1$. Consideramos primero un valor fijo del índice de edad $h$ de (706). No condicionamos en esa edad.


## 2. El coste de una lista de franjas fijada

En el rango de (706) se dan $k$ índices en orden creciente, cada uno con un peso entero $w_j\ge w_0$, $2^{-w_j}B_j\ge1$ y un retraso entero $l_j\ge1$. Para seleccionados consecutivos exigimos
$$
                 j'-j\ge H_0,\qquad j+l_j\le j'-4 ,
 \tag{712}
$$
con $H_0\ge6$ a fijar. Consideramos listas de franjas $K_j$ de las mallas absolutas de 097 §§5–6, en losas disjuntas en orden cronológico. Se usan sólo las listas posibles para los centros enteros de (705). Así la unión es finita. Cada franja incluye todo el radio $\rho R_j$ en su intervalo, incluidos los sitios en su frontera. El paso de malla temporal se refiere al tiempo absoluto y el espacial a la coordenada absoluta fila menos $ct$.

Fijamos para las lecturas del equilibrio una fecha determinista anterior a todas las separaciones y ensayos posibles en (705)–(706). Anclamos en cero en esa fecha usando la ley invariante independiente de los relojes futuros. Cualquier pasado adicional usado en (687) se incluye en la historia de esa fecha. Para una lista determinista llamamos $E$ al siguiente suceso.
* Ocurren (705), la edad tiene el índice $h$, se logra la preparación global de 097 §3 y los índices seleccionados son regulares en el centro de la separación.
* En cada índice seleccionado,
$$
 \begin{aligned}
       1+D_j&\le 2^{-w_j} B_j,\\
       \tau_j&=\min(0,u+2^{j+l_j}),\qquad D(\tau_j)>D_j.
 \end{aligned}
 \tag{713}
$$
* $K_j$ es la franja elegida en 097 para el rival siguiente, determinándolos en orden creciente. En la primera se usa $X$ y en cada otra $W(t_+(j_{\rm ant}))$, donde $j_{\rm ant}$ es el seleccionado precedente y $t_\pm$ son las fechas de losa de (709).

La última exigencia tiene sentido. Por (712) y (713), en la próxima escala el aumento estricto ya ocurrió antes de la fracción $0.2$, también respecto del valor de la pérdida al final del ensayo anterior. En efecto $t_+(j)\le u+S_j$ y $u+S_{j'-4}<u_0+0.2S_{j'}$. Por (704) las continuaciones aún anteriores quedan a izquierda del rival usado, en sentido amplio. Así $X$ evita todas las franjas y la continuación desde cada una evita todas las posteriores. Consideramos la evitación en las dos caras de las marcas.

Sea $\mathcal O$ la información fuera de todas las franjas de esta lista, incluida la historia anterior fijada, y $\widehat E=\{\mathbb P(E\mid\mathcal O)>0\}$. Entonces
$$
                  \mathbb P(E)\le
                     \mathbb P(\widehat E)\prod_j C_0 2^{-\gamma w_j}.
 \tag{714}
$$
Para probarlo, en el problema hacia el primer grupo prohibimos tocar todas las franjas posteriores a $j$. Sea $V_0$ el máximo si se evita además $K_j$, y $V_1$ el máximo si se permanece en $K_j$ durante su losa. En $E$ tenemos $V_0=F_1$ por $X$, y $V_1\le V_0$. Siguiendo a $Y$ hasta $t_+(j)$ y después a $W(t_+(j))$ obtenemos un testigo del segundo problema de valor $F_1-D(t_+(j))>V_0-B_{s_{w_j}}$ por (710) y (713). Está en el tercio central de la franja durante el ensayo y cumple la condición de pasos moderados por 097 §§4 y 6.


Conservamos sólo la prueba de que $V_0$ es finito, $V_1\le V_0$ y que hay un testigo del nivel anterior en el tercio central con pasos moderados. Esta prueba no necesita conocer la separación ni las trayectorias originales, y tampoco lee las marcas de las franjas posteriores por la prohibición, con independencia de los retornos en cualquier otra época. El umbral $V_0$ es exterior a la franja actual y el problema $V_1$ tiene entrada y continuación exteriores. Por (674) y (676) la probabilidad condicional de la prueba dada toda la información exterior a $K_j$ es $\le C_0 2^{-\gamma w_j}$. En la intersección de pruebas se integra de la última a la primera, reteniendo $\mathbf1_{\widehat E}$ y las pruebas de índices menores al integrar cada franja. Como $E\subseteq\widehat E$ salvo nulos, esto da (714).

## 3. Una cota sin contar centros

Manteniendo índices, pesos y retrasos, vamos a probar que al variar las ubicaciones,
$$
              \sum_{(K_j)}\mathbb P(\widehat E)
                          \le p_*^{-k}\prod_j C_2 2^{l_j}.
 \tag{715}
$$
Usar directamente la cantidad polinómica de centros en (705) podría costar más que el ahorro en (714). En su lugar construiremos un procedimiento de enumeración con sólo los relojes de llegada, sin conocer los centros ni las franjas de partida.

Partimos de un éxito de $E$. Se renuevan las marcas de las franjas dadas mediante Poisson ordinario independiente. Con probabilidad condicional al menos $p_*^k$ se cumplen en cada franja los cinco requisitos de 096 §5, pues las losas son disjuntas en tiempo y están verificados en el ambiente original los ensayos exteriores de 097 §6. En esta circunstancia en cada índice $j$ el error uniforme de la entrada en altura física respecto del dato original es a lo sumo
$$
        (H_*+14C)\sum_{i'<j,\ i'\ {\rm seleccionado}}B_{i'}
      \le (H_*+14C) B_j \sum_{m\ge1} C'2^{-\theta H_0 m}\le B_j .
 \tag{716}
$$
Elegimos $H_0$ suficientemente grande después de los parámetros anteriores. Usamos (702) a entrada original, el éxito original de 3 y 4 de 096 §5 y la contracción de las evoluciones. Los tiempos intermedios se mantienen en las mismas unidades físicas en las dos muestras.

En orden decreciente, supongamos propuestas todas las franjas posteriores a $j$. En el ambiente nuevo resolvemos dos problemas desde la entrada en la fecha común de §2.
1. Hacia el primer grupo a fecha cero se prohíbe tocar las franjas posteriores propuestas.
2. En el índice mayor usamos el segundo grupo a fecha cero sin prohibiciones. Si hay seleccionado siguiente $j'$, usamos como destino auxiliar un solo sitio a fecha $t_-(j')$ de coordenada transversal absoluta $2\rho R_{j'}$ a la derecha del centro de la franja propuesta para $j'$, redondeando hacia arriba en filas.

Tomamos los elegidos con la misma convención extrema. Se descartan las propuestas sin acceso o con tiempos inconsistentes. Los problemas son resolubles sin la ubicación de la franja $K_j$. Verificamos sus propiedades cuando todas las propuestas posteriores son correctas.


**Ofertas tras la losa.** En el ambiente original el primer elegido sigue siendo $X$ por evitación. Para el destino auxiliar el elegido original coincide con $Y$ hasta $0.3$ de $j'$, posterior a $0.9$ de $j$. En efecto a fecha $t_-(j')$ el sitio auxiliar supera a la posición de $Y$ y dista a lo sumo $(2+1/3)\rho R_{j'}+1\le20\rho R_{j'}$ de ella. Se usa la estabilidad de prefijos de 097 §5 aplicada al índice $j'$. En el mayor índice se usa $Y$ directamente.

Desde cualquier fila de la banda de radio $10\rho R_j$ en $t_+(j)$ la continuación extrema original hacia el primer grupo coincide con $W(t_+(j))$ desde $0.8$ de $j$ por la estabilidad de sufijos de 097 §5. Por (712) todas las prohibiciones son posteriores a esa fracción, luego la continuación las evita sin cambiar su valor ni su carácter extremo. En la salida del núcleo ambos problemas cumplen (700) por (708), incluida su versión para un destino auxiliar, y las dos caras verifican (699). Al leer (700) se restan los mismos centros y se divide por $B_j$.

Desde $t_+(j)$ los datos de continuación de estos problemas están intactos en el ambiente nuevo. En el primero se evitan todas las modificaciones posteriores. El segundo termina al comienzo de la siguiente losa si la hay, fecha de una malla determinista sin marcas casi seguramente, y si no termina en el grupo sin más modificaciones. Por (716) y (701) los dos nuevos elegidos visitan la franja, tienen sus puntas en las dos caras en radio $10\rho R_j$ y usan una misma marca en la losa, incluso si es por salto. Puede estar fuera del núcleo.

**Último encuentro.** Desde $0.8$ del índice actual el primer elegido nuevo sigue a $W(t_+(j))$, por la continuación que acabamos de verificar. Por (713) y (703)–(704) queda estrictamente a izquierda de $Y$ desde $\tau_j$. Para el segundo elegido nuevo al último grupo se utiliza la estabilidad de su continuación, que coincide desde $0.8$ con $Y$. En caso de destino auxiliar, consideremos desde la nueva fila de salida del segundo elegido la continuación extrema original al segundo grupo. Desde $0.8$ coincide con $Y$. Al cortarla en la fecha del destino auxiliar, termina a su izquierda y es extrema entre sus puntas. Por orden desde el mismo origen la extrema hacia el sitio auxiliar queda a su derecha en sentido amplio. Ésta es la continuación del segundo elegido nuevo, pues en ese intervalo no hay modificaciones.


Por (712), $\tau_j$ es posterior a $0.8$ del ensayo actual y, si hay ensayo siguiente, anterior al destino auxiliar. Los dos elegidos nuevos se mantienen separados entre $\tau_j$ y la fecha del segundo destino, también si $\tau_j=0$. En los nuevos relojes podemos observar el supremo $s'$ de los tiempos de coincidencia hasta ese destino, admitiendo límite por izquierda. Por la marca en común y $t_-(j)>u$,
$$
                t_-(j)\le s'\le\tau_j,\qquad
                      0\le s'-t_-(j)\le 2^{l_j} S_j .
 \tag{717}
$$

**Enumeración y reintegración.** Se descartan ramas sin encuentros. Leyendo $s'$ hay a lo sumo $2+2^{l_j}/\omega$ comienzos posibles de la malla temporal absoluta. En cada uno la posición del primer elegido nuevo determina el centro transversal salvo $10\rho R_j$, con paso $\rho R_j/20$. Hay a lo sumo $402$ posiciones a proponer. Se mantienen todas y se pasa al índice menor con la prohibición ya propuesta. La cantidad de listas completas es a lo sumo $\prod_j C_2 2^{l_j}$ y en el éxito de los reemplazos se encuentra la original. Sólo se usan los relojes de llegada, su entrada a la fecha común, los índices y retrasos y los parámetros globales, sin consultar $u$ ni $i$. Las preguntas a fechas deterministas de los problemas de entrada y continuación, los testigos y las últimas coincidencias son medibles por las mallas y los conos finitos.

Para una lista sea $e=\mathbb P(E\mid\mathcal O)$ y sea $q$ la probabilidad de que el procedimiento la incluya en un nuevo sorteo ordinario dado ese mismo exterior. Por dos sorteos independientes condicionalmente en $\mathcal O$, lo probado implica $e q\ge e p_*^k$. Por tanto $q\ge p_*^k \mathbf1_{\widehat E}$. Integramos cada $q$ en su propio exterior antes de sumar sobre listas. Resultan las probabilidades de inclusión por un mismo procedimiento en una misma ley ordinaria. La cota determinista de la cantidad de listas prueba (715).


## 4. Selección por niveles de pérdida

Con $H_0$ fijado queda libre aumentar un entero $w_*\ge\max(w_0,8/\gamma)$. Ponemos $\delta=2^{-w_*-2}$. En (705) y en éxito de la preparación, si se viola (711), hay más de $(\eta-\epsilon)N$ índices regulares en el rango completo de (706) con
$$
                         1+D_j\le 2^{-w_*}B_j .
$$
En efecto por (654) se tiene $B_j\ge d n^{a/4}$ y se toma $n$ grande después de $w_*$.

Agrupamos los índices consecutivos con $D_j$ constante, incluyendo los irregulares. En cada grupo con $m\ge1$ regulares que cumplen la condición elegimos el último de esos $m$. Le asignamos
$$
 \begin{aligned}
          w_j&=\lfloor\log_2(B_j/(1+D_j))\rfloor\\
             &\ge\max(w_*, w_*+\theta(m-1)-C)\ge\theta m
 \end{aligned}
$$
por (654) desde el primero de ellos y $w_*$ grande. Como retraso $l_j$ tomamos la distancia al primer índice posterior con aumento estricto. Para el grupo que llega al final de (706) se usa como extremo $h+1$, que da $\tau_j=0$ y por tanto aumento estricto respecto del valor finito de ese grupo. El retraso adicional es de a lo sumo cinco índices. Después de cada elegido dentro de su grupo sólo puede haber irregulares en el rango de preparación por monotonía de $B_j$. Por tanto
$$
                         \sum_j(l_j-1)\le\epsilon N+5.
 \tag{718}
$$
Eliminamos las elecciones con $l_j>\gamma w_j/4$. Allí $l_j\ge2$ y el peso eliminado es a lo sumo $(8/\gamma)(\epsilon N+5)\le\theta\eta N/4$ para $n$ grande. Del peso inicial $\ge\theta(\eta-\epsilon)N$ queda $\ge\theta\eta N/2$. Numeramos las elecciones restantes en orden y tomamos la clase módulo $H_0$ de peso mayor. El peso total seleccionado es $\ge\theta\eta N/(2H_0)$. Entre dos seleccionados quedan al menos $H_0-1$ grupos intermedios, lo que da (712) incluyendo la distancia desde el primer aumento estricto al seleccionado siguiente. También (713) por construcción. Por eso se pueden usar en orden creciente las franjas para los rivales de §2.


Para índices, pesos y retrasos fijos, (714) y (715) después de sumar sobre las franjas dan
$$
      \prod_j C_3'2^{l_j-\gamma w_j}
                               \le \prod_j C_3'2^{-3\gamma w_j/4}.
$$
Se retira un factor $2^{-\gamma\theta\eta N/(8H_0)}$ por la cota inferior del peso total. Para cada índice queda la opción de omitirlo y para cada $w\ge w_*$ a lo sumo $Cw$ retrasos. Por tanto la suma de los productos restantes se acota por
$$
              \left(1+\sum_{w\ge w_*} C_4' w2^{-\gamma w/2}
                                       \right)^{C_5 N}.
$$
Las constantes preceden a $w_*$. Se lo elige con el logaritmo en base dos de este último coste a lo sumo $\gamma\theta\eta N/(16H_0)$. Esto da una potencia inversa de $n$ aun sumando sobre las $O(N)$ posibilidades de $h$. Junto a (705) y la preparación de 097 queda probado (711). El sumando uno de (713) limita la resolución a una unidad física para poder aplicar (710), y no se ha supuesto que los aumentos estrictos tengan un tamaño mínimo.
