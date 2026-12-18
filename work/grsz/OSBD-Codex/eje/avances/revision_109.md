# Revisión de [109] · Segundo momento en los mismos relojes

**13 de diciembre de 2026. Dictamen favorable bajo la entrada [108, §1](108_error_condicional_de_una_franja_intermedia.md).** Revisé [109, §§1–5](109_segundo_momento_con_los_mismos_relojes.md) y la aplicabilidad de las tres afirmaciones de [108, §1], con prefijos SHA-256 de [109] y [108] respectivamente de7ca5870ec7696b y d302358944ff1d25. La prueba interna de [108] se revisa por separado. No encontré una implicación inválida en [109]. La estimación integrada de la media condicional basta para los términos del árbol con peso conocido al condicionar. Los últimos términos requieren (8), obtenida mediante la comparación de un solo signo.

## 1. Perfiles, pisos y comparación marginal

Cuando los datos son aleatorios se fija primero la información independiente que determina ambos perfiles. Se restan sus dos máximos **antes de construir los productos con piso final**. Esto preserva $X-Y$ y todas las estimaciones siguientes para los perfiles normalizados son uniformes. Los momentos separados de $X,Y$ usados en (3)–(5) y la independencia para el primer término de (10) se leen con esa convención. Las alturas iniciales sin normalizar podrían incluso carecer de momentos.

Para desplazamientos $u,u'$ en el intervalo de perfiles, la duración relativa difiere de uno a lo sumo en $4R m^{-1/3}\le1/2$. En la excepción puntual ambos argumentos están fijos en cero y la duración relativa vale uno. La pérdida en [74, (1)–(2)](74_cortes_con_dos_leyes.md) es $O_R(m\sqrt\ell\,m^{-2/3})=O_R(s_m)$. Para el lado inferior se pueden usar juntos los dos puntos donde los perfiles alcanzan sus máximos. Las visitas son viables simultáneamente en el acierto. Esto justifica (3).

Con los perfiles ya normalizados, los momentos de los valores de prueba crecen a lo sumo polinómicamente en $\ell$. Los pesos crudos con piso cero están entre cero y la cuenta total en las $m$ filas en $[-Rw_m,m\ell+Rw_m]$, de media $O_R(\ell m^2)$. El tamaño de los centros también es polinómico. Para los productos intermedios, el piso final acota el lado negativo y en el superior las bandas disjuntas sólo usan las marcas de esa misma ventana. Estas cotas nunca exigen una cota inferior de los dos perfiles en sus soportes.

En [75, (4)](75_tasa_puntual.md) la comparación es la de [29, (1)](29_varias_sustituciones.md) con **dos** perfiles arbitrarios, aunque el resultado de distribución de [75, (3)] requiera una punta fija. Aquí se usa $R'=2R\le R_e$ para $\ell$ grande y se transforman los perfiles a $x\mapsto f(w_m x)/s_m$, $y\mapsto g_0(w_m y)/s_m$, el umbral a $b/s_m$. Al volver se paga $s_m$ una sola vez. Para $m\le m_b$ la restricción de duraciones en [75, (5)] contiene todos los pares necesarios. El fallo se paga uniformemente en $b$ por la propiedad de Lipschitz de la parte positiva y los momentos de las alturas reales y de la referencia. Ambos rangos cubren todas las alturas y ambas leyes se comparan con la misma referencia marginal. Se obtiene (4) sin construir una referencia cercana simultáneamente a los dos productos en los relojes originales.

El paso a medias por $b\to-\infty$ admite la mayorante $|X-Y|$. Para el otro signo, $(-X-b)_+=(X+b)_+-X-b$. Si $T=C_R\ell^\delta s_m$, el resto de la integral de las dos partes positivas sobre $b>T$, multiplicada por dos, es $\mathbb E (|X|-T)_+^2$ y análogamente para $Y$. Es despreciable por (3) y los cuartos momentos polinómicos. La integral restante cuesta $O(Ts_m\ell^{-\gamma_1})$, como en (5).

