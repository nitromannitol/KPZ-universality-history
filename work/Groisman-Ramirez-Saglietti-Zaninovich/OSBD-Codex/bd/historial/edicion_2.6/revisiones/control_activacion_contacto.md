# Dictamen sobre la ganancia en tubo y la activación de contactos

**Favorable**, con la precisión de §3 sobre perturbaciones de una entrada de equilibrio. Santiago de Chile, 15 de diciembre de 2026. Revisé de manera independiente y adversarial los dos originales siguientes.

* revisiones/ganancia_tubo.md v1 §§1–7. SHA-256 f1ed3f6e799f7ae7a1bc1937711695b43b75490aa7275c48a6d9c086a17dfe60.
* revisiones/activacion_contacto.md v1 §§1–7. SHA-256 31230406cb592ec6792f0a6d84bcd3be1639ddf48ea92cc9da0313c9e086cd36.

El primer informe demuestra la travesía (U) y la exclusión (D) con $a<1/4$ sin regularidad adicional. Su variante para cualquier $a>0$ sólo requiere (A). El segundo informe demuestra (B2) y (B3) bajo esa variante, con las dos reglas, los signos de $d$, los tiempos distintos y el muestreo continuo o en una malla unitaria determinista. El alcance de (A) necesario para el segundo informe viene de (551) de 084_cuerdas.md v1 §8 en $\mathcal I$. La derivación de (551) a partir de (540) y su aplicación aquí son válidas. Este dictamen toma (540) como insumo y no sustituye la revisión de la prueba de 084 §§1–7.

La adenda de este archivo contiene una mejora nueva que requiere otra revisión. Se distingue del dictamen.

## 1. Tasa común y cambio de intensidad

* En (1) del primer informe la palabra fija indica índices y decisiones, incluso al repetir reloj por retornos. No hay independencia entre visitas. Sirve el momento factorial con tiempos estrictamente ordenados. En (2)–(4) los insumos de 002_afin.md v2 §§2–4 son suficientes. En la regla de pares el teorema de entrelazamiento (275) de 046_vecinas.md v1 §1 requiere ofrecer los dos sitios iniciales para el piso. La primera marca de la arista cero durante el tramo reservado lo hace. El desplazamiento que resta conserva el margen de velocidad y el cambio de forma cuesta $O(\sqrt t)$. Para el techo bastan los dos destinos clásicos vecinos.
* Para (5) existe algún periodo $B$ con $Bc$ entero aun a dirección irracional, pues $B$ es real positivo. El sentido de la subaditividad de los logaritmos negativos da un ínfimo. La convexidad en el umbral se prueba redondeando hacia abajo el número de copias al umbral más bajo, por lo que se cubre la combinación real pedida. La tasa es finita en toda la recta de umbrales y por ello continua. Cambiar el periodo o una regla por otra consume sólo un tramo acotado al principio o al final del bloque de $k$ periodos. Se admite un coste que dependa del periodo en esta comparación, que desaparece al enviar primero $k$ a infinito. En las aplicaciones posteriores se usa la igualdad exacta de tasas. La coercividad de $v(r)-rc$ da la compacidad uniforme de los apoyos en $J$, suficiente para (6).
* En (7) la superposición se hace sólo en una región determinista. La curva se escoge antes de los puntos nuevos. La longitud relevante para el conteo extra es la suma de las permanencias en las columnas de la región, incluso con retornos. El segundo momento de la densidad es $\exp(V\alpha^2)$ y el cuadrado de la probabilidad mínima da $e^{-2H_0}/4$. La corrección de redondeo para $k$ copias usa duración al menos $kD_0$. El error total en desplazamiento es a lo sumo $k$, y el de altura por copia después del límite en $k$ es acotado frente a $\alpha n\to\infty$. Por ello el paso de $3\alpha/16$ a $\alpha/8$ tiene margen.

