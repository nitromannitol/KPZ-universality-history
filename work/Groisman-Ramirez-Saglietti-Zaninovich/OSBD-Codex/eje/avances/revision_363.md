# Revisión adversarial de [363] · Contacto ponderado

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [363, §§1–4](363_precio_de_contacto_con_un_peso_de_las_alturas.md), SHA-256 8345b1c586099e47412285fd7894d809da5fa12fe9f953e6c9bbfbb3499f6b50. Se justifican los dos renglones de (2) desde los insumos declarados. No hallé una brecha ni una hipótesis adicional necesaria. El cambio de peso en (3) requiere controlar las alturas **durante** la unidad contraída. El de (5) requiere que la comparación valga entre cualquier partida y cualquier llegada buenas con los datos exteriores fijos. Verifiqué ambos requisitos.

## 1. Ley, alcance e insumos

Las versiones siguientes se identifican por prefijos SHA-256. Cotejé las hipótesis y los pasos que se reutilizan.

* [59, §§1–2](59_transferencia_osbd.md) ee11e302642973a4, [208, §§1–2](208_forma_dual_y_curvatura_media.md) e6d08132f68154dd y [211, §§1–2](211_oscilacion_ordinaria_y_origen_estacionario.md) 87629ecc0263d104 fijan la evolución física, los conos, el precio y la construcción bilateral en equilibrio ordinario.
* [254, §§1–2 y 4](254_exceso_de_contacto_con_gradiente_y_cono_acotados.md) 5e8145f894c93269, [255, §3](255_rareza_relativa_uniforme_para_gradientes_positivos.md) f770f6d51e20defc, [256, §§1–4](256_amplificar_un_optimo_entrante_en_la_arista.md) 373005e0fdd0e632 y [257, §§3–4](257_losas_aptas_para_amplificar_y_comparadores_lejanos.md) dc4190d0722cda0d dan la contracción del cono, su cola, las inserciones y las pruebas para $V_i$.
* [269, (2)](269_momentos_temporales_con_perdida_logaritmica_uniforme.md) cbc8c04d04311e8d, [272, (1)–(4)](272_incrementos_bajo_la_medida_de_aristas_sin_tope_de_edad.md) d2013a5779e9764c, [273, §§1–4](273_aristas_de_deficit_moderado_sin_termino_de_horizonte.md) a82066016d1b5d79, [275, (1)–(2) y §7](275_contacto_exponencial_uniforme_a_todas_las_edades.md) 8cf7e13da53c7a22 y [276, §§1 y 3](276_exceso_de_contacto_en_orientacion_espacial_y_temporal.md) 98a3861602aec07f fijan los dos tipos de cola, el candidato a dos épocas y la orientación del contacto.
* [329, (3)](329_maximo_afin_con_constantes_explicitas_uniformes_a_la_izquierda.md) be71d8d7d0e40c51, [357, (1)–(2)](357_comparar_perfiles_finales_por_el_nucleo_traspuesto_del_libre.md) 82b5d0addb09062d, [358, §§1–3](358_dos_barreras_de_entrada_bajo_la_medida_de_candidatos.md) 5215593d4ea21e90 y [359, §§1–4](359_el_exceso_de_contacto_a_una_potencia_de_logaritmo_del_flujo.md) f4823a18f9148d94 permiten aislar, aproximar por el libre y desplazar el perfil. La versión sin peso de [359, (1)] por sí sola no implicaría el primer renglón ponderado.

En $-N<u<0$ se puede anclar a una fecha anterior a $-N-\max(S,S_*)$ y a la primera lectura, fijando altura cero en una fila. La ley bilateral deja ordinarios los relojes posteriores. Las consultas de gradientes en el pasado más remoto para los descartes usan la ley en diferencias. Al cambiar el ancla, todas las lecturas de la misma evolución cambian por una única constante, incluso a distintas épocas. Por ello $\Psi$, los déficits y las respuestas no varían. En cada marca común, la diferencia después de actualizar queda acotada por el máximo de los módulos de las dos diferencias previas. La regla se propaga en el cono finito de cada lectura y da una cota común sin multiplicar por el largo de la lista.

