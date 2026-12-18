# Transferencia a la escala de cada incremento

**13 de diciembre de 2026.** Se desarrolla la propuesta A de [la revisión de 129](revision_129.md). La diferencia de medias de [123, (1)] se traslada entre raíces con error $O_\epsilon(\ell^\epsilon q_R/s_R)$ siempre que la razón de alturas entre la raíz menor y el intervalo crezca como potencia. No se exige que crezca a una potencia fijada por la ganancia buscada.

## 1. Enunciado

Sean $0<\alpha\le1/2$, $\alpha<\tau<1$, $R=2^{\lfloor(1+\alpha)\log_2\ell\rfloor}$ y $M\asymp\ell^{1+\tau}$. Usamos la ley y los márgenes de [128, §3] para un intervalo $U$ de tamaño $R$ en la raíz determinista. Escribamos
$$
         \Delta_M(U)=\mathbb E_M D_U-\sum_{i\in U}\mathbb E_M c_i,
              \qquad q_h=h/\ell,\quad s_h=\sqrt\ell h^{1/3}.
$$
Con las definiciones de [114, §1] y de [03, (7)] para $D=\sqrt\lambda$, se tiene uniformemente en compactos de $\lambda/\ell$,
$$
     \left|v(\lambda)-\kappa_D p(\lambda)-\Delta_M(U)/R\right|
                \le C_\epsilon\ell^\epsilon/(\ell s_R).
                                                                    \tag{1}
$$
Aquí $p(\lambda)=(1+\sqrt\lambda)^{-2}$. Por tanto [123, (1)] con exponente $\rho>0$ implica [123, (2)] con
$$
                           \gamma=\min(\rho,\alpha/3).             \tag{2}
$$

## 2. Descomposición del residuo en bloques canónicos

Trabajamos en la raíz de $M$ filas y en otra de $M_0=\lceil\ell^{120}\rceil$ filas a la misma pendiente. En la segunda usamos un bloque $U'$ de $R$ filas con márgenes $\ge M_0/5$. Para los bloques de cualquiera de las dos canónicas escribimos $D^\pi(P)$ para el costo de todas las visitas del bloque entre sus propios cruces. Como en [123, §3] usamos costos individuales $\widehat c_i^{\,h}$ de radio $h$ de [20, §3], siempre exigiendo la visita de $i$ entre las dos marcas conservadas y con el mismo tope logarítmico en ambas raíces y en todo radio.

Sea $0<\delta<\min(\alpha/2,\epsilon/10,1/20)$ y $r=2^{\lceil(1+\delta)\log_2\ell\rceil}$. Se subdivide el bloque de $R$ filas hasta tamaño $r$ por mitades. Denotemos $F_h(P)$ para $h=r,R$ el puntaje recortado de [10, (7)] en el bloque de $h$ filas con radio individual $h$ y tope $\ell^\delta q_h$. Denotemos por $X_h(P)$ para $h=2r,4r,\ldots,R$ la suma de costos de los dos hijos menos el del padre, entre los tiempos de la misma canónica y con visitas completas. En $X_h$ usamos la regla y convenciones de [15, §2] con tope $\ell^\delta(1+\sqrt{q_h})$. Escribimos $W_{i,h}=\widehat c_i^{\,h}-\widehat c_i^{\,h/2}$.

En la regularidad simultánea vale
$$
 F_R(U)=\sum_{|Q|=r} F_r(Q)
         -\sum_{h=2r,4r,\ldots,R}
           \left(\sum_{|P|=h}X_h(P)+\sum_{i\in U} W_{i,h}\right) . \tag{3}
$$
Se aplica la misma fórmula con $U'$. Las sumas sobre bloques se toman en el árbol de las divisiones deterministas, con sus posiciones originales. El primer telescopado usa que el costo del padre es la suma de los costos hijos menos el incremento. El segundo resta las diferencias de los costos individuales para terminar restando el radio mayor.

Para verificar la desaparición de los recortes de $F$ y las convenciones de lectura se usan [06, (3)], [112, (2)] y [08, (2)] como en [123, §3]. Para $X_h$ los tres costos tienen error respecto del tamaño por $v_2(\lambda)$ a lo sumo
$$
                  C_\xi K\ell^\xi (1+\sqrt{q_h})
$$
por [06, (3)], cambio de pendiente relativo $K h^{-1/3}$ y $h\le R\le\ell^{3/2}$, con $K$ polilogarítmico y $\xi$ arbitrariamente pequeño. Los centros se cancelan y se toma $\xi<\delta/2$. Todas las excepciones se integran por las cotas polinómicas. El cálculo se satisface incluso cuando la altura madre sobrepasa ampliamente el rango conocido de los defectos pequeños.

## 3. Cambio de raíz

En el lado derecho de (3) se cumple [12, (G)] con los siguientes precios, en cada caso para toda pérdida de potencia.
$$
    \begin{array}{c|ccc}
       & F_r & X_h & W_{i,h}\\ \hline
       g & q_r\ell^{-5/6} & q_h/s_h & 1/(\ell s_h)
    \end{array}
