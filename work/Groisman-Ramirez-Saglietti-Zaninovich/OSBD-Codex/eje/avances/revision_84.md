# Revisión independiente de las bifurcaciones en celdas activas

**13 de diciembre de 2026. Dictamen favorable.** Revisé [84](84_bifurcaciones_en_celdas_activas.md) en las hipótesis de [83](83_geometria_de_la_sustitucion.md). La localización, la transferencia de la marca y la suma de las probabilidades funcionan con la lista determinista del enunciado. La prueba escrita de [84, (6)] es válida usando [82, (1)] para el núcleo entero. Doy además en §§4–7 una prueba directa de (6) a la altura finita $q$, con $B=250$. En esa vía la primera línea de [83, (2)] basta para el cambio de ley en [84]. Se puede prescindir aquí de [82] y de la restricción sobre $p$ procedente de ese resultado.

## 1. Localización y leyes de los cortes

Fijo $\nu,p,\eta$ como en [83, (1)], la altura de un paso interior y una lista de $D$ pares de desplazamientos. Todas las comparaciones asintóticas son para $\ell$ grande, uniformes en $\lambda,m$ en ese rango. En particular $L$ crece como mínimo como una potencia positiva fija de $\ell$, por pequeña que sea. Llamaré despreciable a un error $O_A(H^{-A})$ para cada $A>0$. Las potencias fijas de $H,\ell$ y las uniones polinómicas conservan este carácter.

Los conjuntos $E_i$ son compactos no vacíos. La marca equivale a que el máximo restringido al cerrado $J^+$ alcance $b_i-L^4s_d$ o más. Es medible por [29, §1](29_varias_sustituciones.md), y la constancia de diferencias continuas en $J$ se prueba en un denso numerable con los extremos. Por [83, (8)], en el acierto todo testigo de una marca tiene módulo $\le C L^4 w_m$. Su distancia a $z$ es $\le 5a_0/2$, también en el resto terminal. Esto implica $|z|\le L^6 w_m$ y queda margen de al menos $3w_q$ a ambos lados dentro de $I$. Se descartan los centros lejanos antes de hacer la unión.

Las cuentas que controlan las dos nuevas franjas son
$$
 \frac{q}{\min(n,h)}=O(H^{-3/32}),\qquad
 \frac{w_m q}{w_q\min(n,h)}
       =O(H^{-1/24+1/32})=O(H^{-1/96}),\qquad
 \frac{L^6 w_m}{q\lambda}=O(L^6 H^{1/8}m^{-1/3})=o(1).
$$
Los redondeos sólo modifican constantes. En particular $q\ge \ell^{1/1000}$ y $q\ge m/H^2$. Para las puntas $v\in z+w_qT$, por [74, (4)](74_cortes_con_dos_leyes.md) desde la salida del prefijo y desde la entrada del sufijo, el corte de cada óptimo está a distancia de $z$, en unidades $w_q$, a lo sumo
$$
                     2+CL+C'L^6H^{-1/96}<L^5.
$$
Se usó que la interpolación desde $v$ se desplaza a lo sumo $C L^6w_m q/\min(n,h)$. Las pendientes efectivas son comparables a $\lambda$ tanto en las cajas iniciales como en todas las piezas restringidas, incluidos los largos de alturas $n-q,h-q$. En todo el recorte el piso es inactivo en el acierto por [74, (2)]. Los centros se suman dentro de cada ley con su misma tangente. El nivel omitido entre las bandas no genera una corrección en función de $v$.

Así, al analizar un índice y un centro admisibles, se pueden tomar
$$
 f(u)=s_q^{-1} B_{0,n-q}(x_i,z+w_q u),\qquad
 g_0(v)=s_q^{-1}\widetilde Q_{n+d+q,h-q}(z+w_qv,y_i),\qquad u,v\in U .
$$
Se condiciona en estas filas de los dos extremos bajo la ley producto original. Las dos franjas de altura $q$ restantes son independientes entre sí y de lo revelado, y en la primera se usa el mismo núcleo para $F,A$. El acierto de localización da una inclusión de eventos y se paga su fallo sin imponerlo al condicionar. La reducción no requiere que las excepciones de localización sean uniformemente pequeñas dadas las filas reveladas.