## 2. Descartes y cambios de los relojes en (3)

En $J_i$ los precios base $P_i,Q_j$ son finitos, $j=i+1$, y
$$
 d_i=\max(F-P_i,G-Q_j)-h_i,\qquad e_i=(P_j-P_i)^+ .
$$
Se permiten accesos cruzados ausentes. El futuro fija la lista de [272] y $J_i$. La época terminal mínima da una cota $N+N^2/2$ para la masa de $J_i$ por el cono. Esta cota sólo asegura finitud previa. En todas las consultas se usa $A\le C$ de [275, (1)], uniforme en $N$.

Para $z=K^7$, $r_*=r_0(1+z)$ con $r_0$ entero grande fijo, $S_*=r_*^{200}$, se cumplen eventualmente $z\le M^{1/20}$ y $r_*\le M^{1/10}$. En [273, §3] se conservan las cotas antes de pasar a $r_*^{-q}$. Los ensayos de [257, §3] con $D_0\ge r_*^{196}$ cuestan $Cw(z)e^{-d D_0^{1/20}}$ tras sumar en los niveles con [272, (2)]. En la distancia terminal $D_J\ge M^{24}$, [272, (4)] con $s=n=D_J$, antigüedad $S_*\le M^{20}$ y exponente $102$ deja $Cw(z)e^{-(\log M)^{101}}$ por distancia inicial. Así se evita el término con $N$ de [257, (1)]. La cuenta de [257, §4] cuesta $Cw(z)\exp(C\log^{100}(2+S_*)-d\sqrt{r_*})$ y el cono reciente $Cw(z)e^{-d r_*}$. El logaritmo del factor $C(1+S_*)w(z)$ es $O((\log K)^{100})$. Incluso $\sqrt{r_*}$ domina $(\log M)^{101}$. Todos los descartes caben en $\mathcal E$.

Con $B=K^8$, por cada fila pedida la existencia de $B$ cobros en la unidad cuesta a lo sumo $2^B/B!$ por las palabras de pasos leídas desde el extremo. El ensayo mantiene esa cota dados el pasado hasta la entrada de la unidad y el futuro desde $u$. Para los gradientes se usa [272, (3)] a edades uno y cero, en filas prefijadas respecto de $i$. Por [272, (2)–(3)] la suma cuesta $\le C(1+B+r_*)w(z)e^{-dB}\le\mathcal E$. Si $|k-i|\le r_*+3$, un óptimo hacia $k$ nace en $[k-B,k]$ en esa unidad. Todos los gradientes necesarios quedan en el radio $3B$. El nivel inicial del origen excede al inicial de $k$ en a lo sumo $B^2$ por suma de partes positivas. El aumento total de $k$ es $\le B^2+B$.

La condición $k_i\le r_*$ confina las marcas desplazadas al radio señalado. Si una marca de la misma unidad precedía a otra desplazada y estaba en la misma fila o en una vecina, también pertenecía al cono. Por ello se conserva el orden de todos los pares relevantes, se recupera el cono y cada marca conserva el valor que deja en su fila. En una fila sin desplazamientos la trayectoria de altura permanece idéntica. En las restantes ambas lecturas están entre los niveles inicial y final comunes, de donde el error $\le B^2+B$ incluso en los instantes intermedios. También se conserva $V_i$ porque las historias hasta $u-1$ y las longitudes posibles de sus continuaciones son las mismas. El jacobiano de la contracción en cada pieza de orden fijo es $(1-\tau)^{k_i}$ para $\tau=1/(r_*+1)$. Por inyectividad el costo de densidad en la medida restringida es $\le(1+1/r_*)^{r_*}\le e$.

