# Revisión adversarial de las sumas canónicas

**13 de diciembre de 2026.** Versión de [13](13_sumas_canonicas.md) con SHA256 `81753921f5f90df3c3f7119d90bb7d5a7714ec7d2a03598b02319635a3f201cb`. Tomé [12, §1, (1)–(3)](12_reinsercion.md) como hipótesis en el alcance allí declarado. Los prefijos y las cajas deterministas requeridos por esa hipótesis se verifican abajo.

**Dictamen favorable bajo esa entrada.** No encontré circularidad ni pérdida de potencia en (1)–(3) de [13] o en la primera aplicación. El paso más delicado es conservar el carácter determinista del recorte de cada derivada y de los datos para los grupos de filas. En §5 doy una comparación directa de las medias con dos topes que permite mantener fijo el horizonte de [12] sin introducir una nueva caja auxiliar. La revisión certifica una estimación para la suma de puntajes. Quedan separados el paso al defecto físico, el rango de una ley puntual y la uniformidad del campo.

## 1. Hipótesis y cuantificadores

Se usan las filas independientes de Poisson de tasa uno de [08, §1](08_geometria_minima.md) en una ventana polinómica, con ambos límites laterales de los tiempos y canónica inferior de último cruce. La pendiente $\lambda$ es la duración dividida por el número de filas. El compacto de $\lambda/\ell$ puede agrandarse por constantes fijas. Las constantes de regularidad y los polilogaritmos $K$ se eligen para cada potencia de excepción solicitada.

En (1) interpreto que en cada tira se aplica **una misma regla trasladada** con los mismos $r,g,L$ y los mismos parámetros auxiliares. Las reglas satisfacen las condiciones de definición y medibilidad de [12, §1] además de (G). Los supremos medibles incluyen los módulos de sumas con centro determinista fijo en las celdas de la prueba. Basta trabajar en la compleción de la ley de cada banda. Una familia de cardinal polinómico puede incluir tamaños distintos, con exponentes, cotas y constantes uniformes. Se obtiene un suceso común para toda la familia. En ese suceso se permite seleccionar una de las reglas mirando la realización. La prueba no autoriza alternar arbitrariamente entre ellas dentro de la suma.

Denoto por $A_0$ la potencia del error determinista en **[12, (3)]**, que fija la elección inicial de $U_\infty$, y por $A$ una potencia de excepción de la conclusión de [13]. Si $n,r\le\ell^P$ y $g\ge\ell^{-Q}$, entonces $B(n)\ge L\ge g$ y
$$
 \frac{n\ell^{-A_0}}{B(n)}\le\ell^{P+Q-A_0}.
$$
La elección de [13, §1] cubre esta cantidad y los factores polilogarítmicos. El error determinista se paga en las comparaciones de centros. Para el suceso simultáneo se usan las estimaciones con fallo arbitrario de [08], de la transferencia y de la inducción. Aumentar $A$ o disminuir la pérdida final no obliga a cambiar el centro.

Para aplicar [12, (1)–(2)] en una caja determinista se usa la banda de $9r$ del bloque. Si esa restricción tuviera duración nula, [12] asigna cero. [08, (2)] con déficit cero descarta simultáneamente esa posibilidad con excepción de potencia arbitraria, pues $r\ge\ell^\gamma$. Cualquier diferencia de convenio en ese suceso se paga por el tope polinómico. En los extremos de tiras donde sólo caben las $3r$ filas de lectura se utiliza la regla local de [13]. La inducción no aplica allí [12] directamente.

## 2. Taylor y los retardos de (2)

Sea $\mathcal H(n_0)$ la cota simultánea con $C\ell^\eta B(l)$ para cada tira de $l\le n_0$ bloques contenida con su lectura en cualquier caja admisible. Se supone ya disponible con toda potencia de excepción ajustando $C$. Se toma una caja determinista de $M$ filas y una tira de $\ell^d\le n\le n_0$ con márgenes $c_0M$. Para cada bloque, aun después de ampliarlo en $4r$ filas por lado, quedan márgenes $\ge c_0 M/2$ por $M\ge nr$. Así [12, (1)] se aplica al $X_i=Z_i-z_r(\lambda)$ de [13]. Además $|z_r|\le L$ por su definición como esperanza de un puntaje acotado. Se obtiene
$$
 |X_i|\le2L,\qquad
 \mathbb E|X_i|\le C_\alpha\ell^\alpha g,\qquad
 \mathbb E X_i^2\le 2C_\alpha\ell^\alpha Lg .
