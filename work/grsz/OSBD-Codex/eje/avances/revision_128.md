# Revisión adversarial de [128] · Cortes interiores y altura de la raíz

**13 de diciembre de 2026. Dictamen favorable a (1)–(5) para intervalos deterministas en filas.** Revisé [128](128_cortes_y_costos_interiores_uniformes_en_la_altura_madre.md), prefijo SHA-256 e2f49e3f537a6db2, contra [14](14_separacion_visitas.md), [10](10_cortes_canonicos.md), [122](122_cancelacion_entre_dos_grupos_de_visitas.md) y [123](123_transferencia_de_la_diferencia_de_medias_a_la_forma.md), prefijos 25c93e89269f808b, 01bd2f9fcbc64b07, f2e40aa77d67bfae y ccfd988d8c0ccaae. Tomo [127, (1)](127_dos_omisiones_de_optimos_con_visitas_previas.md), prefijo 1389e6ea8700092d, como entrada para los intervalos cortos de §2. La fijación de cortes de §1 y la implicación de §3 son independientes de esa entrada. No hallé una pérdida de potencia ni una circularidad.

Dos precisiones importan al aplicar el texto.

* En §§1–2 conviene decir explícitamente que $U$ y la frontera $f$ se fijan antes de ver los relojes. La uniformidad es de las cotas de media sobre esos parámetros. Los tiempos de entrada y salida de $U$ sí se eligen con los relojes de la raíz. Los argumentos no controlan la media del máximo sobre todos los $U$.
* En §3 hay que adaptar el retardo de [123, §3] al margen. Copiar literalmente $\lfloor M/20\rfloor$ puede violar [12, (2)] si el bloque está cerca de un borde. Basta una fracción menor fija de $M$, como se verifica en §5 de este dictamen.

Uso relojes independientes de Poisson de tasa uno, duración $M\lambda$ y canónica inferior de últimos cruces con ambos lados en las puntas. De [117, §2](117_diferencias_mixtas_con_exigencias_previas.md) se toman la ley y la convención de inviabilidad. Las alturas son las explícitas en [128], sin usar las cotas de [117, (4)] para un rango mayor. Fijo un grado polinómico que cubra filas, tiempos y todas las ampliaciones necesarias. La probabilidad de inviabilidad completa de la raíz es a lo sumo $M e^{-\lambda}$ solicitando una marca por fila en intervalos sucesivos de longitud $\lambda$. Para cajas seleccionadas de pendiente comparable vale la viabilidad simultánea de [06, (3)](06_puntaje_y_campo.md). Las excepciones de potencia arbitraria se integran con Cauchy–Schwarz y los momentos del total de marcas de la ventana, incluso con el factor polinómico de sumar costos o topes. Esto permite cambiar entre el cero en inviabilidad completa y el cero en fila vacía para el costo individual en las estimaciones de media.

## 1. Precio de las dos divisiones dentro de $U^+$

Las tres franjas consecutivas de altura $H$ caben con márgenes $\ge c_0M/2$ para $\ell$ grande por $H/M\le\ell^{-c_1}$. La restricción de $\pi$ entre dos de sus cortes es libre por sustitución. De ahí la aditividad exacta de los libres y, en viabilidad conjunta, $D_U\le D^+\le D^\pi(U)$. Las divisiones quitan la primera franja y después la última. En los dos hijos retirados la exigencia es vacía, así que $D^\pi(U)-D^+$ es la suma de los dos incrementos ordinarios de [14, §5] para el intervalo de exigencias $U$. Los padres tienen alturas $3H,2H$, con hijos de proporción $\ge1/3$. Se emplean las fronteras en filas prefijadas y la canónica de la raíz determinista de $M$ filas en ambos pasos.

El tope $H_*=3H$ basta en [14]. Su §1 admite una madre mayor y su §5 se refiere a padres interiores de esa madre. En particular se evita usar [10, §2, (4)] con una raíz que exceda $\ell^3$. Verifiqué los parámetros con $\mathfrak B_h=\ell^\theta(1+\sqrt{q_h})$ en la notación de [14], con $\theta>0$ pequeño.