La cubierta sin hipótesis angular mantiene separados el tiempo de Poisson y el parámetro de longitud. En particular el cambio de parámetro preserva la cobertura geométrica de todas las permanencias, aunque no preserve su longitud temporal. La variación de energía de las pendientes de los interpolantes en un intervalo $I$ es $4|I|\delta_I^2$. Al estimar $e_I^2$, Cauchy con pesos $2^{-k/2}$ deja $2^{-3k/2}$ frente a la suma de cuadrados en la generación $k$. Después del promedio sólo se pierde $2^k$, sumable con el coeficiente anterior. El nivel elegido tiene promedio de $e_I$ de orden $\le C/\sqrt{\log n}$. Al redondear, el incremento del área de cada cápsula respecto del tubo del segmento es de orden como máximo su radio al cuadrado, absorbible porque $(k_I+4)\eta=O(1)$. El ensanchamiento de media unidad justifica la medida de conteo en el eje espacial. La cardinalidad de la familia se controla por los pasos entre nodos redondeados y las composiciones del coste de radios. Así el nivel y la región seleccionados por reparto de probabilidad son deterministas antes de superponer. Con $n=s^4$, el intervalo $l\in[n^{1/10},n^{1/5}]$ permite simultáneamente $\alpha\gg n^{-2/5}$ y $\alpha\gg 1/s$. Al dividir la tasa obtenida por $\alpha/8-1/s$ queda (8).

Bajo (A), en un intervalo malo de duración $t=s/m_0$ se usa el apoyo del borde en la dirección del desvío. Por ejemplo, hacia la derecha el coeficiente de $d/t$ en la corrección es $-(r_+-r)\le0$. La penalización lineal $ts^{-1/10}$ se resta antes de sumar sobre intervalos. El paso a bloques malos pierde a lo sumo un factor $m_0$ y $m_0s^{1/10}(n^{-2/5}+t^{-2/5})\to0$. Se registran los sitios iniciales en todos los bloques, por lo que no hace falta repetir una unión a posteriori sobre la localización de los bloques malos. El coste de intensidad por unidad de tiempo es $O((\log s)^{2J_0-D_1}/s)$, menor que el coste de selección $O((\log s)/s)$. Ello da los exponentes arbitrarios de §4.

## 2. Reconstrucción de una travesía y prueba disjunta

Es importante que $k$ en (9) pueda depender de todos los parámetros. Una vez elegida la secuencia de $kN$ ternas, los $k$ desaparecen de las cotas tras tomar promedios. La unión de (9) cuesta $O(kN\log(2+m))=o(kbh)$ contando todas las composiciones, sin imponer que los bloques pertenezcan cada uno a una ruta óptima. Reemplazar una terna de longitud $>D_hm$ por la vacía cuesta lo anunciado por la cota factorial y nunca aumenta el coste de probabilidad. Reducir el promedio de $(d,q,r)$ a cuatro tipos es válido incluso si alguno de los costes $r_i$ es muy alto. Lo decisivo es redondear después cada multiplicidad hacia abajo. El error de desplazamiento en cualquier prefijo se controla por $O(D_hm+bh/\log h)$, incluido el desfase entre el contador y los bloques físicos. Se tiene
$$
    D_hm\asymp h^{(3+\xi)/4}
               =o(bh/\log h),\qquad
    bh/\log h=o(R),\qquad R=o(bh).
$$
En el tramo reservado la corrección de desplazamiento es entonces $cR+o(R)$ y el margen del compacto permite usar el conector de esperas exponenciales. La distancia al eje dentro del conector es $O(R)$ aun sin controlar el movimiento instante a instante. La probabilidad de toda la construcción tiene el exponente indicado. El cambio de signo de la pendiente no afecta ninguna de estas cuentas.

Para (11) se usa $s\asymp h^{\xi/4}$ y $\tau L/h\to\infty$ uniformemente. Por ello siempre queda margen de orden $h$ para las conexiones y redondeos. Cuando $|d|>t$, los extremos en el tubo ya fuerzan $t=O(h)$ y es legítimo exigir un centro no negativo en lugar de usar la forma fuera del cono. El centro $tv(r)-rd$ funciona también si fuera negativo porque difiere de $tg(c)$ en $O(h)$ directamente. El ensanchamiento a la malla de los tiempos conserva la lista y su disjunción. Una duración cero o con ambos lados de una única marca no da la ganancia creciente. La última comparación de (13) tiene el signo correcto. La concatenación produce a altura exigida reducida en $\epsilon$ una probabilidad al menos $p^k(1-o(1))$. Por tanto el coste asintótico por conexión de la duración grande es a lo sumo $-\log p$. El horizonte extra $D_2h$ evita que una velocidad del conector salga del compacto. La pérdida final en el exponente por el cambio de umbral es $\le C\varepsilon_h bh=o(bh)$.

