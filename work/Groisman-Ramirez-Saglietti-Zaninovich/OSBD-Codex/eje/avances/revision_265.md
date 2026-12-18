# Revisión adversarial de la forma con el grupo interior y el corrimiento logarítmico

**14 de diciembre de 2026. Dictamen favorable** para [265](265_forma_con_el_grupo_interior_y_corrimiento_logaritmico.md), versión SHA-256 que empieza por 719328a5aa224e8c, tomando [264, (2)](264_logaritmo_individual_y_desarrollo_a_todos_los_ordenes.md), versión 0194807f86a39796, como entrada. La [revisión separada de 264, §§1–3](revision_264.md) es favorable para esa versión. Verifiqué la aplicación de la expansión de la nota original, sin usar la variante adicional del dictamen. No encontré una implicación inválida en (1)–(5) ni en los traslados de §4. Preciso en §4 de esta revisión el sentido de evaluar por palabras la combinación aislada y cómo evitar por completo la aproximación de $J_*$ en los centros. El corrimiento probado corresponde al centro con el grupo interior retenido.

## 1. Ley, intervalos y fronteras libres

Las medias son ordinarias, en la raíz determinista de $M=\lceil\ell^{120}\rceil$ relojes de Poisson independientes de tasa uno durante $M\ell$. Para los topes polinómicos se puede tomar $P=121$ y una ventana de grado al menos 122 para el tiempo, con holgura si se amplía. El techo puede exceder $\ell^{120}$ pero no $2\ell^{120}$. El conjunto $U$ es un intervalo determinista de $R=\lceil\ell^{60}\rceil$ filas. Los dos márgenes de tamaño al menos $M/5$ son compatibles con $R/M\asymp\ell^{-60}$ y dejan exactamente tres franjas de tipo constante.

Por [259, §§1 y 4](259_grupos_por_envolvente_y_ambos_signos_a_toda_distancia.md), la identidad de envolventes con piso separado vale palabra por palabra. Con $\mu=M^2\ell$, el costo en media de pasar a la anulación conjunta por inviabilidad completa, sumado en módulo sobre todos los términos agrupados, está acotado por
$$
 2M^2(\mu+\sqrt\mu)\,2^{M/2}e^{-M\ell/4}.
$$
Sigue siendo menor que toda potencia al multiplicar por $\ell^2$ para definir $j$. Se puede usar así la convención de las estimaciones previas de una fila y una pareja y volver al piso separado. Sería incorrecto identificar literalmente ambas convenciones en todas las palabras.

En la versión de primera media de [262, (1)](262_redistribucion_de_duraciones_y_termino_de_orden_cinco_medios.md), con $\alpha=R/M$, dividir por $\alpha$ da
$$
 \left|\frac{\mathbb E D_U}{R}-v+
                 \kappa^2(1-\alpha)\ell^{-5/2}\right|
 \le C_\epsilon\ell^\epsilon
       \left((1-\alpha)\ell^{-3}
                  +3^{2/3}\sqrt\ell\,M^{1/3}/R\right).
$$
El segundo sumando es $O(\ell^{-39/2})$ y quitar $\alpha$ del coeficiente de ganancia cuesta $O(\ell^{-125/2})$. Así resulta (3) con signo negativo para la ganancia que reduce la pérdida. No hay una nueva contribución de frontera procedente de [263]. En la suma de [259, (1)] para $D_U$ las dos puntas pertenecen a $U$ y todos los índices estrictamente intermedios pertenecen también a $U$. Los máximos se siguen tomando en la raíz entera, con optimización libre en el exterior.

## 2. Calibraciones admisibles

**Una fila.** El paso anterior a (6) en [123, §3](123_transferencia_de_la_diferencia_de_medias_a_la_forma.md) se aplica por fila con $M_0=M$. En detalle, la prueba de [20, (3), §2](20_pisos_y_costos.md) con test uno y $m_0=\lfloor M/100\rfloor$ da, para $O_i$ la omisión de la canónica,
$$
 |\mathbb E(c_i-\kappa_{\sqrt\ell}{\bf1}_{O_i})|
    \le C_\epsilon\ell^\epsilon/(\ell s_{m_0})
    =O_\epsilon(\ell^{-83/2+\epsilon}).
$$
Se cumple $\ell\le m_0\le (1/5)M/10$. Esta precisión individual está justificada en [21, §5](21_sumas_con_duracion.md) y en [la auditoría de duración, §§3.3 y 5](auditoria_pendiente_duracion.md). Dividir una estimación de suma por el número de filas no bastaría para obtenerla. [21, (7)] da $|\Pr(O_i)-p(\ell)|\le\ell^{-33}$ en esta misma raíz para los márgenes fijos. La acotación de $\kappa_{\sqrt\ell}$ y el cambio de convención dan la cota $2\ell^{-30}$ para $\ell$ grande. Aquí no se emplea ninguna estimación de tira de longitud $R$ de [21] o [123]. La uniformidad en las posiciones deterministas permite promediar las medias. No establece esta calibración para posiciones elegidas mirando las marcas.

