# Segunda auditoría matemática de 106–109

**Dictamen favorable en las cuatro notas v1, bajo sus insumos explícitos.** En particular encuentro justificados (773), la comparación (778) para premios reales sin restricción de magnitud, el argumento de radios que conduce a (782) y las consecuencias (791)–(801). No encuentro circularidad entre regularidad de la forma, escala de la varianza y ley límite del paisaje. Las únicas precisiones que recomendaría son hacer explícito el cociente de masas al usar (763), mantener la misma variable de suavizado hasta terminar de acortar cada intervalo en (780), y recordar que en (799) se elige un extremo con la misma regla para todos los destinos. Las dos últimas convenciones ya figuran en las demostraciones.

Revisión matemática interna de Santiago de Chile, 15 de diciembre de 2026, UTC−03. Examiné los siguientes archivos, identificados por las primeras doce cifras SHA-256.

| Fuente | Versión | Huella | Resultado auditado |
|---|---|---|---|
| [106, compresibilidad](../avances/106_compresibilidad.md) | v1 | 1b9882d25f21 | (772)–(777) |
| [107, máximos](../avances/107_browniano.md) | v1 | b2808a4717a6 | (778)–(781) |
| [108, curvatura](../avances/108_curvatura.md) | v1 | fea7e2e40c49 | (782)–(790) |
| [109, exponentes](../avances/109_exponentes.md) | v1 | c70330127fcd | (791)–(801) |

**Procedencia y grado de independencia.** La construcción de la respuesta por contactos, las medidas marcadas, el acoplamiento por anillos y la sustitución de incrementos enteros de [browniano.md](browniano.md) v1 §§1–12 y [tasa_browniana.md](tasa_browniana.md) (TB1)–(TB15) proceden de otros integrantes. Ya controlé la segunda propuesta y algunas dependencias de 106. En esta revisión reconstruí los pasos de 106 y 107 sin suponer la validez de los dictámenes de esas dos notas. Mi aportación previa fue la adaptación a BD de la deducción de curvatura desde máximos con premios en [curvatura_browniana.md](curvatura_browniana.md) §§4–7, huella 023d8d4aa110, con sus antecedentes allí indicados. También propuse en la [adenda al control de la tasa](control_tasa_browniana.md) la estimación directa de la amplitud por orden y cuarta norma, la aplicación a ventana creciente sin perder el exponente del máximo y los pesos de orden alto para la comparación de radios. En esos puntos de 106 y 108 el dictamen es de **autorrevisión de las ideas de origen**, con nueva comprobación de la redacción y las modificaciones de la versión numerada. El uso de (640) para las dos ofertas fijas de 108 simplifica la construcción de mi §6.1. No participé en la redacción de 109. Los argumentos vectoriales de mi §16 no entran en el presente control.

Se emplea BD clásico bilateral en $\mathbb Z$ con relojes de Poisson independientes de tasa uno y actualización local $h_i\gets\max(h_{i-1},h_i+1,h_{i+1})$. Se admiten retornos a las mismas columnas. Los gradientes tienen signo $h_{i-1}-h_i$ y media $r$ o $q$. Las pendientes, ventanas y lecturas son deterministas, con uniformidad en un compacto interior ampliable con margen. El equilibrio minimizante es independiente de los relojes futuros. Se usa la ley ordinaria salvo donde se integran explícitamente las medidas marcadas. Verifiqué el encaje de los resultados previos en esta cadena. No doy aquí un dictamen nuevo de todas las pruebas anteriores a 106.

## 1. Masa, prueba exterior y varianza de 106

Usé [102](../avances/102_respuesta.md) v1 §§1 y 3–5, [104](../avances/104_marcadas.md) v1 §§1–2, [105](../avances/105_anillos.md) v1 §1, [007](../avances/007_equilibrio.md) v2 §§1–3, [013](../avances/013_penalizacion.md) v2 §1, [085](../avances/085_exterior.md) v1 §§4 y 6 con [086](../avances/086_activacion.md) v1 §§2 y 13, y [087](../avances/087_pares.md) v1 §4.

**Comparación de masas.** La cantidad $M$ de 102 es anterior a todos los filtros y no cambia al identificar una misma pareja de grupos con otro parámetro de prueba. Por (749), (750) y (757), para cada experiencia
$$
        \lambda=\frac{1+M+O(n^{-4})}{1+O(n^{-4})}
                 =1+M+O(n^{-4}) .
$$
Se puede reducir el exponente de (763) si hace falta. A parámetro $n=m\ge2$, las distancias $m,2m$ y el diádico superior son admisibles porque $m^{4/5}\le m\le2m\le m^2$. En particular la diferencia entre masas a distancias de dos diádicos sucesivos se suma geométricamente, con la misma tasa en el resto. La comparación de un $m$ cualquiera con el diádico siguiente y luego de los grupos arbitrarios con el par simple a distancia $\lceil n\rceil$ da (772).

**Por qué puede probarse contra la lectura.** Al vaciar la losa temporal de duración $4S$ en toda la recta, la altura inferior, su ancla y los relojes estrictamente posteriores a la losa son datos del estado exterior de 104. Se obtiene una misma función acotada del estado para ambas medidas, independiente del lugar preciso del punto marcado en la celda. Para cada celda fija se controla por (562) el alcance de los conos desde las etiquetas hasta la cara superior y la longitud de las listas en la losa vaciada. La restricción de edad de 102 deja sólo una cantidad polinómica de celdas y columnas a considerar. Con probabilidad complementaria menor que cualquier potencia de $n^{-1}$ basta una caja polinómica para los primeros conos y listas de longitud $\le C S$ para la segunda parte. En esa caja las oscilaciones iniciales en radio $C S$ son $\le C'S$ por (72) y unión, a fechas deterministas. Por tanto reponer la losa cambia cada altura necesaria en $[0,C''S]$. La contracción del máximo posterior conserva esta cota independientemente de los premios. El fallo se integra en las dos medidas usando las densidades puntuales $\Pi\le2$ y $H^\flat\le C L^2$ por (756) y 104 §1.1. Como $S\asymp n^{1/3}$, el test de norma y Lipschitz a lo sumo uno cambia en primera media en $O(n^{-1/6})$. No se han aplicado estimaciones ordinarias tras condicionar en la celda seleccionada.

