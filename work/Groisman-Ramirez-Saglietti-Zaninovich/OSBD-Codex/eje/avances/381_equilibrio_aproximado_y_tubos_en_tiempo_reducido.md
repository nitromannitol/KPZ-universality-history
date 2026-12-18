# Equilibrio aproximado y tubos en tiempo reducido

**15 de diciembre de 2026. Objetivo B.** Empezamos el traslado a un horizonte finito de la comparación del tomo X, ahora con las unidades físicas exactas conocidas. Para aproximar el equilibrio ordinario por el browniano, el tamaño espacial de la ventana depende del número macroscópico de avances. El costo de un camino vertical en falta de acceso conserva un factor de la raíz de la duración por fila que debe pagarse junto con la probabilidad de ese fallo.

## 1. Núcleo, unidades y resultados

Fijemos $0<c\le c_0<1$ y escribamos
$$
 \begin{gathered}
   M=c^{-1/2},\quad p=r(c)/M,\quad \Gamma=\sqrt{\chi(r(c))}/M,\qquad
   \alpha=\sigma(c)M^{-1/3},\quad \omega=\tau(c)M^{4/3},\\
   V=V_M,\quad V(z)=M(v(Mz)-1),\qquad
       V'(p)=1,\quad \alpha^3=V''(p)\Gamma^4/2,\quad
                 \omega\Gamma^2=2\alpha^2,\quad \omega^2=2\alpha V''(p).
 \end{gathered}                                                       \tag{1}
$$
Son las unidades de [360, (1)] y [361]. Por [325], [366] y la entrada interior de [360, §2], $\alpha,\omega,\Gamma$ están acotados entre dos constantes estrictamente positivas y $|p|$ está acotado. En la parte próxima al eje $p\to-1$. Sólo en esa parte se requiere $p$ negativo. En la parte complementaria las direcciones y los precios físicos están en compactos interiores fijos.

Usamos el horizonte reducido $S$ grande, duración física $M^2S$ y $B=S^{1/3}$, con una fase $\theta\in[0,1)$. Sea
$$
 \begin{aligned}
  \Delta&=(\omega B^2)^{-1},\qquad
   i(x)=\lfloor\theta+x/\Delta\rfloor,\qquad
   j(y)=\lfloor\theta+S+y/\Delta\rfloor,\\
  P(x;y)&=\frac{H_{0,M^2S}(i(x),j(y))/M+p(j(y)-i(x))-M S v(Mp)}
                              {\alpha B}.
 \end{aligned}                                                       \tag{2}
$$
Usamos $H$ crudo con valor $-\infty$ sin acceso en los relojes ordinarios bilaterales de Poisson de tasa uno, incluyendo las marcas derechas en tiempo. Se admiten traslaciones deterministas de filas y tiempos. Para $\beta$ browniano bilateral de varianza 2, anclado en cero, independiente de los relojes, sea
$$
       P f(y)=\sup_x\{f(x)+P(x;y)\},\qquad
       X_f(y)=P f(y)-f(y),\qquad f_u(x)=\beta(x)+2ux .
$$
En una celda de origen se toma el supremo, aunque el extremo abierto pueda no alcanzarse. Para cada fila terminal, en duración fija el número de filas de origen viables es finito casi seguramente. En efecto se requiere una cadena de avances, cuya longitud hacia atrás está acotada por el conteo de un proceso de tasa uno, al tomar siempre la última marca hacia atrás. Hay un candidato en la misma fila. Sobre compactos hay sólo una cantidad finita determinista de celdas de destino.

Para toda $g$ determinista de constante de Lipschitz $\le2$, $f=\beta+g$, y toda ventana $I_0$ de longitud uno, se tiene
$$
     \left\|\sup_{I_0}|X_f|\right\|_q+
       \|\mathcal R(f,I_0)\|_q\le C_q \qquad(1\le q<\infty),         \tag{3}
$$
donde $\mathcal R$ es la máxima oscilación transversal de los caminos a cualquiera de esos destinos que, con su origen real y la entrada, queden a distancia $\le1$ del supremo. La coordenada de la fila $i$ en tiempo reducido $t$ es $\Delta(i-\theta-t)$. Se incluyen ambos lados de cada salto. Se obtiene además la propiedad de tubos de [289, (4)] para $X_{f}$, en la forma de §2.

