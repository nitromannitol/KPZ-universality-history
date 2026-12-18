# Auditoría de la corrección por duración y su uso en la jerarquía afín

**13 de diciembre de 2026. Dictamen favorable para los insumos de [23].** Revisé [18](18_conteo_con_duracion.md), [20](20_pisos_y_costos.md) y [21](21_sumas_con_duracion.md), con prefijos SHA-256 7c1fcb182bb040f0, ebd67293dde34abb y d0b31862d180f04b. Comprobé qué se usa de estas notas en [23, §§2–4](23_jerarquia_afin.md) para el arranque de [115, §2](115_arranque_directo_y_pendiente_de_apoyo.md) y para las etapas ordinarias. No encontré una brecha que deje pendiente [21, (2), (3) u (8)] con las entradas de §1. Las tres se pueden usar con el mismo costo localizado, los mismos relojes y la pendiente temporal verdadera de la madre.

Hay cuatro precauciones de alcance que mantendría explícitas al incorporar la prueba.

* El extremo $M\asymp\ell^3$ de [18, §5] usa la **demostración** de [05] reexaminada en [revisión 11, §4](revision_11.md). La altura $M_0=\lceil\ell^{120}\rceil$ de [21, §5] usa otra estimación más débil, con corte en $M_0^{1/3}$. El enunciado de [18, (1)] llega hasta $C\ell^6$.
* En [18, (3)] la restricción $E$ se impone **antes** de la desigualdad de Poincaré. En la escala $2n$ se usa siempre el mismo $E$ de tamaño $n_0$. La proyección al gradiente real tiene multiplicidad $n_0$.
* En [20, §2] es preciso cobrar en conjunto el retorno, la brecha y la omisión, restaurando primero los pisos. La prueba da el precio de [20, (8)] **por fila** con $1/(\ell s_m)$, como necesita [21, (3)]. Esta precisión por fila se perdería citando sólo el enunciado agregado.
* En [21] se fija $\delta>0$ según la pérdida pedida antes de tomar $\ell$ grande. Las constantes y el umbral admiten dependencia de esa elección y de los márgenes fijos. La misma regla con ese $\delta$ se usa en la tira y en la raíz auxiliar. La función final $v_R$ de [15, (1)] es independiente de esa elección.

## 1. Entradas, ley y cuantificadores

Las filas son procesos independientes de Poisson de tasa uno. Las primeras medias de [18], [20] y [21, §3] se calculan en cajas deterministas. Se trabaja con los dos lados en tiempos de corte, la canónica inferior de etiquetas mínimas y cruces más tardíos, con $c_i=0$ en fila vacía como en [02, §1]. Cuando $i$ se omite, el costo localizado de [20, §3] exige **visitar $i$** y conservar ambas marcas de encuadre. Las pérdidas se calculan en la misma cadena entre dichas marcas. Eso resuelve aquí la falta de la palabra «visitar» en la definición abreviada de [02, §2]. Las estimaciones simultáneas se toman en ventanas de cualquier grado polinómico fijo y compactos ampliables de $\lambda/\ell$ en $(0,\infty)$, con fallo $O_A(\ell^{-A})$ para toda potencia de excepción fijada de antemano. Las potencias fijas de logaritmo se denotan por $K$ y pueden cambiar. Se eligen las potencias de excepción con holgura antes de las uniones, integraciones y productos con variables de momentos polinómicos.

Tomo [01]–[08], [10], [12] y [13] como entradas en sus rangos, con las precisiones de las auditorías de [ahorro, §§1–4](auditoria_coeficiente_ahorro.md), [conteos, §§1–6](auditoria_coeficiente_conteos.md) y [geometría, §§1, 3, 5–9](auditoria_coeficiente_geometria.md). Reviso aquí las extensiones de las pruebas necesarias al cambiar los rangos. En particular se dispone de lo siguiente.

* [113, (1), (2), (10)](113_colas_de_charlier_por_el_semigrupo.md) da las entradas escalares, las brechas a tiempo determinista y la tangente superior a toda duración. La última cubre la precisión separada en la auditoría de geometría para [08, (1)]. Para [07, (MC3)] en corredores de ancho polilogarítmico por $w_M$ se usa el argumento de secantes de esa auditoría. En [08, §3] se conserva su precisión más fina para (Sep). Los costos en [08, (4)] se leen en una sola cara de un corte determinista conservado. La transferencia (TRm) usa [07, (B3)] a ancho logarítmico, con ganancia $1/8$ tras sumar las piezas de un único extremo.
* [112, (2)](112_dispersion_en_todas_las_cadenas_casi_optimas.md) con longitud de carrera uno da $N_\pi(I)\le K(1+|I|/\ell)$ simultáneamente, también en bordes y en cajas elegidas con los relojes. Para una fila interior se usa además $\Pr(O_i)\le K/\ell$ de [08, §5], válida si la altura crece al menos como potencia. Su arranque usa sólo los dos ceros en $n_0$ y Mecke, como en la auditoría de conteos, §5.4. Con (TRm) da [08, (6)] incluso para una sola fila. La dispersión por sí sola no daría esa probabilidad.
* En [18] uso $D=\sqrt\lambda$, $q=M/\lambda$ y $s_M=DM^{1/3}$. En [20]–[21], $q_u=u/\ell$, $s_u=\sqrt\ell\,u^{1/3}$, $w_u=s_u^2$ y $B(u)=1+\sqrt{q_u}$. Cambiar entre $\lambda$ y $\ell$ en estas escalas sólo cambia constantes. Se conserva $\lambda$ en $p(\lambda)=(1+\sqrt\lambda)^{-2}$, $\mu=1+1/\sqrt\lambda$, $\kappa_D$ y las pendientes de las tangentes.

## 2. [18] y el extremo incluido en [revisión 11, §4]

### 2.1. Desplazamientos y primera derivada

Sea $J$ determinista, $|J|\ge M/2$ con márgenes de proporción fija. En la suma $Y_J$ de [18, §1] sólo se cuentan marcas recogidas de predecesor $h\in J$ y desplazamiento $0\le b\le n_0=\lceil\Lambda^{12}\rceil$. Por [08, (2)] se excluyen saltos mayores y tramos extremos omitidos largos. Se podrían completar con duración cero los cortes interiores de una banda omitida de ese tamaño. Los desplazamientos positivos particionan la distancia recorrida en filas y sus interiores son las omisiones. Por los dos bordes de $J$, las sumas de $b$ y de $(b-1)_+$ tienen errores $O(n_0)$ respecto de $|J|$ y $N_J$. El número de marcas tomado por predecesor difiere a lo sumo en dos del tomado por fila. La restricción es libre entre sus propios cortes.

Si $v=V_J$ y $l=|J|$, la tangente de $v+2\sqrt{lv}$ en $v=l\lambda$ excede esa forma en $(\sqrt v-\sqrt{l\lambda})^2/D$. Por [08, (2)], $|v-l\lambda|\le K\lambda M^{2/3}$, de modo que el exceso es $\le K s_M$. [113, (10)] encierra el libre de la restricción entre esa tangente más o menos $K s_M$, aun en los cortes elegidos. Como $p^2(1+\lambda+2D)=p$ y $p'=-p^2\mu$, esto da
$$
 Y_J=N_J-p l-p'(V_J-l\lambda)+O(K(1+p^2s_M)).
