# Revisión adversarial de [78] · Separación de las salidas

**13 de diciembre de 2026. Dictamen favorable a [78, (1)–(3)](78_separacion_de_salidas.md).** Verifiqué las potencias, la dependencia de los datos y la identificación de los máximos para visitas completas, libre de Poisson y prefijo browniano. No encuentro una implicación inválida con los datos de [77, §1](77_cuenta_de_salidas.md). De ese capítulo sólo se usan las definiciones, (1) y (2). **La separación no depende de la cota de esperanza [77, (4)]** ni de su demostración. Distingo abajo lo que puede condicionarse en cada etapa. Al final doy dos límites al alcance y una comprobación para las bandas de la sustitución.

## 1. Escalas y entradas

Fijo $\nu,J,\eta,R$ como en [77, §1], los perfiles de prueba deterministas, $\lambda/\ell\in[0.95,1.05]$ y el apoyo de la tangente, común en cada unión pura. Se trabaja con desplazamientos físicos, $w_j=2\lambda j^{2/3}$, $s_j=\sqrt\lambda j^{1/3}$. Eventualmente
$$
 m_b/3\ge\ell^\kappa,\qquad
 \eta<\kappa/400,\qquad
 300\eta<\min\{\kappa/3,1/(10000J)\},\qquad
 \gamma_J-300p_0\eta>1/3 .
$$
En la última desigualdad uso $\gamma_J\ge0.37475$ y $300p_0\eta<300\kappa/(10^6(\nu+1))$. En particular se puede usar [75, (4)](75_tasa_puntual.md) con el $J$ dado y, si se requiere su parámetro auxiliar, $\gamma=1/3$. La traslación de ambos tiempos por la misma constante centra el intervalo de desplazamientos, mantiene la duración y no cambia la ley. En un intervalo de longitud a lo sumo $\ell^{300\eta}w_j$ tomo $R'$ igual al máximo entre uno y su longitud dividida por $w_j$ y prolongo por $-\infty$ los perfiles sobre la parte añadida. El error en [29, (1)](29_varias_sustituciones.md) para el núcleo dividido por $s_j$ es entonces $\le C\ell^{-\gamma_J}(R')^{p_0}\le\ell^{-1/3}$. Así se verifica la entrada [77, (2)] aun cuando el intervalo efectivo esté reducido a un punto. El piso cero de las visitas se aplica sobre la altura cruda antes de sustraer el centro.

## 2. Localización de toda la fila y realización de copias

Para $u,v\in I$ en altura $j$ la pendiente efectiva es $\theta=\lambda+(v-u)/j$ y $\theta/\lambda=1+O(\ell^{300\eta}j^{-1/3})=1+o(1)$. [74, (4)](74_cortes_con_dos_leyes.md) exige comparabilidad, suficiente aunque $\theta/\ell$ salga de $[0.95,1.05]$. Denoto por $t_h$ el corte tras $h$ filas de un óptimo y por
$$
 p_h=(i+h)\lambda+(1-h/j)u+(h/j)v
$$
su interpolación. Al menos uno de $h,j-h$ es $\ge j/2\ge\ell^{\kappa/4}$. Aplicando (4) desde ese lado con exponente de altura $\kappa/4$ se tiene $|t_h-p_h|\le C\ell^{\eta/2}w_j$ en todos los cortes, incluidas las puntas por igualdad. El intervalo completo $[t_{h-1},t_h]$ pertenece al tubo de [78, (2)] ya que ambos desplazamientos interpolados pertenecen a $I$ y
$$
 C\ell^{\eta/2} w_j+\lambda\le \ell^{2\eta}w_j .
$$
El término $\lambda$ desplaza el origen de la fila anterior al de la actual. Esto cubre duraciones nulas y filas sin marcas usadas. Las reglas de [44, §2](44_base_de_la_induccion.md) y [67, §3](67_defecto_medio.md) permiten cortar con puntas cerradas sin duplicar marcas. Se usa el evento simultáneo de [74, §§1–2] en las puntas y los cortes de una ventana polinómica. No hay unión de errores individuales sobre los pares de un continuo.

