# Reunión de dos entradas y regreso del fondo ordinario

15 de diciembre de 2026, Santiago. Segunda lectura matemática interna de N212 y N213 por el agente de revisión adversarial. Las líneas y versiones corresponden a la tabla del §9. Reconstruí las dos propuestas desde los capítulos indicados antes del contraste del §8.

**Dictamen.** Verifico N212 L5–160, incluidas la frecuencia, el reinicio y las consecuencias para el desacuerdo ordinario. En N213 L99 la desigualdad citada para el reloj tiene el sentido insuficiente para deducir la cota del radio. La cota es cierta y doy la reparación en §6. Con esa corrección verifico N213 L5–122. La vía más corta manteniendo sus comparadores es elegirlos desde el principio en su acoplamiento estacionario ordenado. El §7 da además una prueba candidata con un solo auxiliar.

**Alcance.** Examino las implicaciones a partir de los insumos anteriores, en particular 22–24, 38, 40, (Contacto) de 15, (Niveles-evento) de 49 y (Par-potencia) de N201 L174–181. Rehago la adaptación de 14–15 al peso de futuro y la transferencia de 09. No audité aquí desde cero todas las pruebas anteriores ni la construcción del empalme de N201. No intervienen (CU), (IB), el paisaje ni una ley de Palm. Las constantes son locales en un compacto interior ampliado, para parámetros deterministas. Se usa $\eta_i=h_{i-1}-h_i$, $c=v'(r)$, $j=v(r)$, $H=-\infty$ sin acceso y $H^+$ sólo en las cotas de momentos que lo especifican. Escribo $d_{\rm TV}=\sup_E|\mu(E)-\mu'(E)|$.

## 1. N212 L23–65 · Frecuencia de entradas aptas

El corte determinista $-T_*$ deja las dos marginales estacionarias, independientes en conjunto de los incrementos futuros. Basta considerar $R_*/m$ grande, pues $m/R_*=\max(m/R_T,m\Delta^2/\rho^2)$ para el $\rho$ fijo. Por 22 L31–45, $R_*\le C T_*^{2\Theta}$, de modo que $M\le \tfrac12\log_2 T_*+C$. Todas las duraciones elegidas son $\ge d\sqrt{T_*}$ y se puede aplicar (Reloj) desde la última. Resulta

$$
 R_{S_0 2^{-a}}\ge d R_*2^{-2\Theta a}\ge d\sqrt{mR_*},
 \qquad \Delta B_{S_0 2^{-a}}\le\rho .
$$

Fijada una marginal $s=r$ o $r'$, su trayectoria desde $-T_*$ tiene la ley de una restricción del equilibrio bilateral de 03 L18–28. De esta manera las pruebas de pasado de 40 L3–16 pueden ir más atrás que $-T_*$ al estimar la probabilidad de muchos fallos. El algoritmo en cambio consulta únicamente las alturas relativas reales al corte. Aun si el acoplamiento arbitrario inicial no tiene una extensión bilateral conjunta, se suman las cotas de las dos marginales.

En el corte $-2S$, $S=2^k$, los radios a ambos precios son comparables por 22 L45. El intervalo del anillo $a$ de longitud redondeada $L\asymp 2^a R_S(s)$ y tolerancia $b_*=L_0 2^{a/4}$ en 40 da oscilación $\le C L_0 B_S(r)2^{3a/4}$. Se usa el primer intervalo que contiene la fila y la de referencia. El cambio del centrado añade $\Delta B_S |x|+O(\Delta/B_S)$. Para la prueba $b$ de 40 la duración de pasado es a lo sumo

$$
 C 2^b L_0^2 2^{a(1/2+1/(2\theta))}S ,
$$

porque $t_s(\sqrt L)/S\le C2^{a/(2\theta)}$. El costo es $C_q(2^b L_0 2^{a/4})^{-q}$. Se usan las coberturas numerables de 40 L45–60, cuya validez casi segura basta. En particular un solo ensayo finito no certifica todos los éxitos.

Con $\ell$ como en N212 L60, el intervalo de edades que usa cada fallo queda entre $2^{k+1}$ y $2^{k+\ell+2}$ con margen en el extremo grande. Para $[k,k+\ell]$ disjuntos las regiones temporales son disjuntas. El costo de la unión a $k,\ell$ fijos es $\le C'_q 2^{-q(\ell+1)}$ para cualquier $q$ elevando el orden de entrada, pues $\ell+1\le C(1+\log_2 L_0+b+a/4)$ y hay a lo sumo $C(\ell+1)^2$ pares. Si fallan más de $M/8$ índices se elige un testigo por índice y luego los intervalos disjuntos en orden de longitud decreciente. Cada descartado está en la dilatación triple de alguno escogido. La suma de cardinales de los escogidos excede $M/24$. Se multiplica la cota sólo para familias disjuntas prefijadas y después se suma liberando esa condición, como en 41 L51–75. Queda el mayorante de N212 L62–64. El exponente $M$ cuenta los inicios posibles aunque el primer índice sea arbitrariamente grande. Al elegir $L_0$ grande el costo es $C e^{-dM}$ y la unión de ambas marginales da el umbral $M/4$.