$$
El signo del último término principal es positivo delante de $p^2\mu(V_J-l\lambda)$. Se tiene $p^2s_M/\sqrt q\lesssim M^{-1/6}/\ell$. Los errores excepcionales se pagan por momentos del total de marcas. No se ha reemplazado $V_J$ por una duración de otra geodésica.

### 2.2. Comprobación del tramo $M\le C\ell^3$

Rehice el paso de [05, §§1–5](05_conteo_interior.md) usado en [revisión 11, §4]. El margen inferior $M\ge\ell^{1+c}$ asegura $q\gg1$. La comparación de pendientes de [05, (10)] sigue hasta $n\le M^{1/3}$ por la cuenta de §2.4 abajo. En la escala inicial el precio de $p^2+pW_1$ en el tubo malo es $\le Kq\ell M^{-5/3}\le KqM^{-1/3}$. Para $W_2$ basta la cota ordinaria $Kp^2/M$ a corte y fila fijos de [05, (11)] en el corredor, que da $Kq M^{-1/3}$ al integrar. Allí se quita el pivote antes de usar las dos composiciones independientes con sus paredes. La cota para el techo futuro estrecho se obtiene sumando la repulsión cúbica de [113, (2)] con el peso inverso cuadrático.

En los tubos buenos de [05, (12)] absorber $p^3$ en $O(p^2/n)$ requiere $np=O(1)$. Esto vale hasta $C^{1/3}\ell$. La proyección inicial cuesta $Kq$ en norma dual cuadrática integrada y el paso de tamaño $n$ cuesta $K q n/\ell$ con la multiplicidad antigua. Las raíces se suman por progresión geométrica y $n_*/\ell=O(1)$. El paso de tubo bueno a malo cuesta $Kq n^{7/2} M^{-5/3}\le Kq M^{-1/2}$ por escala en primera media y el terminal cuesta $Kq/n_*\lesssim Kq M^{-1/3}$. La herencia fallida sigue siendo de potencia arbitraria. En la comparación original de [05, (1)] se paga también $K(1+qM^{-1/3})$. Finalmente
$$
 \frac{q M^{-1/3}}{\sqrt q}=\frac{M^{1/6}}{\sqrt\lambda}=O(1)
$$
en todo este rango. La estimación (N) de [05] se mantiene con constante dependiente de $C$ y del compacto. El mismo cociente permite reponer la corrección lineal de [18, (1)] por [08, (2)]. En el extremo sólo se requiere acotación.

### 2.3. Medida de pivotes y proyección restringida

Para $M\ge\ell^3$ uso la notación de [05, §§2–3]. La medida finita $\nu_z$ incluye $h$ en el dato exterior y suma la ley ordinaria restringida a $y_h>0$ y a que la inserción en $h$ dé etiqueta $h$. No se normaliza el conjunto de tiempos de pivote. Por el canal de desplazamiento cero en Mecke su masa integrada es $\le\mathbb E L\le C M\lambda$. La isometría, el traslado por el estado $(y,h)$ y la cota de energía [05, (2)–(4)] se aplican con las mismas recompensas. Los saltos de longitud al menos dos se cargan a omisiones distintas en $J$ ampliado en $n_0$, y las demás contribuciones son $O(p^4 M\lambda+p^2M)$. Resulta $Kq$ para el segundo momento de la martingala y para la norma dual cuadrática integrada del traslado. En la localización temporal de la auditoría de conteos, §6.1, la tasa inversa total tiene norma $L^2$ a lo sumo $M+\sqrt{M/z}$. Restringir pesos acotados en la medida de pivotes conserva la dominación de sus densidades por esa tasa por un factor polinómico.

En una fibra de tamaño $n$ y exterior $\mathcal O_n$ la ley de [05, (5)] fija $X=U_n$, $Y'=V_n$, ambas paredes y el orden $U_j\le V_j+1$. Sea $E=\{U_{n_0}\ge1\}$. Si $n=n_0$ lo decide el extremo y, para $n>n_0$, la menor trayectoria inferior compatible con su propia pared tiene ahora alturas horizontales
$$
 \max(0,\alpha_1,\ldots,\alpha_j,{\bf1}_{j\ge n_0})
 \qquad (1\le j<n).
$$
Esto vale en fibras restringidas no vacías. Postergar cada paso horizontal eleva la trayectoria en el orden de las diagonales. La pared adicional es por tanto fija en las coordenadas de [05, (7)]. Se aplica la misma contracción con dos curvas y barreras de la auditoría de conteos, §6.2. Para una torre permitida se mueve primero la curva arrastrada libre y después la iniciadora. En una bajada, el estado final ya satisface el nuevo piso y el intermedio queda por encima de él. En una subida el piso se conserva automáticamente. Se mantiene la constante universal de comparación con aristas simples.

Sea $F=f(T_hy,h)$ y $e_n=\Pr_n(E)$. Para un peso con $\mathbb E_n(b\mid E)=0$, Cauchy–Schwarz en la fibra da
$$
 |\mathbb E_n({\bf1}_E bF)|^2
 \le \mathbb E_n({\bf1}_E b^2)\, e_n\operatorname{Var}_n(F\mid E).
$$
Al aplicar Poincaré en $E$, $e_n/|\Omega_E|=1/|\Omega|$. No queda denominador de probabilidad pequeña. Las fibras con $e_n=0$ aportan cero.

Para la segunda proyección, en cada extremo de una arista restringida el primer $j_0>0$ con $U_{j_0}>0$ satisface $j_0\le n_0$. El cambio $T_h$ aumenta en uno las primeras partes de niveles $h,\dots,h+j_0-1$. Conserva el entrelazamiento, el nivel máximo y por ello la masa ordinaria de patrón, por [69, (4)](69_bordes_colas_superiores.md). Dado $j_0$, se invierte sobre el patrón completo. Un giro futuro no cambia $F$. Para una subida de $U_i$, $1\le i<n$, se tiene $U_i<U_{i+1}$. Si $U_i=0$ las imágenes coinciden por la expresión $A_h+\max(1,U_i)$. Si $U_i>0$, el reloj $h+i$ en la imagen inferior hace exactamente la subida y se detiene al llegar a la fila siguiente. Con el mismo futuro, el pivote de la superior da etiqueta $h$, que se conserva al deshacer ese reloj. La arista real, con canal distinguido, especifica $h,i$. A patrón imagen inferior y futuro fijos sólo quedan las $n_0$ opciones para invertir. La suma integrada de los gradientes normalizados cuesta así $\le C n_0\mathcal E_z(f)$. Cauchy–Schwarz sobre fibras y la optimización del test dan [18, (3)]. Restringir después de aplicar Poincaré en toda la fibra no demostraría esa cota.

### 2.4. Escalas, paredes y cancelación de todos los índices