Hay $\rho>0$ tal que para $|u|\le1$ y cualquier intervalo compacto $I$ de longitud $\le S^\rho$ con $y_0\in I$, escribiendo $Y^\circ=Y-Y(y_0)$,
$$
 \boxed{\begin{aligned}
      |\mathbb E X_{f_u}(y_0)-u^2|&\le C S^{-\rho},\\
      W_1\big(\mathcal L((P\beta)^\circ|_I),
                    \mathcal L(\beta^\circ|_I)\big)&\le C S^{-\rho}.
 \end{aligned}}                                                      \tag{4}
$$
La métrica es la de la norma uniforme, en el espacio separable de funciones continuas más funciones constantes en las celdas deterministas de llegada. Las cotas son uniformes en fase, dirección, $u$ y desplazamientos deterministas. Los supremos en esos parámetros se toman fuera de las esperanzas.

La comparación se adapta de la carpeta de densidad fija, en lectura el 15 de diciembre. En `../avances/auditoria_kpz/` se usaron [N288](../../avances/auditoria_kpz/alternativas/finito_entrada.md), 1c10fb64b78cdb49 líneas 5–90 y su [segunda lectura N294](../../avances/auditoria_kpz/lecturas/finito_entrada.md), f4a2b40d40cc9950, inicio y §§2–3. Estado LF1–2 verificado en `DEPENDENCIAS.md`, 47f5b15660b734a1. Los insumos de potencia en el interior son JP8 o JQ2, JQ1 y JQ3 con sus versiones en N294. Rehacemos el argumento en (1). Los resultados de equilibrio del eje ya usan la identificación cualitativa con las unidades adaptadas, ahora comprobada también en [376]–[377]. No se supone una tasa de convergencia al paisaje.

## 2. Control del máximo en la losa

Para $I_0$ basta trasladar su extremo izquierdo a cero, cambiando la fase a la parte fraccionaria de $\theta+\inf I_0/\Delta$ y trasladando las dos familias de filas por el mismo entero. La ley de los incrementos de entrada y la cota Lipschitz se conservan. Por [361, (1)] y (1) de aquí, todo candidato de oscilación $R_0$ hacia esa ventana tiene premio centrado en las unidades de (2) a lo sumo
$$
                   Z-c_1\min(R_0^2,B R_0)
$$
con $c_1>0$ uniforme y $Z$ de momentos de todo orden uniformemente acotados. En efecto el tiempo regularizado en [361] es $(1+S)/S$, el peso en el punto final está acotado y el ancho espacial sólo cambia por un factor $\omega$. La fase añade a todas las coordenadas de fila la misma constante de módulo $\le\Delta$. El origen real de cada candidato queda a distancia $\le R_0+2\Delta$ del destino real. Por el máximo browniano en radios diádicos,
$$
       f(x)-f(y)\le 2(R_0+2\Delta)+Z'(1+R_0)^{3/4},
                   \qquad y\in I_0 ,
$$
con el mismo tipo de control de momentos. Para $S$ grande se absorben los términos con $R_0$ dejando un techo $Z''-R_0$ para la corriente de cualquier candidato.

El mismo argumento se aplica con el perfil de entrada de un equilibrio ordinario a precio $M z$ para $|z-p|\le C/B$ centrado por su propia pendiente, dividido por $M\alpha B$ y con deriva escalonada $2u\Delta(i(x)-i(0))$ añadida. En este caso se paga otra constante por el redondeo. El máximo de la parte centrada hasta radio $R\ge1$ tiene norma $q$ a lo sumo $C_q\sqrt R$ por [282, (2)] y, en un compacto interior, por el control de gradientes utilizado en N288, línea 42. La suma en coronas con exponente $3/4$ converge.

Para un piso común se toma en (2) $x=y$ en toda la ventana. Por [287, (1)] y [325, (4)] en la parte próxima al eje, y (Puente-E) de la entrada interior de [360, §2] para las demás direcciones, el supremo de los módulos con piso en la altura tiene momentos uniformes y el fallo de acceso simultáneo cuesta $\le C\exp(-d_0 M^2S)$. Para cada orden de momento se puede dividir la prueba en $M$ superior al umbral de [287] y el intervalo complementario, que corresponde a un compacto interior fijo para ese orden. En el fallo se toma el punto real $x=y+S\Delta$ que da $i(x)=j(y)$. El camino vertical tiene pérdida de centro a lo sumo $C M S^{2/3}$, pues $v(Mp)$ está uniformemente acotada. El incremento de entrada en toda la ventana cuesta en norma $2q$ a lo sumo $C_q(1+S^{1/3})$. El producto
$$
 (1+M S^{2/3})\,\exp(-d_0M^2 S/(2q))