Sea $\mathcal H$ la información que fija la familia de intervalos y sea la banda entera independiente de $\mathcal H$. En una fila escribo $D_r$ para la región de (2) de la copia $r$. Dada $\mathcal H$, los $D_r$ son disjuntos y fijos. Para Poisson basta usar
$$
 N^{(r)}=N|_{D_r}+\widehat N_r|_{D_r^c}
$$
con procesos auxiliares independientes entre sí, de los datos y del ambiente. Para un browniano bilateral estándar $B$, si $\pi_r$ es la proyección sobre $D_r$, defino
$$
 B^{(r)}(t)=\widehat B_r(t)
       -\big(\widehat B_r(\pi_r(t))-\widehat B_r(\pi_r(0))\big)
       +B(\pi_r(t))-B(\pi_r(0)).
$$
Los movimientos auxiliares son independientes con la misma convención. Un incremento sobre $[a,b]$ usa del original sólo el incremento de su intersección con $D_r$ y del auxiliar el del complemento. Se obtiene la ley bilateral incluso si $D_r$ contiene el origen. La deriva uno se suma después. La construcción usa incrementos, evitando que los valores absolutos de varios movimientos copiados compartan la historia anterior. La independencia por intervalos disjuntos dentro de cada fila y por filas da condicionalmente la ley producto completa. En el caso de familias elegidas entre un conjunto finito las fórmulas son medibles por partición en sus valores.

Se aplica la localización al original y a todas las copias. En el acierto un óptimo original se transporta a la copia y viceversa. Las dos inclusiones prueban la igualdad de los máximos. En las visitas se exige también viabilidad por [74, (2)]. Los fallos se suman por unión con potencia aumentada según el grado del número de copias. Esta parte admite la cota condicional respecto de $\mathcal H$ porque todo el ambiente de la banda conserva su ley. Las copias siguen compartiendo con el original la información de sus tubos. La ley producto entre ellas se utiliza sin condicionar en el acierto.

## 3. Últimas filas del prefijo

Si $2R w_m\le\ell^{128\eta}w_l$, el evento estricto es vacío. En el otro caso $m/l>(2R)^{-3/2}\ell^{192\eta}$. Con $b=\lceil l\ell^{90\eta}\rceil$ y $n=m-l-b$ se tiene
$$
 \frac{b}{m}\le C_R\ell^{-102\eta},\qquad n\ge m/2,\qquad
 \ell^{60\eta}\le\frac{w_b}{w_l}\le2^{2/3}\ell^{60\eta},
 \qquad \frac{s_b}{s_l}\ge\ell^{30\eta}.
$$
En esta etapa los $U_i$ de [78, (3)] son **deterministas**. Para cada $x\in I_m$, $y\in U_i$ la banda de $m-l$ filas tiene pendiente efectiva $\lambda(1+O_R(m^{-1/3}))$. La interpolación del corte tras $n$ filas tiene desplazamiento $y+(x-y)b/(m-l)$. La corrección respecto de $y$, dividida por $w_b$, es a lo sumo $4R(b/m)^{1/3}$. Con [74, (4)] aplicado a las últimas $b$ filas queda dentro de $I_i$ todo corte óptimo. Para $u\in I_i$ las dos duraciones son admisibles simultáneamente en los rectángulos enteros, pues
$$
 \frac{|u-x|}{n\lambda}
 \le\frac{2R w_m+\ell^{2\eta}w_b}{n\lambda}=o(1),\qquad
 \frac{|u-y|}{b\lambda}\le 2\ell^{3\eta}b^{-1/3}=o(1).
$$
Aquí $|I_i|/w_b\le\ell^{-47\eta}+2\ell^{2\eta}\le\ell^{3\eta}$. Al ampliar una segunda vez para los tubos, la distancia entre ellos en cada fila es al menos
$$
 \tfrac12\ell^{70\eta} w_l-4\ell^{2\eta}w_b>0 .
