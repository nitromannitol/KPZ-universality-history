# Revisión adversarial de [147] · Coeficiente de interacción entre vecinas

**Dictamen favorable a (1)–(2), incluida la afirmación para los dos signos.** Revisé [147](147_coeficiente_de_interaccion_entre_vecinas.md), versión f93c535cc799e160, con las versiones 5c480726e44fae04 de [144](144_cambio_de_raiz_de_la_interaccion_vecina.md), cfb9fbbcd9c973da de [145](145_reduccion_a_dos_pares_ordenados.md) y 491aa7b703544828 de [146](146_funcion_armonica_de_cuatro_letras.md). No encontré una brecha matemática. Verifiqué la validez de la comparación con una misma raíz para todo el intervalo de niveles de (6). La afirmación es uniforme en parejas deterministas con márgenes de proporción fija y alturas del rango de §1. Los límites de las partes son de funcionales aleatorios antes de promediar. No se establece el signo de $J_*$ ni la ausencia de cancelación con [143].

## 1. Orientación y soporte

Escribo $c_-=0$, $c_+=1$, $l_\pm=b+c_\pm$. Los tiempos de cada semieje se miden **hacia fuera** desde la caída privada. En una sucesión no vacía de marcas de las filas interiores de un solo semieje, sean $w\le u$ las distancias de la primera y la última en ese orden de lectura. No hay coincidencia de tiempos de letras distintas casi seguramente, también bajo las transformadas por su densidad en todo intervalo finito. Se admiten las marcas de borde por el lado que las incluye.

En el pasado los extremos cronológicos son $-u,-w$. Por [145, (4)] la contribución de las caras es $-P^-(u)+Q^-(w)$. El orden de etiquetas desde cero es $j,i$ porque se invirtió el tiempo. En el futuro los extremos cronológicos son $w,u$ y las caras aportan $Q^+(w)-1-P^+(u)$ en el orden $i,j$. Estos cálculos dan (3), incluida una sola marca. La caída privada se paga en el futuro una sola vez.

El producto de máximos $T_2=(Q\otimes N_1)\otimes N_2$ lee una subsucesión en el orden débil de las tres letras $Q,N_1,N_2$. Para unas letras interiores fijadas es óptimo tomar todas las $Q$ hasta la primera de ellas y finalizar el prefijo en la última, por monotonía de $P$. De ahí la identidad, con $g_\pm(r)$ la mayor ganancia unilateral no vacía y máximo vacío $-\infty$,
$$
 \max_{0\le t\le r}(T_2^\pm(t)-P^\pm(t)-c_\pm)
 =\max\left\{g_\pm(r),\max_{0\le t\le r}(Q^\pm(t)-P^\pm(t)-c_\pm)\right\}.
$$
La segunda opción permite una palabra sin letras interiores y es $\le0$ en el orden exterior. La primera es $\le G$. El piso de $-b$ aplicado a las tres clases deja $G$ inalterado, pues el máximo libre incluye cero. Así, sobre $\mathcal O^-\cap\mathcal O^+$, $G\le b$ implica $E_b^-\cap E_{b+1}^+$. Esto basta para insertar ambas restricciones en la esperanza de (7).

Intenté invertir esta implicación y quitar la unidad de caída. Los siguientes ejemplos de palabras desde cero muestran por qué son importantes las condiciones del texto. En todos $b=1$, no hay letras $P,Q$ y las letras $1,2$ designan $N_1,N_2$ de cada semieje.

* Con pasado $21$ y futuro vacío, el orden físico de las marcas es $j,i$. Quedan $x=y=1$, $z=-\infty$, $\Psi_b=-2$ y $T_2^-=1$ al final. Usar el orden contrario para las etiquetas del pasado daría $T_2^-=2$ y perdería esta contribución.
* Con pasado vacío y futuro $2211$, quedan también $x=y=1$, $z=-\infty$ y $\Psi_b=-2$. Aquí $T_2^+=2$. Exigir $E_b^+$ en lugar de $E_{b+1}^+$ borraría un término no nulo.
* Con pasado $2$ y futuro $22$ se cumplen las dos supervivencias. La palabra completa puede recoger $i$ y las dos $j$, dando $G=2>b$. Por eso sigue haciendo falta el indicador de [145, (2)].

