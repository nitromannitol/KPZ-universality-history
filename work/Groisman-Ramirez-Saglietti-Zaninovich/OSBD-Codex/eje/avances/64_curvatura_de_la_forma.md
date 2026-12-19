# Curvatura de la forma a distancias polinómicas y centrado por la duración de cada caja

**13 de diciembre de 2026.** De [43, §2], [55] y [60, (1)] se desprenden un control de la variación de **todas** las pendientes de apoyo y una estimación para el defecto de la tangente. No se presupone diferenciabilidad de la forma a pendiente fija. Aplicamos la estimación a la topología uniforme y precisamos los términos deterministas de redondeo.

## 1. Variación de las tangentes

Sean $g$ la forma de [56, (2)] y $b_\lambda\in\partial^+ g(\lambda)$ una pendiente de apoyo cualquiera, con la convención de [57, §1]. Fijemos
$$
                  0<\gamma<1/500,\qquad H>0 .
$$
Para $\lambda,\mu$ con $L=\min(\lambda,\mu)$ suficientemente grande y cualquier elección de los apoyos se tiene, con $C=C_{\gamma,H}$,
$$
  |(b_\lambda-b_\mu)-(\lambda^{-1/2}-\mu^{-1/2})|
   \le C L^{-\gamma}
        (|\lambda^{-1/2}-\mu^{-1/2}|+L^{-H-1/2}),               \tag{1}
$$
$$
  \begin{split}
  &\left|g(\lambda)+b_\lambda(\mu-\lambda)-g(\mu)
                 -\frac{(\sqrt\mu-\sqrt\lambda)^2}{\sqrt\lambda}\right|
   \\ &\le C L^{-\gamma}\left(
       \frac{(\sqrt\mu-\sqrt\lambda)^2}{\sqrt\lambda}
                                             +L^{1/2-2H}\right). \tag{2}
 \end{split}
$$
En (1) se permiten dos apoyos distintos en el mismo punto. A separaciones relativas $\ge L^{-H}$ las dos expresiones principales se obtienen por tanto con error relativo $O_{\gamma,H}(L^{-\gamma})$. En particular, para todo $A$ fijo,
$$
              \operatorname{diam}\partial^+ g(\lambda)
                                      \le C_A\lambda^{-A}.       \tag{3}
$$
Tampoco puede haber un segmento de afinidad desde $\lambda$ de longitud $\ge \lambda^{-A}$ para $\lambda$ suficientemente grande según $A$. En efecto se toma $H>A+1$ y un apoyo coincidente con la recta del segmento. Las cotas no excluyen singularidades o segmentos más pequeños que cualquier potencia.

### Prueba a distancia relativa chica

Supongamos que $\max(\lambda,\mu)\le1.05L$. Tomemos en [57] y [60] el parámetro común $\ell=L$, una potencia $\nu$ grande y la altura auxiliar
$$
                  d=\lceil L^{3H+1}\rceil .
$$
Elegimos $\nu>3H+2$ de modo que
$$
       \frac{3H+2}{2000(\nu+3)}<\frac1{500}-\gamma .
$$
Así $m_0\le d\le L^\nu$ y, con el exponente de [55] para $\nu+3$, se tiene $e_d\le L^{-\gamma}$. Este uso de una potencia mayor sólo requiere el teorema para una potencia fija. Todas las pendientes intermedias están en el dominio de comparación.

Sean $a(\alpha)=\alpha+2\sqrt\alpha$, $b(\alpha)=1+\alpha^{-1/2}$ y pongamos
$$
        U(\alpha)=g(\alpha)-a(\alpha),\qquad
        V(\alpha)=b_\alpha-b(\alpha).
$$
Por [60, (1)], al sustituir $U_d,V_d$ de [43, (1)] por $U,V$ en [43, (3)], la variación del lado izquierdo de la primera desigualdad es $\le C s_d e_d$ y la de la segunda es $\le C s_d e_d(1+Z)$, donde $Z=d^{1/3}|\lambda-\mu|/L$ y $s_d=s_d(\lambda)$. Se usó $d|\lambda-\mu|\le C w_d(\lambda) Z$. Esto da
$$
 \begin{split}
 |V(\lambda)-V(\mu)|&\le
   C L^{-\gamma-1/2}(d^{-1/3}+|\lambda-\mu|/L),\\
 |U(\mu)-U(\lambda)-V(\lambda)(\mu-\lambda)|
    &\le C L^{1/2-\gamma}(d^{-2/3}+|\lambda-\mu|^2/L^2).
 \end{split}                                                     \tag{4}
$$
La comparación admite asimismo $\lambda=\mu$ con elecciones distintas, por la triangulación con $B_d$ en ese mismo punto. Por racionalización, $|\lambda^{-1/2}-\mu^{-1/2}|\asymp L^{-1/2}|\lambda-\mu|/L$ y $(\sqrt\mu-\sqrt\lambda)^2/\sqrt\lambda\asymp L^{1/2}|\lambda-\mu|^2/L^2$ en este rango. El defecto de la tangente de $a$ es exactamente este último cociente de raíces. Así resulta (1)–(2).

### Prueba a las demás distancias

