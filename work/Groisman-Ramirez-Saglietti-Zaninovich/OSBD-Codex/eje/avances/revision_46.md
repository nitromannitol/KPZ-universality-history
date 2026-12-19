# Revisión adversarial de [46] · Tubos, orden y cortes

**13 de diciembre de 2026. Dictamen favorable bajo las hipótesis de [45, §1](45_momentos_por_franjas.md).** Revisé [46](46_tubos_y_cortes.md) con SHA256 90781e3acf1ae525163f7e8fcc567c98840a5f2b6194dba0710afa261e6e3f71. Acepto (1), (2), (4) y el acoplamiento de una sola ley de [39, §2](39_pruebas_de_distancia.md). El segundo argumento de [46, §5] es esencial para los incrementos entre dos filas interiores. En §5 de este dictamen preciso el alcance de la última frase sobre selección aleatoria. En §6 presento por separado una mejora que permite quitar $d_{**}$ de (1) y (4).

Tomo como entradas [44, §§1–4 y (7)–(8)](44_base_de_la_induccion.md) y [45, (2)] en las alturas y pendientes de sus enunciados. A alturas $m_0\le j<m$ entran (B) de [39, §1] y [43, (11)–(12)](43_consistencia_de_centros.md). Con el **mismo piso** en las dos cartas, (B) puntual da [43, (2)] y de allí (3) en esas alturas. No se usa ninguna de las cuatro distancias a altura $m$, ni se toma esperanza del peso crudo en inviabilidad. Las entradas brownianas se reducen en §6 a los momentos en compactos fijos de [44, §4], sin requerir una estimación adicional de un máximo casi óptimo tomada de la bibliografía.

## 1. Orden, empates y extremos marcados

Trabajo en el suceso de probabilidad uno de finitud local y ausencia de marcas simultáneas. En un compacto físico escribo la cuenta de una fila como $N_j(t_j)-N_j(t_{j-1}-)$, con origen anterior al compacto. Esta fórmula cuenta una marca en $[t,t]$ si existe. Al tomar mínimo y máximo de dos vectores de cortes se permutan por separado las dos evaluaciones de cada punta, de modo que se conserva la suma de los pesos. La fila del mínimo contiene el intervalo que aporta la menor punta derecha. La del máximo contiene el que aporta la mayor punta izquierda. Así se conservan las dos visitas, incluso con tiempos iguales. No se requiere que toda cadena libre pueda completar las visitas.

Con puntas fijas, el conjunto de vectores viables es cerrado y los superniveles del peso son cerrados por la enumeración finita de marcas. Los óptimos forman un compacto estable por mínimo y máximo. Tomando un testigo por coordenada se obtienen el mayor y el menor. Para parejas ordenadas de puntas, el mínimo y el máximo de sendos óptimos vuelven a ser óptimos de los dos problemas porque recuperan sus fronteras y la suma de sus valores. En consecuencia las extremas del mismo tipo son monótonas. Esto permite encerrar **cada** óptimo de la pareja intermedia entre la mínima de la inferior y la máxima de la superior. La sustitución entre cortes fijos conserva las visitas de todas las otras filas y prueba la herencia de optimalidad por cualquier restricción. El mismo razonamiento vale para los incrementos brownianos, ahora sin exigir positividad. Estos argumentos son deterministas sobre la realización y no requieren unicidad. Se componen los crudos, según [44, (2)].

## 2. El corte de una pareja fijada antes de muestrear

Sea $l_1=\lfloor l/2\rfloor$, $l_2=l-l_1$, $w_l=2\lambda l^{2/3}$ y $s_l=\sqrt\lambda l^{1/3}$. Las dos duraciones son $V_i=l_i\lambda+\varepsilon_i w_l z$ con $(\varepsilon_1,\varepsilon_2)=(1,-1)$. En el rango factible $0\le V_i/(l_i\lambda)\le3$ y $|z|\le l^{1/3}/2$. Restar a la pieza $i$ la cantidad
$$
 l_i A_{l_1}(\lambda)+B_{l_1}(\lambda)(V_i-l_i\lambda)
$$
resta de la suma una constante independiente de $z$. Sea $F(z)$ esa suma centrada, dividida por $s_l$. Para la referencia se usan los dos coeficientes de la tangente $\mathcal T$ de [43, (1)].

