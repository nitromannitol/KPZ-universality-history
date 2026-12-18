# Revisión adversarial de [194] · Curvas disjuntas casi óptimas en dos ventanas

**13 de diciembre de 2026. Dictamen favorable a (1)–(7).** Revisé [194](194_curvas_disjuntas_casi_optimas_en_dos_ventanas.md), versión 76c151e6ef29, en particular las aplicaciones de [185, (2)](185_aproximacion_bilateral_de_las_curvas_por_accion.md), [192, (1)](192_repulsion_conjunta_de_bloques_de_particulas.md) y [193, (2) y §3](193_prolongacion_de_cadenas_con_tiempos_distintos.md). No encontré una laguna. La referencia publicada del comienzo queda fuera de los insumos. La prueba admite puntas elegidas en el paisaje dentro de las ventanas fijas y exige disjunción en todo el intervalo cerrado.

## 1. Reducción y orden de los parámetros

En el espacio de curvas continuas, el déficit respecto a las propias puntas es el supremo de las pérdidas en particiones con parámetros racionales relativos, por continuidad. La condición sobre la suma de los déficits es boreliana también con puntas variables. La separación estricta de las $k$ curvas equivale a que el mínimo entre todos los pares y tiempos sea positivo. La proyección del evento con las curvas incluidas es medible en la completación.

En [166, (1) y §4] se toman parámetros $(H,s,x,y-x)$. La aplicación desde las coordenadas normalizadas es
$$
 (X,u)\longmapsto (x+H^{2/3}X+(y-x)u,\ s+Hu).
$$
Los términos adicionales del paisaje transformado se suman por telescopado en cualquier partición. Por ello cada déficit se divide por $H^{1/3}$, los radios se convierten en $e$ y se preserva la disjunción. La invariancia se usa para cada elección determinista de los centros y tiempos. Tras este cambio las constantes serán independientes de ellos.

Se puede fijar $P=k^2+1$. Para $a\ge1$ o $e$ separado de cero según $k$ se usa la cota trivial ampliando $C_k$. En el resto, $L=\log(2/e)\ge1$, $h=e^{3/2}L^{-1/2}\le1$. Se hace $n\to\infty$ con $k,e,a$ fijos. En particular $b=\lfloor nh\rfloor\ge\max(k,nh/2)$ y $ew\ge1$ eventualmente. Sólo las constantes de las cotas que sobreviven al límite deben ser uniformes en $e,a$.

## 2. Centros, escalas y libre de Poisson

Para $\ell=n^{80}$ se tiene
$$
 S=n^{121/3},\qquad w=2n^{242/3}=2S^2,\qquad w/(n\ell)=2n^{-1/3}.
$$
Se puede tomar $\nu=1$ en [87, (1)] y [184, §1]. Los extremos de ambas consultas pertenecen a $\mathcal D_2$ y los tiempos $-b/n,1+b/n$ producen exactamente los niveles $-b,n+b$ en [58, (1)]. El centro de visitas de $d$ filas es $d g(\ell)+b_\ell w(y'-x')$. Para $d=n,n+2b$ se cumple $n\le d\le3n<\lceil n^{8/5}\rceil=m_0$ eventualmente. En [57, (1)] los coeficientes de base son entonces $A,\beta$ de [194], con $\widetilde e_d=e_{m_0}\le \ell^{-3/2000}$ por [55, §1]. Como $s_d/S=(d/n)^{1/3}$ y $w/w_d=(n/d)^{2/3}$ están acotados, ambos errores normalizados tienden a cero. Esto cubre uniformemente la consulta central para $|x'|,|y'|\le1$ y la ampliada en posición cero.