La segunda cota de (763) permite aplicar esta prueba exterior y restituir $\Phi=\phi(X/\sqrt n)$. Por Mecke en (750), insertar la marca de separación da en la imagen la ley ordinaria porque la separación es única casi seguramente. Las dos lecturas cambian en $O(\log n)$ en el filtro de 102 §5. El coste en la medida de separación fuera del volumen y del filtro es $O(n^{-4})$. Así $\mathsf P(\Phi)=\mathbb E\Phi+O(n^{-1/3})$, con holgura en la potencia. Restar $\mathsf P$ de $\mathsf M$ deja el término $\lambda-1=M_\infty+O(n^{-\kappa})$ y da (774).

**Orden de los cambios y signo.** Para volver a (747), primero se aplica (755) a precio $z$ fijo, con el test determinista $\phi((z+r)/\sqrt n)$. Sólo tras la restricción de volumen y el filtro de (756) se cambia a $\phi(X/\sqrt n)$, pagando $C(L+|r|)/\sqrt n$ por la masa acotada. Invertir el orden no estaría justificado por traslación del perfil en equilibrio. El triángulo $(X-z-r)^+-(X-z)^++r\mathbf1_{\{X>z\}}$ tiene área $r^2/2$ para ambos signos y se resta en (747). Se obtiene (773) con $0<d_0<\min(\kappa,1/6)$.

**Varianza y regularidad.** En el par simple $X=-S_m^r-rm$ e $Y=-S_{m+1}^r-rm$. La igualdad de las medias y (747) dan exactamente
$$
      \operatorname{Var} S_{m+1}^r-\operatorname{Var} S_m^r
                   =2M_m-r^2 .
$$
La suma de (772) dividida por $m$ prueba la tasa de (775) y el desarrollo del incremento en covarianzas da (777) sin sumabilidad absoluta. El piso uniforme sale de (606), el techo de (559), y la simetría de la unicidad del minimizante y la reflexión espacial. Si $\delta=|r-r'|$, el orden de 007 da $\|V_m^r-V_m^{r'}\|_1\le2\sqrt m\,\delta$ para las sumas normalizadas $V_m=S_m/\sqrt m$. La cuarta norma está acotada. La interpolación a orden dos usa peso $1/3$ en la primera norma. Con $m=\lfloor1/\delta\rfloor$ se obtiene $O(\delta^{1/6})$ al comparar segundos momentos, luego (776) por (775). Cortando el cuadrado en $m^{2\xi}$ el error se paga por un momento suficientemente alto y la parte truncada tiene constante de Lipschitz $2m^\xi$. Optimizar $m^{-d_0}+\delta m^{1/2+\xi}$ da el exponente adicional afirmado.

## 2. Sustitución con premios enteros y prueba completa de (778)

**Variables auxiliares.** Es esencial trabajar con las alturas físicas ancladas y los premios enteros al aplicar (773). La integralidad de la ley minimizante está justificada en 007 §2. En un compacto fijo se elige $d$ entero una vez con $d\chi_*\ge1$. Si $\mu=-rd$, el reparto sobre los dos enteros adyacentes con media $\mu$ tiene varianza a lo sumo $1/4$. El reparto de igual media en los extremos alejados $L_0$ a cada lado tiene varianza al menos $L_0^2$ por la fórmula del producto de distancias de esos extremos a la media. Su mezcla realiza exactamente $d\chi(r)$ y tiene soporte uniformemente acotado. Esto incluye $\mu$ entero y no exige redondear $r$.

En el paso (780), condicionados los premios físicos, el test de $K_0$ es lineal en cada intervalo entre enteros porque todos los quiebres $G_a-F$ y $G_0+J-F$ son enteros. El redondeo con media condicional conserva las dos expectativas. Para $X_a=G_a-F,\ \bar X_a=X_a+ra$ y $f(y)=\mathbb E(y-rd-Z)^+$ queda comparar $\mathbb E f(\bar X_d)$ con $\mathbb E f(\bar X_0+J+rd)$. Entre $a$ y $a+1$ se usa (773) con $X=X_a$, $Y=X_{a+1}+r$. La identidad exacta antes de estimar es
$$
 \mathbb E[f(\bar X_{a+1})-f(\bar X_a)]
  =\int \rho(t+ra-rd)\,\mathbb E[(Y-t)^+-(X-t)^+]\,dt .
