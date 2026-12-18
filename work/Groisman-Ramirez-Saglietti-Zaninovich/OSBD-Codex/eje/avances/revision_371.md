# Revisión independiente de [371] · Brecha, omisión y retorno

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [371, §§1–3](371_brecha_de_la_duplicacion_y_retorno_en_la_omision.md), SHA-256 2471b4892a7121b680ff3c617afa74e4166ac6564926974a310d45e64c230b54. Considero justificadas (1)–(3) con los márgenes escritos. No encontré una implicación inválida. El segundo precio de (1) usa la existencia de salidas próximas en la copia, incluso cuando $b>D$. En (3) basta la positividad de las brechas en el ambiente de partida. El evento $Y$ puede usar todos los relojes de ambos exteriores especificados.

## 1. Versiones y alcance

Los identificadores abreviados son prefijos SHA-256. Usé [04, §§2–4](04_costos_y_omision.md) b0f035d3abbd6ccc, [20, §§1–2](20_pisos_y_costos.md) ebd67293dde34abb, [124, §§1–3](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) 1ad62b6c014b26ef, [130, §1](130_dos_cadenas_disjuntas_con_una_salida_comun.md) 89ff194cf1a01285 y [131, §§1–3](131_salidas_proximas_y_marca_de_una_omision.md) 26f6623e4467947a. Para el ensayo privado y la regularidad cotejé [01, §§2 y 5](01_dos_omisiones.md) c21cb3320a0ff2fc, [07, (MC3)](07_tres_brazos.md) 8ccef29692a96d46, [08, §§1, 2 y 4](08_geometria_minima.md) e290b22afb1755c4 y la [auditoría del ahorro, §§1–2](auditoria_coeficiente_ahorro.md) 0f57d66886d63ce5.

La ley es ordinaria en la raíz de filas independientes de Poisson de tasa uno y duración $T=M\lambda$. Los parámetros y la posición de la fila se fijan antes del muestreo. Se toman los dos lados de cada marca y puede aumentarse el grado de ventana para incluir $T$. El tope de altura de [04, (CI)] se usó al sumar sus errores. Las identidades de omisión, inversión, duplicación y reparto que necesita [371] se verifican sin ese tope. Tampoco se utiliza [20, (3)] para márgenes $m<\ell$ ni se aplica [131, (3)] cuando el parámetro $n$ de aquella fórmula deja de ser polilogarítmico.

## 2. La salida común en la raíz de partida

Al quitar la fila $i$, el último máximo privado es un cruce óptimo en $M-1$ filas a pendiente $T/(M-1)\asymp\ell$. Por [08, (2)] se tiene
$$
 |s-(i-1)T/(M-1)|\le K w_M,\qquad w_m=\ell m^{2/3}.
$$
Los centros de [07, (MC3)] para las dos caras, en tiempo físico, son $(i-1)\lambda$ e $i\lambda$. Difieren del centro anterior en $O(\lambda)$. El radio $b^2\le w_m\ell^{-2\eta}$ cabe con margen de potencia en los dos corredores. Por los márgenes proporcionales hay espacio también para las ventanas vecinas del reparto. El caso de extremo sin caída de $C$ está cubierto por el fallo arbitrario de duración.

En $O_i$ el libre completo es $L=A(s)+C(s-)$. En el corte $u$ de la brecha se toman lados compatibles para la concatenación. Los términos con pendiente $1+1/D$ y su opuesta se cancelan y la unidad de la caída se absorbe en $K b$, incluso si $b<D$. Así $L-A(u)-C(u)\le Kb$ con la convención de lados correspondiente.

Para la brecha izquierda, en la duplicación de [124, §3] las etiquetas de las dos copias de $C_k$ van en orden decreciente en cada aumento y se cuentan los instantes físicos completos. El par de longitudes es $A(u),A(u)-G^-(u)$. La suma de Greene da dos cadenas de peso individual $\ge A(u)-G^-(u)$ pues ninguna supera $A(u)$. Su parte en las copias se puede sustituir por un libre real hasta el corte de entrada respectivo sin pérdida. Se conserva la disjunción en las últimas $m$ filas del prefijo. Se añade a ambas el mismo sufijo óptimo desde $u$, omitiendo $i$, de modo que queda el mismo corte en $i-1$. La otra orientación invierte filas, tiempo y lados. Sólo se invierte el ensayo de disjunción. La omisión de la canónica sigue en la orientación original. [130, (1)] admite este corte elegido y da $K(b/s_m)^4$, sin unión sobre $s,u$.

