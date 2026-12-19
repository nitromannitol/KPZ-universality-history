# Un único centro en una caja determinista y estimación global por curvatura

**13 de diciembre de 2026.** Consecuencia de [24] sin iterar la separación a altura crítica. Se estima el error en cualquier altura polinómica, incluso cuando puede superar la fluctuación del libre. El centro se define directamente en una caja determinista y no requiere elegir una geodésica en una caja auxiliar mayor.

## 1. Enunciado

Sean $M$ filas de relojes de Poisson independientes de tasa uno, duración $V=M\lambda$, $\lambda/\ell$ en compactos fijos de $(0,\infty)$, $\ell\to\infty$. Usamos la orientación reflejada y lados de corte de [22, §1]. Sea $D_{\rm total}(u,\lambda u)$ la pérdida respecto de $L$ al visitar todas las filas en una caja con $u$ filas de duración total $\lambda u$, con valor infinito en inviabilidad. Definimos
$$
 \begin{split}
     R_* &= \lfloor\ell^6\rfloor,\qquad
     v_*(\lambda)=\frac1{R_*}\mathbb E
          [D_{\rm total}(R_*,\lambda R_*)\wedge\ell^{10}],\\
     q_M&=M/\ell,\quad B_M=1+\sqrt{q_M},\quad
     W_M=B_M+q_M\ell^{-5/2},\\
     d(\lambda)&=\kappa p'(\lambda),\quad p(\lambda)=(1+\sqrt\lambda)^{-2},
     \qquad \rho_*(x)=x^2+\ell^{-1/2}|x|+\ell^{-5/2}.
 \end{split}                                                       \tag{1}
$$
El centro es una función de $\ell,\lambda$ con esperanza en la ley **determinista en extremos**. Se tienen
$$
 \begin{split}
 0\le v_*(\lambda)&\le C/\ell,\\
 \ell|v_*(\mu)-v_*(\lambda)-d(\lambda)(\mu-\lambda)|
    &\le C_\epsilon\ell^\epsilon\rho_*((\mu-\lambda)/\ell),\\
 v_*(\lambda)&=\kappa/\lambda-b_P/\lambda^{3/2}
                         +O_\epsilon(\ell^{-11/6+\epsilon}).
 \end{split}                                                       \tag{2}
$$
Para un intervalo $I$ de filas y exenciones $E$ de [22, (1)] se usa $T^{\lambda,*}_{I,E}$ de esa fórmula con referencia $\lambda$ y centro $v_*$. Sean $E^G=L-h_G^\circ$ los defectos reflejados de los perfiles entre semilla $S$ y plano $F$ de [17, §1]. Para cada $\epsilon>0$ valen
$$
 \begin{split}
     \sup_{I,E}|T_{I,E}^{\lambda,*}|&\le C_\epsilon\ell^\epsilon W_M,\\
     |D_{\rm total}-M v_*(\lambda)|
       +\sup_{S\le G\le F}|E^G-M v_*(\lambda)|
                &\le C_\epsilon\ell^\epsilon W_M .
 \end{split}                                                       \tag{3}
$$
Son afirmaciones simultáneas en todas las cajas de cualquier ventana polinómica según [08, §1], con excepción de probabilidad $O_A(\ell^{-A})$ para $A>0$ arbitrario. Los grados, compactos y exponentes están fijos antes del límite. Para la altura reflejada de OSBD se toma $(x,y]$ con salidas en marcas estrictamente anteriores a $y$, como en [17, §1]. El uso de ese modelo en extremos marcados se distingue de la reflexión de un núcleo original que permite una primera llegada en $u$. Para comparar ambos signos en ese núcleo se usarán los dos redondeos de [26, §2]. Véase también la palabra $1211$ en [revisión de 25, §5](revision_25.md). Las constantes de los eventos pueden depender del grado de la ventana y de la precisión de la excepción.

## 2. Comparación intermedia a toda altura

