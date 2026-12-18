# Revisión independiente de [303] · Logaritmo de la pareja y centros con el grupo restante

**15 de diciembre de 2026 UTC. Dictamen favorable a (1)–(5) y §3.** Revisé [303](303_logaritmo_de_la_pareja_vecina_y_signo_del_grupo_restante.md), SHA-256 f56764bbfd5a738452730369f0165666e28a879edf5d461a366a53ee71346931. Tomé como entradas de auditoría separada [301, (2)–(3), (5) y (9)](301_factores_que_acompanan_el_puente.md), bd6fb1a150bd96ca, y [302, §3, (5)](302_extraccion_del_logaritmo_con_extremos_variables.md), f57f0ad54f733574. Las dos versiones tienen dictámenes favorables en [revisión de 301](revision_301.md) y [revisión de 302](revision_302.md). Los códigos abreviados son prefijos SHA-256. No encontré una implicación inválida. El signo positivo del logaritmo queda probado respecto de $g_3-T$ y sigue abierta la cancelación al pasar a $g_3$ solo.

## 1. Ley de la raíz y costo de la transferencia

La pareja elegida tiene índices $\lfloor M/2\rfloor,\lfloor M/2\rfloor+1$, con $M=\lceil\ell^{120}\rceil$ y duración $M\ell$. Se toman ambas partes de $Z_i$ **antes** de promediar, de acuerdo con [147, §1](147_coeficiente_de_interaccion_entre_vecinas.md), f93c535cc799e160, y [160, (1)](160_tasa_de_raiz_cuadrada_en_la_ley_de_una_pareja.md), 1372af17861c2b17. El cambio de anulación conjunta por pisos separados de [259, §§1 y 4](259_grupos_por_envolvente_y_ambos_signos_a_toda_distancia.md), 91c48856a014aab1, sólo afecta la inviabilidad. El control de esa fuente es menor que toda potencia aun tras multiplicar por $\ell^2$, también para cada signo por Lipschitz.

Con $x=\ell^{-1/2}$, $q=(1+x)^{-1}$, el error de [293, (4) y §5](293_corte_libre_y_dos_colas_con_etiquetas_de_visita.md), 88223dc73b50c656, es $O(\ell^{-4})=O(x^8)$ ya en las medias reescaladas. En [294, (1), (7)–(8)](294_estados_en_el_corte_y_leyes_separadas_de_los_signos.md), 86ac90d916ae0b6e, la masa de cada estado $(a,b)$ antes de la caída lleva $(1-q)^4(1+a)(1+b)q^{a+b}$. Por tanto $\ell^2(1-q)^4=q^4$. Cada eje sin vértice lleva una vez el peso $(m+1)q^m$. El vértice común tiene multiplicidad uno y es el único estado que puede aportar al signo positivo. La expansión del vértice de [296, (1)–(2) y §4](296_expansion_del_ahorro_positivo_de_dos_vecinas.md), 532bef282c566011, ya incorpora $q^4$ para ambos signos.

## 2. Las cuatro filas y el origen desplazado

Recalculé [299, (1)–(2)](299_excursiones_bajas_y_defectos_en_cada_cara.md), 705084350ae9db72, con los umbrales enteros $k\ge1$. En $(m,0)$ la primera pérdida simple se anula, y en $(0,m)$ se anula la segunda. Por independencia de los semiejes dado ese estado, las dos diferencias de colas que cuentan el signo negativo son respectivamente
$$
 \begin{aligned}
 &b_{A,k}(m)b_{B,k-1}(m)-a_{A,k}a_{B,k-1}(m),\\
 &b_{B,k}(m)b_{A,k-1}(m-1)-a_{B,k}(m)a_{A,k-1}.
 \end{aligned}
$$
En la segunda línea la caída etiquetada consume una unidad de la cola inicial del futuro. En las dos líneas $a_A$ es independiente de la longitud inicial. Expandiendo por $\Delta=b-a$ resulta exactamente la tabla de [303]. En particular para la última fila, con $p=m-1$,
$$
 q^m(m+1)b_{B,k}(m)\Delta_{A,k-1}(m-1)
 =q^p(p+1)\left(q\frac{p+2}{p+1}b_{B,k}(p+1)\right)\Delta_{A,k-1}(p).