## 2. Estabilización sin fijar indebidamente el orden exterior

Con el nivel de comparación mantenido en cero, la ganancia de una palabra unilateral terminada a distancia $u$ está acotada por
$$
 T_2^\pm(u)-P^\pm(u)-c_\pm=b-a^\pm(u).
$$
Para una palabra que usa las dos mitades, su ganancia es exactamente la suma de las dos unilaterales menos $Q^-(w_-)+Q^+(w_+)$, donde $w_\pm$ son las distancias de las marcas más próximas al origen en sus respectivos lados. Esto se verifica incluso si todas las marcas usadas pertenecen a una sola fila. Bajo las dos supervivencias cada unilateral aporta a lo sumo $b$. En (4), una parte que incluye alguna marca interior a distancia mayor que $W$ aporta menos de $-2b-2$. Por tanto toda nueva opción queda por debajo del piso $-b$ en su propia clase. Las opciones antiguas conservan su valor porque sólo leen las caras hasta sus propios extremos.

Si el orden exterior ya falló en $[0,W]$, los dos productos valen cero. Si valía allí, en el resto $P^\pm-Q^\pm\ge a^\pm-l_\pm>0$ por $T_2^\pm\ge Q^\pm$. Queda probada la igualdad de los productos en (4) sin condicionar la ley transformada al orden exterior.

Bajo $\mathbb R_{\mu,l}$ hay supervivencia en todo horizonte por (2) de [146] y una intersección numerable. Con $t=W$, $d=3b+2$ se cumplen las condiciones de [146, (3)] en las dos coordenadas iniciales, incluso $b+1\le\sqrt W$. Esa estimación controla la posibilidad de retorno en **todo** $[W,\infty)$, también para $\mu>1$. La unión de los dos fallos cuesta $\le C b/\sqrt W$. El módulo de la diferencia es $\le8b$, lo que da (5) con constante absoluta. No se pierde aquí un factor logarítmico. El supremo es medible por la finitud local de las palabras e inspección de los radios en sus saltos. Para $\mu=1$ y $b$ fijo la probabilidad de retornos arbitrariamente tardíos es cero por continuidad decreciente. Se obtiene estabilización casi segura y convergencia en primera media. El mismo argumento permite extender ambos semiejes hasta radios diferentes, una vez superado en ambos el radio de estabilización.

## 3. Cambio de medidas y tamaño de los errores

Sea $\nu_l$ la ley de un semieje de [145] restringida a $E_l(U)$ y $\tilde\nu_l=(1-q)^2H_q[l]\,\mathbb R_{\mu,l}|_{\mathcal O(U)}$. [146, (5)] da error $\le C\lambda^{-8}$ al ensayar su diferencia contra funciones de módulo $\le1$. Es importante restringir $\tilde\nu_l$ al orden. Por ejemplo, una primera letra $Q$ puede conservar la supervivencia para $l\ge1$ aunque viole ese orden. En (6) se tiene $b+1\le\sqrt W\le D$ para $\lambda$ grande. Las masas de $\nu_l,\tilde\nu_l$ son a lo sumo $1,1+C\lambda^{-8}$, respectivamente. El producto de las dos medidas se compara escribiendo
$$
 (\nu_b-\tilde\nu_b)\otimes\nu_{b+1}
   +\tilde\nu_b\otimes(\nu_{b+1}-\tilde\nu_{b+1}).
$$
Las secciones de $\Psi_b(U)$ tienen módulo $\le4b$, también si una clase es vacía. Se obtiene el error $O(b\lambda^{-8})$ de (7). A la izquierda de (7) las restricciones a la supervivencia no alteran el funcional por el soporte del §1 de este informe. A la derecha quedan exactamente los dos indicadores de orden de $F_b$. La presencia de ambos semiejes en un mismo funcional no introduce una independencia adicional.

