# Dictamen independiente sobre la deducción de curvatura

2026-12-15 02:49:53 -0300, Santiago de Chile. **Favorable para §§1–7 de `revisiones/curvatura_browniana.md` como implicación bajo (M).** No hallé falla sustantiva en los pisos, la uniformidad de precios, el uso de oferentes reales como auxiliares ni en la identificación de la segunda derivada. Preciso abajo el orden de los compactos y de las constantes. La versión revisada es la del 15 de diciembre de 2026, SHA-256 `5a947aee0000ba8e7a542a6141ed073be2fe7c420d13a8b03e9ea183ddf393da`. No se revisan aquí las rutas alternativas de §§8–12. En adenda separo una mejora candidata obtenida de (BR25).

Se trata del BD bilateral de la regla clásica $h_i\gets\max(h_{i-1},h_i+1,h_{i+1})$, con relojes ordinarios de Poisson unitarios, horizonte determinista y lectura sobre la característica a pendiente interior. Los perfiles de equilibrio minimizante tienen gradiente $h_{i-1}-h_i$ de media igual al precio y se anclan en cero antes de la losa. El perfil browniano de comparación y el perfil inicial real son independientes de esa losa. Las estimaciones son uniformes en cada compacto interior de precios, incluidas vecindades de cero.

## Dependencias y cuantificadores

Comprobé los usos de [001 v2 §§1–4], [002 v2 §1], [007 v2 §§1–3] y de [088 v1 §§1, 3–6] (hash corto `a4dd657f7914`). Con (607), (609) para **rectas** y (619) se tienen las entradas necesarias de esta última nota, junto con el centrado y la dualidad allí especificados. Para cortar con error exponencial en (B3) se usa además (559) de [085 v1 §§4–6] después de (599) de [086 v1 §13.2]. El piso (607) utiliza (606) de [087 v1 §4]. No se supone la existencia de una densidad para la medida angular de (619). Los trabajos externos mencionados como precedentes en §1 no intervienen en calidad de resultados citados en esta deducción.

Dado $K$ se toman intervalos compactos $K\subset\operatorname{int} K_1\subset K_1\subset\operatorname{int} K'\subset(-r_*,r_*)$ con margen adicional para los usos de (609) y (619). Los ensayos principales de §§4–6 se hacen en $K_1$, las comparaciones de (M) en $K'$, y el módulo de §7.3 se pide en $K$. Se aplica (M) con $\beta$ y tasa uniformes en $K'$. Los desplazamientos de precio por $sH$ incluyen en (609) un paso a cada lado de $q+sH$. Se eligen primero las constantes de los compactos, luego $\lambda$ fija de (B10), después $n$ para que $[q-(\lambda+2)H,q+(\lambda+2)H]$ esté en $K'$ y para que sean válidos los radios pequeños de (619). Los índices intermedios en la iteración del módulo se mantienen en $K_1$.

## De dos ofertas a la compresibilidad

En (B1), $m\in[N/2,N]$ excede $N^{1-\beta}$ para $N$ grande. El cociente extra por pasar de $\sqrt N$ a $\sqrt m$ es acotado. Puesto que $Z_p(m)=-S_m^p$, la cola inferior de (607) con signo negativo da el piso en esperanza para la parte positiva y por tanto para $\gamma_N$. La cota superior resulta del mismo (607). Comparar a la distancia física $m$ las escalas $m,N$ y luego duplicar, acabando con un paso de razón entre uno y dos, justifica (B2) con límite único y uniforme. La serie de errores en duplicaciones logarítmicas está acotada por $C(\log N)^{1-A}$ y se usa $A>1$.

