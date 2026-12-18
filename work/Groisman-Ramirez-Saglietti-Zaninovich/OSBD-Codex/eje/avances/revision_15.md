# Revisión adversarial del centro físico y la suma de visitas

**13 de diciembre de 2026.** Revisé [15](15_centro_canonicidad.md), SHA256 a98a12953cdf55a4115d92a496decf9e2d26156e84cfc424fadc63edd993a6ac. La numeración sin prefijo corresponde a esa versión.

**Dictamen favorable bajo (2) y las entradas citadas.** Acepto (3), (4) y (5). Usé [14, §5, (7)](14_separacion_visitas.md) como hipótesis para los padres interiores de los recortes, con la precisión de tamaños hasta $4\ell$ de su §1, versión 25c93e89269f. También usé [12, §1](12_reinsercion.md), [13, §1](13_sumas_canonicas.md), [08, (2), §5](08_geometria_minima.md) y la transferencia de [02, §2](02_induccion_cajas.md) con [07, (B3)](07_tres_brazos.md). Verifiqué su alcance en esta aplicación. El signo alto se obtiene por concatenación. Para el bajo, [15] deja la suma entre cortes con los dos signos y la comparación hasta $R$. El ahorro al quitar esos cortes en una caja mayor queda fuera de esta revisión.

## 1. Lectura local y topes

Las filas son Poisson independientes de tasa uno. Se conservan los dos lados de cada instante. La pendiente es duración por fila, y todos los cambios relativos se miden dividiendo por el mismo $\ell$ de la ventana polinómica. Se usan compactos ampliados por factores fijos para las pendientes divididas por $\ell$. En particular se necesita (2) para los subrectángulos de la caja auxiliar, con un grado de ventana que cubra tiempos de orden $\ell^{121}$. Para el primer uso de (2), [06, (3)](06_puntaje_y_campo.md) da el costo total en cualquier ventana polinómica y [10, (1)](10_cortes_canonicos.md) permite intervalos. Hasta $R\lesssim\ell^{8/3}$ se cumple $q_h\ell^{-5/6}\lesssim\sqrt{q_h}$. El centro $v$ de [02, §1] tiene $|v'|\lesssim\ell^{-2}$ y es positivo para $\ell$ grande por [03, (13)](03_puente_todas_las_escalas.md).

En una frontera interior $f$ el último cruce es justo antes de la primera marca recogida de fila $>f$ si existe. Postergar el cruce hasta allí conserva todas las marcas. Esta identificación permite varios cruces en el mismo lado de una misma marca. No vale en el extremo físico de entrada, que es prescrito. En los puntajes todas las fronteras están dentro de las $3h$ filas de lectura. Si la búsqueda falla allí se asigna cero, incluso si la marca existe más lejos. Esa regla se conserva al recortar o al pasar a otra canónica coincidente en el soporte. Para calcular el costo se usan sólo los relojes de las filas propias entre los cortes leídos, respetando sus lados. La traslación temporal no cambia la regla. En toda ventana acotada se enumeran las posiciones de los extremos respecto de las marcas, incluidos ambos lados. Esto da medibilidad conjunta y la de los supremos con centro fijo usados en las celdas.

Una franja de $h$ filas sin marcas recogidas admitiría una realización de la cadena con duración cero en una subfranja interior de altura comparable, contra [08, (2)] con déficit nulo. Basta mover los cortes internos a la misma posición sin perder marcas. Como $h\ge b\ge\ell^\delta$, quedan cubiertas las tres búsquedas, incluida la del extremo derecho por las $h$ filas siguientes. La misma estimación excluye duración nula de la banda de $9h$ donde se aplique [12]. Si en esa duración [12] da cero y la regla de $3h$ diera otro valor, la discrepancia se paga por $L_h$ en la excepción arbitraria, como en [revisión de 13, §1](revision_13.md). En tiras con sólo las $3h$ filas disponibles se aplica directamente la regla local.

En el evento simultáneo, las alturas $u=h,h/2$ de un nodo interno tienen pendientes $\lambda_u$ con $|\lambda_u-\lambda|/\ell\le K h^{-1/3}$ por [08, (2)], donde $K$ permite polilogaritmos. Aplicando (2) a las tres cajas antes de seleccionar los tiempos,
$$
 \left|D^\pi(u)-u v_0(\lambda)\right|
 \le C_\rho\ell^\rho\big(e_u+q_u(Kh^{-1/3}+\ell^{-10})\big)
 \le C'_\rho K\ell^\rho e_h .