$$
La integrabilidad para los precios dados sigue del primer momento de las lecturas y de la densidad normal. Su test a escala $\sqrt n$ tiene norma más constante de Lipschitz $\le C/(\epsilon^2\sqrt n)$ y la parte principal es $\chi(r)\mathbb E f''(\bar X_a)/2$. El desplazamiento de la lectura máxima en hasta $d$ filas está dominado por $d$ veces el máximo de los gradientes en una ventana polinómica. (72) da primera norma $O(\log n)$ uniformemente en los premios. Como $\|f'''\|_\infty\le C/(\epsilon^2 n)$ se puede sustituir $\bar X_a$ por $\bar X_0$ en la segunda derivada. El término resultante coincide con el de Taylor de segundo orden al sumar la variable independiente centrada $J+rd$, cuyo segundo momento es $d\chi(r)$. El resto uniforme en tercer momento queda cubierto por (780).

**Agrupamiento.** Con $b_n=\lceil n^{1-\tau}\rceil$ hay $m\le C n^{2\tau}$ intervalos ocupados. Aunque el representante izquierdo no sea un sitio del conjunto original, la oferta con el máximo de los premios de ese intervalo difiere de su máximo verdadero en a lo sumo el máximo del módulo de los incrementos desde el representante. La octava norma de este último es $\le C\sqrt{b_n}$ en ambas leyes. El coste tras tomar el mayor de los errores y dividir por $\sqrt n$ es $C n^{-\tau/2+2\tau/8}=C n^{-\tau/4}$. En el caso $m=1$ las esperanzas tras agrupar coinciden. Con varios representantes se redondean **una vez** $u_i'+rx_i$ a enteros $b_i$, con error $\le1$ en el máximo. El premio físico a la derecha de cada intervalo recibe un mismo $-K_i$, independiente de los restantes intervalos y del perfil. La primera norma de la mayor corrección acumulada se acota por la suma de primeras normas $O(m(1+\epsilon\sqrt n))$.

**Acortamiento sin sesgo.** Para posiciones consecutivas a distancia $g_i$, sea $\lambda_i$ el único entero congruente con $g_i$ módulo $d$ en el intervalo de longitud $d$ iniciado en $\lceil n^{4/5}\rceil$. Para $n$ grande, $g_i\ge b_n\gg\lambda_i$. Se mueve todo el sufijo en $(g_i-\lambda_i)/d$ pasos. El acortamiento de huecos anteriores traslada ambas puntas de cada hueco posterior. No cambia su longitud. Todos los sitios y desplazamientos intermedios están entre los representantes extremos iniciales, dentro de $[-n^2,n^2]$ aun considerando el redondeo hacia la izquierda. En (780) la ubicación de $G_0$ es la nueva y la de $G_d$ la anterior. La separación mínima es la nueva, por lo que se conserva el margen exigido por 102 §1.

La comparación de expectativas es telescópica. Para cada paso se condiciona en todos los suavizados salvo $K_i$ y todos los reemplazos anteriores, sin revelar perfiles ni ganadores. Esas variables son independientes de $K_i$ y del perfil porque el calendario de pasos y los sufijos son deterministas. Los premios resultantes son enteros, con la misma corrección $-K_i$ en todo el sufijo. Por ello se puede usar el mismo $K_i$ en cada uno de los pasos de ese intervalo. Los nuevos $J$ se toman independientes. El número total de pasos es a lo sumo la longitud inicial dividida por $d$, de orden $n^{1+\tau}$. Dividiendo por $\sqrt n$ y usando $\epsilon=n^{-3\tau}$ los errores de (780) se convierten en
$$
        C n^{7\tau-d_0}+C n^{7\tau-1/2}\log n .
$$
Esto verifica (781) sin condicionar en la conservación de los valores de los máximos.

**Restablecimiento de las distancias.** Los $J$ anteriores a la posición $i$ tienen media acumulada $-r(x_i-x_i')$. Así los premios corregidos son $u_i'+r x_i'$ salvo el error inicial de redondeo, y los incrementos restantes de reemplazo son independientes y centrados. La parte $h_{x_i'}-h_0+r x_i'$ se sustituye por la del primer representante. El diámetro residual es $\le m(n^{4/5}+d+1)$ y el coste en primera norma es $O(\sqrt{m(n^{4/5}+d+1)})$ por (559). La constante común tiene media cero aunque dependa de los incrementos.

Se quitan los redondeos de $K_i$ a coste $\le m$. Al sustituir cada $J+rd$ por una normal centrada de varianza $d\chi(r)$, se condiciona en los demás reemplazos y en los otros suavizados. La normal del intervalo activo queda libre, de modo que la tercera derivada del máximo promediado está acotada por $C/(\epsilon^2 n)$. Los dos primeros momentos coinciden y los terceros absolutos son uniformes. La suma del coste queda en (781). Se retiran las normales de suavizado y se añaden incrementos normales independientes de varianza $\lambda_i\chi(r)$. La desigualdad maximal cuadrática para las sumas parciales da el mismo coste que el diámetro residual. En cada hueco la varianza final es exactamente $(x_{i+1}-x_i)\chi(r)$ y los huecos tienen incrementos independientes. Para un browniano bilateral, incluso con un hueco que cruce el ancla, este vector tiene la ley requerida. Restituir una constante común de media cero no exige independencia de ella con el vector, porque se está calculando la esperanza del máximo.

En unidades $\sqrt n$ quedan, además del agrupamiento y (781), $O(n^{-\tau}+n^{2\tau-1/2}+n^{\tau-1/10})$. Para $\tau=\min(d_0/20,1/100)$ todos los errores se absorben en $C n^{-\tau/4}$. Las cotas son independientes de las magnitudes de los premios. El caso aleatorio se condiciona en datos independientes de cada perfil y con lecturas integrables. Esto prueba (778).

**Del máximo al proceso de (779).** Al incluir la fila cero con premio variable se obtiene $x\mapsto\mathbb E\max(x,M)$ en ambas leyes. Su derivada derecha es $\mathbb P(M\le x)$ y los cocientes de diferencias laterales encierran ese valor en cero incluso con átomo. Para el máximo gaussiano la unión sobre las coordenadas no nulas cuesta $C\epsilon\sum_j|t_j|^{-1/2}$ por (775). Con $\epsilon=n^{-\tau/8}$ basta el techo $C m^{3/2}$ para la suma. Las $ (2m^2)^m$ cajas y la inclusión y exclusión en sus $2^m$ vértices dan exactamente el factor de 107 §4, absorbiendo la etiqueta exterior por conservación de masa. Si $m\sim a_0\log n/\log(2+\log n)$ y $2a_0<\tau/16$, la discrepancia de etiquetas es $O(n^{-\tau/16})$. El acoplamiento de etiquetas seguido por completar según las leyes restringidas conserva las marginales. Se pagan las excepciones por Cauchy y las colas de (559). Sobre cada intervalo, la oscilación de los perfiles interpolados tiene cola exponencial en unidades $m^{-1/2}$. La suma por unión y la integración dan $O(\log(2+m)/\sqrt m)$ para el mayor error. Esto da (779) con la tasa logarítmica anunciada. La prueba de 108 sólo necesita (778).

## 3. De un único promedio suave a curvatura en 108

Además de 106 y 107 se usan [001](../avances/001_insercion.md) v2 §1, [002](../avances/002_afin.md) v2 §1, [007](../avances/007_equilibrio.md) v2 §§1–2, [084](../avances/084_cuerdas.md) v1 §8, (559) en las versiones de §1 de este dictamen, [088](../avances/088_duplicacion.md) v1 §§1 y 6 y [090](../avances/090_ganancia.md) v1 §§1 y 6.

**Escala y signo.** Para $q\in K_1$ se toma el entero $n$, $B=\sqrt n$, $H=1/B$, $u=U(q,H)$, $T=n/u$. Se cumple $TH^2u=1$ exactamente y $TH=\sqrt n/u\to\infty$ uniformemente por $u\le2$. En particular el paso $H$ de (609) está en su rango para las inclinaciones auxiliares fijas, sin necesidad de conocer una densidad de $v''$. En $X(z)$ los términos lineales de la entrada a precio $p=q+Hz$ y de la inclinación $-z i/n$ producen
$$
       X(z)=\frac{h_m(T)-h_0(0)+qm-Tv(q)}B .
$$
El flujo en equilibrio de precio $p$ es $v(p)$ por (37) en igualdad y la pendiente media es $p$. De aquí $\mathbb E X(z)=Q(z)+z(Tc(q)-m)/n$, equivalente a (784).

**Máximo sobre un conjunto aleatorio.** El cociente $U(q+sH,H)/u$ se acota a $s$ fijo por inclusión en el radio $(1+|s|)H$ y (619). Así tanto la lectura $D_s$ de la recta centrada como $Q(s)$ tienen el control uniforme requerido. Los dos valores $s=\pm4$ dan simultáneamente $A_i\le D-4|i|/n$ eligiendo $s$ de signo opuesto al de $i$. El ganador de la recta de precio $q$ da el piso $A_I=D_0$ y $4|I|/n\le D-D_0$. Para el perfil se usa el máximo de (559) a derecha y a izquierda por traslación y resta, o el máximo browniano. El exceso sobre $|i|/n$ en una corona de radio $2^j$ en dichas unidades tiene momento de orden $l$ acotado por $C2^{-j(b/2-l)}$ al usar orden $b>2l$. El resultado es uniforme en $p$ determinista. Se obtienen momentos de todo orden de los máximos y de los radios y por tanto (786), incluso si el recorte deja sólo el piso artificial.

Para $R=\lfloor n^\tau\rfloor$ se aplica (778) condicionado en toda la losa. Las filas accesibles y los premios $B(A_i-zy_i)$ se vuelven datos deterministas. La fila cero con premio $-BR$ siempre se incorpora, tomando el máximo de los dos premios si hay duplicación. Se evita proponer un premio $-\infty$ en (778). El cambio de amplitud browniana desde $\sqrt{\chi(q+Hz)}$ a $\sqrt{\chi(q)}$ cuesta $O(n^{(\tau-d_0)/2})$ por (775)–(776), uniformemente en $|z|\le1$. Es menor que $C n^{-\omega}$ para $\omega=\tau/4$. El radio de (786) permite absorber el error con un momento suficientemente alto. Por tanto (785) vale para una misma función $f$ de $z$ a $q,n$ fijos. Se comparan esperanzas y no se requiere construir un acoplamiento de todos los perfiles de equilibrio con la misma muestra de relojes.

**Derivadas.** El factor que inclina el browniano en $[-R,R]$ tiene covarianza $-y$ con $\gamma\mathcal W(y)$ y varianza $2R/\gamma^2$. Esto da el signo y normalizador de §3, sin mover el piso en cero. El multiplicador diferenciado $j$ veces tiene segunda norma $O_j(R^{j/2})$. Al comparar dos radios $R,2R$ es lícito usar la misma coordenada del radio mayor para ambas esperanzas porque conserva la covarianza correcta dentro del menor. Así el coste es $O_{j,a}(R^{j/2-a})$ por (786), para $a$ arbitrario. La convergencia uniforme del valor y de cada derivada de orden fijo justifica las cotas de (787).

**Piso.** El evento (640) de 090 a radio tres y nivel uno se refiere al mismo ambiente y a todos los pares de la caja. Las filas $\pm2n$ y $m$ están en él, luego (788) tiene probabilidad uniformemente positiva. Puede intersectarse con $D\le C_0$ sin usar independencia con el techo. Dadas las marcas, las diferencias gaussianas entre dos posiciones distintas son no degeneradas. El piso en cero tiene la misma pendiente que la oferta de esa posición. Se puede derivar el máximo recortado una vez bajo la esperanza a cada argumento fijo y después inclinar su posición ganadora para obtener $f_R''(0)=\mathbb E[(-Y_R)W_R]$.

En cada coordenada normal $G_I$ el coeficiente de una oferta es $-\gamma|I|^{-1/2}\int_0^y\mathbf1_I$. Es no creciente en $y$ incluso para las dos componentes del intervalo exterior. Para dos valores de $G_I$ sumar las desigualdades de optimalidad muestra que el ganador se mueve hacia la izquierda al aumentar esa coordenada. Con coeficientes iguales rige el desempate fijo. Por copia independiente todas las contribuciones son no negativas. Para la central, las ofertas en $\pm2$ una vez restada la proyección tienen piso constante y las demás techo constante en un evento de probabilidad positiva, uniformemente en $R>2$. Para acreditar la probabilidad de **ese evento residual** se puede usar un control de $|G_I|$ además de los brownianos y las marcas. El evento residual sólo depende de las coordenadas ortogonales y de la losa. Por tanto se pueden exigir después $G_I\ge M_0$ y $G_I'\le-M_0$ independientemente. La diferencia de coeficientes entre $-2$ y cualquier $y\ge-1/2$ es al menos $\gamma/(2\sqrt2)$, y se tiene la análoga hacia la derecha para la otra copia. Hay un desplazamiento de al menos uno en un evento de probabilidad fija y el factor $\sqrt2/\gamma$ está separado de cero. Esto da el piso uniforme al pasar a $R\to\infty$.

**Comparación de radios.** Para un $h$ dado se mantiene **un solo** $n,H,u,T,f$ al tomar todos los radios $lh$, $1/2\le l\le1$. No es preciso estimar la diferencia entre derivadas de dos promedios provenientes de duraciones distintas. De (783), poniendo $r=h/H$,
$$
 \frac{H}{u}D^{\rm sim}_{jlh}(q)
      =\frac{Q(jlr)+Q(-jlr)-2Q(0)}{(jlr)^2}.
$$
El error de sustituir las tres evaluaciones por las de $f$ es $O_k(n^{-\omega}/r^2)$ uniformemente en $l$. Los pesos de interpolación anulan las potencias pares desde el grado cuatro hasta $2k$ del numerador. Basta la derivada $2k+2$ de (787) para el resto $O_k(r^{2k})$. Con $b=\omega/(k+1+\omega)$ y $n=\lfloor h^{-2(1-b)}\rfloor$ se cumple $r\asymp h^b$ y $2(1-b)\omega-2b=2kb$. El redondeo no afecta esas comparaciones. El término común $f''(0)$ está acotado y separado de cero. A $h$ suficientemente pequeño son positivos los promedios $a_{lh}$ aun con pesos firmados. En su **cociente** se cancela $u/H$, que todavía no se controla por constantes. Esto justifica el paso logarítmico sin presuponer la conclusión.

Para $0<h'\le h$ se divide $h$ por dos hasta dejar un último cociente en $[1/2,1]$. La serie de diferencias de logaritmos es $O_k(h^{2kb})$. Se parte de una banda compacta de radios positivos ya en régimen de positividad uniforme, donde la continuidad de $a_h$ en $q,h$ da un máximo finito y un mínimo positivo. Se obtiene (790) en todo $K_1$. Tras transferir las diferencias a tests de soporte compacto en su interior, los pesos suman uno y queda $v''=a$ en distribuciones. Integrar dos veces da la derivada clásica.

**Módulo uniforme.** Una vez identificada la derivada se escribe cada diferencia simétrica como convolución con el núcleo triangular de masa uno. Su derivada integra cero y tiene norma $L^1$ igual a $2/(jh)$. Con $\gamma_0=2kb<1$, $D=1+2kM_1$, $\eta=C'_k/M_1$, la oscilación en un intervalo centrado en $K$ de largo $s$ satisface
$$
    \operatorname{osc}_{I_s} a
         \le C_{k,M_1}s^{\gamma_0}
                   +\eta\,\operatorname{osc}_{I_{Ds}} a .
$$
Se fija $M_1$ para que $\eta D^{\gamma_0}<1/2$, y luego una longitud terminal pequeña según el margen de $K_1$ y el umbral de (790). Se itera hasta esa banda. El resto es $\le C\eta^j\le C' s^{\gamma_0}$ y la suma previa es geométrica. Se admite cualquier exponente inferior a $2\omega$ eligiendo $k$ fijo grande. La inversión de $c=v'$ conserva el módulo por el piso positivo y da $g''(c(q))=-1/a(q)$. Los compactos se amplían antes de elegir constantes o umbrales y todas las inclinaciones auxiliares quedan en el margen al aumentar $n$. Concluyo (782) sin usar una convergencia previa del paisaje.

## 4. Exponentes y normalizaciones de 109

Usé [001](../avances/001_insercion.md) v2 §1, [002](../avances/002_afin.md) v2 §§1 y 4, [007](../avances/007_equilibrio.md) v2 §§1–2, [010](../avances/010_semilla.md) v2 introducción, [082](../avances/082_hueco.md) v1 §1, [084](../avances/084_cuerdas.md) v1 §8, [088](../avances/088_duplicacion.md) v1 §§1 y 6, [089](../avances/089_fijacion.md) v1 §§1 y 5–7, [091](../avances/091_tramos.md) v1 §1, [092](../avances/092_ramas.md) v1 §§1 y 4–5, 106 v1 §3 y 108 v1 §§1 y 5.

1. El dominio interior y la inversa $R=-g'$ se interpretan con los extremos que define 010. El compacto de precios tiene imagen compacta interior en direcciones. Se puede ampliar con margen antes de las dos expansiones de (793). Las identidades $g'(c(q))=-q$, $v''=a$, $g''(c(q))=-1/a(q)$ dan los signos y los restos uniformes al integrar dos veces. La simetría da $c(0)=0$ y (794). El caso $c_*=0$ tiene ya prueba anterior en (517).
2. De (620) se obtiene $\sigma_T^3/T=U(q,h_T)/h_T=2a(q)+O(h_T^\beta)$. Primero se deduce $\sigma_T\asymp T^{1/3}$ usando el piso de $a$, luego se inserta el orden de $h_T$ en el resto. Se comprueban (795) y la uniformidad para $q$ variable en el compacto. El factor de secantes no ha sido identificado con la varianza de la altura.
3. (795) convierte el margen $A T^{2/3}$ de las puntas de la semilla en margen fijo por $w_T$ en (622). Las otras dos lecturas son literalmente las de 089 §1, incluido el ancla $x_0=y-\lfloor Tc(q)\rfloor$. El piso en norma uno contra todo predictor de entrada controla la varianza condicional **promediada** tomando la media condicional como predictor y aplicando Cauchy. La afirmación sobre entradas de probabilidad $\ge1-\epsilon$ es (623), con constantes y umbral según $\epsilon$. Esto verifica (796)–(797) y distingue la ley de muestreo.
4. El déficit de la recta en (661) se obtiene por concatenación de $m$ losas independientes eligiendo la punta desde el futuro. Los premios afines de esas losas conservan su ley por traslación. Para la suma centrada su segunda norma es al menos $d\sqrt m\,\sigma_T$ y la cuarta a lo sumo $C\sqrt m\,\sigma_T$. De ahí el piso de la media de la parte positiva por interpolación y centrado. El techo $C m^\Theta\sigma_T$ en la losa conjunta, con $\Theta<1/2$, permite fijar un único $m$ para obtener el piso del déficit. En semilla, comparar con la oferta de la recta en acceso y pagar el fallo exponencial da el mismo orden frente a la tangente. El tránsito tiene media exacta por estacionariedad y flujo. A precio cero resultan (791)–(792) para tiempos grandes. En $[1,T_0]$ el evento sin marcas en cero deja la altura allí en cero y el de al menos una marca la deja $\ge1$. Con dos copias independientes dan un piso uniforme y el cono da el techo. El intervalo acotado queda cubierto.
5. Los momentos superiores en (796) y Jensen dan ajuste e integrabilidad uniforme de todo orden fijo con ambos centros. El piso de varianza pasa a toda ley subsecuencial. En (798) se sustituye $x=zT^{-1/3}$ en (793). El término lineal cancela $q(y-x)-qTc(q)$ en la notación de las filas físicas y queda $-z^2/(2a(q))$ más $O_{K,A}(T^{-\beta/3})$. El fallo de acceso es exponencial por (10) en el compacto ampliado de direcciones. La lectura con $-\infty$ sólo se usa en ley sobre la recta extendida y en composición.
6. Para el menor o el mayor origen al corte anterior, siempre con la misma convención extrema, (668) controla todos los ganadores. La intensidad de sitios elegidos se obtiene enviando una unidad de cada origen usado a su primer destino. A $T$ fijo existe ese primer destino por (668) y sumabilidad de colas en la dirección opuesta. Los receptores son los destinos de cambio de origen por orden. La igualdad de intensidades sigue de traslación y Tonelli y da (669) a partir de la cota de vecinos en (667). La edad previa de la recta puede ser cualquier valor determinista por la uniformidad de (559) utilizada en 092 §4. Se deduce (799). Un intervalo de radio $\delta T^{2/3}$ en torno a la media contiene a lo sumo $2\delta T^{2/3}+1$ sitios, lo que da el piso de varianza para $T$ grande. La cota del límite en intervalos abiertos por Portmanteau implica densidad acotada. Sin la convención de elección extrema este transporte de masa no justificaría el mismo enunciado.
7. Por consistencia de los prefijos hacia el pasado, la edad $A_n$ de la separación en equilibrio supera $T$ cuando a edad $T$ se observan ancestros distintos, salvo el caso nulo de marca en la fecha fija. Si coinciden, uno de los dos desvíos transversales es al menos $n/(2w_T)$ en unidades de 091. Así (667) y (668) dan (671) y, al insertar (795), ambas cotas de (800), con las constantes ampliadas para tiempos acotados. La escala $n^{3/2}$ es de cuantiles. La primera cota de (800) implica incluso $\mathbb E A_n=\infty$ a $n\ge1$ fijo.
8. Resolver $l^2=2as$, $l\chi=2s^2$ para $s,l>0$ da únicamente (801). En desplazamiento $zl T^{2/3}$ la pérdida dividida por $s T^{1/3}$ es $-z^2$ y en duración $tT$ es $-z^2/t$ para $t>0$ fijo. La varianza espacial dividida por $s^2T^{2/3}$ es $2|z|+o(1)$ por (775), con redondeo de un sitio y con caso $z=0$ inmediato. No se usa ninguna identidad del paisaje ni de las distribuciones especiales.

**Cierre del dictamen.** Los resultados anteriores son uniformes para elecciones deterministas en compactos interiores. El control simultáneo sobre todos los precios en un mismo ambiente sería otra afirmación. La cadena aquí auditada distingue la compresibilidad espacial, el coeficiente de curvatura y la varianza temporal. No advierto pasos faltantes dentro del alcance anunciado. La adenda siguiente es una propuesta adicional mía y queda separada de la validación de los resultados numerados.

## Adenda A · Piso para 108 sin la ganancia positiva de 090

**Propuesta de simplificación.** En 108 §3.2 sólo se necesitan dos ofertas separadas con piso fijo en las unidades de (783). El nivel positivo uno de (788) puede sustituirse en ese uso por $-C_*$ fijo grande. En efecto, (622) de [089](../avances/089_fijacion.md) v1 §§1–2, sólo su cota superior de momentos, junto con (10) de [002](../avances/002_afin.md) v2 §4, da
$$
    \mathbb P\{A_{-2n}\ge-C_*,\ A_{2n}\ge-C_*\}
                             \ge 1-C/C_*-C e^{-dT}.
$$
Ambos desplazamientos cumplen el margen tres en unidades $n=w_T$ y sus velocidades quedan en un mismo compacto de $(-1,1)$. Primero se usa (622) con piso y luego se retira el fallo de acceso por unión. Con $C_*$ grande y $n$ grande la probabilidad supera $3/4$. Esto sirve sin cambios de orden en la proyección gaussiana de §3.2, aumentando las constantes de la cota de las ofertas residuales y el umbral $M_0$. Se evita así la dependencia local de (640) en este paso. Otra vía sólo con (609) y (619) de 088 es la de dos rectas auxiliares en [curvatura_browniana.md](curvatura_browniana.md) §6.1. Estas simplificaciones locales no eliminan usos de la ganancia en ramas anteriores de la prueba de (773).

## Adenda B · Mejora candidata de (778) y del exponente de Hölder

**Propuesta nueva, pendiente de revisión independiente.** Tomo como único dato de respuesta (773) con $0<d_0<1/6$ uniforme en el compacto, además de (72), (559) y (775)–(776). Para cada $0<\omega<d_0/3$ propongo que existe $\delta>0$ tal que, con los mismos datos que en 107 y $D\subset[-n^{1+\delta},n^{1+\delta}]\cap\mathbb Z$,
$$
 \frac{1}{\sqrt n}\left|
   \mathbb E\max_{i\in D}(Z_i+u_i)
       -\mathbb E\max_{i\in D}(\sqrt{\chi(r)}\,\mathcal W(i)+u_i)
                    \right|\le C_\omega n^{-\omega}.
 \tag{A1}
$$
Eso permitiría en (782) todo exponente $0<\beta<2d_0/3$. La idea es que un desplazamiento de todos los premios de un sufijo se puede suavizar mediante una coordenada normal común a intervalos diádicos. El máximo del ruido que ve cada sitio cuesta entonces sólo un factor logarítmico, aun dejando disponible un suavizado en cada corte posible.

### B.1. Suavizado normal en la retícula

Sea $N$ el parámetro de (773) y sea $s>0$. En el paso (780) admitamos como $K_0$ una variable entera de ley
$$
        \mathbb P(K_0=k)
           = \frac{\rho_s(k+w)}
                   {\sum_{j\in\mathbb Z}\rho_s(j+w)},\qquad
              k\in\mathbb Z,\quad 0\le w<1,
$$
con $\rho_s$ la densidad normal de media cero y desviación $s$. La variable es independiente de los perfiles y del reemplazo $J$. Afirmo que el error del paso es a lo sumo
$$
 C N^{-d_0}\big(s^{-1}+\sqrt N\,s^{-2}\big)
                       + C s^{-2}\log(2+N) .
 \tag{A2}
$$
Para verlo, sea $\bar K$ el redondeo con media condicional de una normal de media $-w$ y desviación $s$. Su masa en $k$ es
$$
    \nu(k)=\int (1-|t-k|)^+\rho_s(t+w)\,dt .
$$
Por la masa uno y el primer momento cero de la tienda centrada, el resto integral de Taylor da
$$
  \sum_k|\rho_s(k+w)-\nu(k)|
         \le C\sum_k\int_{k-1}^{k+1}|\rho_s''(t+w)|\,dt
         \le C s^{-2}.
$$
Normalizar la primera sucesión de masas cambia la suma de módulos en a lo sumo otro tanto porque $\sum_k\nu(k)=1$. En la comparación de (780), a $k$ fijo el módulo de la diferencia de las dos esperanzas está acotado por $\mathbb E|G_d-G_0-J|\le C\log(2+N)$ por (72), independientemente de las magnitudes de los premios. Se compara la **diferencia** con ambas masas, pagando $Cs^{-2}\log(2+N)$ al sustituir $K_0$ por $\bar K$. En los dos términos con $\bar K$ el quiebre es entero, por lo que se integra exactamente contra la normal desplazada. El cálculo de 107 §2 se conserva con $\|\phi\|_\infty+\operatorname{Lip}(\phi)\le C(s^{-1}+\sqrt N\,s^{-2})$ y $\|f'''\|_\infty\le Cs^{-2}$. Así se obtiene (A2) a toda $s>0$ uniformemente en $w$.