Para cada inserción admisible en una fila $k$ se tiene $h_{k-1}\le h_k$ justo antes, en el ambiente contraído. Así, aun si se avanza en esa marca, el puntaje de un camino queda acotado por la altura de referencia más el número de inserciones cobradas hasta entonces. En cada marca antigua la regla de máximo conserva esa cota, lo que completa la inducción en cada prefijo. El óptimo elegido cobra las $m=4(z+1)$ y todo óptimo hacia $i$ debe cobrarlas. En el vacío final la especial eleva $j$ a lo sumo a
$$
 1+m+\max(h_i(u),h_j(u))=h_j(u)+m+1+\eta_j^+(u).
$$
Las filas $j,j+1$ no tienen otras marcas allí. El exceso sobre el ambiente contraído es a lo sumo $m+1+B$ hasta $u$ y se propaga con la misma cota. En total el costo multiplicativo en (1) es $\le\exp(C C_0 K^{16}/M)$, acotado a $C_0$ fijo.

## 3. Mecke y conteo en el ambiente de llegada

A $i,u$ fijos se integra primero el peso de partida contra la ley de las inserciones, de masa uno en cada ambiente admisible. Se lo sustituye por el de llegada **antes** de quitar los recortes extra. Se conservan las condiciones de [256] que certifican el candidato, el vacío, el óptimo y la admisibilidad. Tras pagar la densidad de la contracción, las $m+1$ marcas etiquetadas cuestan a lo sumo $\tau^{-1}[(S_*-1)(1-\epsilon)]^{-m}$ respecto de conteo por filas y Lebesgue por tiempos. Mecke factorial se aplica a entrada fija, evaluando la selección en el ambiente al que se retiró la tupla, y $\Psi$ en el ambiente completo.

Toda tupla inversa tiene la misma especial, última marca en $j$ antes de $u$. Al retirarla, un único óptimo de mínima longitud con desempate fijado sirve para todas las inversas. Contiene sus $m$ marcas y tiene longitud $\le S_*(1+\epsilon)+m$, por la trayectoria aumentada de una preimagen. La potencia $[S_*(1+\epsilon)+m]^m$ ya cuenta el orden de etiquetas.

Por [256, (2)–(4)] el nivel entero elegido queda a distancia $\le4(z+1)$ de la diferencia terminal en la imagen. Los caminos de los ganadores de ambos lados deben cobrar al menos $m-z$ de las primeras $m$ inserciones cada uno, pues en $i$ se alcanzan $h_i(u)+m$ y en $j$ al menos $h_i(u)+m+1$, frente a déficits de partida de a lo sumo $z$. De no aumentar ninguno de los dos máximos desde $u-S_*$ se prolongarían ganadores conservando clases disjuntas. Tendrían una marca nueva común por $2(m-z)>m$, contradicción. A tiempos distintos basta la unicidad del cambio de primera a segunda clase de [273, §2]. Si la segunda punta es anterior, el intercambio de destinos y de nivel a $-l-1$ da un intervalo de la segunda clase, suficiente para esa unicidad.

En una realización de llegada $G-F$ es fijo. Por nivel y por máximo hay a lo sumo $2z+2$ últimos aumentos posibles que llegan a distancia $\le2z+1$ de su cota terminal, contando también la llegada desde $-\infty$. Cada uno cubre longitud a lo sumo $S_*$. Así se usa la desigualdad por realización
$$
 \int_{-N}^0\sum_i\mathbf1_{W(i,u)}\Psi\,du
 \le 2(8(z+1)+1)(2z+2)S_*\,\Psi .
$$
La función de la imagen es la misma en cada sumando aun si lee dentro de las losas. La razón elevada a $m$ en [363, §2] se acota por $\exp(Cm/r_*+Cm(m+1)/S_*)$. Queda $C(r_*+1)S_*(z+1)^2\le C K^{1421}$, pues $7\cdot203=1421$. Se obtiene (3) con los descartes de §2.

