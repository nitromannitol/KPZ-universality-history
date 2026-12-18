# Revisión independiente de [393] · Intercambio con tiempo reducido

**15 de diciembre de 2026. Dictamen favorable en el alcance del cierre corregido.** Revisé [393](393_intercambio_a_horizonte_polinomico_con_tiempo_reducido.md), SHA-256 d08bd260af7289fa2276a6e1a0805e32f4d4ef5e9a169c5c4fe1b7f5537a04c7. La objeción al cierre de fdd4f9d513431736 quedó resuelta. Se obtienen (2)–(6) y el pago de los dos intercambios extremos. El módulo común es de orden $a^{0.4995}$, suficiente para los usos de [393]. La tasa para la matriz con origen común y el control de «Pagar variación» de N348 §2 para orígenes distintos siguen como pasos separados.

## 1. Fuentes y cuantificadores

Usé [361, (1)](361_descuento_cuadratico_y_lineal_en_toda_la_region_del_eje.md) d9cb2f87a2dffe77, [381, (1)–(2), §§1, 2, 5](381_equilibrio_aproximado_y_tubos_en_tiempo_reducido.md) 83d506387d026a6a, [382, §1](382_comparacion_de_masas_de_barreras_con_fase_y_direccion_variables.md) 94fe0cb3cc1559c9 y [383, (1)–(2)](383_modulo_en_ventanas_crecientes_y_cartas_inclinadas.md) e0e5a99d5e110c98. Sus dictámenes son [361](revision_361.md) d3b4b7f385b8f895, [381](revision_381.md) f181b67373ce754b, [382](revision_382.md) ff62b5efdcf83148 y [383](revision_383.md) 47ddba094d8cb2b6. Las huellas cortas son los primeros 16 caracteres del SHA-256.

En la auditoría superior cotejé N348, alternativas/potencia_campo.md e86719265f23ff2d, §§1–2, 7.3 y 8. En lecturas/ cotejé N350, revisar_potencia_campo.md c8e53f5e4572e34e, §§1–2, N357, impugnar_campo.md 798d7ef2e2a9096b, §§1–2 y 8, N340, potencia_matriz.md 8a0facb392489219, §§3 y 8.3, y N326, separacion_airy.md 1fe42614bd6b9606, §6.2. Las filas LZ1, LZ8 y LW1–9 de DEPENDENCIAS.md siguen verificadas al pasar de la huella histórica ec885105b1027ce4 a 91d9639fcf0bcb80. Se trasladan los parámetros y el esquema. El pago de cada entrada del modelo sale de las cuatro notas locales. La prueba evita importar constantes para precios físicos en un compacto y evita suponer una tasa para el campo que se quiere comparar.

La uniformidad en $0<c\le c_0<1$, fase y lista determinista de $k\le v$ parejas es exterior. A parámetros fijados se unen los sucesos sobre la partición determinista, incluso sobre todos sus pares, a costo polinómico en $b^{-1}$. Tomando $200\epsilon<1$ se tiene $d=b^{3/2}\ll v^{-200}$ y $v^{-200}\le\gamma\le2v^{-200}$. Para cada losa $S=wK\ge b^{3/2-A_*}$. Las estimaciones siguientes dejan elegir primero las potencias de los prefactores, luego $\epsilon$, los órdenes de fallo y los órdenes de momento necesarios, y aumentar $A_*$ para una lista finita de exigencias. Se admite $M=c^{-1/2}$ arbitrariamente grande.

## 2. Fases, composición y descuento

Al restar $\lfloor\theta+Ks\rfloor$ de las dos filas y usar $\omega S^{2/3}(x/b_w)=\omega K^{2/3}x$, se recuperan exactamente los pisos de [381, (2)] con fase $\{\theta+Ks\}$. El numerador reducido es $H/M+p(j-i)-MSv(Mp)$ y el denominador global es $\alpha K^{1/3}$. De ahí el factor $\sqrt{b_w}$ sobre el valor de la losa. El precio se aplica al avance entero efectivo. Tanto éste como el centro temporal son aditivos al compartir la fila del corte. Las losas de Poisson en intervalos de tiempo disjuntos con el extremo derecho incluido son independientes. El paisaje independiente tiene la misma regla de composición y los factores de escala correspondientes.

