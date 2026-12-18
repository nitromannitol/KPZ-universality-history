# Revisión de la fijación y propuesta de ganancia uniforme

**Dictamen favorable** para los resultados (A)–(J) y para (K)–(M) con la hipótesis de ganancia indicada en la adenda. Santiago de Chile, 15 de diciembre de 2026. Revisé fijacion_fpp.md v1 de las 01:21:33, SHA-256 47e88585c965fb10eff09959020f6476d15f92b470c09c65963b7843135490bf. No encontré una objeción sustantiva a esas afirmaciones. El dictamen se refiere a la reducción y al uso de los insumos citados en el informe. A partir de la segunda parte de este archivo propongo un argumento nuevo sujeto a revisión independiente.

## Primera parte. Control del informe

### 1. Dos núcleos en un mismo campo

En (C), para el exceso del núcleo de pares respecto de la semilla clásica, (275) permite pagar una diferencia positiva vecina del perfil clásico con piso. Para el otro signo hay que usar la primera marca $s$ en $i$ y la lectura posterior sin el piso durante la composición. Aun si hubo actividad por la izquierda, la marca deja al menos $1,0$ en los dos sitios y en particular domina a la imagen por $L$ de la semilla. La ruta que espera en $i$ da la comparación de la semilla clásica completa y la iniciada después de $s$. Al acotar el exceso resultante, el primer sumando es la media incondicional a tiempo $T$. El segundo se obtiene promediando la media de duración $T-s$ para $s\le T$. No se emplea independencia entre $s$ y la primera lectura. El margen interior común permite (73) y el coste $Cs$ del dato en cuña se justifica por el orden de gradientes frente a las dos rectas. Para el resto de la mezcla se usa la cola exponencial y la media cruda. Esto prueba (C) con constante uniforme.

En la regla $V$, una permuta instantánea de vecinos no obliga a un encuentro de sitios. Las dos permanencias desalojan la permuta conservando las continuaciones tras el intercambio, con premio total mayor en uno. Esto justifica Monge con signo tal que $P_T(i,y)-P_T(0,y)$ no crece para $i<0$. Cada alcance exterior usa esperas sucesivas exponenciales unitarias, por lo que la unión sobre las cajas deterministas de tamaño $O(T^2)$ es legítima. Todas las desigualdades de Monge se usan con $-\infty$ hasta asegurar el acceso. La reflexión se toma antes de pasar del modelo clásico al de pares.

### 2. Localización y coincidencia exacta

El signo en (D) es el correcto. En la comparación hacia la derecha el origen de la recta $q_-=p-\lambda/2$ debe estar estrictamente a la derecha de las dos semillas. Una restricción a orígenes $\le0$ da a lo sumo $Z_p(a)-\lambda a/2$. Hacia la izquierda se excluyen los orígenes $\ge-w/2$ con el precio $q_+$. La resta de los centros deja la ganancia de tangencia menos $O(\lambda(w+1))$. En el primer rango $T\lambda^3\ell(1/\lambda)^{-6}$ domina tanto a $\sqrt T$ como a $\lambda T^{3/4}$. En el segundo, el ensayo en $k=\pm w$ convierte una probabilidad $0.99$ en control determinista del centro de forma en cada par al intersectar con el control de primera norma de 072 §1. Luego $\sqrt T+D=o(\lambda w)$ da el fallo $o(1)$, sin tener que exigir concentración simultánea.

Por (273)–(274) la corrección de $Z_q$ respecto de $W_T$ tiene máximo en radio $N$ de segunda norma $O(\sqrt N)$ por suma de cuadrados. La suma sobre coronas de (D) es convergente y acotada por $C\ell(M)^3/(\lambda^2M)$. El salto de una diferencia entera consume una unidad de variación incluso en presencia de empates. Fijada una fila $i$, sólo se intersectan los cuatro ensayos de las columnas extremas para contar los saltos. La pérdida posterior a la media en $a$ es $O(M(D+L^2)/w)=o(1)$. A cada $a$ se añaden dos ensayos puntuales y las localizaciones. Así $0.9$ en (E) deja margen uniforme. El conjunto entero de destinos óptimos coincide en el buen suceso. Para la continuación basta el menor destino común, definido aunque sólo parte de esos conjuntos coincida.

### 3. Cobro en la marca, recorte y suma telescópica

El desplazamiento inicial cambia el precio en $p$ y la corrección terminal de la primera ruta gana $-p$. El pin de esa ruta también se desplaza una unidad. La ruta mejorada que empieza en la segunda semilla mantiene su pin y al terminar en $y-1$ gana al menos $1-g_0-p-\lambda$. La clase de empate excluida, $-pi+\mathbb Z$, tiene medida nula incluso al integrar en un intervalo recortado. La selección del destino común fija $\Delta$ antes de escoger $z$. La longitud por ambiente es $1/8$, también para recortar los sucesos excepcionales de tiempo, sitio y número de antecesoras. La adaptación de 082 §§3–5 sólo requiere que el precio terminal sea común en el campo antiguo y que las dos lecturas se preserven bajo la compresión. Ambas condiciones se cumplen. Al deshacer Mecke se conserva la unicidad de la marca para cada ambiente y precio. No se necesita una transformación simultánea de todas las leyes acopladas en $z$.

