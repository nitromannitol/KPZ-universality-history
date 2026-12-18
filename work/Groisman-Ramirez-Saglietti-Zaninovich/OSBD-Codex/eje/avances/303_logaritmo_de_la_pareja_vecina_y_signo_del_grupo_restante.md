# Logaritmo de la pareja vecina y grupo restante

**14 de diciembre de 2026. Objetivo A.** Damos el desarrollo de la pareja de [160] hasta el término de cinco medios inclusive. La parte logarítmica viene de un solo sentido de transición entre los dos semiejes de estados. Al combinarla con el cálculo de [264], el signo del corrimiento cambia respecto al de [265, §4] para un centro que conserva sólo las distancias de al menos dos. Queda por determinar la contribución de esas distancias.

## 1. Primera variación completa de la pareja

Usamos $x=\ell^{-1/2}$, $q=(1+x)^{-1}$ y $\delta=1/1000$. Sean $j^\pm(\ell)$ las esperanzas de las partes positiva y negativa de $Z_i$, multiplicadas por $\ell^2$, en la pareja central de la raíz de [160, §1]. Ponemos $j=j^+-j^-$ y usamos $J_*^\pm,J_*$ de [147], $\kappa$ de [114] y $d_A$ de [298]. Existen constantes finitas $B_+,B_-,B=B_+-B_-$ dadas por integrales y series convergentes tales que
$$
\boxed{\begin{aligned}
 j^+(\ell)&=J_*^+ + B_+ x + O(x^{1+1/16}),\\
 j^-(\ell)&=J_*^- + d_A\kappa^2 x\log\ell+B_- x+O(x^{1+\delta}),\\
 j(\ell)&=J_*+
       \frac{1024\kappa^2}{81\sqrt3\pi}\,x\log\ell
                       + Bx +O(x^{1+\delta}).
\end{aligned}}                                                   \tag{1}
$$
Los signos son los de $Z_i=c_i+c_{i+1}-D_{\{i,i+1\}}$ de [259]. En particular decrece la media reescalada de la parte negativa respecto de su límite al entrar desde $x=0$. Esta es una comparación con el límite, sin afirmación de monotonía.

La primera línea es [296, (1)–(2)] y [294, (7)]. Para la segunda separamos el vértice como en [294, (7)]. Escribimos $B_-^0$ para el coeficiente de $x$ en $q^4 z^-_{0,0}$ de [296]. Para los términos restantes, antes del factor $q^4$, aplicamos [302, (5)] a cada uno de los cuatro sumandos de [299, (2)]. Indicamos la cara $U$, el umbral $r$ en $\Delta_{U,r}$ y la función $v$ a cada índice exterior $k\ge1$.
$$
\begin{array}{c|c|c|c}
 U & r & v(x,m) & v^\infty\\\hline
 A & k & {\bf1}_{\{m>0\}} b_{B,k-1}(m) &\psi_{k-1}\\
 B & k-1 & {\bf1}_{\{m>0\}} a_{A,k} &\psi_k\\
 B & k & {\bf1}_{\{m>0\}} a_{A,k-1} &\psi_{k-1}\\
 A & k-1 & q\frac{m+2}{m+1} b_{B,k}(m+1)&\psi_k
\end{array}                                                       \tag{2}
$$
La última fila proviene del cambio de índice en $\Delta_{A,k-1}(m-1)$ partiendo de $m\ge1$. El origen se incluye allí. La tabla [301, (9)] da [301, (2)–(3)] con $C_v\le C e^{-d k}$ en las cuatro filas, también después del desplazamiento y del factor racional explícito. Es legítimo sumar la expansión por los costos exponenciales de [302, (5)]. Para especificar la parte lineal denotamos por $S_0$ la suma de todos los $S_{U,r}(0;v)$ de (2), y por $S_1$ la suma de los correspondientes $B_{U,r}(v)$ definidos en [302, §3]. Entonces
$$
                        B_-= B_-^0 + S_1-4 S_0.                   \tag{3}
$$
En efecto $q^4=1-4x+O(x^2)$ y $x^2\log(1/x)=O(x^{1+\delta})$. El error de transferencia $O(\ell^{-4})$ de [294, (7)] es menor. Las constantes de orden cero se identifican con $J_*^\pm$ por convergencia en [160, (1)].

Como $d_B=0$, sólo la primera y la última fila de (2) aportan a $x\log(1/x)$. El factor que multiplica $2d_A$ en ese término es
$$
           \sum_{k\ge1}\psi_k\psi_{k-1}(\alpha_k+\alpha_{k-1})
                            =\kappa^2 .                            \tag{4}
$$
En efecto fijando $T_k$ de [301, (5)] y poniendo $\psi_k(u)=1/(T_{k+1}-u T_k)$, para $u$ cerca de $g_0=G_1$ la identidad de [03, (7)] es
$$
    \sum_{k\ge1}\psi_k(u)\psi_{k-1}(u)=\frac1{z_+-u},
              \qquad z_+=(3+\sqrt5)/2 .
