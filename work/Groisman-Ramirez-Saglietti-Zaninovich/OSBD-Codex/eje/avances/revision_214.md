# Revisión adversarial de [214] · Evolución desde el horizonte y trayectorias

**14 de diciembre de 2026. Dictamen favorable a (1)–(5) con una corrección local en §5.** Revisé [214](214_evolucion_estacionaria_y_trayectorias.md), versión 62e365cae2ef54ac. El paso al logaritmo de los intervalos diádicos largos, líneas 103–108, requiere ajuste. La suma corregida da las mismas tasas. Confirmé que [211, §3](211_oscilacion_ordinaria_y_origen_estacionario.md), versión 87629ecc0263d104, ya traslada conjuntamente la segunda familia de semillas de $(-K,i)$ a $(0,K+i)$ antes de aplicar los momentos en un compacto.

## 1. El logaritmo en §5

En el evento de [183, (2)](183_curvas_de_accion_casi_maxima_en_el_paisaje.md) con $M\le Q$, la identidad de las tres parábolas da la primera cota de §5. En efecto $1/u+1/(t-u)\ge4/t$ en los tiempos interiores, y para las puntas de módulo $\le Q^8$ el logaritmo de $2+Q^8+|z|$ es $\le 8\log(2+Q+|z|)$. Para $|z|>2Q^8$ el término $|z|^2/(4Q)$ ya excedería la cota superior para $Q$ grande. Queda así $|z|\le2Q^8$.

Para un subintervalo diádico de longitud efectiva $v_0\le t\le Q$, (2) de [183] contiene la suma de dos logaritmos, que se acota por $\log(CQ^{16}/v_0)$ en las tres consultas de longitudes $v_0,v_0/2,v_0/2$. De aquí la desviación del punto medio frente a su interpolante es a lo sumo
$$
          C Q^{1/2}v_0^{2/3}\log^{1/3}(C Q^{16}/v_0).
$$
**No se justifica sustituir aquí $Q^{16}$ por $Q$ aumentando constantes fijas.** Para $v_0=t=Q$ el logaritmo propuesto se vuelve constante mientras que el control de [183] admite un factor de orden $\log Q$ en su interior antes de tomar la raíz cúbica.

**Reparación.** Conservar $Q^{16}$ hasta sumar los niveles. Al multiplicar la cota de cada uno por $2\min(1,d/v_0)$, los niveles $v_0\ge d$ se suman con razón geométrica por el factor $(d/v_0)^{1/3}$. Para $v_0<d$ el factor $(v_0/d)^{2/3}$ absorbe el crecimiento logarítmico. La suma es a lo sumo $C Q^{1/2}d^{2/3}\log^{1/3}(CQ^{16}/d)$. Ahora $d\le1$ permite usar $\log(CQ^{16}/d)\le16\log(CQ/d)$. La recta inicial tiene pendiente de módulo $\le 2Q^9$ por $t\ge Q^{-1}$. El costo final es
$$
      O(Q^{-7}+ Q^{-61/6}\log^{1/3} Q)=o(Q^{-1}).
$$
También bastaría fortalecer desde §3 el acierto a $M\le Q^{1/2}$ y absorber el exceso de logaritmo en la holgura de potencia. El fallo seguiría siendo menor que toda potencia de $Q^{-1}$.

## 2. Parámetros, leyes y acoplamiento

Tomé [209, §§1 y 3](209_campo_en_tiempos_fisicos.md), a5a137f18955c4ec, y [212, §§1–4](212_horizonte_estacionario_en_ventanas_polinomicas.md), 56b885fad598cf51, como entradas. El tamaño de observación de [212, §7] es el $K$ real de [214], con $W=n=2K^{2/3}$ y $S=D=\sqrt{\ell n/2}$. Por ello $\mathbb E F_\xi(i/n)=2\xi i/n$. En las alturas discretas el centro conserva $r$ y $v(r)$, incluidos los incrementos entre cortes.

Sea $\epsilon_*$ el menor de los exponentes necesarios en [209] y [211] con grado suficiente. Se puede tomar $\rho$ positivo menor que
$$
     \min\{e/200,\ 1/5000,\ \epsilon_*/1000,\ 1/(10^6\nu)\}.