$$
La contribución de $p=0$ pertenece al estado físico $(0,1)$. Omitirla alteraría la parte regular. En las otras tres filas corresponde excluir cero. Cuando $k=1$ las filas segunda y cuarta se anulan por $\Delta_{U,0}=0$, de acuerdo con la extensión de [302, §3]. La primera y la tercera conservan el factor de probabilidad a umbral cero, igual a uno.

Las indicadoras sólo modifican el valor en cero. En la última fila el cociente $(p+2)/(p+1)$ es acotado y difiere de uno en $(p+1)^{-1}$. El desplazamiento conserva el error $O((1+p)^{-1/4})$ en [301, (3)]. El factor $q$ tiene valor uno y derivada $-1$ en cero, ya incluida al usar $B_{A,k-1}(v)$ para la función completa. Así los cuatro límites críticos son $\psi_{k-1},\psi_k,\psi_{k-1},\psi_k$ y las constantes son $\le Ce^{-dk}$, incluyendo el cambio de $k$ a $k-1$. El intervalo de $x$ es común a todos los umbrales. Se pueden sumar los valores, las partes lineales y los restos de [302, (5)] absolutamente. Los coeficientes logarítmicos también son sumables por la caída de $\psi_k$ y la acotación de $\alpha_k$.

## 3. Coeficiente singular y suma regular

Con $d_A,d_B$ de [298, (1)](298_variacion_singular_de_las_dos_masas_de_puente.md), f7f8f73e743c36f2, sólo aportan al logaritmo las filas primera y cuarta. Las dos tienen dirección $A$ hacia $B$. Por la recurrencia de [301, (5)] se cumple $T_k^2-T_{k-1}T_{k+1}=1$, luego con $\alpha_k=T_k\psi_k$ se tiene directamente
$$
 \alpha_k-\alpha_{k-1}=\psi_k\psi_{k-1},\qquad
 \sum_{k=1}^H\psi_k\psi_{k-1}(\alpha_k+\alpha_{k-1})=\alpha_H^2 .
$$
Es una comprobación de (4) sin derivar la serie. Por [03, §§2 y 4](03_puente_todas_las_escalas.md), b8acf0e67e56bfe0, y [114, §1](114_segundo_termino_de_la_forma_y_centrados.md), 6b4723de1a1b8ab8, el límite de $\alpha_H$ es $(z_+-G_1)^{-1}=\kappa$. La diferenciación del texto también es válida con $T_k$ fijo, por convergencia uniforme local de ambas series. El factor dos de [302, (5)] se consume entero al escribir $2\log(1/x)=\log\ell$.

Antes del $q^4$ externo los ejes sin vértice aportan
$$
 S_0+d_A\kappa^2 x\log\ell+S_1x+O(x^{1+1/1000}).
$$
Después se agrega $-4S_0$ a la parte lineal, y el producto $O(x^2\log\ell)$ entra en el error. El término del vértice $B_-^0$ se suma sin volver a derivar su peso. Esto verifica (3). Los límites se identifican por [160, (1)] para cada signo. El logaritmo de $j^-$ tiene coeficiente negativo y el de $j=j^+-j^-$ positivo. La comparación de $j^-$ con su límite para $\ell$ grande no implica monotonía.

Como control de índices comparé en memoria, con fracciones racionales y tablas auxiliares de valores a umbral cero iguales a uno, las dos diferencias de productos con las cuatro sumas de (2). Para cortes de longitud inicial $1\le m\le M'$ usé $0\le p<M'$ en la cuarta suma. Coincidieron las 2 808 comparaciones de prefijos con $1\le M',H\le12$ y $q=1/2,9/10,1$. La identidad de sumas finitas anterior también coincidió en 400 comprobaciones racionales. Son controles algebraicos complementarios.

## 4. Forma y signo del corrimiento

En [265, (1)–(4)](265_forma_con_el_grupo_interior_y_corrimiento_logaritmico.md), afb4f0a5c0201a82, $U$ es determinista de $\lceil\ell^{60}\rceil$ filas con márgenes $\ge M/5$ en la misma raíz. La agrupación de [259, (1)] resta $Z_i$ en la pérdida y suma $T$, definido como el promedio de $-\delta$ para distancias al menos dos con todas las exigencias intermedias. Por ello en la altura se suma $\ell^{-2}(j-J_*)$ al centro $g_3$ de [161, §1](161_tres_correcciones_hasta_treinta_y_nueve_cuarenta_y_nueveavos.md), d76daca9c3cc9f84, y se resta $T$. La corrección de frontera de [265, (3)] aporta $-\kappa^2$ en la altura a orden cinco medios. La pérdida individual de [264, (2)](264_logaritmo_individual_y_desarrollo_a_todos_los_ordenes.md), 0194807f86a39796, aporta $-L_*\log\ell-d_*$ al mismo orden. Se obtiene
$$
 -d_A\kappa^2-L_*=\frac{\kappa^2}{\sqrt3\,\pi}
 \left(\frac{1024}{81}-\frac3{18}\right)
 =\frac{2021\kappa^2}{162\sqrt3\,\pi},\qquad
 C_{\rm par}=B-d_*-\kappa^2 .
