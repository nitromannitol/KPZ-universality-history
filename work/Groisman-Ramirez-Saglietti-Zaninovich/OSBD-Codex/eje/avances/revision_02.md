# Revisión adversarial de la inducción de cajas

**13 de diciembre de 2026.** Revisé [02, §§1–7](02_induccion_cajas.md) en la versión con $v_0=2^{-8}$, $N=\lceil\ell^d\rceil$ y corte superior de bloques de separación en $\ell^{7/4}$. Las referencias entre corchetes siguen [el mapa de esta línea](../MAPA_EJE.md).

**Dictamen.** La implicación de los insumos locales y geométricos de §1 a (U), (L) y (G) resiste la revisión, con las precisiones de abajo. No encontré una pérdida de potencia que obligue a bajar $Y<1+2\xi$. Para (F) hace falta además [01, (6)] o su versión con la potencia elegida. La revisión deja pendientes (I), la certificación completa de los insumos de (A) y la transferencia al campo. Encontré una inclusión falsa en la prueba general de [T, §4]. El contraejemplo de §7 y la reparación mediante brazos ordenados delimitan su efecto sobre [02]. En §§7–9 doy un argumento auxiliar para la dependencia de tres brazos. Permite prescindir del resultado de Agarwal–Sarkar–Virág y de la identificación del paisaje extendido si se admiten las entradas de RSK y de las tres primeras líneas de Airy allí precisadas. Es una prueba alternativa nueva, pendiente de otra lectura independiente.

## 1. Ley de las cajas y recortes

En toda la revisión la ley es la de los relojes independientes de tasa uno en las filas de una ventana polinómica, prolongados de ser necesario. Las esperanzas de (I), (A), (H), (L) y los pares de celdas de (C) son de datos deterministas. En (U) hay un evento común para todas las franjas, extremos con límites laterales e intervalos de filas. Las pendientes en los centros son las temporales, duración dividida por número de filas. El parámetro $\ell$ es común para las escalas. Se fija un compacto del cociente de pendientes antes de tomar las constantes. Reservar un compacto mayor en cada banda de la inducción cuesta un número finito de ampliaciones. Las ventanas de entrada y de salida continuas dan supremos medibles, pues las marcas de una ventana finita particionan los tiempos en un número finito de intervalos con los dos valores laterales. En centros dependientes de la pendiente basta además la continuidad de $v$.

En [02, §2] todo recorte que interviene deja al menos $M-\lfloor v_0 M/8\rfloor$ filas, salva el mismo $J$, le deja márgenes $\ge v_0 M/4$ y cumple $|J|\ge M'/2$. Para (TRm) se reserva también el engrosamiento de $\lfloor\ell/100\rfloor$ a ambos lados de $J$, posible por $M\ge\ell^{1+10d}$, y se elige $\alpha=v_0/2$ en [34, §3]. El espesor y la truncación del puntaje se fijan con la escala original. Si $M'$ es la altura actual, $E$ el error entre la distancia de los centros de las celdas y $M'\lambda$, al recortar $h$ filas el error pasa a

$$
 (1-h/M')E+O(w_M+K w_h).
$$

Esto se ve centrando la salida del flanco en la traslación de la entrada por $h(\lambda+E/M')$, con signo opuesto en el borde final. El desplazamiento causado por variar el extremo opuesto en toda su celda cuesta $O((h/M')w_M)=O(w_h)$. La iteración durante $d_0=O(\log\ell)$ pasos mantiene un error $\le K w_M$, sin dependencia del exponente $B$ de la subdivisión. Por consiguiente

