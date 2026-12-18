# Segunda lectura de las escalas, los puentes y la subdivisión

14 de diciembre de 2026, Santiago. Revisión independiente de las cuatro versiones siguientes. Verifiqué sus SHA-256 y los de los insumos citados contra [VERSIONES.tsv](../VERSIONES.tsv). Las líneas designan las versiones de esta tabla.

| Versión | Archivo | Hora local de modificación | SHA-256 |
|---|---|---|---|
| N068 | [22_escalas](../prueba/22_escalas.md) | 20:46:50 | c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae |
| N070 | [23_puentes](../prueba/23_puentes.md) | 20:49:49 | 433952bdda61465b648de9043b3a73bb1d43098774ec43286ebaed23d66edde3 |
| N071 | [24_tramos](../prueba/24_tramos.md) | 20:50:43 | 8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a |
| N072 | [25_excesos](../prueba/25_excesos.md) | 20:51:38 | f91aedeb0e5e6b2e7b4bb62ec11264526b70f80755b1341219850b762bf5bf79 |

**Dictamen.** Las implicaciones desde los enunciados previos se verifican sin (CU). Hay dos precisiones necesarias al citar aisladamente N070, línea 60 y N072, líneas 57–63. La cota determinista por falta de acceso vale para la pareja fallida. En (Multiescala) se conserva la exigencia de tocar una celda prescrita y de cubrir toda la duración. Doy abajo contraejemplos a las lecturas más fuertes. Ninguno afecta la demostración con esos cuantificadores.

La ley de los eventos finales es la de los relojes ordinarios. Al usar el equilibrio, el perfil de entrada tiene ley $\mu_z$ ordinaria y es independiente de los relojes de la losa. Las constantes son uniformes para $r$ en un compacto de $I$, ampliándolo dentro de $I$ para las perturbaciones. Se fijan antes de observar los relojes la pendiente, el horizonte, la recta de referencia y, cuando corresponda, la celda prescrita. No se toman supremos aleatorios sobre esos parámetros. Los controles simultáneos internos se especifican en cada paso.

## N068. Unidades y descuento

En las líneas 5–26 usé (Inversas), N030, líneas 198–204, y (Duplicación), N067, líneas 3–7. La medida $dv'$ carece de átomos y es positiva en cada intervalo interior abierto. Para intervalos adyacentes de largo $h$, el centrado en el segundo de radio $2h$ cubre el primero. Dos duplicaciones desde $h/2$ comparan sus masas. Aplicándolo a cada mitad central y su vecina exterior, el cociente $w_{2h}/w_h$ queda entre $1+\epsilon$ y $C$ uniformemente. La iteración da (Radios). Integrar en $[h/2,h]$ y comparar $w_{h/2}$ con $w_h$ da el piso del resto de tangente a ambos lados. En (Vecino) se compara primero el radio $h$ con $ah$ en el centro desplazado. El cambio de centro posterior cuesta una constante independiente de $a$.

En las líneas 31–52 se puede fijar $h_0\le1$ común en los compactos necesarios. El comienzo de la inversa queda en un intervalo acotado porque $\min_r w_{h_0}(r)>0$. La identidad de cocientes de tiempos da los exponentes indicados, en particular $2\Theta<1$. Para $t$ dado se aplica N063, líneas 100–109, con centro $r$ y $h=1/B_t$. La cota para todos los óptimos hacia una fila fija sigue del déficit del tránsito y del máximo inicial en radio $ClR_t+2$ por N055, líneas 3–9. Para retirar la entrada se usa $C_q\sqrt l B_t$ frente a $lB_t$, eligiendo $q>2p$.

En las líneas 55–72 se corta al máximo desvío, cara anterior o posterior. El tramo que llega al extremo restringido, o parte de él, tiene desplazamiento relativo de módulo al menos $(s-D)R$. El precio auxiliar $r\pm1/(4B)$ descuenta $(s-D)B/4$ y el resto cuesta a lo sumo $B/4$. Los dos tramos tienen cada uno una época fija. Sirve (Franja) en sus dos orientaciones, N062, líneas 20–28 y 56, con (Local-exacto), N063, líneas 91–98, en unidades $O(\sqrt s B)$ para $s\ge1$. Esto da el costo exponencial en $\sqrt s$ sin unión por filas. En (Celda-preliminar), para $l<2\kappa|a-b|$ y distancia grande se aplica el confinamiento al nivel $\kappa|a-b|$ con $C_D\kappa<1/2$. Para el complemento basta controlar el exceso al nivel $l/3$ si $l$ es grande. Los casos acotados se absorben en el prefactor.

