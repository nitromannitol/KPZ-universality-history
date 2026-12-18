# Revisión adversarial de la jerarquía afín de costos completos

**13 de diciembre de 2026.** Revisé [23](23_jerarquia_afin.md), SHA256 06abc5cdc98b63cda076c79b49cce97ecacbecd8ad809b1bff0a27909db0ba83. Las fórmulas sin prefijo son las de esa versión.

**Dictamen favorable a (2)–(7) bajo las hipótesis de §1.** El arranque en $P=3$ usa el módulo débil y los intervalos de [16, (1)](16_dos_etapas.md). Para $3<P<6$ se necesita (1) con (A) hasta $R$ como hipótesis previa. Verifiqué en particular que sólo se usa [22, (8)](22_visitas_afines.md) en alturas de padres $H\ge\ell^{1+c_1}$ con $c_1>0$ fijo, restricción sustancial según [revisión de 22, §1](revision_22.md). La comparación de los centros en la auxiliar da el error de (2) por cancelación en una tira de tamaño $\asymp M_0$. La concentración de (4) sólo se usa en tiras de tamaño $\le\ell^6$. El resultado bilateral se mantiene hasta $R$. Por encima de $R$, (5) es el signo alto del costo total.

Tomo como insumos las cotas de [08, (2), (5)](08_geometria_minima.md), [10, (7), (11)](10_cortes_canonicos.md), [12, §1](12_reinsercion.md), [13, §1](13_sumas_canonicas.md), [14, (7)](14_separacion_visitas.md), [21, (2), (3), (8)](21_sumas_con_duracion.md), [22, §§1 y 4] y la transferencia de [02, §2](02_induccion_cajas.md) con [07, (B3)](07_tres_brazos.md). Verifiqué sus alcances en esta deducción. Para [21] véase también la [revisión de sus dos sumas y la media auxiliar](revision_21.md).

**Versiones de entrada.** En la segunda lectura de [21] d0b31862d180 y [22] 4ca7ad5cab8a se conservan los rangos usados. En [22, §1] ahora se pide que el centro determinista sea boreliano y en [22, §4] se exige desde el inicio $H\ge\ell^{1+c_1}$. Entiendo [23, §1] con el requisito boreliano incluido al remitir a [22]. Lo cumplen todos los centros físicos aquí usados.

## 1. Ley, parámetros y lectura de los puntajes

Las filas de la ventana son de Poisson independientes de tasa uno. La pendiente es la duración por fila. Todas las pendientes divididas por $\ell$ se toman en compactos positivos ampliables por factores fijos. Se usan los dos límites laterales y la canónica inferior de últimos cruces. La altura de la madre y la longitud de tiempo de la ventana admiten cualquier grado polinómico prefijado. En particular el grado ha de cubrir los tiempos de orden $\ell^{121}$ para la auxiliar. Las excepciones de las estimaciones simultáneas se toman de potencia arbitraria antes de la selección de cajas y de integrar variables acotadas por potencias. Escribo $K$ para factores polilogarítmicos.

Para cualquier precisión final $\epsilon>0$ se puede fijar primero $\alpha<\min(1/20,\epsilon/8)$ y después $\delta<\alpha/10$ suficientemente pequeño para [21, (2)] con pérdida $\alpha$. Ambos exponentes son fijos. Con
$$
 \ell^{1+\delta}\le r<2\ell^{1+\delta},\qquad
 \ell^P/2<R\le\ell^P ,
$$
se tienen $r\mid R$, $R\gg4r$, $r\le\ell^{3/2}$ y $q_r\asymp\ell^\delta$. Cuando [12, (G)] pida una pérdida $\epsilon'>0$ arbitrariamente pequeña se podrán reducir las pérdidas internas de su demostración **sin cambiar** $\delta$, los topes ni las reglas físicas.

