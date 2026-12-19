# Revisión adversarial de [20] · Pisos y costos

**13 de diciembre de 2026.** Revisé [20, (1)–(8)](20_pisos_y_costos.md) en la versión cuyo SHA-256 comienza en 016fb3c3576a82f0. **Acepto la deducción con los insumos indicados abajo.** La nueva cuenta del retorno con brecha pequeña resiste la selección del radio. Hay un punto de alcance que conviene completar explícitamente para incluir $r\asymp\ell$ en (7)–(8). Los vértices de (G) pueden tener altura $\asymp\ell$, fuera de la hipótesis inicial de §1. En §5 doy la extensión de (6) que cubre esos vértices. También preciso qué significa fijar la marca privada y en qué sentido se paga el fallo de pisos.

Trabajo en una caja determinista de $M$ filas de Poisson independientes de tasa uno, tiempo $t=M\lambda$, $\lambda/\ell$ en un compacto de $(0,\infty)$, márgenes $\ge c_0M$ para $i$. Uso la canónica inferior de último cruce y los dos límites laterales. Salvo la extensión de (6), $M\ge\ell^{1+c}$ y el grado polinómico máximo es fijo. Escribo $p_i=\Pr(O_i)$, $D=\sqrt\lambda$, $s_h=\sqrt\ell\,h^{1/3}$, $w_h=s_h^2$, $q_M=M/\ell$ y $K$ para factores polilogarítmicos variables. Los errores de potencia arbitraria se toman antes de las uniones y de aplicar momentos. Las comparaciones de esperanzas son uniformes en los parámetros deterministas indicados.

## 1. La brecha en el mismo sitio de la copia

En la caja privada de $M-1$ filas la pendiente es $t/(M-1)$. [08, (2)] da $|s-t(i-1)/(M-1)|\le K w_M$ y espacio para las ventanas de ambas caras. El cambio de pendiente al centrar los incrementos por $1+1/D$ cuesta $O(v/(DM))$ en longitud $v$, absorbido por $K(1+\sqrt v)$ para $v\le Cw_M$. El cambio en el corredor cuesta $Kv/s_M$. Por [07, (MC3)] el desvío de la primera línea respecto de la cuerda y la variación de la diferencia entre las dos primeras son $\le K\sqrt H$ en la ventana y hasta el punto vecino de la malla. Sirve tanto para pasar del fallo de separación a $G_i(H)$ en $s$ como para pasar a la brecha pequeña en malla determinista. La unidad del salto y la de la escalera se absorben.

**Radios menores que $\ell$.** El enunciado principal de [04, §1] estaba restringido en altura. Para extender su (P) basta repetir la cuenta de [04, §2] con [07, §§1,3,6] y [08, §4]. En un centro $z$ de malla $H$ se exige la brecha $\le K\sqrt H$ y, por maximalidad y cancelación de las pendientes, el techo
$$
 A(v)+C(v)\le A(z)+C(z)+K\sqrt H,\qquad |v-z|\le U=c_2w_M .
$$
La primera condición cuesta $K(\sqrt H/s_M)^3$. Fijadas las puntas de ambas mitades se retira la regularidad interior. El techo decrece en las alturas físicas, por lo que se pueden retirar los pisos inferiores manteniendo el orden del par de la cara ensayada. Se cambia entonces el signo de la otra cara. En las tres líneas los diámetros cercano y lejano son $\le K\sqrt H$ y $\le Ks_M$. Los desplazamientos cruzados son comparables a $U$. El cociente de [08, §4] cuesta $KH/s_M^2$ en cada mitad, condicionalmente independientes. Los $Kw_M/H$ centros dejan $K(\sqrt H/s_M)^5$. Puesto que $(\sqrt H/s_M)^4\le M^{-4/3}$, esto da (1) y (4) aun olvidando $O_i$. No hace falta conocer la ley de la brecha en un máximo condicionado.