## 3. Sustitución de la banda privada

Escribo $\Lambda=\log(2+M^2\lambda)$, $n_0=\lceil\Lambda^{12}\rceil$, $d=\max(b,D)$, $n=d^2/\lambda$. Para $\beta=\min(\eta,c_1/3)>0$,
$$
 d/s_m\le C\ell^{-\beta},\qquad
 n/m^{2/3}\le C\ell^{-2\beta}.
$$
En el caso izquierdo $f=i-1-2n_0-2$ está antes de $V=[i-n_0,i+n_0]$. Las $\lfloor m/2\rfloor$ filas anteriores a esa frontera están dentro de las $m$ de disjunción y fuera de $V$. El tramo desde $f$ al final de $V$ tiene $3n_0+3$ filas. Cabe en $h=\lceil n\Lambda^{C_1}\rceil$ filas con $h=o(m)$ y $h\gg\Lambda^{12}$. Se toma $C_1$ grande después del polilogaritmo del déficit. Para los dos testigos de déficit $\le Kd$,
$$
 h^{-1/3}\sqrt{\Lambda+Kd/s_h}
 \le h^{-1/3}\sqrt\Lambda+K'n^{1/4}h^{-1/2}=o(1)
$$
uniformemente desde $n=1$, pues $n^{1/4}/\sqrt h\le n^{-1/4}\Lambda^{-C_1/2}$. Por [08, (2)] la duración del tramo menor es a lo sumo $C h\lambda\le K''d^2$. El mismo argumento vale para la canónica de la nueva raíz. Como los dos testigos llegaban al mismo corte en $i-1$, sus cortes en $f$ distan a lo sumo $K''d^2$. Estos cortes se fijan antes de sustituir la banda. El caso derecho es la reflexión del cálculo.

En cada ambiente la cota simultánea de las cuentas de una fila para intervalos de duración $w$ tiene error $\le K(1+\sqrt w)$ por Chernoff, unión en malla entera y monotonía. En una partición de duración total $v\le K''d^2$ en $2n_0+1$ filas, el error sumado es
$$
 K\big(2n_0+1+\sqrt{(2n_0+1)v}\big)\le K'd .
$$
La cota inferior del libre en $V$ se obtiene usando una sola fila. Esto cubre duraciones cero, cortes elegidos y ambos lados en la lista común de tiempos. Un corte en una marca eliminada se sigue representando en la otra realización, donde puede ser un instante vacío.

