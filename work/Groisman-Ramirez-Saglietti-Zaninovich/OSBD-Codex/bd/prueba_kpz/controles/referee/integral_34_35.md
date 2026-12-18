# Revisión adversarial de las secciones 34 y 35

15 de diciembre de 2026, Santiago de Chile. Leí el corte de las 12:16 en
`historial/articulo_20261215_1216/`. Verifiqué el manifiesto SHA-256 completo.
El PDF tiene huella `a9cb783d6507b3b254b93ae18c4de0ae164f2b4258e8c57e611c4860f261c7f1`.
Los números de línea remiten a los archivos de `sections/` de ese corte.

## Dictamen y alcance

No encontré una afirmación falsa ni una laguna sustantiva en la comparación
de las secciones 34 y 35 o en su aplicación en la 36. Reconstruí las dos
desigualdades de `eq:mass` por separado. La primera comparación se hace a
igual precio \(r\) e igual parámetro \(n\). La segunda es una cota en norma
\(L^1\) para la proyección que observa la celda inicial y su exterior.
No implica cercanía en variación total al observar el par exacto y todo
el ambiente. Ese alcance importa para el uso de la prueba exterior en la
sección 36.

Leí las secciones 1 a 33 para reconstruir las premisas, con especial
atención a 27 a 33. Mi dictamen se refiere a la comparación y a la
suficiencia de esas premisas para ella. No certifica por separado todas
las demostraciones anteriores ni los resultados sobre el paisaje
posteriores a la sección 36. No usé material interno ajeno al corte y a
las instrucciones para el revisor. Las citas a otros modelos en las
premisas examinadas atribuyen ideas. Las estimaciones y la fórmula
de inserción utilizadas en esta comparación se demuestran en el artículo.

## Qué se necesita de las premisas

* Se usa la ley de equilibrio \(\nu^r\) de la sección 3, con gradientes
  enteros y \(\eta_i=h_{i-1}-h_i\). Se toma el pasado hasta un tiempo
  determinista anterior a todas las regiones en juego, con una referencia
  vertical allí. Los relojes posteriores son ordinarios. La elección
  inferior es coherente por mínimo puntual y sustitución. El argumento de
  la sección 21 da coalescencia hacia atrás para los extremos deterministas
  de la unión de los grupos. El orden la extiende a los vencedores
  elegidos después de conocer los relojes. La separación es única, con
  posiciones posteriores vecinas. Toda referencia a acceso usa \(H\),
  conservando \(-\infty\).
* Los grupos son deterministas, no vacíos, en \([-n^2,n^2]\), separados
  por al menos \(n^{4/5}\), con premios físicos enteros arbitrarios.
  La traducción a los premios corregidos de la sección 27 es
  \(a_y^e=b_y^e-ry\). El tamaño de los premios no se usa para acotar
  la masa. La uniformidad es de las constantes sobre esos datos y
  compactos interiores de precios. No se necesita un evento común a
  todas las elecciones de premios.
* En las secciones 27 a 29 los exponentes son compatibles. Se tiene
  \(1/4<1/3<2/3<(4/5)/(2\Theta)\). El control del coste de cambiar de
  grupo se aplica antes de escoger la celda. En la segunda integración
  de la sección 28, líneas 201 a 209, hay que integrar cada probabilidad
  de inclusión respecto de su propio exterior antes de sumar las listas.
  El texto lo hace. El conteo posterior usa el mismo procedimiento en una
  ley ordinaria. En la sección 29, líneas 164 a 186, para un centro fijo
  las probabilidades condicionales relativas a un índice \(k\) sólo
  dependen de los relojes exteriores en las franjas de ese \(k\).
  Esos datos son independientes entre \(k\), aunque los exteriores
  completos no lo sean. La conclusión necesaria es la frecuencia
  simultánea de `eq:exteriors` para todo vecino de la separación,
  con \(A=2\) y \(\eta=1/100\).
