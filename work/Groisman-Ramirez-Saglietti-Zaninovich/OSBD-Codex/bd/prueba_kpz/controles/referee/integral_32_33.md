# Dictamen independiente sobre las secciones 32 y 33 de BD bilateral

15 de diciembre de 2026, Santiago de Chile. Lectura de la copia congelada `articulo_20261215_1216`. Verifiqué las 57 entradas de `SHA256.txt`, incluido el PDF. Los archivos de las dos secciones tienen SHA-256 `b1ba28afd70cca60de52282883861dd74a273c03482b54c69f9860d338ceb75b` y `5b1e6a790f8db47d6ba570a27157a58edfa6c65d5e2c9fcdc4abb1bafa0dd0cb`. Los números de línea de este informe remiten al LaTeX de esa copia.

## Veredicto y alcance

**No encontré una afirmación falsa ni una laguna sustantiva en los dos capítulos revisados.** Reconstruí (32.1)–(32.8), (33.1)–(33.9) y el lema 33.1. La contribución que se debe descontar al pasar de la respuesta positiva a la diferencia de segundas potencias es \(r^2/2\). Para el corte remoto obtengo la cota explícita \(C n^2 T^{-1/10}\). La lectura con truncación es exacta, incluso al suprimir una fila central en el máximo. El precio de los descartes se paga en las integrales indicadas.

Mi dictamen se refiere a la implicación a partir de las siguientes entradas del propio artículo. Revisé sus hipótesis en los puntos de aplicación y reconstruí la extensión del conteo de orígenes que exige el perfil inclinado. La revisión de las secciones 32–33 no certifica por sí sola todas las pruebas anteriores ni el teorema del paisaje.

| Entrada | Uso comprobado |
|---|---|
| §§1, 3 y 5 | Composición con \(H\), Monge, conos finitos, Mecke, conservación de la media, ley estacionaria entera, acoplamiento desde el pasado y cola de la envolvente |
| §§6, 11–13 | Identidad local, contactos con uno u otro déficit, cota espacial de momentos |
| §§18 y 21 | \(R_T=B_T^2\gtrsim T^{1/2}\), localización y número de orígenes extremos, coherencia de los caminos |
| §§24, 27 y 29–31 | Centrado físico, separación de dos ganadores inferiores, celdas, salto de consulta, igualdad de registros tras un cambio permitido |
| §§34–37 | Uso de las dos densidades, comparación de sus proyecciones, compresibilidad y orientación del reemplazo gaussiano |

En §32 la referencia a *Planar* indica la procedencia de una estrategia. Contrasté el [texto fuente archivado el 13 de diciembre a las 14:53 UTC](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex), en particular la comparación de grupos y el intercambio de exteriores. El texto de BD desarrolla sus propias identidades. No hace falta trasladar un teorema de mínimos en un medio de aristas a estos máximos con relojes.

### Ley y cuantificadores

Trabajo bajo la ley ordinaria con pendientes \(\eta_i=h_{i-1}-h_i\) de ley \(\nu^r\), media \(r\), independientes de los relojes posteriores a cada corte determinista. Una altura absoluta se fija en el extremo inicial de un horizonte finito. En los argumentos que sólo leen diferencias se puede restar una constante común. En los que comparan dos instantes hay que conservar la misma referencia. El tiempo real avanza de \(-T\) a 0. Una marca se asigna al pasado del corte inmediatamente posterior. Los accesos imposibles tienen oferta \(-\infty\).