* Para $\ell\le h\le3\ell^{3/2}$, [06, (3)] sobre las visitas completas da [10, (D)] con $\xi=5/6$ y centro $v_2$ de [114, §1](114_segundo_termino_de_la_forma_y_centrados.md). El error adicional $q_h\ell^{-5/6}$ es $\lesssim\sqrt{q_h}$. La cota de [10, (1)] para cada intervalo da (H) tomando la pérdida de entrada menor que $\theta$. Hasta $4\ell$ se usa $D_I\le D_{\rm total}\le C_\nu\ell^\nu$ para todo $\nu>0$.
* Para (B) las razones de $q_h h^{-1/3}$ y $q_h\ell^{-3/2}$ a $\sqrt{q_h}$ son $h^{1/6}/\sqrt\ell$ y $\sqrt{q_h}\ell^{-3/2}$, ambas acotadas. Además
$$
       \mathfrak B_h/s_h=\ell^\theta
           \left(\ell^{-1/2}h^{-1/3}+h^{1/6}/\ell\right)
                   \lesssim \ell^{-3/4+\theta}.
$$
* Sirve (V) con $\omega=0$. En los compactos ampliados $0\le v_2\le C/\ell$ y $|v_2'|\le C/\ell^2$ por su fórmula. Las pendientes de las franjas canónicas son comparables por [08, (2)](08_geometria_minima.md).

Se puede tomar $\beta=1$, $c_4$ positivo pequeño menor que $c_2$ y $0<\zeta<1/20$ en [14, (7)]. Los dos padres exceden $\ell^{1+c_4}$. El término $\ell^{-1+\zeta}$ cabe en $\ell^{-5/6}=q_\ell/s_\ell$ y, para $h\gtrsim\ell$,
$$
        \mathfrak B_h^2/s_h\lesssim
                       \ell^{2\theta-3/2} h^{2/3}.
$$
La suma diádica está dominada por su extremo superior. Ambos padres juntos cuestan $\le C_\nu\ell^{2\theta+\nu}q_H/s_H$ en primera media. Se toman $2\theta+\nu<\epsilon$.

## 2. Comparación del bloque ampliado con la raíz completa

En [10, §1], para imponer un intervalo de longitud $H\ge\ell$ se usa la visita completa en esa longitud, primero entre los cortes de $\pi$ y para el otro signo entre los de un óptimo de visitas. Las duraciones se estiman desde la raíz por [08, (2)], disponible en todo grado polinómico. Para el signo bajo basta estudiar pérdida $<Hv_2(\lambda)\le Cq_H$. En este rango de $H$ ya $q_H/s_H\le\ell^{-1/2}$, de modo que la primera localización da cambio relativo de pendiente $\le K H^{-1/3}$. Esto verifica el uso de [10, (1)] sin un precio proporcional a $q_M$. Para $D^\pi(U)$ basta [06, (3)] en la caja restringida. En las dos cuentas el cambio de centro cuesta $\le K q_H H^{-1/3}\le K\sqrt{q_H}$. Absorbiendo los logaritmos se obtiene [128, (2)].

Sea $\Gamma$ un óptimo para $U$ en la raíz completa. En ese mismo evento su pérdida es $\le Cq_H+C_\theta\ell^\theta B_H=o(s_H)$, con $B_H=1+\sqrt{q_H}$. Vale otra vez la duración de [08, (2)] en $U$, ahora para este óptimo cualquiera. Entre sus cortes la restricción satisface todas las visitas de $U$. La ganancia al liberarla es al menos el déficit de visitas completas en esa caja. La cota simultánea de [06, (3)] y el módulo de $v_2$ dan ganancia $\ge Hv_2(\lambda)-C_\theta'\ell^\theta B_H$. La nueva cadena tiene pérdida global a lo sumo $b_*=C_\theta''\ell^\theta B_H$ y conserva **todas las marcas exteriores a $U$**.

