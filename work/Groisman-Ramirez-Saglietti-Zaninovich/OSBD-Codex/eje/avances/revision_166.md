# Revisión independiente de [166] · Observaciones cercanas y separadas

**Dictamen favorable.** Verifiqué las dos identidades de coordenadas y centros, las estimaciones uniformes y la clasificación de los límites con [64, (1)–(2)], [87, (1), (5), (8), §6] y [165, §§1–4]. No encontré una brecha en [166, (1)–(6)]. El criterio necesario y suficiente de independencia se aplica a dos campos completos con parámetros deterministas. La simultaneidad de (5) tiene un alcance diferente, pues permite además elegir observaciones secundarias en función de los relojes.

## 1. Las dos convenciones de cajas

Escribo $n_b(s)=\lfloor K_b s\rfloor$, $\Delta=t-s$, $X=y-x$, $g_a=g(\ell_a)$ y $b_a=b_{\ell_a}$, análogamente para la segunda observación. Por [165, (1)],
$$
 K_a(d+rs)=I_b-I_a+K_b s,\qquad
 w_a e=U_b-U_a-\ell_a(I_b-I_a),\qquad
 w_a v=K_b(\ell_b-\ell_a).
$$
La primera igualdad da la identidad exacta de filas después de tomar parte entera, también en tiempos negativos o en un salto de la parte entera. En OSBD, usando $w_a p=w_b$,
$$
 U_a+T_a(d+rs)+w_a(e+px+vs)=U_b+T_b s+w_b x.
$$
Ambas columnas extremas están incluidas en las dos cajas. Para el mismo perfil efectivo, marcas admitidas y perturbaciones físicas de las puntas, el crudo es idéntico. El centro de $a$ en la imagen menos el centro de $b$ es
$$
 K_b\Delta\big(g_a-g_b+b_a(\ell_b-\ell_a)\big)
                         +w_b(b_a-b_b)X .
$$
Es esta diferencia la que se **suma** al pasar de $B_a^G$ a $B_b^G$ con el correspondiente cambio de divisor. Quedan (2)–(3). No hay término adicional por la columna inicial porque ambos centros usan la longitud nominal en filas de [59, (1)].

En las visitas de [58, (1)] trasladadas como en [164, §1], la coordenada de tiempo físico se obtiene con la fila relativa al origen. Por eso se necesita
$$
 U_a+\ell_a\big(I_b-I_a+n_b(s)\big)
       +w_a\big(e+px+v n_b(s)/K_b\big)=U_b+\ell_b n_b(s)+w_b x .
$$
La segunda coordenada de la aplicación queda $d+rs$. La caja visita exactamente $M=n_b(t)-n_b(s)$ filas en ambas observaciones, con duración física $V=M\ell_b+w_bX$. Al restar los centros $M(g_i-\ell_i b_i)+b_i V$, $i=a,b$, se obtiene la misma expresión anterior con $M$ en lugar de $K_b\Delta$. Esto confirma los dos cambios de [166, §1]. Mantener $vs$ en la posición de las visitas habría desplazado su tiempo físico en $(\ell_b-\ell_a)(K_b s-n_b(s))$, que puede superar el margen admitido de perturbación.

Como control algebraico adicional verifiqué con aritmética racional 3000 ternas de observaciones en ambas convenciones, incluyendo tiempos sobre el borde de una fila. Se usaron cubos y cuadrados de racionales para $K,\ell$, respectivamente, con orígenes de ambos signos y valores arbitrarios de forma y pendiente en los centros. Coincidieron las puntas físicas, las diferencias de centros, las inversas y las composiciones exactas.

## 2. Signos, apoyos y resto de (4)

Con $D_{ab}\le C_0$ se tiene $r\in[C_0^{-1},C_0]$, $\omega=1+2v/(rK_a^{1/3})$, $p=r^{2/3}\omega$ y $s_a/s_b=r^{-1/3}\omega^{-1/2}$. Luego $L=\min(\ell_a,\ell_b)\asymp\ell_a$ y $K_b\le C_0\ell_a^\nu$. Se admite $\gamma=1/1000<1/500$ y $H=\nu+1$ fijo en [64]. Al multiplicar (2) de esa nota por $K_b/s_b$ y (1) por $w_b/s_b$, los términos principales son, respectivamente,
$$
 \frac{4v^2 r^{-4/3}}{\sqrt\omega(1+\sqrt\omega)^2},
       \qquad \frac{4v r^{-2/3}}{1+\sqrt\omega}.
