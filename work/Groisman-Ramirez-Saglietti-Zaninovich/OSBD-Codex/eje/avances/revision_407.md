# Revisión independiente de [407] · Dos tamaños y pruebas de extremos

**15 de diciembre de 2026. Dictamen favorable.** Revisé [407, §§1–3](407_la_tasa_de_una_altura_y_las_pruebas_de_dos_extremos.md), SHA-256 d437bab528f4528d5b58c882d5c8c9976429f8612df4198eee4aa2e69bd8f898, tomando [406, (1)–(2)] como lema. Quedan justificados (1)–(5) y la extensión final de [75, (4)] en las hipótesis indicadas. No encontré una brecha que exija modificar la nota. Se trabaja con los relojes ordinarios, dirección y tamaño deterministas y errores uniformes en ellos. Se pueden seleccionar los datos iniciales entre semilla y plano y mover las puntas según los relojes. La selección de las funciones de prueba está sujeta a la conservación de las leyes de [66, §2].

## 1. Conservar la misma función de referencia

En [326, (2)] con $K=m$, duración por fila $\lambda$, $s=0,t=1$ y $h=u=1$, la banda inicial sería $[0,m]$. El aumento de una unidad en la **primera** fila permitido en [406, §1] produce $[1,m]$ manteniendo el centro y los tiempos nominales. En [326, (3)] se usa $(0,m]$ sin mover índices. En efecto el centro de las visitas es
$$
 b_\lambda(m\lambda+w_m(y-x))+(g(\lambda)-\lambda b_\lambda)m
       =m g(\lambda)+b_\lambda w_m(y-x).
$$
Ambas lecturas tienen divisor $s_m$. Las traslaciones deterministas se absorben por estacionariedad. Así se usa un único ambiente por tamaño para todas las consultas y elecciones.

Con $c=1/\lambda$ la referencia de ambas cartas es exactamente
$$
 Z_\lambda(x,y)=\sigma(c)c^{1/6}
     \mathcal L(2c^{2/3}x/\tau(c),0;2c^{2/3}y/\tau(c),1).
$$
Los dos coeficientes dependen de la duración por fila común y son independientes del tamaño. La reflexión y las correcciones de puntas ya están incorporadas en [406, (1)]. El peso del supremo vale dos. El producto de las leyes condicionales de los relojes de cada tamaño dado el mismo paisaje, integrado contra la ley de éste, conserva exactamente las dos leyes acopladas. Se puede desintegrar antes de seleccionar perfiles por ser los relojes y el campo continuo variables en espacios borelianos estándar. Los controles simultáneos de [406] se transportan por las marginales, usando sus mayorantes medibles cuando corresponda. La construcción no exige independencia de los ambientes sin condicionar ni una estimación conjunta sobre todas las direcciones.

Con $d_p=\min(3/10,2/p)$ y $\theta$ de [406], basta pedir
$$
 \nu\theta/2000>L,\qquad \nu\theta d_p>J,\qquad
 \nu/3+1/2>L+J .
$$
Para $m\ge d_0$ el piso de $m^\theta$ deja entrar todo el cuadrado y $D=\ell^L\le s_m$. El costo por tamaño en norma $p$ es
$O(m^{-\theta d_p}+\ell^{L-1/2}m^{-1/3})$.
Ambos términos decrecen con $m$. Sumando se obtiene (4). Basta unir los fallos de acceso en las dos marginales de orden arbitrario en $(m\lambda)^{-1}$. El acceso de las visitas en los intervalos interiores asegura premio positivo también para la semilla y el plano en todas las elecciones. Así el paso a los crudos con el indicador declarado no cuesta otro momento.

## 2. Variación total y momentos de los núcleos brownianos

Para $a=1/1000<2/405$ y $\nu a>L$, [82, (1)] aplicado a cada $m\ge d_0$ y luego restringido al cuadrado fijo para ese $\ell$ permite el acoplamiento maximal con $\mathcal S$. La probabilidad de desigualdad es a lo sumo $C m^{-20a}$, pues la norma de variación usada allí es dos veces la mínima probabilidad de desigualdad. Se trata de la ley del núcleo continuo completo. Pegando las parejas por la hoja común se conserva esa probabilidad para cada tamaño, con independencia condicional opcional. Es un acoplamiento auxiliar separado del de (4).