### B.2. Un costo logarítmico para todos los cortes

Para $m\ge2$ representantes ordenados, se completa la lista hasta la siguiente potencia de dos sólo para indexar los intervalos diádicos. A cada intervalo $I$ del árbol completo, incluidas las hojas, se asigna una normal independiente $G_I$ de varianza $\sigma^2$, independiente de los demás datos. Sea $S_j=\sum_{I\ni j}G_I$. Se resta a cada premio físico entero $\lfloor S_j\rfloor$ una sola vez. Como cada suma tiene $O(\log(2+m))$ términos, la unión de colas normales da
$$
       \mathbb E\max_{j\le m} |S_j|\le C\sigma\log(2+m).
$$
La primera pérdida en el máximo es a lo sumo uno más ese coste.

En cualquier corte fijo de la lista, se expresa el sufijo de la derecha como unión disjunta de $k\le C\log(2+m)$ intervalos diádicos. Sea $G$ el promedio de las $k$ normales correspondientes. Es una normal de varianza $s^2=\sigma^2/k$ y se tiene
$$
               S_j=C_j+\mathbf1_{\{j\ \mathrm{a\ derecha}\}}G
$$
con todo el vector de los $C_j$ independiente de $G$. En efecto la covarianza con $G$ es $\sigma^2/k$ a derecha y cero a izquierda por disjunción de los intervalos elegidos, y la familia es gaussiana. Condicionamos en ese vector y en la parte fraccionaria $w=G-\lfloor G\rfloor$. La ley de $\lfloor G\rfloor$ es la de (A2), pues al descomponer la densidad según $G=k+w$ la densidad marginal de $w$ es la suma de las densidades trasladadas. Los premios del sufijo se corrigen ahora en $-\lfloor C_j+w\rfloor-\lfloor G\rfloor$, los de la izquierda en $-\lfloor C_j\rfloor$. Los primeros términos son premios enteros conocidos y se deja libre la variable común $\lfloor G\rfloor$.

