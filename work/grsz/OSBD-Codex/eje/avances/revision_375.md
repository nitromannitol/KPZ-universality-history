# Revisión adversarial independiente de [375] · Tres correcciones hasta orden 359/158

**15 de diciembre de 2026 UTC. Dictamen favorable sobre la versión corregida.** Audité [375, §§1–5](375_tres_correcciones_hasta_orden_359_sobre_158.md), SHA-256 78cb60f0ec2ad04e28c186108d86146abec420fecc255014d00baf4dfee64fd9, y [balance_375.py](balance_375.py), SHA-256 3aa3b34a4d91c1bfe50e39b5805077495493f4ec50ce628f724bd18a8d6b9d1b. Se justifican (1), (2), los 21 máximos y las consecuencias de grado fijo con $\nu<657/158$ y $0<a<657/815$. Al revertir en memoria únicamente la precisión inicial y la sustitución de la última referencia al campo con su explicación recobré la primera versión 9d160152d94887ad07a959990ce31b3b82a0c01227b0cb36476d741eaa97ba42. La reserva O91 sobre la identificación conjunta a grado arbitrario motivó la segunda corrección. El §5 actualizado cierra por [87] en el rango indicado.

Tomé como entradas [370, (1) y (4)](370_parejas_con_exigencias_intermedias_y_borde_exacto.md) cf0dcf710ba14ce9, [372, (3)–(4)](372_el_soporte_en_el_costo_individual_de_visita.md) 0963c1ccd68ea2c2, [373, (1)](373_diferencia_a_todos_los_ordenes_de_la_malla.md) d98da779f5e9ea84 y [374, §§1–2](374_retirar_por_etapas_las_visitas_proximas_al_corte.md) 80959e04ce394865. Coinciden las versiones de las revisiones favorables [de 370](revision_370.md) f890fe63e96f1cbf, [de 372](revision_372.md) 3a576149a1a2449c, [de 373](revision_373.md) 0b29dea214697110 y [de 374](revision_374.md) 3278fa506dbc9183. En especial se presupone el lema de etapas auditado separadamente. Rehice su aplicación a los parámetros actuales, incluida la maximización sobre las etapas intermedias.

## 1. Árbol en la ley ordinaria

Los $M=\lceil\ell^{120}\rceil$ relojes de Poisson son independientes y de tasa uno, el tiempo total es $M\ell$ y la raíz tiene extremos deterministas. Basta grado 122 para la ventana. Se puede centrar todo el árbol en medio de la raíz, dentro de un intervalo de [265, §1]. Los conjuntos de filas y los huecos de las aplicaciones son deterministas. Los cortes internos siguen libres. Se conserva el último cruce con ambos lados de las marcas y se anulan conjuntamente los costos si falla la viabilidad de todas las filas. Reservar un intervalo sucesivo de duración $\ell$ a cada fila muestra que el fallo cuesta a lo sumo $M e^{-\ell}$. El total de marcas y los topes tienen momentos polinómicos.

Sea $h=1+x$ el exponente de $H$ y $P=h-q$ el de $P_H$, con $q=11/6+\Gamma$. Las dos potencias de altura son
$$
 h_0=1-3\Gamma/2=27/79,\qquad h_1=1+3\Gamma=183/79 .
$$
Los tamaños diádicos cumplen $\ell^{h_0}/2<H_0\le\ell^{h_0}$ y $\ell^{h_1}/2<R_{\rm alto}\le\ell^{h_1}$. Luego $H\ge2H_0$ implica $x>-52/79$ y siempre $x\le104/79$. En [340, (3)] cabe $c_2=1$ para $R_{\rm alto}$. La estimación se refiere al promedio sobre los bloques. El exponente de su precio por fila es $-3/2-h_1/3=-q$. No hace falta que los bloques tengan medias idénticas.