Verifiqué las escalas que garantizan uniformidad en $l$. En [146, (3)] el costo de la franja de ancho $d+1$ al trasladar las tres coordenadas se divide por $H_q[l]\gtrsim(l+1)^3$, que cancela el factor $(l+1)^3$ de [146, (4)]. En [146, (5)] el error de densidad $KD$ se integra sobre probabilidad $\le C(1+l)U^{-1/2}$, lo que es $\le K\lambda^{-9}$ para $l\le D$. En [146, (7)] la perturbación del logaritmo de la densidad libre y la de $H_q/H_1$ cuestan ambas $\le K\lambda^{-1/4}$ en los prefijos de radio $W$. Aquí $\sqrt W(\mu-1)=\lambda^{-1/4}$ y $l\le\sqrt W$. La variación total se aplica al prefijo con todos los indicadores pertinentes después de usar (5) de [147] para bajar de $U$ a $W$.

La normalización es
$$
 \lambda^2(1-q)^4=(1+\lambda^{-1/2})^{-4},
 \qquad
 q^l\le H_q[l]/H_1[l]\le1,
 \qquad H_1[l]=\binom{l+3}3.
$$
El prefactor normalizado es $\le Cb^6$ y su sustitución por el producto crítico cuesta en relativo $O(b/\sqrt\lambda)$. Las dos estabilizaciones, el cambio de tasas, el cambio de constantes y el error de (7) dan, en ese orden,
$$
 C b^8 W^{-1/2},\qquad K b^7\lambda^{-1/4},\qquad
 C b^8\lambda^{-1/2},\qquad C b\lambda^{-6}.
$$
Al poner $b\le3\lambda^{1/40}$ los exponentes son $-1/20,-3/40,-3/10,-239/40$. El polilogaritmo se absorbe en el segundo porque su exponente es estrictamente menor que $-1/20$. Queda (8) con el exponente indicado, sin pérdida.

## 4. Nivel variable en la raíz alta

El paso a (9) usa la comparación **antes** de identificar la forma en [145, (5)]. El objeto físico es el mismo $Z_{\lfloor N/2\rfloor}$ en la raíz de altura $N=\lceil\lambda^{120}\rceil$ para todos los niveles de (6). Revisé la uniformidad de los tres pasos.

1. En la regularidad $0\le G-z\le K$ por [127, §2] y $z\ge-K$. Con $b>K$ el piso no afecta a $z,\max(x,z),\max(y,z)$ ni al máximo libre. Por ello queda por pagar $|Z_i|\mathbf1_{\{G>b\}}$. Si $Z_i>0$ el libre omite la pareja y $G=0$. Si $Z_i<0$ se tiene $x>z$ e $y>z$. Los óptimos de las clases simples son óptimos con las correspondientes exigencias inclusivas, a los que se aplica [141, (2)] con $L_0=\lambda^{1/50}$. El costo ponderado de una llegada ausente o de separación $\ge L_0$ es $\le C_\epsilon\lambda^{-2-1/100+\epsilon}$. En separación menor, para $u<v$ los dos empalmes de [145] acotan $x,y$ por las cuentas locales correspondientes. Para $v<u$ ambos quedan acotados por $C(v-)-C(u-)$. El lado $v-$ incluye la primera marca de la cola de $X$. Las dos alternativas dan $G\le K(1+L_0)<\lambda^{1/40}$ para $\lambda$ grande, con holgura $\lambda^{1/200}$ respecto de $L_0$. El fallo de viabilidad o de regularidad se paga por los momentos del total y el máximo tope de (6).
2. Para el recorte de [145, §2] basta conservar los cuatro valores $G,\max(x,z),\max(y,z),z$. La intervención de las clases exactas tras el piso se reduce a tomar el máximo de cada valor con $-b$. Así basta el mismo conjunto de óptimos para todos los niveles. El precio de perderlos es $\le K D/\sqrt U=K\lambda^{-19/2}$ más fallos arbitrarios antes de multiplicar por el tope. La distancia $U/2$ es admisible en [119, (1)] por $U\ll w_{N-2}$.
3. La ley del entorno de la caída privada se toma sin imponer ninguna selección por las dos filas interiores. A radio $V$ el fallo de separación de los pisos cuesta $K\sqrt V/s_{N-2}\asymp K\lambda^{-41/2}$. La corrección de tasa en las puntas es admisible porque $\sqrt V\,|(\lambda N/(N-2))^{-1/2}-\lambda^{-1/2}|=O(\lambda^{-100-1/2})$. El cambio de ley en el prefijo cuesta $K\sqrt{U/V}=K\lambda^{-10}$ en variación total. Con el tope uniforme $4b\le12\lambda^{1/40}$ tanto éste como el recorte previo tienen error en media $O(\lambda^{-8})$.