En el término de la fijación, el recorte es monótono y de Lipschitz uno. El cambio de opción sólo importa sobre un intervalo de longitud $\le\lambda$, incluso en los umbrales $\pm A$. La linealización propuesta cuesta a lo sumo $2\lambda^2$. En la prueba de orden de los maximizadores, si $y\le z$ se reasignan pines mediante la desigualdad de los valores absolutos. Si $y>z$ se intercambian continuaciones mediante Monge dejando fijos los pines asociados a cada destino. El signo de la diferencia y el de las diferencias de $\Lambda_a$ son correctos. Sumando los términos de borde y la variación de $\Lambda_a$ se obtiene a lo sumo $2A\Lambda_{a_1}\le4A^2$. Después de promediar en $a$ aún se puede telescopar en $i$ por igualdad de las marginales. La contradicción utiliza únicamente $A^2/w=o(L^{-2})$ y $\lambda^2=o(L^{-2})$. No hay una pérdida adicional de $A$ en la linealización.

### 4. De la caja a un solo extremo

La aproximación cóncava de (G) cuesta $O(1)$ antes de tomar secantes. El error en la pendiente resultante es $O((1+B)/Q)$, absorbido en $O(\delta)$, y el de retorno a $f_T$ se paga una sola vez. En el rombo de (I) el déficit de Monge tiene parte negativa de media exponencialmente pequeña porque el piso sólo se activa fuera del evento de acceso y los precios lineales se cancelan. Al centrar el déficit se paga como máximo dos veces su primera norma. El paso de la primera norma de una suma a cada sumando usa el signo creciente de uno de ellos frente al otro. Es válido incluso con átomo en el centro. La prueba por particiones de Poisson alcanza las funciones de toda la recta por martingalas en segunda norma. El traslado final sólo usa la ley de un par, lo que encaja con (A).

Con $B=\sqrt{T/L}$ se tiene $\delta\le C T^{-1/6}L^{11/6}$ y $B\delta L^2\ge L/2$. La cota de $\delta$ se invierte usando su piso $B/(2T)$ para acotar el logaritmo por $CL$. El costo afín en (G) para $|n-cT|\le Q/64$ es $\le B/64$ por la barrera de las raíces, también si el apoyo $c$ no es único. La elección del entero $w$ cabe con margen y el piso de varianza es $d/(\delta^2 L^4)\ge d' T^{1/3}L^{-23/3}$. Bajo las hipótesis precisas de (188)–(190) y (337)–(339) las dos sustituciones dan exactamente los exponentes indicados. La primera admite cero vía (506), la segunda requiere por ahora separación de cero. Los controles cuadráticos garantizan la cota de masa centrada por segunda diferencia con paso doble, y la recíproca para la cota inferior requiere masa lateral suficiente. La maximal finita de (179) sólo asegura el lado superior de la tangencia.

### 5. Recta y tránsito

Verifiqué la adenda con la hipótesis de (F) mejorada, para $p\ne0$ con ambos controles cuadráticos. Al ampliar la constante $C_0$ en (282), la comparación de las raíces usa los coeficientes cuadráticos originales fijos. Primero se escoge $C_0$ y después el umbral de $T$. Así $Q\asymp C_0^{1/6}R_0$ cubre todos los desplazamientos requeridos con margen. Los precios $p'$ de (L) sólo necesitan satisfacer $|p'-p|=O_{A_1}(1/B_0)$, que se sigue de la desigualdad indicada y de la continuidad uniforme de $R$. Se reutilizan (339) y (340) **en el precio base**. No se pide tangencia uniforme en los precios vecinos. En (M) la potencia $2^{-j/4}$ se obtiene tomando cuarta norma de los máximos por nivel y admite un extremo fijado tras observar exclusivamente la entrada.

La referencia de (030) coincide con $x_0=y_0-\lfloor cT\rfloor$ y da exactamente el precio de entrada $S_x$. La exterioridad de un origen en $D^c$ está incluida en el desvío de (335) al inicio, y se compara con el mismo umbral de la lectura total. Se usa el ambiente condicional sólo tras exigir una probabilidad condicional $\ge1/2$ de ese control. En la parte interior el máximo con piso domina al verdadero y el exceso positivo respecto de $Y$ se paga únicamente en un fallo exponencial independiente del perfil. La cota $L^2$ para el defecto de $V_I$ respecto del centro usa un solo candidato, que fue elegido sin ver los relojes. La separación por bloques exige $O(\Lambda^4)$ bloques y da probabilidad inferior $d\Lambda^{-4}$ por bloque. Los sucesos son todos decrecientes incluso con un perfil arbitrario fijado. La multiplicación por asociación da (K) tras absorber los factores polinómicos y promediar sobre los perfiles buenos. No se deduce un piso condicional para cada perfil individual.

**Optimización de constantes.** En la formulación que sustituye $L$ por $\Lambda$ la condición $B\delta\Lambda^2\to\infty$ puede debilitarse a $\liminf B\delta\Lambda^2>0$, con constante inferior fijada. Basta escoger $\epsilon$ pequeño respecto de ese piso y del margen de (H) para que $w=\lfloor\epsilon/(\delta\Lambda)^2\rfloor$ quepa en la ventana. También alcanza que $w$ domine la potencia requerida, que se conserve el margen interior y que $w\le\kappa T$. En especial el caso $B\delta\asymp1$ admite $\Lambda=1$ con un $w$ de orden $Q$ si se prueba la ganancia uniforme.