$$

Con $P_j=0$ para $j\le0$, $P_j=\sum_{i=1}^j X_i$ para $j>0$, y $a=\ell^{2\eta/3}B(n)$, se tiene $0\le\Phi''(x)=a^2(a^2+x^2)^{-3/2}\le1/a$. La suma de Taylor mayora $\mathbb E|P_n|$ por el lado derecho de [13, §2]. Si $k_*$ es la mayor potencia de dos menor que $n$, entonces $2k_*\ge n$ y el último término al telescopar la derivada es $\Phi'(P_{i-2k_*})=0$. Para $n=1$ no hay términos. En cada diferencia $T_{i,k}$, el incremento de $P$ es una tira de largo a lo sumo $k$, incluso si comienza antes del índice uno. Por $\mathcal H(n_0)$ vale $|T_{i,k}|\le D_k$ con
$$
 D_k=\min\big(2,\ C\ell^\eta B(k)/a\big).
$$
Se usa siempre el test $Y_{i,k}=[T_{i,k}]_{-D_k}^{D_k}/D_k$. El error agregado en los productos al pasar de $T_{i,k}$ a $D_kY_{i,k}$ es a lo sumo
$$
 C n(1+\log n)L\,\Pr(\mathcal H(n_0)^c).
$$
La potencia de excepción anterior puede hacer este error menor que cualquier potencia prefijada. El test no contiene el indicador de $\mathcal H(n_0)$, que podría depender de todo el futuro.

**Última fila que se lee.** Si el primer bloque empieza después de $p$ filas, la banda de $9r$ para $i$ empieza después de $f=p+(i-5)r$ filas. Si $i-k\ge1$, el último bloque de $P_{i-k}$, tras ampliar la lectura, termina en $p+(i-k+1)r$. Quedan exactamente $(k-6)r$ filas hasta $f$. Para $i-k<1$ el test es cero. Con $k\ge\ell^\delta$ y $0<c_1<\min(1/4,c_0/8)$ se tiene, para $\ell$ grande,
$$
 r\ell^{\delta/2}\le m=\lfloor c_1kr\rfloor
 \le \min\{f/2,(k-6)r\}.
$$
Se usaron $kr\le M$ y $f\ge c_0M/2$. El test normalizado es legible en la canónica y los relojes hasta $f-m$, pues incluso los cortes necesarios se determinan por las marcas de la ampliación. No necesita reconstruir el óptimo de la raíz desde esos relojes solos. [12, (2)] permite justamente la lectura del prefijo canónico. La pendiente y el centro están fijos en esta esperanza.

Resulta $|\mathbb E X_i D_kY_{i,k}|\le C_\alpha\ell^\alpha g D_k k^{-1/3}$ para esos $k$. Para $k<\ell^\delta$ basta la primera media y $1\le\ell^{\delta/3}k^{-1/3}$. El control es del **módulo de la esperanza**. Al sumar, las tres potencias diádicas son $\tau-1/3<0$, $1/6$ y $1/3$. Se obtiene
$$
 \begin{aligned}
 ng\sum_k k^{-1/3} B(k)
 &\le C_\tau\big(ngL+n^{2/3}g\sqrt{ngL}+n^{4/3}g^2\big)
 \le C'_\tau B(n)^2,\\
 \mathbb E|P_n|
 &\le C\left(\ell^{2\eta/3}+\ell^{\eta/3+\alpha+\delta/3}
                 +\ell^{\alpha-2\eta/3}\right)B(n)
        +O_A(\ell^{-A}).
 \end{aligned}
$$
Para $\alpha,\delta<\eta/20$ los tres exponentes son menores que $3\eta/4$. Esto da (2) en la misma altura **ya controlada**. En particular no se usó una estimación sobre tiras más largas para pagar el recorte.

## 3. Celdas y recortes en (3)

El soporte de la suma está en una franja de $(n+2)r$ filas, con márgenes $\ge c_0M-r\ge c_0M/2$. El puntaje no negativo para [34, §3, (TRm)](../notas/OSBD_tres_cuartos.md) es el valor absoluto de la suma entera con el **mismo** centro $z_r(\lambda_0)$ en toda la recursión. Está acotado por $2nL$. Se conserva al coincidir las canónicas entre dos encuentros que encierren la lectura y al quitar una franja extrema dejando dentro la lectura. Esto utiliza las condiciones de herencia incluso en la convención local por marcas faltantes. En particular no se transfiere por separado el módulo de cada sumando.