El uso de ocurrencia disjunta en 003_coronas.md v1 §5 es pertinente. Los testigos son conjuntos de puntos presentes, incluso cuando la lista omite marcas de permanencia o usa saltos de coste cero. El adelgazamiento da el producto de probabilidades por convergencia en segunda media en todo volumen finito. El agotamiento por cajas admite rutas que salgan del tubo y dos reglas distintas sobre los mismos relojes. La unión final sobre un número polinómico de elecciones de extremos y reglas no altera (D). La selección posterior de los extremos se cubre por esa unión. No se autoriza trasladar arbitrariamente el tubo de (U) después de observar sus relojes.

## 3. Inicio, niveles y retroceso de la activación

El ángulo necesario en activacion_contacto.md es interior al intervalo de 010_semilla.md v2 §1. En (551), para $|x-c|\ge(\log s)^{-D}$ el límite inferior del déficit es al menos
$$
   \tfrac12(\log s)^{-D}
       \exp[-(\log(4(\log s)^D))^5],
$$
que domina a $s^{-1/10}$. Se usa aquí monotonía del déficit a ambos lados del apoyo. Esta comparación admite cualquier $D>0$ fijo, en particular el exponente finito grande requerido por $a=102$. La prueba sólo precisa esto en el compacto ampliado alrededor de $[-d_1,d_1]$.

**Precisión de lectura y reparación.** El apartado §1 permite una perturbación inicial de norma uniforme acotada. Si incluye perturbaciones de un equilibrio a un instante finito, los gradientes iniciales de ese caso no satisfacen la cota determinista usada en (B6). Tampoco es estacionaria en general la evolución perturbada. Se quitan todas las perturbaciones de tamaño $\le C_0$ antes de demostrar (B2). Por contracción, en el mismo ambiente y para toda edad, las alturas se apartan en $\le C_0$, los déficits en $\le2C_0$ y las envolventes $B_k$ en $\le2C_0$. Los $J_i$ no cambian. Por submultiplicatividad de $w$ se recuperan (B2), (B8) y (B9) en sus usos de relojes locales con coste constante. Para (B3) se aplica directamente el argumento de clases al dato original después de recuperar (B2). En caso de eventos auxiliares en (B8), la reducción por comparación requiere que la cota condicional permanezca válida en la información ampliada, como ocurre para los ensayos de relojes de la nota. El equilibrio exacto admite el pasado estacionario arbitrario y los demás datos de edad finita tienen los gradientes iniciales acotados. La fase común del redondeo tampoco plantea dificultad.

En (B4) los premios futuros son enteros en ambas reglas, aunque las alturas sean reales. La clase del destino temprano es un intervalo y el desplazamiento con signo fijo $d$ sólo puede cruzar uno de sus bordes. Por tanto el multiplicador $d'$ es suficiente. Si los tiempos son distintos, se precisa el precio $-l-1$ al intercambiar destinos para mantener la prioridad de los empates. En (B5) la elección del nivel es válida incluso si alguno de los accesos cruzados falta, permitiendo el correspondiente extremo infinito. Sumar (B5) a edad cero prueba (B6). Por monotonía temporal la implicación $D_i^0\le D_i+h_i(u)-h_i(t_0)$ es válida para cualquier longitud de lista. Se puede entonces contar con (B6) antes de integrar en los relojes de esa edad. El factor $1+L$ de (B7) vale en ambas convenciones de tiempo. El paso a (B3) sólo usa la proximidad $|G-F-c|\le h$, la elección de orientación por la mayor de las dos alturas y la estricta desigualdad de $J_i$ al sumar prioridades.

Para el retroceso de (B8), la entrada a $u-L$ se integra con el mismo futuro de $u$ y la ley de inicio trasladada $L$. Los tiempos iniciales se desplazan por la misma constante en todos los cortes de edad suficiente. El control aditivo $C a+B_i(u-L)$ es mejor que una multiplicación por la longitud de la lista. En particular la serie $\sum_n w(n+1)/\Phi(n)$ converge. El peso se separa por submultiplicatividad, y el factor de cola por longitud supera a $w(Ca)$ en las clases largas. La finitud previa de los supremos usa la independencia a sitio fijado por el futuro y (72) de 013_penalizacion.md v2 §1. Para $V$ basta la identidad de 046 v1 §1 en las rectas extremas y el orden de §2, porque comparar diferencias de dos máximos permite desplazar ambos extremos igual.