$$
Se cancela el centro lineal en el número de filas. Para $h\le R\le\ell^3$, $q_h h^{-1/3}\le\sqrt{q_h}$ y $q_h\ell^{-10}\le\ell^{-8}$. Luego $0\le X<L_h$ tomando $\rho<\delta/4$ y $\ell$ grande. En la hoja, $D^\pi(b)\le C_\rho\ell^\rho<L_b$ por $q_b=o(1)$. Ninguno de estos límites supone independencia de las cajas seleccionadas.

En la auxiliar, la misma cuenta a altura $R$ da orden $O(q_R+\ell^\rho K e_R)$ para $D^\pi(R)$ en regularidad. El tope $\ell^{10}$ queda inactivo allí. En el complemento se integran sólo cantidades truncadas, con error a lo sumo $(\ell^{10}+Cq_R)\Pr(\text{fallo})$ en unidades de costo. Tras dividir por $q_R$ se obtiene la primera línea de (3), usando $e_R/q_R=O(\ell^{-3/4})$ y una pérdida fija pequeña para la cota de tamaño. Además $v_R$ es continua en $\lambda>0$ para $\ell,R$ fijos. Condicionando al número de marcas de la auxiliar, de ley Poisson de media $M_0^2\lambda$, la palabra de etiquetas es uniforme y el costo truncado sólo depende de esa palabra. La mezcla de valores acotados es continua. Esto no implica por sí solo el módulo de (3).

## 2. Primera media en las celdas de [12, (G)]

**Hoja.** Si la canónica visita todas las filas de la hoja, su restricción tiene costo cero. Por [08, (6)] en la banda de $9b$ filas la probabilidad de alguna omisión en la hoja para algún par de tiempos en las celdas es $\le K q_b+O_A(\ell^{-A})$. Se admiten las celdas de ancho $w_b\le w_{9b}$ y los márgenes de $4b$. En el evento simultáneo del §1, la hoja está acotada por $C_\rho\ell^\rho$ para cualquier $\rho>0$ pequeño. Por tanto
$$
 \mathbb E\sup Z_b\le C_\rho\ell^\rho K q_b+O_A(L_b\ell^{-A}).
$$
Para cualquier pérdida solicitada se toma $\rho$ menor y $A$ suficientemente grande. Usar $L_b$ también en el primer término dejaría una pérdida fija $\ell^\delta$ incompatible con el cuantificador de (G).

**Nodos internos.** En [14] se fija $H_*=R$, $v_*=v_0$, $\omega=\ell^{-10}$ y $B_u=\ell^\rho e_u$ para $\ell\le u\le R$. El $B_u$ es comparable en alturas comparables. Cumple la cota inferior de (B) porque $u^{-1/3}\ge\ell^{-1}$ y también $q_u\omega\le1$. Además
$$
 e_u/s_u=1/s_u+u^{1/6}/\ell+u^{1/3}/\ell^{3/2}\le C\ell^{-1/2}.
$$
Se puede tomar $\chi=1/4$ para $\rho<1/8$. Hasta $4\ell$ el costo de cualquier intervalo es $\le C_\rho\ell^\rho$ por (2) con $e_u=O(1)$, para todo $\rho>0$. Así se cubre también una caja entre anclas de altura algo mayor que $\ell$ en una escala de anclas menor que $\ell$.

Para cada par de vértices deterministas de los recortes de la banda de $9h$ se toma en [14, (7)] el padre central de altura $H=h$, el corte fijo en filas por la mitad y el intervalo de todas las visitas. Puede suceder que la raíz tenga más de $R$ filas. El tope de [14] se refiere al padre y las subcajas donde se exige (H). El tamaño de la raíz libre sólo tiene que estar en la ventana polinómica. Los márgenes de proporción fija permiten [08, §5] incluso para $h$ pequeño. Con $\beta=\delta$ y $0<\zeta<\delta/4$, el primer término de [14, (7)] es $\le\ell^{-1+\delta/2}$. El segundo es $\le q_h/s_h$. Para el tercero, en las escalas $\ell\lesssim u\le h$ se tiene $e_u^2\lesssim q_u$ y
$$
 \sum_{u\ \mathrm{diádico}} B_u^2/s_u\lesssim \ell^{2\rho}q_h/s_h
