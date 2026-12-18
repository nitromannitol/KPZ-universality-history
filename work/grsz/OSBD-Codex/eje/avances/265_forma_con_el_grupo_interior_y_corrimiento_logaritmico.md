# Forma con el grupo interior y corrimiento logarítmico

**14 de diciembre de 2026. Objetivo A.** Calibramos los términos individuales y de las vecinas en una franja interior de una raíz grande. Esto produce un desarrollo al orden tres con un grupo residual computable y reduce el problema de la expansión de $g_3$ solo a una única combinación de dos cantidades.

## 1. El bloque y la combinación

Tomamos $M=\lceil\ell^{120}\rceil$ filas con tiempo $M\ell$ como en [160, §1]. En esta única raíz sea $U$ un intervalo determinista de $R=\lceil\ell^{60}\rceil$ filas y márgenes $\ge M/5$. Sea $Z_i$ de [259, §1], con signo $c_i+c_{i+1}-D_{\{i,i+1\}}$. Se define
$$
 \begin{split}
      j(\ell)&=\ell^2\mathbb E_M Z_{\lfloor M/2\rfloor},\\
      T(\ell,U)&=-\frac1R\sum_{\substack{i,j\in U\\j-i\ge2}}
                         \mathbb E_M\delta(i,j\mid(i,j)),\\
      \mathcal B(\ell,U)&=\ell^{-2}(j(\ell)-J_*)-T(\ell,U).
 \end{split}                                                       \tag{1}
$$
Los intervalos abiertos en la condición indican las filas estrictamente intermedias. Las letras $j$ en el sumatorio son índices enteros. La primera línea admite indistintamente el convenio de anulación conjunta de [160] a error menor que toda potencia, por [259, §4]. Se mantiene una convención fija al hacer cuentas exactas en cada palabra.

Sea $c_0=\sqrt3/(2\pi)$, $L_*=\kappa^2c_0/9>0$ y $d_*$ la constante de [264, (2)]. Entonces uniformemente para los intervalos deterministas indicados, con las constantes de [161, §1],
$$
 \boxed{\displaystyle
        g(\ell)=g_3(\ell)+\mathcal B(\ell,U)
           -\ell^{-5/2}(L_*\log\ell+d_*+\kappa^2)
                         +O_\epsilon(\ell^{-3+\epsilon}).}          \tag{2}
$$
Las cantidades $j,T$ se evalúan por palabras. Para $\mathcal B$ por separado se requiere además $J_*$. La constante se cancela en el centro, pues $g_3+\mathcal B=a-\kappa/\ell+b_P/\ell^{3/2}-c_{\rm ind}/\ell^2+\ell^{-2}j-T$. Así se muestra un logaritmo respecto de un centro que **retiene** el grupo interior y la corrección de la pareja vecina. No se atribuye por ello este logaritmo al residuo de $g_3$ por sí solo.

## 2. Separación de contribuciones

Se admite grado de altura $P=121$ por los techos y una ventana de grado suficiente para contener la duración. En (1) de [262] la elección actual permite dividir por $\alpha=R/M$ conservando el error necesario. En efecto $J\le3$ y
$$
    \sqrt\ell\,M^{1/3}/R=O(\ell^{-39/2}),\qquad R/M=O(\ell^{-60}).
$$
Con $v=a-g$ de [260] se deduce
$$
       \frac1R\mathbb E_M D_U
           =v(\ell)-\kappa^2\ell^{-5/2}
                                   +O_\epsilon(\ell^{-3+\epsilon}). \tag{3}
$$
El efecto de liberar los tiempos de las fronteras se contabiliza aquí una sola vez. No se vuelve a sumar la cola calculada con otro corte y otra raíz en [263].

Por otro lado para cada $i\in U$, [123, §3] en $M_0=M$ da
$$
            |\mathbb E_M c_i-\kappa_{\sqrt\ell}p(\ell)|
                                                        \le 2\ell^{-30}.
$$
Se usa la estimación individual expuesta allí antes de (6), justificada en [21, §5] con el test uno a una fila con margen y [20, §2]. Sólo el cálculo por fila se transporta. Las restricciones de altura de los intervalos de [123] en sus estimaciones agregadas no se usan en $R$. El factor dos cubre el cambio de convenio por [259, §4]. Para cada par de vecinas de $U$, [144, (1)] con las dos alturas iguales a $M$ y radio $\lceil\ell^{30}\rceil$ da
$$
              \mathbb E_M Z_i=\ell^{-2}j(\ell)
                                  +O_\epsilon(\ell^{-12+\epsilon}).