**Radios $\ge\ell$.** Sea $P_2$ el máximo peso de dos cadenas disjuntas en marcas a un sitio determinista de una cara. Con longitudes sin escalera la brecha estricta vale $g=2L-P_2+1$. Si $g\le K\sqrt H$, cada cadena de un par óptimo tiene déficit $\le K\sqrt H$. En la orientación de esa cara se cambian las últimas $n_0=\lceil\Lambda^{12}\rceil$ filas. Para $h_0$ de [20, §1] la cantidad de [08, (2)] se acota por
$$
 \sqrt\Lambda\,h_0^{-1/3}+
 \sqrt{K\sqrt H/(\sqrt\ell\,h_0)}=o(1)
$$
eligiendo $B$ después de la potencia de $K$. También $h_0=o(M)$ por $\sqrt H/D\lesssim M^{1/3}$. De ahí se obtiene la cota $C\ell h_0$ para la duración de las últimas $n_0$ filas de cada cadena, aunque las dos entradas sean distintas.

En ambas muestras, simultáneamente por redondeo entero y Chernoff, la desviación de una cuenta de longitud $v$ en una fila es $\le K(1+\sqrt v)$. En la cola vieja se reparte la duración entre a lo sumo $n_0$ filas. En la nueva se dedica una fila distinta a cada cadena durante toda su duración restante. La disjunción que usa Greene es en marcas, de modo que las filas saltadas y los intervalos superpuestos en tiempo no causan conflicto. Los prefijos intactos están en filas anteriores. El error en el peso doble es $\le K(1+\sqrt{\ell h_0})\le K'(D+\sqrt{D\sqrt H})\le K''\sqrt H$. Por separado se pasa un óptimo simple de la copia al original usando (2) a altura $n_0$ y déficit cero. En consecuencia
$$
 \widetilde P_2\ge P_2-K\sqrt H,\qquad
 \widetilde L\le L+KD,\qquad
 \widetilde g\le g+K'\sqrt H .
$$
Se conservó una brecha pequeña en el mismo punto. El último máximo de la copia puede estar en otra parte.

**Precio de la conjunción.** La prueba de [01, §§2,5] para una fila usa una banda de $2n_0+1$ filas. La lista de entrada se construye sustituyendo el libre de esa única banda de altura polilogarítmica por la tangente con las restricciones de duración. El argumento de momentos de [01, §2] admite ese factor fijo de altura. En la banda, el salto que atraviesa $i$ obliga a dos gradientes por lado de umbral constante, reiniciados en tiempos a distancia comparable a $n_0\lambda$ de la llegada. La prueba por Mecke cuesta $K/\ell^2$ por unidad de tiempo, con opciones polilogarítmicas de etiquetas y tiempo de búsqueda $K\ell$ por celda. Sólo se usa la parte de un salto de ese argumento.

Escribo $\mathcal E$ para los relojes exteriores, $B$ para este ensayo y $\widetilde E$ para alguna brecha pequeña en la malla de la copia. Después de separar las excepciones, las condiciones necesarias son $B$ en la banda vieja y $\widetilde E$ en las caras nuevas. La malla y el corredor son deterministas. Con $Z$ tamaño de la lista exterior, el costo es a lo sumo
$$
 \mathbb E\!\left[\mathbf1_{\{Z\le\ell^{\alpha/2}\}}
 \Pr(B\mid\mathcal E)\Pr(\widetilde E\mid\mathcal E)\right]
 +\Pr(Z>\ell^{\alpha/2})+O_A(\ell^{-A})
 \le K\ell^{-1+\alpha/2}\Pr(\widetilde E)+O_A(\ell^{-A}).
$$
Se usa independencia de las dos bandas dado el exterior y momentos de $Z$ de orden arbitrario. La probabilidad marginal de $\widetilde E$ es $\le K(w_M/H)(\sqrt H/s_M)^3$. Esto acredita (1) y (4). La regularidad de las dos muestras sirvió para obtener las implicaciones, sin exigir su validez condicional en el producto.

## 2. Retorno con brecha, (5)

La comparación se hace en la ley original de los perfiles y la fila $i$, antes de desintegrar en $s$ o condicionar a la elección de un radio. Se ensayan por separado una dirección y una celda determinista de largo $a/4$ para $s$. Se mueve $C$ en su orientación creciente para el futuro y $A$ para el pasado. Se conservan el otro perfil, el reloj de $i$, las líneas inferiores, el exterior, las puntas de las tres celdas y los saltos de la central sin su altura de base.

