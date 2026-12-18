# Revisión adversarial independiente de [373] · Diferencia a todos los órdenes

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [373, §§1–5](373_diferencia_a_todos_los_ordenes_de_la_malla.md), SHA-256 `d98da779f5e9ea847767c838245b2ee897dc35e989885917cd8099639a0a9087`. Se justifican (1)–(7), con el factor $\theta$ en la correlación con el residuo y en los tres errores de malla, para cada orden entero fijo $n\ge1$. La duración conserva el costo de [156, (7)] sin esa mejora. No hallé una implicación inválida ni una corrección necesaria.

## 1. Versiones y alcance de la lectura

Cotejé los originales, identificados por prefijos SHA-256, en los puntos siguientes.

* [08, (2)](08_geometria_minima.md) `e290b22afb1755c4`, [10, §1](10_cortes_canonicos.md) `01bd2f9fcbc64b07`, [115, (2), (5) y (6)](115_arranque_directo_y_pendiente_de_apoyo.md) `46c6907530d1f715` y [340, (1) y §§3–4](340_calibracion_y_grupos_separados_hasta_altura_cubica.md) `206eaa709a4ecfe5` para pendientes, cargos y alcance cúbico.
* [117, (1)](117_diferencias_mixtas_con_exigencias_previas.md) `ae6c38970910ce94`, [124, (2)–(7) y §5](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) `1ad62b6c014b26ef`, [125, §§1–3](125_desplazamientos_en_una_malla_y_momentos_del_peso.md) `6071775aa29ce05a`, [126, §§1–3](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) `dcc64de5b6b66256` y [248, §§1–3](248_centrar_antes_de_la_ultima_banda_libre.md) `466963f942d4039b` para el signo, los pagos, la fibra y la comparación de perfiles.
* [119, (2)–(3)](119_anticoncentracion_con_testigo_de_un_solo_lado.md) `7841aac02710d3de`, [130, (1) y §6](130_dos_cadenas_disjuntas_con_una_salida_comun.md) `89ff194cf1a01285`, [134, §2](134_duracion_del_sufijo_en_la_correlacion_con_el_peso.md) `ea0e4100e2c76963`, [151, §1](151_costos_con_relojes_en_ambos_exteriores.md) `fe22fac5798d5dff`, [152, §§1–3](152_seleccionar_nodos_con_los_dos_exteriores.md) `6b748df8f1d58faf`, [155, (1)](155_centrar_el_residuo_con_dos_exteriores.md) `ebb068e2923cd977`, [156, §§2–6](156_cambios_sucesivos_en_una_malla.md) `f3a558366d172231` y [368, §§2–4](368_dos_grupos_izquierdos_en_una_malla_comun.md) `6df5a29fb6ca161e` para los precios de sucesos y lecturas, las selecciones y la resta.
* Contrasté además las precisiones de las revisiones de [125](revision_125.md) `1b84604a127d2dfb`, [156](revision_156.md) `cb2b206652835423`, [248](revision_248.md) `71f131122945c7cb`, [340](revision_340.md) `3080758ec67d35b8` y [368](revision_368.md) `6ae0be4a98f715a9`. La prueba de [373] usa el módulo de la diferencia exacta de pesos. No necesita la linealización de [368] ni su estimación de soporte.

En la ley ordinaria de la raíz determinista, con $M\lambda$ de duración y $\lambda/\ell$ en un compacto positivo, escribo $P=A^+\setminus A^-$, $h=|A^-|$ y $R=|P|$. Las filas de $P$ son consecutivas y siguen inmediatamente a $A^-$. Por [117],
$$
 \delta(A^+,J)-\delta(A^-,J)
   =D_{A^+}-D_{A^-}+D_{A^-\cup J}-D_{A^+\cup J}
   =\delta(P,J\mid A^-).
$$
La identidad incluye el cero conjunto en inviabilidad. En los prefijos o sufijos auxiliares mantengo el costo $+\infty$ si falta la visita, con la saturación del pago correspondiente. Así las variables auxiliares de una cara nunca leen la viabilidad global.