Para cada frontera interior $f$ del bloque de altura $h$, incluida la central cuando se la impone, se busca la primera marca recogida en filas $f+1,\ldots,f+h$. Su límite izquierdo fija el último cruce, pues un cruce anterior podría posponerse hasta allí sin perder marcas. Varios cruces consecutivos pueden caer en ese mismo lado. Los extremos físicos de la madre siguen siendo prescritos. Todas las búsquedas del bloque se hacen en sus $3h$ filas de lectura. Si alguna falla se usa el puntaje cero. En una caja comparable $h$ filas seguidas sin marcas recogidas permitirían completar una franja interior de altura comparable con duración cero, en contradicción con [08, (2)] en la canónica. Esa misma cota descarta la duración nula de la banda de $9h$ con fallo de potencia arbitraria. Es suficiente para conciliar con la convención cero de [12] en la banda de duración nula.

En la hoja, el costo $\widehat c_i^{\,r}$ de [20, §3](20_pisos_y_costos.md) exige una visita de $i$ entre dos marcas conservadas, de filas estrictamente menor y mayor a distancia $\le r$. Se toma cero si $i$ está visitada y $K_*=(\log(2+\ell))^{200}$ si no hay candidato viable. La convención para el candidato individual es distinta de la de una búsqueda fallida para leer los cortes de $F$. El tope $K_*$ sirve en [10, §3]. En la inserción de [01, §5](01_dos_omisiones.md) basta una marca a distancia temporal $O(\Lambda)$, con $O(\Lambda^{12})$ filas afectadas por [08, (2)] y $O(\Lambda)$ marcas por fila. Para cada grado y potencia de excepción fijados, $K_*$ domina ese costo para $\ell$ grande. La prueba de [10, (9)–(11)] sólo utiliza $M\asymp r$ en los vértices, márgenes mayores que $c'r$ con $c'>1$ y $\ell^{1+c}\le r\le\ell^{3/2}$ para $0<c<\delta$. Los mismos pasos valen con el redondeo diádico de $r$, como se ve también en [revisión de 10, §§4–6](revision_10.md).

El puntaje de la hoja es
$$
 F=\left[D^\pi(r)-\sum_{i\text{ de la hoja}}\widehat c_i^{\,r}
   \right]_{-L_r}^{L_r},\qquad L_r=\ell^\delta q_r.
$$
En inviabilidad se satura en $L_r$ cuando se han leído los cruces. Por [06, (3)](06_puntaje_y_campo.md) en la caja de la hoja de pendiente comparable y [08, (5)] en la madre,
$$
 D^\pi(r)+\sum_{i\text{ de la hoja}}\widehat c_i^{\,r}
 \le C_\nu K_*\ell^\nu q_r < L_r
$$
en regularidad, tomando $\nu<\delta/2$. La misma cota del defecto se obtiene ya de (1). Esto elimina el recorte de $F$, sin pedir que cada $\widehat c_i^{\,r}$ coincida con el costo individual de la raíz. Se conserva **el mismo costo local** en [21] y en $F$. La primera media móvil (G) de esta regla es [10, (11)] para $g_r=q_r\ell^{-5/6}$ y el tope fijado.

En un bloque interno se calcula $X_h$ entre los cortes leídos, se recorta en $L_h=\ell^\delta B_h$ y se da cero en inviabilidad. Tanto $F$ como el incremento son funciones de las marcas recogidas y de los relojes entre las marcas que determinan los tramos dentro de la lectura. Si dos canónicas coinciden en ese soporte se preservan incluso las convenciones de fallo. Las reglas son invariantes por traslación temporal, no dependen de la pendiente y son conjuntamente medibles con los lados de los tiempos. Los supremos requeridos en celdas con centro fijo se reducen a las posibles posiciones de los extremos respecto de la palabra finita, incluidos ambos lados. Estas propiedades permiten usar recortes incluso al cambiar la madre.

## 2. Incrementos, referencia y arranque

