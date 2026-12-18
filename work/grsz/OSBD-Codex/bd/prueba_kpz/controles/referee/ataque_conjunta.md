# Revisión adversarial de la identificación conjunta

**Corte examinado** — `historial/articulo_20261215_1355`. Revisión del 15 de diciembre de 2026 a las 14:26 de Santiago (UTC−3). Las referencias de línea remiten a los archivos de ese corte. Revisé el argumento de §§46–48, sus insumos de §§41–45 y los enunciados de compacidad y composición que lo alimentan. Trabajé con el artículo y fuentes primarias públicas, sin consultar dictámenes, notas ni controles previos.

**Dictamen** — No encontré una implicación falsa ni un paso sustantivo sin justificar en §§46–48. La identificación conjunta se sigue de las hipótesis de la Proposición 41.1 y de la comparación de barreras, con las propiedades externas de la referencia especificadas abajo. La aplicación al modelo también necesita que los resultados microscópicos anteriores suministren esas hipótesis y la compacidad relativa de las leyes. Esta revisión no certifica toda la cadena microscópica.

## 1. Qué se puede recuperar de una transición

Probé primero la objeción de que las pruebas por máximos con umbrales aditivos perderían información. La objeción funciona para una hoja aislada. En el ejemplo de paridad de §46, distinguir los cuatro bits exigiría que la suma de los umbrales diagonales fuese al menos 4 y la suma de los otros dos menor que 2, aunque son la misma suma. La diferencia entre ambas leyes queda oculta a cada entrada. La prueba emplea después la descomposición en intervalos independientes de **todas las duraciones positivas**.

Rehice el intercambio de §46, líneas 28–162, controlando cuatro posibles pérdidas.

* Al invertir, la segunda coordenada presentada es \(h=-z-\beta\). La primera es \(-P_T(-h)\). La cota inferior \(F\) en la primera equivale a \(h\ge P_T^\top F\). Al recortar el nivel se recorta la **primera** coordenada presentada, o sea \(-z-P_d\beta\) en la inversión. El cambio a \(w\) de §44 conserva independencia del ruido por la medida de Lebesgue, aunque \(P_d\beta(0)\) esté correlacionado con los incrementos.
* Al transponer, el trozo final actúa primero. El trozo inicial de longitud \(d\) actúa al final sobre la forma exterior. Ambas formas y ese trozo admiten la ley producto necesaria en cada término de (46.5). Para traslaciones espaciales distintas de \(f\) y \(g\) importa la independencia de los dos campos. La igualdad en ley para cada traslación fija basta antes de aplicar la desigualdad triangular y Fubini.
* Las dos ofertas diagonales sobrevivientes fuerzan \(|z|\le CV\) incluso después del recorte espacial. Si \(V\le L^{1/2}\), en \(|x|\ge L/2-C\) el término cuadrático gana contra \(C L^{1/2}(1+|x|)^{3/4}\). En el ancla el costo es \(O(L^{5/4})<M\). En el complemento se integra \(CV\) contra la cola, lo que controla masa aun con niveles de Lebesgue. Las duraciones exteriores cero dan directamente listas de picos. El control uniforme es para cada tiempo determinista y permite sumar los costos, sin pedir un supremo aleatorio sobre tiempos.
* Para \(d=T/n\) queda \(O(Td^{1/5})\). Las traslaciones tienen ley fija y la diferencia de masas para las listas es continua por dominación en compactos. La igualdad de los rectángulos identifica medidas finitas al restringir a \(D_n\). Basta conservar las restricciones de \(D_n\) en una coordenada para generar los cilindros de la otra. La segunda aplicación con dos copias de \(R\) elimina la inversión.

Verifiqué el uso de §45 en este argumento. El costo de las barreras es uniforme incluso para formas dependientes de \(d\). Los dos contactos de sentido opuesto se estiman en los incrementos de una misma columna, orientados hacia afuera. La traslación triangular en un intervalo de ancho \(\alpha^2\) tiene energía 72 y el costo en \(L^p\) de la densidad es \(e^{18(p-1)}\). El ajuste de malla altera sólo dos umbrales globales, con costo medio \(O(\lambda^2)\). Al restaurar masa resultan los exponentes \(1.98\) y al menos \(1.88\). En §§43–44 son importantes la igualdad local fuera de un evento pequeño y la comparación de las leyes **antes** de imponer las decisiones. Los datos relativos de visitas fijas usan tramos de incrementos disjuntos salvo extremos y grupos de auxiliares separados. Las restricciones de los posibles finales se suman sin dividir por probabilidades de elección. No vi una inferencia de independencia al condicionar en el itinerario.