Cuando $l>m_b$ se tiene $m_0\le l_i<m$ para $\ell$ grande. Desde la $\lambda$ ensayada queda un margen hasta el borde de $J_{l_i}$ de al menos $(\log(3/2)-1/20)\ell r_0$. La segunda pieza cambia de centro en a lo sumo $C_{\rm ind} e_{l_1}(1+|z|)$ en las unidades del padre por [43, (12)], pues $l_2/l_1\le2$. Esto incluye $l$ impar. Las cotas finales de momentos son independientes de $C_{\rm ind}$ una vez que $\ell$ es suficientemente grande para absorber $C_{\rm ind}e_{l_1}$.

La pérdida al pasar de la tangente a la forma libre en cada pieza es exactamente
$$
 \frac{\mathcal T_{l_i,\lambda}(V_i)-V_i-2\sqrt{l_iV_i}}{s_l}
     =\frac{4l/l_i}{(1+\sqrt{V_i/(l_i\lambda)})^2}z^2.          \tag{R1}
$$
Por [44, (7)–(8)] sobre las piezas, en $|z|\ge10^{-3}r_0 l^{1/3}$ basta una fracción de esta pérdida para obtener $F(z)\le-cz^2$ simultáneamente salvo fallo arbitrario. En efecto, el mínimo de $z^2$ allí es al menos $10^{-6}\ell^{1/30-1/500}$ y $\ell^{-1/200}l^{2/3}/(r_0^2l^{2/3})=\ell^{-3/1000}$. El error lineal del cambio de centro también se absorbe. Se conserva el crudo en esta exclusión.

En la parte restante, en un intervalo de longitud uno con referencia $z_0$ de esa parte, se tiene
$$
 \mu_i=V_i(z_0)/l_i,\qquad
 |\mu_i-\lambda|/\ell\le 2(\lambda/\ell)(l/l_i)10^{-3}r_0<r_0/20 .
$$
Toda la comparación de cartas se hace dentro de $J_{l_i}$. Tras trasladar las puntas centrales, los argumentos de cada pieza en su propia carta cambian en $O(1)$ pues $w_l(\lambda)/w_{l_i}(\mu_i)=O(1)$. El origen de la segunda es el corte en $z_0$, determinista. La tangente nueva pierde $O(1)$ frente a la forma. El cambio de correctores de [43, (1)] vale
$$
 l_i[U_{l_i}(\mu_i)-U_{l_i}(\lambda)-V_{l_i}(\lambda)(\mu_i-\lambda)]
 +(V_{l_i}(\mu_i)-V_{l_i}(\lambda))(V_i-l_i\mu_i),
$$
de módulo $\le C s_l e_{l_i}(1+|z|)^2$ por [43, (3)]. Aplicando [45, (2)] en ese compacto y (R1) se obtiene $F(z)\le-c z^2+C+Y$ con $\|Y\|_p\le C_p$ en cada intervalo. Para esta cota alta se admite el piso en las piezas. En $z=0$ se exige viabilidad de las dos piezas para la cota baja usando [45, (2)]. El fallo tiene probabilidad $O_A(\ell^{-A})$ por [44, §2].

Para $r$ grande, fuera de $F(0)<-cr^2/2$, ganar con $|z|>r$ requiere en algún intervalo del anillo $j\le|z|<j+1$ que $Y\ge c'j^2$ ajustando constantes. La suma de probabilidades es a lo sumo
$$
 C_p\left(r^{-2p}+\sum_{j\ge\lfloor r\rfloor}j^{-2p}\right)
       +O_A(\ell^{-A}) .
$$
Basta $2p>q+1$ y $A>\nu q/3$, porque más allá de $l^{1/3}/2$ el desvío es imposible. Ni los ensayos de anillos ni los de intervalos requieren independencia.

Para $d_*\le l\le m_b$ el acoplamiento [44, (4)] en las dos piezas cuesta en conjunto $O(l^{2/3}\ell^{-19/100})=O(\ell^{-47/300})$ en unidades de $s_l$, simultáneamente en los cortes. La prueba usa a lo sumo $C\ell^{21/20}$ pasos por fila y carece de restricción inferior de altura. Las visitas se pagan sólo para la cota baja en el corte recto. Allí [25, (1)–(3)](25_centro_y_curvatura.md) da la pérdida indicada en [46] pues $W_{l_i}=O(1)$, $l_i v_*=O(l_i/\ell)$ y abrir una punta cuesta a lo sumo una marca al libre. El alto en el extremo $|z|>c_1 l^{1/3}$ usa [08, (1)](08_geometria_minima.md) con $l_i\ge d_*/3$, de modo que $l^{2/3}\ge\ell^{1/300}$ domina los polilogaritmos. En el resto se aplica el cambio de carta browniano de (R1) en duraciones comparables. La referencia admite el escalamiento de [28, (1)](28_suavizado_browniano.md) con cualquier duración central positiva. El argumento de §6 también demuestra directamente (2) para ambos modelos en estos tamaños y para el browniano en toda altura.