## 2. Prueba de la marca bajo el cambio de ley

Para una marca, el testigo en $J^+$ supera o iguala el máximo en $z+w_qT$ menos $L^4s_d$, porque esa ventana está en $I$. Tras normalizar se obtiene $\mathcal M(c)$ con $c=L^4r$, y la no constancia corresponde a $\mathcal B$ de [84, (4)]. Tenemos $J_0\subset J_1\subset[-1/2,1/2]$ y $|J_1|\le 5L^3r^2$. Se fijan también las filas de la primera franja, por lo que $\mathcal B$ es conocida. Si $Y$ es el máximo original en $T$ y $Y_1$ el restringido a $J_1$, el aumento al usar $F+2c{\bf1}_{J_1}$ es
$$
     (2c+Y_1-Y)_+,\qquad
 c{\bf1}_{\mathcal M(c)}
       \le (2c+Y_1-Y)_+\le 2c{\bf1}_{\mathcal M(2c)}.
$$
El perfil aumentado sigue siendo semicontinuo superior por el signo del salto en el cerrado. Los dos perfiles de prueba se extienden por $-\infty$ a un intervalo común, de longitud a lo sumo $4L^5\le H^2$ en unidades $w_q$. Los núcleos con piso y browniano son finitos en ese cuadrado y sus normas integrables. Por tanto en [29, (1)] se puede mandar el umbral a $-\infty$ después de añadirlo al ensayo de parte positiva, por convergencia a la media de la variable truncada por abajo. El sumando determinista desaparece entre las leyes. Se paga $H^{-200}$ por cada uno de los dos máximos por [83, (2)]. Multiplicando la desigualdad condicional por $\mathbf 1_{\mathcal B}$, integrando y dividiendo por $c$ resulta [84, (5)]. No se condicionó la nueva ley en la marca ni se mantuvo fijo el testigo.

## 3. Vía escrita de [84, (6)]

Para $f,g_0$ fijos, las aplicaciones de cada núcleo continuo a sus perfiles en las ventanas compactas son Lipschitz de constante uno en norma uniforme. La prueba de constancia es medible incluso si su frontera tiene masa. La ley producto de dos núcleos de tamaño $q$ se puede sustituir sobre $[-2L^5,2L^5]^2$ por la de dos de tamaño $M$ con error $O(H^{-200})$, pasando por dos hojas independientes según [83, (2)] y [82, (1)](82_variacion_hoja_browniana.md). En particular la comparación conserva la dependencia que define $\mathcal B$. Se transfieren los eventos de los núcleos antes de introducir una segunda línea.

Para $N=\lceil e^L\rceil$ se tiene $\log(2+N)\asymp L$, $N^{-1}\le r\asymp H^{-7/24}\le1$ eventualmente. Primero, dados todos estos parámetros, se puede tomar $M$ arbitrariamente grande. La ventana, $2c/r$ y $|J_1|/r^2$ requieren sólo potencias fijas de $L$. Se puede calcular en $[-4,4]$ para dejar margen de dos en los puntos de $J_1$. En la primera franja se traslada el origen de la transformación ordenada a $-2L^5$, a la izquierda de $U$. Por [31, (1)](31_pisos_en_el_maximo.md), si $F-A_1$ no es constante en $J_0$, aumenta entre sus extremos. El supremo de $X_2-A_1$ de esa recursión se alcanza en algún $y\in J_0$ con $F(y)=X_2(y)$. La franja opuesta se lee con filas y tiempo invertidos. Esto transforma las puntas $(t,v)$ en $(-v,-t)$ conservando la duración y el centro. La prueba de máximo en $J_1$ produce un $t$ con $[t-1,t+1]\subset T$, posiblemente distinto de $y$. Esto es exactamente lo permitido por [31, (6)]. El exponente de $L$ obtenido es independiente de $\eta$ y se vuelve a $q$ por la comparación ya indicada. Aplicar directamente un resultado en el orden de límites de [31] con $M=q$ requeriría una justificación adicional. Sigue una que además explicita el exponente.

## 4. Variante directa a tamaño finito. Comparaciones y regularidad

