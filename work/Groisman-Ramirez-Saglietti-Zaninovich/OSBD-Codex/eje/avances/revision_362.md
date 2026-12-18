# Revisión adversarial de [362] · Entradas simultáneas en la semirrecta

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [362, §§1–3](362_entradas_simultaneas_en_la_semirrecta_hasta_el_eje.md), SHA-256 `48047a72342c59ec2fdc07f3ac6d5ba2d16b2111cd75897afca72b36933e6fea`. Se sostienen (1)–(5) y las consecuencias bajo (6) y bajo inclinación efectiva con límite finito. No encontré una objeción matemática pendiente. La clave para los perfiles arbitrarios es que cada término del supremo se compara con **el mismo argumento del dato**. El error de malla afecta sólo al paisaje.

## 1. Insumos y versiones

Las demás huellas son prefijos SHA-256. Contrasté las hipótesis y los usos de las siguientes entradas.

* [360, (1)–(2) y §3](360_teorema_de_semilla_unificado_con_la_auditoria_interior.md) `b4cedc222cc6b988` y [su dictamen, §§3–5](revision_360.md) `250202dc068e147e`. Se utiliza el acoplamiento de la semilla, el acceso simultáneo y los momentos de supremos en compactos. La parametrización y los signos corresponden a [208, (3)–(4)](208_forma_dual_y_curvatura_media.md) `e6d08132f68154dd` y [325, (9)](325_varianza_y_curvatura_con_errores_sumables_hasta_radio_cero.md) `9c3bed007210d13f`.
* [361, (1) y §§3–4](361_descuento_cuadratico_y_lineal_en_toda_la_region_del_eje.md) `d9cb2f87a2dffe77` y [su dictamen](revision_361.md) `d3b4b7f385b8f895`. La versión empleada ya tiene lectura favorable separada. Basta la desigualdad de extremos con peso en el destino y traslación determinista. El control es de los relojes ordinarios, por lo que puede realizarse en los mismos experimentos de [360].
* [59, §1](59_transferencia_osbd.md) `ee11e302642973a4` y [326, §§1–2](326_osbd_hasta_el_eje_sin_restriccion_de_crecimiento.md) `4381f4a96a32cd89` para la regla de máximo, el piso y las convenciones. Para los momentos de la norma del paisaje en compactos se dispone también de [291, §2](291_tres_cartas_y_tracy_widom_en_un_regimen_superpolinomico.md) `7986eed44eba5379` y [87, §6](87_tasa_del_campo_en_un_dominio_creciente.md) `05b957ece069efd0`.
* En la línea interior cotejé en sólo lectura [OTROS_DATOS, §4](../../avances/auditoria_kpz/OTROS_DATOS.md) `9abccf00f28cf5d9`, [cierre_datos, §5](../../avances/auditoria_kpz/lecturas/cierre_datos.md) `a0fdf2e34b47845a` y [el corte anterior N275, §4](../../avances/auditoria_kpz/revisadas/OTROS_DATOS_v2.md) `912e12aaa70a0570`. La segunda lectura remite a N262, conservado como N275. El texto de su §4 coincide con el de la versión N276 citada en [362]. Es un antecedente de la orientación y del régimen del plano, sin dependencia lógica adicional. Las restricciones de independencia de perfiles del §1 de ese texto corresponden a una afirmación distinta de ley conjunta.

## 2. Traslación y recorte parabólico

Fijo $\mathcal C$ compacto no vacío con $t-s\ge d_{\mathcal C}>0$ y tomo $s_0,D$ deterministas con todos los tiempos estrictamente entre $s_0$ y $s_0+D$, $D\ge1$. En [361] se usa la losa de largo reducido $DK$, $M=c^{-1/2}$, $B'=D^{1/3}B$ con $B=K^{1/3}$. Se trasladan el tiempo físico por $Ts_0$ y las columnas por $n_0=\lfloor Ks_0\rfloor$. Para el origen desplazado y el destino quedan
$$
 \begin{aligned}
 a&=K(s-s_0),& b&=K(t-s_0),\\
 i'&=\lfloor Ks+w_T(x+u)\rfloor-n_0,& j'&=j-n_0,\\
 X&=(i'-a)/(B')^2,& Y&=(j'-b)/(B')^2 .
 \end{aligned}
$$
Se tiene $\delta=(t-s+1/K)/D\asymp1$, $|Y|\le C$ y
$$
 Y-X=\frac{w_T}{(B')^2}(y-x-u)+O((B')^{-2}).
