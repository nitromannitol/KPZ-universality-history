# Revisión adversarial de [261] · Certificados de la forma y sus apoyos

**14 de diciembre de 2026. Dictamen favorable a (1)–(4).** Revisé [261](261_certificados_bilaterales_para_la_forma_y_sus_apoyos.md), SHA-256 abreviado ba14ba7c0f0e4fcc. Las cotas son bilaterales a entrada fija. El paso de las cotas a la terminación tiene las modalidades declaradas para la forma y los apoyos. Hay que explicitar la comparación de intervalos en el último párrafo para evitar una interpretación errónea. Respecto de [260] también distingo la elección diádica exacta de una elección computable de orden equivalente. Ninguna de esas precisiones cambia las potencias. En §6 doy una variante que permite prescindir de [223] y mejorar la dependencia en $\lambda$.

## 1. Las dos geometrías

En [56, (1)–(2) y §2](56_forma_de_visitas.md), 86a13225ca7f4fb1, la duración aleatoria se admite con presupuesto **en media**, con viabilidad casi segura y cobrando incluso la marca final en el intervalo cerrado. Para $T=m\lambda$ y el tiempo mínimo de las $m$ visitas se tiene
$$
 \mathbb E e^{T_m/2}=2^m,\qquad
 m\Delta=\int_T^\infty\Pr(T_m>u)\,du\le 2^{m+1}e^{-T/2}.
$$
La duración $\max(T,T_m)$ respeta el presupuesto $m(\lambda+\Delta)$. En el caso inviable original el nuevo premio es al menos $m$, suficiente para dominar el cero de $K_m^0$. El acierto original conserva todas las marcas. Por comparación con el libre en duración determinista y paso al límite en [56, (2)] y [67, (2)](67_defecto_medio.md), d6081b91cbc7703c, se tiene $\lambda\le g(\lambda)\le a(\lambda)$. Por concavidad,
$$
 \frac{g(\lambda+\Delta)-g(\lambda)}{\Delta}
 \le \frac{g(\lambda)-g(1+)}{\lambda-1}
 \le 1+\frac{2\sqrt\lambda}{\lambda-1}\le \frac73
 \qquad(\Delta>0,\ \lambda\ge4).
$$
Esto da el margen de $6\cdot 2^m e^{-T/2}/m$ de (1), también si $\Delta=0$. La regla usa el modelo de visitas cerradas en la punta aleatoria. Quitar esa punta podría perder la última visita.

En cambio, para la cota superior se usa la semilla de [59, §§1–2](59_transferencia_osbd.md), ee11e302642973a4. La fila cero puede quedarse sin marcas cobradas y cada avance cobra una marca de la nueva fila. Sean $n_i\ge0$ los avances de la losa $i$ y $d_i=\sum_{r\le i}n_r$, con $d_0=0$. A lista fija y $d_j=jm$, los premios $H_i$ de $d_{i-1}$ a $d_i$ en las respectivas losas son independientes, aunque se repitan filas. Los tiempos de corte son deterministas. La concatenación admite $n_i=0$ y cada cadena se descompone en estas piezas. Así
$$
 x^{jm}b^{H(jT,jm)}
     =\max_{d_j=jm}\prod_{i=1}^j x^{n_i}b^{H_i}.
$$
El cero de $b^{-\infty}$ es esencial en el producto. Dominar por la suma, tomar esperanzas y soltar la restricción final da $Z_T^j$. No se usa independencia condicionada a la lista óptima.

