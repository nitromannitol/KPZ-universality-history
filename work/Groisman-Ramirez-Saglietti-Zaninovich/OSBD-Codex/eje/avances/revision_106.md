# Revisión de [106] · Límite conjunto en los relojes originales

**13 de diciembre de 2026. Dictamen favorable** para [106, (1)–(4) y el párrafo final](106_identificacion_del_limite_en_los_mismos_relojes.md), versión con prefijo SHA-256 b882ef166c4a9e39. Tomé como entrada la rigidez de [105, §1, (1)](105_rigidez_por_orden_entre_dos_paisajes.md), versión 9b7060230a1bb603. Verifiqué las hipótesis de la aplicación, incluidas la independencia conjunta y la constante común en el orden. No encontré una implicación inválida. El resultado en probabilidad es localmente uniforme en las puntas, para cualquier sucesión con $\rho$ acotado. La afirmación en momentos del final es puntual y exige piso cero en crudo.

## 1. Las dos aproximaciones marginales

Como $K=\rho^{3/2}\ell^{9/4}$, basta por ejemplo $\nu=3$ para $\ell$ grande. En [87, (1)](87_tasa_del_campo_en_un_dominio_creciente.md) se necesita aquí sólo el primer campo. Para ese paso se pueden elegir las escalas exactas de [87]. Los equivalentes deterministas arbitrarios de [59, (1)](59_transferencia_osbd.md) se usan más tarde, en un compacto fijo.

Revisé el reemplazo por el libre de Poisson en [87, §§2–4].

* El centro de [74, §1](74_cortes_con_dos_leyes.md) para el libre, en $d$ filas y duración $V$, es $d a_0(\ell)+\beta(V-d\ell)$. En [58, (1)](58_campo_de_visitas.md) se tiene $V-d\ell=w_K(y-x)$. La referencia browniana usa exactamente esa tangente. Los centros se suman en los cortes y la composición con las dos puntas cerradas es la de [67, §3](67_defecto_medio.md), incluso si una subbanda se atraviesa sin recoger marcas. El piso cero en crudo del libre es inactivo.
* Para $K\ge\ell^{1/100}$, [86, §1](86_acoplamiento_uniforme_de_una_franja.md) incluye la ley libre para los bloques de $q$ filas. Cubre también el caso en que $q<\ell^{1/100}$ aunque $K$ supere ese umbral. Las escalas de un bloque respecto de las del campo son $\Delta^{2/3}$ en espacio y $\Delta^{1/3}$ en altura, con $\Delta=q/K$. Se conservan las ventanas, la cuenta de bloques y el costo de [87, (4)]. Se tiene $q\ge K^{0.99}\ge\ell^{0.0099}$ y [74, (4)] cubre todos los cortes necesarios. Esa estimación incluye las trayectorias óptimas del libre con sus cortes admisibles. Para los cuatro enlaces de [87, (7)] la duración es la nominal exacta y [74, (2)] da el costo $CR\Delta^{1/3}$.
* Para $K<\ell^{1/100}$ se conserva el campo intermedio browniano de [87]. La diferencia de los libres de [71, (4)](71_acoplamiento_diadico.md) se paga una vez en la ventana completa. Con $d\le10KR$, el error en unidades $s_K$ es a lo sumo $C R K^{2/3}\ell^{-1/2}\log^{11}(2+\ell)=o(R^{-10})$ por [87, (2)]. La prueba no exige que $\log\ell$ sea menor que una potencia de $K$.

Por tanto la aproximación del libre también admite la cota de fallo $O(R^{-100})$ de [87]. En [106, §2] leería «misma probabilidad de fallo» como **misma cota de fallo**. La construcción no identifica los eventos ni sus probabilidades exactas.

## 2. Acoplamiento, independencia y retorno a la ley gráfica

El espacio de los relojes es un producto numerable de espacios de medidas puntuales localmente finitas y $C(U)$ con convergencia uniforme en compactos es polaco. En cada índice las dos leyes conjuntas obtenidas por separado tienen la misma marginal $\mu$ de relojes. La ley $\mu(d\omega)P_1(\omega,dA_K)P_2(\omega,dB_K)$, con las dos condicionales indicadas en [106], preserva cada aproximación y el **mismo** argumento $\omega$ de los dos campos crudos. Basta unir los dos fallos. La tensión de las leyes de las parejas de paisajes se obtiene por productos de compactos de probabilidad marginal alta.

