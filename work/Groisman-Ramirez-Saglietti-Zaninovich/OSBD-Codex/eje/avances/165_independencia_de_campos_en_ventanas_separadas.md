# Independencia asintótica de campos en ventanas separadas

**13 de diciembre de 2026.** Consideramos varias observaciones de los mismos relojes de OSBD, con escalas de altura, direcciones y orígenes que pueden diferir. Damos una condición de separación que incluye cualesquiera exponentes distintos en el problema cerca del eje. La condición se puede satisfacer también a distancias que divergen arbitrariamente despacio en las unidades del paisaje.

## 1. Coordenadas relativas y enunciado cuantitativo

Una observación $a$ está especificada por el origen $(U_a,I_a)\in\mathbb R\times\mathbb Z$, la escala de filas $K_a$ y la duración por fila $\ell_a$, todas deterministas. Sean
$$
            T_a=K_a\ell_a,\qquad w_a=2\ell_a K_a^{2/3},
                            \qquad s_a=\sqrt{\ell_a} K_a^{1/3}.
$$
Se usa $\Phi_a(x,s)=(U_a+T_a s+w_a x,I_a+\lfloor K_a s\rfloor)$, el centro $K_a g(\ell_a)(t-s)+b_{\ell_a}w_a(y-x)$ de [59, (1)] y el divisor $s_a$ para el campo reiniciado $B_a^G$. El subíndice $a$ indica la observación y se suprime la perturbación de las puntas en la notación. Se admiten las de [87, §1] con $B_0$ fijo y centro nominal. Denotamos por $\mathcal H_a$ las visitas completas de [58, (1)] con su propio centro, la misma traslación y sus tiempos sin perturbar. Todos los campos usan una única familia original de procesos de Poisson independientes de tasa uno.

Para $a,b$ ordenados definimos
$$
 \begin{split}
    r&=K_b/K_a,\quad d=(I_b-I_a)/K_a,\\
    e&=(U_b-U_a-\ell_a(I_b-I_a))/w_a,\qquad
    v=K_b(\ell_b-\ell_a)/w_a,\\
    p&=w_b/w_a=r^{2/3}+2v r^{-1/3}K_a^{-1/3},\\
    D_{ab}&=\max(r,r^{-1},|d|,|e|,|v|).
 \end{split}                                                       \tag{1}
$$

Fijado $\nu\ge1$ existe $\rho>0$ con la siguiente propiedad. Sea $R\to\infty$, y considérense $1\le m\le R$ observaciones, con
$$
       K_a\le\ell_a^\nu,\qquad R\le\min_a K_a^\rho,\qquad
               D_{ab}\ge R^{50}\quad(a\ne b).                     \tag{2}
$$
Entonces hay un acoplamiento de la familia de relojes con $m$ directed landscapes **independientes** $\mathcal L_a$, tal que con probabilidad al menos $1-C_{\nu,B_0}R^{-99}$,
$$
      \max_{1\le a\le m}\sup_{\mathcal D_R}
        \max\{|\mathcal H_a-\mathcal L_a|,
                 \sup_G |B_a^G-\mathcal L_a|\}\le R^{-5}.          \tag{3}
$$
Se incluyen todas las perturbaciones indicadas, la elección de perfiles entre la semilla y el plano según los relojes y los dos redondeos de tiempo. Se admite que en $B_a^G$ las unidades sean las $\tau_a,\sigma_a$ de [87, §1] con el mismo $B_0$, cambiando también el factor $w_a$ de su centro por $\tau_a$. Las cantidades (1) y los tubos se siguen calculando con las unidades nominales.

## 2. Intersección de los tubos

Tomamos $\rho$ como en [164], disminuyéndolo en caso necesario, de modo que $K_a\ge R^{1000}$ y $K_a^\epsilon\ge R^{100}$ para el exponente de [87] en todas las observaciones. Ordenamos por $K_a$ creciente, desempatando de forma determinista, y usamos los tubos $\mathcal T_a$ de [164, (1)], trasladados a los respectivos orígenes. Para $b$ anterior a $a$ la proyección en filas de $\mathcal T_a\cap\mathcal T_b$ cabe dentro de un intervalo de a lo sumo $q_a=\lceil K_a R^{-30}\rceil$ filas.

En efecto en (1) tenemos $r\le1$. Para $r\le R^{-40}$ basta la longitud del tubo anterior, que usa a lo sumo $10K_b R+1$ filas. En otro caso, si hay una fila común $n$ en la que se tocan los intervalos de tiempo de los tubos, con $z=(n-I_b)/K_b$ se tiene
$$
                   |d|\le10R,\quad |z|\le5R,\quad
                              |e+v z|\le2R^4(1+p).
