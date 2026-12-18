# Revisión independiente de [292] · Normalización, curvatura y empalme

**15 de diciembre de 2026 UTC. Dictamen favorable tomando [291] como entrada.** Revisé [292](292_equivalencia_entre_normalizacion_y_curvatura_en_todos_los_radios.md), SHA-256 9932079cf1c8503dc08986679d423fc37af7a3596b4ff12301b1cada96819803. Se sostienen las seis equivalencias. La hipótesis [285, (9)] basta para el criterio de §2 y (5). La extensión hasta $\limsup (k-1)/T<1$ es válida bajo las hipótesis indicadas, con la lectura de convergencia del campo precisada en §5 de este dictamen. No encontré una brecha. La equivalencia deja pendiente probar alguna de las seis condiciones a todas las escalas.

## 1. Entradas y variable libre

Los demás identificadores son prefijos SHA-256. Tomé [291, (1)–(6) y §3](291_tres_cartas_y_tracy_widom_en_un_regimen_superpolinomico.md), 2d0c9f11fa74677c, en sus unidades de radio finito. Su [revisión separada, §§5–6](revision_291.md) es favorable tomando [290] como entrada. Las tolerancias de perturbación son sucesiones deterministas prefijadas. Dentro de ellas se admiten las selecciones según el ambiente. La semilla es la de [59, §1](59_transferencia_osbd.md), ee11e302642973a4, con $k$ columnas, $k-1$ avances y una única entrada inicial finita. Para la condición 1 se toma $K=k$ en [291, (6)]. Es esencial que $\ell=t/k$ sea real y arbitrario, de modo que toda pareja $M>0$, $k$ entero positivo se representa con $t=kM^2$.