Sea $P=6-\delta$ con $0<\delta<1$ arbitrariamente pequeño, $R=2^{\lfloor P\log_2\ell\rfloor}$ y $v=v_R$ de [23]. Por [24, §5] valen (A) y (D) de [22] para ese centro hasta $R$, con cualquier pérdida admisible. En efecto (2) de [24] se tiene incluso para alguna altura de exponente estrictamente mayor que $P$. Fijemos una pérdida $\alpha>0$ pequeña y usemos las estimaciones de entrada con pérdidas menores si hace falta, por ejemplo en el $\theta$ de [22]. Con $T^\lambda$ referido a $v$ se probará simultáneamente
$$
 |T_{I,E}^\lambda|\le C_{\alpha,\delta}\ell^{2\alpha}
            \big(B_M+q_M\ell^{-5/2+2\delta/3}\big).               \tag{4}
$$
Para $M\le R$ se usa [22, (2)–(3)]. Si $M>R$, dividimos las filas en $n\asymp M/R$ piezas de alturas $u_i\in[R/3,R]$, por la partición de [24, §2]. Se usan las exigencias y exenciones intersecadas en cada pieza. Las posibles exenciones continúan siendo extremas de sus respectivas piezas.

**Signo alto.** Tomamos los cruces de una canónica libre de la caja. Las pendientes $\mu_i$ de las piezas satisfacen $|\mu_i-\lambda|/\ell\le K u_i^{-1/3}$ por [08, (2)]. Por aditividad del libre en esos cortes y de los términos afines, concatenar los óptimos locales de [22, (1)] da
$$
 T_{I,E}^\lambda
     \le\sum_i T_{I_i,E_i}^{\lambda,i}
     \le C_{\alpha,\delta}\ell^\alpha n B_R.
$$
Se usaron [22, (2)–(3)] con referencia común $\lambda$ a las alturas ya alcanzadas. En particular hay una cadena admisible. El término $n B_R$ es $\lesssim q_M \ell^{-5/2+\delta/2}$.

**Signo bajo.** Consideremos los cortes de cualquier testigo, con duraciones $V_i=u_i\mu_i$ y pendientes posiblemente nulas o muy grandes. Sea $L_i$ el libre de cada pieza entre esos cortes. Por la identidad de la tangente de [08, (1)] y la cola inferior de la raíz, para $s_R=\sqrt\ell R^{1/3}$,
$$
 L-\sum_i L_i\ge c\sqrt\ell\sum_i u_i
      (\sqrt{\mu_i/\lambda}-1)^2-K n s_R.                         \tag{5}
$$
En efecto la parte afín del libre se suma exactamente, la pérdida cuadrática de cada pieza es $\sqrt\lambda u_i(\sqrt{\mu_i/\lambda}-1)^2/2$ y $s_M\le C n s_R$. La cota superior de [08] vale para toda duración y admite los lados de corte efectivos. El déficit de la testigo menos el término afín en $I$ es al menos (5) más $\sum_i T_{I_i,E_i}^{\lambda,i}$.

Si $\mu_i/\lambda\notin[1/2,2]$, el sumando de la curvatura en (5) es $\ge c'\sqrt\ell\,u_i$. El costo local es $\ge-Cq_{u_i}$ por $d(\lambda)<0$ y no negatividad del déficit. Si $\mu_i/\lambda\in[1/2,2]$, usemos $\Delta_i=|\mu_i-\lambda|/\ell$. La curvatura es $\ge c''\sqrt\ell\,u_i\Delta_i^2$ y [22, (2)] da el costo local
$$
 \ge -C_{\alpha,\delta}\ell^\alpha
          \left[B_{u_i}+q_{u_i}(\Delta_i^2+\ell^{-1/2}\Delta_i
                                                    +\ell^{-10})\right].
$$
El término cuadrático de la pérdida es absorbido por un cuarto de la curvatura para $\alpha<1$. Para el lineal,
$$
 C_{\alpha,\delta}\ell^{\alpha-1/2}q_{u_i}\Delta_i
 \le (c''/4)\sqrt\ell\,u_i\Delta_i^2+
                    C'_{\alpha,\delta}\ell^{2\alpha}q_{u_i}\ell^{-5/2}.
$$
Así en el signo bajo se paga a lo sumo
$$
   K n s_R+C'_{\alpha,\delta}
         \left(\ell^\alpha n B_R+\ell^{2\alpha}q_M\ell^{-5/2}\right).