## 4. Condicionamiento y transporte en (4)–(5)

Fijados $i,u$, la historia desde el ancla hasta $u-S$ determina $p,q$ por los saltos de entrada. Se pueden fijar filas por defecto en ausencia de barreras. Se agregan el futuro de $u$ y los relojes exteriores de la losa. Dada esa información, la ley $\nu$ de los relojes interiores es la ordinaria producto, por partición en las opciones de $p,q$. Los puntos 1 y 2 de [358, §1] se leen en la información expuesta. Dentro del promedio quedan el déficit, el gradiente y el peso. Tampoco se fija el acierto de ensayos auxiliares usados para demostrar las barreras.

Con $b=M/K$, $\sqrt S=M/K^8$, $\Delta=M/K^6$, los márgenes de las verticales de $p$ y $q+1$ son al menos
$$
 b/2-3\Delta,\qquad b/2-4K^2-(8K+1)\Delta-8K ,
$$
ambos positivos. En cada fila interior $k$, un camino desde la entrada aislada parte de altura $\le h_k^0+4K^2$. Su permanencia de duración $v$ en una fila aporta a lo sumo $v+2\Delta+2$ contando extremos. La suma sobre $\le4K$ filas y la vertical inferior dan el intervalo de [363, §3] en cada instante. Las alturas exteriores son comunes hasta $u$, incluso si cambia un gradiente que cruza el borde. Después se usan los mismos relojes. Para cualesquiera dos muestras buenas el error de lecturas dividido por $M$ es $\le C(K^2/M+K^{-5})$, como exige (4).

Sea $B_0$ la bondad interior de [359, §3], $m_0=q-p+1\le4K$, $H=K^3$. La cota $\nu(B_0^c)\le Ce^{-dK^3}$ resulta de los conteos de error $\Delta$ y las pruebas de huecos y máximos en intervalos de longitud $H$. Para el libre con $x_k=\max_{p\le j\le k}h_j^0$ sea $p_y=P_S(x,y)$. Se cumplen $S\ge K^{20}$, $\log S\le\sqrt K$. Por [357, (2)] la probabilidad de $p_Y<e^{-K^2}$ es $\le Ce^{-K^2/2}$ uniformemente en $x$. Las dos cotas valen también antes de revelar el exterior. Por [272, (2)] a duración $S$ se pagan bajo $\mu_K$ con la raíz de cada probabilidad y factor $Cw(K)e^{C\log^{100}(2+S)}$. Esto deja $\mathcal E$, al igual que las excepciones de [358] para $z=K$.

En $B_0$ el libre domina al físico. Para recobrar una trayectoria libre se programan sus avances en las filas de llegada como en [359, §3]. El avance número $a$ ocurre a más tardar en $(s_a-m_0H)^++aH$, pues el umbral de búsqueda es $\le S-H$ y hay una marca en las $H$ unidades siguientes. Los tiempos cambian en a lo sumo $m_0H$ incluso para cruces simultáneos. La pérdida por los cortes desplazados contando ambas filas es $\le8m_0(m_0+1)H\le K^6$. Resulta $0\le Y_k-h_k(u)\le K^6$.

