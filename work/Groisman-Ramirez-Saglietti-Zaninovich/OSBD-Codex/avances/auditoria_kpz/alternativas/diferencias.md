# Cuánto control del perfil basta para identificar la curvatura

Complemento cuantitativo de [Tangente](tangentes.md) y prueba alternativa de III.102. Se pueden separar el error que garantiza un piso para una curvatura regularizada y el error que se suma para probar la existencia de $v''$. Esto permite trabajar incluso con una única tasa logarítmica del perfil.

## 1. Enunciado y dos elecciones de reloj

Mantengamos las hipótesis de [Tangente §1](tangentes.md), con el acoplamiento ordenado a tiempo fijo de los gradientes. Supongamos, para cierto $p>1$, en $[-1,1]$ y con uniformidad local en la pendiente,
$$
        d_{\rm BL}\Big(\operatorname{Ley}(B_n^r),
                   \operatorname{Ley}(\sqrt{\chi(r)}\mathcal B)\Big)
                         \le C (\log(2+n))^{-p}.
 \tag{Una-tasa}
$$
Entonces $v\in C^2(I)$ con $v''>0$ y, para cada $0<\rho<p-1$,
$$
   \sup_{r\in K}|D_h^2v(r)-v''(r)|
       +\sup_{\substack{r,s\in K\\ |r-s|\le h}}|v''(r)-v''(s)|
                 \le C_{K,\rho}(\log(1/h))^{-\rho}
 \tag{Una-tasa-curvatura}
$$
para todo $h$ suficientemente pequeño. La prueba da dos implicaciones.

- Sin hipótesis de curvatura se usan (Radios) y el reloj de III.85. Se toma $U_H=w_H(r)$, $t=n/U_H$, $H=n^{-1/2}$.
- **Bajo (CU)** basta tomar $U_H=H$, $t=n^{3/2}$ y usar (Momentos-E), (Origen-E), (Puente-E) de la [ruta directa](../prueba/60_compacidad.md), o de la [conversión](../prueba/61_conversion.md) usando sólo sus cotas de orden. No se requieren los lemas de duplicación y del reloj en esta implicación. (Momentos-E) se sigue de (Difusivo) y [Escala-propia](../prueba/19_replicas.md) con la sola cota Lipschitz para $v'$. La tasa del perfil se puede usar en ambas rutas.

