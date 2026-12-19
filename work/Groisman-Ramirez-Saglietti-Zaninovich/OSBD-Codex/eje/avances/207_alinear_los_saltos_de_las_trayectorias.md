# Un cambio de parámetro para toda la trayectoria

**14 de diciembre de 2026.** Usamos el control de dos alternativas de [206] para alinear los saltos en la topología $J_1$. La selección discreta se construye por un argumento de cortes enteramente en los relojes originales.

## 1. Enunciado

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

## 2. Selección discreta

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

## 3. Alinear las transiciones grandes

Usamos una partición uniforme de $I$, de paso $d_*\le d$, con $\lceil |I|/d\rceil$ celdas. Sean $P_i=\Gamma_{\xi_i}$ las geodésicas únicas de sus nodos, ordenadas punto a punto. Consideremos dos funciones $F,G$ de $I$ en $C([s,t])$, continuas por la derecha con límites a izquierda, tales que para un $b_0>0$ ambas cumplen (2) con error a lo sumo $b_0$ en lugar de $2R^{-40}$. En los nodos ambas distan a lo sumo $b_0$ de $P_i$ y dentro de cada celda distan a lo sumo $b_0$ de alguna de las dos curvas de borde. Supongamos que la última celda tiene $\|P_{i+1}-P_i\|\le 5 b_0$.

En cada celda con $\|P_{i+1}-P_i\|>5 b_0$ las dos bolas cerradas de radio $b_0$ están separadas. Pasar de la de la derecha a la de la izquierda es imposible, aplicando el orden con error en un tiempo de distancia máxima. Cada función hace entonces un único cambio de bola en $(\xi_i,\xi_{i+1}]$, con el valor en ese cambio dentro de la bola derecha. Esto se sigue de la continuidad a derecha y los valores de borde, y se refiere sólo al cambio de bola, no al resto de los saltos.

Hacemos coincidir los cambios de $F$ con los de $G$ mediante una $\lambda$ lineal por tramos que fija los extremos de $I$. Las fechas de cada lista están estrictamente ordenadas y son interiores, por la hipótesis sobre la última celda. Se tiene $\|\lambda-\operatorname{id}\|_\infty\le d_*$. En la misma celda las dos evaluaciones $F(\xi)$ y $G(\lambda(\xi))$ distan a lo sumo $7 b_0$, pues si hay transición grande las dos están del mismo lado de ella. Si están en celdas vecinas, ambas distan a lo sumo $6 b_0$ del borde común. En efecto, en la celda de la izquierda una transición grande ya debió ocurrir para la evaluación que queda en ella, por alineación y porque la otra evaluación ya alcanzó el borde común. En la derecha una transición grande aún no pudo ocurrir por el argumento inverso, pues es estrictamente posterior al borde común. Para una celda pequeña se suma $5b_0$ al radio. El paso uniforme permite siempre escoger celdas iguales o vecinas. Así
$$
                  d_J(F,G)\le\max(d_*,12 b_0).                    \tag{3}
$$

## 4. Aplicación y lados

Aplicamos [206, §§1–3] con $q=0$, $a=C R^{-3}$, $d=R^{-15/8}$, $r=R^{-3/8}$. Su prueba vale idénticamente para la punta final variable. En ese caso se intercambian los prefijos en el contacto y se usa la versión de [204, (1)] con la ventana chica al final. La transferencia en [185, (1)] tiene la misma orientación discreta de siempre.

Tomamos $F=\Gamma^+$, $G=F_K$. Las hipótesis de §3 se verifican con $b_0=r+C E_R(0)$ por [206, (2)], [185, (1)], [205, (1)] y (2) de esta nota, para $K$ grande. Para la última celda imponemos que su variación de borde no exceda $5 b_0$, con fallo adicional $\le C d/r$ por [196, (1)]. Es menor que el orden del error de [206]. Se sigue (1) de (3). También se pueden tomar listas finitas de los dos tipos de familias con el mismo campo y con cambios de parámetro separados.

Si los tiempos móviles son continuos a izquierda y se usa $[u,v)$, la selección es continua a izquierda y tiene límites derechos por el mismo argumento de listas. En §2 basta hacer la selección y comparar en el orden lexicográfico de pares (tiempo, etiqueta), con etiqueta cero para las dos puntas físicas y uno para cada marca. Los cortes internos son la punta inicial o la última marca recogida en la columna correspondiente. En ese orden el intervalo abierto a izquierda y cerrado a derecha incluye exactamente las marcas físicas de $[u,v)$, y cada marca tomada es estrictamente posterior a la punta inicial. Esto prueba el orden (2) al olvidar las etiquetas, pues los cortes resultantes encierran las marcas como se pide en [185]. Con tiempo móvil no decreciente y continuo a izquierda se tiene constancia local de las listas a izquierda. Para comparar con $\Gamma^-$ se refleja el parámetro y se niegan ambas funciones, de modo que vuelven a ser continuas a derecha y ordenadas con el mismo error. Se aplica §3 imponiendo ahora la cota de variación a la primera celda. Así (1) vale también a izquierda con la correspondiente distancia.

## 5. Procedencia y alcance

Usé la idea del cambio lineal por tramos del cap. 42 §2 del tomo II de densidad fija, `../avances/objetivo_2/manuscrito_paisaje.md`, SHA-256 `08402d919997f285` abreviado, consulta del 14 de diciembre. Dictámenes favorables en `../avances/objetivo_2/paisaje/revision.md`, `fd6cfdfdbc8191df`, §§8 y 14. Allí se parametriza por una pendiente transformada y se consideran perfiles de equilibrio ordinario anclados con cambios exactos en ventanas espaciales. El control de dos cambios usa (CU) y pendientes en un compacto interior. Su formulación para el horizonte no da (1) al hacer tender $c$ a cero. En particular [205, (2)] excluye aquí una aproximación basada en la finitud del número de saltos de las trayectorias completas.

En §3 se demostró la variante determinista que sólo alinea cambios entre bolas separadas. No hay constantes de densidad en ese argumento. Todos los insumos estocásticos son de esta línea, con las escalas y uniformidad de [206, §4]. No se necesita un horizonte estacionario ni una transferencia cuya prueba use a su vez el resultado de esta nota. Tampoco se ha establecido orden para un perfil arbitrario cuando cambia el origen. Para ese caso [206] sigue dando el resultado del grafo.