## 2. N212 L67–135 · Encuentro en un intento

Las piezas posteriores tienen $t_l/S\asymp2^{-l}$ incluso en las dos últimas, de longitud uno. El control de 24 L7–19,67 se puede tomar función de los relojes de cada pieza, por ejemplo la menor constante entera que funciona para las puntas y cortes requeridos. Los conos finitos y el agotamiento de filas bastan. Con $B_l=B_{t_l}$, el término positivo al convertirlo a la escala $S$ cuesta a lo sumo

$$
 C A\,2^{l\theta/4}(B_l/B)^{1-2\xi}(1+|y|)^\xi
 \le C A\,2^{-l\theta(3/4-2\xi)}(1+|y|)^\xi.
$$

El exponente $3/4-2\xi>1/2$ alcanza. El descuento es al menos $k 2^{-\theta} B/B_l$ en unidades de la oscilación de la madre porque $(1+t_l)/t_l\le2$. Sumando y absorbiendo $C A(2+D_\Sigma)^\xi$ se obtiene $U\le C_A-k_1 D_\Sigma$ para todos los caminos y $-U\le C_A-k_1 D_\Sigma$ para la conexión elegida hacia atrás. Ambos signos se aplican al mismo camino elegido, dando $D_\Sigma\le C_A/k_1$.

El conector tiene duración en $[2S/3,S]$. En 23 L53–72 se exige explícitamente acceso además del control de $H^+$. Los radios exteriores son fijos en unidades propias del conector. La cota de 24 con punta final $y$ da la otra mitad del requisito. Eligiendo $C_2$ grande se paga a lo sumo $1/4$ en total. Para la continuación desde $x$, el término $C_2(1+|y|)^\xi$ queda absorbido por $k_1D_\Sigma/2$ y una constante. Las oscilaciones pagadas suman al menos $|x|-1$. Por tanto $k_3$ puede elegirse $\le\min(k_2,k_1/2)$ independientemente de $A,C_2,\sigma$. El minorante en $|x|\le1$ se consigue uniendo el puente y la conexión anterior.

El techo para caminos que evitan $K_0$ es exterior, pues se exige la evitación en ambas caras y cada avance es un cobro. En 39 L3–10 la potencia de $\sigma$ permite fijar $k_4$ antes de $\sigma$. Después de fijar los descuentos escogemos $\rho<\min(1,k_3/4,k_4/4)$. El costo lineal de $|x|$ se absorbe porque $|x-y|+|y|\ge |x|$. Si en cambio se visita $K_0$ con una punta exterior a $K_1$, entonces $D'\ge9r_0$ y $|x|\le r_0+D'$. La cota lineal negativa con $C_5$ grande absorbe también la pendiente residual. Para aplicar 38 L19–34 se toma allí un único parámetro al menos $\max(C_5,r_0)$ en la banda y en la pérdida.

En 38 L39–57 el nivel $J_*$ es determinista para la ley y la escala, elegido en una lista finita. El suceso del premio interior es independiente del techo exterior de evitación. El mal suceso de dos caminos con cobros disjuntos se paga por (BK) de 01 L121–134, conservando todos los cobros de cada certificado. Los caminos con ambas puntas en $K_1$ pueden abandonar la banda intermedia. El descuento por este fallo y por la excursión cuesta $\le p_{\gamma J_*}/4$ tomando primero la lista, después $\sigma$ pequeña y por último $S$ grande. Para la excursión basta usar $l=\gamma J_*$ en 38 L19–34 y su coste inferior en L41. El éxito inicial cuesta en probabilidad al menos $(3/4)(p_{\gamma J_*}/2)$, con ínfimo positivo por 38 L12–16 a $\sigma$ fijo.

El puntaje alcanzable es $\ge\gamma J_*-2C_6>C_4$. Para cualquier ganador ambas puntas han de estar en $K_1$, y al restar las dos contribuciones exteriores se conserva $\gamma J_*-4C_6\ge J_*$. Cualesquiera dos ganadores cobran una misma marca. En su cara posterior coinciden, incluso si uno avanzó y el otro permaneció. Por 01 L17–22, permutar los sufijos conserva la suma y da el signo $\le$ de N212 L133. Al repetir con el par de destinos permutado sale igualdad. La diferencia entre alturas de los dos perfiles es constante en toda la lista. No se necesita un punto común a la familia completa.

