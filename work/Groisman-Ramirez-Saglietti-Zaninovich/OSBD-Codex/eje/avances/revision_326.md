# Revisión independiente de [326] · Las tres cartas y el empalme

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [326](326_osbd_hasta_el_eje_sin_restriccion_de_crecimiento.md), SHA-256 4381f4a96a32cd894852e4ce4dbdd4470e9c00ffaecf561f0a5f6506464ed3a0. Se sostienen (1)–(7) con los insumos auditados de esta línea. La extensión (8) y el campo de §4 son válidos bajo las hipótesis interiores allí explicitadas. No encontré una brecha. Desde la versión 1822e3aee3848fd3 se precisaron las convenciones en los extremos del campo de §4 y el llenado de nodos sin geometría admisible. Verifiqué ambas precisiones en la versión de este dictamen.

## 1. Fuentes, ley y unidades

Usé los siguientes textos. Los códigos son los primeros 16 caracteres del SHA-256.

| Fuente | Versión | Alcance comprobado |
|---|---|---|
| [56, (1)–(2)](56_forma_de_visitas.md) | 86a13225ca7f4fb1 | Forma por columna de visitas |
| [58, §§1 y 5](58_campo_de_visitas.md) | f7c333c22a9025e0 | Filas $(i,j]$, épocas cerradas, interpolación |
| [59, §§1–2](59_transferencia_osbd.md) | ee11e302642973a4 | Actualización en la columna de llegada, bandas y perfiles |
| [208, (1)–(4)](208_forma_dual_y_curvatura_media.md) | e6d08132f68154dd | Forma por unidad de tiempo, precio y centro |
| [209, §1](209_campo_en_tiempos_fisicos.md) | a5a137f18955c4ec | Índices físicos, signo y ancho |
| [247, (1)–(2)](247_sufijos_y_perfiles_sin_restriccion_polinomica.md) | a72640ff5a95afba | Comparación simultánea sin restricción polinómica |
| [288, (2)](288_compacidad_del_campo_con_escala_de_radio_finito.md) | 3b68188679ed1aad | Momentos y errores de interpolación |
| [290, §§1 y 4](290_identificacion_del_paisaje_con_reloj_a_radio_finito.md) | 4fbb368284592d60 | Paisaje en unidades adaptadas y recuperación de los relojes |
| [291, §§1–3](291_tres_cartas_y_tracy_widom_en_un_regimen_superpolinomico.md) | 7986eed44eba5379 | Convergencia conjunta (5)–(6) anterior al recorte (7) |
| [292, §§1–2](292_equivalencia_entre_normalizacion_y_curvatura_en_todos_los_radios.md) | 42a3b49bbff0fb89 | Sustitución de escalas y empalme |
| [325, (1), (3)–(4), (9)](325_varianza_y_curvatura_con_errores_sumables_hasta_radio_cero.md) | 9c3bed007210d13f | Tasa del reloj, regularidad y escalas físicas |

Para [58], [59] y [209] se usan aquí las definiciones. Sus propios rangos polinómicos no se extrapolan. Tomé la prueba de [325] con su [dictamen](revision_325.md), 0b147763dccae370, y verifiqué en particular las conversiones de (3) a (4) y de (1), (3) a (9). La [auditoría de la cadena de curvatura](revision_cadena_curvatura.md), cfcfb077c05b3d4b, verifica por separado el paso cualitativo desde [305, (1)] incluso sin la tasa reforzada. La identificación usada en la comparación de contactos es la de [290] al reloj adaptado. Su testigo de normalización previa está dentro del grado uno. Se evita así usar como entrada el resultado que [326] deduce.

Los relojes son Poisson de tasa uno bajo su ley ordinaria. Se fija un experimento por par determinista $(K,\ell)$. Para $T=\ell K$, $M=\sqrt\ell$ y $c=1/\ell$, la inversión y la dualidad dan exactamente
$$
 v'(r(c))=c,\quad C_M(p_M)=1,\quad p_M=r(c)/M,\quad
 b_\ell=v(r(c)),\quad c_\ell=-r(c),\quad g(\ell)=\ell b_\ell+c_\ell .