Si hay una marca común de $\Gamma,\pi$ en cada franja añadida, sustituir en $\pi$ entre ambas por $\Gamma$ conserva las visitas y los cortes extremos de $U^+$. El tramo de $\pi$ entre las anclas pesa por lo menos lo que el de $\Gamma$. Recíprocamente, el déficit de ese tramo de $\Gamma$ frente al de $\pi$ no supera $D_U$, porque en los otros dos tramos la canónica tampoco puede pesar menos, por sustitución libre. Las marcas comunes se cuentan una sola vez y las visitas de $U$ están estrictamente entre sus filas. Así $D^+\le D_U$, luego hay igualdad.

Por contraposición, si $D^+>D_U$ falta un encuentro en una de las dos franjas deterministas y la cadena liberada sigue disjunta de $\pi$ allí. Para cada franja se aplica [119, (2)](119_anticoncentracion_con_testigo_de_un_solo_lado.md) con test seguro, $h=H$ y $b_*/s_H\lesssim\ell^{-3/4+\theta}$. Sus fronteras tienen márgenes proporcionales en la raíz. Se retira la regularidad antes de estimar la probabilidad de existencia. Sumando las dos probabilidades y usando en el acierto $D^+-D_U\le D^\pi(U)-D_U\le C_\theta\ell^\theta B_H$ resulta
$$
   \mathbb E|D^+-D_U|\le K C_\theta\ell^{2\theta}B_H^2/s_H
                          +O_A(\ell^{-A}).
$$
Como $B_H^2\le4q_H$ aquí, se concluye (1). La estimación se hace con la pérdida pequeña después de liberar. Cobrar la disjunción directamente con el presupuesto $Cq_H$ podría perder una potencia.

## 3. Error en primera media para sumar los costos individuales

### Alturas $\ell^{1+c_2}\le H\le\ell^{3/2}$

Se aplica [10, (7)] con $r=H$, costo individual $\widehat c_i^{\,H}$ de [20, §3](20_pisos_y_costos.md), tope $K_*=(\log(2+\ell))^{200}$ y recorte global $L=\ell^\eta q_H$, $\eta>0$ pequeño fijo. Se exige la visita a $i$ entre ambas marcas conservadas. La falta de injerto da $K_*$ y la imposibilidad de leer un cruce da cero para el puntaje entero. El cruce tardío es el límite anterior de la primera marca recogida después de la frontera en filas. Con esas convenciones el puntaje $F$ sólo lee el bloque y su ampliación en $H$ filas por lado, se conserva por herencia y cumple las condiciones de medibilidad y traslación de [12, §1](12_reinsercion.md).