Se conservan $M\le\ell^{P_*}$ de grado fijo y el margen inferior de [152, §1], $H/M\le\ell^{-c_2}$, $h,|J|\in[H/4,H]$, $\ell\le R\le3H/4$ y $p_0=\max J-f\in[H/4,C_0H]$. Todo esto, incluida la frontera $f$, es determinista. En la conclusión el módulo se toma por fuera de la media. El control simultáneo para escoger tiempos de corte con los relojes se usa en los pasos de regularidad. La afirmación no estima una selección aleatoria de los intervalos de filas dentro de la media.

De las hipótesis sobre $d$ resultan $20b/d\le10\ell^{-\eta}$, $b/s_m\le\ell^{-2\eta}/2$ y $d^2/w_H\le\ell^{-2\eta}$ con $w_u=s_u^2$. Se pueden disminuir los exponentes positivos para absorber constantes, fracciones fijas y logaritmos en [119], [125] y [130]. Se tiene $0<\theta\le1$ y su inversa es a lo sumo polinómica. Conservo explícitamente $B=o(s_M)$, pues a $H=\ell^3$ exige $M/\ell^{9/2}\to\infty$. La sola separación de grados entre $H$ y $M$ no lo garantiza. Las cotas de corredor sólo precisan $50B\lesssim s_M$ en escalas grandes.

## 2. Dos recuperaciones entre cortes propios

[115, (2)] y la absoluta continuidad local de la forma dan $|v(\mu)-v(\nu)|\le C\ell^{-2}|\mu-\nu|$ en los compactos ampliados. [115, (6)] da el insumo de visitas completas de [10, §1]. En [340, (1)] se controla el tamaño $u$ del **intervalo exigido**, aunque la caja madre tenga altura mayor que $\ell^3$. El término $q_u/\ell$ de [10] es $\le\sqrt{20}\sqrt{q_u}$ para $u\le20\ell^3$. Esta cota simultánea se aplica a la caja hasta $k=f-m$ y a las dos cajas locales, con ambos lados en los cortes, antes de elegir las cadenas. Las visitas completas en cajas de pendiente comparable son viables en el acierto simultáneo, también por la cota de huecos logarítmicos.

Para un déficit libre $a$ en una caja de pendiente $\nu\asymp\ell$, la condición de [08, (2)] en un tramo de $u$ filas es
$$
 u^{-2/3}\Lambda+\frac{a}{\sqrt\ell\,u}=o(1).
$$
Da para la pendiente $\mu_u$ del tramo
$$
 \frac{|\mu_u-\nu|}{\ell}
   \le K u^{-1/3}+C\sqrt{\frac{a}{\sqrt\ell\,u}}.                 \tag{R1}
$$
Basta que $u$ crezca como potencia y el segundo sumando tienda a cero. No se requiere $a=o(s_u)$. En la raíz, el corte $s$ de la premisa de (2) da una cadena libre de déficit $\le50B$ por concatenación. Por los márgenes de $k$ y $B=o(s_M)$, (R1) da $|\lambda_s-\lambda|/\ell\le K M^{-1/3}$.

Fijo $0<\alpha<\min(1/4,\xi/2)$ y escribo $\sigma=0,1$ para $-,+$, respectivamente. Uso los tres cortes de entrada en $A^-$, paso de $A^-$ a $P$ y salida de $P$. Con los tiempos de un óptimo de ese signo, denoto por $d_h,d_R$ los costos locales de las visitas completas. Mantengo los lados en esos cortes. Entre sus cortes el óptimo ya maximiza cada tramo con sus propias exigencias, pues una mejora local se podría insertar sin cambiar las visitas de los demás tramos. Con $a_0=D^\sigma_k(s)$, después de liberar $A^-$ el déficit en el prefijo es exactamente $a_1=a_0-d_h$. Después de liberar además $P$ en el signo positivo, $a_2=a_1-\sigma d_R$. Para el signo negativo el segundo tramo ya era libre. En la fórmula de $a_2$ uso $d_R$ sólo después de verificar la viabilidad local. En particular $0\le a_2\le a_1\le a_0$.