Los ensayos con dos precios aditivos permiten obtener (B3) sin estimar una función de distribución en cada umbral. Para $X$ centrada, $\mathbb E(-X-s)^+=\mathbb E(X+s)^+-s$. Se integra el error de ambos signos hasta $D=C_0\log(1/e_N)$ y se paga la parte restante con la cola uniforme de (559) para $X$ y la normal con amplitud acotada para $Y$. Esto cuesta $C e_N(1+\log(1/e_N))$, además de la variación de $\gamma_N^2$ al pasar al límite. En (B4) la ordenación de [007 §2] se aplica porque las direcciones $c(p)$ están ordenadas. En ese acoplamiento el incremento de altura sin centrar cambia en primera media exactamente $m|p-q|$. El nuevo centro cuesta otro tanto. Los ensayos a dos puntos y las elecciones de $m$ en §3 dan así los módulos anunciados.

## Losa adaptada, posiciones y piso de recorte

En (B5) al multiplicar por $B$ se cancelan exactamente $p i- q i-z i/\sqrt n$ para $p=q+Hz$. Se obtiene $BX(z)=h_m^p(T)+qm-Tv(q)$ con la misma referencia inicial en cero. La igualdad $j=v(p)$ y la compensación en [007 §1] dan la media de esa lectura, de donde sale el signo positivo de $z(m-Tc(q))/n$ en (B5). Para la recta, $B\max_i(A_i-sy_i)=W_T(q+sH;m)-Tv(q)-sHm$. Esto da (B7) con el signo opuesto en la corrección de redondeo.

Como $TH=\sqrt n/u$ y $0<u\le2$, se puede usar el paso $H$ de (609). El parámetro de esa estimación dividido por $B$ vale $1+U(q+sH,H)/u$, acotado por $1+C(1+|s|)^\kappa$ por inclusión de intervalos y (619). El término $Q(s)$ también es acotado para $s$ fijo. Al aplicar (B7) a $s=\pm4$ se obtiene el techo simultáneo $A_i\le D-4|y_i|$ con $D$ de momentos uniformes. Un ganador $I$ de la recta central tiene $A_I=D_0$ de todas las normas acotadas y $4|y_I|\le D-D_0$.

Para los dos competidores aleatorios de §4, el exceso $E$ sobre la penalización lineal tiene momentos uniformes por suma de las ventanas diádicas de (607) y del máximo gaussiano. En efecto el coste en potencia $l$ en la ventana de índice $j$ es $\le C_b 2^{-j(b/2-l)}$ para $b>2l$. En cada caso la oferta en $I$ es $\ge D_0-E-2|y_I|$ y la de cualquier sitio es $\le D+E-2|y_i|$. Esto localiza a **todos** los ganadores, con momentos de cada orden, sin seleccionar bajo una ley condicionada en el perfil. El piso añadido a $M_R,X_R$ es necesario si la zona no contiene filas viables. Cuando el máximo completo es al menos $-R$ el error de ese recorte está entre cero y el máximo completo más $R$, y desaparece si algún ganador queda dentro. Si el máximo es menor que $-R$, el recorte vale precisamente $-R$. Así se comprueba (B6).

## La amplitud común en §5

Con $N=2nR$, $b=\lceil N^{1-\beta/2}\rceil$, hay a lo sumo $N/b+1\le N^\beta$ filas de ensayo y separación al menos $N^{1-\beta}$. En cada grupo se desplaza al representante sólo el término del perfil. Ésta es la razón por la que la operación no necesita regularidad de $A_i$. La fila cero, aun si no tiene acceso, permite incorporar el piso constante. Al trasladar la lista de $[-nR,nR]$ a $[0,N]$ se resta la misma variable centrada a **todas** las ofertas, incluida la del piso. No se necesita independencia entre esa variable y las diferencias del perfil, pues sólo se comparan las esperanzas. Al condicionar en la losa los soportes y premios son deterministas. El costo del movimiento en cuarta norma es
$$
              C\sqrt{b/n}(1+N/b)^{1/4}\le C\sqrt R\,N^{-\beta/8}.
$$
La unidad cambia de $\sqrt N$ a $\sqrt n$ al aplicar (M), factor $\sqrt{2R}$. Para cambiar la amplitud basta la primera norma del máximo del browniano en radio $R$.