$$
Para $F_r$ basta [10, (11)], con el redondeo diádico discutido en [123, §3]. Para $W_{i,h}$ lo prueba [20, §3]. Las posiciones centrales en la banda de $9h$ se pueden redondear siempre del mismo lado. Para $X_h$ precisamos el argumento de [15, §2] en el rango presente, sin usar el arranque de esa nota. Todas las reglas sólo leen las $3h$ filas centrales a la escala correspondiente, son borelianas e invariantes por traslación temporal y no dependen de la pendiente. Para leer los cruces de $X_h$ se busca la primera marca posterior en filas y se toma su tiempo por la izquierda, poniendo cero si falta en el radio de lectura o en inviabilidad de los problemas implicados. El puntaje es no negativo y está acotado por el incremento sin tope con la misma convención de viabilidad.

En una banda de $9h$ y en los vértices de los recortes de [02, §2, (TRm)], consideremos $X_h$ para el padre central, con los cortes de la canónica de cada caja determinista. Por [14, (7)] se tiene $\mathbb E X_h\le C_{\xi'}\ell^{\xi'}q_h/s_h$ para todo $\xi'>0$. En efecto se toma $H_*=h$ con $B_u$ de [14] igual a $\ell^\xi(1+\sqrt{q_u})$ por [06, (3)] y [10, (1)], $\xi$ arbitrariamente pequeño. Los padres satisfacen $h\ge\ell^{1+c'}$ con $c'<\delta$ fijo y admiten la división exacta en dos. El término $\ell^{-1+\zeta}$ con $\zeta<1/20$ y $q_\ell/s_\ell$ quedan absorbidos por $q_h/s_h$, y la suma diádica de $B_u^2/s_u$ para $\ell\lesssim u\le h$ es $\le C\ell^{2\xi} q_h/s_h$. Como en [10, (11)] los recortes mantienen la lectura en las filas interiores. Coincidir allí en la canónica preserva el puntaje completo, incluidos los tiempos leídos y el tope. El supremo en ambas celdas es medible por las palabras finitas. Así (TRm) demuestra (G) con el precio indicado. Las constantes de estos argumentos se toman para las cotas fijas de los grados y para el margen de exponente fijado por $\delta$.

En cada tamaño se compara el sumando de la primera raíz con el homólogo de la segunda mediante [12, (2)] con el test uno, el mismo horizonte auxiliar y un retardo que es una fracción fija suficientemente pequeña de la altura respectiva. Dicha fracción se toma menor que un octavo del margen proporcional en cada raíz. Los radios son $\le R$, por lo que cada retardo supera a su radio por un factor de potencia. El costo de comparar las medias de cada par de sumandos es
$$
            C_{\xi'}\ell^{\xi'} g\,s_h/s_M
$$
usando $h=r$ en las hojas. El mismo horizonte es necesario dentro de cada par, sin comparar medias auxiliares de reglas distintas. A cada altura sobre las hojas el precio conjunto sin el factor de pérdida es
$$
     (R/h)(q_h/s_h)(s_h/s_M)+R(\ell s_h)^{-1}(s_h/s_M)
                           =2q_R/s_M .
$$
Para las hojas es $(R/r)q_r\ell^{-5/6}s_r/s_M\le C\ell^{\delta/3}q_R/s_M$. Tomando $\xi',\delta$ pequeños según $\epsilon$ y sumando se obtiene
$$
       |\mathbb E_M F_R(U)-\mathbb E_{M_0}F_R(U')|
                      \le C_\epsilon\ell^\epsilon q_R/s_M.        \tag{4}
$$

## 4. Identificación

Por [128, (1)] y [20, (6)], $\Delta_M(U)$ difiere de $\mathbb E_M F_R(U)$ en a lo sumo $C_\epsilon\ell^\epsilon q_R/s_R$. En la raíz auxiliar usamos la estimación por fila de [123, §3] en $U'$ con [20, (6)]. Se obtiene
$$
    \mathbb E_{M_0} F_R(U')=
        \mathbb E_{M_0}D^\pi(U')-R\kappa_D p(\lambda)
             +O_\epsilon(\ell^\epsilon q_R/s_R).
$$
Las afirmaciones son uniformes para todos los $U'$ con márgenes $\ge M_0/5$. Aplicamos [123, §4] al bloque central de tamaño $R_3=2^{\lfloor3\log_2\ell\rfloor}$ en la raíz auxiliar. Cada hoja de $R$ filas aporta la misma media $R\kappa_D p(\lambda)+\Delta_M(U)$ salvo $O_\epsilon(\ell^\epsilon q_R/s_R)$, por (4). La diferencia hasta el padre, en media por fila, es $O_\epsilon(\ell^\epsilon/(\ell s_R))$ por [123, (7)]. La calibración de altura $R_3$ cuesta $O_\epsilon(\ell^{-2+\epsilon})$ por fila. Como $s_R\le\ell$ concluimos (1). La implicación (2) usa además [03, (13)].

La regla en (4) es un residuo de costos localizados. El paso a (1) paga de nuevo el error de imponer los cortes y el de localizar las visitas de radio $R$. Por ello (4) sola no permite poner $s_M$ en el denominador de (1).