$$
Puesto que $s_R/q_R\asymp\ell^{3/2-2P/3}=\ell^{-5/2+2\delta/3}$, esto prueba (4). En las piezas no comparables no se ha invocado (D).

## 3. Fijación del centro

En (4) con todas las visitas y sin exenciones la duración cobrada es la de la raíz, de modo que $T^\lambda=D_{\rm total}-M v(\lambda)$. Apliquemos esa cota con $M=R_*$ en una caja determinista de pendiente $\lambda$. Allí $B_M/q_M\lesssim\ell^{-5/2}$. Como $0\le v(\lambda)\le C/\ell$, se tiene $M v(\lambda)\le C\ell^5<\ell^{10}$. El truncamiento de $D_{\rm total}$ en (1) no aumenta la distancia a ese valor. En la excepción se paga $\le\ell^{10}$ para la variable truncada. Por integración,
$$
         \ell|v_*(\lambda)-v(\lambda)|
              \le C_{\alpha,\delta}\ell^{-5/2+2\delta/3+2\alpha}.
                                                                    \tag{6}
$$
Tomar $2\delta/3+2\alpha<\epsilon$ prueba las dos primeras afirmaciones de (2) usando (A) y la primera de (3), pues la sustitución de centro en $T$ es una constante de módulo $\le M|v_*-v|$. Se obtiene así también la cota de $D_{\rm total}$. El centro final nunca usa $\delta,\alpha$.

Para la expansión, hasta $R_3=2^{\lfloor3\log_2\ell\rfloor}$ tanto $v_*$ como $v_{R_3}$ dan error $O_\epsilon(\ell^\epsilon B_{R_3})$ en el defecto completo, por lo recién probado y [16, (1)]. Se comparan ambos en una misma caja de $R_3$ filas de pendiente determinista $\lambda$ en un evento de probabilidad positiva. Esto da $|v_*-v_{R_3}|\le C_\epsilon\ell^{-2+\epsilon}$. Se usa [17, (2)] para la última afirmación de (2).

## 4. Perfiles extremos

Por [17, §1], $0\le E^F\le E^G\le E^S\le D_{\rm total}$. El signo alto de (3) ya está probado. Para el bajo basta $E^F<M v_*(\lambda)\le C q_M$, y los tamaños $M\le\ell$ se cubren sólo con la no negatividad.

Si el plano termina en la fila $j$, su peso está acotado por $L_j$, el libre de las primeras $j$ filas con la duración total $V$. Si $j\le M/2$, comparando con $\lceil M/2\rceil$ filas se pierde al menos $c\sqrt\ell M$ por [08, §§1–2], imposible. Para $j>M/2$, sea $\mu=V/j$. El camino del plano ha visitado todas las filas de esa subcaja salvo posiblemente la última. Al tomar $I$ igual a toda la subcaja y eximir su última fila la duración cobrada vuelve a ser fija. Por la primera cota de (3) simultánea y la diferencia de formas libres,
$$
 \begin{split}
 E^F&\ge L-L_j+j v_*(\mu)-C_\beta\ell^\beta W_M,\\
 L-L_j&\ge\max(0,c\sqrt\ell(M-j)-K s_M).
 \end{split}                                                       \tag{7}
$$
El uso de la caja escogida por el óptimo es legítimo por la simultaneidad ya obtenida. Con $r=M-j$ se tiene $|\mu-\lambda|/\ell\lesssim r/M$. De (2) resulta
$$
      |j v_*(\mu)-M v_*(\lambda)|
        \le C_\beta'\ell^\beta(r/\ell+q_M\ell^{-5/2}).
$$
El término $r/\ell$ con su factor se absorbe en (7) si $r\ge K' M^{1/3}$ para un polilogaritmo suficientemente grande y $\beta<1$. En el resto $r/\ell\le K' B_M$. Tomar $\beta$ suficientemente pequeño según $\epsilon$ da (3). Se ha admitido expresamente que el óptimo del plano pare antes de alcanzar la fila final.

**Precisión.** La potencia $5/2$ surge tanto del costo de la tangente por pieza de altura cercana a $\ell^6$ como de la absorción de la variación de la pendiente en (5). La estimación permite todo grado polinómico, pero por sí sola no hace despreciable el error a partir de $\ell^6$ en la escala de fluctuación.
