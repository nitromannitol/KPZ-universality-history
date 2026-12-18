# Revisión independiente de la curvatura y los exponentes de BD bilateral

15 de diciembre de 2026, Santiago de Chile (UTC−3). Primera lectura a ciegas de [106]–[109] v1 y [PA](../../fuentes/paisaje_adaptado.md) v1, incluida la adenda del §8. Las cifras entre corchetes designan los originales de `avances/`. Las huellas están al final.

**Dictamen.** Bajo los insumos microscópicos enumerados abajo, la implicación desde la respuesta hasta la curvatura estrictamente positiva de $v$, la negativa de $g$ y los órdenes de [109] se sostiene. No encontré un salto que invalide esa implicación. Recomiendo usar [PA] §8 en lugar de [107] §§2–3 y el argumento de §§3–4 de este informe en lugar de la ganancia de dos semillas de [108] §3. Se obtiene una comparación explícita con ambas parábolas sin extraer ningún campo. La tasa para **medias de máximos** es esencial para esta deducción de la curvatura clásica. La convergencia browniana cualitativa a pendientes móviles da por sí sola las tangentes normalizadas bajo los restantes insumos.

**Alcance.** Tomé como hipótesis los resultados anteriores a [106], cotejando sus enunciados, regímenes y dependencias inmediatas. Este dictamen no certifica las pruebas internas del acoplamiento de [105] ni de los lemas microscópicos. Tampoco verifica de nuevo la comparación de dos campos de [114]–[118]. Sí verifiqué la transferencia de las tangentes y de la ley estacionaria al punto de entrada de [113] y las fuentes externas indicadas en §6. Eliminar (640) del paso de curvatura deja intacta su aparición anterior en [103] §4, donde basta una conexión prescrita por bloque. Esa transferencia es insumo de [104]–[105]. Evítese afirmar que la cadena completa desde BD prescinde de esa ganancia.

## 1. Hipótesis, leyes y control de [106]

El gradiente es $\eta_i=h_{i-1}-h_i$, de media $p$. El perfil afín es $-pi$ y el premio corregido de un camino de $i$ a $j$ suma $p(j-i)$. Las pendientes están en un intervalo compacto interior, con dos ampliaciones interiores de margen positivo. Toda la uniformidad se refiere a elecciones deterministas, incluidas sucesiones de pendientes. En equilibrio minimizante a fecha fija, $h_0(0)=0$, $Z_p(i)=h_i(0)+pi$ y los Poisson futuros son independientes de la entrada. La ley física usa un solo reloj de tasa uno por columna también en retornos. Se compone con $H=-\infty$ sin acceso. $H^+=\max(0,H)$ sólo sirve en las lecturas expresamente indicadas.

* [001] §1 y [002] §1 dan el cono, la lectura por máximo y $g(c)=\inf_p(v(p)-pc)$. [007] §§1–2 da $\mathbb E h_j(T)=Tv(p)-pj$ por (37) y compensación, integralidad del minimizante y el acoplamiento ordenado de dos pendientes. [010] al inicio, [082] (517), [084] §8 y [088] §1 dan $c=v'$ continua estrictamente creciente, $R=-g'$ su inversa interior y $c(0)=0$. No se presupone que $dc$ tenga densidad.
* [088] (607), (609), (619)–(620), o capítulos 13–14 (13.1)–(13.2), (14.4), (14.6)–(14.8), dan momentos de cada orden fijo de $\max_{|i|\le m}|Z_p(i)|$ a escala $\sqrt m$, piso de primera norma a distancia $m$ grande, comparaciones de secantes y momentos de la recta a la escala adaptada. Para todo $D$ fijo y $|s|\le D$ se tiene $U(q+sH,H)\asymp_D U(q,H)$ por inclusión en ambos sentidos y duplicación, con $U(q,H)=c(q+H)-c(q-H)$. La recta a $q+sH$ conserva por tanto la escala de altura hasta factores fijos. En (609) puede usarse directamente el mismo paso $H$.
* [102] (743), (747), (749)–(751), [104] (755)–(758) y [105] (763) se aplican a dos grupos no vacíos $A,B\subset[-n^2,n^2]\cap\mathbb Z$, $\min B-\max A\ge n^{4/5}$, premios enteros deterministas sin restricciones de tamaño. Una estimación uniforme en tales datos admite condicionamiento en datos independientes. Elegirlos después de observar el perfil exigiría otra estimación.

**Del ensayo marcado al test ordinario.** Por (757), $\lambda=1+M+O(n^{-4})$. Aplicar la primera parte de (763) a las distancias $m,2m$ y a la siguiente potencia de dos, con parámetro común $n=m\ge2$, permite sumar en duplicaciones. Comparar luego cualquier ensayo a distancia simple $\lceil n\rceil$ da $M=M_\infty(p)+O(n^{-\kappa})$ con $\kappa>0$ uniforme, reduciéndolo si hace falta. El límite corresponde a la masa sin filtros.

Sean $F,G$ los máximos de los dos grupos, $G^+$ el del grupo derecho desplazado una unidad a la derecha, $X=G-F$, $Y=G^+-F+p$. Tomemos $\Phi=\phi(X/\sqrt n)$ con norma uniforme y Lipschitz de $\phi$ a lo sumo uno. La segunda parte de (763) sólo compara proyecciones al exterior inicial. Para cada celda determinista $C$ de escala inicial, suprimir todos los anillos de la recta entre las caras de su recinto da un test $\Phi_C$ medible en ese exterior. En el volumen truncado hay polinómicamente muchas celdas y columnas relevantes salvo error menor que toda potencia inversa por (562). En cada intervalo determinista de largo $4S\asymp n^{1/3}$ las listas tienen longitud $\le C'S$ y el perfil inferior oscila $\le C''S$ a ese radio salvo error exponencial por (562), (72). La unión se hace antes de seleccionar la celda. Las densidades de (757) están acotadas por $C(1+\log^3 n)^2$ y el volumen es polinómico. Como las alturas sólo aumentan y el máximo es una contracción, bajo ambas medidas el coste en primera norma es $O(S/\sqrt n)=O(n^{-1/6})$. De ahí
$$
 \mathsf M(\Phi)=\lambda\mathsf P(\Phi)+O(n^{-\kappa}+n^{-1/6}).