El mayor $n_*$ de la lista diádica con $n_*\le\sqrt q$ es comparable con $\sqrt q$. Si $M\le C\ell^6$, entonces $\sqrt q\le C'M^{5/12}$. Los $2n$ usados en cambios de escala también están en el rango. La comparación estacionaria a tiempo fijo de [05, (10)] usa en los niveles $i\asymp M$ el sesgo $e=C_A\sqrt\Lambda\,i^{-1/4}$, que fuerza las dos clases de entrada antes de comparar las sumas de huecos. Su prueba, auditoría de conteos, §5.1, no necesita $n<D$. Divididos por $a_n=\sqrt{n\Lambda}+\Lambda$, los tres errores de sustitución de las medias de huecos en unidades $D$ quedan acotados por
$$
 C\left(\sqrt n M^{-1/4}+\frac{n^{3/2}}{M\sqrt\Lambda}
                 +\frac{K\sqrt n}{M^{1/3}\sqrt\Lambda}\right)
 \le C'K\big(M^{-1/24}+M^{-3/8}+M^{-1/8}\big).
$$
Vale para los índices de $-1$ a $2n+3$. En $-1$ se invierte el signo de un incremento entre $h-1$ y $h$. Se elige $K_1$ en la primera línea de [05, (8)] y después $K_2$ en sus paredes. La diferencia de cuerdas de $n,2n$ es $O_A(Da_n)$ y $a_{2n}-a_n=(\sqrt2-1)\sqrt{n\Lambda}$. Resulta la herencia [18, (4)] en masa integrada, descartando excepciones a $z$ determinista antes de integrar.

En $G_n$ las composiciones de totales $X,Y'\asymp nD$ sin paredes individuales se apartan de las cuerdas en más de $K_2Da_n$ con probabilidad de potencia arbitraria por [05, §5]. Cada suma parcial es un binomial mezclado por un estadístico de orden uniforme. Las colas de ambos y la unión en $j$ admiten aumentar $K_2$. Se paga a lo sumo $n$ por el orden, pues su probabilidad $H_n$ de [05, §5] es $\ge 1/n$. Esto justifica la comparación en variación total en todo el rango.

En $n\ge n_0^3$ y $0\le j\le n_0$, quitar $j$ ceros iniciales de cada trayectoria mantiene los totales y cambia el número de partes a $n-j$. La razón de probabilidades del orden es $1+O(j/n)$ al integrar $|(\log H_t)'|\le C/t$ con totales fijos. El factor de la primera composición es
$$
 \prod_{a=1}^j\frac{n-a}{n+X-a}
 =\left(\frac n{n+X}\right)^j(1+O(j^2/n)).
$$
Se multiplica por el correspondiente a $Y'$. Con $v=n^2/((n+X)(n+Y'))$ se tiene $|v-p|\le Cp\sqrt{\Lambda/n}$. La identidad
$$
 \sum_{j\ge0}g_p(j)v^j=\frac{(v-p)^2}{(1-v)^2}
$$
y $\sum_{j\ge0}|g_p(j)|v^j\le Cp^2$ dan $|S_n|\le Kp^2/n$ porque $j^2\le n_0^2$ en los cocientes y la cola desde $n_0+1$ es despreciable. Conservar sólo los dos primeros índices positivos dejaría el resto $O(Kp^3)$, insuficiente si $n\gg\ell$. Para $n<n_0^3$ sí vale $np=O(1)$ y basta [05, (12)]. Si $n>n_0$, la probabilidad libre de $U_{n_0}=0$ es $\le(C/D)^{n_0}$. Para $n=n_0$ es cero con el extremo bueno. Reponer orden y paredes da $\Pr_n(E^c)=O_A(\ell^{-A})$. Como $|W|\le K$, la media $S_n^E$ difiere de $S_n$ en a lo sumo $2K\Pr_n(E^c)$ en esos tubos.

### 2.5. Tiempo ocupado por pivotes y precio de un mal tubo

Es crucial ganar un factor $n$ frente a integrar la cota de [05, (9)] sin más. En un pivote $A_h+C_h\ge L-1$, con $z$ en el corredor de radio $K\lambda M^{2/3}$ por duración. En $-1$ a escala $n_0$, [05, (10)] da $A_{h-1}+C_h\ge L-KD$. El máximo global en tiempo de esta suma es $L$ y sus perfiles usan filas disjuntas. Las excepciones de pendientes sólo se necesitan con masa integrada despreciable por Fubini.