En un padre $P'$ de altura $h$ y sus hijos $P_1,P_2$ de altura $h/2$, usamos las visitas completas y los tres cruces de la **misma** canónica de la raíz. En viabilidad
$$
 X_h=D^\pi(P_1)+D^\pi(P_2)-D^\pi(P')\ge0.
$$
Por sustitución el libre se suma en esos cruces. Imponer el cruce central restringe las cadenas de visitas, lo que da el signo. En cada una de las tres cajas de [22, (5)] la sustracción $C_\tau$ en todas las filas tiene duración fija, y
$$
 C_\tau(P_1,V_1)+C_\tau(P_2,V_2)=C_\tau(P',V_1+V_2)
$$
para un solo $\tau$. Así $X^\tau=X_h$, incluso con el convenio común de cero en inviabilidad. Elegir una referencia distinta en cada hijo invalidaría esta identidad. Cuando cambia la raíz determinista de un vértice al siguiente, se puede elegir de nuevo $\tau$ igual a la pendiente de **esa** raíz, común a sus tres cajas. De este modo $|\tau-\lambda|/\ell\le K M^{-1/3}$ se verifica con diferencia cero para la raíz de $M$ filas correspondiente.

**Con (A).** En [22] se toma $Y=P$, $H_*=R$. Para cada pérdida $\epsilon'$ de (G) elegir
$$
 0<\theta<\min\{1/100,(1-P/6)/20,\delta/4,\epsilon'/10\}.
$$
La cota (1) da (D) en todas las cajas de altura hasta $R$. El padre tiene $2r\le h\le R$, con $h\ge\ell^{1+c_1}$ para $c_1=\delta/2$. En la banda de $9h$ se conserva el padre en todos los recortes. La hipótesis sobre el tamaño se refiere al padre y sus subcajas, aun si la banda o su recorte tiene altura mayor que $R$. En cada vértice determinista [22, (8)] acota la esperanza del incremento ordinario por $C_{\theta,\nu}\ell^{2\theta+\nu}q_h/s_h$ para todo $\nu>0$. La versión (7) con el sumando uno no bastaría en todas las alturas de este árbol.

Para ver directamente el tope en la madre física de pendiente $\lambda$, si $A$ es cualquiera de las tres franjas de $a$ filas, [08, (2)] da $|\mu_A-\lambda|/\ell\le K a^{-1/3}$, $\mu_A=V_A/a$. Por (1), (A) y [22, (3)] se tiene sobre el evento simultáneo
$$
 D^\pi(A)=a v_0(\lambda)+d(\lambda)(V_A-\lambda a)
                    +O_\nu(K\ell^\nu B_a).
$$
En efecto $q_a\rho(K a^{-1/3})\le K' B_a$ para $a\le\ell^6$. Al restar se anulan las partes afines y queda $X_h\le C_\nu K\ell^\nu B_h<L_h$ eligiendo $\nu<\delta/2$. Esta cuenta verifica el uso de [22, (6)] sin extender la primera media a una raíz seleccionada.

**Arranque sin (A).** El centro $v_0=v^{(3)}$ de [16, §1] es exactamente el $v_R$ de [15, (1)](15_centro_canonicidad.md) con $P=3$. En particular (2) vale en este caso por identidad y la cota de tamaño de [15, (3)]. El término $q_u u^{-1/3}\le\sqrt{q_u}$ para $u\le\ell^3$ permite usar [16, (1)] con $e_u\le2B_u$ en todos los intervalos. Para los topes de los incrementos, se compara cada $a v_0(\mu_A)$ con $a v_0(\lambda)$ mediante el módulo débil de [15, (3)]. El precio $C_\nu K\ell^\nu q_a(a^{-1/3}+\ell^{-10})$ se absorbe en $C_\nu K\ell^\nu B_a$. Esto da $X_h<L_h$ por la misma cancelación de las partes proporcionales a la altura, sin usar (3) de [23].

Para la primera media se toma en [14] $H_*=R$, $\omega=\ell^{-10}$ y $B_u^{[14]}=\ell^\theta B_u$ en $\ell\le u\le R$. Las hipótesis (H), (V) vienen de [16, (1)] y [15, (3)]. Para (B),
$$
 q_u(u^{-1/3}+\ell^{-3/2})\le2\sqrt{q_u},
 \qquad B_u^{[14]}/s_u\le C\ell^{\theta-1/2}.
$$
Sirve $\chi=1/4$. Además $q_u\omega\le1$ y para $u\le4\ell$ el costo de cualquier intervalo es $O_\nu(\ell^\nu)$ por [16]. Con $\beta=1$, $0<\zeta<1/20$ y $h\ge 2r$, los términos pequeños de [14, (7)] dan
$$
 \ell^{-1+\zeta}+q_\ell/s_\ell
       =\ell^{-1+\zeta}+\ell^{-5/6}\lesssim q_h/s_h .
$$
Los márgenes proporcionales de las raíces en los vértices permiten también la cota de omisión por fila de [08, §5]. Las demás escalas suman $\le C\ell^{2\theta}q_h/s_h$ porque $B_u^2\lesssim q_u$ allí y $q_u/s_u$ crece como $u^{2/3}$. De este modo se alcanza el mismo precio a vértices con $\theta,\nu$ arbitrariamente pequeños. Este argumento usa la conclusión **para intervalos** de [16] en el arranque, más fuerte que el caso de visitas completas de (1).

**De los vértices a (G).** En ambos casos el puntaje local no negativo recortado está dominado en cada vértice por el incremento auténtico, pues coincide con su recorte cuando se leen los cruces y vale cero cuando falla una búsqueda. Se puede recortar hasta $\lceil\Lambda\rceil$ veces franjas de $\lfloor 3h/(8\lceil\Lambda\rceil)\rfloor$ filas de los bordes. Quedan márgenes $>2h$ desde el bloque, la lectura entera es interior y las pendientes en los vértices siguen comparables. Se aplica (TRm) como en [10, (11)], quitando la condición de localización antes de usar la independencia entre el ensayo de tres brazos del borde y el supremo en las filas restantes. El tope polinómico permite pagar los fallos arbitrarios, y $2\theta+\nu<\epsilon'$ con holgura absorbe el costo polilogarítmico. Se obtiene (G) con $g_h=q_h/s_h$ en ambos casos. No se condicionó [22, (8)] ni [14, (7)] a los encuentros ni al par aleatorio de extremos.

## 3. Topes, tamaños de primera media y horizonte

Si $h>r$, se cumplen
$$
 \frac{g_h}{L_h}
 \le \ell^{-\delta}\frac{h^{1/6}}{\ell},\qquad
 \frac{g_h L_h}{q_h}=\ell^\delta B_h/s_h
      \le C\ell^\delta,\qquad
 \frac{g_h h^{1/3}}{q_h}=\ell^{-1/2}
$$
porque $h\le\ell^6$. En la hoja,
$$
 \frac{g_r}{L_r}=\ell^{-5/6-\delta},\quad
 L_r\le2\ell^{2\delta},\quad
 \frac{g_r L_r}{q_r}\le2\ell^{2\delta-5/6},\quad
 \frac{g_r r^{1/3}}{q_r}\le 2^{1/3}\ell^{-1/2+\delta/3}.
$$
Esto prueba (6), con $g_h,L_h$ entre potencias fijas y $0<g_h\le L_h$ para $\ell$ grande. La identidad del último cociente para los nodos internos es también lo que da la ganancia en el módulo del centro.

Se fija el grado de las ventanas de interés, incluida la auxiliar, y un exponente $A_0>100$ que cumpla además la condición de [13, §1] para los grados de ventana, topes e inversos de $g_h$. **Antes** de usar las medias se toma el horizonte de [12, §§3 y 6] suficientemente grande para esa precisión y las cajas necesarias, también la de comparación de traslados. Se conserva para cada regla la misma anchura de la restricción oblicua en la ley de referencia, el mismo horizonte y los mismos topes en la auxiliar física, la comparación de pendientes y las tiras. Las constantes de excepción se ajustan después. Si se aumenta el grado de la ventana se puede repetir la comparación con otro horizonte suficientemente grande porque el centro final es la esperanza física de [15, (1)].

En (7), $z_r$ es la media de $F$ y $z_h$ para $h>r$ la del incremento recortado. Son diferentes de las medias de diferencias de radios usadas **dentro** de $\varphi_r$ en [20, §3]. Estas últimas mantienen la precisión y el horizonte propios de [20] en todas las apariciones de $a_r$. En particular el paso de [21, (2)] a madres de grado grande emplea [20, (8)] en sus cajas deterministas pequeñas y no exige recalcular $\varphi_r$.

## 4. Comparación de la media central en (2)

Considero el caso con (A). En la raíz auxiliar determinista de $M_0=\lceil\ell^{120}\rceil$ filas y duración $M_0\lambda$ sea $C_i=D_i^\pi(R)\wedge\ell^{10}$ para un bloque determinista de $R$ filas con márgenes $\ge M_0/5$. Definir una regla de $9R$ con lectura en las $3R$ centrales por §1, con tope $\ell^{10}$ en inviabilidad y cero si falla alguna búsqueda. El costo $C_i$ y el de esa regla coinciden salvo fallo de potencia arbitraria en la raíz y ambos están acotados. La regla satisface [12, (G)] con $g=\ell^{10}$ por el propio tope. La banda deja márgenes $\ge M_0/5-4R$, luego para $f$ las filas que la preceden,
$$
 R\ell\le m=\lfloor M_0/20\rfloor\le f/2 .
$$
Con test uno, [12, (2)] para cualquier par de esos bloques compara sus medias con una única media de la regla. De ahí, tomando pérdida uno,
$$
 |\mathbb E C_i-\mathbb E C_j|
 \le C\ell^{11}(R/M_0)^{1/3}+O_A(\ell^{-A})
 \le C\ell^{-27}+O_A(\ell^{-A})\le\ell^{-26}.
$$
Uno de ellos puede ser el bloque central que define $R v_R$. No se usó estacionariedad de la canónica finita.

Tomar $N=\lfloor M_0/(2R)\rfloor$ bloques contiguos a partir de la fila $\lfloor M_0/4\rfloor+1$. Todos satisfacen los márgenes anteriores. Su unión $U$ tiene $NR\asymp M_0$ filas. Por (1) en cada **subcaja de $R$ filas**, la cota de tamaño de $v_0$ y [08, (2)], los costos son finitos y menores que $\ell^{10}$ en regularidad, ya que $q_R\le\ell^5$ y $B_R\le 1+\ell^{5/2}$. La expansión de §2 para $a=R$ da
$$
 \left|\frac1N\sum_{i=1}^N C_i - R v_0(\lambda)\right|
 \le C_\nu K\ell^\nu B_R+
       \frac{|d(\lambda)|}{N}|V_U-\lambda NR|
 \le C_\nu K\ell^\nu B_R+K q_R M_0^{-1/3}.
$$
En el último paso se usó $|d(\lambda)|\le C\ell^{-2}$ y [08, (2)] para la duración de toda $U$. La cota de primer orden por separado daría $Kq_R R^{-1/3}$, cuya razón a $\sqrt{q_R}$ crece como $R^{1/6}/\sqrt\ell$ si $P>3$. La cancelación anterior es necesaria en ese argumento. Sólo se usó la duración en la tira enorme. Ni [21, (2)] ni (4) entrarían en su rango allí.

La desigualdad se integra pagando en el fallo a lo sumo $(\ell^{10}+C q_R)\Pr(\text{fallo})$. El lado izquierdo ya usa $v_0$ sólo en la pendiente determinista $\lambda$. Para un $v_0$ abstracto conviene entender (1) sobre el evento común de su hipótesis, o pedir $v_0$ boreliano si se van a integrar evaluaciones en pendientes aleatorias. La estimación anterior evita esa integración. Para $v_R$ la medibilidad e incluso continuidad a $\ell,R$ fijos se siguen de la mezcla Poisson de la palabra de etiquetas de la auxiliar, como en [revisión de 15, §1](revision_15.md).

Comparando la media integrada con $R v_R$ se obtiene
$$
 R|v_R(\lambda)-v_0(\lambda)|
 \le C_\epsilon\ell^\epsilon B_R.
$$
En unidades de (2) se divide por $q_R$ y se usa $B_R/q_R\le2/\sqrt{q_R}$. Con una pérdida fija pequeña, $q_R\gtrsim\ell^2$ da $v_R\le C/\ell$. Su positividad débil se sigue de la definición.

## 5. Telescopado de (7) y módulo de (3)

Sea $\mathcal T_h$ la partición del bloque central de $R$ filas en $R/h$ nodos consecutivos de $h$ filas. En regularidad, con todos los cruces de la misma canónica de la auxiliar, se tiene la identidad
$$
 D^\pi(R)\wedge\ell^{10}
 = \sum_{i\text{ del bloque}}\widehat c_i^{\,r}
      +\sum_{A\in\mathcal T_r} F_A
      -\sum_{h=2r,4r,\ldots,R}\ \sum_{A\in\mathcal T_h} X_A .
$$
En efecto al sumar $D^\pi(P')=D^\pi(P_1)+D^\pi(P_2)-X_{P'}$ se cancelan los nodos internos salvo la raíz y cada hoja deja su propia suma más $F_A$. Los costos individuales pueden leer marcas fuera de la hoja. Es precisamente la lectura con la misma canónica, aun fuera de la hoja, la que hace exacto el telescopado. Los puntajes de la derecha se entienden recortados, de modo que el error de esta igualdad en primera media es de potencia arbitraria. Por ejemplo, en el fallo la diferencia está acotada por
$$
 \ell^{10}+R K_*+(R/r)L_r+\sum_{h>r}(R/h)L_h
 \le C\ell^{10}
$$
para $\delta<1/20$, $r\ge\ell$, $R\le\ell^6$. El número de nodos puede crecer como potencia sin afectar la conclusión. No se restan costos infinitos ni se integra un costo crudo en inviabilidad.

En cada fila del bloque central [21, (3)] da un error $\le\ell^{-30}$ en la esperanza del costo individual. Los márgenes son de proporción fija. Cada nodo de $h$ filas conserva márgenes de esa clase aun tras agregar $4h$ filas a cada lado para [12]. Se puede usar el mismo $m=\lfloor M_0/20\rfloor$ y test uno en [12, (2)]. Multiplicar la identidad integrada por $\ell/R$ da un coeficiente $1/q_h$ por media de nivel, positivo para $F$ y negativo para $X$. El error total es
$$
 \ell^{-29}
 + C_\alpha\ell^\alpha M_0^{-1/3}
      \sum_h\frac{g_h h^{1/3}}{q_h}
 +O_A(\ell^{-A})
 \le \ell^{-29}+ C_\alpha K\ell^{\alpha-40-1/2+\delta/3}
                  +O_A(\ell^{-A})\le\ell^{-22}.
$$
Así resulta (7). Esta estimación se obtiene con test constante por linealidad. No exige independencia entre las reglas de la jerarquía o entre nodos de un nivel.

Sean $\Delta=|\mu-\lambda|/\ell$ y $\sigma_r=1$, $\sigma_h=-1$ para $h>r$. Por [12, (3)] y (6),
$$
 \begin{split}
 \left|\sum_h \frac{\sigma_h}{q_h}(z_h(\mu)-z_h(\lambda))\right|
 &\le C_\alpha\ell^\alpha\Delta
             \sum_h \frac{g_h h^{1/3}}{q_h}
             +C_{A_0}\ell^{-A_0}\sum_h\frac1{q_h}\\
 &\le C_\alpha K\ell^{\alpha+\delta/3-1/2}\Delta+\ell^{-50}
 \end{split}
$$
porque $\sum_h1/q_h\le 2/q_r$. Al aplicar (7) en ambas pendientes se agrega además **$2\ell^{-22}$**, que cabe en el residuo $\ell^{-10}$ de $\rho$. La cota con $\ell^{-50}$ de [23, §3] corresponde sólo a la suma de los $z_h$. Finalmente [21, (8)] aporta $d(\lambda)=\kappa p'(\lambda)$ y el error $C_\alpha\ell^\alpha\rho(\Delta)$ en unidades de (3). Reduciendo las pérdidas como en §1 se obtiene (3) para toda $\epsilon>0$. Aunque $\delta$ se elija según la pérdida, la esperanza física $v_R$ es siempre la misma. En el arranque se obtiene aquí por primera vez el módulo afín para $v^{(3)}$, a partir de la jerarquía ordinaria y [21].

## 6. Tiras de (4), bordes y signo de (5)

En una tira de tamaño $u=nR\le\ell^6$ con márgenes $R$ en la madre, el telescopado de §5 se realiza en los propios relojes para cada bloque. En cada nivel la tira consta de $u/h$ bloques consecutivos de una misma regla, con las $3h$ filas de lectura disponibles incluso si $h=R$. Las $9h$ filas son necesarias en el ensayo (G) y en ciertas cajas deterministas de [12], y [13, (1)] ya incluye tiras que sólo tienen las $3h$ de lectura. Las reglas son deterministas y su número es logarítmico. La simultaneidad permite escoger los tiempos de la madre y el inicio de la tira con los relojes.

En [13, (1)] los tres términos están acotados por
$$
 \begin{split}
 L_h &\le C\ell^{2\delta} B_u,\\
 \sqrt{(u/h)g_h L_h} &\le C\ell^\delta\sqrt{q_u},\\
 (u/h)^{2/3}g_h
 &=q_u u^{-1/3}\frac{g_h h^{1/3}}{q_h}
     \le C\ell^{\delta/3} q_u/s_u
     \le C\ell^{\delta/3}\sqrt{q_u}.
 \end{split}
$$
La última desigualdad usa $u^{1/6}/\ell\le1$, incluido el extremo $\ell^6$. Se suman los errores con la pérdida $\ell^\alpha$ y las $O(\log\ell)$ alturas. La suma de los costos individuales sobre toda la tira se estima en [21, (2)] **una sola vez**, preservando $d(\lambda)(V_J-\lambda u)$ y evaluando $a_r$ en la pendiente de la madre. Queda el término de centro
$$
 u a_r(\lambda)+\sum_h(u/h)\sigma_h z_h(\lambda)
       =u v_R(\lambda)+O(q_u\ell^{-22}).
$$
El error es $\le\ell^{-17}$ por $u\le\ell^6$. La elección de $\alpha,\delta$ deja margen para los logaritmos y da (4).

Para $H\le R$ el cambio de (1) a $v_R$ cuesta $C_\epsilon\ell^\epsilon q_H/\sqrt{q_R}\le C_\epsilon\ell^\epsilon\sqrt{q_H}$ por (2). Para $R<H\le\ell^6$ se escribe $H=mR+b$, $0\le b<R$. Si $b>0$ se reemplazan las últimas $R+b$ filas por dos trozos de alturas $\lfloor(R+b)/2\rfloor$ y $\lceil(R+b)/2\rceil$. Ambas están en $[R/3,R]$. De los bloques enteros restantes se toman los que tienen márgenes $\ge R$ en la madre. Constituyen una tira, eventualmente vacía, a la que se aplica (4) si existe. Quedan a lo sumo cuatro piezas de altura comparable a $R$, también cuando $m=1$. No se aplica la estimación de duración a un resto diminuto.

En cada pieza restante de altura $a$ y duración $V$, se usan (1) ya con el centro $v_R$ en su pendiente $V/a$, luego (3), [08, (2)] y la cuenta $q_a\rho(K a^{-1/3})\le K' B_a$. Su costo es a lo sumo
$$
 a v_R(\lambda)+d(\lambda)(V-\lambda a)
              +C_\alpha K\ell^\alpha B_a
$$
reduciendo si hace falta las pérdidas de entrada. Los cruces en los dos extremos físicos son los de la madre. Los demás conservan sus lados comunes, por lo que la suma exacta de las duraciones de la tira y de las piezas es $H\lambda$. Se cancelan todos los términos lineales, con idéntico $d(\lambda)$. La concatenación de las cadenas de visitas es admisible y el libre es aditivo entre esos cruces. Esto da $D_{\rm total}$ menor o igual a la suma de los costos y prueba (5). Un óptimo sin los cruces impuestos puede ahorrar costo. [23] no acota ese ahorro para $H>R$.

**Alcance final.** La prueba conserva la ley de las filas y el carácter simultáneo de (1), (4) y (5). (2), (3) y (7) son comparaciones entre centros deterministas. No se concluye de ellas por sí solas una ley puntual o una convergencia de campo para perfiles, ni la extensión de (1) a toda la altura $\ell^6$. No encontré una brecha nueva que requiera sustituir alguna de las pruebas heredadas en este paso.
