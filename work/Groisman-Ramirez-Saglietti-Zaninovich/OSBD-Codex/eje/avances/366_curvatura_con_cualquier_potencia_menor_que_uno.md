# Curvatura con cualquier potencia menor que uno

**15 de diciembre de 2026. Objetivo B.** Se usa el perfil espacial en radios arbitrariamente pequeños. En una banda de radios dependiente de $M$ conviene invertir el flujo y comparar máximos de una sola corriente.

## 1. Afirmaciones

En las unidades de [282, (1)] y [325] sea $p$ en un compacto negativo, $M$ grande y $V=V_M$. Para $b$ de [356, (1)] y para todo $0<\gamma<b/2$, $0<\delta<1$, se tiene
$$
 \boxed{\begin{aligned}
    |V_M''(p+h)-V_M''(p)| &\le C_\gamma |h|^\gamma ,\\
    |V_M''(p)-2/|p|^3| &\le C_\delta M^{-\delta},\\
    \left|\frac{B_p(U)}{U^{1/3}}-\frac1{|p|}\right|
                &\le C_\delta (U^{-2/3}+M^{-\delta}).
 \end{aligned}}                                                    \tag{1}
$$
Aquí $h$ es suficientemente pequeño sin restricción inferior, $B_p$ es la escala de [285, §2] y $U$ se toma suficientemente grande con umbral independiente de $M$. Para $M=c^{-1/2}$ las equivalencias físicas de [325, (9)] tienen todas error relativo $O_\epsilon(c^{1/2-\epsilon})$, para cualquier $\epsilon>0$. Se conserva en particular la varianza por fila $\chi\sim1/c$. No se da una tasa para la distancia de la ley del paisaje a su límite.

El paso de diferencias altas al módulo de continuidad se inspira en las notas de la línea interior `../avances/auditoria_kpz/lecturas/potencia.md`, b6560cef93dbce3f §7.3, y su verificación `lecturas/transporte_puntual.md`, a8d33bae0861f05e §7.3, leídas el 15 de diciembre. Rehacemos el argumento con [356] en unidades reducidas. Para la comparación con la curvatura principal aplicamos una segunda vez el descenso, con [365] y con detención en un radio que tiende a cero. El piso positivo y la cota superior de [325, (3)] son entradas en ambos pasos. No se intenta deducir ese piso por regularidad.

## 2. Diferencias altas del flujo

Denotemos por $E_h$ la traslación en $h$, $\Delta_h=E_h-I$ y
$$
        \mathcal D_h U_0(p)
        =\frac{U_0(p+h)+U_0(p-h)-2U_0(p)}{h^2}
$$
para una función $U_0$. Trabajamos con ampliaciones sucesivas de los compactos, en número finito según los exponentes. Fijamos $\gamma/2<d_0<e_2<b/4$.

En [284, §§2–3] podemos tomar cualquier $n$ entero grande, $H=1/\sqrt n$ y $L=\lceil n^\alpha\rceil$, con $\alpha>0$ pequeño. Conservamos $T=n/w_H(p)$, $w_H(p)=C_M(p+H)-C_M(p-H)$, el destino $\lfloor C_M(p)T\rfloor$ y el piso $-L$. Para $|z|\le1/4$ tomamos
$$
           Q(z)=\frac{V(p+Hz)-V(p)-C_M(p)Hz}{H w_H(p)}.
$$
La estimación de [356, (2)] con longitud $nL$ vale con amplitud común $\Gamma_M(p)$ ya que $H\le(nL)^{-1/4}$. En consecuencia para una misma función $f$ y todo $k\ge1$ fijo,
$$
 \begin{aligned}
 \sup_{|z|\le1/4}|Q(z)-f(z)|
      &\le C_N L^{-N}+C\sqrt L\,(nL)^{-e_2}+C n^{-1}
                                  \le C n^{-d_0},\\
       \|f^{(k)}\|_\infty&\le C_k L^{(k+1)/2}.                      \tag{2}
 \end{aligned}