$$
Las expansiones dan $p_M=-1+O(M^{-3})$ y $|c_\ell|\asymp M$. Mantener la velocidad exacta evita multiplicar un error del precio por un horizonte arbitrario.

## 2. Cambio de unidades y sincronización

Para $B=B_{p_M}(K)$ y $h=1/B$ el reloj exacto da
$$
 \frac{B^3}{K}=\frac1{4h}\int_{-h}^h V_M''(p_M+u)\,du
              =|p_M|^{-3}+O(h^2+e^{-dH_M}),\qquad
 H_M=\log M/\log\log M.
$$
Se usa $B\to\infty$ uniformemente por [285, (5)](285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md), 4357eff51d482a00. El término lineal de $2/|p_M+u|^3$ se anula al integrar en el intervalo simétrico. La cota del resto de [325, (3)] es uniforme en la ampliación de $-1$. Resulta primero $B\asymp K^{1/3}$ y después, al tomar raíz cúbica y absorber $O(M^{-3})$, exactamente (6). Es una tasa para el cociente determinista de escalas. La aproximación al paisaje sigue siendo cualitativa.

En [290] el horizonte reducido es $K$ y el físico $T=M^2K$. La representación en $C_{\rm loc}$ y la ley condicional regular de todas las configuraciones de relojes dada la interpolación permiten recuperar los experimentos de toda la sucesión con un único campo límite. Cada configuración conserva su ley. Por [288, (2)] y [290] se puede pasar a los crudos en la misma construcción. En [291] se trabaja con esa configuración para las tres cartas. La reflexión espacial de su paisaje $L$ define $\mathcal L$ y conserva la ley completa, como se verifica en [el dictamen de 291, §3](revision_291.md), 992a58bdb479988f. El límite conjunto en el orden de [326] es $(\mathcal L,\mathcal L,L)$. La coincidencia de las tres leyes marginales por sí sola no justificaría (5).

En las unidades de [291] los correspondientes números son $s_*=\lambda_K s_K$, $W_*=\lambda_K^2 W$, $w_*=\lambda_K^2 w_K$. Para (2) se tienen $\widehat w/w_*\to1$ y $\widehat s/s_*\to1$, por lo que se conservan literalmente su tiempo, su centro y su divisor. En (3)–(4) se usa
$$
 z_*=(x/\lambda_K^2,s;y/\lambda_K^2,t).
$$
Se cumple $w_* x/\lambda_K^2=w_Kx$ y $W_* x/\lambda_K^2=Wx$, igual en la segunda punta. Antes de tomar los pisos ya hay igualdad. El centro de cada observación es el de [291] en el punto cambiado y el campo de [326] es $\lambda_K$ veces el adaptado. Los índices desplazados se representan con el mismo error entero y $D_K=o(s_*), E_K=o(W_*)$. Las tres comparaciones valen en un único compacto ampliado. Se paga el error uniforme de [291], el módulo de los paisajes a distancia $O_{\mathcal C}(|1-\lambda_K^{-2}|)$ y $|1-\lambda_K|$ por sus supremos. Los dos últimos términos se anulan en cada norma fija por continuidad y los momentos de esos supremos.

## 3. Centros y acceso para todas las elecciones

Para una banda cerrada $[a,b]$ tomo los tiempos **nominales** $u,v$ y las filas **efectivas** de [326, §1]. El centro de comparación es $C=b_\ell(v-u)+c_\ell(b-a)$. La primera punta de la carta física es $((a-u/\ell)/W,u/T)$. Si $\rho_s=\lfloor Ks\rfloor-Ks$, se obtienen los siguientes datos exactos antes de las perturbaciones de tiempo. La otra punta se calcula en la misma forma.

| Campo | Banda | Primera punta en coordenadas físicas | Centro de la fórmula menos $C$ |
|---|---|---|---|
| (2) | $[i,j]$ | $(-x\widehat w/w_K+\rho_s/W,s+\widehat w x/T)$ | $c_\ell(K(t-s)-(j-i))$ |
| (3) | $[i+1,j]$ | $(-x+1/W,s+\rho_s/K+w_K x/T)$ | $c_\ell$ |
| (4) | $[i,j]$ efectiva | $(x+(i-Ks-Wx)/W,s)$ | $0$ |

