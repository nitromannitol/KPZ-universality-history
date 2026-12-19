# Comparación con pesos integrados en una lista de intervalos

**15 de diciembre de 2026. Objetivo B.** Obtenemos una estimación con cualquier precisión prefijada en el paso $b$, a costa de aumentar la potencia exigida a $K$. Sólo se limita el número de niveles interiores de las curvas que intervienen en el peso, independientemente de la cantidad de restricciones de la prueba de salida.

## 1. Lema de comparación

Usamos [393, §§1–3] para un paso interior de ancho temporal $d=b^{3/2}$. Sea $H=R_{0,s}(x_*;\cdot)$ con $|x_*|\le v$, acompañado del ensamble de Airy en sus unidades como en [394]. El campo del paso $P=A_{s,s+d}$ o $P=R_{s,s+d}$ es independiente de todo el pasado. Sea $m_0\ge1$ un entero fijo. Fijemos una lista determinista de $1\le n\le m_0$ intervalos cerrados disjuntos $J_j=[l_j,r_j]$ en orden en $[-2L,2L]$, con $r_0\le |J_j|\le C_{m_0}r_0$. Tomamos
$$
  h/2\le h'\le h,\qquad K_j=[u_j,w_j]=[l_j+h',r_j-h'] .
$$
Sea $C$ un conjunto numerable no vacío determinista en $[-L,L]\cap\bigcup_j K_j$, a distancia $\ge 2h'$ del complemento de los $K_j$ correspondientes.

Llamamos exterior a los datos de [394, §2] en esos $J_j$, ampliados por una misma variable, de ley común en ambas comparaciones, independiente del par formado por el ensamble con la hoja y $P$. Por ejemplo puede incluir todo el futuro posterior al paso. Sea $U$ un vector de a lo sumo $m_0$ lecturas en posiciones deterministas de $\bigcup_j J_j$, de los tipos siguientes.
$$
            H(t),\qquad M_i(t)=R_{0,s}(x_i;t)-H(t),
                             \qquad |x_i|\le v .