En lo que sigue uso [28, §1](28_suavizado_browniano.md) para la representación ordenada y la ley de puentes, las identidades exactas de [30, §§2–3](30_caras_brownianas.md), las cotas brownianas de [74] y las de [76](76_traslacion_de_la_hoja.md) y [81](81_conteo_y_brechas_gue.md). No se pasa por un límite en el número de filas. La afirmación a probar para las dos franjas brownianas independientes de tamaño $q$ es
$$
     \Pr_{\rm br}\big(\mathcal B\cap\mathcal M(2c)\big)
            \le C L^{250}r^4+O_A(H^{-A}) .                     \tag{R1}
$$
Se fijan los perfiles arbitrarios de [84, (3)]. Se tiene $L^{1000}r=o(1)$ y $L^{100}=o(q^{1/3})$. Todo fallo de orden $C\exp(-c_1 L^\beta)$ con $\beta,c_1>0$ fijos es despreciable. Escribo
$$
   z_*=\sup J_1,\qquad D_0=L^8,\qquad K_4=L^{10},\qquad
   \rho=L^{13}r.
$$

**Comparación estacionaria.** En la coordenada de [28, (1)] se eligen las dos derivas originales $\sqrt q\pm D_0q^{1/6}/2$, estrictamente positivas. Por [30, §§2–3], sin requisito de escala adicional, se obtiene una pareja de salidas estacionarias $V,U_+$ cuya ley de incrementos es la de
$$
 V=W_-,\qquad U_+=W_-+\mathscr J,\qquad
 \mathscr J(t)=\sup_{v\le t}\big(W_+(v)-W_-(v)\big)
$$
para movimientos independientes de dos lados, varianza dos y derivas $\pm D_0$ según el subíndice. $U_+$ es browniano de deriva $D_0$ en incrementos. El pasado de incrementos de $U_+$ hasta $z_*$ es independiente, conjuntamente, de la brecha exponencial de parámetro $D_0$ entre $\mathscr J$ y $W_+-W_-$ en $z_*$ y de los incrementos futuros de ambos conductores. La brecha también es independiente de esos futuros. Esto usa la construcción por filas para la pareja y la ley de representación para los sucesos de sus incrementos.

Compruebo la localización necesaria para obtener $V\preceq A_1=A\preceq F\preceq U_+$ en $[-4,4]$, donde $X\preceq Y$ significa que $Y-X$ es no decreciente. Para salida $y=\pm4$ y cada marginal de signo $\epsilon=\pm1$, tras restar la entrada estacionaria en $y$ se maximiza en $a=x-y\le q^{1/3}/2$ la expresión
$$
      W(x)-W(y)+\epsilon D_0 a+P_q(x,y)
$$
con $W$ sin deriva de varianza dos. Hasta $|a|\le\ell^{3\nu+6}$ estamos en una ventana física de grado fijo, adecuada para [74, (1)]. Salvo fallo despreciable, simultáneamente
$$
  P_q(x,y)\le CL-c_1 a^2/(1+|a|),\qquad
  |W(x)-W(y)|\le CL\sqrt{1+|a|}.
$$
La segunda cota sigue por reflexión en intervalos diádicos. En el lado $\epsilon x\le 2L^5$ la expresión completa está acotada por $D_0(2L^5+4)+CL^2=o(D_0^2)$. Para el ensayo $a=\epsilon D_0/2$ se tiene por [74, (3)] en la pendiente efectiva $\lambda(1-2a q^{-1/3})$,
$$
  P_q(x,y)=-q^{2/3}\big(1-\sqrt{1-2a q^{-1/3}}\big)^2+O(L).
$$
Así el ensayo vale $(1/4+o(1))D_0^2$.

Fuera de esa ventana sólo resta $a<0$. Para $M\le |a|\le 2M$ con $M=2^b\ell^{3\nu+6}$, $b\ge0$, las $q$ trayectorias de [28, (1)] se leen en un intervalo determinista de longitud $\le C M q^{-1/3}$. Por reflexión, la suma de las oscilaciones de los conductores multiplicada por $q^{1/6}$, más el módulo del incremento de $W$, es a lo sumo
$$
                C L 2^{b/4} q\sqrt M=o(q^{1/3} M)