## 3. Del corte central a todos los cortes

Para $l\ge d_*$ interno de nivel $k$, $l$ difiere de $2^{-k}d$ en menos de uno. Las dos mallas tienen a lo sumo $C_{C_0}r\,2^{2k/3}$ puntos cada una. El umbral local se fija con una constante absoluta porque toda pendiente ensayada es comparable con $\mu$. La unión cuesta a lo sumo
$$
 C_{p,C_0}r^{2-p}\sum_{k\ge0}2^{(7/3-p\beta)k}
$$
más los fallos de viabilidad. Basta $p\beta>7/3$ y $p\ge q+2$. Los ensayos están en una ventana física polinómica tras trasladar el origen y se pide la viabilidad simultánea de [44, §2]. Sólo se unen eventos de parejas deterministas.

Si el error de bisección en un ancestro de largo $L$ es $E$, al pasar a uno de sus hijos la pendiente cambia en a lo sumo $3|E|/L$. Sumando hasta el nivel $k$ resulta $C\mu r 2^{\beta k}l^{-1/3}$. Con los exponentes elegidos,
$$
 r2^{\beta k}l^{-1/3}/r_0
 \le C\ell^{\,1/10000+1/100000-1/600+1/1000}=o(1).              \tag{R2}
$$
El redondeo del nodo agrega a lo sumo $2\mu l^{-1/3}$ a su pendiente. En $l\ge m_0$ el margen entre $r_0/100$ y $r_0/20$ y la inclusión $J_d\subset J_l$ bastan. En $l<m_0$ queda margen constante dentro de $[\ell/3,3\ell]$. Las parejas obtenidas redondeando **ambas puntas abajo** y **ambas arriba** son, pues, de las ensayadas. Las dos rectas redondeadas están a distancia a lo sumo un paso de la real. Por §1 queda encerrado el corte verdadero sin aplicar una probabilidad a sus puntas aleatorias. El desvío total de posición de los ancestros es $\le Crw\sum_{j\ge0}2^{-j(2/3-\beta)}$. Este $C$ es independiente de $C_0$, que se fija mayor que el coeficiente de la suma antes de la unión.

En coordenada de fila dividida por $d$ la corrección al interpolar un nivel se anula en los bordes de cada nodo. En unidades $w$, su norma es $\le Cr\,2^{-k(2/3-\beta)}$ y su constante de Lipschitz es $\le Cr\,2^{k(1/3+\beta)}$, incluso si algunos nodos ya estaban detenidos. Sumar los mínimos entre el doble de la norma y la constante de Lipschitz por la distancia $s$ da $Cr s^{2/3-\beta}$. La última pendiente física heredada es $O(\mu)$. En cada hoja la monotonía del tiempo por sí sola permite reemplazar los cortes internos por la interpolación con costo $Cd_*/d^{2/3}$. Para comparar con la tolerancia de (1) se tiene
$$
 \frac{d_*/d^{2/3}}{(d_{**}/d)^{2/3-\beta}}
   =\frac{d_*}{d_{**}^{2/3}}\left(\frac{d_{**}}d\right)^\beta
   \le C\ell^{-1/600}.
$$
Como $\beta<\zeta$ y $(|i-j|+d_{**})/d\le2$, resulta (1).

## 4. Uniformidad en la ventana y variables medibles

Para una ventana determinista $I$ en las unidades de $\lambda$, toda pendiente de sus parejas es $\lambda(1+2(y-x)d^{-1/3})$. Su diferencia relativa con $\lambda$ cuesta $O(R_ed^{-1/3})=o(r_0)$. El mismo cálculo sirve al ampliar ambos extremos por una constante. La primera malla de [46, §5] paga en el nivel $s$ un factor $R^{2-p\chi}s^{-4/3+p\chi/2}$ para el momento de orden $p$. Es sumable para $p>8/(3\chi)$. En una punta de la trayectoria el redondeo cuesta un paso. En dos cortes interiores las dos extremas podrían estar muy alejadas en uno de ellos. Restar sus valores no daría el módulo.

