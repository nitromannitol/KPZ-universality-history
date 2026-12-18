# Dictamen J · Separación, mezcla y rugosidad de una columna

15 de diciembre de 2026. Revisión independiente de las tres secciones remitidas, incluida la versión con el corolario de variación y el párrafo sobre límites tangentes.

**Dictamen favorable para los resultados de separación y rugosidad.** No encontré una implicación injustificada en la cadena que va desde las tres hipótesis del [teorema 1.1 de Dauvergne y Zhang, versión 3](https://arxiv.org/pdf/2412.13032v3#page=4) hasta esos resultados. En particular, el argumento de los intervalos planos conserva la independencia necesaria incluso después de elegir los índices. El alcance es una cota de probabilidad uniforme para parámetros deterministas. La conclusión de variación es simultánea en los intervalos para cada columna fija.

Usé de la primera sección la comparación para una única lista de picos, los marginales y la regularidad espacial. La caracterización a partir de todas las transiciones, citada como resultado de otro manuscrito, queda fuera de este dictamen. La prueba de rugosidad tampoco necesita la telescopía de la corriente, el lema 3.2 de DZ, la composición métrica de \(M\) ni la mezcla de una columna de referencia. Esta última sí se usa en el resultado sobre inicios lejanos.

## 1. Qué comparación está disponible

El ítem 3 de DZ da la ley conjunta desde un único origen racional en **varias duraciones**. Dados \(a<u<v\), permite desintegrar la ley de la fila posterior respecto de \(H=M_{a,u}(0,\cdot)\). La distribución condicional coincide con la acción sobre \(H\) de una hoja de referencia independiente, por composición e independencia en la referencia. El ítem 2 da independencia de \(M_{u,v}\) y \(H\). El ítem 1 compara por debajo con las pruebas en los sitios racionales de los picos, simultáneamente en todos los destinos de la lista. De aquí se obtiene orden para pruebas crecientes vectoriales. La comparación de probabilidades de ortantes, tomada aisladamente, no justificaría ese paso.

Revisé la posibilidad de que el condicionamiento de \(H\) fuera vacío. Para \(n\) grande y desplazamiento determinista suficiente, la fila completa queda con probabilidad positiva por debajo del nivel exigido fuera de las ventanas, con margen. Para esos datos exteriores hay un camino admisible obtenido subiendo la primera curva en las ventanas, con los mismos extremos y separación positiva de la segunda línea sobre el compacto de remuestreo. Una bola pequeña de puentes cumple las restricciones con probabilidad condicional positiva por [Corwin y Hammond, teorema 3.1 y corolario 2.10](https://arxiv.org/pdf/1108.2291). El camino original sólo atestigua la existencia de tal bola. La fila remuestreada puede alcanzar los picos. El error de la referencia tiende a cero uniformemente en los perfiles condicionados por continuidad en las ventanas y confinamiento fuera de ellas. Para \(M\) basta la prueba inferior en la lista finita. Esto evita presuponer continuidad espacial del candidato.

Dos picos dan el orden de las esperanzas de partes positivas de las diferencias corregidas, para todo umbral. Las diferencias tienen media cero. El orden convexo transfiere sus dos cotas exponenciales desde la referencia. Los [lemas 10.2 y 10.4 y la ecuación (104) de Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309#page=54) se aplican a la referencia en duración unidad y se reescalan. En particular
\[
 \mathbb E|C(x)-C(x')|^p\le C_p|x-x'|^{p/2}
\]
uniformemente en los parámetros. En la otra coordenada se dispone de la ley exacta de la fila. El encadenamiento bidimensional para \(p>4\) permite elegir versiones continuas medibles respecto de cada hoja racional original. Así se conservan la independencia entre hojas consecutivas y, por densidad, todas las desigualdades triangulares espaciales en tiempos racionales.

## 2. Salidas separadas y mezcla a grandes distancias

El paso que podría perder el orden al cambiar de entrada no cambia de entrada. Se usa una sola lista de picos para todos los destinos. Tanto \(U_M\) como \(U_{\mathcal L}\) están por debajo de \(V_{\mathcal L}\) en orden estocástico. Para \(f\) con constante uno en \(\ell^1\), aplicar ese orden a \(\sum_j x_j\pm f(x)\) da la cota por la suma de las diferencias de medias. La truncación es lícita por integrabilidad. Las dos sumas coinciden por los marginales. La desigualdad triangular cuesta a lo sumo un factor dos, absorbido en la constante. Para cada competidor, la cola de la diferencia se controla por las dos colas unipuntuales a mitad de umbral, sin independencia. Integrarlas desde \(\rho\) da la potencia exponencial indicada.

En los destinos \(i\eta\), la diferencia de pendientes vecinas es \(2(a_{i+1}-a_i)\) y el cruce queda a distancia \(\eta/2\). Se obtiene margen \(R\eta\), y los demás márgenes se suman con el mismo signo. Volver al destino cero en ambos campos cuesta \(O_k(\sqrt{\eta})\). Con \(\eta=A(\log R)^{2/3}/R\) se obtiene la tasa afirmada para \(k\) fijo.

La [proposición 14.1 de Dauvergne y Virág](https://arxiv.org/pdf/2104.08210#page=108) permite invertir la hoja de referencia. En la [fórmula (1) de Shinault y Tracy](https://arxiv.org/pdf/1011.6616#page=1) el bloque con argumento negativo es el más delicado. Tras cambiar \(z=-u\), la [cota para la función de Airy](https://dlmf.nist.gov/9.7) deja como máximo
\[
 C e^{-(x+y)/4}\int_0^\infty e^{-(R-1/2)u}\,du
 \le C'R^{-1}e^{-(x+y)/4},\qquad R\ge2 .
\]
En la diagonal queda un integrando proporcional a \(e^{-u/2}\). Extraer los pesos por filas y columnas y aplicar Hadamard domina la serie integrada por
\[
 \sum_{n\ge0}\frac{C^n n^{n/2}}{n!}
      \left(\sum_{j=1}^k 2e^{-s_j/2}\right)^n<\infty .
\]
La cota es independiente de las posiciones a umbrales fijos. El límite es el producto de determinantes. El paso al candidato se hace por pruebas Lipschitz o por convergencia débil a lo largo de cualquier sucesión admisible. Para el promedio espacial alcanza la covarianza de dos observaciones acotadas Lipschitz y la fracción \(2R/T\) de la banda cercana. No se obtiene aquí mezcla fuerte de todas las funciones de dos regiones del candidato.

## 3. Exclusión uniforme de oscilaciones pequeñas

Para el primer tramo, las dos diferencias de coordenadas en unidades naturales son \(A\) y \(D=(w/d)A\), con \(D>A/2\). Dos picos con cruce en el punto medio dan margen \(AD\). El producto de dos pruebas con valores en \([0,1]\) y constante uno es Lipschitz de constante uno en \(\ell^1\). Por los marginales exactos, aproximar su esperanza aproxima también la covarianza con error \(O(e^{-cA^3})\).

La transformación de sesgo se aplica exclusivamente a la referencia corregida. Lleva las dos parejas a \((0,0)\) y \((A,D)\). Las semirrectas abiertas \((-\infty,A/8)\) y \((3A/8,\infty)\) contienen ambos extremos respectivos y dejan distancia \(A/4\). Tras traslación se satisfacen exactamente las hipótesis de [Himwich y Parekh, proposición 3.3](https://arxiv.org/pdf/2404.16801#page=13). Las normas de orden cuatro son a lo sumo uno. Por \(A\ge4(j-i)\) la cota es sumable en \(j-i\). Esto da varianza a lo sumo \(C|J|\) para la suma de excesos truncados en cualquier subconjunto determinista. El soporte superior no acotado de la primera línea da \(p_a>0\). Chebyshev produce \(C/(k p_a^2)\) para \(|J|\ge k/2\).

El punto más expuesto a sesgo de selección es el uso de \(U_i\). La media calculada es no positiva, y \(U_i\ge N_i\) implica \(\mathbb E(U_i)_+\le\mathbb E(U_i)_-\le\mathbb E\xi_-\). La cota \(2C_3/b\) es **incondicional**. Sea \(B\) el evento de tener menos de \(\lceil k/2\rceil\) índices con \(U_i\le b\). Si \(E\) denota oscilación a lo sumo \(h^{1/3}\), la inclusión correcta es
\[
 E\subset B\ \cup\
 \{\max_{i\in J(G)}N_i\le b+1\}.
\]
En efecto, en \(E\setminus B\) al menos la mitad de los \(G_i-b_i\) son mayores o iguales que \(m-bh^{1/3}\). El mismo umbral vale para los mayores, mientras todos los \(C(x_i)-b_i\) valen a lo sumo \(m+h^{1/3}\). El conjunto de los mayores, con desempate determinista, sólo depende de \(G\). Se condiciona el segundo evento exclusivamente en \(G\), independiente de \(N\). Condicionar además en \(E\), en \(B^c\) o en \(m\) sería injustificado y no se hace.

Se puede fijar primero \(b\), después \(k\), y al final el tiempo racional \(h\). La desigualdad superior para \(h^{2/3}\) da \(h<d/2\) incluso con \(k=2\), y la inferior asegura \(\delta\sqrt r<h^{1/3}\). La uniformidad en los desplazamientos \(b_i\) no permite escogerlos observando la columna.

## 4. Variación, exponente y límites tangentes

La cota inferior de oscilación media sigue del teorema con \(\eta=1/2\). Para la superior, el máximo diádico de incrementos a nivel \(j\) tiene norma de orden \(p>2\) a lo sumo \(C_p\sqrt r\,2^{j(1/p-1/2)}\), sumable. Los momentos de todos los órdenes dan continuidad local Hölder para todo exponente menor que \(1/2\). En un punto fijo, un exponente estrictamente mayor forzaría las oscilaciones diádicas a la derecha a ser \(o(\sqrt r)\). Para cada \(\eta\) esto implica pertenecer al límite inferior de los eventos planos, de probabilidad a lo sumo \(\eta\). Fubini justifica el resultado para casi todo sitio. No se afirma simultaneidad en todo sitio real.

Con \(q=k-1\), hay \(m=\lfloor n/q\rfloor\) bloques completos de longitud \(\ell=qr/n\). La fracción esperada de fallos es a lo sumo \(\eta\). Con probabilidad al menos \(1-2\eta\), al menos \(m/2\) bloques aportan cada uno \(\delta^2\ell/q\) a la suma cuadrática por Cauchy–Schwarz. Para \(n\ge2q\), \(m\ell\ge r/2\), lo que da \(V_n/r\ge\delta^2/(4q)\). Los bloques pueden compartir extremos. Ninguna independencia entre ellos es necesaria.

En particular, para cada \(b>0\),
\[
 \Pr(V_n\to0)\le\liminf_n\Pr(V_n/r<b).
\]
El límite en \(b\) anula la derecha. La finitud de cualquier \(p\)-variación con \(0<p<2\) implicaría esa convergencia por continuidad uniforme. Para \(p>2\) se elige un exponente Hölder entre \(1/p\) y \(1/2\). La intersección numerable sobre intervalos racionales y exponentes Hölder racionales permite la conclusión simultánea. La prueba deja abierto el valor de la variación fuerte para \(p=2\), así como la existencia de un límite de las sumas cuadráticas.

Para el límite tangente centrado restando el valor de partida, la bola uniforme abierta de radio \(\delta/3\) alrededor de una función fija obliga a oscilación de los residuos de a lo sumo \(2\delta/3\) en la malla. El centrado común desaparece al tomar diferencias. Portmanteau da \(\nu(B)\le\liminf_n\nu_n(B)\le\eta\) en el sentido necesario. La conclusión es ausencia de átomos en el espacio de caminos, sin identificar la ley tangente ni la ley completa de la columna.
