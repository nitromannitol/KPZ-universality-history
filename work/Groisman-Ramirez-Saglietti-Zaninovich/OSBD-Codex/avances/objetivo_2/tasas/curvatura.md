# La curvatura y el coeficiente cúbico son localmente Hölder

Tomamos $r$ en un compacto de $I_*$ con las ampliaciones necesarias. Usamos (CU), como en el tomo I, o su demostración separada del tomo III. Por [PerfilPotencia](perfil.md) sea $0<a\le1/6$ un exponente común de las tasas de invariancia y de continuidad de $\chi$. Existe $a_1>0$ tal que
$$
 \begin{aligned}
       |v''(r)-v''(s)|+|\chi(r)-\chi(s)| &\le C|r-s|^{a_1},\\
       |g''(c)-g''(d)| &\le C|c-d|^{a_1}
 \end{aligned}
 \tag{CurvaturaPotencia}
$$
para $c,d$ correspondientes al mismo compacto de pendientes. En particular el coeficiente $\chi^2 v''/24$ y las dos constantes $\sigma,\tau$ del paisaje son localmente Hölder, como funciones de pendiente o de dirección.

En [curvatura §§1–2](../curvatura.md) tomamos $\rho=r$ y ahora $L=\lceil n^{a/64}\rceil$. Usamos exactamente el premio afín centrado desde un origen en $[-nL,nL]$ a altura normalizada por $\sqrt n$ y tiempo $n^{3/2}$, con piso $-L$. La aproximación por la entrada browniana de varianza $\chi(r)$ con deriva $-z$, $|z|\le1$, da la función $f_{r,n}$ de aquella nota. Se tiene con $c=v'(r)$
$$
 \begin{aligned}
 q_{r,n}(z)&=n[v(r+z/\sqrt n)-v(r)-cz/\sqrt n],\\
 \|f_{r,n}-q_{r,n}\|_\infty&\le C n^{-a/3},\qquad
                 \|f_{r,n}'''\|_\infty\le C n^{5a/128}.
 \end{aligned}
 \tag{EntradaPotencia}
$$
Para la primera estimación repasamos los costos. El corrimiento de la fila por redondeo cuesta $1/n$. El recorte de orígenes y el piso cuestan $C_pL^{-p}$ a cada orden fijo por (Media) y las cotas de aquella prueba, que usan los precios $r\pm5/\sqrt n$ y las colas de las sumas espaciales. Para cambiar la entrada de pendiente $r+z/\sqrt n$ a gaussiana en radio $L$ se aplica (PerfilPotencia) con radio uno y tamaño $nL$, después de restar el valor del máximo recortado con sólo la deriva y truncar la diferencia en módulo a $L^2$. Se paga $C L^2(nL)^{-a}$ más $C_pL^{-p}$ para retirar el truncamiento. Pasar a $\chi(r)$ con el mismo browniano cuesta $C\sqrt L\,n^{-a/2}$ por (PerfilPotencia) y la cota inferior de $\chi$. Son suficientes para la potencia escrita. El cambio de media de los incrementos gaussianos en la malla de [curvatura §2](../curvatura.md) usa varianza $2L/\chi(r)$ para la variable lineal de la densidad. Bajo el cambio de ley el máximo recortado tiene segunda norma $O(L)$ y el tercer polinomio de Hermite sin normalizar cuesta $O(L^{3/2})$ en segunda norma. Esto da la cota de la tercera derivada.

Para $h>0$ pequeño tomamos $n=\lfloor h^{-1/(1/2+a/12)}\rfloor$. Si $h/2\le s'\le h$, entonces $z=s'\sqrt n\asymp n^{-a/12}$. Al formar la diferencia segunda centrada en cero de paso $z$ en (EntradaPotencia),
$$
 \left|\frac{v(r+s')+v(r-s')-2v(r)}{(s')^2}-f_{r,n}''(0)\right|
      \le C(n^{-a/3}z^{-2}+n^{5a/128}z)
      \le C n^{-17a/384}.
$$
Se usa una misma función $f_{r,n}$ para todos esos pasos. En particular las diferencias segundas a pasos $h,h/2$ distan a lo sumo $C h^\zeta$ con $\zeta=(17a/384)/(1/2+a/12)$. Por suma diádica se aproximan a $v''$ con ese mismo error, usando [curvatura §3](../curvatura.md) para la identificación. La variación en pendiente de la diferencia de paso $h$ es $\le2\Gamma |r-s|/h$, por la cota superior $\Gamma$ de (CU). Poner $h=|r-s|^{1/(1+\zeta)}$ da el exponente $a_1=\min(a,\zeta/(1+\zeta))$. La segunda línea se deduce de $g''(v'(r))=-1/v''(r)$ y de la cota Lipschitz de la inversa de $v'$. Para las constantes del paisaje se usa que las funciones positivas involucradas están acotadas y separadas de cero en el compacto.

Esto mejora el resto de Taylor de la forma a $O(|h|^{2+a_1})$. Una tasa para el error de presión requiere además cuantificar el paso al promedio de [E, §10](../../../notas/E/OSBD_limite_singular.md).