$$
El resto es uniforme incluso para $u$ sin cota. Por [360, §3], tanto $w_T/(B')^2$ como $MB'/a_T$ están entre constantes estrictamente positivas y finitas. La semilla normalizada de [362] es exactamente $(MB'/a_T)\mathcal H/B'$ en estas coordenadas. Para $u$ superior a una constante, $|Y-X|\ge d_1u$ y [361] descuenta al menos $d\min(u^2,Bu)$, con $d>0$ independiente del orden de momento. En $u$ acotado basta aumentar la variable de control en una constante. El peso con $Y$ carece de crecimiento en $u$. Esto da (2) en un único marco para todo el compacto, incluidas las variantes temporales. Se usa el premio crudo. Si la fila de inicio excede a $j$ o el acceso falla, el lado izquierdo vale $-\infty$.

Para (3) fijé $R$ y consideré
$$
 X_R=\sup_{z\in\mathcal C,\,0\le u\le R}
                (\mathcal L(x+u,s;y,t)+du^2)^+ .
$$
Es medible por continuidad. Con $B\ge R$, (2) da $X_R\le Z_T+E_{T,R}$, aumentando $Z_T$ a su parte positiva, donde $E_{T,R}$ es el error uniforme **crudo** de [360] sobre $\mathcal C_R$. Para $Q$ finito, $X_R\wedge Q\le Z_T+(E_{T,R}\wedge Q)$. El último sumando tiende a cero en toda norma fija por acotación y convergencia en probabilidad, también con normas exteriores. Se pasa primero $T\to\infty$, después $Q\to\infty$ y finalmente $R\to\infty$ por enteros. La cota de momentos de $Z_T$ es independiente de $R$. Se obtiene $Z_\infty$ con todas las normas requeridas sin tomar momentos de un error que puede valer infinito.

## 3. Malla, datos sin regularidad y piso

El reinicio se lee mediante los mismos relojes bilaterales de [360] en cada intervalo, cambiando el dato inicial como prescribe $H^f$. La actualización por máximo y suma de uno se distribuye sobre el máximo de las evoluciones desde cada entrada individual. Esto vale para alturas reales o $-\infty$, incluso si se permite un cobro en el extremo inicial. Al partir de $i+m$ no se necesita ninguna fila anterior. La suma del dato y la semilla, al centrar en $i$, es en unidades normalizadas
$$
 \frac{H_{Ts,Tt}(i+m,j)+r(j-i-m)-T(t-s)v(r)}{a_T}
             +\sup_{m\le w_T u<m+1}f(u).
$$
Puesto que $\lfloor Ks+w_T(x+m/w_T)\rfloor=i+m$ exactamente, se puede escribir el campo con piso como
$$
 \max\left\{b_T(z),\,
    \sup_{u\ge0}\left[A_T(x+\pi_T(u),s;y,t)+f(u)\right]\right\},
 \quad
 \pi_T(u)=\frac{\lfloor w_Tu\rfloor}{w_T},\qquad
 b_T(z)=\frac{r(j-i)-T(t-s)v(r)}{a_T}.
$$
Aquí las filas fuera de la banda aportan $-\infty$. La opción $b_T$ incorpora una sola altura física cero. Reemplazar por cero las semillas inviables antes de agregar el dato podría crear competidores espurios. Al recortar en $R$ se intersecta cada celda con $[0,R]$, incluida la posible celda final reducida al punto $R$. Celdas vacías aportan $-\infty$.

Se tiene $0\le u-\pi_T(u)<1/w_T$. Se conservan el valor y la posición de cada pago $f(u)$ en la variable de optimización, aunque el origen de la semilla se redondee. Esto cubre picos puntuales fuera de la malla, supremos que no se alcanzan, celdas de valor $-\infty$ y perfiles finitos sólo en cero. No se aproxima $f$ por valores muestreados. El dato en la primera fila puede ser positivo, pues $0\le P_0^f\le a_T(A+L/w_T)$. Con o sin acceso, el valor recortado con piso domina $A_T^+(z)$ gracias a $f(0)=0$ y $b_T(z)$. El análogo continuo domina $\mathcal L(z)$.

## 4. Colas, momentos y simultaneidad

Para $w_T\ge1$, $u>R\ge2$ y $B\ge R$, se tiene $\pi_T(u)\ge u-1\ge u/2$, de donde
$$
 d\min(\pi_T(u)^2,B\pi_T(u))\ge dRu/4.
$$
Para $A,L$ fijos basta tomar $R$ tan grande que $A\le dR^2/16$ y $L\le dR/16$ para que, descontado el dato, quede una pérdida de al menos $dR^2/8$. La misma cuenta sirve en (3). Por los competidores en cero, el error del recorte es a lo sumo $(W-dR^2/8)^+$, con $W=Z_T+\sup_{\mathcal C}|A_T^+|$ o $Z_\infty+\sup_{\mathcal C}|\mathcal L|$, respectivamente. Ambas familias tienen momentos uniformes de cada orden fijo por (2)–(3) y [360]. Para $q>p$,
$$
 \|(W-dR^2/8)^+\|_p
 \le (dR^2/8)^{1-q/p}\|W\|_q^{q/p}.
$$
Con $q>p(1+N/2)$ se obtiene el precio anunciado para cualquier $N$ fijo. El requisito $B\ge R$ se cumple eventualmente a cada $R$ fijo. Para acotar el valor completo en módulo basta un solo recorte grande fijo, la cota inferior anterior y el máximo entre $b_T\le A_T^+$ y $Z_T+A+LR$ como cota superior recortada. Esta cuenta excluye pérdidas de integrabilidad en los casos de acceso fallido.

Ahora $j-i\ge Kd_{\mathcal C}-Cw_T-1$ supera a $w_T R$ eventualmente. El acceso simultáneo en $\mathcal C_R$ de [360, §3] cubre todas las puntas redondeadas y todas las convenciones de extremos. En el acierto $H^f\ge0$ para todo perfil por la entrada en cero, y también en el recorte. Los dos supremos recortados se comparan índice a índice omitiendo los $u$ donde $f(u)=-\infty$ en ambos. La diferencia en módulo queda acotada por
$$
 \sup_{\mathcal C_R}|A_T^+-\mathcal L|
             +\omega_{\mathcal C_R}(\mathcal L,1/w_T).
$$
Hay al menos un índice finito y no se resta un infinito de otro. El primer término tiende a cero en toda norma fija. El segundo también, por continuidad y dominación por $2\sup_{\mathcal C_R}|\mathcal L|$. En el fallo de acceso basta la norma $2p$ uniforme de los máximos recortados en módulo multiplicada por la probabilidad de fallo elevada a $1/(2p)$. Esto justifica el paso a $L^p$ incluso procediendo antes de retirar el recorte. Haciendo crecer después $R$ queda (1). Sin piso se requiere sólo el acceso de la semilla original para identificar todos los valores crudos con los de piso en el compacto. Si se permite el dato finito únicamente en cero, un fallo de acceso de probabilidad positiva a tamaño finito impide deducir normas para el crudo.

Todos los mayorantes son comunes a la familia, con los controles medibles de [360]–[361] o sus envolventes exteriores. No se necesita una unión en los perfiles ni una hipótesis de independencia del perfil frente a los relojes. Para $f$ fijo el campo límite hereda el módulo del paisaje en una ampliación aleatoria finita, común a todos los $f$ con los mismos $A,L$, pues (3) excluye simultáneamente la cola frente al valor en cero. Esta equicontinuidad compara dos puntas para un mismo $f$. No asegura continuidad de una selección que cambie el dato al cambiar la punta. La representación de un perfil discreto admisible con $P_0=0$ es exacta porque cada celda contiene un único punto de la malla $\{m/w_T\}$.

## 5. Signos y plano nulo

Para $f(u)=\lambda u$ el supremo de cada celda es $\lambda m/w_T$ si $\lambda\le0$ y $\lambda(m+1)/w_T$ si $\lambda>0$. En el segundo caso queda un excedente común $\lambda a_T/w_T$, aun cuando el borde derecho esté excluido. El máximo con cero es 1-Lipschitz y el precio normalizado es $\le L/w_T$. Por tanto la afirmación para las alturas afines es uniforme en $-\infty<\lambda\le L$.

Cuando $\lambda\to-\infty$, para todo $\varepsilon>0$ la parte $u\ge\varepsilon$ de (5) está acotada por $Z_\infty-|\lambda|\varepsilon$ y acaba por debajo de $\inf_{\mathcal C}\mathcal L$. En $0\le u\le\varepsilon$ el exceso es a lo sumo el módulo espacial de $\mathcal L$ en esa ampliación. Para $\lambda\le0$ el valor está entre la semilla y (5) a $\lambda=0$, con momentos de sus normas uniformes de todo orden fijo en el compacto. Se obtiene el límite uniforme en esas normas. Para pendientes en un rango acotado se usa el mismo recorte común y un costo $R|\lambda-\lambda'|$ en el recorte.

El plano nulo corresponde a $\lambda_T=r w_T/a_T$, con signo positivo delante de $r$. Si $c\to0$, $r\sim-M$, $a_T\sim MB$ y $w_T\sim2B^2$, luego $\lambda_T\sim-2B$. En un compacto interior el factor $\tau/\sigma$ en $\lambda_T=(\tau/\sigma)rT^{1/3}$ es positivo y está acotado con su inverso. Bajo (6) el orden entre semilla y plano da el mismo error límite nulo simultáneamente para todo dato intermedio. Si $\lambda_T$ converge a un real se puede aumentar el techo fijo $L$ para cubrir la cola de la sucesión y se obtiene (5) con esa inclinación. Tal sucesión no podría tener una subsucesión hacia $c=0$ y exigiría precio cero interior. [362] no presupone ese hecho.

El acoplamiento sigue siendo uno por sucesión determinista de direcciones, sin extender el rango a $c\uparrow1$. La comparación permite evaluar el mismo dato aleatorio en ambos lados bajo las convenciones de medibilidad del enunciado. No identifica una ley independiente de la regla de selección.