## 3. N212 L138–160 y L13–19 · Reinicio y desacuerdo ordinario

Sea $\mathcal H_t$ la historia de ambas entradas y todos los relojes revelados hasta el corte $t$. En cada comienzo la decisión de intentar es $\mathcal H_{-2S}$-medible. Los comienzos aleatorios se reducen a una lista finita de cortes deterministas multiplicando por el indicador de cada comienzo. El éxito inicial es medible en $[-2S,-S]$. Incluso condicionado en este éxito y en la historia revelada hasta $-S$, los relojes de $(-S,0]$ siguen teniendo su ley producto. Tras cada prueba se revela la pieza entera. Se pasa a la siguiente sin revelar nada de ella, o se reanuda el algoritmo en el corte posterior a la primera pieza fallida. Los cortes deterministas no llevan marcas casi seguramente.

La ley del perfil observado en un reinicio puede estar sesgada. Basta que el intento use su condición real de entrada y que el futuro siga siendo ordinario. Con $A$ de N212 L74, la probabilidad de éxito completo desde un intento es $\ge 3p_0/4$. Dada la historia previa, el fallo al inicio gasta una pieza y el primer fallo posterior de índice $l$ gasta $l+2$, incluida la última pieza si corresponde. Su probabilidad es $\le C_p A^{-p}2^{-p l\theta/4}$ aun descartando las condiciones de éxito previo. Así el incremento de $\mathbb E[\mathbf1_{\rm fallo}e^{aL}\mid\mathcal H_{-2S}]$ desde $a=0$ es a lo sumo

$$
 e^a-1+C_p A^{-p}\sum_{l\ge0}2^{-p l\theta/4}(e^{a(l+2)}-1).
$$

Tiende uniformemente a cero cuando $a\downarrow0$. El factor esperado es $\le1-p_0/2$ para $a>0$ pequeño. En cada decisión se registra ese factor aleatorio con indicador de fallo, o uno si se salta o ya se paró. La esperanza del producto es $\le1$ por la torre sobre a lo sumo $M$ decisiones. En ausencia de éxito y con $\le M/4$ entradas malas, la suma de duraciones fallidas es $\ge3M/4$, aun si el último intento rebasó la lista. Markov y §1 dan $e^{-3aM/4}+C e^{-dM}\le C'(m/R_*)^\epsilon$. Condicionar el producto en la frecuencia no estaría justificado. La prueba la usa únicamente al final.

A igual precio, sustituir por una entrada independiente da la independencia con cualquier dato medible en el pasado no anticipativo hasta $-T$. En el acoplamiento estacionario ordenado de 03 L20–28, la ley de salida es la misma al variar $T$. Mandar $T$ a infinito da N212 L15–17. Para la observación temporal el cono desde $(0,t)$ contiene todos los conos anteriores por permanencia. Su alcance $D_t$ tiene ley Poisson de media $t$, independiente de la entrada por 01 L5–9. Coincidir en los $1+D_t$ gradientes basta. Por Jensen con $\epsilon\le1$ se obtiene N212 L155–158. Para cada $p>0$, 27 L110–117 da los dos mayorantes de momentos integrando las colas. Para las cotas inferiores se toma $m=\lfloor b\Delta^{-2}\rfloor$ o $t=b\Delta^{-2}$ con $b>0$ pequeño y $\Delta^2\le b$. En el resto bastan $J_\Delta\ge1$ y la espera hasta la primera marca. Esto no afirma una ley límite ni se extiende a un inicio sesgado por actividad.

## 4. N213 L5–31 · Proyección y dominación

En la ley bilateral ordinaria $P$, $\lambda$ añade conteo de fila y Lebesgue en $u<0$ al fondo sin inserciones. En 17 L3–18,100–106 se obtiene $B_{ab}\le2I_{ab}$, $\int B_{ab}\,d\lambda=j$ y $j/2\le M_n\le C$. La ley $\beta_n$ puede anularse en partes de la ley $\nu_n$. La vuelta en variación total más abajo evita dividir por $Z_*$.

Con test uno, el segundo potencial de 09 L9–17 vale $(A_b-A_a)^+$. Su variación en el sentido del tiempo creciente, de $-U$ a $-T$, se calcula por 09 L36–48. Con $p=X_b-X_a$, $q=d_b-d_a$ la resta es $p^++q^+-(p+q)^+$. Si $q<0$ se tiene $X_b=0$ por 17 L60–64. Si $q\ge0$ la resta es $\min(q,(-p)^+)$. En ambos casos resulta $B_{ab}$ con signo positivo. Todo indicador $Y$ de los relojes recientes $\mathscr F_T$ permanece idéntico al integrar las marcas anteriores a $-T$ por Mecke. Es válido para todas las filas, por agotamiento o directamente por invariancia del indicador y la convergencia absoluta a horizonte fijo. Así con $L(t)$ de N213 L24,