$$
En efecto $KQ^{-21}\gg n$ y $4QK\le(\ell/2)^{4\nu+4}$ para $n$ grande. Se obtienen todos los márgenes de §2 incluso si $n$ crece muy lentamente respecto de $\ell$. La lista y las ventanas caben en [212, (1)] con fallo $O(Q^{-1800})$ y error $O(Q^{-1000})$.

El producto de la pareja de entrada y la pareja futura de [209] conserva la ley estacionaria de los gradientes en el corte con sus relojes futuros. $G$ es independiente del paisaje $L$. Si se realiza la evolución bilateral, se adjunta el pasado de los relojes según la ley condicional dado el perfil del corte. No se requiere que el paisaje aproxime ese pasado. Los ensayos auxiliares de [211] y de (3) usan sus probabilidades marginales en los mismos relojes ordinarios. No se impone ninguna de esas cotas condicionalmente a la aproximación principal.

**Alcance en el borde cero.** Al proyectar a los relojes futuros, la comparación conjunta de [209, (2)] se conserva directamente para tiempos físicos efectivos no negativos, lo que incluye todos los usos de [214]. Si se quieren incluir perturbaciones que crucen cero con tiempo nominal no negativo, conviene explicitar un paso. La prueba de [209, §1] da $R^{-4}+o(R^{-5})$ en los tiempos sin perturbación, con las columnas efectivas. En los relojes bilaterales reconstruidos se aplica [61, (1)](61_bordes_logaritmicos.md) al intervalo exterior e interior de todas las perturbaciones de una misma banda. El número de columnas es comparable con $K(t-s)$ pues $R^2 K^{-1/3}=o(1)$, y la duración es comparable con $\ell$ por ese número. Basta una ventana polinómica en $\ell$. El error adicional $O(\log(2+\ell)/S)=o(R^{-4})$ y el fallo de potencia arbitraria en $\ell$ caben en [209, (2)]. Así se puede conservar el factor dos aun con esa lectura más amplia.

## 3. Bandas y recorte

En (3), al trasladar por $i=\lfloor Ku+nz\rfloor$ y por $Tu$, la columna final pasa a $\lfloor Kd\rfloor$ o $\lfloor Kd\rfloor+1$. En la escala de [209] de tamaño $Kd$ la coordenada espacial se divide por $n d^{2/3}$. Para $w=u+bd$ la coordenada original menos $z$ es $d^{2/3}Z(b)+(i-Ku-nz)/n$, con $Z$ la posición trasladada de [209, (3)]. En ese tamaño se usan puntas nominales cero y duración uno. Con déficit discreto cero la curva próxima tiene déficit $O(R^{-3})$ y error $O(E_R(0))=o(1)$. [183, (4)] con constante aleatoria $\le Q$ da el radio $C Q$. El error $1/n$ es menor que $Qd^{2/3}$ incluso a la duración mínima. El fallo es $O(R^{-100})+C\exp(-cQ^{3/2})=O(Q^{-100})$ por cada triple determinista $(u,d,z)$.

El argumento de los dos contactos funciona para las lecturas antes y después de la marca. Se ordenan los estados sucesivos y el cobro corresponde a una transición. Si al principio y al final un camino está estrictamente debajo del comparador y en algún estado supera su banda por arriba, hay igualdad de columnas a ambos lados del estado infractor por los pasos unitarios. En particular dos caminos no pueden saltar simultáneamente entre columnas diferentes. Al intercambiar las transiciones entre las igualdades se conserva la suma de premios y cada nuevo camino conserva sus propios extremos. La optimalidad de ambos fuerza igualdad individual. Se contradice (3) para **todos** los óptimos de la semilla. Lo mismo vale en la orientación inversa. La restricción de un óptimo desde una entrada es óptima entre los dos sitios del corte, pues una mejora de ese tramo se concatenaría con los demás.

Con $c=1/\ell$ y $u_\xi=c_\xi/c-1$, [208, (7)](208_forma_dual_y_curvatura_media.md) y la distinción de separaciones de [212, §3] dan
$$
     \frac{K-c_\xi T}{n}
       =\xi+O(Q^2/\sqrt n+c^{1/1000}Q)
