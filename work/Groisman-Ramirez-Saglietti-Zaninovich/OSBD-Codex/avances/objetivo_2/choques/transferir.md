# Los dos órdenes simultáneos en el paisaje

## 1. De una separación fija en el paisaje a separaciones grandes

Para $l>0$ sea $(\mathcal I_l,K_l)$ la pareja de [transporte de niveles](../microscopico/transportar.md) con entrada $U_l$ del máximo de los dos perfiles. El signo $s=\pm1$ denota ahora de nuevo la pendiente, de modo que el lado de entrada correspondiente es $-s$. Definimos
$$
 \begin{aligned}
       P_s(v)&=K_l(v)-l^2v/4+s l \mathcal I_l(v),\\
       N_s(v)&=U_l(-s l v/2)-l^2 v/2,\qquad v\ge0.
 \end{aligned}
$$
Para $l$ grande, $u_j$ y $B$ como en [resto](resto.md), hay un acoplamiento con dos brownianos estándar $G_s$ y $2m$ campos estacionarios $V^{sj}_0$ de la dirección cero todos independientes, de modo que, para algún $\gamma>0$, con fallo $\le C l^{-\gamma}$,
$$
 \begin{gathered}
     \max_s \sup_{0\le v\le 2B}\left(
       |P_s(v)/\sqrt l-G_s(v)|+|N_s(v)/\sqrt l-G_s(v)|
                              \right)\le l^{-\gamma},\\
    \max_{s,j}\sup_{|r|\le B}
       \left|
          (P_s-N_s)(u_j+r/l)
          -[ V^{sj}_0(-s r/2,u_j)-V^{sj}_0(-s r/2,0)]
       \right|\le l^{-\gamma}.
 \end{gathered}
 \tag{DosOrdenesPaisaje}
$$
Damos esta consecuencia continua tomando como insumo la prueba de (SegundoChoque) en una pendiente de OSBD con (CU). La existencia de tal pendiente también se obtiene por la ruta separada de [forma](../forma/aplicacion.md). La aproximación de primer orden de [continuo](continuo.md) tiene mejor tasa y se obtuvo dentro del paisaje sin ese insumo.

## 2. Pasar de un régimen al otro a parámetro fijo

Fijemos la pendiente central $\rho_0$, sus constantes $\sigma,\tau,\chi$, y $l$ grande pero fijo. Para $T\to\infty$ en OSBD tomemos
$$
    s_T=\sigma T^{1/3},\quad n_T=\tau T^{2/3},\quad
    d=2\sigma/\tau,\qquad
    \delta=d l T^{-1/3}.
$$
Los extremos son $\rho_0\pm\delta/2$, $R=\delta^3T=d^3 l^3$ es fijo y $w/T=1/(dl)$. Con la notación de [tubos](tubos.md), $e_s=b-c_s$,
$$
       e_s/\delta\longrightarrow-sv''/2,\qquad
       e_s T/n_T\longrightarrow -s l/2,\qquad
       \lambda_s\, d\longrightarrow -s/2 .
$$
Se usó $\tau^2=2\sigma v''$. En (SegundoChoque) elegimos el argumento $dr$ en lugar de $r$, ampliando el compacto fijo para la conclusión.

En el acoplamiento de (ChoqueCritico) para este valor fijo de $l$, en los compactos necesarios y en probabilidad,
$$
                 H_s(Tv)/s_T\to P_s(v),\qquad
                 O_s(Tv)/s_T\to N_s(v)
$$
en norma uniforme, en el sentido de diferencia con la referencia de cada acoplamiento. En efecto $V(Tv)/(2s_T)=l(X(Tv)-bTv)/n_T$ y $Y(Tv)$ tiene el centrado de [crítico](critico.md). Para $O_s$ se usa (EntradaUnidad) en el mismo acoplamiento, cambiando el argumento a $e_s Tv/n_T$. En el semieje de signo $-s$ el componente del par de pendiente $s$ es el máximo $U_l$. Cambiar el centrado de la pendiente central a la suya propia da el término $s l e_s Tv/n_T$, cuyo límite es $-l^2v/2$. La continuidad uniforme en compactos de los brownianos basta para el cambio de argumentos, también en el punto común cero. Para ventanas de tiempo mayores que uno se usa la prueba de (ChoqueCritico) en $[0,2B']$ fijo con las mismas entradas, tiempos de malla y comparaciones en esa caja, ajustando sólo las constantes.

En consecuencia
$$
     E_{sj}(dr)\ \longrightarrow\ (P_s-N_s)(u_j+r/l)
$$
en esa misma aproximación, pues $\sigma_s/\sigma\to1$. Los dos miembros de primer orden en unidades de $\sqrt M$ se multiplican por
$$
                    \frac{\sqrt M}{s_T\sqrt l}=\sqrt d/\sigma
$$
para llevarlos a las unidades del §1. Los brownianos correspondientes de (SegundoChoque) convergen tras esta multiplicación a brownianos estándar, porque $d\chi v''/(2\sigma^2)=1$. Los campos de referencia se pueden mantener en los mismos argumentos límite pagando un error que tiende a cero en probabilidad por continuidad. Las independencias se conservan.

## 3. Uniformidad de la cota final

Los dos acoplamientos usados en §2 se pueden unir condicionando en la muestra de OSBD con sus relojes. Los límites de cada lado se usan para un $l$ fijo y sus costos pueden depender de ese $l$. La tasa de (SegundoChoque), en cambio, tiene constantes independientes de $l$ para $d^3 l^3$ grande. En el acoplamiento unido obtenemos los procesos del §1 con sus leyes correctas, con diferencias acotadas por
$$
                     C((dl)^{-3\gamma_0}+S_T^{-\gamma_0})+o_{\mathbb P}(1)
$$
salvo fallo $\le C((dl)^{-3\gamma_0}+S_T^{-\gamma_0})$ para algún $\gamma_0>0$. Basta elegir para cada $l$ y lista un $T$ tan grande que $S_T^{-\gamma_0}\le l^{-3\gamma_0}$ y el término adicional sea $\le l^{-3\gamma_0}$ salvo costo a lo sumo $l^{-3\gamma_0}$. Se reduce el exponente para absorber constantes. Así se obtiene (DosOrdenesPaisaje) sin postular que (ChoqueCritico) tenga uniformidad para $l$ no acotado.

Por último en el primer nivel se puede reemplazar $N_s(v)$ por $(B_{-s}+W_{-s})(lv/2)$, conservando la conclusión con exponente posiblemente menor. La diferencia es dos veces el exceso del máximo corrido sobre el browniano con deriva $l$ en el lado $-s$, y en ley es $2/l$ por el proceso $Q_{-s}$ de [continuo](continuo.md) evaluado en $l^3v/2$. Por las colas allí probadas y unión sobre intervalos unitarios su supremo tiene norma $p$ de orden $O_p(\log(l)/l)$ para $l\ge2$. La sustitución es válida también en el descuento de segundo orden, en las unidades de §1.

La sustitución anterior puede realizarse completando los cuatro brownianos por su ley condicional dada $\mathcal P_l$. Los $G_s$ aproximantes se mantienen independientes de los $V_0^{sj}$, sin afirmar que coincidan exactamente con los brownianos de entrada en esa construcción.
