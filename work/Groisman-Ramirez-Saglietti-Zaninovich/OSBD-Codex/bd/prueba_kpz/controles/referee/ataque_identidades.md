# Revisión adversarial de la brecha, la ganancia y la respuesta

Corte examinado en `historial/articulo_20261215_1335/`. Revisión independiente del 15 de diciembre de 2026, Santiago. Usé el texto matemático del artículo, sin consultar el estado, los controles ni dictámenes previos.

## Dictamen y alcance

No encontré una implicación falsa en §§6, 7, 13 y 32–34. Reconstruí la cuenta de los incrementos de la brecha y la del primer encuentro desde la actualización. Verifiqué el paso a los promedios, la corrección a precio distinto de cero, la lectura tras truncar y las proyecciones de la medida marcada. En §33 se puede mejorar la cota puntual a \(0\le\Pi_k\le1\). La mejora es prescindible.

El dictamen sobre las estimaciones que usan resultados de otras secciones queda sujeto a esos resultados. En particular, uso la construcción estacionaria, atracción e integridad de §3, la envolvente y la cota de ancestros de §5, la proposición de contactos de §§11–12, las unidades de §18, las estimaciones de ramas y coalescencia de §21, la convención de §27 y los resultados de exteriores y acoplamiento de §§29–31. Comprobé las hipótesis en estos usos. No es una certificación independiente de la prueba de cada uno de esos insumos ni de la identificación del paisaje.

## 1. Cuenta directa de la brecha de §6

Al insertar una marca en \(i\), la altura pasa a \(\max(h_{i-1},h_i+1,h_{i+1})\). Del lado de las ofertas antiguas, una lista que usa esa marca tiene que estar antes en \(i-1,i,i+1\). Por tanto la nueva oferta en \(i\) es la anterior más uno y a cada vecino se le ofrece el valor **anterior** de \(i\). Esta regla también vale con oferta \(-\infty\) y al maximizar sobre un grupo de destinos.

Para una fila viable sea A la comparación estricta \(p_i>q_i\) y B la opuesta débil. Una inversión contradice Monge tomando los destinos que realizan las dos ofertas cruzadas. En una fila vacía no hay oferta ni clase. Enviar una oferta a una fila de la misma clase o vacía conserva la clase del emisor en el máximo de las dos ofertas. Así, después de restar \(R\) en cada lectura, los adjuntos a izquierda del último A se cancelan con las actualizaciones de igual índice, y los situados a derecha de \(j=k+1\) con las de índice una unidad mayor. Los emisores vacíos dan incremento cero en ambas lecturas. Con una sola clase vale la cancelación en toda la recta.

Con la notación \(e,f,x,y,w,A,A',B,B'\) de §6.2, las tres lecturas directas son \(R\vee A',R,R\vee B'\). Las adjuntas en \(k,j\) son

