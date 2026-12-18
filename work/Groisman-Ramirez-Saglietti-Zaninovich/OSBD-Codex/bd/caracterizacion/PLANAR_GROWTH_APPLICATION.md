# Aplicación a los dos manuscritos de Planar Growth

**Alcance verificado.** El corolario 7.4 del [artículo congelado, p. 15](estable_v1/identification.pdf) reemplaza directamente el párrafo «Pass from individual profiles to the field» de la p. 19 de [U](fuentes/universality.pdf). Alcanza con las conclusiones anteriores que se precisan abajo. También se puede usar la demostración independiente para operadores del [teorema 8.1](operators.pdf), aunque para un núcleo el corolario es más directo. El problema del lema 3.2 de Dauvergne y Zhang no es una premisa de estas implicaciones.

Esta verificación no certifica la comparación de las secciones 5–6 de U ni los argumentos de deposición anteriores a la sección 33 de [D](fuentes/deposition.pdf). No he tomado como comprobación propia los rótulos de estado ni los informes de terceros mencionados en la primera página de los borradores.

## Material y convención

| Sigla | Copia privada del 15 de diciembre de 2026 | Lectura y localización |
|---|---|---|
| U | [An invariance principle for planar growth](fuentes/universality.pdf), 23 páginas | Texto íntegro, en particular §§1–3, 5–7 y 8.4 |
| D | [Ballistic deposition and the directed landscape](fuentes/deposition.pdf), 92 páginas | Presentación y resultados, pp. 1–3, final del §32 y §33 completo, pp. 89–91 |

