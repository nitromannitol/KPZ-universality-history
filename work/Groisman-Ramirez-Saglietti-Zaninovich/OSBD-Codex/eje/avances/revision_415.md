# Revisión adversarial de [415] · Conteo centrado y diferencias segundas

**15 de diciembre de 2026. Dictamen favorable** para [415](415_el_conteo_centrado_bajo_las_diferencias_segundas.md) `56cb4b0f06888f8856a4232752914880d5a3adc84bb331b3a56a3e5c73036a60`. La cota (1) se sostiene para la suma simple completa con signo en la raíz ordinaria determinista. El factor opcional $R_0/\ell$ requiere la hipótesis de omisión de §1 en todas las escalas utilizadas. Verifiqué la versión que precisa $R_0\ge1$ y separa la elección del selector de la de los umbrales posteriores. Al retirar en memoria sólo esos dos cambios se recupera la versión `e3f1aa62883c5914`. No encuentro otras objeciones pendientes.

**Entradas verificadas en sus usos.** Indico prefijos SHA-256.

- [414, §§1–3](414_seleccion_en_los_relojes_exteriores_a_una_pieza.md) `6743342ecb544d0d`, con [dictamen independiente](revision_414.md), [07, (MC3)](07_tres_brazos.md) `8ccef29692a96d46` y [08, (2)](08_geometria_minima.md) `e290b22afb1755c4`.
- [124, (1)–(3)](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) `1ad62b6c014b26ef`, [125, §§1–3](125_desplazamientos_en_una_malla_y_momentos_del_peso.md) `6071775aa29ce05a`, [126, §2](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) `dcc64de5b6b66256` y [338, §§1–5](338_cancelacion_de_las_diferencias_segundas_de_la_primera_linea.md) `05a27d2dd2465782`.
- [133, §1](133_correlacion_del_conteo_con_duracion_y_relojes_anteriores.md) `8ce5392a19b997ad`, [134, §2](134_duracion_del_sufijo_en_la_correlacion_con_el_peso.md) `ea0e4100e2c76963`, [151, §§1–2](151_costos_con_relojes_en_ambos_exteriores.md) `fe22fac5798d5dff`, [340, §3](340_calibracion_y_grupos_separados_hasta_altura_cubica.md) `206eaa709a4ecfe5` y [348, (6)](348_el_soporte_completo_del_test_en_el_promedio_por_pivotes.md) `3ff07266e9b43b22`.

## 1. Escalas, piezas y regreso desde la raíz reducida

De los extremos de $d$ resulta $m\ge\ell^{6\eta}$. Para $0<\delta<\eta$, en todos los niveles de paso temporal $a^2=2^\nu d^2$ hasta $a_*$ se tiene
$$
 \ell^{3\eta}\le r=\left\lceil(a/\sqrt\ell)^3\right\rceil
       \le m\ell^{-3\delta}+1,\qquad
 s_r\asymp a,\quad w_r\asymp a^2,\quad a^2=o(w_M).
$$
El margen de potencia para [414] puede reducirse por debajo de $\delta$. Las ampliaciones de malla y las bandas de los selectores conservan los márgenes macroscópicos. Como $|J|\ge H/4\ge m$, existe la partición determinista de cada nivel en piezas $r\le h\le 2r$. Aun para la primera pieza $l_0=\min I-r>f$. Las filas de la última conservan espacio hasta $g_0=\max I+r$. Los órdenes de excepción se fijan con holgura para todas las piezas, mallas, nodos y niveles, que son de grado acotado.

Escribo $R(x)=C(x)+F(x)$ y $\bar R$ para su análogo reducido, $G=p_0(\lambda+2\sqrt\lambda)$, $p_0=h+2r-2$. De [414, §2] al borrar el tramo de un óptimo original se obtiene $L\le\bar L+G+Ka$. Al reponer ese tramo a duración $p_0\lambda$ en un óptimo reducido obligado a pasar por $x$ en $f$, se obtiene $R(x)\ge\bar R(x)+G-K'a$. La inserción empieza tras $l_0>f$ y conserva ese corte. Su inicio está dentro del horizonte reducido y la cota inferior de peso es simultánea entre extremos a duración fija. Los posibles extremos de marca se pueden excluir del tramo insertado a costo acotado. Por tanto
$$
                     L-R(x)\le\bar L-\bar R(x)+K''a .