$$
Al reponer en $\mathsf P$ el punto de separación, la imagen completa es la ley ordinaria por unicidad y Mecke. El recorte pierde $O(n^{-4})$ y reponer el punto cambia las ofertas en $O(\log n)$ por (751). Así $\mathsf P(\Phi)=\mathbb E\Phi+O(n^{-1/3})$. Restando se obtiene (774).

En (747) aplicar primero (755) con $z$ determinista y después los filtros, a coste $O(n^{-4})$ por [104] §§1.2–2. Sólo ahora se cambia $\phi((z+p)/\sqrt n)$ a $\Phi$, a coste $O((\log^3 n+|p|)/\sqrt n)$ por (756) y la masa acotada. Cambiar el test antes de trasladar el perfil no estaría justificado. El triángulo de (747) tiene área $p^2/2$ con ambos signos de $p$. Así, para algún $0<d_0<1/6$,
$$
 \left|\int\phi(t/\sqrt n)\mathbb E[(Y-t)^+-(X-t)^+]\,dt
        -\tfrac12\chi(p)\mathbb E\phi(X/\sqrt n)\right|
 \le C n^{-d_0}(\|\phi\|_\infty+\operatorname{Lip}\phi),
 \qquad \chi(p)=2M_\infty(p)-p^2. \tag{1}
$$

Para los grupos simples a distancia $m$, las medias de $X,Y$ coinciden y (747) da $\operatorname{Var}Z_p(m+1)-\operatorname{Var}Z_p(m)=\chi(p)+O(m^{-d_0})$. Sumando se obtiene (775). El techo y el piso uniformes de $\chi$ vienen de (607) y Cauchy. El orden de [007] da para dos pendientes a distancia $\delta$ una diferencia en primera norma de los incrementos compensados divididos por $\sqrt m$ de a lo sumo $2\delta\sqrt m$. Con $m=\lfloor1/\delta\rfloor$ y cuartas normas acotadas, la segunda norma de la diferencia es $O(\delta^{1/6})$ por interpolación. Cauchy y (775) dan (776). La identidad (777) es exactamente la diferencia de varianzas de dos sumas consecutivas por estacionariedad. No depende de sumabilidad absoluta de covarianzas.

## 2. De la respuesta al browniano en una comparación por intervalo

La adenda [PA] §§8.1–8.3 funciona con (1). Detallo la telescopía porque el precio del desplazamiento y la conservación de la independencia son sensibles al orden.

Con $B+j$ admisible para $0\le j\le m$ y los mismos premios físicos enteros, escribamos $G_j$ para su máximo, $X_j=G_j-F$, $d_j=p(m-j)$, $\xi$ normal estándar independiente y $\rho_s$ densidad de una normal de **varianza** $s>0$. Sea
$$
 C_j(s)=\mathbb E\max(F,G_j-d_j+\sqrt s\,\xi).
$$
La fórmula de la parte positiva normal da $C_j'(s)=\frac12\mathbb E\rho_s(d_j-X_j)$ y $|C_j''(s)|\le Cs^{-3/2}$ por derivación de la densidad. Las cotas no dependen de los premios. Como $d_{j+1}=d_j-p$, el incremento $C_{j+1}(s)-C_j(s)$ es la integral de (1) con $X=X_j$, $Y=X_{j+1}+p$ y $\phi(x)=\rho_s(d_j-\sqrt n x)$. El término principal es $\chi C_j'(s)$. Taylor en $s$ da
$$
 |C_{j+1}(s)-C_j(s+\chi)|\le C[n^{-d_0}(s^{-1/2}+\sqrt n/s)+s^{-3/2}].
$$
Con $s=1+(m-1-j)\chi$, la suma va de $C_m(1)$ a $C_0(1+m\chi)$. El piso de $\chi$ acota las tres sumas por $C\sqrt m,C\log(2+m),C$ respectivamente. Retirar una normal de varianza uno en ambas puntas y redondear premios reales al entero más próximo una vez en cada extremo cuesta $O(1)$. Por consiguiente
$$
 |\mathbb E\max(F,G_m)-\mathbb E\max(F,G_0-pm+\sqrt{m\chi}\xi)|
 \le C[1+n^{-d_0}(\sqrt m+\sqrt n\log(2+m))]. \tag{2}
$$
Vale con premios aleatorios independientes del perfil por condicionamiento.

Sea $\tau=d_0/3<1/18$. Los sitios de cualquier lista finita no vacía en $[-n^{1+\tau},n^{1+\tau}]$ se agrupan en intervalos de largo $b=\lceil n^{1-\tau}\rceil$. Se conserva el extremo izquierdo con el mayor premio compensado de cada intervalo ocupado. Hay $k\le Cn^{2\tau}$ representantes. En ambas leyes el error normalizado es $O(k^{1/8}\sqrt{b/n})=O(n^{-\tau/4})$ por las octavas normas locales. Para el browniano las cotas maximales se obtienen en una malla finita por simetría e independencia de los incrementos tras el primer cruce de un nivel, que acotan la probabilidad del máximo positivo por el doble de la de excederlo al final. Se agota una malla densa y se usa también el signo opuesto.

