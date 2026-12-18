# Revisión independiente de [139] · Momentos con pocos nodos activos

**Dictamen favorable.** Se justifican [139, (1)] y la multiplicación por [139, (2)] en las dos aplicaciones indicadas. No encontré una laguna matemática. Los dos puntos en que importan los órdenes de las operaciones son la independencia de los ensayos de omisión y la cancelación de índices simples. En el primer caso hay que trabajar con relojes restringidos a conjuntos deterministas. En el segundo hay que desarrollar los momentos sin condicionar a que sean pocos los desplazamientos.

Versión revisada de [139](139_momentos_del_peso_con_pocos_nodos_activos.md), SHA-256 cc6b0bd81913d5e23a84f337a3915a282fe898e63b89bbd8fd9a6d9c3a5d976a. Verifiqué las interfaces con [08, (2), (6)], [124]–[126], [134] y [136].

## 1. Hipótesis y alcance

Uso la ley de [119, §1] de relojes de Poisson independientes de tasa uno en una raíz determinista, con $\lambda/\ell$ en un compacto fijo de $(0,\infty)$ y $M$ entre potencias fijas de $\ell$. Se heredan de [136] los intervalos y la malla deterministas, las exigencias previas vacías, los márgenes de proporción fija, $H\le\ell$, $b=B=\lceil\ell^\xi\rceil$, $0<\xi<1/4$, $m\ge\ell^\eta$ y $D\ell^\eta\le d\le s_m\ell^{-\eta}$, $D=\sqrt\lambda$. En particular $b/d$ es pequeño como potencia. En [125] la entrada es $k=f-m$, y $A$ queda contenido en las primeras $k$ filas. Se puede leer todo el vector $g_j$ mediante el perfil de déficit con tope $B$, incluso en un corte con imposibilidad de satisfacer $A$. Aquí se usa $C_A=-\infty$ en ese corte. La convención de costo cero en inviabilidad global para las esperanzas de la raíz no interviene en esta lectura de la cara.

Para $A=\varnothing$ todos los pesos son nulos y la interacción vale cero. En el resto se tiene $m\le C_0H$ y $H/M\le\ell^{-c}$. La uniformidad es en los parámetros deterministas con estas restricciones. El máximo de (1) sí es simultáneo en todos los índices de la malla. El argumento no requiere uniones sobre el continuo de mallas posibles.

## 2. Localización de las omisiones

Si $g_j\ne0$, ninguna cadena óptima del prefijo hasta $x_j$ satisface todas las visitas de $A$. En particular la canónica inferior omite una de ellas. Sería incorrecto utilizar el recíproco, que aquí no se necesita.

Sea $a_h=\lfloor h/2\rfloor$ y $n_h=3h-a_h$, con $h=2^am\le C_0H$. Las filas con $h\le f-i<2h$ entre las de $A$ forman un intervalo, quizá vacío, de longitud $\le h$. Dentro de $P_h=\{f-3h+1,\ldots,f-a_h\}$ quedan al menos $h$ filas antes y al menos $h-a_h$ después. Los márgenes son una fracción fija de $n_h$. El hecho de que $h/M$ sea pequeño como potencia deja también toda la banda y los tiempos de (3)–(4) en el interior de la raíz. En particular el corredor ampliado por los nodos adicionales de [126] sigue siendo de radio $K w_M$, ya que $d^2\le w_m\ell^{-2\eta}$.

La pendiente del prefijo de $f$ filas es $\theta_j=x_j/f$, con $|\theta_j-\lambda|\le K\ell M^{-1/3}$. Para $r=3h,a_h$, [08, (2)] a déficit cero da simultáneamente
$$
 |t_{f-r}-(x_j-r\theta_j)|\le K w_h
$$
para los cortes de la canónica correspondiente. Ambas longitudes son de orden $h\gg(\log\ell)^{12}$. Si $x_j$ está en la celda de centro $x$, el reemplazo de $x_j-r\theta_j$ por $x-r\lambda$ cuesta a lo sumo
$$
 w_h+K\ell h M^{-1/3}\le (1+K(h/M)^{1/3})w_h .
$$
Esto prueba (3). El recorte entre esos dos cortes conserva la canónica de últimos cruces, pues una mejora estricta o la sustitución por un último cruce más tardío mejoraría peso o regla de elección en la caja original.

## 3. Un ensayo de omisión con independencia comprobable

