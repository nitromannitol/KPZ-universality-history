# Revisión adversarial independiente de [377] · Intercambio cuantitativo

**15 de diciembre de 2026 UTC. Dictamen favorable para la versión corregida.** Revisé [377, §§1–6](377_intercambio_cuantitativo_hasta_el_ultimo_intervalo.md), SHA-256 `85384874a71601034bcb0d4a823b7c01e9a5ef716c577329976fe1296cf3d6e1`. Se obtiene (2) bajo las hipótesis de §1, incluido el último intervalo, y se deduce [376, (3)] en la aplicación exacta. El precio de la comparación escalar se paga dos veces por pareja y por resto, sin multiplicarlo por la cantidad de celdas. No hallé una brecha pendiente. La cota para un modelo discreto queda condicionada a los controles y distancias del enunciado.

## 1. Versiones, cuantificadores y dependencias

Cotejé [376, §§1–2](376_identificacion_con_parabolas_truncadas_y_puntos_repetidos.md) `89ecd94953beeeac`, [289, (1)–(2)](289_leyes_limites_y_equilibrio_en_las_unidades_del_reloj.md) `9b4c417df89128ae` y [87, §6](87_tasa_del_campo_en_un_dominio_creciente.md) `05b957ece069efd0`. Consulté en lectura [N297, líneas 1–216](../../avances/auditoria_kpz/prueba/72_unicidad.md) `6343eccc7c41dc28`, [Horizonte, §§8–9](../../avances/auditoria_kpz/lecturas/horizonte.md) `a19bd033d8727e01`, el [dictamen interior](../../avances/auditoria_kpz/DICTAMEN.md) `6b80a6c53bd93e11` y las [dependencias LU1–6](../../avances/auditoria_kpz/DEPENDENCIAS.md) `47f5b15660b734a1`. Los identificadores abreviados son prefijos SHA-256. En N297 la suma a distancia positiva de la punta precede al retiro de un intervalo final de duración fija. La propuesta de §9 de la lectura sobre el horizonte compara una celda a la vez. Verifiqué por separado el costo de la unión y la uniformidad hasta el último paso.

Quedaron incorporadas las tres precisiones que indiqué en la lectura inicial.

* Se adopta $0<c\le1$, reduciendo la constante si hace falta. En unidades de la referencia el descuento parabólico es $r^2$. A $r=u^4$ un coeficiente mayor que uno delante del mínimo exigiría un descuento adicional de orden $u^8$, que la envolvente no suministra.
* Las posiciones $y_i$ son deterministas, admiten repeticiones y pueden depender de $n$ dentro del rango. Esto importa al elegir las celdas que se suman y aplicar la ley de una columna a extremo fijo.
* Para el conflicto se requieren los dos índices activos. En su mayoración basta conservar la actividad del índice menor y la variación de la diferencia en la celda.

Trabajo con $1\le k\le n$, derivas fijadas y estrictamente ordenadas como en §1, sin margen uniforme entre ellas. Para $k>n$ basta la cota dos. La composición es la identidad de núcleos en los cortes de la malla, que permite tomar supremos en las posiciones. La hipótesis de existencia incluso en la excepción comprende las composiciones mixtas que se evalúan. No se requiere que los supremos se alcancen. La independencia conjunta de las losas se usa también para sus composiciones sobre intervalos consecutivos.

Para la referencia, el control en cuadrados de [289, (2)] puede verse directamente con las cotas espaciales de [87, §6] para la hoja corregida por la parábola en duración unidad. En cada cuadrado los $O(4^j)$ enlaces de longitud $2^{-j}$ tienen máximo con norma $p$ a lo sumo $C_p 2^{2j/p-j/2}$. Para $p>4$ se suma y se agrega el valor en una esquina. La escala y la traslación temporal dan la afirmación en las unidades de cada duración. Esto evita una dependencia en la identificación del campo de OSBD.

Con $b=v^{2/3}\in[\lambda,1]$ la suma de Markov sobre cajas de lado $b$ da a lo sumo
$$
 C_p u^{-p}\sum_{r,s\in\mathbb Z}(1+b|r|+b|s|)^{-p/4}
 \le C'_p u^{-p}b^{-2}\le C'_p n^{4/3-p\epsilon/1000}.
