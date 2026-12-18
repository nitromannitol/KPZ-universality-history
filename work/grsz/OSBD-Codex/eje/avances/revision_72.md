# Revisión adversarial de [72]. Potencias de la comparación en ley

**13 de diciembre de 2026. Dictamen favorable.** Revisé [72, §§1–5](72_potencia_casi_media.md) tomando como entrada [71, (4)–(5)](71_acoplamiento_diadico.md), cuya demostración se revisa por separado. No encontré una implicación inválida en el cambio de parámetros. Se obtiene cualquier exponente **fijo** $0<\gamma<1/2$ en las fórmulas indicadas en [72, §1]. Los límites en la referencia y la calibración se usan con el orden de cuantificadores necesario. Detallo dos precisiones de aplicación en §7. La revisión comprueba el transporte de las demostraciones previas, sin revalidar aquí los teoremas de literatura de los que parten.

## 1. Dos escalas y cuantificadores

Fijados el grado físico $\nu\ge1$ y el entero $J\ge2$, uso $r=\ell^{1/J}$, $N=J\nu$ como en [72, §2]. La altura máxima es $r^N$. Las pendientes siguen siendo del orden de $\ell$. Por ejemplo, en una fracción $\tau$ de franja las razones de anchura y altura son $\tau^{2/3}$ y $\tau^{1/3}$, y el factor en los cambios de pendiente es $w_d/s_d=2\sqrt\lambda\,d^{1/3}$. La anchura relativa es $w_d/(d\lambda)=2d^{-1/3}$. Estas identidades separan las comparaciones con errores físicos de las de ventanas en coordenadas normalizadas.

Con $\xi=1/(2000N)$ y $p=10^6J$, en todas las alturas del argumento se tiene
$$
 r^{-J/2+1/4}\le e_m\le r^{-J/2+1/4+1/2000}\le r^{-J/3},
 \quad e_mR_e^2\le r^{-J/3+2/10000}=o(1),\quad
 e_mR_c^p\ge r^{J/2+1/4}.
$$
Al comparar la cota superior de $e_m$ con $r^{-J/3}$ el margen de exponente es $J/6-1/4-1/2000\ge497/6000$. La cota con $R_e^2$ será necesaria incluso si sólo se enuncia explícitamente la de $R_e$. En los intervalos de pendientes, $r_0\log(m/m_0)\le N r^{-1/1000}\log r=o(1)$. Al pasar de $m$ a $i\le(1-c)m$ se gana margen $\ge c\ell r_0$ siempre que $i\ge m_0$. El cociente $e_i/e_m=(i/m)^\xi$ es exacto.

Un costo absoluto con norma segunda $\le C r^B$ en una excepción de probabilidad $\le C_A r^{-A}$ cuesta $\le C'_A r^{B-A/2}$ en media. Para [39, (1)](39_pruebas_de_distancia.md), aun en $D\le R^2\le R_e^2$, cada lado derecho exigido es al menos $c_h r^{-J/2+1/4-2h/10000}$. Basta tomar $A/2>B+J/2+2h/10000+1$, incorporando en $B$ las sumas y pérdidas polinómicas. El mismo cálculo con la norma de orden doble sirve para cada momento fijo. El piso crudo tiene magnitud $r^{10J+4N}$ y toda ventana física de grado fijo tiene grado fijo en $r$. Una probabilidad de orden arbitrario en $r$ lo es en $\ell$ porque se puede pedir el exponente multiplicado por $J$. Este argumento sólo sirve para excepciones de potencia arbitraria. Compruebo por separado los usos de errores cualitativos.

## 2. Base y colas

En [44, §§2–3](44_base_de_la_induccion.md) siguen valiendo la composición cruda, la viabilidad simultánea y el corrimiento de cortes de (4a) con $L=C_A\log\ell$. Como $m_b\le\ell^{1/20}$, en duraciones comparables a $d\ell$ la nueva comparación normalizada cuesta, por [71, (5)], a lo sumo
$$
 C_{A,J}r^{-J/2}\left(r^{1/30}\log^{11}(2+r)+r^{1/12}\log(2+r)\right)
            =o(r^{-J/2+1/8}).