De (8) y estas cotas resulta (9). La uniformidad es de las constantes de estimaciones de media. No hay que sumar el error por la cantidad de niveles $b$.

## 5. Cauchy, los dos signos y el cambio de raíz

Para $B$ entero y $\lambda=B^{40}$, el propio $B$ y todos los enteros entre $B$ y $2B$ son admisibles en (9) **con la misma raíz física**. La desigualdad triangular con $\epsilon=\eta/40$ da $C_\eta B^{-2/5+\eta}$. Con $0<\eta<2/5$, para cualquier $b\ge B$ se elige $j$ tal que $2^j B\le b<2^{j+1}B$, se compara primero dentro de ese último intervalo y se vuelve por sus extremos izquierdos. Sale la suma geométrica desde $B$ con constante independiente de $b$. Esto prueba convergencia y tasa, también para pérdidas mayores por relajación. Para $\lambda$ arbitrario grande y $b=\lceil\lambda^{1/40}\rceil$ el error correspondiente es $O_\eta(\lambda^{-1/100+\eta/40})$.

Para $f(t)=t^+$ o $t^-$ se cumple $|f(t)-f(s)|\le|t-s|$, $f(0)=0$ y $f(t\mathbf1_E)=f(t)\mathbf1_E$. En particular se aplican el soporte y la estabilización a cada parte, y la comparación de productos de medidas se hace con $f(\Psi_b)$ como test. El control de [145, (3)] es en media del módulo y los recortes y la variación total se cobran con el mismo tope. El término común a los distintos $b$ en (9) es entonces $\lambda^2\mathbb E_N f(Z_i)$. Esto permite la misma comparación diádica por separado para cada signo. La resta de los límites es válida por la identidad $t=t^+-t^-$ a nivel finito.

En [144] se aplica $f$ al puntaje entre anclas. Su (3) se conserva, y su verificación de [12, (G)] vale por $|f(\widehat Z_i)|\le|\widehat Z_i|$. La regla de lectura, las etiquetas en los recortes y el horizonte común de [12] permanecen fijos. Se deduce (1) de [144] para cada parte por la misma prueba. Con $r=\lceil\lambda^{9/8}\rceil$, $M\wedge N\ge\lceil\lambda^{1.54}\rceil$, el costo multiplicado por $\lambda^2$ es a lo sumo
$$
 C_\epsilon\lambda^\epsilon\left(\lambda^{-3/8}+\lambda^{-83/600}\right),
$$
absorbible en (2). Se elige desde el comienzo un grado fijo que cubra ambas raíces y sus ventanas de tiempo. Esto permite asimismo $M>N$ en el rango declarado.

Las probabilidades de letras a tasa uno son $H_1(\text{estado siguiente})/(4H_1(\text{estado actual}))$ y son racionales, distinguiendo letras que den la misma transición. Para el funcional estabilizado el orden dentro de cada palabra basta porque todas las marcas del pasado preceden a todas las del futuro. Esta descripción no implica que el valor esperado límite sea racional.

## 6. Búsqueda finita de contraejemplos

Contrasté la actualización de las tres coordenadas de [146] con la optimización directa de las tres clases en orden físico. Enumeré los $9\cdot4^8=589824$ pares de palabras de longitud total ocho, permitiendo un semieje vacío. Hubo 169766 pares con ambos órdenes exteriores. Para $b=1,2,3$ no apareció fallo de la condición necesaria de supervivencia. Con $b=1$ hubo 6187 pares ordenados con las dos supervivencias y $G>b$, y 2399 con $\Psi_b\ne0$ que perderían la supervivencia futura al exigir nivel $b$ en vez de $b+1$. La prueba asintótica usa las estimaciones anteriores, independientemente de este control finito.