$$
Se permiten valores en los extremos y orígenes a ambos lados. Todos los orígenes son deterministas. Sea $\mathcal Q=[-b^{-D},b^{-D}]^p$ para $0\le p\le m_0$, $D\ge1$ fijo, con medida Lebesgue en $a$ o masa uno si $p=0$. Se dan $W(a,U)$ y $g_a(z)$, $z\in C$, conjuntamente medibles en el exterior y sus argumentos. Fijado el exterior se pide lo siguiente. Para todos los vectores $u,u'$ se pide
$$
 \begin{gathered}
      |g_a(z)|,\ |W(a,u)|\le b^{-D},\\
    \int_{\mathcal Q}|W(a,u)-W(a,u')|\,da
                               \le b^{-D}\|u-u'\|_\infty.           \tag{1}
 \end{gathered}
$$
Se puede sustituir $\mathcal Q$ por una subcaja, prolongando el peso por cero. Las funciones son las mismas en ambas leyes. Sea
$$
 \mathcal I(P)=\mathbb E\int_{\mathcal Q}
        W(a,U)\,\mathbf1_{\{(P H)(z)\le g_a(z),\ z\in C\}}\,da.
$$
Para $\epsilon$ suficientemente pequeño como en [393], para cada $N$ fijo, eligiendo $A_*$ suficientemente grande según $m_0,D,N,\epsilon$ y los márgenes fijos, tenemos uniformemente
$$
       \boxed{\displaystyle
       |\mathcal I(A_{s,s+d})-\mathcal I(R_{s,s+d})|
                                     \le C_N b^N,\quad K\ge b^{-A_*}.} \tag{2}
$$
La misma comparación vale si sólo interviene $H$ en $U$. En ese caso basta su ensamble marginal, sin el acoplamiento de las demás filas de la hoja.

Usamos N340 §§8–9 y N348 §7, con las versiones y dictámenes de [393, §1], y N349, `lecturas/revisar_matriz.md` 9c9462615b84e521 §§5–7. Para la referencia se usa N328, `lecturas/disjuntas.md` fd20862db06b1671 §§5–6. Estas entradas figuran verificadas en LT1–2, LZ6–10 y LW6 de la misma auditoría. El argumento que sigue admite pesos con (1) y usa directamente las pruebas de [394, (4)].

## 2. Integrar las ventanas en una sola trayectoria

Escribamos $a'_j=H(l_j)$, $b'_j=H(r_j)$ y $Z_j$ para la probabilidad de que el puente libre en $J_j$ entre esos extremos se mantenga estrictamente por encima de la segunda curva. Por [Corwin y Hammond v2, teorema 3.1](https://arxiv.org/pdf/1108.2291v2#page=12) los segmentos interiores tienen ley de puentes de difusión dos con ese condicionamiento, independientes dado el exterior. La difusión se mantiene porque el cambio vertical es la raíz del horizontal. En una unión finita basta remuestrear el intervalo total y condicionar en los tramos que quedan entre las ventanas. Para las aceptaciones usamos el hecho de referencia de N340 §8.1, revisado en N349 §6.1,
$$
                              \mathbb E Z_j^{-1}\le C .             \tag{3}
$$
En efecto $|J_j|/s^{2/3}\le1$ para $b$ suficientemente pequeño. Recordemos la justificación de la uniformidad. En la escala unitaria se traslada y corrige por la función afín de la parábola. Para un intervalo contenido en $[0,1]$ se condiciona en el exterior de la primera línea en $[-S,S]$, $S$ grande fijo. Si $\nu$ es la ley del puente libre y $N_0,N_1$ denotan el orden sólo fuera del intervalo corto y el orden completo, la media condicional del inverso es $\nu(N_0)/\nu(N_1)$ por desintegración. Aumentar el intervalo corto a $[0,1]$ sólo aumenta el numerador. En esa ventana la cota de empuje de N340 da para el cociente
$$
 C\exp(C(D_0^2+D_0B_0)/S),\quad
 D_0=1+\operatorname{osc}_{[0,1]} F,\quad
 B_0=\sqrt S+\operatorname{osc}_{[-S,S]}F+|H_0(-S)-H_0(S)|,
$$
con $H_0,F$ las dos primeras líneas en la escala unitaria trasladada. Se desplazan los dos valores en $0,1$ hacia arriba en $D_0$, en la zona donde ambos están a lo sumo $C B_0$ por encima del respectivo extremo del tramo largo. Esa zona tiene probabilidad inferior constante bajo $\nu(\cdot\mid N_0)$ por monotonía tras subir ambos extremos en $B_0+2\sqrt S$. El desplazamiento preserva $N_0$ y hace que el tramo central libre respete el orden con probabilidad inferior constante. El precio del cambio de densidad es el del exponente anterior por los dos tramos largos. Por la oscilación de N328 §5 se tiene $D_0\le C(1+Z)$, $B_0\le C(S^2+\sqrt S Z)$ con $\Pr(Z>u)\le C e^{-c u^2}$. El exponente se acota por $C_S+C'S^{-1/2} Z^2$ y se integra escogiendo $S$ grande.

En cada extremo de cada intervalo, en el tramo de longitud $h'$ hasta $K_j$, sorteamos una desviación independiente de puente libre respecto de su cuerda. Sea
$$
   c_1=a'_1,\qquad c_{j+1}=c_j+a'_{j+1}-b'_j .
$$
Sobre $K_j$ usamos $H=c_j+f$, con $f$ bajo la medida $\mu$ de [382] en la recta entera. En los tramos de longitud $h'$ usamos las cuerdas entre los extremos conocidos y los de $c_j+f$ más las desviaciones sorteadas. Se exige el orden sobre la segunda curva en los $J_j$ y se multiplica la medida por la densidad
$$
 \begin{aligned}
 \mathcal D(f)&=\prod_{j=1}^n
    \frac{g_{h'}^0(c_j+f(u_j)-a'_j)\,
          g_{h'}^0(b'_j-c_j-f(w_j))}
         {Z_j\,g^0_{r_j-l_j}(b'_j-a'_j)}
    \prod_{j=1}^{n-1}\frac1{g^0_{u_{j+1}-w_j}(f(u_{j+1})-f(w_j))},\\
               g_t^0(z)&=(4\pi t)^{-1/2}\exp(-z^2/(4t)).
 \end{aligned}                                                       \tag{4}
$$
La ley conjunta así obtenida recupera el ensamble verdadero. En efecto bajo $\mu$ el nivel en $u_1$ tiene medida Lebesgue, los tramos interiores de $K_j$ tienen las mismas densidades de incrementos que en los puentes antes del condicionamiento y se cancelan los incrementos en los huecos por el último producto. Los otros factores son los dos incrementos auxiliares por componente y las normalizaciones de puente y de orden. Esta cuenta integra también las desviaciones. En esta realización los tramos de $f$ en los huecos son puentes libres dadas sus puntas, y las dos prolongaciones exteriores son brownianos libres desde sus respectivas puntas.


## 3. Cortes en la ley verdadera

Fijamos $B>N+D(p+1)+10$. Antes de tomar diferencias de indicadores descartamos un conjunto de probabilidad $O(b^{2B})$ en la ley del ensamble. A saber, por (3) y la desigualdad de Markov se puede exigir $Z_j\ge b^{2B}$ para cada $j$. Se imponen también por separado
$$
 \begin{aligned}
  |b'_j-a'_j|&\le C_B\sqrt{r_0\log(1/b)},\\
  |c_j+f(u_j)-a'_j|,\ |b'_j-c_j-f(w_j)|
                              &\le C_B\sqrt{h'\log(1/b)} .
 \end{aligned}                                                       \tag{5}
$$
La estimación de oscilación de N328 §5, (O2), para la primera línea compensada da esas cotas con el mismo fallo, aumentando $C_B$. En efecto, al pasar de escala horizontal $s^{2/3}$ a vertical $s^{1/3}$ se conserva la raíz del incremento de abscisa, y en un tramo de largo $a=h'$ o $a\le C_{m_0}r_0$ la parábola varía en $\le C v^C a=o(\sqrt a)$ por $s\ge\gamma$ y $|x_*|\le v$. Por [393, (3)] y su cota de alturas se restringen también $|a'_j|,|b'_j|$ a $C v^C$ y se tiene en la ley verdadera para $D'$ fijo suficientemente grande
$$
    \Pr\left(\|U\|_\infty+\sup_{\cup K_j}|f|>b^{-D'}/2\right)
                                          \le C_R b^R                \tag{6}
$$
para todo $R$ fijo requerido. Aquí se usa la cota para las demás filas de la hoja cuando intervienen sus diferencias. Los desplazamientos $c_j$ son sumas de un número acotado de alturas. Los usos de (6) no requieren uniformidad en $R$.

En cada hueco
$$
    |f(u_{j+1})-f(w_j)|\le2 C_B\sqrt{h'\log(1/b)},\qquad
                 2h'\le u_{j+1}-w_j\le4L
$$
por la identidad $a'_{j+1}-c_{j+1}=b'_j-c_j$. En la caja de las $2n$ puntas dada por (5), tanto $\mathcal D$ como el gradiente de $\log\mathcal D$ respecto de esas puntas están acotados por $b^{-D''}$ con $D''$ fijo. Basta sustituir las cotas en las gaussianas de (4), usando también $|J_j|\ge r_0$.

Con los cortes y salvo fallo de probabilidad $O(b^{2B})$, $f$ cumple las cotas de [393, (5)]. En los $K_j$ se aplica [393, (3)] a $H$. En los huecos los puentes libres centrados respecto de sus cuerdas tienen oscilación $\le C v^C\sqrt q$ en los intervalos de tamaño $q$ y altura absoluta $\le C v^C$, por reflexión y la representación como movimientos brownianos menos sus cuerdas. Se une sobre un número polinómico de celdas de malla $q$ y se consideran dos celdas contiguas. Las cuerdas originales varían en $\le C_B q\sqrt{\log(1/b)/h'}\le C v^C\sqrt q$ en esa distancia. Para las dos prolongaciones exteriores se obtiene el mismo módulo en la caja y se exige que el incremento absoluto desde la punta $z_0$ sea $\le v+|x-z_0|$ en toda la semirrecta, con fallo exponencial en $v$ por la desigualdad de máximo del browniano con deriva. Los límites de piezas sólo suman un número fijo de términos. Las potencias en $v$ de estas cotas son independientes de $B$.

Así, bajo la ley conjunta que restituye el ensamble, podemos sustituir la condición de salida por
$$
               (P f)(z)\le g_a(z)-c_j,\qquad z\in C\cap K_j .         \tag{7}
$$
En efecto $2h'>q$ y se usa [393, (5)]. El error de todas estas sustituciones, contando el peso y el volumen de la caja, es $O(b^B)$. No se insertan las condiciones de localización ni de oscilación en la integral. Se conservan los cortes exteriores y de puntas, se restringe $U$ a la caja de radio $b^{-D'}$ y se exige el piso $f\ge-b^{-D'}$ en los $K_j$ por (6).

## 4. Orden de los desarrollos

Se puede pedir orden débil sobre la segunda curva. En cada $J_j$ el puente libre tiene extremos estrictamente ordenados y la probabilidad de rozar una barrera continua fija sin atravesarla es nula. En efecto se separa la desviación en el punto medio como una normal continua por una función triangular estrictamente positiva en el interior más un resto independiente. El contacto sin cruce obligaría a la normal a coincidir con el supremo de los umbrales fijados por el resto. Esta sustitución se hace sobre el puente completo antes de desintegrar en los conectores.

Particionamos tanto la caja de puntas de (5) como la de $U$ en cajas de lado $\le\xi=b^J$, con $J$ fijo suficientemente grande, en cantidad polinómica en $1/b$. Reemplazamos $\mathcal D$ por su valor en un representante de las puntas y $W$ por su valor en un representante de la caja de $U$, elegido con independencia de $a$. Con $J>D''+B+2$ la primera sustitución tiene error relativo $\le b^B$ por el gradiente logarítmico, y por (1) la segunda cuesta en valor absoluto integrado a lo sumo $2 b^{-D}\xi$. Ambos costos se pagan con las cajas disjuntas, antes de tomar diferencias. Para las puntas y las lecturas de $H$ usamos intervalos $[u,w)$ y para $M_i$ intervalos $(u,w]$. La frontera extrema de (5) para las puntas tiene probabilidad nula por la ley de puente absolutamente continua respecto de la libre. Para $U$ las eventuales fronteras excluidas quedan en (6).

Desarrollamos **sólo las cajas de $U$** por diferencias de pruebas inferiores para $H$ y superiores para $M_i$, sin hipótesis de ausencia de átomos de $M_i$. Por [394, (4)], en la ley verdadera cada intersección exige una condición exterior y cotas inferiores sobre $H$ en ubicaciones de los $J_j$ fijadas por el exterior. Se conserva el orden de Gibbs, que se lee en una lista densa con los extremos. Todos los tests sobre $K_j$ se traducen en cotas inferiores sobre $f$ allí. Con las desviaciones de los conectores fijadas, una cota inferior en uno de esos tramos es una cota inferior sobre el valor de $f$ en la punta interior correspondiente, pues su coeficiente es no negativo. Con coeficiente cero se decide por los datos fijados. Esta reducción vale para la integral con la caja de puntas todavía presente y el orden. Sólo usaremos las pruebas resultantes después de retirar esos indicadores de caja.

Gracias al piso, podemos elevar todas las cotas inferiores de $f$ a por lo menos $-b^{-D'}$. Cuando una de ellas supera $b^{-D'}$, incluso al dividir por un coeficiente positivo muy pequeño en un conector, descartamos el término. Si es parte del orden, el término original también requiere ese exceso. Aún tenemos la caja de puntas, y en ella la densidad aproximada es a lo sumo dos veces la verdadera. Por tanto en cada término el error integrado cuesta a lo sumo
$$
      2 b^{-D}|\mathcal Q|\Pr\left(\sup_{\cup K_j}f>b^{-D'}\right)
$$
con la probabilidad de (6). Fijamos $R$ después del número polinómico de términos para que la suma cueste $O(b^B)$. La decisión de descarte se efectúa a datos exteriores y desviaciones de los conectores fijados. No se exige cota superior sobre $f$ en la medida común.

Finalmente desarrollamos también las cajas de puntas por diferencias de pruebas inferiores. En cada sumando quedan pruebas inferiores sobre $f$ en $\bigcup K_j$, con al menos el piso, y la prueba superior (7) no vacía. Se deja libre la entrada en los huecos y en las semirrectas. A $a$, datos exteriores y desviaciones de conectores fijados, los coeficientes son constantes, las pruebas son deterministas y todas las posiciones y niveles de las pruebas que quedan tienen módulo a lo sumo $b^{-D_1}$ para cierto $D_1$ fijo. La medida en esas desviaciones es el producto libre de §2, y en $f$ queda exactamente $\mu$. La independencia de $P$ permite aplicar [393, (6)] a cada intersección numerable. Se suman un número polinómico de términos con coeficientes y volumen polinómicos y se integra contra las medidas de probabilidad restantes. El precio total es a lo sumo
$$
             C b^{-D_2}\sqrt b\,(dK)^{-\zeta}+O(b^N)
$$
para $D_2$ fijo. Al aumentar $A_*$ en último lugar se obtiene (2). $\square$