* El acoplamiento de 30 y 31 ofrece éxito de masa \(p_*>0\) para dos
  exteriores admisibles. Ese número se fija antes de la profundidad
  \(\ell\) de un intento. En 31, líneas 191 a 226, las pruebas de todas
  las solicitudes se hacen antes de seleccionar una, y los relojes de
  las bandas se renuevan aun si falló la preparación. Esto conserva las
  dos leyes ordinarias. La garantía de 30, líneas 52 a 62, vale para
  **todo** relleno común que pase las dos pruebas, al cambiar la región
  de un descendiente de la separación original. El intercambio entre
  dos marcas comunes conserva las sumas de premios y las ofertas
  exteriores. Una garantía limitada al relleno original sería insuficiente.
* La sección 32 usa el signo correcto en la compensación. Para
  \(D=G'-G\) en el corte remoto, condicionado al bloque futuro y a una
  entrada independiente, la media es \(-r\) por trasladar \(H\) un sitio
  y anclar en \(H_1\). Al restar el indicador de \(\widehat X>z\), la
  integral del error de los indicadores queda acotada por
  \(\mathbb E[(V+|r|)|X-\widehat X|]\). Los premios arbitrarios no
  intervienen en esa diferencia. Con \(t=z+r\), la función
  \((X-z-r)^+-(X-z)^+ + r\mathbf1_{\{X>z\}}\) es triangular, de área
  \(r^2/2\) para ambos signos. Se debe restar esa área al pasar a los
  segundos momentos de \(X,Y\).
* En 33, el contacto estricto \(J_k\) y los filtros físicos son
  necesarios para que \(\mathcal H^\sharp_k>0\). El coste de las
  excepciones en `eq:retreat` está integrado respecto de los contactos,
  sin pérdida por volumen. La sustitución por la evolución auxiliar
  conserva la ley de los gradientes a un corte determinista e
  independiente de las ofertas futuras. La identidad se usa antes de
  multiplicar por \(\phi(X/\sqrt n)\). La lectura de \(\Pi_k\) conserva
  las opciones de espera y las tres de la marca, con el mínimo primero
  en la cara posterior y luego en la anterior. En la lectura de
  \(\mathcal H^\sharp_k\), el cambio \(a=z-X\) cancela los dos
  anclajes. Una entrada truncada aporta como máximo
  \(-10L_0+R_0+C_4 L+1\), menor que las cotas inferiores por espera
  de orden \(-C L\). Los desplazamientos alcanzan a lo sumo \(R_0+3\).
  Por ello las dos densidades son funciones exactas de los registros
  truncados. La bondad del par introducida en 34 no goza de esta
  garantía y debe quedar fuera de la densidad que se compara al final.
* Para restringir a \(\mathcal V\) en 33, líneas 125 a 144, en la cola
  de edades grandes se suman la cota de la sección 32 y
  \(O(n^2T^{-1/2})\) para la separación, con \(T=n^{D_0'}/2\).
  A edades menores que \(2n^{2/3}\), el contacto entre filas vecinas
  exige un radio de algún cono de al menos \((n^{4/5}-1)/2\).
  La cola de Poisson absorbe aquí todos los costes polinomiales, y
  también la exclusión de sitios a distancia mayor que
  \(n^{D_0'+2}/2\) en el horizonte restante. El factor \(V(h)^2\)
  del peso integrado se controla por independencia del futuro en
  cada corte fijo. Los bordes de las celdas completas caben en la
  holgura de estos tres límites. Con \(D_0'\) grande se pierde
  \(O(n^{-4})\). Así \(\mathsf P(1)=1+O(n^{-4})\) y, usando además
  la aproximación auxiliar,
  \(\mathsf M(1)=1+M+O(e^{-cL}+n^{-4})\), con \(M\le C\).

## Sección 34. Proyecciones e intervención

### Ley de observación

Para una celda fija \(C\), escribo \(\mu_C\) para la ley ordinaria de
su exterior y \(K_{C,D}\) para la ley de revelar los relojes en
\(\mathcal U_C\setminus\mathcal U_D\), conservando lo ya visto. La
medida de referencia en cada nivel es la suma disjunta de las
\(\mu_C\). Para una partición en descendientes \(D\) de un nivel
posterior y cualquier evento \(E\) del par y del ambiente,

\[
p_C(E)=\sum_{D\subset C} K_{C,D}p_D(E),\qquad
m_C(E)=\sum_{D\subset C} K_{C,D}m_D(E).
\]

Son identidades de integrales ordinarias por partición del par y
anidamiento de las regiones. En particular el núcleo verdadero bajo
\(\mathsf P^\circ\) hacia \(D\) es \(K_{C,D}p_D/p_C\) si \(p_C>0\).
No hay factor de número de hijos.

En las dos inserciones posibles la marca está en \(\mathcal U_C\).
Por Mecke dentro de esa región, \(p_C\) es la probabilidad ordinaria
condicional de que la separación pertenezca a \(C\). Una marca de la
imagen determina un único lado de llegada y un único sitio inferior
posterior, aunque dos inserciones distintas puedan contribuir en un
mismo fondo. Por eso \(p_C\le1\). El éxito del acoplamiento con dos
copias del mismo exterior admisible da \(p_C\ge p_*\) allí. La condición
\(|x|<1/8\) cabe en la celda por \(d_j/(2R)>1/4\). La misma inserción
prueba `eq:image` para eventos que se verifican después de insertar.

### Cuatro columnas y signos

Sea \(j=k+1\). Con los filtros de 33, \(D(h)\le2C_4L\). Aplicando
`eq:retreat` en tiempo \(L\) al perfil real, la masa descartada por la
condición de bondad está acotada por \(CL^2e^{-cL}\), que se absorbe
reduciendo \(c\). Es un coste integrado, pagado una sola vez.

Sean \(a=P_j-P_k\), \(b=Q_j-Q_k\). Entonces \(a<b\), y
\(a\le h_k-h_j+C_4L\), \(b\ge h_k-h_j-C_4L\). Sirve elegir \(a\) si
\(a>0\), \(b-1\) si \(b\le0\) y cero en los demás casos. Se permiten
\(a=-\infty\) y \(b=+\infty\). Esto da \(|D_*|\le2C_4L+1\).
La igualdad con \(a\) se admite por la elección inferior. Admitir la
igualdad con \(b\) permitiría que también el segundo grupo eligiera \(k\).

El primer cuarto eleva a \(k\) por encima de su valor viejo en más de
\((4C_4+10)L\) si \(C_8>C_6+4C_4+10\). Los sitios silenciosos y \(j\)
parten a lo sumo de \(h_k(u)+2C_4L\). El segundo cuarto produce una
copia estricta de \(k\) a \(j\). Si \(D_*<0\), las dos permanencias en
\(j\) le dan ventaja dos y la siguiente marca de \(k\) copia
estrictamente a \(j\). Los \(|D_*|\) incrementos finales dejan
\(h'_k-h'_j=D_*\). Ambas alturas superan sus déficits anteriores. Nadie
más puede mejorar, porque cualquier salida de los dos sitios centrales
necesitaría una marca en una columna silenciosa. Las prolongaciones
desde \(k,j\) no pueden reunirse después de \(u\), pues el intercambio
de sufijos implicaría \(P_j+Q_k\ge P_k+Q_j\). La última copia indicada
es por tanto la separación, con sitio inferior \(k\) incluso cuando la
marca cae en \(k\).

Para una pieza de longitud \(\alpha L\), \(\alpha\ge1/8\), y una cuenta
\(m\le C L\), la fórmula de Poisson y \(m!\le m^m\) dan una probabilidad
\(\ge e^{-C'L}\), incluyendo por separado \(m=0\). Se multiplican
sólo un número fijo de factores. Los márgenes espaciales y temporales
de todas las regiones crecen como potencias de \(n\) y cubren el
desplazamiento de las cuatro columnas durante \(L\le\log n\).

### Uniformidad, frecuencia y masa singular

Fijados \(C,(k,u)\), la renovación sin restricciones conserva la ley
ordinaria dado el exterior. El patrón pedido depende del fondo viejo
por \(D_*\), pero sólo se usa su probabilidad inferior dada esa
realización. Tras quitar la condición de éxito se integra, para todos
los pares, la misma ley condicional. En cada imagen

\[
\sum_k\int\mathbf1_{\{\text{separación en }k\text{ durante }[u-L,u]\}}
\,du\le L .
\]

Así \(m_{g,C}\le1+C L^3 e^{C_9L}\). No se necesita que la nueva
separación caiga en \(C\). Al repetir en todo el volumen sin condicionar
se conservan todos los exteriores del par ensayado. Su tiempo queda a
distancia \(\le L\) de la nueva separación y el sitio inferior es el
mismo. La falla \(\mathcal B\) implica en la imagen la falla simultánea
de 29 con \(A=2\). Al integrar primero el indicador anterior aparece
\(L\) y queda el factor \(O(n^{-\kappa_F})\). Esto explica ambas
estimaciones de `eq:massfrequency` sin aplicar la frecuencia ordinaria
condicionada a la trayectoria.

Para la truncación sea \(\tau\) el primer nivel admisible desde
\(b_0=\lfloor J/2\rfloor\). Para todo conjunto \(B\) observado en
\(b_0\), se tiene

\[
\mathsf M_g(B,\tau\le J)
\le A_n\sum_{a=b_0}^J\mathsf P(B,\tau=a)
\le A_n\mathsf P(B).
\]

El primer paso es lícito porque cada sumando es observado al nivel
\(a\). Si no se para, falló la frecuencia. Tomando \(B=\{m_D>A_np_D\}\)
en la suma disjunta se obtiene el error de `eq:ratioerror` con
\(\mathsf M-\mathsf M_g\) sin multiplicar por \(A_n\). También se cubre
\(p_D=0<m_D\). Ninguna equivalencia global de las medidas se presupone.

## Sección 35. Anillos, intentos y cocientes

### Pruebas y borrado de una marca

Un hijo desplaza su centro temporal \(q_h/4\) en unidades del padre.
Cada pieza de la diferencia tiene longitud entre \(3q_h/4\) y
\(5q_h/4\). La pieza final tiene longitud \(4q_H\). Sobre una realización
ordinaria completada en toda la recta, la sección 18 con
\(V\le q_h^{-\theta/8}\), \(\Delta\le5q_h\), da error
\(Cq_h^{5\theta/8}\) y descuento \(k5^{-\theta}q_h^{-\theta}\).
Aplicando los dos signos a una conexión se obtiene diámetro
\(Cq_h^{13\theta/8}\). Para \(h\) grande hay margen para dividir las
tolerancias por diez y llegar a todos los sitios de radio \(3/2\).
La probabilidad de fallo es \(C_p q_h^p\) para cualquier \(p\), eligiendo
orden de momento mayor que \(8p/\theta\). El nivel mínimo para las
desigualdades deterministas no depende del orden del momento.

Estas pruebas sólo leen relojes dentro del radio dos del padre. Su ley
ordinaria no cambia dado el exterior del padre. Tras borrar una marca
la cota superior vale por inclusión de listas. Para la conexión hacia
un sitio de radio uno, se retrocede primero hasta la cara posterior de
la marca. El sitio alcanzado está en radio \(1+q_h^\theta/10<3/2\).
Se conecta a ese sitio por la cara anterior y se espera a través de la
marca borrada. Se suman dos errores y dos diámetros con holgura. El
argumento incluye porciones vacías. Por contraposición, una falla
del fondo en la integral de \(p_C\) fuerza en la imagen una falla
reforzada para algún descendiente. El número de piezas posibles a
nivel \(s\) es \(O(2^{(1+2\Theta)(s+1)})\). Con \(p>A+1+2\Theta\)
resulta \(p_C(F_{\ge h})\le C_A2^{-Ah}\).

Para \(m_C(F_H)\) se fija el par antes de integrar. La densidad es
\(\le2+CL^2\) y el volumen del padre es \(O(SR_S)\). Como
\(S\le n^{1/3}\) y \(R_S\le C S^{2\Theta}\), el coste \(n^3\) es
holgado. La cota se usa una sola vez al final de un intento largo.

Si todas las piezas desde \(\ell\) pasan, los errores se suman a
\(Cq_\ell^{\theta/2}\le q_\ell^{\theta/4}\), los diámetros de las
conexiones a \(Cq_\ell^\theta\le q_\ell^{\theta/2}<1/2\). Desde radio
\(1/2\) cada nueva consulta hacia atrás queda en radio uno. Por
subaditividad del diámetro y el mínimo descuento, se obtienen las dos
pruebas de 30 para **la primera región cambiada**.

### Preservación de las marginales

La traslación entre padres usa un número entero de sitios y respeta
las grillas más finas. Al iniciar un intento, la ley ordinaria de
revelar hasta \(D_\ell\) y tener allí la separación pesa
\(K_{C,D_\ell}p_{D_\ell}\). En la proyección, borrar la marca no cambia
nada visible. Esta ley está dominada por el núcleo verdadero porque
\(p_C\le1\). Exigir el éxito de las dos referencias sólo reduce esa
submedida. El certificado puede conservarse como dato auxiliar de la
historia. No se vuelve a usar la ley de la parte oculta condicionada
a conseguirlo.

En una prolongación, los anillos ya vistos se conservan. El resto de
\(\mathcal U_{D_\ell}\) se rellena en común. La franja en radio dos
fuera de esa región ya era común por el margen temporal de 30. En
\(F_{\ge h}^c\) se aplican 30 y la lectura de 33 a todo par de \(D_h\),
aunque ya no se encuentre allí la separación original. Por lo tanto
la submasa común es

\[
b_h=p_{D_h}^{(i)}-p_{D_h}^{(i)}(F_{\ge h}),\qquad i=1,2 .
\]

Proyectar la submedida común y dividir por \(\max_i p_{D_h}^{(i)}\)
la deja por debajo de ambos núcleos verdaderos. La pieza de nivel \(h\)
es visible al próximo paso si \(h<H\). No hay obligación de aprobar las
piezas ocultas en la nueva realización. En todo paso se completa la
submedida con el producto de los residuos dividido por su masa común
si es positiva.

Para precisar la dependencia adaptativa, sea \(T_{a,b}\) el núcleo
verdadero entre niveles y \(g\) una función acotada del estado final.
Si el nivel actual es \(a\) y se elige \(b\) antes del próximo sorteo,
la esperanza condicional conjunta de \(T_{b,b_0}g\) en una marginal
es \(T_{a,b}T_{b,b_0}g=T_{a,b_0}g\). Hay a lo sumo \(b_0\) transiciones.
De aquí sale incluso la ley final de cada marginal dadas las dos
observaciones iniciales. Los estados omitidos al saltar niveles se
reconstruyen de la celda y el exterior finales. Esto permite usar la
frecuencia para cada marginal.

### Cancelaciones y duración

En una historia fija al comienzo de un intento, la subley que sigue
activa hasta la edad \(h\) queda dominada en cada marginal por
\(T_{a,a+h}\). Se prueba por inducción, aplicando en cada paso la
dominación del subnúcleo condicional a toda la historia. Así, para
\(v_D=p_D(F_{\ge h})\) o, sólo a edad \(H\), \(v_D=m_D(F_H)\),

\[
\mathbb E\!\left[
\mathbf1_{\{\text{activo a edad }h\}}\frac{v_D}{p_D}
\ \middle|\ \text{historia al comenzar}\right]
\le \frac{1}{p_C}\sum_{D\subset C}K_{C,D}
       \bigl(\mathbf1_{\{p_D>0\}}v_D\bigr)
\le \frac{1}{p_C}\sum_{D\subset C}K_{C,D}v_D.
\]

El evento en \(v_D\) usa las unidades de ese padre, ya fijado. El
último miembro es la masa de la falla en el padre dividida por \(p_C\).
Para \(m_D\) puede haber desigualdad estricta al agregar estados de
masa \(p_D=0\). No hay una cota uniforme pequeña para cada cociente
por separado. Basta pensar en dos hijos de masas \(1-\delta,\delta\)
y un fallo seguro en el segundo.

La primera cancelación da \(2C_A p_*^{-1}2^{-Ah}\) para la falla de
duración \(h+1\). Con \(A=2\), se escoge \(\ell\) para que la cola
sume menos de \(p_*/4\). La falla inicial cuesta a lo sumo \(1-p_*\).
La serie ponderada es continua en \(t=0\), por lo que el momento
exponencial restringido a falla es \(\le1-p_*/2\) para algún \(t>0\).
Si en \(b_0\) no hay intento activo de edad \(\ge J/8\), en ausencia de
fallas de frecuencia las duraciones de los intentos fallidos suman
como mínimo

\[
\lfloor J/2\rfloor-2\eta(J+1)-\ell-J/8\ \ge J/4
\]

para \(J\) grande. Se itera la cota exponencial antes de imponer la
frecuencia y se suma sobre el número de intentos fallidos. Resulta
\(O(n^{-\kappa_F}+e^{-tJ/4})\), independiente de \(L\).

### El cociente final

Si \(p_1\ge p_2>0\), el cambio de numerador a denominador \(p_1\)
cuesta \(|m_1-m_2|/p_1\). Para el segundo cambio, con \(x=m_2/p_2\)
y \(a=p_2/p_1\), se usa
\(\min(A_n,ax)\ge a\min(A_n,x)\). El coste es a lo sumo \(A_n(1-a)\).
Los dos pesos coinciden fuera de \(F_H\). Por ello

\[
|f_1-f_2|\le(1+A_n)\sum_{i=1}^2 m_i(F_H)/p_i .
\]

Aplicando la segunda cancelación y sumando sobre los a lo sumo \(J\)
posibles comienzos se reproduce `eq:ratioagreement`. Los demás casos
cuestan \(A_n O(n^{-\kappa_P})\). Con \(L=\epsilon\log n\) basta
\(0<\epsilon<1\), \(C_{10}\epsilon<\min(\kappa_F,\kappa_P)/4\).
Como \(J\ge(\log_2 n)/13\) eventualmente, sirve cualquier
\(A>104(4+C_{10}\epsilon)\) para la pieza final. Este aumento del
orden de momento no modifica la probabilidad de iniciar un intento.

Por el error de truncación, la media de \(f\) bajo \(\mathsf P^\circ\)
difiere de \(\lambda\) en una potencia negativa de \(n\). Esto ya da
la comparación de las dos \(\lambda\). Para la comparación de
proyecciones se toman dos copias con idénticos datos y **estados
iniciales independientes**. Condicionando a ambos estados, la
propiedad anterior de los núcleos y Jensen controlan la diferencia
de las dos esperanzas \(\bar f\). Promediando la segunda se controla
\(\mathbb E_{\mathsf P^\circ}|\bar f-\lambda|\). Al proyectar
\(f\,d\mathsf P\) hacia el inicio se obtiene \(\bar f p_C\).
El resto proyectado es no negativo porque lo era a nivel \(b_0\),
y su masa total ya fue acotada. Esto prueba la segunda afirmación
de `eq:mass` incluso si una celda inicial tiene \(p_C=0\).

## Aplicación en la sección 36

La comparación a parámetro \(n=m\) incluye pares de sitios a distancias
\(m,2m,2^{\lceil\log_2m\rceil}\), todas admisibles para \(m\ge2\).
La suma diádica de errores converge uniformemente. Para grupos generales
se compara a distancia \(\lceil n\rceil\). Así se obtiene el límite
común \(M_\infty(r)\) con error de potencia.

El test \(\Phi=\phi(X/\sqrt n)\) no es exterior. Se elimina toda la
franja temporal, en la recta completa, para construir \(\Phi_C\).
Los posibles orígenes en la cara superior de los conos de todos los
terminales están en una caja polinomial salvo error menor que toda
potencia inversa. Para cada uno se comparan listas de longitud
\(\le C S\) con la oscilación inicial en ese radio. Las secciones 1
y 5 dan ganancia \(\le C'S\) salvo igual tipo de error, simultáneamente
para las celdas deterministas. Los dos máximos cambian a lo sumo en
esa cantidad. El fallo sigue siendo despreciable bajo las dos medidas
porque \(2+CL^2\) y el volumen tienen crecimiento polinomial. En el
éxito se usa la masa total acotada, dando \(O(S/\sqrt n)=O(n^{-1/6})\).
Al reinsertar la marca para \(\mathsf P(\Phi)\), la variación de altura
en el corte es \(O(\log n)\) salvo una potencia inversa arbitrariamente
alta, pagada a par fijo antes de integrar. Los máximos posteriores son
contractivos. Por unicidad de la separación la parte buena cuesta
\(O(\log n/\sqrt n)\) y perder la restricción de volumen cuesta
\(O(n^{-4})\).

Resulta la respuesta con coeficiente \(M_\infty-r^2/2\). Para los sitios
\(0,m\) con premios nulos, \(X=-mr-S_m^r\), \(Y=-mr-S_{m+1}^r\), por lo que
\(\operatorname{Var}S_{m+1}^r-\operatorname{Var}S_m^r
=2M_m(r)-r^2=\gamma_0+2\sum_{j=1}^m\gamma_j\).
La suma de errores da la aproximación de la varianza por sitio.
Las dos cotas de 13 impiden degeneración o divergencia. Por orden de
las leyes, con \(m=\lfloor1/\delta\rfloor\) y \(\delta=|r-r'|\),
la diferencia de sumas centradas divididas por \(\sqrt m\) tiene
norma uno \(\le2\delta\sqrt m\) y norma cuatro acotada. Interpolar da
norma dos \(O(\delta^{1/6})\), suficiente para la continuidad enunciada
con \(d_0<1/6\). La simetría se sigue por reflexión. No se divide por
la velocidad ni se requiere sumabilidad absoluta de las covarianzas.

## Controles finitos y sugerencias de exposición

Comprobé en memoria 325.875 combinaciones del mecanismo de copia.
Las cuatro alturas iniciales recorrieron \([-2,2]\cap\mathbb Z\),
con \(h_k(u)=0\), \(h_j(u)\in[-4,4]\) y las dos alturas iniciales
centrales a lo sumo sus valores finales originales. Usé \(P_k=Q_j=0\),
\(a\in\{-\infty\}\cup[-9,8]\), \(b\in[-8,9]\cup\{+\infty\}\) enteros
cuando finitos, reteniendo \(a<b\), \(a+h_j(u)\le4\),
\(-b\le h_j(u)+4\). Se dieron 64 marcas iniciales en \(k\) y luego
la secuencia de 34. Verifiqué el predecesor inferior, la última copia,
la diferencia exacta y las dos preferencias, incluidos 18.750 casos
con un solo entero permitido. También comprobé la desigualdad truncada
en 54.080 casos racionales con \(p_i\in\{1,\ldots,8\}\),
\(m_i\in\{0,\ldots,12\}\), \(A\in\{1,\ldots,5\}\). Es una prueba
algebraica finita con denominadores positivos arbitrarios. Las cotas
uniformes se deducen de los argumentos anteriores.

Sugiero como mejora de exposición escribir la fórmula de cancelación
con \(\mathbf1_{\{p_D>0\}}\) en 35, líneas 190 a 206 y 264 a 268,
y puntualizar que los certificados conservados son datos auxiliares
del acoplamiento. Para la mensurabilidad basta usar como certificado
el evento constructivo de 31 y las observaciones proyectadas. Se evita
así definir un evento nuevo por cuantificación sobre todos los
rellenos posibles. Ninguna de estas aclaraciones requiere cambiar el
enunciado o introducir una hipótesis.
