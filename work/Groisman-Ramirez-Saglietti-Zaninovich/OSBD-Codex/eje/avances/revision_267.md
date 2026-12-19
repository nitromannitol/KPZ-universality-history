# Revisión independiente de la martingala inversa y el certificado de la forma

**14 de diciembre de 2026. Dictamen favorable.** Revisé [267](267_martingala_inversa_y_certificado_de_la_forma.md), SHA-256 abreviado aed4718f1cfaf889, junto con [261](261_certificados_bilaterales_para_la_forma_y_sus_apoyos.md), 8c9a6e0e4badaa0e. Se sostienen (1), (2), el cierre a entrada fija, el ancho bilateral en grado fijo y la altura suficiente para los tres intervalos de valor. Coinciden con la [variante inicial, §6](revision_261.md), 14232b4ea2377cb4, y con el alcance de la [segunda revisión, §§1–5](revision_261_variante.md), 842ecaf3fad9feff. No encontré una brecha. Recomiendo explicitar en §2 la definición **con signo** $s_*=\lambda b_\lambda-g(\lambda)$ antes de acotar su módulo, como en [261, §3]. El valor absoluto por sí solo no determina el argumento de la dualidad. El signo usado en el cálculo es correcto.

## 1. Entradas, orientación y cuantificadores

Cotejé en lectura [B, §§1, 2 y 2.1](../../notas/B/OSBD_presion_cubica.md), 8501c429bd373fb1, y las comprobaciones del mecanismo estacionario en [control de equilibrio, §2 punto 2](../../CONSOLIDADO_DENSIDAD_FIJA/control/equilibrio.md), edcb723099e1a333, y [preliminares, §5](../../avances/auditoria_kpz/lecturas/preliminares.md), 1aa533f39329c50b. La variante con promedios temporales ya está en B §2.1. Verifiqué aquí su demostración con los insumos del eje. No se trasladan constantes para compactos de pendientes desde densidad fija.

Las filas son relojes independientes de Poisson de tasa uno en la ley ordinaria. Se usa la regla local de [59, §§1–2](59_transferencia_osbd.md), ee11e302642973a4. El avance cobra una marca de la fila de llegada. Al iniciar en $h_i(0)=-si$, el premio de un origen $-n$ hacia cero lleva $+sn$. El máximo $W_T(s)$ de [208, (1)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd, usa los premios de semilla crudos, incluido $-\infty$ en falta de acceso. Aplicar el piso cero antes del máximo lo haría infinito para $s>0$.

La convergencia en primera media de [208, (2)] se necesita para cada $s$ fijo. Su prueba usa la semilla acotada por las visitas en $n$ y $n+1$ filas, [56, (2)](56_forma_de_visitas.md), 86a13225ca7f4fb1, la conexión por exponenciales a una malla finita de direcciones interiores y el conteo de caminos para integrabilidad uniforme. En el extremo $c\downarrow0$ basta $1\le c\,g(1/c)\le1+2\sqrt c$ por [56] y [67, (2)](67_defecto_medio.md), d6081b91cbc7703c. Ninguno de estos pasos requiere el certificado que se está cerrando, la concentración de [223], la diferenciabilidad interior o un equilibrio de pendiente $s$.

## 2. Construcción de la función de listas

Para tiempos hasta $R$ y destino fijo $i$, todo origen viable sigue siendo viable al esperar hasta $R$. El cono de [208, §1] limita los orígenes a un intervalo de longitud finita casi segura. En cada intervalo así obtenido sólo hay finitas marcas, por finitud local simultánea en las filas enteras. Esto construye las alturas desde la recta y permite tomar versiones adaptadas y límites izquierdos en las compensaciones. Las puntas temporales deterministas no contienen marcas casi seguramente. Por traslación $h_i(t)+si$ tiene ley $W_t(s)$. La monotonía y la cota de palabras de [208, §1] dan integrabilidad en horizontes acotados, incluyendo $R<1$ por comparación con uno.

Para $\eta_i=h_{i-1}-h_i$ se tiene $\mathbb E\eta_i(t)=s$. El aumento de $h_i$ vale $1+\eta_i^+$ justo antes de la marca. La fórmula de compensación con integrando predecible no negativo da
$$
 \int_0^R\mathbb E(1+\eta_i^+)\,dt=\mathbb E W_R(s),\qquad
 R^{-1}\int_0^R\mathbb E|\eta_i|\,dt
   =2(\mathbb E W_R(s)/R-1)-s .
$$
Esto vale con ambos signos de $s$. El segundo miembro queda acotado para $R$ grande por [208, (2)]. Para una lista fija, $|F_A(h)-h_0|$ se acota por el máximo de los $|A_i|$ finitos más la suma de los módulos de los gradientes entre el soporte y cero. Así $U_R(A)$ permanece acotada. Además la esperanza de $h_i(t)-h_0(t)$ es $-si$, lo que prueba por convexidad del máximo la cota de Jensen punto a punto en $A$. Hay una subsucesión determinista común de $R$ enteros por numerabilidad de las listas. El soporte no tiene que estar en una caja común a todas ellas.

Si $h'$ es el resultado de la marca en $i$, se tiene $F_A(h')=F_{R_iA}(h)$ por expansión de $A_i+1+\max(h_i,h_{i-1})$. En particular
$$
 0\le F_{R_iA}(h)-F_A(h)\le {\bf1}_{\{A_i>-\infty\}}(1+\eta_i^+).