En (3) la segunda punta tiene espacio $-y$ sin la corrección $1/W$. La semilla en esa banda hace $j-i-1$ avances, frente a $j-i$ visitas obligatorias. En (2) la cancelación se verifica con el mismo $\widehat w$ en la duración y en el centro. Estos dos costos de centro son $O(M)$ y se anulan en las unidades del campo incluso para $\ell$ mucho mayor que $K$. Las diferencias de tiempos macroscópicos son $O_{\mathcal C}(K^{-1/3})$. Las posiciones tienen la reflexión correcta. En (4) sería erróneo conservar el avance nominal después de mover índices. Un desplazamiento de $\lfloor K^{1/2}\rfloor=o(W)$ alteraría el valor normalizado en orden $K^{1/6}$. La nota exige expresamente el avance efectivo.

En un compacto interior ampliado, $t-s$ está acotado y separado de cero. Los anchos en filas son comparables con $K$ y las duraciones con $T$ aun al retraer o extender los dos bordes en $D_K+1$. Se cumple $K=o(T)$ y $D_K=o(T)$. Así se puede usar [247, (1)–(2)] con $t_*=C_{\mathcal C}T$ para **todas** las bandas en un solo evento. La sucesión de recortes permite la comparación incluso si una marca cae exactamente en un extremo elegido. Las visitas completas en el interior dan el minorante común, y el perfil plano en el exterior da el mayorante. El costo dividido por el divisor es
$$
 O_{\mathcal C,A}\left(\frac{1+D_K+\log(2+T)}{M K^{1/3}}\right)=o(1),
$$
pues $\log T=2\log M+\log K$. No se paga otra unión en $z$, las perturbaciones ni los perfiles.

En el fallo de probabilidad $O_{\mathcal C,A}(T^{-A})$, los premios con piso están entre cero y el conteo total de marcas en una ventana de $O_{\mathcal C}(T)$ filas y duración $O_{\mathcal C}(T)$. Su norma $2q$ es $O_{\mathcal C,q}(T^2)$ y los centros son $O_{\mathcal C}(T)$. Hölder con $A>4q$ basta. Para los crudos el fallo se retira en probabilidad. La monotonía en los perfiles y en los extremos de los intervalos permite controlar el supremo por semilla y plano en las ventanas extremas. Basta la envolvente medible o el costo exterior de [291, §2].

Verifiqué la nueva precisión de §1 para la interpolación. En cada compacto, desde cierto índice, todos los vértices de las celdas que lo cortan están en un compacto ampliado admisible. Fuera del dominio o sin geometría se puede completar por cero. En el evento de acceso simultáneo, la interpolación de cualquier selección medible tiene error a lo sumo el máximo de errores en los vértices más el módulo del paisaje al diámetro de las celdas. Por agotamiento se obtiene la convergencia conjunta en ley en el producto de tres espacios $C_{\rm loc}$. Las completaciones reales arbitrarias en los fallos conservan esa convergencia en ley. La garantía de momentos corresponde al piso previo al centrado.

## 4. Una altura y las familias de prueba

Con $K=k$ entero, en (4) basta tomar $E_K=1$ y mover la última columna a $k-1$. El centro es $b_\ell T+c_\ell(k-1)=kg(\ell)-c_\ell$. En [208, (3)–(4)] los apoyos de $G$ en los extremos $(k-1)/T,k/T$ son de orden $M$ porque el cociente de las direcciones tiende a uno. La concavidad y la separación $1/T$ dan (7). Con ambos centros el cambio dividido por $M k^{1/3}=\sqrt T\,k^{-1/6}$ es $O(k^{-1/3})$. La ley en el origen es TW GUE en la normalización de [291, §3], con las referencias cotejadas en su dictamen, §6. Ambos perfiles extremos convergen al mismo valor acoplado, y entre ellos cabe toda selección medible.