La función de comparación se escribe
$$
       Q(z)=\frac{v(r+Hz)-v(r)-v'(r)Hz}{H U_H}.
$$
En ambos casos, para $0<z\le1$ y con $\beta>1$ de (Radios) en la primera ruta y $\beta=1$ en la segunda,
$$
       D_z^2 Q(0)=\frac H{U_H}D_{Hz}^2v(r)
                        \ge d z^{\beta-1}
 \tag{Piso}
$$
por la integral de $w_s$ entre $0$ y $Hz$. En la segunda ruta esta cota se obtiene integrando (CU) y no requiere una segunda derivada.

## 2. El error al aproximar el máximo

Ya (Una-tasa) da el módulo
$$
 |\chi(r)-\chi(s)|\le C(\log(2+|r-s|^{-1}))^{-p}.
$$
En efecto usamos el test $\cos(B_n(1))$ en las dos leyes. Las dos expectativas gaussianas son $e^{-\chi/2}$. El acoplamiento ordenado cuesta a lo sumo $2\sqrt n |r-s|$ en ese test por la primera norma del incremento centrado. Tomamos $n=\lceil |r-s|^{-1}\rceil$ y usamos que $\chi$ es acotada en la ampliación. El logaritmo es Lipschitz en el intervalo común de valores de las expectativas gaussianas.

Repitamos [Media-propia y Suavizar](../prueba/54_curvatura.md) con el reloj elegido y ventana de radio entero $L$. La media es la de $Q(z)$ salvo el término de redondeo de módulo $\le1/n$. También bajo (CU), para $r_z=r+Hz$, el destino $\lfloor tv'(r)\rfloor$ queda a $O(n)$ del de $r_z$ y $t^{2/3}=n$. (Origen-E) y (Momentos-E) controlan los recortes espaciales y en altura a todo orden como antes. Por (Puentes) o (Puente-E) los momentos del máximo con piso y los de la semilla en toda ventana finita son finitos. Al restar en el test el valor del perfil cero inclinado, el supremo del perfil paga el truncamiento del test a $\pm L^2$ y el cambio de ley usa (Una-tasa) a tamaño $nL$. La constante de Lipschitz es $\le\sqrt L$. Para $f$ resultante con varianza fijada en $\chi(r)$,
$$
 \sup_{|z|\le1}|Q(z)-f(z)|
       \le C_q L^{-q}+C L^2(\log n)^{-p}+1/n
              \quad(q\ge1).
 \tag{Aprox}
$$
Aquí se absorbió el término $C\sqrt L(\log n)^{-p}$ por el cambio de coeficiente. La ley es siempre la ordinaria y la entrada es independiente de los premios futuros. El término $C_q L^{-q}$ usa momentos suficientemente altos según $q$, sin aumentar con $n$.

Para cada entero $k\ge0$ y $|z|\le L^{-2}$,
$$
       |f^{(k+2)}(z)|\le C_k L^{2k} f''(0)+C_k e^{-d_k L^3},
                          \qquad f''(0)\ge0 .
 \tag{Derivadas}
$$
En efecto $f''$ es la mezcla (Mezcla-positiva) con $V=2L/\chi(r)\asymp L$ y masa $\le2L$. La derivada de orden $k$ de la gaussiana $G_V(x)$ es $V^{k/2}$ por un polinomio fijo de grado $k$ en $\sqrt V x$ por $G_V(x)$, por inducción. Para $x=z-u$ con $|u|\le L$ el factor es $\le C_k L^{2k}$ en módulo y $G_V(z-u)\le C G_V(-u)$ por la razón explícita. Para $|u|>L$ se absorbe el factor polinómico y la masa total en la exponencial. El máximo de cada derivada a $L$ fijo justifica la derivación bajo la integral.


## 3. Una segunda diferencia asegura la positividad

Fijemos $0<\rho<p-1$. Elegimos $b,e>0$ tan pequeños que
$$
           b>2e,\qquad (\beta+1)b+2e<p-1-\rho .
$$
Para $\ell=\log(1/h)$ tomemos $n=\lfloor h^{-2}\ell^{-2b}\rfloor$, $H=n^{-1/2}$, $z_0=h/H\asymp\ell^{-b}$, $L=\lceil\ell^e\rceil$. Entonces $\log n\asymp\ell$. Para cada entero prefijado $m\ge1$ se cumple $m z_0\le L^{-2}$ a $h$ pequeño. Con $q$ suficientemente grande, (Aprox) da
$$
        E_h=z_0^{-2}\sup_{|z|\le1}|Q(z)-f(z)|
              \le C z_0^{\beta-1}\ell^{-1-\rho}.
$$
En efecto el costo del término con la tasa tras dividir por $z_0^{\beta+1}$ es $O(\ell^{-p+2e+(\beta+1)b})$. Las exponenciales en $L^3$ en (Derivadas) son menores que cualquier potencia prefijada de $1/\ell$.

Por la fórmula triangular en $D_{z_0}^2 f(0)$ y (Derivadas) a orden $k=1$,
$$
 d z_0^{\beta-1}\le D_{z_0}^2 Q(0)
             \le (1+C L^2 z_0) f''(0)+4 E_h+C e^{-d' L^3}.
$$
Por tanto $f''(0)\ge d' z_0^{\beta-1}$ para $h$ pequeño, con algún $d'>0$. Ya se puede dividir por este valor. En particular
$$
               D_{z_0}^2Q(0)/f''(0)=1+o(1)
 \tag{Ordinaria}
$$
uniformemente en el compacto. Aún no se afirma sumabilidad de este error.

## 4. Cancelación de los términos de Taylor

Elijamos $m$ ahora fijo con $2m(b-2e)>1+\rho$. Sean
$$
  a_j=\prod_{1\le i\le m,\ i\ne j}\frac{i^2}{i^2-j^2},
  \qquad \mathcal D_x g(y)=\sum_{j=1}^m a_j D_{jx}^2g(y).
$$
Por interpolación polinómica en los nodos $j^2$, evaluada en cero, $\sum a_j=1$ y $\sum a_j j^{2i}=0$ para $1\le i<m$. Estos coeficientes tienen signos, por lo que la positividad del resultado debe demostrarse.

Para $z_0/2\le z\le z_0$ el desarrollo de Taylor de $f$ en cero hasta orden $2m+1$ da
$$
 \begin{aligned}
 |\mathcal D_z f(0)-f''(0)|
   &\le C_m z_0^{2m}\sup_{|u|\le m z_0}|f^{(2m+2)}(u)|\\
   &\le C_m (z_0 L^2)^{2m} f''(0)+C_m e^{-d_m L^3}.
 \end{aligned}
$$
Los términos impares se anulan por simetría y los pares de orden cuatro a $2m$ por los coeficientes elegidos. Sustituir $f$ por $Q$ cuesta $\le C_m E_h$ en esa combinación. Así
$$
       \left|\frac{\mathcal D_z Q(0)}{f''(0)}-1\right|
                     \le C\ell^{-1-\rho}.
$$
En particular el cociente es positivo y separado de cero. La misma $f$ sirve para todos los pasos, y $\mathcal D_z Q(0)=(H/U_H)\mathcal D_{Hz}v(r)$. Se sigue
$$
     \sup_{r\in K,\ h/2\le s\le h}
       |\log\mathcal D_s v(r)-\log\mathcal D_h v(r)|
                         \le C(\log(1/h))^{-1-\rho}.
 \tag{Suma}
$$


## 5. Recuperar el cociente ordinario

A un primer paso $h_0$ suficientemente pequeño, $\mathcal D_{h_0} v$ es continua y estrictamente positiva en $K$. Como en [Cocientes](../prueba/55_cocientes.md), al sumar (Suma) en intervalos diádicos incluyendo los pasos intermedios se obtiene un límite $\lambda$ continuo con piso positivo y
$$
            \sup_{r\in K}|\mathcal D_h v(r)-\lambda(r)|
                           \le C_K(\log(1/h))^{-\rho}.
$$
Por (Ordinaria) y el cociente para $\mathcal D_{z_0}Q$ tenemos $D_h^2v/\mathcal D_h v\to1$ uniformemente. Por tanto las diferencias ordinarias también convergen a $\lambda$ en cada compacto. Los límites coinciden en los solapamientos por unicidad para la misma familia de diferencias ordinarias, aun si se había usado otro $m$ en el otro compacto. Ahora el telescopio entre dos puntos prueba $v''=\lambda$ clásicamente. Sólo entonces, por la cota de $v''$ en un compacto ampliado, $\mathcal D_h v$ tiene constante de Lipschitz a lo sumo $C_{K,m}/h$ en el compacto. Elegir $h=\sqrt{|r-s|}$ da el módulo de $\lambda$. La fórmula triangular de la diferencia ordinaria como promedio de $v''$ da su error con esa misma tasa. Queda demostrado (Una-tasa-curvatura).

## 6. Simplificación bajo (CU) con mayor exponente

Si se parte de (CU) y (Una-tasa) con $p>3$ se puede evitar la combinación de signos para obtener continuidad y positividad. Para $0<\rho<(p-3)/3$ elijamos $b>1+\rho$ y $e>0$ con $b-2e>1+\rho$, $2b+2e<p-1-\rho$. En la segunda ruta de §1, $D_z^2 Q$ está acotado superior e inferiormente por (CU). (Derivadas) con $k=1$, (Aprox) y la comparación triangular en $z_0$ implican $f''(0)\le C$, pues $D_{z_0}^2Q(0)\ge(1-C L^2 z_0)f''(0)-4E_h-Ce^{-d L^3}$. Así para $z_0/2\le z\le z_0$ el error absoluto $|D_z^2 Q(0)-f''(0)|$ es $O(\ell^{-1-\rho})$. El resto se hace como en §5 con $m=1$. Incluso sin apelar a (Derivadas), $\sup|f'''|\le C L^2$ se sigue de la masa total $\le2L$ y $\sup |G'_V|\le C V$. Esta última ruta no requiere el control relativo para obtener la positividad.