$$
La frase sobre el aumento acotado se refiere al **máximo**. La lista sí puede adquirir una nueva entrada en $i-1$. Al restar los dos $U_R$ se cancela el ancla evaluada en el mismo perfil previo, incluso para $i=0$. Por compensación del máximo sin reanclar,
$$
 \sum_i[U_R(R_iA)-U_R(A)]
   =R^{-1}\big(\mathbb E F_A(h(R))-F_A(h(0))\big).
$$
Sólo aparece el soporte original de $A$. Allí la convergencia en primera media de cada $h_i(R)/R$ a $\mathcal V(s)$ implica la del máximo tras añadir $A_i/R$, por la suma finita de los errores de cada coordenada. Al pasar al límite quedan $p_i\ge0$ y $\sum_i p_i=\mathcal V(s)$ para **todas** las listas simultáneamente. No se construyó una ley estacionaria.

## 3. Lectura hacia atrás y supermartingala

En el tiempo de exploración creciente, con la filtración generada por las marcas ya leídas desde el final, cada fila del soporte previo tiene intensidad uno por independencia de incrementos. Las restantes no cambian la lista. La transformación $R_i$ es la composición exacta al anteponer una marca. Por inducción desde la lista de único valor cero, $A(T)_{-n}=H_{0,T}(-n,0)$ para cada $n\ge0$, con las entradas inviables iguales a $-\infty$. El soporte es siempre consecutivo hasta cero y se amplía al sonar la fila de su extremo izquierdo. Las esperas sucesivas para esas ampliaciones son exponenciales independientes de media uno, por empleo de una fila nueva. Así su tamaño final es $1+D_T$, con $D_T$ de ley Poisson de media $T$. La finitud local simultánea en filas enteras excluye explosión.

Las identidades de §2 son deterministas sobre un espacio numerable. Se pueden evaluar en esta lista aleatoria sin condicionar la ley de los relojes a que la lista tome un valor prefijado. En particular $U(A(0))=0$ y $U(A(T))\ge W_T(s)$. El generador aplicado a $\exp(\alpha U)$ y dividido por esta función da
$$
 \sum_i(e^{\alpha p_i}-1)\le e^{\alpha\sum_i p_i}-1
                      =e^{\alpha\mathcal V(s)}-1=:c_\alpha ,
$$
por expansión del producto de $1+(e^{\alpha p_i}-1)$ con factores de incremento no negativos. Al detener en la marca activa número $k$, incluidas las que tienen $p_i=0$, el soporte está en $[-k,0]$ y los premios finitos entre cero y $k$. Por tanto hay sólo finitas listas posibles hasta la parada $\tau_k$, incluida ésta. La compensación da
$$
 \mathbb E\exp\{\alpha U(A(T\wedge\tau_k))-c_\alpha(T\wedge\tau_k)\}
 \le 1.