En las hojas de la segunda partición vale [370, (4)] con $\zeta=1/2$. El residuo en primera media por fila tiene potencia $-5/2+2h_0/3=-q$. Restamos $Z_i=c_i+c_{i+1}-D_{\{i,i+1\}}$ por pareja interna, en total $R_*(1-1/H_0)$ parejas. Por [265, §2] y [160, (1)] el precio de completar la media por fila es $O(\ell^{-2}/H_0)$, con potencia relativa $q-2-h_0=-11/158$. Se completa así la densidad de parejas en la media, sin insertar dos veces el borde de los padres.

Los signos del despiece [129, (3)] son $+,+,-,+$. Al ordenar las filas en sentidos contrarios, [117, (2)] deja en la esquina dos intervalos previos deterministas exteriores a la pareja, incluso vacíos. En $x\le19/20$ cabe [252, (2)] con $\zeta=1/20$ e $\iota=1/200$. Por encima, [344, (2)] con $\rho=49/100$ y $\eta=\gamma=1/200$ deja margen de altura $2+2\rho/3-\eta-h_1=247/47400$. Antes de la pérdida libre, los dos términos independientes de $l$ tienen potencias relativas a lo sumo
$$
 -2+2\gamma+q-h_0=-471/7900,\qquad
 -2+2\gamma+10\rho/3+q-1-19/20=-409/11850 .
$$
El techo de $\ell^\rho$ sólo multiplica por una constante. Con $r=1+y$ se tiene $r\ge h_0$, $y\le x$ y $-5/2+5r/3-P=0$. Así $l\le H/16$ y las tres interacciones con signo tienen longitudes entre $7H/16$ y $H/2$, hueco de $l$ o $2l$ filas y margen $m=\lfloor l/4\rfloor$ a cada lado de una frontera central. De los cuatro términos, sólo para la esquina se usó la media del módulo.

## 2. Márgenes y términos aplicables

Uso $r_1=1+Y$ para la potencia del margen $m_1$, $S=1/2+h/3$, $\sigma=1/2+r_1/3$, $u=\min(x,0)$ y $p=\max(x,0)/2$. Los factores constantes de los pisos se controlan uniformemente porque el menor exponente de $m_1$ es $27/79>1/3$. Se puede tomar $c_1=1/3$ en las condiciones sobre ese margen de [152] y [373].

**Etapas de [374].** Para $-1/5\le x\le3/10$ sea $r_*=1+Y_*$. Verifiqué en las dos mitades del intervalo
$$
 \begin{gathered}
 r-3/5\ge33/1975,\quad r_*-r\ge3/100,\quad
 \min(h,1)-r_*\ge421/7900,\quad 3r-h\ge2074/1975,\\
 r-18/25\ge33/1975\quad (x\ge0).
 \end{gathered}
$$
Con $R_j=2^j l$, antes del paso $j$ se retiraron $R_j-l$ filas. El hueco vale $R_j$ o $R_j+l$ y admite $m_j=\lfloor R_j/4\rfloor$ en los dos problemas. El último $R_j$ está entre $\ell^{r_*}/32$ y $\ell^{r_*}/16$. Se retiran menos de dos veces esa longitud y el grupo alejado aún tiene tamaño $\ge H/4$. Los posibles excesos de $Y_j$ de orden $1/\log\ell$ cuestan factores constantes. Todos los $R_j$ superan $\ell^{3/5}$ y, si $H>\ell$, también $\ell^{18/25}$. Esta última condición sólo se impone en el lado positivo. $R_j=o(\min(H,\ell))$ permite el cargo común de [368, §2] para las dos izquierdas a cada paso. Entre pasos se comparan los costos verdaderos y cada uno admite su propia malla.

**Alturas grandes.** En $1\le x\le104/79$, con $r_+=r+1/8$, se tiene $r-1\ge133/395$ y $h-r_+\ge1701/3160$. Luego $R\ge\ell$ y $R=o(H)$. La parte alejada admite $m_1=\lfloor R/4\rfloor$ y la diferencia conserva el margen inicial y su frontera para ambas izquierdas. Siguen valiendo las longitudes de [373, §1] y las distancias $\le2H$ a los extremos lejanos. Aquí los cargos se redondean por separado con $v$ a las longitudes de los respectivos intervalos. El cociente $b_0/b$ es de orden $\ell^{(r_+-h)/2}$. Se aplica a la correlación con el residuo y a los tres errores de malla. El precio de la duración queda entero.

