# Revisión adversarial del acoplamiento y la transferencia de masa

15 de diciembre de 2026, Santiago de Chile. Versión del artículo de las 13:35. El encargo cubre las secciones 34 y 35, con especial atención a las hipótesis aportadas por las secciones 29 a 33. Uso números de línea de los archivos de sección del original.

**Dictamen.** No encontré una primera implicación falsa o pendiente en el teorema de comparación de masas. En particular, la demostración puede realizarse mediante núcleos explícitos y conserva la ley marginal al nivel de observación aun condicionando en *ambos* estados iniciales. Hay una versión muy parecida del procedimiento que sí sesga la ley. Exhibo el sesgo y localizo el paso del texto que lo evita. La conclusión se refiere al acoplamiento y al uso de sus insumos. No constituye una verificación independiente de todos los resultados previos sobre escala, contactos, estabilidad y geodésicas ni del límite del paisaje.

## 1. Criterio abstracto suficiente

En cada experimento hay una medida de referencia formada por la ley ordinaria del fondo y una medida de volumen para la etiqueta. La etiqueta recorre un árbol determinista de particiones de profundidad \(J\). En una celda \(C\) se observa su nombre y una parte del fondo llamada exterior. Un estado más fino determina todos los anteriores. Para una medida \(P\) de peso \(w\), escribo \(p_C(G)\) para la integral de \(w\,1_G\) sobre la celda y sobre lo oculto, dado el exterior. Uso \(p_C=p_C(1)\), y análogamente \(m_C,m_{g,C}\) para \(P\le M_g\le M\). Las hipótesis que hacen falta son las siguientes.

1. Las integrales se realizan mediante núcleos ordinarios explícitos. Para cada nivel más fino y todo suceso marginal \(G\),
   \[
   p_C(G)=\sum_{D\subset C}\int p_D(G)\,d\mu_{C,D}
   \]
   y lo mismo para \(M,M_g\). Aquí \(\mu_{C,D}\) revela el exterior adicional para el descendiente fijo \(D\). Los núcleos son compatibles al iterar. Suponemos \(0\le p_C\le1\) y masas totales de \(P,M\) uniformemente acotadas superior e inferiormente por constantes positivas.

2. La admisibilidad se lee en el estado. En los estados admisibles, \(p_C\ge\rho>0\) y \(m_{g,C}\le K p_C\), con \(K\ge1\). Para \(\mathcal B\) el suceso de más de \((J+1)/100\) estados inadmisibles, sean
   \[
   P(\mathcal B)\le d_P,\qquad M_g(\mathcal B)\le d_g,\qquad
   (M-M_g)(1)\le d_b.
   \]
   Estas cotas valen por experimento.

3. Sea \(b=\lfloor J/2\rfloor\). Desde dos estados admisibles a nivel \(a\) con \(H=b-a\ge\ell\), existe un núcleo conjunto de subprobabilidad de masa al menos \(\rho\) hacia el nivel \(a+\ell\) con un testigo auxiliar. Sus dos marginales sobre los **estados** están dominadas por las verdaderas transiciones de \(P^\circ\). El testigo garantiza la propiedad siguiente.

4. A edad \(h\in[\ell,H]\) se identifican las medidas ordinarias de relleno y etiqueta en las dos celdas actuales. Los sucesos de fallo \(F_s\) se definen marginalmente desde el padre fijo, con \(F_{\ge h}=\bigcup_{s=h}^H F_s\). Este último suceso coincide en los dos rellenos identificados. Fuera de él coinciden los pesos de \(P\) y \(M\). Si \(h<H\), proyectar a la siguiente observación común tras pasar las pruebas mantiene válido el testigo para volver a aplicar la propiedad, con un nuevo relleno. En particular las pruebas ya pasadas que se usen más tarde quedan determinadas por lo conservado. La garantía alcanza las etiquetas nuevas de la celda actual.
   
   Uniformemente en los padres admisibles, para \(h<H\) y para la última pieza respectivamente,
   \[
   p_C(F_{\ge h})\le u_h,\qquad m_C(F_H)\le v_H.
   \]
   Se requiere que \(u_h\) tenga cola exponencial y \(\sum_{h\ge\ell}2u_h/\rho<\rho/4\).

