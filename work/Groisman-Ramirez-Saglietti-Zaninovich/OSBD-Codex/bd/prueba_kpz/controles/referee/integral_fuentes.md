# Dictamen independiente sobre las fuentes de la prueba bilateral

15 de diciembre de 2026 · Copia congelada «articulo_20261215_1311»

## Alcance y veredicto

Examiné las 48 llamadas bibliográficas y las 19 entradas de la copia, las hipótesis que se toman de las fuentes y los principios probabilísticos auxiliares de uso más delicado. Usé las versiones enlazadas en la bibliografía para la numeración. Los 57 archivos pasan el cotejo SHA-256 de la copia. El PDF tiene huella `f28781231fdcb97f35dc76f9d9ccba97d440ee287e7920902c2ed3fcb9e997c9`. La revisión se hizo sobre el TeX del artículo y las fuentes públicas, con independencia de otros informes. En los dos borradores de FPP contrasté el TeX de los archivos fechados, identificados por el registro del repositorio. No pude cotejar directamente los dos PDF remotos de esos borradores.

**Resultado falso o laguna probatoria por dependencia externa.** No encontré ninguno. El dictamen se refiere a la suficiencia de los enunciados invocados y a los pasos que los conectan con este artículo. Quedan fuera de un aval global las pruebas originales de los teoremas externos y la totalidad de las estimaciones propias de deposición.

**Corrección demostrada.** En la versión de MQR que se cita hay una errata en la definición escrita de cercanía de hipógrafos. La formulación de Hausdorff allí indicada y el criterio secuencial dan el paso del apéndice A. Doy debajo la verificación en esta aplicación.

**Detalles que ampliaría.** Recomiendo fijar la simetría usada con NQR mediante una referencia directa, especificar las hipótesis macroscópicas al resumir el antecedente de Seppäläinen y precisar algunas atribuciones. Además, si se admite una dependencia adicional, se puede verificar la identificación del paisaje desde el final de §46 con el teorema 1.3 de DZ. Desarrollo la deducción exacta sin usar las conclusiones de §§47–48.

Las flechas lógicas que controlé son las siguientes.

1. Las estimaciones de deposición y la construcción del candidato son internas. Los antecedentes históricos y los borradores sobre otros modelos orientan los métodos.
2. DOV proporciona el campo de referencia y su aproximación browniana. BSS proporciona la ley conjunta de ciertos perfiles estacionarios y la invariancia de sus incrementos para ese campo. El artículo deduce las lecturas locales exactas, la media, la igualdad de las transiciones y la identificación conjunta.
3. Las leyes con nombre se identifican después. NQR, MQR y FS intervienen en el apéndice A. CQR fija la constante GOE. CFS documenta una identidad que el apéndice vuelve a justificar. No se emplea ninguna de estas identificaciones como entrada para probar las propiedades estacionarias del candidato.

## 1. El campo de referencia y las lecturas locales

### DOV en §§41–42 y 47

