# Revisión independiente de [331] · Cinta, lista inversa y cotas calculadas

**15 de diciembre de 2026 UTC. Dictamen favorable a la versión corregida.** Revisé [331](331_muestreo_de_la_lista_afin_con_un_numero_finito_de_bits.md), SHA-256 32518826d66a21f0c6a28a3751ec3e81433dc22ed5f15d3f862f823c8ebe94a7. Comprobé que respecto de dda7d5e47f3364ef sólo se precisó el paso para la complejidad de §3 y la lectura por bloques en §4. Ambas precisiones son correctas. Se sostienen la garantía de confianza bajo la ley de cinta indicada, el costo en el modelo de bits y los intervalos de la lista guardada. No hallé una brecha pendiente.

## 1. Versiones y entradas

Los identificadores breves son prefijos SHA-256.

| Archivo | Versión | Alcance cotejado |
|---|---|---|
| [forma_afin.py](forma_afin.py) | c1ff09090a19a81d | Tabla, lectura, barrido, malla, inversión y parámetros |
| [lista_afin.c](lista_afin.c) | 30c7eeb3dab23475 | Actualización en bloques de bytes |
| [cajas_forma.py](cajas_forma.py) | e3703ec270a445c1 | Racionales, raíces, logaritmo, exponencial y redondeos |
| [verificar_forma_afin.py](verificar_forma_afin.py) | 0ed706af0d6ed2ed | Controles finitos y modalidades |
| [muestra_afin_64.json](muestra_afin_64.json) | aef3ca8dc75766c2 | Metadatos e inversión de los 8192 premios |

Tomé [330, (1)–(9)](330_inversion_de_una_sola_lista_con_probabilidad_de_error_prefijada.md), 7c8acf25d9961ddd, con [su dictamen](revision_330.md), a04b6c2ef29b5fdb. Cotejé la orientación del barrido y la generadora de [267, §1](267_martingala_inversa_y_certificado_de_la_forma.md), 751f46097f96af2e, el sesgo y el signo inferior de [329, (1)–(2)](329_maximo_afin_con_constantes_explicitas_uniformes_a_la_izquierda.md), be71d8d7d0e40c51, y las reglas de [280, §3](280_calculo_racional_de_grupos_forma_y_pendientes.md), f08bbaf8831ecded, en la versión del programa que racionaliza ambos extremos de cada intervalo.

## 2. Ley de la palabra y riesgo total

La ley ideal de las $d$ filas es la superposición de relojes ordinarios independientes de tasa uno durante $t$. Dado el total, los rótulos ordenados de las marcas son independientes uniformes. Leerlos en reversa conserva esta ley. Las épocas son distintas y no tocan los cortes deterministas casi seguramente. La lista de semilla sólo depende de los rótulos y su orden. Como la duración y el destino no varían durante la inversión, basta controlar una sola palabra.

Sean $\mu=td$, $k=b_0+5$, $R,J,n,p$ como en [331, §1]. Se tiene $2^p\ge2^k n^2$. En la cola derecha la desigualdad exponencial de Poisson a exceso $\sqrt{2\mu k}+k/3$ da $e^{-k}$ y $R$ es mayor. En la izquierda, con $z=\sqrt{2k/\mu}$, el logaritmo de la cota de Markov es a lo sumo $\mu z^2/2-z\sqrt{2\mu k}=-k$. Si $\mu-R\le0$ no se descarta nada a izquierda. Al restringir a $J$ y normalizar, la variación total es la masa descartada.

La razón desde el modo hacia la izquierda es $j/\mu$ y hacia la derecha $\mu/(j+1)$. Son a lo sumo uno, incluso en el empate entre $\mu$ y $\mu-1$. Cada paso añade menos de una unidad al déficit absoluto por piso. Así el error agregado entre pesos exactos y enteros está acotado por $n^2$. Ambos totales son al menos $2^p$. Al normalizar se pagan dos términos de norma uno a lo sumo $n^2/2^p$ cada uno, luego variación total $\le n^2/2^p$.

El algoritmo de cuantiles usa el primer acumulado estrictamente mayor que $\lfloor ZS/2^p\rfloor$. El evento de salida hasta $j$ equivale exactamente a $Z<2^p S_j/S$. Esto explica el techo en la acumulada y permite pesos nulos y cuantiles en una frontera. El error en cada acumulada es menor que $2^{-p}$, con variación total de las masas $\le n2^{-p}$. La suma de costos queda acotada por
$$
        2e^{-k}+(n^2+n)2^{-p}\le 4\cdot2^{-k}=2^{-b_0-3}.
$$
En el programa, el resto módulo $2^p$ de los primeros $\lceil p/8\rceil$ bytes uniformes es uniforme. Los bytes posteriores son independientes de aquéllos. Cada letra aplica la máscara $d-1$ en un grupo disjunto de bytes, reteniendo exactamente $\log_2d$ bits. El número de grupos queda fijado por el primer sorteo. Para $d=1$ no se leen letras. Por tanto las dos leyes usan la misma distribución condicional de palabras a cada longitud y la variación total no crece al producir la lista o sus intervalos.