En posiciones $i$ se usan premios físicos $u_i+pi$. En cada hueco se traslada el grupo derecho a la izquierda hasta dejar $\ell=\lceil n^{4/5}\rceil$ sitios de distancia. El hueco actual vale $\ell+m$ y la ley de su reemplazo es la del segundo máximo de (2). La corrección $-pm$ repone el término $p(i-m)$ y el incremento normal se comparte por todo el grupo. Los demás huecos no cambian. Las posiciones permanecen en $[-n^2,n^2]$ para $n$ grande. Se condiciona sólo en los reemplazos anteriores, independientes del perfil, nunca en los ganadores. Como $m\le C n^{1+\tau}$, el error acumulado dividido por $\sqrt n$ es a lo sumo
$$
 C n^{2\tau}[n^{-1/2}+n^{-d_0}(n^{\tau/2}+\log(2+n))]=O(n^{-\tau/4}).
$$
El perfil compensado sobre el tramo residual difiere de su nivel inicial en primera norma a lo sumo $C\sqrt{k\ell}$ por (13.1), y ese nivel común centrado se retira. Completar cada hueco con una normal independiente de varianza $\chi\ell$ cuesta en total $C\sqrt{k\ell}$ por el máximo browniano en la longitud acumulada. El coste normalizado es $O(n^{\tau-1/10})$. Quedan los incrementos brownianos de las posiciones originales. Añadir su nivel en la primera posición conserva la esperanza del máximo por linealidad, incluso si el intervalo cruza cero y el nivel está correlacionado con los incrementos. Resulta
$$
 \left|\mathbb E\max_i(Z_p(i)+u_i)
   -\mathbb E\max_i(\sqrt{\chi(p)}\,\mathcal W(i)+u_i)\right|
   \le C\sqrt n\,n^{-\tau/4}. \tag{3}
$$

**Identificación del proceso.** Para posiciones fijas distintas de cero y umbrales fijos se añade la fila cero con premio variable $x$ al máximo de las otras coordenadas menos sus umbrales, todo en unidades de $\sqrt n$. Las diferencias a izquierda y derecha en $x=0$ de la esperanza de ese máximo acotan la probabilidad del ortante, aun con átomos. Por (3) y (776) se puede pasar al límite para $p_n\to p$, luego enviar el paso a cero. El máximo de la lista gaussiana no tiene átomos por las varianzas marginales positivas. El ajuste sigue de (13.1) porque el incremento del interpolado tiene norma $j$ a lo sumo $C_j|x-y|^{1/2}$, separando celdas parciales por linealidad. En las mallas diádicas de un compacto el máximo de los incrementos vecinos tiene norma $j$ a lo sumo $C_j 2^{-k(1/2-1/j)}$ en nivel $k$, sumable si $j>2$. Así se identifica el browniano bilateral en la topología uniforme local para toda sucesión determinista de pendientes convergentes. La curvatura cuantitativa usará directamente (3).

**Comprobación de [107].** El redondeo aleatorio allí es exacto a premios enteros, pues la parte positiva es afín entre enteros. El signo de la media de $J$ es $-pd$ y su varianza $d\chi$. En (780) el mismo ruido del intervalo permanece libre al integrar cada comparación y la suma de $O(n^{1+\tau})$ errores da (781). En §4 los ortantes inferiores cuestan $C(1+m^{3/2})n^{-\tau/8}$, y el número de términos tras inclusión y exclusión es a lo sumo $(4m^2)^m$. Con $m\asymp a_0\log n/\log(2+\log n)$ y $a_0$ pequeño, el error de acoplar etiquetas es de orden de potencia. La cota exponencial citada en el original es (559) tras (599). Si se trabaja sólo con la redacción actual de (13.1), alcanza la cuarta norma para las etiquetas exteriores, a coste $O(m^{-2})$ por Cauchy. Para el máximo de las oscilaciones de las $O(m)$ celdas se usa (13.1) con $p=\max(4,\log(2+m))$ y $m^{1/p}=O(1)$, a coste $C(\sqrt{p/m}+p^2/\sqrt n)$. Esto basta también para (779).

## 3. Comparación escalar y curvatura de la media gaussiana

Doy una variante corta que conserva la opción cualitativa y la sumable. Combina la derivación de [108] con el piso de [PA] a **un solo radio fijo**. El recorte de los sitios sirve para derivar en el precio. Para el piso se recorta sólo la deriva, conservando todos los sitios.

**Media exacta y localización.** Para paso real $H>0$ pequeño fijemos
$$
 B=H^{-1},\qquad n=B^2,\qquad u=U(q,H),\qquad T=n/u,\qquad
 m=\lfloor Tc(q)\rceil,\qquad y_i=i/n.
$$
Por (620), $B=\sigma_T(q)$, $n=w_T(q)$. En una losa ordinaria hasta $T$ sean
$$
 A_i=\frac{H_{0,T}(i,m)+q(m-i)-Tv(q)}B,\qquad
 Q_H(z)=\frac{v(q+Hz)-v(q)-Hzc(q)}{Hu}.
$$
La posición $m$ es viable por espera y hay finitas posiciones viables casi seguramente por el cono. Para $p=q+Hz$, la identidad de media de §1 da
$$
 Q_H(z)=\mathbb E\max_i\{A_i+Z_p(i)/B-zy_i\}+z(m-Tc(q))/n. \tag{4}
$$
En efecto el máximo es $(h_m(T)+qm-Tv(q))/B$ y $T/B=1/(Hu)$. No hace falta un acoplamiento de equilibrios para precios distintos.

Para $s=0,\pm4$,
$$
 \max_i(A_i-s y_i)
 =\frac{W_T(q+sH;m)-Tv(q+sH)}B+Q_H(s)+s(Tc(q)-m)/n .
