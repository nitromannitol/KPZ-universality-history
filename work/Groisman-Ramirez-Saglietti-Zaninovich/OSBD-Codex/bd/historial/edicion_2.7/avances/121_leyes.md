# 121 · Leyes de altura, constantes de escala y covarianza temporal

15 de diciembre de 2026, versión 1. BD clásico en $\mathbb Z$, adhesión lateral y relojes de tasa uno independientes, con condición plana en el enunciado principal. Usamos 088 v1 §1, 091 v1 §§1–4, 109 v1 §§1–3 y 6, 118 v1 §6 y 119 v1. El argumento de alturas a tiempo uno desarrolla revisiones/comparacion_paisaje.md v1 §12. Usamos directamente la representación de Nica, Quastel y Remenik a una duración fija. Se prescinde de 116 §5. No se invoca ningún resultado de universalidad para BD.

## 1. Enunciado para el plano

Sean $v$ la velocidad de la recta de gradiente $q$, $\chi(q)$ la compresibilidad de (775) del equilibrio minimizante, y
$$
 s(q)=\left(\frac{v''(q)\chi(q)^2}{2}\right)^{1/3},
       \qquad l(q)=2s(q)^2/\chi(q).
$$
Escribimos $G_1,G_2$ para variables de leyes Tracy–Widom GOE y GUE respectivamente, en la normalización de las fuentes de §3. Si $B_T$ es la altura sobre el sitio cero en fecha $T$ desde el plano nulo,
$$
 \begin{aligned}
       \frac{B_T-Tv(0)}{s(0)T^{1/3}}
               &\Longrightarrow 2^{-2/3}G_1,\\
       \frac{Tv(0)-\mathbb E B_T}{T^{1/3}}
               &\longrightarrow -s(0)2^{-2/3}\mathbb E G_1,\\
       \frac{\operatorname{Var}B_T}{T^{2/3}}
               &\longrightarrow s(0)^2\,2^{-4/3}\operatorname{Var}G_1 .
 \end{aligned}
 \tag{886}
$$
Ambas constantes de la derecha en los límites de momentos son estrictamente positivas. La primera convergencia incluye todos los momentos de orden fijo. Con centro $\mathbb E B_T$ el límite en esa línea es $2^{-2/3}(G_1-\mathbb E G_1)$.

## 2. Tres lecturas en un solo ambiente

Sea $q=q_T$ cualquier sucesión determinista de precios de un compacto interior y $c=v'(q)$. Ponemos $L_T=l(q)T^{2/3}$, $D_T=s(q)T^{1/3}$ y $j=\lfloor cTt+L_T y\rfloor$. En los **mismos** relojes, desde la fecha cero, tomamos $Y_2=H^+_{0,Tt}(0,j)$ para la semilla, $Y_1=h_j(Tt)$ para la recta inicial $-qi$ y $Y_0=h_j(Tt)-h_0(0)$ para la entrada de equilibrio minimizante $\nu^q$ independiente de los relojes. El piso sólo afecta a la lectura de semilla, nunca a la composición. Definimos para cada caso
$$
                  X_{T,i}(y,t)=\frac{Y_i+qj-Ttv(q)}{D_T}.
$$
Para una única muestra del paisaje dirigido $\mathcal L$ y un browniano bilateral independiente $\beta$ de varianza dos por unidad, anclado en cero, los límites conjuntos son
$$
 \begin{aligned}
         X_2(y,t)&=\mathcal L(0,0;y,t),\\
         X_1(y,t)&=\max_x \mathcal L(x,0;y,t),\\
         X_0(y,t)&=\max_x \{\beta(x)+\mathcal L(x,0;y,t)\}.
 \end{aligned}
 \tag{887}
$$
La convergencia es localmente uniforme para $t>0$ en el acoplamiento de 119, casi seguramente y en toda norma finita del error uniforme en compactos. Es justamente (873) realizado en 119 §§1–2 y (878) con 119 §5. Vale conjuntamente con la convergencia de geodésicas en los casos de 119 §§3–5. El centro físico de la semilla es $Ttv(q)-qj$, la tangente a la forma. En $y=0$ la diferencia con $Ttg(c)$ es acotada por redondeo. La uniformidad en los precios es para los experimentos de cada sucesión determinista. Aquí no se compara una familia acoplada de precios distintos.

