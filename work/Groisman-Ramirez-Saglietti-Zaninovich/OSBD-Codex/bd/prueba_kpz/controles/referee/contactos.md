# Dictamen independiente sobre diferencias espaciales y contactos

Revisión a ciegas del 15 de diciembre de 2026, 10:41 de Santiago de Chile (UTC−03). El objeto son los capítulos 06, 07 y 10–13 de la prueba de BD bilateral. Al pie figuran los archivos y las versiones examinadas.

## Dictamen y alcance

**No encontré una implicación matemática sin justificar que impida obtener (13.1), (13.2) o (13.4) bajo los resultados anteriores citados.** Intenté refutar en particular el tratamiento de la marca del primer encuentro, la ganancia cuando desaparece la clase derecha, la selección de un bloque usando los relojes viejos y la prohibición de caminos que salen del tubo y vuelven. Abajo doy las verificaciones y los pasos que conviene detallar en la versión para publicación.

Revisé las hipótesis de uso de (1.2)–(1.5), (1.9)–(1.11), el producto de certificados de §2.5, (3.3), (4.10), (5.1), (5.2), (5.6), (8.11) y (9.2). Tomo como premisas los resultados anteriores ajenos al encargo. Este dictamen no certifica por sí solo las pruebas de esos resultados ni capítulos posteriores al 13. No usé fuentes externas, informes previos ni resultados de OSBD.

La ley es la de relojes Poisson independientes de tasa uno en cada sitio entero, con entrada determinista en las estimaciones de contactos. Los cortes en las integrales se tratan primero a sitio y tiempo fijos. Las cotas son uniformes con precio en un compacto interior prefijado, ampliado con margen y reflejado cuando corresponde. La convergencia al equilibrio puede hacerse a distancia fija para cada precio, porque las constantes obtenidas antes de pasar al límite ya son uniformes. El desplazamiento de una lista es llegada menos partida. El gradiente es \(h_{i-1}-h_i\). Sin acceso el premio de una lista óptima es \(-\infty\).

**Dependencias.** El techo con logaritmo (6.6) alimenta (8.11). El piso con logaritmo (7.9) basta para el uso en (9.5), donde la edad es de orden \(S^5\) y la separación a lo sumo \(S+O(1)\). Por ello se puede emplear (9.2) en el lema 18 y (8.11) en las pruebas de envolvente sin presuponer el teorema 20. La mejora del piso se usa sólo después de cerrar la proposición 19.

## 1. Separación local y techo con pérdida

En (6.2) la suma de las diferencias se obtiene avanzando el corte a través de cada marca y retirando el punto por (1.5). La marca pertenece al perfil del pasado en la cara posterior y a la oferta transpuesta en la anterior. La finitud del cono futuro ampliado y el primer momento de los gradientes del pasado permiten sumar los saltos en valor absoluto para \(T,n\) fijos y \(z\) acotado. La desigualdad del extremo inicial tiene el signo requerido. En la clase B la altura inicial cambia en \(-r\) por el desplazamiento de una columna. Por consiguiente \(R_z(T)-R_z(0)\) domina la diferencia de las dos partes positivas evaluadas en \(z+r\).

Para comprobar (6.3) separé las contribuciones que sí se cancelan en la suma. En la clase B la cancelación compara la marca adjunta en una fila con la directa una unidad a la derecha. Quedan las directas en \(k,j,j+1\) y las adjuntas en \(k,j\), descontando la copia sobrante del máximo inicial. Si \(e>f\) se quita la fila \(j\) en la primera adjunta y la segunda no cambia de lado a \(k\). Para \(e\le f\) se quita \(k\) en la segunda. Si \(j\) está vacía, \(f=-\infty\) y no hay contribución, aun si reaparece B más lejos. La igualdad \(e=f\) requiere asignar el empate a B. Estos casos dan los dos sumandos positivos del texto. Cuando alguno es positivo, \(P_k+Q_j>P_j+Q_k\) y las dos ofertas centrales están a distancia \(O(V_k)\) de \(R\). Para el segundo sumando se usa \(y+\min(e,f)>R\), y para el primero se usa que la oferta que se pierde era máxima y superaba a la transmitida.

Verifiqué el pago del §6.3 con el perfil ordinario. Para \(e>f\) se traslada el pasado una columna, se paga con el máximo B y se inserta en \(k\) o \(j\) según el sumando. Para \(f\ge e\) se conserva el pasado, se paga con A y se inserta en \(j\) o \(k\). En el primer sumando el extremo superior del intervalo pagado es \(R\), en el segundo es \(y+\min(e,f)\). El anterior máximo de la clase correspondiente queda por debajo del extremo inferior. Esto sigue incluso si esa clase estaba vacía. Al nivel fijo \(z\) los máximos de clase sólo crecen, porque la continuación óptima de una clase conserva su comparación frente a la rival. En particular se puede recortar por abajo a una banda finita.