Con $P=A_{s,t}$ se componen primero las dos losas finales, con $P=R_{s,t}$ las dos iniciales. Toda fila de corte tiene una celda no vacía. En una composición mixta, para cada destino la búsqueda hacia atrás de la última marca acota el número de filas de origen accesibles en la parte de Poisson por uno más un conteo de tasa uno en tiempo físico finito. La fila vertical es viable. El perfil continuo precedente queda acotado sobre el cierre compacto de la unión de esas celdas. Basta el supremo en la celda semiabierta, aunque falte el máximo. Lo mismo vale en $m_i$. El piso sólo se recupera en las consultas puras, tras la composición cruda. Una extensión acotada del test a consultas inaccesibles cuesta a lo sumo dos veces su probabilidad.

Para (2) trasladé simultáneamente ambos argumentos al centrar $z/b_w\in[j,j+1]$, absorbiendo la fracción de la traslación en la fase. En [361] resulta $\delta=(1+S)/S\in[1,2]$ y el desplazamiento es $\omega(z-x)/b_w+O(S^{-2/3})$. Con $\alpha,\omega$ uniformemente acotados y separados de cero queda un descuento $c_1\min(u^2,S^{1/3}u)-O(1)$, $u=|z-x|/b_w$. Éste domina $D u-C_D$ para $S$ suficientemente grande. [361] permite centrar por la entrada también. En la referencia, las normas de los supremos compensados en radio $2^n$ se acotan por $C_p2^{n/1000}$ en [383]. Al dividir por $2^{n/4}$ y sumar resulta un factor $Z$ con todos los momentos pedidos. Se absorbe $Z(1+u)^{1/4}$ con media parábola y un costo $O(1+Z^{8/7})$. La otra mitad deja el descuento lineal.

En ambas leyes la suma de Markov a los umbrales de §2 se acota por $C_p(1+L)b_w^{-1}v^{-p}$ para $p>4$, por comparación con la integral de $(1+r)^{-p/4}$ en la cola. La diferencia entre $b_w|j|$ y $|z|$ cuesta a lo sumo uno. En la diagonal de cada unidad trasladada la forma vale cero y [383] da el piso con acceso salvo $C e^{-d_0 M^2 S}$ por unidad. Bastan $O((1+L)/b_w)$ unidades. Como $b_w\ge b$, los dos pagos admiten el orden de fallo solicitado.

## 3. Módulo y localizaciones

Para $w\ge\gamma$ se tiene $4L/b_w\le4v^{734}$. Basta exigir $(A_*-3/2)/3>734\epsilon$ y $0.999(A_*-3/2)/3>0.998$ para entrar al dominio de [383] y hacer $S^{-0.999/3}=o(q)$. En (1) de esa nota se fijan ambos tiempos en $0,1$, sin incremento temporal. Se usa el auxiliar $1/1000$ y se suman los fallos en las escalas diádicas de $q$ a uno. La fluctuación escala por
$$
 \sqrt{b_w}(a/b_w)^{0.4995}=b_w^{0.0005}a^{0.4995}\le a^{0.4995}.
$$
Si $a>b_w$ basta el supremo. El valor de la forma cuesta $C L^2/w$ y su incremento $C La/w$ por [383, (2)]. En particular $v^{1400}$ basta para la primera potencia global. En radio $v$ se reduce a $O(v^{202})$, y a $O(v^2)$ si $w\ge1/2$. El término fluctuante a umbral $v$ agrega a lo sumo $C v(4v^{734})^{1/1000}$. Esto verifica los umbrales $C v^{300}$ y $C v^4$ usados para comparar candidatos. Una escala inferior $b^D$ fija sólo cambia la exigencia para la malla.

Para descartar $|x|$ o $|z|>L/2$ se toma en cada cara larga el peso del extremo fijo. La penalización conjunta domina $8(|x|+|z|)-O(v)$, mientras la altura positiva central cuesta a lo sumo $C v\sqrt b(1+|z|)^{1/4}$. Con $L=v^{600}$ se pierde contra $x=z=y_i$, y en $m_i$ basta $x=z$. Para $|z|\le L$ se compara con $x=z$ y se encadena el módulo de $H_i$ en tramos de ancho $q$. Recalculé
$$
 \begin{aligned}
 q/\sqrt b&=b^{0.498},&
 0.998\cdot0.4995&=0.498501,\\
 0.992\cdot0.4995&=0.495504>0.494,&
 0.974\cdot0.4995&=0.486513>0.485.
 \end{aligned}