$$
Fatou al retirar la parada, Jensen en la dirección ya probada y el factor $e^{-\alpha T\mathcal V(s)}$ dan [267, (1)]. La orientación de Jensen permite este lado para $\alpha>0$. La extracción puede cambiar con $s$. El resultado vale para toda terna determinista $s\in\mathbb R$, $T,\alpha>0$, incluso si $s$ se fija como función de los parámetros de una caja. No se afirma un máximo sobre pendientes elegidas observando el ambiente.

## 4. Certificado y costo explícito del extremo superior

El certificado de [261, (1)–(2)] usa $\lambda\ge4$, $m\ge1$ entero y $T=m\lambda$. El nuevo $b=1+1/\lceil\sqrt T\rceil$ sigue en $(1,2]$. Las cotas para $x\in[1/2,2]$ siguen vigentes. En particular la cota superior se obtiene por composición en losas temporales disjuntas, independencia para cada lista determinista de avances y dominación del máximo de productos por la suma. El límite de $H^+(jT,jm)/(jm)$ de [208, (2)] es $g(\lambda)>0$, lo que permite usar el peso exponencial crudo de la semilla con $jm$ avances. La otra cota usa $m$ visitas y el tiempo admisible $\max(T,T_m)$ de [56, §2], con la marca final incluida. Se mantiene la corrección inferior $6\cdot2^m e^{-T/2}/m$.

Por el conteo de [261, §2], para $n>D=\lceil64T\rceil$ el peso medio con $x^n$ es a lo sumo $e^{2T}(4eT/n)^n\le2^{-n}$. Para $n\le D$ y $\mu=(n+1)T$, el error al omitir palabras sobre $n+1$ filas de longitud mayor que $R_n=\lceil12\mu+8D\rceil$ es a lo sumo $2^{D-R_n}\exp((2b-1)\mu)\le2^{-7D}$. Las probabilidades de las palabras retenidas se mantienen sin renormalizar. Por tanto $0\le Z_T-Z_T^{\rm fin}\le\rho=2^{-D}+(D+1)2^{-7D}$ con el nuevo $b$.

Sea $b_\lambda$ cualquier apoyo de $g$ y $s_*=\lambda b_\lambda-g(\lambda)$. La concavidad y $g(y)\ge y$ para $y>1$ implican $b_\lambda\ge1$ al enviar $y$ a infinito. La secante desde $1+$ da $b_\lambda\le1+2\sqrt\lambda/(\lambda-1)\le7/3$, de donde
$$
 -2\sqrt\lambda\le s_*\le 2\lambda\sqrt\lambda/(\lambda-1)
                          \le (8/3)\sqrt\lambda .
$$
Por [208, (3)], $\mathcal V(s_*)=b_\lambda$ y $\lambda\mathcal V(s_*)-s_*=g(\lambda)$. El apoyo sólo sirve para exhibir un punto bueno en una malla determinista.

Para $m\ge64$, $T\ge256$, $L=\lceil\sqrt T\rceil$, $J=\lceil LT\rceil$, $\theta=\log(1+1/L)$, resulta
$$
 \frac1{L+1}\le\theta\le\frac1L,\qquad
 |\theta s_*|\le\frac8{3\sqrt m}\le\frac13 .
$$
El punto $e^{\theta s_*}$ está entre $2/3$ y $3/2$. Como $J\ge4096$, se puede redondear en la malla a distancia $\le1/J$. Allí $s=\log x/\theta$ cumple $|s-s_*|\le 2/(J\theta)\le 4/T$. El flujo es 1-Lipschitz por [208, (1)] y al menos uno por la vertical. Así $\mathcal V(s)\le7/3+4/T<3$ y $u=2\theta\mathcal V(s)\le6/\sqrt T\le3/8$. Por Taylor,
$$
 T(e^u-1-u)\le Tu^2e^u/2\le18e^{3/8}<27 .
$$
La última desigualdad usa por ejemplo $e^{3/8}\le1+3/8+(3/8)^2/(2(1-1/8))<3/2$. La constante 27 se requiere sólo en el punto exhibido.

Por traslación de **cada esperanza** a destino cero y Tonelli,
$$
 Z_T=\mathbb E\sum_{n\ge0}e^{\theta(H_{0,T}(-n,0)+sn)}
 \le e^{\theta T\mathcal V(s)}
       \sqrt{1+3T+T^2}
       \left(\mathbb E e^{2\theta(W_T(s)-T\mathcal V(s))}\right)^{1/2}.
