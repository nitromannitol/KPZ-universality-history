# Segunda lectura independiente de III.97 · Pérdida al cambiar de destino

14 de diciembre de 2026, Santiago de Chile. Revisé [N126](../prueba/42_cambio.md) y [N128](../prueba/43_recuperar.md). Reconstruí las dos cuentas para listas fijas y la selección antes de comparar con las versiones y el dictamen de la edición.

**Dictamen.** Verifico (Cambio-destino) de N126, líneas 20–29, con los insumos anteriores en sus alcances declarados, sin (CU). Para cada compacto interior de precios, con los exponentes de (Reloj) de ese compacto, y $0<a<b<1/(2\Theta)$, $\eta>0$ fijos, existen $\delta,\kappa>0$ uniformes. En equilibrio ordinario bilateral, para los elegidos inferiores hacia $0,n$, salvo probabilidad $O(n^{-\kappa})$, se tiene $u+n^b<0$ y a lo sumo $\eta\log_2 n$ índices enteros de $[a\log_2 n,b\log_2 n]$ satisfacen $D(u+2^j)<\delta B_{2^j}(r)$. Esto controla la frecuencia a partir de la separación aleatoria. El supremo en precio es de las probabilidades de fallo. No se deduce una cota de potencia por índice ni una estimación en la ley marcada.

## 1. Orden y aumento estricto · N126, líneas 3–18

Por [N017, líneas 5–22](../prueba/01_modelo.md), al cortar en una marca asignamos el cobro al primer tramo, en la fila posterior. La continuación se evalúa con $H$, que vale $-\infty$ sin acceso. Para $s<t$, el segmento de $Y$ da

$$
 P_s(Y_s)\ \ge\ h(t,Y_t)-h(s,Y_s)+P_t(Y_t).
$$

Así $D$ crece en sentido amplio, incluso al perder acceso. Si un óptimo desde $Y_s$ hacia cero vuelve a $Y$ desde $t$ en adelante, sustituir hasta el encuentro por el segmento de $Y$ da $D(t)\le D(s)$. Sirve también en la cara anterior de una marca estrictamente posterior a $t$. Por mínimo y máximo y sustitución de segmentos inferiores ([N107, líneas 46–50](../prueba/33_ramas.md)), $X\le W(s)\le Y$. Al cortar $W(s)$ en $t$, su posición queda a lo sumo en $Y_t$ y su sufijo es el inferior entre sus propias puntas. Comparar orígenes en ese corte da $W(s)\le W(t)$ donde ambos existen.

**Prueba de necesidad.** El aumento débil no excluye un encuentro, incluso en equilibrio ordinario. Tomemos $n=1$ y preparemos $h_{-1}>\max(h_{-2},h_0,h_1)$ en alturas sin centrar. Se logra con probabilidad positiva imponiendo suficientes marcas de $-1$ y ninguna en las otras tres filas durante un intervalo fijo, pues las diferencias iniciales son finitas. Luego impongamos sólo la palabra $0,-1,1,0$ en esas cuatro filas hasta el corte final. Si la altura preparada de $-1$ es $A$, el primer $0$ y el siguiente $-1$ alcanzan $A+1$, y $1$ y el último $0$ alcanzan $A+2$. Este último elige $-1$ por empate inferior. La separación es el primer $0$. Desde allí hasta antes de sonar $1$, la rama derecha y su continuación a cero pueden coincidir en $0$ con $D=0$. N128 exige el aumento estricto necesario.

## 2. Preparación · N126, líneas 31–98

Por [N068, líneas 29–52](../prueba/22_escalas.md), $d n^{1/(2\Theta)}\le T_n\le C n^{1/(2\theta)}$. A edad $n^\epsilon T_n$ tener orígenes distintos cuesta $O(n^{-2\theta\epsilon})$ por [N107, líneas 66–79](../prueba/33_ramas.md). A edad $n^{-\epsilon/2}T_n$ coincidir exige que un desvío alcance $n/2$ con radio $\le C n^{1-\theta\epsilon}$. En el horizonte $2n^\epsilon T_n$ el exceso espacial de (Volumen) exige un desvío de $n^{1+\epsilon}$ con radio $\le C n^{1+2\Theta\epsilon}$. En los dos últimos casos se consigue cualquier potencia inversa de $n$ aumentando el orden del momento. Se usan los cálculos ordinarios de [N111, líneas 15–19 y 62–64](../prueba/34_palabra.md).