En (B10) la separación $\asymp(j+1)^{-2}$ de los precios da por (184) de 032_apoyos.md v1 §3 una ventaja de convexidad $\ge c(j+1)^{-8}$. Basta escoger $\gamma$ pequeño con margen y tomar $x$ suficientemente grande para que los desplazamientos superen una unidad de ventaja en todas las escalas. El cálculo de (23) de 004_gradientes.md v1 §3 y la unión en las aristas individuales dan la cota escrita, incluso al truncar la última edad entre $s_j$ y $2s_j$. Para el equilibrio exacto se puede tomar la subsucesión en las edades diádicas mismas por (39). Para la prueba inicial bastan las dos lecturas de recta y (8) de 002 v2. Se puede reducir la tolerancia a $x/2+\gamma |m|/2$ para absorber las constantes de redondeo. En la suma final $\log(C_*+Cs_j)$ domina a $\log n+j$, de modo que el término logarítmico del peso es despreciable frente a $s_j/(j+1)^{16}$ uniformemente cuando $n$ crece. El prefactor polinómico también lo es. Las cotas de (B7) y (B8) se usan antes de sumar sobre la duración. Queda la cola lineal en $x$ de (B9) y se absorbe la integral contra $\Phi'$ en (B11). Este argumento requiere (506) de 081 v1 §1 a través de (184), sin apelar al nuevo control de contactos.

## 4. Elección del bloque y redibujo

La holgura de (B14) viene de la unicidad del apoyo $R(d_0)$ como minimizador en el precio y de la elección estricta de $p$ antes de ese minimizador. Vale simultáneamente para los dos signos por paridad. En (B15)–(B17) se compara al óptimo con un desplazamiento de apoyo redondeado. La cota de envolvente en el inicio del tramo se necesita para todos los orígenes de su cono, de modo que hay que fijar primero $D_0$ grande y después $\gamma,\epsilon$ pequeños según $\Delta$. El orden de esas elecciones es compatible con (B9). Esta comparación se usa en la duración larga y en el último tramo por separado. El sitio $y_*$ al inicio del último tramo se controla con una unión sobre todos los sitios en el radio determinista. Elegir $a_0$ grande permite cubrir al segundo testigo con el mismo tramo, dejando margen respecto de la velocidad uno.

La sucesión de sitios al cortar la ruta elegida en bloques no se considera independiente. Se controlan los fallos primero por sucesión fija. Para el control de los excesos de (B16), el coste de $m$ factores constantes y la unión $(C\mathcal R)^{m+1}$ se absorben en el exponente de orden $mB$ al tomar $\theta$ suficientemente pequeño y $h$ grande. El piso (B17) y el techo de la suma implican la fracción $1/4$ para velocidades excluidas. Para la regularidad de los bloques de velocidad interior, el mismo número de sucesiones se absorbe en el exponente $m h^{9/10}\asymp\mathcal R h^{-1/5}$. A su vez (B8) sólo cobra $\log w(C\mathcal R)=O(\mathcal R h^{-50})$, inferior al último exponente. De ahí el error después de la selección. Se exige la existencia de un bloque admisible, sin muestreo condicionado en el carácter óptimo de la ruta.

En (B18) el margen en velocidad se asegura escogiendo $a_1$ grande y manteniéndolo fijo antes de tomar $h$ grande. La pérdida de duración $h$ en la regla de pares se paga al fijar ese margen. La unión sobre tiempos de malla y sitios tiene tamaño polinómico y el peor error tiene exponente $h^2/B\asymp h^{9/10}$. La malla puede usarse a ambos lados de cualquier marca aleatoria intermedia por espera. Para (B19) se requiere la optimalidad de la pieza de $\chi$ entre $x,y$ y la cota del núcleo antiguo entre esos puntos. El techo se obtiene prolongando desde el sitio consultado hasta $y$. No se supone que $\chi$ pase por ese sitio ni que permanezca en la región de redibujo.