$$
uniformemente en $b$, salvo fallo total $\le C(q+1)\sum_{b\ge0}e^{-c_1 L^2 2^{b/2}}$. Domina el término $-2|a|q^{1/3}$ del centrado, incluso con $D_0|a|$. Esto prueba que se alcanza el supremo y se excluye el lado indicado. Como en [30, §4], por cruce de trayectorias basta controlar la entrada extrema del signo menos en la salida derecha y la del signo más en la izquierda. Se obtiene el orden de incrementos simultáneamente para todo perfil con soporte en $U$.

Se hace la misma construcción independientemente en la franja invertida para $G$. En particular se tienen, salvo fallo despreciable,
$$
 G(z_*\pm u)-G(z_*)\ge B^\pm(u),\qquad 0\le u\le1,
$$
donde $B^-,B^+$ son movimientos independientes de varianza dos y deriva $-D_0$, independientes de toda la primera franja y sus auxiliares. Se usan el pasado de la salida superior y el futuro de la inferior según [30, (3)–(4)], intercambiando las direcciones por la inversión. Todas las comparaciones hasta aquí se aplican por inclusión de eventos con error aditivo.

**Regularidad.** En cada uno de los intervalos deterministas de longitud $t\le2$ que se usen, las oscilaciones de $F,G,A_1,A_2$ y de los movimientos $B^\pm$ en sus respectivos dominios están acotadas por $K_4\sqrt t$ salvo fallo total despreciable. Se puede usar una lista de longitud polinómica en $H$. Para $F,G$ basta el orden de incrementos y reflexión con las derivas indicadas. Para las líneas centradas de origen $-2L^5$, en $v\in[-4,4]$ se tiene
$$
 \theta=1+2(v+2L^5)q^{-1/3},\quad
 Z_i(s)=q^{1/6}\big(W_i(s)/\sqrt s-2\sqrt q\big),\quad
 A_i(v)=\sqrt\theta\, Z_i(\theta)
                  -\frac{4(v+2L^5)^2}{(1+\sqrt\theta)^2},
$$
con $W_i$ ahora las líneas ordenadas desde cero. En la punta izquierda de cada intervalo, $|Z_i|\le L^2$ para $i=1,2$ salvo excepción despreciable por [81, (1)] y escalamiento. Por [76, (5)] en un intervalo de tiempo logarítmico de longitud $O(tq^{-1/3})$, la oscilación de $Z_i$ está acotada por $CL\sqrt t$ salvo otro fallo despreciable. Se aplica reflexión por separado en cada sentido. La derivada del término determinista es $O(L^5)$ y la de $\sqrt\theta$ es $O(q^{-1/3})$. Esto verifica la regularidad. Además, en el punto determinista $z_*$, para $0<b\le1$,
$$
 g=A_1(z_*)-A_2(z_*),\qquad
                 \Pr(g\le b)\le C L^6 b^3+O_A(H^{-A}) .          \tag{R2}
$$
Se usa [81, (1)] a radio $L^2$ con las dos primeras líneas, ya que la parábola común se cancela y $\theta\ge1$.

**Reducción a un solo punto.** Denotemos $h_*=F(z_*)-X_2(z_*)\ge0$. La igualdad $F(y)=X_2(y)$ de §3 y la monotonía de $X_2-A_2$ implican $h_*\le\operatorname{osc}_{J_1}F+\operatorname{osc}_{J_1} A_2\le\rho$. Por otro lado, $2c+\operatorname{osc}_{J_1}F+\operatorname{osc}_{J_1} G\le\rho$, pues $2L^4r+C L^{10+3/2}r=o(\rho)$. Como $[z_*-1,z_*+1]\subset T$, fuera de fallos despreciables el evento de (R1) exige $h_*\le\rho$ y ambos sucesos
$$
 E_\pm=\left\{\sup_{0\le u\le1}
           \big[F(z_*\pm u)-F(z_*)+B^\pm(u)\big]\le\rho\right\}.
                                                                    \tag{R3}
$$
A partir de aquí no se necesita revelar $G$.