## N070. Orígenes, inversión y parejas

Líneas 15–49. El radio de prueba $b=C_0\sqrt{Aa^{-\alpha}}B$ es al menos $B$ por la cota inferior de $A$. Por (Vecino), $t_{z_\pm}(b)\ge T$ para $C_0$ grande. Así $AR/B_\pm^2\ge d a^\alpha$. Además $AR/T=w_{a/B}(r)=o(1)$ uniformemente para $a\le B^\delta$. Esto último sigue de (Radios) con radio exterior fijo. Los errores laterales de las dos filas extremas se pueden exigir menores que una fracción del desplazamiento de los centros, con probabilidad de fallo $O_q(a^{-q})$ elevando el orden en (Escala-propia). El cruce de N017, línea 22, ordena tanto los orígenes mínimos como los máximos. Para estos últimos un par invertido daría un origen mayor en la salida mayor. Con ello se encierran todos los orígenes intermedios. Los radios de las oscilaciones son deterministas, de orden $AR$, de modo que elegir el óptimo después de observar el perfil no cambia la estimación. La pérdida al cambiar de precio es $\le C_D(a/B)AR=C_DaAB$, con resto de tangente favorable.

Líneas 53–72. En la línea 60, para cada pareja inaccesible $H^+=0$. Si se interpretara que el máximo absoluto sobre todas las parejas queda acotado determinísticamente por $C_D(1+T)$ cuando falla alguna, sería falso. Por ejemplo, se pueden exigir marcas sucesivas en $1,\ldots,y$, después arbitrariamente muchas en $y$, y ninguna en $y+1$, con $y=\lfloor cT\rfloor$. El evento tiene probabilidad positiva a cada $T$ grande. Se repara escribiendo para el máximo de las partes positivas
$$
 \max_{x,y}(H^+_{0,T}(x,y)+r(y-x)-jT)^+
 \le \sup_{\pi\ {\rm hacia\ la\ ventana}} Z_r(\pi)^+
       +C_D(1+T)\mathbf1_{\{\text{alguna pareja inaccesible}\}}.
$$
Para la parte negativa sí rige la cota determinista global. El cono de N017, líneas 7–15, da fallo exponencial tras la unión sobre las parejas. A partir de $a=B^\delta$ el resto del momento normalizado de orden $p$ se acota por $C(T/B)^p B^{-\delta q}$, acotado tomando $\delta q>p(1/\theta-1)$ además de $q>pP$.

La inversión de la línea 62 usa que una lista de cobros desde $i$ hasta $-x$ empieza en $i$ o $i+1$ y termina en $-x$. Sus filas invertidas y negadas empiezan en $x$ y terminan en $-i$ o $-i-1$. Las permanencias añadidas sólo aumentan el premio bruto. El desplazamiento cambia en cero o menos una fila y la pérdida de precio es $\le |r|$. El origen $i$ está estrictamente a la izquierda de $-x$ para $T$ grande, de modo que hay cobros. El cruce entre $x\to y'(x)$ y $x'(y)\to y$ da el signo de la línea 68. Los dos perfiles auxiliares pueden muestrearse independientemente y la unión de fallos basta aunque ambos utilicen los mismos relojes reflejados o directos. Se paga el exceso antes de seleccionar $y'(x)$, en $O_D(1+A)$ celdas.

Líneas 76–100. Con $z_+$ el origen está a la izquierda de $x$. Al cruzar el óptimo hacia $y_2$ con el camino de $x$ hacia $y_1<y_2$ resulta
$$
 h^{z_+}_{y_2}(T)-h^{z_+}_{y_1}(T)
 \le H_{0,T}(x,y_2)-H_{0,T}(x,y_1).