Fijada la celda, las dos ventanas (3) son deterministas. Para cualquier entrada $u$ y salida $v$ en ellas,
$$
 v-u=n_h\lambda+O(K_1w_h),\qquad
 |(v-u)/n_h-\lambda|\le C K_1\ell h^{-1/3}.
$$
La pendiente es comparable, uniformemente en los extremos, incluso con los límites laterales. Para cualquier frontera $l$ de la banda, de los dos tramos hasta sus extremos al menos uno tiene altura $\ge n_h/2$. En cualquier óptimo, [08, (2)] en ese tramo aproxima el corte por el de la interpolación afín entre $u,v$, con error $K w_h$. La interpolación se aparta de $x-(f-l)\lambda$ a lo sumo $K_1 w_h$ por los dos errores extremos. El corte anterior queda en el mismo tubo aumentado en $\lambda\lesssim w_h$. Todos los tiempos en que se recogen marcas de $l$ están entonces en (4), a la vez para todos los óptimos y los extremos de (3). Se fija $K_2$ después de $K_1$. No se usa [08, (2)] en un tramo de una sola fila.

Para precisar la afirmación sobre la canónica al borrar marcas, considérese el puntaje de cada vector de cortes físicos compatibles, con sus lados. Para cada vector el puntaje reducido es menor o igual que el completo. Todos los vectores óptimos completos conservan sus marcas por la inclusión anterior. Los dos máximos son por tanto iguales y cada vector óptimo reducido tiene que ser óptimo completo, con el mismo conjunto de marcas recogidas. Esta igualdad de los conjuntos de máximos preserva la elección de los últimos cruces. Es lícito conservar el dominio de cortes físicos común aunque desaparezcan instantes en la palabra reducida.

El evento $E_x$ puede definirse en la palabra reducida, sin revelar los cortes de la canónica del prefijo. Basta recorrer las posiciones de los dos extremos con relación a las marcas retenidas, incluidas sus opciones laterales. Así es medible en las restricciones de (4). Para calcular su marginal se completa por procesos independientes en el complemento de (4). Se usa la coincidencia anterior salvo fallo arbitrario en la ley completa, y se subdividen las dos ventanas de (3) en $O(1+K_1)$ celdas cada una de ancho $\le w_h\le w_{n_h}$. La diferencia de centros es $n_h\lambda+O(K_1w_{n_h})$ y el intervalo de filas es interior. [08, (6)] permite una omisión en alguna canónica de esas celdas a precio $\le K h/\ell+O_{A_*}(\ell^{-A_*})$. El resultado opera incluso con $n_h<\ell$, por la prueba de [08, §5] a altura de potencia. Una estimación de la omisión en un único par de extremos fijos resultaría insuficiente.

## 4. Concentración y momentos de la cuenta

Se pueden mantener celdas completas de ancho $w_h$ en los extremos de la cubierta del corredor. Para centros separados por $\lceil3K_2+4\rceil w_h$ o más, los intervalos de (4) son disjuntos en cada fila. En cada clase los $E_x$ son independientes por incrementos independientes y por independencia entre filas. Esta afirmación se usa sin condicionar a la buena localización de la canónica ni al éxito de las completaciones. Para $X$ la suma de los indicadores de una clase con media $v$,
$$
 \mathbb E e^X\le e^{(e-1)v},\qquad
 \Pr(X>2v+t)\le e^{(e-3)v-t}\le e^{-t}.
$$
El número total de celdas para esa escala es $\le K w_M/w_h$. La excepción de (5) se elige con potencia superior al grado de esta cantidad. Tomando $t$ múltiplo suficientemente grande de $\log(2+\ell)$, sumando clases y uniendo las escalas se obtiene (6). Cuando $Kq_h$ supera uno basta la misma cota. No se requiere independencia entre escalas.

Cada celda contiene a lo sumo $1+w_h/d^2\le 2w_h/d^2$ nodos. En la buena localización original, la cuenta de los índices activos es a lo sumo
$$
 \sum_{h=2^a m\le C_0H} K\frac{w_h+q_h w_M}{d^2}
       \le K'\frac{w_H+q_H w_M}{d^2}.
