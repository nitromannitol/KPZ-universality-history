# Revisión adversarial de la respuesta espacial y las potencias de escala

**Corte examinado** · `historial/articulo_20261215_1355/`, 15 de diciembre de 2026, Santiago.  
**PDF identificado por SHA-256** · `6b2c2fffd0801e3a16c63209ed65314251b02d84ac52d38772a60b4bd76b3801`

**Dictamen.** No encontré una implicación falsa ni una hipótesis matemática faltante en la cadena (32.1)–(40.2). Mi conclusión abarca la respuesta a la traslación, la compresibilidad, la ley browniana espacial, la comparación cuantitativa de máximos, la curvatura y el orden de las fluctuaciones de altura y posición. Verifiqué sus insumos en las secciones anteriores y la compatibilidad de las unidades con la aplicación de §41. La identificación de la ley del campo en la parte VI queda fuera de este dictamen. Trabajé con el texto matemático del corte indicado, sin consultar informes, mapas de evaluación ni registros anteriores.

Fijé un compacto de precios interiores con margen para ampliarlo. La uniformidad siguiente es para parámetros deterministas en esos rangos. Las pruebas en un precio usan la ley de equilibrio de gradientes de media \(r\), con \(\eta_i=h_{i-1}-h_i\). El perfil corregido es \(h_i-h_0+ri\). La comparación de equilibrios de §38 se hace para cada precio marginalmente con una referencia browniana común. En §36 se acoplan dos equilibrios en orden para la continuidad de \(\chi\). Ningún paso exige un evento de éxito común a un continuo de precios.

## 1. Corte remoto y corrección con precio distinto de cero

En §32 revisé primero si (32.1) presupone la escala \(T^{2/3}\). Para el perfil \(H_i+\delta i\) cambia el precio a \(r-\delta\), y sus incrementos corregidos son exactamente los anteriores. La demostración de (21.5) usa aquí el crecimiento inicial (21.6), la comparación con una semilla, (21.7), el conteo de ramas y la invariancia por traslación. Siguen valiendo para el perfil perturbado. En particular \(R_T(r-\delta)\ge dT^{1/2}\) por (14.11). Basta esta cota para la probabilidad \(CT^{-1/2}\) de cambio de origen extremo entre vecinos.

La estimación simultánea de las fases de escalera requiere una economía de un factor \(L\). Sobre una racha de origen común para la inclinación lineal, el error de una escalera es el máximo de dos funciones de monotonicidades opuestas, por Monge. Su rango tiene longitud a lo sumo \(a\). En \(M\) aristas esto da variación esperada \(2a+CMa/L^2\) por fase. Sumar las \(L\) fases, dividir por \(M\) y pasar a \(M\to\infty\) cuesta \(Ca/L\). La comparación de la inclinación lineal con la base se paga una sola vez. Que los gradientes estacionarios de §3 tomen valores enteros permite pasar del primer momento al evento de igualdad. La escalera de signo adecuado fuerza entonces la igualdad del incremento del núcleo hasta para orígenes con déficit \(z\). La otra estimación, (32.2), usa una sola racha y el control espacial (13.1) de las dos marginales. El equilibrio auxiliar comparte el último bloque de relojes.

El término más sensible de (32.7) es \(\mathbb E[D\,1_{\{X>z\}}]\), donde \(D\) usa la traslación del perfil en el corte antiguo. Dado el bloque de relojes y la entrada auxiliar \(\widehat H\), \(\mathbb E[D\mid \text{bloque},\widehat H]=-r\) por invariancia de gradientes tras reanclar. El contraste \(\widehat X\) es medible con esos datos. Restar \(1_{\{\widehat X>z\}}\) a precio fijo en la expresión con \(D+r\) deja, al integrar el valor absoluto, la cota \(\mathbb E[(V+|r|)|X-\widehat X|]\). Esto evita exigir independencia entre \(D\) y \(X\). La diferencia de contrastes se controla por la suma de las discrepancias de gradientes sobre un intervalo de longitud \(O(n^2)\), independientemente de las recompensas. El error de la banda restante es \(O(n(1+\log T)^{5/2}T^{-1/8})\), absorbible en (32.5).

Al cambiar a \(t=z+r\) queda el triángulo

\[
(X-z-r)^+-(X-z)^++r1_{\{X>z\}}.
\]

Para ambos signos su área es \(r^2/2\) y en su soporte \(|t-X|\le |r|\). Se resta del peso de respuesta. De ahí el signo de \(-r^2\) en (36.2). La identidad también cubre \(r=0\).