$$
La última desigualdad compara los tiempos de los ejes de los dos tubos a nivel $n$. Si $|v|\le R^{40}$, por (1) se tiene $p\le2$ para $R$ grande y $|e|\le 6R^4+5R^{41}$. Contradice (2). Para $|v|>R^{40}$, las filas posibles se encuentran en un intervalo que contiene a lo sumo
$$
        1+\frac{4K_b R^4(1+p)}{|v|}
          \ \le\ 1+8 K_b R^4
              (R^{-40}+r^{-1/3}K_a^{-1/3})\ \le\ q_a
$$
enteros. Esto prueba la afirmación sin acotar por separado el cociente de las duraciones por fila.

## 3. Construcción simultánea

En la observación $a$ conservamos los relojes originales en el conjunto determinista
$$
                   \mathcal T_a\ \setminus\
                     \bigcup_{b\ {\rm anterior\ a}\ a} \mathcal T_b .
$$
En el complemento tomamos una familia nueva de relojes, independiente de la original y de todas las demás familias nuevas. Al unir las restricciones de cada observación se obtiene una familia de relojes de Poisson independientes en todas las filas y tiempos por independencia de las restricciones disjuntas. Y las familias así construidas para las $m$ observaciones son mutuamente independientes, porque los conjuntos originales conservados son disjuntos. Esta afirmación se refiere a los datos completos de los relojes antes de escoger cualquier perfil.

Por §2 en el tubo de $a$ sólo se han sustituido relojes en a lo sumo $m-1\le R$ intervalos de a lo sumo $q_a$ filas cada uno. Aplicamos (2) de [164] entre la familia de $a$ y la original, simultáneamente por unión en $a$. Para cada familia construida se aplica [87, (1)] con radio $K_a^\epsilon$. Usamos leyes condicionales de los paisajes dadas las familias, con aleatoriedad auxiliar independiente. Así se preserva la independencia de los paisajes. Dado que $R^{-6}+K_a^{-4\epsilon}\le R^{-5}$ para $R$ grande y se pagan a lo sumo $2m$ fallos de probabilidad $\le C R^{-100}$, se obtiene (3).

## 4. Consecuencias en el límite

Para cualquier lista finita fija basta que todos los $K_a,\ell_a$ tiendan a infinito con $K_a\le\ell_a^\nu$ y que $D_{ab}\to\infty$ para cada par ordenado distinto. Se puede elegir $R$ en (2) tendiendo a infinito tan despacio como sea necesario. Se obtiene convergencia conjunta localmente uniforme en probabilidad en un acoplamiento con paisajes independientes, uno por observación y simultáneamente para todos los perfiles en cada una. En una sucesión, se usan los mismos paisajes en todos los índices realizando los relojes condicionalmente a ellos a partir de cada acoplamiento. Los espacios de configuraciones y de funciones continuas son borelianos estándar como en [58, §3]. Se conserva en cada índice la ley común de **una sola** familia de relojes para las observaciones que se comparan.

También se pueden usar determinísticamente $\tau_a\sim w_a$, $\sigma_a\sim s_a$ en las alturas reiniciadas. Se aplica (3) con unidades exactas y se reemplazan $x,y$ por $\tau_a x/w_a,\tau_a y/w_a$ antes de multiplicar el valor centrado por $s_a/\sigma_a$. Es el cambio exacto para el centro nominal y los tiempos físicos. Se conservan los redondeos y las perturbaciones. Por continuidad de los paisajes en compactos agrandados resulta la conclusión cualitativa. Como en [59, §1], las interpolaciones multilineales en mallas deterministas de paso tendiente a cero con la convención de cero en los vértices inválidos o no finitos convergen conjuntamente en ley para la topología uniforme sobre compactos, incluso con selección medible de perfiles según los relojes.

Por ejemplo, para un tiempo $T$ común y $K_a=T^{\alpha_a+o(1)}$ con exponentes fijos distintos $0<\alpha_a<1$ se cumplen (2) para algún $R=T^\delta$, $\delta>0$ fijo, cualesquiera sean los orígenes deterministas. En efecto las razones de escalas o sus inversas crecen como potencias y el grado $\nu$ se puede elegir común para toda la lista. A alturas enteras $K_a=k_a$ y $\ell_a=T/k_a$, desde la misma columna inicial y en la misma familia de relojes, se obtiene en particular
$$
       \left(\frac{h_{G_a}(T,k_a)-k_a g(\ell_a)}
                             {\sqrt T\, k_a^{-1/6}}\right)_{a=1}^m
               \ \Longrightarrow\
                   {\rm TW}_{\rm GUE}^{\otimes m}.                  \tag{4}
$$
Aquí $m$ es fijo. Se usa $\Phi_a$ desde $(0,0)$ hasta $(\ell_a/w_a,1-1/k_a)$, para incluir exactamente las $k_a$ columnas y el tiempo $T$. El centro del campo es $k_a g(\ell_a)-c_{\ell_a}$, cuya diferencia normalizada con el de (4) es $O(k_a^{-1/3})$ por [57, (2)]. La ley marginal de $\mathcal L_a(0,0;0,1)$ es la de [59, (3)]. La independencia del límite no exige independencia en la selección de los $G_a$.