Verifiqué la uniformidad requerida de [10, (11)]. En los vértices de los recortes de la banda de $9H$ filas se mantiene el radio $H$, con márgenes mayores que $2H$ hasta el bloque. Las cajas de esa prueba tienen alturas $\asymp H$, mayores que $\ell^{1+c'}$ con $0<c'<c_2$ y menores que $\ell^Y$ para un único $3/2<Y<8/3$, por ejemplo $Y=2$. En [10, (9)] los arcos cortos usan [01, (5)](01_dos_omisiones.md). Para los largos se usa la prueba de [02, §5](02_induccion_cajas.md) tras (U), disponible para todos los intervalos, sin exigir $H$ mayor que la mitad de la altura del recorte. En el signo alto de [10, (10)] las omisiones próximas al borde artificial a distancia $O(\ell^{1/8})$ cuestan $K\ell^{-7/8}$ y las demás fallidas por longitud de arco cuestan $\sum_{h\lesssim\ell} K q_h/s_h\lesssim K\ell^{-5/6}$ en escalas diádicas. Ambas cantidades caben en $Kq_H\ell^{-5/6}$. El cierre de la reparación sólo se cobra si hay alguna fallida. Esos rangos y la transferencia a celdas mantienen constantes comunes para todos los enteros $H$ dados, tomando el margen inferior del argumento menor que $c_2$. No se necesita una unión de las esperanzas sobre radios.

Por $H/M\le\ell^{-c_1}$ la banda tiene márgenes $\ge c_0M/2$ en la raíz grande. Con $g_H=q_H\ell^{-5/6}$, [10, (11)] verifica [12, (G)] y [12, (1)] da $\mathbb E|F|\le C_\nu\ell^\nu g_H$. Para quitar el recorte se usa [112, (2)](112_dispersion_en_todas_las_cadenas_casi_optimas.md) en su afirmación sobre omisiones. Hay a lo sumo $K(1+q_H)$ en el bloque, y también se excluye que falten las marcas de lectura en un radio entero. Se mantienen los últimos cruces para calcular los costos. Por [06, (3)] y la duración canónica, $D^\pi(U)+\sum_{i\in U}\widehat c_i^{\,H}=o(L)$ en el evento simultáneo si la pérdida de entrada es menor que $\eta$. Así $F=D^\pi(U)-\sum_{i\in U}\widehat c_i^{\,H}$ en dicho evento.

Cada fila tiene márgenes proporcionales y $\ge2H$ en la raíz. [20, (6)] admite $u=H\ge\ell$, con altura madre polinómica, y cuesta $K/(\ell s_H)$ por fila. El error total junto con (1) es $\le C_\nu\ell^\nu q_H/s_H$ y $s_H\ge\ell^{5/6}$. La desigualdad triangular da (3) en este rango.

### Alturas $1\le H<\ell^{1+c_2}$

Fijo $0<c_2<\min(1/10,\epsilon/10)$. Si $U^-_i=\{u\in U:u<i\}$, la telescopía de [117, (2)] da exactamente
$$
           D_U-\sum_{i\in U}c_i
                =-\sum_{i<j,\ i,j\in U}\delta(i,j\mid U^-_i).
$$
En efecto a $j$ fijo la suma sin el signo es $D_{U^-_j}+c_j-D_{U^-_j\cup\{j\}}$. Se puede usar cero para todos los términos en inviabilidad de la raíz. Los conjuntos previos tienen la forma exigida por [127, (1)] con $S_+=\varnothing$. Se admite $\zeta>0$ menor que $1/2-c_2$ y que el margen $c_0$, y $\gamma=1/10$. Se cuentan a lo sumo $H$ pares por distancia. Para las distancias menores que $\ell^{1/10}$ resulta $C_\nu q_H\ell^{-9/10+\nu}$. Para las demás, por $\sum_{u\le H}u^{-1/3}\le C H^{2/3}$ y $B_H\le2\ell^{c_2/2}$,
$$
    C_\nu H\ell^{-5/2+\nu} B_H H^{2/3}
        \le C'_\nu q_H\ell^{-5/6+7c_2/6+\nu}.
$$
Sirve $\nu>0$ con $7c_2/6+\nu<\epsilon$. En $H=1$ la suma es vacía. Esto demuestra el alcance de (3) bajo la única entrada adicional indicada.

## 4. Prueba de (4) al reducir el radio de [122]

Reemplazar $D_U$ por la suma de los $c_i$ en la correlación centrada cuesta a lo sumo dos veces (3), admisible por $\ell^{-5/6}\le m^{-1/3}$. Para la regla $Z_i$ de [122, §§1–2] con $n=\lfloor\ell^\xi\rfloor$, $0<\xi<\min(c_3/4,\epsilon/4,1/10)$, revisé los dos espacios de probabilidad.

* **Raíz completa.** Las filas están en el interior con margen proporcional, en particular mayor que $\ell$. La omisión de $i$ cuesta $K/\ell$ por [01, §5]. Fuera de la excepción de inserción corta $c_i\le K_*$. Si los dos encuentros del óptimo individual con la canónica que encierran la omitida están dentro del radio, el injerto entre ellos ya tiene costo $c_i$. De otro modo una de las dos franjas fijas a distancias entre $n/4$ y $n/2$ está libre de encuentros. En esas alturas $n\ge\ell^{\xi/2}$ para $\ell$ grande y $K_*/s_n$ decrece con margen de potencia. Sirven [08, (2), §3, (4)] con el peso de omisión en la cara que contiene $i$. Las fronteras de malla tienen margen proporcional en la raíz. La suma cuesta $K\Pr(O_i)/s_n$ y los topes se absorben en otro polilogaritmo. Resulta $\mathbb E|c_i-Z_i|\le K/(\ell s_n)$.
* **Sólo las $9n$ filas.** Para un par fijo de celdas de [12, (G)], el corte de una omisión, representada con duración cero, cae en una ventana determinista de longitud $\le K w_n$ por [08, (2)]. Hay $O(K n^{2/3})$ ventanas de longitud $3\ell$ y paso $\ell$ que lo cubren por sus tercios centrales. Son interiores porque $K w_n=o(n\ell)$. Las filas activas a sus extremos son de etiquetas estrictamente menor y mayor que $i$, a distancia $\le C\Lambda^{12}$ de ella por duración. Entre esas etiquetas inclusivas la restricción es óptima libre por sustitución. Las puntas temporales de la malla no tienen marcas casi seguramente. Sólo se unen pares de etiquetas polilogarítmicos y ventanas deterministas. En cada rectángulo la altura está dentro del tope polilogarítmico de [111, (2)](111_ventanas_multiples_con_un_presupuesto_global.md) eligiendo su exponente grande. Sirven $w=1$ y umbral cero, con fallo de regularidad de potencia arbitraria por Chernoff. El costo es $\le K/\ell$ por rectángulo. Multiplicar por el tope de la regla da $\mathbb E\sup |Z_i|\le K n^{2/3}/\ell$.

La banda empieza tras $a_i=i-4n-1$ filas. Tiene márgenes $\ge c_0M/2$, pues $n=o(m)$ y $m\le M$. Además $a_i-f\ge m-4n-1$. Tomando $m'=\lfloor c'm\rfloor$ con $0<c'<\min(c_0/8,1/8)$ se tiene $m'\le a_i/2$, $a_i-m'\ge f$ y $m'/n\ge\ell^{c_3/2}$ para $\ell$ grande. El test sólo usa los relojes de las primeras $f$ filas, admisibles incluso hasta el tiempo terminal por [12, §4]. Con (G) a precio $n^{2/3}/\ell$, [12, (2)] para $Y$ y para uno con el mismo horizonte cancela su media auxiliar. El costo por fila, incluido el centrado del error de localización, es
$$
    \frac{K}{\ell s_n}
       + C_\nu\ell^\nu\frac{n^{2/3}}\ell\left(\frac{n}{m}\right)^{1/3}
      \le \frac{K+C_\nu\ell^{\nu+\xi}}{\ell m^{1/3}}.
$$
Se usó $s_n\ge\ell^{1/2}\ge m^{1/3}$ por $m\le\ell^{3/2}$. Basta $\nu+\xi<\epsilon$ y sumar en $H$ filas. Para [126, §1](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) el intervalo interior $B_0\subseteq B_1$ hereda las hipótesis de margen, distancia y tope de longitud de $B_1$. La suma de las dos cotas de (4) da el factor dos anunciado, también si alguno es vacío.

## 5. Transferencia con $\alpha\le1/2$ y $\alpha<\tau<1$

Supongo [123, (1)] con $D_U$ en la raíz entera y el módulo fuera de la esperanza, en la elección determinista de [128, §3]. Para una conclusión uniforme en $\lambda/\ell$ la hipótesis ha de ser uniforme en el mismo compacto. Una hipótesis sólo en una sucesión determinista de pendientes transfiere el resultado en esa sucesión.

Se tiene $\ell^{1+\alpha}/2<R\le\ell^{1+\alpha}$ y $M\asymp\ell^{1+\tau}$. Sirven $c<\tau$, $0<c_1<\tau-\alpha$ y $0<c_2<\alpha$ en §1, con $R\le\ell^{3/2}$ aun en $\alpha=1/2$. Repitiendo el paso al puntaje $F$ de §3 de este dictamen, ahora manteniendo el signo en la primera diferencia, se obtiene
$$
   |\mathbb E_M F|
        \le C_\nu\ell^\nu q_R
                  \left(\ell^{-5/6-\rho}+s_R^{-1}\right),
       \qquad s_R^{-1}\lesssim\ell^{-5/6-\alpha/3}.
$$
Aquí intervienen (1) de [128] y [20, (6)], sin usar (3) de [128].

La banda de $9R$ deja en la raíz inicial al menos $c_0M-4R\ge c_0M/2$ filas a cada lado. Si por ejemplo el margen inicial es $M/50$ redondeado, el retardo $\lfloor M/20\rfloor$ de [123] excede la mitad del prefijo. Para la comparación con $M_0=\lceil\ell^{120}\rceil$ basta usar $\lfloor c'M\rfloor$ en la primera raíz con $0<c'<c_0/8$ y $\lfloor M_0/20\rfloor$ en la segunda, donde los bloques tienen márgenes $\ge M_0/5$. Ambos retardos superan el radio por un factor $\ell^{\gamma'}$ con $0<\gamma'<\tau-\alpha$. Se fija la misma regla y un horizonte común en [12, (2)]. El test uno da
$$
       |\mathbb E_{M_0} F-\mathbb E_M F|
        \le C_\nu\ell^\nu q_R\ell^{-5/6}(R/M)^{1/3}
        \lesssim C_\nu\ell^\nu q_R\ell^{-5/6-(\tau-\alpha)/3}.
$$
La comparación exige igualdad de pendiente $\lambda$. El tamaño y la posición de la primera raíz no entran en la regla local.

En la segunda raíz se quita el recorte y se aplica otra vez [20, (6)] en cada fila. La prueba individual de [20, (3)] con test uno, $m=\lfloor M_0/100\rfloor$, y [21, (7), §5](21_sumas_con_duracion.md) dan error $\le\ell^{-30}$ por fila al sustituir $\mathbb E c_i$ por $\kappa_D p(\lambda)$, con $D=\sqrt\lambda$. En efecto $\ell\le m\le M_0/50$, el error individual es $C_\nu\ell^\nu/(\ell s_m)$ y el de probabilidad de omisión $\le\ell^{-33}$. La cota agregada de [20] por sí sola no justificaría dividir por el número de filas. Al dividir el resultado de bloque por $R$ se gana $q_R/R=\ell^{-1}$, lo que prueba [123, (6)] con $\gamma$ de [128, (5)].

Sólo hace falta la divisibilidad de $R_3=2^{\lfloor3\log_2\ell\rfloor}$ por $R$. En el árbol del intervalo central de $R_3$ filas en la raíz auxiliar los padres tienen altura entre $2R$ y $R_3$, los hijos son mitades y las visitas son completas. Se cumple [22, (8)](22_visitas_afines.md) con margen inferior de exponente estrictamente menor que $\alpha$, referencia $\lambda$ y (A), (D) para $H_*=R_3$, $Y=7/2$ por [115, (1), §2](115_arranque_directo_y_pendiente_de_apoyo.md). Se mantiene el centro auxiliar con residuo $\ell^{-10}$ y la pérdida $\theta$ de [22] suficientemente pequeña. La referencia afín se cancela exactamente en los incrementos. Hay $R_3/h$ padres de altura $h$, así que el precio por fila de sumar sus medias es
$$
          C_\nu\ell^\nu\sum_{h=2R,4R,\ldots,R_3}\frac1{\ell s_h}
          \lesssim C_\nu\ell^{-11/6-\alpha/3+\nu}.
$$
La raíz auxiliar permanece determinista en todas estas aplicaciones. No se impone (D) a su altura.

Por [08, (2)] la pendiente de la restricción de $R_3$ filas cambia relativamente en $\le K R_3^{-1/3}$. La integración de [115, (2)] y su cota simultánea (6) cuestan por fila
$$
       K\ell^{-1}R_3^{-1/3}
         + C_\nu\ell^\nu(1+\sqrt{q_{R_3}})/R_3
            \lesssim C'_\nu\ell^{-2+\nu}.
$$
[03, (13)](03_puente_todas_las_escalas.md) da $\kappa_D p(\lambda)=v_2(\lambda)+O(\ell^{-2})$. Ambas pérdidas caben en [123, (2)] porque $\gamma=\min\{\rho,\alpha/3,(\tau-\alpha)/3\}\le1/6$. Incluso cuando $\alpha=1/2$, el último exponente es estrictamente menor que $1/6$ por $\tau<1$. Esto acredita (5) como implicación. Con (3) de [128] como única entrada para la diferencia de medias se obtendría $\rho=0$ en esa comparación de medias.