Por [08, §4], dados el total $n$ de saltos en las vecinas y dos listas auxiliares de tiempos uniformes, el reparto $j,n-j$ tiene peso proporcional a $\binom nj2^{-n}$ por el indicador de piso. Se leen prefijos de las listas. La regularidad de la fuente da $n\asymp a$, $|j-n/2|\le K\sqrt a$. Hay $\gtrsim\sqrt a/K'$ incrementos enteros positivos $d\le\sqrt a/K'$ de peso comparable, con $K'$ elegido suficientemente grande después de $K$. El aumento es exactamente $d$ en la central y entre $0$ y $d$ en el resto. Se conserva el piso.

El máximo privado sube en $d$, conserva $s$ y sólo puede perder cruces óptimos. El peso de cada visita de primera y última marcas $p,q$,
$$
 A(p-)+N_i[p,q]+C(q),
$$
sube a lo sumo en $d$. Permanecen las desigualdades débil para visitas pasadas y estricta para las que alcanzan el futuro de [04, §2]. Se conserva $O_i$. En el mismo $s$ la brecha ensayada se mantiene o aumenta en $d\le\sqrt W$. Por eso las imágenes pagan (4) con umbral ampliado. Exigir que fallara de nuevo toda la separación de una cuerda sería injustificado.

Para controlar la multiplicidad se debe usar una región lejana fija. En el futuro se toman todos los cortes privados a la derecha de las tres celdas y las visitas con última marca allí, permitiendo cualquier primera marca anterior o igual. Esos pesos son independientes de $j$, pues consultan $C$ sólo en la parte fija. En el pasado se usa la primera marca y el perfil $A$. En una fuente con retorno el máximo lejano queda entre el máximo central menos $u$ y el máximo central, que es afín de pendiente uno en $j$. Hay a lo sumo $\lfloor u\rfloor+1$ fuentes posibles por reparto imagen. El último cruce distingue la celda en la imagen. Sumando con los pesos del puente resulta el factor $K(u+1)/\sqrt a$ por (4), que da (5). Para $u\ge\sqrt a$ basta (4). No se necesita reconstruir los relojes de la cara movida.

## 3. Datos del radio elegido y del prefijo

Interpreto «marca privada» en [20, §2] como la **caída marcada de $C$ en $s$**. La medida es la ley ordinaria restringida por $\mathbf1_{O_i}$. La caída se cuenta una sola vez al desintegrar la densidad en tiempos ordenados, sin ponderar por la longitud de la meseta. Se fijan los expulsados y terminales de la inversión de [04, §3], los perfiles exteriores y los dos lados del corte, las marcas exteriores de $i$ y los dos $I(H)$. Fijar el total interior de $N_i$ o cuentas acumuladas que lo revelen invalidaría [03, (8)].

En efecto, dado $I(H)$, se conoce $J(H)=P(H)-Q(H)-I(H)$ y el estado se propaga con los incrementos exteriores. La continuación de la supervivencia es una condición de esos datos. Las dos mitades interiores tienen condicionalmente leyes independientes de puentes de $P,Q$ con pisos y un Poisson de tasa uno para $N$, con supervivencia y el estado $I(H)$ exigidos en cada una. La ley anterior a estas dos exigencias integra a $e^{-H}H^k/k!$ en $k$ marcas de $N$ dentro de una mitad. La orientación temporal invertida de una primera línea puede transformar el piso en una barrera superior para sus incrementos. El control de la desviación respecto de la cuerda es bilateral.

Para $W\ge H$ se recupera $\mathcal D_W$ de $\mathcal D_H$ por la misma propagación. Pisos, cuerdas, (F) y (T) son legibles en sus respectivos datos. Por lo tanto «elegir $H$» es medible en $\mathcal D_H$ sobre $O_i$, aunque se prueben varios radios. Conviene exigir (T) en la elección. Su fallo cuesta potencia arbitraria al volver al ambiente, pues maximizar $-v/D+K(1+\sqrt v)$ en $[0,H]$ da $I(H)\le K'\min(\sqrt H,D)$. Para $H\gg\ell$ importa la cota por $D$. Así se puede aplicar la cota inferior $\exp(-K_7)$ de [03, §3] y retirar o reponer las barreras por DKW con error de potencia arbitraria, fijando el exponente de separación después del de (T).