$$
La composición de los valores crudos tiene centro aditivo, porque las desviaciones de las dos duraciones respecto de sus duraciones nominales suman $(u-x)+(y-u)=y-x$. El cambio a pisos en las dos piezas usa viabilidad simultánea. Esta justificación es necesaria porque la composición con pisos puede cambiar el valor en el fallo.

Sea $\mathcal F_n$ la información de las primeras $n$ filas. Se construyen siempre los $Z_i$ con los pisos y las ventanas deterministas de [78, §3]. Por §2 las copias de las últimas $b$ filas tienen ley producto dada $\mathcal F_n$. El perfil $F_n$ en $I_i$ se define manteniendo la entrada en $I_m$, también cuando $I_i$ sobresale de ese intervalo. Es semicontinuo superior, de máximo real y medible por [29, §1]. Después de fijar $\mathcal F_n$ es un perfil fijo. Lo mismo vale para $g_0|_{U_i}$ prolongado por $-\infty$ en el resto de $I_i$, salvo que sea idénticamente $-\infty$, caso en que (3) es inmediato. Así los $Z_i$ son independientes condicionalmente a $\mathcal F_n$.

La probabilidad de que algún $Z_i$ difiera de $\max_{U_i} A_l$ es $O_P(\ell^{-P})$ **sin condicionar**, con constante dependiente del orden $P$ y de $q$. El evento suficiente incluye la localización del prefijo completo y la viabilidad de sus primeras $n$ filas. Para estos dos sucesos no se necesita ni se deduce una cota de fallo uniforme dada $\mathcal F_n$.

## 4. Anticoncentración y producto condicional

En unidades $s_b,w_b$ y con origen en el centro de $I_i$, la referencia de [28, (1)](28_suavizado_browniano.md) recibe los dos perfiles divididos por $s_b$. Las piezas de una cubierta unitaria tienen centros a distancia $\le\ell^{3\eta}$ y $2\ell^{3\eta}b^{-1/3}=o(1)$. Por [63, (1)](63_densidad_uniforme.md) la probabilidad de un intervalo de longitud $d$ para ese máximo $Y$ es $\le C\ell^{6\eta}d$. El costo cuadrático de la cubierta admite soportes cerrados arbitrarios, incluso aislados.

Para $X=Z_i/s_b$ real, [29, (4)] en los dos sentidos da, condicionalmente a $\mathcal F_n$, para $a\in\mathbb R$, $d>0$, $\rho>0$,
$$
 \Pr\{X\in[a,a+d]\mid\mathcal F_n\}
 \le \Pr\{Y\in[a-\rho,a+d+\rho]\mid\mathcal F_n\}
                     +4\ell^{-1/3}/\rho .
$$
Se deja subir el extremo inferior del ensayo hasta $a$ para contar también el átomo en $a$. Los perfiles y el umbral pueden variar al fijar $\mathcal F_n$, por la uniformidad de las dos entradas. Con $\rho=\ell^{-1/6}$ y $d=2Ts_l/s_b\le2\ell^{-20\eta}$ se obtiene
$$
 C\ell^{-14\eta}+C(1+\ell^{6\eta})\ell^{-1/6}
 \le \ell^{-12\eta},
$$
ya que $18\eta<1/6$. Para $X$ browniano basta la cota de $Y$. Esta cuenta se hace en las unidades de la banda $b$ aun si $m/b$ diverge.

Sea $E$ el acierto de la identificación de todos los máximos. En el evento de [78, (3)] intersectado con $E$, los $Z_i$ están en $[a_l-Ts_l,a_l]$. Por inclusión, la probabilidad buscada es a lo sumo
$$
 \Pr(E^c)+
 \mathbb E\!\left[
 \prod_{i=2}^q
 \Pr\{|Z_i-Z_1|\le Ts_l\mid\mathcal F_n,Z_1\}\right]
 \le O_P(\ell^{-P})+\ell^{-12\eta(q-1)} .