$$
 \int_{-U<u<-T}Y B_{ab}\,d\lambda
 =\mathbb E_P[Y(L(T)-L(U))].
$$

El término remoto es $\le C n(1+U)^{-1/4}$ por 08 L64–76 y se elimina a $n$ fijo. Para cada destino, con su lista de premios futuros fija de soporte viable finito, 04_listas L9–18 da $\mathbb E_P[\sum_i A_i^a(T)\mid\mathscr F_T]=j$ y lo mismo para $b$. La densidad de la submedida antigua de $\beta_n$ es exactamente

$$
 1-j^{-1}\mathbb E_P\!\left[\sum_i\min(A_i^a(T),A_i^b(T))\mid\mathscr F_T\right]\in[0,1].
$$

La diferencia entre la ley ordinaria y esta submedida es positiva de masa $\beta_n(-u\le T)$. Compararla con la parte reciente da el costo de N213 L18 sin factor dos.

Para N213 L31 fijo $Y=\mathbf1_E$ con $E\in\mathscr F_T$ y limito la medida de 14 L7–17 a $u\in[-N,-T)$ y $J_i\cap E$. Su masa es finita por el cono de 15 L3–13. Denoto por $A_E$ su supremo ponderado. Como $E$ es de futuro para cada $u$ integrado, 14 L19–64,100–107 usa $A_E$ en todos los errores. Los aumentos de 15 L65–74,94–113, la asociación de L124–130 y los controles ordinarios transferidos de L54,135–158 se hacen antes de $u$ preservando $E$. Se conservan los dos máximos de L23–39 sin redefinirlos. En L162–169 la cuenta por realización es $\le C S Z^2 Y$. Por tanto

$$
 \mu_E(D_i\le z)\le C S Z^2 P(E)+C'A_E/h,\qquad
 A_E\le C'' P(E)+A_E/2
$$