**Pasos de malla.** Para $Y=y$ y $a_d=\Delta/4$ se tiene
$$
 D_0=5/6+p/2-\Gamma/2,\qquad z_0=x/3-5/6+\Gamma.
$$
Subir $Y$ en $t$ sube $D$ en $5t/12$ y baja $z$ en $5t/6$. La corrección en $[-8/25,-1/4]$ disminuye $D$ en $-1/12-x/3$. En la resta de [373] aumenta $D$ en $1/32$. En el extremo $x=104/79$ se tendría $z_0=7/158>0$. En la resta se pagan $z_0-1/16$ y en la alejada $z_0-5/48$, ambos negativos. La verificación por tramos, incluidas ambas elecciones en los cambios y los extremos del intervalo de $Y$ de [374], da
$$
 \begin{aligned}
 &0\le\Delta\le208/395,\quad 0\le a_d\le52/395,\quad
   D\ge13997/23700,\quad D-p\ge799/2528,\quad z\le-23/1264,\\
 &3r_1-h\ge54/79,\quad r_1\le5219/3160,\\
 &D-2p\ge529/3950,\quad 6/5-r_1\ge783/9875
                   &&(x\le16/25),\\
 &\sigma-1/10-1/2\ge1611/19750,\quad
   \sigma-1/10-2p\ge1319/9875
                   &&(-8/25\le x\le16/25).
 \end{aligned}
$$
En la última zona $z_e+p\le-10693/59250$. Los márgenes de las dos mallas y los de $T_d\le1$ sobreviven al elegir $\theta,\xi>0$ pequeños. El factor $\ell^{-\theta}$ da la separación superior de $d$ aun cuando $\Delta$ tienda a cero.

* Para $x\le0$ están disponibles [136], [152, §1] y [348, (7)] con $\omega=1/2$ y $b=B=\lceil\ell^\xi\rceil$. La selección de [339, §2] deja el retardo en ambos lados con $m_1^3/H\ge\ell^{1/2}$. Para $x\le-1/4$ se aplica [372, (4)] al residuo tras separar la duración. $H>\ell^{27/79}$ y $|J|\asymp H$ permiten abrir el mínimo de [372, (3)] en el término de $\ell^{1/4}/H$. El corchete $Z_H(q_H)$ es acotado y por eso se puede omitir en el término cuadrático.
* Para $0<x\le16/25$ cabe [152, §1] con $\zeta=1/4$. Los cargos con $v_2$ de [126, §4] y [138, §1] cubren ambas orientaciones, incluida la frontera tras la banda libre. $B\lesssim\ell^{2p+\xi}$ y $D>2p$ en este tramo. Se satisfacen [156, §1] y la variante de [338, §1] con $B>2b$ cuando sea necesaria.
* Para $x>16/25$ se usa [340, §§3–4] con el pago a la entrada de [248]. En esta región $B=o(s_M)$, $H\le\ell^3$ y $H/M$ pierde potencia. En la parte alta se llega a $D-2p=-865/2528$. La inversión allí usa el tope $2b$, con $D>p$, y la cota de $B$ actúa antes en la recuperación del cargo. [340] permite $m_1>\ell^{6/5}$, [130, §§1 y 6] y [337, §1] también admiten las alturas requeridas.

En la primera suma de [156] se aplica [346, (6)] a las reglas interiores definidas en todo el corredor de [338]. Por $d^2/w_H\lesssim\ell^{-2\theta}$ se tiene $2d^2<w_H/(j+1)$ para $j\le64$. Los filtros de [156, §2] dejan $O_{64}(1)$ segmentos consecutivos por celda elegida. Los selectores se insertan bajo la esperanza por [156, (4)] y se trunca la propia suma, sin condicionar en la selección. Se conserva el tope $T_d^j\le T_d^2$ para $2\le j\le64$. En [374] se toma el soporte de la diferencia original de los pesos de [368]. En [373] basta su enunciado con $n=64$ y sin mejora de la suma simple.

