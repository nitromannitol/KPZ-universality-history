# Revisión adversarial de [262] · Duraciones y término de orden cinco medios

**14 de diciembre de 2026. Dictamen favorable.** Revisé [262](262_redistribucion_de_duraciones_y_termino_de_orden_cinco_medios.md), SHA-256 abreviado 2f0802e6ef0ddaa0. Se sostienen (1)–(4), incluido el máximo en primera media. La redistribución aporta $-\kappa^2\alpha(1-\alpha)\ell^{-5/2}$ a la pérdida por fila respecto de $\alpha v(\ell)$. La precisión declarada es absoluta. Para fracciones que tienden a cero o a uno el error puede superar esa corrección. No hallé una brecha en los alcances escritos.

## 1. Duración y signo

Uso la concavidad y finitud de $g$ en $(1,\infty)$ de [56, §1](56_forma_de_visitas.md), el $\kappa>0$ de [114, §1](114_segundo_termino_de_la_forma_y_centrados.md) y [115, (2)](115_arranque_directo_y_pendiente_de_apoyo.md), 46c6907530d1f715. Esta última estimación vale uniformemente para todo apoyo en un compacto fijo de razones $s/\ell$. Su identificación en [115, §3] precede al uso de [74] para otras alturas en §4. El tope de altura de la iteración de [115, (1)] no restringe la aplicación de (2) a las formas deterministas. Véanse la [auditoría del arranque](auditoria_pendiente_iteracion.md) y la [revisión del apoyo, §3](revision_115.md).

Fijo $C>2\kappa$ y $0<\zeta<\min(1/2,\epsilon)$. Para $0\le x\le C\ell^{-1/2}$, $s=\ell+\eta x$, $t=\ell-\alpha x$ están en $[\ell/2,2\ell]$. En [115] se tiene $-\kappa p'(s)=+\kappa s^{-1/2}(1+\sqrt s)^{-3}$. Así
$$
 b_s-a'(t)=\kappa\ell^{-2}-\frac{x}{2\ell^{3/2}}
   +O_\zeta\big(\ell^{-5/2+\zeta}+x\ell^{-3}+x^2\ell^{-5/2}\big).
$$
Los dos últimos sumandos del error son $O(\ell^{-7/2})$. La parte lineal usa $s-t=x$ exactamente.

