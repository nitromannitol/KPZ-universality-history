# Revisión independiente de [340] · Calibración y grupos separados

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [340, §§1–4](340_calibracion_y_grupos_separados_hasta_altura_cubica.md), SHA-256 `206eaa709a4ecfe50a35ba6e53085aa1a3886015c1f32f4301b4d2304df5897d`. Quedan justificadas (1)–(5) y la extensión de [155, (1)] hasta $H=\ell^3$ en los rangos escritos. No encontré una objeción pendiente. Son importantes el uso de visitas completas al aplicar [22, (8)], la distinción entre dos precios de corte y la hipótesis $B=o(s_M)$ de §4.

Las medias son para la ley ordinaria de una raíz determinista de filas de Poisson independientes de tasa uno. Las posiciones en filas, los tamaños y la pendiente de la raíz son deterministas. Los cruces de la canónica inferior se eligen con los relojes. Los lemas simultáneos en sus tiempos tienen ventanas de grado fijo, que se escogen suficientemente amplias para incluir la duración y los redondeos. En §2 se puede tomar un grado mayor que 121. Se mantienen los dos lados de cada marca y el cero conjunto en inviabilidad.

## 1. Precisión de la forma y corte a la escala del padre

El signo $v\ge0$ resulta al pasar a los límites de [56, (2)] y [67, (2)] con $K^0\le L$. [115, (1), (3)] dan el otro lado $v\le C/\ell$ con parámetros auxiliares fijos pequeños. Por concavidad de $g$ se integra su derivada, que existe casi en todo punto, en cada compacto interior. En esos puntos [115, (2)] da $v'=\kappa p'+O_\alpha(\ell^{-5/2+\alpha})$, de módulo $O(\ell^{-2})$ con $\alpha<1/2$. Así se cumple [10, (V)] incluso sin su término constante. [115, (6)] da (D) con $\xi=1$. El término adicional de [10, §1] es $q_h/\ell\le\sqrt{20}\sqrt{q_h}$ para $h\le20\ell^3$. Sólo la longitud exigida, o su ampliación polilogarítmica si es corta, determina la altura necesaria en ese argumento. Se obtiene (1) sin imponer el mismo techo de altura a la caja madre.

Para el precio de fijar un corte entre tiempos canónicos de una raíz determinista, tomo $\mathfrak B_u=\ell^\xi B_u$ con $\xi>0$ arbitrariamente pequeño y $H_*\le3\ell^3$ en [14]. La hipótesis (H) resulta de (1) y de la monotonía de $B_u$ respecto de $u$. En $\ell\le u\le3\ell^3$ se tiene
$$
 \frac{q_u u^{-1/3}}{\sqrt{q_u}}=\frac{u^{1/6}}{\sqrt\ell}\le 3^{1/6},
 \qquad
 \frac{q_u\ell^{-3/2}}{\sqrt{q_u}}=\frac{\sqrt u}{\ell^2}\le C\ell^{-1/2},
 \qquad
 \frac{\mathfrak B_u}{s_u}
   =\ell^\xi\left(\ell^{-1/2}u^{-1/3}+\frac{u^{1/6}}{\ell}\right)
   \le C\ell^{\xi-1/2}.