Con \(\lambda=M(1)/P(1)\), el error en comparar dos \(\lambda\), así como el error en variación total sin factor \(1/2\) entre las proyecciones iniciales de \(M\) y \(\lambda P\), quedan acotados, para alguna constante \(t>0\), por
\[
 C\left[d_b+d_g+K(d_P+e^{-tJ/4})
       +\frac{1+K}{\rho}\sum_{J/8\le H\le b} v_H\right].
\]
Se entiende que las hipótesis de comparación incluyen la pareja de dos copias del mismo experimento. Las constantes de la cola y \(\ell,\rho\) deben poder fijarse antes de elegir el recorte creciente.

### Demostración del criterio

La verdadera transición a un nivel más fino es
\[
 T_{a,a'}(C,dD)=\frac{p_D}{p_C}\,d\mu_{C,D},
\]
con suma en los nombres de \(D\). En esta notación \(C,D\) incluyen sus exteriores. En \(p_C=0\) se puede fijar un núcleo arbitrario. El estado inicial y toda transición verdadera evitan dichos conjuntos.

En el nivel \(b\), defino \(f=\min(K,m_D/p_D)\) para \(p_D>0\) y cero en otro caso. Sea \(\tau\) el primer nivel admisible a partir de \(b\). Para cualquier evento \(E\) observable en \(b\),
\[
 M_g(E,\tau<\infty)=\sum_{j=b}^{J}M_g(E,\tau=j)
 \le K\sum_{j=b}^{J}P(E,\tau=j)\le KP(E).
\]
La primera desigualdad usa las densidades respecto de los exteriores **ordinarios** en cada nivel. Como \(\{\tau=\infty\}\subseteq\mathcal B\), elegir \(E=\{m_D>Kp_D\}\) da
\[
 0\le \sum_D\mathbb E(m_D-f p_D)\le d_g+d_b.
\]
Aquí queda pagada también toda la parte \(p_D=0<m_D\). El error \(d_b\) se paga una sola vez.

Los dos estados iniciales se toman independientes. Completo cada subnúcleo conjunto \(Q\) de masa \(s\) con el producto de los residuos \(T_1-Q_1,T_2-Q_2\) dividido por \(1-s\) si \(s<1\). El testigo de éxito puede ser una realización completa de un fondo provisional. No hay que desintegrarlo condicionalmente al estado observado. Basta producirlo junto con el estado y luego volver a muestrear el interior en cada paso.

Si \(\mathcal J\) es la historia conjunta, el nivel actual \(a\) y el próximo nivel \(a'\) están determinados antes del muestreo. Para cada función acotada \(\varphi\) de un estado final marginal se tiene
\[
 \mathbb E[(T_{a',b}^{i}\varphi)(X^i_{a'})\mid\mathcal J]
     =(T_{a,b}^{i}\varphi)(X^i_a).
\]
Se sigue por iteración hasta \(b\) la ley correcta dada la pareja inicial. En particular, las frecuencias marginales a niveles saltados se recuperan por proyección del estado final y, por encima de \(b\), por extensión con las transiciones verdaderas.

Para continuar a edad \(h<H\), proyecto los rellenos comunes ponderados por \(w\) fuera de \(F_{\ge h}\). La masa común antes de dividir es \(B_h=p_i-p_i(F_{\ge h})\), con \(p_i\) a nivel actual. Dividir por \(\max_i p_i\) da las dos dominaciones. Conservo sólo la proyección y el testigo previo. El fallo condicional cuesta a lo sumo \(\sum_i p_i(F_{\ge h})/p_i\). Dada la historia al comenzar el intento, la subley marginal que llega activa a \(h\) está dominada por \(T_{a,a+h}^i\) por inducción. Por ello, para \(R=P,M\), con densidades respectivas \(r_D\),
\[
 \mathbb E\left[1_{\{\text{activo a edad }h\}}
             \frac{r_D(G)}{p_D}\ \middle|\ \mathcal J_{\rm inicio}\right]
 \le \frac{1}{p_C}\sum_D\int_{\{p_D>0\}}r_D(G)\,d\mu_{C,D}
 \le\frac{r_C(G)}{p_C}.
\]
La última desigualdad es igualdad para \(P\). Es esencial que \(G\) se pueda escribir marginalmente con el padre fijado. No se usa independencia entre las pruebas.

El fallo inicial cuesta a lo sumo \(1-\rho\). El de duración \(h+1\) cuesta como máximo \(2u_h/\rho\) al comienzo del intento. Por continuidad en \(t=0\) la esperanza de la exponencial de la duración por el indicador de fallo es \(\le1-\rho/2\) para algún \(t>0\). Si al final no hay intento de edad \(\ge J/8\), fuera de las dos excepciones de frecuencia las duraciones fallidas suman al menos \(\lfloor J/2\rfloor-J/8-2(J+1)/100-\ell\ge J/4\) para \(J\) grande. Iterar la cota exponencial para los primeros \(m\) intentos existentes y fallidos, y luego sumar en \(m\), da coste \(C(d_P+e^{-tJ/4})\).

Para un intento largo, el relleno común final permite acotar \(|m_1-m_2|\) por \(\sum_i m_i(F_H)\), y análogamente para \(p_i\). Si \(p_1\ge p_2>0\), cambiar primero el numerador a denominador \(p_1\) y luego el denominador cuesta a lo sumo
\[
 |f_1-f_2|\le \frac{|m_1-m_2|+K|p_1-p_2|}{p_1}
 \le (1+K)\sum_i\frac{m_i(F_H)}{p_i}.
\]
El término del denominador se obtiene de \(\min(K,ax)\ge a\min(K,x)\) para \(a=p_2/p_1\in[0,1]\). Se aplica la cancelación anterior por comienzo posible y se usa el recorte a \(K\) en los intentos cortos.

Por la cota de recorte, \(\mathbb E_{P^\circ}f=\lambda+O(d_g+d_b)\). Esto da la comparación de masas. Para dos copias iguales, la identidad de esperanza condicional dada la pareja inicial y Jensen dan la misma cota de desacuerdo para las funciones \(\bar f=T_{0,b}f\) de los estados iniciales. Su independencia al inicio permite reemplazar la segunda por la media. La proyección de \(fP\) tiene densidad \(p_C\bar f\). El resto \(M-fP\) **proyectado a \(b\)** es positivo y de masa a lo sumo \(d_g+d_b\), y sigue siéndolo al proyectar a cero. Esto demuestra la segunda conclusión, incluso en las fibras de masa \(p_C=0\).

## 2. Verificación en el modelo

### Observación de celdas y versiones condicionales

Las secciones 29, líneas 14–75, y 34, líneas 23–66, dan los núcleos ordinarios. Elijo un mismo tiempo de anclaje anterior a todas las regiones en el volumen finito para el \(n\) considerado. La historia hasta ese tiempo es independiente de los incrementos posteriores. La restricción de un exterior fino al de su padre es determinista por anidamiento. La ley \(\mu_{C,D}\) es el producto de los relojes en \(\mathcal U_C\setminus\mathcal U_D\). Puede ser un producto distinto para cada \(D\). La suma del criterio se obtiene particionando la integral de etiquetas antes de aplicar Fubini. No hace falta que las regiones de dos hermanos sean disjuntas.

La traslación entre celdas respeta la retícula espacial de sitios y las particiones más finas porque \(\bar c S\) es entero y los anchos son potencias de dos anidadas. Las fronteras espaciales se conservan con la convención del original, incluso para \(\bar c=0\). Los cortes sin marcas son los *temporales*. Para cada \(n,r\) fijo los cortes deterministas relevantes son numerables. Tras fijar marcas retenidas, los nuevos relojes difusos evitan sus tiempos casi seguramente. En una integral de etiqueta también se omiten los tiempos de marcas del propio relleno por Fubini.

Por inserción de Mecke dentro de \(\mathcal U_C\), \(p_C\) es la probabilidad ordinaria condicional de separación en la celda. Las dos opciones de sitio de inserción están dentro de la región. El conteo inverso en una realización tiene a lo sumo una marca y un sitio inferior. Esto justifica tanto \(p_C\le1\) como la desigualdad de imagen de la sección 34. La cota \(p_C\ge p_*\) en un exterior admisible se obtiene aplicando el teorema de la sección 30 a dos copias del mismo exterior.

Hay aquí un riesgo real de conjuntos nulos. Un resultado para casi toda pareja bajo la ley producto de exteriores no permitiría sustituir la diagonal. La construcción de las secciones 30–31 se hace para cada exterior que cumple las pruebas de la sección 29, con excepciones marginales. Las cotas condicionales de referencia se aplican individualmente a cada lado. Los auxiliares completados tienen ley ordinaria y las intersecciones de buenas pruebas se pagan por unión. Por ello el mismo argumento vale sobre la diagonal y bajo acoplamientos singulares de los dos exteriores. A cada nivel las leyes marginales observadas tienen densidad respecto de las leyes ordinarias de exteriores.

### Lectura de los dos pesos y coste previo

La sección 32 fija grupos deterministas separados, premios físicos enteros y precio común. En la sección 33, líneas 158–238, la identidad de ley del perfil auxiliar se usa antes de introducir el factor dependiente de \(X\). En el coste de traslado de un ganador remoto, \(i_*\) se determina con el perfil real y el futuro, antes de revelar el auxiliar. La probabilidad \(e^{-L}\) se refiere a esa columna fija bajo tal condicionamiento. La pérdida integrada requiere la tercera línea de la cota de contactos de la propia sección 33, con el auxiliar intercalado. El recorte de listas largas afecta sólo un número esperado polinómico de destinos en el volumen y ambos integrandos filtrados están acotados por \(CL^2\).

En el lema de lectura de la sección 33, líneas 240–297, el registro físico vale \(h_{i+m}+P_i^e-F_e\). En una inserción el máximo anterior tiene una opción de valor cero y una entrada en el piso sólo puede ganar una unidad por una permanencia. Se recuperan el menor sitio posterior óptimo y su menor predecesor por el cierre bajo mínimos de los caminos óptimos. Para la respuesta, el cambio \(a=z-X\) traduce la integral para cada fondo. En cada comparación de clases en \(k,j\) hay un término central que supera el piso con margen, y las entradas locales de alturas muy bajas hacen fallar el filtro real. En las filas restantes se usan desplazamientos de tamaño a lo sumo \(R_0+3\), recompensa auxiliar a lo sumo \(R_0\) y \(|a|\le C_4L\). Aun omitiendo una fila central, la otra da por espera una cota inferior \(-C_5L\). Así una entrada a \(-10L_0\) no altera ningún máximo relevante. La lectura requiere todas las filas. La coincidencia de los registros se necesita para los pesos íntegros \(\Pi,\Pi+\mathcal H^\sharp\). No se reclama coincidencia del indicador de par bueno.

Para el descarte de pares malos, los filtros y \(\mathcal H^\sharp>0\) implican \(J_k\) y \(D(h)\le2C_4L\), de modo que el retroceso de la sección 33 da \(d_b\le Ce^{-cL}\). El paso a \(M_g\) conserva toda la masa de separación.

### Intervención en cuatro columnas

En la sección 34, líneas 87–177, escribo \(l=P_j-P_k\), \(u'=Q_j-Q_k\). Se tiene \(l<u'\), con extremos finitos enteros. Sirve \(D_*=l\) si \(l>0\), \(D_*=u'-1\) si \(u'\le0\) y cero en otro caso. Las dos desigualdades de déficit y el gradiente central dan \(|D_*|\le C_7L\), incluyendo extremos infinitos. Una elección \(C_8>C_6+4C_4+10\) da la ventaja estricta de la primera columna. Los vecinos exteriores silenciosos y \(j\) antes de su primera marca están acotados por sus alturas en la muestra original al tiempo del par, por monotonía física. Las dos permanencias extra de \(j\) en el caso negativo aseguran que la copia hacia \(k\) vence incluso a la permanencia. Después se consigue exactamente \(h'_k-h'_j=D_*\).

Las columnas exteriores silenciosas impiden que una trayectoria que usó una marca central nueva llegue a otra columna al tiempo del par. Por ello ningún competidor externo mejora. Las dos desigualdades de \(D_*\) eligen \(k,j\), con desempate a la izquierda. El encuentro de dos continuaciones posteriores permitiría intercambiarlas y contradiría \(J_k\). El borde de separación es, por tanto, el mismo \(k\), en un instante a distancia a lo sumo \(L\).

Para cada etiqueta fija la actualización sin exigir éxito preserva la ley ordinaria incluso dado el exterior de su celda. Sus cuatro columnas caben en **todas** las regiones de esa etiqueta, porque \(L\le\log n\), \(S\ge n^{1/4}\) y \(R\ge d S^{1/2}\). La integración de la probabilidad de separación en la ventana cuesta a lo sumo \(L\) por unicidad, bajo una sola ley después de eliminar las condiciones de éxito. La prueba simultánea de la sección 29 admite el desplazamiento temporal tomando \(A=2\). No se requiere que la nueva separación esté en la misma celda. Se obtienen
\[
 \rho=p_*,\qquad K=e^{C_{10}L}/p_*,\qquad
 d_P\le Cn^{-\kappa_F},\qquad d_g\le C e^{C_{10}L}n^{-\kappa_F}.
\]

### Testigo de arranque, nueva etiqueta y anillos

En la sección 31, líneas 190–235, las bandas se fijan por los exteriores. Se comprueban los costes condicionales de todos los pedidos de una lista finita antes de elegir el pedido. Se refrescan las bandas en todas las realizaciones, de modo que cada marginal real conserva su ley ordinaria. La restricción posterior al éxito da una submedida dominada. Los dos pedidos compartidos usan el mismo evento local. El coste de sus pruebas compartidas sólo se condiciona una vez. La probabilidad \(p_*\) queda fijada antes de elegir \(\ell\).

Para un descendiente fijo \(D_\ell\), proyectar el éxito y olvidar el interior deja masa marginal dominada por \(p_{D_\ell}\,d\mu_{C,D_\ell}\), porque la separación original estaba allí. Esta medida está dominada por la transición verdadera pues \(p_C\le1\). La eliminación de la marca de separación no cambia el exterior proyectado. Como testigo se puede guardar toda la realización provisional de las secciones 30–31, incluidos los relojes anteriores al refresco, auxiliares y bandas nuevas. Los ensayos deterministas sobre listas y elecciones finitas son medibles por las enumeraciones del texto. No hay que decidir mediante una prueba adicional si todo relleno imaginable daría acuerdo.

Se elige \(\ell\) con \(2^{-\ell}\le q_*\). La región de \(D_\ell\) y su intervalo temporal quedan en la parte compartida indicada en la sección 30, líneas 129–134. En el radio dos del padre se comparten también los relojes de ese intervalo *fuera* de la región de \(D_\ell\). A edad \(h\), la franja ya revelada dentro de ella es común. Agregar el relleno ordinario de \(D_h\) da un único reemplazo completo de la región original de \(D_\ell\). La cláusula universal de la sección 30, líneas 52–64, cubre toda hora de consulta de esa celda. Ningún descendiente posterior tiene que contener la primera separación. La comparación de trayectorias de la sección 31, líneas 306–319, permite elegir las marcas de intercambio por pareja de trayectorias. El salto artificial lleva la corrección de precio, por lo cual la comparación sobrevive al centrado. Esto da la hipótesis 4 del criterio para cualquier etiqueta actual.

Las pruebas de fallo de la sección 35, líneas 24–104, sólo usan el padre geométrico, los descendientes de la etiqueta y los relojes en radio dos. Son sucesos marginales que no leen el testigo. En \(h<H\) toda la pieza \(I_h\setminus I_{h+1}\) ya es exterior en el paso siguiente, salvo cortes temporales sin marcas. Las cotas se suman por las series geométricas de las tolerancias. La concatenación hacia atrás permanece en radio uno para \(\ell\) grande.

La prueba reforzada usa la estimación de segmentos con \(\Delta\le5q_h\), \(V\le q_h^{-\theta/8}\). La potencia de error es \(5\theta/8\) y la de diámetro de la conexión \(13\theta/8\). Ambas dejan margen para dividir las tolerancias por diez. Al borrar una marca, la conexión hacia atrás hasta la cara posterior llega a radio menor que \(3/2\) y se reinicia en el mismo sitio sobre la cara anterior. La espera que une las caras tiene duración y recompensa cero. Así la desigualdad de imagen controla \(p_C\) con una unión sobre piezas deterministas. Para \(m_C\) en la pieza final basta el peso \(2+CL^2\) y volumen \(O(SR_S)\) del padre. En ambos casos los ensayos dependen sólo de relojes interiores al padre, por lo que los costes son uniformes dado su exterior. Se obtiene para todo \(A>0\)
\[
 u_h=C_A2^{-Ah},\qquad v_H=C_A n^3 2^{-AH}.
\]
Se usa \(A=2\) al fijar \(\ell,t\). Como \(J\ge(\log_2 n)/13\), resulta una potencia negativa en el fallo de intento largo. Luego se toma \(L=\epsilon\log n\) con \(C_{10}\epsilon\) menor que la cuarta parte de los dos exponentes de frecuencia y duración. El \(A\) grande de la pieza final sólo cambia el momento usado para estimar una prueba que ya estaba fijada.

## 3. Intentos finitos de refutación

### Sesgo al reutilizar el bit oculto del testigo

Sea el fondo \(\omega=(v,z)\) de dos bits justos independientes, y la etiqueta \(x=(u,y)\) de dos bits bajo medida de conteo. La primera observación da \(D=(u,v)\) y la última da todo. En el experimento \(i\) tomo \(w_i=1_{\{x=f_i(\omega)\}}\), \(M_i=P_i\), con \(f_i\) una tabla determinista de cuatro entradas en \(\{0,1,2,3\}\). Se codifica un par como dos veces el primer bit más el segundo. El padre tiene masa \(1\).

Para arrancar comparto el fondo provisional y declaro éxito si los primeros bits de las dos etiquetas coinciden. Para un \(D\) fijo, entre los dos fondos con primer bit \(v\), sean \(n_i\) los que producen primer bit de etiqueta \(u\) en la tabla \(i\), \(s\) los que lo producen en ambas y \(c\) los que además tienen etiquetas completas iguales. Entonces \(p^i_D=n_i/2\), la verdadera masa de transición a \(D\) es \(n_i/4\) y la submasa del arranque es \(s/4\). Al continuar, tomo \(F_1=\varnothing\) y \(F_2=\{w_1\ne w_2\}\). La masa común condicional de transición es \(c/\max(n_1,n_2)\) cuando \(s>0\). Cada fondo común admitido cuesta \(1/\max(n_1,n_2)\), dominado por \(1/n_i\). La continuación completa conserva \(1/n_i\) por fondo compatible en cada historia, incluso si el testigo determinó \(z\).

En la variante defectuosa se reutiliza el fondo del testigo en los éxitos iniciales y se sortea el interior según la transición verdadera en los residuos. Para cada fondo \(\omega\) del primer experimento, con \(D\) su proyección según \(f_1\), queda probabilidad
\[
 \frac14\,1_{\{(f_1(\omega))_1=(f_2(\omega))_1\}}
   +\frac{n_1-s}{4n_1}.
\]
Para \(f_1=(0,0,0,0)\), \(f_2=(0,2,0,2)\), la selección equivale a \(z=0\). La fórmula da probabilidad \(3/4\) de \(z=0\). El texto evita esta variante en la sección 35, líneas 108–124 y 173–182. La realización vieja sólo da la garantía determinista de que el reemplazo será válido.

Enumeré los \(4^4\) valores posibles de cada tabla y los cuatro \(D\) por pareja. En las 65.536 parejas ordenadas comprobé \(c\le s\le\min(n_1,n_2)\), la igualdad de masas residuales y la cota de fallo
\[
 1-\frac{c}{\max(n_1,n_2)}
 \le \frac{n_1-c}{n_1}+\frac{n_2-c}{n_2}
 \qquad(s>0).
\]
Hubo 114.688 combinaciones de pareja y celda con \(s>0\), de las cuales 65.536 tenían \(n_1\ne n_2\). La transición corregida da \(s/(4n_i)+(n_i-s)/(4n_i)=1/4\) por fondo. En cambio, sumando la fórmula defectuosa sobre los fondos 0 y 2, se altera la probabilidad de \(z=0\) del primer experimento en 26.624 parejas.

### Recorte con masa singular

Sobre el mismo árbol tomé una tabla \(f\) y un peso adicional \(H(x,\omega)\) binario arbitrario en las 16 parejas. Puse \(M=P+H\) en términos de densidades, y conservé en \(M_g\) la parte adicional sobre \(y=z\). Usé \(K=2\). Admití a nivel uno las celdas con \(n=2\) y en el último nivel las parejas con \(x=f(\omega)\). En las primeras hay a lo sumo dos entradas con \(y=z\), por lo cual \(m_{g,D}\le2p_D\). En las segundas también vale la cota.

Si \(h_D\) cuenta las entradas de \(H=1\) en la celda, la verificación exacta del recorte se reduce, multiplicando por cuatro, a
\[
 \sum_D(h_D-n_D)^+\le
 \#\{H=1,\ y\ne z\}
 +\#\{H=1,\ y=z,\ n_D<2,\ x\ne f(\omega)\}.
\]
La primera cuenta corresponde a los pares malos descartados y la segunda a la masa buena que nunca alcanza un estado admisible. Para reproducir las cuentas se recorren las tablas de cuatro cifras en base cuatro y las máscaras binarias de 16 bits con la entrada \((x,\omega)\) en el bit \(4\omega+x\). El índice de celda es \(2\lfloor\omega/2\rfloor+\lfloor x/2\rfloor\). Registré si alguna celda cumple \(n_D=0<h_D\) o \(0<n_D<h_D\), y si la igualdad en la fórmula anterior tiene lado izquierdo positivo.

| Comprobación | Número de pares de tabla y máscara |
|---|---:|
| Total | 16.777.216 |
| Alguna celda de masa de separación cero con masa adicional | 12.042.240 |
| Recorte efectivo en alguna celda de masa de separación positiva | 14.191.552 |
| Igualdad con pérdida positiva | 1.198.716 |
| Violaciones | 0 |

Las categorías se superponen. La enumeración comprueba las fórmulas finitas. La prueba uniforme es la del criterio y su aplicación a los relojes.

### Por qué hace falta condicionar en los dos estados iniciales

Sean \(A_1,A_2\) bits justos independientes y sean los dos valores finales idénticos a \(1+A_1A_2\). Dado sólo su propio bit, cada uno sigue el núcleo que vale \(1\) si el bit es cero y toma \(1,2\) con probabilidades iguales si el bit es uno. Hay desacuerdo final cero, pero las medias dadas las observaciones propias son \(1+A_i/2\) y su desacuerdo esperado vale \(1/4\). La inferencia de Jensen fallaría con esa garantía debilitada. La martingala de la sección 35 asegura la condición conjunta que excluye el ejemplo.

## 4. Precisión editorial opcional

La demostración sería más fácil de comprobar incluyendo explícitamente la identidad de los núcleos \(T_{a,b}\) dada la historia conjunta y especificando que todo el interior guardado en un testigo se descarta a efectos del siguiente muestreo. También convendría decir «cortes temporales de la grilla» en la sección 30, línea 57, coherentemente con la sección 29. Ninguna de estas precisiones cambia las hipótesis ni las estimaciones.