$$
Se toma $p>8$ tan grande como haga falta según el error y las uniones posteriores. Esto controla ambas caras de (1) donde se piden. La misma cuenta sirve para $A$ en [376] por su hipótesis de momentos y estacionariedad temporal.

## 2. Probabilidades, medición y exteriores

En [Busani, Seppäläinen y Sorensen, v8, (D.1) y definición D.1](https://arxiv.org/pdf/2203.13242v8#page=63), la operación a dos curvas reancla $f(x)+\sup_{\xi\le x}(g(\xi)-f(\xi))$. La recursión con el perfil restante en el segundo argumento da la lista decreciente de [376, (2)] porque las constantes internas desaparecen al reanclar. Los parámetros son $a_i/2$. El [teorema 2.1](https://arxiv.org/pdf/2203.13242v8#page=7) se aplica al horizonte independiente del mismo paisaje para todas las componentes. En $s=0$ basta su ley inicial. La proyección a cualesquiera $i<j$ autoriza (3) tras reanclar, con $C_1,C_2$ independientes. Esta representación en ley sirve para estimar sucesos de la pareja después de olvidar la información adicional del prefijo.

Los incrementos de cada $h_i$ son brownianos con varianza dos y deriva de módulo menor que uno. En coronas de radio $2^j$ el primer fallo de (4) cuesta $C\exp(-c'u^2 2^{j/2})$ además del intervalo central. Para el segundo bastan $O(1+L/b)$ intervalos de longitud $2b$, con fallos $C\exp(-c'u^2)$ para $u$ grande. En la seminorma local se suman máximos vecinos de norma $p$ ponderada a lo sumo $C_p 2^{j(1/p-1/6)}$, con $p>6$ arbitrariamente grande. Se cubren las distancias menores que uno con intervalos solapados y en las mayores se usa $O(L+uL^{3/4})=o(n^{1/4})$. Son controles rápidos incluso tras sumar en los índices, las dos escalas y los cortes, sin condicionar en $B$.

En los núcleos por celdas, la partición determinista es numerable y en un compacto induce sólo una cantidad finita de piezas. Para evaluar supremos se refinan en cada coordenada todas las particiones involucradas, incluidas las de dos losas vecinas. Se añaden los extremos admitidos y los puntos aislados a las listas densas por pieza. Así también se miden los supremos mixtos sobre dominios no acotados, agotando por compactos. Una pieza con pago $-\infty$ no da testigos a un umbral real. El umbral estricto de $E_i$ se comprueba después de intersectar con el engrosamiento cerrado determinista de una celda. Esto cubre el caso de una intersección reducida a un punto. La actividad se decide por existencia de un testigo, sin reemplazarla por una distancia ínfima que podría no alcanzarse.

El espacio $C(J)$ más el subespacio de las funciones por celdas es separable para el supremo puntual. En él la norma y las bolas se miden por esas listas numerables, conservando las evaluaciones aisladas. Los pegados y elevaciones se eligen mediblemente mediante pruebas finitas de actividad y de constancia de curvas continuas por celda. La comparación para toda entrada fija se puede integrar en la entrada exterior independiente. Si $\varphi$ depende de $B$, la continuidad en el vector permite evaluación conjunta y las derivadas se miden por cocientes de diferencias.

Con copias independientes de $A,R,B$, el paso con $P=A_{s,t}$ usa $R$ hasta $s$ y $A$ desde $s$. El paso con $P=R_{s,t}$ desplaza el corte a $t$. Esto da el telescopio por composición, incluso con el test extendido por cero. En §3 se fija $B,R_{0,s},A_{t,1}$ y ambas losas de paso conservan su ley. En §4 hay que volver a fijar sólo $B,R_{0,s}$ porque se compara el resto. El indicador de conflicto, que lee el resto, se elimina por la elevación antes de comparar las medias. En ninguno de los dos argumentos se cambia la ley del núcleo bajo comparación restringiéndolo a su acierto geométrico.

## 3. Localización, pegado y cancelación

Para una separación $l$ el módulo del descuento es
$$
 c\min(l^2 b^{-3/2},u^4 l b^{-1/2})\ge c\min(l^2,u^4 l).
$$
Si $|x|>4L$ o $|z|>L$, con $T=\max(|x|,|z|)$, alguna de las distancias $|x-z|,|z-y_i|$ es al menos $T/4$ para $u$ grande. El descuento de orden $u^4T$ domina el crecimiento $O(T+uT^{3/4})$, los errores $O(u T^{1/4})$ y el costo diagonal en $y_i$. Para $z\in J$ fijado y $|x|>4L$ se compara con $x=z$, y para el resto solo se compara con el origen $y_i$. Esto justifica los recortes globales, incluido el caso final $z=y_i$.

Sobre $I$ el error de la losa corta dividido por $\sqrt\lambda$ es $O(u^{7/2})$. Para una entrada de módulo a paso $\lambda$ a lo sumo $2u\sqrt\lambda$, la variación dividida por la misma unidad es a lo sumo $2u(1+r)$. Desde $r=u^4$ domina $cu^4r$ aun comparando con la cota inferior diagonal. Antes de ese punto el máximo de $2u(1+r)-cr^2$ es $O_c(u^2)$. Por tanto bastan $|x-z|\le q$ y se obtiene (5), ya que $u^{7/2}+O_c(u^2)=o(u^5)$. El valor fuera de $E_i$ queda a lo sumo en $m_i-3\alpha/4$ tras reanclar, mientras que el supremo es al menos $m_i-\alpha/4$. La diagonal lo hace real y los testigos aproximados bastan para (6).

Para $z\in E_i$ se tiene $[z-q,z+q]\subset I$ y cada celda que lo toca tiene a $i$ activo. Sin conflicto el pegado conserva los incrementos requeridos, también a través de las fronteras por continuidad. Como $q>\lambda$ un intervalo de longitud $\lambda$ toca en longitud positiva a lo sumo dos piezas, aun con la pieza corta al extremo derecho. Se obtiene
$$
 \|F\|_\infty\le C n^{1/3}u^{11},\qquad
 [F]_{1/3,I}\le 2n^{1/4}+C n^{5/9}u^{11}.
$$
En particular se satisface el límite $n^2$ y la proyección a $[-n^3,n^3]$ conserva los valores necesarios. La constante local $H_i(z)-F(z)$ en el intervalo de optimización da (7). El supremo con los otros términos exteriores fijos es 1-Lipschitz y finito por el testigo en $E_i$ y la cota superior exterior. La composición del vector con el test cuesta a lo sumo $k\delta_1$.

Para los conflictos y el último paso se usan los incrementos recortados de §3, de módulo $\le\alpha\le1$ y 1-Lipschitz en cada salida individual. En el acierto de la losa son los incrementos verdaderos. En su fallo se paga sólo la diferencia de tests acotados. Expandir con los incrementos recortados deja el mismo término constante y, condicionalmente al exterior, a lo sumo $k\delta_1$ por los lineales. El resto por modelo es a lo sumo $k^2\alpha^2/2$ por la cota de cada entrada de la hessiana. El indicador exterior de conflicto multiplica ese pago antes de integrar. No hacen falta momentos de $H_i(0)$ o de las salidas en el fallo ni independencia entre las $k$ acciones.

## 4. Costo de todas las celdas por un par

La unión $\mathcal B$ se decide en el prefijo. La distancia a esa unión es 1-Lipschitz y, con la convención para el vacío, se tiene
$$
 0\le\psi\le2\alpha,\qquad
 [\psi]_{1/3,I}\le (2\alpha/q)(8L)^{2/3}
                    =O(n^{1/3}u^{1+20/3}).
$$
Bajo (4), $h_i,h_i+\psi$ son admisibles en la comparación escalar aun si todas las celdas se eligen. Por monotonía y contracción de la proyección, $0\le D_{P'}\le 2\alpha$ incluso si las dos acciones dan $-\infty$. En el acierto el supremo original sobre $I$ es $m_i$ y el testigo activo de $i$ recibe $2\alpha$. Así en un conflicto de la pareja $D_A\ge\alpha$.

Para $K=C L^2$ los valores de ambas acciones quedan dentro de $[-K,K]$ en el acierto por el control de $h_i$, (1) y la diagonal. Se aplica dos veces el test escalar $[x]_{[-K,K]}/K$ a prefijo fijado con (4). El costo para las medias sin dividir por $K$ es $2K\delta_2$ más un error rápido porque el primer recorte ya limita por $n^3$. Se integra sobre los prefijos con (4), se usa $D_R\le2\alpha\mathbf1_{\{D_R>0\}}$ y se divide por $\alpha$. Esta división conserva la rapidez de los fallos pues $\alpha^{-1}\le n^{1/3}$. Se obtiene el factor dos delante de la probabilidad en la referencia y $C u^{20}\delta_2/\alpha$ por pareja. La comparación usa las dos leyes marginales para expectativas. El suceso de aumento en la referencia se estima después en una sola realización de la columna.

## 5. Orientación, ventanas y no colisión

Cuando $u^{44}\lambda/a<1$, se tiene $q/a<u^{-40}$ y $\alpha/\sqrt a<u^{-17}$. Si $D_R>0$, existe un punto cuyo valor elevado mejora el supremo original. El valor previo a la elevación queda a menos de $2\alpha$ de ese supremo. En el acierto se tiene $|x-y_i|\le au^4$ por la misma comparación de §3 con $b=a$, usando ahora $2\alpha/\sqrt a$ como tolerancia. La celda que causó la elevación está a distancia $\le2q$ del testigo. Por ello se suman sólo $O(1+au^4/q)=O(a/\lambda)$ celdas deterministas. Todas quedan en el interior de $I$ con sus ventanas de prueba, ya que $u+u^4+3q+a=o(L)$. Con $z$ el extremo derecho de una celda, el testigo queda en $[z-3q,z+2q]$.

Fijada una de esas celdas, se retienen las condiciones necesarias sobre la pareja reanclada y la columna de $i$. Se pueden descartar los controles de los demás índices antes de proyectar. Para $G(x)=R(x,t;y_i,1)$, la [simetría de inversión, traslación y escala de DOV, definición 10.1 y lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=54) lleva los extremos espaciales a $(-y_i,-x)$ y luego a $(0,y_i-x)$. Por la [definición 8.1](https://arxiv.org/pdf/1812.00309v7#page=40) se obtiene $\sqrt a\,\mathfrak A((y_i-x)/a)$. La corrección al pasar de $b_0-v,b_0$ a $1-v,1$ es
$$
 -(b_0-v)^2+b_0^2+(1-v)^2-1=2(b_0-1)v .
$$
Aquí $|b_0|\le u^4+3q/a$. El [corolario 1.3 de Dauvergne, v4](https://arxiv.org/pdf/2302.00097v4#page=4) se aplica a la curva parabólica anclada en cero en $[0,2]$. La imagen al restar el valor en uno e invertir tiene como mayorante una constante veces la ley bilateral de varianza dos con la deriva calculada. Se usa una única dominación para las dos ramas juntas.

En la ventana de largo $5q$ el aporte de la deriva de la columna dividido por $\alpha$ es $O(u^4q/(\sqrt a\,\alpha))=O(u^3\sqrt{\lambda/a})=O(u^{-19})$. Las otras derivas aportan $O(q/\alpha)=o(1)$. Como $\alpha/\sqrt q=u^3$, la reflexión da fallos rápidos para las tres oscilaciones. El punto próximo al máximo da $2\alpha+\alpha+\alpha=4\alpha$ para la primera desigualdad de (9). La variación de la diferencia implica que el supremo corrido de $C_2-C_1$ hasta $z$ se alcanzó en la celda. La diferencia de derivas es positiva, así que el pasado remoto tiende a $-\infty$ casi seguramente. No se estima su tiempo de récord. Las dos oscilaciones dan $2\alpha$ para la segunda desigualdad de (9), sin costo por el inverso de la diferencia de derivas.

Al restringir a longitud $a u^{-12}$ y dividir por $\sqrt a\,u^{-6}$ las derivas quedan acotadas por $O(\sqrt a\,u^{-6})$ en $C_1,C_2$ y $O(u^{-2})$ en la columna. Con $h=5\sqrt{\lambda/a}\,u^{11}<5u^{-11}$, las barreras $4h/5$ y $2h/5$ implican los órdenes estrictos de dos curvas a derecha y tres a izquierda, con el signo $-G$ en la superior. Se usa independencia de ramas en el mayorante, a $z$ determinista, sin condicionar en la actividad.

Para $r=2,3$ curvas, la alternancia de destinos cancela por intercambio de etiquetas desde la primera colisión, eligiendo el primer par en un orden fijo si fuese necesario. Tras trasladar los inicios a $s_j=(j-1)h$ se extraen las gaussianas en ambos extremos y queda el Vandermonde en $e^{hb_i/2}$. Cada diferencia cuesta a lo sumo $C h\exp(C\sum |b_i|)$ para $h\le1$. Para derivas $\nu_j$ acotadas el cociente adicional es
$$
 \exp\left\{\sum_j\left(\nu_j(b_j-s_j)/2-\nu_j^2/4\right)\right\}
$$
por conservación de los puentes. La integración contra las gaussianas deja $O(h^{r(r-1)/2})$. El producto cuesta $C h^4=C' u^{44}(\lambda/a)^2$. La unión sobre las celdas y las parejas da (8) con la potencia anunciada.

## 6. Suma hasta la punta y aplicación a [376]

Para $w=m/n>0$ se tiene $\lambda/a=m^{-2/3}$. Los índices $1\le m\le u^{66}$ están cubiertos por la cota trivial de probabilidad uno, pues allí $u^{44}m^{-2/3}\ge1$. Para $m=0$ se usa únicamente Taylor con $m_i=h_i(y_i)$, sin una comparación escalar de duración cero. Se incluyen exactamente $n$ pasos. Con $\sum_{m=1}^{n-1}m^{-2/3}\le 3n^{1/3}$ el pago total, salvo errores rápidos, es a lo sumo
$$
 C\left(kn\delta_1+
 k^4\left[n^{-2/3}u^{10}+n^{-1/3}u^{54}
                     +n^{2/3}u^{25}\delta_2\right]\right).
$$
Los factores $u^{54}$ y $u^{25}$ son menores que $n^\epsilon$. Los umbrales para $u$ grande se absorben en la constante dependiente de $\epsilon,c$ y de los controles de fallo. No hay dependencia adicional en las separaciones, en el tamaño de las particiones ni en $m$.

En [376] se fija primero la duración física $d_0>0$ y el origen temporal $s_0$. En sus nuevas unidades las posiciones y alturas de las espigas llevan factores $d_0^{2/3}$ y $d_0^{1/3}$ al volver a las originales. La estacionariedad temporal y [376, (1)] dan la identificación individual para cualquier paso y resto. Para una entrada continua sobre $I$ se toman listas finitas crecientes densas en $I$. Los máximos en ellas convergen uniformemente en $J$ por continuidad uniforme en $I\times J$. Se identifica cada ley límite sin pedir igualdad conjunta para dos entradas. Así $\delta_1=\delta_2=0$ a cada $n$. Las cotas parabólicas y el crecimiento lineal dan finitud también en las composiciones mixtas a cada duración positiva fija.

Con listas fijas, $|y_i|\le u$ eventualmente. Se hacen admisibles seno y coseno de cualquier forma lineal de coeficientes $\xi$ dividiéndolos por $1+\|\xi\|_\infty+\|\xi\|_\infty^2$. Al pasar $n\to\infty$ en (2), los factores indicadores borelianos de $B$ identifican por funciones características la ley conjunta de $B$ y el vector de salidas sin reanclar. La imagen por $B\mapsto U^B$ da [376, (3)], con $a_i=i/(k+1)$. El argumento no invoca la caracterización que se pretende aplicar después ni una tasa de convergencia de OSBD. La comparación individual uniforme y el traslado cuantitativo a la ley de la lámina permanecen fuera de esta implicación.