$$
está uniformemente acotado, incluso cuando $M$ crece sin restricción a $S$ fijado. Así el piso de la corriente tiene todos los momentos pedidos, por Hölder. Comparar con $Z''-R_0$ prueba (3), también para la entrada ordinaria indicada.

Para una lista determinista finita de destinos, en cada $y$ y $D\ge1$ restringimos el origen real y toda la trayectoria a coordenadas en $[y-D,y+D]$, asignamos corriente cero sin acceso restringido y proyectamos la corriente a $[-D,D]$. Para $D$ mayor que una constante, en el acierto $\mathcal R(f,[y,y+1])<D/2$, $|X_f(y)|\le D$, el resultado no cambia por aproximación desde dentro de las celdas. Para $D$ menor basta la salida cero aumentando las constantes. El fallo por destino es a lo sumo $C_j D^{-j}$ para cada $j>0$ por (3). Se usan sólo las marcas de las porciones deterministas de las filas dentro del tubo y los incrementos de $f$ en ese intervalo. Se puede decidir la permanencia de un camino con una lista de cobros y las posiciones entre ellos. Los auxiliares de marcas de grupos separados más de $2D$ son conjuntamente independientes e independientes de la entrada. La familia es única para toda la lista en el sentido de que se construye en los mismos relojes, sin multiplicar el error por el tamaño al estimar un destino. También se puede recortar sólo el origen real y la corriente, conservando la misma cota de fallo.

## 3. Precio inclinado y transporte del perfil

Para $|u|\le1$ y determinista ponemos
$$
    z=p-\frac{2u\alpha}{\omega B},\qquad
    F_z(x)=\frac{h_{i(x)}(0)-h_{i(0)}(0)+Mp(i(x)-i(0))}{M\alpha B}
$$
bajo el equilibrio a precio $M z$, independiente de los relojes de la losa. La entrada $F_z$ es exactamente el perfil escalonado de §2. Todos los anclajes se pueden trasladar al cero a costa de un cambio de fase, pues se restan los niveles y se trasladan ambas filas de cada consulta. Al evolucionar, la fórmula de máximo da
$$
  P F_z(y)=
   \frac{h_{j(y)}(M^2 S)-h_{i(0)}(0)+ M p(j(y)-i(0))-M^2 S v(Mp)}
                                      {M\alpha B}.                  \tag{5}
$$

Hay $a_0>0$ tal que en $[-L,L]$, $1\le L\le 4 S^{1/4}$, se pueden acoplar las entradas con
$$
           \mathbb E\|F_z-f_u\|_{\infty,[-L,L]}
                             \le C(1+L) S^{-a_0}.                 \tag{6}
$$
En efecto tomemos $n=\lceil(L+1)/\Delta\rceil$, $k_x=i(x)-i(0)$. Se tiene $\Delta\le1$, $|k_x|\le n$ y $|k_x\Delta-x|\le\Delta$. Con $S_z$ de [282], el perfil centrado de la entrada es
$$
             \frac{\sqrt n}{\alpha B}
             \left(\frac{S_z(n\,\cdot,0)}{\sqrt n}\right)(k_x/n).
$$
Por [356, (2)] se reemplaza el perfil entre paréntesis por $\Gamma\mathcal B$ con $\mathcal B$ browniano bilateral estándar a costo $C n^{-e}$ en media del supremo en $[-1,1]$, con algún $e>0$. La diferencia $|z-p|\le C S^{-1/3}$ es menor que $n^{-1/4}$ para $S$ grande en el rango de $L$. Se usa [356] cuando $M$ supera un umbral fijo correspondiente a una sola elección de $e$.