Los grupos no vacíos y los premios físicos enteros se fijan antes de observar los relojes. Se admite \(\max A+n^{4/5}\le\min B'\) dentro de \([-n^2,n^2]\). Las constantes se eligen para un compacto de precios interiores, permitiendo una ampliación fija. La uniformidad en grupos, premios y precios significa que valen las mismas cotas para cada elección determinista. No se toma un supremo aleatorio sobre decisiones basadas en el medio. En particular se admite \(r=0\).

## 1. El signo y la cancelación local

Tomé las dos ofertas futuras \(p=P\), \(q=Q-z\) y omití precios enteros al integrar, como en §32. Si una fila de la derecha precediera a una de la izquierda, cruzar los caminos hacia los terminales que realizan sus máximos daría la desigualdad contraria a la preferencia estricta de la segunda fila. Las recompensas permanecen con los terminales. Así las clases están ordenadas aunque falten filas. La actualización adjunta de una oferta de grupo es la misma que para una oferta individual, pues los máximos conmutan.

En el cruce de una marca de columna \(i\), con \(h,p,q\) del fondo al que se quitó la marca, el cambio de lectura es
\[
 R(U_i h,p,q)-R(h,U_i^*p,U_i^*q).
\]
La primera lectura es posterior. El adjunto eleva en uno la oferta propia y comunica su valor **anterior** a cada vecino. El máximo final de la evolución con hueco es \(F+(G^+-F-z)^+\). Del signo de la pendiente sale \(\mathbb E(G^+-G)=-r\), aplicando traslación a todo el perfil del grupo y restando el valor en un sitio fijo. Por ello \(Y=G^+-F+r\).

Para verificar (6.3) resté \(R\) a cada lectura antes de reagrupar. A la izquierda de \(k\) cancelan la actualización de columna \(i\) y el adjunto de fila \(i\). A la derecha de \(j=k+1\) cancelan la de \(i+1\) y el adjunto de \(i\). Una fila vacía receptora hereda la clase de la emisora, una emisora vacía no interviene. Con una sola clase todo se cancela. Con dos clases quedan, en la notación de §6, tres lecturas directas \(\max(R,A'),R,\max(R,B')\) y dos adjuntas. Después de restar los valores iniciales queda
\[
 \max(R,A')+\max(R,B')-R^*_k-R^*_j.
\]
Si \(e>f\), los dos adjuntos valen \(\max(R_{\ne j},A')\) y \(\max(R,B)\). Su resta da
\[
 (w+f-\max(R_{\ne j},A'))^+ +(y+f-\max(R,B))^+ .
\]
Si \(e\le f\), valen \(\max(R,A)\) y \(\max(R_{\ne k},B')\), y se obtiene
\[
 (x+e-\max(R_{\ne k},B'))^+ +(y+e-\max(R,A))^+ .
\]
La igualdad de precios utiliza el desempate a la derecha de §6. Si \(j\) está vacía, \(f=-\infty\) y el resultado es cero. Es esencial que la cancelación con el corrimiento de índices se haga después de sustraer \(R\). No hay resta de dos sumas infinitas de lecturas brutas. En un horizonte acotado sólo interviene la unión de los conos de los terminales, con sus vecinos para las lecturas desplazadas y las actualizaciones. Al insertar la marca, las variaciones quedan dominadas por las oscilaciones de las alturas en una ampliación finita de esos conos y los cambios de oferta. Restado un ancla fija hay integrabilidad para cada conjunto finito de premios por (1.2), §5 e independencia al corte determinista. La fórmula de Mecke aplicada a las variaciones da (32.7).

Una contribución positiva exige \(P_k,Q_j\) finitos y \(P_k+Q_j>P_j+Q_k\). En la primera columna de (6.3) se tiene \(R=w+f>y+e\) o \(R=x+e>y+f\), según el caso. En la segunda, \(y+\min(e,f)>R\ge\max(x+e,w+f)\). De aquí salen (6.4) y la localización de precio que usa §33.

## 2. Alineación y olvido del perfil inicial

### Inclinación de un equilibrio

La proposición de §21, leída literalmente, sólo enuncia la cota para una recta de cualquier edad y para el equilibrio del precio correspondiente. La entrada \(H^*_i=H_i+\delta i\) no tiene por qué tener la ley \(\nu^{r-\delta}\). Las líneas 30–41 de §32 señalan correctamente cómo extender la prueba. En unidades del precio \(r'=r-\delta\), con \(i_0\) el sitio de referencia de §21,
\[
 H_i^*-H_{i_0}^*+r'(i-i_0)=H_i-H_{i_0}+r(i-i_0).
\]
En los anillos de radio \(2^lR_T(r')\), (13.1) da norma \(L^p\) a lo sumo \(C_p2^{l/2}\) después de dividir por \(B_T(r')\). Dividir además por \(2^{3l/4}\) y sumar da la variable del control de crecimiento de §21. El perfil es independiente de la losa. La comparación con un sitio fijo y el descuento por diámetro se aplican sin cambios. Para \(a=k^{1/4}\) la probabilidad de que alguna óptima escape al tubo o cobre menos de \(-a B_T\) es a lo sumo \(C_p k^{-p/4}\). Si hay \(k\) orígenes distintos dentro del tubo, las óptimas inferiores elegidas son ordenadas y no comparten marcas. El conteo de §21 agrega \(C\exp(-c k^{3/2})\). Basta \(k\le 1+\lfloor R_T\rfloor\), luego el paso \(T/\lceil\sqrt k\rceil\) supera el umbral para \(T\) grande. La suma con \(p>4\) acota la media del número de orígenes. Orden y estacionariedad espacial dan \(C/R_T\le CT^{-1/2}\) por arista.

### Escaleras y acceso

Sea \(a=\lceil z\rceil+2\), \(L=\lfloor T^{1/4}\rfloor\). Para cada signo las pendientes de la perturbación lineal y de la base están ordenadas. Su distancia media después de la evolución es \(a/L\) por conservación de las medias. Cada escalera se aparta de la recta en un intervalo de longitud \(a\), y esta cota se conserva al maximizar. En un tramo de origen inferior fijo \(i\) para la recta, la diferencia de salidas escalera menos recta es el máximo de dos funciones, decreciente y creciente en sentido amplio, al separar los orígenes en \(\ell\le i\) y \(\ell\ge i\). Monge vale también con \(-\infty\) porque la referencia \(K_i\) es finita en todo el tramo. La variación total es a lo sumo \(2a\) por tramo y \(a\) por transición.

En \(M\) aristas la media de esa variación por fase es a lo sumo \(2a+CMa T^{-1/2}\). La **suma** en fases es invariante bajo traslación, pues las fases se permutan salvo constantes verticales. Dividir por \(M\) y hacerlo crecer da \(CLaT^{-1/2}\le Ca/L\) para la suma en una sola arista. Se agrega la distancia entre recta y base una sola vez. Las pendientes de cada escalera y de la base son enteras. El máximo sobre fases detecta cualquier cambio de pendiente con costo unitario. Junto con el cambio de origen de la base resulta el error \(Cm(1+z)T^{-1/4}\).

Si un candidato a distancia de valor \(\le z\) tiene \(i>i_0\), un salto ascendente en \(i\) impide que un origen menor alcance su ganancia. La ganancia de salida es constante en el intervalo. Un ganador \(i'\ge i\) en el extremo izquierdo cruza a un ganador \(i_0\) en el extremo derecho. Hay acceso de ambos a todo el intervalo por cruce y por intervalos de acceso hacia adelante. El acceso hacia atrás da lo mismo para \(i\). La diferencia de núcleo respecto del extremo izquierdo crece en el origen. En \(i_0\) es la diferencia de alturas ordinarias, en \(i'\) queda acotada por arriba por la misma diferencia. Queda forzada la igualdad intermedia. Para \(i<i_0\) se pone el escalón descendente después de \(i\) y se trabaja desde el extremo derecho.

### Segundo equilibrio

En un bloque de \(m\) aristas el fallo de origen común del primer perfil cuesta \(CmT^{-1/2}\). En éxito la variación de la diferencia de las dos salidas cuesta a lo sumo dos veces su oscilación. Cada salida centrada aporta \(O(\sqrt m)\) en media por (13.1), sin exigir independencia tras la evolución. En fallo se aplica Cauchy–Schwarz por arista con el segundo momento de §5. Dividir por \(m\) da \(C(m^{-1/2}+\sqrt m\,T^{-1/4})\). La elección \(m=\lceil T^{1/4}\rceil\) demuestra (32.2).

## 3. El corte remoto y las dos integraciones de masa infinita

Sea \(D=G'-G\) con \(G'=\max_i(H_{i+1}+Q_i)\), y sea \(V\) uno más que el mayor salto absoluto de \(H\) en las filas viables. Entonces \(|D|\le V\). Escribo
\[
 R_z(-T)=F+(X-z)^+ +D\,\mathbf1_{\{X>z\}}+e_T(z).
\]
Reemplazar alturas sólo a la derecha cambia la lectura a lo sumo en \(V\). Si \(X>z+2V\), toda ganadora de \(G'\) queda a déficit \(\le2V\) de \(G\), pertenece a la derecha y supera a cualquier oferta de la izquierda. Si \(X<z-2V\), la ganadora de \(F\) queda a la izquierda y prevalece. Esto prueba
\[
 |e_T(z)|\le2V\mathbf1_{\{|X-z|\le2V\}} .
\]

En la alineación con tolerancia \(4V\), cualquier fila que esté a déficit \(\le4V\) en un grupo lo está para el terminal que realiza su oferta. Por tanto \(K_i(y)-h_y(0)\) es constante en todos los terminales y \(Q_i-P_i=X\). Si \(X>z\), las ganadoras de \(G'\) son de la derecha y una rival de la izquierda que las alcance tendría déficit \(\le V\) en \(F\), lo que la obliga a pertenecer también a la derecha. Si \(X<z\), la ganadora de \(F\) permanece y una rival de la derecha tendría déficit \(\le V\) en \(G\). Así \(e_T=0\) salvo en el precio \(X\).

El umbral aleatorio se maneja **antes** de aplicar el lema. Las filas viables están en la unión de los conos hacia atrás desde \([-n^2,n^2]\), independiente de los gradientes en el corte. Para \(T\ge(n+2)^2\) su número medio es \(O(T+n^2)\), incluso usando sólo los dos terminales extremos para acotar los extremos de la unión por orden del acceso. También serviría el producto del número de terminales por \(1+2T\). La cola del gradiente y una unión dan, con \(b=C_1\log T\) suficientemente grande,
\[
 \mathbb E[V^2\mathbf1_{\{V>b\}}]\le C T^{-6}.
\]
Con (32.1) a nivel \(4b\) resulta
\[
 \int_{\mathbb R}\mathbb E |e_T(z)|\,dz
 \le C T^{-6}+C n^2(1+\log T)^3 T^{-1/4}.
\]

La otra cancelación requiere la segunda entrada \(\widehat H\) independiente de \(H\) y de la losa. Dadas \(\widehat H\) y la losa, \(Q\) es fijo y el perfil \((H_{i+1}-H_1)_i\) tiene la ley de \((H_i-H_0)_i\). Al sacar \(H_1-H_0\) fuera del máximo queda
\[
 \mathbb E[D\mid \widehat H,\text{losa}]=-r .
\]
No se necesita independencia de \(H_1-H_0\) y el perfil trasladado. En general sería injustificado condicionar esa igualdad en \(X\). Para cada precio se puede restar el indicador del contraste \(\widehat X\) de la segunda entrada. Sólo después se integra,
\[
 \begin{aligned}
 \int_{\mathbb R}\left|\mathbb E[(D+r)\mathbf1_{\{X>z\}}]\right|\,dz
 &\le \mathbb E[(V+|r|)|X-\widehat X|]\\
 &\le C n^2\big[(1+\log T)T^{-1/8}+T^{-3}\big].
 \end{aligned}
\]
En efecto cada diferencia entre máximos de las dos salidas, para premios comunes, está entre el mínimo y el máximo de la diferencia de perfiles. Al restar los dos grupos queda a lo sumo la oscilación de esa diferencia, acotada por la suma de las discrepancias absolutas de gradientes. Su primera norma es \(O(n^2T^{-1/8})\) por (32.2), su segunda \(O(n^2)\) por §5. Se parte en \(V\le b\) y su complemento. Integrar separadamente los dos indicadores sobre toda la recta daría dos infinitos.

Llamo \(A_T(z)\) al lado izquierdo de (32.7) y \(A_\infty(z)\) al lado derecho propuesto en (32.4). Lo anterior da
\[
 A_T(z)-A_\infty(z)
 =-\mathbb E\, e_T(z)-\mathbb E[(D+r)\mathbf1_{\{X>z\}}],
 \qquad
 \|A_T-A_\infty\|_1\le C n^2 T^{-1/10}.
\]
Este exponente es holgado y uniforme. Queda verificar la integrabilidad de \(A_\infty\) sin separar dos partes positivas no integrables en el precio. Poniendo \(t=z+r\) y
\[
 b_t(x)=(x-t)^+-(x-t)\mathbf1_{\{t<0\}},
\]
se tiene \(b_t(x)\ge0\), \(\int b_t(x)\,dt=x^2/2\). Por igualdad de medias se puede emplear \(\mathbb E[b_t(Y)-b_t(X)]\) al precio común. Cada segundo momento es finito a datos fijos, aunque puede crecer con los premios. Además aparece la esperanza de
\[
 (X-z-r)^+-(X-z)^++r\mathbf1_{\{X>z\}}.
\]
Para ambos signos de \(r\), salvo extremos, esta función es \(|t-X|\) entre \(X\) y \(X+r\), y cero fuera. Tiene área \(r^2/2\) y momento absoluto respecto de \(X\) igual a \(|r|^3/3\). Esto justifica la integrabilidad. La monotonía de \(A_T\) en \(T\) identifica el límite casi en todo precio y la cola de la masa con la norma anterior por Tonelli. Al despejar la diferencia al precio común se resta el triángulo. El error de probarlo contra \(\phi(t/s)\) usando \(\phi(X/s)\) es a lo sumo \(|r|^3\operatorname{Lip}(\phi)/(3s)\). En particular
\[
 \tfrac12\mathbb E[Y^2-X^2]=M-\tfrac12 r^2 .
\]
No deduje de la positividad de \(A_\infty\) que la diferencia de partes positivas a precio común sea positiva punto a punto. En \(r=0\) desaparece la corrección.

## 4. Contactos y elección de la referencia

En (33.1) la medida \(\Lambda\) incluye \(\mathbf1_{J_k}\), cuenta sitios e integra tiempos. No tiene por qué tener masa total finita. Para los dos primeros renglones tomo una recta a precio \(r\) desde un instante determinista que retrocede. Su peso de §11 vale uno, su normalización vale uno y satisface la banda inicial. A cada par fijo de cortes las pendientes convergen en probabilidad sobre ventanas finitas por §3. En una ventana que contiene los soportes de \(P,Q\) y sus corrimientos, el déficit es función continua de las diferencias finitas de altura. El evento \(B_k>x\) admite testigo finito. Primero se fija esa ventana, con holgura uno en el déficit, luego se aumenta y se usa Fatou sobre tiempo y sitio. Si hay un rezago se omiten al principio los cortes cuya historia todavía es demasiado corta. De esta manera se usan los dos déficits en el dominio preciso de la proposición de §11.

Para el tercer renglón sean \(a=2^l\lceil C_1t\rceil\) las cotas de longitud al sitio \(k\), con longitud \(>a/2\) cuando \(l>0\), y \(b\le B_k(u-t)<b+1\). Con las **mismas** ofertas del futuro de \(u\), al retirar el intervalo \((u-t,u]\) el máximo sin restar la referencia sólo puede disminuir por espera. La referencia para ambos déficits es \(h_k\). Su ganancia está acotada por \(Ca+b+1\) usando el desplazamiento máximo de una lista y la envolvente. Por tanto el déficit en el perfil temprano es \(\le z+Ca+b+1\). Esta condición y la clase de \(b\) son medibles en los dos exteriores. A cada corte fijo el perfil temprano tiene la ley de cada perfil estacionario e independencia de las ofertas futuras. De ahí la cota integrada
\[
 Cw(z+Ca+b+2)e^{-cb}
\]
con el segundo renglón en rezago cero, tomando \(x=b-1/2\) si \(b\ge1\) y el primero si \(b=0\). Condicionalmente a los exteriores el costo conjunto de \(E\) y la clase de longitud es \(\le\sqrt{\delta}\) en la inicial y \(\le C\sqrt{\delta}\,e^{-ca}\) en las demás. Basta la media geométrica de dos cotas y no se requiere independencia de esos sucesos. La submultiplicatividad y \(\log w(x)=o(x)\) permiten las sumas en \(a,b\). Para \(z\le C_0t\) el mismo argumento absorbe los factores \(w\) contra las colas exponenciales de la longitud excesiva y \(B_k(u-t)>t\). Se obtiene (33.2).

En (33.3) vale \(e=P_k,\ f=Q_j-z\), y si la respuesta en \(k\) es positiva la clasificación usa \(v_{\iota_k(i)}\) en cada fila viable. Entonces
\[
 \left|(R-e)-(v_k+D'(v))\right|\le |f-e|.
\]
En efecto, se cambia la normalización de la segunda lista de \(P_k\) a \(Q_j-z\) en un máximo con la primera lista. De (6.4) se deduce (33.3) con \(V=1+\max_{k\le i\le k+3}|v_i-v_{i-1}|\). Tanto el ancho de los precios posibles como el alto de \(\Gamma_k\) son \(\le CV\). Para \(v=h\), \(V\le C(1+B_k(u))\) comparando cada sitio con \(k\). La clase \(l\le V<l+1\) se paga con
\[
 C(l+1)^2w(C'(l+1))e^{-cl}.
\]
Sumar desde cero o desde \(\lfloor L\rfloor\) prueba (33.4) sin una cota del volumen total de \(\Lambda\).

## 5. La marca de separación y el volumen

Por las elecciones inferiores coherentes de §§21 y 27, los dos caminos a los grupos coinciden en el pasado hasta la marca en que salen por vecinos \(k,j=k+1\). Para ver la unicidad se pueden fijar horizontes enteros cada vez mayores. La probabilidad de orígenes distintos de los dos terminales extremos a edad \(T\) es \(\le C n^2 T^{-1/2}\), luego hay un encuentro casi seguro. Tras un encuentro en lectura hacia atrás, la sustitución por el prefijo inferior hasta el sitio común obliga a coincidir en el pasado. En tiempo físico un único sitio recibe el salto. Si después de la separación hubiera un reencuentro, la misma coherencia obligaría a ocupar el mismo sitio en la cara posterior de la marca original.

En el entorno de fondo, \(\Pi_k(u)\) suma las dos posibilidades de insertar en \(k\) o en \(j\) y obtener precisamente esa separación. En la imagen cada separación tiene un solo sitio de inserción real y un solo par saliente. Se aplica Mecke primero en un horizonte finito, partiendo del equilibrio al principio de ese horizonte y usando la programación dinámica dentro de él. Al aumentarlo, se obtiene la masa uno de (33.5). Este argumento evita condicionar en una marca aleatoria como si su tiempo fuera de parada. De hecho \(\Pi_k\le1\) también vale en el fondo. Una inserción en \(k\) con predecesor común \(j\) requiere \(h_j>h_k+1\) por el desempate inferior, y una en \(j\) con predecesor \(k\) requiere \(h_k\ge h_j+1\). La cota dos del texto basta.

En la imagen, con alturas posteriores \(h'\), se tiene
\[
 h'_k+P_k\ge h'_j+P_j,\qquad
 h'_j+Q_j>h'_k+Q_k .
\]
La segunda desigualdad es estricta porque un empate autorizaría la fila menor. Sumando se obtiene \(J_k\) en el futuro estricto inalterado.

Se puede tomar, por ejemplo, \(D'_0=70\) con la cota explícita del apartado 3. Por encima de \(n^{70}/2\) la masa de respuesta es \(O(n^{-5})\) y la de separación \(O(n^2 n^{-35})\). Por debajo de \(2n^{2/3}\), si hay \(J_k\), al menos un cono futuro de un terminal tiene radio \(\ge(n^{4/5}-1)/2\). Unir en los \(O(n^2)\) terminales y multiplicar por el número de filas viables cuesta sólo un polinomio frente a la cola de los conos. Para la respuesta se usa \(CV(h)^2\) condicionado en los conos a corte fijo, con segundo momento acotado. De la misma forma se descartan \(|k|>n^{72}/2\) para las edades restantes. Las celdas de índice máximo tienen extensión física \(O(n^{1/3})\) también en espacio, pues se suma el desplazamiento del eje. Las franjas sobrantes permiten quedarse con celdas completas. El volumen escogido es polinomial y los dos errores suman \(O(n^{-4})\).

## 6. Losa auxiliar, filtros y coste de la truncación

La identidad (33.6) se usa para \(k,u,z\) deterministas. El perfil \(g\) proviene de \(h(u)\) y de una losa nueva de longitud \(L\). Sus pendientes tienen la ley estacionaria independiente de las listas posteriores a \(u\). La lectura \(\Gamma\) ignora la constante común. Se puede multiplicar por un test determinista de \(z\). Multiplicar en este paso por una función arbitraria de \(X\) calculado con \(h\) carecería de justificación.

A cada consulta se concatena la historia real hasta \(u\), la losa auxiliar y el futuro original conservando sus duraciones. Para emplear (33.1) se puede fechar el extremo de la losa auxiliar en \(u\) y trasladar la historia previa \(L\) hacia atrás. La distribución a los dos extremos es la prescrita y el envejecimiento de la lista sigue siendo \(-u\). No se supone que las distintas consultas utilicen losas conjuntamente independientes.

El descarte \(V(g)>L\) cuesta \(Ce^{-cL}\) por (33.4) y la igualdad en ley anterior aplicada con ese indicador del perfil auxiliar. En el resto, para contribuir hace falta \(D'(g)\le CL\). El menor ganador \(i_*\) de \(\max_i(h_i+b_i)\) se conoce dados la historia anterior y el futuro original de \(u\). Si \(i_*\le k\) se espera. Si \(i_*>k\), la primera marca en \(i_*+1\) transmite al menos la altura inicial de \(i_*\), salvo probabilidad condicional \(e^{-L}\). El índice aleatorio se eligió antes de revelar la losa. No hay supuesto de renovación al volver a un reloj. El último renglón de (33.1) usa la probabilidad de esta excepción condicionada sólo en los exteriores. Al imponer además \(D'(g)\le CL\) da un costo
\[
 C w(CL+1)w(C'L)e^{-L/2}.
\]
Al aplicar además (33.2) quedan \(g_k-h_k\le C_2L\), \(B_k(u)\le L\) y
\[
 D(h)\le D'(g)+g_k-h_k\le C_3L .
\]
Se absorbe el factor \(CL^2\) de la integral en precios reduciendo el exponente de decaimiento. Esto cubre ganadores ordinarios arbitrariamente lejanos sin unir en todos los posibles \(i_*\).

Con \(a_1=F-P_k-h_k\), \(a_2=G-Q_j-h_j\), ambos no negativos, se verifica
\[
 D(h)=\max(a_1,a_2+h_j-h_k),\qquad
 X-(Q_j-P_k)=a_2-a_1+h_j-h_k .
\]
La envolvente limita las cuatro diferencias vecinas. Se deducen \(V(h)\le C_4L\), \(a_1,a_2\le C_4L\) y \(|z-X|\le C_4L\) por (33.3). La señal de \(h_j-h_k\) es importante. El segundo déficit de estos filtros toma como referencia \(h_j\), mientras que en \(D(h)\) se resta sólo \(h_k\).

En el paso a \(g^0\), cualquier diferencia entre los dos integrandos filtrados requiere una lista de más de \(R_0=\lceil(\log n)^2\rceil\) usos hacia una fila viable o su vecindad. Cuentan los saltos laterales, aunque su recompensa sea cero. Condicionadas las listas futuras, la probabilidad por destino es a lo sumo
\[
 (3L)^{R_0}/R_0!\le(3\mathrm e/\log n)^{R_0}
\]
por \(L\le\log n\). El número medio de destinos por consulta y el volumen son polinomiales. Aun en fallo cada integral filtrada es \(\le CL^2\), de modo que el error global decae más rápido que cualquier potencia inversa. El valor truncado \(g^0\) no necesita tener ley estacionaria.

Finalmente sobre el filtro \(|z+r-X|\le C_4 L+|r|\). La sustitución del test ya puede hacerse al costo \(O(L/\sqrt n)\) por la masa acotada. Se obtienen las dos fórmulas de (33.9) con errores \(O(e^{-cL}+n^{-4})\) para la masa y \(O(e^{-cL}+n^{-4}+L/\sqrt n)\) para el test normalizado. Son afirmaciones integradas en la ley ordinaria. No se afirma una aproximación condicional para cada exterior.

## 7. Lectura exacta del registro, incluso en los extremos de la truncación

Las recompensas centradas de (27.1) se obtienen de las físicas por \(a^e_y=b^e_y-ry\). Para la oferta física \(P^e_i\), la centrada al corte \(u\) es \(P^e_i-ri+uv(r)\). Al sumar \(E(u,i+m)-rm\), la dependencia afín del sitio y tiempo se cancela. El registro de §30 es, en consecuencia,
\[
 A^e_{i,m}=h_{i+m}+P_i^e-F_e.
\]
No hay un resto \(rm\). Se lee para \(|m|\le2R_0\) y con piso \(-10L_0\), \(L_0=(\log n)^3\).

**Separación.** Para insertar en \(l=k,j\), por grupo se comparan los valores de espera \(A^e_{i,0}\) y las tres alternativas en \(l\), \(A^e_{l,m}+\mathbf1_{\{m=0\}}\) para \(|m|\le1\). El máximo es \(\ge0\). El piso más uno no lo puede alcanzar. Primero se toma el mínimo sitio posterior óptimo y para ese sitio el mínimo predecesor óptimo. La propiedad de mínimo puntual de §1 garantiza que ambos mínimos son compatibles. Si coinciden los dos predecesores y las salidas son \(k,j\), la coherencia de prefijos prueba que es la separación. Basta repetir la operación para cada inserción.

**Respuesta.** Se leen \(A^1_{k,0}, A^2_{j,0}\) y se descarta si falla la condición de déficits centrales. Una vez superada, si \(V(h)\le C_4L\), las entradas \(A^1_{k,m}\), \(-1\le m\le3\), son \(\ge-4C_4 L\) por suma de diferencias. Si alguna toca el piso, el filtro necesariamente falla. En otro caso se reconstruyen las cuatro diferencias de \(h\).

Para cada realización se cambia la variable a \(a=z-X\), \(|a|\le C_4L\). No hace falta recuperar \(X\) de los registros. La existencia de la interfaz en \(k,j\) se comprueba comparando \(A^1_{i,0}\) con \(A^2_{i,0}-a\) para \(i=k,j\). Una de las dos entradas en cada comparación es central. Una entrada en el piso no puede ganar a la central, aun después de sumar \(|a|\). En caso de éxito, el orden de las clases fija todas las demás filas viables. Para decidir \(e-f\) se compara \(A^1_{k,0}\) con \(A^2_{j,-1}-a\). Ambas usan **la misma altura** \(h_k\). Hacer esta última comparación con \(A^2_{j,0}\) introduciría espuriamente la pendiente del borde. Los empates de precio se pueden suprimir en la integral.

Restando \(F\), la fila \(i\le k\) ofrece \(\max_m(A^1_{i,m}+K^0(i+m,i))\) y la fila \(i\ge j\) ofrece \(\max_m(A^2_{i,m}-a+K^0(i+m,i+1))\). Los términos locales con precio central se obtienen dejando fija la fila del precio y variando el sitio de llegada auxiliar. El núcleo vale como máximo \(R_0\) y no hay acceso si se exige un desplazamiento mayor que \(R_0\). Por ello bastan \(|m|\le R_0+3\le2R_0\).

En particular \(g^0_t+P_k-F\) para \(k-1\le t\le k+3\) está acotado por abajo por \(-4C_4L\) por espera, una vez que pasó el filtro real. Lo mismo con \(Q_j-z\) tiene cota inferior \(-C_5L\) después de usar la segunda referencia y \(a\). Estas lecturas permiten calcular \(V(g^0)\) incluso antes de saber si pasará su filtro. Cada máximo \(R,R_{\ne k},R_{\ne j}\) conserva al menos una fila central con esa misma cota inferior. En cambio toda lectura que parta del piso da a lo sumo
\[
 -10L_0+R_0+C_4L+1<-C_5L
\]
para \(n\) grande, uniformemente en el rango de \(L\). Así se pueden omitir todas las entradas en el piso, incluidas las inaccesibles. Éste es el punto que permite comparar dos realizaciones aun cuando no coincidan sus conjuntos de filas alcanzables. Al trasladar los dos índices se conserva la ley de los relojes auxiliares. Integrar en \(a\) y en estos relojes demuestra el lema 33.1. Se obtiene una función de los registros truncados **de todas las filas**, no una determinación por un número fijo de columnas físicas.

## 8. Qué se usa después y qué queda condicionado a otras pruebas

**§34.** La medida de fondo es el producto de la ley ordinaria, la medida de conteo en los sitios y Lebesgue en el tiempo. La medida de separación tiene densidad \(\Pi\) y la segunda densidad es \(\Pi+\mathcal H^\sharp\). Tras normalizar la primera se observa un fondo al que se quitó la marca de separación, restringida a la ventana. Para una celda determinista, la inserción en \(k\) o \(k+1\) es interior a su región. Mecke condicional da \(p_C\) igual a la probabilidad ordinaria condicional de separación en esa celda. Esta interpretación sólo corresponde al sumando \(\Pi\).

En la respuesta positiva \(D(h)\le2C_4L\), así (33.2) en la historia real y \(\mathcal H^\sharp\le CL^2\) dan (34.6). El evento de ganancia controlada en la historia real queda fuera de la definición de la densidad que se compara exactamente. Verifiqué también los signos de (34.7). Se prescribe \(D_*=h'_k-h'_j\) en \([P_j-P_k,Q_j-Q_k)\). La primera familia permite empate en \(k\), la segunda exige ventaja en \(j\). La integridad de los extremos finitos y la cota de los déficits centrales permiten \(|D_*|\le C_7 L\), también con un extremo infinito. La intervención de cuatro columnas mantiene las externas silenciosas. En el caso negativo las dos permanencias en \(j\) garantizan una copia estricta hacia \(k\) antes de hacer las \(|D_*|\) permanencias en \(j\). Las dos alturas centrales superan sus déficits y las demás no pueden aumentar. En la imagen hay un único borde y la longitud de los tiempos compatibles con la intervención es a lo sumo \(L\), aunque la marca salga de la celda. El costo \(CL^3 e^{C_9L}\) es coherente con la cota de la densidad.

**§35.** La comparación necesita la igualdad de las dos densidades en fondos con relleno común, a casi todo tiempo sin marca. El teorema de §§30–31 debe garantizar la igualdad de registros para cualquier cambio que pase las pruebas allí descritas, no sólo para el relleno que produjo el acoplamiento inicial. El lema 33.1 da exactamente la lectura requerida. En el último nivel el costo de un fallo con la medida mayor usa la cota puntual \(2+CL^2\) y un volumen polinomial. Los errores \(e^{-cL}\) de masa se pagan una vez. No se multiplica el error por \(e^{C_{10}L}\) en cada escala. La elección \(L=\epsilon\log n\), \(C_{10}\epsilon<\min(\kappa_F,\kappa_P)/4\), hace \(e^{-cL}=n^{-c\epsilon}\), mientras que los costos \(e^{C_{10}L}n^{-\kappa_F}\) y \(e^{C_{10}L}n^{-\kappa_P}\) siguen decayendo con potencia. Esto utiliza las cotas de frecuencia y acoplamiento del artículo como entradas separadas.

**§36.** La aproximación por el test exterior pierde \(O(n^{-1/6})\) ya que la losa tiene longitud \(O(n^{1/3})\) y la perturbación de un máximo es a lo sumo la máxima perturbación en sus orígenes viables. El paso de la ley con marca borrada a la ley ordinaria cuesta \(O((\log n)/\sqrt n+n^{-4})\) por Mecke, la envolvente al corte fijo y el volumen polinomial. Con (35.1), al quitar el sumando \(\Pi\), el coeficiente de \(\mathbb E\phi(X/\sqrt n)\) queda en \(M_\infty(r)\). Después de (32.6) queda \(M_\infty-r^2/2=\chi/2\). Para dos sitios,
\[
 X=-S_m^r-rm,\qquad Y=-S_{m+1}^r-rm.
\]
La diferencia de segundos momentos coincide con la de varianzas y es \(2M_m-r^2=\gamma_0+2\sum_{j=1}^m\gamma_j\). El argumento sólo obtiene convergencia de estas sumas ordinarias. No exige convergencia absoluta.

**§37.** La prueba gaussiana usa \(d_j=r(m-j)\), de modo que \(G_{j+1}-F-d_{j+1}=Y_j-d_j\). La densidad \(\phi(x)=\rho_s(d_j-\sqrt n\,x)\) cuesta \(O(s^{-1/2})\) en norma uniforme y \(O(\sqrt n/s)\) en constante de Lipschitz. El término principal es \(\chi C'_j(s)\) al cambiar la separación una unidad. El resto de Taylor en la varianza es \(O(s^{-3/2})\). Sumar en \(s=1+(m-1-j)\chi\), con \(\chi\) uniformemente positiva, da \(O(1+n^{-d_0}(\sqrt m+\sqrt n\log(2+m)))\). La corrección al regresar al grupo más próximo es \(-rm\). Redondear una sola vez todos los premios reales cuesta a lo sumo uno entre los dos extremos. Se puede condicionar en gaussianas independientes ya elegidas. Este paso no requiere condicionar en el grupo ganador ni postular independencia de las pendientes. En el uso repetido, \(k=O(n^{2\tau})\), \(m=O(n^{1+\tau})\) y \(\tau=d_0/3<1/18\) dejan el error de (37.1) dentro de \(O(\sqrt n\,n^{-\tau/4})\).

## 9. Intentos finitos de refutación

Realicé controles en memoria con Python, sin modificar el artículo. Busqué errores de índices, tratamiento de huecos, centramiento y truncación. Son ensayos de identidades deterministas. Ninguno estima un exponente asintótico ni simula la ley estacionaria infinita.

1. **Tabla local exhaustiva.** Usé las filas \(-1,0,1\), con pares de ofertas en
   \[
   \{(-\infty,-\infty),(0,-1),(2,1),(-2,-\infty),(-1,0),(2,2),(-\infty,-2)\}.
   \]
   Retuve los patrones de soporte no vacío y clases ordenadas. Para las seis alturas de \(-2\) a 3 tomé todos los vectores en \(\{-2,0,2\}^6\). Sumé las cuatro diferencias de actualizaciones directas y adjuntas en \(-1,0,1,2\), reclasificando desde cero tras cada adjunto, y comparé con (6.3). Coincidieron los 150.903 casos, incluidos 6.561 con hueco en la interfaz. Hubo 3.972 casos con contribución positiva, contando ambas orientaciones y los empates.
2. **Alineación y banda remota.** Con semilla 121632 generé 15.000 palabras de hasta 100 marcas en \([-3,3]\), alturas iniciales enteras en \([-10,10]\) sobre \([-4,4]\), destinos \(-1,0,1\), períodos de 1 a 8 y tolerancias enteras de 0 a 3. En 8.703 ensayos se cumplieron las hipótesis deterministas de origen común y estabilidad de todas las fases de ambos signos. Los 14.284 candidatos dentro de tolerancia tuvieron diferencias idénticas en los destinos. Entre ellos hubo 2.050 estrictamente a la izquierda del origen común y 3.531 a la derecha. En las muestras con el soporte de la segunda familia interior verifiqué además (32.8) en 17.184 precios, incluidos premios desplazados por \(10^7\) en ambos sentidos.
3. **Dos densidades.** Con semilla 330032 generé 5.000 muestras en una caja de 15 sitios. Usé listas futuras de hasta 35 marcas, listas auxiliares de hasta 38, grupos \(\{-3,-2,-1\}\), \(\{1,2,3\}\), variaciones locales de premios y traslaciones del grupo derecho por \(0,\pm10^6\). Usé \(R_0=5\), piso \(-250\), \(L=4\), \(C_4=3\) para probar la comparación a tamaños finitos con holgura. Calculé \(\Pi\) por optimización completa tras la inserción, guardando la trayectoria inferior y comprobando que las dos historias se separaran en esa marca. El resultado coincidió con la lectura por registros en los 5.000 casos, 307 positivos. Para la respuesta calculé el núcleo auxiliar por programación dinámica llevando el número de usos. Comparé la suma directa de actualizaciones del generador con la fórmula reconstruida de los registros en los 24 semienteros de \([-12,12]\) para \(a=z-X\). Las 120.000 consultas coincidieron. Hubo 74 contribuciones positivas, 42 en muestras con alguna entrada finita recortada. El muestreo de precios por puntos medios basta para detectar los tramos afines de este ensayo entero. La igualdad para precios reales en el artículo descansa en el argumento del apartado 7.

## 10. Recomendaciones de precisión

No propongo retirar ni condicionar adicionalmente los enunciados de §§32–33. Sugiero tres ampliaciones breves para facilitar la verificación independiente.

- En §32, líneas 210–241, escribir la resta del indicador de \(\widehat X\) **dentro** de la esperanza a precio fijo y usar \(b_t\) para las dos semirrectas. Con esto se ven las dos cancelaciones de integrales impropias y la cota de cola de una sola vez.
- En §33, líneas 110–123, explicitar que Mecke se aplica primero en un horizonte finito con perfil de entrada independiente. La marca se inserta antes de optimizar en la imagen. La cota dos ya basta aunque el desempate permita uno.
- En §33, líneas 252–283, exponer la cota inferior por espera antes del filtro auxiliar, conservar la comparación con \(A^2_{j,-1}\) y aclarar que la localidad de esta lectura permite consultar todas las filas. Una versión que exigiera conocer sólo un vecindario espacial fijo necesitaría otro argumento.