Para la potencia, (B2) y el módulo de (B4) dan una variación de amplitud $\le C n^{-\omega/(1+2\omega)}$ para $|p-q|\le H$. Eligiendo $\rho$ como en §5 los tres errores con el factor $\sqrt R$ son $\le C n^{-\rho}$. Para la tasa logarítmica, la comparación de amplitudes en $m_*$ paga $\sqrt{m_*}H\le(\log n)^{-A}$. Pasar de $N$ a $m_*$ por escalas comparables cuesta $O((1+\log\log n)(\log n)^{-A})$ en cada precio, por (B1). Aquí se evita (B2) para conservar el margen de sumabilidad. Tras multiplicar por $(\log n)^{\theta/2}$ cabe el exponente $a<A$ si $\theta$ se escoge como en el texto. En ambos regímenes el orden de la cola de (B6) se elige *después* del radio. Se obtiene (B8) con una sola amplitud que es independiente de $z$.

## Derivaciones y piso de (B9)

Para una abscisa negativa $y$ la covarianza con $W_R$ es $|y|=-y$ por el signo en el extremo izquierdo. Así el desplazamiento normal realiza exactamente la variación de $z$ en ambos semiejes. La oferta fija de piso en $y=0$ queda invariante. El multiplicador de orden $j$ en la derivación tiene norma segunda $\sqrt{j!}(2R/\gamma^2)^{j/2}$, como se verifica multiplicando dos exponenciales normalizadas y extrayendo el coeficiente de ambos parámetros de orden $j$. En las dos truncaciones de radios $R,2R$ se puede usar el mismo $W_{2R}$. Su producto con la diferencia de truncaciones se controla con (B6) en segunda norma y se suma diádicamente tomando $b>j/2$. El límite de las derivadas en todo intervalo interior coincide con la derivada de $f$ al tener también convergencia de las funciones.

Para el piso es relevante que (B10) elige **dos filas en una misma losa**. La cota de forma en (619) da $Q(\pm\lambda)\ge d_2\lambda V$ con $V\ge d_3\lambda^\alpha$. La cota de primera norma de $D_{\pm\lambda}$ es $\le C V$ con constante independiente de $\lambda$ por inclusión en el intervalo de radio $2\lambda H$ y duplicación. En ambas consultas la pérdida de redondeo es $\le\lambda/(2n)$. Se toma primero $C'$ para el techo de §4 y luego $\lambda$ grande. Por Markov la unión de los fallos para esos dos precios cuesta $O(1/\lambda)$ y el piso de los dos máximos excede $C'+2\lambda$. Esto excluye $y_i\ge-2$ en el precio positivo y $y_i\le2$ en el negativo. Para acotar el otro extremo de las posiciones se usan $\pm(\lambda+1)$, porque el techo de pendiente cuatro ya no bastaría. El nuevo máximo es al menos el anterior más $|y_i|$ en la orientación correspondiente. Los máximos adicionales tienen primera norma acotada con $\lambda$ fija. Se puede pagar un fallo arbitrariamente pequeño para la restricción $|y_i|\le R_0$ y recuperar $A_i\ge -C_0$ restando la inclinación aplicada. Así se garantiza el $3/4$ conjunto uniformemente.

Con la oferta fija y la de $y=0$ puede haber empate, pero las dos tienen pendiente cero. Para pendientes distintas las diferencias normales condicionales son no degeneradas. Esto valida la derivación por el extremo elegido y la nueva traslación normal da $f_R''(0)=\mathbb E[(-Y_R)W_R]$. En la proyección sobre el incremento normal de uno de los conjuntos $I$ de §6.2, los coeficientes decrecen débilmente con la posición. Si dos coeficientes iguales compiten, la preferencia entre esas posiciones es independiente de la coordenada que se varía, incluido el desempate. Comparar dos valores de esa coordenada y simetrizar con una copia independiente demuestra que ambas covarianzas contribuyen con signo positivo o nulo.