Para (6.7) importa que la traslación sea fija dentro de cada una de las cuatro integrales. A tiempo determinista se traslada todo el pasado, independiente del futuro, con una sola constante vertical. Al reinsertar y aplicar (1.5), para cada tipo de pago la marca fija el índice de interfaz. En la imagen ordinaria se pueden sumar a \(z\) fijo los intervalos de salto dentro de la banda terminal de ancho \(O(B_0)\), y luego integrar \(z\) dentro de un intervalo de longitud \(O(B_0)\) alrededor de la lectura terminal de esa misma imagen. Para \(V>B_0\) bastan la unión en los dos conos, la longitud de precios \(O(V)\), la respuesta \(O(V)\) y el peso acotado por \(e^y\). Así se obtiene la recurrencia del capítulo 06. En esta etapa se conserva la dependencia de la edad mediante \(\log(2+T)\).

## 2. Adjunto, silencio y marca eliminada

La identidad \(K_T(x,y)=H^{\rm rev}_{0,T}(y,x)\) se verifica invirtiendo cada movimiento, con las caras del corte intercambiadas. Bajo \(K\) sólo el sitio que suena puede emitir. A precio \(z\) fijo fuera de la clase excepcional, la posición del último izquierdo es predecible en la filtración de los relojes viejos y del auxiliar. Para un conjunto finito de índices de destino, en cada instante cada uno tiene una fuente de tasa uno y ninguna fuente se comparte. La función generadora compensada del §7.2 está acotada a horizonte fijo para parámetros en \((0,1]\). Su esperanza condicional da incrementos Poisson independientes en la nueva realización. Esto justifica el argumento aunque la fuente asignada a un índice vuelva a ser una que ya se usó.

En \(\mathcal C\) la diferencia \(\Delta\) pertenece a la clase de residuos de las ofertas iniciales por cancelación del terminal común. Antes del primer encuentro, una posición \(i\) de un óptimo de B debe satisfacer \(P_i-Q_i\le\Delta-1\) si ambos son finitos. La igualdad con \(\Delta\) daría un óptimo de A en esa misma posición, y la separación de una unidad se sigue de la integralidad dentro de cada grupo. En A basta \(P_i-Q_i\ge\Delta\). Así se puede conservar el prefijo de B sin desplazarlo hasta el encuentro para \(1/8<\Delta-z<1/4\).

Como las posiciones de ambas familias óptimas están estrictamente ordenadas antes del encuentro, un solo emisor determina un solo vecino que espera. En el caso del emisor derecho, B llega al último izquierdo \(d=k\). En el caso del emisor izquierdo, A llega a \(d=k+1\) y B ya estaba en ese sitio en la configuración modificada. En ambos casos \(d\) es el último izquierdo tras la marca. Es esencial mantener (7.2) cuando ya no quedan derechos. El hueco designa un índice de reloj y admite una ruta presente en él.

El silencio de las tres columnas viejas estabiliza el hueco. Condicionado en todo el ambiente viejo, la fecha y el intervalo quedan fijos para el auxiliar independiente. Con \(m\) marcas se cobran \(m-1\) permanencias y se salta a \(d-1\) para usar el sufijo trasladado de A. El ajuste del terminal es \(-q+\psi_0(y)-\psi_0(y-1)\). Se obtiene la ganancia de al menos \(1/2\) con el entero de (7.5), incluido \(m=2\) si \(q\le0\).

**Compresión.** Después de aplicar (1.5) a la marca única, se fijan emisor, sitio de espera y tiempo. Toda marca posterior igual o vecina de una que se desplaza en la ventana pertenece también a la familia desplazada. Entre marcas del mismo sitio o vecinas se conserva el orden. Otra forma de comprobar la invariancia de todos los valores de continuación es observar que en una lista de \(K\) los emisores de dos usos consecutivos son iguales o vecinos. Cada palabra utilizable antes de la compresión sigue siéndolo después y recíprocamente. De ahí que se conserven los conjuntos de sitios óptimos en cada corte anterior al cambio, incluida la cara posterior de la marca distinguida. En particular el primer encuentro se recupera aunque varíe un desempate posterior.

Las cadenas que identifican la familia movida dependen de ese mismo orden, así que el mapa es inyectivo. Para \(N_\rho^+\le l\) la determinación de la familia sólo requiere una caja de radio \(l+2\). Condicionado en conteos por columna y exterior, el jacobiano inverso es a lo sumo \((1+1/l)^l\le e\). Al deshacer (1.5), cada realización y precio admiten a lo sumo una marca distinguida con su sitio de espera. La pérdida de masa es por tanto a lo sumo un factor \(e\), antes de promediar el auxiliar. En ningún momento se usa que el primer encuentro sea una parada.