Sea $A_y$ la partida buena con salida $y$, candidato $C_i(K)$ y $\eta_i(u)\ge1$. Basta considerar los $y$ con $\nu(A_y)>0$, $p_y\ge e^{-K^2}$. Se tiene $0\le y_i-y_{i-1}\le K^6-1$. Bajar el prefijo hasta $i-1$ en $0\le l\le R$ conserva el orden y da el sentido de comparación de [357, (1)]. Para $B_{y'}=B_0\cap\{Y=y'\}$,
$$
 \nu(B_{y'})\ge p_{y'}-Ce^{-dK^3}\ge p_y/4 .
$$
Cada llegada de esa clase satisface $C_i(K^7)$ porque el futuro y el exterior en $u$ son comunes, cada altura aumenta a lo sumo en $K^6$ y la de $i$ disminuye a lo sumo en $K^6$. Por tanto el déficit es $\le K+2K^6$. Integrando (1) en $A_y\times B_{y'}$ contra $\nu\otimes\nu$ se obtiene
$$
 \nu(B_{y'})\int_{A_y}\Psi\,d\nu
 \le C\nu(A_y)\int_{B_{y'}}\Psi\,d\nu
 \le C p_y\int_{B_{y'}}\Psi\,d\nu .
$$
Así se gana una comparación relativa en cada par de salidas antes de sumar. Dado el salto original en $i-1,i$, su aumento en la llegada determina $l$ y este valor junto con $y'$ determina $y$. La multiplicidad es $\le K^6+1$ y $R+1>M/K^{14}$. Resulta (5) por la torre y Tonelli con factor $C K^{20}/M$. No se acumula un error por arista.

## 5. Contacto, punta ordinaria y alcance de la conclusión

Si $D_{ab}>0$ entonces $X_a>0$, $d_b>d_a$. Con $H_i=h_i+f_i$, [254, (4)] da $F-P_i\le H_i-1$, $G-Q_j\le H_i$, $d_a=(1+P_j-P_i)^+$ y $d_b\le\min(f_i,1+Q_j-Q_i)$. Así $J_i$ es estricto, $e_i,d_i\le f_i$ y $D_{ab}\le f_i^2$. Si $f_i=1$ se tendría $d_b=1$, $d_a=0$ y $1+\max(h_i,h_j)=H_i$, lo que fuerza $X_b=0$ y $D_{ab}=0$. La comparación usa cada destino por separado, incluidos $x=y,t>s$ y $x<y,t=s$. En $f_i>K$ la cola integrada de [275, (2)] absorbe $f_i^2$ dejando $Ce^{-dK}\|\Psi\|_\infty$. El resto se paga con $K^2$ por (5) y luego (3). Se obtiene exponente $1421+20+2=1443$. La no negatividad y la invariancia ante cambio de ancla permiten hacer crecer $N$.

Para el segundo renglón, [272, (1)] admite el único índice $i=y$, $b_{i,i}=0$, $b_{i,k}=-\infty$ fuera de $i$, $e_i=0$, durante una unidad. Entonces $d_i=0$ y $A=1/w(0)$. La prueba de [358] sólo usa del candidato las consultas de [272] y $A\le C$. En particular las pruebas de rectas de [329] se hacen a precios negativos con constantes comunes, y el paso terminal de [358, §2] usa [272, (4)] a distancia $\ge M^{24}$ y edad $S$. Los fallos sin peso son estacionarios, incluido el del umbral de salida porque el libre conmuta con traslaciones comunes de $x,Y$. Su masa unitaria es su probabilidad en el tiempo determinista $s$. Se vuelve a fijar ese tiempo para la comparación ponderada. En esta comparación se eliminan ambos requisitos de candidato y se conserva el signo sólo en la partida. Con [269, (2)] para la cola ordinaria resulta el exponente $20+2=22$. Ambos exponentes caben en $1500$ y las potencias fijas que multiplican $\mathcal E$ se absorben disminuyendo $d$.

El resultado deja el resto aditivo declarado. No da una comparación relativa uniforme al dividir por pesos de media arbitrariamente pequeña, ni permite escoger las puntas o cambiar la función de lectura con la arista. Como control finito adicional ensayé las 19 608 palabras de hasta cinco marcas en siete filas, cuatro entradas por palabra, con desplazamiento del cono, inserciones admisibles previas y una especial en el vacío. Comprobé la recuperación del cono, los niveles tras cada marca contraída y las cotas de diferencia de alturas a lo largo de la unidad. La justificación uniforme es la de §§2–5.