En [208, (2)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd, se toma $c=jm/(jT)=1/\lambda$. El cociente por $jm$ tiende a $\lambda G(c)=g(\lambda)$ con piso cero. Por positividad del límite, el suceso de premio **crudo** al menos $jm(g(\lambda)-\varepsilon)$ tiene probabilidad $p_j\to1$ para $0<\varepsilon<g(\lambda)$. Incluso bastaría [56, (2)] para las últimas $jm$ filas, saltando a la primera de ellas en su primera marca elegida. Resulta
$$
 \frac{\log Z_T}{m}
   \ge \log x+(g(\lambda)-\varepsilon)\log b
                         +\frac{\log p_j}{jm}
$$
para $j$ grande, lo que prueba el otro lado. El número de columnas de esta caja es $jm+1$. No hay que sumar una unidad a los avances de cada losa ni identificar la semilla finita con las $m$ visitas.

## 2. Conteos, truncamientos y evaluación

La cuenta $\binom{k}{n}$ vale para **palabras de índices de fila** de longitud $k$, pues se indican los $n$ lugares de avance. Puede haber muchas realizaciones de cada palabra. Para una palabra fija, incluso con repeticiones, las medidas factoriales en los tiempos estrictamente crecientes dan esperanza $T^k/k!$. Si el premio crudo es $k$ hay al menos una realización. Con la palabra vacía para $k=n=0$,
$$
 x^n\mathbb E b^{H(T,n)}
 \le x^n e^{bT}\frac{(bT)^n}{n!}.
$$
Para $n>D$ la raíz $n$-ésima del mayorante es a lo sumo
$e^{2T/n}4eT/n\le e^{1+1/32}/16<1/2$.
La suma omitida es $\le 2^{-D}$.

Dado el número de marcas en $l$ filas, las etiquetas ordenadas son independientes uniformes por superposición de Poisson. Cada palabra de longitud $k$ tiene probabilidad incondicional $e^{-lT}T^k/k!$. Se conservan los pesos originales al omitir las longitudes mayores. Para semilla, con $l=n+1$ y $\mu=lT$, se usa que $H\le Y$ en viabilidad y $x^n\le2^D$. El costo de omisión de un término es
$$
 \le 2^{D-R_n}\mathbb E (2b)^Y
 \le 2^{-7D}\exp\big((3-12\log 2)\mu\big)\le2^{-7D}.
$$
Son $D+1$ términos, incluyendo $n=0$. Esto comprueba (2). Además $Z_T\ge e^{(b-1)T}\ge1$ por la vertical y $Z_T^{\rm fin}\ge e^{-T}>0$. Si $\rho=2^{-D}+(D+1)2^{-7D}$, se tiene
$$
 0\le\log(Z_T^{\rm fin}+\rho)-\log Z_T
          \le \rho/Z_T\le \rho .
$$
Se evalúa el extremo superior **añadiendo** el resto antes de tomar el logaritmo.

Para las visitas, con $l=m$, $\mu=mT$ y $R=\lceil4\mu\rceil$,
$$
  \mathbb E[Y\mathbf1_{\{Y>R\}}]
    =\mu\Pr(Y\ge R)\le \mu e^{(e-1)\mu-R}.
$$
La pérdida del extremo inferior es a lo sumo esta expresión dividida por $m$. Concuerda con [259, §4](259_grupos_por_envolvente_y_ambos_signos_a_toda_distancia.md), 91c48856a014aab1. El vector semilla empieza en $(0,-\infty,\ldots,-\infty)$, sin predecesor viable de la fila cero. El de visitas tiene **todas** sus entradas inicialmente inviables y un predecesor exterior fijo de altura cero. El primer cobro en cada fila es forzoso para avanzar a la siguiente. Aplicar el piso sólo al final evita caminos que hayan saltado alguna visita.

Las operaciones con intervalos racionales permiten la precisión indicada porque los argumentos de los logaritmos son positivos, $\theta=\log b>0$ y la malla es finita. Por ejemplo, para $z=(y-1)/(y+1)$, tras incluir la potencia $2j+1$ el resto absoluto de la serie de $\log y$ es a lo sumo $2|z|^{2j+3}/((2j+3)(1-z^2))$. Al minimizar se puede tomar el mínimo de los extremos superiores ya redondeados, sin decidir empates. Cálculos sobre palabras de gran longitud pueden ser costosos incluso con parámetros chicos. Las cotas asintóticas no son estimaciones de tiempo de ejecución.

## 3. Cierre y tasa de la prueba original

Para $\lambda$ fija basta [56, (2)] en el extremo inferior. En el régimen $\lambda\to\infty$, $m\le\lambda^\nu$ con un grado fijo, tomo un grado al menos uno y en [67, (5)–(6)] uso $d=m,z=0,\ell=\lambda$. En [43, §1](43_consistencia_de_centros.md), 3958457820bda847, la media cruda de referencia en $T$ es $m a(\lambda)+s_m\mu_m$ con $s_m=\sqrt\lambda\,m^{1/3}$ y $\sup_m|\mu_m|<\infty$ por [65, (1)](65_tasa_gue.md), fb746ccb981977a3. La corrección en (6) es $-m(a-g)$ y el error es $O_\nu(s_m)$ incluso bajo el umbral del argumento de comparación. De ahí $|B_m-g|=O_\nu(\sqrt\lambda m^{-2/3})$. No hace falta prolongar esas fórmulas a alturas superpolinómicas.

Por [208, (3)], $s_*=\lambda b_\lambda-g(\lambda)$ satisface $\mathcal V(s_*)=b_\lambda$ y $\lambda\mathcal V(s_*)-s_*=g(\lambda)$ para **cualquier** apoyo. Se puede evitar [208, (4)]. En efecto $g(y)\ge y$ para todo $y>1$ impone $b_\lambda\ge1$ haciendo $y\to\infty$ en la recta de apoyo. La secante desde $1+$ da el otro extremo. Así
$$
 1\le b_\lambda\le1+\frac{2\sqrt\lambda}{\lambda-1}\le7/3,\qquad
 -2\sqrt\lambda\le s_*\le \frac{2\lambda\sqrt\lambda}{\lambda-1}
                                    \le \frac83\sqrt\lambda .
$$
La dirección dual usa el signo positivo en $H_{0,T}(-n,0)+sn$.

Con $L=\lceil\sqrt{\lambda T}\rceil$ y $J=\lceil LT\rceil$, se tiene $(2L)^{-1}\le\theta\le1/L$, luego $|\theta s_*|\le8/(3\sqrt T)$. Para $T$ grande el punto $e^{\theta s_*}$ queda en el interior de la malla con margen fijo. Se aproxima a distancia $\le1/J$. El logaritmo es $2$-Lipschitz en $[1/2,2]$, de donde $|s-s_*|\le4/T$. La búsqueda efectiva abarca todos los puntos de la malla, con independencia de este apoyo desconocido.

Se traslada **cada esperanza** al destino cero y se usa Tonelli. No se ha trasladado conjuntamente la familia de semillas conservando su ley. Con destino fijo, [208, §1] da los índices viables $0,\ldots,D_T$, con $D_T$ Poisson de media $T$. La suma dentro de la esperanza es a lo sumo $(1+D_T)e^{\theta W_T(s)}$. El factor de Cauchy–Schwarz es $\sqrt{1+3T+T^2}$ aun cuando $D_T$ y $W_T(s)$ sean dependientes.

En [223, (2)](223_desviaciones_en_distancias_arbitrarias.md), f4464f9da82fc0ba, la normalización es $1+|s|$ y las constantes son absolutas. Su [dictamen](revision_223.md) es favorable. Cotejé [C, §2 (Gauss)](../../notas/C/OSBD_covarianzas_KPZ.md), 980be04acc11db79, y el [tomo III, cap. 61 §1](../../avances/objetivo_2/manuscrito_forma.md), 1c082de9ff1a19bb. Figuran las [revisiones §§9 y 37](../../avances/objetivo_2/forma/revision.md), 02cb90f8783215c3, el [control de 61–65](../../CONSOLIDADO_DENSIDAD_FIJA/control/forma.md), ccadfc8c44ba228a, y la [lectura reciente §2](../../avances/auditoria_kpz/lecturas/preliminares.md), 1aa533f39329c50b. Consulta del 14 de diciembre. Es la estimación del máximo afín en los relojes ordinarios. El equilibrio auxiliar para el control de gradientes tiene pendiente fija. No entra (CU), ni la erosión de [223, (3)], ni la diferenciabilidad interior. La auditoría global superior sigue separada.

Poniendo $X=(W_T(s)-T\mathcal V(s))/((1+|s|)\sqrt T)$ y $a_0=2\theta(1+|s|)\sqrt T$, se cumple $a_0\le C$ uniformemente por la cota de $s_*$. Entonces
$$
 \mathbb E e^{a_0 X}\le 1+
    a_0\int_0^\infty e^{a_0 y}\Pr(X>y)\,dy\le C'(1+T).
$$
Hasta $\sqrt T$ el integrando, quitando el prefactor de probabilidad, se domina por $e^{Cy-b_1y^2}$, y después por $e^{-y}$ si $b_1\sqrt T\ge C+1$. Sólo se precisa el lado superior de la cola. El cambio del término dual cuesta $4(\lambda+1)/T$ por la propiedad Lipschitz de $\mathcal V$. Los factores de Cauchy–Schwarz cuestan $O(\log(2+T)/(m\theta))$ y $1/(m\theta)=O(\lambda/\sqrt m)$. Junto con el §2 y los redondeos $\le1/m$ se obtiene (3) y el cierre a $\lambda$ fija. Los parámetros de la prueba de tasa no intervienen en la validez del certificado en cada caja.

## 4. Apoyos y tamaños

Por concavidad, la secante derecha es menor o igual que todo apoyo y la izquierda es mayor o igual. En (4) el $u_\ell$ en **ambos** extremos es correcto. Si las tres cajas tienen ancho $\le\delta$, el inferior baja frente a la secante derecha a lo sumo $2\delta/h$ y el superior sube frente a la izquierda a lo sumo lo mismo. Con $\delta=o(h)$ y $\ell>4$ fijo los límites son $g'_+(\ell)$ y $g'_-(\ell)$, respectivamente. No se deduce que la duplicación y el refinamiento de $h$ permitan toda tolerancia positiva para apoyos en un punto sin diferenciabilidad. En $\ell=4$ sigue el certificado de valor. Para invocar adicionalmente la diferenciabilidad interior en $\ell>4$ vale la salvedad de [208, §4].

Con $P>p+2$, $h=\ell^{-P}$ y $H>P+2$ en [64, (2)](64_curvatura_de_la_forma.md), 655206a99ac9dc65, tomo $\lambda=\ell$, $\mu=\ell\pm h$, $L_0=\min(\lambda,\mu)\sim\ell$. En ambas orientaciones,
$$
  \frac{(\sqrt\mu-\sqrt\ell)^2}{\sqrt\ell}
       =\frac{h^2}{\sqrt\ell(\sqrt\mu+\sqrt\ell)^2}
       =O(h^2\ell^{-3/2}),\qquad
  L_0^{1/2-2H}=o(h^2\ell^{-3/2}).
$$
Dividir el defecto de apoyo por $h$ da el error $O(h\ell^{-3/2})$ de cada secante, uniforme en los apoyos. Para $\delta=\ell^{-Q}$ y $Q>\max(q+1,P+p+2)$, la pérdida adicional es $\le4\ell^{P-Q}$. Se llega a $o(\ell^{-p})$ y $o(\ell^{-q})$ con holgura para redondear también la división por $h$.

La primera potencia de dos $m\ge\ell^{2Q+3}$ es menor que $2\ell^{2Q+3}$. Un grado fijo $\nu>2Q+3$ cubre las tres pendientes para $\ell$ grande. En esa etapa (3) da ancho $O(\ell^{-Q-1/2}\log\ell)$, menor que la tolerancia de valor. Se puede probar el ancho con extremos racionales y una tolerancia racional algo menor, por ejemplo en $(\delta/2,\delta)$, sin decidir igualdad de reales. Las tres búsquedas terminan a más tardar en esa etapa para $\ell$ grande. Una sola búsqueda de valor termina para cada $\lambda\ge4$ fija y tolerancia positiva. Aquí $T=O(m\ell)$, $D=O(T)$, $\max R_n=O(T^2)$, el corte de visitas es $O(mT)$ y $J=O(\ell^2 m^{3/2})$. Se refiere al tamaño de los índices. Enumerar explícitamente $l^k$ palabras por longitud puede exceder toda potencia.

## 5. Dos precisiones sobre la certificación de [260]

**Distancia.** Para un intervalo $I=[a,b]$ de evaluación del aproximante y $J=[c,d]$ de valores posibles de la magnitud verdadera, la cota certificada del error es
$$
      \sup_{u\in I,\ v\in J}|u-v|=\max\{|a-d|,|b-c|\}.
$$
Recomiendo escribir expresamente esta fórmula en la última aplicación de [261]. La distancia de cada extremo de $I$ al **conjunto** $J$ no sirve. Para $I=J=[0,1]$ ambas distancias al conjunto son cero y el error posible llega a uno. El máximo cruzado es una cota superior del error real. Incluye todos los apoyos incluso si $J$ encierra más valores de los necesarios.

**Elección entera.** En [260, (1)–(3)](260_serie_por_volumen_y_orden_arbitrario_con_dos_duraciones.md), b0b83da01f3dc4da, el índice literal es la menor potencia de dos $\ge z=\ell^{3q/2}$. La [revisión de 260](revision_260.md) se refiere a una versión previa. Verifiqué las fórmulas usadas aquí en la versión indicada. Para datos racionales se decide la comparación por potencias enteras. Para datos computables generales puede ser imposible decidir la igualdad con una potencia de dos. La elección a partir de una cota superior racional $z\le z^+<3z/2$ permite $z\le m\le 3z$ y conserva (2) de [260] por (3) de esa nota. Puede cambiar la suma parcial específica de [260].

Si se pide encerrar la suma literal para datos computables, acotar $z$ entre racionales positivos con cociente $<2$ y tomar la envolvente de las evaluaciones en las a lo sumo dos potencias compatibles. Esta envolvente puede no encogerse arbitrariamente a entrada fija. Ambas elecciones tienen el orden requerido y se pueden certificar simultáneamente al acercarse al eje. Para un corte de longitud indecidible, una cota entera superior junto con el resto de cola encierra la **media completa**. Para encerrar una suma truncada literal se pueden evaluar los dos cortes compatibles con un intervalo de longitud menor que uno. En la construcción de (1)–(4) se permite elegir directamente $D,R_n,L,J$ por cotas superiores con holgura aditiva acotada en cada techo, después de fijar los parámetros anteriores. Esto preserva todas las desigualdades usadas.

Para $q'>\max(q,2p)$, eligiendo $0<\epsilon<\min(q'-q,1+q'/2-p)$, [260, (2)] da errores $o(\ell^{-q})$ y $o(\ell^{-p})$. Las colas de [259, (4)] cuestan a lo sumo la de la primera duración dividida por $m$ para el valor, y la suma de las dos dividida por $w_m$ para el apoyo. Las duraciones de [260] satisfacen $mV\ge m^2\ell$. Los errores de esas colas son menores que toda potencia inversa. Sumando los redondeos y anchos de §4 con las mismas holguras, el máximo cruzado cumple las tolerancias para toda $\ell$ suficientemente grande. La fórmula del punto medio también vale directamente en las cajas certificadas.

## 6. Variante independiente de la concentración de [223]

Esta variante del cierre no interviene en el dictamen sobre la prueba original. Adapto [B de densidad fija, §§2–2.1](../../notas/B/OSBD_presion_cubica.md), 8501c429bd373fb1. El [control de equilibrio, §2 punto 2](../../CONSOLIDADO_DENSIDAD_FIJA/control/equilibrio.md), edcb723099e1a333, y la [lectura de preliminares, §5](../../avances/auditoria_kpz/lecturas/preliminares.md), 1aa533f39329c50b, verifican el mecanismo de §2 con entrada estacionaria. Para evitar cualquier traslado de constantes en compactos de pendientes, doy el argumento de §2.1 con promedios temporales y [208, (2)]. No se presupone equilibrio a la pendiente elegida.

Fijo $s\in\mathbb R$ y evoluciono $h_i(0)=-si$ con los relojes ordinarios. Por traslación $h_i(t)+si$ tiene ley $W_t(s)$. Para una lista $A$ con valores enteros o $-\infty$ y soporte viable finito no vacío escribo
$$
 F_A(h)=\max_i(A_i+h_i),\qquad
 U_R(A)=R^{-1}\int_0^R\mathbb E[F_A(h(t))-h_0(t)]\,dt.
$$
La esperanza de $h_i(t)-h_0(t)$ es $-si$. Por Jensen $U_R(A)\ge \max_i(A_i-si)$. Los primeros momentos en tiempo acotado son finitos por el cono de [208, §1]. Para $\eta_i=h_{i-1}-h_i$, el salto de $h_i$ en una marca vale $1+\eta_i^+$ calculado antes de la marca. Por compensación y traslación,
$$
 R^{-1}\int_0^R\mathbb E|\eta_i(t)|\,dt
    =2\big(\mathbb E W_R(s)/R-1\big)-s .
$$
El lado derecho permanece acotado cuando $R\to\infty$ por [208, (2)]. Se acotan así los promedios de los incrementos anclados para cada lista fija sumando entre cero y los sitios de su soporte. Por extracción diagonal sobre listas numerables, $U_R(A)\to U(A)$ a lo largo de una sucesión común.

Una marca en $i$ antepuesta a $A$ da la lista $R_iA$ con entradas $A_i+1$ en $i$ y $\max(A_{i-1},A_i+1)$ en $i-1$, dejando las demás intactas. Es la identidad puntual de $F_A$ tras actualizar $h_i$. Sólo contribuye el soporte de $A$ y los aumentos son no negativos, dominados por $1+\eta_i^+$. Compensar los saltos de $F_A$, sin anclarlo al tomar el cambio, da
$$
 \sum_i[U_R(R_iA)-U_R(A)]
  =\frac{\mathbb E F_A(h(R))-F_A(h(0))}{R}
       \longrightarrow \mathcal V(s).
$$
En las diferencias se cancela el mismo ancla. El límite usa convergencia en primera media para cada una de las finitas filas. Por tanto $p_i(A)=U(R_iA)-U(A)\ge0$ y $\sum_i p_i(A)=\mathcal V(s)$ para toda lista.

Al explorar la losa hacia atrás desde la lista de único valor cero en el destino cero, $U(A(0))=0$. La lista $A(T)$ contiene exactamente los premios crudos desde los orígenes viables. En consecuencia $U(A(T))\ge W_T(s)$ por la desigualdad de Jensen anterior. Para $\alpha>0$,
$$
 \sum_i(e^{\alpha p_i(A)}-1)\le e^{\alpha\mathcal V(s)}-1.
$$
Esto hace supermartingala local a
$\exp(\alpha U(A(t))-t(e^{\alpha\mathcal V(s)}-1))$.
Se puede detener al llegar a un número prefijado de marcas efectivas, con soporte y alturas acotados. En cada tiempo finito hay casi seguramente sólo finitas marcas efectivas por la cota de acceso $D_T$ y la finitud local de los relojes. Fatou al retirar la parada da para todos $s,T$ y $\alpha>0$
$$
 \mathbb E e^{\alpha(W_T(s)-T\mathcal V(s))}
   \le \exp\!\left(T(e^{\alpha\mathcal V(s)}-1-\alpha\mathcal V(s))\right).
$$
La extracción puede depender de $s$. El lado derecho es explícito, por lo que se puede aplicar la estimación en cualquier punto determinista de la malla.

Ahora se puede usar $L=\lceil\sqrt T\rceil$ en lugar del de [261], conservando las fórmulas de $b,\theta,J$. Para $m\ge64$, $|\theta s_*|\le8/(3\sqrt m)\le1/3$. Se mantiene $|s-s_*|\le4/T$ y $\mathcal V(s)\le7/3+4/T<3$. Con $\alpha=2\theta$ se tiene $u=\alpha\mathcal V(s)\le6/\sqrt T\le3/8$ y
$$
 T(e^u-1-u)\le Tu^2 e^u/2\le18e^{3/8}<27 .
$$
Por lo tanto el exceso sobre $g$ del extremo superior de malla, incluido el resto $\rho$ de (2) antes del redondeo, es a lo sumo
$$
 \frac{4(\lambda+1)}{T}
    +\frac{\log(T+2)+27/2+\rho}{m\theta}.
$$
Como $1/\theta\le L+1$, en el régimen polinómico de (3) esto da ancho $O_\nu(\sqrt{\lambda/m}\log(2+T))$ con el mismo argumento para el extremo inferior. Para $m<64$ basta intersectar con $[\lambda,a(\lambda)]$. En la búsqueda de §4 el grado $2Q+2$ ya basta con esta malla. A $\lambda$ fija también hay cierre. Con el $L$ original esta misma prueba da (3) sin usar [223]. La estimación nueva sólo necesita la cara superior de la desviación afín y no proporciona por sí sola la cara inferior de (Gauss).