$$
En efecto [284, (3)] da la media exacta con el redondeo $O(1/n)$. El confinamiento y las normas uniformes de esa sección dan el costo del recorte para cualquier $N$ fijo como en su §3. El máximo con piso es 1-Lipschitz en el perfil, cuyo cambio de escala cuesta $\sqrt L$ y que se acopla independientemente de la losa. La pendiente normal de [284, §4] tiene varianza $\Gamma_M(p)^2/(2L)\asymp1/L$ por [325, (1)]. El mismo argumento de convolución de [365, §4] da las derivadas. En la última desigualdad para el error se piden $\alpha/2<e_2-d_0$ y $\alpha N>d_0$.

Para $0<h\le h_0$ tomamos $n=\lfloor h^{-2+2\theta}\rfloor$, con $0<\theta<1$ pequeño. El paso transportado es $z_h=h/H\asymp h^\theta$. Elegimos
$$
 \begin{aligned}
  &(2+2d_0)(1-\theta)>2+\gamma,\\
  &2(1-\theta)+k\theta-\alpha(1-\theta)(k+1)>2+\gamma .
 \end{aligned}
$$
Primero se fija $\theta$, después $k\ge4$ suficientemente grande y por último $\alpha$ suficientemente pequeño y $N$ grande en (2). Con $k z_h\le1/4$ y $w_H\asymp H$ por [325, (3)] obtenemos
$$
      |\Delta_h^k V(p)|=H w_H|\Delta_{z_h}^k Q(0)|
       \le C_k H^2 (n^{-d_0}+z_h^k L^{(k+1)/2})
       \le C h^{2+\gamma}.                                         \tag{3}
$$
El error de valores se paga $2^k$ veces y para $f$ se integra su derivada $k$ veces.

## 3. Descenso y radios pequeños

Para $j\ge1$ por factorización
$$
     2^j\Delta_h^j
       =\Delta_{2h}^j-P_j(E_h)\Delta_h^{j+1},\qquad
              P_j(X)=\frac{(1+X)^j-2^j}{X-1}.                     \tag{4}
$$
Si el orden $j+1$ satisface (3) se itera (4) duplicando hasta un paso entre $h_0/2$ y $h_0$ fijo. La última diferencia acotada cuesta $O(h^j)$ y las demás cuestan en total a lo sumo
$$
          C h^{2+\gamma}\sum_{l\ge0}2^{-l(j-2-\gamma)}.
$$
El margen para las traslaciones se reserva en cada descenso eligiendo $h_0$ suficientemente pequeño según el orden. Se llega a $j=3$ pues $\gamma<1$. Las dos identidades
$$
 \begin{aligned}
  4h^2(\mathcal D_{2h}-\mathcal D_h)U_0(p)&=\Delta_h^4U_0(p-2h),\\
          h^2\Delta_h\mathcal D_h U_0(p)&=\Delta_h^3 U_0(p-h)
 \end{aligned}                                                     \tag{5}
$$
se verifican expandiendo. La primera sumada hacia radio cero para $U_0=V$ da $|\mathcal D_h V-V''|\le C h^\gamma$ por existencia de $V''$ de [325]. La segunda compara los centros a distancia $h$, de donde la primera línea de (1). Esto incluye pasos negativos por traslación.

Por [365, (1)], $F=F_M=V_M^{-1}$ en un compacto positivo tiene también segunda derivada uniformemente Hölder del mismo exponente. En efecto $C_M$ y $F$ son uniformemente Lipschitz y $C_M$ está separada de cero en la ampliación usada. En particular
$$
                         |\mathcal D_h F-F''|\le C h^\gamma         \tag{6}
$$
por la media triangular de $F''$.

## 4. La banda intermedia para la inversa

Fijamos $0<\delta<\delta'<1$ y $D_0>1$ con $D_0\gamma>1$. En
$$
                            M^{-D_0}\le h\le M^{-1}                \tag{7}
$$
tomamos de nuevo $n=\lfloor h^{-2+2\theta}\rfloor$, $H=1/\sqrt n$, $z_h=h/H$, $L=\lceil n^\alpha\rceil$. Ahora podemos cambiar $\theta,k,\alpha,N$. Usamos [365, (2)] con $D=2D_0$, $K=\lceil(\log M)^{500}\rceil$ y $m=\lfloor n^{3/2}\rfloor$. Para $k\ge4$ fijo se tiene $kz_h\le1/4$ con $M$ suficientemente grande. La parte afín en la definición de su $Q$ desaparece. Por $\sqrt n/m\le C H^2$,
$$
 \frac{|\Delta_h^k F(q)|}{h^2}\le
 C_{k,N,D_0} h^{-2\theta}
   \left(L^{-N}+\frac{\log M}{\sqrt n}
        +\frac{\sqrt L\,K^{1500}}M+z_h^k L^{(k+1)/2}\right).
                                                                    \tag{8}