En [74, §1] uso los parámetros auxiliares de tamaño y pendiente iguales a $m$ y altura $m$. Por [28, (1)] el núcleo tiene la ley del browniano con deriva uno menos su tangente, dividido por $m^{5/6}$. El cociente de duración es $q=1+2(y-x)m^{-1/3}$ y $|q-1|\le4 m^{a-1/3}$, luego $1/2\le q\le2$ para $m$ grande. Los dos tiempos están en $[-2m^2,2m^2]$. El término de curvatura de [74, (1)–(2)] en estas unidades es de orden
$$
 m^{2/3}(\sqrt q-1)^2\le 4(y-x)^2\le16\ell^{2L}.
$$
Las cotas simultáneas dan además $C m^\xi$ de fluctuación. En la excepción basta la suma de las oscilaciones de los $m$ movimientos en ese intervalo, de norma $4p$ a lo sumo $C_p m^2$ por escala browniana y Minkowski. Los centros y la deriva son también $O(m^2)$. Tras dividir, el fallo $O_A(m^{-A})$ contribuye a lo sumo $C_{p,A}m^{7/6-A/(4p)}$ a la norma $2p$. Esto verifica el control invocado para todo $m$ grande.

La hoja en el mismo cuadrado tiene norma del supremo en $L^{2p}$ a lo sumo $C_p\ell^{6L}$ por [406, (2)]. Con $\xi=a/p$, Hölder en el fallo maximal da
$$
 \big\|\|P_m-\mathcal S\|_\infty\big\|_p
 \le C_p\big(m^{-9a/p}+\ell^{6L}m^{-10a/p}\big).
$$
Es crucial conservar el factor negativo de $m$ en ambos términos cuando $m$ no tiene techo polinómico. A las condiciones de §1 se añaden $\nu a>L$, $20\nu a>J$, $9\nu a/p>J$ y $10\nu a/p>J+6L$. Son compatibles con un único $\nu$ fijo. La suma de los dos costos y la unión de los desacuerdos prueban (5), también con una de las referencias directamente igual a $\mathcal S$.

## 3. Transferencia en los dos rangos

Para $d\le d_0$ se tiene eventualmente $d_0\le\ell^{\nu+1}$ e incluso $d_0\le\lambda^{\nu+1}$ uniformemente. Esta segunda desigualdad permite aplicar [75, (1)–(2)] en el punto tomando como parámetro de tamaño la propia $\lambda$ y convertir $\lambda^{-\gamma}$ en $O(\ell^{-\gamma})$. Para la franja funcionan [66, (4)–(5)] con [72, (1)] y [75, (3)] con grado $\nu+1$. La punta fija se entiende como un perfil soportado en un único punto. Si se restringe al dominio puntual, los máximos reales de los perfiles de prueba se entienden en ese dominio.

Con $\Delta=B\log(2+\ell)$, los intervalos exterior $[u-\Delta,v+\Delta]$ e interior $(u+\Delta,v-\Delta)$ dan [61, (1)] con parámetro $2B$. Las visitas completas en cualquier elección están por monotonía entre las interiores y las exteriores, a su vez acotadas por el plano exterior. Exactamente los mismos extremos encierran a OSBD. Sirven los márgenes de pendiente ampliados de [61] incluso para $d=1$ en el punto. El costo de pasar entre las elecciones es $O(\log(2+\ell)/s_d)$ en cada norma fija con piso, por [61, §6], y con fallo arbitrario sin piso. Esta cantidad es $O(\ell^{-\gamma})$ para cada $\gamma<1/2$. Para trasladar umbrales se usa la referencia, con [63, (1)] en la cubierta de $[-R,R]$ y la proyección gaussiana de desviación $d^{-1/3}$ en los tamaños puntuales por debajo del umbral fijo.

Para $d\ge d_0$ basta $L=J=2$. En (2) y (3) se puede tomar $p=1$ en el lema, conservando la dependencia declarada de las constantes. El cuadrado contiene toda ventana de radio $R$ fijo para $\ell$ grande. En la primera línea de (2), el supremo y el ensayo positivo son 1-Lipschitz en el núcleo, por lo que se agregan dos costos $O(\ell^{-2})$ al de $d_0$. Para la segunda línea el error de (4) excede $\ell^{-1}$ con probabilidad $O(\ell^{-1})$ por Markov. Aplicar (2) en $d_0$ a ambos umbrales desplazados y [63, (1)] allí cuesta $O_R(\ell^{-e\gamma}+\ell^{-1})$. La discrepancia de la referencia se paga por (5) en probabilidad. En los crudos se une además el fallo de acceso. La comparación es por leyes marginales y admite los condicionamientos externos de [66, §2] por el encierro de todas las selecciones. Tras restar la cantidad indicada allí el integrando queda acotado en módulo por la norma suprema del núcleo con piso o de la referencia. No se necesita integrabilidad de los máximos de los perfiles aleatorios.

## 4. Distribuciones, medias y extensión de [75, (4)]