$$
El término de radio es $O(\ell^{-10})$ y el de relación de alturas es $O(\ell^{-30})$ antes del factor $\ell^{-2+\epsilon}$. Hay $R-1$ pares y [160, (1)] asegura $j(\ell)=J_*+O_\epsilon(\ell^{-1/2+\epsilon})$. Así [259, (1)] da
$$
     \frac1R\mathbb E_M D_U
        =\kappa_{\sqrt\ell}p(\ell)-\ell^{-2}j(\ell)
                  + T(\ell,U)+O_\epsilon(\ell^{-12+\epsilon}).     \tag{4}
$$
Se compara (3) con (4), se usa [264, (2)] y se sustituye $c_{\rm fis}=c_{\rm ind}-J_*$. El signo de $T$ es el de su contribución a la pérdida. Esto prueba (2). $\square$

## 3. Qué queda para el coeficiente total

Por (2), [253] y [160] se tiene $T(\ell,U)=O_\epsilon(\ell^{-13/6+\epsilon})$. Para lograr $g-g_3=O_\epsilon(\ell^{-5/2+\epsilon})$ basta y es necesario el mismo orden para $T(\ell,U)$ en una elección admisible de $U$. Si fuera cierto para una, lo sería uniformemente para todas. La cota de orden $\ell^{-5/2+\epsilon}$ no resuelve por sí sola la pregunta del coeficiente. Para un límite finito de $\ell^{5/2}(g-g_3)$ el criterio equivalente es la existencia de un límite finito de
$$
      \sqrt\ell(j(\ell)-J_*)-\ell^{5/2}T(\ell,U)-L_*\log\ell .       \tag{5}
$$
Al límite de (5) habría que restar $d_*+\kappa^2$. Estas equivalencias identifican las cancelaciones requeridas y no son estimaciones independientes del grupo desconocido.

## 4. Los centros que retienen los grupos

Sea $g_{\rm int}=g_3+\mathcal B(\ell,U)$, y $g_{\rm corr}$ el resultado de sustraerle el término explícito de cinco medios de (2). En ambos casos usamos
$$
                 \widehat b=1+\ell^{-1/2}+\kappa\ell^{-2}.
$$
Por [115, (2)] su error en apoyo es $O_\epsilon(\ell^{-5/2+\epsilon})$. Con $g_{\rm corr}$ se llega a $\nu<21/4$, $a<21/25$, en altura y en ambas cartas. En efecto el término de valor en unidades de fluctuación cuesta $O_\epsilon(K^{2/3}\ell^{-7/2+\epsilon})$ y el de pendiente $O_\epsilon(K^{1/3}\ell^{-2+\epsilon})$ sobre un compacto. Para el segundo basta $\nu<6$. Se aplican los mismos traslados y redondeos que en [260, §3], con los perfiles entre semilla y plano, los dos campos en el mismo acoplamiento y reflexión en los cortes físicos.

En cambio para $g_{\rm int}$ la ventana puntual se identifica en todo grado fijo. Ponemos
$$
                      z_k=k\,\ell^{-9/2}(\log\ell)^{3/2},
           \qquad \ell=t/k,\qquad k,\ell\to\infty .
$$
Si $z_k\to z\in[0,\infty)$, la altura de [75] centrada con $k g_{\rm int}$ y dividida por $\sqrt\ell\, k^{1/3}$ converge a $\mathrm{TW}_{\rm GUE}-L_* z^{2/3}$. Si $z_k\to\infty$ y $k\le\ell^\nu$ con $\nu$ fijo, converge a $-\infty$ en probabilidad. En efecto (2) implica
$$
       \frac{k^{2/3}}{\sqrt\ell}(g-g_{\rm int})
                             =-L_* z_k^{2/3}(1+o(1)).
$$
Por [75] la altura con centro exacto permanece ajustada. Esto también da la necesidad de $z_k\to0$ para el límite sin corrimiento con este centro dentro de los grados fijos, extrayendo subsucesiones.

Para el campo con $z_K\to z<\infty$ se añade $-L_*z^{2/3}(t-s)$ a cada paisaje de [260, §3]. El costo del apoyo tiende a cero para esos $K$. El uso de $j-i$ avances en los cortes físicos produce la misma deriva de valor, pues $(j-i)/K\to t-s$ uniformemente en compactos. Si $z_K\to\infty$ en grado fijo, se tiene divergencia a $-\infty$ al menos en la caja con $(x,s;y,t)=(0,0;0,1)$ en la primera carta. En la segunda carta en esa caja los errores de redondeo de los índices canónicos son acotados y la conclusión es la misma. Estas afirmaciones usan un centro que ya contiene $\mathcal B$. La ventana de $g_3$ solo no se obtiene de este argumento.