Así, en cada paso de acortamiento se puede usar (A2) con $s=\sigma/\sqrt k$, condicionando también en todos los premios y reemplazos previos. Las normales del árbol son independientes del calendario determinista de pasos, del perfil y de los reemplazos. La descomposición se vuelve a hacer por separado al estimar la diferencia de expectativas de cada paso. No se arrastran de un corte a otro los condicionamientos, ni se observa el ganador. El mismo vector original de enteros $\lfloor S_j\rfloor$ sirve durante todo el acortamiento.

Al terminar, después de retirar la parte residual del perfil, se cambia $\lfloor S_j\rfloor$ por $S_j$ a coste total $\le1$ en el máximo. Al sustituir los $J+rd$ centrados por normales, para cada término se usa ahora la misma descomposición sin condicionar en la parte fraccionaria. El suavizado común del sufijo da una tercera derivada de módulo $\le C k/\sigma^2$. El coste por cambio de ley queda cubierto por (A2). Al final se retiran los $S_j$ por el mismo máximo de ruido que al principio.

### B.3. Dos parámetros de aplicación de la respuesta

Elíjase $\delta>0$ de modo que $3(\omega+\delta)<d_0$ y pongamos
$$
       \alpha=2\omega+\delta,\qquad
       b_n=\lceil n^{1-\alpha}\rceil,\qquad
       \sigma=n^{1/2-\omega-\delta}.