En el punto se aplica (2) con $e=1$ y después [65, (1)] directamente al tamaño $d$. En norma $p$, (4) compara con la semilla nominal en $d_0$ a costo $O(\ell^{-2})$ para $d\ge d_0$. Por [75, (2)] son uniformes los momentos de orden $p$ en la semilla nominal polinómica. Pasan a las restantes lecturas por la desigualdad triangular. Para controlar las diferencias de momentos de cada signo basta Hölder con exponentes $p,p/(p-1)$ en la desigualdad de [407, §3], o Lipschitz para $p=1$. Para transporte se usa el triángulo de $W_p$ y luego $(a+b)^p\le 2^{p-1}(a^p+b^p)$. Así se conserva la potencia en $W_p^p$. En el rango grande $d_0^{-2/3}\le\ell^{-\gamma}$, mientras que en el rango pequeño se guarda $d^{-2/3}$. La presencia de $-\infty$ es admisible sólo en la parte de distribución.

Para (3) uso $R=1,B=0$ en tamaño grande, con plano y pruebas puntuales $(0,z)$ para $z=0,1$. La media browniana con deriva coincide por [43, §1] con la sustraída en $D_d$. Escribiendo $a=\lambda+2\sqrt\lambda$, $b=1+\lambda^{-1/2}$ y $V_z=d\lambda+w_dz$, se obtiene
$$
 |D_d(V_z)-d(g(\lambda)-a)-z w_d(b_\lambda-b)|
       \le C_\gamma s_d\ell^{-\gamma}.
$$
El plano es siempre no negativo. La evaluación en cero y la resta del valor en cero al de uno dan las dos cotas con sus signos correctos. En tamaños bajos sirve directamente [66, (6)] con [72], incluso si $(0,1)$ queda fuera del dominio de la franja por su altura. El desplazamiento de centro en el cuadrado fijo cuesta $O_R(\ell^{-\gamma})$ en las unidades de $Q_d$. Se paga por los mismos argumentos con la densidad de la referencia y los momentos. Queda excluido el libre de Poisson.

Finalmente, con el entero $J_0$ de [75, §2] fijado, $1\le R'\le R_e=\ell^{1/(10000J_0)}$ cabe en el cuadrado del lema. Las visitas con puntas cerradas y piso dan núcleos finitos semicontinuos superiores, pues cada cadena finita es admisible en un conjunto cerrado de puntas y la palabra en la ventana es finita. Los costos de las dos comparaciones de tamaños en [29, (1)] son $O(\ell^{-2})$ y quedan absorbidos por $\ell^{-\gamma_{J_0}}(R')^{10^6J_0}$. Para $m_b/3\le j\le d_0$ se aplica [75, (4)] directamente. No se generaliza esa seminorma a selecciones arbitrarias sin semicontinuidad.

## 5. Versiones consultadas

Los siguientes prefijos son SHA-256. Cotejé las fórmulas usadas de las versiones actuales con los alcances de los dictámenes. En [82] al retirar la precisión de tamaño suficientemente grande en (1a) se recupera en memoria la huella 6bb583c46999 del dictamen. En [75] están explícitos el tope de ventana en (5) y la distinción de centros para el libre según la revisión.

- [406](406_tres_campos_en_ventanas_crecientes_sin_grado_fijo.md) 677500df061e9c43, [revisión](revision_406.md) 0be678abb74918a6 y [326](326_osbd_hasta_el_eje_sin_restriccion_de_crecimiento.md) 4381f4a96a32cd89.
- [28](28_suavizado_browniano.md) 8b5f30a3a73537d3, [29](29_varias_sustituciones.md) ed39dd8e7bcf9dc1, [43](43_consistencia_de_centros.md) 3958457820bda847 y [74](74_cortes_con_dos_leyes.md) b001930ea6dbf3a4.
- [82](82_variacion_hoja_browniana.md) 3c8d6e883456be39 y [revisión integrada](revision_82_integrada.md) 6554ba098a4b6ffe.
- [59](59_transferencia_osbd.md) ee11e302642973a4, [61](61_bordes_logaritmicos.md) 294a4c26329a82a5, [63](63_densidad_uniforme.md) e0da2775f98d7d15, [65](65_tasa_gue.md) fb746ccb981977a3 y [66](66_estimaciones_osbd.md) ab454e764ba5ebf1.
- [72](72_potencia_casi_media.md) a44be8501e3fb4b3, [revisión](revision_72.md) e4698988a036ca77, [75](75_tasa_puntual.md) 4bee087ffeedde6f y [revisión](revision_75.md) d5f61c19124c05aa.