$$
La primera desigualdad útil exige absorber $v^C$ con un margen de sólo $0.000501$ en el exponente. Es posible tomar $C\epsilon$ estrictamente menor, además de $\epsilon<0.002$ para absorber $v\sqrt b$. Para $|x-z|\ge q$ el descuento paga el número de tramos y los dos extremos. Dentro de $q$ el costo remanente es $o(b^{0.497})$. Para $|x|>2L$ se tiene $|x-z|\ge|x|/2$ y la pendiente $8/\sqrt b$ paga incluso el crecimiento $2|x|$ de (5) y cualquier costo fijo $C v^C$ en la comparación con la diagonal disminuyendo $\epsilon$. Con las dos localizaciones en $z$ se puede tomar supremos en un dominio común al comparar $X_i(P)$ y $m_i$. Las otras dos cuentas dan los módulos $o(\eta)$ y $o(\beta)$ a las distancias indicadas.

La localización de $f$ se prueba con las mismas desigualdades deterministas para una familia con los prefactores fijados. El intervalo protegido contiene todos los candidatos relevantes. El signo en (5) es $-c_j$. Se admite elegir $f$ en el ambiente para esta igualdad.

## 4. Extremos y medida de barreras

Al inicio se fija la entrada de la losa breve y al final su salida. El peso fijo de (2) está disponible en las dos orientaciones. Para $|z-z_i|\ge v^{-40}$ la penalización breve es al menos de orden $v^{200/3-40}$, superior al pago diagonal largo $C v^4$. En el interior queda el costo breve $O(v^{1-200/3})$. La larga tiene oscilación de orden a lo sumo $C v^{1.001-40\cdot0.4995}=C v^{-18.979}$ para la fluctuación continua, más la malla despreciable y $O(v^{-39})$ por la forma. En cada extremo se conserva la misma larga al comparar, de modo que el test 1-Lipschitz en norma máxima paga $O(v^{-18})$ en total, sin multiplicar por $k$. En el fallo basta su cota por uno.

En (6), para $h=z+\beta$ resulta $h(bx)/\sqrt b=z/\sqrt b+\widetilde\beta(x)$ con la misma difusión dos. Al escalar el supremo, el perfil de salida también se divide por $\sqrt b$ y se preservan los signos inferior en la entrada y superior en la salida. El nivel aporta $dz=\sqrt b\,d(z/\sqrt b)$. Las posiciones cuestan $b^{-D_1-1}$ y los niveles $b^{-D_1-1/2}$. Así basta $\zeta(A_*-3/2)\ge D_1+1$ en [382, (1)] y el error es a lo sumo $C b^{1/2+\zeta(A_*-3/2)}$. Para cualquier orden fijo se puede aumentar $A_*$.

Para el límite decreciente de listas basta conservar una prueba inferior en $x$ y una superior en $y$. En el núcleo de Poisson se elige $x_0$ determinista en la fila de origen igual a la fila terminal de $y$. En la referencia se puede tomar $x_0=y$. La longitud de niveles viables queda acotada por
$$
    [g(y)-f(x)+\beta(x)-\beta(x_0)-P(x_0;y)]_+ .
$$
Tiene esperanza finita a parámetros fijos, suficiente para continuidad desde arriba. No hace falta uniformidad de esa esperanza. La independencia necesaria en el uso condicionado concierne a la ley del núcleo central y a la integración libre de $\mu$ una vez fijados los datos exteriores. Los dos perfiles exteriores son conjuntamente independientes de cada opción central por la construcción. (5) no autoriza por sí sola a condicionar (6) en el éxito de los controles, en una elección según $P$ o en una observación del perfil integrado. Una densidad sobre éste se ha de tratar aparte como indica §5.

**Resultado de la refutación intentada.** No encontré una brecha restante en estos controles. El cierre revisado evita atribuirles el exponente exacto $1/2$ para el pasado de N348 §2 y separa el evento de contacto de la mera oscilación. En el caso de origen común la variación de las diferencias es nula. Para varios orígenes la pequeña amplitud de una diferencia aún permite que varíe cerca del máximo.