En §46, líneas 167–220, las bolas de la norma ponderada tienen medida finita por evaluación en cero y positiva por aproximación en un compacto y control de las dos colas. En una bola acotada los orígenes relevantes para destinos compactos quedan en un compacto común aleatorio por la parábola y la oferta en cero. Esto justifica pasar de promedios a **cada** centro. Los conos truncados decrecen a los picos. Comparar con un cono fijo antes de pasar al límite evita necesitar convergencia uniforme de las entradas singulares. Las salidas sí convergen localmente de manera uniforme por monotonía y continuidad. La ampliación por listas densas cubre tanto las entradas continuas de crecimiento a lo sumo lineal como el perfil continuo sobre un intervalo compacto e inactivo fuera de él. Sobre estas clases la evaluación del operador es medible mediante supremos numerables, incluyendo los extremos. Así se puede fijar una entrada exterior independiente del trozo ensayado.

## 2. Derivas y coincidencias de máximos

Contrasté [Busani, Seppäläinen y Sorensen, (D.1), Definición D.1, Observación D.2 y Teorema 2.1](https://arxiv.org/pdf/2203.13242v8). El parámetro de la fuente es \(a_i/2\) y su coeficiente de difusión es \(\sqrt2\). El orden de composición de \(\Phi\) coincide con (47.2). Los reanclajes intermedios sólo cambian constantes y se cancelan en el reanclaje final. La proyección a dos índices arbitrarios tiene la representación de (47.4), aunque los dos brownianos de esa representación no tengan por qué ser las dos filas originales de la lista. El teorema de invariancia corresponde al mismo paisaje actuando sobre todos los perfiles y a salidas reancladas. Se aplica sólo a \(R\).

Probé el caso de un corte negativo \(z_0\), donde el anclaje en cero puede introducir dependencia. Al tomar incrementos de la rama de deriva mayor hacia la izquierda, se resta \((C_2-C_1)(z_0)\) dentro de los dos supremos. Todo lo que queda usa incrementos hasta \(z_0\). La rama de menor deriva hacia la derecha sólo usa los posteriores de \(C_1\). Intercambiar estas ramas en general invalidaría el razonamiento.

Revisé la reflexión, las escalas, la independencia temporal y la aproximación browniana en [Dauvergne, Ortmann y Virág, Definición 10.1, Lema 10.2, Proposición 10.6, Teoremas 10.9 y 11.1](https://arxiv.org/pdf/1812.00309v7). La columna a un único destino se obtiene de (46.2) con alturas \(-b_i\), conservando el menor umbral en sitios repetidos. La reflexión da \(p=-y,\ v=-x\). La desigualdad de Monge se obtiene intercambiando colas en un encuentro de caminos cruzados de la aproximación. En filas consecutivas los recorridos horizontales son intervalos unidos por los cambios verticales. Si no se tocan, su orden no puede cambiar. El centrado se cancela y la desigualdad pasa al límite primero en listas racionales.

En §47, líneas 128–163, para una oferta del lado incorrecto, \(|b-b_*|\ge\gamma\Lambda/4\), con \(b_*=v\pm w\Lambda/2\). El cociente del error relativo a la pérdida es a lo sumo \(C_\gamma u|b-b_*|^{-5/4}=O_\gamma(u^{-14})\), también para \(b\) arbitrariamente remoto. Se excluyen **todos** los maximizadores incorrectos. Para \(v\ge v_0\) la cota inferior usa un óptimo de \(Y_-(v)\) y la superior uno de \(Y_+(v_0)\). Para \(v\le v_0\) se invierten los signos. Las dos ramas inferiores tienen deriva \(-\Lambda\) en distancia. Su independencia se usa bajo la ley íntegra, después de eliminar el evento de éxito de la comparación.

En el Lema 47.2 intenté hacer coincidir un incremento del máximo corrido con cualquier componente del conjunto casi óptimo. Si el máximo corrido crece en \([z-q,z]\), su máximo hasta \(z\) se alcanza ahí. Un punto casi óptimo a distancia \(\le q\) de esa celda pertenece a \([z-2q,z+q]\). Con las oscilaciones buenas se obtienen las dos holguras \(3\alpha,2\alpha\) de (47.9) sin elegir un óptimo único. Se puede descartar el resto de las condiciones tras sustituir la columna por las cotas inferiores. Para una celda y una pareja basta una representación del par independiente del acoplamiento de esa columna. Ninguna comparación requiere realizar simultáneamente los acoplamientos auxiliares de todas las columnas.

En longitud \(u^{-28}\) y escala vertical \(u^{14}\), las derivas tienen módulo a lo sumo uno. Con \(h=4\alpha u^{14}\), la derecha exige orden de dos trayectorias y la izquierda orden de tres. El determinante gaussiano es un factor gaussiano por el Vandermonde en \(e^{hb_i/2}\). Cada diferencia aporta un factor \(h\) bajo una envolvente integrable, incluso tras el cociente de densidades de extremos para las derivas acotadas. Los exponentes son 1 y 3. Las dos ramas independientes dan \(O(h^4)=O(\lambda^2u^{72})\) por celda. Las \(O(\lambda^{-1}u^7)\) celdas dejan \(O_\gamma(\lambda^{0.921})\). El margen sobre \(0.9\) es efectivo. Las colas de todos los órdenes en \(u\) soportan esta unión polinómica.

## 3. Comparar en el mismo entorno y conservar la marca

En §48, líneas 28–51, fijé \(\mathcal E=\sigma(B,R_{0,s},A_{t,1})\). Cada trozo intermedio es independiente de \(\mathcal E\), incluidos los cortes de frontera deterministas. Condicionalmente en \(\mathcal E\), el Teorema 46.1 identifica cada \(V_i\) por separado. La estimación de incompatibilidad se usa bajo la ley sin condicionar. Sería injustificado exigir el horizonte estacionario condicionalmente en \(B\), o inferir la ley del vector a partir de las esperanzas separadas.

El costo parabólico \((x-z)^2/d+(z-y_i)^2/w\) confina orígenes y puntos intermedios contra las ofertas en cero. Esto da momentos cuartos uniformes y controla puntos lejanos sin acotar previamente las posibles geodésicas. Dentro de la caja, para \(b=|x-z|/\lambda\) la ganancia respecto de \(H_i(z)\) está acotada por \(\sqrt\lambda[(2+b)u-b^2]\). La oferta diagonal pierde a lo sumo \(\sqrt\lambda u\). De ahí las distancias menores que \(q=\lambda u^3\) y el error \(O(\sqrt\lambda u^2)<\alpha/3\). Las pruebas se aplican a ambos trozos y a todos los óptimos.

En el exterior compatible, cada celda que toca la ventana de radio \(q\) de un \(z\in E_i\cap[-L,L]\) tiene activo al índice \(i\). La diferencia constante en la celda basta para copiar incrementos. Incluso para varias componentes de \(E_i\), en cada ventana se cumple \(F(x)-F(z)=H_i(x)-H_i(z)\). A distancia \(\le\lambda<q\) se atraviesan a lo sumo dos celdas de longitud positiva. El factor dos resultante en el módulo de \(F\) deja igual la conclusión de localización. La expresión de (48.7) es una función del exterior y **una sola** salida \(PF\). La aproximación por umbrales abiertos decrecientes en el compacto recupera los conjuntos cerrados, aun con máximos aislados justo al nivel de corte. La comparación condicional de esta expresión usa la ley completa de \(PF\), y el error de reemplazo se paga por separado.

En el exterior incompatible se anulan las diferencias de los términos constantes y lineales, multiplicados por \(\mathbf1_{\rm inc}\psi(B)\), ya que todos los coeficientes son exteriores. **No se cancela ningún término cuadrático mixto.** El resto cuesta

\[
C_k\alpha^2\mathbb P({\rm inc})+
C_k\sum_{P=A,R}\|\max_i|V_i(P)-m_i|\|_4^2\,
\mathbb P(\text{fallo})^{1/2}.
\]

La primera potencia total es \(0.9+1-8/1000=1.892\). La segunda contribución admite cualquier potencia fija. El costo \(O_\gamma(\lambda^{1.89})\) se puede sumar en \(O(\lambda^{-3/2})\) pasos. Primero se toma \(n\to\infty\) para \(\gamma\) fijo. Sobre el último trozo la entrada reanclada en \(y_i\) tiene en las unidades del trozo deriva \(a_i\gamma^{1/3}\), independiente de ese trozo. El costo medio \(O_k(\gamma^{1/3})\) permite después \(\gamma\downarrow0\). Los productos de indicadores borelianos de \(B\) con las partes real e imaginaria de las exponenciales, escaladas para acotar derivadas, determinan la ley marcada.

## 4. Rampas, anclaje y recuperabilidad

Para \(W\) fijo escribí la densidad de la ley de \(B+\phi-\phi(0)\) respecto de la de \(B\) como

\[
\exp\left\{\sum_j\left[
\tfrac12\int\phi'_j\,d(B_j-a_jx)-\tfrac14\int|\phi'_j|^2\,dx
\right]\right\}.
\]

Las derivadas tienen soporte compacto. La fórmula sale de los incrementos sobre las piezas afines, separadas en cero. La ley marcada (48.1) ya es exacta al ponderar mediante truncación. Se mantiene la independencia respecto de los campos. No se necesita una cota sobre estas densidades uniforme en \(W\). Las constantes por fila sólo agregan la de la fila \(i\) a cada lista y se eliminan al restar los dos supremos.

Obtuve la siguiente versión más fuerte de (48.9), válida también cuando varios \(x_j\) coinciden. Póngase \(l=\min(1,(x_i-p_i)_+)\) y \(r=\min(1,(p_1-x_i)_+)\). Entonces

\[
|p|_\phi\le iW-Wl-2Wr.
\]

La primera porción de pendiente positiva, si existe en la fila \(j\), y todas las positivas posteriores están contenidas en \([x_j-1,x_j]\) porque el recorrido nunca vuelve hacia la izquierda y los picos restantes sólo pueden desplazarse a la izquierda. Las longitudes no se superponen salvo extremos. La fila \(i\) aporta longitud positiva a lo sumo \(1-l\). Al resto se le permite pendiente \((i-1)W\), así que el aporte positivo total es a lo sumo \(iW-Wl\). El tramo recorrido de \([x_i,x_i+1]\), de longitud \(r\), siempre tiene pendiente \(-2W\). Las pérdidas se suman.

Como intento finito de refutación, usé aritmética entera en cuartos para pendientes con \(W=1\), entre una y seis filas, picos ordenados en \(\{-7,\ldots,7\}/4\) y coordenadas de lista en \(\{-16,\ldots,16\}/4\). Para cada \(p_i\) fijé \(v_i\) igual a \(\phi_i\) sólo en ese punto e inactiva en los demás, e iteré \(v_j(t)=\phi_j(t)+\max_{s\le t}(v_{j+1}(s)-\phi_j(s))\). Se ensayaron 54.263 listas de picos, 44.315 con coincidencias, y 30.433.623 pares de extremos para esas listas. Cero violaciones. El argumento por longitudes anterior cubre el continuo.

Para descartar óptimos que escapen al aumentar \(W\), en cada realización basta restar al supremo sin perturbar la oferta sin perturbar de la lista constante en \(x_i\). Esta diferencia es finita para ambos problemas por la parábola, la ley browniana del perfil reanclado y la finitud de \(B[i,0]\). Fuera de radio \(\epsilon\), la pérdida adicional es al menos \(W\min(1,\epsilon)\). Dentro del radio todas las coordenadas están cerca de \(x_i\) y se aplica continuidad en una lista finita. El mismo argumento vale simultáneamente para todos los índices de la consulta. Restar las evaluaciones \(U_i^W(x_i)\) es legítimo porque se retuvo la marca transformada. Resulta (48.10) con destinos arbitrarios, incluso repetidos.

## 5. Alcance temporal y contraste externo

Para cada par de tiempos se reescala el candidato y se usa la simetría de escala de \(R\). Esto no presupone autosimilitud del candidato. Las evaluaciones con tiempos solapados se obtienen ordenando la lista finita de tiempos y componiendo las hojas consecutivas independientes, con supremos racionales por continuidad. La ley sobre \(C_{\rm loc}(\mathbb R^4_\uparrow)\) queda determinada por evaluaciones en un denso numerable. Así se cubren duraciones arbitrariamente cortas o largas, siempre positivas y finitas. La topología no exige convergencia uniforme hasta la diagonal. Las elecciones de precio son deterministas, sin reclamar una ley conjunta en todos los precios.

Como control lógico adicional, [Dauvergne y Zhang, Teorema 1.3 y Observación 1.4](https://arxiv.org/pdf/2412.13032v3) dan otra deducción después del Teorema 46.1. En tiempos racionales se toman los operadores de la candidata sobre listas de picos racionales. El Teorema 46.1 da las marginales a tiempo fijo, los intervalos disjuntos dan independencia, la composición y monotonía dan \(g\le A_{s,r}f\Rightarrow A_{r,t}g\le A_{s,t}f\), y las constantes conmutan con el máximo. Una sola espiga racional recupera cada entrada racional del núcleo. La continuidad termina la identificación. Este cotejo es independiente de mi verificación de los pasos internos de §§47–48. Invocar directamente el Teorema 1.1 de esa fuente requeriría justificar además las marginales de una espiga a varios tiempos.

**Sugerencia editorial opcional** — En §48, líneas 226–233, explicitar el orden de las operaciones con una frase sobre la ponderación a \(W\) fijo después de la igualdad exacta. En el mismo apartado se puede mostrar la cota aditiva de las dos pérdidas para hacer visible por qué se permiten picos coincidentes. No identifiqué un cambio matemático necesario en estas secciones.