$$
 |\lambda'/\lambda-1|\le K M^{-1/3},\qquad
 \frac{|J|\,|v(\lambda')-v(\lambda)|}{\sqrt{q_M}}
 \le K M^{1/6}\ell^{-1/2}=o(1).
$$

Todas las aplicaciones de (I) y (A) en esta recursión tienen $\zeta=5d$ admisible. No se deduce (C) al mismo exponente de entrada por una absorción de logaritmos. Hay que leer el paso con exponente de entrada menor, como especifica [02] tras (C).

## 2. Empalme y transferencia de medias

En la rejilla con una arista horizontal de peso uno por marca, las envolventes ordenadas de dos óptimos con extremos ordenados conservan el peso total. Los dos nuevos caminos siguen siendo óptimos. Al usar en todos los vértices la elección de menor etiqueta, se deduce el orden de los cruces, incluido el caso en que un extremo es común. Esta elección pospone los pasos de fila. El argumento de [T, (RG1)] vale para esa elección aunque allí se haya enunciado con el extremo transversal opuesto. La restricción entre dos vértices de la canónica es canónica, por sustitución y la regla de mínimo en todas las columnas. El refinamiento por columnas vacías conserva la lista de marcas.

**Esquina mixta.** Sean $l\le x\le r,\ l'\le y\le r'$ y los flancos $(l,l')$, $(r,r')$. Si la testigo encuentra al primero en el borde inicial y al segundo en el final, usar $(l,r')$. En la entrada la mixta empieza a la izquierda de la testigo. Mientras no la encuentre, en cada fila su intervalo horizontal entero queda a la izquierda del de la testigo. La salida de esa fila del primer flanco es aún anterior o igual, lo que impide el primer encuentro alegado. Esto fuerza un encuentro con la mixta en el borde inicial. Leyendo desde el final, con el otro flanco, se fuerza el encuentro superior. Para la elección inversa se intercambian izquierda y derecha y se usa $(r,l')$. Los encuentros en una arista vertical se representan por vértices subdivididos y los encuentros en aristas marcadas se toman en un extremo de la arista. Se conserva cada peso una sola vez. El tramo entre encuentros contiene $J$ íntegro. Su déficit es a lo sumo el déficit de la testigo por sustitución, y reemplazar ese tramo en la geodésica de vértices tiene exactamente ese costo. Esto comprueba el paso de [4, §4.1] también para el valor del exceso, antes de tomar expectativas.

**Fallo en un borde.** Se optimizan los dos tramos extremos de la testigo sin tocar $J$. Si en un borde no hay encuentro, la testigo queda entre los flancos y éstos tampoco se encuentran entre sí. Se obtienen tres restricciones óptimas disjuntas en marcas. Para cada pieza de ese solo borde, el suceso ampliado de existencia de tres brazos con entradas en la pieza y salidas en la ventana determinista de radio $K w_h$ sólo lee las filas del borde. El tamaño del radio se elige por (Dur) para los flancos. La restricción del testigo a las filas restantes sí tiene un extremo aleatorio, pero su exceso queda acotado por la suma de los supremos en una cubierta determinista de la ventana de salida, conservando completa la celda opuesta. Cada sumando lee únicamente las filas restantes. Se quita el indicador de buena localización antes de factorizar. En el borde final la inversión de filas y de tiempo cambia la convención lateral en los extremos móviles. Se pueden trasladar apenas los tiempos dentro de los huecos en el orden de las marcas, ampliando por una unidad las ventanas deterministas, o permitir una pérdida total de seis marcas en (B). Este último umbral es $o(s_{\lfloor\delta^{3/2}h\rfloor})$.

Al mayorar el supremo de los excesos por una suma de términos positivos, el costo en vértices es $K_B$ veces la mayor **media** puntual. El costo de recursión es a lo sumo

$$
 2\,C(1+(M/h)^{2/3}\delta^{-1})\,K\,\delta^{1+\theta_0}
 \le K'\delta^{\theta_0}
$$

multiplicado por el supremo de medias residuales. El exponente de $K'$ no depende de $B$. Una unión en las piezas de **ambos** extremos en este segundo término destruiría la contracción. No se hace en [02]. Elegir $B$ con $K'\delta^{\theta_0}\le\Lambda^{-2}$ y usar $\Lambda^{-2d_0}$ contra el tope polinómico da la segunda parte de (C). Para el puntaje canónico de (TRm), en el caso exitoso las dos canónicas coinciden entre los encuentros, y en el fallo la restricción sigue siendo canónica. La misma recursión se aplica al puntaje no negativo truncado. No aparece una integral de un supremo de colas puntuales.

**Primer signo de (C).** Para una fila omitida, el óptimo de la visita individual aporta un arco de pérdida exactamente $c_r$. Su injerto es una prueba de $c_r$ y todos los déficits de los demás arcos son no negativos. Si el arco no cabe, hay a un lado una banda determinista de altura $a\asymp\ell$, por ejemplo entre distancias $d'/3$ y $2d'/3$ para $d'=\lfloor\ell/100\rfloor$, sin marcas comunes. En el evento de huecos e incrementos regulares, $c_r\le K_*$ simultáneamente por la inserción a distancia temporal logarítmica de [01, §5]. Para esta cota (Dur) en un tramo de $\lceil\Lambda^{12}\rceil$ filas impide que el intervalo corto contenga marcas canónicas en filas demasiado alejadas. El presupuesto $K_*$ es admisible en (Sep) y (AC1). En cada corte candidato se paga la omisión canónica en la cara que contiene $r$, y se mueve la otra. El costo es $K\Pr(O_r)/s_a$. La cara conservada mantiene el último cruce y la restricción canónica bajo el remuestreo. Los cortes candidatos son polilogarítmicos. Sumando, incluso con el tope $K_*$ por discrepancia, el error dividido por $\sqrt{q_M}$ es

$$
 K\sqrt{q_M}/s_{\lfloor\ell\rfloor}
 \le K\ell^{(Y-1)/2-5/6}=o(1).
$$

La convención $c_r=0$ en fila vacía sólo necesita atención al comparar cajas. Todos los intervalos temporales de las cajas comparables que se usan son más largos que el máximo hueco de cualquier fila, salvo excepción de potencia arbitraria. Los restos en el supremo se integran por momentos del total de marcas. En la transferencia se conserva fijo $|J|v(\lambda)$ y se compara con la pendiente verdadera únicamente en los términos de extremo determinista.

## 3. Orden lógico, localización y truncación

El orden válido para una banda de techo $p$ es

$$
 (U)_p\ \overset{(A),\,\text{arcos largos}}{\Longrightarrow}\ (H)_p
 \ \overset{(I),\,\text{empalme}}{\Longrightarrow}\ (C)_p
 \ \overset{(U)_p,\,\text{bloques}}{\Longrightarrow}\ (U)_{\min(p+d/2,Y)}.
$$

En la primera flecha se usan las dos desigualdades ya disponibles de (U). En la última, los centros de los que se toma la media tienen alturas en la banda anterior o en bandas menores. La base usa $q_H\le\ell^{20d}$. Para el signo de $S_I$, después de dividir por $\ell^{\varepsilon_0}\sqrt{q_H}$, queda a lo sumo $K\ell^{-3\varepsilon_0/4+10d}$ por (SP) y el tope de $c_r$. Para $D_I\ge0$ queda $C\ell^{10d-\varepsilon_0}$. Ambas potencias son negativas.

**Reoptimización.** (D) sigue de la penalización lineal por tangentes de [34, §1] conservando $b$ en el lado inferior. En los tramos anidados, los errores relativos que se suman tienen órdenes $r^{-1/3}$ y $b/(\sqrt\ell\,r^{2/3})$. Esto basta bajo la condición de [02, §3]. En una pieza $P$ con sus dos cortes, el déficit local domina $D^P_{I\cap P}$, pues la restricción sigue realizando todas esas visitas. La ganancia exacta de liberar a la vez todas las piezas es la suma de esos déficits. Al sustituir la cota de (U), la deriva de centros se paga una vez por fila de $I$. El término $b-|I|v(\lambda)$ cuando es positivo se absorbe en el último sumando de (D1). Dividiendo por $s_L$, los exponentes máximos de los tres errores son

$$
 Y/3-3/2+10d/3,\qquad Y-3+\varepsilon_0+5d,\qquad
 Y/6-1+\varepsilon_0+25d/6.
$$

Son estrictamente negativos por (P). Esta primera cadena reoptimizada conserva todos los cortes de la partición, por lo que (Dur) da la precisión $K w_l$ para cada unión consecutiva de altura $l$. Se vuelve a medir la ganancia de los mismos reemplazos sobre las visitas de la cadena inicial. Las visitas no tienen que sobrevivir a la liberación. En piezas de altura comparable a $H\asymp\ell$ pero menor que $\ell$, la omisión del término central de las piezas pequeñas cuesta $O(1)$.

**Partición y localización.** La generación $j$ tiene $N2^j$ nodos de altura comparable a $H\ell^{-d}v_0^j$. Los pisos dan una suma de errores acotada geométricamente. Para $H>\ell^p$, $p\ge1+20d$, cada nodo y cada pieza fina tiene altura entre $c\ell^{1+15d}$ y $C\ell^{p-d/2}$. En particular las piezas de la partición fina están en (U) anterior incluso en el primer paso. El costo total de comparar centros con la pendiente raíz, en unidades de $\sqrt{q_H}$, es $\le K H^{1/6}\ell^{-1/2+5d/3}=o(1)$. Se cuenta cada fila una vez. En los nodos interiores la desigualdad de [02, §4] se obtiene liberando sólo los dos bordes y manteniendo las visitas centrales. Para el otro signo, el libre de un nodo es alcanzado por la restricción de la canónica y se puede insertar allí una visita por vez. Los dos bloques parciales y las hojas cuestan proporciones $O(\ell^{-d/2})$ y $O(\ell^{-d})$ del objetivo.

**Selección.** Fijados los extremos raíz en malla unitaria, los nodos y los pares de celdas son deterministas. Un cruce de la raíz se localiza con la mayor de sus dos partes complementarias. La duración de cada nodo se localiza además a $K w_M$. Por ello se pagan $K w_H/w_M\le K\ell^{10d/3}$ pares por nodo. En cada generación los nodos tienen filas disjuntas. La variable truncada de [02] depende sólo de las filas de su nodo. En el evento común de (U) anterior, sus cortes reales requieren a lo sumo

$$
 \ell^{\varepsilon_0}\sqrt{q_M}+K q_M M^{-1/3}
 <3\ell^{\varepsilon_0}\sqrt{q_M}.
$$

El máximo truncado cubre el término en esos cortes. La estimación de su media conserva la ley ordinaria, sin condicionar en ese evento. La razón de la suma de medias al umbral $\ell^{\varepsilon_0}\sqrt{q_H}$ es $\le K\ell^{-3\varepsilon_0/4+23d/6}$, pues $2\sqrt{v_0}=1/8$. El tope por nodo es $C\ell^{-d/2}$ veces el umbral. Para $J_*$ generaciones, Markov exponencial deja $\exp(-c\ell^{d/2}/J_*)$ por generación, suficiente para la unión polinómica. No se necesita independencia entre generaciones. No se condiciona en la selección de los bloques que caen dentro de $I$, ya que se suma sobre todos.

## 4. Arcos largos y cierre en la misma banda

La pérdida de los arcos se calcula en marcas, incluyendo los dos extremos ficticios cuando corresponda. Si $c_r>0$, la canónica no recoge una marca de esa fila. Luego $r$ no es la fila de ningún extremo real y se asigna una sola vez. Para toda fila de $I_e=J\cap(i,j)$ la visita conjunta está en el tramo de la rival dentro del arco, por orden de las filas. El injerto aislado la conserva aunque $J$ exceda las filas del arco. Si hay varios óptimos, basta usar el mismo selector medible para (A) y (H). La cota de arcos largos subsiguiente vale simultáneamente para todos los óptimos.

El uso de $P_e$ exige incluir las filas extremas **reales** completas. Los cortes de la canónica antes de la fila inicial y después de la final son compatibles con el injerto, ya que se mantienen sus marcas de empalme. En el extremo ficticio se usa el tiempo inicial o final del rectángulo. La pérdida entre los cortes exteriores es $d_e$ y la altura de $P_e$ está entre $j-i-1$ y $j-i+1$. La canónica restringida sigue siendo óptima, así que $S_e\le S^{P_e}_{I_e}$. Para $j-i>2\ell$ y una escala $h\le j-i<2h$, $H\asymp h$ y $\ell\le H\le M$. En la partición por un corte central las dos piezas tienen altura comparable con $H$. Si alguna no alcanza $\ell$, estamos en el caso $H=O(\ell)$ de §3. Se reoptimizan manteniendo ese corte. La ganancia $G_e(f)$ satisface

$$
 |I_e|v(\mu)-C\ell^{\varepsilon_0}\sqrt{q_h}
 \le G_e(f)\le d_e<S_e
 \le |I_e|v(\mu)+C\ell^{\varepsilon_0}\sqrt{q_h}.
$$

El error $K q_H H^{-1/3}$ se absorbió usando $Y<3$. Tanto $S_e-d_e$ como $d_e-G_e(f)$ quedan dominados por $B_h$. La segunda cantidad es el déficit **global** del nuevo testigo tras concatenar fuera de $P_e$ con la canónica. Cada corte puede tener un testigo distinto. Usar la disjunción de marcas de este último sería inválido. La disjunción se exige antes de reoptimizar, sobre las dos restricciones originales en las filas estrictamente interiores.

Con $m=\lfloor\min(h/100,\ell^{7/4})\rfloor$ hay al menos $c h/m$ bloques completos en la mitad central, y cada uno tiene duración canónica comparable con $m\ell$. La fracción de los bloques con déficit de la rival mayor que $s_m/(2\Lambda)$ es a lo sumo

$$
 K (m/h)d_e/s_m\le K\ell^{\varepsilon_0}q_m/s_m
 \le K\ell^{\varepsilon_0-1/3}.
$$

El primer paso usa la suma de los déficits sobre bloques disjuntos. El segundo usa $d_e\le C\ell^{\varepsilon_0}q_h$ en un arco positivo. El presupuesto $d_e$ completo podría exceder $s_m$. Precisamente por ello se necesita contar bloques buenos.

**Precisión sobre la malla.** En la suma de [02, §5] tomar como candidatos sólo las fronteras de las submallas deterministas con $f,M-f\ge h/10$. Los cortes producidos por (Sep) en la mitad central cumplen esta condición con holgura para $\ell$ grande. Si se sumaran también las fronteras próximas a los bordes de la caja, (AC1) no estaría justificada allí. Cada bloque da un corte separado, cada frontera se cuenta a lo sumo dos veces y ningún corte así producido es interior de dos arcos. Hay $O_{\log}(M/m)$ candidatos relevantes. Para el evento $T_f$, ahora sin exigir disjunción, la portadora canónica y el testigo de déficit $d_e-G_e(f)$ conservan la separación. Se cumple

$$
 B_h/s_m\lesssim
 \begin{cases}
 \ell^{\varepsilon_0-1}h^{1/6},&m\asymp h,\\
 \ell^{\varepsilon_0+(Y-1)/2-13/12},&m\asymp\ell^{7/4}.
 \end{cases}
$$

Ambos cocientes decaen como potencias. Se aplica (AC1) con costo uno en el rectángulo **determinista de $M$ filas**, sin condicionar en $e$ ni en $P_e$. El costo del $+1$ de (AC1) se absorbe en $B_h\ge1$. Queda

$$
 K B_h(m/h)(M/m)(B_h/s_m)
 \le K q_M\ell^{2\varepsilon_0-5/6}.
$$

La desigualdad es válida porque $m\ge c\ell$. Las escalas pueden empezar en $2\ell$ y excluir la igualdad en la primera. Hay $O(\log\ell)$ niveles. El complemento del evento simultáneo se paga con $\sum_e(S_e-d_e)_+\le S_J\le M N_{\rm marcas}$, para $N_{\rm marcas}$ el total de marcas, con la convención de suma cero por inviabilidad. Al dividir la cota por $\sqrt{q_M}$, el exponente es a lo sumo $2\varepsilon_0+(Y-1)/2-5/6<0$. Para (A) se elige su pérdida auxiliar menor que $\xi-(Y-1)/2$, aun cuando ésta sea mucho menor que $\varepsilon_0$. Esto prueba (H) sin pérdida y, por §§1–3, cierra las bandas. Elegir de entrada $2\varepsilon_0<\epsilon$, $5d<\zeta$ da (L).

## 5. Plano físico y centro

En [M, (2.8), Lema 2.3] un óptimo plano en los relojes reflejados de una caja determinista tiene cortes iguales a $t$ después de la fila terminal $j$, y recoge marcas en cada fila estrictamente anterior. Puede omitir la terminal. No se identifica $E_k$ con $D_{\rm tot}$. La cota superior de $h_F$ por el libre de las primeras $j$ filas es exacta. Para la unión en $j\ge k/2$, [M, Lema 14.13] tiene escala comparable con $\sigma$. Para $j<k/2$ basta la monotonía en el número de filas. En $E_k\le k v(\ell)$, la desigualdad $2\sqrt t(\sqrt k-\sqrt j)\ge\sqrt\ell(k-j)$ da (G2).

Verifiqué la penalización de (G3) incluso para duración nula. Si $x=V_i/(m_i\ell)$, la mejora de la tangente con pendiente temporal de referencia $c\ell$ respecto de $T_\ell$, en unidades de $m_i\sqrt\ell$, es

$$
 1-\sqrt c+x(1-1/\sqrt c).
$$

Para $c=3/4$ y $0\le x\le1/2$ el mínimo excede $1/20$, y para $c=5/4$ y $x\ge2$ también. La cota de [34, prueba de (Dur)] se aplica a cada una de las tres tangentes abandonando el término negativo de desviación. En particular no presupone que $x$ sea comparable con uno. La suma, usando $\sum_i V_i=t$ y $\sum_i m_i=k$, da

$$
 \sqrt\ell\,B \le C\big(Q+K\sigma+K(k/m)s_m\big).
$$

Esto implica (G4). En bloques comparables $E_k$ domina la suma de los déficits por sustitución simultánea en el libre. Las filas $\ge j$ sólo cuestan $C(k-j+1)/\ell$.

**Matiz sobre la hipótesis de $v$.** La frase «Basta» de [02, §1] sobre el tamaño y la derivada sirve hasta (L). La deducción escrita de (G) utiliza además convexidad local y una tangente decreciente. Es correcto para el $v$ enunciado porque

$$
 v'(u)=-\kappa u^{-2}+\tfrac32 b_P u^{-5/2}<0,\quad
 v''(u)=2\kappa u^{-3}-\tfrac{15}4 b_P u^{-7/2}>0
$$

en $[\ell/2,2\ell]$ para $\ell$ grande. Su tangente en $\ell$ está acotada por arriba en todo $u\ge0$ por $v(\ell)-\ell v'(\ell)=O(1/\ell)$. Puede ser negativa en bloques muy largos, lo que no perjudica la comparación. Recomiendo restringir explícitamente aquella frase al teorema de §1.

Con $\nu\ge3$ fijo, $Y<1+2\xi\le8/3$, se tiene $k/m\to\infty$. La elección $(Y-1)/2>\xi-\epsilon/4$ deja margen en los dos signos, pues $Y/3>(Y-1)/2$, y los errores relativos de (G2) y (G4) son de potencias menores. (G1) se obtiene por sustitución en los bloques de la canónica global con cortes localizados por (Dur). Todas las excepciones se integran por momentos polinómicos haciendo suficientemente grande su potencia de decaimiento para ese $\nu$.

Así (G) usa únicamente los insumos del teorema para $Y$ arbitrariamente próximo al umbral elegido y el centro explícito. Con [01, (6)] se obtiene (F), dado que $\ell/Q=\ell^{2-\nu+o(1)}$ y $\nu\ge3$. Bajo esos insumos el error es $o(\sigma)$ para $3\le\nu<7/2$, equivalente al tramo $3/4\le a<7/9$. Con la versión de potencia $3/4$, el techo es $27/8$, o $27/35$ en $a$. Son extremos abiertos. La comparación a otros perfiles y el campo requieren sus propios insumos.

## 6. Auditoría de la geometría restante

Para (Dur), (Sep) y (AC1) contrasté [34, §§1 y 6.1] con [U, §5], [T, §8], [R, §2] y [M, §§5 y 14.5]. Coincido con el desarrollo independiente de [revisión 01, §5](revision_01.md). En (Sep) la potencia $3/2$ de dos ventanas y la proporción $9/10$ de enlaces buenos dejan $(3/2)(9/10)>1$ contra el costo de subdivisión. El presupuesto $s_m/\Lambda$ del bloque es $o(s_{m/\lceil\Lambda^2\rceil})$ y la cota de forma se paga antes de seleccionar el itinerario. En (AC1) el factor de anticoncentración proviene de $O(b+1)$ índices de origen contra $\gtrsim s_m/\Lambda^C$ índices de imagen. Para el uso canónico, el perfil en el cruce elegido sube tanto como permite el desplazamiento. Ninguna posición antes subóptima se torna óptima y el último cruce queda preservado. Se conserva la cara de la omisión. Para costo uno ni siquiera hace falta esta última afirmación.

En (SP) la recursión de [34, §3] a entrada entera fija y en cinco clases disjuntas no condiciona en los tiempos elegidos. La justificación de su (OC) mediante fibras en [2] y [U] no fue auditada aquí. Se puede eludir esa dependencia para la base de [02] con la siguiente variante de [revisión 01, §4], bajo los ensayos individuales de [D, (Par1), (Par2)] y los momentos de listas de [01, §2].

Fijar $0<\alpha<\varepsilon_0/8$, y en una caja determinista permitir márgenes $\ell^\alpha$ para la fila en vez de $\ell$. El remuestreo de $p$ bandas disjuntas de $2m_0+1$ filas, $m_0=\lceil\Lambda^{12}\rceil$, sigue dando para filas separadas por más de $4m_0$ la cota $K_p\ell^{-p}+O_A(\ell^{-A})$ para la omisión simultánea. En efecto, los prefijos y sufijos de las entradas a las bandas conservan al menos $\ell^\alpha/2$ filas. Las celdas de longitud $\lambda\Lambda^{K_0}$ y sus dos vecinas caben en el dominio de los perfiles y son $o(w_{\lfloor\ell^\alpha/2\rfloor})$. (MC) y (Dur) siguen aplicándose. En el entorno nuevo se usan los corredores originales de las cadenas, no una localización a déficit $K_p\sqrt\ell$ en bandas de tamaño $m_0$. Condicionando en la copia nueva se factorizan los ensayos ampliados de las bandas viejas. Hölder usa el momento $p$ de cada lista. Para $H\ge\ell$, la suma sobre tuplas de filas es $\le K_p (H/\ell)^p$ más un resto de potencia arbitraria. Si el conteo interior supera $\ell^{\varepsilon_0/4}q_H$, hay al menos $(\ell^{\varepsilon_0/4}q_H/2)^p$ tuplas ordenadas y separadas para $\ell$ grande. El fallo cuesta a lo sumo $K_p\ell^{-p\varepsilon_0/4}$ más el resto. Las dos bandas de margen cuestan a lo sumo $2\lceil\ell^\alpha\rceil$ filas.

Para hacer simultáneo este último argumento elegir una malla temporal de paso $\ell^{-D_*}$ en toda la ventana. La probabilidad de dos o más marcas de cualquier fila, contadas en conjunto, en una misma celda es $O(\ell^{3P-D_*})$ por el segundo momento factorial. Elegir primero $D_*$ según la potencia de excepción requerida y después $p$ para dominar la unión polinómica sobre pares de vértices y franjas. En el evento sin colisiones de celda, cualquier extremo móvil se reemplaza por un extremo de la celda que conserva exactamente la palabra de marcas, también en límites laterales. Los dos extremos de las cajas relevantes están muy separados. La elección canónica de marcas no cambia y las pendientes quedan en un compacto ampliado. Se obtiene la base de [02] directamente. **Esta malla no sirve para (C)** con sólo una primera media, pues allí el costo polinómico en pares sería excesivo.


## 7. Tres brazos. Qué se necesita y qué se puede comprobar en [T]

La versión usada en [02, §2] y en (TRm) tiene $h$ mayor que una potencia de $\ell$, $\delta=\Lambda^{-B}$ salvo factores fijos, $R_1\le C\Lambda^C$ y déficit total acotado. Basta **algún** exponente estrictamente mayor que uno. Como $h_0=\lfloor\delta^{3/2}h\rfloor$ crece como potencia, no hace falta la uniformidad de [T] en el extremo $h_0$ acotado.

En [T, §§1–2] la identificación de los campos de rango fijo utiliza anclas de origen común, disjunción entre bloques hasta la primera colisión total y composición después de la colisión. El orden de límites $u\uparrow\alpha$ con $v$ fijo y luego $v\uparrow\alpha$ es esencial en el término sustraído. El uso en [T, §4] de un límite de pesos triples para un compacto fijo de extremos se entiende después de ordenar las conexiones. Los pesos escalares de conexiones cruzadas pueden aumentar al ordenarlas. Si el déficit individual se calcula antes de ordenar, la igualdad de los centros afines por sí sola no da la igualdad de las sumas de máximos escalares. Esto requiere una precisión en esa vía.

**Primera implicación inválida en la vía general de [T, §4].** Para conexiones arbitrarias disjuntas en marcas, el evento de tres brazos no exige que el ínfimo del defecto triple sobre extremos **ordenados** sea a lo sumo el presupuesto inicial. Considérese la palabra de cinco bloques de $N$ copias cada uno

$$
 A=2^N,\qquad B=3^N,\qquad C=1^N,\qquad D=2^N,\qquad E=1^N .
$$

En este ejemplo la potencia indica repetición de una etiqueta, y $D$ es sólo el nombre de un bloque. La ventana inicial va desde antes de $A$ hasta inmediatamente después de $B$. La final va desde inmediatamente después de $C$ hasta después de $E$. Para las entradas $0,N,2N$ y salidas **en ese orden** $4N,3N,5N$, los caminos $AD,B,CE$ son disjuntos en marcas y óptimos individuales. Los números indican posiciones entre letras. Para una entrada y salida arbitrarias de las ventanas, sean $a$ las copias restantes de $A$ y $d$ las copias disponibles de $D$. El libre puntual vale $N+\max(a,d)$. En efecto, si $a>0$ se dispone de $B$ completo, $C$ siempre está completo y las copias disponibles de $E$ son a lo sumo $d$.

Para tres parejas **ordenadas**, $a_i$ decrece y $d_i$ crece en sentido débil. Si ningún camino toma a la vez letras de $A,D$, cada uno usa un subconjunto de $AB$, $CD$ o $CE$. Su déficit es al menos $N$ menos su cuenta en $B$ o en $C$, respectivamente. El déficit total es al menos $N$ porque hay sólo $2N$ letras entre $B,C$. Si algún camino $i$ toma letras de $A,D$, no toma otras y pierde al menos $N-z$, con $z=\min(a_i,d_i)$. Además $\max(a_j,d_j)\ge z$ para cada $j$, luego la suma de los tres libres menos las $5N$ letras disponibles es al menos $3z-2N$. El déficit total es entonces al menos $\max(N-z,3z-2N)\ge N/4$. Eso vale para todas las parejas ordenadas en las ventanas, incluso si los extremos se ubican dentro de un bloque. El centrado afín se cancela en cada déficit. Tomar $N$ grande descarta que la pérdida se deba a la convención de extremos. La palabra se puede realizar con probabilidad positiva a cualquier tamaño fijo de al menos tres filas, disponiendo los cinco bloques en intervalos temporales consecutivos y dejando vacías las demás posiciones. Esto refuta la inclusión determinista, sin refutar la estimación probabilística (B).

**Reparación para [02].** La cota de [T, §4] sobre el ínfimo del defecto triple es inmediata para conexiones ordenadas. Para el uso concreto de [02] se pueden restringir los **brazos iniciales** a caminos geométricamente disjuntos y por tanto ordenados. Sus restricciones a las subfranjas también conservan el orden. Al olvidar el resto y aplicar independencia basta retener la existencia de tales familias ordenadas. Así se evita usar la versión de [T, (B)] para tres conexiones arbitrarias. En la vía de [T] aún se requieren la convergencia conjunta de rango tres, el optimizador de [DZ] y la probabilidad para el trapecio de [ASV]. La aplicación de esta última se hace a $M$ fijo antes de enviar el tamaño de la franja a infinito. No comprobé externamente [ASV] ni [DZ]. En §§8–9 se evita además la cuestión del orden original con un error cuantitativo pequeño.

### 7.1. Amplificación revisada

Escribo $M_*$ para la razón entera fija de escalas de [T, §3], $h_j=M_*^j h_0$, $K_0=\lfloor(3/2)\log_{M_*}(1/\delta)\rfloor$. Aquí $M_*$ no es la altura de la caja inicial de [02]. Se requiere en una franja de altura $n=h_j-h_{j-1}$, con ventanas de radios $R w_{h_{j-1}}$ y $R w_{h_j}$ centradas en la misma recta, $R=C_\eta\log M_*$, una probabilidad $\le M_*^{-d_*}$ para tres brazos de déficit total acotado. Es suficiente $d_*=69/100$, como se comprueba al final.

En las escalas de esta revisión, (Dur) ya garantiza que todas las secantes entre cortes separados por al menos $h_0$ filas tienen pendiente comparable con la de referencia, incluso tras redondear a celdas de ancho comparable con el ancho característico en las escalas contiguas de razones acotadas. El error relativo en las secantes es $\le K(h_0^{-1/3}+R_1 h^{-1/3})=o(1)$. El fallo de (Dur) aquí puede pagarse con $O_A(\ell^{-A})$ antes de las uniones. No basta esta localización gruesa para fijar un radio $C_\eta\log M_*$ en cada franja.

Para el radio fino, cubrir la ventana terminal por $O(1+R_1)$ ventanas de radio $w_h$ y centrar en la pendiente hacia cada una. Añadir cortes entre $h_0,\ldots,h_{K_0-1},h$ con cocientes entre 7 y 24, como en [T, §3]. Hay $L\le C K_0\log M_*$ enlaces. Si $z_i$ es el índice de la celda visitada, en unidades $w_{n_i}$ respecto de esa recta, la distancia al interpolante de los centros vecinos es $\Delta_i=|z_i-\alpha_i z_{i-1}-\beta_i z_{i+1}|$, con el ajuste $O(1)$ al principio. Se cumple

$$
 \sum_{i<L}\Delta_i\ge (1-7^{-2/3}-7^{-1/3})\sum_{i<L}|z_i|-C.
$$

La comparación de [T, §3, (1)] es necesaria en cada vértice por reemplazo. Su prueba usa la desigualdad cuadrangular escalar para pasar a dos pares de extremos exteriores fijos, la cola inferior de [M, Lema 14.13] en el interpolante y [U, (S1)] en los enlaces candidatos. La pendiente del interpolante es comparable y los dos anchos exteriores cuestan una constante por la razón acotada de tamaños. Se obtiene $C e^{-c\Delta_i}$ por vértice. A itinerario **fijo**, los pares de franjas de una paridad son disjuntos. Cauchy–Schwarz entre las dos paridades y la suma geométrica sobre índices acotan la probabilidad de algún itinerario admisible con $\sum|z_i|\ge V$ por $\exp(CL-cV)$. Con $V=c\eta K_0 R$, eligiendo $C_\eta$ grande, el fallo para más de $\eta K_0$ cortes malos es $\le\delta^{10}$ por ventana, salvo el fallo de la localización gruesa. El precio de volver a la pendiente original es $O(1)$ en el radio salvo en $J\le3\log_{M_*}(1+R_1)+C$ escalas finales comunes.

Para tres cadenas se pierden a lo sumo $6\eta K_0$ franjas por extremos malos y $J+C$ adicionales. En las restantes se pide el suceso local ampliado, que depende sólo de las filas de la franja. Hay a lo sumo $2^{K_0}$ subconjuntos a ensayar. El precio total queda acotado por

$$
 O_A(\ell^{-A})+C(1+R_1)\delta^{10}
 +2^{K_0}M_*^{-d_*[(1-6\eta)K_0-J-C]} .
$$

Para $\eta=1/1000$, $d_*=69/100$, se tiene $(3/2)(1-6\eta)d_*=1.02879$. Tomando $M_*$ fijo grande para absorber $(3/2)\log_{M_*}2$, se obtiene la cota $C(1+R_1)^3\delta^{1.01}$ requerida, también si el número de escalas retenidas es negativo y la cota se vuelve trivial. El exponente del radio es independiente de $B$.

## 8. Alternativa para la franja local. Identidad discreta de tres salidas

Esta vía utiliza Greene para palabras débilmente crecientes, el proceso de formas RSK de Charlier y [R, §2, (MF), (MF1)] para las tres primeras líneas. El otro insumo es la convergencia de esas tres líneas con origen común en un número finito de posiciones a las líneas parabólicas de Airy, en el sentido de [T, §1, referencia DNV, Cor. 6.5], con la definición determinantal de su versión estacionaria que se precisa en §9. El enunciado reducido de [M, (E4)] sobre dos líneas en una sola posición no bastaría. No uso una tasa de convergencia.

Sea $X_i(z)$ la longitud de la fila $i$ del tableau después del prefijo de la palabra hasta $z$, poniendo cero en filas ausentes. Sean $G=X_1-X_2$, $H=X_2-X_3$. Para tres cadenas disjuntas de origen común y salidas ordenadas $s\le t\le v$, su máximo de suma de pesos es

$$
 P_3(s,t,v)=X_1(s)+X_1(t)+X_1(v)
 -\min_{\substack{s\le u\le t\le z\le v\\u\le w\le z}}
 \{G(u)+H(w)+G(z)\}. \tag{R3}
$$

Los tiempos en la palabra pueden ser índices de prefijo. Se admite igualdad entre las salidas y entre los tiempos de minimización.

**Un bloque artificial.** Insertar tras $s$ un bloque de $N$ copias de una letra mayor que las de la palabra, con $N$ mayor que la longitud total de la palabra original. Para $z\ge s$ denotar

$$
 m_s(z)=\min_{s\le u\le z}G(u),\qquad
 n_s(z)=\min_{s\le w\le z}\{H(w)+m_s(w)\}.
$$

Las primeras tres longitudes de la forma aumentada son

$$
 X_1(s)+N,\qquad X_1(z)-m_s(z),\qquad
 X_2(z)+m_s(z)-n_s(z). \tag{R1}
$$

En efecto, las subfilas de letras originales evolucionan como en la palabra inicial. La primera fila nunca agota sus artificiales. Cada incremento de $X_1$ envía una artificial a la segunda y cada incremento de $X_2$ retira una de allí si queda alguna. Por reflexión en cero la segunda contiene $G(z)-m_s(z)$ artificiales. Las llegadas acumuladas a la tercera son entonces $X_2(z)-X_1(s)+m_s(z)$. Cada incremento de $X_3$ retira una si existe. Otra reflexión da $H(z)+m_s(z)-n_s(z)$ artificiales en la tercera. Al sumar las letras originales resulta (R1).

**Dos bloques.** Insertar un bloque de $2N$ copias de $B$ después de $s$ y otro de $N$ de $A$ después de $t$, en ese orden si $s=t$, con todas las letras reales menores que $A<B$ y $N$ mayor que el doble de la longitud original. Greene da que la suma de las tres primeras longitudes finales menos $3N$ es $P_3(s,t,v)$. En efecto, un óptimo de tres cadenas usa ambos bloques, pues perder uno cuesta más que todas las letras reales. Ninguna cadena usa ambos y ninguna puede seguir recogiendo reales después de un bloque. Si varias usan el mismo bloque, se concentran todas sus letras en una de ellas sin cambiar las letras reales. Recíprocamente, se agregan los bloques a las dos cadenas de salidas $s,t$.

Sea $Y$ la forma con sólo $A$, y $m^Y_s,n^Y_s$ los mínimos de (R1) construidos con $Y$. Aplicar (R1) al bloque $B$ sobre la palabra con $A$ y después (R1) a $Y$. La suma final menos $3N$ es

$$
 X_1(s)+X_1(t)+X_1(v)-m_t(v)-n_s^Y(v).
$$

Hasta $t$ antes del bloque $A$, $Y=X$. Durante ese bloque sólo crece $Y_1$, y después $Y_1-Y_2$ excede todo valor original de $G$. Luego $m_s^Y(r)=m_s(t)$ para $r$ posterior al bloque. Para $n_s^Y(v)$, el mínimo anterior a $A$ aporta $n_s(t)$. El posterior aporta

$$
 m_s(t)+\min_{t\le r\le v}
 \{G(r)-2m_t(r)+n_t(r)\}.
$$

El bloque mismo no añade un mínimo menor. Para $t\le w\le v$,

$$
 m_t(v)+m_t(w)+
 \min_{w\le r\le v}\{G(r)-2m_t(r)\}
 =\min_{w\le z\le v}G(z).
$$

Si $m_t(w)=m_t(v)$, la igualdad es inmediata. Si el mínimo baja, $G$ pasa por $m_t(w)$ antes de quedar por debajo, pues sus pasos son de tamaño a lo sumo uno. El mínimo de la izquierda dentro de las llaves es entonces $-m_t(w)$. Sustituyendo $n_t(r)=\min_{t\le w\le r}(H(w)+m_t(w))$, se obtiene (R3) en el caso $w\ge t$. El término $m_t(v)+n_s(t)$ cubre $w\le t$. Esto prueba la fórmula.

Como comprobación separada, comparé (R3) con programación dinámica que conserva la última fila alcanzada por cada una de las tres cadenas. Hubo 27 064 coincidencias para todas las palabras de tres letras de longitud de cero a seis y todos los pares de prefijos $s\le t\le v$, con $v$ la longitud. Esta comprobación finita no interviene en las estimaciones asintóticas.

### 8.1. De entradas próximas a origen común

Para extremos ordenados $X,Y$ de rango $r=1,3$, denotar por $P_r(X,Y)$ el máximo bruto. El uso de $X$ como vector de entradas en este párrafo es distinto de las longitudes del tableau. En las ventanas de la franja local todas las entradas preceden a todas las salidas. Ordenar las etiquetas activas como en [T, §1] conserva el total de marcas y conecta las entradas y salidas ordenadas, con error a lo sumo $2r$ por las marcas de extremos. En detalle, para etiquetas activas ordenadas $f_1\le\cdots\le f_l$ se usan en $n$ filas

$$
 b_i=\min\{n-l+i,\ \max_{j\le i}(f_j+i-j)\}.
$$

Los máximos interiores suben estrictamente y conservan cada valor de las etiquetas por los tramos de crecimiento en uno. El tope sustituye un sufijo por todos los enteros consecutivos hasta $n$, conservando también esos valores. Una nueva entrada por el rango menor y una salida por el mayor no disminuyen la etiqueta de los demás caminos. Con cortes $u_{i,j}$ de la cadena $i$ al salir de la fila $j$, la separación de cadenas ordenadas queda expresada por $u_{i,j}\le u_{i+1,j-1}$, junto con el orden temporal de cada fila de cortes. Los mínimos y máximos coordenados de dos tablas preservan todas esas desigualdades. Los pesos se suman por diferencias de cuentas en los cortes, por lo que se conserva su suma. Así, para $X\le X'$, $Y\le Y'$,

$$
 P_r(X,Y')+P_r(X',Y)\le P_r(X,Y)+P_r(X',Y')+O_r(1).
$$

El error se debe sólo a la convención de extremos. La desigualdad sigue valiendo al restar la suma de las tangentes afines. Por ella, la variación al mover las entradas desde el extremo izquierdo común $x_0^r$ hasta $X$ se acota entre las variaciones correspondientes a las dos salidas comunes extremas. La inversión simultánea de tiempo y filas convierte éstas en problemas con origen común.

Escribir $a\in(0,1/2)$, $a^2w_n$ para una cota de la anchura inicial, $R w_n$ para el radio de las salidas y $R\le C\log^C(e/a)$. En lo que resta $K_a$ permite constantes por potencias fijas de $\log(e/a)$. Se fija $a$ antes de tomar $n,\lambda\to\infty$. Por (R3) y la fórmula de una línea, en las anclas invertidas sólo cuentan los incrementos centrados de las tres primeras líneas en la ventana corta. Los intervalos de los mínimos también están allí. Usar [R, (MF)] con $\varepsilon\asymp a$, en un corredor de radio $O(1+R)$. Salvo fallo $O(a^{10})$, la variación de cada máximo centrado al mover las entradas es $\le K_a a s_n$, uniformemente en todas las salidas de la ventana. La diferencia de uno entre brechas de la forma y de las partículas estrictas se absorbe.

Si existen tres cadenas disjuntas en marcas con suma de pérdidas libres $\le B_0$ acotada, el máximo triple ordenado con esas entradas y salidas domina la suma de sus pesos salvo $O(1)$. Cada máximo escalar de la pareja original difiere del correspondiente al origen común, tras centrar, en $\le K_a a s_n$. Esto vale incluso si las parejas no estaban ordenadas. La suma de los centros afines es invariante por permutación. Al mover también el máximo triple al origen común resulta por (R3) la existencia de tres tiempos ordenados $u\le w\le z$ en la ventana terminal con

$$
 G(u),\ H(w),\ G(z)\ \le K_a a s_n.                    \tag{Tres}
$$

Se usó $B_0+O(1)=o(a s_n)$ en el límite a $a$ fijo. Las brechas son no negativas.

## 9. Costo de tres brechas ordenadas

En la franja de $n$ filas, con la pendiente temporal $\lambda$ de referencia, las escalas canónicas de [T, §1] son $\sigma_n=\sqrt\lambda\,n^{1/3}(1+1/\sqrt\lambda)^{2/3}$ y $\tau_n=2\lambda n^{2/3}(1+1/\sqrt\lambda)^{1/3}$. Cambiar $s_n,w_n$ por estas escalas sólo modifica constantes. En coordenadas normalizadas, tomar una malla de paso $a^2$ en la ventana de radio $K_a$ y ampliarla una celda. Por [R, (MF)] a $\varepsilon\asymp a$ y a $\varepsilon\asymp a^{2/9}$, y [R, (MF1)] sobre la malla, fuera de probabilidad $O(a^{10})$ se cumplen las siguientes condiciones.

* Una brecha de (Tres) es $\le K_a a$ al mover su tiempo al punto de malla más próximo. En distancias temporales $\le 2a^{4/9}$, la variación de cada brecha es $\le K_a a^{2/9}$.
* En la malla las tres primeras líneas centradas y normalizadas, después de sumar la parábola común, quedan en $[-K_a,K_a]$.

Para la primera condición se pueden cubrir los intervalos por dos o tres celdas consecutivas y aumentar la potencia de fallo de (MF) antes de sustituir el segundo valor de $\varepsilon$. Para la segunda, la diferencia entre la tangente y la forma en la ventana es $O((1+R)^2s_n)$. La versión de (MF) para tres líneas usa la logconcavidad de la ley de la segunda brecha, obtenida en [R, §2] retirando ese factor de Vandermonde en [M, Lema 5.5], y la tensión de las tres primeras líneas. En la comparación de secantes, fijar la palabra de las etiquetas entre los saltos de las tres líneas conserva su orden mutuo. Cambiar un tiempo de la mitad derecha a la izquierda sube o conserva cada línea frente al piso, que sólo trunca por abajo el reparto binomial. Son los mismos pasos de [R, §2] para la suma de las tres líneas y su resta con la suma de las dos primeras.

Se han reducido los ensayos a un conjunto **finito a $a$ fijo** de desigualdades cerradas en una malla determinista. Por la convergencia finito-dimensional de [T, §1], la probabilidad límite superior se acota por la de los ensayos para las tres primeras líneas de Airy estacionarias. Si la pendiente o la traslación inicial varían, se elige el origen físico común como cero y una ventana ampliada fija en las unidades $\tau_n$, antes de esta reducción.

### 9.1. Dos cotas de correlación

Precisamente, se usa que las posiciones de todas las líneas de Airy estacionarias en un conjunto finito de tiempos tienen densidades de correlación dadas por los determinantes del núcleo de Airy extendido

$$
 {\cal K}(u,x;v,y)=
 \begin{cases}
 \displaystyle\int_0^\infty e^{-(u-v)b}
       \operatorname{Ai}(x+b)\operatorname{Ai}(y+b)\,db,&u\ge v,\\[4pt]
 \displaystyle-\int_{-\infty}^0 e^{-(u-v)b}
       \operatorname{Ai}(x+b)\operatorname{Ai}(y+b)\,db,&u<v .
 \end{cases}
$$

Esta es la definición determinantal usada como entrada. Sólo se necesitan correlaciones hasta orden seis. Un cambio de escala temporal por un factor positivo fijo no afecta las potencias.

En $|x|,|y|\le K_a$, para $u\ge v$ las derivadas espaciales hasta dos en cada variable están acotadas por $K_a$. Para $u<v$, con $D_{uv}=\min(v-u,1)$ e $i,j\in\{0,1\}$,

$$
 |\partial_x^i\partial_y^j{\cal K}(u,x;v,y)|
 \le K_a D_{uv}^{-(1+i+j)/2}.                            \tag{K}
$$

En efecto, en la parte negativa a distancia $b>2K_a+1$ el producto de derivadas de Airy se acota por $C b^{(i+j)/2-1/2}$. Integrar contra $e^{-(v-u)b}$ da (K). El resto cuesta una potencia de $K_a$. Para justificar las cotas elementales, en el eje positivo la solución decreciente de $f''(x)=x f(x)$ decae al menos como $Ce^{-x}$ para $x\ge1$ por comparación, y se integra la ecuación para su derivada. En el negativo, poner $\operatorname{Ai}(-x)=x^{-1/4}W(2x^{3/2}/3)$. Se obtiene $W''(t)+(1+5/(36t^2))W(t)=0$. La derivada de $W^2+(W')^2$ se acota en valor absoluto por $5(W^2+(W')^2)/(36t^2)$. Esto da $|\operatorname{Ai}(-x)|\le C x^{-1/4}$ y $|\operatorname{Ai}'(-x)|\le C x^{1/4}$ para $x\ge1$.

A tiempo único, las diferencias divididas de órdenes cero, uno y dos en las filas y después en las columnas del determinante dan

$$
 \rho_3(x_1,x_2,x_3)\le K_a\prod_{i<j}|x_i-x_j|^2.       \tag{K3}
$$

Para tres tiempos $t_1<t_2<t_3$ con dos partículas $x_{i,1},x_{i,2}$ en cada uno, poner $D_i=\min(1,t_{i+1}-t_i)$. Restar una fila de la otra en cada pareja y después una columna de la otra, y usar diferencias divididas, da

$$
 \rho_{2,2,2}\le
 K_a (D_1D_2)^{-2}
 \prod_{i=1}^3|x_{i,1}-x_{i,2}|^2.                       \tag{K6}
$$

Para comprobar el exponente, en un producto de la expansión del determinante sólo las entradas de tiempo de fila anterior al tiempo de columna pueden ser singulares. Hay a lo sumo cuatro, pues sólo hay cuatro filas en los dos primeros tiempos. Hay a lo sumo dos derivadas de fila en esos tiempos y dos de columna en los dos últimos. Por (K), la suma de los exponentes singulares es a lo sumo $(4+2+2)/2=4$. El de cada salto $1\to2$ o $2\to3$ sumado sobre las entradas que lo usan es a lo sumo $(2+1+1)/2=2$. El exponente de $1\to3$ se reparte entre los presupuestos sobrantes, ya que $D_{13}\ge\max(D_1,D_2)$. Esta última distribución es necesaria para sumar en las dos separaciones. Las derivadas mixtas provienen de diferencias en filas y columnas tratadas como variables distintas antes de evaluar en las mismas posiciones.

### 9.2. Separaciones pequeñas y grandes

Si dos tiempos consecutivos de (Tres) distan a lo sumo $a^{4/9}$, en el punto de malla correspondiente a la brecha $G$ de ese par hay tres partículas con distancia de las dos primeras $\le K_a a$ y distancia de la segunda a la tercera $\le K_a a^{2/9}$. La probabilidad se mayora por la esperanza del número de tales ternas, olvidando que son las primeras. Por (K3) e integración en $[-K_a,K_a]$, el precio por punto es $\le K_a a^3(a^{2/9})^5$. Una de las tres diferencias aporta el cuadrado de la escala corta y las otras dos el de la larga. Hay $O(K_a a^{-2})$ puntos. El precio total es $\le K_a a^{19/9}$.

Si ambas separaciones exceden $a^{4/9}$, al redondear quedan tres puntos distintos de malla con separaciones $\ge a^{4/9}/2$. En cada uno hay una pareja a distancia $\le K_a a$. Ignorar los índices de las líneas e integrar (K6) cuesta $\le K_a a^9(D_1D_2)^{-2}$ por terna de tiempos. Para escalas diádicas $D_i\asymp d_i\le1$ hay a lo sumo $K_a a^{-6}d_1d_2$ ternas. El valor $d_i=1$ incluye las separaciones mayores que uno. Se obtiene por par de escalas

$$
 K_a a^3(d_1d_2)^{-1}\le K_a a^{3-8/9}=K_a a^{19/9}.
$$

La suma diádica conserva la cota con otra potencia fija del logaritmo. Así, incluyendo los fallos de módulo y las anclas de §8, el límite superior de la probabilidad local es $\le K_a a^{19/9}$.

En la franja de §7.1 tomar $a^2=C R M_*^{-2/3}$, donde $R=C_\eta\log M_*$ y la constante inicial cubre las equivalencias de escalas y los dos semianchos. El radio terminal normalizado es $O(R)$. Se obtiene

$$
 C_\eta(\log M_*)^{C_\eta} M_*^{-19/27}.
$$

Como $19/27>69/100$, elegir $M_*$ fijo suficientemente grande deja margen estricto. Por contradicción secuencial la cota $M_*^{-69/100}$ vale uniformemente para todas las franjas con $n,\lambda$ suficientemente grandes y presupuesto acotado. Esto proporciona exactamente el insumo de §7.1. Se concluye la versión de tres brazos con exponente $1.01$ para los recortes de [02] y [34, (TRm)]. Esta prueba auxiliar no pretende alcanzar todos los exponentes $b<3/2$ de [T].

**Dependencias y estado.** Para usar esta alternativa hay que admitir la convergencia conjunta a las tres primeras líneas de Airy en su normalización determinantal, además de las entradas de RSK y el módulo de [R]. No se contrastó el texto externo de DNV. La estimación (K6), la identidad (R3) y su aplicación al costo de tres brazos quedan propuestas para revisión adicional. La conclusión condicional sobre [02] de §§1–5 usa directamente los insumos geométricos allí enunciados y no depende de la aceptación de esta alternativa.