Para la coordenada central la pérdida al extraer el término gaussiano es $\le C|G_I|$ en toda la recta. (B10), el techo lineal de §4 y la primera norma de los dos supremos brownianos dan un suceso de probabilidad al menos $1/2$ en el que los residuos tienen un techo común $C_1$ y una oferta en cada lado, en $[-R_0,-2]$ y $[2,R_0]$, con piso $-C_1$. Se exige sólo esta última propiedad de los residuos y del techo, de modo que es independiente de la coordenada extraída aunque se haya estimado usando $|G_I|$. Es simultánea para $R\ge R_0$, pues basta formular el techo para todos los sitios y el piso en los dos intervalos. Cuando $G_I\ge M$, la diferencia de ventaja entre la oferta del extremo izquierdo y cualquier posición $\ge-1/2$ es al menos $d M/(2\sqrt2)-2C_1$. Si $G_I'\le-M$ vale la comparación opuesta a derecha. Para $M$ fijo grande el integrando simetrizado es entonces al menos $M$ y la probabilidad conjunta tiene piso $\mathbb P(\mathcal N\ge M)^2/2$. Esto demuestra el piso de (B9) tras pasar al límite. El término residual procedente del complemento de $[-1,1]$ en $[-R,R]$ no lo disminuye.

## Segunda derivada y tasas

En (B11) se emplea el mismo $n,H,u$ y la misma $f$ para todos los radios $lh$ con $1/2\le l\le1$. Esto cancela el factor desconocido $u/H$ en el cociente de diferencias simétricas. El reemplazo de $Q$ por $f$ cuesta $C n^{-\rho}/r^2$. El desarrollo simétrico cuesta $C r^2$. Como $r\asymp h^b$ y $2(1-b)\rho=4b$, la suma tiene orden $h^{2b}$. En (B12) el $j$ del desarrollo de las pruebas a $jlh$ entra en el denominador al cuadrado y los términos pares se anulan por interpolación hasta el orden $2k$ incluido. El residuo $C_k r^{2k}$ queda absorbido por $C_k(\log(1/h))^{-a+2b}$ y $a-2b>1$. Los redondeos de $n$ conservan todas las comparaciones.

La positividad del promedio de pesos alternados se prueba **antes** de tomar logaritmos por el piso de (B9). Dado un intervalo fijo de radios iniciales pequeños, la comparación con $u/H$ tiene cotas uniformes positiva y finita. Sumando las diferencias de logaritmos en radios consecutivos de razón dos y un último factor en $[1,2]$, resulta convergencia uniforme con el error afirmado en cada régimen, en particular cotas uniformes positivas y finitas para todos los radios menores. La continuidad en $q$ de los aproximantes es la de $v$ evaluada en traslaciones deterministas. No se precisa que las selecciones $\gamma_N(q)$ o los centros redondeados sean continuos.

Si $\psi$ es una prueba suave con soporte compacto interior, pasar $D^{\rm sim}_{jh}$ de $v$ a $\psi$ por traslación da en el límite $\int a\psi=\int v\psi''$ al ser $\sum_j\theta_j=1$. Restar de $v$ una doble primitiva continua de $a$ deja una función afín en cada intervalo interior. Esto identifica la segunda derivada clásica sin suponer regularidad previa de la medida de curvatura. La relación inversa de (B13) sigue de $R(c(q))=q$ y la positividad uniforme obtenida.