$$
En la desigualdad se usó Cauchy–Schwarz tras acotar la suma por $(1+D_T)e^{\theta W_T(s)}$. No se presupone independencia con el conteo ni igualdad conjunta de las familias antes y después del traslado. Por (1), $\log Z_T\le\theta T\mathcal V(s)+\log(T+2)+27/2$. La vertical da $Z_T\ge e^{(b-1)T}\ge1$, de modo que añadir $\rho$ al truncado antes del logaritmo incrementa el logaritmo frente al exacto en una cantidad entre cero y $\rho$. El exceso sobre $g$ en el punto de comparación queda acotado por
$$
  (\lambda+1)|s-s_*|
       +\frac{\log(T+2)+27/2+\rho}{m\theta}.
$$
Tomar el mínimo sobre la malla mantiene el certificado y da (2) antes del redondeo numérico. Se puede tomar el mínimo de los extremos redondeados hacia arriba sin determinar el minimizador exacto.

## 5. Ancho, terminación y límites del alcance

El exceso superior es $O(\sqrt{\lambda/m}\log(2+T))$ con constante absoluta para $m\ge64$ pues $1/\theta\le\sqrt T+2$. El error del extremo inferior, incluido el redondeo de [261], es a lo sumo
$$
 \left|\frac1m\mathbb E K_m^0(0,T)-g(\lambda)\right|
       +\frac{6\cdot2^m e^{-T/2}}m+T e^{-(5-e)mT}+\frac1m .
$$
La cola de las visitas usa el primer momento truncado del conteo Poisson de media $mT$ por encima de $\lceil4mT\rceil$. Ambos términos exponenciales son $O(1/m)$ uniformemente en $\lambda\ge4$. A entrada fija el primer término tiende a cero por [56, (2)].

Para $\lambda\to\infty$, $m\le\lambda^\nu$ con grado fijo, [67, (6) y §4] en $z=0$ y [43, §1](43_consistencia_de_centros.md) comparan el primer término con $s_m/m=\sqrt\lambda\,m^{-2/3}$ por la cota uniforme de la media centrada de [65, (1)](65_tasa_gue.md). El término $-m(a-g)$ corrige $ma$ a $mg$ y la estimación incluye las alturas pequeñas. Así se obtiene la tasa de [267], con constante implícita en la parte inferior. Para $m<64$ basta la intersección con $[\lambda,a(\lambda)]$ de ancho $2\sqrt\lambda\le16\sqrt{\lambda/m}$. El redondeo de $1/m$ en cada extremo cabe en el orden indicado. El intervalo se verifica efectivamente a entrada fija, sin usar el valor de esa constante implícita.

Con los $P,Q$ de [261, §4], $h=\ell^{-P}$ y $\lambda=\ell,\ell\pm h$, la primera potencia de dos $m\ge\ell^{2Q+2}$ es menor que $2\ell^{2Q+2}$. Un grado fijo $\nu>2Q+2$ cubre las tres elecciones para $\ell$ suficientemente grande. El ancho es $O_Q(\ell^{-Q-1/2}\log\ell)=o(\ell^{-Q})$. Para los apoyos se conserva el costo $4\ell^{P-Q}$ de los tres intervalos en las secantes y $O(\ell^{-P-3/2})$ del defecto determinista dividido por $h$ según [64, (2)](64_curvatura_de_la_forma.md) con $H>P+2$. Estas conclusiones son las de la segunda revisión. A $\ell>4$ fija se encierran todos los apoyos y el cierre a un único valor exigiría diferenciabilidad. En $\ell=4$ sigue el certificado de valor.

La frase «a toda pendiente» tiene alcance irrestricto en $s$ para (1). El procedimiento de [261] sigue bajo $\lambda\ge4$ y el exceso explícito (2) se prueba para $m\ge64$. Una altura suficiente de grado $2Q+2$ y una malla con $J=O(T^{3/2})$ controlan los índices de la evaluación. No dan una cota polinómica del número de palabras ni una mejora estricta del ancho realizado para cada entrada.