Primero, $a_0=(h+\sigma R)v(\lambda_s)+O_\alpha(\ell^\alpha B_H)$ cumple el criterio de (R1) en $h$, pues $q_H/(\sqrt\ell\,h)=O(\ell^{-3/2})$ y $B_H\le2\sqrt{H/\ell}$ para $H>\ell$. Luego $\mu_-\asymp\ell$ y se puede evaluar $d_h$ por [340, (1)]. Como la reoptimización conserva los cortes, (R1) en la cadena mejorada estima la misma $\mu_-$ con $a_1$. Así
$$
 \begin{aligned}
 a_1
  &=(h+\sigma R)v(\lambda_s)-h v(\mu_-)+O_\alpha(\ell^\alpha B_H)\\
  &\le Cq_R+C_\alpha K\ell^\alpha B_H
                   +Cq_H\sqrt{a_1/(\sqrt\ell H)} .
 \end{aligned}
$$
Usé $h\asymp H$ y, para $\ell\le u\le \ell^3$,
$$
 q_u u^{-1/3}/\sqrt{q_u}=u^{1/6}/\sqrt\ell\le1,\qquad
 q_u^2/(\sqrt\ell u)=q_u\ell^{-3/2}\le B_u.
$$
La última raíz cuesta a lo sumo $a_1/2+C' q_H\ell^{-3/2}$ por Young. En consecuencia
$$
 \frac{a_1}{\sqrt\ell R}\le
 C_\alpha\left(\ell^{-3/2}+K\ell^{\alpha-1/2}\right)=o(1)
$$
por $R\ge\ell$ y $B_H\le1+\ell$. Esto permite aplicar (R1) en $R$ incluso en $H=\ell^3$, $R\asymp\ell$, donde usar directamente $q_H/(\sqrt\ell R)$ podría dar orden $\ell^{1/2}$.

Ahora $\mu\asymp\ell$, de modo que se puede evaluar el costo $d_R$ a los propios cortes para los dos signos. Se tiene
$$
 a_2=h(v(\lambda_s)-v(\mu_-))
       +\sigma R(v(\lambda_s)-v(\mu))
       +O_\alpha(\ell^\alpha B_H).
$$
Usando (R1) con $a_2$ en ambos tramos y el módulo de $v$, cada raíz cuesta $\le a_2/4+Cq_u\ell^{-3/2}$ con $u=h,R$. Los errores geométricos cuestan $K B_H$. Así $a_2\le C_\alpha K\ell^\alpha B_H$. El paso a la precisión de la punta sigue de
$$
 \begin{aligned}
 q_R(R^{-1/3}+M^{-1/3}) &\le 2B_R,\\
 q_R\sqrt{\frac{\ell^\alpha B_H}{\sqrt\ell R}}
   &=\ell^{\alpha/2}\sqrt{q_R}\sqrt{B_H/\ell^{3/2}}
    \le C\ell^{\alpha/2}B_R.
 \end{aligned}
$$
Se obtiene $d_R^\pm=R v(\lambda)+O_\alpha(K\ell^\alpha B_R)$, distinguiendo los dos pares de cortes. Al liberar $P$ en el óptimo positivo se construye una opción para el negativo, y al exigir $P$ en el negativo se construye una para el positivo. Por tanto
$$
 d_R^+\le D_k^+(s)-D_k^-(s)\le d_R^- .
$$
Los redondeos en $a^+-a^-$ introducen a lo sumo una unidad. El margen $\alpha<\xi/2$ permite absorberlo todo en $b_0$ y da (2). Este argumento usa comparabilidad de pendiente antes de estimar cada costo local y evita aplicar la cota simultánea en una caja seleccionada de pendiente desconocida.

## 3. Pagos, extremos e inversión

El pago $\bar E^+$ queda entre $E^-$ y $E^+$, incluso si uno o ambos costos son infinitos. Los pagos son enteros en $[0,2b]$, se conocen en las primeras $k$ filas y distan a lo sumo $b_0$ en todo tiempo. Para cada $t$ se tiene $\min_{s\le t}u(s,t)=0$. Por ello al propagar ambos mínimos quedan en $[0,2b]$ y su diferencia en $[-b_0,b_0]$. Esto da (3) sin condicionar en (2).

Los minimizadores de los pagos recortados original y modificado a un $t$ relevante satisfacen
$$
 C_k(s)+F_k(s)\ge C_f(t)+F_f(t)-u(s,t)\ge L-22b.