En el módulo de §7.3 la derivada del núcleo triangular tiene integral cero y norma primera $2/(jh)$. Por eso el coste de comparar dos puntos de $I$ por medio de $L_{Ms}$ es $\le C_k M^{-1}\operatorname{osc}_{I'}a$. La iteración de potencias se hace con $M$ fijo suficientemente grande para que el producto del factor de contracción y la dilatación elevada a $2b$ sea menor que uno. Se escoge un radio de parada pequeño según este $M$ y el margen del compacto. Para los logaritmos, hasta la primera longitud $\ge\sqrt s$ todos los errores son comparables a la potencia del logaritmo inicial y la contribución restante es de orden potencia de $s$. La misma tasa vale al invertir $c$, por su inversa localmente Lipschitz y por el piso de $v''$.

Por (620) se tiene $\sigma_T^2=T U(q,1/\sigma_T)$. Integrar $v''$ en ese intervalo da $\sigma_T^3=2T v''(q)(1+O_K(\varepsilon(1/\sigma_T)))$, con la constante y la corrección de §7.3. Las normalizaciones finales se verifican directamente. La cota superior de varianza en este punto sí usa (609) para el equilibrio si se enuncia para el tránsito estacionario. Para la deducción de curvatura bastó la parte afín de (609), conforme a §1.

---

# Adenda. Módulo de curvatura con el exponente de (BR25)

**Propuesta para revisión separada.** Supongo (BR25) de `revisiones/browniano.md` v1 §§10–11.2, SHA-256 corto `e841a324dc38`, en el mismo modelo y con sus hipótesis de frecuencia exterior y empalme. Además de los insumos del dictamen uso [030 v1 §§2–3] con la versión sin logaritmos de (170) dada en [088 v1 §1]. Expongo la deducción porque una aplicación directa de (B12) con $A$ arbitrariamente grande sólo daría todos los órdenes logarítmicos. Esta mejora no requiere (681).

Sea $b>0$ tal que en el compacto ampliado (BR25), al normalizar por $\sqrt n$, cueste
$$
             C\delta_n,\qquad \delta_n=e^{-b\sqrt N},
                    \qquad N=\lfloor\log_2 n\rfloor .
$$
Basta la comparación en ventanas de radio $n(\log n)^2$ y menores, con amplitud $\gamma(q)=\sqrt{\chi(q)}$ y todos los premios reales independientes de la entrada. Para $s>0$ pequeño y $J=\log_2(1/s)$, la consecuencia es
$$
 \begin{aligned}
 |\chi(p)-\chi(q)|&\le C_K e^{-b\sqrt{2J}},\\
 |v''(p)-v''(q)|&\le C_K (1+J)^{3/2}e^{-b\sqrt{2J}},
                \qquad p,q\in K,\quad |p-q|\le s.
 \end{aligned}                                                     \tag{CC1}
$$
También se obtiene la segunda tasa para $g''$ en compactos interiores de direcciones, y para el error relativo de las escalas de §7.3 evaluando $s=T^{-1/3}$. En particular se puede quitar el factor $(1+J)^{3/2}$ tomando cualquier exponente estrictamente menor que $b$.

## Amplitud y orden lógico

Por (BR25) ya vale (M) con cualquier orden logarítmico y un único factor $\gamma(q)$ para todos los tamaños. Se obtiene primero la continuidad y positividad de $v''$ por §§1–7. La prueba que sigue usa esos dos hechos, sin usar su tasa de continuidad. En particular $T\asymp n^{3/2}$, $u\asymp H$ en §4 y $H=1/\sqrt n$. Se amplían los compactos al comienzo.

Para comparar las amplitudes por (B1) y el acoplamiento de (B4) tomamos
$$
           m=\lfloor s^{-2}\exp(-2b\sqrt{2J})\rfloor .
$$
Entonces $\sqrt m\,s\le e^{-b\sqrt{2J}}$ y $\sqrt{\lfloor\log_2 m\rfloor}=\sqrt{2J}+O_b(1)$. Se obtiene la primera línea de (CC1) tanto para $\gamma$ como para $\chi$. En particular $|\gamma(q+Hz)-\gamma(q)|\le C\delta_n$ uniformemente en $|z|\le1$.

## Un recorte de radio logarítmico

Sea $R$ grande y $R\le \log n$. Sustituimos el piso de §4 por $-R^2$ en el radio $R$, conservando la fila cero, y denotamos por $M_R^*(z)$, $X_R^*(z)$ los dos máximos recortados así. Demuestro que para $d\le\gamma\le C$ y $|z|\le1$,
$$
 \|M_\infty(z)-M_R^*(z)\|_2+
             \|X(z)-X_R^*(z)\|_2\le C e^{-c R}.                   \tag{CC2}
$$
La versión con un piso cuadrático evita exigir un control exponencial de la cola inferior de la recta a un nivel lineal.

Para $w$ en el compacto ampliado y $m$ el destino de la losa, se tiene
$$
       \mathbb P\{W_T(w;m)-T v(w)>aB\}\le C e^{-c\sqrt a},
                  \qquad a\ge1.                                   \tag{CC3}
$$
En efecto, (609) para el tránsito estacionario con paso $H$ da $1+\sup_{t\le T}\mathbb E|X_w(t,0;c(w))|\le C B$ porque $U(w,H)\le C H$. El argumento de (170) en [030 §2] da para la parte positiva del máximo de premio corregido en cualquier franja determinista de radio $d'\ge1$ y velocidad de módulo $\le1$ la cola $C e^{-c x}$ a nivel $x(B+\sqrt{d'})$. Se permite una cara de tiempo libre y la otra fija. Se usa el precio $w$ para el premio y $c(w)$ para la comparación de lecturas en la martingala de lista. El centro geométrico de la franja puede tener otra velocidad. En (170) los dos costes espaciales, en la cota de primera norma de la martingala y en su valor inicial, se pagan aquí con (559) sin logaritmos. La iteración de las subidas de la lista recortada y la inversión de las listas no introducen otro coste de radio. Esta es precisamente la forma de (170) usada en [088 v1 §1].