$$
El primer término tiene todas las normas fijas uniformes por §1 y el segundo está acotado por integración de las secantes. Por tanto $A_i\le V-4|y_i|$ y hay un ganador $I$ con $A_I=D_0$ y $4|y_I|\le V-D_0$, donde $V\ge0,D_0$ tienen tales momentos. Para $P_i=Z_p(i)/B$ o $\gamma\mathcal W(y_i)$, $\gamma=\sqrt{\chi(q)}$, el exceso $J=\sup_i(|P_i|-|y_i|)^+$ también tiene esos momentos. En la corona $2^j\le |y_i|\le2^{j+1}$ su momento de orden $l$ cuesta $C_b2^{j(l-b/2)}$ por el máximo de orden $b>2l$. El radio uno está cubierto por §1. En una oferta con deriva $-z d(y_i)$, $|z|\le1$, $|d(y)|\le|y|$, hay techo $V+J-2|y_i|$ y piso en $I$ de $D_0-J-2|y_I|$. El máximo y el radio de todos los ganadores tienen todas las normas uniformes. Restringir a $|y_i|\le L$ y agregar la constante $-L$ en el sitio cero cuesta $O_{l,b}(L^{-b})$ en norma $l$ para cada $b$ fijo. El cambio exige que salga algún ganador o que el máximo sea menor que $-L$, y su módulo no supera el módulo del máximo más $L$. Esto prueba la estimación por Markov y Cauchy.

Con $\mathcal W$ independiente de la losa definamos
$$
 M(z)=\max_i\{A_i+\gamma\mathcal W(y_i)-zy_i\},\qquad
 f_H(z)=\mathbb E M(z),\qquad
 e(H)=\sup_{q,\ |z|\le1}|Q_H(z)-f_H(z)|.
$$
Dada la losa, usar en (3) el parámetro $N=\lceil n\rceil$, $L=n^\tau/2$, sitios viables del recorte con premios $B(A_i-zy_i)$ y la constante $-BL$ en cero, combinando premios repetidos. Dividir por $B$ y usar escala browniana da coste $O(n^{-\tau/4})$. Cambiar $\sqrt{\chi(p)}$ a $\gamma$ cuesta $C\sqrt L H^{d_0}=O(n^{(\tau-d_0)/2})$ por (776). Retirando los recortes y el redondeo queda
$$
 e(H)\le C H^\eta,\qquad \eta=\tau/2>0 . \tag{5}
$$
En la versión cualitativa se fija $L$ antes del límite. El máximo restringido menos su valor al perfil nulo es 1-Lipschitz y acotado en módulo por la norma del perfil. Los segundos momentos permiten truncarlo con error uniforme $C_L/D$ al nivel $D$. La convergencia de leyes para pendientes móviles y el ajuste dan convergencia uniforme de expectativas para estos tests truncados por red finita en un compacto de ajuste. Se extrae una subsucesión con $q$ convergente si fallase la uniformidad, luego $D,L\to\infty$. Así $e(H)\to0$ sin tasa.

**Derivadas superiores.** Sea $M_L$ la restricción en sitios con la constante anterior, $f_{H,L}=\mathbb E M_L$. Para $R\ge L$ y $W_R=-(\mathcal W(R)-\mathcal W(-R))/\gamma$ se cumple
$$
 f_{H,L}(z+t)=\mathbb E[M_L(z)\exp(tW_R-Rt^2/\gamma^2)].
$$
Se verifica completando el cuadrado en una normal de varianza $2R/\gamma^2$ y usando $\operatorname{Cov}(\gamma\mathcal W(y),W_R)=-y$ en $[-R,R]$. La oferta constante tiene coeficiente cero. La derivada de orden $j$ del multiplicador en $t=0$ tiene segunda norma $C_j(2R/\gamma^2)^{j/2}$ por escala normal. A radio fijo se deriva bajo la esperanza por los momentos exponenciales de esa normal y Cauchy. Con $R=2L$ común a ambos radios,
$$
 \sup_{|z|\le1}|f_{H,2L}^{(j)}(z)-f_{H,L}^{(j)}(z)|
       \le C_{j,b}L^{j/2-b}
$$
por la segunda norma del error de recorte. El radio inicial fijo tiene derivadas acotadas por la misma fórmula. La suma diádica controla $f_H$ y sus derivadas de todo orden fijo uniformemente en $|z|\le1/2$.

**Piso sin dos ofertas prescritas.** Ahora $d_L(y)=\max(-L,\min(L,y))$ y $F_L(z)=\mathbb E\max_i\{A_i+\gamma\mathcal W(y_i)-z d_L(y_i)\}$ sobre todos los sitios. Por localización $\|F_L-f_H\|_{\infty,[-1,1]}\le C_bL^{-b}$. La segunda diferencia sin dividir de $Q_H$ en $-1,0,1$ tiene piso $d_*>0$ por (619). Elegir primero $L$ fijo grande y luego $H$ pequeño deja para $F_L$ un piso $d_*/2$.

Al proyectar el browniano sobre $N=-\gamma(\mathcal W(L)-\mathcal W(-L))/(2L)$, de varianza $\rho^2=\gamma^2/(2L)$, se obtiene $\gamma\mathcal W(y)=-N d_L(y)+W_*(y)$ en toda la recta. El residuo y la losa son conjuntamente independientes de $N$. Por tanto $F_L$ es la convolución de una convexa $L$-Lipschitz con la densidad normal $\varphi_\rho$. Su segunda derivada es $\varphi_\rho*\nu$ para una medida positiva de masa a lo sumo $2L$, la variación de la pendiente de aquella convexa. En $|z|\le1$, el cociente $\varphi_\rho(z-s)^2/\varphi_\rho(-s)$ está acotado en $s$ uniformemente en $q,H$ al ser $L$ fijo y $\chi$ acotada y separada de cero. Cauchy da $F_L''(z)\le C_L\sqrt{F_L''(0)}$. El promedio triangular de esta derivada es la diferencia de paso uno, por lo cual $F_L''(0)\ge d>0$.

