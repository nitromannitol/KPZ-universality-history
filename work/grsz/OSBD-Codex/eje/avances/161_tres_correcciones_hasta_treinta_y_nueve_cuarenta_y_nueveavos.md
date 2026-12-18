# Tres correcciones al centro hasta el exponente 39/49

**13 de diciembre de 2026.** Resultados para OSBD de Poisson de tasa uno. Distinguimos el rango con tres correcciones del rango con la forma física y una pendiente de apoyo exactas, que sigue siendo todo $0<a<1$ fijo por [59].

## 1. Forma y coeficiente

Sea $\ell\to\infty$. Escribimos, como en [148, (1)],
$$
 v_3(\ell)=\frac{\kappa}{\ell}-\frac{b_P}{\ell^{3/2}}
                   +\frac{c_{\rm fis}}{\ell^2},
 \qquad c_{\rm fis}=c_{\rm ind}-J_*>0.425,\qquad
        g_3(\ell)=\ell+2\sqrt\ell-v_3(\ell).
$$
Se usan $\kappa,b_P$ de [114, §1], $c_{\rm ind}$ de [143, §1], $J_*$ de [147, (1)] y el signo de [149, (1)]. Con $g$ de [56, §1], para cada $\epsilon>0$,
$$
                 |g(\ell)-g_3(\ell)|
                     \le C_\epsilon\ell^{-21/10+\epsilon}.         \tag{1}
$$
En efecto [157, (1)] en la raíz de [160, §1] da
$$
 \ell+2\sqrt\ell-g(\ell)
       =\kappa_{\sqrt\ell}p(\ell)-\ell^{-2}j(\ell)
                      +O_\epsilon(\ell^{-21/10+\epsilon}).
$$
Por [143, (1)] y [160, (1)] la diferencia de los dos primeros términos del lado derecho respecto de $v_3(\ell)$ es $O_\epsilon(\ell^{-5/2+\epsilon})$. Se obtiene (1), también con error uniforme para argumentos comparables con $\ell$. Conservamos por [115, (2)] la cota de cualquier pendiente de apoyo, $b_\ell=\beta+\kappa\ell^{-2}+O_\epsilon(\ell^{-5/2+\epsilon})$ con $\beta=1+\ell^{-1/2}$. No se deriva el resto de (1).

## 2. Una altura

Para $k\ge1$ entero, $\ell=t/k$ suficientemente grande y $k\le\ell^\nu$, $\nu\ge1$ fijo, en cualquier perfil medible entre semilla y plano, se tiene para $0<\gamma<1/2$ y $\epsilon>0$ fijos
$$
 \sup_z\left|\Pr\left\{\frac{h_G(t,k)-k g_3(\ell)}{\sqrt t\, k^{-1/6}}
                                     \le z\right\}-F_{\rm GUE}(z)\right|
    \le C_{\nu,\gamma,\epsilon}
               \left(\ell^{-\gamma}+k^{-2/3}
                          +k^{2/3}\ell^{-13/5+\epsilon}\right).     \tag{2}
$$
Aquí $F_{\rm GUE}$ es la distribución de Tracy–Widom GUE. En efecto la traslación determinista normalizada por $\sqrt\ell k^{1/3}$ cuesta a lo sumo $C_\epsilon k^{2/3}\ell^{-13/5+\epsilon}$ por (1), y la función de distribución límite es de Lipschitz por [63, (1)] con $m=\infty$ y perfiles puntuales. Se usa [75, (1)] en el umbral trasladado. En particular hay convergencia para $k,\ell\to\infty$ con $1\le\nu<39/10$, escogiendo $\epsilon<13/5-2\nu/3$.

## 3. Campo reiniciado

Tomamos $K,\ell\to\infty$, $1\le\nu<39/10$ fijo, $K\le\ell^\nu$, $T=K\ell$ y escalas deterministas $\tau\sim 2\ell K^{2/3}$, $\sigma\sim\sqrt\ell K^{1/3}$. Sea $z=(x,s;y,t)$ con $s<t$. Tomamos las cajas de [59, §1] en los relojes originales, ambas columnas incluidas, desde $\Phi(x,s)=(Ts+\tau x,\lfloor Ks\rfloor)$ hasta $\Phi(y,t)=(Tt+\tau y,\lfloor Kt\rfloor)$ con intervalo temporal cerrado a izquierda y abierto a derecha. Se admiten ambos redondeos de tiempo de [59, §2]. Con
$$
           \chi_3(z)=K g_3(\ell)(t-s)+\beta\tau(y-x)
$$
en el acoplamiento de [59], para cada compacto $\mathcal C\subset\{s<t\}$,
$$
 \sup_{z\in\mathcal C}\sup_{S\le G\le F}
  \left|\frac{B^{G,{\rm raw}}(\Phi(x,s);\Phi(y,t))-\chi_3(z)}{\sigma}
                              -\mathcal L(z)\right|
                                  \xrightarrow{\mathbb P}0 .       \tag{3}
$$
Incluimos el valor infinito del error en caso de falta de finitud. Las interpolaciones multilineales de malla determinista de paso tendiente a cero, asignando cero a los vértices inválidos o no finitos, convergen en ley en la topología uniforme en compactos, incluso eligiendo los perfiles según los relojes de manera medible en los vértices.

En efecto, en $\mathcal D_R$ de [87, §1] la diferencia normalizada de los centros tiene módulo a lo sumo
$$
         C_\epsilon R(K^{2/3}\ell^{-13/5+\epsilon}
                                    +K^{1/3}\ell^{-3/2}) .         \tag{4}
$$
El primer sumando viene de (1), el segundo de la pendiente. Las dos potencias tienen margen estricto para $\epsilon$ suficientemente pequeño. Se aplica [59, (2)] y para las interpolaciones se usa la continuidad del paisaje en un compacto agrandado como allí. Se conserva la convergencia conjunta al mismo paisaje que los campos libres de [116, §2] en esos relojes, ya que $\nu<6$.

Con las perturbaciones, unidades y $B_0$ fijo de [87, §1], se conserva la cota de error de [116, (3)] usando $\chi_3$ para OSBD y manteniendo los otros centros de esa fórmula. Basta elegir $\rho>0$ tal que para $R=K^\rho$ se tenga (4) de tamaño $o(R^{-4})$, con $\rho$ estrictamente menor que el exponente de [116, (3)]. En ese dominio reducido el otro error también es $o(R^{-4})$ con probabilidad al menos $1-C_{\nu,B_0}R^{-100}$ y se obtiene la cota $R^{-4}$ para la suma. Para equivalentes arbitrarios sólo se usa la conclusión cualitativa.

En términos de $k=t^{a+o(1)}$ y $K=T^{a+o(1)}$, con $a$ fijo, $a/(1-a)<39/10$ equivale a $a<39/49$. Por consiguiente las conclusiones de convergencia de (2) y (3) cubren $0<a<39/49$. El error de (1) no determina si el centro de tres correcciones funciona en el extremo.