$$
por crecimiento de $q_u/s_u$ como $u^{2/3}$. El valor de $B_\ell$ sirve en el redondeo del umbral. Como $0\le Z_h\le X$ con ambos convenios de inviabilidad, esto prueba la media de vértices con pérdida arbitraria tomando pequeños $\rho$ y la pérdida de [14]. No hace falta multiplicar el resultado por $L_h$.

**Transferencia.** Para concretar los márgenes de [02, §2, (TRm)] se admiten $\lceil\Lambda\rceil$ recortes de $\lfloor 3h/(8\lceil\Lambda\rceil)\rfloor$ filas cada uno, en cualquiera de los extremos. Quedan márgenes de orden $h$ alrededor de las $3h$ filas de lectura. Se mantienen $h,\ell,L_h$ incluso en recortes con pendiente modificada en $O_{\log}(h^{-1/3})$ relativo. Se transfiere el puntaje no negativo con cota polinómica $L_h$. Los encuentros en ambos bordes conservan el puntaje y al faltar uno se restringe la canónica conservando la lectura. Se amplía el test de tres brazos a su ventana determinista de salida y se quita la regularidad antes de independizarlo del supremo residual. Como en [revisión de 10, §6](revision_10.md), [07, (B3)] deja el factor contractivo tras la unión sobre las piezas de un extremo. Los tamaños de recorte aún crecen como potencia y el precio es polilogarítmico. Queda (G) para (6) con el $\delta$ fijado al principio.

## 3. Horizonte, telescopado y pendiente

Para $h>b$,
$$
 \frac{g_h}{q_h}=\frac{\ell^{\delta/2}}h+\frac1{s_h},
 \qquad
 \frac{g_h h^{1/3}}{q_h}=\ell^{\delta/2}h^{-2/3}+\ell^{-1/2}.
$$
En la hoja el segundo cociente es $b^{1/3}$. Para $h>b$, $(1+\sqrt{q_h})/h\le 2\ell^{-\delta}$ y $\sqrt{q_h}/s_h=h^{1/6}/\ell\le\ell^{-1/2}$. Esto verifica ambos lados de (7), $g_h\le L_h$ y
$$
 \sum_h g_h/q_h=O(1),\qquad
 \sum_h g_h h^{1/3}/q_h=O(\ell^{\delta/3}),\qquad
 \sum_h 1/q_h\le 2\ell/b .
$$
La segunda suma incluye $O(\log\ell)$ términos $\ell^{-1/2}$ y sólo una contribución $b^{1/3}$.

Se escoge una potencia de error $A_0>100$ que cumpla también el requisito de [13, §1] para la ventana y las cotas de $L_h,1/g_h$. Después se toma el horizonte de [12, §3] con grado suficiente para esa potencia, para la auxiliar $M_0$ y para todas las cajas de la aplicación. Se usa el mismo $z_h(\lambda)$ en (8), en la variación de pendiente y en la suma de [13]. La ley de referencia de $z_h$ usa los pares ordenados de tasa $1+\lambda^{-1/2}$ y la banda independiente ordinaria de tasa uno. El centro (1) sólo usa la ley física ordinaria. Los exponentes de excepción de los eventos simultáneos pueden elegirse después. Cambiar $\delta$ o el grado de ventana permite recalcular los $z_h$ sin cambiar (1).

En cada nodo de la auxiliar hay $f=M_0/2+O(R)$ filas antes de la banda de $9h$, y las de detrás son del mismo orden. Así $m=\lfloor M_0/10\rfloor\le f/2$ y $m\ge h\ell$ para $\ell$ grande. Por [12, (2)] con $Y=1$, el error por nodo es $\le C\ell g_h\ell^{-39}$ al permitir una potencia uno, pues $(h/m)^{1/3}\lesssim\ell^{-39}$. En el evento regular, la identidad de [10, (3)] expresa el déficit del padre como la suma de los de sus hijos **menos** el incremento. Cada nivel tiene $R/h$ nodos y todos usan los mismos cortes de la canónica madre. El valor absoluto de la discrepancia entre la suma truncada y la variable truncada de (1) queda siempre bajo $\ell^{10}+(2R/b)L_R$. Integrando y dividiendo por $q_R$ el precio total de la sustitución de medias es $O(\ell^{-38}\sum_h g_h/q_h)$ más un error de potencia arbitraria. Se obtiene (8).

