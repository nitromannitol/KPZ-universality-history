# Revisión adversarial del puntaje realizable y del paso al campo

**13 de diciembre de 2026.** Revisé [06, §§1–6](06_puntaje_y_campo.md) con SHA256 `5c7d53a11ee7e1c46b047bc3847b1897f637cc8e6b77ec91f12ed72cc47d8fbd`. Las claves remiten al [mapa de esta línea](../MAPA_EJE.md).

**Dictamen.** Acepto las estimaciones (1)–(6) y la convergencia en probabilidad uniforme sobre compactos en el acoplamiento indicado, bajo las entradas de §8. No detecté una pérdida de potencia adicional en la reparación, la inducción o la comparación de centros. Se obtiene el rango estricto $0<a<7/9$ para los dos signos, incluida la semilla, con $k=t^{a+o(1)}$ o $K=T^{a+o(1)}$. Para (3) se debe explicitar [01, (4)] además de los insumos literales de [02, §1], como ya sugiere [06, §6].

**Corrección necesaria sobre el significado de ley.** Al final de [06, §5] el paso del acoplamiento a una ley boreliana de los campos crudos en la topología del supremo no se justifica por agotamiento compacto. Hay un contraejemplo de mensurabilidad en §7. El enunciado de acoplamiento queda íntegro. Para afirmar convergencia débil en el entorno original se puede usar una interpolación continua asintóticamente equivalente o el sentido de esperanzas exteriores para los campos crudos. Detallo ambos. En §6 verifico la conclusión de [M, §14.5] desde el insumo de hipógrafos de [M, Teo. 14.7] y el límite marginal, sin requerir los criterios de encadenamiento externos.

## 1. Herencia, aislamiento y primera media

Fijar el grado polinómico de la ventana, el compacto de pendientes temporales $\lambda/\ell$, la potencia deseada de excepción y los parámetros comunes $u,L_0,m,B_*$ de [06]. Se puede ampliar la ventana por un factor fijo. Si se quiere incluir **todas** las alturas hasta $\ell^P$ con duraciones comparables a $M\ell$, se toma para la ventana temporal un grado mayor que $P+1$. Las constantes siguientes pueden depender de esos datos.

El punto importante de la herencia es qué conjunto se conserva. Se usan los cortes de último cruce de la canónica inferior en la rejilla de [34, §3], con ambos límites laterales. La restricción entre ellos sigue siendo canónica por sustitución. Si $r$ pasa a la banda de borde y sigue omitida, su puntaje restringido es el tope. Si queda a distancia $\ge10L_0$ de los nuevos bordes, también lo estaba de los antiguos. Los indicadores de omisión hasta distancia $6L_0$ y todas las marcas canónicas candidatas de extremos se conservan. El intervalo temporal **entre** las marcas extremas de cada candidato sigue íntegro, junto con los relojes de las filas intermedias en ese intervalo. Se mantienen su pérdida, la exigencia de visitas y el test de aislamiento. Por tanto el puntaje coincide en el segundo caso. Una fila visitada tiene puntaje cero. Esto justifica la monotonía en la restricción y la igualdad interior necesaria en los empalmes.

Si $r,r'$ son resueltas con parámetros $d,d'$, entonces $|r-r'|>6\max(d,d')>2d+2d'$. No hay una segunda omisión en ninguno de los dos intervalos de modificación. Los extremos de cada injerto están estrictamente dentro de su intervalo. Los cortes de reparación de §2 pueden ser los de última marca recogida. Esa elección sólo se necesita para construir un camino realizable. La transferencia de puntajes anterior usa los cortes canónicos, sin cambiar el desempate en el recorte.

En una caja determinista y para $J$ de márgenes fijos, $\alpha M>20\ell$ eventualmente. En el evento de la cota de costos de [01, §5] y de ausencia de filas vacías tomamos $c_r<B_*<b=\ell^\delta$. Un óptimo de la visita individual aporta entre marcas comunes consecutivas un arco que encierra $r$. La suma de las pérdidas de todos sus arcos es $c_r$ y cada una es no negativa. Injertar sólo ese arco da otra visita, por lo que su pérdida es exactamente $c_r$. Fuera de $\mathcal X$ de [01, (4)] los extremos son reales y $j-i<L_0$. Si falta otra fila intermedia en el injerto, la cadena obtenida la evita con presupuesto $b$, en contradicción con el segundo test de $\mathcal X$. La ausencia de otra fila evitable implica además aislamiento respecto de la canónica. Así $\bar c_r\le c_r$. Todo candidato se injerta realmente en la caja, dando la desigualdad opuesta. Las excepciones se pagan por momentos del total de marcas, y las filas de $\mathcal X$ a costo a lo sumo $B_*$. Se obtiene (1) escogiendo la pérdida en [01, (4)] menor que la deseada. La comparación usa la primera media de esa cuenta de filas problemáticas. La cota de ahorro agregado [02, (A)] por sí sola no da esta conclusión.