En el compacto interior complementario usamos [las tasas de N245](../../avances/auditoria_kpz/alternativas/potencia.md), 93d0ac1ebf1a3cfb líneas 4–19, verificadas según N294 §1. La cota acotada Lipschitz en $[-1,1]$ con precio físico $Mz$ se vuelve $W_1$ con otra potencia usando las segundas normas uniformes del supremo. En efecto se ancla un test 1-Lipschitz en el perfil nulo y se proyectan sus valores al radio $n^{e'/2}$ si la tasa de partida es $n^{-e'}$. El costo de proyección es $O(n^{-e'/2})$ y ése es también el costo del test truncado por dualidad. Cambiar el coeficiente $\sqrt{\chi(Mz)}/M$ por $\Gamma$ cuesta $O(S^{-a_1})$, $a_1>0$, por JQ1 y el piso de $\chi$ en ese compacto. Aquí $M$ es acotado y $|Mz-Mp|\le C S^{-1/3}$. Se conserva un exponente positivo común.

El prefactor $\sqrt n/(\alpha B)$ es $O(\sqrt{1+L})$. Por escala y (1) el resultado con la deriva restaurada se puede realizar como $\beta(k_x\Delta)+2u k_x\Delta$ pues $\Gamma^2/(\alpha^2 B^2\Delta)=2$. Volver a $x$ cuesta $C(1+L)\Delta^{1/4}$ en primera norma por suma de las seminormas brownianas de orden $1/4$ sobre intervalos unitarios ampliados. Esto prueba (6) por acoplamiento en los espacios separables indicados. Se pueden recuperar los perfiles completos por sus leyes condicionales, conservando los relojes futuros independientes.

Tomemos $0<\rho<\min(1/8,a_0/4)$, que se podrá reducir. Tras trasladar $y_0$ a cero basta comparar las entradas en $[-4 S^\rho,4 S^\rho]$ para las salidas en $I$. Salvo fallo de cualquier potencia de $S^{-1}$, para las dos entradas el recorte no afecta los supremos a la vez en $I$, por (3), la unión sobre $O(1+S^\rho)$ ventanas y el control del origen real por la oscilación. En el acierto, las diferencias uniformes de salidas están acotadas por la norma de la diferencia de entradas en la ventana. En el fallo se usan las segundas normas de las salidas ancladas o de los niveles en cero, de crecimiento polinómico en $S$ por (3) y el control de la entrada. Así se sustituye $f_u$ por $F_z$ con costo $O(S^{-\rho})$ tanto para la media en cero como para la ley de los incrementos de salida en $W_1$. Para $u=0$ estos últimos desde $F_p$ son exactamente los de la entrada ordinaria a precio $Mp$ con fase final, por (5) y estacionariedad temporal. Aplicar (6) otra vez prueba la segunda línea de (4).

En cero la corriente media en (5), por la pendiente y el flujo del equilibrio, vale
$$
 \begin{aligned}
   \frac{S(V(z)-V(p))-(z-p)(j(0)-i(0))}{\alpha B}
    &=\frac{2\alpha V''(p)}{\omega^2}u^2+O(B^{-\gamma}+B^{-2})\\
    &=u^2+O(B^{-\gamma}+B^{-2}).
 \end{aligned}
$$
Aquí $|j(0)-i(0)-S|\le1$ y se usa el módulo Hölder de $V''$ de [366, (1)] o de JQ3 a $M$ acotado, con algún $\gamma>0$ uniforme. Reduciendo $\rho$ a lo sumo a $\gamma/3$ queda (4).

## 4. Ventanas polinómicas y cambio de fase

Para aplicar el cálculo de N288–N293 usamos $l\ge2$ auxiliar. Escribimos $\simeq$ si para cada $D>0$ la diferencia es $\le C_D l^{-D}$ con $l$ suficientemente grande y $S\ge l^{a_D}$ para cierto $a_D$ fijo. Todas las constantes son uniformes en $c$ y la fase. Se permiten para cada aplicación ventanas de longitud y costos acotados por una potencia fija de $l$. La definición es estable bajo sumas polinómicas en $l$ y productos por factores de costo polinómico en $l$. No autoriza multiplicar el error por potencias de $S$.

Por (4), $\mathbb E X_{f_u}(y)\simeq u^2$ y la ley de incrementos de $P\beta$ se puede sustituir por la browniana con ese error en toda ventana de longitud polinómica, para tests de cota y constante de Lipschitz polinómicas. También se admiten productos por polinomios de grado fijo en los incrementos de la salida en la misma ventana, sustituyéndolos también en la expresión browniana, con número de términos y coeficientes de crecimiento polinómico. En efecto por (3) y la unión sobre las ventanas unitarias, las normas de todos los órdenes del supremo de los incrementos anclados se acotan por $C_q(1+|I|)^2$. Se truncan a una potencia estrictamente mayor que el grado de esta cota en $l$, aplicando luego (4) al producto truncado. La excepción se paga al orden requerido por Hölder.

Para intervalos de longitud polinómica, si $a$ y $b$ positivos y sus inversos son de crecimiento polinómico en $l$ y $b/\sqrt a$ crece al menos como una potencia positiva de $l$, la probabilidad de una oscilación de $P\beta$ mayor que $b$ en algún par de distancia $\le a$ de la ventana es $\simeq0$. Ese módulo es 2-Lipschitz en el perfil reanclado. Se compara al umbral browniano $b/2$ y se usa reflexión en $O(1+|I|/a)$ intervalos de longitud $2a$. En particular para $|y-y'|\le\Delta$,
$$
                \|X_\beta(y)-X_\beta(y')\|_q\simeq0
                    \qquad (1\le q<\infty).
$$
Se puede tomar $b=l^{-m}$, $a=l^{-2m-2}\ge\Delta$ con $m$ arbitrariamente grande, usar el módulo también para $\beta$ y pagar la excepción por (3). Los incrementos de entrada y las corrientes a entrada $\beta$ son conjuntamente estacionarios en traslaciones múltiplos enteros de $\Delta$. Así trasladar por una misma cantidad real todos los argumentos de un momento mixto de grado fijo de corrientes e incrementos de entrada de longitudes polinómicas produce error $\simeq0$. Basta separar la traslación de red más próxima y usar el cálculo anterior, los momentos brownianos y Hölder. No se pide una ley estacionaria continua exacta del aproximante.

## 5. La geometría de los intercambios

En el horizonte reducido total $K$ usemos las unidades de (2) con $S=K$ y, en cada tiempo $t$ de la unidad, la fila
$$
                  i_t(x)=\lfloor\theta+Kt+\omega K^{2/3}x\rfloor .
$$
Esto define $A_{s,t}$ en las unidades totales con centro $(t-s)M K v(Mp)$ en altura reducida y el precio $p$ sobre el avance real, antes de dividir por $\alpha K^{1/3}$. La composición es exacta porque cada índice de corte es alcanzable como índice de alguna abscisa y los centros se suman. Las losas de interiores disjuntos son independientes por las inclusiones de marcas. A duración $v_0>0$ se tiene la ley de (2) con $S=v_0K$, fase $\{\theta+Ks\}$, coordenadas divididas por $v_0^{2/3}$ y altura final multiplicada por $v_0^{1/3}$.

Para el $n$ de [377] sea $K\ge n^3$. Entonces [377, (1)] se satisface para los pasos y restos requeridos. En efecto con $b=v_0^{2/3}$, $u=n^{\epsilon/1000}$ y $L=u^{10}$, $B=S^{1/3}\ge n^{2/3}$ domina $u^4$. En las unidades de $S$, se traslada la salida a cada intervalo $[j,j+1]$, $j\in\mathbb Z$. El mismo techo de [361] que en §2 da, con $r=|x-z|/b$ para los argumentos totales $x,z$, en $z/b\in[j,j+1]$,
$$
      A_{s,t}(x;z)/\sqrt b\le Z_j-c_2\min(r^2,B r).
$$
Se usó la oscilación al menos $(r-2\Delta)_+$ y se aumentó $Z_j$ en una constante. Para el supremo de la parte negativa en la diagonal en la misma caja sólo se necesita $|z|\le4L$, por lo cual basta [287] y el control de acceso de §2. El fallo de acceso total cuesta $\le C(1+L/b)e^{-d_0 M^2 S}$. Tanto $Z_j$ como el máximo diagonal con piso tienen momentos uniformes de todo orden. Para cada $q>4$ la suma de Markov con los pesos $u(1+b|j|)^{1/4}$ cuesta $C_q u^{-q}/b$ usando una constante suficientemente pequeña en el umbral. Como $b\ge n^{-2/3}$ se consigue cualquier orden fijo de fallo. Esto da la cota con el peso y la constante de [377, (1)] reduciendo la constante de descuento. La fase de cada traslado queda comprendida en los mismos controles. $\square$

Incluso en el fallo, hacia cada destino de una composición mixta de [377] se consulta en el resto de OSBD un número finito aleatorio de celdas de origen. En su cierre compacto es acotado el perfil continuo de referencia desde el horizonte, incluso si se agrega el paso de referencia al prefijo. Si el paso es de OSBD se usa la misma finitud para los orígenes del intervalo ampliado, y sin resto se aplica una u otra observación al único destino. Así las acciones mixtas son finitas. Para la referencia se usa el descuento parabólico en cada duración positiva y el crecimiento a lo sumo lineal de la entrada.

El §5 verifica sólo la parte geométrica de [377] en OSBD. El equilibrio en (4) es para entradas brownianas independientes. Para verificar las comparaciones de una entrada arbitraria en [377] faltan la comparación de masas de barreras y el control de cuánto cuesta pasar de éstas a datos deterministas.