$$
Aquí el presupuesto grande que se transfiere es de orden polilogarítmico por $a$.

Para obtener $\mathcal D_j$ basta aplicar la tercera propiedad de [414] en un radio $2a^2$, luego la desigualdad anterior y después la hipótesis de omisión. Se escoge la pérdida de [414, (3)] y se fija $\zeta$ suficientemente pequeño, permitido en §1. Los polilogaritmos de esa hipótesis y los que detectan la brecha determinan un $K_2$ final común para $\mathcal D_j,\mathcal P_j$. Aumentarlo no altera el selector, determinado por la prueba de inclusión de un corte de $I_j$ a distancia $\le2a^2$ del punto de paridad opuesta usado como referencia. Así se evita depender del propio umbral que se desea fijar. La versión corregida lo precisa expresamente.

## 2. Centrado y sustitución de la lectura

Para cada nodo fijo agrego a los datos de [125, §3] todos los relojes posteriores a $f$, independientes del prefijo. Quedan fijados los terminales, los perfiles expulsados con sus tiempos y $C$ fuera del interior de $I_j$, incluidas ambas alturas extremas. Dentro de $I_j$ la cuenta $n$ está fijada. Si la fibra no tiene parte buena de masa positiva, $L_j^{(a)}$ y $W_j$ son nulos condicionalmente. En caso contrario $a^2\le n\le4a^2$. Bajo los $n$ tiempos uniformes sin piso, el tubo de radio $1000Qa$ tiene probabilidad $1-O_A(\ell^{-A})$ y es legal salvo coincidencias nulas por [125, §3]. El normalizador del piso queda entre esa masa y uno. En la parte buena se conserva $C_{f-m}$ y por ello todo $B_f$. No se ha condicionado en la regularidad más estricta de [338, (2)].

El reparto $v=C_j-C_{j-1}$ en la primera mitad sigue antes del piso la ley binomial de parámetros $n,1/2$. La media de $2v-n$ es cero, incluso para $n$ impar. Su módulo dividido por $\mu a^2$ es $\le4$ en toda esa ley. Para el peso $W_j$ con un desplazamiento común $g$, la suma libre de $p_v\psi(v)-p_{v+g}\psi(v+g)$ es cero, porque el soporte central y su traslación permanecen dentro de $[0,n]$. Los cocientes utilizados son acotados por [125]. La eliminación del complemento del tubo cuesta sólo un error arbitrario en ambos cálculos. Un multiplicador común en la parte buena se puede representar por su promedio condicionado en ella, poniendo cero si su masa es nula. Así se admite cualquier multiplicador de tope polinómico común allí.

Para $X_I$ restringido se escoge el último máximo de $C+F$ en el complemento del interior de $I_j$ y se toma el sufijo canónico libre desde él. Sólo consulta los datos fijados. Las listas de marcas con ambos lados y los extremos de malla permiten resolver mesetas y empates mediblemente. Cuando $e_j=0$, en la regularidad ningún óptimo de la raíz usa el intervalo. La regla restringida conserva por ello el último máximo global. Desde ese mismo corte, cualquier óptimo posterior concatenado con un prefijo óptimo alcanza $L$, por lo que la elección de últimos cruces hereda todo el sufijo, incluidos los dos cortes temporales de la pieza y sus marcas recogidas. Así se recuperan tanto $V_I$ como $N_I$. Esto también cubre duraciones nulas.

En el término con $1-e_j$ se reemplaza la lectura por la restringida antes de condicionar. El error está acotado por la probabilidad de fallo multiplicada por un polinomio, pues $0\le N_I\le h$ y $0\le V_I\le M\lambda$. El selector propio usa $C$ sólo fuera del intervalo abierto. El centrado da entonces (2) término a término. La regularidad simultánea y la selección de otros nodos nunca se incorporan a la información condicionante.

## 3. Uso de [348, (6)]