La independencia que requiere [105] se verifica en el límite. En una partición racional fija y para cualquier lista finita de posiciones racionales por tramo, los vectores de pares de valores de los relojes son mutuamente independientes entre tramos. La sustitución por cero en caso de inviabilidad se hace evaluación por evaluación y mantiene esta propiedad. Los grupos de filas son $(\lfloor Kt_{i-1}\rfloor,\lfloor Kt_i\rfloor]$, incluso para tiempos negativos. No comparten filas en un corte. Las columnas de OSBD, que sí compartirían una, aún no intervienen. Tampoco se condiciona en el evento común de viabilidad.

En la subsucesión en que $(A_K,B_K)$ converge en ley, las evaluaciones conjuntas de los relojes tienen el mismo límite por la aproximación en probabilidad. La factorización de las esperanzas de productos de funciones continuas acotadas de los vectores por tramo pasa al límite. Las evaluaciones racionales generan la sigma-álgebra de cada pareja de hojas continuas. Esto da la independencia mutua de las parejas para cada partición racional y basta para [105, §1].

Una vez identificado todo límite como diagonal, la continuidad de $(A,B)\mapsto\sup_{\mathcal C}|A-B|$ implica convergencia en probabilidad de esa distancia a cero en la sucesión completa. Al añadir los dos errores marginales se obtiene (1). El suceso de exceso de (1) depende sólo de $\omega$ y su probabilidad es la de la marginal original, también en la compleción por [58, §5]. En ningún paso se necesita tensión en norma uniforme de leyes sobre un espacio de campos discontinuos.

## 3. Defecto, signo y constante para la rigidez

En [64, (2)](64_curvatura_de_la_forma.md) con el rango de [72, (1)](72_potencia_casi_media.md), $\lambda=\ell$, $h=\sqrt\ell$, $\mu=\ell+h$, $H=2$ y $\gamma=3/8$, el lado izquierdo es
$$
 \left|v(\ell+h)-v(\ell)-(\beta-b_\ell)h\right|.
$$
El lado derecho es $O(\ell^{-3/8}(\ell^{-1/2}+\ell^{-7/2}))=O(\ell^{-7/8})$. Por [92, (2)](92_cota_de_la_perdida_sin_logaritmos.md), ambos valores del defecto están entre cero y $C/\ell$. Tras dividir por $h$ se obtiene la cota de pendiente de [106], uniforme en los apoyos admitidos.

Escribiendo $d=j-i$ y $a=t-s$, en viabilidad la diferencia cruda libre menos visitas es no negativa. Los dos términos de centro que se restan al dividir por $s_K$ son $d v(\ell)/s_K$ y $(\beta-b_\ell)w_K(y-x)/s_K$. Como $|d-Ka|<1$ y $w_K/s_K=2s_K=O(\ell^{5/4})$, la minoración de (4) es válida con error en módulo acotado por
$$
 C/(\ell s_K)+C\ell^{-1/8}|y-x|
$$
y coeficiente de $-a$ a lo sumo $C\sup\rho$ en la cola de la sucesión. Este coeficiente es independiente de todas las puntas. Para cada punto racional fijo y tolerancia positiva, el semiespacio cerrado ampliado tiene probabilidad tendiente a uno, pues la inviabilidad es despreciable. Por paso al límite, intersección numerable y continuidad se obtiene el orden simultáneo para todo $U$, incluidas duraciones arbitrariamente pequeñas. Esto completa la verificación de [105, (1)] sin usar el coeficiente explícito de [103].

## 4. Columnas, perturbaciones y costo crudo

En los argumentos de [106, §3] los pisos de los tiempos multiplicados por $K$ son exactamente $i-1,j$, también para $K$ real. Las distancias temporales a los argumentos originales son $\le2/K$. Las espaciales son $O_{\mathcal C}(|\tau/w_K-1|+K^{-2/3})$. Con $M=j-i+1$ se tiene $0<M-Ka<2$. Para $p=Ts+\tau x$, $q=Tt+\tau y$, el centro de la franja de visitas y el del libre satisfacen
$$
 \begin{split}
   M g(\ell)+b_\ell(q-p-M\ell)-\chi
          &=(M-Ka)c_\ell,\\
   M a_0(\ell)+\beta(q-p-M\ell)-\chi_{\rm lib}
          &=(M-Ka)\sqrt\ell .
 \end{split}