$$
El primero es no negativo como exige la concavidad de $g$. En el segundo, la orientación del cociente de pendientes da el signo de $v$ en el término principal. El resto combinado es a lo sumo
$$
 C\ell_a^{-\gamma}
       \big(1+K_b^{2/3}\ell_a^{-2H}+K_b^{1/3}\ell_a^{-H}\big)
          \le C' K_a^{-\gamma/\nu}.
$$
La sustitución de $\omega$ por uno en las tres expresiones cuesta $O_{C_0}(K_a^{-1/3})$. Queda (4) con la $\zeta$ anunciada, incluso para apoyos distintos a igual argumento, caso cubierto explícitamente por [64, (1)]. Se usaron errores absolutos, sin dividir por $v$.

En el límite, para $\Pi(z)=X^2/\Delta$, la fórmula
$$
 r^{-1/3}\Pi(\psi z)-\Pi(z)
       =v^2r^{-4/3}\Delta+2v r^{-2/3}X
$$
confirma de modo independiente las dos correcciones de (1).

## 3. Una comparación por principal

Sean $S=R^2$ y $\rho_1\le\min(\rho/2,\zeta/100,1/500)$ positivo. En [165, (2)] se cumplen $m\le S$, $S\le\min_a K_a^\rho$ y $D_{aa'}\ge S^{50}$ para cada par ordenado distinto de principales. [165, (3)] aporta simultáneamente los dos campos, error $S^{-5}$ y fallo $O(S^{-99})=O(R^{-198})$. La independencia allí procede de conservar por principal restricciones disjuntas de los relojes originales y completar cada familia con relojes independientes. Los paisajes se añaden por leyes condicionales independientes dadas esas familias. La comparación con el sistema original es conjunta antes de seleccionar los perfiles. En este uso se puede aumentar el tope a $2B_0+2$ pues $\log(2+\ell_b)\le 2\log(2+\ell_a)$ para $K_a$ grande y los redondeos tienen tamaño a lo sumo uno.

Las tres imágenes de un punto de $\mathcal D_R$ tienen coordenadas de módulo $O_{C_0}(R)$ y duración $r\Delta\ge 1/(C_0R)$, de modo que caben en $\mathcal D_S$. Los tiempos de las imágenes coinciden entre sí. La distancia espacial es a lo sumo
$$
 C\big(R|p-r^{2/3}|+|v|/K_b\big)
       \le C' R K_a^{-1/3}=o(S^{-20}),
$$
pues $K_a\ge R^{500}$. El uso de [87, (5), (8)] a radio $S$ es válido para el paisaje solo, sin requerir $S=K_a^\epsilon$. En [87, §6] el control de las mallas es simultáneo. Pidiendo la constante aleatoria acotada por $S$ se obtiene fallo $O_A(S^{-A})$ por principal, que se puede sumar sobre $m\le R$. La parábola cuesta a lo sumo $4S^3$ en $\mathcal D_S$ y el resto $O(S^{4/3}\log^2 S)$ por [87, (5)]. Para distancia espacial $\xi\le S^{-20}$ y cambio temporal cero, [87, (8)] cuesta
$$
 O\big(S\xi^{1/2}\log^{1/2}(16S/\xi)+S^2\xi\big)
       =O(S^{-9}\sqrt{\log S}+S^{-18})=o(S^{-5})
$$
uniformemente, con valor cero en $\xi=0$.

El precio de los errores de coeficientes de (4) es $O(K_a^{-\zeta}(S^3+R))=O(R^{-94})$. El de reemplazar $M/K_b$ por $\Delta$ en las visitas es $O(K_b^{-1})$, porque $|M-K_b\Delta|\le1$ y $P_{ab}$ permanece acotado. El factor $s_a/s_b$ está acotado. Todo junto da $O(S^{-5})=o(R^{-6})$ con fallo $O(R^{-100})$.

El evento suficiente sólo involucra las principales y los módulos de sus paisajes. Se puede tomar medible como en [87, §5]. No se requiere unir excepciones sobre las secundarias, ni siquiera imponerles por separado $K_b\le\ell_b^\nu$ para esta comparación. Cada evaluación secundaria se lee en la principal con su perfil y perturbaciones particulares. Se permite elegirla mediblemente después de ver los relojes. La afirmación de ley conjunta del §4, en cambio, fija la lista de parámetros de antemano.

## 4. Extracción, ley conjunta y criterio de independencia

Para un par se elige una subsucesión acotada en $D$ y convergente en los cuatro parámetros si existe una subsucesión acotada. En caso contrario $D\to\infty$. Se itera sobre la lista finita. Para la inversa afín los parámetros son
$$
 (r_{ba},d_{ba},e_{ba},v_{ba},p_{ba})
    =\left(1/r,-d/r,(vd/r-e)/p,-v/(rp),1/p\right).
$$
En el caso acotado $p\to r_{\rm lim}^{2/3}>0$. Por composición se tiene además
$$
 \begin{split}
 r_{ac}&=r_{ab}r_{bc},\qquad p_{ac}=p_{ab}p_{bc},
       \qquad d_{ac}=d_{ab}+r_{ab}d_{bc},\\
 e_{ac}&=e_{ab}+p_{ab}e_{bc}+v_{ab}d_{bc},\qquad
 v_{ac}=p_{ab}v_{bc}+v_{ab}r_{bc}.
 \end{split}
$$
Estas fórmulas son exactas para $\phi$. Al pasar al límite se obtienen las de $\psi$ poniendo $p=r^{2/3}$, y la identidad con $\Pi$ da la composición de las correcciones. Esto prueba la relación de equivalencia y que la divergencia de $D$ en un sentido implica la del otro. Para evitar ambigüedad editorial conviene conservar la distinción entre la composición exacta de $\phi$ a escala finita y la de $\psi$ en los parámetros límite.

Se puede escoger $C_0$ común a los pares acotados y hacer crecer $R$ tan lento como exijan los mínimos de $K_a^{\rho_1}$ y de $D_{aa'}^{1/100}$ entre representantes distintos. La desintegración de [165, §4] fija un mismo vector de paisajes independientes a lo largo de la subsucesión. Conserva en cada índice una sola familia original de relojes para todas las observaciones. En cualquier compacto de $U=\{s<t\}$ las imágenes para parámetros convergentes quedan eventualmente en un compacto ampliado de $U$. La continuidad de los paisajes lleva de (5) a (6) en probabilidad localmente uniforme. Cada límite transformado tiene la ley marginal de [87, (1)] por unicidad del límite de las evaluaciones y continuidad.

Las unidades equivalentes de OSBD se incorporan evaluando la versión nominal en las posiciones multiplicadas por $\tau_b/w_b$ y multiplicando la altura centrada por $s_b/\sigma_b$. Ello ajusta también el centro y deja intacta la perturbación física. La conclusión para equivalentes arbitrarios es cualitativa. Para las interpolaciones se emplea [58, §5] sobre un compacto ampliado con finitud común. El máximo error en los vértices más el módulo del límite controla la interpolación. La convención de cero en vértices inválidos no interviene en ese evento.

Si $D_{ab}\to\infty$ las dos clases son distintas y [165] da la ley producto. Si falla, una subsucesión acotada tiene límite de la forma $(\mathcal L,\mathcal U\mathcal L)$ tomando $a$ como representante. El operador es continuo en $C(U)$ para la topología uniforme en compactos. Si los dos campos fueran independientes, cada evaluación del segundo sería independiente de sí misma. En $(0,0;0,1)$ tiene ley Tracy–Widom GUE por la marginal anterior y [59, §6], no degenerada por [63, (1)] con perfiles puntuales. Se descarta el producto incluso como límite de la sucesión entera. El argumento requiere tener el primer campo completo para leer en él la segunda observación.

## 5. Origen y horizonte comunes

En este caso $v=(K_a-K_b)/(2K_a^{2/3})$, de manera que $r=1-2vK_a^{-1/3}$. Para un número entero $K_b$ de columnas el segundo extremo en [165, (4)] es $(1/(2K_b^{2/3}),1-1/K_b)$. El centro del campo allí es $K_b g_b-c_{\ell_b}$, así que para pasar a la variable puntual de [165, (4)] se resta $c_{\ell_b}/s_b=O(K_b^{-1/3})$ por [57, (2)]. Si $v\to v_0$ finito, la imagen de ese extremo tiende a $(v_0,1)$, el término lineal tiende a cero y el cuadrático a $+v_0^2$. Se obtiene exactamente la pareja de [166, §5]. Si $|v|\to\infty$, basta $D_{ab}\ge |v|$ para aplicar el caso separado.