La condicional exterior de §4.2 se calcula por cada opción fija de los extremos. Los dos sucesos prohibidos sólo se refieren a la losa corta y se permite salir del tubo. El peor fallo de su probabilidad condicional se acota por $C e^{-0.3 b h}$ por Markov, que es $\le C e^{-c h^{9/10}}$ asintóticamente, pese a la potencia logarítmica alta. El éxito de (U) depende sólo de la zona redibujada con la ampliación de dos columnas. Por ello sigue teniendo su probabilidad inferior después de fijar el exterior. Una vez elegida una opción buena a partir del ambiente antiguo, el redibujo es independiente de él y la resta en (B20) conserva la probabilidad indicada. No se trata como independiente de la opción seleccionada el exterior que se ha retenido.

## 5. Del aumento de altura al aumento cobrable

Los dos conectores exactos de (B21) se encuentran fuera del intervalo corto. La parte antigua restante de la ruta y el tramo final alternativo tampoco usan los relojes reemplazados. La ganancia es respecto del valor antiguo $Y$, y el paso a (B22) emplea $D_i\le z$ con las listas futuras intactas. Un destino que gane estrictamente requiere alguna marca nueva utilizada en la región redibujada. Antes de la primera marca de esa región en la ruta y después de la última, todos los puntos requeridos están presentes en el campo antiguo. Esto permite comparar por las alturas antiguas de ambos lados en (B23). Los sitios antes y después de los toques quedan en el radio $h+3$. El movimiento inicial arbitrariamente pequeño del corte conserva el conjunto de puntos usados y permite incluir el primer toque. Si la lista intermedia tiene una única marca su contribución es insuficiente. La prohibición de listas excesivamente largas basta para los dos techos $F'-F,G'-G\le C B$. En combinación con los pisos positivos esto da tanto el recorte de (B24) como el control del nivel.

Si en el inicio de la ventana ya se alcanzaran los dos umbrales del argumento de contradicción, ambas continuaciones mantendrían clases opuestas en todos los cortes hasta $u$, incluso con empates por el desempate consistente. En la regla clásica compartir una marca usada fuerza compartir sitio posterior. En pares se omiten las permanencias gratuitas a la derecha. Una marca común con extremos distintos en ambos lados sólo podría corresponder a una permuta instantánea. Esto contradice la optimalidad de ambas decisiones para la lista combinada, pues la suma de las dos diagonales cobra uno más. El argumento es local y se aplica incluso cuando los destinos terminales están a tiempos diferentes, ya que ambas clases se siguen sólo hasta $u$. Así los tramos entre los primeros y últimos toques son dos listas disjuntas y (B23) contradice la segunda prueba con $M$ fijo suficientemente grande. Resulta un aumento real de más de $h$, no una mera variación de clase en valores reales casi iguales.

El recorte por debajo en la propia lectura final menos $C_{11}B$ conserva al menos una unidad de aumento porque el valor al corte dista a lo sumo $C_{10}B$ de la lectura final. El precio entero y la arista siguen siendo los originales, pues el futuro del corte no cambió. La enumeración de tubos cuesta $O((1+\mathcal R)^3)$ por prueba, sin enumeración de rutas. A opción fija el redibujo conserva la ley. En el recuento de la imagen se pueden descartar todas las condiciones de elección, conservar sólo la marca de conteo y usar una única evolución para los cortes. Cada unidad de variación de un máximo recortado sirve durante a lo sumo $S_0+1$ cortes de malla o $S_0$ unidades de tiempo continuo. Se paga $O(B)$ por la cantidad de niveles, $O(B)$ por la variación por máximo y $d'$ por los pares en un corte. Estos factores son absorbibles en una potencia de $\mathcal R$. En (B25), $h=h_0+z+d'$ y $h_0$ se fija antes de tomar el supremo. El coste $O(\sqrt h)+1.2 h/\log^{102}h$ en el logaritmo es entonces menor que el del peso de exponente $100$ cuando $z+d'\to\infty$. Esto da la absorción uniforme, también para $d'$ arbitrariamente grande. Las consecuencias de §7 siguen de (B8)–(B9) y del crecimiento subexponencial de $w$.

**Conclusión de la revisión.** Recomiendo incorporar ambas pruebas con la reducción de §3. El uso en compactos interiores de BD bilateral necesita el módulo de 084 y los insumos citados en las notas. No se requiere una regularidad de potencia en el precio de referencia ni separación de cero.

## Adenda. Del peso futuro a la hipótesis (558)