**Eliminación exacta.** Denoto por \(s\) el emisor en tiempo \(u\), \(d\) el sitio de espera y \(k=\min(s,d)\). En el ambiente con la marca, \(F=P_k+h_d\) y \(G=Q_{k+1}+h_d\). El salto y la espera cobran cero. Sin la marca, \(F^0\le F,\ G^0\le G\) y hay igualdad para el grupo que esperaba. Por ello
\[
 \max(F^0-P_k,G^0-Q_{k+1})-h_d=0 .
\]
El orden estricto de las prioridades justo antes de la marca da \(P_k+Q_{k+1}>P_{k+1}+Q_k\). La tabla indica cómo leer (11.1) en tiempo físico \(-u\), con fecha inicial \(-T\).

| Emisor | Espera | Grupo F físico | Grupo G físico | \(i,j\) físicos |
|---|---|---|---|---|
| \(k+1\) | \(k\) | A | B | \(k,k+1\) |
| \(k\) | \(k+1\) | B | A | \(k+1,k\) |

El déficit es el ordinario \(D_i\), con referencia en quien espera. La entrada inversa tiene gradientes \(-q+\psi_0(y)-\psi_0(y-1)\). La marca se quita antes de invocar la ley de un contacto ordinario.

## 3. Calibración de la travesía del lema 18

Leí el umbral como \(S=S(c,h)\) determinista para cada velocidad permitida, con límites y cotas uniformes en el compacto. Esa es la cuantificación que produce el programa y que se necesita en el capítulo 12.

* La mezcla barata tiene pérdida \(O(Nm^{3/5})=O(h^{22/25})\) y coste \(O(N\log h)=o(B_h)\). Se pueden elegir los dos desplazamientos adyacentes para obtener la media exacta, también para las velocidades de corrección \(c\pm\epsilon\).
* En la construcción de (10.3), \(\exp[-C\log^2(2/\delta)]>s^{-1/10}\) para \(h\) grande, ya que el logaritmo del déficit propuesto es de orden \(-(\log\log h)^2\). La proporción de intervalos atípicos es \(O(s^{1/10}(t^{-2/5}+m^{-2/5}))=o(\delta)\). Hay \(O(\delta^{-1})\) intervalos por bloque, de modo que aun descartando el bloque entero por un solo fallo se conserva al menos la mitad del tiempo.
* El registro espacial se fija por promediación antes del cambio de intensidad. Condicionada en la realización vieja, la ruta testigo determina un subconjunto de la región con volumen al menos \(m/2\). Los retornos a una columna usan intervalos disjuntos de ese mismo reloj adicional. La intensidad adicional \(\alpha\) da al menos \(\alpha m/4\) nuevos cobros con probabilidad condicional al menos \(1/2\). El cociente de las leyes se aplica a la región determinista completa. Las dos pérdidas de coste divididas por \(b_h\alpha m\) son de orden \((\log h)^{-7}\) y \((\log h)^{-38}\). La pérdida de premio \(O(m^{3/5})\) queda absorbida por \(\alpha m\). El recorte a longitud \(J_0\) y la selección de un solo tipo cuestan a lo sumo un factor constante y una potencia de \(h\) en probabilidad.
* Por (1.10), la imposición \(D\le B_h\) da \(Y\le C(\sqrt{L(N+B_h)}+N+B_h)=o(\alpha L)\), también si \(X\ne0\). Mezclar la opción intensificada con fracción \(Ah/(\alpha L)\) eleva el premio en al menos \((d_0-o(1))Ah\) con coste adicional \(o(B_h)\) a \(A\) fijo. Esto da \(S_*/h\to\infty\). En (10.4) se corrige primero \(X\) con fracción \(O(h/L)\) de una opción desplazada. La pérdida \(O(h)\) se supera con \(A\) grande fijo y se conserva el margen de \(0.05B_h\).
* Al realizar la mezcla con hasta cuatro tipos, el número efectivo de bloques hasta el paso \(l\) difiere de \(l\) en a lo sumo cuatro. Incluso dentro de un paso, el desvío es \(O(J_0+m)=o(R_0)\). La reserva final cuesta en premio \(O(R_0)=o(h)\) porque \(S_*=o(L)\), y su conector tiene velocidad interior uniformemente. Los cortes y los lugares de partida de las piezas quedan fijados por el registro. La independencia que se usa es por intervalos temporales disjuntos.