## Segunda parte. Candidata para retirar el coste de la ganancia

### 6. Afirmación y dependencias

Fijemos $p_*$ en un compacto interior y supongamos
$$
  0\le v(p_*+h)-v(p_*)-c_*' h\le M_* |h|^{1+\alpha},
       \qquad |h|\le d_*,\quad 0<\alpha\le1.                         \tag{N}
$$
La dirección aquí es $c_*'=v'(p_*)$. Esta notación local no designa el ancho de una faceta. Para $\beta\in(0,1)$ y $\gamma>0$ fijos propongo la siguiente mejora de (A). Si $|p-p_*|\le T^{-\gamma}$, $c\in\partial v(p)$ y $T^\beta\le w\le\kappa T$, con $\kappa$ como en el informe, la hipótesis de concentración puntual de (A) da
$$
                           D^2\ge d\,w .                             \tag{O}
$$
Las constantes son uniformes con el compacto, los parámetros de (N), $\beta$ y $\gamma$ fijados. El modelo, las lecturas, la corrección afín y el muestreo son los del informe. Por reflexión del modelo clásico podemos tomar $p\le0$ y reflejar $p_*$ si hace falta. En particular se admite $p_*=0$ bajo (N).

Usaré 001 v2 §§1–4, 002 v2 §1, 004 v1 §§3–4, 010 v2 §2, 031 v1 §§1–2, 032 v1 §3, 035 v1 §1, 046 v1 §1, 053 v1 §§1–5, 054 v1 §§1–6, 081 v1 §1 y 082 v1 §§3–5 además del informe. Las modificaciones para el borde temporal con entrada determinista, el traslado de la marca central y la reducción por el adjunto $R$ se desarrollaron en diálogo con la revisión paralela de borrado_piso.md del 15 de diciembre, apartados «Basta el lado menos cargado de la marca» y «Lectura inversa de la arista de cambio». Doy las comprobaciones aquí para el dato penalizado.

Si (O) falla, tomamos una sucesión con $D=o(\sqrt w)$ y la concentración de (A). Reemplazamos en (D)
$$
   \epsilon=\beta/40,\quad \lambda=T^{-\epsilon},\quad
   M=\lceil T^{3\epsilon}\rceil,\quad
   L^{12}\ \text{por}\ T^{2\epsilon},\quad A=8(D+2T^{2\epsilon}).
$$
Para $w\le T^{3/4}$ la separación $T^{1-3\epsilon}\ell(T)^{-6}$ domina a $\sqrt T$ y a $\lambda w$. Para $w>T^{3/4}$ se tiene $\sqrt T+D=o(\lambda w)$. El error de las coronas es $O(T^{-\epsilon}\ell(T)^3)$ y la segunda norma en el radio $M$ es $o(T^{2\epsilon})$. Además $M(D+L^2)=o(w)$, $L^2=o(T^{2\epsilon})$ y $A=o(\sqrt w)$. Todo (D)–(E) sigue válido con esos cambios. Falta obtener (F) con un lado derecho positivo uniforme. Para ello estudiaré, en tiempo inverso, los relojes posteriores a la marca de cambio elegida en el campo antiguo.

### 7. Déficit para la entrada penalizada de edad finita

Fijamos $T$ como parámetro exterior. Para cada duración real $0<N\le T$ consideramos el BD clásico $U$ sobre $[-N,0]$ con entrada entera
$$
       f^0_j=\lfloor f_j\rfloor,\qquad f_j=pj-\lambda|j-a|,
$$
donde $a$ es determinista. Escribimos $h$ para la evolución. Usamos dos destinos arbitrarios a tiempo cero. Las listas hacia ellos a partir de un corte $u\in[-N,0)$ se denotan aquí $P_i,Q_i$, y $F,G$ son los dos valores finales. Sean $e=N+u$ la edad, $j=i+1$ y
$$
 J_i=\{P_i,Q_j>-\infty,\ P_i+Q_j>P_j+Q_i\},\quad
 D_i=\max(F-P_i,G-Q_j)-h_i(u),\quad
 \Lambda_N(B)=\int_{-N}^0\mathbb E\sum_i\mathbf1_{J_i}\mathbf1_B\,du .
$$
Se usará también $\Lambda_N$ para integrar funciones positivas. El precio $p$ y la penalización se fijan con $T$, aun al variar $N$. La afirmación necesaria es que para algún $b$ fijo
$$
 \begin{aligned}
     \Lambda_N(D_i\le z)&\le C(1+z)^b,\\
     \Lambda_N(D_i\le z,E)&\le C(1+z)^b(1+l)^{b+1}\sqrt\delta,\\
     \Lambda_N(D_i\le z,|\eta_k(u-t)|>x,\ e\ge t)
          &\le C(1+z)^b(1+t)^{b+1}e^{-d x}.                      \tag{P}
 \end{aligned}
