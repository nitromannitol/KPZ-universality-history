# Revisión independiente de las secciones 5 a 9 del artículo sobre BD bilateral

**Versión examinada** — `prueba_kpz/historial/articulo_20261215_1216/`. El control con SHA256.txt dio coincidencia para todos los archivos de esa copia. El PDF tiene SHA-256 `a9cb783d6507b3b254b93ae18c4de0ae164f2b4258e8c57e611c4860f261c7f1`. La numeración se refiere a sus fuentes LaTeX. Fecha de revisión, 15 de diciembre de 2026, Santiago.

**Dictamen** — No encontré un resultado central falso ni una implicación sin demostrar en la cadena que lleva a la Proposición 9.1. Recomiendo precisar una frase en §6, líneas 225–229. Una lectura literal da una desigualdad falsa para las ofertas con desplazamiento. Doy un ejemplo realizado por el modelo y la corrección, que conserva (6.7). También incluyo dos ejemplos que invalidan simplificaciones tentadoras de §7. El texto actual mantiene las restricciones necesarias en esos dos casos.

**Alcance** — Reconstruí §§5–9 desde los ingredientes de §§1–4 y cotejé sus aplicaciones directas, incluida la introducción. La conclusión revisada es la cota determinista (9.1) uniforme en cada compacto interior de precios, la concavidad estricta de \(g\) y la unicidad y continuidad de la dirección \(v'(q)\) en \((-r_*,r_*)\). La existencia de \(v''\), la positividad de la curvatura y la identificación del paisaje requieren los argumentos posteriores. No emito un dictamen global sobre esas pruebas. Las referencias de §§2 y 7 a otros modelos explican el origen de ideas. No necesité importar un teorema específico de esos modelos.

## 1. Ley, dependencias y comprobación de las entradas

Los relojes son procesos de Poisson independientes de tasa uno por columna en todo el eje temporal. En la lectura física, una marca se usa al llegar a su columna. Quedarse suma uno y saltar suma cero. Se pueden omitir marcas. La pendiente es \(\eta_i=h_{i-1}-h_i\), la línea inicial es \(-ri\) y el desplazamiento corregido lleva signo \(+r\). En la lectura adjunta se usa la marca de la columna de partida. La optimización usa \(H=-\infty\) al faltar acceso. \(H^+\) sólo entra en observables y en el déficit de §4. Las entradas aleatorias se toman independientemente de la evolución posterior. En equilibrio esta independencia se aplica a los gradientes anclados y al futuro de un corte determinista. No se supone para un lugar o un tiempo elegido por el optimizador.

La estructura que verifiqué es la siguiente.

- De §§1–4 se necesitan las cotas afín y de conexión, orden, ocurrencia disjunta, unicidad del precio para cada dirección interior, equilibrio, comparación de franjas y exclusión de facetas terminales.
- §5 da la envolvente a edad arbitraria y la probabilidad de ancestros distintos. La segunda alimenta la cota inferior logarítmica de §7, que junto con las franjas de §4 y las estimaciones de §1 ya da §9.
- La cota superior de §6 alimenta §8, que da (8.12). Esta rama es necesaria para §11. La aplicación de §9 en §10 usa (9.2). Así queda separada la prueba inicial de las facetas del argumento posterior que elimina el logaritmo en §13.
- La hipótesis de un intervalo silencioso de longitud fija al final de la Proposición 7.2 es condicional en ese punto. En §9 se usa la versión incondicional con pérdida logarítmica.

### 1.1. Conos, concentración y conexión

En (1.2) basta contar las palabras de las últimas \(m\) marcas, con última columna fijada y a lo sumo tres elecciones por paso hacia atrás. Incluso si una columna reaparece, su factorial de Poisson da el volumen \(t^m/m!\) al integrar tiempos ordenados. Esto justifica tanto las truncaciones en cajas como los límites con una marca insertada. Cada radio marginal de acceso tiene ley \(\operatorname{Poi}(t)\) en un intervalo determinista. Los dos radios hacia atrás comparten la primera expansión. No se multiplica su ley.

La actualización de un par de pendientes preserva el orden y la suma. La contracción de distancia media en (1.7) se obtiene comparando las imágenes del mínimo coordenado y compensando las dos actualizaciones que afectan al sitio. Para el plano, si \(D(t)=\mathbb E|\eta^0_0(t)|\), la contracción desde edades cero y \(u\) da \(D(t)\le D(u)+D(t+u)\). Con \(D(u)\le2m_0'(u)\), integrar en \(0\le u\le t+1\) da la cota uniforme de actividad. Esto importa en la concentración porque acota a la vez el salto medio local y el cambio de escala temporal.

En el Lema 1.1, \(0\le p_i\le m'(s)\) y \(\sum p_i=\partial_sV_s\) en las unidades reducidas. La cuerda de \(e^{\theta x}\) entre cero y \(m'(s)\) da
\[
 \mathcal G e^{\theta V_s}\le b_s\partial_s e^{\theta V_s}
\]
incluso para \(\theta<0\). La derivada del tiempo restante es \(-b_s\), de modo que el proceso detenido tiene deriva no positiva. El paso por Fatou es en la dirección requerida. El error de reemplazar \(D^{-1}(t)\) por \(t\) en el exponente es \(O(\theta^2t)\). La suma de exponenciales sobre orígenes permite centrar en \(v\), pues es submultiplicativa y domina la exponencial del máximo esperado. Esto da (1.10) con prefactor polinómico para la cola inferior y sin ese prefactor para la superior.

En la Proposición 1.2, el paso delicado es la falta de un origen activo en la dirección exacta. Con las letras de esa prueba se tiene \(A\le B\), \(A+B-|m|\ge 2e(1+B/A)\). Luego \(|q_*|\le A-2e=\tau-e\). Los desplazamientos activos \(q_1,q_2\) en el precio minimizante encierran \(q_*\). Tomar el más cercano asegura
\[
 z_* = q_*+(A/B)(q_*-q)\in[q_1,q_2].
\]
La cota afín superior simultánea en todos los precios implica \(G(A,q_i)\ge W(r)-rq_i\). La concavidad interpola esta desigualdad en \(z_*\), garantiza acceso geométrico para la inducción con \(|m-q|\le B\) y da el coste temporal \((1+2B/A)e\). Con \(C_0\ge5000K\) se cubre ese coste por la diferencia de raíces de las dos duraciones. El precio se elige después de observar la franja, pero la prueba ya instaló la cota en una malla determinista del parámetro \(r/(1+|r|)\) y la extendió por Lipschitz. La simultaneidad en destinos de la hipótesis inductiva cubre el destino aleatorio del prefijo. La Proposición 1.2 final es puntual para cada par determinista con constantes uniformes en un compacto interior.

### 1.2. Precios y equilibrio

La Proposición 2.1 excluye intervalos de precios para una misma dirección. En su argumento, bajo \(m\ge\rho\), \(b=o(m)\), la concatenación de una de \(O(\rho^{-1/2})\) franjas disjuntas con una conexión independiente de duración \(s/\rho^2\) paga \(o(ms)\) en media. En efecto, el primer índice exitoso tiene primer momento acotado y \((ms)^2/(s/\rho^2)\ge s\rho^4\). El error de centrar en la velocidad es \(O(\rho^{200}(s^3+s/\rho^2))=o(ms)\) para las anchuras permitidas. Esto da (2.4). El cambio de intensidad \(2(m+1)s^{-2}\) en volumen \(O(s^4)\) tiene segundo momento de densidad acotado y añade media \(2(m+1)s\) sobre una trayectoria elegida antes de añadir marcas. Así se obtiene el extremo superior de (2.5). El extremo inferior usa los dos precios en prefijo y sufijo, con \((ms)^2/l\ge s\rho^5/2\). El minimizador de \(N(s)/s^4\) permite comparar con \(s'=\delta s\) sin suponer regularidad de \(N\).

Para pasar a tiempos elegidos por el camino, las dos extensiones de §2.4 son dos desigualdades de probabilidad separadas. En la segunda se parte de la ley ordinaria del evento ampliado y se puede revelar en sentido inverso. Cada parada en malla deja intacto un intervalo independiente de longitud conocida. Al contar etapas sólo se usan las marcas de la propia etapa. En el Lema 2.2, la inducción en el último bit usa el coeficiente \(1-2p\ge0\). El paso al Poisson por adelgazamiento conserva el límite de los productos condicionados gracias a que dos copias comparten intensidad \(1/l\) en volumen finito. Con \(M\) etapas hay a lo sumo \(15^M\) itinerarios y \(2^{M+l}\) asignaciones para \(l=\lfloor M/10\rfloor\) testigos. El factor \((2q)^l\) vence a los dos costes. La recurrencia de masas a radios \(\rho,\rho^{200}\) excluye átomos y da (2.1). Esta dirección de la implicación importa en §5. Aún pueden existir varios \(c\) con el mismo \(R(c)\).

Para §3 verifiqué \(j\ge v(r)\) promediando primero la entrada independiente y usando la convexidad del máximo. El coste local domina \((1-|c|)|\eta_0|/2\). Las medias temporales desde la línea o su redondeo tienen coste límite \(g(c)\), y el paso al límite por truncación recupera admisibilidad y minimalidad. La convergencia de las medias de los costes no negativos da integrabilidad uniforme. En un acoplamiento estacionario, el mínimo y el máximo de gradientes evolucionados son efectivamente las evoluciones de los correspondientes datos iniciales por orden e igualdad de esperanzas. La suma de actividades se conserva **en las marcas** por los cambios en la coordenada que envía masa. Esto basta tras compensar. La igualdad de costes fuerza la ordenación de los minimizadores, incluso para precios iguales. La contracción convierte la convergencia de la distancia en media temporal en (3.3) a tiempo determinista.

Para el Lema 3.3 verifiqué que la tasa total \(\sum_i p_i(A)=j\) vale para todo vector finito al restar la altura del ancla antes de promediar los gradientes. La martingala hacia atrás tiene saltos en \([0,j]\). En (3.9) se elige el índice de \(B_n\) antes de leer la franja, por lo que la probabilidad condicional de acceso es \(\alpha_s\) y
\[
 \alpha_s \mathbb E(B_n-B_0)^+\le js .
\]
La corrección al déficit por falta de acceso es \(O((1+s)e^{-ds})\) para tiempos grandes, uniformemente con margen interior. Para tiempos acotados \(M_s\ge-js\). La cota del primer momento se aplica en cada parada al vector y duración restantes por su uniformidad, y la iteración de excursiones, con exceso a lo sumo \(j\), da (3.8). Nunca se necesita la ley de un gradiente típico en un sitio elegido por la entrada.

### 1.3. Competencia con anchura angular variable

En §4 una franja tiene radio \(4w\), \(w=a\delta t/(200m)\). Las traslaciones enteras por \(\lceil10w\rceil\) dan independencia incluso si se visita varias veces una columna, pues las regiones de marcas están disjuntas en espacio y tiempo. A la mejor de esas franjas se le añade una conexión independiente a un destino fijo. El factor exponencial de la conexión tiene media condicional al menos \(1-\lambda F(\delta t)/Q-Ce^{-c\delta t}\), tomando cero si falta acceso. Así se obtiene (4.5). Esta operación para un intervalo único de destinos con pasado libre sólo da un control marginal.

En (4.6) el registro de centros de paso \(w\) cambia a lo sumo \(2\rho N\) veces y la suma de cambios en unidades de \(w\) es a lo sumo \(3\rho N\). La independencia entre franjas temporales se usa para cada registro determinista antes de sumar los registros. De (4.3) se deduce \(\mathbb EY\ge1-o(1)\) para \(m,\delta\) fijos. Para dos copias independientes la media del máximo controla la desviación media. Con \(\lambda=\delta^\gamma\) y (4.2) resulta (4.7) con constante independiente de \(a,m,\delta\).

La prueba de reserva necesita una restricción genuina de trayectoria. Durante el solapamiento con un grupo, la deriva entre centros es \(a\) en valor absoluto y la anchura total barrida por la reserva relativa a la dirección del grupo es a lo sumo \((2C_0+1)at/K\). Si es menor que \(2w\), a lo sumo una franja puede tocarla. Se descarta la condición de fracaso de esa franja determinada geométricamente. El déficit restringido de la reserva queda independiente de los otros \(m-1\) ensayos, aunque los caminos elegidos para competir usen el entorno observado. El coste de falta de acceso es \(O(t)o(t^{-1})=o(1)\) por segmento para \(K\) fijo. Esto da la contradicción
\[
 \tfrac13\le 2/100+12\delta^\gamma+
  2(C_2m/\delta+1)(C_\tau\delta^\gamma)^{m-1}.
\]
Se escoge \(m\) con \(\gamma(m-1)>1\), luego \(\delta\), luego se hace crecer \(t\). Para la aplicación de §9 basta \(m=6\) y \(\gamma=1/4\).

También comprobé el uso previo para las facetas terminales. El seguimiento con \(N=\lceil t^3\rceil\) en el frente usa (1.12) con retroceso \(O(\sqrt{T\log T})\) y los radios de acceso de ambos extremos en mallas deterministas. Esto permite \(w=K_1\sqrt{t\log t}\) y una probabilidad positiva de recompensa \(\ge-CQ\) en una sola franja. Elevar allí la intensidad en \((Lw)^{-1/2}\) añade media \(\sqrt{L/w}\) a la trayectoria escogida y cuesta un segundo momento acotado. De (4.5) a \(2\lambda\) sale \(Q\gtrsim(t/\log t)^{1/4}\), incompatible con (4.10) para cualquier exponente menor que \(1/4\). La consecuencia que se usa después es que todo compacto interior de precios tiene **todas** sus direcciones de soporte en un compacto interior común.

## 2. Sección 5. Gradientes y ancestros

### 2.1. Comparar edades sin renovar relojes

Fijé un borde con extremos \(i-1,i\), el precio \(q\) más bajo y más antiguo a la izquierda y el precio \(p>q\) más joven a la derecha. Al restar las dos lecturas de precio medio de las lecturas de sus precios propios se obtiene
\[
 \tfrac12(p-q)(k_p-k_q)\ge sA-5e=sA/2,\qquad e=sA/10 .
\]
El término \(2e\) para el camino viejo procede de restar el prefijo a la altura completa. Se imponen las cotas del prefijo en todos los sitios posibles de una ventana determinista, con error exponencial fuera por los radios. No se condiciona el prefijo al sitio escogido. Con \(sA\) mayor que una constante del compacto, \(k_p-k_q>1\), de modo que \(i-k_p<i-1-k_q\). Los caminos invierten el orden y el intercambio da \(Y_S^q\le Y_s^p\). Para \(S=s\) el prefijo de duración cero es determinista. El coste común de (1.10) tiene exponente al menos \(d s^2A^2/S\) porque \(A\) está acotado.

Para precios separados por \(h/2\), (2.1) y el orden de los soportes dan distancia mínima \(\exp(-C h^{-1/\gamma})\) entre cualesquiera direcciones correspondientes. Integrar \(v'(p-z)-v'(q+z)\) sobre \(0\le z\le h/2\) da \(A\), y basta la primera mitad de ese intervalo para acotarlo por abajo. En la sucesión del artículo \(h=\delta/[4(j+1)(j+2)]\), por lo que \(\beta_j=(3/2)^j\) domina el logaritmo del recíproco de esa cota. Un \(B\) fijo suficientemente grande da \(A\ge B^{-\beta_j/16}\) simultáneamente para todo \(j\). En consecuencia
\[
 s_j^2 A^2/s_{j+1} \ge n B^{(2-1/8-3/2)\beta_j}=nB^{3\beta_j/8}.
\]
El prefactor polinómico se absorbe y las probabilidades de error se suman sin pedir independencia entre edades anidadas. Al final sólo queda una línea de edad \(\le Bn\) y precio desviado a lo sumo \(\delta/4\). Las dos lecturas afines en sus extremos tienen la misma media corregida. La unión de sus colas (1.9) da \(Ce^{-dn}\) para el umbral \(x+\delta|m|/2\). Reflejar y sumar en \(m\ne0\) prueba (5.1). Para equilibrio, la convergencia en (3.3) y el carácter abierto de la desigualdad estricta dan la cota en ventanas finitas, y luego se agotan las ventanas.

### 2.2. Semilla y cambio de sentido

Si \(R(D)<p'<p\), todos los soportes de \(p'\) son mayores que \(D\). De ahí \(v(p)-v(p')>(p-p')D\). Un ganador al precio \(p\) para el extremo derecho que empezara más a la derecha de la semilla contradiría esta brecha por (1.10), salvo error exponencial. El intercambio con la conexión al extremo izquierdo da la cota superior de (5.3). Reflejar da la inferior. En el error, Cauchy–Schwarz con (1.2) controla la diferencia de los \(H^+\). Esto justifica (5.4) bajo el acceso conjunto que se necesita más abajo.

En (5.5) el último uso en la columna de destino es obligatorio para un óptimo accesible. Si la lista es \(i_1,\ldots,i_m=y\), invertir \(i_1,\ldots,i_{m-1}\) desde \(y\) conserva los pagos salvo el del enlace \(x\to i_1\). Se recupera con \(|x-i_1|\le1\) y \(\mathbf1_{\{i_1=x\}}\). Para \(m=1\) la lista invertida es vacía. El último toque de \(y\) es una parada hacia atrás y el intervalo estricto anterior conserva la ley ordinaria. Esta fórmula difiere de la transposición exacta al adjunto de (7.1).

### 2.3. Energía de niveles y elección del corte

Para los dos perfiles enteros verifiqué (5.7) nivel por nivel. En una caja finita, revelar hacia atrás los relojes entre \(m\) y \(a\) produce una martingala de esperanzas condicionadas. En una marca, la diferencia entre las dos caras es la esperanza del efecto de insertar la marca promediando el prefijo independiente, incluida la entrada a \(a\). La variación entre marcas tiene derivada acotada por dos veces el número de sitios. Las sumas cuadráticas de particiones deterministas convergen en esperanza por la cota de variación total. El segundo momento del incremento está acotado por la varianza condicional inicial promediada. Mecke convierte la suma de saltos cuadrados en la integral de \(q_{k,l}^2\). Para un punto insertado fijo bastan los conos anteriores y los de su sitio y vecinos, de modo que pasan al límite las proyecciones de indicadores acotados. Fatou por nivel y suma dan la desigualdad. La igualdad a continuación cuenta exactamente los niveles entre \(G\) y \(G'\) para pasados condicionalmente independientes.

El corte \(u\in(a,a+s/2)\) de energía a lo sumo \(C/s\) es **determinista**, elegido sobre la integral de esperanzas. Puede depender de los parámetros del problema. Para retener ancestros en \(J=[-Dt,Dt]\cap\mathbb Z\), \(t=b-u\), la brecha
\[
 (p-r)D_0-v(p)+v(r)\ \ge\ (p-r)(D_0-\max\partial v(p))>0
\]
es uniforme con \(\max_K|r|<p<R(D_0)\). Se usa el soporte de \(r\) para probar una oferta interior, la envolvente de la entrada al corte y los radios para acceso. El error es \(Ce^{-ds}\).

Una vez fijado el futuro, en acceso conjunto \(L_k=H(k,0)-H(k,1)\) decrece con \(k\). Insertar en \(k\) toma dos máximos coordenados con un par de diferencia \(L_k\), por lo que la diferencia nueva está entre \(G\) y \(L_k\). Para cada nivel el signo queda fijado por el futuro. Si los mínimos ganadores son \(k<j\), entonces \(L_k>G\ge L_j\) y la inserción en \(k\) aumenta \(G\) a \(\min(G+a_k,L_k)\ge G+1\). Con los máximos se tiene \(L_k\ge G>L_j\) y el testigo es \(j\) al nivel \(G\). El número esperado de pares sitio–nivel marcados cerca de los descensos de \(L\) es a lo sumo
\[
 (2M+2)\mathbb E[\mathbf1_{\rm acceso}(L_{\min J}-L_{\max J})]\le CM
\]
por (5.4). El conjunto de pares depende sólo del futuro. Se puede entonces usar (5.8) y Cauchy–Schwarz con la energía sin condicionar al suceso de que esos pares sean testigos efectivos. Por traslación y orden, la distancia entre ancestros elegidos tiene media uno. Así se obtiene \(Ce^{-ds}+M^{-1}+C\sqrt{M/s}\). Con \(M=\lceil s^{1/3}\rceil\) da (5.6). La composición de los mínimos, o de los máximos, transmite la coincidencia hacia atrás por monotonía del origen extremo como función del destino.

En el caso real, el mismo redondeo de fase \(U\) en todos los sitios conmuta con el máximo y con las recompensas enteras. Un ganador real sigue ganando después de redondear. Si los dos extremos redondeados son compartidos, \(H(k,0)-H(k,1)\) coincide en esos extremos y, por orden y acceso intervalar, es constante entre ambos. Todos los ganadores reales están en ese intervalo, donde los dos problemas difieren por una constante. Se necesitan ambos extremos para este razonamiento.

## 3. Sección 6. La identidad del desplazamiento

En (6.1) una fila vacía queda sin clase. El orden de las clases sigue de Monge, asignando todos los empates a la derecha. En el inicio se pierde exactamente \(r\) por desplazar el dato de una fila derecha. Se obtiene una desigualdad porque se descartaron ofertas. En el final la altura derecha usa el destino \(b+1\). Por tanto el umbral común al integrar funciones convexas es \(z+r\) y (6.5) lleva el signo \(\le\). En (6.2), a la izquierda de la marca se lee el adjunto sobre el futuro y a su derecha la actualización ordinaria sobre el pasado. El carácter local de la respuesta y la independencia de los conos futuros en cada corte determinista dan integrabilidad absoluta.

### 3.1. Cancelación local y asignación de los saltos

Resté \(R\) a cada lectura. Un emisor cuya clase coincide con la de sus vecinos ocupados reproduce la actualización ordinaria en la misma columna para la izquierda y una columna más a la derecha para la derecha. Las filas vacías que reciben la oferta toman la clase emisora. Si falta una clase, todas las contribuciones se cancelan. Si \(k\) es la última izquierda y \(j=k+1\), las tres lecturas directas restantes son \(\max(R,A'),R,\max(R,B')\). Rehice la comparación de las dos adjuntas.

| Condición | En \(k\) | En \(j\) |
|---|---|---|
| \(e>f\) | \(\max(R_{\ne j},A')\) | \(\max(R,B)\) |
| \(e\le f\) | \(\max(R,A)\) | \(\max(R_{\ne k},B')\) |

Si \(f=-\infty\), la fila intermedia vacía anula los dos términos. En \(e=f\) se necesita la segunda fila. Restar las lecturas da (6.3). Para el primer término positivo, \(R=w+f>y+e\) o \(R=x+e>y+f\) según la orientación. Para el segundo, \(y+\min(e,f)>R\ge\max(x+e,w+f)\). En ambos casos las diferencias de precios y las distancias de las dos ofertas centrales a \(R\) quedan acotadas por los gradientes locales de (6.4).

Para cargar los términos, la lectura ordinaria de una clase es creciente al avanzar el corte. Una continuación óptima de esa clase la conserva, pues cualquier comparación contraria posterior se trasladaría hacia atrás con su prefijo. La prueba incluye la desigualdad débil de la clase derecha. Obtuve los siguientes intervalos contenidos en los respectivos saltos cuando el término es positivo.

| Caso | Entrada ordinaria antes de insertar | Columna, clase | Intervalo |
|---|---|---|---|
| \(e>f,\Gamma_1\) | \(\bar h_i=h_{i+1}\) | \(k,\mathrm B\) | \((\max(R_{\ne j},A'),w+f]\) |
| \(e>f,\Gamma_2\) | \(\bar h_i=h_{i+1}\) | \(j,\mathrm B\) | \((\max(R,B),y+f]\) |
| \(e\le f,\Gamma_1\) | \(\bar h=h\) | \(j,\mathrm A\) | \((\max(R_{\ne k},B'),x+e]\) |
| \(e\le f,\Gamma_2\) | \(\bar h=h\) | \(k,\mathrm A\) | \((\max(R,A),y+e]\) |

En las filas 1 y 3 el adjunto quita de la clase la fila que alcanzará el extremo superior. En las filas 2 y 4 transmite fuera del hueco y eleva su columna, mientras la actualización directa recupera \(y\). Se puede trasladar el pasado completo antes de aplicar Mecke **por separado** para cada orientación, a cada \(u,z\) fijos. La traslación de la línea añade una constante común. Después del cambio de variables y de Mecke, para un caso y una marca imagen la columna determina \(k\). Es entonces cuando se suman saltos en una sola realización ordinaria. No se ha construido una ley conjunta de los pasados desplazados para todos los cortes.

### 3.2. Una precisión necesaria en las líneas 225–229

Si «each is bounded by its own terminal reading» se refiere a \(x+e,w+f\) frente a las alturas ordinarias de \(\bar h\), la frase es falsa. Tomar \(r=0,\ a=0,\ b=1,\ z=1\), sin marcas futuras en los destinos. Antes del corte, desde datos planos, exigir dos marcas en 0, seis en 2 y silencio en \(-1,1,3\). Es un evento de probabilidad positiva en dos intervalos deterministas de longitud positiva. Entonces
\[
 (h_{-1},h_0,h_1,h_2,h_3)=(0,2,0,6,0),\quad
 k=0,\quad e=0,\quad f=-1,\quad R=5,\quad \Gamma_1=2.
\]
Para \(e>f\) se usa \(\bar h_i=h_{i+1}\). Aquí \(x+e=2>\bar F=0\).

**Corrección demostrada.** Basta distinguir las ofertas ordinarias \(\bar h_k+e,\bar h_j+f\). Sus distancias a \(x+e,w+f\) son a lo sumo \(V\), respectivamente. Las dos ordinarias sí están dominadas por \(\bar F,\bar G+rn-z\). Si \(C=\max(\bar F,\bar G+rn-z)\), entonces \(|C-R|\le V\), y (6.4) implica
\[
 0\le C-\bar F\le C_1 V,\qquad
 0\le C-(\bar G+rn-z)\le C_1 V.
\]
Por tanto \(|z-\bar X_n|\le C_1V\). Esta es la única consecuencia requerida. Si la frase ya aludía a las ofertas ordinarias, conviene nombrarlas explícitamente y añadir el coste \(V\).

Como sustitución directa para la frase inglesa propongo el siguiente texto.

> The ordinary central offers \(\bar h_k+e\) and \(\bar h_j+f\) differ from \(x+e\) and \(w+f\), respectively, by at most \(V\). Each ordinary offer is bounded above by its own terminal reading and is within \(CV\) of their maximum by (6.4).

### 3.3. Coste logarítmico

Para cada orientación la unión de filas y sus vecindades tiene esperanza \(O(1+T)\), uniforme en la separación. Con (5.1) e independencia del futuro en un corte fijo, \(\mathbb P(V>b)\le C(1+T)e^{-cb}\). El término \(V>B_0\) paga a lo sumo \(Ce^yT(1+T)(1+B_0)^2e^{-cB_0}\) por la longitud admisible en \(z\) y la cota local. Es acotado para \(B_0=K(\log(2+T)+y)\) y \(K\) suficientemente grande.

En \(V\le B_0\) la marca aumenta cada lectura terminal a lo sumo \(CB_0\). En la imagen con la marca, tanto el contraste \(X\) como el máximo \(C_z\) son comunes a todas las marcas de la suma de Mecke. Cada intervalo cargado está en \([C_z-CB_0,C_z]\) y \(|z-X|\le CB_0\). Por monotonía de la lectura de clase, el total cargado para \(z\) fijo es a lo sumo \(CB_0\), incluso para el primer salto desde \(-\infty\). Integrar sobre el intervalo en \(z\) cuesta otro \(CB_0\). Con \(\theta B_0\le1\) se puede sustituir \(\psi(z+r)\) por \(C\psi(X)\). Esto demuestra (6.7).

La iteración de (6.5) da \(C\exp(CN\theta^2B_0^2)=C\exp(C\alpha^2y)\). Se toma \(C\alpha^2\le1/2\) y se prueba al nivel \(y/\theta\). Para \(y>N\), \(\sqrt{Ny}(\ell(T)+y)\) domina una constante por \(N+y\) y se aplica (5.1). La integración de ambas regiones da \(C\sqrt{Np}(\ell(T)+p)\).

## 4. Sección 7. Adjunto, orientación y tiempo elegido

### 4.1. Ley de los relojes transformados

Invertir los saltos y las caras de los cortes da \(K_T(x,y)=H^{\rm rev}_{0,T}(y,x)\), con los extremos transpuestos. En el adjunto dos saltos simultáneos tendrían la misma columna de partida, de modo que el orden de dos trayectorias tampoco puede invertirse sin un encuentro. Para familias ordenadas, aplicar Monge a los inicios que realizan las ofertas da el orden de las clases.

Fijé \(z\) fuera de la clase residual \(\alpha-\beta+\mathbb Z\). Los vectores \(P,Q\) que determinan \(k\) a la izquierda de una marca usan sólo el pasado adjunto. Para un destino de reloj \(i\), su fuente cuando hay alguna fila izquierda es \(i+1\) si \(i<k\), la auxiliar si \(i=k\), e \(i\) si \(i>k\). Cuando no queda ninguna izquierda se usa la identidad. Son asignaciones predecibles y las fuentes son distintas en cada instante. Para un conjunto finito \(J\), el producto \(\prod_{i\in J}\theta_i^{N_i(s,t]}\) tiene deriva igual a su valor anterior multiplicado por \(\sum_{i\in J}(\theta_i-1)\). Las posibles fuentes están en \(J\cup(J+1)\) y la auxiliar. Multiplicar por el factor exponencial de §7.2 da una martingala acotada en horizontes acotados para \(0<\theta_i\le1\). Por tanto la función generadora condicional desde \(s\) es la de incrementos Poisson independientes. La iteración en tiempos deterministas identifica la ley de todo el campo imagen.

Se necesita una ley ordinaria para cada \(z\) fijo. Los campos construidos con precios diferentes pueden estar acoplados de forma arbitraria. Una trayectoria de \(A\) ganadora de \(U_z\) pasa sólo por sitios izquierdos en ambas caras de cada marca, porque en otro caso su sufijo serviría para mejorar la oferta rival. Cada salida se traslada una columna a la izquierda. Para \(B\) las salidas conservan su columna. El cambio neto del término terminal de \(A\), al incluir el aumento \(q\) de su recompensa, es \(\psi_0(y)-\psi_0(y-1)\ge-\lambda\). Esto prueba (7.4) y explica por qué para un prefijo basta clasificar los sitios **antes** de los usos.

### 4.2. Primer encuentro y dos donantes posibles

En \(\mathcal C\), \(\Delta\) pertenece a la clase residual, por cancelación del dato terminal en un sitio compartido. En una posición de un óptimo de \(A\), \(P_i-Q_i\ge\Delta\). En una de \(B\) vale la desigualdad opuesta. Antes de la primera intersección de los conjuntos de posiciones óptimas la igualdad en el segundo caso fabricaría una trayectoria óptima de \(A\) en la misma posición. La integralidad dentro de cada familia mejora la desigualdad a \(P_i-Q_i\le\Delta-1<z\), incluyendo \(P_i=-\infty\). Por eso se puede transferir el prefijo perdedor hasta el encuentro. Con recompensas reales arbitrarias dentro de una familia este paso quedaría sin justificar.

Justo antes de la marca distinguida, las posiciones son \(k,k+1\). Un único donante mueve una trayectoria y la otra espera en el sitio vecino \(d\). El orden anterior determina el lado de la espera, incluso si hay varios optimizadores. Ni el salto ni la espera usan un pago de uno. Si \(a=P_k(u-)\), \(b_1=Q_{k+1}(u-)\), queda \(a-b_1=\Delta\).

| Donante antiguo | \(d\) | Columna de la marca imagen | Posición de \(B\) en la imagen | Última izquierda después |
|---|---|---|---|---|
| \(k+1\) | \(k\) | \(k+1\) | Salta a \(k\) | \(k\) |
| \(k\) | \(k+1\) | \(k-1\) | Espera en \(k+1\) | \(k+1\) |

La tabla usa el índice de la última izquierda en la configuración **antigua** para determinar el hueco. La imagen puede tener una trayectoria en ese índice. Si los tres relojes antiguos en torno a \(d\) callan, \(d\) sigue siendo el último sitio izquierdo. A su derecha sólo hay prioridades derechas o sitios vacíos y no puede propagarse hacia allí una oferta izquierda. La continuación antigua desde \(d\) espera. En la imagen \(m-1\) permanencias y un salto a \(d-1\) permiten seguir esa continuación trasladada. La ganancia sobre \(U_z\) es
\[
 m-1-(\Delta-z)-q+\psi_0(y)-\psi_0(y-1).
\]
Es al menos \(1/2\) con \(m=2+\lceil\sup|q|\rceil\), y con \(m=2\) para \(q\le0\). La probabilidad de las \(m\) marcas se calcula **condicionando en todos los relojes antiguos**. El intervalo ya es fijo respecto de la única auxiliar, independiente de todos ellos.

### 4.3. Dos intentos de refutación que delimitan el argumento

En ambos ejemplos los grupos son \(A=\{0\}, B=\{1\}\), las recompensas iniciales son cero, y la palabra antigua de columnas es \(0,1,1,1,1\). Puede exigirse silencio en el resto de una caja que contenga todas las posiciones alcanzables, con los cinco tiempos en intervalos abiertos disjuntos adecuados. El primer encuentro de óptimos ocurre en la primera marca, con donante \(0\) y sitio de espera \(1\). La oferta de \(A\) en 1 empata a la de \(B\) sin el nivel \(z\), y vence al incluir un \(z\) negativo. Desaparece la última derecha. Las marcas antiguas, trasladadas correctamente, quedan en \(-1,0,0,0,0\).

1. **Interrumpir el traslado al desaparecer la derecha.** Para \(q=0,\ f=0,\ z=-3/16\) el máximo anterior es \(4\). Si se usara la identidad sobre las últimas cuatro marcas, la palabra sería \(-1,1,1,1,1\). Sin marcas auxiliares el ganador trasladado de \(A\) quedaría a lo sumo en 1 y \(B\) daría \(4-3/16\). Fallaría (7.4) para \(\lambda=0\). La instrucción expresa de las líneas 74–76 evita este error.
2. **Usar siempre dos marcas auxiliares.** Tomar \(0<q<\min(r_*,1/4)\), \(\psi_0(y)=-y/4\), \(f_y=(q+1/4)y\), \(g_0=1/4-q/2\) y \(z=-g_0\). Se cumple \(1/8<g_0<1/4\). Antes del cambio \(F=G=4+q+1/4\). Con dos marcas auxiliares en 1 inmediatamente después del encuentro y ninguna más, \(A\) da \(4+q\) y la mejor trayectoria de \(B\) da \(5-g_0\), al cobrar una permanencia, pasar a 0 y cobrar allí cuatro más. La mejora resulta \(1/2-q/2<1/2\). El artículo permite dos marcas por la condición de signo precisamente en la aplicación que refleja primero la línea. La aplicación de §16 admite precio de ambos signos y usa el número general.

### 4.4. Silencio sin tratar el encuentro como parada

El encuentro \(u\) depende del futuro. Una vez aplicado Mecke al donante, \(u,j,d\) son parámetros fijos con la marca impuesta. En el intervalo abierto de longitud \(\rho\), sea \(D\) la familia de marcas alcanzables por cadenas crecientes desde la terna de \(d\). Si una marca de \(D\) tiene una marca posterior en la misma columna o una adyacente, esa marca posterior también está en \(D\). Retrasar sólo \(D\) mediante el cambio afín de §7.4 conserva el orden de cada par de columnas iguales o vecinas. Dos operadores adjuntos a distancia dos pueden escribir en el mismo vecino, pero sólo le envían máximos y ninguno lee esa columna. Por eso conmutan, al igual que los más distantes.

En volumen finito el producto completo de operadores desde la cara posterior de \(u\) no cambia, porque cualquier inversión de orden sólo intercambia operadores conmutativos. El agotamiento por conos da lo mismo para cada semilla en la recta. Para todo corte anterior o igual a esa cara de \(u\), permanecen los valores de los prefijos y las continuaciones óptimas desde cada sitio. Una posición es óptima exactamente si su suma de prefijo y continuación alcanza el máximo. Así se conserva el **primer** encuentro, aunque se alteren los optimizadores más tarde.

Reconocer la familia movida sólo exige esos mismos órdenes preservados. Para \(|D|\le l\) basta una caja de radio \(l+2\) en torno a \(d\), pues salir requeriría más marcas. Condicionando en los recuentos por columna, los rangos temporales de cada columna identifican la inversa y evitan multiplicidades entre elecciones de la familia. El jacobiano inverso es a lo sumo
\[
 (1-\tau/\rho)^{-l}=(1+1/l)^l\le e .
\]
No aparece un cociente adicional de probabilidades por elegir el instante. Al deshacer Mecke hay una sola marca y un solo lado de espera recuperables por realización y por \(z\). Con masa retenida \(\zeta/2\), queda \(\zeta/(2e)\) con silencio. El producto por \(e^{-1}\tau^m/m!\) y la mejora al menos \(1/2\), usando (7.4) en el complemento, da exactamente (7.8).

Al borrar la marca, las dos desigualdades estrictas de clase implican \(P_k+Q_{k+1}>P_{k+1}+Q_k\). Sin marca, \(F^0\le P_k+h_d\) y \(G^0\le Q_{k+1}+h_d\), con igualdad en la familia que esperó. Esto demuestra el cero de deuda de (7.9), con referencia en **el sitio de espera**. La longitud del intervalo de \(z\) se integra antes de descartar restricciones. Para (7.10), una cadena que sale de radio \(\lfloor l/10\rfloor\) tiene longitud del orden de \(l\), y dentro el recuento tiene media \(\le l/5+3\). El control es en un punto determinista o bajo la inserción de Mecke, sin independencia ficticia en el punto seleccionado.

### 4.5. Cota inferior a edad finita

Con \(q=-r,\alpha_{-j}=-rj,\beta_0=0\) la transposición da exactamente las lecturas corregidas de la línea física. Escribiendo \(U_z=G+z+(\Delta-z)^+\), la diferencia de medias al trasladar un paso es \(G_{j+1}(z)-G_j(z)\). Es no negativa por (7.4) y continuidad en \(z\). Para \(j=0\) se usa Jensen. Los contrastes son centrados, de modo que \(M_j=2G_j(0)\) crece.

Para \(j<n\le c_0T^{1/3}\), la unión sobre las \(j\) aristas de (5.6) desde el corte físico \(T/2\) da un ancestro común con probabilidad al menos \(3/4\). Un prefijo óptimo común produce trayectorias adjuntas que se encuentran antes de \(T/2\) o allí. Al añadir \(|X_j|\le4M_n\) queda probabilidad al menos \(1/2\). La longitud del intervalo de precios es \(1/8\), por lo que \(\zeta=1/16\). Con \(\rho=1\) los conos permiten retener donantes en una caja espacial de radio \(O(T)\). Mecke y (7.10) acotan la masa descartada por \(CT^2e^{-cl}\), así que \(l=\lceil C_1\log(2+T)\rceil\) basta.

La reflexión de la línea física y una traslación cambian el signo del contraste y permiten suponer \(r\ge0\) en la estimación del valor absoluto. Ahora sí \(q\le0\), luego \(m=2\). Sumar el coste de las \(n-1\) separaciones da
\[
 c(n-1)\tau^2\le (8M_n+2)M_n.
\]
El silencio de los dos vecinos de cero en la última unidad desacopla la lectura a distancia \(n\ge1\) del recuento en cero. Uno y dos toques dejan alturas que difieren exactamente en uno. Las probabilidades son \(e^{-1},e^{-1}/2\) y el silencio cuesta \(e^{-2}\). La desigualdad triangular da \(M_n\ge e^{-3}/2\). Así se absorbe el término lineal y sale \(M_n\gtrsim \sqrt n/\log(2+T)\) en el rango indicado. Para mayores distancias se usa monotonía hasta el corte \(c_0T^{1/3}\). La otra versión queda sujeta a justificar \(\tau\) fijo.

## 5. Sección 8. Paso de diferencias espaciales a alturas

### 5.1. Mediana, discrepancia de origen y sesgo

Para los sucesos crecientes en dos destinos, si los optimizadores utilizan una marca en común se encuentran y se pueden intercambiar los prefijos. Ambas ofertas utilizarían entonces un origen óptimo común. Fuera de ese evento las listas dan certificados disjuntos para el Lema 2.2. La desigualdad se aplica incondicionalmente al evento de certificados y se suma la probabilidad de origen común. Dicho origen fuerza una desviación al menos \(n/2\) en uno de los dos destinos. Aplicar la comparación primero a \(W_0>M+t,W_n>M\) y luego a \(W_0\ge M-t,W_n\ge M\) da (8.4), incluidas las masas de la mediana.

Si \(b\ge\max(1,A_s^2,\|Z\|_p)\), con \(n=\lceil4u^{3/2}b\rceil\) y \(t=8uA_s\sqrt b\), la razón de la norma \(8p\) de la diferencia al umbral es a lo sumo \((\sqrt5+1)u^{-1/4}/8\). Las dos colas de (8.4) quedan acotadas por \(4u^{-2p}\) y \(8u^{-3p/2}\). La integración con \(pu^{p-1}\) cuesta una constante uniforme para \(p\ge2\). Esto conserva el orden \(p\) que se pedía al origen.

Por convexidad, la desviación de \(v\) respecto de la recta de pendiente \(c\) centrada en \(q\) está entre \(-D\) y \(D\) en todo el intervalo. El lado inferior se deduce comparando puntos simétricos. No se presupone que \(c\) sea una dirección única ni siquiera un soporte en esta proposición. Probar un origen óptimo en ambos precios vecinos da \(\|\lambda_j Z\|_p\le C d_s(U_{j+1}+TD)\). Al elegir
\[
 b_0=(U_{j+1}+TD)/\lambda_j+A^2/\lambda_j^2,\qquad b=C d_s b_0 ,
\]
la fluctuación respecto de la media cuesta \(CA d_s^{5/8}\sqrt{b_0}\).

Para (8.7), en el anillo de radios \(2^kN,2^{k+1}N\), \(N=\lceil A_s^2/\delta^2\rceil\), usar \(x^4/(\delta2^kN)^3\) como mayorante de la parte positiva. La norma \(4p\) necesaria se obtiene de (8.1) y el coste es
\[
 C A_s^4/(2^k\delta^3 N)\le C 2^{-k} A_s^2/\delta .
\]
Para el sesgo al doblar la duración, \(C_i+\lambda|i+cs|\le W+V\) simultáneamente para todo \(i\). Interpolar con \(C_i\le W\) y redondear \(-cs\) cuesta \(\theta\lambda\). Aplicar (8.7) con \(\delta=\theta\lambda\) y elegir \(\theta=A d_s^{-3/8}/(\lambda\sqrt{b_0})\le1\) equilibra los costes en \(CA d_s^{5/8}\sqrt{b_0}\). El sesgo total se recupera sumando las diferencias de duplicación con pesos \(2^{-k-1}\), válidos porque \(d_{2^k s}\le2^k d_s\) y \(5/8<1\). Aquí sí se necesita la hipótesis espacial para todas las edades, no sólo hasta \(T\).

La normalización \(U=\sup_j 2^{-j}U_j\) es finita a parámetros fijos por (1.2). Como \(\lambda_j=h2^{-j-2}\), la recurrencia da
\[
 U\le CA\sqrt{(U+TD)/h}+CA^2/h .
\]
Absorber el término en \(\sqrt U\) da la cota más fina \(C(A^2/h+A\sqrt{TD/h})\) de (8.3), que se usará en §14. En \(j=0\) la prueba de precios también da \(CR=CB/h\) para la mayor desviación de los orígenes.

### 5.2. Cortes, covarianza y cota inicial de convexidad

Para el Corolario 8.2, sean \(b_1,b_2\) las desviaciones absolutas de desplazamiento en las dos piezas. Las elecciones de precio son adaptativas sólo entre dos pruebas preestablecidas por pieza. El coste de reemplazar destino e inicio por sus referencias, más las dos penalizaciones positivas, está acotado salvo una variable de norma \(O(B)\) por
\[
 (3h/16)(b_1+2b_2+2).
\]
Lo absorbe el descuento \((h/2)(b_1+b_2)\) salvo una constante. La cota inferior se prueba en un origen ganador para la línea, al que se aplica la penalización espacial simultánea de la entrada. El corte \(a\) es determinista y la conclusión es simultánea sobre los optimizadores en ese corte. No se ha tomado el supremo sobre los tiempos.

Para obtener (8.1) desde (6.6), las elecciones en una escala diádica cuestan \(2^{j/(8p)}\) y las longitudes aportan \(2^{-j/2}\). La suma converge y \(\ell(s)\le C\ell(T)d_s^{1/8}\) cubre las edades mayores que \(T\). En (8.12), si la segunda diferencia fuera \(\le h^3/(JL^4)\), con \(L=\log(2/h)\), \(T=Jh^{-4}L^6\) y \(c\in\partial v(q)\), ambos errores de soporte son no negativos y \(TD\le L^2/h\). Para \(h\) suficientemente pequeño según \(J\), se tiene \(B\le CL^2/h\) con \(C\) independiente de \(J\). El tubo de radio \(CB/h\) es determinista. En cada tiempo fijo hay probabilidad al menos \(1/2\) de que contenga un óptimo en ese instante. Insertar una permanencia en su posición gana una unidad. Mecke y Cauchy–Schwarz dan
\[
 T/2\le \operatorname{Cov}(W_T,N)\le CB\sqrt{CTB/h},
 \qquad T\le C'B^3/h .
\]
El último miembro es \(O(h^{-4}L^6)\), contradicción al fijar \(J\) grande antes de elegir \(h\) pequeño. No se requiere un mismo camino confinado durante todo el intervalo.

## 6. Sección 9. Exclusión cuantitativa de facetas interiores

### 6.1. Selección de nivel y precios laterales

La Proposición 4.2 impide que un precio interior soporte una frontera. Por continuidad conjunta y compacidad, \(I_q(b)\) está en un compacto interior común para \(b\) pequeño. La negación de (9.1) da una sucesión determinista con \(|I_q(e^{-L})|\ge e^{-o(\sqrt L)}\). La disminución total del logaritmo de la longitud en \([L/2,L]\) está acotada por \(\log2+o(\sqrt L)\). Hay del orden de \(\sqrt L\) bloques enteros de longitud \(4\sqrt L\). En alguno la disminución es \(o(1)\). Con \(b=e^{-l}\) en el extremo derecho, \(M=e^{\sqrt L}\), resulta (9.3). En particular \(\log(1/a)=o(\sqrt L)\), admitiendo que \(a\) no tienda a cero.

Un soporte \(x\) de \(q+\sigma\kappa\), comparado con cualquier soporte \(y\) de \(q\), cumple \(\Gamma_q(x)\le\sigma\kappa(x-y)\le2\kappa\). Con \(\kappa=bM^3\), se tiene \(2\kappa\le bM^4\), de modo que por anidamiento la distancia desde \(x\) a \(I_q(b)\) es \(o(a)\). Sólo hace falta la desviación exterior \(\sigma(x-e_\sigma)\le o(a)\) y por eso
\[
 v(q+\sigma\kappa)-v(q)-\sigma\kappa e_\sigma
 =-\Gamma_q(x)+\sigma\kappa(x-e_\sigma)\le o(\kappa a).
\]
No se usó diferenciabilidad de \(v\) en esta elección. Los precios perturbados siguen dentro de una ampliación fija del compacto.

### 6.2. La cota de déficit a una sola edad

Con \(t_-=b^{-2}M^{-4}\) y \(S=b^{-2}M^{-2}\), se tiene \(F(t)\le C\sqrt{tL}\) para \(1\le t\le S\). En efecto, la pérdida determinista en la banda es \(\le bs+C\), ya que el desplazamiento puede apartarse en dos unidades de una dirección del intervalo. Para \(s\) grande el margen interior es uniforme. Se integra (1.11) con corte de probabilidad en uno y se cobra la cola por encima de \(s\) usando el tope determinista \(C(1+s)\) del déficit. El coste es \(O(\sqrt{s\log(2+s)})\). Como \(b\sqrt S=1/M\), se obtiene la cota anunciada.

Para invertir la desigualdad en \(S\), \(N=\lceil S^4\rceil\) y (1.10) dan
\[
 \frac{m_q(2NS)-m_q(NS)-NSv(q)}{N}
 \le C\sqrt{NS\log(2NS)}/N=o(1).
\]
De aquí se escoge un \(k\) **determinista** entre \(N\) y \(2N-1\). Para \(n_\pm\) como en la prueba cada \(Y_n\) tiene media \(\le1\). En acceso \(Y_n^-\le D(S,n)\). En falta de acceso se espera desde el mismo destino, a coste a lo sumo \(Sv(q)+|h_n(kS)-h_0(kS)+qn|\) en la parte negativa. Esta variable usa sólo el prefijo y tiene media polinómica en \(S\). La falta de acceso se decide en el último intervalo independiente y tiene probabilidad exponencialmente pequeña. Así \(\mathbb E|Y_n|\le1+2F(S)+O(1)\).

La diferencia entre las dos lecturas es un incremento espacial corregido de longitud \(aS+O(1)\) y edad \(\asymp S^5\). El hecho de que la edad sea mucho mayor que la duración cuya pérdida se mide es esencial. Aquí \(aS\to\infty\), \(aS+O(1)\ll(S^5)^{1/3}\) y \(\log S\asymp L\). Luego (7.11) da \(\mathbb E|Y_{n_+}-Y_{n_-}|\gtrsim\sqrt{aS}/L\), de donde (9.5) por la desigualdad triangular. Esta aplicación no necesita la versión posterior de la cota inferior.

### 6.3. Selección de duración y tres condiciones de §4

Sea \(H_*=\sup_{1\le s\le S,n\ \mathrm{en\ banda}}\mathbb E D(s,n)/s^{1/4}\). La parte de \(F(S)\) con \(s<1\) es acotada. Por (9.5), \(H_*\gtrsim\sqrt a S^{1/4}/L\to\infty\). Hasta \(t_-\) la razón entre la cota superior y esta cota inferior es
\[
 O\big(L^{3/2}M^{-1/2}/\sqrt a\big)=o(1).
\]
La pareja determinista \((t,n)\) con razón al menos \(H_*/2\) tiene entonces \(t\ge t_-\). Para \(1\le s\le t\),
\[
 F(s)\le C+2(s/t)^{1/4}\mathbb E D(t,n)
      \le 3(s/t)^{1/4}\mathbb E D(t,n)
\]
eventualmente, pues el término que permite absorber \(C\) crece ya en \(s=1\). En \(s=t\) esto da \(\mathbb E D(t,n)\ge Q/3\), y para todo \(s\) da la otra mitad de (4.2). De \(S\ge t\), \(b\sqrt t\le M^{-1}\) y \(\kappa\sqrt t\ge M\) se sigue
\[
 Q\gtrsim\sqrt{at}/L,\qquad
 bt/Q\lesssim L/(M\sqrt a),\qquad
 \sqrt{tL}/(\kappa at)\le\sqrt L/(Ma),\qquad b/(\kappa a)=1/(M^3a).
\]
Los tres cocientes van a cero y \(at\to\infty\).

Para el seguimiento, en cualquier sucesión determinista \(s\in[t/10,t]\), \(N=\lceil t^3\rceil\), se logra \(Z\ge-bNs-C\sqrt{Ns\log(Ns)}-C=-o(NQ)\) por conexión al entero próximo a \(e_\sigma Ns\). El control afín en \(q,q\pm\kappa\) con coste \(A=C\sqrt{tL}\) se instala en prefijos y sufijos de cada franja mediante malla unitaria, ventanas deterministas y una unión polinómica. Esperar hacia fuera cuesta \(O(1)\) al corregir la duración. Los conos fallan con probabilidad despreciable. La parte positiva de (9.4) dividida por \(\kappa\) es \(\alpha=o(a)\). Si \(y\) es la desviación con signo y \(z_k\) su valor final en una franja, \(U_k=\sup\max(y,z_k-y)\) satisface \(D_k\le2U_k-z_k\). Con \(|\sum z_k|\le1\), (4.8) da
\[
 \sum_k D_k\le 4NA/\kappa+2N\alpha s-2Z/\kappa+1=o(Nat).
\]
Para el término de \(Z\) se usa la cota explícita anterior y \(b/(\kappa a)\to0\). El mero enunciado \(Z\ge-o(NQ)\) no haría ese trabajo por sí solo.

En la reserva, para cada \(K\ge2\) fijo se toma \(s=t/K\). Las diferencias entre redondeos están a distancia \(\le as/2+2\) de \(ds\). Eventualmente \(as\to\infty\), por lo que sus direcciones caen en \(I_q(b)\). Fuera de probabilidad \(O(t^{-4})\), el óptimo sin restricción tiene \(Z\ge-bs-A\) y, por las mismas pruebas deterministas en ambos signos,
\[
 \kappa D_*\le 3A+bs+\kappa(a+o(a))s .
\]
Como \(A/(\kappa as)\to0\) para cada \(K\) fijo, sirve \(D_*\le2as\) con la misma constante \(C_0=2\) para todos los \(K\). El umbral en \(t\) puede depender de \(K\). En el error, el déficit con parte positiva está acotado por \(C(1+s)\), de modo que el coste medio es \(o(1)\) y la falta de acceso cuesta \(o(t^{-1})\) en probabilidad. Se cumplen las tres hipótesis incompatibles de la Proposición 4.1.

Con esto queda demostrada (9.1). Una faceta persistiría en todos los subniveles y su precio sería interior por §4. La concavidad estricta de \(g\) excluye también la igualdad en una cuerda con extremo en la frontera. Ahora \(\partial v(q)\) es un singleton y \(v'\) es continua por convexidad. El precio \(R\) y la dirección \(c\) son inversos estrictamente crecientes. Para (9.2) basta tomar \(L=d_0^{-2}\log^2(2/|x|)\). El subnivel que contiene \(c\) tiene longitud a lo sumo \(|x|/2\), por lo que no puede contener \(c+x\).

## 7. Cotejo con aplicaciones posteriores y alcance de la introducción

| Aplicación | Hipótesis que comprobé |
|---|---|
| §10, líneas 80–109 | Para \(\delta=(\log h)^{-250}\), \(s=h^{1/40}\), (9.2) da \(\exp(-C\log^2(2/\delta))>s^{-1/10}\) eventualmente porque \((\log\log h)^2=o(\log h)\). Los dos precios \(R(c\pm\delta)\) permanecen en el compacto ampliado. |
| §11, líneas 136–172 | La separación sucesiva de precios es de orden \((j+1)^{-2}\). Por (8.12) la segunda diferencia se acota por abajo por una constante por la cuarta potencia de la separación y, por tanto, por \(d_0(j+1)^{-8}\). En (5.2) con edades \(s_j,2s_j\) se obtiene el exponente \(s_j/(j+1)^{16}\). Las pruebas se leen en una ventana temporal fija antes de aplicar el control de contactos. |
| §13, líneas 20–96 | Cuando (6.3) es positiva, el índice \(k\) precede a \(j=k+1\) y se usa el déficit desplazado sólo para esta orientación. Normalizar las dos ofertas por un precio común en lugar de dos separados cuesta \(\lvert e-f\rvert\), cubierto por (6.4). El peso correcto es \(\psi(z+r)\). El supremo temporal es el de las esperanzas hasta un horizonte finito, que se retira al final. |
| §13, líneas 98–164 | La entrada física invertida tiene gradientes \(-q+\psi_0(y)-\psi_0(y-1)\). Para donante \(k+1\) espera \(k\) y se usa \(A,B\) con \((i,j)=(k,k+1)\). Para donante \(k\) espera \(k+1\) y se intercambian las familias, \((i,j)=(k+1,k)\). En ambos casos (7.9) da el déficit ordinario cero. La prueba de seguidores ocupa a lo sumo la última unidad física. La edad corta se cobra por separado. Bajo la estimación de contactos de §§11–12 esto justifica \(\tau\) fijo y permite tomar luego \(T\to\infty\) a distancia fija para la cota inferior estacionaria. |
| §§14–15 | §14 usa (8.3) incluso con velocidad de referencia \(c_0\) distinta de la del precio central de la prueba. Lo permite la formulación de §8. En el lado derecho con paso \(h/(2R_0)\), \(D\le2huR_0\), \(T=M^2 Q^2/u\), la cota fina da \(O(MQR_0)\). Para §15, reflejar el precio al trasponer extremos en (7.1) conserva las unidades por paridad de \(v\). La comparación entre \(H\) y \(K\) en los mismos relojes se deduce allí de palabras e incrementos vecinos. No se presupone una simetría exacta de leyes. |
| §16, líneas 94–173 | Para cada desplazamiento determinista \(l\) las recompensas izquierdas son \(\lfloor-qi\rfloor+ql\), enteras salvo una constante común. La separación estricta se conserva por la elección de \(\varepsilon\). El siguiente desplazamiento añade \(q\). El índice que minimiza la integral de esperanzas se elige antes de los relojes. Se usa la versión general de la ganancia, válida para cualquier signo de \(q\), y su uniformidad en el tamaño de las familias. |
| §§16, 17 y 24 | Los usos directos de (8.10) son en cortes deterministas, con unión sobre cortes antes del límite cuando hace falta. En §17 la hipótesis de control de la entrada se formula expresamente. En §24 el cambio de edad no exige renovar un reloj visitado, pues se comparan caminos de las mismas franjas y se aplican las cotas a sus extremos deterministas. |
| §§32–33 | El máximo sobre recompensas de grupos conmuta con el adjunto. La tabla de (6.3) sigue válida por orden de los grupos. En equilibrio el extremo remoto requiere un cálculo adicional, pues ya no se resta exactamente \(r\) en cada fila al trasladarla. §32 conserva ese extremo en su identidad de horizonte finito y obtiene la corrección triangular de área \(r^2/2\). §33 utiliza (6.4) con la misma vecindad de cuatro gradientes. |
| §38 y Teorema A | Las Proposiciones 4.2 y 9.1 hacen corresponder los compactos interiores de direcciones y precios. La identificación de \(g''\) y de \(v''\) remite a §38. La mera exclusión de facetas no justificaría por sí sola esa identificación. La introducción remite a ambas etapas y distingue las secuencias deterministas de precios de un límite conjunto indexado por precio. |

En la introducción, líneas 316–328, sugeriría distinguir el papel de cada cota inicial. La inferior con logaritmo se usa directamente para las facetas en §9. La superior se emplea en §8 para la convexidad inicial que se usa en §11. Son dos rutas que se reúnen al mejorar el control de contactos. La descripción actual de suficiencia conjunta es compatible con esta dependencia, pero oculta que la rama de §8 puede omitirse al leer sólo la prueba de (9.1).

## 8. Controles finitos independientes

Los controles siguientes fueron búsquedas de contraejemplos. Las pruebas uniformes están en los apartados anteriores. Para que los recuentos sean reproducibles, detallo las familias exactas y las comparaciones realizadas.

**Identidad local.** Fijé \(k=1,j=2\), alturas de las siete columnas \(-1,\ldots,5\) en \(\{0,1,3\}\). Las ofertas izquierdas \(p_0,p_1\) toman valores en \(\{-\infty,0,1\}\), \(\{0,1\}\) respectivamente. Las derechas \(q_2,q_3\) están en \(\{-\infty,0,1\}\) y no son ambas vacías. Para cada elección usé dos variantes. En la primera las ofertas rivales son todas \(-\infty\). En la segunda \(q_i=p_i-1\) en \(0,1\) y \(p_i=q_i\) en \(2,3\). Las demás filas son vacías. Evalué las cinco diferencias directas desde \(R\) en \(0,\ldots,4\) y resté las cuatro diferencias adjuntas desde \(R\) en \(0,\ldots,3\). Comparé la suma con (6.3). Para cada término positivo recalculé la lectura ordinaria de clase antes y después de la inserción y verifiqué la inclusión del intervalo de §3.1 del informe.

En las 209.952 configuraciones no hubo discrepancias. Para \(e=f\) hubo 6.480 términos positivos de cada tipo. Para cada una de las dos desigualdades estrictas hubo 1.512 del primer tipo y 3.024 del segundo. No se supuso que cada vector local artificial fuera producido por el modelo. La excepción de redacción en §3.2 sí se construyó con una historia de Poisson realizable.

**Transferencia y encuentro.** Enumeré las \(5^5\) palabras de longitud cinco sobre columnas \(-2,\ldots,2\), con dos pares de familias, escritos como conjuntos de pares sitio–recompensa,
\[
 (\{(0,0)\},\{(1,0)\}),\qquad
 (\{(-1,0),(0,-1)\},\{(1,0),(2,1)\}).
\]
Usé tres pares \((q,\psi_0(y))=(-1/8,y/4),(0,0),(1/8,-y/4)\) y \(b=0\). Son pruebas algebraicas con valores racionales y no suponen una cota numérica sobre \(r_*\). Para cada palabra calculé por separado los dos vectores de prefijo con el adjunto. Para las continuaciones inicialicé con \(f\) y recorrí la palabra hacia atrás, sustituyendo en la columna de cada marca el máximo de su valor más uno y los dos valores vecinos. La primera cara en que hay una posición que alcanza ambos óptimos al sumar prefijo y continuación da \(u,d\). La existencia de esa cara coincidió con la de un destino óptimo común.

En cada uno de los 18.750 casos probé \(z=\Delta-3/16,\Delta+3/16,-17/16,33/16\), recalculando el traslado desde la última izquierda previa a cada marca. Las 75.000 transferencias satisficieron (7.4). Para el primer nivel hubo 4.613 encuentros, 2.295 con donante izquierdo y 2.318 con donante derecho. En 1.248 desapareció la clase derecha. Verifiqué el donante y el hueco, la identidad de deuda tras borrar la marca, y la mejora al insertar inmediatamente después las \(m\) copias del índice \(d\) en la palabra imagen. No falló el número de marcas prescrito. Con sólo dos copias en el signo positivo hubo 613 casos de mejora menor que \(1/2\). La familia explícita de §4.3 del informe muestra la misma limitación para \(q>0\) arbitrariamente pequeño.

## 9. Recomendación

Conservaría los enunciados de §§5–9. En §6 explicitaría la comparación intermedia a coste \(V\). En §7 mantendría visibles las dos condiciones sobre la persistencia del traslado cuando no hay clase derecha y sobre el signo requerido para garantizar la mejora con sólo dos marcas. En §9 convendría destacar que \(k,t,n\) se seleccionan usando expectativas deterministas y que \(K\) se fija antes de enviar \(t\) al infinito. No queda una objeción matemática pendiente en el tramo revisado.
