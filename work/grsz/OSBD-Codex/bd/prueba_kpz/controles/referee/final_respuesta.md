# Dictamen independiente sobre la respuesta espacial y la curvatura

**Versión examinada** — Artículo del 15 de diciembre de 2026, 14:38 de Santiago. Las líneas citadas corresponden a los archivos LaTeX de cada sección de esa versión.

## Conclusión

No encontré una implicación sustantiva sin demostrar que invalide los teoremas A y B en el tramo examinado. Reconstruí §38 a partir de §37 y controlé las entradas de §37 recursivamente hasta la construcción de Poisson. Mi dictamen se refiere a esta cadena. No incluye la identificación del paisaje ni las conclusiones que requieren las secciones posteriores.

Importa precisar **qué tiene tasa de potencia**. En §36 la tienen la respuesta integrada para pruebas Lipschitz acotadas, el incremento de varianza y la varianza por unidad de longitud. En §37 la tienen las esperanzas de máximos con pagos arbitrarios y las probabilidades de ortantes a dimensión fija, con constantes que crecen con la dimensión. Para el acoplamiento en norma uniforme sobre un intervalo fijo el manuscrito prueba
\[
 C_D\frac{\log(2+\log n)}{\sqrt{\log n}}.
\]
La tasa para máximos basta para §38. El teorema B de la introducción no promete potencia para el error de acoplamiento uniforme. Cualquier resumen que la prometiera debería corregirse.

Los resultados son uniformes para precios en un compacto fijo contenido en \((-r_*,r_*)\), con margen para las ampliaciones sucesivas. Las constantes y los exponentes pueden depender de ese compacto. La conclusión direccional corresponde a secuencias deterministas en compactos interiores, incluida la vertical. No obtuve de esta prueba una aproximación simultánea sobre un continuo de precios de una misma realización ni un exponente uniforme hasta los frentes.

## 1. Partir de la curvatura y retirar toda hipótesis de regularidad adicional

**§38, líneas 24–96.** Recalculé los signos desde el perfil de precio \(p=q+Hz\), de pendiente física \(-p\). En \(B=H^{-1}\), \(n=B^2\), \(u=c(q+H)-c(q-H)\), \(T=n/u\), la esperanza del máximo con entrada \(Z_p(i)/B-zi/n\) es
\[
 \frac{T[v(p)-v(q)]-(p-q)m}{B}
 =Q_H(z)+z(Tc(q)-m)/n .
\]
Aquí \(Z_p(i)=h_i(0)-h_0(0)+pi\). Se usa la identidad de flujo a un solo precio por vez. Para aplicar §37, se puede condicionar en la lámina futura porque cada perfil inicial está en equilibrio e independiente de ella. No hace falta acoplar los perfiles de los distintos precios.

Intenté romper la comparación tomando un sitio muy remoto con pago enorme o una familia sin ningún sitio viable cerca del origen. Las tres lecturas afines a \(q,q\pm4H\) dan \(A_i\le V-4|i|/n\) y un ganador de \(A\) de valor \(D_0\) y radio acotado por \((V-D_0)/4\). Tanto \(V\) como \(D_0\) tienen todos los momentos fijos uniformes por §14. Los máximos diádicos de §13 dan el mismo control para \(\sup_i(|Z_p(i)|/B-|i|/n)^+\). Esto permite descartar colas con error \(O_b(L^{-b})\) y agregar la oferta artificial \(-L\) en el origen, incluso si el conjunto restringido estaba vacío. Para \(L=n^\tau/2\) el error browniano normalizado de §37 es \(O(n^{-\tau/4})=O(H^{\tau/2})\). Cambiar la amplitud de \(\sqrt{\chi(p)}\) a \(\sqrt{\chi(q)}\) cuesta \(O(n^{(\tau-d_0)/2})\). Con \(\tau=d_0/3\) queda margen. El redondeo cuesta a lo sumo \(1/n\).

**§38, líneas 98–188.** Una aproximación uniforme en valores no permite diferenciar dos veces el error. Verifiqué separadamente las dos propiedades que evitan ese paso.

* Para la cota superior, con \(R=2L\) la variable \(-(\mathcal W(R)-\mathcal W(-R))/\gamma\) tiene covarianza \(-y\) con \(\gamma\mathcal W(y)\) también para \(y<0\). Usar exactamente la misma variable a radios \(L,2L\) da error de derivadas de orden \(j\) acotado por \(C_{j,b}L^{j/2-b}\). Se puede sumar primero para \(j\le4\) y luego para cada orden fijo. El perfil estacionario nunca se deriva con respecto al precio.
* Para la cota inferior, recortar sólo el coeficiente de la deriva conserva todas las ofertas, lo que permite una comparación determinista con la deriva completa. La segunda diferencia a paso uno del máximo esperado recortado está separada de cero por las secantes de §14 y el error en valores. Fijado un radio grande, la derivada segunda es la convolución de una medida positiva de masa a lo sumo \(2L\) con una gaussiana de varianza \(\chi(q)/(2L)\). El cociente de densidades al cuadrado de §38, líneas 164–169, está acotado para ese radio. Cauchy–Schwarz pasa la cota desde la segunda diferencia hasta el origen. Para volver al problema completo, las funciones \(d_L(y)\) e \(y-d_L(y)\) son ambas crecientes. Al reasignar los dos ganadores, el de menor sitio recibe las dos penalizaciones si \(z>0\) y el mayor si \(z<0\). De ahí que la segunda diferencia simétrica completa domine la recortada. El radio fijo puede dar una constante minúscula. Su positividad uniforme es suficiente y se obtiene antes de tomar \(H\) pequeño.