La [definición 10.1, el lema 10.2 y el teorema 10.9 de DOV v7](https://arxiv.org/pdf/1812.00309v7#page=54) cubren continuidad en el dominio abierto $s<t$, existencia y unicidad en ley, composición simultánea y hojas independientes para intervalos de interiores disjuntos. La hoja de duración $q^3$ tiene escala vertical $q$ y horizontal $q^2$. El alcance de la independencia en §41 requiere un paso. Para una lista finita de evaluaciones de las restricciones se particiona en todos los tiempos de esa lista. La composición y la continuidad recuperan cada evaluación por supremos sobre tuplas racionales de puntos de corte. Intervalos dentro de una misma restricción pueden compartir hojas, dos restricciones de interiores disjuntos utilizan familias disjuntas. Se pasa a restricciones completas con una lista densa numerable, tomando límites interiores para las fronteras. Esto no presupone independencia espacial.

Con $w=t-s$, la transformación de sesgo de DOV añade al campo desplazado por $(cs,ct)$ en los dos extremos el término
$$
  \big[(x-y-cw)^2-(x-y)^2\big]/w .
$$
Con la traslación común, esto da la estacionariedad separada de los argumentos de la hoja corregida por la parábola. La inversión de ese lema transforma $(x,s;y,t)$ en $(-y,-t;-x,-s)$. En §47, para la columna con destino $y$, queda exactamente $R(-y,0;-x,w)$ tras una traslación temporal. La ley de una columna se obtiene con una sola lista de picos de alturas $-b_i$ y umbral de salida cero. Las alturas repetidas en el mismo sitio corresponden al menor de los umbrales $b_i$. En este paso aún no se conoce la ley conjunta de varias columnas.

La [proposición 10.6 de DOV](https://arxiv.org/pdf/1812.00309v7#page=58) da en la caja de radio $m\ge2$ el factor $w^{1/3}\log^{4/3}(4m/w)$ y una constante aleatoria con cola superior $Cm^{12}\exp(-cb^{3/2})$ en el nivel $b$. Son los exponentes usados en §41. A duración uno, trasladar la **hoja corregida** da momentos uniformes en cualquier cuadrado unidad. Sumando momentos de orden $p>8$ sobre $\mathbb Z^2$ se obtiene el peso de potencia $1/4$ anclado en cualquier punto determinista. Para órdenes menores se usa un momento mayor. No hace falta una constante aleatoria simultáneamente uniforme en todos los anclajes.

### La aproximación de DOV y el acoplamiento de §42

Los [teoremas 1.5 y 11.1 y las ecuaciones (112)–(113) de DOV](https://arxiv.org/pdf/1812.00309v7#page=60) usan filas brownianas estándar bilaterales independientes. La coordenada de entrada es $(s+2xn^{-1/3},-\lfloor ns\rfloor)$ y la normalización del paso browniano $B$ es
$$
 n^{1/6}\{B-2(t-s)\sqrt n-2(y-x)n^{1/6}\}.
$$
La convergencia uniforme en probabilidad sobre cada compacto de duraciones positivas que necesita el manuscrito se sigue del control más fuerte allí enunciado. La varianza de estas filas es uno. La varianza dos de los perfiles estacionarios aparece más adelante.

Comprobé el argumento que convierte esa convergencia en un acuerdo exacto fuera de un suceso de probabilidad pequeña.

- Al visitar abscisa $w$ y fila entera $i$, tomar $u=-i/n$ y $z=(i+nw)/(2n^{2/3})$ recupera el punto exacto para la parametrización de DOV. Un paso vertical mueve $z$ en $-1/(2n^{2/3})$. La salida exige visitar el anillo de radios $D,D+1$.
- Extender a tiempos $-1,2$ antes de cortar garantiza cinco términos con duraciones en $[1,2]$. Los incrementos de una fila cortada son aditivos. El centrado también lo es. A $D,y$ fijos hay acceso a las conexiones exteriores para $n$ suficientemente grande. No se toma un supremo sobre duraciones que lleguen a cero.
- Si $|x-y|\le D/4$ y $|z-y|\ge D$, la pérdida parabólica es al menos $[(3/4)^2+1]D^2/2-D^2/16=23D^2/32$. Trasladar el límite para poner $y=0$ permite usar la caja de radio $D+2$. La cola anterior vence cualquier potencia de $D^{-1}$. Se toma primero el límite en $n$ con el compacto fijado. La cota resultante es por centro.
- Se conservan **incrementos** de cada fila en el intervalo determinista de la franja y se completan los demás con incrementos privados. Conservar niveles anclados podría crear una dependencia espuria. Para grupos separados en más de $2D$ las partes conservadas son independientes. El costo de salida se paga marginalmente para original y copia.
- En registros densos numerables el acuerdo de todas las entradas de una ventana es un cerrado. Por Portmanteau su probabilidad en el límite es al menos el límite superior de las probabilidades previas. Las marginales tienen extensión continua y medible. La independencia de los grupos pasa por productos de leyes. Si se necesita adjuntar las copias a otro acoplamiento con la misma marginal, hay desintegración en espacios estándar de Borel. Esto justifica el uso posterior en pruebas meramente medibles.

El orden de Monge usado en §47 también puede pasarse por este modelo en listas racionales de extremos. Al cruzarse las trayectorias se intercambian las continuaciones con suma idéntica de incrementos. Los centrados afines cancelan. Basta la convergencia conjunta en la lista y luego continuidad. No hace falta un teorema de convergencia de geodésicas en el modelo browniano.

## 2. Horizonte estacionario e independencia de ramas

### BSS en §§41, 47–48

En [BSS v8, §§2.1, 2.3–2.4 y teorema 2.1](https://arxiv.org/pdf/2203.13242v8#page=5), el coeficiente de difusión $\sqrt2$ significa varianza dos por unidad de longitud. El índice $\xi$ significa deriva $2\xi$. El teorema requiere independencia del horizonte inicial y de la familia de hojas futuras desde cero. Elegirlo independiente de todo el campo de referencia cumple esa condición. A cada tiempo determinista positivo se preserva la ley conjunta de los perfiles **tras restar a cada uno su valor en cero**. Las hipótesis de crecimiento (2.4) de la parte sobre atracción no son necesarias para la invariancia.

En §41 la media se demuestra por separado. Si $m_t(u)=\mathbb E(\mathcal L_tg_u)(0)$, se conserva el nivel de salida del primer tramo como sumando, se reancla su perfil y se usa la independencia del tramo siguiente. Esto da $m_{s+t}(u)=m_s(u)+m_t(u)$ incluso cuando el nivel y el perfil reanclado están correlacionados. La sustitución $x=ut+t^{2/3}z$ deja el término $u^2t-t^{1/3}z^2$. Al restar $\beta(ut)$, de media cero, y escalar, las cotas de §41 sobre el máximo y la oferta en $z=0$ dan integrabilidad y $|m_t(u)-u^2t|\le Ct^{1/3}$. Aplicado a múltiplos enteros de $t$ prueba la identidad exacta. La esperanza de Baik–Rains no interviene.

La [ecuación (D.1), definición D.1 y observación D.2 de BSS](https://arxiv.org/pdf/2203.13242v8#page=63) dan la ley de las listas de §47. Para $a_1<\dots<a_k$ los índices son $a_i/2$. La operación para dos entradas ancladas es
$$
 f(x)+\sup_{z\le x}(g-f)(z)-\sup_{z\le0}(g-f)(z).
$$
Iterar desde la última fila y restar el valor final en cero elimina las constantes intermedias. Antes del anclaje resulta el supremo de
$$
 B_1(x)+\sum_{j=2}^i(B_j-B_{j-1})(p_j),\qquad
 p_i\le\dots\le p_1=x .
$$
Cada diferencia tiene deriva positiva hacia la derecha y tiende a menos infinito hacia la izquierda. La definición para listas arbitrarias permite proyectar a dos índices no consecutivos.

El control de independencia en esta parte es especialmente sensible.

- Para un corte determinista $z_0$, reescribir los dos supremos de la componente de mayor deriva tras sustraer $(C_2-C_1)(z_0)$ muestra que sus incrementos a la izquierda sólo usan incrementos de $C_1,C_2$ hasta $z_0$. A la derecha los de la componente de menor deriva sólo usan los de $C_1$ después del corte. Vale también para $z_0<0$. La afirmación afecta a incrementos. No se infiere independencia de los niveles ni independencia a partir de un corte aleatorio elegido por maximización.
- Tras el cambio de orientación en la columna, la rama izquierda de mayor deriva, recorrida al revés, y la derecha de menor deriva, recorrida hacia delante, dan las dos derivas $-\Lambda$ en las cotas inferiores. Se usa la ley conjunta de salida para la referencia. Las ramas superiores no tienen que ser independientes. En la cota por celda se descarta el suceso de buen acoplamiento después de deducir las desigualdades necesarias. Condicionar en su éxito invalidaría la multiplicación de probabilidades.
- En §48 las constantes de anclaje de $R_sU_i$ se controlan aparte. Sólo se utiliza la invariancia de la referencia con la entrada original. La perturbación determinista de las trayectorias se trata por cambio de densidad, sin extender la invariancia a una ley perturbada ni atribuir previamente al candidato la invariancia conjunta.

En §47 la probabilidad de orden estricto para $n=2,3$ tiene la potencia correcta $h^{n(n-1)/2}$. Sin deriva y con varianza dos, el intercambio a la primera colisión produce el determinante de densidades de transición, como en [Karlin y McGregor, *Coincidence probabilities*, 1959](https://msp.org/pjm/1959/9-4/pjm-v9-n4-p13-s.pdf#page=4). Al factorizar los términos gaussianos queda el Vandermonde en $e^{hb_i/2}$. Las derivas distintas se añaden **después**, usando que los puentes condicionados a los extremos no cambian. El cociente de densidades de los extremos queda dominado por $C\exp(C\sum |b_i|)$, integrable con el resto gaussiano y los factores polinomiales. Para las dos ramas independientes las potencias $1$ y $3$ se suman. Es razonable agregar la atribución aunque el argumento ya está escrito.

## 3. Control alternativo de la identificación conjunta

La introducción y §47 atribuyen a [Dauvergne y Zhang, DZ v3, §§2–4, en particular proposición 3.8](https://arxiv.org/pdf/2412.13032v3#page=19), la estrategia de reemplazo de intervalos y uso del horizonte. El texto da su propio argumento. Como verificación independiente de la conclusión de §48, el [teorema 1.3 de DZ](https://arxiv.org/pdf/2412.13032v3#page=5) se puede aplicar ya al final de §46. Importa elegir ese teorema. El teorema 1.1 de DZ pide marginales de varios tiempos que no se deducen de una sola marginal de un pico.

Sea $NW$ el conjunto de perfiles con soporte activo finito no vacío en $\mathbb Q$, alturas activas racionales y valor $-\infty$ fuera. Para tiempos racionales $s<t$ defínase
$$
 K_{s,t}f(y)=\max_{x\in\operatorname{supp}_{\rm act} f}
       \{f(x)+\mathcal M(x,s;y,t)\},\qquad K_{s,s}f=f .
$$
El espacio $UC_0$ de [DZ, (2)](https://arxiv.org/pdf/2412.13032v3#page=2) admite perfiles semicontinuos superiores finitos en algún lugar y con $\limsup_{|y|\to\infty}h(y)/y^2\le0$. La cota parabólica de §41, trasladada al intervalo por estacionariedad, da continuidad y decrecimiento cuadrático de estas salidas para $s<t$. La familia de entradas y tiempos involucrados es numerable. Las cuatro hipótesis de DZ se verifican así.

1. Para cada $f$, §46, la estacionariedad temporal y la [fórmula (6) de DZ](https://arxiv.org/pdf/2412.13032v3#page=4) dan la ley del proceso espacial completo $h_{t-s}f$. La definición en duración cero da el caso restante.
2. Los operadores sobre intervalos disjuntos son funciones de las restricciones independientes de §41.
3. Si $g\le K_{s,r}f$, sustituir la cota en cada oferta de $K_{r,t}g$ y usar composición da $K_{r,t}g\le K_{s,t}f$. El caso $s=r$ es monotonía directa.
4. Sumar una constante racional a la entrada suma esa misma constante a la salida.

La conclusión de DZ proporciona **un mismo** paisaje que representa simultáneamente esos operadores. Tomando un pico de altura cero en cada origen racional se recuperan las evaluaciones del campo en una familia densa y la continuidad da la ley completa. Esta deducción opcional parte de §46 y de las propiedades estructurales de §41. No verifica las estimaciones anteriores a §46 ni se necesita para hacer válido el uso actual de las fuentes.

## 4. Punto fijo, leyes de un punto y normalizaciones

### La hoja transpuesta del apéndice A

El enunciado utilizado de [NQR v3, (4.1)–(4.2) y corolario 4.2](https://arxiv.org/pdf/2002.02922v3#page=8) corresponde a una duración fija y un perfil inicial determinista de $UC$ de MQR. El perfil del lema es semicontinuo superior, finito en algún lugar, admite $-\infty$ y tiene cota superior lineal. El crecimiento parabólico negativo de la hoja confina los optimizadores en un compacto para destinos en cualquier compacto fijado. La semicontinuidad da existencia del máximo. La parábola añadida al definir la hoja en esa convención se cancela con la del operador. En la fórmula impresa de NQR se invierte el orden espacial de los argumentos respecto de la convención origen–destino del artículo.

DOV, lema 10.2, da la inversión conjunta con reflexión de ambos signos. Para cancelar los signos el apéndice obtiene reflexión pura de la simetría de los relojes bilaterales a precio cero, característica cero y módulo de continuidad de §19, que absorbe un error de redondeo de a lo sumo un sitio en cada extremo. Se usa tras identificar el campo en §48. La identificación anterior no usó este lema del apéndice, por lo que no hay circularidad.

Es posible quitar incluso esa dependencia interna. El [lema B.1(iii) de BSS](https://arxiv.org/pdf/2203.13242v8#page=49) da reflexión espacial e inversión temporal por separado. La [proposición 14.1, ecuación (14.2), de Dauvergne y Virág v4](https://arxiv.org/pdf/2104.08210v4#page=108) dice directamente que una hoja tiene la misma ley al trasponer sus dos argumentos. Recomiendo citar el lema de BSS, que ya figura en la bibliografía. Bastan una hoja y la traslación temporal. Ninguna de estas referencias autoriza trasponer independientemente las distintas hojas de intervalos superpuestos.

### Airy, GUE y GOE en §51

La [definición 8.1 de DOV](https://arxiv.org/pdf/1812.00309v7#page=40) fija la fila con origen cero como la línea superior del ensamble parabólico. Según [§2.3 y teorema 2.3 de DOV](https://arxiv.org/pdf/1812.00309v7#page=15), esa línea es $\mathcal A_2(y)-y^2$ en la notación de §51 y en cero tiene ley GUE Tracy–Widom. El subíndice 1 de la primera línea del ensamble de DOV designa el índice de línea. El proceso Airy$_1$ de MQR es el que proviene de la entrada plana.

La inversión de DOV basta para el máximo de la hoja sobre los orígenes, pues el cambio $x\mapsto-x$ conserva el conjunto de optimización. El [teorema 1 de CQR v4](https://arxiv.org/pdf/1106.2717v4#page=1) da $F_{\rm GOE}(4^{1/3}w)$ para ese máximo en $w$. En consecuencia la variable es $2^{-2/3}G_1$ y la constante de varianza es $2^{-4/3}$. Las [ecuaciones (4.14)–(4.15) de MQR v3](https://arxiv.org/pdf/1701.00018v3#page=26), con el pico en cero y la entrada plana respectivamente, dan para esta última $2^{1/3}\mathcal A_1(2^{-2/3}y)$. Son leyes de procesos espaciales consideradas por separado. El acoplamiento de los tres perfiles se apoya en el mismo campo límite construido en el artículo. La convergencia de momentos conjuntos se deduce de las cotas propias y Hölder. No se infiere de convergencia débil solamente.

### TASEP y la errata de MQR

Usando [MQR, (2.1), (3.1) y (3.3)](https://arxiv.org/pdf/1701.00018v3#page=13), las etiquetas crecen hacia la izquierda. La partícula 1 inicial es la más a la derecha entre las ubicadas estrictamente a la izquierda de cero. Con ocupaciones Bernoulli independientes de parámetro $1/2$ la pendiente inicial tiene pasos simétricos de módulo uno. Cada cruce del enlace $(-1,0)$ aumenta en uno la etiqueta que fija la altura en cero, de modo que $\mathfrak h_\tau(0)=-2N_\tau$. Con $\tau=2\epsilon^{-3/2}$,
$$
 \sqrt\epsilon\,\mathfrak h_0(2\epsilon^{-1}x)
       \Longrightarrow \beta(x),\qquad
 Z_\epsilon=\frac{\tau/2-2N_\tau}{(\tau/2)^{1/3}} .
$$
La varianza espacial límite del perfil es dos. El cuarto momento de los incrementos interpolados da compacidad local. El máximo en radio $2^{j+1}$ tiene norma de orden dos acotada por $C2^{j/2}$ por la desigualdad maximal en cada semieje. Después de dividir por $1+|x|$ hay suma finita sobre los anillos, de donde sale la convergencia en el espacio ponderado de §46. En la realización de convergencia casi segura queda una cota lineal común para toda la sucesión, fijada la realización.

En [MQR v3, §3.1, p. 14](https://arxiv.org/pdf/1701.00018v3#page=14) se imprime $B_\delta(H_1)\subseteq H_2$ y la inclusión recíproca con los índices permutados. Esto falla incluso para dos hipógrafos iguales de una función constante finita. La propia fuente especifica la distancia de Hausdorff y a continuación da el criterio secuencial. La condición correcta es $H_1\subseteq B_\delta(H_2)$ y $H_2\subseteq B_\delta(H_1)$. Para los perfiles continuos de esta aplicación, en $[-M,M]$ y con $C_M$ una cota superior común, basta comparar verticalmente los puntos a abscisa fija. Con la métrica de altura de MQR se obtiene
$$
 d_H(H_n^M,H^M)\le\sup_{[-M,M]}|e^{f_n}-e^f|
              \le e^{C_M}\|f_n-f\|_{\infty,[-M,M]}\longrightarrow0 .
$$
También se cumple directamente el criterio secuencial dado allí. Conviene añadir la desigualdad en el apéndice A para evitar toda ambigüedad al reproducir la consulta.

Los [teoremas 3.8 y 3.13 de MQR](https://arxiv.org/pdf/1701.00018v3#page=19) sirven con estos datos. El paso a perfiles que tienen partículas arbitrariamente a la derecha está contemplado en §3.4. Condicionando en los datos realizados y preservando independencia de la dinámica, el teorema 3.8 da la convergencia a una observación fija. Se integran pruebas acotadas. El 3.13 también admite datos aleatorios independientes. La vía por el 3.8 evita exigir continuidad de evaluar en cero en todo el espacio $UC$. La entrada browniana satisface casi seguramente la cota de crecimiento y se puede aplicar el lema de duración fija condicionalmente.

### Ferrari–Spohn y Baik–Rains

Por traslación, los cruces por $(0,1)$ tienen la misma ley que los anteriores. En [FS v3, (1.11) y (1.14)](https://arxiv.org/pdf/math-ph/0504041v3#page=4) la altura allí es $+2N_\tau$. Tomando $\rho=1/2$, $\chi_{\rm ex}=1/4$ y $w=0$ la característica tiene velocidad cero y el suceso de FS es
$$
 \tau/2-2s\chi_{\rm ex}^{2/3}\tau^{1/3}\le 2N_\tau
   \quad\Longleftrightarrow\quad Z_\epsilon\le s ,
$$
pues $2\chi_{\rm ex}^{2/3}=2^{-1/3}$. El [teorema 1.2 de FS](https://arxiv.org/pdf/math-ph/0504041v3#page=6) da límites de integrales en intervalos acotados. La monotonía acota la función de distribución en un punto entre los dos promedios en los intervalos adyacentes de igual longitud. Hacer tender la longitud a cero en los puntos de continuidad justifica el paso a la ley. El corolario 1.3, (1.20), y la [proposición A.1, (A.7)–(A.8)](https://arxiv.org/pdf/math-ph/0504041v3#page=40) dan la derivada de $F_{\rm GUE}(s)g_{\rm BR}(s,0)$ con ese signo. La [fe de erratas editorial de FS](https://link.springer.com/content/pdf/10.1007/s00220-006-1559-y.pdf) concierne a las figuras y no altera este argumento.

Como contraste, el [corolario 2.3, (2.9), de CFS v3](https://arxiv.org/pdf/1611.06690v3#page=6) escribe la misma ley para el supremo de $\sqrt2B(x)+\mathcal A_2(x)-x^2$, con $B$ estándar independiente. La atribución del apéndice es precisa. La prueba por TASEP mantiene explícita la verificación de signo y escala sin tener que importar como hipótesis esa identidad variacional.

## 5. Alcance de los antecedentes y atribución de métodos

### Modelos y resultados históricos

| Fuente primaria | Qué cubre y qué se atribuye |
|---|---|
| [Kardar, Parisi y Zhang, 1986](https://doi.org/10.1103/PhysRevLett.56.889) | Identifica la clase y su denominación física. El artículo bilateral prueba sus propias escalas y su convergencia. |
| [Seppäläinen, SBD v1, (2.1), teoremas 1 y 2](https://arxiv.org/pdf/math/9906193v1#page=4) | La regla coincide. La forma de semilla es cóncava y continua en el interior de la región de alcance. Para los datos macroscópicos, bajo A rige la ley fuerte simultánea. Bajo B y C hay restricciones de continuidad temporal por la derecha y bajo C la conclusión es en probabilidad. El resumen introductorio es válido. Agregaría «bajo hipótesis sobre los datos iniciales macroscópicos». |
| [Chatterjee, StBD v3, teorema 1.1](https://arxiv.org/pdf/2110.10294v3#page=2) | Existencia de una ley estacionaria de gradientes invariante por traslaciones y con primeros momentos finitos. El gradiente allí se escribe $h(x+e_i)-h(x)$. Un cambio de signo o de origen del enlace conserva esas propiedades. La selección por dirección y la unicidad para la minimización se demuestran en el artículo. |
| [Penrose, Growth v1, (2.2), (2.10), teorema 2.2, (2.13)](https://arxiv.org/pdf/math/0608540v1#page=4) | En dimensión uno, vecindad intervalo $\{-1,0,1\}$ y desplazamientos verticales $D(0)=1$, $D(\pm1)=0$, la rugosidad al cuadrado es la varianza de la altura ya depositada desde el estado plano. Importa distinguir esa altura de la que tendría la siguiente llegada. Se obtiene un límite inferior positivo de la varianza dividida por $\log t$. |
| [Sudijono, Sud v1, teorema 1.1](https://arxiv.org/pdf/2609.24056v1#page=2) | Para la regla asíncrona plana en $d\ge1$, la cola en torno de la media es a lo sumo $C_d\exp[-c_dr^2/(t+r)]$ para $t\ge1$, con varianza $O_d(t)$. |
| [Chatterjee, Surf v3, §2.2 y teorema 2.2(3)](https://arxiv.org/pdf/2103.09199v3#page=6) | El ejemplo con ladrillos aleatorios simultáneos se construye con ruido gaussiano transformado. La cota $Ct/\log t$ es para ese modelo síncrono dentro de una clase de reglas de máximo. La introducción distingue los mecanismos. |
| [Groisman, Ramírez, Saglietti y Zaninovich, GRSZ v2, (2), teorema 1.1(i)](https://arxiv.org/pdf/2504.15837v2#page=3) | La semilla en uno pertenece a la clase $S\le G\le F$. El límite GUE exige $\alpha(t)\to\infty$ y $\alpha(t)=o(t^{3/7}(\log t)^{-6/7})$. La regla unilateral suma uno al máximo incluso al cambiar de columna. El antecedente se restringe al régimen cerca del eje y a esa regla. |

### Fuentes metodológicas y geodésicas

- [Janjigian, Rassoul-Agha y Seppäläinen, JRS v1, §§4–7](https://arxiv.org/pdf/2611.33433v1#page=12) tratan cruces localizados, modificación del entorno, escala característica, control multiescala y testigos disjuntos en crecimiento de esquina. §2 respeta la diferencia entre pesos independientes en vértices y las visitas reiteradas a un reloj. Los pasos para la regla bilateral se argumentan dentro del texto.
- El [registro público de versiones](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/README.md) identifica exactamente los dos archivos del 13 de diciembre como **planar v3**, 14:53:02 UTC, y **landscape v1**, 17:51:29 UTC. Son borradores generados con IA y así se los describe. Usé los archivos fechados, ya que la numeración de un texto vivo puede cambiar.
- En [Planar v3](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex) corresponden las remisiones de §7 a §§10–12 sobre orientación y separación, de §10 a §§4–5 sobre cruces disjuntos y modificación local, de §16 a §§15–16 sobre costos nulos, de §32 a §§22–25 y 29–30 sobre respuesta, capas, comparación de exteriores, y de §38 a §23 sobre condición browniana y segunda derivada. Añadiría, si se desea dar más detalle de procedencia, §3 de esa fuente junto a §6 del artículo y §31 junto a la elección sin sesgo de §§34–35.
- En [FPPDL, landscape v1, subsección «The cubic factor»](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T175129Z/landscape.tex), el cambio de deriva relaciona la corriente cuadrática con una derivada de generadores. Es la idea citada en §43. El desarrollo formal por órdenes fijos, el suavizado y las pruebas adaptativas de §§43–46 se justifican en el artículo. La aplicación a FPP de aquella fuente es condicional a sus propias estimaciones. La prueba bilateral no toma esas estimaciones ni el teorema de identificación de ese borrador como hipótesis.
- [Dauvergne, Networks v2, lema 3.3, puntos 1 y 3](https://arxiv.org/pdf/2302.07802v2#page=25), contiene la aproximación por extremos racionales con coincidencia en el interior y la unicidad del subcamino estrictamente interior. §50 distingue esos hechos del control de momentos del número de restricciones discretas. El paso a optimizadores discretos exactos con extremos variables necesita el argumento adicional de §50. El lema de Networks por sí solo no lo implica.

## 6. Herramientas estándar y pasos que exigen cuidado

### Relojes, cambios de medida y testigos

- **Inserción de puntos.** §1 deduce la identidad de Mecke por condicionamiento en el número de marcas. En §23 la iteración ordenada cuenta tuplas de puntos distintos. La restricción temporal $t_1<\dots<t_k$ fija un solo orden, de modo que no corresponde dividir además por $k!$. Se incluyen saltos de recompensa cero y la tupla vacía. Para la extensión a todo el espacio bastan cajas finitas y Tonelli. Los indicadores de elección se mantienen dentro de la integral. Véanse [Last y Penrose, teoremas 4.1 y 4.5](https://stoch.math.kit.edu/img/Last/lastpenrose2017.pdf#page=39).
- **Asociación y ocurrencia disjunta.** En §23, fijada la tupla, el lado a revelar es determinista. La elección de esa tupla decrece con el fondo y la existencia de un rival en el lado no revelado crece. Se puede aplicar asociación al indicador del rival y al complemento de la elección, con el criterio de representante ya resuelto en el lado revelado. Es la situación del [teorema 20.4 de Last y Penrose](https://stoch.math.kit.edu/img/Last/lastpenrose2017.pdf#page=229). En §2 el lema sobre ocurrencia disjunta es una versión de la [desigualdad de van den Berg y Kesten](https://doi.org/10.2307/3213860). El texto la demuestra. Tras acotar la intersección por abajo con la ocurrencia disjunta de las dos secciones de índice cero, el coeficiente de esta última es $1-2p\ge0$ y la diferencia con el producto vale $p^2(a_1-a_0)(b_1-b_0)\ge0$. Condicionando el adelgazamiento sobre una nube de intensidad multiplicada por $l$, dos adelgazamientos comparten intensidad $1/l$. Sustituirla por dos copias cuesta a lo sumo $3V/l$ en volumen $V$, por [marcación de Poisson](https://stoch.math.kit.edu/img/Last/lastpenrose2017.pdf#page=54). Las probabilidades condicionales convergen en $L^2$ y los productos son acotados. Las aplicaciones a caminos en §§8, 10, 16, 18, 21 y 25 usan como certificados las marcas de caminos factibles, incluidos los saltos. Ser elegido por desempate no sería por sí mismo un suceso creciente.
- **Tiempos elegidos y reasignación.** En §2 se suman dos argumentos de parada sobre grillas, retomando la ley ordinaria para el recorrido inverso. En §7 el cambio de índices es predecible. Para un conjunto finito de índices de destino, cada uno recibe exactamente una fuente de tasa uno sin reutilización simultánea. El producto exponencial que da la función generatriz condicional es acotado en tiempo acotado para $0<\theta_i\le1$, de modo que la compensación da una martingala verdadera. En el otro cambio de §7, donde el tiempo se elige mediante la trayectoria, se usa inserción y transformación inyectiva de tiempos con control del jacobiano inverso. La propiedad de Markov fuerte por sí sola no cubriría esa elección.
- **Martingalas y estacionariedad.** En §§3 y 5 las cajas de dependencia finita permiten pasar a límites de leyes en productos numerables y justificar la continuidad para observables cilíndricos acotados. La construcción desde el pasado usa convergencia de martingalas de indicadores y consistencia en listas finitas. Para la isometría, la localización y la cota de tasa de variación cuadrática en §3 por $j^2$ controlan el segundo momento en cualquier horizonte finito. Las proyecciones de sucesos en §5 son acotadas. La demostración de estacionariedad seleccionada no requiere una unicidad asumida en StBD.

### Acoplamientos, máximos y espacios de funciones

- En §§29, 31, 34–35 los exteriores de celdas fijas dejan relojes ordinarios en las regiones no reveladas. El remuestreo debe preservar la ley antes de restringir a su parte exitosa. Bajo la medida de separación, la transición de una celda $C$ a $D$ tiene densidad $p_D/p_C$ respecto de la integración ordinaria de lo revelado, para $p_C>0$, por la torre de esperanzas condicionales. La cancelación en §35 se hace sobre $p_D>0$ y usa $p_D(G)\le p_D$. Al reemplazar por $m_D(G)$ pueden omitirse términos positivos con $p_D=0$ y sólo queda una cota superior. El artículo mantiene esa distinción. El acoplamiento conserva cada ley de transición marginal completa, incluidas las ramas de fracaso, y la martingala de expectativas hasta el nivel final maneja pasos de longitud variable.
- En §§19–20, 40, 42, 46 y 49 el paso de compacidad se hace en espacios de funciones continuas con topología localmente uniforme, registros numerables o espacios continuos ponderados. Se pueden usar Ascoli, Prokhorov y leyes condicionales regulares en esos espacios. La construcción mediante particiones de §20 permite adjuntar los experimentos anteriores. El apéndice B cubre supremos sobre compactos arbitrarios de las lecturas de red. Una desigualdad estricta se agota por márgenes cerrados $1/n$, se proyecta a los parámetros usando compacidad del conjunto de consultas y se agotan volúmenes por los conos. Así se evita asumir que los campos crudos de saltos son variables de un espacio separable para la norma uniforme.
- En §§22 y 45 los datos semicontinuos pueden tener picos aislados, que se perderían al evaluar sólo en los racionales. §22 usa el supremo sobre cada celda de redondeo aunque no se alcance y condiciona en datos independientes de la franja. En §45 elegir en cada intervalo cerrado de mallas sucesivas un máximo finito de la barrera, cuando existe, da pruebas numerables suficientes frente a un perfil continuo. En §45 se orientan los incrementos de ambos semiejes hacia fuera del punto de observación. Con esa elección las dos condiciones son monótonas en sentidos opuestos y la comparación por producto es válida para barreras fijadas antes de promediar los desplazamientos independientes.
- En §§43–45 el cálculo con series formales se usa por órdenes finitos. El paso a variación total depende del suavizado gaussiano y de cotas de restos, sin una hipótesis de determinación por momentos. En §45 el cambio de media afín por tramos, reanclado en cero, tiene energía $\int(\psi')^2=72$. Para varianza dos, el logaritmo de la densidad tiene parte gaussiana de varianza $36$ y constante $-18$, de donde la norma $L^p$ es $e^{18(p-1)}$. En §48 la perturbación de las filas se trata igualmente por densidades de incrementos en la partición finita y puentes sin cambio. La equivalencia de leyes se requiere para cada perturbación fija.

## 7. Recomendación editorial

La prioridad práctica es una línea en el apéndice A con la comprobación vertical de Hausdorff y una referencia al lema B.1(iii) de BSS para la trasposición. Después añadiría los nombres de Mecke, van den Berg–Kesten y Karlin–McGregor en sus respectivas demostraciones y la precisión de alcance de SBD. Como comprobación adicional puede incorporarse la deducción por DZ 1.3 al terminar §46, identificándola expresamente como una vía alternativa que usa un teorema externo. El veredicto sobre las dependencias de la versión examinada no requiere esas modificaciones.