En el precio de duración se usa $|\kappa_{\sqrt\ell}p'(\ell)|w_H\lesssim q_H H^{-1/3}$ para $p(\ell)=(1+\sqrt\ell)^{-2}$. En el intervalo de la segunda malla, [349, (1)] se aplica al producto de primer orden antes de seleccionar, con sus propios selectores de [336]. Desde el segundo orden se usa [156, (7)] y queda $W_H T_d$. Esta separación permite combinar [372] y [349] donde coinciden los rangos. [350, (3)–(4)] se utiliza por su argumento de §3 con $n=64$, fuera de los puntos de cambio de aquella nota y con los pasos actuales.

## 3. Comprobación de los productos y del programa

Partí de las potencias de los factores en [350, (3)–(4)], [368, (1)], [372, (3)–(4)], [373, (1)] y [374, (1)]. Escribo
$$
 \begin{gathered}
 L=2p+2u-\sigma,\quad C=x-h/3,\quad W=C+u+p-S,\quad
 F=z+D-\sigma,\quad V=S-2(\sigma-1/10),\\
 A_R=\min(0,x+(r-h)/3),\quad
 g_*=(h-r_+)/2\ \text{en la resta de [373], cero en lo demás}.
 \end{gathered}
$$
Son las potencias brutas de $L_H,q_H H^{-1/3},W_H,T_d d/s_{m_1},T'_e$ y del soporte de [374] en la primera etapa. Se tiene $L-P=\Delta$. En la tabla cada potencia de la segunda columna se reduce en $P$ para obtener la tercera. Se da un punto de supremo por clausura de los rangos, incluso cuando la regla efectivamente aplicada en ese punto sea otra.

| Precio | Potencia bruta | Supremo relativo | $x$ |
|---|---|---|---|
| Nodo malo | $L+4(D-\sigma)-g_*$ | $0$ | $0$ |
| Vecino | $L+p-D-g_*$ | $-59/1580$ | $1$ |
| Resto | $L+64z-g_*$ | $-7797/6320$ | $104/79$ |
| Simple directa | $x+F+u-2h/3$ | $-269/47400$ | $3/10$ |
| Alejada de [374] | $x+F+u-2h/3$ en $r_*$ | $-253/23700$ | $0$ |
| Etapas de [374] | $x+F-p+A_R-2h/3$ en $r$ | $0$ | $8/79$ |
| Simple con soporte | $x+F-S+\max Z$ | $-4/237$ | $-52/79$ |
| Simple sin soporte | $x+F-S$ | $-59/1580$ | $1$ |
| Cuadrático | $x+2z+u-2h/3$ | $-29/158$ | $1$ |
| Cuadrático | $x+2z-S$ | $-4/237$ | $1$ |
| Resta de [373] | $x+z-2h/3-g_*$ | $-538/1185$ | $1$ |
| Resta de [373] | $x+z-S-g_*$ | $-227/790$ | $1$ |
| Duración directa | $W$ | $-7/5925$ | $16/25$ |
| Duración desde orden dos | $W+z$ | $-2161/11850$ | $16/25$ |
| Duración simple | $C+p-\sigma+4(D-\sigma)$ | $0$ | $-1/4$ |
| Duración simple | $C+p-\sigma-2/5$ | $-1069/29625$ | $-8/25$ |
| Duración simple | $C+p-\sigma+z$ | $-183/19750$ | $16/25$ |
| Duración simple | $C+p-\sigma+V$ | $-1433/19750$ | $-8/25$ |
| Duración simple | $C+V+x-2h/3$ | $-4868/29625$ | $-8/25$ |
| Duración simple | $C+V+x-S$ | $-10763/59250$ | $16/25$ |
| Duración simple | $2C-S$ | $-18/79$ | $0$ |