Si $Z$ es el error exterior de (5), $\mathbb E^*(Z\wedge1)\le\varepsilon+\Pr^*(Z>\varepsilon)$. Si el supremo en §3 no tendiera a cero, se elegiría una sucesión determinista testigo con $\min(K,\ell)\to\infty$ y con el ínfimo de costos separado de cero. El acoplamiento de (5) contradice esa elección. Vale igual si las razones de los márgenes y las escalas satisfacen los límites uniformemente. No se intercambia el orden de ínfimo y supremo.

En las dos familias, poniendo $f(T)=\log T$ o $\log\log T$ se tiene $k=(T/f(T))(1+O(f(T)/T))$, $\ell=f(T)(1+O(f(T)/T))$ y $\log k\sim\log T$. Por tanto $\log k\sim M^2$ en la primera y $\log\log k\sim M^2$ en la segunda. En ambas $\log k\gg R(M)=M^{o(1)}$ y (6) tiende a uno. Para todo $q$ fijo, $k^{2/3}\ell^{-q-1/2}\to\infty$. Esto prueba la insuficiencia de una mera cota algebraica de orden fijo para el centro, sin afirmar una cota inferior para el error real de ningún desarrollo.

## 5. Empalme interior

En la línea superior cotejé en sólo lectura [01, líneas 5–7](../../avances/auditoria_kpz/prueba/01_modelo.md), 93ea5f5cd5d0db5a, [74, líneas 5–26](../../avances/auditoria_kpz/prueba/74_osbd.md), a6be33d5442d2f38, [76, líneas 1–21](../../avances/auditoria_kpz/prueba/76_conclusion.md), 831245e42aff7668, y [la lectura de II.31–32, §§1 y 5](../../avances/auditoria_kpz/lecturas/osbd.md), 78ce06ab8ee387bf. El [dictamen de esa auditoría](../../avances/auditoria_kpz/DICTAMEN.md), 3e0ffa52a38aeb6c, y [su estado, §§1 y 5](../../ESTADO_ACTUAL.md), en los cortes 7744f80d0818eba9 y 36a8d141e6a7a7c2, distinguen el ensamblado verificado del cierre integral de antecedentes. Se mantiene la condición de §4.

La nueva precisión sobre épocas es correcta. En 01 y en el campo de 74 se cuentan marcas en $(a,b]$. En $H^P$ de §1 se usan $[a,b)$. La equivalencia casi segura en puntas deterministas sirve en (8). Para el campo se toma directamente la convención de 01, permitida en (5). Una igualdad cruda simultánea por ausencia de marcas en puntas deterministas sería injustificada.

Si $c=(k-1)/T\to0$ se toma $K=k-1$, $M=c^{-1/2}$ y $T=M^2K$. De [325, (1), (3), (9)] se obtiene $v''\sim2M^{-3}$ y $\chi\sim M^2$, luego
$$
 \frac{\tau T^{2/3}}{2K^{2/3}}=\frac{\tau M^{4/3}}2\to1,\qquad
 \frac{\sigma T^{1/3}}{M K^{1/3}}=\sigma M^{-1/3}\to1.
$$
Al multiplicar las posiciones de (4) por el primer cociente se obtienen exactamente los índices de 74. El centro coincide y el valor se divide por el segundo cociente. La reflexión de (5) da un campo de la ley requerida. En el origen el centro es $Tv(r)-r(k-1)=TG(c)$.

La condición sobre el límite superior garantiza $T\to\infty$ y la extracción de una dirección límite en $[0,1)$ dentro de toda subsucesión. Para un límite positivo se usa la hipótesis de 74 y 76 a la dirección efectiva de cada índice, en un compacto interior fijo. En ambas ramas se dispone de aproximantes continuos ajustados y distancia uniforme en probabilidad en compactos a los crudos con piso. En una malla común de paso decreciente, la distancia de la interpolación al aproximante se acota por la de los crudos en un compacto mayor más el módulo del aproximante al diámetro de celda. Así toda subsucesión admite otra con las dos convergencias pedidas para esa misma regla. Esto da (8) y la afirmación del campo de semilla. No se requiere uniformar al eje las constantes interiores ni se traslada al interior el resultado de perfiles.
