# Revisión adversarial de [385] · Cortes casi óptimos simultáneos

**15 de diciembre de 2026. Dictamen favorable.** Revisé [385, §§1–4](385_cortes_casi_optimos_simultaneos_por_dos_horizontes.md) `3eba4c4c3c0e254f08215e09411c4c75c919748f0ec62e358b633dddd22fbfce`. Considero probadas (2) y la finitud casi segura a tolerancia cero, también para el máximo restringido indicado en §1. Verifiqué la precisión incorporada en §2 sobre la **ley conjunta** del horizonte en los dos parámetros. No encuentro una brecha pendiente.

La variable de (2) busca a la vez sobre todos los pares de la caja, incluidos empates y puntos de frontera. La malla, su paso y los parámetros son deterministas. Es una estimación bajo la ley del paisaje. Los conteos a tolerancia positiva se controlan por escala. De la conclusión casi segura no se deduce aquí un control de todos los momentos del cardinal límite.

## 1. Fuentes, orientación y dependencia

Escribo $K_1(p,z)=F_p(z)$ y $K_2(p,z)=G_p(z)$. En la [proposición 14.1 de Dauvergne y Virág, v4, p. 108](https://arxiv.org/pdf/2104.08210v4#page=108) la segunda simetría de (14.1) es para la función completa. Así $K_2(p,z)$ tiene la ley de $\mathcal L(p,-1;z,-1/2)$, que por traslación temporal es la de $K_1(p,z)$. La igualdad mantiene el sentido creciente de $z$. La independencia viene de los dos intervalos temporales disjuntos en interiores. Tanto esta propiedad como la composición simultánea y la estacionariedad están en [Dauvergne, Ortmann y Virág, v7, definición 10.1 y lema 10.2, pp. 53–54](https://arxiv.org/pdf/1812.00309v7#page=54).

Se pueden sortear dos horizontes independientes entre sí e independientes conjuntamente del paisaje. Para cada mitad se usan dos coordenadas de **un mismo** horizonte. El [teorema 2.1 de Busani, Seppäläinen y Sorensen, v8, p. 7](https://arxiv.org/pdf/2203.13242v8#page=7) da la invariancia conjunta al evolucionar cada pareja con su misma lámina y reanclar por separado. Para este uso basta la ley de una lámina a tiempo $1/2$, ya que la acción es función de la lámina y de la entrada. La [ecuación (D.1), definición D.1 y observación D.2, p. 63](https://arxiv.org/pdf/2203.13242v8#page=63) dan (3) y las dos marginales. Las derivas de los conductores son el doble de los parámetros, la varianza es dos y se resta del máximo corrido su valor en cero. Es una representación de la ley de las salidas reancladas. No identifica su ley condicional dados los orígenes óptimos o las láminas.

Para los momentos de la parábola comprobé [289, (2)](289_leyes_limites_y_equilibrio_en_las_unidades_del_reloj.md) `9b4c417df89128ae` y su aplicación a la referencia por [290, §3](290_identificacion_del_paisaje_con_reloj_a_radio_finito.md) `4fbb368284592d60`. A duración $1/2$ la lámina tiene escala $2^{-1/3}$ y se cubren los intervalos unitarios por una cantidad absoluta de cajas en sus unidades. Para cada $q$ la norma del supremo de $|K_i(p,z)+2(p-z)^2|$ sobre cualquier producto de intervalos unitarios es uniforme. El régimen testigo de [290, §3] precede al paso de identificación de [290, §4].

La desigualdad de cuatro puntos se sigue por la vía de [360, (1)–(2)](360_teorema_de_semilla_unificado_con_la_auditoria_interior.md) `b4cedc222cc6b988`, a dirección interior fija y con la identificación precisada por [376, §4](376_identificacion_con_parabolas_truncadas_y_puntos_repetidos.md) `89ecd94953beeeac`. En los extremos racionales fijados, con probabilidad tendiente a uno hay acceso y el piso es inactivo. Los caminos cruzados se encuentran por los avances unitarios sin marcas simultáneas en distintas filas. El intercambio después del encuentro conserva la suma de premios y el centro se cancela por usar los índices efectivos. Se pasa la desigualdad cerrada al límite, se intersecta sobre racionales y se usa continuidad. También comprobé la desigualdad directamente en [Dauvergne, Ortmann y Virág, v7, lema 9.1, p. 46](https://arxiv.org/pdf/1812.00309v7#page=46), aplicable por la definición 10.1.I a ambas láminas. Por tanto este paso puede prescindir de la identificación de OSBD. Ninguna de las dos vías requiere una tasa de aproximación del campo.

## 2. Orígenes de las entradas y signos de (4) y (5)

Para una marginal inicial de deriva $b=\pm D$ en el destino $z_0$ la parte determinista satisface
$$
 bp-2(p-z_0)^2=bz_0+b^2/8-2(p-z_0-b/4)^2 .
$$
El centro es $p_0=z_0+b/4$. En la celda $p_0+[k,k+1]$, la variación del browniano **centrado** desde $p_0$ tiene norma $q$ a lo sumo $C_q\sqrt{1+|k|}$ y el error de la lámina más el del centro tienen norma $O_q(1)$. Comparar con $p_0$ frente a la pérdida $2(|k|-1)^2$ para $|k|\ge2$ da costo $C_q |k|^{-3q/2}$. La suma desde $|k|\ge D/8-1$ es $O_q(D^{1-3q/2})$. Se consigue cualquier orden de fallo, independientemente de la posición del centro. Casi seguramente los máximos existen a la vez en todo el compacto de destinos, cubriendo éste por finitos intervalos unitarios y aplicando la misma sumabilidad en las colas para cada $D,R$ fijo.

Para la deriva positiva se toma $z_0=-R-4$ y para la negativa $z_0=R+4$. Basta $D/8>2R+4$, por ejemplo $C_0=64$. Hay cuatro pruebas en total. Si $p_+$ es un ganador alto en el destino izquierdo, ningún $p<p_+$ puede superarlo después, pues la diferencia de premios a favor de $p_+$ es no decreciente en el destino. Hay entonces un ganador alto a derecha de $R$ para cada destino. Simétricamente hay un ganador bajo a izquierda de $-R$. No se requiere unicidad ni elección medible de toda una familia.

Sea $\Delta K(p)=K_i(p,w)-K_i(p,v)$ para $v<w$. Por cuatro puntos es no decreciente en $p$. Para ganadores $p_-(w)$ bajo y $p_+(v)$ alto elegidos como antes,
$$
 L_i(w)-L_i(v)\le\Delta K(p_-(w))\le\Delta K(p)
 \le\Delta K(p_+(v))\le U_i(w)-U_i(v)
 \qquad (|p|\le R).
$$
Al sumar resulta (4). Para $v\le z$ se tiene $U(v)-U(z)\le H(v)-H(z)$. Para $w\ge z$ se tiene $L(w)-L(z)\le H(w)-H(z)$. Ambos últimos incrementos cuestan a lo sumo $a\sqrt h$ por (1), incluso si el máximo sólo se toma sobre $[-R-4,R+4]$. Esto da (5). La existencia de los testigos de (1) y (5) es medible por continuidad y optimización en compactos. Al contar (5) se descarta el evento de éxito de (4) antes de pasar a la representación browniana.

## 3. Eliminar el pasado sin perder el factor de barrera

Pongo $s_0=t-2r$, $s=t-r$, $A=C_i-B_i$, $M(v)=\sup_{b\le v}A(b)$. Para $A^*(b)=A(b)+(\gamma-2D)(b-s_0)$, defino $M^*(v)$ con el supremo en $[s_0,v]$. Si $s_0\le v<w\le t$, se cumple
$$
 \sup_{[v,w]} A^*\ge\sup_{[v,w]} A+(\gamma-2D)(v-s_0),
 \qquad M^*(v)\le M(v)+(\gamma-2D)(v-s_0).
$$
Tomando la parte positiva de la diferencia resulta $M^*(w)-M^*(v)\ge M(w)-M(v)$. Al sumar $B_i$ se mantiene el sentido. En consecuencia la prueba mirando hacia la izquierda se relaja. La construcción local se entiende reanclada, por ejemplo usando $B_i(v)-B_i(s_0)+M^*(v)-M^*(s_0)$. Todas las diferencias dependen sólo de incrementos dentro del bloque.

En $s$ queda $Q_r=M^*(s)-A^*(s)$, independiente de los incrementos posteriores de ambos conductores. Por inversión de los incrementos en la primera mitad tiene la ley del máximo en $[0,r]$ de $2W(v)-\gamma v$ para $W$ browniano estándar. Recalculé la reflexión inclinando la ley sin deriva por $\exp(-\gamma X_r/4-\gamma^2r/8)$ con $X=2W$. La medida terminal sin deriva restringida al evento de máximo menor que $x>0$, sin normalizar, tiene en $y<x$ densidad igual a la diferencia de las gaussianas de varianza $4r$ evaluadas en $y$ y $2x-y$. La integración con ese factor da exactamente la fórmula de §3, continua y nula en cero. Al derivar, para $b=(\gamma r-x)/(2\sqrt r)$,
$$
 f_{Q_r}(x)=e^{-\gamma x/2}
     \left(r^{-1/2}\phi_0(b)+\frac{\gamma}{2}\Phi_0(b)\right)
 \le (1+\sqrt{2/\pi})\frac{\gamma}{2}e^{-\gamma x/2}.
$$
El último paso usa $\gamma\sqrt r\ge1$. La exponencial de la derecha sin el factor constante es la densidad del máximo de pasado infinito, tomando el límite de tiempo a $\gamma$ fijo. Esto explica el aumento de deriva cuando $D\sqrt r$ es pequeño.

La variable que se reemplaza es precisamente el desnivel $Q_r$. Para $0\le u\le r$,
$$
 U_i^*(s+u)-U_i^*(s)
  = B_i(s+u)-B_i(s)
     +\left[\sup_{0\le v\le u}\{A^*(s+v)-A^*(s)\}-Q_r\right]_+ .
$$
Por independencia con el futuro, la comparación de densidades se transmite a la ley de todo este camino de incrementos. El desnivel de pasado infinito es independiente de los incrementos futuros por la misma disjunción de intervalos. Al usarlo se obtiene la segunda coordenada de (D.1) de parámetros $-D/2,(\gamma-D)/2$, reanclada en $s$. Las derivas son estrictamente ordenadas y no tienen por qué ser opuestas. La marginal tiene varianza dos y deriva $\gamma-D$. La dominación conjunta para las dos mitades usa el cuadrado de la constante por independencia.

Al invertir la suma en la última mitad, la ley dominante tiene varianza cuatro y deriva $-2(\gamma-D)$. En la rama derecha la suma de los dos $B_i$ tiene deriva $-2D$ y la misma varianza. En general, para deriva $-\eta\le0$ la densidad del máximo a tiempo $r$ está acotada por $(2\pi r)^{-1/2}+\eta/2$ por la fórmula anterior. Integrar desde cero prueba (6) en ambas ramas, también a $u=0$, ya que $\gamma\le 2D+r^{-1/2}$.

## 4. Independencia y suma de las listas

Fijo una lista de un color antes de observar las curvas. El hueco $g_i=t_{i+1}-t_i-h$ es al menos $h$ y los bloques que entran en él usan $r_i+2r_i\le3g_i/4$. Los bloques exteriores caben porque $t_i\ge -R-h$, $t_i+h\le R+h$, $h\le1$. Son disjuntos en interiores entre sí y de todas las celdas **de la lista**. Basta en la celda $I_i$ la variable
$$
 Z_i=h^{-1/2}\sum_{k=1}^2
         (2\operatorname{osc}_{I_i}B_k+\operatorname{osc}_{I_i}C_k).
$$
El incremento de un máximo corrido no supera la oscilación local de su argumento. Por ello esta variable cubre las oscilaciones de $L,U$ en unidades $\sqrt h$ y tiene segunda norma $\le C(1+D\sqrt h)$. Usa sólo los incrementos en esa celda.

Si hay un testigo $z\in I_i$ de (5), para el lado izquierdo basta observar que
$$
 \sum_k(U_k^*(v)-U_k^*(t_i))
 \le U(v)-U(t_i)\le U(v)-U(z)+Z_i\sqrt h .
$$
A la derecha se usa $L(w)-L(t_i+h)\le L(w)-L(z)+Z_i\sqrt h$. Así, al condicionar sólo en los incrementos de los cuatro conductores en las celdas indicadas, los umbrales quedan fijos y todas las pruebas locales en los bloques laterales son independientes. Los dos bloques de un hueco emplean conductores comunes pero en intervalos disjuntos. No se condiciona en que las celdas hayan sido elegibles.

Por cada celda el producto condicional cuesta a lo sumo
$$
 C h(a+Z_i)^2 D^2 (r_{i-1}r_i)^{-1/2}.
$$
Si $D\sqrt h\le1$, se integra usando independencia de los $Z_i$ y $\mathbb E(a+Z_i)^2\le C(1+a)^2$. Cada radio interior aparece dos veces y los extremos valen uno, lo que da (7). Si $D\sqrt h>1$ basta que la constante de (7) sea al menos uno.

Escribo $T_h=\log(2/h)$ y $A=(1+a)^2D^2$. Se cuentan $O(R/h)$ opciones iniciales. Fijada una posición, sumar los inversos de radio sobre las siguientes separaciones da a lo sumo
$$
 C R/h+(4/h)\sum_{1\le k\le 4/h}1/k
          \le C h^{-1}(R+T_h).
$$
En el momento de orden $m$ de cada color el costo con $j$ índices distintos es por tanto a lo sumo $C_m A^j R(R+T_h)^{j-1}$, incluyendo sus multiplicidades. Como $R,A\ge1$ y $T_h\ge\log 2$, la suma está acotada por $C_m(AR)^m T_h^{m-1}$. La triangular combina los colores. Para $m=1$ no hay suma de separaciones. Se verifican ambas líneas de (8).

## 5. Primera deriva válida y Fatou

Sobre el mismo paisaje se pueden añadir las entradas auxiliares para los numerables $D_l$ en un producto independiente. No se necesita independencia de los éxitos para diferentes $l$. El primer éxito $I$ es finito casi seguramente por las probabilidades de fallo que tienden a cero. Para $l>0$, $\{I=l\}$ implica fallo en $l-1$. Con los momentos **incondicionales** de (8), Hölder y la triangular dan
$$
 \|\mathcal N\|_m\le C_{m,b} R(1+a)^2 T_h^{1-1/(2m)}
       \left(D_0^2+\sum_{l\ge1}D_l^2 D_{l-1}^{-b/(2m)}\right).
$$
El paréntesis es $O_{m,b}(R^2)$ si $b>4m$. Se obtiene (2), absorbiendo la diferencia de exponentes de $T_h$ mediante su piso positivo. Esto evita usar la ley browniana condicionada en la primera deriva válida.

Para $a=0$ y cada $D_l$ fijo, con las mismas salidas para todas las mallas, el conjunto de puntos de (5) es cerrado e independiente de $h$. Fatou y la primera línea de (8) dan $\mathbb E\liminf_n N_{D_l}(2^{-n})\le C R D_l^2$. Para cada familia finita de puntos distintos del conjunto, toda malla de paso menor que su separación mínima necesita al menos ese número de celdas. Los bordes cerrados sólo pueden aumentar el conteo. Así la finitud del límite inferior implica la del conjunto sin necesitar mallas anidadas ni una selección medible de los testigos. Se intersecta sobre $l$ y se usa el primer éxito de (4). La conclusión involucra sólo el paisaje y por ello vale en su ley marginal.