## 3. Identificación a una fecha

Por [Dauvergne, Ortmann y Virág, *The directed landscape*, v7, definiciones 8.1 y 10.1 y teorema 2.3](https://arxiv.org/pdf/1812.00309v7#page=15), la variable $\mathcal L(0,0;0,1)$ tiene ley GUE de Tracy–Widom. Identificamos las dos primeras curvas de (887) a tiempo uno por [Nica, Quastel y Remenik, *One-sided reflected Brownian motions and the KPZ fixed point*, v3, (4.2) y corolario 4.2](https://arxiv.org/pdf/2002.02922v3#page=8) y [Matetski, Quastel y Remenik, *The KPZ fixed point*, v3, (4.14)–(4.15)](https://arxiv.org/pdf/1701.00018v3#page=26). La primera referencia relaciona a duración uno la evolución desde un perfil inicial semicontinuo superior de crecimiento a lo sumo lineal por arriba con el máximo del perfil más la hoja, descontando la parábola. Se permiten tanto la cuña puntual en cero como el perfil nulo.

Explicitamos las convenciones. La hoja de Nica, Quastel y Remenik incluye la suma de $(x-y)^2$ en su definición de duración uno, término restado de nuevo al evolucionar. En (4.1)–(4.2) aparecen las coordenadas espaciales en orden transpuesto respecto de la escritura de (887). Para **una hoja fija** el intercambio conserva la ley como campo. En efecto, [el lema 10.2 de Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309v7#page=54) da la transposición junto con la reflexión espacial simultánea. La reflexión sola se tiene también directamente de (873) a precio cero. El reflejo de todos los relojes conserva la ley de BD, la característica es cero por (794) y el posible cambio de una fila por el redondeo desaparece por (657). Esto da la simetría primero para listas finitas y luego por continuidad. No se necesita transponer individualmente hojas de intervalos superpuestos.

Así, con los procesos de Airy de Matetski, Quastel y Remenik,
$$
       X_2(y,1)\ \stackrel{\rm ley}=\ \mathcal A_2(y)-y^2,
       \qquad X_1(y,1)\ \stackrel{\rm ley}=\ 
                     2^{1/3}\mathcal A_1(2^{-2/3}y).
 \tag{888}
$$
Son igualdades para cada proceso espacial. La ley conjunta viene de (887). Por transposición, $x\mapsto\mathcal L(x,0;0,1)$ tiene también la ley de $\mathcal A_2(x)-x^2$. Por [Corwin, Quastel y Remenik, *Continuum statistics of the Airy2 process*, v4, teorema 1](https://arxiv.org/pdf/1106.2717v4#page=1), el máximo de esta curva tiene función de distribución $F_{\rm GOE}(4^{1/3}z)$ en $z$. Por [Chhita, Ferrari y Spohn, *Limit distributions for KPZ growth models with spatially homogeneous random initial conditions*, v3, corolario 2.3, (2.9)](https://arxiv.org/pdf/1611.06690v3#page=6), al sumar a la curva $\sqrt2$ por un browniano bilateral estándar independiente **antes** de maximizar se obtiene una variable $G_0$ de ley Baik–Rains. En particular, en ley marginal,
$$
      X_2(0,1)\sim G_2,\qquad
      X_1(0,1)\sim 2^{-2/3}G_1,\qquad
      X_0(0,1)\sim G_0 .
 \tag{889}
$$
Estos factores no requieren estimar numéricamente $\chi$ ni $v''$. El control de momentos de §2 implica la convergencia de las medias, varianzas y momentos mixtos de órdenes fijos en las unidades indicadas. Por (796) y el sesgo de 109 §3, las tres varianzas límite son positivas, las medias de $X_2(0,1)$ y $X_1(0,1)$ son negativas y la de $X_0(0,1)$ es cero. Tomando $q=0$ y usando $c=0$ en la segunda lectura se obtiene (886).

## 4. Continuidad hasta la entrada y covarianza

Para $i=0,1$ el límite de (887) se extiende continuamente hasta $t=0$ con $X_0(y,0)=\beta(y)$ y $X_1(y,0)=0$. En el acoplamiento de 119 se tiene para todo $m<\infty$ y $1\le p<\infty$
$$
   \left\|\sup_{|y|\le m,\,0\le t\le m}
                     |X_{T,i}(y,t)-X_i(y,t)|\right\|_p\longrightarrow0 .
 \tag{890}
$$
Lo detallamos pues la continuidad en compactos de duraciones positivas por sí sola deja abierta la cuestión de tiempos que tienden a cero.

Para el perfil interpolado $e_T$ de 119 §1, por (607), traslación y $D_T\asymp\sqrt{L_T}$, sus incrementos entre $x,y$ tienen norma de orden $p$ a lo sumo $C_p\sqrt{|x-y|}$. En una arista de la malla esto se sigue por interpolación, entre aristas se usan los dos fragmentos de borde y un incremento de la malla. En cada intervalo acotado el módulo de Hölder de exponente $1/4$ tiene así todas las normas uniformes. En efecto a paso diádico $2^{-n}$ la norma de orden $r>4$ del máximo de incrementos vecinos es $\le C_r2^{-n(1/2-1/r)}$. Se multiplica por $2^{n/4}$, se suma y se aproxima cada par por las cadenas diádicas desde la escala de su separación. Por el registro ponderado de 119 §1 en el exterior, para $|y|\le m+1$ y todo $x$ resulta
$$
          |e_T(x)-e_T(y)|\le G(|x-y|^{1/4}+|x-y|^{3/4}),
$$
con $G$ de todas las normas uniformes.

Para $0\le t\le1$ sea $\Delta=t+1/T$, $y'=(j-cTt)/L_T$. Por (655), desde la punta final fija en esta caja, todo premio centrado normalizado desde $x$ está acotado por $V\Delta^{3\theta/4}-k\Delta^{-\theta}|x-y'|$ y hay una conexión con premio al menos $-V\Delta^{3\theta/4}+k\Delta^{-\theta}|x-y'|$. En esta última afirmación el origen está libre. Se ajustan constantes al cambio de unidades y $V$ tiene todas las normas uniformes. Sumando el perfil y considerando ambos signos del error respecto de $e_T(y')$, el coste adicional está acotado por
$$
          \sup_{r\ge0}
          \{G(r^{1/4}+r^{3/4})-k\Delta^{-\theta}r\}
                     \le C(1+G)^4\Delta^{\theta/3},
$$
separando los dos términos con la mitad de la penalización para cada uno. El desajuste hasta $e_T(y)$ cuesta a lo sumo $2G L_T^{-1/4}$ para $T$ grande. Por (654) para todo $0<u\le1$
$$
     \left\|\sup_{|y|\le m,\,0\le t\le u}|X_{T,i}(y,t)-e_T(y)|\right\|_p
                     \le C_{m,p}(u+T^{-1})^{\theta/3}.
 \tag{891}
$$
Por Fatou usando el acoplamiento en $t>0$ resulta la cota con $u^{\theta/3}$ para los límites. Al hacer decrecer $u$ se obtiene la continuidad afirmada casi seguramente por monotonía. Ahora (890) se sigue de (891), de la convergencia del perfil en norma por 119 §1 e integrabilidad uniforme, y de §2 para tiempos separados de cero.

En particular para $s,t\ge0$ la covarianza del tránsito de equilibrio en la característica cumple
$$
 \lim_{T\to\infty}\operatorname{Cov}\big(X_{T,0}(0,s),X_{T,0}(0,t)\big)
     =\frac{\operatorname{Var}G_0}{2}
                (s^{2/3}+t^{2/3}-|s-t|^{2/3}).
 \tag{892}
$$
Para $t>s$ el incremento, por invariancia de la ley de los gradientes e independencia del futuro desde $sT$, tiene la ley de una lectura de duración $(t-s)T$ con desplazamiento $\lfloor cTt\rfloor-\lfloor cTs\rfloor$. Éste difiere a lo sumo en uno del usual. Por (607) en la fecha de llegada la diferencia con su corrección de precio cuesta $O(1/D_T)$ en toda norma fija. La desviación típica del incremento converge por (889) a $(t-s)^{1/3}\sqrt{\operatorname{Var}G_0}$. La polarización y el valor inicial cero dan (892), incluido el caso $t=s$. Por (890) el límite es uniforme en compactos de pares de fechas, tomando la diferencia de los productos con Cauchy. Esto identifica la covarianza, sin imponer gaussianidad ni independencia de incrementos.
