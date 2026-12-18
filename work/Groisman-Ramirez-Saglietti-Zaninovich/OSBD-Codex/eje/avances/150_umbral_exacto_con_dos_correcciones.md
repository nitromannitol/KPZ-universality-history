# Umbral exacto con dos correcciones al centro libre

**13 de diciembre de 2026.** La positividad de [149] decide el comportamiento de la normalización de [137] en todas las sucesiones polinómicas de [59].

## 1. Criterio y ventana crítica

Sean $K,\ell\to\infty$, $K\le\ell^\nu$, $1\le\nu<\infty$ fijo, $T=K\ell$, con el campo físico, los dos redondeos, las escalas deterministas equivalentes y el acoplamiento de [59, §§1–2]. Escribimos
$$
 \begin{split}
     \omega&=K^{2/3}\ell^{-5/2}=(K/T^{15/19})^{19/6},\\
     Y^G(z)&=\frac{B^{G,{\rm raw}}(\Phi(x,s);\Phi(y,t))-\chi_2(z)}{\sigma},\\
     \chi_2(z)&=K(\ell+2\sqrt\ell-v_2(\ell))(t-s)
                                         +(1+\ell^{-1/2})\tau(y-x).
 \end{split}
$$
Para cada compacto $\mathcal C\subset U=\{s<t\}$ se tiene
$$
    \sup_{z\in\mathcal C}\sup_{S\le G\le F}
       \frac{|Y^G(z)-\mathcal L(z)+c_{\rm fis}\omega(t-s)|}{1+\omega}
                         \xrightarrow{\mathbb P}0.                 \tag{1}
$$
Si $\omega\to r<\infty$ se obtiene el paisaje trasladado de [148, §3]. Si $\omega\to\infty$, $Y^G/\omega$ converge uniformemente en probabilidad sobre compactos y perfiles a $-c_{\rm fis}(t-s)$. En particular en todo compacto no vacío el supremo de $Y^G$ sobre ese compacto y todos los perfiles tiende a $-\infty$ en probabilidad, tomando valores finitos con probabilidad tendiente a uno.

En una altura sean $k,\ell=t/k\to\infty$ y $k\le\ell^\nu$ con el mismo convenio, usando $k$ en vez de $K$ en $\omega$. Para todos los perfiles aparece el mismo desplazamiento en la ley puntual
$$
 Y_{\rm pt}^G=\frac{h_G(t,k)-t-2\sqrt{tk}+k v_2(\ell)}
                              {\sqrt t\,k^{-1/6}} .
$$
Si $\omega\to r<\infty$, la ley límite es $\mathrm{TW}_{\rm GUE}-c_{\rm fis}r$. Si $\omega\to\infty$, $\sup_G|Y_{\rm pt}^G/\omega+c_{\rm fis}|\to0$ en probabilidad.

Por tanto para la ley puntual sin desplazamiento es necesario y suficiente $k=o(t^{15/19})$. Para la convergencia del campo al paisaje sin desplazamiento es necesario y suficiente $K=o(T^{15/19})$, incluso si sólo se pide convergencia en ley tras la interpolación de [59]. Se admiten elecciones medibles según los relojes. En particular el exponente $15/19$ del centro de dos términos es óptimo.

## 2. Demostración

En (1), al retirar el error respecto del centro físico de [59], basta controlar
$$
 \frac{K(v_2(\ell)-v(\ell))}{\sigma}+c_{\rm fis}\omega,\qquad
           (b_\ell-1-\ell^{-1/2})\tau/\sigma
$$
divididos por $1+\omega$. El primero es $o(\omega)$ antes de la división por [148, (2)] y el equivalente de $\sigma$. El segundo tiene módulo $O(K^{1/3}\ell^{-3/2})=O(\sqrt\omega\,\ell^{-1/4})$ por [115, (2)]. Como $|t-s|$ e $|y-x|$ son acotados en el compacto, esto y [59, (2)] dan (1). La norma del paisaje sobre un compacto es tensa por continuidad. Si $\omega\to\infty$, se usa además [149, (1)] y que $\min_\mathcal C(t-s)>0$ en un compacto no vacío.

Para una altura sólo interviene el primero de los dos términos con $\sigma=\sqrt\ell\, k^{1/3}$ y $K=k$. La altura centrada físicamente es asintóticamente tensa después de la normalización, simultáneamente para todos los perfiles, contando como fallo la posible falta de finitud de la semilla a índice finito, por el encierro de [59, (3)]. El mismo argumento da ambas conclusiones puntuales. En las interpolaciones multilineales con el convenio de ceros de [59] se usa (1) en un compacto agrandado. Los coeficientes de interpolación son convexos, la parte afín se reproduce exactamente y el error de interpolar el paisaje tiende a cero por continuidad uniforme en ese compacto. Los vértices allí tienen datos válidos y finitos en el acierto simultáneo de [59].

Por último, si el cociente $\omega$ no tiende a cero hay una subsucesión en la que converge en $(0,\infty]$. Si el límite es infinito se pierde la tensión, y si es finito y positivo se obtiene una traslación no nula, por [149]. Una probabilidad en la recta no puede ser invariante por tal traslación, como se ve particionando en intervalos semiabiertos de amplitud igual al módulo de la traslación. Para el campo basta evaluar en $(0,0;0,1)$. Esto prueba las dos necesidades.
