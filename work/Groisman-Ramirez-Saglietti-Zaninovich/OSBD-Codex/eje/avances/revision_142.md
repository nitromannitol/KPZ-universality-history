# Revisión de [142] · Aporte de parejas vecinas

**13 de diciembre de 2026. Dictamen favorable bajo [140, (1)] y [141, (1)–(2)].** Revisé [142](142_reduccion_a_una_pareja_de_vecinas.md), prefijo SHA-256 5b21f7c1fd5e4338, con [140](140_reduccion_del_residuo_a_intervalos_cortos.md) y [141](141_interaccion_de_filas_no_consecutivas.md), prefijos 44f81755dffc7aa2 y 9f3a664babfe1bd5, como entradas. No hallé una falla de signo, de suma ni de uniformidad. En la línea 27 conviene escribir «cualquier intervalo determinista», como en [140]. Las medias se calculan en la raíz entera de Poisson a pendiente $\lambda$, uniformemente en las posiciones fijas con los márgenes indicados.

**Identidad.** Por [117, (1)](117_diferencias_mixtas_con_exigencias_previas.md), con $D_\varnothing=0$,
$$
 \delta(i,j\mid[i+1,j-1])
   =D_{[i,j-1]}-D_{[i+1,j-1]}+D_{[i+1,j]}-D_{[i,j]}.
$$
Al sumar de $a$ a $j-1$ queda $D_{[a,j-1]}+c_j-D_{[a,j]}$. El término $i=j-1$ es exactamente $Z_{j-1}$ con exigencias previas vacías. Otra suma en $j$ da (2), también en inviabilidad por los ceros comunes. Para $h=1,2$ el residuo es cero. En los demás casos quedan $(h-1)(h-2)/2$ pares con distancias al menos dos y exigencias interiores deterministas en $Q$. [141, (1)] permite esas exigencias y da (1) por desigualdad triangular. Como control auxiliar comprobé por coeficientes de los $D_I$ la identidad para $1\le h\le15$.

**Paso a la forma.** Con $\rho=1/20$ se tienen $\Gamma=53/300$, $\delta=1/100$, $\alpha=53/100$ y $\tau=54/100$. El tamaño diádico $H_0$ divide a $R$ y es $\le\ell$. Las $R/H_0$ hojas heredan el margen $M/5$ y $M\ge\ell^{1+c}$, por ejemplo con $c=1/2$. Hay exactamente $R/H_0-1$ parejas partidas. Cada una cuesta $\le C_\epsilon\ell^{-2+\epsilon}$ por [127, (1)](127_dos_omisiones_de_optimos_con_visitas_previas.md) tomando como intervalo sólo esas dos filas y exigencia previa vacía. En consecuencia
$$
 \left|\frac1R\sum_{Q\in\mathcal Q}\Delta_M(Q)+J_M(U)\right|
 \le C_\epsilon\ell^\epsilon
         (H_0\ell^{-5/2}+H_0^{-1}\ell^{-2})
 \le C'_\epsilon\ell^\epsilon
         (\ell^{-49/20}+\ell^{-41/20}).
$$
Ambos errores son menores que $\ell^{-201/100+\epsilon}$. [140, (1)] da (3) con el signo menos ante $J_M(U)$, conservando $\kappa_Dp$ sin expandir a este orden.

**Llegadas.** Aplicar [141, (2)] con $S=\varnothing$ y $L_0=\ell^{1/50}\le\lambda$ para $\ell$ grande cuesta $\le C_\epsilon\ell^{-2+\epsilon}\ell^{-1/100}$ por pareja, también después de sumar las $R-1$ parejas y dividir por $R$. El suceso de esa cota admite la falta de llegada y la existencia de alguna elección con la separación indicada. En particular cubre cualquier selección medible de esos óptimos. Para $Z_i<0$, cada óptimo que debe visitar sólo una de las dos filas omite la otra por [117, §1]. Esto justifica la última frase sin imponer ambas omisiones en una sola cadena.