$$
En la segunda fila $l\ge1$, $E$ tiene probabilidad condicional $\le\delta$ dados el futuro posterior a $u$ y toda la información hasta $\max(-N,u-l)$. Se admiten auxiliares independientes y dependencia del ensayo respecto de $u,i,N$. En la tercera $t\ge0$ y $k$ puede fijarse por el futuro. Las tres estimaciones son uniformes en los destinos y en $a,N,T$. En la primera, restringiendo a $0\le e\le\rho\le1$, se gana además un factor $\rho$. Veremos esto último también para la tercera fila a $t=0$.

El cambio frente a 053 §1 es la falta de estacionariedad. Tomamos
$$
 w_b(z)=(1+z)^b,\quad
 A_0=1+\sup\Lambda_N(D_i\le z)/w_b(z),\qquad
 A_*=1+\sup\Lambda_N(\mathbf1_{\{D_i\le z\}}\Phi(|\eta_k(u)|))/w_b(z),
 \qquad \Phi(x)=(1+x)^{b+3}.
$$
Los supremos incluyen $z\ge0$, $N\le T$, el par de destinos, el pin y, en el último, las elecciones de $k$ permitidas. Son finitos a $T$ fijo por el cono, la independencia entre perfil y futuro y los momentos uniformes de gradientes. Para estos últimos basta que la evolución desde $f$ tenga gradientes entre los de las rectas de pendientes $q-\lambda,q+\lambda$, $q=-p$, por el orden de 001 §4. Redondear $f$ cambia todas las alturas en un valor de módulo $\le1$ y del mismo signo, así que cambia los gradientes en módulo a lo sumo uno.

**Edades menores que el retroceso.** Condicionando sólo en el futuro al corte, calculemos $D_i^0$ con la misma lista y con la entrada inicial $f^0$ en vez de $h(u)$. Para $x\ge0$ hay a lo sumo $C(1+x)$ índices $i$ con $J_i$ y $D_i^0\le x$. En efecto denote $F^0,G^0$ a las dos lecturas con esa entrada. Para $j=i+1$ se tiene
$$
 F^0-P_i-f_i^0\in[0,x],\qquad G^0-Q_j-f_i^0\in[-C,x]
$$
por la cota determinista de los gradientes iniciales. El nivel entero $Q_j-P_i$ dista a lo sumo $C+2x$ de $G^0-F^0$. En el intervalo de niveles $[Q_i-P_i,Q_j-P_j)$ hay un entero a distancia $\le C+x+1$ de $Q_j-P_i$, pues $Q_i-Q_j\le x$ y $P_j-P_i\le C+x$, admitiendo $-\infty$ en ambos lados. Por (324) cada nivel paga a lo sumo una arista. Esto prueba el recuento.

En edad $e<l$ se cumple
$$
       D_i^0\le D_i+h_i(u)-f_i^0
$$
por monotonía. Para cada índice determinista, el último aumento tiene, condicionalmente en el futuro, cola $\le Ce^{-d m}$ por encima de $m\ge C_1 l$ por el cono y la constante de Lipschitz del dato. En la clase de aumento $\le C_1l$ usamos el recuento a $z+C_1l$ y la cota $\delta$. En las clases siguientes $m< h_i(u)-f_i^0\le2m$, $m=2^j C_1l$, usamos el recuento a $z+2m$ y el mínimo de $\delta$ con $Ce^{-d m}$, acotado por $C\sqrt\delta e^{-dm/2}$. La longitud de integración es $\le l$. Se obtiene $C l(1+z+l)\sqrt\delta$ y, si se restringe a edad $\le\rho\le1$ con $l=1$, se obtiene $C\rho(1+z)\sqrt\delta$. En particular, en esta restricción poner como $E$ un exceso de gradiente a tiempo $u$ da $C\rho(1+z)e^{-d x}$, por la independencia con el futuro y (24). Así se cubren los dos refinamientos de borde de (P).