## 2. Signos a pequeña altura y en una hoja del árbol

Por [64, (2)](64_curvatura_de_la_forma.md) con [72, (1)](72_potencia_casi_media.md), al tomar incremento $\sqrt\ell$ y $H=2$ el resto de la tangente del defecto es de orden $\ell^{-1/2+\delta}(\ell^{-1/2}+\ell^{-7/2})=O(\ell^{-1+\delta})$. Los dos valores del defecto son $O(\ell^{-1})$ por [92, (2)](92_cota_de_la_perdida_sin_logaritmos.md). Dividir por $\sqrt\ell$ da (6).

A puntas fijas, las visitas con piso cero están dominadas en crudo por el libre. La diferencia de los centros, libre menos visitas, es $m v(\ell)+(\beta-b_\ell)(u'-u)$. Por tanto en los máximos es $Y-X$ lo que se acota por arriba, aun si sus óptimos difieren. Para $m<2h$ los dos costos divididos por $s_m$ son de órdenes $m^{2/3}\ell^{-3/2}$ y $O_R(m^{1/3}\ell^{-1+\delta})$. Juntos son $O_R(\ell^{-1/2+\delta})$. Como $\gamma_1=\gamma+6\delta<1/2-4\delta$, esto y (4) implican la cota de $\mathbb E|X-Y|$. El paso al segundo momento por (3) paga sólo $\ell^\delta s_m$, más el fallo de potencia arbitraria.

Para $m\ge2h$ todo nodo $I=(i,i+d]$ satisface $d\ge h\ge\ell$ para $\ell$ grande. En [108] se toma $n=i$, $r=m-i-d$, $P=L$, $S=V$. La composición sin pisos de [44, (2)](44_base_de_la_induccion.md) y [67, §3](67_defecto_medio.md) da exactamente $U_L=H_{i+d}$ y $U_V=H_i$. Esto incluye los nodos con alguno de los flancos vacío y la raíz con ambos vacíos. El mismo apoyo de las visitas y la misma pendiente del libre en todas las piezas de cada tipo aseguran la aditividad. El piso $-\ell^{3\nu+5}$ se toma en los dos casos sobre el valor final centrado. En particular (7) vale para la diferencia tal como aparece en el telescopado, incluidos los fallos.

En un nodo terminal, se conserva un óptimo de $H_i$ con visitas en $I$. Al pasar al libre se mantienen perfiles, tiempos y pesos de los flancos. Dentro del árbol, sólo en este paso se necesita el orden crudo **en los mismos relojes** dentro de $I$. Por [108, (2)] y el piso inactivo, en el acierto
$$
 \frac{(-D_I)_+}{s_d}
 \le C\left(d^{2/3}\ell^{-3/2}
               +d^{1/3}\ell^{-1+2\delta}\right)
 \le C'\ell^{-1/2+2\delta},
$$
pues $d<2h$. La segunda pérdida de $\delta$ en la pendiente proviene de la distancia entre los dos cortes. En el fallo se usa el segundo momento polinómico de $D_I$. Así (7) controla $|\mathbb E D_I|$ y la identidad $\mathbb E|D_I|=\mathbb E D_I+2\mathbb E(-D_I)_+$ da (8).

## 3. Pesos condicionales y fallos en (10)

Para (9) se vuelve a usar [108, §1] en el mismo nodo con las **tres** bandas libres y una copia independiente sólo de las filas de $I$. Es válido comparar $X$ y $X_I$ con los productos de piso final porque (3) los deja por encima de ese piso en ambas realizaciones salvo fallo de potencia arbitraria. La propia ley de $X_I$ es la de $X$. La cantidad de nodos es a lo sumo $2m$, por lo que se conservan las excepciones de potencia arbitraria al unirlas.

La identidad (10) es exacta, sin restricción a un evento. Para cada diferencia terminal los coeficientes sobre su rama suman $X_{I_*}$, los incrementos hasta $X_I$ y el resto $X-X_I$, dando $X$. Verifiqué por separado los tres tipos de esperanza.

* **Raíz.** Fijados los perfiles, $X_{I_*}$ sólo usa la copia completa y $D_{I_*}$ sólo los relojes originales. Por (3) y los momentos en el fallo, $\mathbb E|X_{I_*}|\le C\ell^\delta s_m$. El otro factor es $|\mathbb E D_{I_*}|\le C s_m\ell^{-\gamma_1}$ por (7). La factorización se hace en la ley completa.
* **Todo nodo distinto de la raíz, incluidos los terminales.** Sea $W_I=X_I-X_{\widehat I}$ y $A_I=\mathbb E[D_I\mid\mathcal F_I]$. Ninguno de los dos valores de $W_I$ conserva filas originales de $I$, puesto que el padre contiene a $I$. Dadas $\mathcal F_I$ y todas las copias, $W_I$ es conocido y la esperanza de $D_I$ sigue siendo $A_I$. Luego $\mathbb E[W_I D_I]=\mathbb E[W_I A_I]$. En el acierto de (9) para nodo y padre se tiene $|W_I|\le C\ell^\delta s_d$ por comparación con $X$ y $|\widehat I|\le3d$. El costo allí es $\le C\ell^\delta s_d\mathbb E|A_I|$ por simple mayoración. Si $E$ es el fallo, el resto es a lo sumo $\|W_I\|_4\|A_I\|_4\Pr(E)^{1/2}$ y $\|A_I\|_4\le\|D_I\|_4$ por Jensen. Están disponibles los momentos polinómicos uniformes. El orden de estas operaciones en [109] es correcto incluso si $E$ depende de las filas originales de $I$.
* **Resto terminal.** El peso $X-X_I$ sí puede depender de las filas originales de $I$. En el acierto se usa $C\ell^\delta s_d\mathbb E|D_I|$ por (8)–(9) y en el fallo las normas cuartas de $X-X_I,D_I$ por el mismo cálculo. Aquí (7) sola no bastaría.

En los tres casos se obtiene $C s_d^2\ell^{\delta-\gamma_1}$ por término. Al cambiar $H_m-H_0$ por $X-Y$ en el producto con $X$, la viabilidad simultánea y (3) dejan la discrepancia en un fallo de potencia arbitraria. Las mismas normas cuartas cubren ese error.

## 4. Suma, exponente y transferencia

Si un hijo tiene longitud $d$, su padre mide al menos $2d-1\ge3d/2$ pues $d\ge h\ge2$. Así la suma de $|I|^{-1/3}$ sobre la rama de cada fila es $O(h^{-1/3})$. La cuenta de [109, §4] suma $O(s_m^2(m/h)^{1/3})$, sin factor logarítmico. La identidad final del segundo momento lleva el signo $+\mathbb E(Y^2-X^2)$, conforme a (5). Con $\delta-\gamma_1=-\gamma-5\delta$ se obtiene (1). Para $m\le\ell^\alpha$, $\alpha<3$, se puede elegir $\max(0,\alpha/3-1/2)<\gamma<1/2$.

En la cuenta de [109, §5], al variar $h$ en el rango del árbol, el término de pendiente $h^{1/3}\ell^{-1}$, salvo las pérdidas arbitrariamente pequeñas, es la media geométrica de los dos términos dentro del paréntesis. No cambia el balance en $h\asymp\ell^{3/2}$ cuando esa escala está disponible.

En el par de puntas $(0,0)$ se resta exactamente $m v(\ell)$. [61, (1) y §6](61_bordes_logaritmicos.md) compara las visitas con piso cero con todos los reinicios de OSBD en la misma caja, con costo cuadrático medio $O(\log^2(2+\ell))$, incluido el fallo por conteos. El supremo se reduce por monotonía a semilla y plano y la cota se absorbe porque $s_m^2\ell^{-\gamma}\ge\ell^{1-\gamma}$. Esto justifica (2), con el supremo dentro de la esperanza. En (1) se conservan los perfiles de prueba fijados antes del ambiente, como exige la aplicación de [108].
