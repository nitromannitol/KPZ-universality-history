# Revisión independiente de [291] · Tres cartas, perfiles y una altura

**15 de diciembre de 2026 UTC. Dictamen favorable tomando [290] como entrada.** Revisé [291](291_tres_cartas_y_tracy_widom_en_un_regimen_superpolinomico.md), SHA-256 2d0c9f11fa74677c73693b734c37bd1144dcf3ee204710fab290c86618e9ddda. Se sostienen (5), (6), los momentos con piso y la sustitución del reloj bajo (7). No encontré una implicación fallida. En §5 preciso la simultaneidad para tolerancias fijadas de antemano y qué versiones más fuertes fallan. La identificación de la semilla de [290] tiene revisión separada.

## 1. Insumos y centro de la semilla

Los demás identificadores son prefijos SHA-256. Tomé [290, §1 y final de §4](290_identificacion_del_paisaje_con_reloj_a_radio_finito.md), 4ccf397af18a1b0c, con todas sus hipótesis. En [290] el horizonte reducido se llama $T$. Para [291] le corresponde $K$, real, y el horizonte físico es $T=M^2 K$. Se requiere el acoplamiento de los relojes en cada experimento con el mismo paisaje, la aproximación uniforme en probabilidad en compactos para el campo crudo, y en cada $L^q$ finito para el campo con piso. Una convergencia puntual en ley sería insuficiente. El control de momentos en compactos se apoya además en [288, (2)](288_compacidad_del_campo_con_escala_de_radio_finito.md), 3b68188679ed1aad.