**Edades que admiten el retroceso.** En $e\ge l$ se aplica 053 §2 hasta la condición sobre el perfil al corte $u-l$. Para integrarla, el perfil a $u-l$ tiene exactamente la ley del perfil de duración total $N-l$ al corte $u$, con el mismo dato $f^0$ iniciado en $-N+l$. El futuro posterior a $u$ es independiente en ambos casos y no cambia su ley. El intervalo de integración pertinente es $[-N+l,0]$. Así se reemplaza el uso de estacionariedad en 053 por el supremo sobre las edades, sin ampliar las listas ni cambiar las pendientes. La separación por la longitud de las listas y por los tamaños de los gradientes iniciales de la losa, con el cociente $w_b(z+a'(1+2^m))/\Phi(2^{m-1})$ de 053 §2 para longitud $a'$, da la segunda fila de (P) multiplicada por $A_*$.

La tercera fila con $A_*$ se sigue de las pruebas de relojes de 004 v1 §§3–4 y 010 v2 §2 para las dos rectas $q\pm\lambda$. Se detiene el encadenamiento en la edad real $e-t$, tal como en 004 §4, usando esa edad si es menor que el primer horizonte. El orden de gradientes y el error de redondeo ya indicados cubren el dato $f^0$. La suma de los costes de duración con exponente fijo $b+1$ conserva la cola exponencial en $x$. Tomando $t=0$ e integrando contra $\Phi'$ desde $x_0$ suficientemente grande se obtiene $A_*\le C A_0+A_*/2$. Esto cierra las dos últimas filas de (P) con un factor $A_0$.

### 8. Oscilación y cierre del recuento

Sea $\sigma=\min(\gamma,\epsilon)>0$, $r=-p_*$. Para las duraciones $s$ de 053 §§3–5 que utilizaremos se cumple
$$
                    s\le T^{\sigma/2}.
$$
En particular $s|q-r|\le1$ y $s\lambda\le1$. El contacto (N) reflejado habilita (176) en $r$, y (506) habilita (168) en los compactos ampliados. Afirmo que (318) vale con $q=-p$ y el factor $A_0$, en $e\ge t$ y antigüedad $t$. Para $1\le n\le C s$ basta controlar las dos rectas $q'=q\pm\lambda$ en su propio centro y a edad $e-t$, pues el cambio de precio cuesta $\lambda n\le C$ y el redondeo cuesta uno. Trabajamos con un umbral reducido por una constante fija en las pruebas.

Para $e-t\le s^{100}$, la prueba de exceso en la propia recta tiene probabilidad ordinaria menor que cualquier potencia inversa de $s$ por (506) a orden alto, usando $\ell(n)^{3/2}=o(s^{\epsilon_1})$ para cada $\epsilon_1>0$. Se aplica la segunda fila de (P) con el factor $A_0$ y $l=t+s^{100}$. Si $e-t>s^{100}$, tomamos $t_j=(s^{100})^{(3/2)^j}$ y elegimos $j_*$ con $t_{j_*}\le e-t<t_{j_*+1}$. Para el signo superior encadenamos las pendientes $q'+s^{-2}/(j+1)$ en $t_j$ hasta $j_*$ y al final comparamos con $q'$ a edad $e-t$. Para el inferior usamos los signos opuestos y el intercambio de horizontes de 053 §3. La última comparación obedece a la misma cota que las anteriores porque su duración larga está en $[t_{j_*},t_{j_*+1}]$ y la separación de pendientes es al menos $s^{-2}/((j_*+1)(j_*+2))$. Por (23) y el cálculo de 053 §3, con destinos separados por $n$, los fallos son pruebas de duración $\le t_{j+1}$ y probabilidad $\le C\exp(-d t_j^{1/4})$. Las sumamos con $l=t+t_{j+1}$ y tratamos la recta de duración $t_0$ por (506) como antes. Para $s$ acotado basta la definición de $A_0$. Esto da (318) con el centro requerido y factor $C_m A_0 w_b(z)(1+t)^{b+1}s^{-m}$, para cada $m$ fijo.

Por consiguiente 053 §§4–5 da (319)–(320) para el perfil actual en $e\ge t+s$, con $A_0$, y también la prueba ordinaria (322). En efecto (321) es de relojes y se obtiene en $r$ por (175)–(177) y (203), con coste acotado al pasar a $q$. Para aplicar (318) se requiere la entrada en edad $e-t-s\ge0$. Eso basta para descartar los desvíos fuera del tubo y controlar el premio de los óptimos dentro de él. Los relojes añadidos en (322) sólo conciernen al núcleo clásico de esa losa.

Para cerrar $A_0$ tomemos las duraciones de 054 §2, con $h=h_0(1+z)$, $S=2a'$ allí, y $d$ fijo suficientemente grande para que
$$
               S Z^2+S(1+z+S)\le C h^d.
$$
Elegimos $b>\max(d,12d/\sigma)$ antes de $h_0$. Para $z>T^{\sigma/(4d)}$ la cota de cono $\Lambda_N(1)\le C(1+T)^2$ basta. Para $z\le T^{\sigma/(4d)}$, a $T$ grande según $h_0$, todas las duraciones de las losas de 054 son $\le T^{\sigma/2}$. Las edades $e<S$ se pagan por el recuento de §7 con $l=S$ y $\delta=1$, a coste $C S(1+z+S)$. Restringimos lo restante a $e\ge S$. Esto incluye todos los cortes necesarios para los máximos de clase.

En esa restricción se reproduce 054 §§2–6. Detallo qué requiere de la entrada cada paso.

* En (326) se aumenta la tasa hacia $i$. El control del óptimo previo es (320) con $s=P$ en la notación de 054, y los errores de densidad, alcance y gradientes son pruebas de (P) con $A_0$. Los datos anteriores al aumento y las listas futuras quedan sin modificar.
* En (327) se fija la entrada a tiempo $u-S$ y el futuro posterior a $u$. Los relojes intermedios son ordinarios. El orden fijo de los certificados con permanencias omitibles hace decreciente en el fondo el suceso de selección de una lista fija y de las cotas (325). Tras reintegrar con Mecke, fuera de las cajas de esa lista el conteo es exactamente el del fondo. Los errores de conteo en cajas y en su unión se pagan con (P). La regularidad del certificado resulta de (319)–(320) a duración $S$ y en las piezas de duración $L$ con las entradas verdaderas de cada una.
* Para (328) la asociación se aplica en los relojes del fondo con lista, entrada y futuro fijos. La ruta interna se prueba por (322) en una mitad. Las condiciones de duración y anchura se conservan al cortar por $e\ge S$.
* En (329) y el cobro final, los máximos de clase crecen desde el tiempo $-N$, admitiendo comienzo en $-\infty$. Las alturas son enteras por la elección de $f^0$. Por lo tanto siguen siendo válidos el recuento de $O(Z)$ niveles alrededor de la diferencia **final**, el de $O(Z)$ aumentos por máximo y la duración cobrada $\le S$ por aumento. Sólo aquí se requiere la cuantización. Todos los perfiles de cortes distintos que se cobran juntos provienen de una misma evolución desde $-N$.

Se obtiene $\Lambda_N(D_i\le z)\le C h^d+C' A_0 h^{-1}$ en este rango. El coeficiente $C'$ no depende de $h_0$ una vez fijados los exponentes. Tomando $h_0$ grande, dividiendo por $w_b(z)$ y aplicando los supremos se tiene $A_0\le C''+A_0/2$. Los $T$ restantes acotados según $h_0$ se cubren por el cono. Así se prueba (P).

### 9. De la marca de pares a cuatro pares de destinos clásicos

Volvemos al tiempo directo de $V$. Para el pin $a$ y las semillas $i<0,0$, sea $\mathcal S_z(k,s)$ el evento de (E), $1/8<\Delta-z<1/4$ y marca distinguida de cambio de 082 §4 en $(k,s)$, con el desempate del informe. Medimos las marcas mediante
$$
 \mathcal M(B)=\int_{-A}^A \mathbb E\sum_{(k,s)\ \mathrm{marca}}
                   \mathbf1_{\mathcal S_z(k,s)}\mathbf1_B\,dz.
$$
En particular $\mathcal M(1)=\mathbb P(\mathcal A_{i,a})/8$. Aplicamos Mecke para fijar la marca. Al leer los demás relojes, ponemos
$$
   P_j=P^V_{0,s}(i,j),\qquad Q_j=P^V_{0,s}(0,j),\qquad
   g_j=\max_y\{P^V_{s,T}(j,y)+f_y\}.
$$
Se omite el centro aditivo común $-b$. En estas tres listas la marca impuesta está ausente. Por (273) el perfil $g$ es el de $V$ con entrada $f$ en lectura inversa, al corte $u=-s$ de la losa $[-T,0]$. Las listas $P,Q$ se obtienen del futuro de esa lectura. En el evento impuesto, el sitio $k$ es estrictamente de la primera clase y $k+1$ de la segunda para los prefijos, incluidos los precios iniciales $-pi,z$. La salida de la ruta común es algún $d\in\{k,k+1\}$. Como las dos rutas son óptimas hacia el mismo destino global y se puede omitir una marca, se cumple
$$
      \max_j(g_j+P_j)\le g_d+P_k+1,\qquad
      \max_j(g_j+Q_j)\le g_d+Q_{k+1}.                               \tag{Q}
$$

Sea $h$ el perfil clásico inverso de §7 con $N=T$, a partir de $f^0$. Por (273) y la cota de Lipschitz de $f$, $\|L f^0-f\|_\infty\le C$ implica $\|L h(u)-g\|_\infty\le C$. Las listas $R P,R Q$ son las listas clásicas inversas hacia los destinos $i,i-1$ y $0,-1$ con precios terminales respectivos $0,-1$. Si $P^x$ denota la lista clásica sin precio hacia $x\in\{i,i-1\}$, se tiene $(RP)_j=\max(P^i_j,P^{i-1}_j-1)$, e igual para $Q^y$. Por adjunción
$$
  \max_j(h_j+(R P)_j)=\max_j((Lh)_j+P_j),
$$
y análogamente para $Q$. Cada máximo clásico individual $F^x$ hacia $x$ queda así acotado por $\max_j(g_j+P_j)+C+1$ y cada $G^y$ por $\max_j(g_j+Q_j)+C+1$.

En $k-1$ la clase de $RP$ es estricta frente a $RQ$, incluyendo $-pi,z$ en ambas comparaciones, porque sus opciones originales en $k-1,k$ eran de esa clase siempre que viables, y $P_k$ es finito. En $k+1$ la clase de $RQ$ es estricta por $k+1,k+2$. En $k$ hay una clase definida fuera de los precios excluidos $-pi+\mathbb Z$. Así en una arista $\ell,\ell+1$ con $\ell\in\{k-1,k\}$ se da el cambio estricto. Tomemos los destinos $x,y$ que realizan $(RP)_\ell,(RQ)_{\ell+1}$. Las dos desigualdades de clase implican al sumarlas $J_\ell$ para las listas $P^x,Q^y$ sin precios, pues los precios de los destinos elegidos se compensan. También
$$
          P_\ell^x\ge P_k-1,\qquad Q_{\ell+1}^y\ge Q_{k+1}-1 .
$$
Con (Q) esto da
$$
  D_\ell=\max(F^x-P_\ell^x,G^y-Q_{\ell+1}^y)-h_\ell
        \le C+(Lh)_d-h_\ell
        \le C+2\max_{j=k,k+1}|\eta_j(u)| .                        \tag{R}
$$
La última cota usa $d,d-1,\ell\in[k-1,k+1]$. Los cuatro pares y las dos aristas se tratan por unión determinista. Nunca se aplican las cotas de (P) en una ley condicionada a que hayan sido elegidos.

### 10. Silencio previo a coste constante

Sea $0<\rho\le1$ fijo. En $s\le T-\rho$ denotemos por $N^+_\rho$ el número de descendientes de la terna de índices $k-1,k,k+1$ en $(s,s+\rho)$, según las listas con pasos de módulo $\le1$. Es un número de antecesoras en la lectura inversa. En la ley ordinaria su cola es $\le C e^{-d m}$ al nivel $m$, uniformemente en $\rho$, por 082 §5 a duración uno. Afirmo
$$
 \mathcal M(T-s<\rho)\le C\rho,\qquad
 \mathcal M(s\le T-\rho,\ N^+_\rho>m)\le C e^{-d' m}.                \tag{S}
$$
A marca impuesta la longitud en $z$ es a lo sumo $1/8$. Aplicamos (R) y dividimos el máximo de gradientes en $[n,n+1)$, $n\ge0$ entero. Para la primera cota usamos la versión de borde de (P) a $t=0$, con $z$ de déficit igual a $C+2(n+1)$ y con el requisito de que algún gradiente supere $n-1$ si $n\ge1$. El coste por intervalo es $\le C\rho(2+n)^b e^{-d n}$. En la segunda cota se toma el mínimo entre la segunda fila de (P) con $l=1$, $\delta=C e^{-d m}$, y la tercera a $t=0$ para los gradientes. Por la media geométrica, el coste es $\le C(2+n)^b e^{-d'(n+m)}$ reduciendo $d'$. Se suma en $n$. La medida de integración de Mecke es la misma que la de (P) al cambiar $u=-s$ y reemplazar $k$ por $\ell$ en las dos posiciones posibles.

Elegimos $\rho$ pequeño y luego $m$ entero grande para que las dos pérdidas de (S) sumen a lo sumo $1/40$. Por (E), la masa media en $a$ que queda es al menos $0.9/8-1/40$. Aplicamos la idea de borrado_piso.md, (S) de ese archivo, en una ventana de duración $\rho$. Tras Mecke movemos la marca de $s$ a $s'=s+\tau$, $\tau=\rho/(m+1)$, y cada descendiente $v$ en la ventana a
$$
                v'=s'+(1-\tau/\rho)(v-s).
$$
No se mueve ninguna otra marca. El orden entre aristas iguales o vecinas queda intacto por cierre de la familia de descendientes hacia el futuro. La permutación de marcas de aristas disjuntas preserva los valores finales y el desempate local hacia atrás, ya que cada decisión en una arista sólo usa las coordenadas de esa arista. También preserva los prefijos de las dos clases en $k,k+1$ antes de la marca que se desplaza. Por tanto se conservan el pin, el recorte, el menor destino óptimo común y el cambio distinguido. Todas las marcas de la terna en $(s,s+\rho)$ se movieron y queda silencio en $(s'-\tau,s')$.

Fijado $s'$, se recuperan $s$ y la familia movida por la misma regla de descendientes en $(s',s+\rho)$. El coste de densidad de la aplicación inyectiva es $\le(1-\tau/\rho)^{-m}\le e$. Se comprueba con cuentas fijas en cajas y se pasa a la recta por estabilización de la familia finita de descendientes en una unidad, como en 082 §5. La integración en la marca central no añade coste porque $ds'=ds$. Al deshacer Mecke el recuento vuelve a ser de una sola marca por precio, con $s'\in[\tau,T]$. Así la masa media de marcas distinguidas con silencio previo es mayor que una constante positiva.

Condicionalmente en el ambiente antiguo, las dos marcas auxiliares durante el silencio tienen probabilidad al menos $e^{-1}\tau^2/2$, fija. Se aplica 082 §§3–4 y el cálculo de ganancia $1-g_0-p-\lambda\ge1/2$ del informe. Para esta aplicación basta $s'\ge\tau$. La restricción $s'\ge1$ de 082 se usaba para comprimir en una unidad anterior. Por tanto (F) tiene lado derecho $\ge d_3>0$. Finalmente la misma suma por partes da $d_3\le C A^2/w+2\lambda^2=o(1)$, contradicción. Esto termina la prueba propuesta de (O).

### 11. Vecindad de tamaño característico y no degeneración

Supongamos de momento $p_*\ne0$, $\alpha=1$ en (N), y además $v(p_*+h)-v(p_*)-c_*'h\ge d_1 h^2$ para $|h|\le d_*$, con $d_1>0$. Pongamos $B_0=T^{1/3}, R_0=T^{2/3}$ y fijemos $A_1<\infty$. Para todas las lecturas ordinarias siguientes propongo
$$
             d B_0\le\inf_b\mathbb E|Y-b|,
          \qquad \|Y-Tv(p)\|_m\le C_m B_0
                    \quad(1\le m<\infty),                           \tag{T}
$$
uniformemente para $|p-p_*|\le A_1/B_0$, $c\in\partial v(p)$ y las condiciones de la lista.

1. $Y=H_T^+(x,y)+p(y-x)$ con $|y-x-cT|\le A_1R_0$.
2. $Y=W_T(p;y)$ desde la recta $-pj$.
3. $Y=Tv(p)+X_p(T,y;c)$ con la referencia de 030 v1 §1, desde el equilibrio minimizante independiente de los relojes de la losa.

En los dos últimos casos se tiene también $\mathbb E\operatorname{Var}(Y\mid\mathcal G)\ge d B_0^2$ para la entrada $\mathcal G$. Los extremos y precios son deterministas en la afirmación uniforme. Los nuevos insumos, con las restricciones de §5, son 030 v1 §1, 037 v1 §3, 055 v1 §1 y 056 v1 §§1–4.

Por convexidad y la segunda diferencia a radio doble, $\mu([p_*-u,p_*+u])\le C u$ para todo $u>0$. Por lo tanto $|c-c_*'|\le C A_1/B_0$. En (335) usamos centro $z=p$, $d=1/B_0$ y, por ejemplo, exponente de proximidad $1/4$. Se tiene $B'\asymp B_0$ pues la masa de $[p-d,p+d]$ es $\le C(1+A_1)/B_0$. Quedan las cotas superiores de (T) en 2 y 3 y la exclusión del exterior para cualquier umbral fijo $Tv(p)-C_1 B_0$, con fallo tan pequeño como se desee eligiendo un radio $A_2 R_0$ suficientemente grande. Los incrementos de la entrada se controlan por (333) en ese radio, ampliando su horizonte a $T^6$ y reduciendo el exponente de proximidad, por ejemplo a $1/30$.

En 1, para todo radio fijo ampliado alrededor de $cT$ se usa (339) en $p_*$, ampliando el parámetro fijo $C_0$ de (282) como en (L) y §5. Si $n=y-x$ está en esa banda, el coste de cambiar el centro y precio es
$$
   |T(v(p)-v(p_*))-(p-p_*)n|
          \le T M_*|p-p_*|^2+|p-p_*|\,|n-c_*'T|=O(B_0).
$$
La cota (340) en $p_*$ y $|p-p_*|m'\le C\sqrt{m'}$ para $m'\le R_0$ dan (M) a precio $p$ en toda la banda. Se conserva así la cota superior de (T) en 1.

Para el piso de la semilla, a cada desplazamiento entero $n$ en esa banda le asignamos $p_n=R(n/T)$. La continuidad de $R$ y el piso cuadrático implican $|p_n-p_*|\le C/B_0$ igual que en (L), pues
$$
 d_1|p_n-p_*|^2\le (n/T-c_*')(p_n-p_*).
$$
Así (O) aplica con $\gamma=1/4$ y $\beta=1/2$ a $p_n$. La cota superior recién probada a precio $p_*$ en una banda un poco mayor garantiza (G) alrededor de $n$ para $p_n$, con centro $Tv(p_*)+(p_n-p_*)n$, $B=B_0$ y $Q=R_0$. Por (H)–(J) con (O) en lugar de (A),
$$
   d\sqrt w\le \mathbb E|H_T^+(0,n)-\mathbb E H_T^+(0,n)|
                            + C(1+w/B_0).
$$
Tomamos $w=\lfloor\epsilon_0 R_0\rfloor$ con $\epsilon_0>0$ fijo pequeño para absorber el término lineal y caber en la ventana. Resulta la primera desigualdad de (T) en 1, ya que cambiar el precio de una sola semilla sólo cambia el centro determinista.

Ahora se aplica la última sección del informe con $\Lambda=1$ a precio $p$. Se usan el control de las medias condicionales por (335), la exclusión exterior y la cota de las oscilaciones de entrada ya comprobadas. Después de fijar el radio exterior $A_2R_0$ se toman el piso de 1 y (M) en ese radio ampliado. En una familia de perfiles de probabilidad $\ge1/2$, la prueba por bloques y asociación da condicionalmente $\mathbb E(|Y-b|\mid\mathcal G)\ge d B_0$ para $b=\mathbb E(Y\mid\mathcal G)$. En efecto si falla la primera alternativa de la prueba se produce una desviación $\ge d'B_0$ con probabilidad $\ge d''$ en la segunda. La desigualdad triangular respecto de cualquier otro centro, Jensen y la integración dan tanto (T) como el piso de varianza condicional promedio.

En particular, las leyes de $(Y-Tv(p))/B_0$ son tensas y toda subsucesión débilmente convergente tiene límite no constante. La cuarta norma uniforme da convergencia de medias y varianzas sobre esa subsucesión y la varianza límite es positiva por (T). El argumento vale también si los parámetros y extremos varían con $T$ en los rangos indicados. No da unicidad del límite ni independencia entre dos lecturas simultáneas.

**Alcance en cero.** El argumento para (O) ya admite $p_*=0$ bajo (N). Para (T) en cero con las dos cotas cuadráticas basta extender (333) a su vecindad $|p|\le U^{-\epsilon}$, en todo orden y para cualquier $\epsilon>0$ fijo. El resto de 056 §§1–4 usa (333) allí y en los precios reflejados, sin dividir por la velocidad ni la pendiente. Esa extensión queda separada de este dictamen. Tampoco he eliminado la hipótesis cuadrática inferior en (T).
