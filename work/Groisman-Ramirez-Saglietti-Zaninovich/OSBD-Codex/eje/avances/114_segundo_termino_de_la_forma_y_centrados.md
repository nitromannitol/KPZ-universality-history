# Segundo término de la forma y umbral del centrado de un término

**13 de diciembre de 2026.** Se relaciona la estimación de defectos de [06] con la forma límite utilizada en [59]. El insumo específico es [06, (3)] sólo para la visita de todas las filas en una caja determinista. Se da además una versión que usa sólo una primera media. El alcance que depende de ese insumo se distingue del de [59], [75], [87] y [103]. La identificación más fina de la pendiente se trata aparte.

## 1. La estimación que se necesita

Con $g$ de [56, (2)] y $a_0(\ell)=\ell+2\sqrt\ell$ escribimos
$$
 \begin{split}
 v(\ell)&=a_0(\ell)-g(\ell),\qquad \beta=1+\ell^{-1/2},\\
 s_*&=\frac{9\sqrt3}{4\pi}-\frac23,\qquad
 \kappa=\left(\frac{1+\sqrt5}{2}+s_*\right)^{-1},\\
 b_P&=2\kappa-\kappa^2\left(s_*+\frac16+\frac3{2\sqrt5}\right),
           \qquad v_2(\ell)=\kappa/\ell-b_P/\ell^{3/2}.
 \end{split}
$$
El símbolo $v$ de [02]–[06] corresponde aquí a $v_2$. La constante $\kappa$ coincide con la de [96, §5] por $\frac{3+\sqrt5}{2}-\frac53=\frac{1+\sqrt5}{2}-\frac23$. Se tiene $b_P>0$ pues $s_*>0$ y $1+\sqrt5>1/6+3/(2\sqrt5)$.

Sea $m=\lfloor\ell^3\rfloor$. En la caja de $m$ filas de Poisson independientes de tasa uno y duración determinista $m\ell$ consideremos
$$
 \mathcal D_m=\mathbb E\big[L_m(0,m\ell)-K_m^0(0,m\ell)\big].
$$
Basta la hipótesis para todo $\epsilon>0$
$$
             |\mathcal D_m-m v_2(\ell)|
                    \le C_\epsilon m\ell^{-11/6+\epsilon}.       \tag{1}
$$
Se deduce de [06, (3)] en su segunda afirmación. Allí se considera la pérdida contra el libre obligando todas las filas, sin las particularidades de arranque o terminación de un perfil. Con tiempos y filas deterministas, reflejar simultáneamente ambos órdenes preserva la ley, la condición de cadena y todas las visitas. No hay marcas en los extremos casi seguramente. En el acierto de [06] hay viabilidad y la pérdida es la de la definición presente. El error $1+\sqrt{m/\ell}=O(\ell)$ queda absorbido por $m\ell^{-11/6}\asymp\ell^{7/6}$. En la excepción, la diferencia con piso cero es no negativa y a lo sumo el total de marcas de media $m^2\ell$. Su segundo momento es polinómico y Cauchy–Schwarz permite absorber la excepción con cualquier potencia. No se integra la pérdida infinita.

## 2. Centro y pendiente

Bajo (1), para todo $\epsilon>0$, uniformemente en toda elección $b_\ell\in\partial^+g(\ell)$,
$$
 \begin{split}
    v(\ell)&=\frac\kappa\ell-\frac{b_P}{\ell^{3/2}}
                            +O_\epsilon(\ell^{-11/6+\epsilon}),\\
    b_\ell&=\beta+O_\epsilon(\ell^{-23/12+\epsilon}).
 \end{split}                                                       \tag{2}
$$
En efecto [67, (1)] con [72, (1)] da $|\mathcal D_m/m-v(\ell)|\le C_\eta\ell^\eta m^{-2/3}$ para todo $\eta>0$. Basta elegir $\eta<1/6$. Para la segunda fórmula tomemos $h=\ell^{1/12}$, $H=2$, $0<\eta<1/2$. La cota [64, (2)] con $\gamma=1/2-\eta$ por [72] da
$$
 |v(\ell+h)-v(\ell)-(\beta-b_\ell)h|
       \le C_\eta\ell^\eta(h^2\ell^{-2}+\ell^{-4}).
$$
La contribución al cociente incremental de $v_2$ es $O(\ell^{-2})$ y el resto de la primera fórmula contribuye $O_\eta(\ell^{-11/6+\eta}/h)$. Los dos errores dominantes tras dividir por $h$ son de orden $\ell^{-23/12+\eta}$. Eligiendo $\eta\le\epsilon$ queda (2). En particular este argumento por sí solo no identifica la corrección de orden $\ell^{-2}$ a la pendiente.