$$
La segunda potencia incluye la pérdida de exigir visitas. Los momentos del núcleo con piso permiten la misma conclusión en cada norma fija. Hasta $m_b$ se conservan exactamente ambos coeficientes de la referencia.

En [44, §4.1], para $V\le T=\ell^{21/20}\log^2\ell$ hay que usar [71, (4)] sobre el libre, válida incluso a duración cero. El error adicional en (6c) sobre $\sqrt\ell\,d^{1/3}$ es $O(r^{-J/2+1/30}\log^{11}(2+r))$. Los costos de redondeo $O(1+\sqrt d)$ se absorben igualmente. Para $V>T$, $V/(d\theta)\gtrsim \ell^{1/20-1/(20J)}\log^2\ell$ con $\theta\asymp\ell$, de modo que $\sqrt{dV\log\ell}+d\log\ell=o(V/\sqrt\theta)$. Esto preserva (6a) en todo el rango y (6b) donde se necesita.

Para [44, §§4–5], $R_e^3m_0^{-1/3}=O(r^{3/10000-1/150})=o(1)$. En $D<r^\zeta$ con $\zeta=1/(100(h+1))$, la meta fuerte es al menos $2^{1-h}r^{-J/2+1/4-\zeta h}$. El margen sobre la potencia de error anterior es $1/8-\zeta h>23/200$. Absorbe el costo fijo de comparar los dos máximos de (S), acoplando por separado cada copia independiente con una referencia. Para $D\ge r^\zeta$, la unión de $O(R_e^2)$ cajas se paga a potencia arbitraria eligiendo el orden $q$ de momento con $q\zeta>A+2/10000$. La cota de tubos en la base es polilogarítmica en $\ell$ y por eso $o(\sqrt D)$, incluso con el nuevo $h$. Se aplica el acoplamiento de restricciones de **cada ley** y el cálculo de §1 para retirar fallos. No se necesitan probabilidades de coincidencia exacta entre las dos leyes a comparar.

Para (7) de [44], [43, (12)](43_consistencia_de_centros.md) desde $m_0$ da
$$
 |U_m|/\sqrt\ell+\sqrt\ell\,|V_m|
    \le C e_{m_0}m_0^{-1/3}=o(r^{-1/200}).
$$
Esto se usa también en la semialtura para el centro provisional. El error de los bloques de (8)–(9) sobre $m\sqrt\ell$ es a lo sumo un polilogaritmo por $m_b^{-2/3}=O(r^{-1/30})$. Queda así el error grueso $O(r^{-1/200})=o(r_0^2)$ aun antes de usar las potencias mejores de $e_m$.

En [45, §§2–3](45_momentos_por_franjas.md), $r_0^2m_0^{2/3}\ge r^{17/1500}$ vence a todos los polilogaritmos. Se puede terminar la zona polinómica en $u=r^{L_0}$ con $L_0>10J+4N+10$. Más allá cubre el piso para la cola baja y $C r^J(d^2+d^{5/3}\sqrt u)=o(u)$ para la cuenta de la alta. Por debajo de $r_0^2d^{2/3}$ en la base, la duración es comparable y [71, (5)] cubre toda la caja, aun si excede $R_e$ en unidades propias. En la zona acotada a alturas anteriores, $e_d C(u_0)^p=o(1)$ tras fijar el orden de cola y $u_0$. Los cambios de pendiente en los anillos cuestan $\le\ell r_0/20$, incluso con la ampliación inicial de $\ell r_0/100$ quedan en los dominios de las mitades. En (6) se mantiene $s_{d_i}(\mu_i)/s_d(\lambda)=2^{-1/3}+o(1)<0.80$ y el error $C e_{d_i}(1+\sqrt v)^2=o(v)$ para $v\ge1$. Los márgenes $1.20$ y $1.10$ de (7)–(8) se conservan. Los enlaces de §4 usan $l^{-1/3}=o(r_0)$ para $l\ge m_0$. En §5, $R_e m_0^{-1/3}=o(r_0)$ y $e_m(1+R_e)^2=o(1)$ justifican el cambio de carta usando la semialtura ya probada.