**§38, líneas 190–264.** Como comprobación independiente, se puede omitir el paso por las tangentes duales para recuperar la magnitud. Pongo \(\eta=\tau/2\), \(\lambda=h^{\eta/(4+\eta)}\), \(H=h/\lambda\). Se cumple \(H^\eta=\lambda^4\). Para \(\ell\in[1/2,1]\) y la segunda diferencia física \(A_{\ell h}\),
\[
 \frac H{U(q,H)}A_{\ell h}
 =f_H''(0)+O(\lambda^2).
\]
El error se obtiene dividiendo el error en valores por \((\ell\lambda)^2\) y usando Taylor a orden cuatro en la función lisa. Dividir por la misma identidad para \(\ell=1\) elimina la escala desconocida \(H/U(q,H)\). La cota inferior recién comprobada da diferencias de logaritmos \(O(h^\alpha)\), con \(\alpha=2\eta/(4+\eta)>0\). La serie sobre mitades converge uniformemente, con un último cociente en \([1/2,1]\) para escalas arbitrarias. A escala fija \(A_h\) es continuo y positivo por convexidad estricta. Así el límite queda entre dos constantes positivas. Las primitivas \(P_h\) de §38 convergen a \(v'\), por lo que el límite es la derivada clásica de \(c=v'\). Sólo entonces se usa que \(c\) es Lipschitz para obtener \(\|A_h'\|_\infty\le C/h\) y el exponente \(\alpha/(1+\alpha)\).

También verifiqué la normalización de las tangentes. El denominador en la razón de derivadas de \(Q_H\) es \(2\lambda f_H''(0)+O(\lambda^2)\), lo que da \(Q_h'(z)=z/2+O_D(\lambda)\). La transformada dual tiene derivada \(2x+O_D(\lambda)\) y \(g''(c(q))=-1/v''(q)\). Ninguno de los argumentos requiere saber de antemano que \(U(q,h)\) es proporcional a \(h\).

## 2. De la respuesta al perfil browniano

**§37, líneas 32–130.** Si \(d_j=r(m-j)\), el cambio \(d_{j+1}=d_j-r\) convierte el segundo máximo en la variable \(Y_j=G_{j+1}-F+r\) con el mismo umbral que \(X_j=G_j-F\). La densidad \(\rho_s(d_j-\sqrt n\,x)\) tiene norma suprema \(O(s^{-1/2})\) y constante Lipschitz \(O(\sqrt n/s)\), sin dependencia de la traslación. El término principal de la respuesta es exactamente \(\chi C'_j(s)\). El resto de Taylor en varianza cuesta \(O(s^{-3/2})\). Tomar \(s=1+(m-1-j)\chi\) permite sumar hasta el extremo evitando la singularidad de varianza cero. El resultado normalizado por \(\sqrt n\) para un hueco es
\[
 O\!\left(n^{-1/2}+n^{-d_0}(\sqrt{m/n}+\log(2+m))\right).
\]
Para los pagos reales se redondea una vez por hueco, conservando los mismos enteros en toda la telescopía interna. Redondear por desplazamiento unitario destruiría la estimación.

Después de agrupar en bloques de longitud \(b=\lceil n^{1-\tau}\rceil\), hay \(k=O(n^{2\tau})\) representantes. El costo de agrupar, por el octavo momento de las oscilaciones, es \(O(k^{1/8}\sqrt{b/n})=O(n^{-\tau/4})\). Reducir sucesivamente los huecos hasta \(\ell=\lceil n^{4/5}\rceil\) mantiene la separación y deja las posiciones dentro de \([-n^2,n^2]\). Se resta \(rm\) al grupo trasladado hacia la izquierda, manteniendo \(ri\) en las nuevas posiciones. Se puede condicionar en los incrementos gaussianos introducidos antes, independientes del perfil. Con \(m=O(n^{1+\tau})\) el término mayor de la suma de los errores es \(O(n^{2\tau+\tau/2-d_0})=O(n^{-\tau/2})\), aparte de los términos menores. El tramo residual cuesta \(O(n^{\tau-1/10})\), absorbible porque \(d_0<1/6\). Una constante común aleatoria de media cero puede eliminarse de una esperanza de máximo aunque esté correlacionada con los incrementos, lo que cubre ventanas que atraviesan el origen.

**§37, líneas 132–188.** La oferta adicional en cero permite recuperar ortantes por diferencias laterales, incluso con átomos del proceso discreto. Con paso \(n^{-\tau/8}\) el error es \(O((1+m^{3/2})n^{-\tau/8})\) en una malla de \(m\) puntos con separación comparable a \(1/m\). El paso a cajas introduce \((4m^2)^m\), de modo que \(m\) de orden \(\log n/\log\log n\) es compatible con el cálculo y una potencia positiva de \(n\) para \(m\) no lo sería. Completar las leyes condicionadas a las etiquetas preserva las marginales. El control de oscilación con \(p=\max(2,\log m)\) usa la forma explícita de §13, no una cota con constante \(C_p\) sin control en \(p\).

**§36, líneas 8–130.** Comparar las masas de pares a distancias \(m,2m\) con el mismo parámetro \(n=m\) es lícito para \(m\ge2\). A igual parámetro también entra la potencia de dos siguiente. Esto permite sumar a lo largo de la sucesión diádica sin usar una propiedad de escala del modelo. Para la prueba \(\Phi=\phi(X/\sqrt n)\) se borra la franja temporal completa correspondiente a la región de la celda inicial, de duración \(4S\), \(S\asymp n^{1/3}\). La prueba obtenida es exterior. El error de \(O(S/\sqrt n)\) se paga contra masa total acotada. El costo de los sucesos excepcionales sigue siendo despreciable tras la unión polinómica y la densidad \(O(1+L^2)\). Al insertar el punto de separación, un incremento \(O(\log n)\) basta en cada consulta salvo errores de potencia arbitraria por §5. La ley del entorno visto desde la separación no se reemplaza por la ley ordinaria en medio del argumento.

Para dos sitios \(0,m\), las medias de \(X,Y\) coinciden y la identidad de la respuesta da
\[
 \operatorname{Var} S_{m+1}^r-\operatorname{Var}S_m^r
 =2M_m-r^2
 =\gamma_0+2\sum_{j=1}^m\gamma_j .
\]
No se precisa convergencia absoluta de la serie de covarianzas. La positividad procede del primer momento de §13, no del signo de la masa sin corregir. En el acoplamiento ordenado a precios distantes \(\delta\), tomar \(m=\lfloor1/\delta\rfloor\) da diferencia de sumas normalizadas \(O(\delta^{1/2})\) en primer momento. Interpolar con cuarto momento uniformemente acotado da \(O(\delta^{1/6})\) en segundo momento.

## 3. Muestreo, masa y reanudación de un acoplamiento

**§§34–35.** Ésta es la parte en que sería más fácil introducir una independencia falsa. Comprobé las siguientes identidades como medidas sobre las observaciones exteriores, separando el fondo sin marca del entorno tras la inserción.

1. Por Mecke dentro de la región, \(p_C\) es la probabilidad ordinaria condicional de que la separación caiga en \(C\). Las dos inserciones posibles de \(\Pi_k\) ocurren dentro de la región y una realización con marca contribuye a lo sumo una vez. En particular \(p_C\le1\). Para un descendiente \(D\) el cambio de densidad relativo a revelar relojes ordinarios en \(\mathcal U_C\setminus\mathcal U_D\) y sumar en \(D\) es \(p_D/p_C\). Suponer relleno ordinario tras haber elegido \(D\) por separación sería erróneo.
2. En el inicio de un intento con exteriores admisibles, la parte exitosa de la construcción ordinaria proyectada al exterior de un descendiente tiene densidad marginal a lo sumo \(p_D\), dominada por \(p_D/p_C\). Se descarta la realización provisional del interior para el muestreo posterior. El certificado retenido se usa por su afirmación universal sobre cambios en el primer descendiente. Si sólo certificara un resultado en la primera realización, este paso fallaría.
3. En un intento activo a profundidad \(h\), fuera de \(F_{\ge h}\) coinciden las dos densidades para cada par de consulta y relleno común, por las pruebas en anillos y el intercambio de §31. Basta la coincidencia de los descendientes con el primer descendiente certificado. No es preciso que contengan la separación inicial. Proyectar la medida común a los dos estados siguientes y dividir por el mayor de los dos \(p_{D_h}\) da una submedida admisible en ambas marginales. El complemento se muestrea con las marginales residuales. Dado todo el historial conjunto antes de elegir el siguiente relleno, cada transición total es la prescrita. Por la identidad de torre con el nivel siguiente ya elegido, cada marginal final tiene la ley condicional correcta incluso dados los dos estados iniciales.
4. En el estado alcanzado el cociente de fallos puede ser enorme. Desde el comienzo del intento, su subley activa está dominada por la transición verdadera desde \(C\). Para una de las dos marginales y un fallo \(G\),
   \[
   \sum_D\int_{\{p_D>0\}}\frac{p_D(G)}{p_D}
        \frac{p_D}{p_C}\,d\mu_{C,D}
      =\frac{p_C(G)}{p_C}.
   \]
   Sustituir el numerador por \(m_D(G)\) da una desigualdad superior, en el sentido de que el resultado es a lo sumo \(m_C(G)/p_C\). Esto contempla \(p_D=0<m_D\). El único denominador que se acota por abajo aquí es el del padre admisible.
5. En §35, líneas 75–116, las pruebas ordinarias reforzadas dependen sólo de los relojes interiores del padre, dentro de radio dos. La probabilidad no cambia dado ese exterior. La eliminación de una marca conserva las cotas superiores por inclusión de listas. Para la conexión se retrocede desde el extremo hasta la cara posterior de la marca y se conecta al mismo sitio desde la cara anterior. El radio \(3/2\) y el factor diez absorben los dos errores. Por ello la cota se transporta a \(p_C\) por la imagen de Mecke. Para \(m_C\) se usa directamente la cota de densidad y volumen, de orden a lo sumo \(n^3\), sólo en la última pieza. Las pruebas de las piezas previas quedan decididas por los relojes ya revelados. Los recuentos de piezas crecen como máximo geométricamente con exponente \(1+2\Theta\), compensable con momentos ordinarios de orden suficiente.
6. Para el control de duración, \(p_*\) y las constantes del fallo en anillos a orden dos se fijan antes de elegir \(\ell\). La suma geométrica de esos fallos después de \(\ell\) se hace menor que \(p_*/4\), y se toma un pequeño parámetro exponencial fijo. Salvo excepciones de frecuencia en las dos marginales, a nivel \(\lfloor J/2\rfloor\) la ausencia de un intento activo de edad \(J/8\) obliga a que los fallidos sumen al menos \(J/4\) de duración. El producto de los momentos exponenciales con indicador de fracaso se controla por condicionamientos sucesivos al comenzar cada intento. No se condiciona primero en el éxito de las cotas de frecuencia.
7. Para la proyección de \(\mathsf M\) en §34, líneas 74–181, revisé la intervención en cuatro columnas. La desnivelación buscada es \(P_j-P_k\le D_*<Q_j-Q_k\), con igualdad admitida **a la izquierda**. El sitio \(k\) puede empatar en el primer problema y \(j=k+1\) debe vencer estrictamente en el segundo. La altura grande en \(k\) y la copia a \(j\) producen la separación si \(D_*\ge0\). Para \(D_*<0\) hacen falta las dos permanencias en \(j\) antes de copiar en sentido inverso, que garantizan una copia estricta. Las columnas exteriores silenciosas impiden exportar la mejora y \(J_k\) impide un encuentro posterior. En la ley ordinaria del remuestreo, al integrar en el par sólo cuenta una arista y un conjunto de tiempos de longitud a lo sumo \(L\). No se necesita que la nueva separación caiga en la misma celda. Sí se necesita que los cuatro cambios sean interiores a todas las regiones consultadas y que la estimación de frecuencia cubra centros próximos, como en §29.
8. El costo \(A_n=e^{C_{10}L}/p_*\) se usa en el cociente truncado a la escala de observación. Detener en el primer estado admisible posterior permite dominar la proyección de la parte buena por \(A_n\) veces la ley de separación. La masa de la parte mala \(O(e^{-cL})\) se añade una sola vez y no lleva el factor \(A_n\). Con \(L=\epsilon\log n\), se elige \(C_{10}\epsilon<\min(\kappa_F,\kappa_P)/4\) **después** de fijar los exponentes de frecuencia y duración, independientes de \(L\). Como \(J\ge(\log_2 n)/13\), en la última pieza elegir \(A>104(3+C_{10}\epsilon+1)\) basta para absorber el factor \(J(1+A_n)n^3\). No hay cambio de probabilidad de inicio por escoger ese orden de momento.

Finalmente, la estimación en el primer nivel es una estimación de variación de las medidas proyectadas, no sólo de masas totales. Para dos copias con estados iniciales independientes, Jensen condicional y la ley marginal final dada la pareja inicial permiten comparar los promedios condicionados \(\bar f\). Volver a proyectar cuesta a lo sumo el error total de truncación. Si se hubiese demostrado únicamente la primera desigualdad de §35, líneas 14–18, faltaría el paso que usa la prueba exterior en §36.

## 4. Identificación local de las densidades y corrección lejos del origen

**§33, líneas 28–109 y 161–243.** El paso de contactos desde entradas afines a equilibrio se hace para cada corte determinista, con holgura uno en el déficit y Fatou en sitio y tiempo. Las listas futuras tienen soporte finito casi seguro y una violación estricta de la envolvente tiene testigo finito. La tercera cota de contacto, que admite un suceso medible arbitrario de la lámina, se prueba otra vez por clases de longitud, sin exigir continuidad del suceso al pasar al equilibrio. La condición de contribución implica \(J_k\), longitud en \(z\) de orden \(V(h)\) y altura de la densidad de orden \(V(h)\). Se integra \(V(h)^2\) por clases usando la cota con \(w(CV)e^{-cV}\). El peso \(w\) crece subexponencialmente.

La igualdad de ley con el perfil auxiliar \(g\) vale antes de multiplicar por una prueba del perfil real. En la representación temporal se interpone una lámina independiente de duración \(L\), conservando la duración de la lista futura. El máximo de la lista sin desplazar en la entrada real elige un sitio conocido dados los dos extremos. Si está a la derecha de la arista, una marca en su vecino derecho en la lámina auxiliar basta para transmitir su valor. El costo condicional \(e^{-L}\) se integra mediante la tercera cota de contacto, que aún conserva el déficit desplazado. Sólo después de esto se reemplaza \(z+r\) por \(X\) en la prueba, pagando \(O(L/\sqrt n)\). La restricción de listas auxiliares a \(\lceil(\log n)^2\rceil\) usos cubre destinos viables y vecinos con error menor que cualquier potencia inversa.

**§33, líneas 245–302.** Al regresar a unidades físicas se obtiene exactamente \(A^d_{i,m}=h_{i+m}+P_i^d-F_d\). Para la inserción se maximiza primero sobre el sitio posterior y luego se toma su menor predecesor óptimo. Para la otra densidad la sustitución \(a=z-X\) elimina la necesidad de recuperar el nivel absoluto de \(X\). El registro incluye todos los sitios, aunque limita los desplazamientos. La cota inferior de los términos centrales se conserva al esperar incluso antes de verificar la cota para \(V(g^0)\). Una lectura recortada puede dar a lo sumo \(-10(\log n)^3+O((\log n)^2)\) tras añadir la lista auxiliar. No puede competir con los términos centrales de orden \(-O(L)\). Esto justifica la lectura exacta de ambas densidades en el acoplamiento.

**§32, líneas 18–128 y 184–269.** En el corte remoto \(D=G'-G\) tiene media \(-r\) condicional en la lámina, pero el evento \(X>z\) sí depende de la entrada. Comprobé la eliminación de esta dependencia mediante una segunda entrada independiente y la misma lámina. Para la alineación, el perfil inclinado continuo conserva las fluctuaciones iniciales centradas al cambiar al precio \(r-\delta\). Por eso se puede repetir la demostración de §21 con esa entrada, sin invocar estacionariedad a un precio distinto. En una racha con origen fijo la diferencia con una entrada escalonada es el máximo de dos funciones monótonas opuestas, por Monge. La oscilación de esa diferencia es a lo sumo la altura \(a\) del escalón. En \(M\) aristas la variación esperada por fase es a lo sumo \(2a+CMaT^{-1/2}\). Sumar en las \(\lfloor T^{1/4}\rfloor\) fases, dividir por \(M\) y hacer \(M\to\infty\) produce \(O(aT^{-1/4})\) por arista. La integralidad se usa en las escaleras y el perfil base, no en el inclinado continuo.

Al tomar \(a>z\), una fila casi óptima gana sobre las filas anteriores para una fase. La constancia de la ganancia en toda la ventana, el intervalo de acceso y Monge fuerzan que sus diferencias de kernel coincidan con las de la salida. Así se excluye que una oferta casi ganadora modifique la interfaz en otra parte del grupo. La segunda entrada da discrepancia por arista \(O(T^{-1/8})\) en primer momento, por la misma variación sobre un bloque de tamaño \(\lceil T^{1/4}\rceil\). En la integral de umbrales se puede restar primero \(\mathbf1_{\{\widehat X>z\}}\), pues \(D+r\) tiene media cero dada la segunda entrada y la lámina. Esto deja \(O(n^2T^{-1/10})\) tras recortar el máximo de gradientes a \(C\log T\). Las diferencias entre contrastes se controlan por la suma de discrepancias de gradientes, uniformemente en el tamaño de los pagos deterministas.

El término de centrado tiene signo comprobable de manera independiente. Con \(t=z+r\) la expresión adicional es
\[
 (X-z-r)^+-(X-z)^++r\mathbf1_{\{X>z\}} .
\]
Para \(r>0\) vale \(r-(X-z)\) si \(0<X-z<r\). Para \(r<0\) vale \(X-z-r\) si \(r<X-z<0\). En ambos casos su área es \(r^2/2\) y su soporte en \(t\) queda a distancia a lo sumo \(|r|\) de \(X\). Por tanto \(\chi=2M_\infty-r^2\), y la prueba sigue siendo válida para \(r=0\).

## 5. Cambios de marcas y selección de la separación

### §§29–31. Dos exteriores diferentes

* Las celdas de §29 usan \(\bar c\) con \(\bar c S\in\mathbb Z\) y anchos diádicos. Al trasladar padres del mismo índice coinciden los descendientes y las etiquetas de sitios por una traslación entera. El cociente \(R_{2S}/R_S\) se separa de uno por el control de masa en los dos pequeños intervalos adicionales de precios. Esto deja anidadas las regiones incluso si dos grillas espaciales sucesivas son iguales.
* Para el test condicional de §29, líneas 165–188, fijé mentalmente un centro **antes** de seleccionar la separación. Para cada índice \(k\), los eventos de fallo de la cota condicional, sobre todas las celdas candidatas y todos los \(j\) que lo contienen, sólo leen los relojes del anillo temporal \(k\) exteriores a esas regiones deterministas. La integración de los interiores no introduce datos de otros anillos. Por eso los máximos de las longitudes de fallo son independientes entre \(k\), aunque los exteriores completos de dos celdas distan mucho de ser independientes. La estimación uniforme previa sobre una lista polinómica de centros y el margen polilogarítmico son necesarios en §34.
* En el corte superior, la identidad de §29, líneas 242–253, suma los dos déficits de intercambio. El primer déficit se mantiene por monotonía hasta ese corte. La comparación con el corte posterior y el módulo de los kernels dan control de ambas listas en un compacto, y luego dos puntos de malla bien separados de preferencias estrictamente opuestas. Para las trayectorias que evitan la región, reemplazar el prefijo en el salto por un verdadero optimizador al sitio receptor cuesta a lo sumo \(2R_0(\log n)^2/B=o(1)\) en unidades locales. Se prueban todos los gradientes necesarios por Mecke en una caja polinómica antes de elegir la trayectoria.
* En §30, líneas 137–185, la reentrada después de modificar un descendiente se controla alternando los radios uno y \(3/2\). Las piezas interiores obedecen la prueba del cambio y las exteriores sólo usan relojes originales. Si hay \(b\) piezas la suma de diámetros es al menos \((b-2)/3\), suficiente para absorber el error por pieza. El costo del salto de prueba y su descuento es \(O(R_0(B^{-1}+q^{-\theta}/R))=o(q^\theta)\) porque \(qS\ge n^{1/4}\) y \(\theta\le1/4\). El prefijo de longitud macroscópica se reajusta por su módulo. En la franja corta se fija solamente el sitio de salida y se permite mover el de entrada. Pedir ambos sitios prefijados allí requeriría una estimación adicional.
* En §31, líneas 119–202, la diferencia de los dos pagos \(Z^-+P_e(T^-)-P_e(T^+)\) es al menos \(d/2\) para el primer grupo y a lo sumo \(-d/2\) para el segundo. Al sumar las solicitudes se cancelan las recompensas de los conectores. Un cambio de signo cuesta al menos nueve, quedando margen para la diferencia del primer conector. Las trayectorias que omiten una región activa pierden un término \(H\) que domina los costos de todas las demás piezas. La condición \(100\lambda<\min(1,d)\) permite exigir simultáneamente la elección del signo correcto y recompensa a distancia menor que uno del nivel pedido.
* La condición sobre los errores de las muestras auxiliares en §31, líneas 204–249, se solicita a la vez para la lista finita de niveles posibles, antes de elegir el nivel mediante los conectores. Después se renuevan las bandas en **todos** los resultados. Las primeras dos son comunes y cada una se condiciona sólo una vez. Los demás conectores y sus valores pueden diferir entre muestras. Esto preserva las leyes ordinarias marginales antes de restringir al éxito. El control de las excursiones fuera de \(|x|\le W\) usa el umbral \(W/2\). Las piezas conservadas se prolongan con conexiones a distancia a lo sumo uno de ese umbral, en relojes comunes a la referencia y a su auxiliar renovada, lejos de la banda cambiada. Cada visita que exige esta prolongación tiene diámetro al menos \(W/4\). El descuento ocho absorbe las pérdidas de prolongación y las piezas complementarias, aun con muchos retornos.
* El intercambio de §31, líneas 303–337, usa dos marcas comunes para cada par de caminos comparados. Cortar **después** de las marcas asegura el mismo sitio pese a que los predecesores puedan ser distintos. Las partes intercambiadas se encuentran en las bandas compartidas y en la lámina central compartida. Para la igualdad original se usa además la extremalidad del ganador inferior. Después del cambio se compara un ganador con salto por encima del piso con un óptimo ordinario de la otra muestra. Intercambiar da \(J^{(1)}+F^{(2)}\le F^{(1)}+J^{(2)}\) y la desigualdad inversa cuando corresponde. Es suficiente para igualar los registros recortados, sin exigir la misma geodésica tras el cambio.

### §§27–28. Recuperación de las franjas modificadas

El costo \(D(t)\) de seguir \(Y\) y luego ir al primer grupo no decrece. Si aumenta estrictamente entre \(t,t'\), una continuación óptima desde \(Y_t\) al primer grupo no puede volver a encontrarse con \(Y\) desde \(t'\) en adelante. Sustituir hasta ese encuentro el segmento de \(Y\), óptimo entre esos puntos, contradice el aumento. Esto explica por qué un mero incremento no estricto no serviría en §28.

Los tests de protección se realizan sobre ventanas deterministas. Para proteger prefijos se fija la entrada desde el pasado. Para proteger continuaciones se fijan conjuntamente las dos listas futuras en el sentido temporal inverso. No se condiciona en \(Y\). La cota del déficit conserva los caminos relevantes al truncar las ventanas y la estimación de §23 se aplica a todos los sitios consultados. El número de ventanas de tiempo se fija antes de disminuir el radio y la duración de las franjas. Las probabilidades de éxito de la renovación se controlan con los exteriores de **sus propias láminas temporales**.

Para una lista fija de franjas de tiempos disjuntos, llamo \(e\) a la probabilidad condicional del evento completo de selección \(\mathcal E\) dado el exterior conjunto. El primer cálculo de §28 da
\[
 \mathbb P(\mathcal E)\le\mathbb P(e>0)
                      \prod_j C_0\,2^{-\gamma w_j}.
\]
La razón es que en cada índice se prohíben todas las franjas posteriores al optimizar hacia el primer grupo. \(X\) evita las franjas escogidas. El testigo que sigue \(Y\) y luego \(W(t_+(j))\) también evita las posteriores por orden y aumento estricto. Así el umbral exterior es válido y los sucesos retenidos en índices anteriores son medibles fuera del índice que se integra en orden decreciente. Retener aquí el indicador completo de selección sería incorrecto. El de \(\{e>0\}\) sí es medible fuera de todas las franjas.

Para recontar \(\mathbb P(e>0)\), una segunda configuración llena las franjas con relojes ordinarios independientes. Para cada selección original válida la probabilidad condicional conjunta de los cinco requisitos de reemplazo es al menos \(p_*^k\). La perturbación acumulada a escala \(j\) se controla por
\[
 (H+14C)\sum_{i<j}B_i\le B_j
\]
al espaciar las escalas. Se usa para cada cambio la entrada antigua y para los errores previos la contracción en norma uniforme. Los pagos posteriores del primer problema son iguales en las dos configuraciones por la prohibición, y el segundo problema termina en la cara inicial de la siguiente franja o va al grupo final si no queda ninguna.

El último encuentro reconstruible de los dos nuevos caminos sucede entre \(t_-(j)\) y \(\tau_j\). Hay una marca usada por ambos dentro de la lámina temporal. La continuación al destino auxiliar queda a la derecha de \(Y\) desde la fracción \(0.8\) por orden de destinos y protección de sufijos. La primera sigue a \(W(t_+(j))\) y queda estrictamente a la izquierda de \(Y\) desde \(\tau_j\). Por eso el último encuentro localiza a lo sumo \(2+2^{l_j}/\omega\) inicios posibles. El primer camino localiza a lo sumo 402 centros espaciales por inicio. La enumeración completa sólo usa la configuración nueva, los parámetros globales y los índices y retardos fijados. Si \(q'\) es la probabilidad condicional de que la enumeración incluya esa lista, dos muestras independientes dado el exterior dan \(e q'\ge e p_*^k\). Integrar cada \(q'\) antes de sumar deja una misma ley no condicionada para el recuento de listas y evita un factor por cada centro original posible.

La selección final de §28, líneas 248–309, conserva al menos \(\theta\eta N/(2H_0)\) de peso. Los retardos largos descartados cuestan a lo sumo \(8(\epsilon N+5)/\gamma\). Los supervivientes pagan \(2^{l_j-\gamma w_j}\le2^{-3\gamma w_j/4}\). Al extraer \(2^{-\gamma\theta\eta N/(8H_0)}\), la suma de \(Cw\,2^{-\gamma w/2}\) permite elegir \(w_*\) después de todas las constantes geométricas. Esto prueba una potencia positiva aun después de sumar en los índices de edad. No se exige una cota inferior a los aumentos estrictos del costo.

### §§23–26. Trayectorias elegidas y recompensas en eventos raros

El test de rival de §23 sería inválido si se revelara sin corrección un lado de la trayectoria ganadora. La expansión de Mecke por la tupla de usos, incluidos saltos sin premio, fija la frontera antes de revelar el fondo. La elección exacta de la tupla es decreciente al borrar rivales porque el camino sigue siendo factible y ningún competidor se crea. En ese evento, para decidir si la consulta es la primera de su grupo basta recalcular en el lado revelado las consultas menores. Sus extremos elegidos caben allí por orden. El rival al otro lado sólo puede usar marcas de ese lado, pues compartir una de la tupla fuerza coincidencia en su cara física de llegada. La asociación condicional con signos opuestos permite acotar por el costo de un rival en un sector fresco. El argumento conserva la marca de llegada física también cuando la consulta se lee al revés.

Para dos consultas cercanas que no coinciden, se aísla una de las dos trayectorias en una franja que la de referencia evita. Los candidatos de la referencia se recalculan con la prohibición de tocarla. Su número se controla por ramas que satisfacen el tubo y la recompensa, con la estimación incondicional de §21. La falta de regularidad o los empates de los pagos exteriores no afectan el módulo tras maximizar en una lista común. Se descartan los demás requisitos antes de aplicar la anticoncentración condicionada de §22.

En §24, las cotas del perfil estacionario en escalas distintas no se consideran independientes. Las comparaciones entre líneas de edades \(s_k,2s_k\) detectan una violación mediante eventos que sólo usan el pasado temporal indicado en cada escala. La comparación con equilibrio se necesita sólo casi seguramente a partir de algún índice, por sumabilidad. La extracción de intervalos enteros disjuntos con al menos un tercio del recubrimiento y los momentos de orden arbitrario permiten después la unión sobre los centros. Los tests orientados hacia el pasado y el futuro se cuentan en familias separadas, condicionando desde el lado correspondiente.

En §25, el evento de recompensa \(E_i\) puede tener probabilidad exponencialmente pequeña en \(k\). Para eventos decrecientes o con las bandas internas renovadas se paga sólo una potencia de \(1/\delta\). El ingrediente es la inclusión \(E_i\subseteq A_i\), con \(A_i\) creciente, interior y de probabilidad a lo sumo \(C_0p(h_i)\), junto con \(\mathbb P(E_i)\ge p(h_i)/(4M)\). El índice de prefijo se fija por su probabilidad antes del muestreo. En particular se descartan los tests de cortes posteriores que se usaron para encontrarlo. Para trayectorias que sí vuelven a tocar la banda, una excursión de tamaño \(a_*\) cuesta \(e^{-d a_* k^2}\), suficiente aun tras pagar \(e^{Ck}\) porque \(a_* k\to\infty\). El nivel que excluye dos listas disjuntas existe por la contradicción entre crecimiento geométrico del costo logarítmico y la cota polinómica en el nivel. No presupone un límite gaussiano.

En §26, el test de conexiones desde la cara inicial hasta todos los sitios de salida se conserva al condicionar en el evento raro por ser decreciente su fallo. Para los niveles prescritos se usan tres intervalos temporales independientes. El primero suministra la coincidencia de marcas y el último ajusta el nivel. Un camino que logra nivel menos uno debe aprovechar ambos. Si sale de la banda, el diámetro impone el descuento en las piezas no activas. La igualdad de marcas entre muestras usa sólo el primer intervalo común, con el mismo test y geometría local.

## 6. Dependencias efectivas anteriores y ausencia de circularidad

Volví a las secciones iniciales buscando una estimación que usara subrepticiamente la ley browniana o la curvatura que se quiere obtener.

| Tramo | Prueba adversarial realizada | Resultado |
|---|---|---|
| §§21–22 | La cota exponencial para un itinerario prescribe sólo llegadas físicas. Verifiqué que el recuento de ramas siga sirviendo para una lista leída hacia atrás y con prohibiciones comunes. | Se aplican las llegadas físicas en ambos sentidos. Los representantes de grupos distintos no se encuentran por consistencia. Con \(k\) ramas y \(m=\lceil\sqrt{k}\rceil\), \(N_m\log(k+2)=o(k)\) y \(k^{1/4}m^\Theta=o(m)\) porque \(\Theta<1/2\). |
| §22 | Una trayectoria moderada puede salir de la caja que se remuestrea. | Se reemplaza su paso entero con los mismos extremos. El resto del camino no toca tiempos de esa caja. Si hay un testigo para algún relleno, el evento creciente de ganancia \(>(bB)\) en la caja fuerza \(L>z\). En ausencia de testigo se usa asociación. El solapamiento acotado da varianza proporcional al número de cajas, de donde \(\gamma=1/(2\Theta)-1>0\). El menor margen \(bB=1\) está cubierto por la elección de \(a_0\). |
| §§18–19 | Los cortes en extremos, tiempos de visitas y cambios de orientación podrían exigir estimaciones en tiempos aleatorios. | La bisección y los máximos ponderados se imponen en piezas deterministas. Para la cota superior se corta además en los extremos de la trayectoria. Para la conexión, la cota superior ya probada controla las excursiones que la suma de desplazamientos omitió. La cola exponencial posterior usa testigos disjuntos y no una independencia a los cortes aleatorios. El módulo de cuatro coordenadas usa tiempos interiores comunes y conexiones de un extremo libre. |
| §§15–17 | La estimación para la semilla y la existencia de recompensa positiva podrían estar usando la no degeneración futura. | Dos precios encierran el origen, y la comparación de palabras entre el adjunto y el núcleo físico usa los mismos relojes. La cota de sesgo de la semilla sale de dos ofertas estacionarias, el primer momento inferior de §13 y la concavidad discreta en media con error exponencial. La contradicción por las proyecciones de ceros de §16 sólo usa compactación a duración fija, asociación, ganancia al separar y testigos disjuntos. Repetir una ganancia positiva en láminas deterministas produce §17. El sesgo de la línea resulta después de comparar \(m^\Theta\) con \(\sqrt m\). |
| §14 | La escala \(B\) se usa como si ya se supiera que es de orden \(T^{1/3}\). | Basta el equilibrio al precio central. Bajo desequilibrio de masa, el competidor de la derecha cruza otro camino salvo probabilidad \(O(1/M)\). El incremento inicial centrado es independiente de la diferencia de lecturas de la línea en la lámina. La cota inferior \(d\sqrt n\) contradice la superior \(C\sqrt{n/M}\). La duplicación obtenida da \(\Theta<1/2\), y la covarianza con el conteo de marcas en un tubo determinista da \(B^4\ge dT\). |
| §§10–13 | La selección de un contacto o un bloque alto podría impedir el pago de la probabilidad de una desviación. | En §10 las probabilidades por tipos se multiplican sólo para itinerarios prescritos. La mezcla barata y la intensificada dejan margen para el umbral entre una y dos listas. El costo de la intensificación relativo a \(b_h\alpha m\) tiene factores \((\log h)^{-7}\) y \((\log h)^{-38}\). La segunda prohibición cubre excursiones arbitrarias entre los dos usos extremos. En §12, líneas 281–299, se elimina la selección antes de usar la igualdad en ley de cada reemplazo fijo. El intervalo de uso del peso está en el futuro no cambiado. |
| §§11–13 | El cierre de las cotas de contactos podría usar su propia uniformidad como supuesto. | Los supremos iniciales son finitos para cada problema por el horizonte y el peso acotados. El factor de envolvente se absorbe antes de cerrar la cota ordinaria. El error largo tiene exponente \(-d\mathcal R h^{-1/5}\), mientras \(\log w(C\mathcal R)=O(\mathcal R h^{-50})\). El costo de forzar una lista es de orden \(h/\log^{102} h=o(\log w(h))\). El déficit desplazado se cierra después, comparándolo con el ordinario mediante un último intervalo fijo. |
| §§6–9 | Un empate, una fila vacía o una primera reunión elegida con toda la configuración podrían cambiar los signos del generador. | En §6 la adjunta cancela la actualización desplazada en la clase derecha. En la interfaz se conservan los dos términos positivos, con el empate asignado a la derecha. En §7 el índice del reloj libre se decide con el pasado en tiempo adjunto y las dos inversiones temporales son explícitas. La compresión preserva los órdenes de marcas en columnas iguales o adyacentes, recupera el conjunto desplazado en la imagen y conserva el operador de continuación. No se declara tiempo de parada a la primera reunión de optimizadores. |
| §§4–9 | Las estimaciones preliminares podrían requerir unicidad de la dirección a precio fijo antes de excluir facetas. | Para fronteras se usan caminos de reserva y una cota de covarianza, con una faceta hipotética y precio alcanzado. El confinamiento de §5 admite cualquier dirección de soporte. La estimación de ancestros a orden \(s^{-1/3}\) parte de energías de indicadores de niveles enteros y transfiere por redondeo de fase común. §8 usa cualquier subgradiente. §9 excluye finalmente las facetas interiores mediante la versión cuantitativa de la competencia de franjas y la cota inferior aún logarítmica. |
| §§1–3 | El equilibrio podría estar supuesto en las cotas de forma o en la diferenciabilidad inicial. | La concentración afín usa el generador de exploración inversa con la línea a edad finita. El conector se obtiene por acotación simultánea de todas las ofertas y concavidad, antes de diferenciar. En §2 las dos extensiones en tiempos elegidos se hacen como dos argumentos de parada separados y la desigualdad de ocurrencia disjunta se prueba por adelgazamiento. En §3 el costo local coercivo produce minimizadores por promedios. La igualdad de actividades para el mínimo y el máximo se deduce en cada marca de la evolución conjunta estacionaria y luego se compensa. No se postula para dos configuraciones arbitrarias. |

El orden que queda es diferenciabilidad de la forma, equilibrio y orden, eliminación de facetas, control espacial, duplicación y escalas intrínsecas, recompensas y estabilidad, comparación de las medidas, ley browniana y curvatura. Las partes de §§19–22 sobre geodésicas de un límite no se necesitan para esta implicación. No usé un teorema de identificación del paisaje ni resultados de otros modelos como premisas.

## 7. Controles finitos independientes

Estos cálculos prueban consistencia de las operaciones locales en los ejemplos especificados. Las estimaciones uniformes anteriores requieren los argumentos analíticos.

1. Generador de §6. Enumeré vectores de tres ofertas por clase con valores en \(\{-\infty,-2,0,2\}\) y conservé todos los que tienen soporte no vacío y clases en orden espacial. En cada par usé 16 perfiles enteros con semilla fija. De 37.008 ensayos, 1.139 tuvieron \(\Gamma_1>0\), 1.430 tuvieron \(\Gamma_2>0\) y 34.439 dieron cero. Hubo 5.440 interfaces empatadas y 864 con hueco. La suma directa de las actualizaciones menos las adjuntas coincidió siempre con la tabla. Se verificaron también la exclusión mutua, el contacto estricto y la cota local.
2. Lectura y cambio de §33–34. En cuatro columnas, dos grupos de dos sitios, perfiles en \(\{-1,0,1\}^4\) y todas las palabras de cero a cuatro marcas, la reconstrucción por ofertas coincidió con las dos caras de las trayectorias inferiores en 110.484 inserciones. En 6.292 hubo separación en la inserción. Se probaron 53.217 intervenciones que partían de contacto estricto, con 4.698 desniveles positivos, 10.287 negativos y 38.232 nulos. En todas se produjo la separación predicha. Las columnas silenciosas exteriores del cambio se representan omitiendo sus marcas en el tramo insertado.

### Código reproducible

Cada bloque se ejecuta por separado con Python 3. No requiere datos externos.

#### Generador

```python
from itertools import product
from math import inf
from random import Random
from collections import Counter
rng=Random(497613)
levels=(-inf,-2,0,2)
def back(v,i):
    w=v.copy()
    w[i]+=1
    for j in (i-1,i+1): w[j]=max(w[j],v[i])
    return w
def fwd(h,i):
    g=h.copy()
    g[i]=max(h[i]+1,h[i-1],h[i+1])
    return g
def total(h,p,q,omit=-1):
    return max((h[i]+a if a>b else h[i+1]+b for i,(a,b) in enumerate(zip(p,q)) if i!=omit),default=-inf)
def gamma(h,p,q,k):
    j=k+1;x=h[k];y=h[j];w=h[j+1];e=p[k];f=q[j]
    r=total(h,p,q)
    a=max(x+1,h[k-1])+e; w0=max(w+1,h[j+2])+f
    if e>f:
        d1=max(0,w+f-max(total(h,p,q,j),a,y+e))
        d2=max(0,y+f-max(r,w0))
    else:
        d1=max(0,x+e-max(total(h,p,q,k),w0,y+f))
        d2=max(0,y+e-max(r,a))
    assert d1*d2==0
    if d1+d2>0:
        assert p[k]+q[j]>q[k]+p[j]
        v=max(abs(h[i]-h[i-1]) for i in range(k,k+4))
        assert d1+d2+abs(e-f)+abs(r-x-e)+abs(r-w-f)<=4*v
    return d1,d2
count=Counter()
for t in product(levels,repeat=6):
    p=[-inf]*2+list(t[:3])+[-inf]*2
    q=[-inf]*2+list(t[3:])+[-inf]*2
    left=[i for i,(a,b) in enumerate(zip(p,q)) if a>b]
    right=[i for i,(a,b) in enumerate(zip(p,q)) if b>=a and b!=-inf]
    if not left and not right or (left and right and left[-1]>right[0]): continue
    k=left[-1] if left else 1
    for _ in range(16):
        h=[rng.randrange(-4,5) for _ in range(8)]
        d=sum(total(fwd(h,i),p,q)-total(h,back(p,i),back(q,i)) for i in range(1,6))
        u,v=gamma(h,p,q,k) if left and right else (0,0)
        assert d==u+v,(d,u,v,h,p,q)
        count['positive_1' if u else 'positive_2' if v else 'zero']+=1
        if left and right and p[k]==q[k+1]: count['equal']+=1
        if left and right and q[k+1]==-inf: count['gap']+=1
        if not left or not right: count['oneclass']+=1
print(count,'count=',sum(count[k] for k in ('positive_1','positive_2','zero')))
```

#### Inserción y copias

```python
from itertools import product
from math import inf
from collections import Counter
count=Counter()
sites=list(range(4))
groups=((0,1),(2,3))
prices=[[0,1,-inf,-inf],[-inf,-inf,-1,0]]
def adj(f,word):
    a=f.copy()
    for i in reversed(word):
        for j in sites:
            if abs(i-j)==1: a[j]=max(a[j],a[i])
        a[i]+=1
    return a
def solve(h,word):
    g=list(h)
    paths=[(i,) for i in sites]
    for i in word:
        pred=max((g[j]+(i==j),-j) for j in sites if abs(i-j)<=1)
        g[i]=pred[0]
        paths[i]=paths[-pred[1]]
        paths=[p+(j,) for j,p in enumerate(paths)]
    ends=[max((g[j]+f[j],-j) for j in sites) for f in prices]
    return [paths[-end[1]] for end in ends]
def read(h,p,k):
    choices=[]
    for j in sites:
        for i in sites:
            if i!=j and (j!=k or abs(i-j)>1): continue
            choices.append((h[i]+p[j]+(i==j==k),-j,-i))
    a=max(choices)
    return -a[2],-a[1]
for n in range(5):
    for word in product(sites,repeat=n):
        p,q=(adj(f,word) for f in prices)
        for h in product((-1,0,1),repeat=4):
            for l in sites:
                x,y=solve(h,(l,)+word)
                assert x[:2]==read(h,p,l) and y[:2]==read(h,q,l)
                count['insertions']+=1
                if x[0]==y[0] and x[1]!=y[1]:
                    k,j=x[1],y[1]
                    assert k+1==j and p[k]+q[j]>q[k]+p[j]
                    assert all(a<b for a,b in zip(x[1:],y[1:]))
                    count['pivotal']+=1
            for k in range(3):
                j=k+1
                if p[k]+q[j]<=q[k]+p[j]: continue
                a=p[j]-p[k]; b=q[j]-q[k]
                d=int(max(a,min(0,b-1)))
                assert a<=d<b
                new=(k,)*20+(j,)+((j,j,k) if d<0 else ())+((k,) if d>=0 else (j,))*abs(d)
                x,y=solve(h,new+word)
                t=24 if d<0 else 21
                assert x[:t]==y[:t] and x[t]==k and y[t]==j
                assert all(a<b for a,b in zip(x[t:],y[t:]))
                count['dpos' if d>0 else 'dneg' if d<0 else 'dzero']+=1
print(count)
```