## 2. Cambio de ley y selección del lugar de separación

Examiné si el paso de (33.6) a (35.1) utiliza un remuestreo con una ley sesgada o un costo dependiente del número de sitios.

* En §33 la identidad de ley del perfil auxiliar se aplica a \(k,u,z\) fijos antes de introducir la prueba que depende de \(X\). El ganador ordinario \(i_*\) del déficit está determinado antes de la evolución auxiliar. Si \(i_*>k\), una marca en \(i_*+1\) basta para transmitir la altura al índice desplazado. La probabilidad \(e^{-L}\) se usa dentro de la tercera cota de (33.1) con el déficit retenido. El factor \(w(CL)\) es subexponencial. Esto permite descartar ganadores lejanos que la lista desplazada no habría visto, sin sumar un error sobre los posibles ganadores.
* La lectura de \(\mathcal H^\sharp\) requiere todas las filas y sólo un rango finito de desplazamientos. Al poner \(a=z-X\), las dos columnas de valores relativos tienen la misma referencia después de descontar \(a\) de la segunda. Las comparaciones centrales sobreviven a la truncación por (33.7). Un término en el piso aporta a lo sumo \(-10L_0+R_0+C_4L+1\), mientras que por espera queda una fila central de valor al menos \(-C_5L\), incluso si se omite la otra. Aquí \(L_0=\log^3 n\), \(R_0=\lceil\log^2 n\rceil\). El cálculo de \(\Pi\) usa el menor sitio óptimo posterior y después el menor predecesor óptimo, compatible con el orden de los caminos. Los empates del parámetro integrado tienen medida cero.
* La posibilidad de convertir la densidad adicional en una separación (§34) depende del sentido de la desigualdad en (34.7). Con \(D_*=h'_k-h'_j\) el primer grupo puede empatar y el segundo prefiere estrictamente \(j\). Si \(D_*<0\), las dos permanencias en \(j\) antes de copiar de vuelta a \(k\) hacen estricta la segunda copia. Las columnas silenciosas impiden una mejora exterior. La separación resultante tiene la misma arista inferior y difiere en tiempo a lo sumo \(L\). Al integrar en el espacio-tiempo, en una misma muestra sólo esa arista y una longitud de tiempos de hasta \(L\) contribuyen. Para cada par fijo el remuestreo incondicionado conserva la ley ordinaria. Así se justifica (34.8) sin un factor de volumen.
* Para (34.9) hace falta el enunciado simultáneo de (29.6) sobre puntos próximos a la separación. En §28 las restricciones de evitar franjas posteriores permiten integrar en orden inverso. La recuperación de la lista en la muestra modificada usa una última reunión en (28.6) y una grilla absoluta. La cantidad de propuestas \(\prod_j C_2 2^{l_j}\) es independiente del centro original. La selección de los pesos precede al recuento numérico. La pérdida por los retrasos descartados se paga con (28.7). Verifiqué que el rango \(1/4\le j/\log_2 n\le1/3\) y el umbral de edad \(n^{2/3}\) están permitidos para \(\beta=4/5\) y \(2\Theta<1\).

El cociente truncado de §34 admite estados con \(p_D=0<m_D\). Proyectar hacia atrás desde el primer estado admisible posterior a \(b_0\) acota el exceso de masa por la falta de parada más la masa de pares malos. El truncamiento interviene una sola vez en (34.10). En especial el costo \(e^{-cL}\) de pares malos queda fuera del factor creciente \(A_n\).

## 3. Acoplamiento a través de las regiones anidadas

La prueba exige que el acuerdo de los valores relativos siga siendo válido cuando la separación original ya no pertenece al último descendiente. La segunda conclusión del teorema de §30 se aplica al primer descendiente \(D_\ell\) que contenía la separación original. Una modificación de \(D_h\subset D_\ell\) con las coronas ya reveladas fijas es una modificación permitida de \(D_\ell\). Su validez se verifica componiendo los dos tests de (35.2) sobre todas las piezas. Las pérdidas de altura se suman como \(\sum_{s\ge\ell}O(2^{-s\theta/2})\), las de diámetro como \(\sum_{s\ge\ell}O(2^{-s\theta})\). Para \(\ell\) grande las conexiones concatenadas desde radio \(1/2\) permanecen en radio uno. El descuento lineal de cada pieza domina el requerido en (30.2). La traslación respeta la grilla espacial entera a todos los índices por la elección de \(\bar c\). Las bandas en los dos extremos de la parte compartida y el canje de §31 se aplican a todos los saltos prescritos, incluidos los sitios lejanos por la cota de confinamiento.