$$
El resto de la pareja cuesta $\ell^{-2}x^{1+1/1000}=\ell^{-5/2-1/2000}$ y el de [265] con $\epsilon=1/4$ es menor. Esto confirma (5) uniformemente en los intervalos indicados. Multiplicar por $\ell^{5/2}$ da la equivalencia de límites con el signo de resta enunciado, incluso si el intervalo determinista cambia con $\ell$. El control actual de $T$ en [265, §3] no decide su signo ni el logaritmo total.

## 5. Altura, dos cartas y umbral

Usé [75, (1)](75_tasa_puntual.md), 4bee087ffeedde6f, [115, (2)](115_arranque_directo_y_pendiente_de_apoyo.md), 46c6907530d1f715, y las convenciones de [260, §3](260_serie_por_volumen_y_orden_arbitrario_con_dos_duraciones.md), b0b83da01f3dc4da. Para un centro aproximado $c$ pongo $d_g=g-c$, $d_b=b_\ell-\widehat b$, $T_0=K\ell$ y $n=j-i$ avances efectivos. Las traslaciones que se agregan al campo con centro exacto son
$$
 \frac{K(t-s)d_g+\tau(y-x)d_b}{\sigma},\qquad
 \frac{n d_g+(T_0(t-s)-\ell n)d_b}{\sqrt\ell K^{1/3}}.
$$
Son [59, (1)](59_transferencia_osbd.md), ee11e302642973a4, y [209, (1)](209_campo_en_tiempos_fisicos.md), a5a137f18955c4ec. Aquí $x,y$ son coordenadas espaciales. En la segunda carta $n=K(t-s)+2K^{2/3}(y-x)+O(1+R)$ con los errores de columna de [209], $R=o(K^{1/3})$. La reflexión espacial del paisaje cambia el sentido del desplazamiento transversal y conserva el de valor. El acoplamiento común de [87, (1)](87_tasa_del_campo_en_un_dominio_creciente.md), 05b957ece069efd0, y [209, (2)] permite los perfiles entre semilla y plano simultáneamente. Para escalas equivalentes en la primera carta basta reparametrizar el espacio y la altura por factores que tienden a uno, con continuidad en compactos.

Para $g_{\rm dist}^+$ los costos son $O(K^{2/3}\ell^{-3-1/2000})$ y $O_\epsilon(K^{1/3}\ell^{-2+\epsilon})$. El primero requiere $\nu<(3/2)(3+1/2000)=18003/4000$ para esta garantía y el segundo admite $\nu<6$. En altura se usa sólo el primero con $k$. La conversión $a=\nu/(1+\nu)$ da $18003/22003$ en la frontera. Es un rango suficiente.

Para $g_{\rm dist}$ la traslación en altura es $C_{\log}z_k^{2/3}(1+o(1))$ por $z_k^{2/3}=k^{2/3}\ell^{-3}\log\ell$. Con $z_K$ acotado el costo de apoyo en ambas cartas es $O_\epsilon(\ell^{-1/2+\epsilon}(\log\ell)^{-1/2})$. Así, para $z_K\to z<\infty$, el desplazamiento límite es $C_{\log}z^{2/3}(t-s)$ en ambas. Cuando $z_K\to\infty$ en grado fijo, en la caja $(0,0;0,1)$ el costo de apoyo en la primera carta es cero y en la segunda es $O_\epsilon((1+R)K^{-1/3}\ell^{-2+\epsilon})$ con $n/K\to1$. La estrechez bajo el centro exacto da divergencia positiva en esa caja y en el caso puntual respectivo. Toda sucesión de grado fijo con $z_k$ o $z_K$ que no tienda a cero admite una subsucesión con límite estrictamente positivo o infinito en la semirrecta extendida. Esto confirma la necesidad del umbral sin corrimiento para el centro que conserva $T$.