Para excluir dos travesías, prolongar por esperas hasta cortes múltiplos de \(m\) conserva todos los certificados y pierde \(O(m)\) en la comparación de premios. La localización de las cuatro puntas cuesta sólo una potencia de \(L\). Si una pareja de puntas tuviera probabilidad al menos \(e^{-0.90B_h}\), el recorte de longitud \(CL\) costaría a lo sumo un factor dos. Entre los \(\exp(O(N\log L))\) registros habría uno con coste a lo sumo \(0.92B_h\). En los bloques de longitud mayor que \(J_0\), la suma de longitudes sería \(O(B_h/\log h)=o(h)\) por el cono. Sustituirlos por esperas y completar los bloques faltantes con (10.2) contradice (10.4).

El producto de §2.5 se aplica a los sucesos crecientes de existencia de una lista, ya sin el recorte. Para hacer explícito el paso a excursiones arbitrariamente largas, se puede exigir primero que ambas listas estén en una caja finita y aplicar allí §2.5. El suceso de certificación disjunta crece hacia el buscado al agotar las cajas, pues cada pareja de listas usa sólo finitas marcas. El coste \(1.80B_h\) admite la unión sobre las puntas redondeadas y deja \(1.70B_h\). No se ha supuesto que la lista quede en el tubo entre sus primeros y últimos usos.

## 4. Ley ponderada del contacto