$$
El producto se calcula tras descartar $E$ de la condición necesaria. La ley condicional de cada copia restante conserva la cota de intervalo al fijar el valor $Z_1$. El máximo global $a_l$ y los índices activos no forman parte del condicionamiento. Esto prueba (3).

## 5. Elección de la lista y límites de la uniformidad

Si los índices extremos de un grupo son $j,k$, entonces $|J_G|\le(k-j+1)w_l$. Dos grupos distintos tienen separación de al menos $Lw_l$ porque entre sus índices contiguos hay diferencia entera $\ge L+1$. Para $k-j>\ell^{128\eta}-1$ y $q$ fijo,
$$
 (q-1)\lceil\ell^{70\eta}\rceil+3L<\ell^{128\eta}
$$
eventualmente. Todos los bloques ensayados caben entre $j$ y $k$ y contienen un activo al ser su longitud $3L$ y los saltos $\le L$. Las uniones tienen longitud $\le3Lw_l\le\ell^{13\eta}w_l$ y distancias $\ge(\lceil\ell^{70\eta}\rceil-3L)w_l\ge\ell^{70\eta}w_l/2$. El truncamiento por $I_m$ sólo acorta las longitudes y puede dejar una celda reducida a un extremo. Se enumeran por adelantado los $j$ con bloques existentes, a lo sumo $2+2R(m/l)^{2/3}$ opciones. Para cada opción (3) estima la lista fija sin imponer que $j$ inicie un grupo. La unión con $12\eta(q-1),P>A+2\nu/3+1$ prueba [78, (1)]. Se puede unir también sobre un número polinómico de niveles aumentando la potencia.

Dos precauciones delimitan el uso posterior.

* La cota es uniforme en perfiles deterministas. Un evento simultáneo sobre todos los perfiles es falso. En la referencia browniana tome $m=\lfloor\ell^\nu\rfloor$, $l=m_b$ y $f$ soportado en cero. La elección $g_0=-F_{m-l}$ tras observar el prefijo da un perfil continuo, hace $A_l$ constante y activa todas las celdas. El único grupo tiene longitud $2Rw_m\gg\ell^{128\eta}w_l$. Por el mismo motivo, los grupos definidos con las primeras $m-l$ filas no sirven para elegir directamente los tubos de las últimas $b$ de esas mismas filas.
* Sí se pueden usar los grupos en filas posteriores independientes del prefijo. Por ejemplo, para bandas de altura $j\in[l/3,l]$ dentro del dominio de [78, §2], en el acierto de (1) basta ensanchar $J_G$ por $\ell^{9\eta}w_l$ a cada lado. El diámetro resultante es $\le\ell^{129\eta}w_j$ y los tubos de (2) son disjuntos pues $L>2\ell^{9\eta}+2\ell^{2\eta}$. Este acierto pertenece a las primeras $m-l$ filas y la familia tiene tamaño polinómico. Si se usan varias bandas futuras se requiere que conserven **conjuntamente** su ley producto dados los datos de selección. La construcción de §2 vale para cada ley pura. Para comparar un Poisson y un browniano acoplados por aproximación fuerte se puede pasar primero a la ley producto de copias de cada tipo por separado y luego acoplar las dos leyes producto grupo por grupo. El empalme de intervalos no garantiza por sí solo independencia de las parejas bajo un acoplamiento preexistente entre ambos tipos.

En [79, §§2–5](79_tasa_con_dos_perfiles.md) se cumple precisamente esta separación. Las filas $m-l+1,\ldots,m$ son independientes del prefijo de $m-l$ filas, se reemplazan por copias en cada ley por separado y se usa el acoplamiento del paso final en las leyes de grupo ya obtenidas. Fijar el prefijo en que vale el control de diámetros es lícito. La selección de salidas por optimalidad y el acierto del recorte de los cortes interiores se pagan como excepciones sin imponerlos al calcular el producto. Para $l=m$ hay un solo grupo determinista. Esta comprobación se refiere a la interfaz con [78].

Revisión sobre las versiones de [77] y [78] con prefijos SHA-256 945999110bbe y 7e6ba45754d6.