$$
en el régimen de secantes. Por debajo del umbral ambos miembros principales tienen módulo $O(\sqrt n\,c^P)=o(1)$ con $P>2\nu+2$. En particular la desviación del centro a tiempo $2QT$ cuesta $O(nQ^2)+2$ columnas, incluidos los pisos. Para $K_\xi=2QTc_\xi$ y $W_\xi=2K_\xi^{2/3}\asymp nQ^{2/3}$ se aplica [211, (4)] con parámetro $nA/(8 W_\xi)$, entre uno y $R_\xi/10$. El piso de $K_\xi$ conserva el comparador por [212, §4]. El radio es $nA/8+1$, suficiente para los dos intervalos de orígenes. Tras unir sobre destinos e índices el costo es $O(Q^2 A^{-3/2})$, a lo sumo $O(Q^{-10})$ para las dos ventanas.

Las bandas de duración $2Q$ tienen radio $O(Q^{5/3})=o(A)$. Las de centros $\pm A/8$ mantienen los caminos exteriores en el lado requerido, a distancia de cero $\ge A/16>B+1/n$. Las de centros $\pm A$ los encierran en $[-2A,2A]$. Si otro óptimo hacia la ventana empezara más allá de $\pm A$ o saliera de $[-2A,2A]$, antes de terminar debería tener un contacto, en el segundo caso posterior a la salida. Intercambiar los prefijos hasta ese estado conserva la suma con las entradas por tratarse del mismo perfil. Los dos destinos pueden tener tiempos diferentes. Ambos caminos nuevos siguen siendo óptimos y el exterior adquiere el origen o la salida prohibida. La posición final se lee después de la última marca incluida. Esto cubre toda la ventana de tiempos y destinos sin unión sobre ellos.

Para $L$ la reflexión browniana y unión sobre $j-1\le |x|\le j$ dan la envolvente de §3 con fallo $\le C Q\sum_{j\ge1}\exp(-cQ^2 j)$. [183, (2)] permite el término de orden $Q^{4/3}$ con logaritmos, uniformemente cerca de $t=0$ por el factor $t^{1/3}$. Para $|x|\ge A$ la pérdida de orden $x^2/Q$ domina $Q(1+|x|)$ y la cota en $y$, ya que $A\gg B+Q^2$. Esto prueba el recorte conjunto. Con constantes aleatorias finitas las mismas envolventes dan existencia de máximos casi seguramente, independientemente del acierto cuantitativo.

## 4. Alturas, cortes y unicidad

En (1), al sumar $F_\xi(i/n)$ y el núcleo de semilla, se cancela $ri$ y queda $rj(t,y)$, con el tiempo nominal exacto. Para $|i|\le nA$, $Q^{-20}\le t\le Q$ y $|y|\le B$, todas las consultas están en $\mathcal D_{R/2}$ y los avances son positivos pues $KQ^{-20}\gg nQ^{14}$. La semilla es cruda y el acierto de [209, (2)] da acceso simultáneo. El supremo continuo se aproxima desde la malla interior de paso $1/n$. Con radio $Q^{30}$ y distancia $2/n$ el módulo espacial de [87, (8)](87_tasa_del_campo_en_un_dominio_creciente.md) cuesta
$$
     O\left(Q^{30}\sqrt{\log(CQ^{30}n)/n}+Q^{60}/n\right)=o(Q^{-60}).
$$
El paso está por debajo del máximo de orden $Q^{-600}$ y la separación temporal es suficiente. Para los perfiles brownianos la deriva cuesta $4Q/n$ y la unión sobre $O(Q n A)$ intervalos e índices cuesta a lo sumo $C Q n A\exp(-c nQ^{-120})$ a una fracción fija del umbral. En $t=0$ basta comparar $F_\xi(\lfloor ny\rfloor/n)$ con $G_\xi(y)$. Todo cabe en $Q^{-50}$, también para $B=Q^{10}$.