En radio $C_2 a n$ alrededor de la característica hacia $m$, ese techo paga el nivel $aB$ con el coste de (CC3). Para una ruta de desvío entre $l n$ y $2l n$, $l=2^j C_2 a$, se divide en un punto de máximo desvío. En el sufijo se cambia el precio a $w\pm H$ dando a $H$ el signo del exceso del desplazamiento sobre $c(w)$ por la duración. La cota para el premio total centrado es la suma de los techos de prefijo y sufijo en la misma franja de radio $2l n$, menos $l n H=l B$, más a lo sumo $C T H^2\le C' B$ por la cota superior de $v''$. Al tomar $C_2$ grande, incluso para llegar a premio cero uno de los dos techos debe exceder $l B/4$. Cuesta $C e^{-c\sqrt l}$ por la estimación anterior también en los precios cambiados. Sumar estos costes da (CC3).

Para la otra cola en el precio central, a $\eta>0$ fija,
$$
    \mathbb P\{W_T(q;m)-T v(q)<-\eta R^2 B\}\le C_\eta e^{-c_\eta R}.
                                                                    \tag{CC4}
$$
Por (609) con paso $H$, tomando $D$ fijo grande, el máximo desde la recta que se restringe a una franja de radio $D n$ hacia su destino y centrada en su característica supera $T v(q)-D B$ con probabilidad al menos $1/2$. Se usa la cota del valor y la de desvío para una ruta ganadora. Tomamos $\lceil R\rceil$ de estas pruebas, con el mismo dato de recta y destinos $m+j\lceil4 D n\rceil$, $1\le j\le\lceil R\rceil$. Las franjas son disjuntas y sus éxitos independientes. En el ambiente completo, (559) para la recta controla simultáneamente las diferencias de todas esas lecturas $W_T$ con la de $m$ a nivel $\eta R^2 B/2$ y coste $C e^{-c_\eta R^{3/2}}$, porque el alcance espacial es $O(R n)$. No se condiciona este control en el éxito de ninguna franja. Cuando $R$ es grande ya se tiene $D\le\eta R^2/2$ y resulta (CC4).