**Propuesta nueva para revisión independiente.** Uso las definiciones de 085_exterior.md v1 §§1,4–5, sin usar (559) como insumo. Se fija $K\Subset(-r_*,r_*)$. La entrada del BD clásico es exactamente $h_i(0)=-ri$, $r\in K$, y los relojes son de Poisson ordinarios de tasa uno. Tomemos dos destinos $a<b$ al mismo tiempo, $n=b-a\ge1$ y $N\ge n$ entero. Los tiempos se pueden trasladar de modo que el final sea cero y el inicio $-T$. El símbolo $N$ en esta adenda designa el parámetro de truncamiento exponencial. La franja de integración de los cortes tiene longitud $T$. Ponemos
$$
 \begin{aligned}
 X_t&=h_b(t)-h_a(t)+rn,\\
 w_N(x)&=\cosh\!\left(\min(|x|,A N)/\sqrt N\right),\\
 f_N(x)&=\cosh(x/\sqrt N)\quad (|x|\le A N),\qquad
 M_n=\sup_{t\ge0}\mathbb E f_N(X_t).
 \end{aligned}
$$
Aquí $X_t$ usa la edad $t$ de la recta. Se prolonga $f_N$ por sus tangentes en los dos extremos. El número $A$ es una constante positiva fija. Se tiene $1\le w_N\le f_N$, $M_n<\infty$ por la prolongación lineal y el primer momento uniforme de un gradiente, y
$$
               w_N(x+y)\le w_N(x)e^{C_A\sqrt{|y|}}.                 \tag{C1}
$$
En efecto $\log\cosh$ es de Lipschitz uno y el cambio de argumento es a lo sumo $\min(|y|,A N)/\sqrt N\le\sqrt{A|y|}$.

En la notación de activacion_contacto.md, tomamos $j=i+1$ y, en $J_i$, escribimos $Z_i=Q_j-P_i+rn$, $W_i=w_N(Z_i)$. Ambos dependen sólo de los relojes posteriores a cada corte. Sea $\Lambda_W$ la medida $\Lambda$ de (B1) con el factor adicional $W_i$. Afirmo que las mismas constantes de tipo uniforme de ese informe, admitiendo dependencia en $A$, dan
$$
        \Lambda_W(D_i\le z)\le C M_n w(z+1)
                \qquad (z\ge0).                                    \tag{C2}
$$
Ésta es (558) a la constante del exponente fijada en el informe. En particular no hay que usar una mayoración de $W_i$ por un momento de una variable elegida con la interfaz ya observada.

**Borde inicial para el retroceso.** A futuro fijo sean $F^0,G^0$ las lecturas usando la recta exacta en el propio corte y $X^0=G^0-F^0+rn$. Si $J_i,D_i^0\le x$, entonces
$$
   F^0-P_i-h_i(0),\quad G^0-Q_j-h_i(0)\quad
       \text{están en }[-|r|,x],\qquad |Z_i-X^0|\le x+|r|.
$$
En esta exhibición $h_i(0)$ representa el valor de la recta inicial sin evolución. Por (B6) y (C1),
$$
       \sum_i\mathbf1_{J_i,D_i^0\le x} W_i
               \le C(1+x)e^{C_A\sqrt{x+1}} w_N(X^0).
$$
El valor $X^0$ se forma a duración $-u$ al tomar el tiempo terminal cero. Por tanto $\mathbb E w_N(X^0)\le M_n$. Al dividir por las clases de largo de listas de (B7) y tomar la esperanza en el futuro, el coste con edad $<L$ y ensayo de probabilidad condicional $\le\delta$ queda acotado por
$$
     C M_n(1+L)(1+z+L)
        e^{C\sqrt{1+z+L}}\sqrt\delta
        \le C' M_n w(z+1) w(C'L)\sqrt\delta .
$$
Para la primera desigualdad se acota la clase corta por la expresión con longitud $C_0 L$ y se suman las demás con $C e^{-c s}$ para longitud $s$. La segunda se sigue de $\sqrt{1+z+L}\le\sqrt{1+z}+\sqrt L$ y de la absorción de polinomios y de $e^{C\sqrt x}$ por $w(x)$. Esta cota es suficiente para el retroceso, pero no se la usará a $L=S_0$ para cerrar el argumento, pues $e^{C\sqrt{S_0}}$ sería excesivo.