Para $l=i-1-m$ la inversión de [04, §3] sigue siendo no expansiva. Si (F) se cumple, en una realización regular la ventana entera tiene holgura en el ínfimo que determina $A_l$, y también queda excluida de la igualdad que decide si un último cruce es posible. Por inversión quedan fijos los relojes hasta $l$. Por la identidad del par de perfiles y herencia queda fijo el prefijo canónico con su último corte. Aquí se usa que en $O_i$ la canónica coincide a la izquierda con la canónica hasta $s$ y la primera marca suya en filas $>i$ está en $s$. Véanse [04, §§2–3] y [revisión de 03–04, §§3–5](revision_03_04.md). Este paso sólo pide $l>0$ y los márgenes en cuestión.

En la fibra se puede extender $Y_i$ por su media normalizada en las realizaciones regulares, o por cero cuando éstas tienen masa cero. Es constante allí y la extensión tiene módulo $\le1$. La comparación del puente utiliza toda la fibra. El cambio de test en la ley ordinaria cuesta sólo la excepción irregular con el costo truncado o controlado por momentos. Esto evita imponer la regularidad interior, la disjunción de cadenas o un retorno como datos adicionales de [03].

## 4. Cuenta del error de selección y centro

Sea $S_H$ el suceso $O_i$ y elección de $H$. Cuando $H$ tiene un sucesor $W$, la regularidad implica
$$
 S_H\subset O_i\cap (F_i(K\sqrt W)\cup G_i(W)).
$$
Aquí $F_i$ es la existencia de dos cadenas disjuntas en el tercio indicado en [04, §3], obtenida por duplicación si falla (F). El otro sumando se obtiene de la variación de la brecha en §1. La inclusión se usa en el ambiente original.

Verifiqué el alcance necesario de [04, (R2)–(R3)]. La franja disjunta y los márgenes en los cortes tienen espacio de orden $m$ incluso si $m\asymp M$, por $m\le c_0M/10$. Los déficits $K\sqrt W$ y las tolerancias $u+1\le K(1+\sqrt H)$ están por debajo de $s_m$ por un factor de potencia. Por [08, §§2–4] hay un corte de la malla donde al menos una cadena está separada de la canónica. Se aplica (4) de esa nota con la omisión en la cara conservada. En el retorno, si alguna marca común extrema queda a más de $m/100$ filas, se ensaya directamente la disjunción en una banda entre $m/300$ y $m/150$ de ese lado, olvidando $F_i$. Se admite una punta ficticia en el arco largo. Si ambas marcas están cerca, el test de sustitución se lee en la cara conservada del corte del tercio. Incluye la primera marca canónica en filas $>i$ para identificar $s$ y permite completar el tramo con la propia canónica. Su media está acotada por [04, (R1)]. El razonamiento usa una malla polilogarítmica y no requiere $m/M\to0$.