En (Volumen), $4S_j/|u|\le4n^{-\epsilon/2}$ y el rango de preparación contiene al pedido. Bastan $O((1+n^\epsilon T_n)(1+n^{1+\epsilon}))$ centros deterministas, redondeando $u$ hacia abajo y ensanchando la tolerancia espacial dos filas. Se puede exigir $u_0+4S_j<0$ para las escalas consultadas. [N122, líneas 3–20 y 79–108](../prueba/41_coronas.md) permite pagar $O(n^{-2})$ globalmente y $\epsilon N$ excepciones por centro. Todos los ensayos adicionales caben en $[0.2,0.9]$ del lado positivo. Por ejemplo, bastan clases módulo tres para separar esos intervalos. Se unen errores por grupo con su propia orientación de condicionamiento. La separación, $D_j$ y la regularidad conjunta sólo se usan después.

1. Si $D_j\le B$, desde la separación $X,Y$ tienen déficit cero y seguir $Y$ hasta $t\le u_0+0.7S$ y luego $W(t)$ tiene déficit total $\le B$. Por aditividad vale el mismo presupuesto en cada tramo, incluido el que acaba en $0.9$. Las puntas iniciales en $u$ son $i,i+1$, a distancia transversal acotada del centro. (Camino-caja) da un compacto, un módulo y un piso de premio efectivo independientes de la franja.
2. Para $t$ en $[0.4,0.65]$, se fija primero ese compacto ampliado un radio. Por [N073, líneas 12–27](../prueba/26_cuatro.md) se exige acceso y valor absoluto $\le C''B$ en todos los puentes a $0.9$ dentro de esas ventanas. Cambiar $Y_t$ por $z$ a distancia $\le R$ conservando la fila de llegada cuesta a lo sumo $2C''B$ más la oscilación de alturas en $t$. Con el déficit anterior resulta (Precios-rama), también hacia cualquier destino cuyo elegido original siga $Y$ hasta $0.9$. Sólo entonces se amplían las ventanas por (Camino-caja) con presupuesto $CB$ para los óptimos desde $z$ y presupuesto cero para las elecciones de equilibrio hacia $z$. Retienen los elegidos al truncar en $0.9$ y $0.2$. (Entorno) bajo traslación acotada da (Dos-cortes) con la misma ancla.
3. [N115, líneas 3–24](../prueba/36_estabilidad.md) excluye simultáneamente a todos los rivales cercanos con el piso anterior, dada la entrada reanclada en $0.2$. Se elige $d$, luego $\omega$ por el módulo en ambos caminos. El número de comienzos por centro e índice es $\le 2+0.25/\omega$. Para los prefijos se emplean las dos copias de la misma entrada. Para los sufijos se condiciona conjuntamente en las listas truncadas $(Q,P)$ o $(Q,Q)$ desde $0.9$. La referencia en ambas lecturas es $Y$, por optimalidad inferior de sus segmentos. En la losa de largo $0.7S$ las fracciones medidas desde la entrada correspondiente satisfacen $\beta'=0.1/0.7$ y $\beta\in[0.2/0.7,0.5/0.7]$. Son interiores con margen uniforme y las unidades son comparables. La igualdad de posiciones en $0.3$ o $0.8$ da el prefijo o sufijo completo por sustitución en la ley sin truncar. Se elige $r_0$ antes de $\zeta$, probando sólo la duración finalmente fijada.
4. El error de malla espacial es $\le r_0R/40$. Reduciendo $\zeta$ se conserva $Y$ en el tercio central y el rival a distancia $>dR/2$ de $Y$, en ambas caras. Los radios $10r_0R$ en las puntas quedan dentro de $20r_0R$ de $Y$. La cantidad de franjas deterministas por centro e índice ya está acotada al reducir $\zeta$. [N119, líneas 60–76](../prueba/38_relleno.md) permite imponer requisitos originales 3 y 4 y la condición exterior de los cinco éxitos. Queda $p>0$ uniforme para $\zeta$ fijo.
5. Por [N108, líneas 5–26 y 58–84](../prueba/35_franja.md), con $2^{-w}B\ge1$ resulta $m_w\le c_* C^{1/\Theta} S$. Tomando $c_*$ pequeño se asegura $s_w\ge s_0$ y $B_{s_w}/B\ge d(\zeta/m_w)^\Theta>2^{-w}$. Entonces $m_wB_{s_w}/B\ge d\zeta^\Theta m_w^{1-\Theta}$. Aumentando $w_0$ caben las cajas, se absorbe el piso $-CB$ y la cola de fallos sumada en todos los niveles tiende a cero por $R/R_{s_w}\le C_\zeta m_w^{2\Theta}$. No se paga una cantidad creciente de grupos.