Se puede pasar directamente a $f_H$. En una muestra, con $a_i=A_i+\gamma\mathcal W(y_i)$, pongamos
$$
 D(s,t)=\max_i\{a_i-sd_L(y_i)-t(y_i-d_L(y_i))\}.
$$
Ambos coeficientes son no crecientes en $y_i$. Por ello
$$
 D(z,z)+D(0,0)\ge D(z,0)+D(0,z).
$$
Para $z\ge0$ se asigna al primer máximo izquierdo el menor de los ganadores derechos, y para $z<0$ el mayor. Se asigna el otro al segundo máximo. Sumando en $z,-z$ y usando convexidad de $D(0,\cdot)$, la segunda diferencia centrada de $f_H$ domina la de $F_L$. Todo es integrable por localización. Dividir por $z^2$ y enviar $z$ a cero prueba
$$
 f_H''(0)\ge d,\qquad \sup_{|z|\le1/2}|f_H^{(j)}(z)|\le C_j . \tag{6}
$$
Así se obtiene (PA7) sin pasar al límite en derivadas de las derivas recortadas. La versión de [PA] por diferencias hacia adelante también cierra, pues $a=L^{-6}$ y $j\le4$ dan $a^{-j}L^{-28}\le L^{-4}$ y $aL^{(j+2)/2}\le L^{-3}$. En [108] (788) es consecuencia válida de (640) con $n=B^2$ entero. Si se conserva esa prueba, basta incluso $A_{\pm2n}\ge-C$ con probabilidad conjunta fija por (622), acceso y unión.

## 4. Dos parábolas y regularidad clásica

Sea $h\downarrow0$. Para la versión cualitativa tomemos
$$
 \epsilon(h)=h^2+\sup_{0<H'\le\sqrt h}e(H'),\qquad
 r=\epsilon(h)^{1/4},\qquad H=h/r\le\sqrt h .
$$
Entonces $r\to0$ y $e(H)\le r^4$. Bajo (5) puede usarse directamente $r=h^{\eta/(4+\eta)}$ y $e(H)\le C r^4$.

**Tangentes.** En $|x|\le1/4$ las secantes de $Q_H$ a distancia $r^2$ encierran $Q_H'(x)$ por convexidad. El error respecto de $f_H'(x)$ es a lo sumo $2e(H)/r^2+C r^2=O(r^2)$ por (6). Para $|z|\le D$ fijo,
$$
 Q_H'(rz)-Q_H'(0)=r z f_H''(0)+O_D(r^2),\qquad
 Q_h'(z)=\frac{Q_H'(rz)-Q_H'(0)}{Q_H'(r)-Q_H'(-r)}
         =z/2+O_D(r).
$$
El denominador es $2r f_H''(0)+O(r^2)$ y tiene piso de orden $r$ por (6). Integrando desde cero, $Q_h(z)=z^2/4+O_D(r)$.

Para la forma dual definamos $c=c(q)$, $u_h=U(q,h)$ y
$$
 G_h(x)=\frac{g(c)-g(c+u_h x)-q u_h x}{h u_h}.
$$
La dualidad exacta da $G_h(x)=\sup_z\{xz-Q_h(z)\}$ al sustituir $p=q+hz$. Para $|x|\le D$ las derivadas de $Q_h$ en $\pm(2D+1)$ encierran estrictamente $x$ cuando $h$ es pequeño. El único maximizador $z_*$ es interior por convexidad y crecimiento estricto de $c$, y $z_*=2x+O_D(r)$. De $R=-g'$ se sigue $G_h'(x)=(R(c+u_hx)-q)/h=z_*$. En resumen, en $C^1([-D,D])$,
$$
 Q_h(z)=z^2/4+O_D(r),\qquad G_h(x)=x^2+O_D(r). \tag{7}
$$
En una duración $T$ tal que $Th^2 u_h=1$, un desplazamiento transversal $x\sigma_T^2$ produce así una corrección de forma $-x^2+o(1)$ en unidades $\sigma_T$. Esto fija el signo y ambos factores de las parábolas antes de identificar $v''$. Ninguna igualdad divide por $c$.

**Magnitud clásica de la curvatura.** Sea $A_h(q)=[v(q+h)+v(q-h)-2v(q)]/h^2$. Para $1/2\le l\le1$, con una misma $H$ para todos los radios,
$$
 \frac H{U(q,H)}A_{lh}(q)
 =\frac{Q_H(lr)+Q_H(-lr)-2Q_H(0)}{(lr)^2}
 = f_H''(0)+O(r^2).
$$
Se usaron (6) hasta orden cuatro y $e(H)=O(r^4)$. Luego $|\log A_{lh}-\log A_h|\le C r^2$ uniformemente en $q,l$. Si $\sum_j\sqrt{\epsilon(2^{-j})}<\infty$, se suma en mitades y una última razón intermedia. Los logaritmos convergen uniformemente, acotados por compacidad y positividad a radio inicial fijo. Se obtiene $A_h\to A$ continua entre dos constantes estrictamente positivas. La función
$$
 P_h(t)=h^{-2}\int_0^h[v(t+s)-v(t-s)]\,ds
$$
satisface $P_h'=A_h$ y converge uniformemente a $c$ por continuidad uniforme de $v'$. Integrando queda $c'=A=v''$ clásicamente. Con (5) la suma es geométrica y $\|A_h-A\|_\infty=O(h^\alpha)$, $\alpha=2\eta/(4+\eta)$. Como $c$ ya es Lipschitz en el compacto ampliado, $\|A_h'\|_\infty\le C/h$. Tomando $h=|p-q|^{1/(1+\alpha)}$ se obtiene $A$ Hölder con exponente $\beta=\alpha/(1+\alpha)>0$. La inversa de $c$ es localmente Lipschitz y diferenciable con $R'(c(q))=1/A(q)$. En consecuencia $g''(c(q))=-1/A(q)$ es localmente Hölder, con piso para su módulo. Los compactos ampliados permiten derivar en los bordes del compacto original. Esto prueba (782).