Por [208, (3)–(4)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd, $c=1/\ell$ es subgradiente de $v$ en $r=\ell b_\ell-g(\ell)$, $v(r)=b_\ell$ y $r=-M+O(M^{-2})$. La diferenciabilidad requerida es la de [268, §1](268_modulo_estirado_uniforme_de_la_velocidad.md), b426b9325e78f91f, y [271, §1](271_secantes_uniformes_en_precios_y_velocidades_reducidos.md), c7842253db8d9aeb. Cotejé [06, (Inversas)](../../avances/auditoria_kpz/prueba/06_velocidad.md), 854da77aad4e8c0d, y [su segunda lectura](../../avances/auditoria_kpz/lecturas/comun.md), e25ef6f25cfe027f. Se usa la igualdad exacta $C_M(p_M)=M^2v'(r)=1$ para cada parámetro grande y $p_M=r/M\to-1$. No bastaría aproximar esa velocidad con error $O(M^{-3})$ al multiplicar por $K$ arbitrario.

Por [285, (5)](285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md), 4357eff51d482a00, se puede usar $d K^{8/25}\le B\le C K^{7/20}$ y, variando los exponentes con umbrales fijos para cada precisión, $B=K^{1/3+o(1)}$. En particular
$$
 \frac{w_K}{T}=\frac{W_K}{K}=O(K^{-3/10}),\qquad
 \frac{S_K}{T}=\frac{B}{MK}\to0,\qquad
 \frac{1+|c_\ell|}{S_K}=O(B^{-1}),\qquad
 \frac{\log(2+T)}{S_K}
 \le C\frac{1+\log K+2\log M}{M K^{8/25}}\to0 .
$$
Los cuatro límites son válidos aun cuando uno de los dos parámetros crece arbitrariamente rápido frente al otro.

## 2. Perfiles, visitas y convenciones temporales

Cotejé las definiciones de [58, §1](58_campo_de_visitas.md), f7c333c22a9025e0, [59, §§1–2](59_transferencia_osbd.md), ee11e302642973a4, y [209, §1](209_campo_en_tiempos_fisicos.md), a5a137f18955c4ec. La caja cerrada $[a,b]$ tiene $b-a+1$ columnas. Un perfil admitido tiene entrada cero en $a$, valores entre $-\infty$ y cero en el resto, y no admite llegada anterior desde fuera. La semilla coincide con el premio de punto a punto de [290] con el mismo convenio temporal, pues toda trayectoria de $a$ a $b$ se queda en la banda. La visita completa exige al menos una marca en cada columna, incluyendo la primera. La semilla puede avanzar directamente a la segunda sin ese primer cobro. Distingo ambos premios al transferirlos. No se invoca ningún límite de [58], [59] o [209] fuera de su grado.

La cota utilizada es [247, (2)](247_sufijos_y_perfiles_sin_restriccion_polinomica.md), a72640ff5a95afba, con [dictamen favorable](revision_247.md), 8cc94d2161148aa4. Su equilibrio auxiliar tiene un único precio negativo interior fijo. Cotejé las dos cotas del [tomo III, cap. 88](../../avances/objetivo_2/manuscrito_forma.md), 1c082de9ff1a19bb, y [el dictamen de la edición](../../CONSOLIDADO_DENSIDAD_FIJA/control/forma.md), ccadfc8c44ba228a. También figuran como (Bernstein) y (Bernstein-tiempo) en [27 de la auditoría interior](../../avances/auditoria_kpz/prueba/27_bernstein.md), 07c7c1335c95de36, con [segunda lectura favorable](../../avances/auditoria_kpz/lecturas/bernstein.md), e3cccafb47304d59, para el equilibrio ordinario a precios interiores. En esta comparación se conservan las constantes a precio fijo. La deducción de [247] es anterior a [290] y prescinde de su identificación.

En un compacto $\mathcal C\subset\mathcal D$ con duración mínima positiva, el número $m$ de columnas en las tres cartas es comparable con $K$. En (2) los desplazamientos de tamaño $O_{\mathcal C}(W_K)$ y las tolerancias de filas son $o(K)$. En (3) y (4) los errores del número de columnas son acotados. La duración nominal satisface
$$
 v-u=T(t-s)+
 \begin{cases}
 0 & \text{en (2)},\\
 O_{\mathcal C}(\ell+w_K)&\text{en (3)},\\
 O_{\mathcal C}(\tau)&\text{en (4)} .
 \end{cases}
$$
Por §1 es comparable con $T$ en cada caso. Para $d_K=D_K+1$ tomo $I'=[u+d_K,v-d_K]$ e $I=[u-d_K,v+d_K]$. Todo intervalo elegido $J$ cumple $I'\subset J\subset I$, también si sus extremos son marcas y se cambian los dos convenios. En una ventana determinista $t_*=C'_{\mathcal C}T$, $|I'|\asymp T$ supera $C_A\log t_*$ y $m/|I'|=O_{\mathcal C}(1/\ell)$ llega por debajo de la constante de [247]. Lo mismo vale para $I$.

En el éxito de la única comparación simultánea de [247], todos los premios de perfil, incluida la semilla nominal, están entre $K_{[a,b]}(I')$ y ese valor más $C_{\mathcal C,A}(\log(2+T)+D_K+1)$, pues $|I|-|I'|=4d_K$. La visita completa en $J$ está entre $K_{[a,b]}(I')$ y $H^S_{[a,b]}(J)$ por inclusión y realización desde semilla. El extremo inferior común es positivo. Este argumento da finitud y comparación aun para elecciones en función de los relojes. No se selecciona una caja para luego pagar el fallo como si estuviera prefijada.

## 3. Filas exactas, signos y ley conjunta

En [290] se representa la banda nominal de extremos efectivos $a,b$ y tiempos nominales $u,v$ usando las puntas
$$
 Q(a,u)=\big((a-u/\ell)/W_K,\ u/T\big),\qquad Q(b,v).
$$
Al calcular la primera fila se obtiene $\lfloor Ku/T+a-u/\ell\rfloor=a$ exactamente. Igual para la segunda, aun con tiempos e índices negativos. El centro es $C=b_\ell(v-u)+c_\ell(b-a)$ por el signo $Mp_M=-c_\ell$. Escribo $\rho_s=\lfloor Ks\rfloor-Ks$, $\rho_t=\lfloor Kt\rfloor-Kt$.

* En (2) con $a=Ks+W_Kx+e_s$ y $b=Kt+W_Ky+e_t$, los errores $e_s,e_t$ incluyen los pisos y son $o(W_K)$. Los espacios son $x+e_s/W_K,y+e_t/W_K$ y se conservan $s,t$. El centro es exactamente $C$.
* En (3) la banda cerrada es $[i+1,j]$. Se obtiene
$$
 Q(i+1,u)=(-x+1/W_K,\ s+\rho_s/K+W_Kx/K),\qquad
 Q(j,v)=(-y,\ t+\rho_t/K+W_Ky/K).
$$
El número de visitas obligatorias es $j-i$ y el de avances de la semilla es $j-i-1$. El centro de (3) es $C+c_\ell$, por lo que la diferencia entre los campos centrados contiene $-c_\ell/S_K$ además de la diferencia de premios.
* En (4) la banda cerrada es $[i,j]$. Los espacios son $-\tau x/w_K+\rho_s/W_K$ y $-\tau y/w_K+\rho_t/W_K$, y los tiempos $s+\tau x/T,t+\tau y/T$. La resta entre el centro de (4) y $C$ vale
$$
 c_\ell[K(t-s)-(j-i)]=c_\ell(\rho_s-\rho_t).
$$
Se usa la misma $\tau$ en el intervalo y en el centro. No queda un error de orden $\ell$ por redondeo. Antes de tomar el límite se multiplica la comparación en unidades $S_K$ por $S_K/\sigma\to1$.

En el acoplamiento de [290] llamo $L$ al paisaje de la semilla y defino $\mathcal L(x,s;y,t)=L(-x,s;-y,t)$. La [proposición 14.1, (14.1), de Dauvergne y Virág, v4, p. 108](https://arxiv.org/pdf/2104.08210v4#page=108) confirma la simetría de la ley del campo completo. Así el límite conjunto en orden (2), (3), (4) es $(L,\mathcal L,\mathcal L)$ sobre un único paisaje. La reflexión no supone independencia de dos copias. El acoplamiento preserva la ley de los relojes en cada índice, sin exigir que la sucesión completa de experimentos provenga de un ambiente inalterado.

## 4. Normas, supremos e interpolación

Sea $\mathcal C'$ un compacto de $\mathcal D$ que contenga un engrosamiento de $\mathcal C$ y de su reflejado. En §3 la distancia de las puntas transformadas a las correspondientes puntas límite está acotada por $\varepsilon_K\to0$ determinista. En el éxito de §2 el error uniforme de las tres comparaciones, con o sin piso, queda acotado por un múltiplo de la suma de

* el error uniforme de la semilla de [290] en $\mathcal C'$ con la convención respectiva,
* el módulo de $L$ a distancia $\varepsilon_K$ en $\mathcal C'$ y $|S_K/\sigma-1|\sup_{\mathcal C'}|L|$,
* $(\log(2+T)+D_K+1+|c_\ell|)/S_K$.

Para el segundo término $\sup_{\mathcal C'}|L|$ tiene momentos de todo orden fijo por [288, (2)] y el límite de [290], por ejemplo truncando la norma antes de pasar al límite. El módulo converge entonces en cada $L^q$ por continuidad y dominación. Para el campo crudo basta convergencia en probabilidad sobre el evento común de acceso.

Fuera del éxito, cada premio con piso $H^+=\max(H,0)$, aplicado antes del centrado, queda entre cero y el conteo total $N$ de las marcas de la ventana. La entrada es no positiva y los cobros usan marcas distintas. La norma $2q$ de $N$ es $O_{\mathcal C,q}(T^2)$ por su ley de Poisson de media $O_{\mathcal C}(T^2)$. Los centros son de orden $T$ a lo sumo, pues $MK\le T$ y $\tau=o(T)$. Para el error con piso en el fallo, Hölder da en norma $q$ la cota
$$
 C_{\mathcal C,A,q}\big(1+T^2/S_K\big)T^{-A/(2q)}=o(1)\qquad (A>4q),
$$
incluyendo la contribución del paisaje. No se necesita independencia entre $N$, el fallo y el paisaje. Es importante truncar también alturas negativas finitas de perfiles arbitrarios si se usan momentos.

El supremo de los errores sobre perfiles se domina usando semilla y plano por monotonía. Con centro nominal, a índices efectivos fijos, se pueden tomar los intervalos extremos permitidos en cada sentido, incluyendo o excluyendo sus marcas. En una ventana determinista hay listas de marcas finitas casi seguramente. Tras fijar índices, pisos e inclusiones, las condiciones en los parámetros son desigualdades afines estrictas o débiles y se compara con una función continua del compacto, incluido el paisaje. Se agotan las estrictas con márgenes positivos que tienden a cero y se comprueba la existencia por minimización en el compacto como en [288, §4]. También basta la envolvente medible anterior para la norma exterior de cualquier subfamilia.

Una malla determinista de paso tendiente a cero sólo usa en $\mathcal C$ vértices de una ampliación interior para índices suficientemente grandes. Se pueden completar por cero los vértices geométricamente inadmisibles, incluidos los de fuera de $\mathcal D$, como en [58, §5]. Sobre el acceso común, la convexidad de la interpolación en cada celda da el error en los vértices más el módulo del paisaje. La convergencia conjunta en ley para selecciones medibles se sigue por agotamiento. Completar fallos de acceso con valores reales medibles arbitrarios conserva esa conclusión en ley. Una garantía de momentos para tales completaciones exigiría control adicional y no se afirma en [291].

## 5. Cuantificadores que conviene conservar

Interpreto «las tolerancias son deterministas» fijando antes de tomar supremos una sucesión $E_K=o(W_K)$ para el módulo de los errores de ambas filas en (2), además de $D_K$, el apoyo y las escalas deterministas de (4). Es la lectura de [247, §5]. Es opcional nombrar $E_K$ en [291]. El acoplamiento sirve para cada elección de esas sucesiones, y dentro de los límites prefijados se permiten elecciones distintas en cada punto según el ambiente.

Ensayé dos extensiones que fallan. Al tomar un supremo en cada índice sobre todas las sucesiones $o(W_K)$ sin cota común, cada índice puede ser una excepción aislada. En $(0,0;0,1)$ se podría imponer $i=j=0$ en ese índice. La semilla centrada de (2) sería $(N_0(0,T]-Tb_\ell)/S_K$, con media $\sim-K/B$ y desviación típica $\sqrt K/B$, y tendería a $-\infty$ en probabilidad al repetir esta elección en el supremo. Por otra parte, aun con una única tolerancia válida, reemplazar el avance efectivo por el nominal en el centro de (2) permitiría un error divergente. Basta desplazar la columna final en $\lfloor B^{3/2}\rfloor=o(W_K)$, con efecto de magnitud asintótica $B^{1/2}$ en el campo. Las convenciones de [291] evitan ambos problemas.

## 6. Altura, régimen y ejemplos

Para $K=k$ entero, la pareja $(0,0;0,1)$ con destino desplazado en $-1$ cubre las columnas $0,\ldots,k-1$. Basta $E_K=1$. La diferencia entre el centro efectivo $C$ y $k g(t/k)$ es $-c_\ell$, despreciable a escala $S_k$. También $|tG((k-1)/t)-tG(k/t)|=O(M)$, encerrando la secante por las dos pendientes de apoyo de [208], pues $(k-1)/t\sim k/t$. Por [Dauvergne, Ortmann y Virág, v7, definición 10.1, pp. 53–54](https://arxiv.org/pdf/1812.00309v7#page=53), la sección de duración uno es una hoja de Airy de escala uno. Su valor en $(0,0)$ tiene la ley de la primera línea en cero por la [definición 8.1(ii), p. 40](https://arxiv.org/pdf/1812.00309v7#page=40), y por el [teorema 2.3, p. 15](https://arxiv.org/pdf/1812.00309v7#page=15) es Tracy–Widom GUE. Así se obtiene (6) con el signo y la amplitud indicados. Los perfiles extremos convergen al mismo valor, y con piso vale la convergencia de momentos por §4.

Bajo (7) entra exactamente [285, (8)]. Si $B_*=K^{1/3}$ y $\lambda=B_*^2/B^2\to1$, en (2) y (3) se recuperan los datos con el nuevo ancho evaluando los originales en $(\lambda x,s;\lambda y,t)$ y conservando los centros efectivos. En (4) cualquier $\tau_*/(2\ell B_*^2)\to1$ ya cumple $\tau_*/w_K\to1$, y análogamente para $\sigma_*$ y el divisor. Se mantienen las tolerancias de órdenes pequeños por equivalencia de escalas. Los cambios espaciales se pagan por continuidad en el compacto ampliado y los de divisor por $B/B_*\to1$. El divisor puntual es entonces $\sqrt\ell\,k^{1/3}=\sqrt t\,k^{-1/6}$.

Se tiene $\log R(M)=\zeta\log M/\log\log M$, por lo que $R(M)$ supera toda potencia fija de $\log\ell=2\log M$ y a la vez es $M^{o(1)}$. Para $k=\lfloor t/f(t)\rfloor$ en las dos familias,
$$
 M^2=f(t)+O(f(t)^2/t),\qquad
 \log k=\log t-\log f(t)+O(f(t)/t).
$$
Con $f=\log t$ resulta $\log k\sim M^2$. Con $f=\log\log t$ resulta incluso $\log k\sim\exp(M^2)$. Ambas quedan fuera de (7) y conservan las conclusiones con el reloj de (1). Esta prueba no determina si en ellas también vale el divisor usual.