La malla y $u$ son funciones de entradas prefijadas, aunque se calculen después del barrido. La longitud binaria de $|\mathcal S|$ equivale a $\lceil\log_2(|\mathcal S|+1)\rceil$. El precio adicional 3 cuenta en la unión. El riesgo ideal de [330] es $\le2(|\mathcal S|+1)e^{-u}\le2^{-b_0-1}$. Basta sumar la variación total anterior, una sola vez. Las consultas de $\lambda,y$ de [330, (3)–(4)] quedan cubiertas simultáneamente. Elegir otro paso de precios, otros bits de confianza o una losa tras ver el resultado requeriría otra justificación. El modo de semilla determinista no invoca esta garantía.

## 3. Barrido y aritmética de los intervalos

Al anteponer una marca de la fila $-i$, el término de un máximo futuro con acceso desde esa fila se convierte en $D_i+1+\max(h_{-i},h_{-i-1})$. El término propio de $-i-1$ sigue disponible. Por eso el índice que puede mejorar por avance es $i+1$, con el valor **nuevo** de $D_i$, y un índice $i$ inaccesible no transmite nada. La fila exterior se descarta por unilateralidad. La vertical empieza en cero. Se obtiene $H_{0,t}(-i,0)$ sin piso, suprimiendo del máximo los índices con indicador $-1$.

El código rápido usa el mismo orden. La interfaz entrega la longitud en bytes, por lo que los ceros interiores se procesan. Se admiten hasta cuatro bytes por letra, con desplazamientos para leer sus componentes de $0,8,16,24$ bits. El control separado de capacidad usa una constante de 64 bits, incluida la comparación con $2^{32}$. El índice y su sucesor caben en 64 bits. El vector nativo tiene ocho bytes por entrada y se incrementa sólo si es accesible. En cada prefijo la cota de valor es su longitud, menor que $2^{63}$ en esta ruta. El caso $d=1$ se resuelve antes del bucle. La verificación de este alcance se refiere a llamadas desde el programa con sus tipos y tamaños.

Los cruces de las rectas accesibles en la envolvente son racionales $(D_j-D_i)/(i-j)$, con $i>j$. Eliminar la última recta en un cruce anterior o igual a su umbral no altera el máximo ni en el empate. La búsqueda por la derecha da entonces el valor exacto. En la malla se usa $\lfloor\sqrt A\rfloor=\lfloor\sqrt{\lfloor A\rfloor}\rfloor$ y se corrige el techo comparando el cuadrado con el racional original. La progresión queda estrictamente a la izquierda de 2, admite duplicados con los puntos especiales y, tras agregar éstos, el hueco máximo es $\le h$.

Para $Q$ y $E_s$ se calculan techos. La raíz entera a escala $2^B$ y la comparación del cuadrado con el racional inicial aseguran error $\le2^{-B}$. Para $k_0=\lfloor\log_2(t+2)\rfloor$ se cumple $P\ge k_0$, de modo que la reducción diádica del argumento no lo altera. En la serie de $\log$ el resto desde el grado impar $i$ está acotado por $2w^i/[i(1-w^2)]$ con $0\le w\le1/3$. Sumando los dos redondeos exteriores y el resto, el error total de logaritmo es a lo sumo $3(1+k_0)2^{-P}\le2^{-B}$. Por $\sqrt{x+z}-\sqrt x\le\sqrt z$ y $L_sU_s\le35$ se obtiene el error de [331, §3]. Es menor que uno uniformemente, pues $2^{-B}\le2^{-48}(t+u)^{-2}$.

Los dos techos exteriores del programa corresponden a $U_3=6$ y $U_{-a}=\min(3,1+1/a)$, el segundo sólo para $s<-a$. Aumentar $Q$ baja $W^d(s)/Q$ por la vertical no negativa y aumenta ambos techos. Aumentar $E_s$ conserva el otro sentido. El mínimo inferior paga $h$ una sola vez. Las secantes implementadas usan el extremo superior central, el inferior de la derecha para el piso y el inferior de la izquierda para el techo. La raíz superior de las bandas elementales se redondea hacia afuera. En el acierto, intersecar no ensancha la estimación previa, incluso con precisión fija de esa raíz auxiliar. En caso de intersección vacía se devuelven las bandas elementales con indicador falso. Un indicador verdadero por sí solo no decide el acierto. Las tasas corresponden a las fracciones de la rutina, sin fijar de antemano una salida decimal de doce lugares para todos los tamaños.

## 4. Costos y precisiones incorporadas