## 2. Reparación, extremo superior marcado y última fila

Tomar la convención reflejada $(0,V]$. En la completación libre por últimas marcas hasta cada fila, el peso recogido es exactamente el de la lista canónica por maximalidad. Para $i<M$ y una fila mala de [M, (12.2)], no existe marca de la fila en $(u_{i-1},v_i]$ cuando $u_{i-1}<v_i$. Se obtiene
$$
 v_i\le u_{i-1}+w,\qquad
 u_i\le u_{i-1}+2w,\qquad
 u_i-v_i\le (u_{i-1}-v_{i-1})_++w .
$$
Si $u_{i-1}=V$, las tres desigualdades también valen. En la cabeza $a$ se tiene $u_{a-1}\le v_{a-1}$, luego es una omisión. Si los primeros $m$ índices de la racha existen, entonces $v_{a+m-1}-v_{a-1}\le2mw$, imposible por (Dur) pues $m$ es polilogarítmico de potencia suficiente y $\Lambda m^{-1/3}=o(1)$. No hace falta una cota de cola para la longitud de las rachas físicas.

La duración libre de una fila mala es $\le mw$ por las desigualdades anteriores. La pérdida en la primera buena posterior se limita a la entrada retrasada en $\le mw$. Esto incluye $u_i=v_i=V$ y la fila $M$. En las otras buenas no se pierde peso. El gasto por racha y sucesora es $\le C(m+1)^2w$. En $i=r\pm2d$ para una resuelta no hay cabeza de racha en las $m$ filas precedentes ni en $i$, porque $m\ll u\le d$ y la única omisión cercana es $r$. Estas dos filas se visitan. Por (12.2) sus cortes reparados coinciden con $v_i$. Los cortes están antes de $V$ por la distancia al extremo y (Dur). Al reponer la canónica con el injerto entre esos cortes queda visitada cada fila de $r-2d+1$ a $r+2d$. El candidato conserva sus dos marcas extremas y las otras filas fuera del arco permanecen visitadas. Salir en la última marca seleccionada de cada fila sólo puede agregar peso. La pérdida imputable ahora a este intervalo es $\le\bar c_r$. Toda racha cuya cabeza es una resuelta y su sucesora están en el correspondiente intervalo de reposición. Afuera basta cobrar $B_*$ por cabeza fallida, eligiéndolo mayor que el gasto anterior.

Para $M>m$, $v_{M-m}\le V-cm\ell$ por (Dur), y el retraso en ese corte es $\le mw$. El corte se conserva en todas las reposiciones por el margen $10L_0$ de las resueltas. Para $M=m$ se dispone del corte inicial. En $t_0=V-(m+2)w$ queda por tanto una fila actual $i>M-m$, definida como la primera con corte de salida estrictamente mayor que $t_0$. Todas las filas anteriores ya recibieron marca. Si $t_0$ es una salida se conserva esa salida. Desde $t_0$ se usan las primeras marcas estrictamente posteriores, una por cada fila desde $i$ hasta $M$, incluida ésta. Aun con $m$ esperas de $w$ quedan dos unidades de $w$ antes de $V$. Así la construcción sobrevive a que $V$ sea una marca. La pérdida por el tramo reemplazado se acota sumando $C(v+w)$ sobre las duraciones de a lo sumo $m$ filas, con suma de duraciones $\le(m+2)w$. El camino completo visita todas las filas y demuestra (2). Para $M<m$ se usa el mismo cierre con $M$, rachas de longitud $\le M$ y a lo sumo $M$ cabezas, todo polilogarítmico. La condición $V>(M+2)w$ es automática a pendiente comparable.