$$
El agrupamiento de 107 deja $m\le C n^{2\omega+2\delta}$ representantes. Por la cola exponencial de (559) y el máximo browniano, el error dividido por $\sqrt n$ es $\le C n^{-\alpha/2}\log(2+n)$, absorbible en $C n^{-\omega}$. El suavizado y su retirada cuestan $O(n^{-\omega-\delta}\log(2+n)+n^{-1/2})$. Los redondeos de premios son una sola vez, como en 107. La separación inicial de representantes es $\gg n^{4/5}$.

Acortamos en dos etapas. En la primera usamos $N=n$ y acortamos cada intervalo hasta una longitud en $[\lceil n^{4/5}\rceil,\lceil n^{4/5}\rceil+d)$. El número de pasos es $O(n^{1+\delta})$. Por (A2) con $k\le C\log(2+n)$ el error total dividido por $\sqrt n$ es
$$
       O\left(n^{2\omega+3\delta-d_0}\log(2+n)
                 +n^{2\omega+3\delta-1/2}\log^2(2+n)\right)
                              =O(n^{-\omega}).
$$
En la segunda etapa usamos $N=\lfloor n^{3/4}\rfloor$ y acortamos de nuevo hasta $[\lceil N^{4/5}\rceil,\lceil N^{4/5}\rceil+d)$. Los sitios aún están dentro de $[-N^2,N^2]$ pues quedaron entre los extremos iniciales, a distancia del origen $O(n^{1+\delta})$. Las separaciones se comprueban con el umbral del parámetro activo y las nuevas longitudes son de orden $n^{3/5}$. En esta etapa $s=\sigma/\sqrt k\ge\sqrt N$ para $n$ grande. Por (A2) el coste por paso es $\le C N^{-1/2-d_0}$, usando $d_0<1/6$. Hay $O(m n^{4/5})$ pasos, de modo que la cota dividida por $\sqrt n$ es
$$
             O(n^{2\omega+2\delta-3/40-3d_0/4})=O(n^{-\omega})