Para comprobar el alcance de (TRm) usé la versión de [08, §5, prueba de (6)] con [07, (B3)](07_tres_brazos.md). Con $d_0=\lceil\Lambda\rceil$, se pueden recortar hasta $d_0$ bandas de $h_0=\lfloor c_0M/(8d_0)\rfloor$ filas en cualquiera de los bordes, conservando márgenes de proporción fija. Tanto $M$ como $h_0$ crecen al menos como potencias, por $M\ge\ell^{d+\gamma}$. En caso de encuentro en ambos bordes se hereda el puntaje desde un vértice, incluida la esquina mixta por orden de las canónicas. En fallo de un lado se amplía el evento de tres brazos a una pieza de ese lado con una ventana determinista de salida, olvidando la elección del extremo opuesto. El supremo residual con la celda opuesta entera y el evento ampliado usan filas disjuntas. Se descarta la condición de localización antes de usar independencia.

En efecto, para piezas de ancho $\rho w_{h_0}$, con $\rho=\Lambda^{-B}$, el número de piezas de un extremo es $\le K/\rho$. La salida se cubre con $\le K$ celdas por [08, (2)], con error de duración acumulado $\le K w_M$ por la cuenta de [02, §2](02_induccion_cajas.md). Las constantes de comparabilidad de la pendiente pueden absorberse en los anchos. Así la recurrencia de primeras medias lleva factor $K\rho^{1/8}$ en el fallo por [07, (B3)], con potencia de $K$ independiente de $B$. Se elige $B$ para que ese factor sea a lo sumo $\Lambda^{-2}$. Se absorben el resto terminal $\Lambda^{-2d_0} 2nL$ y los fallos de duración. En el término de vértices se admite una pérdida polilogarítmica que depende de $B$.