## 3. Tubos, productos y centros

En [46, §§3–5](46_tubos_y_cortes.md) las dos mitades de un nodo de altura $l\in[d_*,m_b]$ tienen al menos $d_*/3$ filas. Se usa [71, (5)] en duraciones comparables, aun para mitades bajo $m_0$, y [44, (6a)] en todo el rango. La pérdida a distancia macroscópica domina los polilogaritmos pues $l^{2/3}\ge r^{1/300}$. Para $l>m_b$ sirve la cola de §2. Si $\varrho$ denota el radio local en la bisección y $\beta<\min(\zeta_{\rm reg},10^{-5}/N)$, se obtiene
$$
 2^{k\beta}\le C r^{1/100000},\qquad
 \frac{r^{1/10000+1/100000}d_*^{-1/3}}{r_0}
                \le C r^{-167/300000}.
$$
Así los redondeos y el desvío de pendientes son admisibles. La unión sobre los niveles cuesta a lo sumo $C_q\varrho^{2-q}\sum_k2^{(7/3-q\beta)k}$ y admite cualquier potencia de fallo. En la versión simultánea se usa $\varrho R^{\chi'}$ con $\varrho\le r^{1/20000}$, $R\le R_e$, $\chi'<1/10$. El producto cabe en $r^{1/10000}$ y eligiendo $q$ grande se paga también el recuento $O(R^2)$. El costo del último tramo se absorbe por $d_*=o(d_{**}^{2/3})$ y $d_{**}=o(m_0)$. [47, §§2–3](47_perfiles_y_compactos.md) usa primero una fracción de corte fija, por lo que la banda terminal crece y su ventana cabe en $R_e$. El acoplamiento de salida para cada perfil fijo o sucesión de perfiles es cualitativo.

En [48, §§1–2](48_ventanas_en_productos.md), $R_c=o(W)$,
$$
 \frac{W\kappa^{2/3}}{R_e}\le r^{-7/180000},\qquad
 \kappa W^{\rho_0-2}\le r^{1/60000-(2-\rho_0)/20000}=o(1).
$$
La última ganancia es de potencia fija. Aun después de sumar sobre piezas, la reunión a tope $W$ permite el cálculo de §1. Los cambios afines con $A$ fijo cuestan $O(A e_i R_e)=o(1)$ en la ley individual y se incorporan a las diferencias por [39, (8)]. Después, en [48, (7)–(8)] el costo conserva $e$. El factor que multiplica a $T^{p-(2-\rho)h}$ contiene $\tau^{\lambda_h}$, con $\lambda_h=(1-2p+(1-2\rho)h)/3>1$. El de $T^{p-(2-\rho_0)q}$ conserva $\tau^{(1-2p)/3}$, cuya pérdida puede ser grande. Se elige el momento auxiliar $q$ después de $p,h$. Para dos copias la prueba se hace condicionando en los exteriores de ambas, independientes de las dos piezas variadas. La probabilidad de cambiar un máximo por supresión multiplica la prueba básica de la otra copia. Se absorbe con $H_*\ge h$, $\rho_0\le\rho$. En (9)–(10) las fracciones tienen límites positivos antes de sumar por dominación y luego variar sus límites.

En [49, §§1–5](49_propagacion_fuerte.md), $e_mR_c^p\gg R_e^{\rho_0}$ y $H_*\ge2h+4$ permiten [39, (9)] para $R_c\le R\le R_e$. Por debajo, el costo relativo se mantiene en $C k^{1-\lambda_h}+C_{q,k}\Lambda^{h-q}+o(1)$. Para las excepciones exteriores de orden $q>h$ se pueden pedir momentos adicionales en [45]–[46]. El orden $H_*$ es una cota inferior disponible, sin fijar un techo a esos momentos. El cambio de centro en las piezas cuesta a lo sumo una constante por $A_0 C_* e_{t_i}$ en la norma de coeficientes. Por [39, (8)] su costo fuerte sigue siendo lineal en $C_*$, con umbral de $r$ que sí puede depender de $C_*$. Se fija $A_0$, después $k$ fijo, luego $\Lambda$ y finalmente $C_*$.

La elección previa de $A_0$ en [50, §§2–4](50_cierre_centros.md) sigue siendo válida. Las dos piezas con sus centros propios dan (2) de esa nota sin costo de cambio de centro. Para la composición cruda se usa la semialtura, con error absoluto $o(e_t)$ por §1. Para la inclinación se aplica convexidad entre dos argumentos fijos $\pm a$ y cero. El límite superior del módulo de las secantes a $|q|\le C_0 e_t$ es $\le C a$ por [50, (2)–(3)]. Se hace $a\downarrow0$, obteniendo $o(e_t)$ en el incremento aun si $C_0$ depende de $A_0C_*$. De este modo la cota para (5) de [50] tiene constante independiente de ellos tras extraer $C_*$. Se recupera primero [43, (11)] en todo el rango y después se suma para (12), con razón geométrica a lo sumo $2^{-1/3+\xi}<1$. En esta etapa no se ha utilizado una tasa para la aproximación browniana al paisaje.

## 4. Ventanas grandes y el exponente de crecimiento

El paso más sensible al aumento de $p$ es [51, §§2–5](51_ventanas_grandes.md). Para $R_0\le R\le R_c$,
$$
 k=\lceil R^{12}\rceil,\quad
 \kappa\le C r^{12/10^6}=o(r^{1/60000}),\quad
 d\ge c r^{1/20-12/10^6}\gg m_0,\quad C R^9=o(R_e).
$$
Los redondeos se absorben uniformemente. Reunidos los flancos, $b\le3$. La pérdida de [48, (8)] al reducir a $8R$ es como máximo una constante por $e_m R^{9p-4-(2-\rho_0)q}$, porque $\tau\asymp R^{-12}$. El momento $q$ se puede elegir para que el exponente sea menor que $-100$. El otro término usa $p-(2-\rho)h<-100$.

Ambas alturas terminales $L$ de [51, §3] son $\gg d_{**}$ y $\le l/2$ para el flanco largo de altura $l$ y $R$ grande. El desplazamiento recto en unidades de $L$ es $O(R(L/m)^{1/3})=o(1)$ al crecer $R$. En (6) basta $1/1000+13\cdot 10^{-5}<1/400$, usando $\chi=10^{-5}$ en [46, (4)], independiente de $\rho$. Para el control de valores se tiene $9\rho_0<1/100$. Los rectángulos del ensayo de §4 están fijados antes del acoplamiento y sus copias son independientes dados $F_0,G$. Los errores de cobertura o de tubos se apartan sin condicionar en sus aciertos.

En (9), [38, (1)](38_probabilidad_intervalo.md) se puede usar pues $L$ vence las potencias fijas de $\log R$ y $R^{1/200}=o(L^{1/3})$. El primer costo es $O(R^{-7/100}\log^C R)$. Para el segundo,
$$
 e_L(C R^{1/200})^p/u\le C'_p R^{-10^6J/3+5000J+1/5},
                 \qquad u=C'R^{-1/5}.
$$
La desigualdad usa $R\le r^{1/10^6}$. El antiguo mayorante $R^{-1000}$ de $e_L$ sería insuficiente con este $p$. La nueva potencia permite fijar primero $R_0$ uniformemente en $r$. En (10), [42, (1)](42_una_cara_larga.md) sólo exige la cobertura determinista tras fijar exteriores. El término fuerte tiene exponente $9p-(1/20-9\rho)h<-100$ por $\rho<10^{-5}$ y $h\ge10^4p$. El factor $R^9$ por grupos y $O(R^{12})$ por sustituciones deja $21+3p/4<p$ en el término básico. Las excepciones de orden $A>9p+100$ en $R$ se pagan con (B) en la pieza independiente, de modo que conservan $e_m$. Las de orden arbitrario en $r$ se pagan por §1. Esto distingue los dos tipos de excepción incluso cuando $R$ queda fijo.

## 5. Paso compacto

Con [72, §2], $\eta=\sigma=\xi/(10^4p)$, $\alpha=1/(100p)$, $\rho=\eta/100$ y $\rho_0=\rho/2$. En particular $\sigma<\alpha$, $\rho<\alpha/6$, $\alpha<1/(48p)$, $h\sigma\ge10^5(p+10)$ y $h\alpha\ge20(p+2)$. Estas elecciones funcionan para cualquier $N=J\nu$. En [34, §§1 y 3](34_serie_browniana.md) el exponente de crecimiento exponencial se toma igual a $p$, pues $l^p\le e^{pl}$. Se puede disminuir el umbral de contacto $\delta$ después de fijar $p$. Queda fijo antes de la elección del número de piezas. En particular el margen $N_{\rm ins}^{-100(p+10)}$ de [41, (2)](41_insercion_sin_recorte.md) cubre el exponente requerido por [35, §1](35_ventanas_de_primera_variacion.md).

* En [52, (2)](52_productos_separados.md), a ventana y fracciones fijas, cada distancia $\delta_i$ del producto es $O_{T,A,\{\tau_j\}}(e_m)$. Cada término de orden al menos dos de [29, (5)–(6)](29_varias_sustituciones.md) contiene una distancia de ésas y un factor $o(1)$ de variación total. Por tanto se obtiene $o(e_m)$. El paso a $W$ usa [48, (7)–(8)] tras dividir por $e_m$ y dejar luego crecer $T$. En [52, (3)] se usa [47, (2)] para una entrada por vez con cociente $M$ fijo. El error adicional de probabilidad multiplica $C E_i M^{3p}$ por (B). La pérdida de [42, (4) y §6] es $M^{6p\alpha+o(1)}$, con $6p\alpha=3/50<1/4$. Los factores fijos de las cotas tras el cambio afín son independientes de $J_i/e_{d_i}$ al extraer $E_i=e_{d_i}+J_i$, como en [52, §1].
* En [53, §§1–3](53_calibracion_interior.md) llamo $j$ al número local de piezas y $N_{\rm ins}=j^{1/3}$. Con $n^{10\eta}\le j\le n$, $\epsilon=n^{-\eta}$, se tiene $N_{\rm ins}^{-1/2}\le\epsilon\le N_{\rm ins}^{-\sigma}$. El intervalo centrado y redondeado de inserción cabe en $[-K N_{\rm ins}^2,K N_{\rm ins}^2]$ y su diámetro es menor que $R_e$ al tomar $r$ grande con $n$ fijo. El número de filas de ambos flancos tiende a infinito. Para [36, §6](36_inclinacion_de_la_hoja.md) sólo se exige una lista finita de longitudes y una tolerancia según $\epsilon$, mientras $e_u\epsilon^{1-2p}\to0$. El ajuste de altura y pendiente en unidades de $u$ sigue costando $O(e_u\epsilon^{-2p})$ y $O(e_u\epsilon^{-2p-1})$. Al aplicar [41, (10)] se obtiene el factor $\epsilon^{-4p-3}N_{\rm ins}^{-2}$. Pasar al padre multiplica por $\tau^{1/3}\le N_{\rm ins}^{-1}$, recuperando $j^{-1}$ en [53, (3)]. No se exige una tasa para la lista de aproximaciones a la hoja.
* En [54, §§1–2](54_cierre_en_compactos.md), $u\asymp m/n$ y los separadores tienen alturas $\omega u+O(1)$ con $n,\omega$ fijos cuando $r\to\infty$. Todas ellas superan $m_0$. Para $d\le u$ se usa $(d/u)^{1/3}e_u\le e_d$, sin pérdida al disminuir $\omega$. La comparación con la semialtura para el centro de la franja completa cuesta $O_n(e_m)$ en sus unidades, $O_n(e_m m^{-1/3})=o(r^{-1/200})$ en [44, (7)] y $O_n(e_mR_e)=o(1)$ en la ventana creciente.
* En [54, (4)–(8)] se usa $e_u/e_m\le n^{-\xi}$. Las dos razones $(4p+3)\eta/\xi$ y $(2p+1+20/3)\eta/\xi$ son menores que $1$ por $\eta/\xi=1/(10^4p)$. El costo de las posiciones interiores decrece aun con los polilogaritmos fijados. El de separadores es $C_{\theta,n}\omega^{1/4}$. Para los extremos el coeficiente de $1+X$ es $C_0\theta^{1/4}$ con $C_0$ independiente de las tres elecciones. Se fija $\theta$, luego $n$, por último $\omega$. Queda $Y\le1/8+(5+3Y)/100$, luego $Y\le 35/194<1/4$.

Esto permite el argumento de primera altura fallida de [55, §§2–3](55_comparacion_en_ley.md). Las cotas de una sola ley a cualquier orden fijo se reconstruyen desde las comparaciones anteriores, sin aumentar una exigencia de momentos en cada paso inductivo. Se conservan los intervalos completos de pendientes a alturas menores. La comparación de dos medias de [55, (3)–(4)] se deduce en los dos puntos con reemplazo del piso por cero, de costo menor que cualquier potencia fija. Para el libre de Poisson se mantiene [67, §3](67_defecto_medio.md) con sus propios coeficientes, ajuste de celda y pruebas sobre piezas independientes, usando [71, (4)] directamente y omitiendo el costo de imponer visitas.

## 6. Formas y conclusiones

En [57, §§2–4](57_centro_de_forma.md) para alturas de observación $\le\ell^\nu$ se rehace la inducción con grado $\nu+3$, luego $N=J(\nu+3)$ y $\xi=1/(2000N)$. Se conserva $q=\lfloor\ell^{\nu+2}\rfloor$. Las pendientes centrales pertenecen a $J_q$. La cota (3) de esa nota usa el factor físico $\sqrt\ell$ y el error relativo $o(1)$ de [44, (7)]. En las duraciones centrales se cuentan $O(\ell^{\nu+3})$ enteros, y hasta $\ell^{\nu+6}$ fuera del centro se paga la excepción arbitraria de [44, (8)]. Para $V>\ell^{\nu+6}$ sigue valiendo $q\log(V+1)=o(V/\ell)$ uniformemente. En la integración de [57, (6)] basta un orden de cola $k>10(2\nu+7)$ al cortar en $\ell^{1/10}$. El control es uniforme en el número de bloques que después se envía a infinito con $\ell$ fijo.

La cota inferior de visitas usa el tiempo de primeras visitas de [57, §4]. Para el libre sirve $q a(\lambda)\ge\mathbb E L_q(0,q\lambda)$ por [67, §§2–3]. A altura $q$, las dos secantes de [60, §1](60_centro_fisico_y_topologia.md) toman desplazamientos $\pm1$ en las coordenadas normalizadas. Transportando el error por [55, (2)] a $d\ge m_0$ se añade a lo sumo
$$
 C\ell^{1/10}((d/q)^{2/3}+(d/q)^{1/3})
       =O(\ell^{-17/30})=o(\ell^{-1/2}).
$$
Aquí $d/q\le2\ell^{-2}$. Para $d<m_0$ se usa monotonía de $d/s_d,w_d/s_d$ con los mismos coeficientes de la base. Esto da [60, (1)] y [67, (4)] con $\widetilde e_d\le\ell^{-\gamma_J}$ y $\gamma_J=1/2-(1/4+1/2000)/J$.

En [64, §1](64_curvatura_de_la_forma.md) basta elegir $\nu>3H+2$ para $d=\lceil L^{3H+1}\rceil$ y fijar $J$ con $\gamma_J>\gamma$. Los dos cambios de apoyo y la integración en ambas orientaciones conservan la prueba. En (5) el cambio de duración cuesta $O(\log(2+\ell)/s_K)=O(\ell^{-\gamma})$. (6) es convergencia en los acoplamientos previos, sin tasa del error aleatorio uniforme frente al paisaje.

En [66, §§2–3 y 5](66_estimaciones_osbd.md), bajo el nuevo $m_0$ se usa [71, (5)] en el dominio de duraciones comparables, incluidas $d\lambda$ y $d\lambda+w_d\le3d\lambda$ para las medias. [61, (1) y §6](61_bordes_logaritmicos.md) da el costo de perfiles y convenciones $O(\log(2+\ell)/s_d)$. Las entradas de prueba son deterministas o condicionadas preservando las leyes. El perfil de OSBD admite selección medible con los relojes. La densidad de [63, (1)](63_densidad_uniforme.md) y la proyección normal de [66, §3] para alturas puntuales pequeñas dan el costo $O(u+\ell^{-\gamma}/u)$, optimizado en $u=\ell^{-\gamma/2}$. Para momentos de ambas partes y transporte de orden $b\ge1$, tomar $\gamma<\gamma'<\gamma_J$ y corte $\ell^\delta$ con $b\delta<(\gamma'-\gamma)/2$ cubre ambas integraciones de [66, §4]. Las colas se pagan por momentos fijos suficientemente altos. El sumando $d^{-2/3}$ de [65, (1)](65_tasa_gue.md) pertenece a la referencia.