Se conservaron [las dos huellas SHA-256](fuentes/SHA256.txt). Son las copias recuperadas de Descargas. En este documento «depende» se refiere a la estructura lógica de esas versiones. Una afirmación que no requiere la caracterización sigue requiriendo sus propios insumos. La referencia es el [paisaje de Dauvergne, Ortmann y Virág v7](https://arxiv.org/pdf/1812.00309v7), con parábola $-(x-y)^2/(t-s)$, altura de escala $(t-s)^{1/3}$ y espacio de escala $(t-s)^{2/3}$. La primera coordenada espacial es el origen.

## Sustitución exacta, lista para insertar en U

> For each rational duration $T>0$ the preceding paragraph gives equality of output laws on every nonempty finite rational spike profile, with one profile used at a time. The space-time translation invariance of $P$ and of the directed landscape gives the same assertion on every rational time interval. The limit $P$ is continuous on $D$. Its sheets on any finite collection of separated intervals are jointly independent by the first hypothesis and the deterministic change of coordinates (3.4). Composition (2.3) yields the reverse triangle inequality on the countable rational data, including the translated intermediate sites. The single-profile characterization (Theorem 1.1 of *A characterization of the directed landscape from single-profile transition laws*) identifies the rational array. Continuity gives the stated equality of laws on $C(D)$.

La referencia al teorema 1.1 en ese párrafo es al artículo autónomo, no a la numeración de U ni de DZ. Si se parte de (6.3), los corolarios 7.3–7.4 permiten reemplazar también los pasos de extracción de las pruebas deterministas de la proposición.

## Comprobación de las hipótesis

1. **Subsucesión y topología.** U §1.1, hipótesis 1, supone tightness en $C(D)$, con $D=\{(x,s,y,t):s<t\}$ y topología uniforme en compactos. En cada subsucesión convergente, las evaluaciones en listas finitas son continuas. La convergencia de los tests acotados Lipschitz implica la invariancia de la ley por traslaciones comunes. La independencia asintótica exigida compara una **familia finita** con el producto de todas sus marginales. Pasa al límite en cada lista y luego a las hojas por el álgebra de cilindros en un denso. La independencia por pares no alcanzaría. La ley del perfil propuesto se mantiene independiente del campo al pasar al límite porque el perfil de la hipótesis 4 se toma independiente desde el inicio.

2. **Corte.** Para tiempos y extremos fijos, el funcional de suma y máximo con $|z|\le A$ es continuo en los campos. El evento de error absoluto $>\epsilon$ es abierto. Por Portmanteau, (1.3) de U controla la probabilidad del error límite al enviar después $A\to\infty$. El máximo truncado crece a un supremo y converge en probabilidad al valor directo, por lo que hay igualdad casi segura. El control lineal de U (2.2), a duración fija en las dos orientaciones, da confinamiento para extremos en compactos y convierte el supremo en un máximo continuo. El orden en U (1.2) es una propiedad espacial adicional. La desigualdad triangular temporal necesaria viene de (2.3). Al introducir la normalización basta intersectar sucesos de probabilidad uno para la imagen de los datos racionales, aunque sus coordenadas originales sean irracionales.

3. **Perfil y unidades preliminares.** En U §2 la predicción (1.9) da la propiedad de martingala espacial y (1.8) a la invariancia con anclaje (2.4). La variación acotada de diferencias de dos salidas en una misma hoja y la identificación del corchete son insumos de la Proposición 2.3. Su conclusión da $R\overset d=cB$, con $B$ bilateral anclado de tasa de varianza dos, $c=\sqrt{D/2}>0$. U §3 usa $S=K/c$ para el límite de los puntajes preliminares. La Proposición 3.4 identifica $g(a)=g_0+g_1a+\kappa a^2/4$ con $\kappa=2g''(0)>0$. Los cuatro números $c,\kappa,g_0,g_1$ son constantes de la **ley límite** en esa subsucesión, fijas para todas las duraciones. No se eligen mirando una realización.

4. **Transformación (3.4).** Se tiene
\[
 P_{s,t}(x,y)=S_{s/\kappa,t/\kappa}
 \left(x-\frac{g_1s}{\kappa},\, y-\frac{g_1t}{\kappa}\right)
 -\frac{g_0(t-s)}{\kappa}.
\]
La aplicación temporal es creciente. Un corte $u$ usa la misma variable $z-g_1u/\kappa$ en ambos factores. El término determinista es aditivo y la división por $c>0$ conserva el máximo. Por tanto hay independencia conjunta y composición. Una traslación temporal de $P$ equivale a una traslación común, espacial y temporal, de $K$. El signo del desplazamiento produce la contribución $-ag_1t/\kappa$ que cancela el término lineal de $g$. El control superior de (2.2) se transforma, en cada compacto de destinos, en $C-b|x|$ con $b>0$. El paisaje de referencia se denomina $Q$ en U §4.

5. **Insumo de la comparación.** U §5 compara observaciones alternadas y §6 integra la longitud admisible de traslaciones. La estimación uniforme (6.2) a paso $h=T/n$ cuesta $n\,O(h^{21/20})=o(1)$ para $T$ fijo y da (6.3) con las igualdades de extremos de U. La p. 15 fija $T>0$ arbitrario. El parámetro de pérdida $d$ y las cotas de las densidades pueden depender de $T$. La caracterización no requiere uniformidad respecto de $T$ ni permite extrapolar por traslación desde una sola duración. No se toma como premisa ninguna independencia entre dos salidas en el mismo medio.

6. **De (6.3) a una entrada.** Para $Y=P_{0,T}B$ o $Q_{0,T}B$, el integrando es
\[
 \ell_{L,-V}(Y,B)=\big[-\sup_y(V(y)+Y(y))-\sup_x(L(x)-B(x))\big]_+ .
\]
Las barreras se preparan independientemente, con partes ancladas de densidad acotada respecto de $B-d|\cdot|$, desplazamiento inferior aleatorio de densidad acotada y soporte compacto y superior constante. En el espacio de funciones sublineales con el peso $1+|x|$, el movimiento browniano anclado tiene soporte pleno. Las bolas decrecientes de radio positivo dan densidades admisibles en cada uso de (6.3). Una uniforme estrecha sirve para el desplazamiento inferior. La pérdida lineal y la sublinealidad uniforme confinan los supremos. Evaluar a cero da dominación integrable. Se alcanzan así barreras deterministas. Los perfiles con picos de U p. 19 producen
\[
 H(a)=\mathbb E[-U_*-\max(a,V_*)]_+,\qquad
 -H'_+(a)=\mathbb P(U_*<-a,\ V_*\le a)
\]
para $U_*=\max_j(v_j+Y(y_j))$ y $V_*=\max_i(l_i-B(x_i))$. El signo estricto corresponde al extremo del positivo y el débil al empate del máximo. El cociente incremental está acotado por uno. En $a=0$ se obtiene **igualdad** de todos los rectángulos mixtos que determinan la ley de $(B,Y)$, incluso con átomos. Luego se condiciona en bolas pequeñas de $B$, independiente del núcleo. El confinamiento de inicios garantiza continuidad de la acción y permite pasar a una entrada determinista, su traslación vertical y finalmente los picos finitos aproximados desde arriba. El [corolario 7.3, pp. 14–15](estable_v1/identification.pdf) contiene el argumento. Este uso de rectángulos es distinto de inferir dominación estocástica a partir de una desigualdad de ortantes.

## Centrado y escalas, incluso si se detiene la prueba antes de la caracterización

Un pico identifica la ley de una fila completa. Para conocer una columna fija se usa un único perfil por vector de umbrales. El suceso $\{P_{0,T}(x_i,y)\le b_i,\ \forall i\}$ equivale a que la salida en $y$ de los picos $(x_i,-b_i)$ sea $\le0$. La igualdad de esas probabilidades determina la columna, con extensión por continuidad espacial. Los tiempos reales se alcanzan por continuidad y máximos finitos a partir de los racionales. No se deduce por ese solo razonamiento el acoplamiento de columnas.

La inversión de (3.4) da, en ley de una fila o columna,
\[
 S_{0,t}(x,y)\ \longleftrightarrow\
 \mathcal L(x,0;y+g_1t,\kappa t)+g_0t .
\]
Por U (1.4) y (2.2), los dos números $\mathbb E\sup_x S_{0,t}(x,0)$ y $\mathbb E S_{0,t}(0,0)$ son $o(t)$ al infinito. La ley de la columna da $g_0t+O(t^{1/3})$ para el primero, al trasladar el origen y escalar el supremo. La ley puntual da $(g_0-g_1^2/\kappa)t+O(t^{1/3})$ para el segundo. Por tanto $g_0=g_1=0$. Esto no usa la versión conjunta de U (7.1).

Con $B_*=c\kappa^{1/3}$ y $A_*=\kappa^{2/3}$ se obtiene
\[
 D=2c^2=2B_*^2/A_*,\qquad
 \lambda=B_*/A_*^2=c/\kappa,\qquad
 B_*^3=D^2/(4\lambda),\qquad A_*=2B_*^2/D.
\]
En U (1.10), $\mathbb E\cos R_n(1)\to e^{-D/2}$ en la subsucesión. La función $\ell(X)$ es el único cero de $\mathbb E\arctan(X-a)$ en $a$. Desplazando $a$ se ve su covariancia bajo constantes y probando a ambos lados del cero se obtiene la continuidad en ley. La diferencia $\ell(K_1^n(0,0))-\ell(K_1^n(0,1))$ converge a $\lambda$, con el signo positivo de la pérdida. Toda subsucesión admite estas extracciones con constantes positivas finitas, lo cual da las cotas uniformes por contradicción. La calibración del perfil multiplica su tasa por $A_*/B_*^2$, dando dos.

Las potencias en U p. 20 también usan sólo alturas puntuales y las hipótesis de tamaño. De la diagonal se obtiene $u\gtrsim t^{1/3}$ y del desplazamiento uno $w^2/t\lesssim u$. La primera alternativa de no degeneración da la cota superior para $u$ con la cola de la diagonal. La segunda la da combinando $w\gtrsim u^2$ con la cota anterior. Un desplazamiento fijo grande $j$ en (1.5) da $bj\le C+\lambda j^2 w^2/(tu)$ y por tanto $w^2\gtrsim tu$. Para el corolario 7.2, la consistencia entre índices y la tightness permiten usar $m/n\to t$. El momento absoluto finito y no nulo de la **ley límite** en la diagonal fija la razón vertical $p=t^{1/3}$, sin intercambiar momentos de los puntajes originales. La diferencia de ubicaciones da $p/q^2=1/t$ y por ello $q=t^{2/3}$. U §8.4 admite la misma reducción a leyes escalares. En el caso hacia atrás se aplica el argumento al núcleo en $( -y,-t;-x,-s)$ y se usa la simetría de la referencia.

## Cadena concreta de D §33

Para el modelo original se toma $a=0$. D p. 1 permite $a\in[0,1]$, paga uno por un paso vertical y $a$ por llegar lateralmente al sitio cuyo reloj sonó. Conviene distinguir el puntaje de trayectorias de la altura evolucionada. Con $p=f'(v)$, $b'(p)=-v$ y $f(v)=b(p)+pv$, se tiene $f''(v)=-1/b''(p)$. En el marco móvil a tiempos $ns,nt$,
\[
 x=(i-vns)/n^{2/3},\quad y=(j-vnt)/n^{2/3},\quad
 b(p)n(t-s)+p(j-i)=f(v)n(t-s)+pn^{2/3}(y-x).
\]
Es exactamente el centrado de U (1.1). Se toma $v_n\to v_*$ en un compacto de $(-1,1)$ y se usa continuidad de los parámetros para volver a las sucesiones originales.

| Entrada de U | Paso y estimaciones invocados por D, pp. 89–91 |
|---|---|
| 1 | Lema 24.1, Proposición 25.1, Proposición 18.1 y (32.4) para el módulo, completitud de rutas en compactos e interpolación. Traslación real de relojes y redondeo espacial. (1.7) para orden y (17.4) para el corte. |
| 2 | $u_n(t)=t^{1/3}$, $w_n(t)=t^{2/3}$. Para $\ell=nt$ con $t$ fijo y $n\to\infty$, (32.4) compara $Q_\ell,W_\ell$ con las unidades físicas. (17.4) y (18.3) dan pérdidas y pruebas inferiores locales. |
| 3 | Para cada grupo de extremos se restringen las trayectorias a franjas deterministas de radio $r$, con inicios a distancia $r^{1/4}$. Los grupos separados por $3r$ usan relojes disjuntos, incluidos los sitios donde se toma la marca. (17.4) terminal y (18.3) pagan las salidas de las franjas. Se pasa por mallas finitas antes de la tightness. |
| 4 | Lanzamiento independiente de longitud $N=n^{1+\xi}$. El perfil resta $H_N^p(0)+pj$ y divide por $n^{1/3}$. D (31.4), (32.4) y (17.6) dan la ley browniana y los momentos. Para la acción se usa el perfil a $N+nt$ en (22.2), se ancla en la estación más cercana a $vnt$ y se cancela el término lineal en el corte. (17.6) con crecimiento $3/4$ y la penalización terminal lineal de (17.4) confinan el inicio. |
| 5 | El límite de $R_n(1)$ no es degenerado y $w_n=u_n^2$. |

**Independencia y relojes.** Se usan las marcas en $(ns,nt]$. Dos franjas temporales deterministas consecutivas no comparten marcas. En el retículo vale la composición con esta convención. La interpolación temporal puede usar tiempos enteros a ambos lados de un corte, por lo que la independencia exacta se verifica antes de interpolar. El módulo y la comparación uniforme la transfieren en los tests de listas finitas. En D p. 2 se reemplaza un puntaje ausente por $-\ell^2-1$ para duración positiva en la interpolación. Esa modificación no se usa como una identidad algebraica de composición. Se la elimina en compactos con la probabilidad de accesibilidad y después se retira el corte. Los puntajes transpuestos del último párrafo de D §33 se construyen con los **mismos** relojes. La conversión de caminos y el módulo, si son válidos los controles previos, dan diferencia reescalada que tiende a cero en probabilidad. No son dos réplicas independientes.

**Constantes.** En D el browniano es estándar. Su factor $\sqrt{D(v)}$ coincide en ley con $\sqrt{D(v)/2}$ multiplicando al browniano de U. D p. 89 da $D(v)=2\Gamma(v)$ y
$Q_n=(2b''(p)n)^{1/3}(1+O(n^{-\delta/3}))$, $W_n=Q_n^2$. Esa escala auxiliar no es automáticamente la amplitud final. Para todo $x$ fijo, la velocidad del desplazamiento redondeado es $v+n^{-1/3}x+O(n^{-1})$. La expansión de Taylor centrada y dividida por $n^{1/3}$ da $f''(v_*)x^2/2+o(1)$. El insumo uniforme de cola de (14.1) y (32.4) sirve para U (8.2), en el orden $\sup_x\limsup_n$. Así $\lambda=-f''(v_*)/2>0$ y
\[
 B_v=\big(D(v)^2/(-2f''(v))\big)^{1/3},
 \qquad A_v=2B_v^2/D(v).
\]
Esto reproduce D (1.4) al volver a los espacios y alturas calibrados.

## Qué queda independiente del último paso

| Conclusión | Dependencia precisa |
|---|---|
| U §§2–6 y la prueba de 7.1 hasta los picos | Son pasos anteriores al argumento de identificación. Las pruebas de U §8.1–8.3 son tests de las hipótesis. |
| U, perfil límite anclado, alturas calibradas, potencias, corolario 7.2, estadísticas de §8.4 | Basta la comparación que da las transiciones de una entrada, con las cotas de U. Una fila o una columna completa también se identifica a un tiempo fijo. Para varios tiempos consecutivos y una entrada en el **límite** se pueden iterar los operadores independientes con composición y confinamiento. |
| U (7.1) como campo y (1.11) íntegra | La identificación conjunta es necesaria para la ley común del campo. La independencia del perfil de prueba y del campo viene de la construcción. |
| D, teorema 1.1 (1), incluidas la curvatura y (1.3) con $C=3(1+\xi)/2$ | D p. 89 las concluye antes del §33. También son anteriores las cotas que fijan orden $t^{2/3}$ para la varianza plana. |
| D, corolario 1.2 completo | Aunque la prueba impresa cita (1.4), basta la ley de **una columna** en los compactos $|i|\le R A_0t^{2/3}$, el módulo para la malla y la cola de inicios lejanos de (17.4) al mandar $R$ al infinito. Para los momentos usar las cotas de todos los órdenes de (17.4) y $Q_t\asymp t^{1/3}$. La positividad del límite de varianza usa además (17.5). El supremo de referencia es sobre la columna sin quitar de nuevo la parábola. |
| D, teorema 1.1 (2) como campo y la identificación conjunta con los transpuestos | La aproximación por interpolación, la proximidad de las dos convenciones y la tightness se argumentan antes o independientemente. Nombrar al límite común de las cuatro variables como el paisaje dirigido sí requiere la caracterización. |

Este mapa identifica los usos lógicos. No entraña una auditoría completa de U ni D, ni de los textos de terceros que allí se citan.