Usamos ahora $s=\pm\tau R$ en (B7), con $\tau\in(0,1)$ pequeña fija. El coste de forma $Q(s)\le C \tau^2 R^2$ es $\le\tau R^2/16$ al elegir $\tau$ y el redondeo cuesta a lo sumo otro tanto. (CC3) en esos dos precios con $a=\tau R^2/16$, y (CC4) con $\eta=\tau/16$, dan salvo probabilidad $\le C e^{-cR}$,
$$
 A_i\le \tau R^2/4-\tau R |y_i|\quad\text{para todo }i,\qquad
                  \max_i A_i\ge-\tau R^2/16.
$$
En particular hay un origen de esa última lectura en el radio $R$. Para cada perfil $P_i=Z_{q+Hz}(i)/B$ o $P_i=\gamma\mathcal B(y_i)$, (559) o el máximo browniano y una suma diádica desde el radio $R$ dan simultáneamente
$$
             |P_i|\le \tfrac{\tau}{16} R(R\vee |y_i|)
$$
con excepción $\le C e^{-c R^{3/2}}$. Para el perfil real esta probabilidad se acota a cada precio, uniformemente, sin unir en un continuo de precios. El término $|z y_i|$ cumple la misma cota para $R\ge16/\tau$. Así, el origen interior da una oferta $\ge-3\tau R^2/16$ y toda oferta exterior cuesta al menos $5\tau R^2/8$ por debajo de cero. En éxito el máximo recortado es exacto. En fallo su diferencia en módulo es a lo sumo el módulo del máximo completo más $R^2$. Hölder y (B6) dan (CC2).

## Aproximantes suaves

Elijamos desde ahora $R=K_0\sqrt N$ con $K_0$ fijo grande para que el lado derecho de (CC2) sea $O(\delta_n)$, y
$$
              f_{q,n}(z)=\mathbb E M_R^*(z)
$$
con amplitud $\gamma(q)$. Con el precio real $p=q+Hz$ se aplica (BR25) dentro de ese radio y con el piso cuadrático, condicionando en la losa futura. Los premios en las unidades físicas son $B(A_i-z y_i)$, omitiendo las filas inviables y tomando el mayor premio disponible en la fila cero junto con $-B R^2$. No hay separación mínima de filas en (BR25). El error normalizado es $\le C\delta_n$.

Cambiar el factor de $\gamma(p)$ a $\gamma(q)$ cuesta $C\delta_n$ sin un factor $\sqrt R$. En efecto se puede volver en los dos casos al máximo completo a coste (CC2). En el máximo completo, fijados los dos factores, se ensayan sus respectivos ganadores $Y$ en el otro valor. La variación se paga con $|\gamma(p)-\gamma(q)|$ por la suma de los módulos de las dos lecturas brownianas en esos ganadores. Su primera media es acotada porque $|\mathcal B(Y)|\le |Y|+\sup_y(|\mathcal B(y)|-|y|)$ y se tiene la localización de (B6). Al coste de redondeo de (B5) le basta $1/n$. Por consiguiente, para
$$
             F_{q,n}(x)=v(q)+(x-q)c(q)+H u f_{q,n}((x-q)/H),
$$
se cumple
$$
  \sup_{|x-q|\le H}|v(x)-F_{q,n}(x)|\le C H^2\delta_n,\qquad
  \sup_{|z|\le1}|f_{q,n}^{(j)}(z)|
          \le C \sqrt{j!}\,(C_3\sqrt R)^j,\quad j\ge1 .           \tag{CC5}
$$
La segunda desigualdad tiene constantes independientes de $j$ fuera de los factores escritos. Se aplica directamente la traslación gaussiana de §6 al radio finito, usando la norma segunda de la derivada del multiplicador calculada en el dictamen y $\sup_{|z|\le1}\|M_R^*(z)\|_2\le C$ por (CC2) y (B6).

## Diferenciación a orden creciente