**Retroceso y errores.** Fijamos $T_0$ arbitrario. En los supremos de (B8)–(B11) usamos $\Lambda_W$ en vez de $\Lambda$, dividimos además por $M_n$ y tomamos $0<T\le T_0$, con $a,b,r,N$ fijos. Los dos supremos con el sumando uno son finitos porque $W_i\le\cosh(A\sqrt N)$ a parámetros fijos. Denotemos por $\mathcal C$ al primero. El peso no cambia al retirar una duración $L$ del pasado de la prueba, ya que los precios son los del mismo futuro. El nuevo horizonte $T-L$ sigue cubierto por el supremo. Por ello (B8)–(B11) se conservan después de dividir la medida por $M_n$, usando el cálculo de borde anterior. Todos los fallos de §4 en edades $\ge S_0$ y los ensayos de §5 admiten la misma ponderación, al costo total de errores
$$
                    C\mathcal C M_n w(z+1)e^{-c h}.                 \tag{C3}
$$
En particular no se ha redibujado un reloj que pertenezca al futuro del corte. En la enumeración de opciones de §6 a cada corte el redibujo a opción fija conserva la medida ordinaria y también el peso $W_i$.

**Edades menores que la búsqueda.** Éste es un segundo uso del borde, después de (B11). Tomemos $h=h_0+z+1$. Descartamos en todas las edades de prueba $|h_j(u)-h_i(u)|>h$ a coste (C3), por (B9) en el corte. Cuando $D_i\le z$ y el gradiente restante está acotado por $h$, se tiene a la vez
$$
       |Z_i-X_T|\le z+h,\qquad
       |l-(G-F)|\le C(1+z+h)
$$
por las desigualdades que preceden (B5). El número de estas aristas a **cada** corte es $\le C h$ porque a cada nivel entero se carga a lo sumo una arista. En las edades $<S_0$ basta por tanto integrar sobre esos cortes y usar (C1) con $y=Z_i-X_T$. Resulta el coste
$$
              C S_0 h\,e^{C\sqrt h}\,\mathbb E w_N(X_T)
                     \le C e^{C'\sqrt h}M_n .
$$
Esto sí cabe en el peso del cierre. La longitud de integración es $\le S_0$ por la edad desde un inicio determinista. El argumento no cobra un factor $T$ en las edades grandes.

**Contar con peso en la imagen.** En las edades $\ge S_0$ el éxito de (B20) conserva los precios futuros. Antes del redibujo vimos que $|Z_i-X_T|\le z+h$. Después del redibujo, por (B22)–(B23), las dos alturas terminales cambian en módulo en $\le C B$. Por consiguiente en la imagen de todo éxito podemos conservar, además de la marca de conteo de §6, la condición
$$
                   |Z_i-X'_T|\le C B .
$$
Esta condición está formulada sólo con variables de la imagen. Permite acotar $W_i$ en esa imagen por $e^{C\sqrt B}w_N(X'_T)$. Al volver a la ley ordinaria para el recuento de §6, el factor $w_N(X_T)$ es único para todos los cortes de la realización. La suma de longitudes de incrementos de los dos máximos recortados y la enumeración de las opciones conservan el coste polinómico en $\mathcal R$. Se paga por tanto a lo sumo
$$
                 C(1+\mathcal R)^C e^{1.2 b h+C\sqrt B} M_n .
$$
Como $B=h^{11/10}+2a_1h$, se tiene $\sqrt B=O(h^{11/20})$ y
$$
         \sqrt h+\sqrt B+h/\log^{102}h
                     =o\big(h/\log^{100}(C_*+h)\big).
$$
Elegimos $h_0$ para absorber (C3) al dividir por $M_n w(z+1)$ y luego tomamos el supremo. Los costes restantes están acotados independientemente de $T_0,n,N,r$ para $A$ fijo. Esto da (C2). No se usó ninguna cota superior sin logaritmos para los incrementos ni una hipótesis de tangencia de potencia. Basta (A) en el margen indicado.

**Efecto de la propuesta.** Combinada con la implicación de 085 §§4–6, (C2) permite una cota exponencial en unidades de $\sqrt n$ para el máximo de los incrementos centrados de la recta y del equilibrio, en todos los compactos interiores. En particular extiende (333) a cero y permite el caso $p_*=0$ de (T) en control_fijacion_fpp.md §11 bajo los dos controles cuadráticos allí indicados. Esta última hipótesis de curvatura es adicional para el piso de fluctuaciones a escala $T^{1/3}$.