$$
El primer paso concatena la banda con el mejor sufijo desde $t$. Por (2) y la contracción del recorte a $[-b,b]$ los pagos original y modificado coinciden en todos esos minimizadores. Esta doble comparación excluye tanto que el nuevo mínimo sea menor como que sea mayor.

Queda identificar los valores con los costos **sin** recorte. En $k,f,f+m$, [340, (1)] con (R1) y $q_H M^{-1/3}\le B_H$ da la regularidad de [248, (2)] para ambos signos y para $J$ en las fronteras respectivas. Los cargos pertenecen a $[0,B-b]$ eligiendo grande $C$. El minimizador real del costo en $f$ tiene $u\le D_f^\pm(t)\le B$, de modo que su entrada cae en el corredor $L-21B$ y conserva su pago centrado por [248, (2)]. La truncación por debajo aumenta los candidatos y la truncación por arriba los deja en valor al menos $b$ después de sumar $u$ y restar la base $b$. El valor real centrado ya es $\le b$. Esto comprueba la igualdad de [248, (3)], incluidos los empates.

En un problema de dos caras, comparar con el mejor corte libre da déficit libre del corte real $\le2B$. Allí las caras difieren de sus cargos en $\le b$ cada una, y al comparar otra vez con el corte libre, restando los cargos, el déficit del corte se reduce a $\le4b$. La misma cota vale con los pagos truncados por su módulo. Ambos cálculos se leen entonces en el corredor relevante. Si $C=C_f$ y $h_J=[F_f-F_{f,J}-e]_b$, el funcional común es
$$
  2\Phi(Y)=\sup_z(Y(z)+F_f(z))-\sup_z(Y(z)+F_f(z)-h_J(z)).
$$
Tiene módulo $\le b$ para $\Phi$ y Lipschitz uno en norma uniforme. En la regularidad $2\Phi(C-g^\pm)=L_{A^\pm}-L_{A^\pm\cup J}-e$ y $2\Phi(C)=D_J-e$. El cargo izquierdo respectivo se cancela entre ambos supremos. Así sale el signo de §5 incluso para $a^+\ne a^-$.

En la desintegración de [125, §3] se fijan los terminales, expulsiones, exterior de la primera línea, puntas y datos de la cara posterior. Si existe una realización buena, el tubo de radio $H_* =1000Qd$ alrededor de la cuerda es legal salvo coincidencias nulas y tiene brecha $>3H_*$ en el intervalo por el argumento de [125]. La inversión de [124] da los mismos relojes hasta $k$. Por tanto $E^\pm$ y $\bar E^\pm$ son comunes como funciones de tiempo físico incluso en los instantes adicionales de una lista conjunta. La variante de [124, §5] admite pagos no negativos sin monotonía. Su (3) se usa con tope $2b$, pues $3H_*>2b+2$ y los déficits propagados ya son $\le2b$. Se preservan ambos desplazamientos en **todos** los cortes de la fibra buena y [124, (6)] da constancia en cada intervalo de brecha $>2b$ de una realización. En particular se preservan ambos pesos y $\beta_i$ a distancia al menos dos del nodo movido, aun compartiendo una punta fija. El cargo macroscópico $B$ no interviene en este test de inversión.

Para [125] se evalúan $g^\pm$ en los nodos interiores y se ponen ceros auxiliares en $x_0,x_{N+1}$ como allí. Los dos intervalos de guarda en cada extremo del corredor de [126] impiden que estas puntas afecten el cotejo con el desplazamiento real. Los signos utilizan las mismas constantes, nodos e indicadores $\beta_i$. Los nodos se fijan antes de mirar los relojes. La regularidad se usa en la ley original y no como condición al promediar la fibra.

## 4. Diferencias de pesos y productos seleccionados

Denoto por $p_a$ la masa binomial del reparto interior de [125, (3)] a total fijo $n_i$. Al activar el nodo $i$ las cuentas se desplazan como si se hubiera usado el reparto $a-g_i$ antes de activarlo. Al reindexar el segundo término lleva $p_{a+g_i}\psi(a+g_i)$, con signo **más** en el subíndice. En el soporte de cualquiera de los dos pesos se tiene $|a-n_i/2|\le 3Qd$. Para todos los índices intermedios $r$ entre $a,a+g_i^+,a+g_i^-$,
$$
 \frac{p_{r+1}}{p_r}=\frac{n_i-r}{r+1}=1+O(Q/d),
 \qquad p_r/p_a\le\exp(C Qb/d)=O(1).