| Comparación | En \(k\) | En \(j\) |
|---|---|---|
| \(e>f\) | \(R_{\ne j}\vee A'\) | \(R\vee B\) |
| \(e\le f\) | \(R\vee A\) | \(R_{\ne k}\vee B'\) |

En efecto, si \(e=f\), el envío desde \(k\) conserva a \(j\) en B y el envío desde \(j\) toma \(k\) para B. Si \(j\) está vacía, \(f=-\infty\), se usa la primera línea y se anulan ambas diferencias. Restando los incrementos, en la primera línea quedan \([w+f-\max(R_{\ne j},A')]^+\) y \([y+f-\max(R,B)]^+\). En la segunda quedan \([x+e-\max(R_{\ne k},B')]^+\) y \([y+e-\max(R,A)]^+\). Es una cuenta para la suma sobre las columnas. El sumando de una columna aislada puede tener cualquier signo.

Escribo \(v=V_k-1\). En la primera línea con primer término positivo, \(R=w+f\), \(\Gamma_1+e-f\le w-y\le v\) y \(0\le R-x-e\le w-x\le2v\). La otra orientación intercambia los dos extremos. Si es positivo el segundo término, \(y+\min(e,f)>R\ge\max(x+e,w+f)\), lo que acota cada uno de los cuatro sumandos en la estimación local por \(v\) y excluye al primero. La contribución positiva exige dos filas vecinas viables y \(J_k\).

### Integración y asignación a las marcas

En un corte fijo, los emisores posibles se reducen a la unión de los soportes futuros y sus vecinos derechos. Para los incrementos absolutos se resta una altura de referencia y se suman gradientes absolutos en el intervalo pertinente. Los radios y las recompensas del futuro tienen momentos finitos y son independientes del perfil a ese corte. Esto da integrabilidad en un horizonte finito y uniformemente en conjuntos acotados de \(z\). Al mover el corte, una marca pasa del futuro al pasado. La fórmula de inserción para la suma de esos saltos da la identidad integral de §6.1.

Al final se lee \(F+(X_{n+1}-z-r)^+\). Al inicio se lee a lo sumo \(F+(X_n-z-r)^+\) porque para la línea \(h_{i+1}=h_i-r\). Integrar contra \(g_0''(z+r)\ge0\) da la desigualdad en el sentido publicado. La parte afín cancela por igualdad de medias.

La monotonía de cada máximo ordinario de clase se sigue prolongando una oferta ganadora al próximo corte. Una comparación contraria en ese corte se transportaría por el mismo prefijo al anterior, con el rigor exigido en cada sentido. Vale también al aparecer una clase desde \(-\infty\). Para \(e>f\) cambio todo el pasado por traslación de una columna, \(\bar h_i=h_{i+1}\), antes de insertar. Para \(e\le f\) uso \(\bar h=h\). En la primera orientación la línea de la muestra ordinaria es \(-ri-r\). La constante es común a todas las marcas de la suma que se obtiene con Mecke.

En el orden de la tabla de §6.3, los topes previos de la clase cobrada se obtienen retirando \(j\) de B, enviando \(f\) a \(j+1\) y elevándolo en \(j\), retirando \(k\) de A, o enviando \(e\) a \(k-1\) y elevándolo en \(k\). En los dos envíos la fila vecina del otro lado conserva su clase. Después de la marca quedan disponibles, respectivamente, \(w+f,y+f,x+e,y+e\). Los dos intervalos de cobro posibles terminan en \(R\) o \(y+\min(e,f)\). Cada caso y columna determinan \(k\).

A orientación fija, antes de insertar, ni \(V\) ni \(\bar X_n\) dependen de \(z\). La estimación local y el costo de pasar de la lectura desplazada a la ordinaria dan \(|z-\bar X_n|\le CV\). Para \(V>B_0\) se pagan longitud y altura \(CV\) y peso \(e^y\). La cola \(C(1+T)e^{-cv}\) resulta del número medio de filas futuras y §5. Para \(V\le B_0\) la inserción altera cualquier lectura terminal a lo sumo \(CB_0\). Así, en la imagen las cargas caben en una banda de ancho \(CB_0\) bajo el máximo final y \(|z-X|\le CB_0\). La variación de la clase en esa banda es a lo sumo su ancho, también si parte de \(-\infty\). Hay otra longitud \(CB_0\) en \(z\), con peso \(\le C\psi(X)\) por \(\theta B_0\le1\). Esto prueba el costo de §6.4. Las dos traslaciones se hacen en integrales separadas a corte determinista. No se exige una traslación aleatoria simultánea para todos los cortes.

## 2. Adjunto, primer encuentro y supresión de §7

La inversión temporal de una lista intercambia entrada y salida de cada salto. En el adjunto el donante es la columna de la marca. Para un precio fijo fuera de la clase residual, el índice del último izquierdo antes de cada marca es predecible. Cada conjunto finito de índices nuevos usa sólo los originales de ese conjunto y sus vecinos derechos más el auxiliar. Cada destino tiene exactamente una fuente de tasa uno y las fuentes activas son distintas. La compensación del producto de potencias de los conteos tiene deriva proporcional a \(\sum_i(\theta_i-1)\). El exponencial compensador de §7.2 da la función generadora condicional de incrementos de Poisson independientes. Cuando desaparece la clase derecha sigue siendo necesario mover las marcas izquierdas.

Una trayectoria que gana la comparación global conserva su clase antes de los usos. Trasladar A una unidad a izquierda preserva las recompensas físicas y la corrección \(+q\) deja como pérdida máxima \(\lambda\). La trayectoria de B conserva sus posiciones. El precio \(z\) se mantiene fijo para verificar esta ley.

En \(\mathcal C\), \(\Delta=F-G\) pertenece a \(\alpha-\beta+\mathbb Z\) por el terminal común. Antes del primer encuentro, en un sitio óptimo de B, \(P_i-Q_i=\Delta\) permitiría también un óptimo de A. Luego \(P_i-Q_i\le\Delta-1\) allí, o bien \(P_i=-\infty\). En un sitio óptimo de A la diferencia es al menos \(\Delta\). De aquí salen, para \(1/8<\Delta-z<1/4\), las prioridades opuestas incluso en presencia de otros empates.

Todos los sitios óptimos de A están antes a izquierda de los de B. La columna donante determina qué familia salta y a qué vecino, de modo que hay un solo par distinguido de marca y aterrizaje \(d\). Los dos prefijos en la muestra trasladada quedan en \(d-1,d\), el auxiliar queda en \(d\) y el valor de B allí, con precio, es \(a-g_0\). El silencio de los tres relojes antiguos mantiene libre \(d\). Con \(m\) auxiliares se hacen \(m-1\) permanencias y un salto. La diferencia respecto de \(F\) es al menos \(m-1-g_0-q-\lambda\), que basta con \(m=2+\lceil\sup|q|\rceil\), o con dos si \(q\le0\).

El encuentro usa el futuro. La compresión se puede hacer tras fijar por Mecke el donante, el tiempo y \(d\). El conjunto desplazado se cierra bajo sucesores de la misma columna o vecina en la ventana. Se preservan los órdenes correspondientes y los demás intercambios conmutan, incluso a distancia dos porque sólo escriben máximos en un vecino común. Se preserva el operador futuro para cada semilla y por ello el conjunto de posiciones óptimas en todo corte hasta la cara posterior del encuentro. El conjunto movido se recupera por las mismas cadenas. El jacobiano inverso en \(N_\rho^+\le l\) es a lo sumo \((1+1/l)^l\le e\). La unicidad evita multiplicidad al deshacer Mecke. No hay condicionamiento que asigne ley fresca al reloj observado en el encuentro.

Para la supresión, con \(k\) el menor sitio y \(h_d\) el valor de continuación, \(F=P_k+h_d,\ G=Q_{k+1}+h_d\). Después de borrar, \(F^0\le F,\ G^0\le G\), con igualdad al menos para quien esperó. Por eso

\[
\max(F^0-P_k,G^0-Q_{k+1})-h_d=0 .
\]

Una igualdad para cada familia sería falsa. Por ejemplo, para A en 0, B en 1, ofertas iniciales nulas, \(f=0\) y sólo dos marcas adjuntas, primero en 0 y después en 1, A puede saltar a 1 y luego permanecer allí. Antes de borrar ambos óptimos valen 1. Al borrar la primera marca, A obtiene 0 y B conserva 1. El ejemplo tiene un encuentro óptimo en la primera marca y admite \(z=-3/16\).

## 3. Uso de los contactos en §13

En la cota superior se toma la línea de precio \(r\), destinos simples y \(\rho=rn\). Con \(a_0=-T_0\), \(\Omega=\psi\) es acotada para el umbral elegido y su cociente de traslación está acotado por \(e^{\sqrt{|t|}}\). El normalizador es a lo sumo \(M_n\). En una interfaz contribuyente se usa \(h_{\iota_k(i)}\) en toda fila viable. Al restar \(e=P_k\) del máximo, normalizar la segunda familia por separado cuesta a lo sumo \(|Q_j+rn-z-e|\). En particular

\[
0\le D'_k\le |R-x-e|+|e-f|.
\]

Se integra en \(z\) antes de quitar la interfaz. En la clase \(m\le V_k<m+1\) quedan dos factores \(C(m+1)\) y \(e^{C\sqrt{m+1}}\omega_k\). El evento restante usa \(J_k,D'_k\) y la envolvente al mismo tiempo, independientes del parámetro de integración. La cola exponencial de §11 domina esos factores y \(w(C(m+1))\). Se repone el normalizador una sola vez. La recurrencia \(M_{n+1}\le(1+C\theta^2)M_n\) con \(\theta=\epsilon\min(x/n,x^{-1/2})\) da la cola de §13. La partición diádica hasta longitudes \(\asymp p^3\) suma para \(p\ge4\) y los demás órdenes se obtienen por monotonía.

En la cota inferior se integra la longitud de precios, a lo sumo \(1/8\), antes de relajar las restricciones de la marca impuesta. En tiempo físico el corte es \(-u\), de edad \(T-u\), y el precio de la banda inicial es \(-q\). Si dona \(k+1\) se usa \(i=k\) con familias A,B. Si dona \(k\) se usa \(i=k+1\) y se permutan las familias. El déficit ordinario es cero en las dos orientaciones. A sitio y tiempo fijos, las cadenas posteriores del adjunto quedan antes del corte físico en la última unidad disponible. La cota condicional vale dados los extremos que pide §11. El déficit puede depender de las cadenas y se retiene al usar la estimación integrada. Los costos \(C\rho\) para edades menores que \(\rho\) y \(Ce^{-cl}\) en las demás permiten fijar primero \(\rho\) y luego \(l\).

Para los dos sitios de §7.6, \(q=-r,\alpha_{-j}=-rj\), de modo que desplazar A corrige exactamente el precio. La monotonía del primer momento absoluto resulta de las partes positivas centradas. Los ancestros a mitad de tiempo dan masa al menos \(1/16\) en precio para \(j<n\le c_0T^{1/3}\) después de Markov. Con dos auxiliares por reflexión, sumar da \(c(n-1)\tau^2\le 2(4M_n+1)M_n\). La comparación de una y dos marcas en cero bajo silencio de los vecinos da \(M_n\ge e^{-3}/2\). Con \(\tau\) fijo, atracción e integrabilidad uniforme a \(n\) fijo se obtiene la cota inferior estacionaria para ambos signos. Los controles son uniformes en compactos interiores de precios.

## 4. Horizonte remoto y término de centrado de §32

El cambio \(H_i\mapsto H_i+\delta i\) puede producir gradientes no enteros. La cota superior de coalescencia se usa a través de su prueba. A precio \(r'=r-\delta\), las oscilaciones iniciales corregidas son exactamente las de \(H\) a precio \(r\). Se aplica §13 en las ventanas de radio \(R_T(r')\), con \(B_T(r')=\sqrt{R_T(r')}\). El perfil es independiente de la lámina y sus gradientes son estacionarios en el espacio. La comparación desde un sitio, el confinamiento y el conteo de ramas de §21 dan \(O(1)\) orígenes medios en \(1+\lfloor R_T(r')\rfloor\) sitios. La probabilidad de cambio por arista es \(O(T^{-1/2})\) por §18.

Para \(a=\lceil z\rceil+2,\ L=\lfloor T^{1/4}\rfloor\), la diferencia entre los datos en escalera y los inclinados queda en un intervalo de longitud \(a\) para cada fase. En un tramo de origen inclinado fijo \(i\), la diferencia de salidas es el máximo de una función decreciente en sentido amplio, dada por los orígenes \(\le i\), y una creciente en sentido amplio, dada por los \(\ge i\). Es Monge con \(K_i\) finito en ese tramo. La variación cuesta a lo sumo \(2a\) y el paso al tramo siguiente \(a\). Al sumar en las \(L\) fases y promediar espacialmente se obtiene \(O(LaT^{-1/2})=O(a/L)\) por arista. La inclinación frente a la base cuesta \(a/L\) una sola vez por orden y conservación. La integridad se necesita para la base y las escaleras. Así se controlan simultáneamente las dos familias de fases.

Un escalón ascendente en un origen casi óptimo \(i>i_0\) vence a todos los sitios menores porque \(a>z\). La ganancia es constante en el intervalo de destinos. Un ganador de la escalera en el extremo izquierdo es entonces \(i'\ge i\). Cruzándolo con el origen base \(i_0\) al extremo derecho se obtiene acceso de \(i'\) a todo el intervalo. El acceso hacia atrás incluye \(i\) y las diferencias del núcleo quedan encerradas entre iguales en \(i_0,i'\). La orientación opuesta usa el escalón descendente entre \(i\) e \(i+1\). Esto explica por qué la conclusión cubre todos los orígenes, incluidos los empatados.

Para dos entradas estacionarias independientes con la misma lámina, la misma forma de la diferencia en un tramo común acota su variación por dos veces la oscilación. En \(m\) aristas, §13 y Cauchy–Schwarz al fallar el origen común dan por arista \(O(m^{-1/2}+\sqrt m\,T^{-1/4})\). Con \(m=\lceil T^{1/4}\rceil\) se obtiene \(O(T^{-1/8})\).

En la cuenta de los grupos se usa \(q_i=Q_i-z\) y \(Y=G^+-F+r\). El extremo final es \(F+(Y-r-z)^+\). En el inicial, \(D=G'-G,\ |D|\le V\). La diferencia entre \(R_z(-T)\) y \(F+(X-z)^++D\mathbf1_{\{X>z\}}\) sólo puede costar \(2V\) en \(|X-z|\le2V\). Si vale la alineación hasta \(4V\), todo casi ganador de grupo en esa tolerancia es casi ganador en el destino realizador, luego \(Q_i-P_i=X\). Los ganadores de \(G'\) tienen déficit en \(G\) a lo sumo \(2V\). Los rivales que podrían invertir la clase ganadora tienen déficit a lo sumo \(V\). Por tanto desaparece el error salvo posiblemente en \(z=X\).

Con el umbral determinista \(4C_1\log T\), la probabilidad de fallo es \(O(n^2(1+\log T)T^{-1/4}+T^{-4})\). Integrar la banda y usar \(\|V\|_4=O(\log T)\) da \(O(nT^{-1/10})\). La condición \(T\ge(2+n)^2\) permite absorber los logaritmos.

Dados la lámina y la otra entrada independiente, \(\mathbb E[D\mid\text{esos datos}]=-r\) por traslación de los gradientes de \(H\) y \(\mathbb E(H_1-H_0)=-r\). No se precisa independencia entre \(H_1-H_0\) y el perfil reanclado en 1. Restando a precio fijo el indicador de \(\widehat X>z\) antes de integrar, el costo queda acotado por \(\mathbb E[(V+|r|)|X-\widehat X|]\). La discrepancia de contrastes es a lo sumo la suma de las discrepancias de gradientes en las \(O(n^2)\) aristas, aun con recompensas arbitrariamente grandes. Separar \(V>C_1\log T\) da \(O(n^2 T^{-1/10})\).

Se obtiene así convergencia en \(L^1(dz)\) al lado derecho de la identidad

\[
\int_{-\infty}^0\mathbb E\sum_k\Gamma_k(u,z)\,du
=\mathbb E[(Y-z-r)^+-(X-z)^+]+r\mathbb P(X>z).
\]

Con \(t=z+r\), el exceso sobre la diferencia de partes positivas a umbral común es

\[
\mathbb E\left[(X-z-r)^+-(X-z)^+ +r\mathbf1_{\{X>z\}}\right].
\]

Para cada \(X\) la función interior es un triángulo no negativo entre \(X-r\) y \(X\) de área \(r^2/2\), incluso para \(r<0\). Como \(|t-X|\le |r|\) en el soporte, sustituir \(\phi(t/s)\) por \(\phi(X/s)\) cuesta a lo sumo \(|r|^3\operatorname{Lip}(\phi)/(2s)\). La igualdad de medias de \(X,Y\) permite integrar la diferencia a umbral común restando la parte afín sobre \(t<0\). La monotonía de las contribuciones integradas en el horizonte da la identidad para casi todo \(z\), la cota remota y \(\mathbb E[Y^2-X^2]/2=M-r^2/2\).

## 5. La medida de contacto y el registro de §33

La primera extensión a equilibrio puede hacerse con holgura uno en el déficit. A corte fijo, las ofertas tienen soporte finito y un exceso estricto de envolvente tiene testigo finito. Atracción en ventanas finitas y Fatou sobre sitios y cortes bastan. La última desigualdad condicional de §33.1 se prueba por separado. Al quitar las últimas \(t\) unidades, en la clase de longitud \(\le a\) y envolvente anterior \(\in[b,b+1)\), el déficit con las mismas ofertas es \(\le z+Ca+b+1\). Esta condición pertenece a la información de los extremos. La probabilidad condicional del evento y la clase es a lo sumo la media geométrica de las dos cotas aplicables. La suma converge porque \(\log w(x)=o(x)\).

En cada consulta determinista, la evolución auxiliar de duración \(L\) desde el perfil real vuelve a dar gradientes estacionarios independientes de las ofertas. Esta sustitución es válida **antes** de introducir una función del contraste original. Para la estimación integrada se puede intercalar la lámina auxiliar entre el pasado real y las listas futuras. Si el ganador ordinario \(i_*\) está a derecha de \(k\), basta una marca en \(i_*+1\) para alcanzar la posición desplazada. \(i_*\) está determinado dados los extremos, por lo que el costo condicional de la falta de esa marca es \(e^{-L}\). Con la cota del aumento en \(k\), esto da \(D(h)\le D'(g)+g_k-h_k=O(L)\) fuera del costo indicado. El factor \(O(L^2)\) por la integral en precio se absorbe en la cola exponencial.

El corte de longitud \(R_0\) en las listas auxiliares altera las lecturas sólo si hay una lista más larga en las filas viables o su vecindad. \((3L)^{R_0}/R_0!\) absorbe el volumen polinómico para \(L\le\log n\). El costo en el test se paga después de imponer \(|z-X|\le C_4L\). Cerca del tiempo terminal, \(J_k\) exige un radio de orden \(n^{4/5}\) para una duración \(O(n^{2/3})\). Lejos se usan la cota remota de §32 y la coalescencia de los destinos extremos. Por ejemplo, el exponente \(D'_0>60\) basta para que \(n^2(n^{D'_0}/2)^{-1/10}=O(n^{-4})\). Los bordes físicos de las celdas son \(O(n^{1/3})\) y caben en los márgenes.

### Comprobación de lo que determina el registro

Con \(E(t,i)=h_i(t)+ri-t v(r)\), las recompensas de grupo corregidas de §27 hacen que \(P_t^d(i)=P_i^d-ri+t v(r)\). Se cancela exactamente el término \(-rm\) de §30 y queda

\[
A^d_{i,m}=h_{i+m}+P_i^d-F_d.
\]

En cada inserción para \(\Pi_k\) se comparan las esperas en todos los sitios con los tres predecesores del sitio que recibe la marca, sumando uno sólo a la permanencia. El máximo es al menos cero. Ninguna entrada en el piso puede ganarlo. La posición posterior mínima y luego el predecesor mínimo dan las caras de la trayectoria inferior por cierre bajo mínimo y consistencia. La coincidencia antes y las posiciones \(k,j\) después caracterizan la separación. Mecke en horizonte finito da la probabilidad de una separación en ese intervalo. La coalescencia al retroceder en el tiempo lleva la masa total a uno.

Además, si la inserción en \(k\) sirve, ambos estaban antes en \(j\). El salto \(j\to k\) debe vencer estrictamente la permanencia en \(k\), pues en caso de empate el predecesor inferior sería a lo sumo \(k\). Por tanto \(h_j>h_k+1\). Si sirve la inserción en \(j\), ambos estaban en \(k\) y el salto \(k\to j\) requiere \(h_k\ge h_j+1\). Son incompatibles. Esto demuestra la mejora puntual anunciada.

Para \(\mathcal H^\sharp\) se leen los dos déficits centrales por \(m=0\). Tras superarlos, un piso en \(A^1_{k,m}\) para \(-1\le m\le3\) contradice \(V(h)\le C_4L\), pues \(|h_{k+m}-h_k|\le3C_4L\) bajo ese filtro. Se usa \(a=z-X\), de jacobiano uno. Las comparaciones en \(k,j\) son las de \(A^1_{i,0}\) con \(A^2_{i,0}-a\), y la comparación cruzada de \(e,f\) usa \(A^1_{k,0}\) y \(A^2_{j,-1}-a\). En cada caso al menos una entrada central es conocida con precisión y \(|a|\le C_4L\). El valor de \(X\) no se necesita.

La fila izquierda ofrece, después de restar \(F\), \(\max_m(A^1_{i,m}+K^0(i+m,i))\). La derecha ofrece \(\max_m(A^2_{i,m}-a+K^0(i+m,i+1))\). Variar el destino auxiliar da también los términos locales. Los desplazamientos caben en \(R_0+3\le2R_0\). Toda lectura desde el piso aporta a lo sumo \(-10L_0+R_0+C_4L+1\), mientras que esperar da en los términos locales una cota inferior \(-C_5L\) **antes** de ensayar \(V(g^0)\). En los máximos que excluyen una fila central queda la otra. Se pueden descartar todas las entradas recortadas incluso para decidir el propio filtro auxiliar. Se necesitan todas las filas del registro. La traslación espacial de la ley auxiliar y el uso de los mismos \(n,L,C_4\) preservan esta lectura en celdas trasladadas.

## 6. Condicionamientos e intervención de §34

Para una celda determinista el exterior contiene el pasado anclado antes de las regiones y los relojes fuera de la región. Ambas inserciones están dentro. Mecke condicional y la unicidad dan \(p_C\) igual a la probabilidad ordinaria condicional de que el par de separación esté en \(C\). En particular \(p_C\le1\). El acoplamiento de §§30–31 con dos copias del mismo exterior da \(p_C\ge p_*\) en un exterior admisible. Bajo la medida de separación normalizada, la transición al descendiente \(D\) pesa la ley ordinaria de los relojes revelados por \(p_D/p_C\). Esto sale de la torre y de la partición en celdas. Los exteriores están anidados y el estado fino determina los anteriores.

En una respuesta positiva se satisfacen \(J_k\), los filtros reales y \(D(h)\le2C_4L\). La cota de retroceso paga \(Ce^{-cL}\) por los pares malos. Los extremos de \([P_j-P_k,Q_j-Q_k)\) son enteros cuando son finitos y la desigualdad es estricta. El primero está acotado superiormente por \(h_k-h_j+C_4L\), el segundo inferiormente por \(h_k-h_j-C_4L\). El entero admisible más próximo a cero tiene tamaño \(O(L)\), incluso con un extremo infinito.

Se refrescan cuatro columnas fijas para cada par determinista. Con los vecinos exteriores silenciosos, el primer cuarto eleva \(k\) sobre las alturas anteriores relevantes. El segundo copia estrictamente \(k\) en \(j\). Si el entero es negativo, dos permanencias en \(j\) permiten la copia estricta de regreso a \(k\) en el tercero. El cuarto produce la diferencia exacta. Un camino que usa marcas centrales nuevas no puede salir por un vecino silencioso. Los dos nuevos sitios superan los déficits centrales y la comparación débil para el primer grupo y estricta para el segundo determina los ganadores inferiores. El último copiado separa las trayectorias. Después de \(u\) una reunión contradiría \(J_k\) por intercambio.

La probabilidad de los conteos exigidos dado el entorno antiguo es al menos \(e^{-C_9L}\). Se refresca en todos los resultados y se restringe al éxito sólo al comparar las masas. Para cada par, la ley marginal del refresco irrestricto dado el exterior es la ordinaria. En esa única ley, la separación fija la arista y deja un conjunto de tiempos de longitud a lo sumo \(L\). Así se obtiene \(m_{g,C}\le1+CL^3e^{C_9L}\). Para la frecuencia se repite sin condicionar, pues todo el cambio queda dentro de todas las regiones de la pareja probada y la nueva separación dista a lo sumo \(L\) en tiempo. El enunciado simultáneo de §29 con \(A=2\) cubre esa distancia.

Finalmente, la primera celda admisible a partir del paso \(b_0\) es detectable en el estado en que se alcanza. Allí \(m_{g,C}\le A_np_C\). Proyectar los eventos disjuntos de parada a \(b_0\) y pagar el fallo de frecuencia da la dominación salvo la masa excepcional. Se añade una vez la masa de respuestas malas. La identidad \(m_D-f_Dp_D=(m_D-A_np_D)^+\) sigue siendo cierta en \(p_D=0\). En particular la deducción no requiere una continuidad absoluta previa de una medida frente a la otra.

## 7. Intentos finitos de refutación

Hice ensayos en memoria como comprobación adicional. Las cotas uniformes de arriba se sustentan en los argumentos analíticos.

* En 74.040 configuraciones calculé la suma de cambios directos menos adjuntos, las dos fórmulas locales y las cotas de cobro. Usé ofertas en \(\{-\infty,-2,0,2\}\), dos filas con las cinco alturas locales en \(\{-2,0,2\}\) y cuatro filas con alturas en \([-5,5]\) elegidas con semilla 1512. Retuve clases ordenadas con soporte no vacío. Hubo 972 interfaces seguidas de hueco, 9.240 igualdades \(e=f\) y 3.329 contribuciones positivas, de ellas 2.217 en igualdad.
* En 21.380 listas adjuntas comparé las posiciones óptimas vía prefijos y continuaciones, la supresión y la ganancia con auxiliares. Usé todas las palabras de longitud 1 a 6 sobre cuatro columnas para tres datos y 5.000 pruebas adicionales de longitud hasta 49 con semilla 91891. En los 6.176 encuentros se verificó el déficit cero. En 6.082 cayó estrictamente el óptimo de una familia. En 1.062 desapareció la clase derecha. Se probaron ambas direcciones del salto con \(\Delta-z=3/16\).
* En 58.500 posiciones contrasté \(\Pi_k\) leído tras truncar con el óptimo recalculado al insertar. Para la respuesta probé 87.904 lecturas en contactos, con \(R_0=4\), piso \(-100\), \(L=4,\ C_4=2\) como parámetros finitos de prueba y semilla 8817. Calculé el perfil auxiliar con presupuesto de marcas por programación dinámica y las entradas de \(K^0\) por enumeración de sublistas. En el lado ordinario usé la diferencia directa de operadores y en el registro las fórmulas locales a precios relativos semienteros. Hubo 255 contactos con integral positiva, 254 con alguna entrada finita recortada. No hubo discrepancias.