En [67, §4] se puede usar tamaño físico $\lambda\asymp\ell$ y grado aumentado en una constante. El término principal de la media de visitas menos la de referencia es $-d(a-g)-w_d z(b-b_\lambda)$. Para la diferencia libre menos visitas queda $d(a-g)+w_d z(b-b_\lambda)$, sin inferir el signo de $b-b_\lambda$. [67, (7)] sigue siendo una cota de orden $s_d$ para los mismos relojes. La nueva potencia concierne a las medias. Para [72, (2)] basta $\gamma>1/2-2\epsilon$, y para ambas partes de los momentos con piso crudo cero basta $\gamma>1/2-\epsilon$. Se obtiene el exponente en $t$ declarado para $k=t^{a+o(1)}$, $0<a<1$, eligiendo $\nu\ge1$ con $\nu>a/(1-a)$ y luego $\epsilon$ con holgura. Los momentos requieren el piso. El argumento no llega a $\gamma=1/2$.

## 7. Precisiones de aplicación

1. En [72, §5] la mención de un «umbral de $r_0$ en [44, (8)]» es imprecisa. Esa desigualdad es para toda duración. El umbral aparece al **usarla** en [45, §2] y [46, §3], donde hay que comparar el error $r^{-1/200}$ con $r_0^2$. En [57, §2] la separación relativa es incluso constante. La comparación requerida se verificó en §2 de este dictamen.
2. La sustitución de $m_b$ se aplica a la inducción. [61, §2] es un resultado independiente y puede conservar su bloque físico $\lfloor\ell^{1/20}\rfloor$. Allí $m_b^{-2/3}$ por un polilogaritmo es $o(\ell^{-1/200})$. Si se cambiara mecánicamente sólo ese $m_b$ por $\lfloor r^{1/20}\rfloor$, la última absorción fallaría para $J\ge7$. [72] usa la conclusión ya demostrada de [61]. También se puede repetir esa prueba con los bloques originales y [71, (4)–(5)] en todo su rango físico. No hay pérdida en el resultado.