**Dos vecinas.** En [144, (1)](144_cambio_de_raiz_de_la_interaccion_vecina.md) se admiten alturas iguales $M'=M$ y posiciones diferentes. Tanto $i,i+1\in U$ como la pareja a partir de $\lfloor M/2\rfloor$ tienen los márgenes exigidos. Para $r=\lceil\ell^{30}\rceil$ se pueden tomar $c=c'=1$, pues $r\ge\ell^2$, $r\ell\le M$. Las bandas de $9r$ filas caben, y el radio mide la localización de dos visitas. El número de visitas del funcional de [144] sigue siendo dos. El paréntesis de (1) allí es $O(\ell^{-10}+\ell^{-30})$, lo que da $O_\epsilon(\ell^{-12+\epsilon})$ por pareja. Ni la comparación de medias ni su suma requieren independencia entre las parejas.

El $j$ central coincide con el de [160, (1)](160_tasa_de_raiz_cuadrada_en_la_ley_de_una_pareja.md) hasta el error de convención. En particular $j=O(1)$. La suma de las contribuciones vecinas dividida por $R$ es
$$
 -\ell^{-2}j+\ell^{-2}j/R+O_\epsilon(\ell^{-12+\epsilon}).
$$
La segunda cantidad, debida a que hay $R-1$ parejas, es $O(\ell^{-62})$. Para las demás envolventes se conserva la suma exacta de $-\delta/R$ con $i<j$ y $j-i\ge2$. Esto da $+T$ en la pérdida, sin simetrización ni acumulación de errores sobre $O(R^2)$ términos. Se obtiene (4).

## 3. Signos, orden y equivalencias

Igualando (3) con (4) resulta
$$
 v=\kappa_{\sqrt\ell}p(\ell)-\ell^{-2}j+T
                   +\kappa^2\ell^{-5/2}+O_\epsilon(\ell^{-3+\epsilon}).
$$
En [264, (2)] se ha incluido ya el factor $p=(1+\sqrt\ell)^{-2}$. La corrección individual en la pérdida es $\ell^{-5/2}(L_*\log\ell+d_*)$, con $L_*=\kappa^2\sqrt3/(18\pi)>0$ y logaritmo natural. Su error $O(\ell^{-3}(1+\log\ell))$ cabe en el resto. Restando de $a$ y usando [161, §1](161_tres_correcciones_hasta_treinta_y_nueve_cuarenta_y_nueveavos.md), $c_{\rm fis}=c_{\rm ind}-J_*$, quedan $+\ell^{-2}(j-J_*)-T$ y el término negativo de cinco medios de (2).

Por [253, (1)](253_forma_con_resto_de_orden_13_sobre_6.md) y [160, (1)], esto da $T=O_\epsilon(\ell^{-13/6+\epsilon})$. Los demás términos de $g-g_3$ tienen por separado orden a lo sumo $\ell^{-5/2+\epsilon}$ para toda pérdida positiva. De aquí la equivalencia de cotas en §3. Además, al restar (2) para dos intervalos admisibles a la misma $\ell$, sus valores de $T$ difieren en $O_\epsilon(\ell^{-3+\epsilon})$ uniformemente. Basta una elección determinista $U(\ell)$ para cualquiera de los criterios. Al multiplicar (2) por $\ell^{5/2}$ tras quitar $g_3$ queda (5) menos $d_*+\kappa^2$ y un error $o(1)$ eligiendo $\epsilon<1/2$. No se prueba convergencia de (5) ni persistencia del logaritmo en la diferencia con $g_3$ solo.

## 4. Precisión sobre la evaluación

En $\mathcal B$ aislada, $J_*$ es el límite de [147, (1)](147_coeficiente_de_interaccion_entre_vecinas.md) y admite también la aproximación por medias de palabras de [160, (1)] con constantes asintóticas. No es una esperanza a la altura finita $M$ de (1). Para ambos centros esta distinción se resuelve algebraicamente, pues
$$
 g_{\rm int}=a-\kappa/\ell+b_P\ell^{-3/2}
               -c_{\rm ind}\ell^{-2}+\ell^{-2}j-T .
$$
Así $J_*$ desaparece exactamente, también al pasar a $g_{\rm corr}$. Basta evaluar los términos de palabras de una sola raíz y las constantes individuales. Por [259, (4)] se puede omitir el conteo mayor que $\lceil4\mu\rceil$ sin renormalizar, con error a lo sumo un polinomio en $M,\mu,\ell$ por $\exp(-(5-e)\mu)$. Se evita requerir un módulo numérico explícito para la convergencia a $J_*$ o atribuirlo a una cota asintótica.