La segunda malla sí resuelve este problema. Tómese $\beta<\min(\chi,10^{-5}/\nu)$ y $\gamma=rR^{\chi'}$ con $\chi'$ de [46, §5]. Se puede centrar toda malla en la recta de la pareja formada por el extremo izquierdo de $I$ repetido. El radio adicional $R w_d(\lambda)$ cubre las interpolaciones de todas las parejas. Hay $\le C_{C_0}(\gamma+R)2^{2k/3}$ puntos por malla y la unión queda acotada por
$$
 C_{p,C_0}r^{2-p}R^{2-p\chi'}\sum_{k\ge0}2^{(7/3-p\beta)k}.
$$
Se usa $\gamma+R\le2rR$, $p\chi'>2$ y $\gamma\le\ell^{1/20000+1/100000}\le\ell^{1/10000}$. En (R2) entra $\gamma$, pues el radio extra cubre **rectas** y no se suma a los errores heredados por cada trayectoria. Así se obtiene (4) para todos los óptimos de la ventana en una misma realización.

Para evitar cualquier cuestión de medibilidad de un supremo sobre puntas y óptimos variables se pueden usar sólo los ensayos finitos a $r$ diádico. Tómese como variable una constante por el primer $r$ exitoso hasta el tope correspondiente. Si ninguno sirve, basta $Cd$ por monotonía, ya que el desvío relativo es $O(d^{1/3})$ y la potencia de la distancia para dos cortes distintos es $\ge d^{-2/3}$. Para cada $r$ que se ensaya, la probabilidad de no haber tenido éxito hasta allí está acotada por la del fallo en ese $r$. En (4) el último diádico es al menos $\ell^{1/20000}/2$. Para un momento de orden $b$ basta tomar el exponente de fallo $q>\max(b,20000\nu b)$ y sumar geométricamente. El evento de inviabilidad de los extremos originales se puede añadir por separado. No se requiere que las mallas estén anidadas ni que los eventos sean monótonos.

## 5. Dos tubos, dos copias y selección posterior

En cada rectángulo bastan la mínima de la pareja de esquinas inferiores y la máxima de la pareja superior. En unidades $w_d(\lambda)$ el paso físico de cada recta es $\frac12d^{-2/3}+(y-x)/d=O(d^{-2/3})$ porque $|y-x|\le R_e=o(d^{1/3})$. La cota $O(d^{-1/3})$ de [46] es válida y más holgada. En la fila $j$ se toma la envolvente de las rectas del rectángulo en los **dos** cortes $j-1,j$, ampliada por $\sqrt D/4$ a ambos lados. En un mismo corte, las dos envolventes están distanciadas al menos $\sqrt D$ por interpolación de los huecos de entrada y de salida. Después de incluir el paso y ambas ampliaciones queda un hueco $\ge\sqrt D/2-O(d^{-2/3})>0$ para $D$ grande. Con ello quedan separados también los intervalos horizontales recorridos dentro de la fila.

Por (1), Markov a orden $2p$ y el orden de §1, la probabilidad de que algún óptimo de un rectángulo salga del tubo cuesta $\le C_pD^{-p}$ más la excepción de viabilidad. Se impone viabilidad simultánea en cada realización por [44, §2], con costo absorbible ya que $D\le R_e^2$. Para cada copia se conservan los relojes o el ruido de incrementos de su tubo determinista y se muestrea independientemente su complemento. Los dos conjuntos de datos conservados son independientes por disjunción fila por fila. En el caso browniano se integra el ruido desde cero y se agrega la deriva una sola vez. Se exige contención tanto en el ambiente inicial como en la copia correspondiente. Un óptimo del primero da una cota inferior para el segundo y el de la copia da la recíproca. La igualdad de las restricciones crudas es simultánea y sobrevive al piso y a un centro determinista común. Para $D$ acotado basta acotar el fallo por uno. En consecuencia se obtiene $C_p(1+D)^{-p}$, suficiente para $U(R,D)$ de [39, §2]. Una cantidad finita de grupos con ambos huecos se trata por unión. El acoplamiento no identifica los rectángulos cruzados de [39, (3)].

**Precisión sobre la última frase de [46].** Con una familia aleatoria independiente del ambiente se puede condicionar en la familia. Una cubierta determinista con evento simultáneo también permite leer después una **igualdad de valores** para una selección adaptada a los relojes, pagando la unión que corresponda. Por sí sola esa cubierta no da copias con ley independiente condicional a la selección. Por ejemplo, sean $X_1,X_2$ las cuentas en dos ventanas disjuntas de media uno y elíjase la primera cuando $X_1>0$, la segunda en otro caso. La cuenta elegida vale cero con probabilidad $e^{-2}$, frente a $e^{-1}$ en cada ventana fija, aunque las cuentas pudieran conservarse exactamente en copias de ambas ventanas. Para aplicar una estimación de leyes con datos condicionados hay que verificar la ley bajo ese condicionamiento. Esta salvedad no afecta el enunciado determinista de [39, §2].

## 6. Refuerzo opcional para revisión independiente

Con las entradas ya usadas se puede reemplazar $|i-j|+d_{**}$ por $|i-j|$ tanto en (1) como en (4). La prueba requiere dos modificaciones. Se extiende (2) hasta $l=2$ y se detiene cada rama según el umbral de desvío. Este refuerzo no interviene en el dictamen anterior.

### 6.1. Bisección en todos los tamaños pequeños

Para la referencia, sea $V=\lambda l$ y $x=V_1/V$, $\alpha=l_1/l$. La deriva uno se cancela al comparar cortes. Denotemos por $H(x)$ la suma sin deriva de dos pesos brownianos desde una punta fija, uno invertido, a duraciones $Vx$ y $V(1-x)$. Se tiene $x-\alpha=2zl^{-1/3}$. Afirmo que
$$
 \Pr\{\exists x,\ |z|>r,\ H(x)\ge H(\alpha)-s_l\}\le C_q r^{-q}.
                                                                    \tag{R3}
$$
El argumento coincide en parte con [revisión de 44, §7.1](revision_44.md), pero bastan momentos de todo orden en un compacto fijo. En $1/100\le x\le99/100$ ambas duraciones son comparables con $V$. En cada intervalo unitario de $z$ se aplica [44, §4] a la carta de un punto determinista del intervalo, usando (R1) para la tangente original. Al quitar la deriva se sustrae también de las tangentes. Las normas locales de las diferencias con las formas $2\sqrt{l_i V_i}$ en unidades $s_l$ tienen momentos uniformes de todo orden. Por escalamiento de [28, (1)] la ley normalizada sólo depende del número de filas. La cota local de [44, §4] rige por ello para todos los números de filas suficientemente grandes, y los acotados se pueden tratar directamente por $|z|\le l^{1/3}/2$. La suma de §2 con una unidad más de tolerancia prueba (R3) en este rango.

Para $x\le\delta=1/100$, usemos para cada peso sin deriva $B_h(t)$ desde una punta fija la desigualdad
$$
 \Pr\{\sup_{0\le t\le T}B_h(t)\ge u\}\le 2\Pr\{B_h(T)\ge u\}
 \qquad (u>0).
$$
Al primer alcance de $u$ se prolonga la última fila. Condicionalmente a ese tiempo de parada y su pasado, el incremento que falta hasta $T$ es no negativo con probabilidad al menos $1/2$. El proceso de pesos es continuo y adaptado a las $h$ filas, también en la lectura invertida desde un extremo determinista. Para los dos máximos con horizontes $\delta V$ y $V$ la suma de sus formas terminales es
$$
 2\sqrt{lV}\big(\sqrt{\alpha\delta}+\sqrt{1-\alpha}\big)
      \le (1-c)2\sqrt{lV},\qquad 1/3\le\alpha\le2/3 .
$$
Comparando con $H(\alpha)$, de forma $2\sqrt{lV}$, hace falta pagar una desviación de orden $l^{2/3}$ en unidades $s_l$. Por los momentos puntuales terminales, de escalas $\le C s_l$, el costo es $\le C_p l^{-2p/3}$. El otro extremo se obtiene intercambiando los grupos de filas. Esto da (R3) puesto que $r\le l^{1/3}/2$ en todo evento no vacío.

Para $2\le l\le m_b$, $\lambda\in[\ell/3,3\ell]$, usemos [44, §3] en todo $[a,a+V]$ para los libres con las mismas filas acopladas. En el corte recto se puede usar la cota elemental de [revisión de 44, §6, (R2)]. En cada mitad de $h$ filas y duración $h\lambda$, se interpolan los cortes óptimos libres con los cortes rectos en proporción $L/\lambda$, con $L=C_A\log\ell$. Cada duración nueva es al menos $L$ y cada corte se mueve a lo sumo $hL$. Por las cotas de vacío y Chernoff en una malla entera, todo intervalo de longitud $L$ contiene una marca de la fila y todo intervalo de longitud $\le hL$ contiene $O(hL)$ marcas, salvo fallo arbitrario. Resulta una pérdida $O_A(h^2\log\ell)$. En los cortes competidores basta dominar las visitas por los libres. El error conjunto al cotejar con el browniano cuesta en unidades $s_l$
$$
 O_A\big(\ell^{-47/300}+\ell^{-5/12}\log\ell\big)=o(1).
$$
Fuera de la excepción de potencia arbitraria, todo óptimo de visitas satisface $H(x)\ge H(\alpha)-s_l$. Así (R3) controla la probabilidad de que alguno tenga $|z|>r$. Esta comparación se hizo por pareja determinista. De aquí se obtiene (2) hasta $l=2$, sin usar [08] ni [25] en ese paso.

### 6.2. Parada en función de la pendiente

En la prueba de (1) tómese $\gamma=r$, $0<3\beta<\zeta$. En la de (4) tómese $\gamma=rR^{\chi'}$, $3\chi'<\chi$ y $3\beta<\chi$. Se mantienen $0<\beta<10^{-5}/\nu$, $\chi'<1/10$ y los topes de $r$ anteriores. Para cada $r$ el árbol y todas las mallas son deterministas. Deténgase un nodo de nivel $k$ tan pronto como
$$
                    l<C_3 \gamma^3 2^{3\beta k},                     \tag{R4}
$$
con $C_3$ absoluto suficientemente grande. Se conservan los ensayos y los umbrales de §§3–4 en los nodos activos. Sus uniones cuestan lo mismo o menos que las series infinitas ya sumadas, usando ahora (2) para todos los tamaños.

En un nodo activo con $l\ge m_0$ la pendiente sigue en el rango ensayado por (R2). Si $l<m_0$, la variación acumulada hasta allí, incluido el redondeo, es a lo sumo $C\mu \gamma 2^{\beta k}l^{-1/3}\le C\mu C_3^{-1/3}$. Basta elegir $C_3$ para que sea menor que $\mu/10$, pues la pendiente original pertenece a $[(1/2-o(1))\ell,(2+o(1))\ell]$. Así se conserva el margen dentro de $[\ell/3,3\ell]$. La pendiente física de una hoja es $O(\mu)$ por el control del último padre activo. El costo de reemplazar un corte interno por su interpolación, en unidades $w$, es ahora
$$
 C l d^{-2/3}\le C' \gamma^3 2^{3\beta k}d^{-2/3}
                  \le C'' \gamma^3 d^{-2/3+3\beta},
$$
dado que $2^k\le 2d$. Para dos cortes distintos la distancia $s=|i-j|/d$ es al menos $1/d$. Este costo se absorbe en $C r^3 s^{2/3-\zeta}$ para (1) y en $C r^3 R^\chi s^{2/3-\chi}$ para (4). El módulo de las interpolaciones ya cuesta $C\gamma s^{2/3-\beta}$ y en $i=j$ el lado izquierdo es cero. Para los momentos se toma el cubo del primer $r$ diádico exitoso, con la misma cota $Cd$ si todos fallan. La suma de §4 sólo requiere además $q>3b$ para obtener el momento de orden $b$. Así se prueba la versión sin escala mínima.

A modo de consecuencia, para un tramo de $h=j-i\ge1$ filas con extremos de la trayectoria total en $I$, la versión reforzada da simultáneamente
$$
 \frac{|t_j-t_i-h\lambda|}{w_h(\lambda)}
   \le R(h/d)^{1/3}+Z'R^\chi(d/h)^\chi.
$$
El primer término proviene de la pendiente de la recta efectiva. Con $R$ fijo y $\chi<1/12$ el lado derecho, multiplicado por $(h/d)^{1/3}$, tiene norma de todo orden fijo $O_R((h/d)^{1/4})$. Esta aplicación se refiere a óptimos en una franja homogénea. Para un producto en que se cambian algunas piezas de ley hace falta justificar de nuevo la localización del producto o trabajar dentro de las franjas homogéneas entre puntas ya localizadas.