Así para $H/(K')\le a\le H$ con $K'$ polilogarítmico, omitiendo errores arbitrarios, (4)–(5) y (R2)–(R3) dan
$$
 \begin{aligned}
 \Pr(S_H)&\le C_\alpha K\ell^\alpha\frac{\sqrt W}{\ell s_m},\\
 \Pr(S_H,\mathcal R(a,u))
 &\le C_\alpha K\ell^\alpha\frac{u+1}{\ell s_m}
          \left(1+\sqrt{W/a}\right).
 \end{aligned}
$$
Se usaron $s_m\le s_M$ y $p_i\le K/\ell$. En el máximo se usan $p_i$ y (R1). Si no se elige ningún radio, (R2) y (4) al mínimo cuestan $\le C_\alpha K\ell^{\alpha+\rho}/(\ell s_m)$ por fila. La frase sobre la masa de fallo de pisos en [20, §2] se entiende como **contribución al error tras la selección**. Una cota de ese orden para la probabilidad bruta al radio máximo no se desprende de (1).

Por [04, (V)] las colas de umbral $R$ combinan $R$ en el pasado con $R-1$ en el futuro. La de umbral cero vale uno. La fila vacía se separa con costo exponencial. Verifiqué los términos de [03, (8)] y las diferencias de indicadores.

* $H^{-1/2}$ se paga con $\Pr(S_H)$. Para $j=J(H)>\sqrt H$ vale lo mismo para $(1+j)^{-1}$.
* Si $j\le u$, hay retorno a distancia $H/2$ con tolerancia $u+1$. Con $I(H)=0$ sirve el corte privado. Con $I(H)>0$ el intervalo óptimo contiene la última marca de $N$ hasta $H$. La ausencia de marcas en la segunda mitad cuesta $e^{-H/2}$ antes de imponer la omisión, por independencia de $s$ y esa fila. Al sumar por niveles diádicos de $1+j$ hasta $\sqrt H$, su inverso cancela el factor $u+1$. Esto cubre el error trivial cuando $j<R$.
* El prefijo largo en la cola considerada tiene en la última subida $I=0$ y $P-Q$ igual al umbral correspondiente. Hay un corte privado de pérdida $\le R+1$ a distancia $\gtrsim H/\Lambda^{C_2}$ por regularidad. El cambio de la cola al pasar al horizonte físico exige una visita de pérdida $\le R+1$ a distancia $\ge H$. Se reponen los pisos antes de cobrar ambos retornos en la ley real.

Por radio inferior queda $C_\alpha K\ell^\alpha(1+\sqrt{W/H})/(\ell s_m)$ y en el máximo $K\ell^\rho/(\ell s_m)$. Los umbrales se truncan en un polilogaritmo por [01, §5] y la cola exponencial de [03, §2]. Hay un número acotado de radios según el grado y $\rho$, con $\sqrt{W/H}\le\ell^{2\rho}$. Basta tomar $\alpha+2\rho<\epsilon$ con margen y $\rho$ pequeño para que la malla exista. Sumando a lo sumo $M$ filas resulta (3).

Para (2), la integral de la derivada de [03, (5)] hasta $T=\ell^{2A_0+4}$ es $O(1+\log T)$ y cada cola sin derivar vale $O(T^{-1/2})$. Se tiene $|\mu-\mu'|\le C\ell^{-1/2}\Delta$. La raíz de [03, (7)] es suave y $z-\mu G_\mu$ queda separado de cero. Esto da el módulo declarado. La aproximación a $\kappa$ es la de [03, (13)].

## 5. Radios locales, vértices y telescopado

**Precisión de alcance de (6).** Si se arrastra la hipótesis $M\ge\ell^{1+c}$ de §1, (6) no se podría invocar en todos los vértices de (G) cuando $h=2r\asymp\ell$. Tampoco basta el rango original de [10, (8)]. La reparación es enunciar (6) para cualquier caja determinista de altura polinómica $M\ge\ell$ con ambos márgenes de $i$ de al menos $2u$ y de proporción fija, $u\ge\ell$. Se prueba así.

Por [08, §5, «Una fila a extremos fijos»], $p_i\le K/\ell$ en ese rango. La inserción de [01, §5] está justificada para $M\ge\ell$ y da $c_i\le K_*$ en regularidad. Basta suprimir las marcas intermedias hasta una marca de la fila omitida a distancia $O(\Lambda)$ del cruce. Participan $O(\Lambda^{12})$ filas por duración y cada una aporta $O(\Lambda)$ marcas. El tope fijo de potencia 200 cubre la cuenta para cualquier grado prefijado.

En caso de omisión y fila no vacía, en un óptimo de la visita individual se toma la última marca común con la canónica en filas $<i$ y la primera común en filas $>i$, admitiendo las puntas ficticias. Reemplazar entre ellas da pérdida exactamente $c_i$, por sustitución y optimalidad. Si las dos anclas están dentro del radio son un candidato local. Si una está fuera o es ficticia, hay una banda interior determinista de tamaño comparable a $u$ de ese lado sin marcas comunes. [08, (2), §3 y (4)] a escala $u$ con costo $\mathbf1_{O_i}$ dan $Kp_i/s_u$ tras unir los cortes. El tope y los momentos para las excepciones dan (6). Esta prueba alcanza todos los vértices requeridos sin usar (3) a alturas pequeñas.

**Regla de [12, (G)].** Al aumentar el radio se amplía el conjunto de candidatos, con el mismo tope y la misma convención en su ausencia. Así $-K_*\le W_{i,h}\le0$. Las marcas ancla determinan por sí solas los intervalos permitidos y el costo de la sustitución. No se consultan cortes exteriores a las $3h$ filas centrales. La regla es invariante por traslación, independiente de $\lambda$ y medible incluso para lados de cortes distintos. En celdas acotadas basta separar los extremos según las marcas de una ventana finita para el supremo. Se aplica el argumento de (TRm) de [02, §2] en el alcance de [08, §5, «Extremos en celdas»] con $|W_{i,h}|$ como puntaje local. La coincidencia entre encuentros conserva el puntaje. En los vértices con márgenes $>2h$, (6) para $h$ y $h/2$ da $Kg_h$, $g_h=(\ell s_h)^{-1}$. Los recortes conservan esos márgenes. La pérdida polilogarítmica es absorbible en (G).

**Centro.** En [12, (1)–(3)] se fija la precisión 200 antes del horizonte y se incluye desde el inicio el grado de las bandas hasta $h_*\le\ell^{150}$. Para estimar $z_h$ cuando la banda excede la raíz física sirve una raíz auxiliar determinista de, por ejemplo, $30h$ filas con márgenes fijos. La suma de $g_h$ es geométrica y $\ell g_h h^{1/3}=\ell^{-1/2}$. Hay $O(\log\ell)$ términos en el módulo de pendiente y el resto total tras multiplicar por $\ell$ es $O(\ell^{-199}\log\ell)$. Se obtiene (7). El signo de $\varphi_r=-\sum z_h$ corresponde al exceso del costo a radio corto.

**Retardo y bordes de (8).** Por $m\ge r\ell^\gamma$ y $M\le2\ell^{120}$ existe $m/200<h'\le m/100$ en la lista para $\ell$ grande. La suma de $W_{i,h}$ hasta $h'$ vale $\widehat c_i^{\,h'}-\widehat c_i^{\,r}$. Esto da los signos de [20, §3]. La cola entra como $+\sum_{h>h'}z_h$, con cada $z_h\le0$. La corrección a $h'$ y la cola se acotan por $C_\alpha\ell^\alpha/(\ell s_m)$ por fila con (6) y [12, (1)].

Con el centro inferior de la banda de $9h$, $f=i-9h/2$ filas la preceden para $h$ par. Ambos márgenes son $\ge c_0M/2$ y $i-1-m\le f-\lfloor m/2\rfloor$. Para $h\le m\ell^{-\gamma'}$ el retardo $m'=\lfloor m/2\rfloor$ cumple $h\ell^{\gamma'/2}\le m'\le f/2$. [12, (2)] cuesta $C_\alpha\ell^\alpha g_h s_h/s_m$. Para $m\ell^{-\gamma'}<h\le h'$ basta la media de módulos con $s_m/s_h\le\ell^{\gamma'/3}$. Se eligen $0<\gamma'<\gamma/2$ y $\alpha$ con $\alpha+\gamma'/3<\epsilon$ con margen. Sumando las escalas, las filas y el término de (3) se obtiene (8).

## 6. Alcance del dictamen

Verifiqué las implicaciones de [20] usando los resultados de puentes de [03, §§1–4], la inversión y los retornos de [04, §§2–5], el ensayo de una banda de [01, §§2,5], las estimaciones geométricas de [07]–[08] en los apartados citados y la reinserción de [12, (1)–(3)]. Son insumos heredados. Esta revisión no establece de nuevo la entrada escalar, las estimaciones de gradientes ni la construcción de la ley de reinserción. (3) y (8) son cotas de productos con un test retrasado por fila en raíces deterministas. Para una suma centrada en valor absoluto, una raíz escogida con los relojes o una afirmación simultánea de campo se necesitarían los pasos adicionales del argumento correspondiente.