El exponente más fuerte de [108] §§4–5 es compatible con (6). Las ponderaciones de interpolación cancelan los errores pares de orden $2$ hasta $2k-2$ tras dividir por el paso al cuadrado. Con $b=\omega/(k+1+\omega)$ se cumple $2(1-b)\omega-2b=2kb$, y la cota logarítmica vale incluso con pesos de signo mixto por el piso uniforme en (6). La identificación distribucional es válida al pasar las diferencias al test. En el argumento de oscilación, la contracción requerida es $(C_k'/M_1)(1+2kM_1)^{2kb}<1$, posible porque $2kb<1$. Para la mera existencia de algún exponente positivo basta la versión sin pesos de arriba.

**Prueba de necesidad de distinguir conclusiones.** La convergencia cualitativa de las tangentes y la duplicación solas no determinan la amplitud. En el ejemplo de [PA] §6, $a(x)=2+\sin(\log\log(\mathrm e^2/|x|))$, $c(x)=\int_0^x a(t)\,dt$, $v'=c$, la media de $a$ sobre $[0,h]$ es $a(h)+O(1/\log(\mathrm e^2/h))$ por el cambio $x=ht$ y la integrabilidad de $|\log t|$. En particular $c(h)/h$ oscila en la vertical. Para centros a distancia $\le2Dh$ del origen sirve el mismo cálculo con $|t|\le3D$. Más lejos, la oscilación en radio $Dh$ es $O_D(1/\log(\mathrm e^2/h))$ por la cota de $|a'|$ en $|x|\ge Dh$. Así se mantienen las tangentes normalizadas. Este ejemplo sólo refuta la inferencia determinista sin control acumulable. En BD se dispone de (5).

## 5. Comprobación de las fórmulas (791)–(801)

1. **(793)–(795).** Con $a(q)=v''(q)$, integrar dos veces el módulo Hölder de $v''$ y $g''$ produce los restos $O_K(|h|^{2+\beta})$, $O_K(|x|^{2+\beta})$ y los signos indicados. La paridad y $c(0)=0$ dan (794). La exclusión previa de la faceta es (517), anterior a esta prueba. De $U(q,h)=2a(q)h+O_K(h^{1+\beta})$ y $\sigma_T^3/T=U(q,h_T)/h_T$ se obtiene primero $\sigma_T\asymp T^{1/3}$ y después el error relativo $O_K(T^{-\beta/3})$ en $\sigma_T=(2aT)^{1/3}(1+O_K(T^{-\beta/3}))$ y $w_T=\sigma_T^2$.
2. **(796)–(797), (791)–(792).** La ventana $A T^{2/3}$ cabe en $A_0 w_T$ con $A_0$ uniforme. Las tres lecturas y el ancla $x_0=y-\lfloor Tc(q)\rfloor$ son exactamente las de (622)–(623). El piso condicional de varianza es promediado en la entrada y la afirmación en conjuntos de entradas de alta probabilidad es de primera norma. El sesgo de recta y semilla es (661) y su consecuencia para $H^+$, con déficit de signo positivo respecto de la tangente. El tránsito estacionario tiene sesgo cero por (37). Para el plano a $1\le T\le T_0$, una copia sin marcas en cero y otra con al menos una difieren en al menos uno. La identidad con dos copias da piso $e^{-T}(1-e^{-T})$, uniforme en ese intervalo. El cono da el techo. Los momentos de orden superior justifican la convergencia de momentos en subsucesiones convergentes, para ambos centrados.
3. **(798).** Con $z=(y-x-Tc)/T^{2/3}$, el argumento de $g$ es $c+zT^{-1/3}$. Tras sumar $q(y-x)$ se cancela el término lineal y, al dividir por $T^{1/3}$, queda $-z^2/(2a)+O_{K,A}(T^{-\beta/3})$. El acceso falla con probabilidad exponencial por (10) en un compacto de direcciones estrictamente interior. También se deduce directamente de la frontera de Poisson de [001]. El núcleo crudo sólo admite la conclusión en ley extendida. Los momentos se refieren a $H^+$.
4. **(799)–(800).** [092] §§4–5 permite la misma elección extrema en todos los destinos y una edad previa arbitraria determinista de la recta. Por (668)–(670) y $w_T\asymp T^{2/3}$ se obtienen los momentos de la posición, la cota $C|J|T^{-2/3}$ y la varianza de orden $T^{4/3}$ a tiempos grandes. En torno a la media el intervalo de radio $\delta T^{2/3}$ tiene masa $\le C(2\delta+T^{-2/3})$. Para cualquier intervalo abierto de la variable normalizada, pasar al límite da masa a lo sumo su longitud por una constante. Cubriendo por abiertos resulta densidad acotada. Por consistencia de prefijos en equilibrio bilateral, $A_n>T$ equivale casi seguramente a orígenes distintos al corte determinista de edad $T$. (671) se vuelve (800) con la extensión por uno de (654) para tiempos acotados. El orden $n^{3/2}$ es una escala de distribución. La cola inferior $d nT^{-2/3}$ para $T$ grande implica de hecho $\mathbb E A_n=\infty$ para $n\ge1$.
5. **(801).** El sistema $\ell^2=2as$, $\ell\chi=2s^2$ tiene la única solución positiva $s^3=a\chi^2/2$, $\ell^3=2a^2\chi$. A desplazamiento $\ell zT^{2/3}$ y duración $tT$ el término de forma dividido por $sT^{1/3}$ es $-z^2/t+o(1)$ y la varianza espacial normalizada tiende a $2|z|$ por (775). La normalización por secantes usa $b=(\chi/2)^{1/3}$ y $b^2$ como factores horizontal y vertical, pues $b(2a)^{2/3}=\ell$ y $b^2(2a)^{1/3}=s$. Las comparaciones son locales uniformes, también para $t$ en compactos de $(0,\infty)$, sin incluir el borde de pendientes.

## 6. Orden lógico y fuentes primarias

La igualdad de medias (4), la comparación (3), el piso (6), las tangentes (7) y la curvatura clásica se demostraron sin extraer campos. La identificación de los incrementos del equilibrio en §2 usa las mismas respuestas de BD, sin invocar el horizonte del paisaje. La sola tasa de (779), incluso sobre un compacto fijo, no justifica por sí misma (PA10). La tasa usada en (5) procede de (3). La lectura cualitativa de [PA] exige convergencia a pendientes móviles, que sí suministra §2. Una hipótesis de convergencia a lo largo de una única sucesión sin sus vecinos, como la versión más general de [112], no se puede sustituir sin prueba en este razonamiento.

**Transferencia posterior.** Con $H=1/\sigma_T(q)$ y $\lambda=\sigma_{tT}(q+zH)/\sigma_T(q)$, la ecuación de escala es
$$
 t\lambda^{-2}[Q_H'(z+1/\lambda)-Q_H'(z-1/\lambda)]=1.
$$
Para $\lambda$ en un compacto positivo el lado izquierdo converge a $t/\lambda^3$ por (7) y es estrictamente decreciente. Probar $(1\pm\epsilon)t^{1/3}$ justifica (PA11) uniformemente para $t$ en compactos positivos y $z$ acotado. Con $p=q-u/B$, $B=\sigma_T(q)$, $n=B^2$, $j=\lfloor c(q)tT+ny\rfloor$, la referencia de origen a precio $p$ es $n(y-tQ_H'(-u))+O(1)$. La salida corregida desde la entrada estacionaria anclada en cero tiene media normalizada exacta
$$
 tQ_H(-u)+u(j-c(q)tT)/n \longrightarrow tu^2/4+uy.
$$
Tiene momentos uniformes por (14.8) y (13.1) al cambiar el ancla. La cota de orígenes de (14.8) basta en el corte inicial para listas finitas. En un compacto la independencia de entrada y losa y (657) permiten pasar al máximo del límite de [091]. Para retirar la restricción, a $q\pm k/B$ la corrección de regreso al centro $q$ es $tQ_H(\pm k)\mp k(y-x)+O(k/n)$. En (655) se usa la punta final, acotada sobre el compacto de destinos en las coordenadas del precio desplazado por (PA11) y (7). El techo $V-k|x-y|$ pasa al límite agotando los orígenes con el mismo control de momentos. Con $k>|u|$ y el piso en la diagonal hay máximo sobre compactos aleatorios y continuidad en el destino. Los incrementos de salida reanclados tienen la ley de la entrada por estacionariedad, y el redondeo de una fila cuesta $o(1)$ por (13.1). Así queda (PA12).

En [113] §3, tras cambiar a unidades $b n,b^2 B$, la varianza browniana es $\chi b/b^4=2$. La deriva original $2ub$ da $2u$ reescalada y flujo $u^2$. Para la duración $S=dT$ y separación $m$ de esquinas, tomar $z=2bm$ a paso $1/\sigma_S(q)$. El eje se desplaza en $bm+o(1)$ en unidades $\sigma_S^2$ y (7) deja en las verticales reescaladas la corrección $-m^2-2m(y_0-x_0)+o(1)$ de (833). Se fija primero cada $d,m$. El radio final de las consultas centradas está acotado independientemente de ambos. La ley en las cuatro coordenadas requiere aún los argumentos posteriores de comparación. Ninguno de ellos se necesita para (791)–(801).

**Cotejos externos.** Se verificaron los enunciados siguientes en las versiones enlazadas el 15 de diciembre de 2026.

* [J. Mecke, 1967, Satz 3.1, fórmula (3.1), p. 43](https://link.springer.com/content/pdf/10.1007/BF00535466.pdf#page=8) y [Last y Penrose, versión de 21 de agosto de 2017, teorema 4.1, (4.2)](https://stoch.math.kit.edu/img/Last/lastpenrose2017.pdf#page=39) permiten un integrando medible no negativo que depende de toda la configuración. La intensidad es conteo por Lebesgue, $\sigma$-finita. Para $\Phi$ de signo variable se separan las partes, integrables por (750). Puede fijarse la entrada independiente antes del recinto. En volumen finito la inserción también resulta de condicionar en el número de puntos y distinguir una de las posiciones uniformes. La identidad no confiere a un corte seleccionado la ley ordinaria de sus gradientes.
* [Fluctuations and curvature in planar first-passage percolation, archivo 20261213T145302Z](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex), líneas 2812–2847, 2849–3025, contiene el antecedente de acortar huecos, la suavización normal y la comparación de segundas diferencias. El modelo de aristas de esa fuente es otro. No se importó como lema de BD ninguna de sus estimaciones.
* [Dauvergne, Ortmann y Virág, The directed landscape, v7, definición 10.1 y lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=53), [proposición 10.6 y teorema 10.9](https://arxiv.org/pdf/1812.00309v7#page=58) sustentan la composición simultánea, simetrías, independencia por intervalos, control parabólico (834) y existencia en la referencia de [113]. El [teorema 1.5](https://arxiv.org/pdf/1812.00309v7#page=7) tiene abscisa $s+2xn^{-1/3}$, fila $-\lfloor ns\rfloor$, centro $2(t-s)\sqrt n+2(y-x)n^{1/6}$ y error multiplicado por $n^{1/6}$ convergente en compactos en el acoplamiento. Son datos de la referencia empleada después de (PA12).
* [Busani, Seppäläinen y Sorensen, v8, teorema 2.1](https://arxiv.org/pdf/2203.13242v8#page=7) da la invariancia conjunta del horizonte en el mismo paisaje al restar los niveles de salida en cero, con independencia inicial del paisaje. La [definición D.1, (D.1) y observación D.2](https://arxiv.org/pdf/2203.13242v8#page=63) dan varianza dos y deriva $2\xi$, y la transformación anclada usada en (856). El flujo de la referencia en (829) precisa además el argumento de aditividad y recorte de [113] §4. En BD el flujo viene directamente de (37) y (7). No se invoca la caracterización de [116] §5.

## 7. Versiones y huellas

[001], [002], [007], [010], [013] son v2 del 14 de diciembre. Las restantes notas de avances citadas son v1 del 15 de diciembre. [PA] v1 menciona para el capítulo 13 una huella inicial que empieza por `b38eb503128c`. El ejemplar consultado empieza por `5f89e2ed2950` y contiene (13.1)–(13.2) con el alcance necesario. El capítulo 14 conserva el prefijo citado en [PA]. Siguen las huellas SHA-256 de los textos principales, de los insumos consultados y de las notas cuya interfaz se comprobó. La inclusión de una huella no implica certificación integral de la nota.

```text
94519088611d4be071db68831ace75e4dcee6bbf6580f2d515ffd710ce63a622  avances/001_insercion.md
5157999baea632b478ececb184f11994d6dd8538089fe5af3c63f03c2f6998ab  avances/002_afin.md
43e15dbe86d2bc7455f5c01e19b84f91b0e52070f0c3e4acdf73ea20a77d5eb1  avances/007_equilibrio.md
7c4df209cc28a3534b40b2a9038b8d46819688957e4c0c685ffbadf74d3cfab9  avances/010_semilla.md
8d563db27a39860aac4319af413073ac47ee260c9f22cf078488808c814dea71  avances/013_penalizacion.md
c010275bc6a3496ab7db1b867c12f56928a853218d283004efb876a8dcd42fff  avances/082_hueco.md
40556fa5082151b83439a4def28e92468c433dc2bf1c51b9d628e743a81e57c2  avances/084_cuerdas.md
0ad31ebfee758e99e17c4edc71556cd327ce00128c3ee67a65f7f4880608773b  avances/085_exterior.md
afea61b220317df0201aae9dc8b1d332913658daf64bdb6d939e13d1eba6dca5  avances/086_activacion.md
72c3cfabda149795e0bc63545c6d3541fe661d525f810de1b79b38889b5d3ef9  avances/087_pares.md
a4dd657f7914263f7434afad2161cd1001ec834228c534b76e9cf426b47481b4  avances/088_duplicacion.md
0f961d245fb16738ef5f949955df0c12a14ddb4eb0cf328c959fa1d035d0e5da  avances/089_fijacion.md
4416067dfbe2d97cda317a2ea18996783a68b4f2afd5427386025aab62e4be63  avances/090_ganancia.md
25cdf6a43ba765d90544e24a13fd9e2cf97d708f993cce9127c156e4ca4213ef  avances/091_tramos.md
96f11827c1757968bd1bbd72daca4102b99129257584ac70fe1c01fed38d7660  avances/092_ramas.md
066ea65490b283701d3416f8388897ac118cff348003105c1d63715ebfd3239d  avances/102_respuesta.md
7b05493543de44aafb071a8196fc84ff99d4aa7da2327056bf36f6cb580aa3dc  avances/103_transferencia.md
98db7fb479d86b7a7114d30067a3869feace5884b4c16838e0ffaacba84ee031  avances/104_marcadas.md
e71ed805d5592956401a8270d042a00f6f27b2f72f1acd8cd0022e41b162918d  avances/105_anillos.md
bcc8e13ebf000c9bd52c31f6e08deb02cbe0170216f0f83ee5955169db0b670a  avances/106_compresibilidad.md
b2808a4717a6ddf6b3ce086bf9845aa3dff308eabbf0ac258f97c1126968b0c6  avances/107_browniano.md
fea7e2e40c492d2c9374c8709464b51bc47f5f5c6433397cb4b672af4b42bd0f  avances/108_curvatura.md
c70330127fcdeca1abc284492aa58a1bcf606f90f57cb6e96018f6a53e1342a1  avances/109_exponentes.md
27809e55692e5151704494ae7bf3734fd286d6b5b203aa2f0094d12ea1d5fd0f  avances/112_tangente.md
09b08980bc1f3dfeab37f613771b10920f811f5812a279447ea4db2432e6a12d  avances/113_referencia.md
452196cf6885bcd22db189d823915d77ccc49eab51f48a13625bcd2a41aca1b4  avances/114_corrientes.md
a321b4cfdd2b8af86528c573bb2feb958d7be1f41b259e92f3ad1633cd8f4016  avances/115_barreras.md
dfe97bfe40ef8566f34eaa48bdd9190cf81ceee68406870dfe4c68185eba7f4d  avances/116_transicion.md
29cdf009049ef91ed7d9662748541f4cae0fb31274b3184c32b58940b26cf312  avances/117_horizonte.md
261d03a1dce1c998287b9a3c126eee7982fe35b5ed495be9de12d4ccd55f4404  avances/118_identificacion.md
5f89e2ed29502e9772365cda3b03e94a87d3624ffe031107a75038703f4f0b6f  prueba_kpz/capitulos/13_raiz.md
1ee0a1d3db66f1e0a7d43ceb5a2afdfbda0e15fc1e30043b94327cee1892233b  prueba_kpz/capitulos/14_cruce.md
ff296644b1ab622a952923ab7636fb87ca701e75467bb9290dd592fd053e0c85  prueba_kpz/fuentes/paisaje_adaptado.md
```