En este punto es importante que los momentos de (609) no tuvieran que seguir el orden de las derivadas. En (CC5) el orden creciente sólo afecta a la coordenada gaussiana. Sean $x$ con $|x-q|\le H/2$, $n'=4n$, de modo que $H'=H/2$ y $N'=N+2$. Comparamos los dos aproximantes en una misma variable adimensional,
$$
          G(t)=\frac{F_{q,n}(x+Ht)-F_{x,4n}(x+Ht)}{H^2},
                         \qquad |t|\le1/4 .
$$
Tiene norma uniforme $\le C\delta_n$. Sus derivadas de orden $j\ge2$ cumplen la segunda cota de (CC5) a cambio de aumentar $C_3$ porque $u/H$ es acotado uniformemente, $H/H'=2$ y $R'/R$ es acotado. El polinomio $P$ de Taylor de grado $2k$ en cero para $k=\lceil K_1\sqrt N\rceil$ aproxima $G$ con error
$$
       \le C\,\frac{(C_4\sqrt R)^{2k+1}}{\sqrt{(2k+1)!}}
       \le C\left(\frac{C_5 R}{2k+1}\right)^{(2k+1)/2}
       \le C\delta_n
$$
para $K_1$ fijo suficientemente grande según $K_0,C_5,b$. En particular $P$ tiene también norma uniforme $\le C\delta_n$ en el intervalo.

La aproximación al centro se cuantifica sin amplificación exponencial de coeficientes. Con $d=1/(4k)$ y los coeficientes de §7.2 se tiene
$$
       G''(0)=P''(0)=\sum_{j=1}^k\theta_j
             \frac{P(jd)+P(-jd)-2P(0)}{(jd)^2},
       \quad
       \theta_j=(-1)^{j-1}\frac{2(k!)^2}{(k-j)!(k+j)!}.
$$
En efecto el cociente de las diferencias pares de $P$ es un polinomio en el cuadrado del paso, de grado a lo sumo $k-1$. Evaluar en cero la interpolación en $1^2,\ldots,k^2$ da esos coeficientes. Se tiene $|\theta_j|\le2$, luego la suma cuesta a lo sumo $C k^2\delta_n$ por la suma de $j^{-2}$. Concluimos que
$$
      |F_{q,n}''(x)-F_{x,4n}''(x)|\le C N\delta_n,
                         \qquad |x-q|\le H/2.                     \tag{CC6}
$$

Para identificar el límite de $F_{x,n}''(x)$ se puede emplear la diferencia simétrica de paso $H/N^2$ en (CC5). Su error frente a la de $v$ es $C N^4\delta_n$ y el error respecto de la derivada del aproximante es $\le C R^{3/2}/N^2$ usando la tercera derivada. Ambos van a cero y la diferencia de $v$ converge uniformemente a $v''$ por el resultado cualitativo. Iteramos (CC6) primero a $x$ arbitrario y después con todos los centros iguales a $x$. Ya que
$$
         \sum_{l\ge0} (N+2l)e^{-b\sqrt{N+2l}}
             \le C_b N^{3/2}\delta_n
$$
por comparación con la integral, se llega a
$$
       \sup_{|x-q|\le H/2}|v''(x)-F_{q,n}''(x)|
                        \le C N^{3/2}\delta_n.                     \tag{CC7}
$$

Finalmente tomamos $n=\lfloor s^{-2}e^{-2b\sqrt{2J}}\rfloor$, como en el argumento de la amplitud. Vale $s/H\le e^{-b\sqrt{2J}}$ y $N=2J+O(\sqrt J)$. Entre $p,q$ a distancia $\le s$ la segunda derivada de $F_{q,n}$ cambia a lo sumo en $C R^{3/2}s/H$ por (CC5), que queda absorbido en el coste objetivo. (CC7) en los dos puntos prueba (CC1). Las consecuencias para $g''$ y las escalas siguen de (B13) y de la integración en §7.3, pues multiplicar el argumento $s$ por un factor fijo no altera el orden del módulo.