$$
Se usó $n_i\in[d^2,4d^2]$ y $Qb/d=o(1)$. Con el módulo $1/(Qd)$ de $\psi$ y el indicador común, recorrer los $\le b_0$ cambios de índice da $|W_i^+-W_i^-|\le K b_0/d$. La cota comprende las salidas del soporte de $\psi$.

El promedio condicional de la diferencia es de potencia arbitrariamente pequeña por el cambio de reparto de [125] en cada signo, congelando en el tubo los dos vectores. Fuera del tubo el peso de ese índice se anula. La ley sin piso sólo se usa para calcular este promedio, con error arbitrario por las colas del reparto y de los uniformes en cada mitad. Al expandir en una paridad la potencia $2p$ de la suma de diferencias, un índice simple permite fijar los demás factores en su tubo bueno. Si no hay índice simple, a lo sumo $p$ índices distintos dan $O_p(|I|^p)$ productos de costo $\le(K b_0/d)^{2p}$. Se suman las dos paridades mediante la desigualdad de potencias. Esto prueba (5) para cualquier conjunto determinista fijado, con constante uniforme. Para cada $p$ fijo las potencias arbitrarias se pueden absorber porque $d$ y el número de índices son polinómicos.

Las selecciones de [156, §2] se hacen con $p_0=\max J-f$, retirando esas filas en [152]. La raíz reducida tiene $M-p_0\asymp M$ filas, la misma pendiente, y se leen únicamente los relojes hasta $f$ y desde $\max J+1$. Los cortes relevantes satisfacen [152, (2)] porque $20b=o(s_m)$ y las pendientes se cancelan al comparar los perfiles. El conteo de celdas seleccionadas admite ancho $w_H\ell^\omega\le w_{M-p_0}$ para $\omega>0$ suficientemente pequeño, por el margen de $H/M$. El umbral $K s_H$ dividido por la raíz de ese ancho decrece como potencia. Por [119, (3)] se tienen $\le\ell^\rho$ celdas salvo fallo arbitrario para cada $\rho>0$. En la raíz original se aplica ese mismo lema al ancho $d^2$, umbral $20b$, para contar intervalos $I_i$ con algún corte relevante.

Para orden $j\le n$ se usan las $j+1$ particiones prefijadas de [156]. Cada intervalo cerrado de nodo toca divisiones de a lo sumo una de ellas, pues $2d^2<w_H/(n+1)$. Para la primera partición admisible por toda la tupla, inclusión y exclusión deja restricciones deterministas por índice y los selectores aleatorios de **una sola** partición. Todos sus puntos de comparación quedan fuera de cada intervalo admisible. Esta es la constancia conjunta usada en la fibra. Cuando indicamos simultaneidad se trata de las selecciones generadas por esas particiones y filtros, sin supremizar sobre elecciones arbitrarias de subconjuntos posteriores a la observación.

Pongo $z_i(u)=W_i^-+u(W_i^+-W_i^-)/\theta$ antes de filtrar. Para $0\le u\le1$ la suma simple en un segmento de longitud $\le2+w_H/d^2$ con los filtros deterministas cuesta, salvo fallo arbitrario,
$$
 C\ell^\rho\sqrt{2+w_H/d^2}\big(b/d+b_0/(\theta d)\big)
     \le C'\ell^\rho T_d .
$$
Se aplican (5), [125, (5)] y Markov antes de insertar los indicadores. Las uniones son polinómicas a $n$ fijo. Además $|z_i(u)|\le K b/d$. Insertados los indicadores, la suma simple sobre cualquier intervalo tiene módulo $\le C\ell^{2\rho}T_d$ y la suma de cuadrados es $\le K\ell^\rho T_d^2$. En particular la posible pequeñez de $\theta$ no aumenta la pérdida de potencia.