En cada vértice de cada recorte se aplica (2) a la pendiente verdadera $\lambda'$ de una caja determinista. La diferencia $|\lambda'-\lambda_0|/\ell$ es $\le K M^{-1/3}$. Por [12, (3)],
$$
 n|z_r(\lambda')-z_r(\lambda_0)|
 \le C_\alpha K\ell^\alpha ng(r/M)^{1/3}+C_{A_0}n\ell^{-A_0}
 \le C_\alpha' K\ell^\alpha B(n)
$$
por $M\ge nr$. Se obtiene (3) absorbiendo los logaritmos en la diferencia $4\eta/5-3\eta/4=\eta/20$, con $\alpha<\eta/10$. La pendiente de un recorte no se usó en el propio funcional al transferirlo.

## 4. Inducción, selección de cajas y familias

Tomar $\eta,\tau,d$ como en [13, §3], manteniendo $\tau<1/10$. La base hasta $\lfloor\ell^{3d}\rfloor$ es determinista porque $2nL\le2\ell^{3d}B(n)$ y $3d<\eta$. Desde $\mathcal H(n_0)$ se dispone de (2) y (3) para $\ell^d\le l\le n_0$. Si $n_0<n\le\ell^d n_0$ y $b=\lceil 2\ell^d\rceil$, los grupos equilibrados satisfacen
$$
 \lfloor n/b\rfloor\gtrsim\ell^{2d},\qquad
 \lceil n/b\rceil\le\lceil n_0/2\rceil,\qquad
 B(n_j)\le C b^{-\tau}B(n).
$$
Por tanto para $\ell$ grande todos los $n_j$ están en el rango ya probado. Los grupos extremos incluso en una tira pegada al margen permitido se tratan en la caja madre con $\mathcal H(n_0)$. El precio $C\ell^\eta b^{-\tau}B(n)$ es despreciable para cada par $d,\tau>0$ fijo. El término $n^\tau L$ es útil precisamente aquí y al obtener un tope individual menor que el umbral de concentración.

Para un grupo interior la caja de tres grupos tiene $M_j=(n_{j-1}+n_j+n_{j+1})r\asymp nr/b$ filas. Ambos márgenes del grupo central superan $M_j/4$ para $\ell$ grande. La restricción de la canónica madre entre los cortes exteriores es canónica en esa caja y conserva la lectura. Se fija por anticipado cada posibilidad de filas, regla, $u$ entero y pendiente redondeada $\lambda_0$. Para la elección que corresponde a la madre se usa [08, (2)] con déficit cero. La distancia en filas desde la entrada de la tira hasta la entrada de la caja es cero o al menos un grupo entero. En el segundo caso el error de tiempo respecto de la recta predicha desde $u$ es $\le K w_{nr}$, incluyendo los redondeos. En el primero basta el error de una unidad. Para la duración de la caja se usa la altura real $M_j$, lo que da error $\le K w_{M_j}$. La malla de paso $\ell^{-P-3}$ aporta a cualquier tiempo lineal un error $\le\ell^{-3}$.

La entrada se cubre por $\le K(w_{nr}/w_{M_j})\le K' b^{2/3}$ celdas, y por cada entrada hay $\le K$ celdas de salida. Esto evita multiplicar dos veces por $b^{2/3}$. Para el cambio de centro entre $\lambda$ y $\lambda_0$ se tiene, para $l=n_j$ o $n$,
$$
 \frac{l|z_r(\lambda)-z_r(\lambda_0)|}{B(l)}
 \le C_\alpha\ell^\alpha (lr)^{1/3}\ell^{-P-4}
        + C_{A_0}\ell^{P+Q-A_0}=o(1)
$$
con $\alpha$ pequeño. Se usa $B(l)\ge l^{2/3}g$, $lr\le\ell^P$. Esto paga el cambio tanto en el tope del grupo como en el ensamblado de la suma. Ningún valor de una pendiente elegida por la trayectoria entra en las variables independientes.

Para cada dato **fijo** se forma $W_j$ como máximo de los supremos de (3) con centro redondeado, recortado determinísticamente a $C_2\ell^\eta B(n_j)$. En el evento anterior y de duración, el supremo sin recortar domina la suma en módulo en los verdaderos cortes. El tope también la domina por $\mathcal H(n_0)$ en la madre y el cambio de centro recién acotado. Para esta comparación se toma $C_2$ mayor que la constante de la banda inductiva anterior más una holgura fija. Para aplicar concentración se consideran los $W_j$ sin indicadores de ese evento y sin condicionar en los redondeos efectivos. Las ternas de grupos en cada clase módulo tres son disjuntas, incluso para índices a distancia exactamente tres. Con relojes de filas independientes se obtiene independencia en cada clase.

Sea $T=\ell^\eta B(n)$. Por (3) y por el tope,
$$
 \sum_j\mathbb E W_j\le C K\ell^{4\eta/5} b^{5/3} B(n)=o(T),
 \qquad
 W_j\le R=C_3 b^{-\tau}T .
$$
En la primera relación basta $5d/3<\eta/5$. Para cada clase $\mathcal C$, la convexidad en $[0,R]$ da
$$
 \Pr\left(\sum_{j\in\mathcal C} W_j>T/6\right)
 \le\exp\left(\frac{-T/6+(e-1)\sum_{j\in\mathcal C}\mathbb EW_j}{R}\right)
 \le\exp(-c b^\tau).
$$
Por unión se paga $T/2$ para los interiores, dejando holgura para los grupos extremos y el redondeo. La unión sobre los datos es polinómica, pues comprenden las posiciones y largos en filas, las reglas y dos números de malla. Los pares de celdas ya están incluidos en cada máximo. No se enumeran secuencias de cruces ni todos los extremos reales. Así se obtiene un evento medible suficiente para todas las cajas continuas y sus límites laterales.

Las probabilidades de fallo en las llamadas a la banda anterior se pueden pedir con exponente mayor que el necesario para la media y para la conclusión. La cadena de dependencias es finita. Para $n_0$ grande, el redondeo $\lfloor\ell^d n_0\rfloor$ aumenta la altura por un factor al menos $\ell^{d/2}$. Hay a lo sumo $O(1+P/d)$ pasos, con ampliaciones fijas de compactos y ventanas. En cada paso (3) sólo se usa para grupos de la altura anterior, incluso si la **caja madre** en que se evalúa $\mathcal H(n_0)$ es muy alta. La hipótesis inductiva limita la longitud de la tira y admite todas las alturas de caja de la ventana. Esto cierra la inducción. El factor $n^\tau\le\ell^{P\tau}$ se absorbe junto con $\ell^\eta$ en la pérdida de (1).

## 5. Primera aplicación y comparación de topes con horizonte fijo

Sea $r=\lceil\ell^{3/2}\rceil$ y sea $F_i$ de [10, (7)](10_cortes_canonicos.md). Remito a [revisión de 10, §§4–6](revision_10.md) para los dos cortes leídos en las marcas siguientes, la herencia, los convenios de fallo y la media (G) de [10, (11)]. La lectura necesita $r$ filas extra por lado. Los márgenes $4r$ de [10] sirven para alojar la banda de $9r$ en su estimación de media. Cuando sólo caben las $3r$ filas se usa la misma fórmula local. Se mantienen el tope individual $K_*$ y los demás parámetros al variar únicamente el recorte exterior de (7). Para $0<\alpha<\eta_1$ se define $F_i^\alpha=[F_i]_{-\ell^\alpha q_r}^{\ell^\alpha q_r}$. Conserva (G) por dominación.

**Una precisión sobre el horizonte.** Si se sigue el argumento de caja auxiliar de [13, §4], su altura debe estar cubierta por el $U_\infty$ fijado inicialmente para [12]. Ya basta una caja de altura $\lceil\ell^2\rceil$ con $m$ una fracción pequeña de esa altura. El error por bloque de [12, (2)] es entonces $\le C_\beta\ell^{\beta-1/2}$, y para $n\le C\ell^{3/2}$ se tiene $n\ell^{-1/2}\lesssim\sqrt{n q_r}$. Esta elección evita pedir un horizonte creciente con la precisión de la conclusión.

También se puede prescindir de la caja auxiliar. En [12, §3] acoplar ambos puntajes con las mismas caras, la misma banda independiente y los mismos parámetros $U_\infty,R,\lambda_0=\lambda$. Los cruces que maximizan [12, (4)] se eligen por el libre con el mismo desempate en ambos casos. Para **todos** los pares candidatos $|x|,|y|\le U_\infty$, $|x-y|\le R$, la duración en la banda es
$$
 9r\lambda+y-x=9r\lambda\big(1+O(\Lambda^2 r^{-1/3})\big).
$$
La banda tiene relojes ordinarios de tasa uno. En una ventana polinómica que contenga esos tiempos, [08, (2)] da pendiente comparable en el subbloque central entre los cortes de la canónica de cada par. Por [06, (3)](06_puntaje_y_campo.md) y [08, (5)] allí y en la banda, respectivamente, simultáneamente se tiene
$$
 D_i^\pi+S_i^{[r]}\le C_\nu(1+K_*)\ell^\nu q_r
             <\ell^\alpha q_r
$$
para $0<\nu<\alpha$ y $\ell$ grande. El mismo argumento se aplica en toda la ventana física de interés, con las omisiones de la madre para acotar $S_i^{[r]}$. Si falla la lectura local, ambas reglas asignan cero. En la ley de referencia el evento bueno sólo usa la banda ordinaria, y ya cubre los cruces escogidos por las caras. Fuera del evento se paga el tope polinómico. Por la definición de las dos medias, para todo $A>0$ queda
$$
 \sup_{\lambda/\ell\in[c,C]}
 \left|\mu_r(\lambda)-z_r^\alpha(\lambda)\right|=O_A(\ell^{-A})
$$
con **el mismo horizonte fijo**. La igualdad simultánea de las reglas en la ley física y esta comparación determinista de centros justifican aplicar (1) con el tope menor.

Finalmente $q_r\asymp\ell^{1/2}$ y $g=q_r\ell^{-5/6}\asymp\ell^{-1/3}$. Para $n\le C\ell^3/r$ se verifica
$$
 \sqrt{ng\ell^\alpha q_r}\le\ell^{\alpha/2}\sqrt{nq_r},
 \qquad
 \frac{n^{2/3}g}{\sqrt{nq_r}}=
 n^{1/6}\frac{g}{\sqrt{q_r}}\le C'\ell^{-1/3}.
$$
Elegir $\alpha$ y la pérdida de (1) con suma menor que $\epsilon$ prueba la cota de [13, §4] con $\mu_r$ original. Para el término final por sí solo la condición de que el cociente sea acotado sería $n\lesssim(\sqrt{q_r}/g)^6\asymp\ell^{7/2}$. El rango de la aplicación escrita deja holgura en esa cuenta.

**Límite del dictamen.** No audité aquí la construcción probabilística de [12, (1)–(3)], que se tomó como entrada, ni inferí que otros puntajes cumplan (G). Para sumar incrementos de cortes o costos de visitas en otra aplicación habrá que fijar sus truncaciones, probar la herencia local y verificar esa media en las celdas requeridas. Ninguna de esas futuras verificaciones se necesita para la suma de $F_i$.