Por composición el máximo global de (4) es $Y_\xi(t,y)$ y toda curva óptima realiza esa igualdad en cada corte. Tomo la invariancia del [teorema 2.1 de BSS, p. 7](https://arxiv.org/pdf/2203.13242#page=7) como insumo verificado en la [revisión de 212, §3](revision_212.md). En un corte determinista la sección reanclada es browniana de varianza dos con deriva $2\xi$ e independiente de la sección futura, también para $u=0$ por la construcción. No se condiciona en los aciertos ni en el origen seleccionado.

Para (5) basta una malla de huecos $[g,g+b/4]$ de paso $b/4$ en $[-D,D]$. Dos puntos separados por $b$ dejan uno completo entre ellos. Si ambos están a pérdida $\le p$, los máximos restringidos a izquierda y derecha están en el mismo intervalo de longitud $p$. Al restar el nivel del perfil en $g$, su diferencia con signo es un término determinado por los incrementos exteriores y la segunda sección más el incremento del hueco. Esto sigue siendo cierto cuando el ancla cero cae dentro del hueco. Su varianza es $b/2$, así que el costo es $O(p/\sqrt b)$ por hueco y $O(Dp b^{-3/2})$ en total. Tomando $p=0$, agotando el radio y las separaciones y usando cortes densos más el origen se obtiene unicidad de la curva por continuidad. La existencia usa la geodésica para todas las puntas de [183], sin aplicar una unicidad puntual en un origen elegido.

## 5. Simultaneidad y trayectoria entera

Hay $O(Q^{18})$ nodos en las ternas deterministas. Sus tiempos positivos y las duraciones de los sufijos no vacíos son $\ge d\ge Q^{-16}/2>Q^{-20}$. Casi seguramente esos cortes no son marcas en ninguna columna. El prefijo óptimo y la semilla del sufijo suman el valor total con el sitio exacto $i=\lfloor Ku+n x\rfloor$ al tomar $x=(i-Ku)/n$. Así la pérdida en (4) es a lo sumo $2Q^{-50}+2R^{-4}\le3Q^{-50}$. El recorte pequeño sitúa $x$ y la posición límite en $[-2Q^8,2Q^8]$, dentro de la ventana ampliada de (1). Con $D=Q^{10}$ y $b=Q^{-1}$ la unión de (5) cuesta $O(Q^{18+10-50+3/2})=O(Q^{-41/2})$. En el extremo final la diferencia es $\le1/n$.

La malla adicional tiene $O(Q^{11})$ posiciones por intervalo, de modo que (3) cuesta en total $O(Q^{-71})$. Sus bandas tienen radio $O(Q^{-29/3})$. Con la oscilación de §1 de este dictamen y la cercanía en los nodos, las dos posiciones discretas extremas están a lo sumo a $2Q^{-1}$ de la posición límite inicial. Basta tomar puntos de la malla por fuera de esa posición a distancias entre $5Q^{-1}$ y $7Q^{-1}$ en ambos sentidos. Los pisos preservan el margen estricto y la comparación entre contactos da (2). Los puntos de la malla se eligen después de imponer los aciertos en toda ella. La suma de todos los fallos cabe en $C Q^{-2}$.

La afirmación es por escala y lista determinista, simultánea en todos los óptimos, con supremo en tiempo y posición en (1) y destinos prefijados en (2). Para la medibilidad de (1) bastan aproximaciones por la derecha en tiempo y posición con los bordes superiores incluidos, separando $t=0$. La continuidad del supremo límite en tiempos positivos se obtiene por recorte local y continuidad. En (2) hay conos finitos por destino y la curva única se determina por sus posiciones en cortes densos, medibles por maximización continua con caída al infinito.

Cotejé el [tomo II de densidad fija, cap. 32 §§2–3 y cap. 33 §§1–2](../../avances/objetivo_2/manuscrito_paisaje.md), 08402d919997f285, y sus [dictámenes §§4, 5, 14](../../avances/objetivo_2/paisaje/revision.md), fd6cfdfdbc8191df, favorables bajo sus hipótesis interiores. El argumento del hueco figura directamente en 32 §3 y se aplica en 33 §2. Las tasas de [214] provienen de los insumos del eje y la invariancia citada. No se trasladan las constantes de (CU) ni se presupone (1) para obtener la ley inicial.