## 3. Precio · N128, líneas 1–30

Fijemos la lista determinista y una ancla anterior, por ejemplo $-\lceil n^\epsilon T_n\rceil-3$. Para índices consecutivos $j<j'$ el aumento en $\tau_j$ precede $u_0+0.2S_{j'}$, pues $u-u_0<1$ y $2^{j+l_j}\le S_{j'}/16$. La continuación desde la salida de $j$ cumple la condición de rival en $j'$. Las anteriores quedan a su izquierda. Así $X$ evita todo y cada continuación evita las franjas posteriores.

Escribamos $\xi_j$ para el interior de $K_j$ y $\mathcal F_j=\sigma(\mathcal O,\xi_i\text{ para seleccionados }i\le j)$. Sea $G_j$ la prueba reducida de N128, línea 30. El máximo $F_0$ es medible antes de revelar $\xi_j$. Todo camino permitido evita ambos lados de los saltos en cada región prohibida y allí ningún cobro puede cambiar su valor o admisibilidad. Por eso $G_j\in\mathcal F_j$, aunque las condiciones completas de selección puedan leer todo el futuro. En $E$ vale $F_0=F$ y seguir $Y$ hasta la salida y después $W(t_+)$ da valor $F-D(t_+)>F_0-B_{s_w}$. Basta este testigo admisible, sin atribuirle la realización del máximo $F_1$.

Por (Casi-empate), para $\mathcal F_{j^-}$ anterior a $\xi_j$,

$$
 \mathbb P(G_j\mid\mathcal F_{j^-})
 \le C m_{w_j}^{-(1/2-\Theta)}
 \le C_*2^{-\gamma w_j},\qquad
 \gamma=(1/2-\Theta)/\Theta.
$$

Si $F_0$ no es finito la prueba falla. Iterar desde el último índice en $\mathbb E[\mathbf1_{\widehat E}\prod_j\mathbf1_{G_j}]$ prueba (Precio-lista). Como control adversarial, para dos variables independientes uniformes en $m$ símbolos, dos pruebas idénticas de igualdad tienen cada una probabilidad $1/m$ dado el otro símbolo y probabilidad conjunta $1/m$. La medibilidad anterior que dan las prohibiciones es indispensable para este producto de costos.

## 4. Recuperación · N128, líneas 33–79

Dados los relojes exteriores, los reemplazos ordinarios son independientes. Cada éxito de relleno sólo usa su propia losa y en $E$ sus condiciones exteriores están satisfechas. El éxito simultáneo cuesta al menos $p^k$. La contracción y [N119, líneas 79–104](../prueba/38_relleno.md) aplicadas a las entradas originales dan en la entrada de $j$ una perturbación relativa a $B_j$ acotada por

$$
 (M+14C)C'\frac{2^{-\theta H}}{1-2^{-\theta H}}.
$$

Se fija $H\ge6$ entero para que sea $\le1$. Las prohibiciones del primer problema son posteriores a la losa actual, de modo que en su entrada se utiliza el perfil completo.

Con las propuestas posteriores verdaderas, el primer problema original retiene $X$. Cada sufijo inferior hacia cero desde el radio de salida $10r_0R_j$ coincide desde $0.8$ con $W(t_+)$ y evita todas las prohibiciones. Así (Salida-cercana) se conserva hacia cero. En el segundo problema, si hay ensayo siguiente, la fila auxiliar supera a $Y$ allí y dista a lo sumo $(2+1/3)r_0R_{j'}+1$. La estabilidad de prefijos en $j'$ da coincidencia hasta $0.3$ de $j'$, posterior a $0.9$ de $j$. Por eso sirve (Precios-rama) para ese destino.

Desde la salida actual **todas** las consultas futuras de ambos problemas son idénticas entre los dos ambientes. El primero prohíbe las modificaciones posteriores y el segundo termina antes de ellas, admitiendo el comienzo determinista sin marcas de la siguiente. Para el mayor ensayo el segundo acaba en $n$ y ya no hay cambios posteriores. (Ganador-relleno) da un cobro común en la losa y ambas puntas en radio $10r_0R_j$ para los dos ganadores nuevos.

Desde $\tau_j$ el primer elegido nuevo queda estrictamente a la izquierda de $Y$ por el aumento y la identidad de su sufijo desde $0.8$. Para el segundo, la estabilidad directa sólo se concedió hacia $n$. En el caso auxiliar hay que tomar **desde la salida nueva** el inferior original hacia $n$, que sigue $Y$ desde $0.8$, y cortarlo al comienzo de $j'$. Sigue siendo inferior entre sus puntas y termina a la izquierda de la fila auxiliar. Por orden desde el origen común, la continuación hacia ésta en el intervalo inalterado queda a la derecha en sentido amplio. Así hay separación desde $\tau_j$ hasta el segundo destino, también cuando el último $\tau_j=0$.

El supremo $s'$ de coincidencias, admitiendo límite por izquierda, está en $[t_-(j),\tau_j]$. Dado que $t_-(j)>u$, hay $\le2+2^{l_j}/\omega$ comienzos posibles. Para cada uno hay a lo sumo $401$ centros por el radio $10r_0R_j$ y el paso $r_0R_j/20$. Se descartan ramas sin acceso, sin coincidencia o fuera del horizonte. Este procedimiento en la realización de llegada desconoce la separación original y el núcleo actual. Su número de listas es $\le\prod_j C_2 2^{l_j}$, incluso contando ramas falsas.

Para cada lista $L$, dos muestras independientes dado su exterior dan $e_L q_L\ge e_L p^k$ con $e_L$ la probabilidad condicional de admisibilidad y $q_L$ la de inclusión en la enumeración. Se divide sólo en $e_L>0$. Al integrar cada $q_L$ se obtiene la probabilidad de inclusión en una misma ley ordinaria para todas las listas. Sumar **después** de integrar da (Recuperar), aunque cambien los exteriores. No hace falta elegir un representante de cada fibra positiva.

## 5. Selección y uniformidad · N128, líneas 82–111

Se fija $\epsilon$ como en las líneas 84–87 antes de toda preparación. Las constantes anteriores y $H$ preceden a $w_*$. Para $n$ suficientemente grande, $B_j\ge d n^{a\theta}$ absorbe el uno en $1+D_j$ cuando $D_j<2^{-w_*-2}B_j$. En cada grupo constante de $D_j$, la distancia entre el primero y el último de los $m$ regulares elegibles es al menos $m-1$, luego el último tiene peso $\ge w_*+\theta(m-1)-C\ge\theta m$. Las colas de esos grupos hasta $J_*$ contienen sólo irregulares. La prolongación del último suma a lo sumo $2\epsilon N+3$ índices adicionales y garantiza $D(0)=+\infty$. De aquí $\sum(l_j-1)\le3\epsilon N+3$.

Al descartar $l_j>\gamma w_j/4$, con $w_*\ge8/\gamma$, se pierde peso $\le(8/\gamma)(3\epsilon N+3)\le\theta\eta N/4$ para $N$ grande. Se conservan al menos $\theta\eta N/2$ antes de elegir la clase módulo $H$. Los $H-1$ grupos intermedios aseguran $j'-(j+l_j)\ge H-1$ y $j'-j\ge H$. La suma elegida es $\ge\theta\eta N/(2H)$. El costo unido por nivel y retraso es $\le C_3 2^{-3\gamma w/4}$. Separar $\gamma w/4$ y sumar los $\le Cw$ retrasos restantes da el mayorante

$$
 2^{-\gamma\theta\eta N/(8H)}
 \left(1+\sum_{w\ge w_*}C_4 w2^{-\gamma w/2}\right)^{C_5N}.
$$

Eligiendo $w_*$ grande se obtiene $n^{-\gamma\theta\eta/(16H)}$. Sumando los fallos de preparación y volumen sirve $\kappa=\min\{2,2\theta\epsilon,\gamma\theta\eta/(16H)\}$. Todos los umbrales de tamaño de $n$ se toman al final. No hallé una dependencia circular ni una brecha que requiera cambiar las dos candidatas.

## 6. Versiones contrastadas

Fechas de modificación en Santiago, huso $-03$. Las líneas corresponden a las fuentes Markdown. Verifiqué los SHA-256 contra el registro de versiones.

| Versión | Fecha y hora local | SHA-256 |
|---|---|---|
| N126 | 2026-12-14 22:00:49 | `bef77e2c584dccfe4cd70768bba648f88320604b7739cf534d52c0b7cf3aaf2f` |
| N128 | 2026-12-14 22:04:55 | `7c0974aa6037936780e10124a2ed88c67db18ee6dfd209f14cc50216302b6384` |
| N017 | 2026-12-14 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N068 | 2026-12-14 20:46:50 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| N073 | 2026-12-14 20:54:22 | `cd5d885f26906a7bf1aa6659ee579f0eb629d1415311efb979aa13da627069a9` |
| N107 | 2026-12-14 21:39:00 | `bfcd774af48f57022c083c67be240efe2fa77ec712ac2f236663142af36511d3` |
| N111 | 2026-12-14 21:41:55 | `ae3358b0a97c75edf0c7a815fdba0e7e4ac4c8f4e7148f9770f6d8bb6cf92db6` |
| N108 | 2026-12-14 21:41:44 | `ee89d1bd3f7bf51390dc00fb683408615c600777072f5ba78edac04cfefb083b` |
| N115 | 2026-12-14 21:45:19 | `966a54cbd5451d8fbc0c1e48dcfc9bd526369afb0262758180b806489deabd2a` |
| N119 | 2026-12-14 21:52:10 | `6e75dfbf408a2af266dc81706338544a992492363928588d3bb0f439a7f325dc` |
| N122 | 2026-12-14 21:57:42 | `37a6de390ae7ee37c49e9c7d2c7df5a1673fec30e78b76f1d8339e291fa72d2f` |
| V150 | 2026-12-13 23:42:17 | `715ea81cce729e5f52511ee7f9b7f073b924f23b0523cf87e569d6d1253f854e` |
| V072 | 2026-12-13 19:05:51 | `715753f6115f66fe34e9d1676ebf77a70601ea5097726c2292e61dd6819279ff` |
| V003 | 2026-12-14 17:19:15 | `ccadfc8c44ba228af0475fd7231001cfd19b8e5b9beabaaef385eecb286b078d` |

El contraste posterior con [V150, líneas 13–83](../../objetivo_2/forma/cambio.md), [V072, líneas 68–168](../../objetivo_2/cambio_destino.md) y [V003, líneas 169–175](../../../CONSOLIDADO_DENSIDAD_FIJA/control/forma.md) es concordante. No trasladé los exponentes bajo (CU) de V072. En el precio se usó la prueba por covarianzas de N108.