Para confirmar la inducción de [156], si estas dos cotas se escriben $D_0,D_0^2$, el producto de la suma simple por la suma sin vecinos de orden $u'-1$ cuenta $u'$ veces cada tupla permitida de orden $u'$. En una colisión del índice adicional $i$ con el menor vecino $v$ de la tupla, las dos sumas restantes tienen índices $\le\min(v-2,i-2)$ y $\ge v+2$, respectivamente. Esto permite que haya dos vecinos y cuenta una sola vez los índices repetidos. Cuestan $O_{u'}(D_0^{u'-2})$ por inducción y $\sum_{|i-v|\le1}|z_i z_v|\le3D_0^2$. Se obtiene $O_j(D_0^j)$ para los productos filtrados. Con $2n\rho<\alpha$ y las holguras logarítmicas resulta la cota a escala $\ell^\alpha T_d^j$.

A filtros comunes, esa suma es un polinomio en $u$ de grado $\le j$. La fórmula de Lagrange en $j+1$ puntos fijos distintos acota su derivada en $[0,1]$ por la misma cota multiplicada por una constante de $j$. Al comparar $0$ y $\theta$ se obtiene exactamente la segunda línea de (6), incluida $\theta=1$. El caso $j=0$ es constante. Los pesos interpolados sólo entran en este argumento determinista. Las identidades de cambio de ley se usan con los pesos originales de cada signo.

## 5. Acoplamiento, detección y orden de las restas

En un intervalo elemental con $c$ puntos originales, se puede construir a la vez la lista para **cada** tamaño final no negativo $r$. Para $r\le c$ se toman los primeros $r$ de una permutación uniforme de los puntos originales y para $r>c$ se agregan a los originales los primeros $r-c$ de una lista de uniformes independientes. Se ordenan en tiempo. Las listas son anidadas y los auxiliares se eligen independientemente entre intervalos, condicionando en la realización completa. En la regularidad, por [125, (1)], $c\ge d^2/2-Qd>2b$, suficiente para los cambios en ambos extremos. Las completaciones para cuentas negativas de [125, §2] sólo intervienen en la excepción al comparar valores.

A igual segmento inicial de nodos activados, las alturas de los dos signos difieren en cada nodo en $\le b_0$. En el interior del intervalo la diferencia de las cuentas acumuladas es monótona porque una lista contiene a la otra. Sumando la diferencia en el extremo izquierdo, el perfil diferencia queda entre sus valores en las dos puntas, incluidos ambos lados de cada marca. Esto cubre adición frente a borrado, una cuenta sin cambio y los dos intervalos extremos. La propiedad de Lipschitz de $\Phi$ da (7) después de promediar. Análogamente cada perfil dista de $C$ en $\le b$. Al activar un solo nodo las dos trayectorias de un mismo signo coinciden fuera de su intervalo, permitiendo las mismas elecciones auxiliares allí.

La detección a derecha de [126, §2] conserva su presupuesto. Si dos perturbaciones de módulo $\le b$ dan lecturas distintas, la comparación estricta exige sufijos disjuntos en las primeras $m$ filas posteriores a $f$. Las cadenas completadas con prefijos libres tienen déficit $\le 5b+e_i$ con $e_i=0,e$. En $f+m$ se recupera al menos $e_i-b$ reoptimizando la cola por la versión derecha de [248, (2)]. Se conserva así la disjunción con déficit $\le6b$, dentro de $\mathcal E$. Si además un nodo malo contiene un corte relevante, la duplicación de [126] en la izquierda da dos cadenas disjuntas con salida común a déficit $Kd$, por lo que [130, (1)] da el factor $K(d/s_m)^4$. Al imponer la disjunción derecha mediante [119, (2)] se conserva la testigo de un corte relevante en un intervalo malo, que sólo consulta el prefijo y el corte, como en [130, §6]. De ahí (4), sin asumir independencia de las disjunciones.

El error $\Psi_N^\pm-\Phi(C-g^\pm)$ es cero en regularidad fuera de $\mathcal Z\cap\mathcal E$. Si falta $\mathcal Z$, ambos nodos de cada intervalo elemental con corte relevante son buenos y el desplazamiento es constante allí. La cuenta del intervalo se conserva y se alcanza el desplazamiento exacto. Si falta $\mathcal E$, basta la detección para comparar lecturas. Al restar los errores entre signos se paga $\le2b_0$ por (3) y (7), lo que cuesta $K\theta L_H(d/s_m)^4$ en media.

Para revisar el paso recursivo denoto por $U_j^\pm$ la suma en media que define $R_j^\pm$ con $1-\beta_k$ adicional y por $N_j^\pm$ la suma en media de $S_j^\pm(k+3:)W_{k+1}^\pm\Delta_k^\pm$ para $k<N$. Con los pesos originales y $0\le j<n$, [156, (3)] en el nodo $k$ da, salvo error arbitrario,
$$
 R_j^\pm=U_j^\pm+\mathbb E[S_{j+1}^\pm\Phi(C)]-R_{j+1}^\pm-N_j^\pm .
$$
En efecto al extraer el menor índice se obtiene la suma de orden $j+1$ y, al usar $\Psi_{k-1}^\pm=\Phi(C)-\sum_{l<k}\Delta_l^\pm$, aparece
$$
 \sum_{k>l}W_k^\pm S_j^\pm(k+2:)
   =W_{l+1}^\pm S_j^\pm(l+3:)+S_{j+1}^\pm(l+2:)
 \qquad(l<N).
$$
Esto verifica ambos signos negativos, incluso para $j=0$ con $S_0=1$. La recursión se establece antes de seleccionar.

Se inserta entonces la misma combinación de sumas seleccionadas en las dos medias de cada diferencia según [156, (4)]. Al desarrollar el error de inserción de un indicador aparece un índice $i$ con $1-e_i^a$ y $W_i^\pm$. En su fibra se mantienen los otros pesos y selectores. Con $1-\beta_k$ se tiene $i\ge k+2$ y con $W_{k+1}$ se tiene $i\ge k+3$. El cambio de medida en $i$ se aplica a las dos bases de $\Delta_k^\pm$ por separado. En regularidad, faltar el selector excluye los cortes relevantes en $I_i$, y mover ese nodo no puede cambiar la lectura. Así la sustitución es válida en esperanza. No se cambia de medida en un índice adyacente al peso vecino.

Por (6), (7) y $|\Delta_k^\pm|\le2b$, la diferencia de los productos seleccionados de orden $j$ con $\Delta_k$ cuesta $\le C_{\alpha,n}\ell^\alpha b_0 T_d^j$. Para el vecino se suma el precio de diferenciar el propio peso, $K b_0/d$, multiplicado por $2b$ y por la cota de la suma. El costo total adicional es el factor $K b/d$ frente al precio anterior. Los términos no nulos exigen $\mathcal E$ y un corte relevante en $I_k$. Para $U_j$ se exige también $\mathcal Z$, pues $\psi(a_k)=1$ en regularidad y $\beta_k$ es común. Contando los $I_k$ y usando (4), con pérdidas arbitrarias se tiene
$$
 \begin{aligned}
 |R_j^+-R_j^-| &\lesssim \theta T_d^j L_H,\\
 |U_j^+-U_j^-| &\lesssim \theta T_d^j L_H (d/s_m)^4,\\
 |N_j^+-N_j^-| &\lesssim \theta T_d^j L_H b/d .
 \end{aligned}
$$
El primero se usa en $j=n$ y los dos restantes en $j<n$. En efecto $b_0 b/s_m=\theta L_H$. Sumar hasta $n$ cuesta sólo una constante de $n$ por $T_d\le1$. Esto recupera los tres precios del segundo término de (1) sin separar los módulos de los dos errores originales.

## 6. Residuo y duración

El término principal restante, para la mitad de la media pedida, es
$$
 \sum_{j=1}^n(-1)^{j-1}\mathbb E[(S_j^+-S_j^-)\Phi(C)] .
$$
En $2\Phi(C)=D_J-e$ se retira la constante $\mathbb E D_J-e$ por [156, (3)–(4)] con lectura uno. Se conserva el centrado por la media verdadera en el residuo
$$
 D_J-\mathbb E D_J
       -\kappa_{\sqrt\lambda}p'(\lambda)(V_J-\mathbb E V_J),
 \qquad p(\lambda)=(1+\sqrt\lambda)^{-2}.
$$
Para estimar su correlación se recorta y divide cada diferencia de sumas seleccionadas por el tope $C_{\alpha,n}\ell^\alpha\theta T_d^j$ de (6). El test usa sólo relojes hasta $f$ y desde $\max J+1$, sin introducir la regularidad global ni la canónica en la selección. [151, §1] permite ese exterior inmediatamente posterior. [155, (1)] con la extensión de [340, §3] cubre $|J|\asymp H\le\ell^3$, con $|J|/M\le\ell^{-c_2}$. El costo resulta $\theta T_d^j q_H(H^{-2/3}+1/s_H)$ a pérdidas arbitrarias. Para justificar la inserción con el residuo se puede sustituir por separado la lectura $\Phi(C)$, la constante y la lectura de duración truncada, las tres incluidas en [156, (4)].

En el producto con $V_J-\mathbb E V_J$ se usa [156, (7)] en cada signo. La prueba de [134, §2] y [156, §5] elige el último corte de máximo y la canónica del sufijo con ese dato. Al mover el menor índice en un producto filtrado quedan factores de orden $j-1$ por $O_{\alpha,n}(\ell^\alpha T_d^{j-1})$. Si la duración cambia, los dos sufijos completados por prefijos libres reales tienen déficit $\le2b$. Un encuentro en filas anteriores a $J$ fijaría la cola y los dos extremos de $J$. Para el primer encuentro en $J$ a distancia $t$ de $f$ con $r<t\le2r$, $r=m,2m,\ldots$, se conservan los cruces posteriores y la salida de la fila común por herencia. (R1) en las primeras $t$ filas y hasta la entrada en $J$, de altura entre $m$ y $t$, limita el cambio de duración a $K w_r$. La disjunción en las primeras $r$ filas cuesta $\le K b/s_r$ por [119, (2)] con test seguro. Si no se encuentran hasta $\max J$, se paga el tope $2K_0w_H$ y se usa $r=p_0$. Como
$$
 \sum_{m,2m,\ldots\le p_0} w_r/s_r+w_H/s_{p_0}\le C w_H/s_H,
 \qquad |p'(\lambda)|w_H
   =\frac{w_H}{\sqrt\lambda(1+\sqrt\lambda)^3}
   \le C q_H H^{-1/3},
$$
se obtiene $T_d^{j-1}q_H H^{-1/3}b/s_H$ por signo salvo pérdidas. Aquí basta $Q_H=1$, ya que $H>\ell$. El argumento de Lipschitz de $\Phi$ no se aplica a la selección del último máximo de la duración.

En suma, $T_d^j\le T_d$ y $T_d^{j-1}\le1$ para $1\le j\le n$ completan (1). Los parámetros de pérdida de los lemas de momentos y selección se pueden tomar arbitrariamente pequeños después de fijar $n$ y antes de fijar las potencias de excepción. El número de términos y los módulos sobre las excepciones tienen crecimiento polinómico a orden fijo. Se usan los momentos del total de marcas y los topes, con exponentes de fallo mayores que esos grados. No se deduce de esta prueba uniformidad en $n$ creciente ni una mejora de la duración por $\theta$.

## 7. Control finito de los signos de §2

Como intento independiente de refutar el argumento de los tres cortes enumeré en memoria las 1 156 palabras de longitud siete sobre cuatro letras que contienen $1234$ como subsecuencia. Para cada intervalo dividido en dos tramos consecutivos no vacíos y cada terna admisible de cortes de la palabra, calculé los máximos libres y de visitas completas en ambos tramos y los libres en ambos exteriores. En las 11 560 divisiones, las 46 624 elecciones de signo y terna óptima confirmaron $a_1\ge a_2\ge0$ y el lado correspondiente de $d_R^+\le D^+-D^-\le d_R^-$. Hubo 3 738 ternas óptimas del problema negativo en que imponer todas las visitas de la punta entre esos cortes era inviable, con cota superior infinita. Esto muestra por qué la comparabilidad de $\mu$ debe verificarse antes de usar el costo local de la punta. El argumento de §2 sí lo hace. La enumeración no interviene en las cotas uniformes.