$$
porque $3\omega+2\delta<d_0$ y $d_0/4<3/40$. Los pasos de sustitución por normales se suman con las mismas cuentas, pues su coste $C k/\sigma^2$ ya está incluido.

El diámetro residual es $O(m n^{3/5})$. Eliminar del perfil ese tramo y reponer su varianza por los incrementos normales correspondientes cuesta $O(n^{\omega+\delta-1/5})$ en las unidades divididas por $\sqrt n$, menor que $C n^{-\omega}$. Se usan (559) y la desigualdad maximal de orden dos como en 107. El telescopaje de las medias de los $J$ y la suma de varianzas de los dos tipos de tramos acortados siguen siendo exactos porque el paso $d$ y la ley de reemplazo dependen de $\chi,r$ y no del parámetro $N$. Esto prueba la propuesta (A1).

En 108 §2 se elegiría $R=\lfloor n^\delta\rfloor$. El cambio de amplitud cuesta $O(n^{(\delta-d_0)/2})=O(n^{-\omega})$. En 108 §4 se conserva el argumento con pesos, con este nuevo $\omega$ y cualquier $k$ fijo. Se obtendría el módulo local de $v'',g''$ a todo exponente estrictamente menor que $2d_0/3$. Esta adenda es un refinamiento cuantitativo de la comparación de máximos esperados. No da por sí sola una tasa de potencia en (779).

Cierre de la revisión y su adenda, 15 de diciembre de 2026, 04:00, Santiago de Chile, UTC−03.