Si $M=\max(\lambda,\mu)>1.05L$, dividimos $[L,M]$ por los puntos $L(1.04)^j$ interiores y el extremo $M$. Al sumar (1) ya demostrado para vecinos, el error es $\le C L^{-\gamma-1/2}$ por la serie geométrica, incluso para una última pieza arbitrariamente chica. Es a lo sumo $C' L^{-\gamma}|\lambda^{-1/2}-\mu^{-1/2}|$. El mismo argumento muestra que para todo $s\in[L,M]$ se cumple $|V(s)-V(L)|\le C L^{-\gamma-1/2}$.

Para la tangente en $L$, se integra el control de $|V(s)-V(L)|$. En un compacto interior $g$ es absolutamente continua y su derivada coincide casi en todas partes con el único apoyo. Se obtiene un error $\le C L^{-\gamma}(M-L)/\sqrt L$, suficiente porque $(\sqrt M-\sqrt L)^2\ge c(M-L)$ en este rango. Para la tangente en $M$ necesitamos el control con peso variable. Empezando la comparación anterior en $s$ y terminándola en $M$, se tiene $|V(s)-V(M)|\le C s^{-\gamma-1/2}$, también cuando $M\le1.05s$ por (4). Su integral es $\le 2 C L^{-\gamma}(\sqrt M-\sqrt L)$, suficiente para (2) porque $1-\sqrt{L/M}\ge c>0$. Esto concluye la prueba con las dos orientaciones.
## 2. Centro en la duración efectiva

En la notación de [59, (1)] sean
$$
 \begin{split}
   \Delta&=t-s,\quad X=y-x,\quad \omega=\tau/w_K,\quad
   M=\lfloor Kt\rfloor-\lfloor Ks\rfloor+1,\quad r=M-K\Delta,\\
   V&=T\Delta+\tau X,\qquad \mu=V/M,\qquad
   \chi=K\Delta g(\ell)+b_\ell\tau X,\quad c_\ell=g(\ell)-\ell b_\ell.
 \end{split}
$$
En todo compacto $\mathcal C$ de $s<t$, para $K\to\infty$, $\ell\to\infty$, $K\le\ell^\nu$ con $\nu$ fijo y $\omega\to1$, se tiene uniformemente
$$
 \begin{split}
 \frac{M g(\mu)-\chi}{s_K}
     &=\frac{r c_\ell}{s_K}
       -\frac{\omega^2 X^2}{\Delta}
       +\frac{\omega^3 X^3}{K^{1/3}\Delta^2}
       +O_{\mathcal C,\nu,\gamma}(K^{-2/3}+\ell^{-\gamma}).
 \end{split}                                                     \tag{5}
$$
Los apoyos pueden ser cualesquiera en esta cuenta determinista. En el campo se mantiene la elección determinista de [59]. El término con $r$ incluye la columna inicial. En particular es $O(K^{-1/3})$ por [57, (2)]. Se permite un cambio en $V$ de módulo $O(\log(2+\ell))$ al evaluar $g$ en el lado izquierdo, manteniendo $\chi$ y las variables del lado derecho. La constante del error admite entonces dependencia de la cota para ese cambio.

En efecto $0<r<2$, $M\asymp K$, $\mu/\ell=1+O(K^{-1/3})$ y
$$
           z=\frac{V-M\ell}{2\ell M^{2/3}}
             =\omega(K/M)^{2/3}X-\frac{r}{2M^{2/3}}
$$
es acotado. Al aplicar (2) con $H>\nu/3+1$, el error por $M/s_K$ es $O(\ell^{-\gamma})$ porque $M\asymp K$ y $K^{2/3}\ell^{-2H}\le1$. La tangente de $M g$ es $\chi+r c_\ell$. El defecto principal, ahora en unidades $s_K$, vale
$$
 (M/K)^{1/3}\frac{4z^2}{(1+\sqrt{1+2M^{-1/3}z})^2}
    =(M/K)^{1/3}\big(z^2-M^{-1/3}z^3+O(M^{-2/3})\big).
$$
Sustituyendo el valor de $z$ y usando $M/K=\Delta+O(K^{-1})$ se obtiene (5). Si se cambia $V$ como se indicó, el incremento de $M g$ es $O(\log(2+\ell))$ por [57, (2)] en todas las pendientes intermedias, y ese incremento sobre $s_K$ se absorbe en $\ell^{-\gamma}$.

## 3. Límite tras sustraer la forma

En los acoplamientos de [59, (2)] y [60, §§2–3], bajo las mismas hipótesis en cada caso, se tiene en todo compacto $\mathcal C\subset U$
$$
 \sup_{\mathcal C}\ \sup_{S\le G\le F}
 \left|\frac{B^{G,{\rm raw}}(\Phi(x,s);\Phi(y,t))-M g(V/M)}{\sigma}
              -\left(\mathcal L(x,s;y,t)+\frac{(y-x)^2}{t-s}\right)
       \right|\longrightarrow0 .                                \tag{6}
$$
La convergencia vale en probabilidad, o casi seguramente en el acoplamiento de [60, §2]. Para la versión de momentos de [60, §3] se aplica piso cero a la altura cruda. Basta sumar a los errores de aquellos resultados el error determinista de (5) junto con los cambios debidos a $\sigma/s_K\to1$ y $\omega\to1$. No se infiere de (5) una tasa para el error aleatorio de convergencia al paisaje. Incluso en la cuenta determinista la cota del resto en (5) sólo separa el término cúbico a escala $K^{-1/3}$ cuando $\ell^{-\gamma}=o(K^{-1/3})$. La resta afín de [59] da el paisaje parabólico de [DOV]. La resta por la duración de cada caja elimina su parábola.