El argumento de (35.3) permite borrar la marca elegida. Para la conexión se empalma en la misma columna inmediatamente después y antes de la marca borrada. El margen de radio \(3/2\) y las tolerancias divididas por diez admiten ese empalme. El refuerzo se estima en el padre porque todos esos tests leen solamente relojes interiores a su región. El número de piezas a nivel \(s\) queda cubierto por \(C2^{(1+2\Theta)(s+1)}\). Sólo el último test para \(m_C\) paga la cota gruesa \(n^3\).

La información auxiliar del comienzo del intento puede estar correlacionada con el interior que se va a reemplazar. La construcción retiene la proyección, y completa cada subtransición con los residuos hasta tener como marginal la verdadera transición \(p_D/p_C\), dada la historia conjunta generada hasta ese paso. Esta es una regla de construcción de un acoplamiento. La distribución de las coronas aún pendientes se vuelve a generar por dicha regla. La dominación de una trayectoria activa a profundidad \(h\) se obtiene por inducción multiplicando los cocientes verdaderos en la marginal. Para un evento \(F\) de falla y un padre fijo esto da

\[
\sum_D\int_{\{p_D>0\}}\frac{p_D(F)}{p_D}\frac{p_D}{p_C}\,d\mu_{C,D}
=\frac{p_C(F)}{p_C}.
\]

Con \(m_D(F)\) en el numerador se obtiene \(\le m_C(F)/p_C\), suficiente incluso para estados sin masa de separación. La dominación evita reemplazar una cota media de falla por una cota uniforme sobre todos los descendientes. Además, dado el par de estados iniciales, la esperanza marginal de cualquier prueba final conserva su valor por la propiedad de torre hasta \(b_0\), aunque las duraciones de los pasos sean adaptadas. Esto es lo que necesita Jensen al final de §35.

El orden de constantes cierra. La probabilidad \(p_*\) de (31.6) es anterior a \(\ell\). Se fija \(\ell\) con la cola de (35.5) para \(A=2\), obteniendo un costo exponencial de la duración fallida. La frecuencia y la duración dan una potencia \(\kappa_P\) independiente de \(L\). Se toma después \(L=\epsilon\log n\) con \(C_{10}\epsilon<\min(\kappa_F,\kappa_P)/4\). En (35.7) el segundo costo queda acotado por \(C_A J n^{3+C_{10}\epsilon-A/104}\) pues \(J\ge(\log_2 n)/13\). Allí se puede aumentar \(A\) sin redefinir el acoplamiento.

## 4. Del exterior a la compresibilidad

Las dos afirmaciones de (35.1) cumplen funciones distintas. La primera identifica una masa común para la ley al precio \(r\). En el parámetro común \(n=m\), las distancias \(m,2m\) y la menor potencia de dos mayor o igual que \(m\) están entre \(n^{4/5}\) y \(n^2\). Las diferencias son \(O(m^{-\kappa})\) tras incorporar el error de (34.1). La suma geométrica sobre las potencias de dos, seguida de comparación con \(\lceil n\rceil\), da (36.1). La segunda afirmación es la que permite una prueba exterior distinta en cada celda.

Para \(\Phi=\phi(X/\sqrt n)\) con ambas normas de \(\phi\) a lo sumo uno, borrar todos los relojes de la franja temporal de la celda inicial y prolongar por espera produce \(\Phi_C\) medible desde el exterior. En el experimento ordinario se pueden probar a la vez todas las franjas candidatas. La edad máxima de los conos y el rango de posiciones son polinómicos en \(n\). En una caja polinómica suficientemente grande la ganancia de un sitio durante una franja es a lo sumo \(CS\), con \(S\asymp n^{1/3}\), por la longitud de listas y la envolvente en el borde inferior. La probabilidad de excepción vence toda potencia prefijada, incluso tras pagar el volumen y \(2+CL^2\). En el éxito la perturbación de cada máximo es a lo sumo \(CS\), cualquiera sea su recompensa, por usar las mismas listas posteriores. Así, en cada una de las dos medidas,

\[
\int |\Phi-\Phi_C|\,d\mathsf P+\int |\Phi-\Phi_C|\,d\mathsf M
\le C S/\sqrt n+O(n^{-4}).
\]