$$
Se sigue telescopando $T_k\psi_k(u)-T_{k-1}\psi_{k-1}(u)$ por $T_k^2-T_{k-1}T_{k+1}=1$. Como $T_k/T_{k+1}\le1$ y $g_0<1$, la serie y su derivada son uniformemente convergentes en un entorno, por crecimiento exponencial de $T_k$. La derivada de $\psi_k$ a $u=g_0$ es $\psi_k\alpha_k$ y $1/(z_+-g_0)=\kappa$. Esto da (4). Ahora $2\log(1/x)=\log\ell$ y $d_A=-1024/(81\sqrt3\pi)$, lo que demuestra (1). $\square$

## 2. Consecuencia para la forma

Tomemos la raíz, el intervalo determinista $U$ y $T(\ell,U)$ de [265, (1)]. Es el grupo interior con extremos a distancia al menos dos, incluidas las obligaciones intermedias. Ponemos
$$
       C_{\log}=\frac{2021\kappa^2}{162\sqrt3\pi}>0,\qquad
       C_{\rm par}=B-d_*-\kappa^2 ,
$$
con $d_*$ de [264]. Entonces uniformemente sobre esas elecciones deterministas
$$
 \boxed{\displaystyle
       g(\ell)=g_3(\ell)-T(\ell,U)
               +\frac{C_{\log}\log\ell+C_{\rm par}}{\ell^{5/2}}
                  +O(\ell^{-5/2-1/2000}).}                         \tag{5}
$$
Es la sustitución de (1) en [265, (2)], pues
$$
  -d_A\kappa^2-L_*=\kappa^2
        \left(\frac{1024}{81\sqrt3\pi}-\frac{\sqrt3}{18\pi}\right)
             = C_{\log}.
$$
El signo es el del aporte a la altura. Se absorbió el resto de [265] usando por ejemplo $\epsilon=1/4$. En particular la existencia de un límite finito de $\ell^{5/2}(g-g_3)$ equivale a la de un límite finito de
$$
                         \ell^{5/2}T(\ell,U)-C_{\log}\log\ell .
$$
De existir este último, se lo resta a $C_{\rm par}$. Para llegar a $O_\epsilon(\ell^{-5/2+\epsilon})$ con $g_3$ sigue faltando la cota de ese orden en $T$. La mejor cota que se usa en esta nota sigue siendo la de [265, §3], de orden $O_\epsilon(\ell^{-13/6+\epsilon})$. En particular (5) deja abierta la posible cancelación del logaritmo en el total.

## 3. Centros y ventanas

Para ambos centros
$$
        g_{\rm dist}=g_3-T(\ell,U),\qquad
        g_{\rm dist}^+=g_{\rm dist}
                     +\ell^{-5/2}(C_{\log}\log\ell+C_{\rm par})
$$
tomamos $\widehat b=1+\ell^{-1/2}+\kappa\ell^{-2}$. La cota independiente [115, (2)] del error en pendiente es $O_\epsilon(\ell^{-5/2+\epsilon})$. Se trabaja con $k,\ell\to\infty$, $\ell=t/k$ para la altura y $K,\ell\to\infty$ para el campo en grados fijos, con las convenciones de [260, §3] y [265, §4].

* Con $g_{\rm dist}^+$ la aproximación a TW GUE y al paisaje en las cartas de visitas y cortes físicos vale para $K\le\ell^\nu$ con $\nu<18003/4000$ y lo mismo para $k$, en particular para $a<18003/22003$. En efecto el costo de valor es $O(K^{2/3}\ell^{-3-1/2000})$ y el de pendiente $O_\epsilon(K^{1/3}\ell^{-2+\epsilon})$ en compactos. Se mantienen los perfiles entre semilla y plano y el acoplamiento simultáneo. Este centro sustituye la pareja de la raíz por su expansión, con el costo de precisión de (1).
* Con $g_{\rm dist}$ sea $z_k=k\ell^{-9/2}(\log\ell)^{3/2}$. Para $z_k\to z<\infty$ el límite puntual es $\mathrm{TW}_{\rm GUE}+ C_{\log}z^{2/3}$. Para $z_k\to\infty$ en grado fijo se tiene divergencia a $+\infty$ en probabilidad. En efecto el cambio normalizado de centro vale $C_{\log} z_k^{2/3}(1+o(1))$ y se usa el ajuste con centro exacto de [75]. El mismo cálculo en el campo si $z_K\to z<\infty$ suma $C_{\log}z^{2/3}(t-s)$ a los paisajes correspondientes, con la reflexión de [260, §3] en la carta física. El error de pendiente tiende a cero en ese rango y los avances en la segunda carta divididos por $K$ convergen uniformemente a $t-s$ sobre compactos. Para $z_K\to\infty$ en grado fijo hay divergencia a $+\infty$ ya en la caja con $x=y=s=0,t=1$ en ambas cartas por el mismo redondeo de [265, §4].

La segunda conclusión determina el umbral sin corrimiento para el centro que conserva $T$. El centro de [265, §4] conservaba además la pareja exacta y tenía corrimiento de signo opuesto.