Para $0<\alpha<1$ el dominio de $x$ es $((1-\ell)/\eta,\ell/\alpha)$. Por las derivadas laterales de una función cóncava y la diferenciabilidad de $a$,
$$
 \partial^+\Phi_\alpha(x)=\alpha\eta\big(\partial^+g(s)-a'(t)\big).
$$
Todos los apoyos son positivos en cero y negativos en $C\ell^{-1/2}$. Las dos tangentes excluyen el exterior del segmento y la ausencia de apoyo cero excluye sus extremos. La continuidad da un máximo interior y la concavidad estricta de $\eta a(t)$ da unicidad. La anulación de un apoyo implica $a'(t_*)\in\partial^+g(s_*)$. El factor $\alpha\eta$ multiplica también el error antes de dividir, por lo que (3) vale sin pérdida al acercarse a cualquiera de los extremos. Para $\alpha=0,1$ se usa directamente la única ley presente, como indica §2.

La integración es legítima para cada fracción interior por continuidad absoluta local. Las constantes de (2) son comunes a todas las fracciones. Se obtiene
$$
 \frac{\Phi_\alpha(x_*)-\Phi_\alpha(0)}{\alpha\eta}
 =\kappa^2\ell^{-5/2}
 -\frac{(x_*-2\kappa\ell^{-1/2})^2}{4\ell^{3/2}}
 +O_\zeta(\ell^{-3+\zeta}).
$$
El cuadrado con su divisor cuesta $O_\zeta(\ell^{-7/2+2\zeta})$. La ganancia es positiva y se resta de $a(\ell)-\Phi_\alpha(0)=\alpha v(\ell)$, lo que comprueba (4) y el signo dentro del valor absoluto de (1). No se derivó una expansión del valor de $g$.

## 2. Cortes, simultaneidad y piso

Uso el máximo de [259, §1](259_grupos_por_envolvente_y_ambos_signos_a_toda_distancia.md), 91c48856a014aab1, en una raíz de filas consecutivas, con la convención cerrada de [44, §2](44_base_de_la_induccion.md) y [67, §1](67_defecto_medio.md). Dentro de esa raíz $U$ es arbitrario. Los dos tipos de franja se leen sobre la misma familia de relojes. En cada realización finita sin tiempos repetidos, la composición por cortes no decrecientes es exacta para el máximo crudo. A partir de una cadena se puede cortar tras la última marca ya usada, repitiendo el corte en franjas libres vacías. En el sentido inverso las cadenas se concatenan incluso al compartir un tiempo de corte, pues las filas son disjuntas y no hay marcas simultáneas. Una franja de duración cero puede contener una marca en la punta. Se conserva $-\infty$ en una franja obligatoria inviable y el piso de [259] se aplica sólo al máximo de la raíz. La existencia de los máximos también se sigue de la finitud de las listas posibles.

Para [74, §1](74_cortes_con_dos_leyes.md), b001930ea6dbf3a4, y su [revisión, §§1–2](revision_74.md), se puede fijar $\nu\ge\max(1,P)$ y ampliar la ventana determinista para cubrir los tiempos de longitud hasta $\ell^{P+1}$ y sus redondeos. Se fija allí la pérdida $\zeta$ independientemente de la fracción libre $\eta$ de [262]. Basta la intersección de los sucesos para los dos tipos de Poisson, válida con los mismos relojes. Las estimaciones se refieren a todas las bandas consecutivas desde altura uno, a puntas reales y a todos los apoyos en el rango prefijado. No requieren el tamaño mínimo ni la razón entre alturas de [74, §§2–4].

En una franja de altura $h_j$, escribo $\theta_j=s_*$ o $t_*$ y $f_j=g$ o $a$ según el tipo. Para duración efectiva $V_j\ge0$, [74, (1)] permite descartar la penalización y deja como cota superior
$$
 h_j f_j(\theta_j)+b_*(V_j-h_j\theta_j)
       +C\ell^{1/2+\zeta}h_j^{1/3}.
$$
Sólo la referencia $\theta_j$ debe ser comparable con $\ell$. Como $\sum_jh_j\theta_j=m(\alpha s_*+\eta t_*)=m\ell$, desaparece exactamente el término lineal al sumar con el apoyo común. Para la cota inferior los cortes acumulados de $h_j\theta_j$ caben en la raíz, y [74, (3)] garantiza viabilidad y la misma magnitud de error en cada franja. En los casos puros se toma $\theta_1=\ell$ y el apoyo de esa ley. Tras sumar, $\sum_jh_j^{1/3}\le J^{2/3}m^{1/3}$ por concavidad. El error del libre de la raíz en [74, (3)] cabe en el mismo total porque $J\ge1$. La resta y división por $m$ dan (1), incluido $m=1$.

Este razonamiento es determinista en el suceso simultáneo. Cubre los $2^m$ conjuntos $U$ y cualquier selección posterior de cortes sin condicionar en su optimalidad. No exige independencia de las franjas después de la selección.

## 3. Primera media y alcance de la precisión

Sea $R_{m,U}$ el paréntesis de (1). Su mínimo está acotado inferiormente por $\ell^{1/2-2P/3}$. El conteo total $X$ sobre la ventana ampliada tiene $\|X\|_2\le C\ell^Q$ para algún $Q\ge0$ fijo. Por el piso, $0\le D_U\le X$ siempre. Además $v$ está acotado por [114, (2)], o directamente por integración de $|v'(s)|=O(s^{-2})$ casi por doquier a partir de [115, (2)]. Así, incluso en el fallo, el máximo del cociente está acotado por $C(1+X)\ell^{2P/3-1/2}$. Es medible porque hay finitos índices y subconjuntos en cada ventana, y al trasladar temporalmente la raíz de longitud fija la palabra sólo cambia al cruzar marcas en sus puntas. Se incluyen los valores en los puntos de cambio.

Tomando potencia de excepción $A'>\max(A,2Q+4P/3+2)$, Cauchy–Schwarz da en el fallo un aporte $O(\ell^{Q+2P/3-1/2-A'/2})$ a la media del máximo. En el acierto basta la cota simultánea. Se justifica la afirmación para elecciones medibles con el denominador dentro del cociente, sin multiplicar medias de factores dependientes.

Si $m/J\ge\ell^{9/2+\delta}$, la parte aleatoria del paréntesis es a lo sumo $\ell^{-5/2-2\delta/3}$. Basta elegir la pérdida menor que $\min(1/2,2\delta/3)$ para el error absoluto $o(\ell^{-5/2})$. La interpretación como equivalente de la corrección exige además que el error sea pequeño frente a $\alpha\eta\ell^{-5/2}$. Esto se cumple para fracciones en compactos interiores en ese rango. El término identificado mide la diferencia frente a pagar $\alpha v(\ell)$ y deja abierto el coeficiente de orden $5/2$ de la propia forma homogénea.
