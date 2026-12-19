# Lectura adversarial de N391 · Operadores a partir de espigas

**15 de diciembre de 2026 · Lectura independiente, sin sello.** Dictamen favorable para (Operadores), con una corrección de dominio en §2. La composición escrita para entradas arbitrarias puede quedar indefinida en esa generalidad. La corrección de §2 de esta lectura conserva todo el argumento para las espigas y las entradas aleatorias que se usan. El punto decisivo es que la comparación de dos acciones sólo controla esperanzas. La igualdad de leyes conjuntas que se requiere antes de obtener el núcleo usa un único perfil intermedio.

## 1. Confrontación con DZ v3

Leí [Dauvergne y Zhang v3, teorema 1.3 y observación 1.4](https://arxiv.org/pdf/2412.13032v3#page=5), [fórmula (6)](https://arxiv.org/pdf/2412.13032v3#page=4) y [§2.1](https://arxiv.org/pdf/2412.13032v3#page=11). El índice temporal es racional y la marginal pedida es **el perfil para cada entrada fija y cada intervalo fijo**. La independencia es conjunta para familias finitas de intervalos cerrados disjuntos. El orden intertemporal incluye $s=r$ y las traslaciones en altura se exigen para constantes racionales. Por [su definición (2)](https://arxiv.org/pdf/2412.13032v3#page=2) el perfil idénticamente inactivo queda fuera de $UC_0$. El tiempo cero es la identidad por la marginal degenerada y la numerabilidad.

El punto 3 es una implicación casi segura entre eventos para cada $f,g$, como exige N391 línea 16. Es también la lectura que usa [la demostración de DZ en §5](https://arxiv.org/pdf/2412.13032v3#page=29) al elegir espigas aleatorias. La formulación debilitada que sólo pidiera la conclusión cuando la premisa tiene probabilidad uno no justificaría los intervalos contiguos ni la composición. El orden $g\le K_{s,r}f$ se verifica sólo en las posiciones racionales activas de $g$, aun si el perfil de la derecha se da sobre toda la recta.

La reducción de $UC_0$ a valores en $\mathbb Q$ es legítima. Las evaluaciones son borelianas, pues $h(x)\ge a$ equivale a contener el punto $(x,a)$ en el hipógrafo. La inclusión de $C_{\rm loc}(\mathbb R)$ en $UC$ con la métrica de DZ es continua e inyectiva. En compactos se usa convergencia uniforme y fuera de $[-M,M]$ el peso vertical de esa métrica es a lo sumo $e^{-M}$. Por el teorema de Lusin–Souslin su imagen es boreliana. Para cualquier dato no vacío de $NW$, la fórmula (6) a duración positiva es un máximo finito de funciones reales continuas. La marginal como elemento de $UC_0$ obliga, por tanto, a la continuidad del perfil original simultáneamente para la familia numerable. Esto excluye la posibilidad de sumar picos aislados en irracionales conservando sólo la restricción racional. El resultado autónomo de N391 para datos de salida exclusivamente racionales no afirma nada sobre versiones discontinuas que se agreguen fuera de $\mathbb Q$.

## 2. Dominio, medibilidad y composición

**Primera imprecisión literal, líneas 34–46 y 59–66.** Con el operador de referencia y $h(x)=x^4$ en los racionales, (Global) da $K_{s,r}h(y)=+\infty$ para todo $y$ racional casi seguramente. El operador extendido sólo admitía entradas reales o inactivas. En esas condiciones $K_{r,t}(K_{s,r}h)$ de la línea 61 queda fuera del dominio. Además, si $h$ es idénticamente inactivo no existe una sucesión cofinal no vacía bajo $h$.

**Reparación.** Para la extensión algebraica tomar entradas y salidas en $\overline{\mathbb R}^{\mathbb Q}$ con ambos infinitos. Conservar el supremo vacío igual a $-\infty$, manejar ese dato por separado y sumar sólo constantes finitas. La referencia a duración positiva es real en cada pareja, de modo que la suma en (Ley individual) está definida. Restringir las diferencias y expectativas a acciones reales integrables. En las aplicaciones con entradas continuas se entiende que son restricciones de perfiles continuos reales sobre $\mathbb R$ con crecimiento a lo sumo lineal por arriba.

El conjunto de espigas bajo $h$ está determinado por pruebas finitas de coordenadas. El supremo numerable de sus salidas, asignando $-\infty$ a las espigas que fallan la prueba, es medible conjuntamente. En un mismo evento de probabilidad uno valen las implicaciones y traslaciones originales para todos los índices. En él $s=r$ da monotonía. Las traslaciones racionales se transfieren por biyección y el encaje entre dos sucesiones racionales da las reales. Las propiedades son simultáneas en los datos aunque el dato se elija después. Cuando la lista bajo $h$ es no vacía, tomar máximos parciales de las espigas enumeradas produce una sucesión cofinal. Se aplica la ley individual **a cada máximo de entradas** y se pasa por crecimiento coordenada a coordenada. En ningún momento se intercambia ese máximo con $K$. Para un dato aleatorio independiente basta integrar las leyes mediante medibilidad conjunta. La extensión continua de una restricción racional, cuando existe y es real, es medible por los criterios numerables de continuidad uniforme en compactos y los límites de evaluaciones racionales.

Para $s<t$ fijos, la probabilidad de $f-\eta\le K_{s,s+\epsilon}f$ tiende a uno para $\eta>0$ racional. Basta la competencia diagonal de la referencia en el soporte finito. Se obtiene $K_{s+\epsilon,t}f\le K_{s,t}f+\eta$ en ese evento. En cualquier límite conjunto de dos evaluaciones al mismo destino, los marginales coinciden y el orden vale al dejar bajar $\eta$ por racionales. Por la esperanza de una función estrictamente creciente acotada los dos valores coinciden casi seguramente. La tensión de las parejas se deduce de las marginales. Resulta convergencia en probabilidad coordenada a coordenada y en la métrica producto numerable. Para cada familia finita de intervalos de interiores disjuntos se recortan todos los inicios, se usa independencia conjunta y se pasa al límite. No se necesita independencia de un operador futuro respecto de una colección de operadores solapados en el pasado.

Para componer, dado $g\le K_{s,r}h$ y $\eta>0$ racional, en cada posición activa de $g$ una espiga bajo $h$ logra al menos $g-\eta$ tras la primera acción. Su máximo finito $f$ sigue bajo $h$ y alcanza simultáneamente esos niveles por monotonía. En esa misma realización,
$$
 K_{r,t}g-\eta=K_{r,t}(g-\eta)\le K_{s,t}f\le K_{s,t}h .
$$
Al bajar $\eta$ y tomar supremo sobre $g$ se obtiene la subcomposición. Para $h$ fijo, la independencia recién probada y las dos leyes individuales identifican la ley de la composición con la de dos hojas consecutivas. El supremo intermedio racional basta por continuidad de la suma de las dos hojas para cada origen y destino fijos. Por composición de la referencia y orden, las dos acciones coinciden casi seguramente. Para un dato independiente de **toda** la familia a componer se integra esa igualdad. A partir de una espiga, en una subdivisión se puede aplicar en cada corte la igualdad de dos intervalos a la misma espiga inicial y proceder por inducción. Esto evita cualquier elección simultánea de versiones para todos los perfiles continuos.

## 3. Dos usos distintos del contraste

En las líneas 77–89, al comparar una pareja fija $h,g$, escribamos $X=Kh(y)$, $Y=Kg(y)$. Para $a\ge0$,
$$
 (X-Y-a)^+\le K(h\vee(g+a))(y)-Y-a .
$$
La esperanza del mayorante se calcula por dos leyes individuales. Es finita por la integrabilidad de las acciones y la identidad de la **referencia** $P(h\vee(g+a))=Ph\vee(Pg+a)$. También funciona cuando una entrada es una espiga y la otra un perfil continuo. En el dominio racional una espiga en un racional no se pierde, y por variables separadas el supremo es el máximo entre la consulta a la espiga y el supremo del continuo. Sumando la desigualdad para la otra orientación se obtiene (Contraste). En su versión condicional debe usarse una referencia fresca, independiente también de los datos condicionados.

Por ejemplo, dados $H_i,H_k$ y el futuro $Q$, el paso de §4 requiere igualdad condicional en ley de $Z_i$ individualmente, y de todo $Z'$ conjuntamente. La primera se sigue aplicando al único $P H_i$ la función medible $Q_i$. La segunda es imagen de un único $P H_k$ por las funciones
$$
 a\longmapsto Q_i(H_i-H_k+a).
$$
Los dos centros posibles son independientes del exterior, por independencia de $R,K$ y la conclusión de §2 sobre intervalos contiguos. La igualdad de leyes de los extremos del paso se obtiene por composición con entrada inicial de la referencia independiente del bloque de $K$ que se compone. Ninguno de estos pasos empareja todas las salidas $P H_i$ con las de un único núcleo.

La cancelación a primer orden se hace con $m$ fijo dado el exterior. Al usar $B_m$, el término lineal se cancela entre ambas elecciones del centro por las leyes de cada $Z_i$, y $\mathbb E(B_m(Z')\mid\text{exterior})$ es el mismo. La proyección coordenada a coordenada sobre el cubo de radio $\alpha$ es contractiva en cada componente. Dentro del cubo $\|\nabla B_m\|_\infty\le C_k\alpha$ por la cota sobre la Hessiana. Fuera basta $2\|\nabla\varphi\|_\infty$. Esto da (Resto) con los dos excesos, sin evento condicionado de localización.

* **Futuro, líneas 142–154.** Ahora se condiciona sólo en pasado y centro. Se paga (Contraste) para $(A_i,A'_i)$ con $a=0$, para $(A_i,H_i)$ con $a=\alpha$ y para $(A'_i,H_i)$ con $a=\alpha$. Por linealidad de la esperanza se puede usar una misma columna fresca $G$ para escribir los tres mayorantes. No hace falta identificar ninguna distribución triple.
* **Centro, líneas 193–207.** Aquí se condiciona sólo en el pasado. Tanto $c=H_i(z)-H_k(z)$ como el indicador de constancia en $I^+$ son medibles en ese pasado aun si $z$ es irracional. La constante real se transmite por el encaje de §2. Para cada racional determinista $u\in I\cap[-L,L]$, con $\mathcal B$ el evento de celda buena,
$$
 \mathbb E\,{\bf1}_{\mathcal B}|A_i(u)-A'_i(u)|
 \le
 \mathbb E\,{\bf1}_{\mathcal B}
    |P_0 H_i(u)-P_0 H_k(u)-c| .
$$
En el éxito de (Local) el integrando derecho es nulo porque $(u-q,u+q)\subset I^+$ y ambas entradas difieren por $c$ allí. Se descuenta el fallo en la ley ordinaria por Cauchy–Schwarz, usando una segunda norma a lo sumo polinómica en $V$. El éxito no se agrega a la información condicionada. Este argumento sería inválido para un $u$ elegido por el ganador del futuro. N391 sólo lo usa sobre mallas deterministas.

## 4. Recortes y uniformidades interiores

Para un intervalo racional con comienzo $s_0$ y duración mayor que uno, el operador en las nuevas unidades es
$$
 \widetilde K_{u,v} f(y)
 =b^{-1}K_{s_0+b^3u,s_0+b^3v}\big(b f(\cdot/b^2)\big)(b^2y)
$$
con $b$ entero positivo suficiente. Las cuatro propiedades son invariantes por esta reindexación y la escala de $R$. Se trabaja a $0<T\le1$ y $\gamma$ fijo. En las cotas siguientes las constantes pueden depender de $\gamma,T,k$ y las parejas prefijadas, uniformemente en el paso de la partición de $[\gamma,T-\gamma]$.

Por la ley individual condicionada en el pasado, cada $A_j$ tiene la ley de una fila del paisaje hasta $t$, y $H_j$ hasta $s$, desde el mismo origen. En $A'_i=A_k+H_i-H_k$ la parábola de $A_k$ recibe la corrección
$$
 \frac{2(x_i-x_k)u+x_k^2-x_i^2}{s}.
$$
Por (Global), los residuos de los cinco perfiles tienen norma de cada orden uniformemente acotada al dividir por $(1+|u|)^{1/4}$. En el futuro de referencia las tres funciones que se maximizan tienen descuento cuadrático uniforme. El competidor cero y el descuento dan momentos de todos los órdenes para $b,b_1,b_2$, también para $m_i,Z_i,Z'_i$ por sus leyes a cada entrada. Con el control de residuos a nivel $V$, fuera de $L=V/8$ el término cuadrático domina $O_\gamma(V(1+|u|)^{1/4}+1+|u|)$ y el valor en cero, para $V$ grande. Todo ello se usa sin pedir independencia de las cinco curvas.

La [fórmula (104) de DOV v7](https://arxiv.org/pdf/1812.00309v7#page=57) es para incrementos del campo compensado a tiempos iguales. En cada ventana de ancho $6h$, para $h=q$ o $h=\rho$, se encadenan mallas diádicas con tolerancia $C(V+\sqrt j)\sqrt{h2^{-j}}$ en el nivel $j$. La unión sobre $O(2^j)$ aristas da fallo $C e^{-cV^2}$ por ventana. La variación de la parábola es $O_\gamma(V h)$. El número de ventanas es polinómico en $\ell^{-1}$, incluso para $\rho=\ell^{12}$. El mismo tipo de unión con (Par), a cualquier orden de momento, da el error de losa $V\sqrt\ell$ en $O((1+L/\ell)^2)$ cajas de lado $\ell$.

Para la referencia corta, si $|x|>3L$ y $|u|\le L$, $|x-u|\ge 2|x|/3$ y basta el descuento global. Dentro de la caja, a distancia $b_* q$ con $b_*\ge1$, la ventaja del descuento es
$$
 b_*^2\ell^{0.48}
 \quad\text{frente a}\quad
 O_\gamma\big((1+b_*)\ell^{0.495-\epsilon}+\ell^{0.5-\epsilon}\big).
$$
Para $b_*<1$ la segunda cantidad es $o(\ell^{0.4851})=o(\alpha)$ cuando $\epsilon<0.0099$. El competidor diagonal cierra (Local). Sólo se transfiere a $K$ la cercanía en valor, medible en la pareja entrada-salida. Esto basta para $|b_j-b|\le\alpha$ para $j=1,2$ y para pagar ambos excesos por Cauchy–Schwarz.

La malla de concordancia de §3 tiene $O((1+L/q)(1+q/\rho))=O(V\ell^{-12})$ evaluaciones por índice. La pérdida de Markov es $2\ell^{-4}$ y la oscilación a radio $\rho$ es $O_\gamma(\ell^{6-\epsilon})=o(\ell^4)$. Toda intersección de longitud positiva admite esa red racional, incluyendo por aproximación sus extremos. Las demás celdas se pueden omitir. Así la concordancia vale simultáneamente, sin multiplicar un error condicional por el inverso de la probabilidad de una celda buena.

## 5. Impugnación del contacto

Supongamos $x_i<x_k$ y sea $I=[z,z+q]$ una de las celdas. Bajo un mismo pasado, $H_k-H_i$ es no decreciente por la desigualdad de cruce, que también se obtiene pasando al límite en el orden de N383 §3. Si $x_i=x_k$ la diferencia es cero. La mala celda exige incremento estrictamente positivo en $I^+$. Si contiene en $[-L,L]$ un maximizador $u$ de cualquiera de las dos puntuaciones nuevas, los controles de §4 dan
$$
 b-(H_i+G)(u)\le 2\alpha,\qquad
 b-(H_i+G)(z-q)\le 2\alpha+O_\gamma(V\sqrt q)\le3\alpha.
$$
La primera desigualdad usa una vez el cambio en el máximo y otra el cambio de valor en $u$. El centro exigido por [N383 §1](../alternativas/dos_huecos_inversos.md) es $z'=z-q$, el ancho es $q'=3q$ y el contacto corresponde al **origen menor** $x_i$. Vale $3\alpha\le3(q')^{0.49}$. El supremo global domina la prueba en la ventana de radio $V^{-30}$ de N383. La columna $G$ se introdujo independiente de pasado y centro. Por estacionariedad temporal se la puede colocar a continuación del pasado. Se aplica la cota de N383 sin condicionar en un maximizador. Esta independencia es indispensable.

A $T,\gamma$ y lista fijos, para $\ell$ pequeño se tiene $|z'|\le L+2q<V$, $|x_i|,|x_k|,|y_i|\le V$ y $s,T-t\in[V^{-1},1]$. Con $\epsilon B_0<0.99$, $3q\le V^{-B_0}$ y $\log(1/(3q))\le V$ eventualmente. También basta $0.99\cdot0.24>30\epsilon$ para $4(3q)^{0.24}<V^{-30}$. Las potencias de $V$ del mayorante son fijas antes de escoger $\epsilon$. El término rápido $C_m V^{-m}$ sobre $O(V/q)$ celdas es $O_j(\ell^j)$ tomando $m\epsilon>j+0.99+\epsilon$. Se obtiene $CV^{C+1}q^{0.59}$ más error rápido.

### Comprobación del insumo y vía con recorte de las brechas

Revisé las dos ramas de N383 en el rango anterior. En la representación finita el último salto da una función de máximo corrido. Si aumenta $F_l$ en $[a,r]$, el último valor se obtiene a partir de un $v\in(a,r]$. Como $F_{l+1}$ es no decreciente, el exceso $Y_l^n(r)-Y_{l+1}^n(r)$ queda entre cero y la oscilación del hueco correspondiente. En la [inversión de DOV, (26), (27) y lema 5.3](https://arxiv.org/pdf/1812.00309v7#page=27), la suma de incrementos de índices crecientes telescopa en extremo final menos inicial **más** los huecos. La igualdad de alturas de las líneas en el extremo se obtiene restando los totales para $l$ y $l-1$ tras invertir. Así cada exceso es $B_l^*-B_{l-1}^*$ y domina el mínimo del hueco $l$. Los dos mínimos se buscan en el mismo ensamble, en longitud $X\le 2V^{5/3}$.

En ese rango hay una variante que evita necesitar la estimación ponderada por $A_{I'}^4$ de N383 §2. Basta la conclusión con un factor $V^C$ y error rápido. Para los extremos deterministas de las ventanas de [N328 §6.2](disjuntas.md), se exige $\mathcal A_1-\mathcal A_3\le V$ **en la ley original**. Hay sólo un número polinómico de extremos al enumerar pares de ventanas y fusionar sus ampliaciones. La condición depende de las puntas de cada ventana final para el par que se prueba. Los fallos se cobran por par antes de dividir por las probabilidades de aceptación.

Para justificar el costo rápido de cada fallo basta la densidad de Dyson a tiempo uno. El hueco reescalado entre la primera y la tercera línea tiene cola logcóncava $S_n$ por la logconcavidad de la densidad de la cámara y la integración de [N361 §2](../alternativas/trasladar_hoja.md), añadiendo la desigualdad lineal para el umbral. Por [DOV, teorema 2.1](https://arxiv.org/pdf/1812.00309v7#page=15) hay tensión. Como $S_n(0)=1$, se toma $b>0$ con $S_n(b)\le1/2$ para $n$ grande, y entonces $S_n(mb)\le 2^{-m}$. Pasando en el abierto de exceso y usando estacionariedad de las brechas se obtiene la cola exponencial uniforme deseada.

Con puntas admitidas, tras quitar una recta común las derivas de las tres cuerdas son $O(V)$. Para movimientos libres, el orden en media unidad desde huecos $d_1,d_2$ cuesta $CV^2 d_1d_2$ por reflexión y asociación con signos opuestos respecto del movimiento intermedio. Tras la primera entrada al umbral $b_1$, la supervivencia del primer hueco hasta tiempo $t$ cuesta a lo sumo $C b_1(t^{-1/2}+V)$. El tiempo medio hasta la parada del segundo, colisión o plazo, resulta $O(V b_1)$ en ventana de longitud acotada. El primer hueco en la parada tiene esperanza a lo sumo $C V^2b_1$ por muestreo opcional y no negatividad. La supervivencia reservada tras ambas entradas cuesta por tanto en promedio a lo sumo $C V^4 b_1 b_2$. El orden inverso da lo mismo. En ventanas separadas basta una prueba de un hueco en cada una. El paso a puentes cuesta una constante por dejar media unidad sin observar. Para quitar las barreras basta ahora (Ventanas) de N328 sin pesos. Allí el factor estimado en tercera norma es $\mathbb E[1/Z_I\mid\mathcal F_J]=1/\mu(N)$ por desintegración en el exterior de $I$. El desplazamiento de las puntas interiores preserva el orden exterior. La dominación al subir extremos admite la unión de los dos tramos exteriores por [Corwin y Hammond v2, lema 2.7](https://arxiv.org/pdf/1108.2291v2#page=7). El control subgaussiano de las oscilaciones de las líneas compensadas de [N371 §2](../alternativas/trasladar_paisaje.md) también da las cotas de $D,M$ usadas allí por encadenamiento. Se elige la ampliación grande una vez. En ventanas ampliadas disjuntas se multiplican las medias condicionales antes de Hölder. Así se obtiene $C V^C b_1 b_2+e_V$ en la escala requerida.

Los umbrales para las dos brechas son $O(V^C(q')^{0.49})$ y $O(V^C(q')^{0.12})$ después de retirar las oscilaciones. Si aparecen los dos aumentos, se paga además el contacto en **ambos** lados del intervalo fijo. Antes de tomar el límite, al fijar las líneas inferiores y las primeras fuera de los dos huecos libres, el segundo aumento está fijado. El primero es creciente en la primera línea libre y el contacto es decreciente al quedar fijas las alturas del centro. La asociación y el retiro de la barrera para el evento decreciente son los de [N326 §5](separacion_airy.md). La ley de las primeras líneas en los dos tramos usa los puentes ordenados por el [teorema 7 y (34)–(37) de O’Connell y Yor](https://maths.ucd.ie/~noconnell/pubs/oy02.pdf#page=9) en la muestra finita, y [Corwin y Hammond, teorema 3.1](https://arxiv.org/pdf/1108.2291v2#page=12) en la columna. El cociente de Vandermonde en el caso finito queda fijo por los extremos. La suma de los dos puentes libres tiene varianza cuatro por unidad. La reflexión da una potencia $(q')^{0.49}$ por lado, salvo factores polinómicos en $V$ con las puntas controladas. Sólo se multiplica el costo de estos dos puentes por la probabilidad **ordinaria** de ambos aumentos al reintegrar. El exponente total es $0.49+0.12+2(0.49)=1.59$.

Sin segundo aumento, su máximo corrido es constante en $[z'-(q')^{0.24},z'+q']$. El primer aumento fuerza la comparación entre el hueco primero a la izquierda y su mínimo en la celda. Junto con el contacto se obtiene el orden de tres movimientos a la izquierda y dos a la derecha tras quitar el condicionamiento en orden, con los inversos de aceptación de una ventana en cada ensamble. Las cotas por reflexión de [N333, líneas 208–214](../prueba/72_unicidad.md) dan exponente $3(0.49-0.12)+0.49=1.60$. Este uso sólo requiere el determinante para movimientos independientes. Los pasos de límite de N383 se hacen a parámetros fijos, ampliando el umbral de contacto para la transferencia por abiertos y usando cerrados para los mínimos de huecos y las oscilaciones. Por ello la aplicación posterior de la cota uniforme no pide convertir una convergencia de DOV en una tasa.

## 6. Suma, extremos y reconstrucción

Cuando los máximos nuevos se alcanzan en celdas buenas, basta evaluar una puntuación en el ganador de la otra para pagar $\ell^4$ en ambos sentidos. Donde rigen las demás cotas y hay una mala celda con tal ganador, $|b_1-b_2|\le2\alpha$. El costo restante es rápido en primera norma por Cauchy–Schwarz. Por (Resto) se paga por paso
$$
 O_{\varphi,k,\gamma}(\alpha\ell^4+\alpha^2 V^{C+1}q^{0.59})+O_{j,\gamma}(\ell^j).
$$
En $n=(T-2\gamma)\ell^{-3/2}$ pasos quedan las potencias $2.9851$ y $0.0543-(C+1)\epsilon$. Fijar
$$
 0<\epsilon<\min\{0.0099,\ 0.99/B_0,\ 0.99\cdot0.24/30,\ 0.0543/(C+1)\}
$$
y después tomar los órdenes de los errores rápidos basta. La comparación por funciones características identifica las leyes de los dos vectores en tiempos $\gamma,T-\gamma$ después de tomar $n\to\infty$ a $\gamma$ fijo.

En el inicio se compara con $K_{\gamma,T}\delta_{x_i}$ por (Contraste) con la misma hoja futura independiente de $R_{0,\gamma}$. El mayorante es la primera norma del incremento al variar el tiempo inicial en el paisaje de referencia. Se anula por continuidad y momentos uniformes, y se usa la convergencia en probabilidad de §2 para el operador recortado. En el final se emplea la ley condicional individual dada la primera hoja de referencia y se conserva su evaluación en $y_i$. La diferencia tiende a cero en probabilidad y se une sobre la lista finita. No hace falta uniformidad en $\gamma$ del costo interior.

Quedan identificadas todas las evaluaciones de las espigas unitarias dentro de cada intervalo. Sólo ahora el máximo de las salidas de esas espigas con sus constantes racionales tiene la ley de la salida desde la combinación finita. El orden y la igualdad de leyes dan la igualdad casi segura. Para una lista de intervalos solapados, subdividir por todos los tiempos produce operadores elementales independientes. Cada consulta se recupera por composición de sus extensiones medibles. Se obtiene la ley conjunta numerable. La extensión continua conjunta de las consultas unitarias se transporta de la referencia por criterios numerables de continuidad uniforme en compactos separados de la diagonal temporal. Así el paisaje está definido en el espacio original. Para las salidas dadas en $UC_0$ se concluye en todos los destinos por §1.

En particular, no hace falta DZ 1.1 ni su lema 3.2. Los usos puntuales de los capítulos 70, 72 y 73 son la deducción de (Global) desde (Par), el encadenamiento espacial, la reflexión para dos y tres movimientos y la geometría de referencia. No se necesita la conclusión (Unicidad-campo) en la prueba de su alternativa.

## 7. Versiones comprobadas

Fechas locales del 15 de diciembre de 2026, huso de Santiago. Se verificaron los resúmenes SHA-256 de las versiones leídas.

| Fuente | Hora | SHA-256 |
|---|---|---|
| [N391](../alternativas/identificar_espigas.md) | 06:54:58 | `e6a4bece58dd51dd53556c81a26f90568fb1ffe824ba80a3cb8ce7dc7c55d9b9` |
| [N383](../alternativas/dos_huecos_inversos.md) | 06:25:42 | `3b3bd1ac73458a37f4db851d8bcf7518a90dacd01e9bdbcf08b4562a0afee13c` |
| [N229](../prueba/70_interfaces.md) | 00:52:20 | `8ad3c73df092a9083c8d2be1cce48bbe658807dd9cd88d67559a8ff6b6d09801` |
| [N232](../prueba/73_referencia.md) | 00:52:20 | `7310862c0d6d271d44b049e97c1c35a2ff049d36751b67c69d1349f831d27a68` |
| [N333](../prueba/72_unicidad.md) | 04:49:48 | `2667900d18ddfd803944a82aa00c3cf90548e1996476fe294756cbad398cddf4` |
| [N326](../lecturas/separacion_airy.md) | 04:35:44 | `1fe42614bd6b9606ec0314d9d248ab675a2fab9d13acfa2707defd3e0264ae5a` |
| [N328](../lecturas/disjuntas.md) | 04:43:38 | `fd20862db06b1671f4e5f1a0724f94e30f4564fb1d7dc6d91de06b09a0b9b1c4` |
| [N361](../alternativas/trasladar_hoja.md) | 05:45:26 | `f0c2a41dc14c3beafeb78886d1c0d2c45a7d0445021ab4f27262d94bd30f39f4` |
| [N371](../alternativas/trasladar_paisaje.md) | 05:56:51 | `66a93c868fd4ee12251046fffcfb62b150b8b0aaa28e0afba78f6f69a973fc3c` |