En la fila de soporte $Z$ es la lista de potencias $3x/4,2(1/4-h)/3,S-1,x$. Los cuatro supremos relativos por separado son $-1421/6320,-4/237,-10797/39500,-227/790$. En la simple directa, las ramas común, con segunda malla y alta alejada de [373] tienen supremos $-2074/29625,-269/47400,-11291/37920$. Así se justifican las dos agrupaciones de filas de la tabla impresa. La suma de cuatro potencias cuesta a lo sumo cuatro veces su máximo. No hace falta incluir puntos de cambio de cuál de las cuatro domina.

Para [374] se controla antes la variación continua en $Y$. En esta zona se tiene $D'=5/12$, $z'=-5/6$, $F'=-3/4$ y $V'=-2/3$. La contribución de la diferencia con $H^{-2/3}$ sustituye $u$ por $\min(0,(2x+Y)/3)-p$ porque aquí $b_0=\lceil\ell^\xi\rceil$. Su derivada total es a lo sumo $-3/4+1/3<0$ en ambos tramos. Para el término con $1/s_H$ se conserva el precio sin mejora. Los dos términos con $4(D-\sigma)$ tienen derivada total cero y los restantes son no crecientes, incluyendo el vecino y el resto. Basta entonces el extremo $Y=y$ en todas las diferencias. La parte alejada simple tiene ahorro $3(Y_*-y)/4$.

En $Y=y$ el exponente relativo de la fila de etapas es
$$
 \frac{17}{10}\Gamma-\frac23+
 \begin{cases}
   7x/15,& x\le0,\\
   -17x/60,& x\ge0
 \end{cases}
  -p-u+\min(0,13x/15-\Gamma/5).
$$
Las tres pendientes son $1/3,1/12,-47/60$. En $x=3\Gamma/13=8/79$ alcanza $79\Gamma/52-2/3=0$. Esto limita la familia de estimaciones usada. La precisión inicial de la nueva versión es pertinente porque $E-4a_d=0$ en todo $[-8/25,-1/4]$ para la duración de primer orden. La localización $H>\ell$ del máximo se refiere al término con $H^{-2/3}$ de la suma simple del residuo.

**Verificación racional.** Ejecuté el programa con Python sin caché. Contrasté las 27 claves de máximos, incluida la de $z$, con una reconstrucción por productos brutos en fracciones exactas. Usé las ramas común en $[-52/79,-8/25]$ y $[16/25,1]$, de duración en $[-8/25,-1/5]$ y $[3/10,16/25]$, las dos de [374] en $[-1/5,3/10]$ y las dos altas en $[1,104/79]$. Dividí además en $-1/4,0,8/79$ según correspondiera. En $-8/25$ se ensayan las dos reglas distintas de $a_d$ y en $1$ se controla también el límite anterior al retiro largo. Cada potencia individual es afín en cada trozo cerrado de la rama pertinente, así que sus extremos bastan. Coinciden los 21 máximos extraídos del texto. El control suplementario en 101 puntos racionales de cada trozo dio 18 589 comparaciones correctas con la función de cotas.

**Pérdidas.** Por ejemplo, para la pérdida $\alpha$ de (2) se puede usar $\theta=\min(\alpha,1)/1000$, $\xi=\theta/10$, margen común $\eta'=\theta/2$ en las mallas y pérdidas interiores menores que $\xi$. En las potencias de $b,d,T_d$ se suman respectivamente $\xi,-\theta,\xi+2\theta$. El cociente $b_0/b$ conserva su potencia en las dos clases de diferencia. Las variaciones de los tres primeros precios son $2\xi-4\theta,3\xi+\theta,66\xi+128\theta$. En los restantes bastan $2\xi+4\theta$ como cota superior. Esto consume menos de $\alpha/2$ y mantiene $z+\xi+2\theta<0$. En particular el orden fijo 64 sirve incluso en las últimas alturas. Se fijan los fallos tras fijar el orden y los momentos, con margen para las uniones polinómicas. La suma de etapas cuesta $O(\log\ell)$ y se absorbe dentro de la reserva. Queda probado (2).

## 4. Transferencia de las medias