Aplicando [12, (3)] con $\Delta=|\lambda-\lambda'|/\ell$, el costo de cambiar la pendiente en (8) es
$$
 C_\alpha\ell^\alpha\Delta\sum_h g_hh^{1/3}/q_h+
 C_{A_0}\ell^{-A_0}\sum_h 1/q_h+O(\ell^{-25}).
$$
Esto prueba (3) con $\alpha+\delta/3<\epsilon$. El error fijo de (8) es menor que el residuo pedido. La arbitrariedad de $\epsilon$ usa que la esperanza física no depende de la jerarquía.

## 4. Tiras y bordes

Para $U=nR$ y cada altura $h$, las $U/h$ piezas son consecutivas, con los mismos parámetros en toda la tira. Los márgenes $R$ de la tira contienen la lectura de $h$ filas por lado, incluso cuando $h=R$. [13, (1)] exige sólo esa lectura. Su entrada de media se probó por separado en la banda de $9h$. Las cotas de (7) dan
$$
 \begin{split}
 L_h&\le\ell^\delta(1+\sqrt{q_U}),\\
 \sqrt{(U/h)g_hL_h}&\le C\ell^\delta\sqrt{q_U},\\
 (U/h)^{2/3}g_h&\le C\ell^{\delta/3}q_U U^{-1/3}.
 \end{split}
$$
Tras sumar los $O(\log\ell)$ niveles con $\alpha+\delta<\epsilon$, queda cambiar el centro de la suma por (8), con costo $O(q_U\ell^{-25})=O(\ell^{-20})$ para $U\le\ell^6$. Esto prueba (4), incluyendo ambos signos y la simultaneidad en los orígenes. La dependencia entre niveles o entre bloques leídos en una misma canónica no da lugar a un producto de probabilidades.

En (5), si queda resto se une al último bloque completo y se divide el conjunto en mitades redondeadas dentro de $[R/3,R]$. Esto incluye $R<M<2R$. Para $M=R$ basta un bloque. Los bloques completos interiores a $I$ con ambos márgenes $R$ en la madre forman una única tira, posiblemente vacía. Fuera de ella pueden cobrar a lo sumo dos bloques parciales de $I$, dos bloques de borde y las dos mitades finales. Una pieza de altura $u\asymp R$ con $J=I\cap\text{pieza}$ paga, por (2) y (3),
$$
 \big|D_J^{\rm pieza}-|J|v_R(\lambda)\big|
 \le C_\rho\ell^\rho\left[e_u+q_u(KR^{-1/3}+\ell^{-10})+
                                      q_u e_R/q_R\right].
$$
Se usa aquí la pendiente de la pieza completa, incluso si $J$ consta de una sola fila. El precio es $O_\epsilon(\ell^\epsilon e_R)$. Con $e_U,e_R\le e_M$ esto acota bilateralmente la suma de costos **con** cortes, como requiere [16, §2](16_dos_etapas.md). Quitar las exigencias de cruce sólo puede bajar el costo y da (5). Para $M\le R$ se cambia el centro en ambos signos pues $e_M/q_M=\ell/M+\sqrt{\ell/M}+M^{-1/3}$ es decreciente.

## 5. Comprobación finita de la excepción y del signo

Enumeré las 87 381 palabras de longitud de cero a ocho en las etiquetas 1 a 4. Añadí una fila inicial 0 vacía y una marca final de fila 5. En cada prefijo de filas y de letras calculé por programación dinámica el máximo peso sobre los cortes posibles, reteniendo en empates el vector de cortes lexicográficamente mayor. Para las visitas obligadas descarté las transiciones que no recogían una marca en la fila. La franja padre fue la de las filas 1 a 4 entre los últimos cruces de la raíz, con división tras la fila 2.

Comprobé la lectura por la primera marca posterior en filas y la herencia de los cortes en ambas mitades. En 8 786 casos fueron viables las visitas del padre. En 2 302 de ellos no lo fueron las de alguno de los hijos. Por ejemplo, en $12324$ la canónica toma $1224$ y cruza después de la cuarta letra, dejando al hijo derecho sin marca 3. En los 6 484 casos con las tres cajas viables se obtuvo $X\ge0$ y la identidad con signo menos. Hubo 38 incrementos positivos. En $1213134$ la canónica toma $11134$ y cruza después de la quinta letra. Los déficits de hijos son 1 y 0, el del padre es 0 y $X=1$. Estos ejemplos explican por qué el telescopado debe hacerse en regularidad y por qué una cota de la suma de las hojas no identifica sola el centro. El ensayo finito no se usó en las cotas de probabilidad.