tras fijar $r_0$ como en 15. En L173–186 la clase $m_i+K_i=l$ cuesta a lo sumo $C P(E)w(l)e^{-d'l}$ para $l$ grande. Se absorbe $l^2$ del área y un exponencial menor, se divide por $M_n$ y se retira $N$. Esto prueba la dominación incluso con el peso exponencial. No se ha atribuido a una consulta del pasado con punto ya sesgado su ley previa al sesgo.

## 5. N213 L33–57 · Separar la etiqueta

Por N201 L5–21,174–181, al promediar sobre la segunda copia independiente con $n'=n$ se obtiene la distancia media de la ley condicional en $G_{j_0}$ a su marginal. Al promediar ambas copias con $n\le n'\le2n$ se comparan marginales. La suma geométrica diádica y la completitud en el espacio numerable de etiquetas dan la probabilidad límite $\pi_r$ y el mismo orden $C n^{-d_0}$ para N213 L37–40. Es la parte de N210 L23–37 necesaria aquí. Se usan los índices para $n$ suficientemente grande y se absorben los casos restantes.

En 44 L3–14 y 49 L16–33, $|u-t_C|\le S/2$ y el borde superior del recinto es $t_C+2S\le u+5S/2$. El registro reciente reemplazado por la configuración vacía si falla la separación es medible en el exterior marcado. El cambio cuesta a lo sumo $p_T=\nu_n(-u\le T+C_0 n^{2/5})$. La desintegración y el retorno al registro verdadero dan distancia $\le C n^{-d_0}+2p_T$ de la conjunta a $\pi_r\otimes(\nu_n|_{\mathscr F_T})$. Se puede reemplazar $\pi_r$ por la marginal de $Y_n$ con costo $C n^{-d_0}$. Evaluando $Z_*(Y_n)\mathbf1_E$ en esa comparación y usando $\mathbb E_{\nu_n} Z_*=j/(2M_n)\ge d$ se obtiene

$$
 d_{\rm TV}(\nu_n|_{\mathscr F_T},\beta_n|_{\mathscr F_T})\le C(n^{-d_0}+p_T).
$$

Por §4 y $\beta_n(-u\le T)\le C p_T$ se deduce (Reciente). En N194 L108–118 se tiene la potencia arbitraria $k$ para $n\ge k$. Por $T_n\ge d n^{1/(2\Theta)}$ resulta (Losa-reciente) con $d_1=\min(d_0,1/(2\Theta)-2/5)>0$, independiente de $k$. Los $n<k$ se absorben en $C_k$.

### Variante candidata para la edad pequeña

Se puede deducir la cota utilizada en el párrafo anterior directamente de 49 L74–79. Sea $t\ge1$. En la transformación de 09 L85–111 para $I>0$ y $-u<t$, en la cara anterior de la segunda inserción ambos destinos tienen una opción óptima pasando por la fila $i$. Para $n$, $d_n>0$ fuerza el avance $i\to i+1$. Para cero se usa el mismo avance si $d_0>0$. Si $d_0=0$, $X_0>0$ permite la opción $b_i'+P_i^0=H_0$ permaneciendo en $i$ en la segunda marca. Se completan con el mismo prefijo óptimo desde $-t$ en la llegada. El suceso ordinario único es que existan dos óptimos de equilibrio con un origen común en $-t$. No hace falta exigir el desempate inferior. Al menos un origen dista $\ge n/2$ de su característica. Por 22 L52 y (Niveles-evento),

$$
 \nu_n(-u<t)\le C_p l^3 (R_t/n)^p+C e^{-dl}.
$$

Para $R_t/n$ pequeño, $l=\lceil C_k\log(n/R_t)\rceil$ y $p$ grande dan cualquier potencia de $R_t/n$, luego de $t/T_n$ por (Reloj). En $0<t<1$, $i\le0$ y $i+1$ debe alcanzar $n$. Los relojes posteriores al corte son independientes de $m_i$ en $P$. Por 01 L9 y 07 L88–92 el costo es $\le C\int_0^t\sum_{a\ge n-1}v^a/a!\,dv\le C' t^n/n!$. Para $n\ge k$ se usa $T_n^k/n!\le C_k$.

## 6. N213 L61–122 · Perfil y tubo bajo el sesgo

Con $x=m/n$, $B=(mn)^{1/4}=\sqrt m\,x^{-1/4}$ y $R=B^2$ se tiene $T/T_n\le C x^{1/(4\Theta)}$ por la cota superior del cociente $B_{T_n}/B_T$ de 22 L39. También $m/R=x^{1/2}$ y $a=x^{-\xi_0}\le B^{1/3}$ para $0<\xi_0<1/16$. Los precios $r\pm a/B$ están en un compacto ampliado para $x$ pequeño. Por 23 L15–40 los orígenes auxiliares a precio mayor están a la izquierda y los de precio menor a la derecha, en radios separados del origen por $dA$, salvo costo $C_p x^p$ para cada $p$. Se usan las dos salidas extremas y el orden para todos los óptimos.

Para la entrada real en $P$, la envolvente centrada dividida por $B(1+|z|)^{3/4}$ tiene normas uniformes por la serie $\sum_{j\ge0}2^{-j/4}$ aplicada a 16 L3–9. Con $V$ de 24 L7–19 y $W$ dicha envolvente, desde la punta final el techo del puntaje es $\le C(V+1+W^4)-kD/2$. Las dos desigualdades sobre la opción de conexión dan $D\le CV$ y puntaje $\ge-C(V+W(1+V)^{3/4})$. De ahí las normas uniformes para el radio de todos los candidatos de déficit $\le B$, simultáneamente para las salidas. La tolerancia $\delta_0 A$ con $A\ge d a^\alpha$ basta al elegir $\delta_0$ pequeña y después $x$ pequeño.

Para $\nu_n$ se retira $-u\le s+T$ por §5. Se fija $l=\lceil C_1\log(1/x)\rceil$. La contracción de antecesoras de 09 L96–104 conserva todas las alturas en $u$ antes de insertar. Con una misma ancla anterior a la operación, la primera inserción aumenta en $f_i$ la fila $i$ y la segunda puede aumentar a lo sumo $f_{i+1}+f_i$ la suya. Los demás sitios no varían en ese corte. El supremo del cambio posterior es $\le m_i\le l$ por 01 L17–22. Se conserva la losa $[-s-T,-s]$. Cada camino óptimo original tiene en la llegada déficit $\le 2l\le B$ a $x$ pequeño. En 49 L74–79 se usa un solo evento de llegada, la existencia de un candidato de esa tolerancia con origen demasiado alejado para algún destino de la lista. Así el costo es $\le C_p l^3 x^p+C e^{-dl}$ además de la edad descartada. Esta estimación evita imponer estacionariedad al perfil sesgado.

**Primera implicación insuficiente, N213 L99.** Escribo $z=r-a/B$. Si $t_z(B)\le T$, ya $R_T(z)\ge R$. Si $t_z(B)>T$, conocer $t_z(B)\ge d a^{-\beta}T$ deja sin controlar cuán grande es $t_z(B)/T$, que es precisamente la razón necesaria para minorar $B_T(z)$. El lado citado permitiría por sí solo una razón arbitrariamente grande. La desigualdad afirmada en L97 es verdadera. Por 22 L5–26,

$$
 w_{1/B}(z)\ge d a^{-\beta}w_{a/B}(z)
 \ge d' a^{-\beta} w_{a/B}(r)\ge d' a^{-\beta} w_{1/B}(r).
$$

Luego $t_z(B)\le C a^\beta T$. En el caso pendiente, $B/B_T(z)\le C' a^{\beta\Theta}$ por 22 L39. Así $m/R_T(z)\le C x^{1/2-2\beta\Theta\xi_0}$ y $ma^2/B^2=x^{1/2-2\xi_0}$. Las condiciones de L99 dejan ambas potencias positivas. Los descendientes afectados son (Perfil-reciente), (Tubo-reciente) y sus cambios de peso. La proyección y (Losa-reciente) son independientes de este paso.

**Reparación recomendada.** Elegir los dos auxiliares en el acoplamiento estacionario ordenado de 03 L20–28, juntos independientes del fondo. En $P$, al salir de la losa tienen todavía esa ley. N212 L13–19 a separación $2a/B$ da costo $C(4ma^2/B^2)^\epsilon$ de alguna discrepancia. Se pueden suprimir el cambio de centro y la segunda condición sobre $\xi_0$. Es importante retirar la posible lectura de independencia mutua de los auxiliares. Los demás controles sólo usan sus marginales. La separación de los orígenes auxiliares respecto de la zona central y la coincidencia de sus gradientes dependen de los auxiliares y de los relojes, luego se transportan por (Losa-reciente). El control del perfil verdadero se transfiere por separado como antes. El cruce de 28 L13–20 da $\eta_i^-\le\eta_i\le\eta_i^+$, pues el elegido a mayor precio hacia $i$ sale a la izquierda del verdadero hacia $i-1$ y el intercambio da $h_i^++h_{i-1}\le h_{i-1}^++h_i$. Sustituir en ambas leyes por el auxiliar menor es la misma función de los datos comparados en §5.

**Tubo.** Para N213 L107–120 se reutiliza $x=D/n$. Los gradientes de las filas iniciales elegidas suman $M\asymp D x^{-1/8}$ coordenadas, con $M/n\le Cx^{7/8}$. Como $R_s\le D\le\sqrt{Mn}$ se dispone de (Perfil-reciente) a ese tamaño. Es lícito proyectar a $\mathscr F_s$ y aplicar la evolución con $-\infty$ fuera de las filas iniciales, asignando un registro fijo si faltase algún acceso. El perfil se reancla en la misma fila de referencia. Para todos los subintervalos desde $-s$ el argumento con $V,W$ funciona a escala $S=t_r(\sqrt D)\ge s$, usando el extremo fijo del reloj para duraciones pequeñas. En efecto $\delta\le2$ retiene el descuento lineal y las puntas finales están en radio uno. Para pérdidas $\le2l$ se obtiene $D'\le W_1+C l/\sqrt D$ con $W_1$ de todas las normas uniformes. Aun para $D$ acotado, $l=O(\log(1/x))=o(x^{-1/8})$. El costo en $P$ de un origen exterior es $\le C_p x^p$ para todo $p$, sin sumar sobre filas o tiempos. En $\nu_n$ se descarta $-u\le s$ y se repite el transporte por 49 con el único evento de llegada correspondiente. La probabilidad remanente es de potencia positiva.

La observación es medible porque el tubo en un horizonte fijo toca finitas filas y en cada una corresponde a un intervalo determinista. Se puede registrar valores en racionales interiores y extremos, con límites laterales y hasta los intervalos degenerados. Para los óptimos y déficits bastan los conos desde el extremo tardío de cada fila y la enumeración de los cortes a ambos lados de sus marcas. Si $s=0$ la restricción inicial es exacta. Los relojes después de cero siguen independientes de la ley marcada, cuyo peso usa sólo el pasado. Para N213 L122 la función $Z_*$ toma valores en $[0,1]$ y sus integrales bajo la marginal y bajo $\pi_r$ son uniformemente positivas. Ponderar y renormalizar conserva el orden del error. Se recupera la ley conjunta ordinaria del fondo y sus relojes, sin separar estos últimos del perfil que producen.

## 7. Variante candidata · Un único auxiliar sin inclinación

La prueba de N212 admite el siguiente refuerzo a igual precio. En el algoritmo ordinario se prueba la aptitud de las dos entradas **originales** con constante $C_0$ y se eligen los parámetros del encuentro para $C_0+1$. Su éxito fuerza simultáneamente la coincidencia de gradientes para cualquier perturbación de norma supremo $\le l$ de las alturas de cada entrada inicial, siempre que $2l\le\min_S B_S$ en las escalas de intento. En efecto, por 01 L17–22 la perturbación en un corte sigue acotada por $l$. Reanclar cuesta a lo sumo $2l/B_S$. En el intento exitoso todas las entradas perturbadas son por tanto aptas con la constante ampliada. Las condiciones restantes son de relojes y la prueba de §2 es determinista para cada entrada apta. La probabilidad de fallo del algoritmo ordinario sigue siendo $\le C(m/R_T)^\epsilon$. Se puede usar ese fallo medible sin cuantificar en el evento sobre perturbaciones arbitrarias.

A las escalas de N213 L63–76, $\min_S B_S\ge d(mR_T)^{1/4}=d\sqrt m\,x^{-1/8}$ por §1. Por tanto $l=\lceil C_1\log(1/x)\rceil$ satisface la condición. Se toma una única entrada auxiliar de ley $\mu_r$ independiente de todo el fondo al tiempo $-s-T$. En $P$ se aplica el algoritmo a la entrada real y la auxiliar. En $\nu_n$ se retira $-u\le s+T$. Si la auxiliar y la real discreparon en $J$ con $m_i+K_i\le l$, la operación de 09 deja igual la losa, conserva el auxiliar y varía la entrada real a distancia $\le l$ antes de reanclar. El algoritmo en la llegada ordinaria necesariamente falló, pues la entrada real de partida es una perturbación admitida de la entrada de llegada. Es un único suceso ordinario independiente de la identidad del punto marcado. La transferencia de 49 L74–79 admite el auxiliar conservado fijándolo en el argumento y promediando al final. Se paga

$$
 C l^3 x^{\epsilon/2}+C e^{-d l}
$$

además de la edad pequeña. Sustituir por esa auxiliar en las dos leyes y usar (Losa-reciente) prueba (Perfil-reciente) sin localizar orígenes ni cambiar de precio. El resto del argumento del tubo se conserva. Este refuerzo y la variante de §5 son propuestas de esta lectura para revisión independiente.

## 8. Contraste posterior

La fórmula de §4 coincide con la de la lectura de antigüedad L126–139 tras dividir por $j$. En L252–274 se emplea una norma dual con factor dos respecto de la convención de N213. Coinciden las separaciones de la etiqueta y de los relojes al ajustar la normalización. Su prueba de L163–193 permite caminos casi óptimos por filas contiguas en la cara posterior de la segunda marca. La variante de §5 usa la cara anterior y dos opciones óptimas, incluso ante el empate de $d_0=0$. N194 L108–118 llega a la misma cota de edad por la sustitución de tres filas de N192 L75–121. Ninguna de estas comparaciones atribuye independencia entre la entrada ordinaria de un corte y los relojes posteriores bajo $\nu_n$. Esa independencia se usa en $P$ antes de transferir.

## 9. Fuentes matemáticas

Fechas locales de modificación en Santiago y SHA-256 de las versiones consultadas. Las referencias con dos dígitos corresponden a la carpeta de prueba.

| Versión | Archivo | Modificación | SHA-256 |
|---|---|---|---|
| N212 | [alternativas/reunion_entradas.md](../alternativas/reunion_entradas.md) | 2026-12-15T00:40:30-03:00 | `4cec31a22e0c8e2aed1260b2b020570bc0b96319948103ee5e9a66e3da7658ef` |
| N213 | [alternativas/reciente.md](../alternativas/reciente.md) | 2026-12-15T00:45:42-03:00 | `828b3e744e38c0c2dfe3a5dc152d71f60a67212db48746488fa8cd8c048ae74f` |
| N201 | [alternativas/continuar.md](../alternativas/continuar.md) | 2026-12-15T00:19:14-03:00 | `607b10837aba39d60bf7f2ee356d5eeec47b9c3082759296db4bcc10953a80d5` |
| N210 | [alternativas/potencia.md](../alternativas/potencia.md) | 2026-12-15T00:35:29-03:00 | `9628c4d46efd67f90f55fe29265f57d2a3c397c7006cf34d071df803dc560dee` |
| N192 | [alternativas/tres_filas.md](../alternativas/tres_filas.md) | 2026-12-14T23:53:32-03:00 | `ac5fcbeaf2b047af25ba6d3110380ff0242691e9b9e8e3bcbc4d32bf656de8c1` |
| N017 | [prueba/01_modelo.md](../prueba/01_modelo.md) | 2026-12-14T18:43:33-03:00 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N019 | [prueba/03_equilibrio.md](../prueba/03_equilibrio.md) | 2026-12-14T18:43:54-03:00 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| N029 | [prueba/04_listas.md](../prueba/04_listas.md) | 2026-12-14T18:50:29-03:00 | `8498e4198f10e151bcafb624a87c404afacc072d8f365c456a45f5baee257812` |
| N031 | [prueba/07_encaje.md](../prueba/07_encaje.md) | 2026-12-14T18:56:41-03:00 | `2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854` |
| N033 | [prueba/08_umbral.md](../prueba/08_umbral.md) | 2026-12-14T19:01:49-03:00 | `9b95059957277a425ac265e4c5ca046486538a09b0df3f8a8e0d1900ec8fa359` |
| N036 | [prueba/09_intercambio.md](../prueba/09_intercambio.md) | 2026-12-14T19:04:10-03:00 | `e22f03afb8a2c04720e9b05b14263d66b934dfde61a589748eb083ff403178eb` |
| N053 | [prueba/14_testigos.md](../prueba/14_testigos.md) | 2026-12-14T19:27:32-03:00 | `32ed25d81821bcc72b45c3ccd773eb447c710c3ac0fad82fdf50969d22c76d31` |
| N058 | [prueba/15_aristas.md](../prueba/15_aristas.md) | 2026-12-14T19:32:24-03:00 | `83f93389ec01586be202be1e94de3cba6dbed970474711f2c130f1582b714676` |
| N055 | [prueba/16_difusivo.md](../prueba/16_difusivo.md) | 2026-12-14T19:30:53-03:00 | `035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149` |
| N059 | [prueba/17_contactos.md](../prueba/17_contactos.md) | 2026-12-14T20:30:07-03:00 | `054ba929901b8b99ba560fffbe71605fc5541855076bca62d39083f1ab1e61c6` |
| N068 | [prueba/22_escalas.md](../prueba/22_escalas.md) | 2026-12-14T20:46:50-03:00 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| N076 | [prueba/23_puentes.md](../prueba/23_puentes.md) | 2026-12-14T20:56:07-03:00 | `adf0a143f3460292679926aa96087ac66b82ee9a2b2c373d09bd5c74d8373099` |
| N071 | [prueba/24_tramos.md](../prueba/24_tramos.md) | 2026-12-14T20:50:43-03:00 | `8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a` |
| N079 | [prueba/27_bernstein.md](../prueba/27_bernstein.md) | 2026-12-14T20:57:47-03:00 | `07c7c1335c95de365106d8ba51db3cef6a6fa14880ee295b2138dd02aa5ea60b` |
| N082 | [prueba/28_mezcla.md](../prueba/28_mezcla.md) | 2026-12-14T21:00:53-03:00 | `820a8767ba9f34c10ce692dc72b817eb2f07a5e945c97fd4a0cb5d28859f52e7` |
| N111 | [prueba/34_palabra.md](../prueba/34_palabra.md) | 2026-12-14T21:41:55-03:00 | `ae3358b0a97c75edf0c7a815fdba0e7e4ac4c8f4e7148f9770f6d8bb6cf92db6` |
| N119 | [prueba/38_relleno.md](../prueba/38_relleno.md) | 2026-12-14T21:52:10-03:00 | `6e75dfbf408a2af266dc81706338544a992492363928588d3bb0f439a7f325dc` |
| N125 | [prueba/39_premios.md](../prueba/39_premios.md) | 2026-12-14T21:58:39-03:00 | `9fd6dc7502382f2aef056436c35d594eb9e71b94fb06e3d3294b36aac0695862` |
| N121 | [prueba/40_pasado.md](../prueba/40_pasado.md) | 2026-12-14T21:56:09-03:00 | `c514ad9164977e020ecea2a1f685bc4d6a2e3ae7edbc3d6922003e5e20583c19` |
| N122 | [prueba/41_coronas.md](../prueba/41_coronas.md) | 2026-12-14T21:57:42-03:00 | `37a6de390ae7ee37c49e9c7d2c7df5a1673fec30e78b76f1d8339e291fa72d2f` |
| N129 | [prueba/44_datos.md](../prueba/44_datos.md) | 2026-12-14T22:08:29-03:00 | `c91e178c0ed9616e529f684cc056022407d3905c5e1a9c9f12fa89366daa4607` |
| N199 | [prueba/49_masas.md](../prueba/49_masas.md) | 2026-12-15T00:08:28-03:00 | `cdde76311dd53ed211c062c50a3ca3278118e1f70a868d8f5d4877a747e8aa16` |
| N194 | [lecturas/tres_filas.md](../lecturas/tres_filas.md) | 2026-12-15T00:00:06-03:00 | `abd340e86da94255563d0f8720a77a4722c2c41cf98240a87c0523cb262d4292` |
| N214 | [lecturas/antiguedad.md](../lecturas/antiguedad.md) | 2026-12-15T00:45:54-03:00 | `e6afd5bf47eb67f423d124600e766a284fd5ef93af34cab919edee36f3f7b257` |