Por cada padre determinista se resta la interacción de los dos hijos para recuperar el costo del padre. A cada nivel hay $R_*/H$ padres, luego por (2) se paga por fila $O_\alpha(\ell^{-q+\alpha})$. El número de niveles es logarítmico, admisible con $\alpha<\epsilon/2$. No se toma dentro del valor absoluto una suma de variables aleatorias que sólo se controló en media con signo.

Las estimaciones individuales y por pareja de [265, §2] se aplican a la misma raíz, con errores por fila $2\ell^{-30}$ y por pareja $O_\alpha(\ell^{-12+\alpha})$ respectivamente. Se usa que $R_*\le\ell^5$ cabe holgadamente dentro de un intervalo de $\lceil\ell^{60}\rceil$ filas con márgenes $\ge M/5$ en la raíz. Con la cuenta de las hojas resulta
$$
 v(\ell)=\kappa_{\sqrt\ell}(1+\sqrt\ell)^{-2}
                     -\ell^{-2}j(\ell)+O_\epsilon(\ell^{-q+\epsilon}).
$$
De [143, (1)] y [160, (1)] sale $+c_{\rm ind}-J_*$ como coeficiente de $\ell^{-2}$ en la pérdida, con el signo opuesto en $g$. Ambos errores de orden cinco medios, incluyendo el logaritmo, están cubiertos por la pérdida permitida. En [265, (2)] aparecen $+\ell^{-2}(j-J_*)$ y $-T(\ell,U)$ en la forma. Se deduce el mismo orden para $T$ uniformemente en los intervalos deterministas de [265], aunque el árbol se haya centrado en un solo intervalo. La igualdad no estima la media de un máximo adaptativo en $U$. Tampoco determina la cancelación del logaritmo de [303, §2].

## 5. Altura, campo y alcance de la corrección

En [75, (1)] se traslada el umbral de una altura en $k^{2/3}(g-g_3)/\sqrt\ell$. [63, (1)] con las dos espigas deterministas en cero y núcleo infinito da densidad acotada de la variable límite. Se conserva el perfil medible entre semilla y plano, incluso elegido con los relojes, y la versión cruda de la altura. La potencia sumada en la tasa de Kolmogórov es $-q-1/2=-219/79$. Para grados menores que uno basta tomar uno en las entradas que lo exigen.

**Primera versión.** La remisión al acoplamiento conjunto de [326] dependía por [326, §2] del paso de [290, §4] que quedó en reserva por O91 según la entrada del 15 de diciembre del registro del eje. Esa reserva atañe a la identificación de la ley conjunta, aunque se tuvieran las transiciones probadas por separado. En [375] basta grado fijo. La versión actual remite a [87, (1)], que construye el acoplamiento por [86] y composición en franjas comunes. [58, (1)] y [59, (1)] aportan las definiciones. La identificación de [58, §3] no interviene. El presente dictamen tampoco requiere la nueva propuesta [376].

**Comprobación del último párrafo corregido.** Se fijan $K,\ell\to\infty$ en el grado permitido, $T=K\ell$, $W=2K^{2/3}$, $w_K=\ell W$ y $s_K=\sqrt\ell K^{1/3}$. En [87] se toman exactamente $w_K,s_K$ para el campo de perfiles. Se consulta en el mismo acoplamiento un compacto un poco mayor que los conjuntos nominal y reflejado, todavía dentro de $s<t$. Se puede usar el mismo paisaje en toda la sucesión por [87, §5]. El acierto es simultáneo, por lo que las elecciones pueden depender de los relojes.

