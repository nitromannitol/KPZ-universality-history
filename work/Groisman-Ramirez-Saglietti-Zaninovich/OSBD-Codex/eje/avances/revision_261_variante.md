# Segunda revisión de [261] · Martingala para el certificado superior

**14 de diciembre de 2026. Dictamen favorable.** Verifiqué la [variante del primer dictamen, §6](revision_261.md), SHA-256 abreviado 14232b4ea2377cb4, para la versión 8c9a6e0e4badaa0e de [261](261_certificados_bilaterales_para_la_forma_y_sus_apoyos.md). Se puede integrar en lugar de la aplicación de [223]. Confirmo el costo $27/2$ en el logaritmo, el ancho $O_\nu(\sqrt{\lambda/m}\log(2+T))$ y la altura de grado $2Q+2$. Al integrar el §6 hay que incluir la cota explícita del apoyo que figura en el §3 del dictamen y usar la intersección con $[\lambda,a(\lambda)]$ para $m<64$.

## 1. Fuentes y dependencia efectiva

Cotejé en la línea de densidad fija [B, §§1, 2 y 2.1](../../notas/B/OSBD_presion_cubica.md), 8501c429bd373fb1. Coinciden orientación, tasa uno, precio $-si$ del origen $i$ y cambio de la lista al anteponer una marca. El [control de equilibrio, §2 punto 2](../../CONSOLIDADO_DENSIDAD_FIJA/control/equilibrio.md), edcb723099e1a333, y la [lectura de preliminares, §5](../../avances/auditoria_kpz/lecturas/preliminares.md), 1aa533f39329c50b, revisan el mecanismo con entrada estacionaria. La extensión por medias temporales está en B §2.1. La verificación independiente de esa extensión figura aquí en §§2–3. En particular, la cola enunciada allí para compactos no se extrapola a pendientes divergentes.