La lectura restringida pudo usar la pieza $I$ en el centrado anterior. El test para [348] es otro objeto, la suma seleccionada $\sum_j e_j Z_j$ recortada y dividida por su tope. Sólo lee filas hasta $l_0$ y desde $g_0$ inclusive porque los $Z_j$ utilizados leen exclusivamente hasta $f$. El recorte es en el valor de la suma. Multiplicarla por la indicatriz de regularidad introduciría información interior. En la regularidad la cuenta de [414] y $|Z_j|\le K U_a$ permiten el tope $C_\rho\ell^\rho U_a$ para cualquier $\rho>0$, sin ampliar el soporte. Fuera de ella basta la cota polinómica.

En [348, (6)] se usa la pieza misma como intervalo, $h=|I|\asymp r\le H\le\ell^3$, con $h\le M\ell^{-\eta}$ y los dos retardos iguales a $r$. Se tiene $r\le h$ y $r=o(M)$. El signo es $p'=-p^2(1+\lambda^{-1/2})$ y el centro del conteo coincide exactamente con $X_I$ de [415]. Esta estimación es previa a pasar del conteo a los costos individuales. Por eso el factor de soporte se conserva en todo el miembro principal y no surge un término sin él de orden $q_h/s_r$. El precio por pieza es, salvo pérdidas arbitrarias y errores aditivos de potencia arbitraria, $q_h r^{-2/3}U_aP_a$. Se suma con $\sum_I X_I=X_J$ por aditividad sobre una misma canónica y $\sum_I q_h=q_{|J|}\le q_H$. Puede usarse un selector distinto para cada pieza porque la igualdad en esperanza se obtuvo desde la suma completa en cada una. Esto da (3).

## 4. Parte no lineal

Por [07, (MC3)] y [338, §2] se elige el mismo $Q$ para todas las escalas, con $|v-n/2|\le Qd/2$ en la inicial. Así ambas evaluaciones de $\psi$ quedan en la meseta al desplazar por cualquier entero de módulo $\le b$. El cociente binomial $p_{l+1}/p_l=(n-l)/(l+1)$ da en nodo bueno
$$
 W_j(h+1)-W_j(h)=\frac{p_{v+h}}{p_v}
                      \frac{2(v+h)+1-n}{v+h+1}.
$$
Para $-b\le h<h+1\le b$, $v+h+1=\mu d^2+O(Kd)$ mientras $|2v-n|\le Kd$. El error por variar el denominador sobre el término lineal es $\le K/d^2$, el del numerador $\le Kb/d^2$ y el del cociente binomial $O(Kb/d)\,O(K/d)$. Vale el mismo resto al sumar incrementos con signo negativo. La diferencia de desplazamientos tiene módulo $\le Kb_0$ en la regularidad, de donde sale (4) incluido el factor $b_0$. En nodo malo el resto es nulo. La aplicación de (2) es al resto exacto, que es combinación de pesos centrados con multiplicador común, y la de (3) usa después la estimación puntual del resto.

## 5. Cambio de paso y extremos

El coeficiente de $L_j^{(a)}$ en la diferencia entre niveles puede conservarse en su fibra fina. Para $j$ par, $\gamma_j$ sólo consulta $C_{j\pm2}$ y $B_f$. Para $j$ impar, $\gamma_{j-1},\gamma_{j+1}$ consultan $C$ en $j-3,j-1,j+1,j+3$ y el mismo $B_f$. En ningún caso se usa el interior de la fibra para la prueba de cercanía a la cuerda de la malla doble. La hipótesis de [338, §1] impone que los dos desplazamientos sean comunes en todos los cortes de cada fibra buena, incluidos los vecinos. De ahí la invariancia de $r_j$ de [415, §4] antes de imponer regularidad.

En la regularidad, $\gamma_i=1$ en un nodo par implica que en todo el intervalo doble
$$
 G_f>(4000-1)Q\sqrt2\,a>B_1 .
$$
Al pasar a cada cuerda fina se pierde a lo sumo $Qa$, manteniendo más de $4000Qa$. Así son buenos el índice par y sus dos vecinos. Ambos pagos son constantes en ese intervalo por hipótesis, incluidas las versiones laterales. Una mera continuidad sin constancia no justificaría el paso. De aquí $\alpha_jv_j=v_j$. Por otro lado, si falla $\gamma_i$, la regularidad descarta el fallo de la cuenta y hay alguna brecha $\le Ka$ a distancia $\le2a^2$ del par, permitiendo aproximar el ínfimo por una unidad.