* En perfiles se conserva el tiempo macroscópico y se consulta $X=(\widehat w x+\delta)/w_K$ con $\widehat w/w_K\to1$, $|\delta|\le D_K=o(s_K)$. Esto da exactamente el tiempo físico elegido. Las inclusiones están permitidas en [87] y el cambio de centro exacto es $b_\ell(\delta_{\rm fin}-\delta_{\rm ini})$. El factor de divisor $s_K/\widehat s\to1$ sólo multiplica campos centrados y ya ajustados.
* En visitas se usa $X=x+\delta/w_K$ y el mismo extremo de filas. Para elegir ambos lados de las marcas se pueden retraer o ampliar en una unidad las dos puntas de la consulta efectiva. Las dos consultas cerradas encierran la elegida por inclusión de conjuntos de cadenas. Sus duraciones quedan positivas porque el compacto se separa de la diagonal y $D_K=o(s_K)$. Sus centros exactos distan del nominal en $O(D_K+1)$, uniformemente.
* En cortes físicos se toma $s'=i/K$ y $X=(Ts+\delta-\ell i)/w_K$ con el índice efectivo. Entonces $\lfloor Ks'\rfloor=i$ y $Ts'+w_K X=Ts+\delta$. Para $|i-\lfloor Ks+Wx\rfloor|\le E_K=o(W)$ valen
$$
 |s'-s|\le (W|x|+E_K+1)/K,\qquad
 |X+x|\le(E_K+1)/W+D_K/w_K.
$$
Ambas diferencias tienden a cero uniformemente. Lo mismo ocurre al final. El centro exacto de la consulta de perfiles es
$$
 (j-i)g+b_\ell\{T(t-s)-\ell(j-i)+\delta_{\rm fin}-\delta_{\rm ini}\}.
$$
Con $c_\ell=g-\ell b_\ell$ se recupera el centro físico con los avances efectivos y el error $O(D_K)$ de las perturbaciones. La reflexión afecta a las dos coordenadas espaciales.

La continuidad uniforme del paisaje en el compacto ampliado y $(D_K+1)/s_K\to0$ prueban la transferencia, incluso si $D_K$ o $E_K$ sobrepasan los tamaños literales de [87] o [209] para las estimaciones con tasa. Se está usando convergencia uniforme en probabilidad en compactos. Las perturbaciones no requieren una cota de velocidad en ese argumento.

Para sustituir los centros se usa [115, (2)] independientemente del desarrollo del valor. En orden de perfiles, visitas y cortes físicos los coeficientes de $g-g_3$ y de $b_\ell-\widehat b_\ell$ son
$$
   (K(t-s),\widehat w(y-x)),\quad
   (j-i,w_K(y-x)),\quad
   (j-i,T(t-s)-\ell(j-i)).
$$
El primero de cada par es $O_{\mathcal C}(K)$ y el segundo $O_{\mathcal C}(\ell K^{2/3})$ por los índices efectivos, como en [260, §3]. Quedan los costos normalizados $O_{\epsilon,\mathcal C}(K^{2/3}\ell^{-219/79+\epsilon}+K^{1/3}\ell^{-2+\epsilon})$. Para el primero basta $2\nu/3<219/79$, equivalente a $\nu<657/158$. Para el segundo basta $\nu<6$. La holgura permite tomar $\epsilon>0$ suficientemente pequeño. Si $k=t^{a+o(1)}$, entonces $k=\ell^{a/(1-a)+o(1)}$, y lo mismo en el campo. El límite estricto resulta $a<657/815$. No se decide el caso de igualdad ni se usa una identificación conjunta sin restricción de grado. No queda objeción matemática a [375] en su alcance actual.

## 6. Versiones de las demás entradas

Los códigos abreviados dan los primeros dieciséis caracteres del SHA-256.