Bastan la dinámica de [59, §§1–2](59_transferencia_osbd.md) y la ley de grandes números en primera media de [208, (1)–(2)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd, para cada recta fija. Denoto por $\mathcal V$ el flujo $v$ de [208, (1)] y uso la dualidad algebraica de [208, (3)]. Esa parte de [208] se deduce de las visitas de [56, (2)](56_forma_de_visitas.md), del acceso por exponenciales y del conteo de palabras. Para $G(0)=1$ alcanza encerrar $G(c)$ entre $1$ y $1+2\sqrt c$ por [56] y [67, (2)](67_defecto_medio.md). No intervienen regularidad interior, equilibrio, tasas de mezcla ni una estimación de [261] para justificar el límite inicial.

## 2. Compensación para listas deterministas

Fijo $s\in\mathbb R$. Para $h_i(0)=-si$, el valor $h_i(t)+si$ tiene ley $W_t(s)$ por traslación al destino cero. El perfil en toda la recta se construye localmente por el cono de [208, §1]. En cada horizonte finito $R$, la accesibilidad hacia atrás desde $(R,i)$ contiene la de cualquier tiempo anterior con el mismo destino, pues se puede esperar. Hay sólo finitas marcas en las filas del cono. La altura es no decreciente y tiene primer momento finito hasta $R$ por la cota de palabras de [208], ampliando $R$ a uno si hace falta. Esto justifica también la integrabilidad de los gradientes en tiempo acotado.

Para $\eta_i=h_{i-1}-h_i$ se tiene $\mathbb E\eta_i(t)=s$. El salto en $i$ es $1+\eta_i^+$ con el valor anterior a la marca. La compensación usa este integrando predecible y la tasa uno. Los valores en instantes deterministas admiten cualquiera de las dos convenciones de borde. Así,
$$
 \int_0^R\mathbb E(1+\eta_i^+)\,dt=\mathbb E W_R(s),\qquad
 \frac1R\int_0^R\mathbb E|\eta_i|\,dt
       =2\left(\frac{\mathbb E W_R(s)}R-1\right)-s .
$$
El signo de $s$ es el correcto incluso para $s<0$. El segundo promedio queda acotado cuando $R\to\infty$. Para $F_A(h)=\max_i(A_i+h_i)$, el módulo de $F_A(h)-h_0$ se domina por el máximo de $|A_i|$ en el soporte más la suma de los módulos de los gradientes entre el soporte y cero. Esto acota $U_R(A)=R^{-1}\int_0^R\mathbb E[F_A(h(t))-h_0(t)]\,dt$ para cada lista. Se puede extraer una sola subsucesión determinista de $R$ enteros para todas las listas de soporte finito no vacío en $\mathbb Z$ con entradas finitas enteras. Jensen da $U(A)\ge F_A(h(0))$ en cada una.

Al actualizar $h_i$ se obtiene $F_{R_iA}(h)$ con $A_i+1$ en $i$ y $\max(A_{i-1},A_i+1)$ en $i-1$, usando los valores antiguos. Si $A_i=-\infty$ la lista no cambia. El incremento de **$F_A$** está entre cero y $1+\eta_i^+$. Al restar los dos $U_R$ se cancela el mismo $h_0(t)$, también para $i=0$. Se compensa entonces el máximo sin anclar y se obtiene
$$
 \sum_i\big[U_R(R_iA)-U_R(A)\big]
    =\frac{\mathbb E F_A(h(R))-F_A(h(0))}{R}.
$$
Para cada fila fija $h_i(R)/R\to\mathcal V(s)$ en primera media. El máximo sobre el soporte finito converge en la misma norma tras dividir por $R$, por la desigualdad del máximo de diferencias. Tanto aquí como en el miembro izquierdo sólo hay que pasar al límite en un conjunto finito para cada $A$. Para $p_i(A)=U(R_iA)-U(A)$ resultan $p_i(A)\ge0$ y $\sum_i p_i(A)=\mathcal V(s)$. La extracción no supone ni proporciona una ley estacionaria.

## 3. Exploración y uniformidad

En la losa ordinaria de duración $T$ se revelan las marcas en orden inverso desde la lista de único valor cero en el destino cero. Cada fila del soporte actual tiene tasa condicional uno por independencia de los incrementos aún no revelados. Las demás no alteran la lista. Anteponer cada marca mediante $R_i$ reproduce la regla exacta de semilla, de modo que $A(T)_{-n}=H_{0,T}(-n,0)$, incluido $-\infty$ sin acceso. En particular $U(A(0))=0$ y $U(A(T))\ge W_T(s)$ puntualmente. Es legítimo usar la lista elegida por los relojes porque las identidades deterministas ya valen en todo el espacio numerable de listas.

Para $\alpha>0$ la superaditividad de $e^{\alpha x}-1$ en $x\ge0$ acota la suma de las tasas de incremento relativo de $e^{\alpha U}$ por $c_\alpha=e^{\alpha\mathcal V(s)}-1$. Se detiene al procesar $k$ marcas en el soporte vigente, incluso si algún $p_i$ es cero. Hasta esa parada $\tau_k$, el soporte está en $[-k,0]$ y las entradas finitas entre cero y $k$. Por el generador de la cadena detenida,
$$
 \mathbb E\exp\{\alpha U(A(T\wedge\tau_k))-c_\alpha(T\wedge\tau_k)\}\le1 .
$$
El soporte se extiende una fila hacia la izquierda cada vez que suena el reloj de su borde izquierdo. Las esperas allí son exponenciales independientes de media uno y el soporte permanece consecutivo. Por tanto $D_T$ es Poisson de media $T$, y la finitud local de los relojes en ese número finito de filas excluye explosión. Fatou y la dominación puntual prueban
$$
 \mathbb E\exp\{\alpha(W_T(s)-T\mathcal V(s))\}
 \le \exp\{T(e^{\alpha\mathcal V(s)}-1-\alpha\mathcal V(s))\}.
$$
Esto vale para todo $T\ge0$, $\alpha>0$ y $s$ real determinista. Cada $s$ puede tener su propia subsucesión. La desigualdad final carece de umbrales dependientes de $s$, y permite variar $s$ con $T$ o la malla. No se ha condicionado en la pendiente de un máximo aleatorio. La dirección de Jensen sólo transfiere este lado de la desviación.

## 4. Malla y constante numérica

Por concavidad y $\lambda\le g(\lambda)\le a(\lambda)$, al prolongar una recta de apoyo hacia infinito y al comparar con $g(1+)\ge1$ se obtiene, para $\lambda\ge4$,
$$
 1\le b_\lambda\le 1+\frac{2\sqrt\lambda}{\lambda-1}\le\frac73,\qquad
 -2\sqrt\lambda\le s_*=\lambda b_\lambda-g(\lambda)
             \le \frac{2\lambda\sqrt\lambda}{\lambda-1}
             \le \frac83\sqrt\lambda .
$$
Por [208, (3)], $\mathcal V(s_*)=b_\lambda$. La cota asintótica original de [261, §3] para $|s_*|$ por sí sola no fija el umbral $64$.

Para $m\ge64$, $T=m\lambda\ge256$, $L=\lceil\sqrt T\rceil$, $\theta=\log(1+1/L)$ y $J=\lceil LT\rceil$ se tiene
$$
 (L+1)^{-1}\le\theta\le L^{-1},\qquad
 |\theta s_*|\le 8/(3\sqrt m)\le1/3 .
$$
El valor $e^{\theta s_*}$ está entre $2/3$ y $3/2$, luego cabe redondearlo en la malla a distancia $\le 1/J$ con $J\ge4096$. Para ese punto $x$, $s=\log(x)/\theta$ satisface $|s-s_*|\le 2/(J\theta)\le4/T$. Por [208, (1)] el flujo es 1-Lipschitz, luego $\mathcal V(s)\le7/3+4/T<3$. Con $u=2\theta\mathcal V(s)$,
$$
 0\le u\le6/\sqrt T\le3/8,\qquad
 T(e^u-1-u)\le Tu^2e^u/2\le18e^{3/8}<27 .
$$
En efecto la serie desde el grado dos tiene razón a lo sumo $1/8$ y da $e^{3/8}\le163/112$. Se requiere la cota $27$ en el punto de comparación, sin exigirla uniformemente sobre el resto de la malla.

Se traslada cada esperanza de $Z_T$ por separado y se usa Tonelli a destino común. El número de términos viables es $1+D_T$, de norma dos $\sqrt{T^2+3T+1}\le T+2$. Cauchy–Schwarz, sin independencia del máximo y el conteo, da
$$
 \log Z_T\le\theta T\mathcal V(s)+\log(T+2)+27/2.
$$
Por la vertical en $n=0$, $Z_T\ge e^{(b-1)T}\ge1$. Con $\rho=2^{-D}+(D+1)2^{-7D}$ de [261, (2)], la diferencia $\log(Z_T^{\rm fin}+\rho)-\log Z_T$ está entre cero y $\rho$. El mínimo de las cotas superiores de la malla, antes del redondeo, excede a $g(\lambda)$ a lo sumo en
$$
 \frac{4(\lambda+1)}{T}
       +\frac{\log(T+2)+27/2+\rho}{m\theta}.
$$
Aquí se resta $s$ y el valor en $s_*$ es $\lambda\mathcal V(s_*)-s_*=g(\lambda)$. La malla completa es determinista, sin costo de unión ni conocimiento efectivo de $s_*$. Se suma $1/m$ si se redondea el extremo superior como en [261].

## 5. Ancho y alcance del algoritmo

Para $m\ge64$ el exceso superior es $O(\sqrt{\lambda/m}\log(2+T))$ con constante absoluta, pues $1/\theta\le\sqrt T+2$. El extremo inferior de [261, §§1–2] dista de $g$ a lo sumo
$$
 |B_m-g|+\frac{6\cdot 2^m e^{-T/2}}m
              +T e^{-(5-e)mT}+\frac1m ,
 \qquad B_m=\mathbb E K_m^0(0,T)/m .
$$
Los dos términos exponenciales son $O(1/m)$ por $\lambda\ge4$. Para $\lambda$ fija, [56, (2)] da cierre. Para $\lambda\to\infty$ y $m\le\lambda^\nu$ con grado fijo, [67, (6)] en $z=0$, [43, §1](43_consistencia_de_centros.md) y [65, (1)](65_tasa_gue.md) dan
$$
 m B_m=m a(\lambda)+O(\sqrt\lambda\,m^{1/3})
                    -m(a(\lambda)-g(\lambda))
                    +O_\nu(\sqrt\lambda\,m^{1/3}) .
$$
Está incluido el rango bajo el umbral de comparación por [67, §4]. Así $|B_m-g|\le C_\nu\sqrt\lambda\,m^{-2/3}$ como en [260, tras (6)](260_serie_por_volumen_y_orden_arbitrario_con_dos_duraciones.md). Para $m<64$ se intersecta con $[\lambda,a(\lambda)]$, de ancho $2\sqrt\lambda\le16\sqrt{\lambda/m}$ antes de redondear. Se obtiene la tasa bilateral anunciada. La cota explícita del §4 para el exceso superior vale a entrada fija con $m\ge64$. La tasa bilateral en el régimen polinómico conserva una constante implícita en el extremo inferior.

Con los $P,Q$ de [261, §4], para las tres duraciones por fila $\lambda=\ell,\ell\pm\ell^{-P}$, la primera potencia de dos $m\ge\ell^{2Q+2}$ es menor que $2\ell^{2Q+2}$. Basta un solo grado $\nu>2Q+2$. Los anchos son $O_Q(\ell^{-Q-1/2}\log\ell)=o(\ell^{-Q})$. El costo adicional para las secantes es a lo sumo $4\ell^{P-Q}$, y su costo determinista es $O(\ell^{-P-3/2})$ por [64, (2)](64_curvatura_de_la_forma.md) con $H>P+2$. Se conserva la conclusión para todos los apoyos al acercarse al eje. A entrada fija siguen las salvedades de [261, §4] sobre diferenciabilidad. El nuevo $J$ es $O(T^{3/2})$. El grado de las alturas no acota el tiempo de enumerar todas las palabras.

También se recupera (3) de [261] con el $L$ antiguo, porque $L\ge\sqrt T$ mantiene la comparación y $1/\theta\le\sqrt{\lambda T}+2$ da el ancho anterior. Para la integración con la malla mejorada conviene retirar las remisiones a [223] del cierre y conservar la distinción entre el error certificado en cada caja y la estimación asintótica de cuántas cajas bastan.