$$
Ambas sumas son geométricas y la constante admite el factor fijo $C_0$. Definiendo $R=(w_H+q_Hw_M)/d^2$, en el caso no vacío $R\ge C_0^{-2/3}\ell^{2\eta}$. La cota polinómica determinista $N_{\rm act}\le N$ y las excepciones de potencia arbitraria dan $\mathbb E N_{\rm act}^p\le K_p R^p$ para cada entero fijo $p$. Los ensayos auxiliares empleados para demostrar este hecho se pueden ajustar al momento solicitado sin cambiar $g_j$.

## 5. Cancelación y estimación simultánea de las sumas

Para una paridad y un segmento fijos, en cada monomio de grado $2p$ con un índice $j$ simple se fijan los datos exteriores de [125, §3] para ese nodo. Si no hay realización buena, $W_j$ se anula. Si la hay, en el tubo legal se conservan los relojes hasta $k$ y el perfil completo de déficits truncados por [124]. Esto fija $g$ y los demás pesos de la misma paridad, aun para $j\pm2$, cuyos intervalos sólo comparten una punta fija con $I_j$. Fuera del tubo el factor $W_j$ es cero. La media condicional de ese único peso es $O_A(\ell^{-A})$, por la zona central de [125] y la reindexación del reparto binomial. El producto tiene así esperanza de orden arbitrariamente pequeño. Se paga la unión algebraica de a lo sumo $N^{2p}$ términos antes de usar ninguna cuenta de actividad.

En los monomios restantes hay a lo sumo $p$ índices distintos. La fórmula [125, (3)] anula el peso si $g_j=0$. Para cada realización la cantidad de esos monomios con producto no nulo está acotada por $\sum_{a=1}^p a^{2p}N_{\rm act}^a\le C_pN_{\rm act}^p$, también para $N_{\rm act}=0$. Se acotan sus módulos por $(K b/d)^{2p}$ y se toma esperanza. Las dos paridades se suman mediante la desigualdad de potencias, obteniendo
$$
 \mathbb E |S_u|^{2p}\le K_p (b/d)^{2p}R^p .
$$
Los errores anteriores se absorben pues $d$ es a lo sumo polinómico y $b\ge1$. Si $N\le\ell^{P'}$, para un fallo deseado $O(\ell^{-A})$ basta elegir $2p\epsilon>A+P'+1$ y luego las potencias internas de excepción según $p$. Markov y unión en $u$ dan (1), porque
$$
 (b/d)\sqrt R=\frac{b s_M}{d^2}\sqrt{q_H+w_H/w_M}.
$$
Es decisivo que el evento de (7) no se haya introducido como indicador en la media condicional del peso.

## 6. Alcance exacto de la sustitución

Escribo $L=(b s_M/d^2)\sqrt{q_H+w_H/w_M}$. En la suma por partes de [126, §3], el reemplazo de $\Psi_{n-1}$ por $\Psi_0$ cuesta a lo sumo una constante por $b N_*\max_u|S_u|$ en la intersección de activaciones de [136, (4)] con $\iota=0$. Se usan (1) y la cota de $N_*$ en la ley original, conservando el precio $q_H^2 b/s_m$ de la intersección. El costo total es $O_\epsilon(\ell^\epsilon b^2q_H^2 L/s_m)$. El descarte de nodos malos mantiene el otro término con $(d/s_m)^4$.

En el producto final se puede truncar $S_N$ a $\ell^{\epsilon'}L$ y dividir por ese tope determinista antes de usar $\mathcal D$. El test sigue leyendo sólo las primeras $f$ filas. El centrado por [125, (4)] se aplica al peso original, pagando por momentos los errores del recorte. Resulta
$$
 |\mathbb E\delta(A,J)|\le C_\epsilon\ell^\epsilon
 \left[L\mathcal D+\frac{b^2q_H^2}{s_m}
        \left((d/s_m)^4+L\right)\right].
$$
Bajo las condiciones adicionales de [134] para [136, (2)], se reemplaza $L\mathcal D$ por
$$
 Lq_H(m^{-2/3}+\ell^{-5/6})+q_H^2 H^{-1/3}b/s_m .
$$
En efecto el nuevo tope se aplica al residuo corregido. El término de duración se sigue ensayando mediante el cambio de un único nodo. Esto verifica las dos apariciones de la mejora y delimita los términos que quedan iguales. Cualquier pérdida auxiliar se elige menor que la final. Si $H\asymp\ell^{3/4}$, el factor de mejora es $O(\ell^{-\min(1/8,c/3)})$ por $H/M\le\ell^{-c}$, coherente con la observación inicial de [139].
