# Revisión adversarial de [57] · Forma, selección de cortes y pendientes de apoyo

**13 de diciembre de 2026. Dictamen favorable a (1)–(8)** de [57](57_centro_de_forma.md), versión SHA-256 1ae431a164e1936d065a69b207675233762caf1a4ce177ebbbf7f4cc106f3cad. No encontré una implicación inválida. La cota de la pendiente se puede mejorar a $C\widetilde e_d$ en la segunda desigualdad de (1). En §6 pruebo esa mejora y en §7 doy sus consecuencias para el cambio de centro y la curvatura.

La revisión toma como entradas [55, §1, partes 2–3 y (4)](55_comparacion_en_ley.md), [44, (8)](44_base_de_la_induccion.md) bajo (7), y [56, (1)–(2)](56_forma_de_visitas.md). Para la cota gruesa sirve también la variante de [revisión de 44, §6](revision_44.md). La construcción de la forma se revisa por separado en [revisión de 56, §§1–3](revision_56.md). Aquí compruebo la aplicación, incluida la estimación en horizonte infinito, sin usar ninguna comparación en ley para alturas arbitrariamente grandes a $\ell$ fijo.

## 1. Parámetros y signos

La pendiente es duración por fila. Uso $\nu'= \nu+3$ en [55], por tanto $\xi=1/(2000\nu')$, $e_d=\ell^{-1/500}d^\xi$ y el piso de $K^f$ es $-\ell^{10+4\nu'}$. En la comparación con la forma se usa $K^0=\max(K^{\rm raw},0)$ y se conserva el valor $-\infty$ de $K^{\rm raw}$ en inviabilidad. Todas las filas son procesos de Poisson independientes de tasa uno. No hay condicionamiento en la viabilidad.

Para $q=\lfloor\ell^{\nu+2}\rfloor$ se tiene $\ell^\nu<q\le\ell^{\nu'}$ y $[3\ell/4,5\ell/4]\subset J_q$ finalmente, pues el recorte relativo de [44, §1] es $O_\nu(\ell^{-1/1000}\log\ell)$. Las alturas anteriores contienen el mismo intervalo. En $0.9\ell\le\lambda\le1.1\ell$, [55, (2)] con $i=m_0$, $j=q$ da, con los coeficientes de [43, (1)](43_consistencia_de_centros.md),
$$
 |A_q-a|/\sqrt\ell+\sqrt\ell\,|B_q-b|
      \le C e_{m_0}m_0^{-1/3}=o(\ell^{-1/200}).
$$
En la referencia $a-\lambda b=\sqrt\lambda$ y $b-1=\lambda^{-1/2}$. Resultan (3), $Z(V)>0$ para $V\ge0$ y la condición de [44, (7)]. El signo estricto de $B_q-1$ es necesario para controlar el infinito a partir de la cuenta de Poisson.

## 2. Exceso con origen entero determinista

El supremo que define $X(j)$ es numerable. Para acotar su ley se puede trasladar el origen fijo $j$ a cero por estacionariedad de las filas. Compruebo las tres zonas antes de seleccionar posiciones.

* Para $\mu=V/q\in[3\ell/4,5\ell/4]$ el cambio de carta de [43, (4)] compara el **mismo** par de puntas físicas. Con $z=(V-q\lambda)/w_q(\lambda)$, su término explícito es $-4z^2/(1+\sqrt{\mu/\lambda})^2$ en unidades de $s_q(\lambda)$. El error $O(e_q(1+|z|)^2)$ se absorbe en $Ce_q-cz^2$ al sumar ese término. Se puede aplicar aun cuando $|z|>R_e$, pues es una comparación determinista de centros para $\lambda,\mu\in J_q$. La única estimación de momentos es en $(0,0)$ en la carta de $\mu$, con $s_q(\mu)/s_q(\lambda)=\sqrt{\mu/\lambda}$ acotado. Reemplazar el peso crudo por $K_q^f$ aumenta la parte positiva. Por [55, §1, parte 3] cada exceso normalizado tiene momento de orden $k$ acotado. La potencia $k$ de su máximo se acota por la suma sobre $O(\ell^{\nu+3})$ enteros.
* En las demás duraciones hasta $V_0=\ell^{\nu+6}$, $|\sqrt{V/(q\lambda)}-1|$ tiene una cota inferior positiva. En [44, (8)] el término negativo de orden $q^{2/3}$ vence al error $C\ell^{-1/200}q^{2/3}$ y al polilogaritmo. Se admite el grado polinómico $\nu+6$ de la ventana física. Sea $F$ el fallo de la cota simultánea y $Y$ el total de marcas en las $q$ filas hasta $V_0$ desde el origen. La contribución al momento del máximo normalizado es a lo sumo $s_q^{-k}(\mathbb EY^{2k})^{1/2}\Pr(F)^{1/2}$. El factor de momentos es polinómico dado que $Y$ es de Poisson de media $qV_0$. Basta elegir la potencia de fallo después del orden $k$ para obtener una cota por uno.
* Para $V>V_0$ entero, los $q-1$ cortes interiores redondeados hacia abajo, junto con $n_0=0,n_q=V$, forman una lista no decreciente. Cada fila se cubre con $[j+n_{i-1},j+n_i+1]$. Para una lista fija la suma de cuentas tiene ley de Poisson de media $V+q$ por independencia entre filas, aunque los intervalos se solapen en el tiempo. Hay a lo sumo $(V+1)^q$ listas. La unión cubre la selección por la trayectoria sin condicionar las cuentas en el vector elegido. Para $h=c_1/\sqrt\ell$ el exponente antes del costo de la unión satisface
$$
 \begin{split}
 (V+q)(e^h-1)-h(Z(V)+s_q x)
 &\le -h(B_q-1)V-hq(A_q-\lambda B_q-1)\\
 &\quad +C h^2(V+q)-h s_q x\\
 &\le -c_2 V/\ell-c_1 q^{1/3}\sqrt{\lambda/\ell}\,x .
 \end{split}
$$
Aquí $c_1$ es una constante positiva suficientemente pequeña. Por monotonía de $\log(1+V)/V$ se tiene
$$
 \sup_{V\ge V_0}\frac{\ell q\log(1+V)}V
               =O_\nu(\ell^{-3}\log\ell)=o(1).
$$
Después de la unión y la suma en $V$ queda a lo sumo $C\ell\exp(-cV_0/\ell)\exp(-c x)$ para $x\ge0$. Este máximo tiene todos los momentos fijos uniformemente acotados.

Basta combinar los momentos y aplicar Markov. Incluso $C_k\ell^{\nu+3}x^{-k}$ basta en (4). Conservo el exponente $\nu+4$ del texto en lo que sigue.

## 3. Selección con los relojes

Para cada índice $i$ se usa el campo completo $(X_i(j))_{j\in\mathbb Z}$ sobre su bloque de filas. Los campos son independientes entre bloques, incluidos sus horizontes infinitos. En un bloque no se factoriza nada. Para $l$ bloques marcados, una lista fija de sus índices y sus posiciones enteras no decrecientes en $[0,N]$ cuesta $p_x^l$. Las repeticiones de posiciones están permitidas. La cuenta de listas es
$$
 \binom{n}{l}\binom{N+l}{l}
 \le (en/l)^l\big(e(N+l)/l\big)^l
 \le \big(Cq\ell(n/l)^2\big)^l .
$$
Esto prueba (5) para $N=\lfloor nq\lambda\rfloor$, con independencia sólo en las listas deterministas de la unión.

Con $a_x=\sqrt{Cq\ell p_x}$ y $b=n a_x$ la suma de probabilidades está acotada por $\sum_{l=1}^n\min(1,(b/l)^{2l})$. Para $b<1/2$ es $\le Cb^2\le Cb$. Para $b\ge1/2$ se pagan a lo sumo $2b$ términos por uno y una cola geométrica de razón $1/4$, también $O(b)$. Al combinar con $L_n(x)\le n$ resulta $\mathbb E L_n(x)/n\le C\min(1,a_x)$.

Para cada realización, la suma de excesos de cualquier lista se integra por niveles. El máximo de las integrales queda por debajo de la integral de los máximos, aunque distintas listas ganen en distintos niveles. Todo es medible por la finitud de las listas y el supremo numerable del §2. Por Tonelli y (4), la cola de la integral de (6) a partir de $\ell^\beta$ está acotada por
$$
       C_k\ell^{(2\nu+7)/2+\beta(1-k/2)}
                             /(k/2-1).
$$
Sirve $k>\max(2,(2\nu+7)/\beta)$, fijo antes de hacer crecer $\ell$. La otra parte es $\le\ell^\beta$. El control es uniforme para **todo** entero $n\ge1$.

Si hay viabilidad, tómese cualquier cadena óptima y cortes entre bloques con $t_0=0,t_n=nq\lambda$. Para $j_i=\lfloor t_{i-1}\rfloor$ y $V_i=\lceil t_i\rceil-j_i$, cada peso de la cadena en el bloque es a lo sumo
$$
 K_q^{\rm raw}(j_i,j_i+V_i)
     \le Z(t_i-t_{i-1})+2B_q+s_q X_i(j_i).
$$
Se ha ampliado el intervalo conservando las puntas cerradas. Los $j_i$ satisfacen las restricciones de (6), incluso si la última salida es $N+1$, ya que el supremo de duración en $X_i$ no tiene tope. No es necesario concatenar las cadenas en los intervalos ampliados. Sólo se suman las rectas en las duraciones originales, con resultado $nqA_q$. Esta desigualdad vale simultáneamente para cualquier elección de los cortes. En inviabilidad $K_{nq}^0=0$ y el lado derecho es positivo. Al dividir por $nq$ se absorbe $2B_q/q$ en $C_\beta\ell^\beta s_q/q$. Por [56, (2)] se pasa a $n\to\infty$ a $\ell,\lambda,q$ fijos. La cota obtenida en (7) es uniforme en $\lambda$ porque lo son las constantes anteriores. No se intercambian el límite en $n$ y el de $\ell$.

## 4. Cota por debajo y cambio de altura

En el presupuesto de [56, (1)] se permite $T=\max(q\lambda-1,T_q)$. La última primera visita está incluida en la franja por la convención cerrada. Por la ley de suma de $q$ exponenciales de [56, §2],
$$
 \mathbb E(T_q-q\lambda+1)_+
    \le 2\mathbb E e^{(T_q-q\lambda+1)/2}
    =2^{q+1} e^{-(q\lambda-1)/2}<1.
$$
Por tanto $\mathbb ET\le q\lambda$ y hay viabilidad casi segura. Se tiene trayectoria a trayectoria $K_q^{\rm raw}(0,T)\ge K_q^0(0,q\lambda-1)\ge K_q^f(0,q\lambda-1)$. Las estimaciones de franja se aplican a la última variable, de duración **determinista**. En su carta $z=-1/w_q(\lambda)$, [45, (2)](45_momentos_por_franjas.md) da esperanza $\ge q A_q-B_q-C s_q$. Por (3) y la definición de $g$ resulta la cota inferior escrita.

En particular para $\beta=1/10$,
$$
 \sup_{0.9\ell\le\lambda\le1.1\ell}
 \frac{q|g(\lambda)-A_q(\lambda)|}{s_q(\lambda)}
                       \le C\ell^\beta .                         \tag{R1}
$$
Por [55, (2)] se transporta a $m_0\le d\le\ell^\nu$ con costo adicional $Ce_d$ y el factor de cambio de unidades es $(d/q)^{2/3}$. Se tiene $\ell^\beta(d/q)^{2/3}\le C\ell^{1/10-4/3}=o(e_d)$ ya que $e_d\ge\ell^{-1/500}$. Queda (8).

## 5. Apoyos y extensión de las cartas

Por finitud y concavidad en el intervalo abierto existen ambas derivadas laterales y todo $b_*$ entre la derecha y la izquierda es una pendiente de apoyo. Para $\lambda$ en el intervalo de §1 de [57] las dos pendientes auxiliares $\mu_\pm=\lambda\pm\sqrt{e_d}w_d/d$ están en el de (8), pues $w_d/(d\lambda)=2d^{-1/3}$ y $d\ge m_0$. Los cocientes de escalas son $s_d(\mu)/s_d(\lambda)=\sqrt{\mu/\lambda}$ y $w_d(\mu)/w_d(\lambda)=\mu/\lambda$. En [43, (4)] el valor explícito para $z=\pm\sqrt{e_d}$ y el residuo son $O(e_d)$. Sumando (8) en ambas cartas se obtiene el error de valor de §5 de [57].

Para $\Delta>0$ se tiene
$$
 \frac{g(\lambda+\Delta)-g(\lambda)}{\Delta}
    \le b_*\le
 \frac{g(\lambda)-g(\lambda-\Delta)}{\Delta}.
$$
Dividir el error normalizado por $\sqrt{e_d}$ da la segunda desigualdad de (1). Por debajo de $m_0$ los centros permanecen iguales a los de $m_0$ y ambos factores $d/s_d$ y $w_d/s_d$ decrecen, respectivamente como $d^{2/3}$ y $d^{1/3}$. Esto extiende las cotas **deterministas** sin usar momentos de franjas de altura menor que $m_0$. La identidad $a-\lambda b=\sqrt\lambda$ da (2). Los coeficientes por dos medias de [55, (3)] se admiten por (4) de esa nota para $d\ge m_0$.

En particular dos apoyos en $\lambda$ distan a lo sumo $C_\nu\sqrt{e_d}/(\sqrt\lambda\,d^{1/3})$. Para cada $L>0$ basta fijar primero $\nu>\max(1,3L)$, después $\ell=\lambda$ y $d=\lfloor\ell^\nu\rfloor$. La forma de [56] es intrínseca y no cambia con $\nu$. Se obtiene el diámetro $O_L(\lambda^{-L})$. Esta información no implica diferenciabilidad a cada $\lambda$ finita.

## 6. Mejora de la cota de pendiente

Se puede evitar la raíz cuadrada de (1) estimando primero los apoyos a altura $q$, con menor precisión en las unidades de $q$. Para $\lambda\in[0.95\ell,1.05\ell]$ tomemos
$$
             \Delta_q=w_q(\lambda)/q,\qquad
             \mu_\pm=\lambda\pm\Delta_q .
$$
Ambas pendientes pertenecen al intervalo de (R1) para $\ell$ grande. Se usa [43, (4)] en $q$ con $z=\pm1$, cuyo término explícito y error son acotados. Por (R1) en las tres pendientes y comparabilidad de $s_q$,
$$
 q\big|g(\mu_\pm)-g(\lambda)-B_q(\lambda)(\mu_\pm-\lambda)\big|
             \le C\ell^{1/10}s_q(\lambda).
$$
Las dos secantes del §5 implican $w_q |b_*-B_q|/s_q\le C\ell^{1/10}$. Ahora, para $m_0\le d\le\ell^\nu$, [55, (2)] da
$$
 \frac{w_d}{s_d}|b_*-B_d|
    \le C e_d+C\ell^{1/10}(d/q)^{1/3}
    \le C' e_d ,
$$
pues $1/10-2/3<-1/500$. Aplicando de nuevo el argumento de la base y [55, (4)] en sus respectivos rangos resulta, con cualquiera de los apoyos,
$$
       d|g(\lambda)-A_d|+w_d|b_*-B_d|
                  \le C_\nu s_d\widetilde e_d.                   \tag{R2}
$$
Se conserva el mismo $q$ y el mismo exponente $\nu+3$ en la entrada de [55]. No se necesita regularidad adicional de la forma.

## 7. Consecuencias de (R2)

**Cambio de centro en las pruebas.** Para $m_0\le d\le\ell^\nu$ se puede usar el centro
$$
          d g(\lambda)+ b_*(V-d\lambda).
$$
Es aditivo en cortes físicos para una pendiente de apoyo fija común a las piezas. En un intervalo de diámetro $1\le R\le R_e$ el cambio en el núcleo finito normalizado tiene norma $L\le C e_d R=o(1)$. Así se mantienen las cuatro pruebas de [55, §1, parte 1] con tamaño $C'e_d$ y constantes fijas, por [39, (8)](39_pruebas_de_distancia.md) con $H\ge h$ y $\rho_0\le\rho$. Las hipótesis de una ley para esta aplicación provienen de [45, (2)] y del acoplamiento de [46, §5](46_tubos_y_cortes.md). En (S) se hace el mismo cambio en ambas copias de la ley real. Para $D<8L$ basta el costo $3L$ ya que $(1+D/R^\rho)^{-h}$ queda acotado por debajo por una constante positiva. Se usa $R\le R^p$.

En estas pruebas se puede tomar también $K_d^0$ en vez de $K_d^f$. Por [44, §2] en la ventana determinista, cambiar todos los pisos cuesta menos que cualquier potencia de $\ell^{-1}$ en media, incluso con las dos copias, pues el tamaño del piso es polinómico y todos los máximos son 1-Lipschitz en la norma del núcleo. El costo se absorbe aun en las pruebas fuertes por $D\le R_e^2$ y $h$ fijo. La versión con valor $-\infty$ en inviabilidad no admite sin más la prueba de media.

También se puede conservar el prefactor uno del tamaño de las pruebas para este centro, por el argumento de [revisión de 55, §7](revision_55.md). En efecto, apliquemos la deducción anterior con $\widehat\nu=2\nu+3$ en lugar de $\nu$, de modo que el grado usado en [55] es $2(\nu+3)$. El centro por la forma y el apoyo elegido son idénticos, mientras que $\widehat\xi=\xi/2$ y $\widehat e_d=d^{-\xi/2}e_d$. Los exponentes de [55, §2] satisfacen $\widehat\rho\le\rho$, $\widehat h\ge h$, así que los descuentos fuertes son al menos los pedidos. Para $K_d^0$ no hay cambio de piso y para $K_d^f$ se paga como antes. En el rango $m_0\le d\le\ell^\nu$ el factor $C_{\widehat\nu} d^{-\xi/2}$ es finalmente menor que uno. Esto es una consecuencia posterior al cierre de [55].

**Curvatura a distancias polinómicas.** Para $m_0\le d\le\ell^\nu$, $\lambda,\mu\in[0.95\ell,1.05\ell]$, $z=d(\mu-\lambda)/w_d(\lambda)$ y apoyos cualesquiera $b_\lambda^*,b_\mu^*$, se sigue
$$
 \begin{split}
 \frac{d}{s_d(\lambda)}
 [g(\mu)-g(\lambda)-b_\lambda^*(\mu-\lambda)]
   &= -\frac{4z^2}{(1+\sqrt{\mu/\lambda})^2}
                         +O_\nu(e_d(1+|z|)^2),\\
 \frac{w_d(\lambda)}{s_d(\lambda)}
 \big|(b_\mu^*-b_\lambda^*)-(\mu^{-1/2}-\lambda^{-1/2})\big|
   &\le C_\nu e_d(1+|z|).
 \end{split}                                                     \tag{R3}
$$
En la primera se usa [43, (4)] y (R2) en ambas cartas, con costo $O(e_d |z|)$ para la parte lineal en la carta de $\lambda$. La segunda se obtiene de [43, (3)] y (R2) pues $d^{1/3}|\mu-\lambda|/\ell=2(\lambda/\ell)|z|$. Para $|\mu-\lambda|\ge\ell^{-L}$ con $L>0$ fijo se puede tomar $\nu>3(L+1)$ y $d=\lfloor\ell^\nu\rfloor$, de modo que $|z|\ge1$ finalmente. Los dos términos principales, el de valor y el de variación de pendiente, tienen entonces módulos comparables con $z^2$ y $|z|$ en las unidades respectivas. Ambos errores relativos son $O_L(\ell^{-3/2000})$. La primera fórmula también da la aproximación parabólica en desplazamientos acotados cuando $d\to\infty$.

Estas deducciones son sobre centros deterministas y pruebas de una franja. La unión del §3 justifica específicamente la selección ordenada necesaria para la forma. No da una comparación en ley de franjas condicionadas por una trayectoria ganadora, ni identifica por sí sola la ley conjunta del campo.