$$

Para que el lado derecho sea $\le C M^{-\delta'}$ basta pedir
$$
 \begin{aligned}
       1-3\theta&>\delta',&
       1-D_0(2\theta+\alpha)&>\delta',\\
       (k-2)\theta-\alpha(1-\theta)(k+1)&>\delta',&
       2\alpha(1-\theta)N-2\theta&>\delta'.
 \end{aligned}                                                     \tag{9}
$$
En efecto en el término con $\sqrt L$ se usa $h^{-1}\le M^{D_0}$ y en los otros tres, una vez combinadas las potencias de $h$, se usa $h\le1/M$. Las holguras absorben las potencias de logaritmos. Elegimos $\theta>0$ pequeño para las dos primeras con $\alpha=0$, después $k$ grande para la tercera con $\alpha=0$, luego $0<\alpha<1/4$ suficientemente pequeño y por fin $N$ grande. Se tiene $L\le n^{1/4}$ para $M$ grande.

Descendemos hasta el orden cuatro por (4), deteniéndonos al alcanzar un paso $a$ en $[1/(2M),1/M]$. Para cualquier $4\le j\le k$, por [365, (1)] la cota terminal es
$$
         |\Delta_a^j F(q)|\le C_j(a^j+M^{-3}a)\le C_j a^2 M^{-2}.
$$
En efecto la función $-1/q$ es suave en la ampliación y el resto tiene derivada $O(M^{-3})$. La iteración cuesta ahora $C h^2 M^{-\delta'}$ por la suma de $2^{-l(j-2)}$ y $2^{-lj}a^2\le h^2$ en el término final de paso $a=2^l h$. No se usa (8) fuera de (7).

## 5. Suma y escalas

Por la primera identidad de (5), cada paso de $1/M$ a su mitad y sucesivos, mientras el menor radio pertenezca a (7), cuesta $\le C M^{-\delta'}$ para $\mathcal D F$. Hay $O(\log M)$ pasos y el radio final es $<2M^{-D_0}$. En él (6) cuesta $O(M^{-D_0\gamma})$. En el inicial, por la misma comparación de derivadas de §4 y la media triangular de la segunda derivada de $-1/q$,
$$
                  \mathcal D_{1/M}F(q)=-2/q^3+O(M^{-2}).
$$
Así $F''(q)=-2/q^3+O_\delta(M^{-\delta})$ uniformemente. Con $q=V_M(p)$, [365, (1)] da $V_M''(p)=-C_M(p)^3 F''(q)$ y la segunda línea de (1).

Para $B=B_p(U)$, $h=1/B$, $U$ grande, [285, §2] da $B^3/U=w_h(p)/(4h)$. Por [325, (4)] ya se tiene $B\asymp U^{1/3}$. Al promediar simétricamente la nueva estimación de $V_M''$, el término principal aporta $1/|p|^3+O(h^2)$ a $B^3/U$. De aquí la tercera línea de (1).

Por último con $p_M=r(c)/M=-1+O(M^{-3})$ y $M=c^{-1/2}$,
$$
 \begin{aligned}
      v''(r(c))&=2c^{3/2}(1+O_\epsilon(c^{1/2-\epsilon})),\\
      c\chi(r(c))&=1+O_\epsilon(c^{1/2-\epsilon}).
 \end{aligned}
$$
La primera cota usa $v''(Mp)=M^{-3}V_M''(p)$ y la segunda [359, (2)] y [208, (4)]. Por las identidades de [325, (9)], $G''$, $g''$, $\sigma$ y $\tau$ tienen los mismos errores relativos respecto de $-1/(2c^{3/2})$, $-1/(2\ell^{3/2})$, $c^{-1/6}$ y $2c^{2/3}$, respectivamente. $\square$