* **Árbol y esquinas**. [117, §§1–2](117_diferencias_mixtas_con_exigencias_previas.md) ae6c38970910ce94, [129, (3)](129_cancelacion_y_expansion_con_error_235_sobre_126.md) 1f0dcbbaa32d79ce, [252, (2)](252_amplificar_con_las_visitas_exteriores_fijas.md) 0ae71438f3f3acc1, [340, §§1–4](340_calibracion_y_grupos_separados_hasta_altura_cubica.md) 206eaa709a4ecfe5, [344, (2)](344_tres_bandas_para_dos_omisiones_con_visitas_exteriores.md) 41b429163c066cef, [350, §§2–4](350_tres_correcciones_hasta_orden_227_sobre_102.md) 8d4c35545cb0d157, [369, §§3,5](369_tres_correcciones_hasta_orden_nueve_cuartos.md) 964e2af86621338f.
* **Topes y cargos**. [126, §§1,4](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) dcc64de5b6b66256, [130, §§1,6](130_dos_cadenas_disjuntas_con_una_salida_comun.md) 89ff194cf1a01285, [136, §1](136_precio_de_dos_omisiones_en_la_malla.md) 5cefd1c4237c5d20, [138, §1](138_margenes_mas_alla_de_tres_medios.md) b12ddea5a2ca3d20, [152, §§1–2](152_seleccionar_nodos_con_los_dos_exteriores.md) 6b748df8f1d58faf, [248, §§1–3](248_centrar_antes_de_la_ultima_banda_libre.md) 466963f942d4039b.
* **Selección y expansión**. [151, §1](151_costos_con_relojes_en_ambos_exteriores.md) fe22fac5798d5dff, [155, (1)](155_centrar_el_residuo_con_dos_exteriores.md) ebb068e2923cd977, [156, §§1–6](156_cambios_sucesivos_en_una_malla.md) f3a558366d172231, [336, §1](336_invertir_la_duracion_por_la_otra_cara_del_corte.md) 3ece84130f911ad8, [337, §1](337_contar_brechas_pequenas_en_tiempos_separados.md) adc9cc1f1bbfd91c, [338, §§1,5](338_cancelacion_de_las_diferencias_segundas_de_la_primera_linea.md) 05a27d2dd2465782, [339, §2](339_errores_de_punta_con_un_test_exterior_separado.md) 7dfe99c5981b76f8, [346, (6)](346_el_segundo_precio_de_cada_brecha_en_una_lista_ordenada.md) b0cc7475faa841da, [348, §5](348_el_soporte_completo_del_test_en_el_promedio_por_pivotes.md) 3ff07266e9b43b22, [349, (1)](349_el_indicador_binario_y_la_duracion_del_prefijo.md) 1dc9de85547a5066, [367, §1](367_el_prefijo_a_su_propio_extremo_y_las_visitas_finales.md) 56116961474f6135, [368, §§1–4](368_dos_grupos_izquierdos_en_una_malla_comun.md) 6df5a29fb6ca161e.
* **Medias y forma**. [143, (1)](143_tercer_termino_del_costo_individual.md) 08e20f4c5a0f0836, [160, (1)](160_tasa_de_raiz_cuadrada_en_la_ley_de_una_pareja.md) 1372af17861c2b17, [161, §1](161_tres_correcciones_hasta_treinta_y_nueve_cuarenta_y_nueveavos.md) d76daca9c3cc9f84, [265, §§1–2](265_forma_con_el_grupo_interior_y_corrimiento_logaritmico.md) afb4f0a5c0201a82, [303, §2](303_logaritmo_de_la_pareja_vecina_y_signo_del_grupo_restante.md) f56764bbfd5a7384.
* **Centros y cartas**. [58, (1)](58_campo_de_visitas.md) f7c333c22a9025e0, [59, (1)](59_transferencia_osbd.md) ee11e302642973a4, [63, (1)](63_densidad_uniforme.md) e0da2775f98d7d15, [75, (1)](75_tasa_puntual.md) 4bee087ffeedde6f, [86, §1](86_acoplamiento_uniforme_de_una_franja.md) abebc4a29a743591, [87, §§1–5](87_tasa_del_campo_en_un_dominio_creciente.md) 05b957ece069efd0, [115, (2)](115_arranque_directo_y_pendiente_de_apoyo.md) 46c6907530d1f715, [209, §1](209_campo_en_tiempos_fisicos.md) a5a137f18955c4ec, [260, §3](260_serie_por_volumen_y_orden_arbitrario_con_dos_duraciones.md) b0b83da01f3dc4da, [290, §4](290_identificacion_del_paisaje_con_reloj_a_radio_finito.md) 4fbb368284592d60, [326, §§1–2](326_osbd_hasta_el_eje_sin_restriccion_de_crecimiento.md) 4381f4a96a32cd89.
