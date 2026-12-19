# Aplicación del centrado a dos equilibrios auxiliares

## 1. Bloques en la ley ordinaria

Bajo (CU), fijemos una pendiente $\rho$ en un compacto interior. Para un par de alturas $h^+,h^-$ de pendientes mayor y menor respectivamente y un entero $n$, usamos la escala
$$
                s_n=\sqrt{\chi(\rho)n/2}.
$$
Para $x$ entero ponemos
$$
   X^\pm_x(j/n)=\frac{h^\pm_{x+j}-h^\pm_x+\rho j}{s_n},
    \qquad 0\le j\le n,\qquad
       Z_x=X^-_x(1)-X^+_x(1).
$$
Interpolamos linealmente en la malla. $Z_x$ es la masa del bloque en unidades de $s_n$. Cada par de esta nota se toma en la ley ordinaria simultánea, con tiempo de observación prefijado. Escribimos
$$
 D_x=f(X^+_x,X^-_x)\mathbf1_{\{Z_x>0\}}
$$
para los tests de [reflejado §1](reflejado.md), y mantenemos $c_l(f)$ de allí.

Tomamos $T'=(n/\tau)^{3/2}$, $S=S_{T'}=\exp(\xi_*(\log T')^{1/40})$, con la constante de [semillas remotas](../campo/lejos.md). Para el par auxiliar usamos las pendientes
$$
             \rho\pm\frac{H}{\sqrt{M n}},\qquad
             l=\frac{2H}{\sqrt{2\chi(\rho)M}}\le1,\qquad H\ge1 .
$$
Así $l\sqrt M$ está separado de cero. Fijamos $M,K$ enteros positivos. Para $t\in[0,M]$ definimos
$$
                F_n(t)=D_{\lfloor nt\rfloor}-c_l(f) Z_{\lfloor nt\rfloor}.
$$
Existe $\kappa>0$ localmente uniforme tal que, para $n$ grande y $1\le M\le S^\kappa$,
$$
 \begin{aligned}
 \mathbb E\sup_{E\in\mathcal I(M,K)}
     \left|\int_E F_n(t)\,dt\right|
       &\le C\log(2M)\sqrt{K l M}+C S^{-\kappa},\\
 \left\|\int_0^M |F_n(t)|\,dt\right\|_2
       &\le C l M .
 \end{aligned}
 \tag{Comparadores}
$$
El supremo es sobre uniones de a lo sumo $K$ intervalos. En particular al usar la primera cota el conjunto puede depender de todos los relojes.

## 2. Justificación de la sustitución

Por $\tau=2\sigma^2/\chi$ se tiene $\sigma (T')^{1/3}=s_n$. Los dos índices en (ListaFuerte) son $-l/2,l/2$. Acoplamos ambos perfiles de OSBD con los del horizonte de esos índices sobre $[0,M+2]$. Por (ListaFuerte), si $\kappa<1/2000$, el error de cada lectura cruda es $\le 2S^{-4}$ salvo probabilidad $C S^{-1/20}$. Las oscilaciones de los dos brownianos marginales con deriva acotada sobre distancias $\le 2/n$ en ese compacto creciente son $\le S^{-4}$ salvo probabilidad $\le C_p n^{-p}$ por reflexión y unión en la malla. Por ello para todos los $t\in[0,M]$ a la vez, reanclar en $\lfloor nt\rfloor$ e interpolar los nodos para la variable $u$ da
$$
  \max(\|X^+_{\lfloor nt\rfloor}-P_t L\|_\infty,
       \|X^-_{\lfloor nt\rfloor}-P_t U\|_\infty)\le C S^{-4}.
$$
No se exige en el acoplamiento la representación de $L,U$ por los brownianos independientes de la nota anterior. Basta su ley.

Si hay desacuerdo de indicadores en un $t$ determinista, fuera de los fallos anteriores tiene que haber masa estrictamente positiva $\le C S^{-4}$ en una de las dos leyes. La probabilidad es $\le C l(S^{-4b}+S^{-4})$ por (PequenaPotencia) de [pequeña masa](../saltos/pequena.md) y (MasaReferencia) de [visibles §2](../saltos/visibles.md). Aquí $b>0$ es localmente uniforme y para (PequenaPotencia) la separación multiplicada por $\sqrt n$ es $\sqrt{2\chi}\,l$. Los términos $Z_x,Z(t)$ tienen cuarta norma acotada por (EspP) y las marginales brownianas, incluyendo la deriva acotada. Por Hölder en los fallos y la propiedad Lipschitz en el éxito, para algún $d>0$,
$$
               \sup_{0\le t\le M}\|F_n(t)-F(t)\|_2\le C S^{-d}.
$$
Se reduce $\kappa$ por debajo de $d/3$. La segunda norma de la integral del módulo de la diferencia es $\le C M S^{-d}$ por Minkowski. Ahora (ElegirIntervalos) da las dos afirmaciones. El tratamiento de los indicadores usó sólo un costo integrado, sin sumar sobre los $M n$ lugares de observación.