## 3. Una corrección explícita

Consideremos el régimen y acoplamiento de [59, (1)–(2)] con escalas $\tau\sim2\ell K^{2/3}$, $\sigma\sim\sqrt\ell K^{1/3}$, $K\le\ell^\nu$ de grado fijo, $\ell,K\to\infty$. Denotemos por $B_1^G(z)$ el campo con centro
$$
             \chi_1(z)=K(a_0(\ell)-\kappa/\ell)(t-s)
                                     +\beta\tau(y-x)
$$
y sea $\omega=K^{2/3}/\ell^2$. Bajo (1), uniformemente en cada compacto de $s<t$, en todos los perfiles entre semilla y plano y con los redondeos de [59, §2],
$$
          B_1^G(z)=\mathcal L(z)+b_P\omega(t-s)
                                    +o_{\mathbb P}(1+\omega).    \tag{3}
$$
En efecto la diferencia con el campo de [59] es
$$
      K(\kappa/\ell-v(\ell))(t-s)/\sigma
               +(b_\ell-\beta)\tau(y-x)/\sigma.
$$
El primero da la corrección de (3) con error $o(\omega)$ por (2). El segundo en módulo queda acotado sobre el compacto por $C_\epsilon K^{1/3}\ell^{-17/12+\epsilon}=C_\epsilon\sqrt\omega\,\ell^{-5/12+\epsilon}$.

Si $\omega\to r<\infty$ se obtiene el paisaje más la deriva $b_P r(t-s)$. Si $\omega\to\infty$, al dividir por $\omega$ se obtiene $b_P(t-s)$ uniformemente en probabilidad y sin dividir el ínfimo sobre cualquier compacto no vacío tiende a $+\infty$. La convergencia al paisaje con el centro $\chi_1$ equivale por tanto a $\omega\to0$. La necesidad se ve extrayendo subsucesiones en $[0,\infty]$ y usando una marginal, cuya ley no es invariante por una traslación no nula.

Para $k$ entero, $\ell=t/k$, $k\to\infty$, $\ell\to\infty$, $k\le\ell^\nu$, el mismo cálculo en [59, (3)] da con $\omega=k^{2/3}/\ell^2=(k/t^{3/4})^{8/3}$
$$
 \frac{h_G(t,k)-t-2\sqrt{tk}+\kappa k/\ell}{\sqrt t\,k^{-1/6}}
                    \ \Longrightarrow\ {\rm TW}_{\rm GUE}+b_P r
                                      \qquad(\omega\to r<\infty). \tag{4}
$$
Si $\omega\to\infty$ el lado izquierdo dividido por $\omega$ converge en probabilidad a $b_P$. Para $k=t^{a+o(1)}$ el único exponente en que interviene un cociente adicional es $a=3/4$.

## 4. Dos correcciones explícitas

Con el centro $\chi_2(z)=\chi_1(z)+K b_P\ell^{-3/2}(t-s)$ y con $k(a_0(\ell)-v_2(\ell))$ en la altura, la diferencia respecto de los centros exactos, en unidades de altura, es a lo sumo en cada compacto
$$
 C_\epsilon\left(K^{2/3}\ell^{-7/3+\epsilon}
               +K^{1/3}\ell^{-17/12+\epsilon}\right)              \tag{5}
$$
en el campo y sólo el primer término, sustituyendo $K$ por $k$, en una altura. Basta (2). Se recuperan así el paisaje y Tracy–Widom sin traslaciones para cualquier exponente de crecimiento en $\ell$ estrictamente menor que $7/2$, es decir para $0<a<7/9$ fijo en las coordenadas originales. El control uniforme en el campo procede de [59] con los dos redondeos y en la altura abarca también perfiles medibles escogidos con los relojes. Para $K\le\ell^\nu$ con $\nu<17/4$ se puede conservar $\beta$ si se usa $K g(\ell)(t-s)$ para el otro término. En la altura, sumando al error de [75, (1)] el primer término de (5) multiplicado por la cota de densidad de [65], se obtiene una cota de Kolmogorov para el centro explícito.

En este argumento las estimaciones de defectos que sustentan (1) entran sólo para identificar la expansión en la caja de calibración. El teorema con centro exacto [59] se aplica en todo su rango con independencia de (1). El término residual de (5) no decide si el centro $\chi_2$ basta en el extremo $a=7/9$.