## 5. Altura y las dos cartas

Escribo $d_g=g-g_c$ para el centro propuesto y $d_b=b_\ell-\widehat b$. Por [115, (2)](115_arranque_directo_y_pendiente_de_apoyo.md), $d_b=O_\epsilon(\ell^{-5/2+\epsilon})$ para todo apoyo determinista. Es una estimación independiente de la expansión en valor. La altura de [75, (1)](75_tasa_puntual.md) se desplaza en $k^{2/3}d_g/\sqrt\ell$, con $k$ columnas y $\ell=t/k$. El resultado exacto cubre todo grado fijo, perfiles medibles entre semilla y plano y la ley cruda con $-\infty$ en falta de acceso.

Para los campos, con $T_0=K\ell$, $s_K=\sqrt\ell K^{1/3}$ y $W=2K^{2/3}$, los sumandos que se añaden al campo con centro exacto son
$$
 \frac{K(t-s)d_g+\tau(y-x)d_b}{\sigma},
 \qquad
 \frac{n\,d_g+(T_0(t-s)-\ell n)d_b}{s_K},
 \qquad n=j-i .
$$
El primero usa [59, (1)](59_transferencia_osbd.md) con $\tau\sim\ell W$, $\sigma\sim s_K$. El segundo usa [208, (3)](208_forma_dual_y_curvatura_media.md), $v(r)=b_\ell$ y $-r=g-\ell b_\ell$, en [209, (1)](209_campo_en_tiempos_fisicos.md). En él se cuentan avances efectivos y tiempos nominales. Con los dos pisos y las perturbaciones de hasta $\rho=K^\xi$ columnas de [209], $n=K(t-s)+W(y-x)+O(1+\rho)$, donde $\rho=o(K^{2/3})$. El coeficiente del error de apoyo es de orden $O(\ell K^{2/3})$ sobre compactos. Estimar los dos términos que lo componen por separado perdería la cancelación.

Para $g_{\rm corr}$ se obtiene en ambos casos
$$
 O_\epsilon(K^{2/3}\ell^{-7/2+\epsilon}
                     +K^{1/3}\ell^{-2+\epsilon}).
$$
Los umbrales estrictos son $21/4$ y $6$, respectivamente, y $a/(1-a)<21/4$ equivale a $a<21/25$ en el régimen de potencia. Los grados menores que uno se cubren con grado uno en los lemas probabilísticos. Los traslados son uniformes en compactos de $s<t$ y en los perfiles y redondeos admitidos. El acoplamiento de [87, (1)](87_tasa_del_campo_en_un_dominio_creciente.md) y [209, (2)] entrega el mismo paisaje y su reflexión espacial. Para escalas sólo equivalentes en la primera carta se reparametriza $x,y$ por el factor $\tau/(\ell W)$ y se multiplica la altura por $s_K/\sigma$, usando continuidad en compactos. Esto conserva la convergencia, sin reclamar la misma tasa de [87] para esas escalas. Las interpolaciones de [260, §3](260_serie_por_volumen_y_orden_arbitrario_con_dos_duraciones.md) conservan los límites continuos.

Finalmente $g_{\rm int}$ deja $d_g=-\ell^{-5/2}(L_*\log\ell+d_*+\kappa^2+O_\epsilon(\ell^{-1/2+\epsilon}))$. Como $z_k^{2/3}=k^{2/3}\ell^{-3}\log\ell$, el desplazamiento normalizado es $-L_*z_k^{2/3}(1+o(1))$ incluso si $z_k$ diverge. Para $z_K$ acotado se tiene $K=O(\ell^{9/2}(\log\ell)^{-3/2})$ y el apoyo cuesta $O_\epsilon(\ell^{-1/2+\epsilon}(\log\ell)^{-1/2})$. Así $n/K\to t-s$ uniformemente y ambas cartas adquieren la misma deriva $-L_*z^{2/3}(t-s)$ cuando $z_K\to z$. En la altura puntual se obtiene la traslación indicada de Tracy–Widom.

Si $z_K\to\infty$ en grado fijo, en la caja $(0,0;0,1)$ la primera carta carece de error de apoyo y la segunda tiene $n=K+O(1)$ para los índices canónicos. El costo allí es $O_\epsilon(K^{-1/3}\ell^{-2+\epsilon})$ y $n/K\to1$. La estrechez con centro exacto prueba la divergencia negativa anunciada, al igual que [75, (1)] en altura. Si $z_k$ no tiende a cero, una subsucesión tiene límite estrictamente positivo o infinito en la semirrecta extendida. Cualquiera de esos casos excluye el límite puntual sin corrimiento. La necesidad se afirma en grado fijo y para el centro especificado.