$$
Se cumplen (B) con margen fijo, (V) con $\omega=0$ y el control hasta $4\ell$ por (1). Para un padre de altura $h\ge\ell^{1+c'}$ con $c'>0$ fijo y dos hijos de proporciones acotadas por abajo se pueden escoger $\beta=1$ y $0<c_4<c'$ en [14, §5]. Los términos pequeños de [14, (7)] cuestan $O(\ell^{-5/6})$ tomando $\zeta<1/20$. El resto cuesta, antes de la pérdida arbitraria, a lo sumo
$$
      4\ell^{2\xi}\sum_{\ell\lesssim u\le h}^{\rm diádico}q_u/s_u
                       \le C\ell^{2\xi}q_h/s_h
$$
por la progresión de $u^{2/3}$. Eligiendo $\xi$ y la pérdida de [14] pequeñas frente a $\epsilon$ queda el precio de [138, (2)] hasta $3\ell^3$. Admite un intervalo de visitas intersecado con padre e hijos. No requiere que el padre sea una potencia menor que la raíz.

### Liberar un bloque cuya posición se había fijado

Aquí sí uso $h/M\le\ell^{-c_1}$ y el margen macroscópico de [128, §1]. En viabilidad conjunta, $D_I\le D^+\le D^\pi(I)$ por prolongación con la canónica. Los dos cortes en padres de alturas $3h$ y $2h$ cuestan en total $O_\epsilon(\ell^\epsilon q_h/s_h)$ en primera media. Para la diferencia restante, llamo $b=D_I$ al déficit del óptimo que visita $I$ en la raíz. Sólo se sabe inicialmente $b\le Cq_h+C_\xi\ell^\xi B_h$. En particular $q_h/s_h$ puede alcanzar $\ell^{1/2}$. La condición efectiva de [08, (2)] se comprueba mediante
$$
 h^{-2/3}(\Lambda+b/s_h)
     =h^{-2/3}\Lambda+\frac b{\sqrt\ell\,h}=o(1)
$$
uniformemente, ya que $q_h/(\sqrt\ell\,h)=\ell^{-3/2}$ y $\xi$ es pequeño. Así $h\mu$ en el bloque tiene pendiente comparable. Por sustitución entre esos cortes se recupera exactamente $D_{\rm total}^{I}$ en la caja local de pendiente $\mu$. El déficit $b'=b-D_{\rm total}^{I}$ es no negativo y conserva los cortes. Aplicando nuevamente [08, (2)] y restando las dos cotas de (1) se obtiene
$$
 b'\le C_\xi K\ell^\xi B_h+
 C q_h\sqrt{\frac{b'}{\sqrt\ell h}}
 \le C_\xi K\ell^\xi B_h+\frac{b'}2+C'\frac{q_h^2}{\sqrt\ell h}.
$$
El último cociente es $q_h\ell^{-3/2}\le C B_h$.

Si el óptimo original compartiera marcas con la canónica en ambos márgenes, se podría mantenerlo entre ellas e imponer los tiempos canónicos en las puntas de $I^+$ sin aumentar su déficit. La desigualdad estricta $D_I<D^+$ exige por ello disjunción en uno de los dos márgenes, que se conserva al liberar sólo $I$. Cada banda es determinista de altura $h$ e interior. Se aplica [119, (2)] con test seguro, pues $K\ell^\xi B_h/s_h$ decrece como potencia. La amplitud se acota por $D^\pi(I)-D_I\le C_\xi K\ell^\xi B_h$ por (1) y [08, (2)] en los cortes libres. El producto cuesta $O_\epsilon(\ell^\epsilon q_h/s_h)$ pues $B_h^2\le4q_h$. Esto prueba (2). Todos los fallos comunes se integran por el segundo momento polinómico del número de marcas, eligiendo el exponente del fallo después del grado de ventana y de las pérdidas requeridas.

## 2. Calibración en la raíz de $\lceil\ell^{120}\rceil$ filas

En (3) se compara una media de hojas, sin identificarlas una por una. $R_*\in(\ell^5/2,\ell^5]$ y $R$ divide $R_*$. Entre los cruces de $U_*$ la pendiente se desvía relativamente en $\le K R_*^{-1/3}$. Los precios por fila de [115, (6)] y del módulo de $v$ son, salvo pérdidas, $B_{R_*}/R_*=O(\ell^{-3})$ y $O(\ell^{-1}R_*^{-1/3})=O(\ell^{-8/3})$. Ambos caben en $1/(\ell s_R)\ge\ell^{-5/2}$.

Para [22] se puede tomar $Y=11/2$, $H_*=R_*$ y $0<\theta<\min(1/240,\epsilon/8)$. El centro auxiliar de [115, (1)] se obtiene por [24, §§1 y 5], donde se verifica su medibilidad boreliana y [22, (A)]. Esto da simultáneamente (D) en todo el rango necesario, en la ventana grande. Se puede tomar una pérdida menor que todas las exigidas en la prueba. El uso de [22] como lema condicional en la obtención previa de [115] no supone la calibración actual. Tampoco hace falta que el módulo del centro físico conserve el término $\ell^{-10}$ de (A).

Cada padre de altura $h=2R,4R,\ldots,R_*$ se ha fijado en filas, con división exacta por mitades. Tiene $h\ge\ell^{1+c_2}$ y se usan los tiempos de la misma canónica de la raíz. Se toma referencia $\tau=\lambda$. El intervalo de visitas contiene todo el padre. En [22, (5)] se anulan tanto el término de longitud como el de duración, pues las dos sumas son aditivas, también con la marca del corte asignada a un solo lado. Aplica (8), con pérdida $2\theta+\epsilon'$ que se escoge menor que $\epsilon$. El término constante de (7) sería excesivo en padres bajos. En el evento regular la identidad es
$$
 \sum_{U\ {\rm hoja}}D_U
 =D^\pi(U_*)+\sum_{P\ {\rm interno}} X_P
             -\sum_{U\ {\rm hoja}}(D^\pi(U)-D_U).
$$
Cada generación de $R_*/h$ padres cuesta por fila $O_\epsilon(\ell^\epsilon/(\ell s_h))$. La suma es geométrica y en las hojas se aplica (2) con $R/M\le\ell^{-117}$. Todos los padres y las hojas conservan los márgenes. La cantidad de tramos es polinómica, las excepciones tienen momentos suficientes y no se suman supuestos de independencia. Esto prueba (3) sin [135, (4)].

## 3. Residuos con información exterior a ambos lados

### Radio espacial y cuatro ceros

Para cada pieza de [151, §4] escribo $u=h_I$, $r\le u$ para el retardo y $r'=\lfloor r/2\rfloor$. La lista de [133] termina en $n_*\asymp (r')^{2/3}\ell^{-\delta}$ con pérdida $\delta>0$ arbitrariamente pequeña dentro del margen inferior de $r$. Se mantiene
$$
 n\le\ell^2,\qquad n\le M^{2/3},\qquad
 n\lambda\le Cw_M,\qquad \frac{\sqrt{\lambda n}}{s_{r'}}\le C\ell^{-\delta/2}.
$$
Así se conservan el corredor de [132, (6)], el rango de [131, (2)] y las ventanas de disjunción a ambos lados. En la inversión reflejada se llega a la fila expulsada $i-1$ y se completa con el prefijo hasta $i-2$, como en [151, §2]. Hay $r'$ filas disponibles porque $n=o(r)$. El test de constancia se hace sobre las alternativas completas de la fibra y permite una prolongación exterior para la media en toda ella. La marca añadida por Mecke tiene fila entre $h$ y $h+n_0$ para el pivote en $h$. Queda estrictamente entre los exteriores. La estimación con omisión de [131, (3)] se usa sólo a radio inicial polilogarítmico.

Para totales $X,Y'$ fijos el factor de orden de [05, §5] cumple $H_n\ge1/n$ y $|(\log H_u)'|\le C/u$ en $[n-4,n]$. En particular el cociente al pedir cuatro ceros iniciales es $1+O(1/n)$. Las dos razones de composición son productos de $(n-i)/(n+X-i)$ y $(n-i)/(n+Y'-i)$ para $1\le i\le j\le4$. El costo de retirar las paredes se mantiene menor que cualquier potencia por los márgenes de [133, §3], pues el condicionamiento al orden cuesta a lo sumo $n$. Escribiendo $z=n^2/((n+X)(n+Y'))$ para distinguirlo del centro físico, se tiene $|z-p|\le Kp/\sqrt n$. La serie de los $g_p(j)z^j$ da $(z-p)^2/(1-z)^2$. El término $j=0$ es exacto, el de $j=1$ tiene coeficiente $O(p)$ y la cola de índices $\ge4$ se domina por un polilogaritmo por el indicador de cuatro ceros. Por tanto
$$
       |\mathbb E_n W|\le K(p^2/n+p^4)\le K' p^2/n,
                 \qquad np^2\le C\ell^{2-2}=C .
$$
El resto $p^3$ de la versión inicial de [133] sería insuficiente. Los costos integrados de los radios son los de [133, (2)–(4)]. En el mayor se paga $K/(\ell n_*)$ por fila, en cada radio menor $Kn/(\ell (r')^{4/3})$ por el fallo del siguiente y sin radio bueno $C_\alpha\ell^{-1+\alpha}(r')^{-4/3}$. Al sumar queda $C_\epsilon\ell^{-1+\epsilon}r^{-2/3}$. El error en puntas $K(\ell^{-1}+p^2s_u)$ se absorbe en $K'u^{1/3}/\ell$.

En [151, (3)] se toma $\lfloor r/4\rfloor\le c_0M/16$, dentro del alcance de la prueba por fila de [20, §2] y de [134, §1] por debajo de $\ell$. Los radios temporales máximos de [20] usan la separación de los pisos en la selección, sin el techo adicional de [04, §5]. Los ensayos de [04, (R2)–(R3)] en los dos lados conservan su margen de potencia al dividir la tolerancia por la escala de la banda. Al sumar se mantienen **ambos** precios $r^{-2/3}$ y $1/s_r$. En las piezas interiores de [151, §4] vale $r=\lfloor u/4\rfloor$ sin subdividir por encima de $\ell^{3/2}$. Las sumas de $u^{1/3}/\ell$ y $u^{2/3}/\ell^{3/2}$ son geométricas. Las puntas iniciales cuestan $K\lceil\ell^{c_1/4}\rceil/\ell\le K'H^{1/3}/\ell$. Se deduce [155, (2)] hasta la altura cúbica, con $p'=-p^2(1+1/\sqrt\lambda)$.

### Árbol de [155] y techos de los radios de lectura

Para $0<\rho<\min(1/40,\epsilon/20)$ y $H<\ell^{1+2\rho}$ basta la versión anterior de [128, (3)] en [138, §1]. En el resto se usa (2) de [340] con margen inferior $2\rho$ en el exponente, sólo al pasar de $D_J$ a $D^\pi(J)$ en la raíz grande. Los términos de [155, (5)] conservan sus signos. Las hojas suman sus costos, se restan los incrementos de corte y se restan los cambios de radio para terminar con los individuales en el radio mayor. Se tiene $H/2<h_i\le H$ para cada fila. El regreso a $c_i$ por [20, (6)] cuesta en total $\le Kq_H/s_H$.

Para (TRm) uso la formulación de [02, §2] integrada en el tomo II. El soporte de lectura está en las $3h$ filas centrales de $9h$. Los recortes dejan más de $2h$ de margen desde el bloque central. La regla local incluye las convenciones de tope y falta de marca, conserva los cruces por la primera marca posterior, y es la misma en toda caja recortada. Se toma el valor absoluto antes de transferir. Los máximos sobre las celdas se deciden por palabras finitas con lados de marcas. Estos son los tres precios.

* Para $X$ la variación de centro entre padre e hijos cuesta $\le K q_h h^{-1/3}\le C K B_h$ por (1) y [08, (2)] a la altura efectiva. Los centros a pendiente común se anulan. Tomando pérdidas menores que $\rho$ se retira el tope $\ell^\rho B_h$ en la raíz regular. En cada vértice se aplica [14, (7)] como en §1 del dictamen, con padre de altura $h\le H$ y ambos hijos comparables, y se obtiene $g_X=q_h/s_h$. Aquí sería incorrecto exigir la separación de grados de (2) de [340].
* Para $F$ la altura de hoja pertenece a $[\ell^{1+\rho}-1,2\ell^{1+\rho}+1]$. Se conserva el margen inferior $\rho/2$ de exponente y la cota superior de [10, §3]. El costo de la hoja y la suma de los individuales se acotan con (1), [08, (5)] y el tope polilogarítmico individual, suficientes para retirar $\ell^\rho q_h$ en la raíz. El precio de [10, (11)] es $q_h\ell^{-5/6}\le C\ell^{\rho/3}q_h/s_h$.
* Para $W$ se usa [20, (6)] en los vértices a radios $h$ y $h/2$ enteros, ambos $\ge\ell$. La suma de las dos cotas da $g_W=1/(\ell s_h)$ salvo factores logarítmicos. Esto cubre las duplicaciones desde hojas redondeadas, aunque [20] elija una base diádica al introducir su lista particular. El tope individual es idéntico en todos los radios. No se usa [20, (8)].

Como $9H=o(M)$, todas las bandas conservan márgenes proporcionales en la raíz. A distancia $[jh,(j+1)h)$ del borde más cercano las generaciones tienen $O(1)$ bloques o $O(h)$ filas por grupo, con tamaños efectivos comparables. Para $j\ge\ell^\rho$ cabe el retardo $\lfloor jh/100\rfloor$ de [155, (3)], mayor que cada radio por un factor $\ge\ell^{\rho/2}$ y menor que ambos semimárgenes. Se leen sólo los dos conjuntos de relojes de [151], sin las trayectorias exteriores. Para $j<\ell^\rho$ basta dos veces [12, (1)], incluso si el test toca la banda. Así por generación basta
$$
 C_\rho\ell^{2\rho}\frac{q_h}{s_h}
 \sum_{j\le H/h}(1+j)^{-1/3}
 \le C'_\rho\ell^{2\rho}\frac{q_H}{s_H}.
$$
El número de generaciones es logarítmico. Las mismas cuentas para el test dado y para uno permiten centrar por las medias verdaderas. La conclusión es la de [155, (1)] con $\kappa_Dp'$ en la duración y con $D_J-\mathbb E D_J$ en el costo. No se determina por este paso la media del residuo colectivo.

## 4. Interacción de los dos grupos

Conservo todas las hipótesis de [152, §1] y [248, §1] que [340] mantiene, en particular $|A|,|J|\in[H/4,H]$, la separación por $m$ filas a cada lado de $f$, los márgenes de proporción fija, $p_0=\max J-f\asymp H$, $H/M\le\ell^{-c_2}$ y las visitas previas vacías. Se usa la diferencia $D_A+D_J-D_{A\cup J}$ de [117, (1)]. La cota es sobre el módulo de su media.

**Condición sobre $B$.** De $2b\le d\ell^{-\eta}$ y $d\le s_m\ell^{-\eta}$ resulta $b/s_M\le \ell^{-2\eta}/2$. Para $B=b+\lceil C(1+q_H)\rceil$ queda la condición adicional $q_H=o(s_M)$. Por ejemplo, en $H=\ell^3$ equivale a $M/\ell^{9/2}\to\infty$. La raíz de §2 lo satisface. La sola hipótesis de que $H/M$ decrece como alguna potencia no bastaría para deducirlo.

En el corredor de presupuesto $50B$, [08, (2)] en caras de altura proporcional a $M$ cuesta un cambio relativo de pendiente $\le K M^{-1/3}$. El error al usar el centro de la raíz se acota por
$$
 K q_H M^{-1/3}\le K\sqrt{q_H}\frac{H^{1/6}}{\sqrt\ell}
                                     \le K B_H.
$$
Esto verifica [248, (2)] en $f-m,f,f+m$ al usar (1) con pérdida menor que la de $b$. Los cargos redondeados $a,e$ están en $[0,B-b]$. Para el pago de entrada, el mínimo real en [248, §2] tiene valor en $[-b,b]$ en los cortes relevantes. Recortar por abajo sólo eleva candidatos, y por arriba los deja en al menos $b$. En un minimizador el sobrecosto libre de su entrada es a lo sumo $a+b\le B$. Su entrada pertenece al corredor de presupuesto $21B$, donde el recorte lo conserva. Queda la igualdad exacta [248, (3)].

El tope del pago propagado es $2b$, suficiente para la inversión [124, §5] en toda la fibra buena. Su invariancia y su constancia en intervalos de brecha $>2b$ valen también en las otras mallas de [338]. La regularidad bajo la ley original se usa para comparar valores, sin imponerla al promedio en fibra. En [126, §2] los óptimos sin truncar se localizan primero a presupuesto $2B$ y después a $4b$ restando los cargos constantes. Al detectar disjunción en la banda derecha se recupera en $f+m$ al menos $e-b$ del cargo. Queda déficit $\le6b$ para las dos cadenas, suficiente para el test a $20b$. La duplicación en la izquierda usa el perfil libre real. El precio de nodo malo en presencia de disjunción de la derecha conserva el factor $(b/s_m)(d/s_m)^4$ por [130, §6]. Los cocientes $20b/d$ y $Kd/s_m$ tienen margen de potencia, y los exponentes inferiores de $m,d$ se pueden reducir al invocar [119] y [130].

El límite anterior $m\le\ell^{6/5}$ garantizaba que el retardo cupiera en cada pieza de [134, (1)] al partir por encima de $\ell^{3/2}$. En [156, §6] el test truncado es legible hasta $f$ y desde $\max J+1$ y se aplica [155, (1)] en $J$ entero por §3. Sólo se mantienen los retardos internos de esa demostración. En la raíz reducida de [152], $M-p_0\asymp M$ y se dispone de $w_H\ell^\omega\le w_{M-p_0}$ con $\omega>0$ suficientemente pequeño. En las particiones de [156, §2] se tiene $2d^2<w_H/(n+1)$ para cada orden fijo $n$ y $\ell$ grande. Los selectores consultan extremos exteriores a los nodos admisibles y se conservan las sumas de productos sin vecinos, con cota $\ell^\alpha T_d^r$ a orden $r$ salvo fallo arbitrario.

En la duración de [156, §5] sirven todos los tamaños $m,2m,\ldots\le p_0$ y el tamaño final $p_0$, pues $20b/s_h$ queda separado de uno como potencia. El último cruce y la herencia fijan la cola desde el primer encuentro. El cambio de duración en la escala $h$ se acota por $K w_h$ y la suma de $w_h/s_h$ más $w_H/s_{p_0}$ es $O(w_H/s_H)$. Al multiplicar por $O(\ell^{-2})$ se paga $q_H H^{-1/3}b/s_H$ salvo pérdidas. El término de vecinos cuesta $L_H b/d$, el de nodo malo $L_H(d/s_m)^4$ y el resto de orden $n$ cuesta $L_H T_d^n$, por [156, (5)–(6)] y $T_d\le1$. Esto da (4).

Con $d\ge\sqrt\ell\,\ell^\eta$, la suma simple seleccionada admite [338, §5]. En cada celda los filtros quitan sólo un número acotado de segmentos para $n$ fijo. La cantidad de celdas se controla antes de truncar la suma y normalizar el test. El costo de orden uno en el residuo centrado lleva así el factor $T_d(\sqrt{d/s_m}+T_d)$. Para cada $r\ge2$ basta $T_d^r\le T_d^2$. Sólo se altera la primera línea de (4), exactamente como en (5). Las pérdidas se fijan menores que $\epsilon$ según el número finito de pasos. En las excepciones se integran topes y momentos polinómicos sin condicionar la ley de los relojes al éxito de los selectores.

## 5. Versiones consultadas

Se indican prefijos SHA-256. Los resultados previos se usan en las secciones y rangos indicados arriba. Para (TRm) corresponde [02, §2] del texto integrado.

* **Forma y visitas** · [56](56_forma_de_visitas.md) `86a13225ca7f4fb1`, [67](67_defecto_medio.md) `d6081b91cbc7703c`, [115](115_arranque_directo_y_pendiente_de_apoyo.md) `46c6907530d1f715`, [10](10_cortes_canonicos.md) `01bd2f9fcbc64b07`, [14](14_separacion_visitas.md) `25c93e89269f808b`, [22](22_visitas_afines.md) `4ca7ad5cab8afef4`, [23](23_jerarquia_afin.md) `06abc5cdc98b63cd`, [24](24_iteracion_afin.md) `539a994f7e0c8ec3`.
* **Calibración y cortes** · [128](128_cortes_y_costos_interiores_uniformes_en_la_altura_madre.md) `ee76f4540f1ee741`, [135](135_transferencia_a_la_escala_de_cada_incremento.md) `8dc746dabf92a7c5`, [138](138_margenes_mas_alla_de_tres_medios.md) `b12ddea5a2ca3d20`, [265](265_forma_con_el_grupo_interior_y_corrimiento_logaritmico.md) `afb4f0a5c0201a82`.
* **Geometría y transferencia** · [Tomo II](manuscrito_forma.md) `805ba3dc34b58a04`, [07](07_tres_brazos.md) `8ccef29692a96d46`, [08](08_geometria_minima.md) `e290b22afb1755c4`, [12](12_reinsercion.md) `b656cee99a3d9673`, [20](20_pisos_y_costos.md) `ebd67293dde34abb`, [119](119_anticoncentracion_con_testigo_de_un_solo_lado.md) `7841aac02710d3de`.
* **Fibras y lectura bilateral** · [04](04_costos_y_omision.md) `b0f035d3abbd6ccc`, [05](05_conteo_interior.md) `39da3a4378805f2e`, [131](131_salidas_proximas_y_marca_de_una_omision.md) `26f6623e4467947a`, [132](132_influencia_de_una_fibra_espacial_en_los_relojes_lejanos.md) `be17e02e0c1de879`, [133](133_correlacion_del_conteo_con_duracion_y_relojes_anteriores.md) `8ce5392a19b997ad`, [134](134_duracion_del_sufijo_en_la_correlacion_con_el_peso.md) `ea0e4100e2c76963`, [151](151_costos_con_relojes_en_ambos_exteriores.md) `fe22fac5798d5dff`, [155](155_centrar_el_residuo_con_dos_exteriores.md) `ebb068e2923cd977`.
* **Interacción y selección** · [117](117_diferencias_mixtas_con_exigencias_previas.md) `ae6c38970910ce94`, [124](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) `1ad62b6c014b26ef`, [125](125_desplazamientos_en_una_malla_y_momentos_del_peso.md) `6071775aa29ce05a`, [126](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) `dcc64de5b6b66256`, [130](130_dos_cadenas_disjuntas_con_una_salida_comun.md) `89ff194cf1a01285`, [152](152_seleccionar_nodos_con_los_dos_exteriores.md) `6b748df8f1d58faf`, [156](156_cambios_sucesivos_en_una_malla.md) `f3a558366d172231`, [248](248_centrar_antes_de_la_ultima_banda_libre.md) `466963f942d4039b`, [337](337_contar_brechas_pequenas_en_tiempos_separados.md) `adc9cc1f1bbfd91c`, [338](338_cancelacion_de_las_diferencias_segundas_de_la_primera_linea.md) `05a27d2dd2465782`.