El primer término usa las **masas totales acotadas** de (34.1). Éste es un lugar donde multiplicar \(S/\sqrt n\) por el volumen habría arruinado la conclusión. Para volver de \(\mathsf P\) a la ley ordinaria se inserta la marca. En cada uno de los dos sitios posibles, la ganancia es a lo sumo \(C\log n\) salvo una probabilidad arbitrariamente pequeña en potencias de \(n\) por la envolvente en el corte fijo. En el éxito se integra contra la masa de separación, de valor a lo sumo uno. Mecke cuenta una única separación en la imagen, salvo la pérdida \(O(n^{-4})\) de la restricción de volumen. De ahí el costo \(O(n^{-1/3})\) de ese paso. El error dominante de la franja es \(O(n^{-1/6})\).

Para los dos sitios a distancia \(m\), el test constante da (36.5) porque \(X,Y\) tienen igual media. Al sumar la identidad de incrementos de varianza se obtiene la aproximación de \(\operatorname{Var} S_m^r/m\), aunque sólo se controle la suma simétrica de covarianzas. (13.1) y (13.2) acotan el límite entre dos constantes estrictamente positivas. Si \(\delta=|r-r'|\) y \(m=\lfloor1/\delta\rfloor\), el acoplamiento ordenado da una diferencia de sumas centradas normalizadas con norma primera a lo sumo \(2\delta\sqrt m\). La norma cuarta está acotada. Interpolar con peso \(1/3\) en la primera norma da norma segunda \(O(\delta^{1/6})\). Esto alcanza para toda la estimación con el mismo \(0<d_0<1/6\) reducido cuando sea necesario.

## 5. Prueba de máximos y proceso browniano

En (37.3) el desplazamiento \(d_j=r(m-j)\) satisface \(d_{j+1}=d_j-r\), así que la integral usa precisamente el \(Y_j\) de (32.3). La prueba \(\rho_s(d_j-\sqrt n\,x)\) tiene norma de supremo \(O(s^{-1/2})\) y constante de Lipschitz \(O(\sqrt n/s)\) uniformes en \(d_j\). El término principal es \(\chi C'_j(s)\). La segunda derivada cuesta \(O(s^{-3/2})\). Con \(s_j=1+(m-1-j)\chi\) se suman respectivamente \(O(\sqrt m)\), \(O(\sqrt n\log(2+m))\) y \(O(1)\), ya que \(\chi\) tiene mínimo positivo. Las varianzas uno en los extremos se eliminan por Lipschitz. Para recompensas reales sólo hace falta redondear una vez por comparación completa de una brecha.

El traslado del grupo derecho conserva el centrado exactamente gracias a \(-rm\). Las normales que ya se incorporaron son independientes del perfil de equilibrio. Condicionar en ellas preserva la hipótesis de (37.4). Al terminar, la ley de los incrementos entre los representantes es la browniana incluso si la ventana atraviesa cero. Sumar el valor aleatorio de media cero del primer sitio deja invariante la esperanza del máximo aun si está correlacionado con los incrementos.

Con \(\tau=d_0/3<1/18\), \(b=\lceil n^{1-\tau}\rceil\), \(l=\lceil n^{4/5}\rceil\), \(k\le C n^{2\tau}\), obtuve los siguientes costos en unidades de \(\sqrt n\).

| Operación | Costo |
|---|---|
| Conservar un representante por intervalo | \(C k^{1/8}\sqrt{b/n}=O(n^{-\tau/4})\) |
| Comparar las \(k-1\) brechas | \(O(n^{2\tau-1/2}+n^{-\tau/2}+n^{-\tau}\log n)\) |
| Eliminar el perfil residual y completar las varianzas | \(O(n^{\tau-1/10})\) |

En la última línea basta \(5\tau/4<1/10\). Todos los gastos entran en (37.1). La estimación es para expectativas de máximos con recompensas arbitrarias deterministas o independientes y lecturas integrables.

Para recuperar la ley, la oferta en cero es determinista por el anclaje. Los cocientes a izquierda y derecha de \(\mathbb E\max(x,M)\) en cero encierran \(\mathbb P(M\le0)\) aun con átomos. El error es \(O((1+m^{3/2})n^{-\tau/8})\) usando \(\min_j|t_j|\ge c/m\). Con \(m\sim a_0\log n/\log(2+\log n)\), la enumeración de cajas y la inclusión-exclusión multiplican por \(n^{2a_0+o(1)}\). Basta \(0<a_0<\tau/32\). El control de las oscilaciones interiores requiere (13.1) con \(p=\max(2,\log m)\), y allí la constante es efectivamente uniforme en \(p\). Queda (37.2) con tasa logarítmica. El paso hacia la curvatura usa la tasa **de potencia de (37.1)**.

## 6. Curvatura sin suponer la escala buscada

En §38 fijé \(B=H^{-1}\), \(n=B^2\), \(u=U(q,H)\), \(T=n/u\), \(m\) próximo a \(Tc(q)\) y \(p=q+Hz\). Entonces \(T/B=1/(Hu)\). El máximo de (38.3) multiplicado por \(B\) vale \(h_m(T)-h_0(0)+qm-Tv(q)\). Su esperanza normalizada es \(Q_H(z)-z(m-Tc(q))/n\), verificando el signo del redondeo para ambos signos de \(z\).

Las líneas a \(q,q\pm4H\) controlan las ofertas del bloque por \(A_i\le V-4|y_i|\) y dan un testigo cuyo valor y posición tienen momentos uniformes. Aquí bastan (14.4), (14.8) y (14.9). La penalización lineal cubre tanto la deriva completa como la recortada. Para la truncación a radio \(L=n^\tau/2\) es importante la oferta de seguridad \(-L\) en cero. Así se puede condicionar en el bloque aunque ningún sitio de la ventana alcance el destino. El costo de cambiar la amplitud browniana es \(O(\sqrt L H^{d_0})=O(n^{-\tau})\), absorbible en \(O(n^{-\tau/4})=O(H^\eta)\) con \(\eta=\tau/2\). La comparación vale marginalmente para cada \(p\) con un mismo \(f_H\).

Para la regularización probé dos posibles fallos.

1. El costo de la \(j\)-ésima derivada del cambio gaussiano de media en radio \(R\) es \(O(R^{j/2})\). Al restar los radios \(L,2L\) se usa el mismo \(R=2L\). La diferencia de máximos en segunda norma cuesta \(O_b(L^{-b})\) para todo \(b\), gracias a la localización anterior. Elegir \(b>j/2\) da sumabilidad diádica y uniformidad de las cuatro derivadas necesarias.
2. Una diferencia segunda positiva a paso uno por sí sola permitiría una segunda derivada nula en cero. El recorte sólo de la deriva evita esa inferencia. La proyección normal tiene varianza \(\rho^2=\chi(q)/(2L)\). Para \(L\) fijo el cociente de densidades en §38 está acotado por \((\sqrt{2\pi}\rho)^{-1}\exp(z^2/\rho^2)\). La masa de la segunda derivada de la función convexa antes de convolucionar es a lo sumo \(2L\). Cauchy–Schwarz y la diferencia segunda de (14.4) dan \(F_L''(0)\ge c_*(L)>0\) uniforme en \(q,H\). Como \(d_L(y)\) y \(y-d_L(y)\) son crecientes en sentido débil, asignar el menor sitio ganador al término \(D(z,z)\) para \(z\ge0\), y el mayor para \(z<0\), demuestra la desigualdad de §38. Tras sumar ambos signos, la convexidad en la segunda variable da \(f_H''(0)\ge F_L''(0)\). Esto transfiere la positividad sin restarle un error de truncamiento de derivadas.

Para \(h\) pequeño, \(H=h/\lambda\), \(\lambda=h^{\eta/(4+\eta)}\), la aproximación en valores cuesta \(O(\lambda^4)\). Al tomar secantes de paso \(\lambda^2\) se obtiene error \(O(\lambda^2)\) en la primera derivada. El denominador que normaliza \(Q_h'\) es \(2\lambda f_H''(0)+O(\lambda^2)\). La inversión en intervalos compactos de la variable dual da (38.8). Para recuperar la magnitud, a todo \(1/2\le l\le1\) se aplica

\[
\frac{H}{U(q,H)}A_{lh}(q)=f_H''(0)+O(\lambda^2).
\]

El mismo factor está a la izquierda para \(l=1\). Se cancela en el cociente, cuyo logaritmo es \(O(h^\alpha)\), \(\alpha=2\eta/(4+\eta)>0\). La suma sobre mitades y un último cociente entre \(1/2\) y uno converge uniformemente. La positividad y continuidad a un radio fijo provienen de la estricta convexidad ya disponible. La primitiva \(P_h\) tiene derivada \(A_h\) y converge a \(c\), lo que prueba \(c'=a\) clásico. Recién entonces \(\|A_h'\|_\infty=O(1/h)\) da el exponente \(\beta=\alpha/(1+\alpha)=2d_0/(24+3d_0)\). No vi circularidad en este argumento.

## 7. Potencias, leyes de muestreo y caminos

La ecuación (14.6) implica \(B_T^3/T=U(r,h_T)/h_T=2a(r)+O(h_T^\beta)\). Al estar \(a\) uniformemente entre constantes positivas se obtiene primero \(B_T\asymp T^{1/3}\) y después el error relativo \(O(T^{-\beta/3})\) de (39.2). El radio es \(R_T=B_T^2\). La altura centrada tiene orden \(T^{1/3}\) en los tres experimentos de (39.3) por §17, con varianza de orden \(T^{2/3}\). La semilla se muestrea bajo la ley ordinaria y se usa \(H^+\) para momentos. El núcleo crudo conserva \(-\infty\) en inaccesibilidad y sólo recibe la afirmación débil correspondiente. En equilibrio se ancla en el sitio más cercano a \(y-cT\) y el valor esperado de la varianza condicional conserva la cota inferior. El origen libre en (39.5) usa una elección extrema consistente. La cota inferior para \(\mathbb P(A_n>T)\) en (39.6) implica esperanza infinita de la edad de separación a distancia fija.

Las dos normalizaciones \(\ell^2=2a\sigma\) y \(\ell\chi=2\sigma^2\) dan precisamente \(\sigma^3=a\chi^2/2\), \(\ell^3=2a^2\chi\). En §41, al poner \(p-r=-2uD_T/L_T^*\), el término determinista de la entrada es \(2ux\), su varianza límite por unidad es dos y la corrección de la esperanza a destino central vale \(2a\sigma u^2/\ell^2=u^2\). La sustitución se justifica para precios que varían con \(T\), por la continuidad de \(\chi,a\) y las constantes uniformes ya verificadas.

En §40 traté de hacer fallar la cota inferior para una selección de camino dependiente de todos los relojes. El evento de tubo fuerza a **todas** las alternativas de déficit acotado en unidades de \(B_T\). La condición de las conexiones de (i) se restringe a sus propios relojes antes de pedir éxito en las franjas modificadas. La estimación en el bloque completo sólo aporta su probabilidad. En (ii) el desplazamiento relativo de las conexiones es \(O_A(k^{2\Theta-1})\), y su escala de altura relativa es \(O(k^{-\theta})\). Esto permite tomar \(k\) grande, luego \(H\) grande para excluir la omisión de alguna franja, finalmente \(\sigma\) pequeño y \(T\) grande. Una vez que se visitan todas las franjas, hay para cada conexión una alternativa de valor al menos \(-1\). La conexión utilizada en un camino con déficit a lo sumo \(d\) debe dar entonces al menos \(-1-d\), incluida la contribución inicial en la primera conexión libre. La cota de diámetro \(C(1+d)k^{-\theta}\) resulta con \(C\) independiente de \(k,H,\sigma\). En la primera conexión libre se usa la posibilidad de partir de \(i_0\), cuya contribución inicial es cero.

En cualquier fracción \(s\in[\rho,1-\rho]\) se pueden imponer dos rutas que pasan por \(-1\) y \(1\) con constantes de Lipschitz uniformes. Dos muestras independientes dan una separación de al menos \(3R_T/2\) en ese corte con probabilidad acotada inferiormente. Por la identidad de varianza con dos copias se obtiene el orden \(T^{4/3}\) para cualquier elección medible. La cota superior usa el descuento de (18.1), el crecimiento inicial sublineal y la comparación con la semilla. El evento de inaccesibilidad se paga por separado, con la convención explícita del tramo recto redondeado para la semilla. El soporte total a déficit acotado y la identificación de geodésicas sólo para déficit normalizado que tiende a cero son afirmaciones compatibles.

## Observaciones para la lectura

No propongo cambios de hipótesis o conclusiones. Dos aclaraciones breves facilitarían reproducir el cálculo. En §36, líneas 66–80, se puede escribir explícitamente que en el evento regular el factor del error es \(\mathsf P(1)+\mathsf M(1)=O(1)\). En §37, líneas 157–165, se puede indicar \(a_0<\tau/32\) para ver de inmediato la absorción de las cajas de la malla. Ambas cotas se deducen de las estimaciones ya presentes.