## 5. Tres ensayos de puentes con los factores explícitos

Los puentes tienen varianza dos por unidad de tiempo en ambas franjas. Los de $A_1,A_2$ dados el exterior y las líneas inferiores se condicionan al orden y al piso de la tercera línea. La resta afín común en [28, (1)] respeta esta descripción.

1. Si un tercer puente independiente hace de techo y se fijan las puntas de los tres en un intervalo de duración $t$, el costo de que el par esté bajo el techo es
$$
                        \le C(d_0d_1/t)^2                       \tag{R4}
$$
para diámetros inicial y final $d_0,d_1$. Se puede retirar el piso del par por asociación para eventos decrecientes. En efecto en una malla la densidad gaussiana de los puentes es logsupermodular, por los productos cruzados con coeficientes positivos en las transiciones. El orden también lo es, aproximando su indicador por $\exp(-n(y-x)_+)$ para la superior $x$ y la inferior $y$. Para densidad positiva esta propiedad implica asociación por inducción en la dimensión. Dada la última coordenada se usa la hipótesis inductiva y al aumentar su valor el cociente de densidades condicionales es creciente en las demás coordenadas, de modo que las esperanzas condicionales de funciones crecientes aumentan. Se aplica la desigualdad unidimensional de covarianzas. Se pasa al límite de las penalizaciones y a mallas anidadas densas, usando continuidad y la probabilidad nula de mero contacto para los puentes de puntas estrictas por [28, §2]. La asociación en trayectorias también se obtiene por interpolación lineal para funcionales crecientes continuos acotados, y aproximando los indicadores de las restricciones cerradas de supremo que se usan aquí.

Sin piso, por reflexión se divide el determinante triple por el determinante del par y la transición del tercero. Si las alturas iniciales ordenadas se trasladan a $0<a<b$ y las finales son $y_1<y_2<y_3$, tomemos $P(y)=e^{ay/(2t)}$, $Q(y)=e^{by/(2t)}$ y $\Delta_{ij}P=P(y_j)-P(y_i)$. El cociente es
$$
   \frac{\Delta_{23}P}{Q(y_3)}
        \left(\frac{\Delta_{23}Q}{\Delta_{23}P}
                     -\frac{\Delta_{12}Q}{\Delta_{12}P}\right).
$$
El paréntesis es a lo sumo $d_1\sup_{[y_1,y_3]}(Q'/P')'$, y $\Delta_{23}P\le d_1P'(y_3)$. Resulta (R4) pues $b(b-a)\le d_0^2$. Con puntas desordenadas el evento es imposible y para coincidencia inicial del par se usa el límite de dos movimientos de Dyson desde puntos distintos.

2. Para $g\ge L^{15}\sqrt t$ y desplazamientos de las puntas del par a lo sumo $K_4\sqrt t$, un ensayo con valores en $[0,1]$ decreciente en la segunda línea con la primera fija, integrado con el indicador de regularidad de la segunda, cuesta a lo sumo dos veces su media con puentes libres. Fijada una segunda línea regular, la cuerda de la primera queda al menos $(L^{15}-2K_4)\sqrt t$ por encima. La probabilidad libre de aceptación es $1-O_A(H^{-A})$. Una vez integrada la primera libremente, queda una función decreciente de la segunda. Se descarta su indicador de regularidad, se quita el piso conservando el orden del par por la asociación precedente y se divide al final por la probabilidad libre de orden mutuo, también $1-O_A(H^{-A})$. Este argumento permite fijar de antemano un puente independiente adicional.

3. Si $\xi_1,\xi_2,\xi_3$ son puentes libres independientes desde cero con puntos finales de módulo $\le K_4\sqrt t$, se tiene
$$
 \Pr\left\{\sup_{0\le s\le u\le t}
       [\xi_2(s)+\xi_1(u)-\xi_1(s)+\xi_3(u)]\le2\rho\right\}
           \le C L^{42}\rho^2/t+O_A(H^{-A}).                      \tag{R5}