En (3), para extremos no marcados las identidades físicas de [M, §§2.2–2.4] son literales. Si se trabaja con cortes desdoblados en un límite lateral, se representa cada lado por un instante en el hueco correspondiente, sin alterar el conjunto ordenado de marcas. Para el campo, el doble redondeo de §5 evita identificar una llegada en el instante inicial con una salida estricta en el instante terminal reflejado.

## 3. Amplificación a todas las cajas

En [02, (C)] se pide la primera media del exceso del centro de un nodo de altura $H$. El intervalo central $J$ mantiene $|J|\ge H'/2$ en cada recorte de altura $H'$ y el radio $6L_0$ es despreciable frente a los márgenes. Por (1) y [02, (I)] a extremos deterministas, con $q_{H'}=H'/\ell$, el precio de reemplazar $S_J$ por $\bar S_J$ en unidades $\sqrt{q_{H'}}$ es
$$
 O_\eta\big(\ell^{(Y-1)/2-5/6+\eta}\big)=o(1)
$$
para $\eta$ pequeño según $Y<8/3$. En la transferencia se mantiene el centro original y se usa la pendiente real sólo para la estimación determinista. El cambio de centro es $\le K_{\log}q_H H^{-1/3}=o(\sqrt{q_H})$. El exceso positivo está acotado por $HB_*$ incluso fuera de los sucesos de regularidad.

Si hay encuentros en los dos bordes, la canónica de vértices comparte con la testigo la franja intermedia y también los relojes entre las marcas leídas. Si falta un encuentro, el recorte conserva el puntaje y la alternativa de tres brazos es geométrica en el borde fallido. Es la versión de [revisión de brazos, §2](revision_brazos.md), pues los flancos y la testigo conservan el orden de las conexiones. Se olvida la otra pieza antes de factorizar y se cobra una sola suma en las piezas del borde fallido. No interviene la inclusión de caminos cruzados refutada en [revisión de 02, §7](revision_02.md).

El tope $B_*$ se fija a la escala de la ventana, suficientemente grande para (1) y §2 con la potencia de excepción requerida. Los radios y el tope no varían con las duraciones elegidas por los relojes. En la base de [02, §4], $B_*N_\pi(I)$ y (SP) dan (4). Para las bandas siguientes, la restricción de §1 permite separar centros, hojas y parciales. Para la rama de $\bar S$ los cortes son de la canónica y se localizan directamente por (Dur). Para cada nodo el máximo sobre celdas deterministas se trunca en $3\ell^{\varepsilon_0}\sqrt{q_{H'}}$. El umbral domina lo que se necesita en sus cortes reales por (4) anterior y el cambio de centro. La variable truncada lee únicamente las filas del nodo. No se incluye el indicador del evento común en su definición.

En particular, con $d,\varepsilon_0,v_0,J_*$ de [02, §§3–4] la suma de medias a todas las generaciones es
$$
 \le K_{\log}\ell^{\varepsilon_0/4+10d/3+d/2}
          \sqrt{q_H}\sum_{j\ge0}(2\sqrt{v_0})^j
 =o(\ell^{\varepsilon_0}\sqrt{q_H}/J_*).
$$
Los términos del exponente corresponden a la media en celdas, el número de pares de celdas y la suma de raíces de las alturas iniciales. La independencia por generación antes de seleccionar los cortes y el tope común $\le C\ell^{\varepsilon_0-d/2}\sqrt{q_H}$ dan el fallo $\exp(-c\ell^{d/2}/J_*)$ de [02]. Hojas y parciales están en las bandas anteriores y el cambio agregado de centros sigue siendo $o(\sqrt{q_H})$. El aumento respecto de [02] en el radio de lectura no cambia la cuenta de celdas ni la independencia. Concluyo (4) bajo las entradas de §8.

## 4. Los dos signos de (3) y la ley puntual

En cada caja $0\le E^F\le E^G\le E^S\le D_{\rm tot}$. Para la última desigualdad, de **cualquier** cadena que visita todas las filas se obtienen salidas estrictamente crecientes en las últimas marcas de sus primeras $M-1$ filas, todas anteriores a $V$, y permanencia final en $M$. La última marca visitada en $M$ puede incluso ser $V$. Si no existe tal cadena la desigualdad se interpreta en los extendidos. El camino construido en §2 garantiza viabilidad en el evento bueno.

Para $M\le\ell$ basta la parte positiva con (SP), usando $N_\pi\le M$ debajo de la escala de la condición de duración, y el error polilogarítmico de §2. Para $\ell\le M\le\ell^Y$ la misma parte usa (4). Para $M>\ell^Y$ se toman bloques equilibrados de tamaños $m_i\asymp l=\ell^Y$, $m_i\le\ell^Y$. Se puede tomar $\lceil 2M/\ell^Y\rceil$ bloques aun si $M/l$ está acotado. El costo adicional de la suma de (4) en ellos es
$$
 K_{\log}q_M l^{-1/3}+ C\ell^{\epsilon'}q_M\ell^{-(Y-1)/2}.
$$
Se absorbe en $C\ell^\epsilon M\ell^{-11/6}$ eligiendo $(Y-1)/2>5/6-\epsilon/4$, $Y<8/3$ y $\epsilon'<\epsilon/4$.

Para el signo opuesto basta considerar $M\ge\ell$ y $E^F\le Mv(\lambda)$. El óptimo plano con fila terminal $j$ está acotado por el libre de las primeras $j$ filas. El libre de $\lceil M/2\rceil$ descarta $j\le M/2$ por una brecha de orden $M\sqrt\ell$. Para $j\ge M/2$ se usa la unión en las alturas, que deja
$$
 \sqrt\lambda(M-j)\le2\sqrt V(\sqrt M-\sqrt j)
 \le C q_M+K_{\log}\sqrt\ell M^{1/3}.
$$
Las cotas de punta simultáneas se obtienen en malla unitaria con redondeo interior y exterior y [M, Lema 14.13]. Esto permite $j$ y extremos aleatorios. Las visitas a $1,\ldots,j-1$ están aseguradas. En $M\le\ell^Y$ basta [02, (U)] para ese intervalo, perdiendo $O_{\log}(q_M(\ell^{-3/2}+M^{-2/3}))$ por las restantes.

**Verificación adicional de la tangente a toda duración.** Para $M>\ell^Y$ se puede comprobar [02, (G3)] sólo con [M, Lema 14.13]. Para un bloque de $r\asymp l$ filas, duración $W\ge r$, $x=W/(r\lambda)$, se tiene simultáneamente
$$
 L_r(W)\le T_\lambda(W,r)-r\sqrt\lambda(\sqrt x-1)^2
               +K_{\log}\sqrt\lambda\,r^{1/3}\sqrt x,
 \qquad T_\lambda(W,r)=(1+1/\sqrt\lambda)W+r\sqrt\lambda .
$$
La malla unitaria exterior aumenta la forma en $O(1)$ y la escala en un factor acotado. Fuera de $[1/2,2]$, el cociente $\sqrt x/(\sqrt x-1)^2$ es acotado, así que la penalización domina el error con margen. Para $W<r$ se amplía a longitud $r$ y se usa $3r+K_{\log}r^{1/3}=o(r\sqrt\lambda)$. Esto incluye los bloques prolongados con duración cero. Sumando sobre los bloques del óptimo físico se obtiene para la fracción de filas fuera del compacto relativo $[1/2,2]$ la cota $K_{\log}(\ell^{-3/2}+M^{-2/3}+l^{-2/3})$.

En los bloques de pendiente $\mu_i$ comparable, $E^F$ domina la suma de los déficits locales por sustitución libre simultánea. Allí se aplica [02, (U)] a las filas anteriores a $j$. La convexidad de $v(z)=\kappa/z-b_P/z^{3/2}$ y $v'(\lambda)<0$ valen para $\ell$ grande en el rango considerado. La tangente $v(\lambda)+(\mu-\lambda)v'(\lambda)$ es $\le C/\ell$ para **todo** $\mu\ge0$, aunque puede ser negativa. Se completa la suma de tangentes en los bloques descartados y se usa $\sum m_i\mu_i=V$. La cuenta de [06, §3] resulta con $q_M M^{-2/3}/\sqrt{q_M}=M^{-1/6}\ell^{-1/2}$. La prueba no necesita una hipótesis adicional $\log M/\log\ell\ge3$. No se toma esperanza del defecto de la semilla en su conjunto de inviabilidad.

A extremos deterministas se aplica [M, (2.17)]. Con $k=\ell^{\nu+o(1)}$, $\nu=a/(1-a)$, el centro de altura es $g-kv(\ell)=t+2\sqrt{tk}-\kappa Q+b_P R$ y la escala $\sigma_0=\sqrt\ell\,k^{1/3}$. Al dividir (3) por ella, antes de $\ell^\epsilon$ se obtienen las potencias
$$
 -1/2-\nu/3,\qquad \nu/6-1,\qquad 2\nu/3-7/3
$$
salvo $o(1)$. Todas son negativas para $0<\nu<7/2$. Esto prueba (5) y el límite puntual por [M, (3.1)] incluso con elección medible del perfil. La comparación de [M, Teo. 3.3] no se necesita.

## 5. Campo reiniciado y los dos redondeos

La transformación $(u,i)\mapsto(-u,-i)$ invierte tiempo y filas en toda la ventana. En los rectángulos de malla los extremos casi seguramente no son marcas. Para un perfil trasladado cuyo camino empieza en la fila $p$ del intervalo $i,\ldots,j$, su aporte original $G(p-i+1)$ es exactamente $G(M-d+1)$ con $d=j-p+1$, $M=j-i+1$. Vale entonces la identidad reflejada para todos los perfiles a la vez. Se usa el mismo evento de (3), escogiendo de antemano un compacto de pendientes algo más amplio.

Para una ventana de diámetro temporal $W$ y $N$ filas el fallo de que haya a lo sumo una marca por celda de paso $\Delta$ entre todas las filas tiene probabilidad $\le C(W+\Delta)N^2\Delta$ por el segundo momento factorial. Se elige $\Delta=\ell^{-B}$ con $B$ suficientemente grande. Para $[u,v)$ arbitrario se mantiene el mismo conjunto de filas. En los dos redondeos tanto el libre como la altura de cada perfil son monótonos por prolongación en la fila inicial y en la final. Una primera llegada exactamente en $u$ es permitida por [M, (2.12)] y se conserva al ampliar. Si $D_{\rm int},D_{\rm ext}$ designan aquí sólo las diferencias entre libre y altura en los dos redondeos, se obtiene
$$
 D_{\rm ext}-2\le P^{\rm raw}-B^{G,\rm raw}\le D_{\rm int}+2 .
$$
En efecto la resta de los dos libres cuesta $\le2$ por las marcas de las celdas extremas. Esta desigualdad no requiere que la variación de la semilla al quitar marcas sea acotada. El ajuste de $Mv(V/M)$ es $O(\Delta/\ell^2)$.

En todo compacto de $U=\{s<t\}$, $h=t-s$ está separado de cero, $\zeta=y-x$ está acotado y
$$
 M=Kh+O(1),\quad V=Th+\tau\zeta,\quad
 |Mv(V/M)-K h v(\ell)|\le C_{\mathcal C}(1+K^{2/3})/\ell .
$$
El $O(1)$ incluye la fila de partida. El error normalizado es $O_{\mathcal C}((K^{-1/3}+K^{1/3})/\ell^{3/2})=o(1)$ con margen. Junto con §4 se obtiene (6) en la ley de los relojes con el centro afín $\widehat\chi=\chi-(\kappa Q-b_PR)h$ y la escala $\sigma=\sqrt T K^{-1/6}\beta^{2/3}$. Los dos perfiles extremos realizan el supremo sobre $G$. El de parámetros de un compacto es mensurable en la compleción por proyección de eventos borelianos. Esto da una afirmación de acoplamiento simultánea sobre todos los perfiles, conservando su carácter de perfiles reiniciados.

## 6. Verificación de [M, §14.5] con la entrada de hipógrafos

Doy una derivación del resultado para ambos campos libres que evita una posible ambigüedad al condicionar en un campo discontinuo. Tomo de [M] el límite de hipógrafos del Teorema 14.7 con la convención (14.7)–(14.8), el límite de una punta (3.1) y la descripción del paisaje con (14.2).

**Colas de punta.** Se puede obtener la logconcavidad necesaria en [M, Lema 14.13] con el argumento de [M, Lema 5.5]. Con $\pi_V$ la masa de Poisson de media $V$, extendida por cero en negativos, la función
$$
 f(v,z)=\prod_{i=1}^r\pi_V(v_i-z)\prod_{i<j}(v_i-v_j)^2{\bf1}_{\{v_i>v_j\}}
$$
es MTP$_2$ por los núcleos de diferencias de sucesiones logcóncavas con soporte intervalo. La marginal en $(v_1,z)$ es proporcional a la masa de $X_1=v_1-z$ por [M, (4.8)]. Es TP$_2$ y por tanto da logconcavidad de esa masa y de la trasladada para $L$. Para verificar la marginalización en una coordenada, fijar los demás vectores $x,y$ y dos valores $a<b$. Los productos $A=f(x,a)f(y,b)$ y $B=f(x,b)f(y,a)$ son ambos $\le C=f(x\wedge y,a)f(x\vee y,b)$. Además $AB\le CD$ con $D=f(x\wedge y,b)f(x\vee y,a)$ por las dos desigualdades a igual valor. De $(C-A)(C-B)\ge0$ se deduce $A+B\le C+D$, incluyendo directamente el caso $C=0$. Sumar por pares y añadir la diagonal da la propiedad. Se puede truncar primero en cajas de producto y tomar límites crecientes.

El límite (3.1) a lo largo de toda sucesión $r\to\infty$, $V\ge r$, permite elegir un radio de cuantiles uniforme por contradicción secuencial. Las colas enteras a ambos lados son logcóncavas por el mismo argumento de convolución con una semirrecta. Los valores $\le1/4$ y $\ge3/4$ en extremos separados por $\le(2A+2)\widehat\sigma$ dan el factor $1/3$ en cada salto adicional de esa longitud entera. Así vale [M, Lema 14.13] sin invocar por separado la referencia externa de logconcavidad.

**Techo y mallas finitas.** Por Skorokhod en el espacio de hipógrafos compactificado de [M, §14.2] y ley condicional de las configuraciones de Poisson dado su hipógrafo interpolado, se obtiene un acoplamiento con
$$
 \limsup_n H_n(z_n)\le\mathcal L(z)\quad(z_n\to z\in U),
 \qquad H_n\in\{P_n,\widetilde P_n\}.
$$
Para el segundo campo es [M, (14.3)]. Para el primero se usa [M, Lema 14.8]. La transformación de filas de ese lema conserva exactamente el tiempo físico y varía la coordenada espacial en $O(K^{-2/3})$. Los dos valores de paso en las mismas filas difieren en a lo sumo dos y los centros en $\le\sqrt\ell$. Por compacidad y continuidad el exceso positivo uniforme sobre cada compacto tiende a cero en este acoplamiento.

En un punto fijo de $U$ los dos campos usan $V=Th+\tau\zeta$ y $r=Kh+O(1)$ filas. Para los niveles semienteros de (14.7), la primera fila entera utilizable corresponde a $\lceil Ks\rceil$ y la última a $\lfloor Kt\rfloor$. Los extremos deterministas no son marcas. El término lineal de la forma es $\beta\tau\zeta$ y el cuadrático $-\sigma\zeta^2/h$. Los redondeos de filas, de potencial y el resto cúbico cuestan $O(\sqrt\ell)=o(\sigma)$. El cociente de escalas tiende a $h^{1/3}$. Por (3.1) y (14.2) ambos campos tienen la ley marginal límite de $\mathcal L(z)$. Aplicando $\arctan$ y la igualdad límite de esperanzas como en [M, prueba del Teo. 14.3] hay convergencia en probabilidad en el acoplamiento en cualquier malla finita. En particular basta la convergencia de hipógrafos sola como entrada de campo libre.

**Piso uniforme.** Sean $p_j^\pm$ los puntos de [M, §14.5], con pasos de tiempo $2^{-j}$ y espacio $2^{-2j/3}$, y $J=\lfloor(3/4)\log_2 K\rfloor$. Los enlaces consecutivos tienen incremento temporal entre $2^{-j-1}$ y $3\cdot2^{-j-1}$ por el anidamiento temporal. Hay $O(2^{5j/3})$ enlaces diferentes en una región acotada, pues cada vértice tiene un número acotado de posibles vecinos en la otra escala. Escribiendo $h$ para el incremento, $|\zeta|\le Ch^{2/3}$ y $Kh\gtrsim K^{1/4}$. La duración es comparable a $Th$ y la escala local a $\sigma h^{1/3}$. En ambos campos el centro es $\beta V+\sqrt\ell Kh+O(\sqrt\ell)$. La identidad
$$
 2\sqrt{VKh}-V/\sqrt\ell-\sqrt\ell Kh
 =-(\sqrt V-\sqrt{Th})^2/\sqrt\ell
$$
da una diferencia absoluta $\le C\sigma h^{1/3}$ entre forma y centro con los redondeos. El fallo de que algún enlace de nivel $j$ esté por debajo de $-\eta/j^2$ cuesta a lo sumo
$$
 C2^{5j/3}\exp(-c\eta 2^{j/3}/j^2).
$$
La cola de la suma sobre $j\ge L$ tiende a cero.

Para los enlaces finales desde o hacia puntos arbitrarios, se recolecta una sola fila interna usando transiciones verticales gratuitas o de peso no negativo. El número de filas es $\asymp K^{1/4}$, por lo que esa fila existe aun con redondeos. Chernoff y redondeo interior a enteros en toda la ventana dan pérdida de conteo frente a la duración $\le C(\sqrt{T2^{-J}\Lambda}+\Lambda)$, $\Lambda=\log(2+TK)$. Tras centrar y escalar, la pérdida es a lo sumo
$$
 C\big(K^{-1/12}+K^{-5/24}\sqrt\Lambda+\Lambda/\sigma\big)=o(1).
$$
Para $P_n$ la superaditividad se sigue de concatenar cadenas en intervalos semiabiertos. Para $\widetilde P_n$ se concatenan caminos de (14.7). Los dos centros son aditivos. Por tanto para cualquier $(p,q)$ del compacto, con $L$ fijo grande, se tiene simultáneamente
$$
 H_n(p,q)\ge H_n(p_L^+,q_L^-)-2\eta\sum_{j\ge L}j^{-2}-o(1)
$$
salvo el fallo acotado antes. Los pares centrales forman una malla finita, incluida en un compacto ampliado y a distancia $\le C2^{-2L/3}$ de los pares iniciales. Por convergencia en esa malla y continuidad del paisaje se obtiene el piso uniforme, primero $n\to\infty$ y luego $L\to\infty$. Con el techo resulta convergencia uniforme sobre compactos en probabilidad en este acoplamiento. Ésta basta para [06].

**Versión casi segura de [M, Prop. 14.14].** Si se desea su fuerza completa, tomar para cada campo el cierre del gráfico en la compactificación por un punto de $U\times[-\infty,+\infty]$, añadiendo el punto al infinito. Con vertical compactificada por $\arctan$, las parejas de cerrados forman un espacio compacto metrizable. Los sucesos de intersección con abiertos de una base numerable son mensurables en la compleción por proyección, así que las variables de gráfico admiten versiones borelianas en las configuraciones. La convergencia localmente uniforme en probabilidad recién obtenida lleva a la convergencia en ley de la pareja de gráficos al par de gráficos de $\mathcal L$, por extracción casi segura en un agotamiento compacto. Se aplica Skorokhod a los gráficos y se reconstruyen los relojes según su ley condicional dada la pareja de gráficos. Cualquier subsucesión de puntos del dominio en un compacto y sus valores tiene un límite parcial en el gráfico límite, que es continuo y finito en ese compacto. De ahí se deduce la convergencia uniforme casi segura de los campos efectivamente reconstruidos. El uso de $+\infty$ en la compactificación de la vertical impide que una desviación positiva divergente escape del control de los gráficos. La reconstrucción requiere igualdad de los gráficos, sin reclamar que éstos determinen qué valor se toma en cada discontinuidad.

## 7. La precisión de mensurabilidad

Los dos enunciados con supremos en probabilidad de [06, §5] son correctos. El problema está en interpretar la frase final como existencia de leyes borelianas de las funciones sin interpolar para la métrica uniforme sobre compactos. Aun el campo del plano tiene la siguiente obstrucción.

Fijado $n$, tomar el compacto $(0,0;y,1)$, $0\le y\le1$, con $K$ entero. En las filas $0,\ldots,K$ y tiempos $[0,T+\tau]$, pedir exactamente una marca en la fila $K$ en $(T,T+\tau)$ y ninguna otra en todo el rectángulo. Este evento tiene probabilidad positiva. Condicionalmente, la marca está en $T+\tau U_*$ con $U_*$ uniforme en $(0,1)$. El campo del plano restringido al compacto es
$$
 f_{U_*}(y)=\big({\bf1}_{\{y>U_*\}}-\widehat\chi(0,0;y,1)\big)/\sigma .
$$
Si $u\ne v$, entonces $\|f_u-f_v\|_\infty=1/\sigma$. Para cualquier conjunto $A\subset(0,1)$ la unión de bolas abiertas de radio $1/(3\sigma)$ con centros $f_u$, $u\in A$, es abierta en la topología uniforme. Su preimagen en el evento considerado exige $U_*\in A$. Si $A$ no es Lebesgue medible, esa preimagen tampoco lo es en la compleción del entorno de Poisson, pues la variable uniforme y los relojes exteriores tienen ley producto. Esto se ve también por secciones y Fubini. Por tanto la mensurabilidad de cada supremo fijo respecto de un campo continuo no implica mensurabilidad del campo crudo como variable boreliana para esa topología.

**Formulación suficiente.** En el acoplamiento construido se tiene, para todo compacto $\mathcal C\subset U$,
$$
 \sup_G\sup_{z\in\mathcal C}|\widehat B_n^G(z)-\mathcal L(z)|
 \longrightarrow0\quad\text{en probabilidad}.
$$
En el entorno original se puede afirmar convergencia débil localmente uniforme en el sentido de esperanzas exteriores. Una versión equivalente con variables borelianas ordinarias se obtiene tomando una malla determinista en $\mathbb R^4$ de paso $1/n$, reemplazando los valores no finitos o fuera de $U$ por cero en los vértices e interpolando multilinealmente. Para cada sucesión medible de perfiles esto da variables $I_n^G$ con valores en el espacio polaco $C(U)$ con la topología localmente uniforme. En un compacto ampliado $\mathcal C'\subset U$, con probabilidad tendiente a uno todos los valores pertinentes son finitos para todos los perfiles. En ese evento
$$
 \sup_G\|I_n^G-\widehat B_n^G\|_{\mathcal C}
 \le 2\sup_G\|\widehat B_n^G-\mathcal L\|_{\mathcal C'}
       +\omega_{\mathcal L,\mathcal C'}(2/n).
$$
La mayoración es también válida como cota exterior. Para controlar la aproximación en el entorno original sin supremos no mensurables en $G$, se puede encerrar $I_n^G$ entre las dos interpolaciones extremas en ese evento y $\widehat B_n^G$ entre los dos campos extremos. El máximo de las cuatro discrepancias cruzadas es mensurable en la compleción y tiende a cero en probabilidad por el mismo argumento. Resulta $I_n^G\Rightarrow\mathcal L$ en $C(U)$ y la diferencia con el campo crudo tiende a cero en probabilidad uniforme local, preservando el alcance en perfiles. Para funciones de prueba acotadas continuas en la métrica localmente uniforme, la tensión de las interpolaciones y la continuidad uniforme cerca de compactos de $C(U)$ dan la misma convergencia de esperanzas exteriores e interiores de los campos crudos. Si se admiten valores infinitos se puede medir la distancia local tras aplicar $\arctan$, lo cual conserva la convergencia uniforme local hacia funciones continuas finitas.

## 8. Alcance y dependencias

* La estimación (1) requiere [01, (4)] y su control del costo individual. La reparación (2) usa la propiedad simultánea de duración para canónicas, los huecos y las cuentas de Poisson. La inducción para (4) requiere [02, (I)], (SP), (Dur) y la transferencia de medias con la versión geométrica de tres brazos. El signo inferior de los defectos emplea [02, (U)] con sus propios insumos. Para este dictamen tomé esos resultados en los alcances de [01] y [02] y sus revisiones. No certifiqué nuevamente [05, (N)] ni la estimación de tres brazos.
* Las transferencias de altura y campo usan el límite libre GUE [M, (3.1)] y, para el campo, la entrada libre de hipógrafos de [M, Teo. 14.7] y las propiedades del paisaje de [M, §14.2]. No contrasté las publicaciones externas. Los argumentos auxiliares de §§4, 6 y 7 son reconstrucciones de esta revisión, sujetas a una segunda lectura si se incorporan como lemas separados.
* Las potencias dejan el caso $\nu=7/2$ sin resolver. No se infiere una comparación en primera media para la semilla sin truncarla ni una afirmación para exponentes que varían con $T$ hasta uno.