Sea $\Delta_i=2C_i-C_{i-1}-C_{i+1}$. Extendiendo por cero el filtro $t_i$ antes de interpolar se tiene
$$
 \sum_j v_j\Delta_j
 =\sum_{i\ {\rm par}}t_i\gamma_i u_i
             \left(\Delta_i+\frac{\Delta_{i-1}+\Delta_{i+1}}2\right)
 =\sum_{i\ {\rm par}}t_i\gamma_i u_i
                    \frac{2C_i-C_{i-2}-C_{i+2}}2 .
$$
Al dividir por $\mu a^2$ el denominador pasa a ser el de la malla doble. Los vecinos impares exteriores a la suma entran si un extremo es par. Se conservan en (6). Como control adicional enumeré en memoria longitudes de uno a ocho, ambas paridades iniciales, $u_j\in\{-1,0,1\}$ y todas las opciones binarias de $\gamma$ en los pares interiores. Tomé $\alpha=1$ en cada índice cubierto por un par bueno y sus vecinos y cero en los restantes. La identidad de coeficientes de cada $C_i$ dio 3 246 255 verificaciones, incluidas configuraciones que necesitan vecinos exteriores.

Para los índices junto a un cambio de $t_j$, $I_j$ queda a distancia $O(a^2)=o(w_M)$ de alguna punta del intervalo determinista. Por el margen inicial el último óptimo global queda fuera de $I_j$ en la regularidad. Basta usar directamente el centrado de §2 con la lectura restringida y el multiplicador $r_j$ en esos índices. Así se retiran en la media incluso si el cambio de $t_j$ produce un resto sin brecha pequeña. Los errores arbitrarios se pueden sumar. Este argumento también evita necesitar una elección de corredor dependiente de los umbrales finales.

En los demás índices, $r_j\ne0$ implica el fallo de algún $\gamma_i$ con $|i-j|\le1$, porque en caso contrario $u$ es constante en los intervalos dobles correspondientes y $t$ coincide en los tres nodos locales. La brecha está a distancia $\le3a^2$ de $x_j$, cubierta por $\mathcal P_j$. Además hay $u_{i'}\ne0$ con $|i'-j|\le1$, sin exigir $i'=i$. Para $e_j=1$ la hipótesis opcional de omisión da $\mathcal D_j$ según §1. [414, (1) o (3)] controla la existencia conjunta a costo $\mathfrak p(a/s_m)^4$ salvo pérdidas. En la parte no lineal inicial y en la suma final basta $u_j\ne0$ y se usa [414, (3)] con $d_0=0$ o el precio uno.

## 6. Potencias y alcance

Con $r^{-2/3}\asymp\ell/a^2$ y $s_m^2=\ell m^{2/3}$ quedan los tres gastos siguientes tras extraer $q_H\mathfrak p$ y las pérdidas arbitrarias.
$$
 \begin{aligned}
 \text{Inicial}\quad &\frac{\ell b_0 b}{d^4}
                  = H^{-2/3}(b_0/b)T_d^2,\\
 \text{Nivel}\quad &\frac{\ell b_0}{a^3}(a/s_m)^4
                  = m^{-2/3}(b_0/s_m)(a/s_m),\\
 \text{Final}\quad &\frac{\ell b_0}{a_*^3}
                  \le 2^{3/2}\ell^{3\delta}m^{-2/3}b_0/s_m .
 \end{aligned}
$$
La suma de los factores $a/s_m$ es geométrica, de orden $\le C\ell^{-\delta}$. Se fija $0<\delta<\min(\eta,\epsilon/6)$ y se toman las demás pérdidas con holgura, incluida la elección de $\zeta$ frente al margen reducido. Con $R_0\ge1$ el miembro derecho de (1) siempre domina una potencia inversa, así que absorbe los errores aditivos. Sin esa precisión el conjunto vacío llevaría a un miembro derecho literalmente cero, injustificado por una hipótesis de omisión sólo en regularidad.

La conclusión controla el módulo de $\mathbb E[S X_J]$ para la suma completa y la lectura de la canónica libre. La extensión a funciones concretas exige verificar las dos invariancias de [338] y, si se usa la mejora por soporte, el déficit local pequeño en cada escala. No se ha probado una cota para la esperanza del módulo ni para una selección arbitraria de nodos.