La estimación de lista a ancho $\lambda$ no entra literalmente en el enunciado de [12] con $r\ge\ell^\gamma$. Verifiqué el argumento de [18, §4]. Se agrupan las celdas en piezas de largo $l=\lambda\lceil\Lambda^b\rceil=o(w_M)$. Por (MC3) los saltos de $A_{h-1}$ en las dos vecinas de cada pieza tienen total comparable con $l$ y desequilibrio $\le K_1'\sqrt l$, con potencia de $K_1'$ fijada antes de $b$. Se fijan las puntas, piso y saltos centrales sin altura de base. Transferir $d=\lceil2KD\rceil+2$ saltos del segundo vecino al primero en las listas uniformes conserva el piso y paga un cociente binomial $\ge\exp[-C(dK_1'/\sqrt l+d^2/l)]$. Se toma $b$ suficientemente grande.

Para cualquier número fijo de piezas distintas de una clase módulo ocho se hacen los cambios simultáneamente. En la imagen cada central elegida supera al antiguo máximo y fuera de los triples nada cambia. Una pieza ahora máxima identifica una central a distancia a lo sumo uno. Quitar hasta distancia tres de aquélla elimina su triple y no toca ninguno de los demás. Iterar recupera la lista salvo multiplicidad acotada para cada orden. El cambio para índices fijos es inyectivo en los datos ampliados y la recuperación se lee en la ley común de perfiles de imagen. Esto da momentos factoriales polilogarítmicos, incluidas las subdivisiones hasta $\lambda$. Markov con orden suficientemente grande y unión en $h$ dan volumen de pivotes regulares $\le C_{\alpha'}\ell^{\alpha'}\lambda$ por $h$, fuera de una excepción de potencia arbitraria. Es una cota simultánea en la ley ordinaria.

Para la pared que falla a índice $j$, las brechas sin escalera y los cambios de la suma respecto de $A_h+C_h$ son los siguientes.

| Pared | Nivel $i$ | Brecha | Cambio en el corte disjunto |
| --- | --- | --- | --- |
| Pasada | $h+j+1$ | $U_{j+1}-\alpha_j$ | $U_{j+1}-V_{j+2}$ |
| Futura | $h+j-1$ | $\beta_j-V_{j-1}$ | $U_{j-2}-V_{j-1}$ |

Se usan respectivamente $Z_i=A_i+C_{i+1}$ y $Z_i=A_{i-1}+C_i$. En la fila futura con $j=1$ aparece el índice $-1$. Bajo las pendientes habituales, la brecha y la distancia de $Z_i(z)$ al techo global cuestan $\le H_1=KD\sqrt n$. El paso temporal $n\lambda$ es $o(w_M)$ y el desplazamiento de $O(n)$ filas cabe en el corredor de (MC3). Al redondear en tiempo los dos incrementos de las caras tienen signos opuestos y tasas $\mu$ a error $O(K/s_M)$. Tanto $\sqrt{n\lambda}$ como $Kn\lambda/s_M$ caben en el nuevo $H_1$. Se retiran los sucesos interiores de regularidad, que aquí sí se piden simultáneos, y el pivote.

En cada nivel y punto de malla deterministas la brecha cuesta $K(H_1/s_M)^3$ por [113, (2)]. Para el techo se condiciona en puntas y pisos, se retiran los pisos por el carácter decreciente del techo en las alturas físicas y se conserva el orden del primer par. Sólo después se refleja la opuesta. El diámetro central es $O(H_1)$ y el lejano $O(Ks_M)$ en las semiventanas de longitud $c s_M^2$ que caben por los márgenes. Los incrementos cruzados son comparables con esa longitud. El cociente de tres puentes de [08, §4] cuesta $K(H_1/s_M)^2$ en cada mitad condicionalmente independiente. Como $H_1/s_M\le K M^{-1/8}$, el precio tras la unión para $h$ fijo es
$$
 K n\frac{M^{2/3}}n\left(\frac{\sqrt n}{M^{1/3}}\right)^7
 =K n^{7/2}M^{-5/3}.
$$
En el acierto de volumen se multiplica esta probabilidad por la **cota determinista** $C_{\alpha'}\ell^{\alpha'}\lambda$. No se ha supuesto independencia con la ocupación del corredor. Se agrega el fallo con el volumen polinómico, se suma en $h$, se multiplica por $p^2$, y $p^2 M\lambda\lesssim q$ da [18, (6)] eligiendo $\alpha'<\alpha$.

### 2.6. Ensamblaje en la medida restringida

En $G_{n_0}^c$ basta $|W|\le K$ y [18, (6)]. El precio $C_\alpha K\ell^\alpha q\ell^2 M^{-5/3}$, dividido por $\sqrt q$, es $\le C_\alpha K\ell^{\alpha+3/2} M^{-7/6}$, con margen para $M\ge\ell^3$. En $G_{n_0}$ se tiene $E$ y se proyecta primero sobre el exterior y la curva pasada. Esto conserva la acción contra $F$. Para el término $p W_1$ basta Jensen. La proyección de $W_2$ tiene media $O(p^2)$ y cota puntual $Kp$ porque quitar la restricción creciente $V_j\ge U_j-1$ aumenta la probabilidad de los dos ceros y el techo individual está lejos. Los demás índices altos quedan bajo $K W_2$. Se obtiene $Kp^3$ para el segundo momento de la proyección. Centrarla en $S_{n_0}$ cuesta $\le K M\lambda^2 n_0^3 p^3\le K' q$ en norma dual cuadrática integrada.

Con $\mathcal O_{2n}\subset\mathcal O_n$ y **el mismo** $E$, la torre da
$$
 \mathbb E_{\nu_z}\big[{\bf1}_E(S_n^E-S_{2n}^E)\mid\mathcal O_{2n}\big]=0 .
$$
Se entiende el valor cero en fibras sin masa de $E$. En el cambio de pesos se cobra primero $\mathbf1_{G_{2n}}\mathbf1_E(S_n^E-S_{2n}^E)$ por (3). El fallo de $G_n$ dentro de $G_{2n}$ se paga después del centrado por (4), con el diámetro acotado por $G_{2n}$. En el resto se usa $Kp^4/n^2$ para el cuadrado de la diferencia. La norma dual cuadrática integrada cuesta a lo sumo
$$
 K M\lambda\cdot\lambda n^2\frac{p^4}{n^2}+O_A(\ell^{-A})
 \lesssim Kq/\ell .
$$
Queda $({\bf1}_{G_n}-{\bf1}_{G_{2n}}){\bf1}_E S_n^E$. Una dirección es de herencia fallida. En la otra se multiplica $Kp^2/n$ por el volumen malo a $2n$. En primera media el precio es $C_\alpha K\ell^\alpha q n^{5/2} M^{-5/3}$ y
$$
 \sqrt q\,n^{5/2} M^{-5/3}\lesssim M^{35/24-5/3}=M^{-5/24}.
$$
El residuo final es $\le K q/n_*\lesssim K\sqrt q$. Se suman las raíces de costos duales mediante [05, (2)], la norma de la martingala y los costos en primera media. Hay $O(\log\ell)$ escalas. Con $0<\alpha<\epsilon$ y §2.1 queda [18, (1)] en todo el intervalo declarado, incluido $C\ell^6$. El margen de $J$ es esencial en esta prueba.

## 3. [20] y la mejora del error de pisos

### 3.1. Separación ponderada por la omisión

Aquí $M\ge\ell^{1+c}$ es de grado polinómico arbitrario y $i$ tiene márgenes $\ge c_0 M$. Para $H$ que crece como potencia y $H\le w_M\ell^{-\rho}$, el caso $H<\ell$ sigue de [04, (P)] con $(\sqrt H/s_M)^4\le M^{-4/3}\le1/\ell$. La demostración de (P) usa (MC3) en el corredor del máximo privado, la brecha cúbica en malla determinista y los dos cocientes de tres puentes. Su validez en estos tamaños sólo exige $H\ll w_M$ con margen de potencia. Ese paso de [04] es anterior a la restricción de tamaños de [04, (CI)]. Una brecha pequeña en el propio $s$, en cualquiera de los dos lados, implica fallo de separación al aumentar el umbral.

Para $H\ge\ell$ un fallo da una brecha $\le K\sqrt H$ a tiempo determinista de una malla de paso $H$ en un corredor de largo $K w_M$, por (MC3) tanto para la cuerda como para la aproximación al sitio de malla. Se usa la copia de las $2n_0+1$ filas centradas en $i$. En cada cara orientada desde el extremo físico se reemplazan sus últimas $n_0$ filas. La brecha en una cara significa por Greene dos cadenas disjuntas en marcas de peso total $\ge2L-K\sqrt H$, luego cada una tiene déficit $\le K\sqrt H$. Con $h_0=\lceil\Lambda^B(n_0+\sqrt H/D)\rceil$, se tiene $n_0\le h_0=o(M)$ y
$$
 h_0^{-2/3}\big(\Lambda+K\sqrt H/s_{h_0}\big)
 \lesssim \Lambda h_0^{-2/3}+\frac{K\sqrt H}{D h_0}=o(1)
$$
al fijar $B$ tras el umbral. [08, (2)] se puede aplicar en las últimas $h_0$ filas. Las duraciones $v_j$ de las últimas $n_0$ quedan acotadas por $C\ell h_0$.

Al conservar los dos prefijos y asignar a cada cola una fila nueva distinta de esas $n_0$, la disjunción en marcas se preserva. Se admiten saltos de filas en el libre. La cota simultánea por fila en todo intervalo de duración $v$ es $v+O(K(1+\sqrt v))$. En cada cola antigua se suman las duraciones de su partición, con suma $v_j$. Los $n_0$ errores se absorben en un polilogaritmo por $1+\sqrt{\ell h_0}$. En cada nueva cola sirve la cota inferior en una fila. La pérdida conjunta es
$$
 K(1+\sqrt{\ell h_0})\le K'(D+\sqrt{D\sqrt H})\lesssim K'\sqrt H .
$$
Para el libre de la copia se hace la comparación inversa con una única geodésica y [08, (2)] a $n_0$, con pérdida $KD$. Así se conserva una brecha de orden $K'\sqrt H$ en **el mismo tiempo** de malla. Las regularidades de las dos realizaciones se exigieron antes de inferir esa necesidad.

En la copia se une sobre los tiempos deterministas de las dos caras, a costo $K(w_M/H)(\sqrt H/s_M)^3=K\sqrt H/s_M$ por [113, (2)]. En el original la omisión implica el ensayo de [01, §§2, 5]. Los márgenes dan espacio para las dos vecinas de cada celda de lista. El salto que cruza $i$ exige dos gradientes a cada lado de la llegada, con umbrales constantes tras el reinicio. La estimación de gradientes de la auditoría de ahorro, §2, usa $n\asymp n_0$ y horizontes de orden $n_0\lambda$, de modo que el precio por unidad temporal bajo Mecke es $K/\ell^2$. La lista exterior de $Z$ celdas da ventanas de longitud $K\lambda$. El precio condicional del ensayo es por ello $\le K Z/\ell$. Tiene importancia usar el ensayo ampliado, sin el evento de regularidad que permitió deducirlo.

Fijado el exterior común, este ensayo y la brecha de copia son independientes. Se trunca $Z$ en $\ell^{\epsilon/2}$ pagando las colas por momentos arbitrarios de [01, §2] y se integra la probabilidad de copia con el tope determinista. Esto prueba [20, (1)] y también (4), con umbrales polilogarítmicos arbitrarios prefijados. No se condicionó una probabilidad de brecha en tiempo determinista al máximo privado.

### 3.2. Retorno conservando la brecha

En [20, (5)] sean $a\le W\le w_m\ell^{-\rho}$ con $a$ al menos de potencia positiva, $\ell\le m\le c_0 M/10$. En la región futura se eleva $C$ en la orientación de crecimiento inversa, y en la pasada se eleva $A$. Se fija una celda determinista de $s$ de largo $a/4$, con las dos vecinas. En el reparto binomial de [08, §4] se conservan los saltos centrales y el piso, con ambas caras independientes y la fila privada fija. Fuera de los fallos de (MC3), el total de las vecinas es comparable con $a$ y el desequilibrio es $\le K_0\sqrt a$. Hay $\gtrsim\sqrt a/(1+K_0)$ desplazamientos enteros positivos de tamaño $\le\sqrt a$ con peso comparable. El piso sólo favorece el aumento.

Un incremento $d$ eleva el máximo privado en $d$, mantiene su último cruce $s$ y sólo puede contraer el conjunto de cruces óptimos. Una visita con primera y última marcas $x\le y$ en $i$ tiene peso máximo $A(x-)+N_i[x,y]+C(y)$. Por ello gana a lo sumo $d$. Se mantienen tanto la desigualdad débil de las pasadas como la unidad estricta de las futuras de [04, §2, (V)]. Se conserva $O_i$. La primera línea de la cara modificada sube en $d$ en $s$, con la segunda fija. La brecha de la imagen sigue siendo $\le K'\sqrt W$. Es importante formular el evento en el propio $s$ antes de hacer este cambio.

Se amplían los candidatos lejanos a todos los exteriores del triple en el sentido pertinente. Para una visita futura se exige allí la última marca y para una pasada la primera. El máximo correspondiente queda fijo al variar el reparto. También queda fijo el de los cruces privados lejanos. En la fuente con $s$ en la central, su máximo privado central es afín de pendiente uno en el índice de reparto. Una altura fija de esos competidores debe quedar entre ese máximo menos $u$ y el máximo, por la omisión. Hay a lo sumo $\lfloor u\rfloor+1$ índices por tipo. Se compara la suma de esos pesos con las imágenes de un índice regular de peso máximo. Se suman las celdas disjuntas en la imagen, identificadas por su $s$ conservado. Para $u\ge\sqrt a$ basta inclusión directa. El resultado es
$$
 \Pr(O_i,\mathcal R(a,u),G_i(W))
 \le C_\alpha\ell^\alpha\,\frac{(u+1)\sqrt W}
                   {\ell s_M\sqrt a}+O_A(\ell^{-A}).
$$
Aquí se aplica (4) en la ley de perfiles de imagen sin exigir en ella la regularidad de los originales. El procedimiento no requiere preservar los relojes interiores de la cara modificada.

### 3.3. Elección conjunta, test de prefijo y costo por fila

Tomo $m$ entero en el intervalo anterior y la malla de [20, §2] de raíces entre $\ell^\rho$ y $s_m\ell^{-\rho}$, con cocientes $\le\ell^{2\rho}$. Basta $0<\rho<1/10$ suficientemente pequeño según la pérdida final. Como $s_m\gtrsim\ell^{5/6}$, la malla es no vacía y de longitud acotada según $\rho$ y el grado. Se cumple $H\le w_m\ell^{-2\rho}\le w_M\ell^{-2\rho}$ y $K\sqrt H\ll s_m$ con margen de potencia. La falta de espacio para el radio máximo se descarta por duración en las $M-1$ filas privadas y depende de $s$. Los pisos y los tests (T), (F) se deciden en $\mathcal D_H$ de [04, §3]. La tolerancia de (T) se fija por (MC3) y concentración de $N_i$. La de separación se fija después del costo de condicionar la supervivencia y el estado en [03, §3]. El corte polilogarítmico para el costo individual puede dominar todos los precios de inserción corta.

Se usa la desintegración de la auditoría de conteos, §§3.2–3.4. En la ley restringida a $O_i$ se marca la caída privada de $C$. Se fijan las medidas de marcas exteriores de $i$, sin fijar sus niveles acumulados tras recorrer la ventana. Los dos totales de los perfiles por mitad y los estados $I(H)$ están dados. **El total de $N_i$ por mitad permanece libre.** Las dos supervivencias y la continuación exterior se deciden por las transiciones con estados $I,J$, dando las dos leyes independientes de [03] con pisos. Para $W>H$ se reconstruye $\mathcal D_W$ desde $\mathcal D_H$ propagando $I$. Se elige el mayor radio válido y su indicador es medible en sus propios datos.

Para $l=i-1-m$ la inversión de [04, §3] no usa un valor especial de $m$. Las operaciones de ínfimo y supremo son no expansivas por separado. El residuo completo $G_l$ tiene error $\le2 B_H$ en la comparación con la cuerda. Si (F) se cumple se descarta la ventana en la inversión y en el test de último cruce de $l$. Por herencia se conoce el prefijo canónico, incluidos sus relojes. Un test $Y_i$ acotado leído hasta $l$ se extiende a los datos por su valor común en la parte regular de cada fibra, con cero si esa parte tiene masa nula. Si se admiten relojes más allá del intervalo físico, se pueden revelar sus restricciones exteriores independientes. El costo de sustituir el test se paga en la ley original. No se impone regularidad adicional a los puentes al promediar.

Al fallar (F) a radio $W$, la duplicación de [04, §3] da dos cadenas de déficit $\le b_W=K\sqrt W$ disjuntas en la banda central de las últimas $m$ filas anteriores. Los márgenes para (Sep) y [08, (4)] son de orden $m$, aun cuando $m$ sea una fracción fija de $M$. Se tiene (R2) con costo $K(b_W+1)\Pr(O_i)/s_m$. Para (R3) la ausencia de un ancla común a distancia $m/100$ a algún lado da un bloque sin coincidencias a ese lado y se paga $K(u+1)\Pr(O_i)/s_m$, olvidando el fallo de (F). Si hay dos anclas próximas, la sustitución del arco entre ellas puede verificarse en esa vecindad. En $O_i$, $s$ es la primera marca canónica de la cara superior y es visible allí. El indicador de omisión y sustitución con retorno es un costo leído en una sola cara de los cortes del ensayo de disjunción lejano. Su media está acotada por (R1), pues se puede completar el tramo con la canónica. Queda, salvo fallo de potencia arbitraria,
$$
 K\,\frac{u+1}{s_m}\left(1+\frac{b_W}{\sqrt a}\right)\Pr(O_i).
$$
En lo que sigue se usa con $u+1\le 3\sqrt H$ o polilogarítmico y $a\le H$, con holgura respecto de $s_m$ y $w_m$ respectivamente.

Verifiqué la contabilidad de errores de [04, §5] con ese nuevo selector. En los datos de radio elegido se quitan y reponen los pisos a costo de potencia arbitraria por [03, §3], pues $I(H)\le K\min(\sqrt H,D)$ por (T). Se aplica [03, (8)] a los umbrales de cola $R$ en el pasado y $R-1$ en el futuro, usando uno para umbral cero. El producto principal sumado es $\kappa_D$ por [03, (7)]. Para reemplazar el factor de elección por una condición necesaria del fallo del siguiente radio se vuelve a la ley física tras la comparación condicional. No se calcula un puente condicionado a una rival de retorno.

* En el máximo, el error $K/\sqrt H$ lleva el factor $\Pr(O_i)$. Para $j=J(H)\le u$ hay un retorno $\mathcal R(H/2,u+1)$ salvo falta de marca en la segunda mitad. Si $I(H)=0$ sirve el cruce privado y si $I(H)>0$ el intervalo que logra el máximo contiene la última marca hasta $H$. El fallo de marca cuesta $\le e^{-H/2}$ antes de restringir a $O_i$, pues $s$ es privado. Sumando (R1) en niveles diádicos de $1+j$ hasta $\sqrt H$ se paga también $K\Pr(O_i)/\sqrt H$ para el error $K/(1+j)$. Al excluir prefijos largos y al pasar al horizonte físico hay retornos de tolerancia polilogarítmica a distancia $\gtrsim H/\Lambda^{C_2}$ y $\ge H$, respectivamente. Es la última subida con $I=0$, $P-Q$ igual al umbral, y la visita lejana que altera el mínimo en (V). Se pagan igual por (R1).
* Si $W$ es el radio siguiente y falla (F), se usa (R2) para el primer error y para $j>\sqrt H$. Para los niveles de $1+j$ y los dos retornos restantes se usa (R3). Resulta $K(1+\sqrt{W/H})\Pr(O_i)/s_m$.
* Si a $W$ falla la separación, (4) de [20] paga $\le C_\alpha K\ell^\alpha\sqrt{W/H}/(\ell s_M)$ para el primer error y $j>\sqrt H$. Para $1+j$ de tamaño $u\le 2\sqrt H$ se divide el precio de (5) con $a=H/2$ y tolerancia $O(u)$ por $u$. Da el mismo precio por nivel. En los otros retornos se toma $a$ entre $H/(10\Lambda^{C_2})$ y $H$ ajustando constantes, y se absorben los polilogaritmos. Todos estos $a$ crecen como potencia. Es aquí donde la sola estimación (1) de [20] no bastaría.
* Si ningún radio pasa, se paga el fallo del mínimo por (R2) o [20, (4)], con costo por fila $\le C_\alpha K\ell^{\alpha+\rho}/(\ell s_m)$.

En todos los casos se absorbe el número de niveles y umbrales en $K$, las excepciones por momentos de marcas y la cola de $q_R^\mu$ por su cota exponencial. Usando $\Pr(O_i)\le K/\ell$, $s_m\le s_M$ y $\sqrt{W/H}\le\ell^{2\rho}$ se obtiene, para cada $\epsilon>0$ y $\alpha+2\rho<\epsilon$,
$$
 \left|\mathbb E[(c_i-\kappa_D{\bf1}_{O_i})Y_i]\right|
 \le C_\epsilon\ell^\epsilon/(\ell s_m).
$$
Esto prueba la precisión por fila de [20, (3)] sin recurrir al cierre de Taylor de [04, §6].

### 3.4. Localización y centro de la diferencia

En [20, (6)] basta $M\ge\ell$, $u\ge\ell$, márgenes fijos y al menos $2u$ a cada lado de $i$. La probabilidad de omisión sigue disponible por [08, §5]. El tope común $K_*=\log^{200}(2+\ell)$ domina $c_i$ salvo excepción arbitraria. La inserción a distancia temporal $O(\Lambda)$ sacrifica a lo sumo $O(\Lambda^{12})$ filas por [08, (2)] y $O(\Lambda)$ marcas por fila. La fila vacía se paga como excepción. Si ambas marcas comunes de encuadre con un óptimo individual quedan en radio $u$, el injerto entre ellas tiene costo exactamente $c_i$ por optimalidad y sustitución. Si falta alguna, en el lado pertinente se pueden tomar las filas a distancias entre $u/3$ y $2u/3$. Allí hay dos tramos sin coincidencias y de déficit polilogarítmico. Por (Sep) y [08, (4)] con peso la omisión en la cara conservada se paga $K\Pr(O_i)/s_u$. Esto da (6) por fila, incluido el tope.

Para $W_{i,h}=\widehat c_i^{\,h}-\widehat c_i^{\,h/2}$ el signo es no positivo por inclusión de candidatos. El costo se lee en $[i-h,i+h]$, dentro de las $3h$ filas de lectura, y la regla es independiente de $\lambda$. En las celdas de la banda de $9h$, la recursión (TRm) mantiene $>2h$ de margen para aplicar (6) en los vértices. La coincidencia en las marcas de encuadre conserva el valor exacto. Así se verifica [12, (G)] con $g_h=1/(\ell s_h)$, en todas las alturas diádicas hasta $h_*\le\ell^{150}$. Se fija la precisión de [12, (3)] en $200$ antes de elegir el horizonte, suficientemente grande también para las alturas auxiliares. Para $\varphi_r=-\sum z_h$ la suma geométrica de $g_h$ da la primera de [20, (7)]. Para la segunda se suma $\ell g_h h^{1/3}=\ell^{-1/2}$ sobre $O(\log\ell)$ radios. El residuo $\ell^{1-200}O(\log\ell)$ se absorbe en $\ell^{-100}$.

La regularidad de $\kappa_D$ en [20, (2)] se sigue de [03, (5)]. Para $t\ge1$ la primera derivada en módulo tiene cota $C(t^{-2}+(\mu-1)^2/t)$. En $[1,\ell^{2A_0+4}]$ es integrable con costo $O_{A_0}(1+\log\ell)$ y la cola sin derivar cuesta $O(\ell^{-A_0-2})$. Se usa $|\mu-\mu'|\le C\ell^{-1/2}\Delta$ con $\Delta=|\lambda-\lambda'|/\ell$. La raíz de [03, (7)] es simple y el denominador está separado de cero. Además $|\kappa_D-\kappa|\le C\ell^{-1/2}$ por [03, (13)].

Para [20, (8)] se tiene $r\ell^\gamma\le m\le c_0M/10$, $M\le2\ell^{120}$. El mayor $h'\le m/100$ de la lista existe para $\ell$ grande, es comparable con $m$ y queda por debajo de $h_*$. La identidad de [20, §3] tiene el signo correcto. En efecto $-\sum_{h\le h'}W_{i,h}=\widehat c_i^{\,r}-\widehat c_i^{\,h'}$ y las medias con signo positivo suman $-\varphi_r$. El costo $c_i-\kappa_D{\bf1}_{O_i}$ tiene la cota por fila de §3.3. La discrepancia en $h'$ se cobra por (6) y la cola de $z_h$ por [12, (1)].

En $h\le m\ell^{-\gamma'}$, $0<\gamma'<\gamma/2$, el inicio de la banda tiene $f=i-1-(9/2)h+O(1)$ filas previas. Sus dos márgenes son de proporción fija. El retardo $\lfloor m/2\rfloor$ es $\le f/2$, $\ge h\ell^{\gamma'/2}$ y deja $f-\lfloor m/2\rfloor\ge i-1-m$. Por [12, (2)] cada término centrado cuesta $\le C_\alpha\ell^\alpha/(\ell s_m)$ contra el test. Los restantes $h\le h'$ tienen $s_h\ge s_m\ell^{-\gamma'/3}$ y se pagan con (6) y [12, (1)]. Eligiendo $\alpha+\gamma'/3<\epsilon$ con margen, la suma sigue costando $C_\epsilon\ell^\epsilon/(\ell s_m)$ por fila. Sólo se telescopó en el producto contra un test de prefijo. No se necesita una cota física simultánea de la suma de módulos de las discrepancias.

## 4. [21] y el paso a tiras en una madre elegida

### 4.1. Variación en la pendiente y media determinista

En una tira de $u$ filas de la canónica de una caja de pendiente $\lambda$ usamos $A(J;\lambda)$ y $Z(J;\lambda)$ con la definición de [21, §1]. Para $u$ que crece como potencia se tiene $|V_J-\lambda u|\le K\ell u^{2/3}$ por duración. Si $\Delta\le K u^{-1/3}$, el cambio de $A$ al variar la referencia sobre los mismos cortes se acota por $K q_u u^{-2/3}$. Se comparan las dos tangentes con $p(V_J/u)$ mediante $|p''|\le C\ell^{-3}$. En $Z$ no cambia la regla de radio $r$. Por [20, (2), (7)] con $A_0=100$ y [112, (2)] el cambio cuesta a lo sumo
$$
 C_\alpha K\ell^\alpha\big(1+q_u\ell^{-1/2}u^{-1/3}\big).
$$
Se usó $u\le\ell^6$ para los residuos. Los cocientes de $q_u u^{-2/3}$ y $q_u/s_u$ por $\sqrt{q_u}$ son $u^{-1/6}/\sqrt\ell$ y $u^{1/6}/\ell$, ambos acotados. Para $u$ inferior al umbral logarítmico de duración se puede tomar un intervalo ampliado a ese umbral o la madre si es más corta. Da $V_J\le K\ell$.

Fíjense $0<\eta<\min(1/100,\epsilon/2)$, $0<d_0<\eta/100$, $0<\delta<d_0/10$ y $r=2^{\lceil(1+\delta)\log_2\ell\rceil}$. Supuesta la cota simultánea hasta longitud $u_0$ con pérdida $\eta$, para $\ell^{1+d_0}\le u\le u_0\le\ell^6$ se usa aquí una raíz **determinista** con $u\ge M/2$, márgenes $\ge c_0M$. En particular $u\le M\le2\ell^6$. La primera media de $|A|$ está cubierta por [18, (1)].

Para los sumandos $X_i$ de $Z$ se tiene $|X_i|\le K{\bf1}_{O_i}+C/\ell$ por (7) de [20], eligiendo una pérdida pequeña allí. La suma de sus dos primeros momentos absolutos cuesta $K q_u$. Pongo $a=\ell^{2\eta/3}B(u)$ y $\Phi(x)=\sqrt{a^2+x^2}$. Taylor y $\|\Phi''\|_\infty\le1/a$ cuestan $a+Kq_u/a$ además de los términos de primer orden. La identidad con los retardos diádicos $k<u$ de [21, §3] telescopa $\Phi'(P_{i-1})$, porque los prefijos vacíos tienen suma cero. Cada factor $T_{i,k}$ se recorta deterministamente en módulo $C\ell^\eta B(k)/a$. El tramo que forma la diferencia de prefijos tiene a lo sumo $k$ filas, con los mismos márgenes de lectura en la raíz. Basta la hipótesis simultánea anterior para pagar la excepción del recorte, sin multiplicar el test por su indicador.

Para $k\ge\ell^{1+2\delta}$, $m=\lfloor c_1 k\rfloor$ con $c_1$ pequeño según $c_0$ cumple $r\ell^{\delta/2}\le m\le c_0M/10$. Con índices de la raíz, $i-k+r\le i-1-m$, también si un prefijo queda vacío. [20, (8)] es aplicable al recorte dividido por su cota y da precio total a ese $k$ de $C_\alpha\ell^{\eta+\alpha}(q_u/a) B(k)/s_k$. Hasta $\ell^6$, $B(k)/s_k\le2$. Para los menores se usa $B(k)\le2\ell^\delta$ y la primera media de módulo. Tras la suma diádica y usando $q_u\le B(u)^2$, el costo de primer orden queda en
$$
 C_\alpha K\ell^{\eta/3+\max(\alpha,\delta)}B(u).
$$
Con $\alpha<d_0$ tanto éste como $a+K q_u/a$ caben en la potencia $3\eta/4$ de [21, (5)].

### 4.2. Transferencia y margen de inducción

Para [21, (6)] se fija $\lambda_0$. En el soporte $J$ ampliado en $r$ filas se leen las marcas, los costos y el primer salto recogido en filas posteriores a cada borde. Su instante por la izquierda da el último cruce. Ante falta de marca se toma cero para $A$ en la regla de transferencia. Por [08, (2)] una franja de $r$ filas sin marca recogida es imposible en el acierto, pues admitiría una subfranja de duración cero. Las excepciones se pagan por el tamaño polinómico de la ventana y el tope de los costos. Los supremos son medibles por la partición finita en lados de marcas y las expresiones afines de los tiempos en cada pieza.

En cada recorte de (TRm) el soporte está estrictamente dentro de los dos bordes ensayados, con márgenes restantes $\gg r$. Se conserva $u\ge M'/2$ para la altura recortada. La coincidencia entre encuentros conserva **ambos tiempos** que definen $V_J$. Al faltar un encuentro se conserva la misma lectura por herencia y se olvida la localización antes de usar la independencia del ensayo ampliado en las filas retiradas. El precio de contracción tras unir sobre piezas de un solo borde es $K(\Lambda^{-B})^{1/8}$ por [07, (B3)], con potencia logarítmica independiente de $B$. Se fija $B$ para contraer y se usan $O(\Lambda)$ pasos. El costo de vértices es polilogarítmico. Allí la referencia cambia en $\Delta\le K M^{-1/3}$ con $M\asymp u$, cubierta por §4.1. Se absorbe la pérdida en la diferencia entre $3\eta/4$ y $4\eta/5$. No se ha usado [18, (1)] en una caja con extremos seleccionados.

La base hasta $\ell^{1+3d_0}$ usa $N_J\le K(1+q_u)$ por [112], la duración de §4.1 y la cota de $X_i$. Basta $1+q_u\lesssim\ell^{3d_0/2}B(u)$. En el paso $u_0<u\le\min(\ell^{d_0}u_0,\ell^6)$, los $b_0=\lceil2\ell^{d_0}\rceil$ grupos equilibrados tienen $\ell^{1+d_0}\le u_i\le u_0$ para $\ell$ grande. Vale $B(u_i)\lesssim b_0^{-1/2}B(u)$ y las dos piezas externas cuestan $o(\ell^\eta B(u))$ por la hipótesis anterior en la madre verdadera. Para $A$ sirven incluso las puntas físicas. En $Z$ se piden los márgenes $r$ desde el enunciado.

En cada interior la altura ampliada es $M_i=u_i+2\lfloor u_i/4\rfloor$, con $u_i\ge M_i/2$ y márgenes de proporción fija. Se fija la entrada a la tira redondeada a entero y la pendiente de madre redondeada a paso $\ell^{-P-3}$ para un grado dominante $P$. En la misma canónica el cambio de $A$ al variar la pendiente usa la derivada de $p(\lambda)u+p'(\lambda)(V_J-\lambda u)$, igual a $p''(\lambda)(V_J-\lambda u)$. En $Z$ se usan [20, (2), (7)]. Sumando sobre los grupos se tiene $V_J\le K\ell u$, $N_J\le u$ y $u\le\ell^6$ para los residuos de exponente $100$. El costo de redondeo es $o(1)$, también para cada grupo.

Los prefijos hasta cada entrada interior dan un radio $K w_u$, y la duración de la ampliación da $K w_{u_i}$ para la salida una vez cubierta la entrada. Son $\le K b_0^{2/3}$ pares de celdas deterministas por grupo. La canónica verdadera se restringe entre los cortes de ampliación por herencia. Para los datos redondeados fijos, en cada grupo el máximo de los supremos de (6) se recorta en $C_1\ell^\eta B(u_i)$. Este tope domina los valores efectivos en el acierto de la hipótesis anterior y el redondeo. La suma de medias dividida por $\ell^\eta B(u)$ es
$$
 O\big(K\ell^{5d_0/3-\eta/5}\big)=o(1).
$$
En cada clase módulo tres las filas de las ampliaciones son disjuntas. Con tope común $C'\ell^\eta b_0^{-1/2}B(u)$, el argumento exponencial de [13, §3] da $\exp(-c b_0^{1/2})$ para el umbral $\ell^\eta B(u)/6$. Se une sobre los datos redondeados y posiciones polinómicamente numerosas antes de seleccionar la tira. Las duraciones se suman exactamente en los cortes de la madre. Esto cierra (1) en un número finito de pasos, ajustando previamente las ventanas y compactos. Ninguna cota de primera media en ese paso necesita una raíz mayor que $2\ell^6$, aunque la madre de la tira tenga grado arbitrario.

Al combinar $Z+\kappa_D A$ aparece $\kappa_D p'$. Sustituirlo por $d=\kappa p'$ cuesta $K(1+q_u/s_u)\le K B(u)$, pues $|\kappa_D-\kappa|\lesssim\ell^{-1/2}$. Éste es [21, (2)]. Por otro lado, en $a_r=\kappa p+(\kappa_D-\kappa)p+\varphi_r$ la primera pieza admite Taylor con derivada $d$. Para la segunda se acota el cambio de cada factor por separado con [20, (2)], $p=O(1/\ell)$ y $|p'|=O(\ell^{-2})$. La última usa [20, (7)]. Así sale [21, (8)] con el residuo $\ell^{-10}$ y cualquier pérdida de potencia.

## 5. Raíz auxiliar y cierre de la interfaz

En $M=M_0=\lceil\ell^{120}\rceil$ uso $J$ mitad central y detengo el cálculo de §2 en el mayor $n_*\le M^{1/3}$ de la lista. Sigue dentro del rango $n\le C M^{5/12}$ para las comparaciones espaciales, las imágenes del pivote y la cuenta de paredes. La cantidad $np$ puede ser grande, por lo que se emplea la serie completa de §2.4. Sin usar el límite de tamaño del enunciado de [18], antes de comparar el término final con $\sqrt q$, el error en primera media de $N_J-p|J|$ queda acotado por
$$
 C_\alpha K\ell^\alpha\big(
  1+\sqrt q+q\ell^2 M^{-5/3}+q M^{-5/6}
                    +q M^{-1/3}\big).
$$
El último término incluye el residuo $q/n_*$ y la corrección de duración acotada directamente. Dividido por $|J|$, el término dominante es $O(K\ell^{-41+\alpha})$, y $\sqrt q/M=O(\ell^{-60-1/2})$. Con $\alpha<1$ resulta el error $\le\ell^{-37}$ para la media por fila de esa mitad.

Para una sola fila con márgenes fijos, el indicador de omisión en el centro de la banda de $9\lceil\ell\rceil$ satisface [12, (G)] con $g=1/\ell$ por [08, (6)]. Se toma un retardo fracción pequeña de $M_0$ admisible a la vez en esa fila y en la mitad central. Con test uno [12, (2)] las probabilidades difieren del mismo número en a lo sumo $C_\alpha\ell^{\alpha-1}(\lceil\ell\rceil/M_0)^{1/3}=O(\ell^{-40-2/3+\alpha})$. Comparar con el promedio da [21, (7)]. Con tal retardo, la versión por fila de §3.4 para test uno tiene error $O(\ell^{-41-1/2+\alpha})$. Se cumple $M_0\le2\ell^{120}$, $m\gg r$ con margen de potencia y $m/100<h_*$. Por acotación de $\kappa_D$ se obtiene [21, (3)] con error menor que $\ell^{-30}$.

Finalmente, los tres usos críticos en [23] quedan cubiertos.

1. En §2 se usa $r$ diádico con el mismo tope y exigencia de visita en $F$ de [10, (7)] y en [21]. Los vértices de [10, (11)] tienen altura comparable con $r$, con $\ell^{1+c}\le r\le\ell^{3/2}$ para $0<c<\delta$ y $\delta$ suficientemente pequeño. Este redondeo admite las mismas estimaciones de [10, §3]. Fuera de la excepción el tope $\ell^\delta q_r$ no actúa por [06, (3)] y [112, (2)] con pérdidas suficientemente pequeñas.
2. En la raíz auxiliar de §3 el bloque central de tamaño $R\le\ell^6$ cumple los márgenes de [21, (3)]. El error por fila multiplicado por $\ell$ es $\le\ell^{-29}$ en [23, (7)]. [21, (8)] se aplica con esa misma $a_r$. Las medias de las otras reglas de [23] tienen sus propios horizontes de [12], fijados antes de usar [13]. Ninguna dependencia auxiliar sobrevive en la definición de $v_R$.
3. En §4 se usa [21, (2)] hasta $u=nR\le\ell^6$ con margen $R\ge r$ en la madre. El término lineal conserva el recorrido entero de esa tira. La aproximación por $a_r$ y las demás medias se elimina en [23, (7)] a costo $q_u\ell^{-22}\le\ell^{-17}$.

Estas verificaciones son válidas tanto para $R=2^{\lfloor(8/3)\log_2\ell\rfloor}$ como para los exponentes ordinarios de [23]. La reducción posterior al apoyo físico y a las cajas con extremos móviles se examina por separado en [revisión 115](revision_115.md). La cadena verificada aquí no presupone la pendiente del apoyo, una cota de visitas a escalas superiores a la ya disponible ni una ley condicional estacionaria en una caja elegida.