$$
En $t'=t L^{-40}$ se puede exigir $|\xi_i(t')|\le L\sqrt{t'}$ salvo error despreciable, por la ley gaussiana del puente. En ese tramo la densidad respecto de los movimientos está acotada en dicho evento por una constante. En efecto, para punto final $b$ y valor $x$ en $t'$ el logaritmo de la razón de gaussianas es
$$
 \tfrac12\log\frac{t}{t-t'}+\frac{b^2}{4t}
                        -\frac{(b-x)^2}{4(t-t')},
$$
acotado por arriba usando $|bx|/t\le L^{11}\sqrt{t'/t}=L^{-9}$. Bajo movimientos, el máximo en $s$ de las primeras dos filas, como proceso en $u$, es la primera de dos líneas de Dyson desde cero por [28, §1]. El techo es $2\rho-\xi_3$. Si $\rho\le\sqrt{t'}$, el diámetro inicial es $2\rho$ y el final en $t'$ es $\le C L\sqrt{t'}$ salvo fallo despreciable por las colas gaussianas de las dos líneas en dimensión dos y del tercero. Se aplica (R4) dado ese extremo. El inicio común se justifica también aproximando por datos separados con el mismo movimiento matricial y aumentando primero el techo por una tolerancia que luego se manda a cero. Si $\rho>\sqrt{t'}$ basta la cota uno. Esto da (R5).

## 6. Costo en el pasado

Pongo $t_0=(L^{14}\rho)^2$, de modo que $D_0\sqrt{t_0}=L^{35}r=o(1)$. Afirmo
$$
 \Pr\{E_-,h_*\le\rho,\ g>L^{30}\rho\}
                   \le C L^{30}\rho^2+O_A(H^{-A}).                \tag{R6}
$$
Distingo según aumente o no $F-A_1$ entre $z_*$ y $z_*+t_0$. Si aumenta, también lo hace $U_+-V$ en la comparación de §4. Además, en la prueba de $E_-$ se puede minorar el incremento hacia atrás de $F$ por el de $U_+$. La suma de este último y $B^-$ tiene varianza cuatro y deriva $-2D_0$. La probabilidad de no superar $\rho$ en duración uno es $\le C(1+D_0)\rho$, por reflexión del puente dado el extremo $b<\rho$ y la cota $1-e^{-\rho(\rho-b)/2}\le \rho(\rho-b)/2$. El aumento de $U_+-V$ requiere que el supremo de incrementos futuros de $W_+-W_-$ hasta $t_0$ supere la brecha exponencial de §4. Cuesta a lo sumo $D_0(C\sqrt{t_0}+2D_0t_0)$ por el primer momento del supremo. Estos dos últimos ensayos son independientes por [30, (3)] e independencia de $B^-$. Su producto es $\le C L^{30}\rho^2$. Se añade el fallo de la comparación.

Si falta el aumento y $h_*\le\rho$, por [31, (1)] y monotonía de $X_2-A_2$ se necesita
$$
           \sup_{0\le u\le t_0}
               [\Delta A_2(u)-\Delta A_1(u)]\le\rho,\qquad
      \Delta A_i(u)=A_i(z_*+u)-A_i(z_*).
$$
El evento de (R6) se lee en el pasado de las líneas ordenadas y en $B^-$. En la desintegración de los puentes futuros se retienen esos datos, las líneas inferiores y las puntas. Se han dejado de lado los auxiliares estacionarios de la primera franja. Como $g>L^{30}\rho\ge L^{15}\sqrt{t_0}$ se puede usar el ensayo 2 de §5 en la cuenta con regularidad. La diferencia libre es un puente de varianza cuatro con desplazamiento terminal a lo sumo $2K_4\sqrt{t_0}$ en módulo. Por reflexión, el costo condicional de la condición necesaria, incluido el factor de comparación, es
$$
                 \le C(1+K_4)\rho/\sqrt{t_0}<1/2
$$
para $L$ grande. La parte sin aumento se absorbe contra la mitad de la probabilidad buscada, añadiendo el fallo incondicional de regularidad. Esto verifica (R6).

## 7. Costo en el futuro y cierre de (R1)

Por el orden $A_1\preceq F$, $E_+$ exige el techo
$$
              A_1(z_*+u)\le A_1(z_*)+\rho-B^+(u),
                        \qquad 0\le u\le1 .
$$
El movimiento $B^+$ es independiente del pasado usado en (R6) y de la primera franja. Dadas las puntas, el techo es un puente de varianza dos.

Para $g\le L^{30}\rho$ el costo de la brecha es $\le C L^{96}\rho^3$ más error despreciable por (R2). Los diámetros inicial y final del par y el techo son $\le 2L^{30}\rho$ y $\le C L^{10}$ en regularidad. Por (R4) se paga un factor adicional $\le C L^{80}\rho^2$, condicionalmente a esos datos. El producto es $\le C L^{176}\rho^5\le C L^{228}r^4$, ya que $\rho\le1$.

Para $g>L^{30}\rho$ se divide en clases deterministas $a\le g<2a$ con $a=2^{-j}$, $j\ge1$, o $a=1$ para $g\ge1$. Bastan $O(1+\log H)$ clases. Cada una usa $t=a^2L^{-30}$. Fijados el pasado, $B^-$, las líneas inferiores, el exterior y las puntas en $0,t,1$ de las dos líneas y $B^+$ en coordenada desde $z_*$, las dos ventanas de puentes son condicionalmente independientes. Las hipótesis de (R6) y la clase se leen en esos datos.

* En $[0,t]$ se puede seguir la trayectoria que realiza $X_2(z_*)$, continuar en la segunda línea hasta $s$ y en la primera hasta $u$. Como $h_*\le\rho$, se requiere la prueba de (R5) para $\xi_i=\Delta A_i$, $i=1,2$, y $\xi_3=B^+$. Es decreciente en la segunda y $g\ge L^{15}\sqrt t$. Por los ensayos 2 y 3 de §5 se paga $\le C L^{72}\rho^2/a^2$ más error despreciable.
* En $[t,1]$ basta el techo sobre la primera línea. Si $a<1$ los diámetros en las puntas son $\le 2a+\rho+C L^{10}\sqrt t\le C'a$ y $\le C L^{10}$. Por (R4) el costo es $\le C L^{20}a^2$ pues $1-t\ge1/2$. Esta cota vale trivialmente para $a=1$.

Para multiplicar se guardan de la regularidad únicamente las cotas de puntas y, en la ventana corta, el indicador de regularidad de la segunda línea requerido en el ensayo 2. Las demás restricciones se descartan. Las probabilidades de fallo se suman bajo la ley original en la lista determinista de intervalos. El producto cuesta $\le C L^{92}\rho^2$ más error despreciable. Se integra sobre las clases disjuntas con la restricción de (R6), obteniendo en total
$$
                       C L^{122}\rho^4=C L^{174}r^4
$$
más error despreciable. Junto con la brecha pequeña esto prueba (R1). Los tamaños finitos de [84] bastan y todos los controles son uniformes en los dos perfiles fijados.

## 8. Suma y uso posterior

Se tienen $\le 1+2L^{37}w_m/w_d\le C L^{40}H^{2/3}$ celdas deterministas, $r^4=O(H^{-7/6})$ y $H^{-200}/c=O(H^{-199})$. Si para cada índice marcado $F_i-A_J$ es constante en $J$, lo es también toda diferencia de dos marcados allí. Se paga una sola suma sobre $i,J$, aunque las marcas sean aleatorias. En la vía escrita se impone [84, (7)], y en la vía directa $(250+100)\eta<1/100$ ya vale para todo $0<\eta<10^{-8}$. El costo final es $\le C D H^{-1/2+1/100}$, sin exigir un límite a $D$ para esta nota. La uniformidad en listas deterministas no autoriza elegir tales listas leyendo las dos bandas. Sí permite fijarlas por azar independiente.

Para [85, (8)](85_reduccion_condicional_de_los_maximos.md), si $v\in E_i$ y $|u-v|\le a_0$, toda celda tocada por el segmento tiene a $v$ en su ampliación. Por continuidad se pueden sumar los incrementos hasta los extremos comunes, incluso en la última celda corta. Así la conclusión de [84] alcanza para el perfil construido en [85]. El evento de coincidencia se lee íntegramente en las bandas exteriores y deja disponible la ley producto original de la pieza central.