Por [208, (1)–(5)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd, [268, §1](268_modulo_estirado_uniforme_de_la_velocidad.md), b426b9325e78f91f, y [271, §1](271_secantes_uniformes_en_precios_y_velocidades_reducidos.md), c7842253db8d9aeb,
$$
 p_M\to-1,\qquad C_M(p_M)=1,\qquad
 C_M(p)=p^{-2}+O(M^{-3})
$$
en compactos negativos para el último desarrollo. La inversión $r=(v')^{-1}=-G'$ en $(0,1)$ es la de [06, (Inversas)](../../avances/auditoria_kpz/prueba/06_velocidad.md), 854da77aad4e8c0d, con [segunda lectura de la prueba común](../../avances/auditoria_kpz/lecturas/comun.md), e25ef6f25cfe027f. Por [208] las dos líneas usan las mismas formas. Esta entrada de primer orden no requiere regularidad clásica de la curvatura ni el límite al paisaje en densidad fija.

## 2. De la semilla al reloj y vuelta

Sea $W$ una variable con la ley límite de [291, (6)]. Con piso cero antes de centrar, las dos variables en la condición 1 y [291, (6)] son reales y difieren exactamente por el factor $\lambda=B_{p_M}(k)/k^{1/3}$. Quitar o agregar el piso sólo cambia el valor en falta de acceso. Su probabilidad tiende a cero, también directamente por la cola inferior de una Poisson de media $k\ell$ al umbral $k-1$.

Basta que $W$ no sea nula casi seguramente. Esto también se comprueba desde la identificación de la sección en [291] y [289, (3)](289_leyes_limites_y_equilibrio_en_las_unidades_del_reloj.md), 9b4c417df89128ae. Si $Q(0;0)=0$ casi seguramente, $Q\beta(0)$ sería no negativa y de media cero. Pero $\beta(1)+Q(1;0)$ es positiva con probabilidad positiva por independencia, finitud del núcleo y la cola gaussiana.

Para cualquier subsucesión se puede extraer un límite de $\lambda$ en $[0,\infty]$. El límite cero colapsa la ley por ajuste. Para el límite infinito, si $X$ denota la variable normalizada de [291] y $\Pr(|W|>\delta)>0$, a cada $L$ fijo se tiene
$$
 \liminf\Pr(|\lambda X|>L)\ge\Pr(|W|>\delta)>0 .
$$
Esto impide el ajuste de la variable usual. Un límite positivo finito distinto de uno forzaría por igualdad de leyes una dilatación invariante de razón menor que uno, tomando la inversa si hace falta. Su iteración colapsaría $W$. Por lo tanto 1 implica 3 sobre enteros. Para $n=\lfloor K\rfloor$ se encierra $B_{p_M}(K)/K^{1/3}$ entre las razones en $n,n+1$ multiplicadas por $(n/K)^{1/3}$ y $((n+1)/K)^{1/3}$. Ambas tienden a uno con el mismo $M$ en cada pareja.

De 3 a 2, el cociente de anchos nuevos a viejos es $K^{2/3}/B^2\to1$ y el de divisores $K^{1/3}/B\to1$. En [291, (2)–(3)] se multiplican las coordenadas espaciales por el primer cociente, de modo que las filas, los tiempos y los centros de los puntos resultantes son los deseados exactamente. Las escalas libres de [291, (4)] ya cumplen las hipótesis con el reloj anterior. Los márgenes $o(W_K)$ y $o(S_K)$ coinciden en ambas elecciones de unidades. Se usa el mismo acoplamiento en un compacto algo mayor y continuidad del paisaje, también en cada norma fija por los momentos del supremo de [291, §2]. Se conservan la reflexión en la primera carta, la simultaneidad y los perfiles. El paso 2 a 1 es la especialización a la semilla.

## 3. Del reloj a todas las curvaturas

Con [284, (1)–(2)](284_curvatura_relativa_por_perfil_en_una_escala_mayor.md), c4a94a736373f5e1, y [285, §§1–2](285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md), 4357eff51d482a00, para $B=B_{p_M}(K)$ grande,
$$
 \frac{B^3}{K}=\frac{w_{1/B}(p_M)}{4/B}
             =\frac{D_{1/B}(p_M)}2(1+o(1)).
$$
El error es relativo, aun sin equivalente absoluto previo. La meseta inicial está uniformemente acotada en tiempo y $B\to\infty$ por [285, (5)]. Recíprocamente cada radio pequeño determina $K=4h^{-2}/w_h(p_M)$, divergente por la acotación superior y la positividad de $w_h$. Se tiene $B=1/h$ exactamente. Esto prueba la equivalencia de 3 y 4 sin transferir artificialmente una restricción de región. [285, (2)] cubre $\log(1/h)\le R(M)$ y [291, (7)] da el rango suficiente $\log K\le R(M)$. La correspondencia de los parámetros es por el reloj, sin identificar esos dos umbrales logarítmicos.

Para $p$ móvil en un compacto negativo, $\bar M/M=C_M(p)^{-1/2}=|p|+o(1)$ está acotado y separado de cero. Luego $\bar M\to\infty$, $\bar h\to0$ y $r(\bar M^{-2})=Mp$ por unicidad. Si $\Delta_s^2v(r)=v(r+s)+v(r-s)-2v(r)$, las diferencias son
$$
 D_h^M(p)=M\,\Delta_{Mh}^2v(Mp)/h^2,\qquad
 D_{\bar h}^{\bar M}(\bar p)=\bar M\,\Delta_{Mh}^2v(Mp)/\bar h^2 .
$$
Su cociente en el orden segunda sobre primera es $(\bar M/M)^3$. Se obtiene 4 a 5 para la diferencia simétrica y después para la secante derecha por [284, (2)] con desplazamiento uno. La prueba cubre toda sucesión de precios en el compacto, lo que da uniformidad local. Para regresar basta $p_M\to-1$.

## 4. Derivadas, parte singular y criterio sumable

La condición 5 en $p=-1$ implica la existencia, para cada $\varepsilon>0$, de un rectángulo $M\ge M_\varepsilon$, $0<h\le h_\varepsilon$ donde la secante difiere de 2 en a lo sumo $\varepsilon$. Su negación produciría una sucesión con $M\to\infty,h\to0$, incluso con $h$ decreciente por extracción. Al poner $r=-M$ y $s=Mh$, el factor es $M^2/h=|r|^3/s$. Se cubren todos los precios reales de la cola. A $\varepsilon=1$, para dos puntos de la cola separados por a lo sumo $M_1h_1$, el cociente de incrementos de $v'$ está entre cero y $3/M_1^3$. Esto da Lipschitz local y continuidad absoluta local. Para cada $\varepsilon$ se puede ahora enviar $s$ a cero a todo punto de diferenciabilidad en la cola correspondiente. Resulta (3) y además el equivalente a lo largo de cualquier sucesión de puntos donde exista la derivada clásica.

A la inversa, si $p\in[-b,-a]$, $a>0$, $h<a/2$, el error esencial de (3) más allá de $aM/3$ controla casi por doquier en $|u|\le h$ la diferencia entre $M^3v''(M(p+u))$ y $2/|p+u|^3$ con un factor $C_a$. Por continuidad absoluta local de $v'$ se recuperan exactamente la secante y la diferencia simétrica usando respectivamente los núcleos $\mathbf1_{[0,h]}(u)/h$ y $(h-|u|)_+/h^2$, ambos de masa uno. Reemplazar $p+u$ por $p$ cuesta $O_a(h)$. Esto prueba 6 a 5. Sin continuidad absoluta podría quedar una masa singular al integrar. Bajo $C^2$ el supremo esencial de la cola coincide con el ordinario por continuidad.

El criterio [285, (9)] se usa con todos sus cuantificadores. Para $l=\log(1/h)\ge R(M)$ y $2<q<A/(\beta+8)$, $\rho=l^{-q}$, $n=\lfloor\rho^2/h^2\rfloor$, $L=\lceil\rho^{-1/4}\rceil$, se tiene
$$
 \log(nL)=2l-(7q/4)\log l+o(1)\ge R(M),\qquad
 n^{-1/2}\le(nL)^{-1/4}.
$$
Así la amplitud común de (9) cubre la caja de [284, §5] y el costo sumado en $\log D_h$ es $O(R(M)^{1-q/2})$. A $M$ fijo suficientemente grande la cola de esa serie tiende a cero uniformemente en el compacto. El límite continuo de las diferencias simétricas representa la segunda derivada en distribuciones, de donde $V_M\in C^2$ en el interior. Como $-1$ es interior al compacto, tomando $M=|r|$ se cubre un entorno de cada $r$ suficientemente negativo. Esto justifica el semieje clásico.

La existencia de $\chi$ usa [revisión de 285, §6](revision_285.md), cdb98b50d53b849c, y [segunda revisión](revision_285_variante.md), 1f94c9d9566647a4. A $M,p$ fijos los tamaños $N\le N'\le2N$ se comparan en la fila común $N$, con costo $O((\log N)^{-A})$ en la diferencia de amplitudes no negativas. Basta $A>1$ para sumarlo en los dobles y el paso final intermedio. [282, (2)](282_transitos_en_unidades_del_eje_y_escala_local.md), 3d1fa026e6cc9e0e, a orden cuatro justifica la convergencia de segundos momentos. La varianza por sitio es $M^2\gamma_\infty^2$ por el divisor del perfil. En $p_M$ el parámetro de [279, (1)–(3)](279_viaje_uniforme_y_perfil_browniano_sin_grado.md), 4f5f067faf61517a, vale exactamente $M$. Por tanto $\chi(r(c))/M^2\to1$. Con $v''(r(c))\sim2M^{-3}$ y $G''(c)=-1/v''(r(c))$ resultan $\sigma^3\sim M$ y $\tau\sim2M^{-4/3}$. La existencia de $\chi$ aquí procede de (9), no se necesita para el ciclo de equivalencias.

## 5. Empalme condicional con el interior

Cotejé [74, líneas 5–26](../../avances/auditoria_kpz/prueba/74_osbd.md), 408431ab65a73087, y [76, líneas 1–23](../../avances/auditoria_kpz/prueba/76_conclusion.md), 831245e42aff7668, con la [lectura de la aplicación](../../avances/auditoria_kpz/lecturas/osbd.md), 78ce06ab8ee387bf. Para evitar ambigüedad conviene leer «teorema de semilla para el campo» como (Paisaje) de 76 con la aproximación uniforme en probabilidad de su línea 9 al campo de 74. La mera convergencia finito-dimensional sería insuficiente. Es el alcance de las fuentes citadas y se está suponiendo en esta parte.

El supuesto sobre la razón de avances implica $T\to\infty$ y que toda subsucesión admite otra con $c\to c_*\in[0,1)$. Si $c_*>0$, las pendientes quedan en un compacto interior por (Inversas). Si $c_*=0$, el objetivo B implica 1 y por tanto 6. La regularidad y existencia de $\chi$ asumidas en el interior permiten aplicar (3) clásicamente y [279, (3)] para obtener (5), sin necesitar (9). Con $K=k-1$, $M=c^{-1/2}$, $T=M^2K$, se tiene
$$
 \frac{\tau(c)T^{2/3}}{2K^{2/3}}=\frac{\tau(c) M^{4/3}}{2}\to1,\qquad
 \frac{\sigma(c)T^{1/3}}{M K^{1/3}}=\sigma(c) M^{-1/3}\to1 .
$$
La primera razón multiplica las coordenadas espaciales en [291, (2)]. Los pisos y el avance efectivo coinciden exactamente con los de 74. El paisaje de la carta física tiene la ley requerida. En el origen y duración uno, el índice terminal es $k-1$ y el centro es $Tv(r(c))-r(c)(k-1)=TG(c)$. En este paso no aparece el desplazamiento de una columna de la condición 1.

Se puede fijar para toda la sucesión una misma regla de interpolación del campo con piso en mallas deterministas de paso tendiente a cero y completar fuera del dominio con ceros. En cada compacto, dentro de la subsucesión extraída, la distancia de esa interpolación al aproximante continuo se acota por el error crudo en un compacto mayor más el módulo de continuidad del aproximante al diámetro de celda. Ambos tienden a cero en probabilidad por las hipótesis y el ajuste. Así cabe usar la misma regla en las dos ramas y aplicar el criterio de subsucesiones. La conclusión es para semilla. No se traslada al interior la uniformidad en perfiles de [291].
