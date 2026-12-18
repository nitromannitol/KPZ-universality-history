# Tercer coeficiente físico y campo con tres correcciones

**13 de diciembre de 2026.** Consecuencia de [142]–[147] para una altura y para el campo de [59]. El nuevo alcance concierne al centrado sin la forma completa. Con la forma y la pendiente físicas sigue rigiendo [59] para todo $0<a<1$ fijo.

## 1. Forma

Escribimos, con las notaciones de [114, §1], [143, §1] y [147, (1)],
$$
 \begin{split}
 c_{\rm fis}&=c_{\rm ind}-J_*,\\
 v_3(\lambda)&=v_2(\lambda)+c_{\rm fis}\lambda^{-2}
     =\kappa\lambda^{-1}-b_P\lambda^{-3/2}+c_{\rm fis}\lambda^{-2}.
 \end{split}                                                       \tag{1}
$$
Cuando $\lambda\to\infty$, para todo $\epsilon>0$,
$$
      v(\lambda)=\lambda+2\sqrt\lambda-g(\lambda)
          =v_3(\lambda)+O_\epsilon(\lambda^{-2-1/100+\epsilon}).   \tag{2}
$$
Para verificarlo, en [142, (3)] usamos $\ell=\lambda$. Los $R-1$ sumandos de $J_M(U)$ tienen la estimación uniforme [147, (2)], con $U$ determinista y márgenes $\ge M/5$. El error al usar divisor $R$ en vez de $R-1$ es $O(\lambda^{-2}/R)$. El sumando individual tiene desarrollo [143, (1)] y la interacción se resta. Esto prueba (2) con la constante de (1), sin derivar el resto. La estimación es uniforme en $\lambda/\ell$ en compactos de $(0,\infty)$ al reemplazar $\lambda$ por cualquier argumento comparable con $\ell$, porque cada valor se estimó usando como parámetro auxiliar el propio argumento.

Para las pendientes de apoyo de $g$ mantenemos la estimación independiente [115, (2)],
$$
      b_\ell=\beta+\kappa\ell^{-2}
                 +O_\epsilon(\ell^{-5/2+\epsilon}),\qquad
                   \beta=1+\ell^{-1/2}.
$$

## 2. Una altura y el campo de OSBD

Sean $k\to\infty$ entero, $\ell=t/k\to\infty$ y $k\le\ell^\nu$ para algún $1\le\nu<753/200$ fijo. En los relojes de Poisson independientes de tasa uno y para cualquier elección medible del perfil entre la semilla y el plano se tiene
$$
           \frac{h_G(t,k)-t-2\sqrt{tk}+k v_3(\ell)}
                         {\sqrt t\,k^{-1/6}}
                         \ \Longrightarrow\ {\rm TW}_{\rm GUE}.    \tag{3}
$$
Para el campo sean $K,\ell\to\infty$, $K\le\ell^\nu$ con el mismo rango de $\nu$, $T=K\ell$, $\sigma\sim\sqrt\ell K^{1/3}$, $\tau\sim2\ell K^{2/3}$, deterministas. Usamos la caja física con ambas columnas de [59, (1)] y los tiempos $[Ts+\tau x,Tt+\tau y)$, admitiendo los dos redondeos de [59, §2]. Para $z=(x,s;y,t)$, $s<t$, ponemos
$$
     \chi_3(z)=K(\ell+2\sqrt\ell-v_3(\ell))(t-s)+\beta\tau(y-x).
$$
En el acoplamiento de [59] con $\mathcal L$ el directed landscape se cumple, para cada compacto $\mathcal C\subset\{s<t\}$,
$$
  \sup_{z\in\mathcal C}\sup_{S\le G\le F}
     \left|\frac{B^{G,{\rm raw}}(\Phi(x,s);\Phi(y,t))-\chi_3(z)}
                          {\sigma}-\mathcal L(z)\right|
                                   \xrightarrow{\mathbb P}0.      \tag{4}
$$
En el supremo se incluye el error infinito para valores no finitos. Para las interpolaciones multilineales en mallas deterministas de paso tendiente a cero con cero en vértices inválidos o no finitos, hay convergencia en ley en la topología uniforme sobre compactos de $\{s<t\}$. Las elecciones medibles de perfiles en los vértices pueden depender de los relojes.

**Prueba.** En la región $\mathcal D_R=[-R,R]^4\cap\{t-s\ge1/R\}$ con $R\ge1$, la diferencia normalizada del centro respecto de [59, (1)] tiene módulo a lo sumo
$$
    C_\epsilon R\big(K^{2/3}\ell^{-251/100+\epsilon}
                               +K^{1/3}\ell^{-3/2}\big).            \tag{5}
$$
El primer término es consecuencia de (2) y el segundo de la cota de pendiente. En una altura sólo aparece el primero con $R=1$ y $k$ en vez de $K$. Puesto que $251/100-2\nu/3>0$ y $3/2-\nu/3>0$, para $\epsilon>0$ suficientemente pequeño la cota tiende a cero con $R$ fijo. Se aplican [59, (2)–(3)] y el argumento de interpolación en un compacto agrandado. Esto cubre $k=t^{a+o(1)}$ y $K=T^{a+o(1)}$ con $0<a<753/953$ fijo.

Para las escalas, perturbaciones y tope $B_0$ fijo de [87, §1] también se conserva una tasa en (4). En efecto, para algún $\rho>0$ suficientemente pequeño y $R=K^\rho$ el lado derecho de (5) es $o(R^{-4})$ usando $\ell\ge K^{1/\nu}$. Se toma $\rho$ además estrictamente menor que el exponente de [87]. En el acoplamiento de esa nota el error de (4) para $\mathcal D_R$, incluso con las perturbaciones indicadas y el centro nominal, es $\le R^{-4}$ con probabilidad $\ge1-C R^{-100}$ para $K$ grande.

## 3. Las dos primeras correcciones en la ventana crítica

Mantenemos $K,\ell\to\infty$ para el campo y $k,\ell\to\infty$ en una altura. Si se usa $v_2$ en lugar de $v_3$, se suma exactamente $-c_{\rm fis} k^{2/3}\ell^{-5/2}$ al cociente de (3). Para el campo se suma $-c_{\rm fis}(t-s)K^{2/3}\ell^{-5/2}(\sqrt\ell K^{1/3}/\sigma)$. Por tanto si
$$
        K^{2/3}\ell^{-5/2}
                       =(K/T^{15/19})^{19/6}\longrightarrow r<\infty,
$$
el campo con ese centro converge a $\mathcal L(z)-c_{\rm fis}r(t-s)$ en el mismo sentido localmente uniforme. En una altura, con $k$ en lugar de $K$ y el tiempo total $t$ en lugar de $T$, el límite es $\mathrm{TW}_{\rm GUE}-c_{\rm fis}r$. En efecto la acotación del cociente implica que se puede fijar un $\nu$ estrictamente entre $15/4$ y $753/200$ en §2. La fórmula para $c_{\rm fis}$ no presupone que sea distinto de cero.
