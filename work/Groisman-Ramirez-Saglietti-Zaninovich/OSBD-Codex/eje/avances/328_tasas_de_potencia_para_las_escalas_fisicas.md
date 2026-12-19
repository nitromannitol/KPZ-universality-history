# Tasas de potencia para las escalas físicas

**15 de diciembre de 2026. Objetivo B.** Propagamos la estimación de [327] hasta la curvatura y la normalización. No se presupone una tasa para la identificación de un límite subsecuencial.

## 1. Enunciado

Sea $\alpha\in(0,1/2]$ de [327, (1)]. Hay $\delta>0$, uniforme en un compacto de precios reducidos negativos y admisible con $\delta=\alpha/2000$, para el que las conclusiones de [325] se precisan de la manera siguiente. Con sus unidades, sea
$$
       A_M=\log M,\qquad \omega_M^*(l)=l^{1/5}+\min(l,A_M).
$$
En [325, (2)] y en la segunda línea de [325, (3)] se puede usar $\omega_M^*$ en vez de $\omega_M$, ajustando $d>0$. En la primera línea y en el reloj se tiene
$$
 \boxed{\begin{aligned}
      \left|V_M''(p)-2/|p|^3\right|&\le C M^{-\delta},\\
      \left|B_p(K)/K^{1/3}-1/|p|\right|
            &\le C(K^{-2/3}+M^{-\delta}).
 \end{aligned}}                                                    \tag{1}
$$
Los umbrales de $M,K$ son constantes separadas. En $M=c^{-1/2}$, $p_M=r(c)/M$, las cinco equivalencias de curvatura y escalas y la de $\chi$ en [325, (9)] tienen error relativo $O(c^{\delta/2})$. Para la última se dispone de la precisión mayor
$$
          0\le c\chi(r(c))-v(r(c))\le C c^{\alpha/2}.               \tag{2}
$$
La potencia es existencial, también para $\alpha$.

## 2. Llegar al perfil

En [277, (1)] el costo de todos los tramos entre lecturas es $\int D_{ab}$ por coordenada, con la orientación precisa de [327, (1)]. El costo de pasar cada lectura temprana sigue siendo $O(M^{-1/2})$ por [277, §4]. Así se puede sustituir $\epsilon_M$ por $M^{-\alpha}$ en la desigualdad, con la constante exterior. Se mantienen la ley ordinaria y la uniformidad en el número y separación de las lecturas. Para evitar cualquier cambio en las dependencias, conservamos los resultados de momentos ya establecidos, en particular [278, (1)]. La sustitución en su §3 da $C M^{-\alpha}m T D^{-2}H_2$ en (4) de esa nota. La interpolación con $D=\sqrt T$, $b=M^{-\alpha}+T^{-1/2}$, $m=\lceil b^{-1/2}\rceil$ y desviación $b^{3/8}$ cuando $b\le1$ cuesta $C b^{1/8}$ por su §4. El factor $\sqrt j$ cuesta $O(1/M)$ y para $b>1$ bastan los momentos.

Por [325, (1)] se tiene $c\chi=2\mathfrak m_\infty$. Con $\mathfrak m_n=\int D_{0n}+v(r)/2$ de [304, §1], [327] en los dos destinos simultáneos da (2) directamente. En precios $r=Mp$ usamos $M_r=c^{-1/2}\asymp M$, con $c=v'(Mp)$, como en [325, §2]. Se deduce
$$
            |\Gamma_M(p)-1/\sqrt{C_M(p)}|\le C M^{-\alpha}.
$$
En la comparación de [325, §3] con la corriente, el error de la malla es $O(n^{-1/20})$ y el de la interpolación a $2M_r^2 n$ es ahora $O(M^{-\alpha/8}+n^{-1/16})$. Así el error en (7) de esa nota se reduce a
$$
                     C(M^{-\alpha/8}+n^{-1/20}).                   \tag{3}
$$
Por separado sigue vigente el error $C e^{-d(\log n)^{1/5}}$ de [325, (6)] para $n\ge M^{80}$. Vale también por (3) si $n<M^{80}$ al ajustar $d$. Pasar a $|z-p|\le n^{-1/4}$ aplicando la comparación en $m=\lfloor n^{1/4}\rfloor$ y sumando $O(n^{-1/8})$ como en [325, §3] conserva simultáneamente
$$
         C e^{-d_1(\log n)^{1/5}},\qquad
         C(M^{-\alpha/8}+n^{-1/80})
              \le C'\exp[-(\alpha/40)\min(\log n,\log M)] .
$$
Tomando la media geométrica se obtiene [325, (2)] con el nuevo módulo y más precisamente con costo
$$
      C\exp[-d_2(\log n)^{1/5}
                     -(\alpha/80)\min(\log n,\log M)] .             \tag{4}
$$

## 3. Sumar sin perder la potencia

Volvemos al argumento de [325, §4] a $l=\log(1/h)$, cambiando únicamente
$$
              \rho=
         \exp[-d_3 l^{1/5}-(\alpha/800)\min(l,\log M)] .
$$
Tomamos $d_3$ pequeño, con $10 d_3<d_2$. Entonces $\rho\ge h^{1/8}$ para $h$ pequeño. Los tamaños de malla $m=\lfloor\rho^2/h^2\rfloor$ y $L=\lceil\rho^{-1/4}\rceil$ allí indicados verifican los requisitos de redondeo y de precios. Con $\log(mL)\ge l$, la cota (4) da el costo $O(\rho^{\beta+8})$ requerido por [284] con $\beta=3/2$. En [325, (8)] la comparación es por tanto a costo
$$
             C\rho^{1/2}=C\exp[-(d_3/2)l^{1/5}
                                  -(\alpha/1600)\min(l,\log M)] .
$$
Al sumar en $l+k\log2$ se conserva por monotonía el factor entero que contiene a $\alpha$ y se paga la serie de $\exp[-(d_3/4)(k\log2)^{1/5}]$. Como en [325, §4] se obtiene el control de $D_h$ frente a $V_M''$ y del módulo de esta derivada con los dos factores en el exponente, cambiando $d_3/2$ a $d_3/4$. A $h=M^{-1}$ el error es $\le C M^{-\alpha/1600}$. Se suma la diferencia $O(M^{-2})$ de [285, §1] para el equivalente de $D_h$. Esto demuestra la primera línea de (1), y el promedio simétrico e inversión de [325, §§4–5] dan la segunda línea y las consecuencias para $p_M=-1+O(M^{-3})$. El error de la evaluación a ese precio queda absorbido.

Para el eje en [326], (6) de esa nota se refuerza a
$$
    \lambda_K=1+O(K^{-2/3}+\ell^{-\delta/2}) .
$$
Esto cuantifica el cambio de coordenadas del campo adaptado al usual. Todos los centros siguen siendo los efectivos. No se infiere una potencia para la distancia de las leyes al directed landscape de [326, §3], porque la identificación de [290] utiliza allí un argumento de unicidad de límites. $\square$