Al pasar la canónica nueva al ambiente viejo reoptimizando sólo $V$, resulta $\widetilde L\le L+2K'd$. Al pasar cada testigo viejo a la copia, su peso es $\ge L-Kd-2K'd$. Por ello los déficits nuevos son $\le K'''d$. Los dos cortes conservados en $f$ siguen próximos y subsiste la disjunción en las filas indicadas. El nuevo ensayo $\mathcal T'$ es la unión de dos existencias de [131, (1)] en fronteras fijas, una por orientación. En esa fórmula basta reducir el margen a $0<\eta'<\min(\beta,c_1,1/2)$, con $\lfloor m/2\rfloor\asymp m$ y $d\ge D$. Su probabilidad marginal es $\le K(d/s_m)^4$. El ensayo nuevo no consulta los datos antiguos que permitieron deducirlo.

### Dónde se paga la omisión

Dado el exterior $\mathcal E$ de $V$, [01, §§2 y 5] como en [131, §3] da un ensayo necesario $\mathcal T$ en las filas antiguas, salvo excepción arbitraria. La lista de $Z$ celdas sólo cubre la entrada de la canónica original. Su duración en $V$ es de orden $n_0\lambda$, incluso en el caso $b>D$ de los otros testigos. La omisión exige una llegada local con dos gradientes por lado a umbrales constantes. Mecke cuesta $K\ell^{-2}$ por unidad de tiempo y las ventanas de llegada por celda tienen longitud $K\lambda$. Se obtiene $\Pr(\mathcal T\mid\mathcal E)\le K Z/\ell$, con $\mathbb E Z^p\le K_p$ a todo orden fijo.

Quitada la regularidad conjunta se factorizan $\mathcal T$ y $\mathcal T'$ dados los relojes exteriores. Con $Z\le\ell^{\epsilon/2}$ se acota la contribución por $K\ell^{-1+\epsilon/2}\Pr(\mathcal T')$. El complemento cuesta $O_{L_0}(\ell^{-L_0})$ aumentando el orden de los momentos. El mismo argumento con $Y$ en vez de $\mathcal T'$ da la primera línea de (3) porque $m>n_0$ y $Y$ es exterior. Se mantiene el resto aditivo, incluso para eventos de probabilidad muy pequeña.

Como $(d/s_m)^4\le C(t^4+m^{-4/3})$, al tomar el mínimo con el precio en la raíz original se obtiene (1). El último paso usa
$$
 U(b)\le\ell^{-1}t^4+\min(t^4,\ell^{-1}m^{-4/3})
       \le\ell^{-1}t^4+\ell^{-3/4}t/m .
$$

## 4. Amplificación del retorno

Si $v+1\ge\sqrt a$ se usan las primeras cotas. En lo sucesivo fijo una de las dos orientaciones de rival y una celda determinista de longitud $a/4$. El requisito de que contenga $s$ pertenece al evento fuente. Se toma la terna de esa celda y sus dos vecinas. Una marca o un corte a distancia $\ge a$ de $s$ queda fuera de la terna. Las fronteras deterministas carecen de marcas casi seguramente.

**Ley condicional.** Para una rival futura se modifica $C$ en su orientación creciente, para una pasada se modifica $A$. En [04, §3] se fijan expulsiones y terminales. La inversión es biyectiva y conserva el conjunto de tiempos, con densidad constante de la palabra por etiquetas. La restricción de la primera longitud es el piso de la palabra expulsada. En particular una elevación que deja fijos los extremos es admisible. Por [08, §4] se fijan el exterior de la primera línea, las puntas de la terna, los saltos centrales sin su altura de base y el total $N$ de las dos vecinas. Se fija también la otra cara y la fila $i$. Con dos listas de $N$ uniformes para las vecinas, el índice $r$ de reparto usa los primeros $r$ y $N-r$ de cada lista. Su peso es proporcional a $\binom Nr 2^{-N}$ por el indicador de piso. Esta desintegración se hace antes de restringir por $O_i$, $Y$, brechas, retorno o regularidad.

En la fuente $N\asymp a$, $|2r-N|\le K_1\sqrt a$ por (MC3). Para $1\le j\le\sqrt a/K_2$ con $K_2$ suficientemente grande frente a $K_1$, el cociente de pesos binomiales es
$$
 \prod_{l=1}^j\frac{N-r-l+1}{r+l}
 \ge\exp[-C(jK_1/\sqrt a+j^2/a)] .
$$
Se tienen $\gtrsim\sqrt a/K_2$ imágenes. En la primera vecina se agregan saltos y en la última se retiran. La subida vale $j$ en la central, está en $[0,j]$ en las vecinas y es cero fuera. Así el indicador de piso se conserva.

**Omisión y recuperación.** El máximo privado sube exactamente $j$. El conjunto de cortes óptimos sólo puede reducirse y se conserva el último, incluida la caída en $s$. Para una visita con primera y última marcas $u,w$ el mejor peso es $A(u-)+N_i[u,w]+C(w)$. Sube a lo sumo $j$, también para visitas que cruzan $s$. En [04, §2] se admite empate por el pasado y se exige pérdida estricta cuando hay una marca futura. Ambas desigualdades se mantienen, luego $O_i$ sigue siendo cierto.

La rival que da el retorno obliga a que el máximo lejano esté entre el máximo privado central menos $v$ y ese mismo máximo. Con $C$ variable se toman todas las últimas marcas futuras fuera de la terna por ese lado y los cruces privados allí. Con $A$ variable se toman las primeras marcas pasadas y los cruces correspondientes. Ese máximo lejano es constante en $r$, porque la cara modificada se consulta sólo en la punta lejana. El máximo privado central es afín en $r$ con pendiente uno. Por eso hay a lo sumo $2v+3$ repartos fuente por imagen, aun si la rival concreta varía. En la imagen se conoce la celda por $s$, de modo que la suma no cuesta el número de celdas. Este es el reparto de [04, (R1)] y [20, (5)] con $a\le b^2\le w_m\ell^{-2\eta}$. La regularidad necesaria se obtuvo en los corredores de las caras, sin requerir $m\ge\ell$.

### Los dos eventos de llegada

En la cara afectada escribo $C_f$ para su primera longitud y $k=f-m$ en la orientación propia de esa cara. En una lista común de tiempos, incluidas las posiciones vacías, $0\le\widetilde C_f-C_f\le j$. Por [124, (1)] el mismo intervalo contiene $\widetilde K_l-K_l$ y $\widetilde C_{l-1}-C_{l-1}$ bajando desde $f$ hasta $k$. Los ínfimos y el mínimo con el terminal común son monótonos y no expansivos. Por tanto también $0\le\widetilde B_f-B_f\le j$ al propagar hacia delante el segundo perfil con las expulsiones fijas.

* Para (2) se sigue $\widetilde G_f\le G_f+j$ en todos los cortes y $j\le\sqrt a\le b$. La otra cara se conserva. El mismo corte de la brecha sirve en la imagen con el polilogaritmo incrementado en uno. Se aplica (1) en esa ley.
* Para la segunda línea de (3) se usa directamente [124, §2, (4)]. Si $C_k$ cambiara en algún corte, habría un corte posterior o igual con diferencia positiva en $C_{k+1}$ y brecha de la fuente $\le G_k=0$. Iterando habría una diferencia positiva en $C_f$ con brecha cero en la fuente. Los cambios de $C_f$ están en la terna, dentro de la ventana de radio $b^2$. Contradice $\mathcal G(b)$. Así $C_k$ queda fijo y por inversión quedan fijos todos los relojes hasta $k$. En la izquierda la última fila conservada es $i-1-m$ y en la derecha la primera es $i+1+m$ en etiquetas físicas. Se preserva cualquier $Y$ conjuntando ambos exteriores. Se usa en la imagen la primera línea de (3), sin requerir $\mathcal G(b)$ allí.

Dividir la multiplicidad por la cantidad de imágenes comparables da $K(v+1)/\sqrt a$. Se usan las cotas de llegada con pérdida menor y se absorben los polilogaritmos. Los fallos arbitrarios se toman con margen de potencia antes de sumar. Esto da (2) y (3). El resultado se refiere a eventos de los relojes exteriores. La invariancia de la canónica completa en ellos no es una hipótesis ni una consecuencia necesaria.

## 5. Controles finitos de los pasos deterministas

Como búsqueda adicional de contraejemplos enumeré en memoria las palabras en tres filas y símbolo vacío sobre siete instantes. Las agrupé por expulsiones y terminales. En los 61 169 pares distintos con primera longitud ordenada punto a punto verifiqué la propagación de las diferencias, los topes de ambas brechas duplicadas para $k=1,2$ y, en 15 002 pruebas con positividad donde cambia la primera longitud, la igualdad de las marcas hasta $k$. En ocho instantes sobre el mismo alfabeto calculé por maximización directa los últimos cruces del libre y del privado de la fila central. En las omisiones con caída interior ensayé todos los desplazamientos unitarios que adelantan una marca de la izquierda o atrasan una de la derecha a través de $s$, manteniendo la caída. En cada uno de los 2496 casos por orientación se conservaron omisión y último máximo, y el valor aumentó una unidad. Estas comprobaciones finitas complementan las implicaciones anteriores.