$$
Con $z_-$ se invierte el sentido. El precio residual normalizado es $a\lambda$, y el cociente de la norma espacial frente al umbral es $O(\lambda^{1/4})$ al tomar primero $T\to\infty$. La unión cuesta $O_D(1/\lambda)$. Esto da uniformidad en la duración determinista del rango indicado en la línea 84. La simultaneidad en tiempos reales requiere otro argumento.

La igualdad (Lista-reflejada) sí requiere los dos vecinos. Con marcas en filas $1,2$ en ese orden, $H(0,2)=2$ pero $H'(-2,0)=-\infty$. Para la igualdad escrita, negar e invertir las listas intercambia la condición inicial en $\{x,x+1\}$ con la final en $\{-x,-x-1\}$ y la final en $\{y-1,y\}$ con la inicial en $\{-y,-y+1\}$. Toda lista tal se realiza eligiendo los saltos en los cambios de fila e incluyendo los cobros obligatorios omitidos. La comparación en las dos direcciones da igualdad incluso sin acceso, pues $y>x+1$ excluye trayectos vacíos viables. El término $r(y-x)$ es idéntico para los extremos de referencia reflejados. El paso de cada máximo al vecino de referencia se paga con el módulo de salida y $|r|/B$. Como contraste finito comprobé la igualdad por recurrencia en las $262143$ combinaciones de palabras de largo cero a ocho sobre $\{0,1,2,3\}$ y las tres parejas con $y>x+1$ en esas filas. La justificación general es el argumento de listas.

## N071. Todas las duraciones dentro de la losa

Líneas 23–40. A $b$ fijo, sumar (Celda-preliminar) en $b'$ da todos los momentos positivos del máximo en (Pieza). El desplazamiento $\lfloor cu\rfloor$ cae en las ventanas de (Puentes) con $|b-b'|$ acotado. Si falla el acceso la vertical cuesta a lo sumo $C(1+u)$ para el déficit con penalización, puesto que sus cobros tienen signo favorable. El fallo de alguna de esas conexiones cuesta $Ce^{-du}$. Para los fragmentos terminales, la prolongación por permanencia conserva los saltos incluso si un extremo está sobre una marca. El cambio de índices es acotado porque $u<2$ y $R_u\ge1$. Basta tomar un máximo sobre un número acotado de índices vecinos. La envolvente numerable da un único $W$ con todos los momentos eligiendo primero $p>\max(16/\theta,1/\xi)$.

Líneas 45–67. Si los extremos de la oscilación son las dos caras del mismo salto, se incluye el tramo de duración cero que contiene la marca. Se admite como fragmento del nivel final. En todos los casos cada marca se cuenta una sola vez. Al cortar en ambos extremos de la oscilación se obtiene $D_*\ge D$ por la triangular. Para cada pieza,
$$
 1+|b|\le C(B/B_u)^2(1+|x|+D_*).
$$
Tras multiplicar por $B_u/B$ y sumar, el exponente que queda en $u/T$ es $\theta(1-2\xi-1/16)>5\theta/6$ porque $\theta<1/3$ y $\xi<\theta/8$. La pérdida por redondeo es $\le k_0 B_u/B$ por pieza. La penalización real tiene coeficiente $\ge d\delta^{-\theta}$, también en los fragmentos de longitud arbitrariamente pequeña, medidos con la escala de su pieza madre. Maximizar $CW\delta^{5\theta/6}z^\xi-d\delta^{-\theta}z/2$ devuelve exactamente la potencia de la línea 62. Como $\delta\le2$ se obtiene la potencia $3\theta/4$ reclamada.

En la construcción de (Conexión) la partición sin extremantes sólo controla el desplazamiento en los cortes. Si $F$ es el mayor de los dos costos finales sin penalización, se tiene $-Z/B\le F$ para la elección y $Z/B+k\delta^{-\theta}D\le F$ para toda trayectoria. Por suma se obtiene $-Z/B+k\delta^{-\theta}D\le3F$. La misma construcción ordenada desde el final da la otra orientación. La elección de cada subintervalo y de la fila prescrita puede depender de los relojes porque todas las estimaciones anteriores están incluidas en un mismo evento numerable.