Para los dos máximos libres de (2), la ventana temporal tiene longitud $O(n^{81})$ y hay $O(n)$ filas. En cada intervalo de longitud $c\log n$ cabe uno interior de extremos enteros y longitud al menos $c\log n-2$. La probabilidad de vacío de éste es a lo sumo $\exp(2)n^{-c}$. Incluso la unión sobre todos los pares de enteros y filas cuesta sólo $O(n^{163})$ ensayos. Para el control superior se amplía cada intervalo corto en a lo sumo dos unidades y se usa la cola de Poisson a un múltiplo suficientemente grande de $n\log n$, de costo $\exp(-c'n\log n)$ por ensayo.

En un libre se pueden repetir cortes en filas vacías. Mezclarlos con los de la partición igual en la proporción de §2 deja cada duración al menos $2c\log n$ y mueve cada corte a distancia a lo sumo $2cd\log n$. Por fila, las marcas originales perdidas al tomar los interiores están en dos ventanas cortas, incluidos los posibles empates con los cortes. Queda al menos una visita en cada interior. Así la diferencia entre libre y visitas está entre cero y $O(n^2\log n)=o(S)$. Es suficiente hacerlo en las dos cajas de puntas deterministas. La comparación en el mismo paisaje de [87] y la continuidad al pasar de $b/n$ a $h$ dan (2) conjuntamente.

## 3. Los dos controles en (3)

El incremento espacial de $J$ en una arista de longitud $e2^{-j}$ a tiempos $0,1$ tiene la cola gaussiana de [87, §6]. Con constante $A_P$ en el umbral indicado, el costo de todas las aristas es
$$
 C\sum_{j\ge0}4^j\exp(-c A_P^2(L+j))\le C_P e^P
$$
eligiendo $c A_P^2>\max(P,\log 4)$. Se puede ir del origen a cualquier punto del cuadrado por aproximaciones con a lo sumo dos aristas por nivel, incluido el inicial. Se suma $\sqrt e\sum_j2^{-j/2}\sqrt{L+j}\le C\sqrt{eL}$ y se paga $4e^2$ por la parábola.

Para la segunda línea la distancia temporal de [87, (12)] es $\sqrt 2 h$ y el desplazamiento respecto a la recta es cero. Con umbral en unidades de esa cota $A_P L^{2/3}$ se paga $C\exp(-c A_P^{3/2}L)$ y el error es $O_P(h^{1/3}L^{2/3})=O_P(\rho)$, con constante dependiente de $P$. El caso de $h$ real se obtiene por continuidad aproximando $h$ por diádicos. La desigualdad estricta del fallo permite pasar por Fatou.

## 4. De las curvas al evento central

Se toma una subsucesión que realiza el límite inferior de $\Pr(\mathcal B_n)$ y una extracción con convergencia casi segura de las comparaciones uniformes y acierto eventual de [185]. Los fallos se pueden hacer sumables en la extracción, con el mismo paisaje en todos los índices. En una muestra de $\mathcal E$ se fija una sola familia testigo. Cada déficit $a_i$ pertenece a $[0,1]$ por composición y por la hipótesis de suma. La simultaneidad de [185, (2)] permite recuperar las $k$ curvas con pérdidas adicionales $O_k(R^{-3})$ en las unidades de $S$ y error uniforme de posición $o(1)$.

En las visitas centrales no hay corrección afín y la abscisa del corte final de la fila $r$ es $r/n$ para todas las cadenas. Si una marca de tiempo $p$ pertenece a esa fila en la cadena, su posición $(p-r\ell)/w$ está entre $e_{r-1}-\ell/w$ y $e_r$, con los cortes de [184, §3]. Por [184, (4) y §4] su distancia a $e_r$ es $O(\log^{2/3}(2+R)R^{-1/2}+\ell/w)=o(1)$. Las cadenas recuperadas tienen déficit $\le 1+O(R^{-3})$ y están cubiertas por el evento para $D+2$ de [185]. Compartir una marca obligaría a que dos curvas distaran $o(1)$ en el mismo tiempo $r/n$. La separación mínima de la familia fija lo impide eventualmente. Se necesita sólo positividad de esa separación en cada muestra.

Por (2), la primera cota de (3) y $\sum_i a_i\le a$, las cadenas dan
$$
 \sum_i\#\gamma_i\ge kL_0+\beta w\sum_i(y_i'-x_i')
                -(a+k C_P\rho+o(1))S .
$$
Redondear hacia afuera conserva las marcas e incrementa el término lineal requerido en a lo sumo $2k\beta$. Como $\rho>0$ está fijo, se obtiene (4) aumentando la constante. La implicación por realización da, salvo un nulo, la inclusión de $\mathcal E$ en el fallo del primer control de (3) unido al límite inferior de los $\mathcal B_n$ de la extracción. Esto prueba (5) sin una selección medible de las curvas.

## 5. Selección y prolongación condicional

A cada $n$ se vuelve a elegir un testigo de $\mathcal B_n$. Este evento y la nueva selección dependen sólo de la familia de relojes de las filas $1,\ldots,n$, aun cuando los tiempos queden fuera de $[0,n\ell]$. Hay finitos enteros y marcas en la ventana, luego la enumeración da una selección medible. Al condicionar sólo por esos relojes, las dos bandas adicionales conservan su ley producto por la marginal de relojes de [87]. Sería injustificado condicionar también por el paisaje o reutilizar sin más las cadenas recuperadas en §4. La prueba evita ambas operaciones.

Los desplazamientos son $d_i=u_i$ a la izquierda y $d_i=-v_i$ a la derecha. Para $T_i=b\ell+d_i$,
$$
 \frac{ew+1}{b\ell}\le \frac{4e}{h n^{1/3}}+\frac{2}{nh\ell}=o(1)
$$
a $e$ fijo. Así $b\le b\ell/2\le T_i\le2b\ell$. Aplicamos [193, (2)] en los prefijos de la primera banda y tras invertir tiempo y alfabeto en la otra. Los rangos de los prefijos en la palabra son aleatorios. Se usa la desigualdad combinatoria por realización en esos rangos. Las consultas de [113, (1)] se hacen a las duraciones fijadas por la central, sin condicionar por las cuentas de letras. El ordenamiento de duraciones conserva las etiquetas por una permutación propia de cada lado, incluso en los empates.

Al quitar la escalera de $X_j$ en [113, (1)] queda la cota inferior $T_i+2\sqrt{bT_i}+j-u\sqrt{T_i}\,b^{-1/6}$. Se puede descartar $+j$. Basta elegir $u$ fijo según $k$ para que el costo de las $2k$ consultas sea $\le1/2$ por unión. La diferencia entre la tangente $bA+\beta d_i$ y $T_i+2\sqrt{bT_i}$ es
$$
 \frac{(\sqrt{T_i}-\sqrt{b\ell})^2}{\sqrt\ell}
 \le\frac{d_i^2}{b\ell^{3/2}}.
$$
En unidades de $S$ este costo es $\le C e^2 n/b\le C'e^2/h=C'\rho$. El error aleatorio en esas unidades es $\le C_k(b/n)^{1/3}\le C_k h^{1/3}=C_k\rho L^{-2/3}$. Queda justificado (6) con constante uniforme. Invocar directamente la constante final de [193, (3)] habría dejado una dependencia en $L$, pues $b/(ne^{3/2})$ se aproxima a $L^{-1/2}$. Se usaron las estimaciones anteriores a esa sustitución como prescribe [194].

Las cadenas con sus etiquetas restituidas se concatenan en los respectivos intervalos. Las filas se ordenan estrictamente entre bandas y no hay coincidencia temporal de marcas distintas casi seguramente. La disjunción exigida por Greene es en posiciones de la palabra. Se conserva incluso si las dos permutaciones de etiquetas fueron distintas. Las pendientes de (4) y (6) se cancelan. Por la identidad de Greene para todo $k$ del [tomo II, 07, §1](manuscrito_forma.md), el acierto de la extensión sobre $\mathcal B_n$ implica (7), por lo cual $\Pr((7))\ge\Pr(\mathcal B_n)/2$.

## 6. Comparación final

La cota para $L_+-L_0-2bA$ se deduce de la comparación conjunta (2) y la segunda línea de (3) a costo incondicional $C_P e^P+o(1)$ porque $e$ está fijo. En ese acierto, restar (7) de $kL_+$ acota la suma de brechas y en particular $\lambda_1^+-\lambda_k^+$. Se aplica [192, (1)] a la palabra entera de la caja determinista, con $n_+=n+2b$, duración $n_+\ell\ge n_+$, $J=k$, escala $\sqrt\ell\,n_+^{1/3}\in[S,3^{1/3}S]$ y umbral para la brecha de partículas estrictas $(a+C_{P,k}''\rho)S+k-1\ge1$. No se condiciona esta ley a ninguna selección ni al acierto de la extensión.

Así se obtiene la última desigualdad de [194, §4]. Aplicando (5) y haciendo $n\to\infty$ desaparecen $k/S$ y los errores en probabilidad. Como $P>k^2$ y $L\ge1$, $e^P\le\rho^{k^2-1}$. Se recupera (1) con la cota trivial uno. La uniformidad final en las ventanas y en el presupuesto proviene de la invariancia y de las constantes que quedan tras tomar el límite para cada elección determinista.