Para $q=r/s>0$ fijo y $B_0=b_0+\lceil\log_2 A\rceil$ el programa compara $t^s$ con $A^{2r+2s}B_0^s$ y multiplica $t$ por cuatro hasta alcanzar el umbral. Para el techo binario de $A$ se usa la longitud binaria de $\lceil A\rceil-1$. Del mismo modo se obtiene $16t/A\le d<32t/A$. Así $\mu=td\ge b_0+5$ y $\mu=O_q(A^{4q+3}B_0^2)$. Como $R=O(\mu)$ y $p=O(b_0+\log\mu)$, el techo de cinta incluido el último byte del cuantil es el de §3, de orden $O_q(\mu(1+\log d))$. La tabla almacena $O(n)$ enteros de hasta $O(p+\log n)$ bits. Los productos intermedios de los pesos cumplen el mismo orden pues $\log\mu=O(\log n)$. Los bloques de letras se descartan después de leerlos. La lista y la envolvente sólo conservan $O(d)$ datos.

Para los parámetros elegidos, $h=A/\lceil\sqrt t\rceil=A/\sqrt t$ y $|\mathcal S|\le 3+\lceil(4\lceil\sqrt A\rceil+2)/h\rceil=O(1+\sqrt{t/A})$. Las operaciones racionales por precio se hacen sobre tamaños polinómicos en los parámetros binarios y $B$. En el logaritmo basta un número lineal en $P$ de términos. La minimización compara valores, sin acumular productos de denominadores de todos los precios. Se justifica el costo polinómico en $A,b_0$ y la longitud binaria de las entradas con $q$ fijo en el modelo indicado. No se requiere que un intérprete de recursos finitos materialice tamaños arbitrarios. En particular el cálculo de parámetros no ejecuta la muestra. La secante predeterminada de la interfaz debe ajustarse para [330, (9)].

La precisión añadida a la línea 58 resuelve una ambigüedad importante. Con $h=2^{-m}$ y $A,t,b_0$ fijos la malla podría tener orden $2^m$ a pesar de que el denominador tiene sólo $m+1$ bits. El paso libre conserva la cobertura, con costo dependiente del número de precios. La línea 72 corregida identifica bien las palabras de 554321 letras. Si $d>1$ pasan por dos bloques, de 524288 y 30033 letras.

## 5. Comprobaciones efectuadas

Ejecuté el verificador con la opción rápida y sin optimizar los asertos, usando la biblioteca disponible de prefijo SHA-256 533fe55ee671bf5b. Pasaron las 24 tablas, las 27549 palabras y las verificaciones de dimensiones, bloques y reconstrucción. La prueba de tablas usa un piso del solapamiento con Poisson **sin renormalizar** en la ventana. Por ello cubre también la cola exterior. La enumeración comprende las palabras vacías y compara el recorrido con cada semilla directa. La suma de los tres tamaños es $1023+21845+4681=27549$. Por separado recorrí todos los cuantiles de seis tablas pequeñas, 917504 enteros en total, y comprobé las frecuencias acumuladas exactas. Probé ceros interiores en los bloques, el caso de una fila, varios bordes de anchura de lectura, 63 elecciones de parámetros y 240 inversiones cortas con entradas racionales. Estos controles finitos no sustituyen las estimaciones uniformes.

En la muestra guardada se tiene $\mu=1073741824$, $R=191086$, $n=382173$, $p=55$. Los 1073735467 eventos corresponden a un intervalo no vacío de cuantiles, del 15243199898334892 al 15243630364072549 inclusive. Los siete bytes de recuento y los dos bytes por letra dan los 2147470941 bytes declarados. Los 8192 premios son enteros accesibles y la envolvente conserva 49 rectas. La inversión con el paso guardado coincide con la del paso por defecto. Obtuve 298 precios y $u=23$. Contrasté los máximos en todos ellos con la búsqueda directa entera tras despejar denominadores. Como control numérico adicional recalculé las cotas con aritmética decimal de 100 dígitos.

| Consulta | Intervalo racional mostrado con doce decimales hacia afuera |
|---|---|
| $g(64)$ | $[78.489671683445,80.000000000000]$ |
| $b_{64}$ con $y=24$ | $[1.036270057933,1.180713095076]$ |
| $b_{64}$ con $y=32$ | $[1.051282624582,1.172470072511]$ |

Aquí $d=8192<65536=16t/A$. Se aplica la cobertura finita, sin exigir el umbral suficiente del ancho asintótico. Ambas secantes se consultan con la misma malla y la misma lista. El techo de valor coincide con la banda libre.

**Límite de la verificación.** Reproduje la inversión sin repetir la generación de la palabra de más de mil millones de letras. El resumen SHA-256 de la cinta no permite reconstruirla ni comprobar por sí solo su origen o su ley. La garantía $2^{-12}$ corresponde al procedimiento con la hipótesis de bits independientes uniformes. No es una afirmación determinista de cobertura de esta realización.