$$
Ambos cuestan $O(K^{-1/3})$ tras dividir por $\sigma$ por [57, (2)](57_centro_de_forma.md). Los dos valores normalizados de (1) llevan el mismo factor $s_K/\sigma$.

Con $D=(B_0+1)\log(2+\ell)$, los intervalos cerrados $[p+D,q-D]$ y $[p-D,q+D]$ encierran estrictamente por ambos lados todas las variantes admitidas, incluido el intervalo nominal. La duración por columna permanece comparable con $\ell$ en una ventana polinómica, uniformemente en el compacto. [61, (1) y §6](61_bordes_logaritmicos.md) cubre las visitas nominales y todas las variantes de OSBD usando $B=2(B_0+1)$. Para el libre, el cambio en el centro de cada extremo del encierro es $\le2\beta D$, y las posiciones adicionales varían en módulo a lo sumo $D/w_K$. La oscilación de $\mathcal P_{\ell,K}$ entre los dos pares se controla por dos errores marginales y el módulo de $A_K$ en el compacto ampliado a distancia $O(D/w_K)$. Este módulo tiende a cero en probabilidad porque la ley de $A_K$ es fija y está concentrada en funciones continuas. La monotonía del libre por inclusión y el encierro gráfico de OSBD valen antes de elegir $G,r,r'$. Esto justifica (2) incluso cuando se eligen las dos perturbaciones por separado, según los relojes y el punto de evaluación.

Para (3), la diferencia de centros tiene signo positivo en el paso de la diferencia centrada al costo crudo. Por [103, (3)](103_ahorro_colectivo_y_coeficiente_de_la_forma.md) y la estimación bilateral de pendiente previa a (4),
$$
 \frac{\chi_{\rm lib}-\chi}{\sigma}
 =\frac{s_K}{\sigma}\,\rho a\big(\kappa+O(\ell^{-1/30000})\big)
   +\frac{\tau}{\sigma}(\beta-b_\ell)(y-x)
 =\kappa\rho a+o(1).
$$
El segundo término es $O_{\mathcal C}(\ell^{-1/8})$. Aquí se usa la conclusión para la forma de [103], sin requerir que $K$ esté en el intervalo de alturas de sus cajas auxiliares. Para la referencia de [106, §3] conviene decir «la estimación de pendiente anterior a (4)», pues la desigualdad unilateral (4) aislada no identifica esa diferencia de centros.

## 5. Una altura y momentos

En $(0,0;0,1)$ de (1) con $K=k$ se usan exactamente las filas $1,\ldots,k$ y duración $k\ell$. En (2) ese mismo argumento incluiría una columna más. El texto aplica correctamente (1) y [61, (1)]. La diferencia determinista $k(v(\ell)-\kappa/\ell)/s_k$ es $O(\rho\ell^{-1/30000})$.

Con el piso cero antes de centrar, el supremo de los módulos sobre perfiles es el máximo de los dos extremos por monotonía. [60, §3](60_centro_fisico_y_topologia.md) cubre esos extremos centrados por $k g(\ell)$ según [59, (3)]. Para el libre a partir de $m_0$ se aplica [45, (2)](45_momentos_por_franjas.md) a radio uno en la versión de [67, §3], con cambio de centro por [67, (4)]. Por debajo de $m_0$ el costo de [71, (4)] dividido por $s_k$ es $O(k^{2/3}\ell^{-1/2}\log^{11}(2+\ell))=o(1)$ y [71, §4] admite los momentos con los fallos incluidos. La referencia en el punto tiene los momentos uniformes de [44, §4.1](44_base_de_la_induccion.md). El control conjunto de orden $2p$ también está expresado directamente en [67, (7)] con el defecto exacto. El cambio determinista anterior es acotado. Así la potencia $p$ es uniformemente integrable y el límite en probabilidad da el límite en $L^p$ afirmado. Se mantiene la salvedad del piso, indispensable por la inviabilidad de la semilla en una caja finita.