## N072. Certificados y amplificación

Líneas 13–24. Tomar $0<b\le1$ además del margen de las pendientes. En la recta de velocidad $v'(z)$ la celda inicial, en cualquier época, está a distancia normalizada acotada de su centro transportado, por $T|v'(z)-c|\le CR$ y $B_T(z)\asymp B$. La distancia a la salida es al menos $d|a-a'|-C$. Por N071 se obtiene una matriz de probabilidades $P_{aa'}$ con ambas sumas, por fila y columna, menores o iguales que $1/2$ a nivel $l_0$. Se usa la misma malla original a los tres precios.

Desde cualquiera de los extremos, el precio acumulado decrece entre marcas y cada salto positivo es $\le1+|z|$. Aunque algún avance tenga precio negativo, el primer cruce ascendente se produce en una marca. Los fragmentos completados cuestan a lo sumo $l_0B+1+|z|$, el posible resto sin cruce menos de $l_0B$. Esto fuerza al menos $m$ cruces al umbral indicado. Hacia adelante se corta en la cara posterior y al explorar desde el final, en la anterior. En ambos casos la marca del corte pertenece al fragmento explorado y las dos puntas interiores coinciden.

Para una secuencia fija de celdas cada evento de enlace exige sólo algún intervalo y alguna trayectoria de precio suficiente. Al eliminar las demás marcas se retienen todos los saltos y cobros del fragmento. Si desaparece la marca que definía una cara excluida, el mismo tiempo es un corte ordinario permitido, con la misma fila y las mismas coordenadas, incluso sobre un borde de celda. La condición de primer cruce no se conserva ni se necesita. Al añadir marcas se puede mantener la trayectoria y cobrar las permanencias nuevas. Por monotonía espacial, en una lista fija de celdas basta un recinto determinista finito. Enumerar las sublistas de marcas, las elecciones de salto y las caras deja desigualdades afines estrictas o débiles en las épocas libres. Aplica (BK) de N017, líneas 121–134, también para celdas repetidas. Las sublistas certificantes son disjuntas. La suma desde el último índice libre da $(P^m\mathbf1)_a\le2^{-m}$ o su versión transpuesta. No se ha usado independencia entre fragmentos elegidos por los relojes.

Líneas 28–35. Para el prefijo de desplazamiento relativo $e$ con $|e|\ge DR/2$, el signo de $z-r$ es el de $e$. Se descuenta $b|e|/B^2\ge bD/2$ en unidades de $B$ y el resto cuesta $\le bTw_{1/B}/B^2\le b$. Si se fija la llegada, se usa el signo del desplazamiento relativo del sufijo. Para $D\in[q,q+1)$ se necesitan sólo $O(1+q)$ celdas intermedias y la serie está dominada por $C\sum_q(1+q)e^{-d(l+q)}$ tras ajustar el prefactor.

Líneas 39–63. Sea $K$ el coeficiente en (Exceso-total). Tomando $k=K/3$ se reserva $K/3$ para $|a-b'|-1$ y $K/3$ para $\operatorname{dist}(a,I)-1$ en la losa del toque. La cola se integra a $\lambda$ pequeño y los supremos a índices fijos son independientes en losas disjuntas deterministas. El costo antes de Markov es $\le C^m m(1+m^{2\Theta})$, absorbible aumentando $C_0$. Para $n=T/t_r(b)$ se tiene $n/2\le m=\lfloor n\rfloor\le n$. En (Multiescala) se elige $k'=k/C_1$ y $C'_0=C_1 C_0$. Al dividir por $Q=B_{T/m}/b\in[1,C_1]$ el coeficiente pasa a $k'Q\le k$ y el umbral queda al menos en $C_0m+u/C_1$. Esto prueba (Multiescala) cambiando constantes sin restringir el signo de $Z_r$.

Conviene repetir expresamente en la línea 57 que se mantienen las condiciones de la línea 45. Sin la celda de toque, las verticales en infinitas filas tendrían cobros de Poisson independientes con supremo infinito casi seguro a $T$ fijo. La afirmación válida es uniforme respecto de la celda determinista elegida y su traslación. No es simultánea sobre todas las celdas de la recta.