En \(J_i\), los extremos finitos del intervalo (11.4) y \(Q_j-P_i\) están en la misma clase módulo uno. Si \(Q_j-P_i\) cae fuera del intervalo se lo lleva al extremo izquierdo o al extremo derecho menos uno, según corresponda. Por \(Q_i-Q_j\le z\) y \(P_j-P_i\le z+h_i-h_j\), la corrección cuesta a lo sumo \(1+z+|h_i-h_j|\). Además,
\[
 h_j-h_i-z\le G-F-(Q_j-P_i)\le z .
\]
Esto prueba (11.5). Por el orden de las ofertas sólo hay una transición entre clases adyacentes por nivel y corte, también cuando F es el grupo derecho. En particular (11.8) es independiente del número de destinos. Con la entrada directa en el corte, el paso a \(D'_i\) cuesta una oscilación adyacente de la entrada, uniformemente acotada.

Para el ensayo multiescala del §11.4, la diferencia \(p_j-p_{j+1}\) es de orden \((j+1)^{-2}\). Aplicado al semiancho entre precios sucesivos, (8.11) domina una cuarta potencia y da \(A\ge d_0(j+1)^{-8}\) en (5.2). El mínimo en \(j\) de \(2^j/(j+1)^8\) es positivo. Por tanto \(s_j A\) alcanza uniformemente el umbral de (5.2) a \(x\) grande. Como la edad mayor en cada comparación es a lo sumo \(2s_j\), el exponente de (11.6) es \(d s_j/(j+1)^{16}\). La lectura de la recta a la primera edad tiene la desviación adecuada por (1.9) en sus dos extremos. Para cubrir un supremo igual a \(x>0\) se puede ensayar la violación estricta a \(x/2\).

La retirada de una ventana de duración \(L\) no requiere independencia entre la excepción \(E\) y la longitud de una lista. Dado el exterior, la cota para su intersección es el mínimo entre \(\epsilon\) y la probabilidad de la clase de longitud, que se acota por la media geométrica. En las edades cortas, \(D^0\le D+Cm\) y la lectura \(\Omega(X^0)\) pertenece al supremo \(\mathfrak M\). Para edades menores que \(\eta\le1\) la integración cuesta \(C\eta w(z)\) usando clases de una unidad.

Si \(u-a\ge L\), el incremento de la referencia \(i\) cuesta a lo sumo \(Cm+B_i(u-L)\). Las otras alturas sólo pueden subir, también en el máximo trasladado. Tras separar \(B_i(u-L)\) por enteros y retirar \(E\) mediante su cota condicional, el perfil de \(u-L\) conserva conjuntamente con el futuro de \(u\) la ley del perfil en \(u\) con inicio en \(a+L\) y ese mismo futuro. Se usa esta igualdad para cada \(u\) por separado y se integra. La nueva fecha inicial \(a+L\) es común a los cortes retenidos. Por submultiplicatividad de \(w\) y \(\log w(t)=o(t)\), el coste adicional de sumar las bandas de envolvente es acotado por una constante que depende de \(\theta\). Esto da (11.9).

A datos fijos \(\mathcal H\) y \(\mathcal A\) son finitos por (11.7), independencia de los conos futuros y acotación de \(\Omega\). Para absorber \(\mathcal H\) en \(\mathcal A\) se usa (11.9) con \(L=\ell+2s_j\). El sitio de una prueba elegido mediante el futuro queda fijo al condicionar. El término \(\log w(Cs_j)\) dividido por \(s_j/(j+1)^{16}\) es \(O((\log n+j)^{-84})\), y el logaritmo del prefactor polinómico es también despreciable uniformemente en \(j\). La tasa exponencial final en \(x\) se puede fijar antes de elegir \(\theta\). Al tomar \(\theta\) menor que esa tasa y separar un umbral grande de \(x\), sale \(\mathcal H\le C\mathcal A\) para cada versión del déficit. Ambas líneas de (11.3) conservan todavía un factor \(\mathcal A\) en esta etapa.

## 5. Activación y cambio de ambiente

Para evitar que las constantes dependan circularmente unas de otras, se pueden fijar en este orden el compacto, \(d_0<d_1<d_2\), \(p\), la brecha \(\Delta\), el radio lineal \(D_0\) del cono, luego \(\gamma,\epsilon\) con \(3\epsilon+2\gamma D_0<\Delta/8\) y \(\delta_0<\gamma/8\). La brecha puede tomarse hasta \((p-\max_K|q|)(d_0-c(p))>0\). Las constantes de los márgenes temporales \(a_1,a_2\) se eligen según las velocidades. Los errores \(C_3,C_4\) de (12.7) y (12.8) no dependen de la prohibición de dos listas, por lo que se puede fijar \(C_*>C_3+C_4+2\) y sólo al final \(h_0\).

En edades menores que \(S_0\), excluir \(B_i(u)>h\) permite contar niveles en un intervalo de largo \(O(h)\) alrededor del valor terminal efectivo \(G-F\). El coste \(O(S_0 h e^{C\sqrt h})\) se absorbe en una potencia de \(\mathcal R\). Esta separación evita aplicar \(w(C S_0)\) sin un pequeño factor de probabilidad.

En las demás edades, cada prefijo de la óptima a \(i\) realiza la altura efectiva. Para (12.4) se compara con el desplazamiento entero más próximo a \(sc(q)\) y se controla la desviación de la entrada respecto de la recta anclada en el destino con \(B_y\) al inicio del tramo. El error conjunto es \((3\epsilon+2\gamma D_0)s\). Para el tramo largo se ensayan todos los destinos posibles del último corte en el radio \(O(h)\) indicado, antes de saber cuál se usa. Para el corto, (12.1) descarta velocidades exteriores y el margen \(d_1-d_0\) permite el conector al vecino en cualquiera de las dos orientaciones.

A secuencia de posiciones prefijada, los excesos \(E_B(y)\) y, por separado, las parejas de pruebas por bloque son independientes entre bloques, aun con columnas repetidas. La cola exponencial para la suma de excesos cuesta \(e^{-d mB}\). La unión sobre secuencias introduce \(\exp(O(m\sqrt h))\). Con ella aún se deduce que a lo sumo \(m/4\) bloques tienen velocidad exterior. La primera prueba falla con probabilidad \(Ce^{-d h^{9/10}}\) por la malla y (1.11). La segunda tiene la misma cota por Markov, pues \(e^{-1.7B_h}+Ce^{-d L}\) se divide por \(e^{-1.4B_h}\) y \(B_h/h^{9/10}\to\infty\). Se puede tomar como probabilidad condicional la integral del indicador prohibido contra una realización Poisson independiente en la región interior. A secuencia fijada, el coste de \(m/4\) fallos absorbe de nuevo la unión sobre secuencias y queda
\[
 \exp\{-d'\mathcal R h^{-1/5}\}
\]
donde el exponente se obtiene de \(m h^{9/10}\asymp\mathcal R h^{-1/5}\). Al aplicar (11.3), aun con la raíz cuadrada de esta probabilidad, \(\log w(C\mathcal R)=O(\mathcal R h^{-50})\) se absorbe. Las pruebas cortas usan ventanas \(O(h)\), mientras que el ensayo largo de envolvente tiene umbral de orden \(\mathcal R\). De ahí el error (12.2).

La malla de la primera prueba da simultáneamente (12.5) para todos los tiempos del intervalo central en el ambiente viejo. Para el piso se espera desde la fecha de malla anterior. Para el techo se usa la continuación a \(y\) a partir de la fecha siguiente y la identidad \(h_y(v+B)=h_x(v)+H_{v,v+B}(x,y)\). Los márgenes espaciales admiten ambas esperas. Por ello la desigualdad sigue disponible al evaluar en los tiempos extremos de uso de marcas nuevas.

Fijado todo el ambiente viejo, la travesía alta depende sólo de relojes nuevos. La probabilidad condicional de éxito se acota por diferencia según (12.6), sin exigir independencia de la prohibición. Los conectores de las franjas temporales extremas siguen disponibles, y se puede cambiar el último tramo para llegar también al vecino. Se obtienen las dos ganancias de (12.7) con el mismo \(S(c',h)\).

Una ruta con premio mayor que el máximo viejo debe usar al menos una marca de la región sustituida. El prefijo anterior al primer uso y el sufijo posterior al último son realizables en el ambiente viejo. Comparando con la altura vieja en el sitio de salida y usando (12.5), el exceso está acotado por (12.8). El fragmento contiene todas las excursiones intermedias. Se lo prolonga hacia atrás un tiempo menor que uno hasta tener extremo inicial abierto. El radio \(h+4\) y la holgura en \(C_*\) admiten ese cambio aun si sólo hay un uso. La prohibición de listas largas da la cota superior de los máximos nuevos necesaria en (12.9).

Si los dos máximos de clase ya fueran altos en \(u-S_0\), se elegiría una continuación óptima al grupo propio desde cada uno. Estas continuaciones mantienen clases opuestas en todo corte hasta \(u\). Una marca común en la regla clásica obligaría a terminar ambas en el mismo sitio inmediatamente después de esa marca. Por tanto los dos fragmentos que mejoran los máximos viejos son disjuntos en marcas. (12.8) daría la pareja prohibida. Así hay un aumento mayor que \(h\) de alguna clase, y permanece al menos una unidad tras recortar por abajo al valor terminal propio menos \(C_7B\).

**Selección del tubo.** Conviene escribir el paso de la selección adaptativa a la cuenta ordinaria. A \(i,u\) fijos sean \(V\) el suceso viejo retenido, \(W=\mathbf1_{J_i}\omega_i\), \(I\) la condición de conteo en la imagen del §12.6, y \(\omega^b\) el ambiente obtenido al reemplazar los relojes para una opción determinista \(b\) de bloque y extremos. Por (12.6),
\[
 e^{-1.2B_h}\mathbb E[W\mathbf1_V]
 \le \sum_b\mathbb E[W\mathbf1_{V,\,b\ {\rm elegido}}\mathbf1_I(\omega^b)]
 \le C(1+\mathcal R)^3\mathbb E[W\mathbf1_I].
\]
La última desigualdad elimina la restricción de selección antes de usar la igualdad en ley para cada opción fija. El peso \(W\) es inalterado porque usa sólo el futuro estricto. Esta justificación evita atribuir la ley ordinaria al resultado de una sustitución adaptativa.

En la imagen quedan \(O(1+B)\) niveles para toda la evolución y a lo sumo una fila por nivel en cada corte. Para cada máximo recortado \(\widetilde M\),
\[
 \int_{a+S_0}^0(\widetilde M(u)-\widetilde M(u-S_0))\,du
 \le S_0\,{\rm Var}_{[a,0]}(\widetilde M)\le S_0 C_7 B ,
\]
cuando la edad admite la ventana. Aquí \({\rm Var}\) designa variación total. El peso adicional es \(e^{C\sqrt B}\Omega(X)\). Con estos factores se obtiene (12.10). A \(h_0\) fijo, el primer término dividido por \(w(z)\) es acotado, porque \(\log\mathcal R+B_h+\sqrt B=o(h/\log^{100} h)\) y \(h=h_0+z\). El coeficiente de \(\mathcal A\) se hace menor que \(1/2\) uniformemente tomando \(h_0\) grande.

Para \(D'_i\), el ganador previo \(k\) depende sólo del pasado hasta \(u-L\) y del futuro estricto de \(u\). Si \(k>i\), una marca en \(k+1\) lleva la altura de \(k\) al sitio trasladado, por monotonía. La probabilidad de fallo condicionada en las dos partes exteriores es \(e^{-L}\). Para \(k\le i\) basta la espera. Las excepciones se pagan con (11.3) aún con el factor pendiente propio de \(D'_i\). En el éxito, el déficit ordinario del perfil anterior con las ofertas posteriores a \(u\) es a lo sumo \(z+CL\). La estimación ya cerrada para \(D_i\) a fecha inicial \(a+L\) y la elección de \(L\) fijo grande cierran la segunda contracción.

## 6. Deducción de las cotas sin pérdida

En la interfaz del capítulo 06 se puede escribir
\[
 R=\max_t \{h_{\iota_k(t)}+\max(P_t,Q_t+rn-z)\}.
\]
Restar \(e\) en la primera oferta y \(Q_j+rn-z\) en la segunda da \(h_k+D'_k\). El cambio respecto de \(R-e\) está acotado por \(|e-(Q_j+rn-z)|\). Junto con (6.4) esto implica
\[
 |z-(Q_j-P_k+rn)|+\mathcal D R+D'_k\le C V_k .
\]
Por lo tanto la integración en \(z\) en la banda \(m\le V_k<m+1\) cuesta, tras normalizar por \(\mathfrak M\), a lo sumo
\[
 C(m+1)^2 e^{C\sqrt{m+1}}w(C'(m+1))e^{-dm}.
\]
Se aplicó la segunda línea de (11.3) con \(\ell=0\) y \(V_k\le C(1+B_k)\). La serie converge. El cociente de pesos de las funciones truncadas del §13.1 es uniforme en \(\theta\le x^{-1/2}\), pues \(\theta\min(|t|,x)\le\sqrt{|t|}\). Así \(\mathfrak M\le M_n\) y se obtienen (13.3) y \(M_{n+1}\le(1+C\theta^2)M_n\). La base \(M_1\) queda uniformemente acotada por (5.1) para \(\theta\) pequeño. Con \(\theta=\epsilon\min(x/n,x^{-1/2})\), se tiene \(n\theta^2\le\epsilon\theta x\), suficiente para la cola indicada.

La integración da \(C(\sqrt{np}+p^2)\). La unión directa hasta \(2p^3\) tiene factor uniformemente acotado en norma \(p\). Por encima de esa escala las longitudes diádicas admiten \(p^2\le\sqrt{lp}\) y se suma \(2^{j/p-j/2}\) para \(p\ge4\). Para órdenes menores basta el cuarto. Para el equilibrio se usa (3.3) en los gradientes finitos de cada intervalo. La integrabilidad uniforme se obtiene también por (13.1) a orden dos.

Para eliminar la pérdida en el piso, primero se integra el precio de (7.4) con la marca presente. El intervalo admisible tiene largo a lo sumo \(1/8\). La tabla del §2 permite luego suprimir el precio en las condiciones retenidas del ambiente sin el punto. En tiempo físico \(-u\), la prueba \(N_\rho^+>l\) usa sólo \((-u-\rho,-u)\), con cadenas leídas en el orden inverso. Para \(T-u\ge\rho\) y \(\rho\le1\) queda dentro de la última unidad o de la edad disponible. A sitio y tiempo fijos su probabilidad condicionada en el exterior indicado en (11.3) es \(O(e^{-cl})\) por el cono y el recuento de Poisson. La condición \(D_i=0\) se conserva en la medida integrada, sin condicionarla a la fuerza al estimar esa probabilidad.

Con \(\Omega=1\) y sumando las dos orientaciones, la masa que se pierde en (7.6) está acotada por
\[
 C\rho+C'e^{-d'l}.
\]
El primer término proviene del borde de edad menor que \(\rho\) de §11.5. El segundo usa (11.3) con \(L=1\). Esta cuenta es independiente de la longitud del intervalo de precios, la separación, el número de destinos y los premios. Dados \(\zeta\) y el compacto, se eligen \(\rho\) y después \(l\) para que la pérdida sea a lo sumo \(\zeta/2\). Esto da (13.4) para \(\lambda\le\delta_0\).

Para la recta, \(\alpha_{-j}=-rj\) y \(q=-r\). Desplazar el grupo izquierdo suma exactamente \(q\) a su oferta inicial. La comparación de las partes positivas con \(\lambda=0\) implica que \(M_j=\mathbb E|X_j|\) del capítulo 07 es no decreciente, con el paso inicial por Jensen. La coincidencia de ancestros de (5.6) y la restricción \(|X_j|\le4M_n\) retienen masa \(\zeta=1/16\) en un intervalo común a \(j<n\) para \(n\le c_0T^{1/3}\). Por reflexión basta \(q\le0\), donde \(m=2\). La suma telescópica da \(c(n-1)\tau^2\le 2(4M_n+1)M_n\). El silencio de los vecinos de cero durante la última unidad y la comparación de uno con dos anillos en cero dan \(M_n\ge e^{-3}/2\) para todo \(n\ge1\). De ahí el piso \(c'\tau\sqrt n\). La versión preliminar de (7.9) usa el recuento crudo \(CT^2e^{-cl}\) en una caja de radio \(O(T)\), con \(l\) de orden \(\log(2+T)\). Al sustituirlo por la cuenta de contactos anterior se toma \(\tau\) fijo. Para cada \(n\) fijo se deja crecer \(T\). Las dos partes del incremento centrado en equilibrio tienen la misma media y esto da (13.2).

## 7. Controles de refutación finita

Ejecuté enumeraciones deterministas en memoria. Sirven para detectar errores de signos, empates y orientación. Ninguna de las tasas asintóticas anteriores se deduce de ellas.

* En (6.3) usé cuatro filas \(k-1,k,j,j+1\), con cada oferta en \(\{-\infty,0,2\}\), imponiendo orden de las ofertas, clase A en \(k\), A o vacío a su izquierda y B o vacío a la derecha. El resto de las filas estaba vacío. Las cinco alturas desde \(k-1\) hasta \(k+3\) varían en \(\{-2,0,2\}\), con cero fuera. En 280 parejas de perfiles por 243 configuraciones de alturas, la suma directa de (6.2) coincidió con (6.3). Hubo 5.528 respuestas positivas entre 68.040 casos, con los cuatro tipos de pago verificados. Se incluyeron 28.674 empates \(e=f\), 12.150 huecos con B más lejos y 2.430 casos sin B.
* Para \(K\) recorrí todas las palabras de ocho emisores de \(\{-2,-1,0,1,2\}\). Las dos entradas fueron \(A=\{-1\}, B=\{0\}\) con premios cero y \(A=\{-2,-1\}, B=\{1,2\}\) con premios respectivos \((3/2,1/2),(-1/4,-5/4)\). El terminal fue \(qy-|y|/4\) para \(q\in\{-3/2,0,3/2\}\). Tomé \(z=\Delta-3/16\). En los 2.343.750 casos calculé prefijos por adjuntos y sufijos invirtiendo el orden con la regla clásica. Hubo 826.654 encuentros, 380.896 con emisor derecho y 445.758 con emisor izquierdo. En 282.965 no quedaron derechos tras el encuentro. Comprobé la unicidad de la posición de encuentro, las clases anteriores, el índice libre posterior, la ganancia al insertar las marcas auxiliares y el déficit cero al eliminar la marca.
* En el mismo ensayo, para las \(b\) marcas posteriores al encuentro fijé tiempos relativos \((r/(b+1))^4\), \(1\le r\le b\), en la ventana unidad. Comprimí la familia alcanzable con \(\tau=1/9\). En 286.222 casos se reordenaron marcas y en todos se conservó el perfil de continuación en el corte. Como comprobación separada del acoplamiento cuando gana B usé las palabras de longitud seis y \(z=\Delta+3/16\), con 93.750 casos.

## 8. Precisiones sugeridas para el artículo

1. Escribir \(S(c,h)\) en el lema 18 y declarar uniformes los dos límites y el umbral de validez para \(C_*\) fijo. La cuenta final en la imagen elimina toda referencia a ese valor.
2. Añadir la frase de agotamiento por cajas al invocar el producto de §2.5 en la segunda línea de (10.1).
3. Mostrar la desigualdad de sustitución del §5 de este informe y la tabla de orientaciones del §2. Identifican qué ley se usa tras cada modificación de los relojes y dónde se elimina el precio.

Estas precisiones explicitan pasos ya sustentados por las hipótesis. No requiero una nueva estimación para el encargo revisado.

## Versiones examinadas

Huellas SHA-256 relativas a bd/. La lectura de los capítulos 02, 03 y 04 se concentró en las dependencias citadas. El encargo principal corresponde a los capítulos 06, 07 y 10–13.

~~~text
b51f213a0d4aba567c82d205e4660f73874543ce6b99c8d0c28b46928496dadf  prueba_kpz/capitulos/01_relojes.md
d18150afa82ce5e5e267025cbde5961421d870192a588ee75b46947fa9454e03  prueba_kpz/capitulos/02_diferenciabilidad.md
3c3828d219f3dca67917fa85c40085f2b38fd2e8b1dab13f510209365d7dbcda  prueba_kpz/capitulos/03_equilibrio.md
43c14c41c12cbfe11afab7948d1fb4c3c74a2412d9821b381ed81113754bd244  prueba_kpz/capitulos/04_franjas.md
1c6f73777765d68df93f2ecb553651937a026b443494eba83295d0259b4df998  prueba_kpz/capitulos/05_gradientes.md
cbe9dd3ccd2acb0bbdd1c90dfa602a4c6718bfa678fdcbe58733b43231f9cfea  prueba_kpz/capitulos/06_separacion.md
7b4ef24f4535b60775269d9f1cfe26323caaf47c44df387943eb8436e54339bd  prueba_kpz/capitulos/07_parejas.md
f23d729d1219a0b02fcc25c22432767e5075bd3888d918501a9a0088b6628808  prueba_kpz/capitulos/08_origenes.md
bade3ad9616826afbade28397c7e5a208d54628eb295008214a952b9706d6975  prueba_kpz/capitulos/09_facetas.md
16df7164094a3678e67a41b7c6e39c0a9310d820ff25a7e1a96903ac524254d6  prueba_kpz/capitulos/10_travesias.md
910a99652e3d15d8c0fb8484204f5d7fcdbc865596f6d399550fad355b2c3856  prueba_kpz/capitulos/11_contactos.md
86e6204ce8c182e8f3e6b8c6f4e5e85bccabadaed76bdc00c3736eb3c37a8ccd  prueba_kpz/capitulos/12_activacion.md
5f89e2ed29502e9772365cda3b03e94a87d3624ffe031107a75038703f4f0b6f  prueba_kpz/capitulos/13_raiz.md
~~~
