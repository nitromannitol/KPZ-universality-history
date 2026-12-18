# Segunda lectura independiente de III.95–100 · Empalme y masa de contacto

14 de diciembre de 2026, Santiago. Se usaron los originales matemáticos en §8. La numeración de líneas se refiere a archivos individuales desde `avances/objetivo_2/`. III remite a `forma/` e I al directorio superior. En `manuscrito_forma.md` los intervalos son 4050–4150, 4151–4257, 4258–4345, 4346–4419, 4420–4504 y 4505–4586.

**Dictamen.** Verifiqué la implicación de los insumos de III.53–94 especificados abajo a (CompararLibre), incluida su extensión a listas de longitud variable requerida en III.101. No encontré una obstrucción que impida esa implicación. El veredicto sobre OSBD queda condicionado a la verificación de los insumos anteriores, concedidos en esta lectura. Ningún paso del tramo necesita (CU), (IB), la ley de un límite de paisaje o una expansión cúbica. La afirmación de factorizar es cuantitativa para tests con escala Lipschitz controlada. Una afirmación de distancia de variación total entre los perfiles marcados y ordinarios no queda justificada.

## 1. Alcance y reenvíos

En toda la prueba $r$ pertenece a un compacto interior ampliable de pendientes, $c=v'(r)$ y $j(r)=v(r)\ge1$. Las constantes son locales uniformes y los dos experimentos que se comparan tienen **la misma** pendiente. Las alturas y los premios de trayectorias se centran por $+ri-v(r)t$ y su diferencia entre extremos. El premio es $-\infty$ sin acceso. $H^+$ pone cero en el premio sin centrar para cotas de momentos, con el fallo de acceso siempre pagado aparte. Se escoge el camino inferior, también cuando se leen precios futuros hacia atrás. Una marca compartida fija el sitio de ambas trayectorias justo después de la actualización.

La ley ordinaria $\mathbb P$ es la de los relojes bilaterales de tasa uno y el equilibrio de gradientes $\eta_i=h_{i-1}-h_i$ construido desde el pasado. Escribo $d\lambda=d\mathbb P\,du\,\#(di)$ para $u<0$. Las pruebas se evalúan en el fondo sin las inserciones. Para dos destinos $a<b$, las letras $I,B_{ab},D,X,d$ son las de I.3, `contactos.md` 7–25, sin dividir por las unidades de escala. En particular
$$
 I=\int_0^{(d_b-d_a)^+}\min(X_a,X_b+s)\,ds
   =D_{ab}+B_{ab}/2,\qquad
 B_{ab}=\min((d_b-d_a)^+,(X_a-X_b)^+).
$$
Las definiciones con $n=b-a$ son $M_n=\int I\,d\lambda$, $\nu_n=I\,d\lambda/M_n$, $Z_*=B_{ab}/(2I)$ en $I>0$. III.90, `contactos.md` 31–54, da $v/2\le M_n\le C$, $\int B_{ab}\,d\lambda=v$ y (ExteriorDirecto). Luego $0\le Z_*\le1$ y $\mathbb E_{\nu_n}Z_*=v/(2M_n)$.

| Tramo | Parte del tomo I que se usa | Versión suficiente sin curvatura |
|---|---|---|
| III.95 | I.12 `relleno.md` 53–75, I.15 `premios_locales.md` 7–35, 50–108, I.8 `coalescencia.md` 145–147, I.6 `anticoncentracion.md` 37 | Geometría y aritmética. Las probabilidades de I.5, I.6, I.8, [F] y [G] se reemplazan por III.55, 85–87, 91 y la prueba de §2. |
| III.96 | I.11 `coronas.md` 100–117, 121–132 | Selección disjunta, propagación y torre. La oscilación certificada de I.7 se demuestra de nuevo con III.79, 83, 85–86. Los módulos y ensayos pasan a III.87, 93–94. |
| III.97 | I.13 `cambio_destino.md` 7–11, 31–57, 68–167, I.10 `estabilidad.md` 5–26, I.12 §2 | Geometría, recuperación y enumeración. III.92 reemplaza las cotas de origen y tubo, III.94 da las dos orientaciones y el costo local, III.95–96 dan relleno y frecuencias. |
| III.98 | I.16 `datos_exteriores.md` 21–45, 49–96, I.9 `palabra_marcada.md` 11–33 | Condición exterior, puertos y forma de transferir, con la nueva partición. Se usa III.92 para el costo de la palabra y III.93 para el módulo. |
| III.99 | I.17 `empalme.md` 7–18, 39–60, 64–165 | Segmentación, calendario, elección de la hilera e intercambio de segmentos. III.85–87, 93, 95–98 sustituyen las potencias exactas y todas las afirmaciones probabilísticas. |
| III.100 | I.14 `inversa.md` 5–33, I.18 `comparacion.md` 87–159, 163–190, I.3 `contactos.md` 63–146, I.20 `tasa.md` 13–31 | Borrado entero, desintegración y parada, áreas para listas. La prueba de masa de I.18, líneas 30–39, queda sustituida por III.90. El control de corriente citado allí de [F] queda sustituido por III.79. La existencia de $M_\infty$ se deduce al final. |

La cadena anterior tiene estos usos de fuentes más antiguas en el borde de esta revisión.

* [A] §3.2, líneas 224–225, sirve para la lectura desde el pasado. También basta la prueba de III.92, `ramas.md` 65, vía III.68, `acoplar.md` 9–12. La probabilidad de desacuerdo de dos entradas independientes dadas las últimas $T$ unidades tiende a cero y así se anula la varianza condicional de cada indicador de gradiente en el límite. Anclar en un corte determinista anterior a todas las modificaciones basta para alturas relativas. [A] 879 contiene la regla elemental para caminos.
* La palabra usa el cálculo **entero** de `../prediccion_bit.md` 654–670. El paso de una palabra artificial a una separación real se paga por III.92, `ramas.md` 56–74, usando III.77, `testigos.md` 19–22 y III.78, `aristas.md` 145–148. El retiro al pasado en la identidad de áreas usa III.90, `contactos.md` 5–29. No se importan las estimaciones a horizonte infinito del antiguo Objetivo 1.
* Para (ExteriorDirecto) la única cuenta del Objetivo 1 que hay que conservar aquí es la de `../prueba_objetivo.md` 418–490, §§79.2–4. Está reconstruida en III.66, `dos_bloques.md` 37–43 y III.69, `momentos_tiempo.md` 117–137. Con $m_i+k_i\le l$, contraer las antecesoras de la última unidad preserva el orden entre filas iguales o vecinas y permite invertir la operación con costo $\le\mathrm e$. Se inserta la primera marca en el hueco de longitud $1/(l+1)$ y se aplica Mecke a ambas. La primera es la última de su fila antes de la segunda. El máximo de la izquierda estricta cruza al menos $X_a$ niveles nuevos entre $h'_a-2l$ y $h'_a$, e $I\le lX_a$. Los niveles de una realización son disjuntos. Da $\mathrm e l(l+1)(2l+1)$, con la misma unión de sucesos exteriores para todos los pares porque la modificación local no cambia su indicador de celda. La cola se paga por III.78. Quedan fuera la línea 492 del Objetivo 1 y su vuelta a [F], así como sus §§81–82 como fuente de la estimación probabilística.
* [D] 120–126 remite a BK. Abajo doy la prueba que basta para las ventanas móviles. No hace falta aplicar de [D] un enunciado de parejas fijas a extremos variables. En este tramo, concedidos los insumos de III.53–94, no hay otra importación necesaria de [B]–[I]. En particular carecen de función aquí el vacío a potencia tres, el desarrollo de presión y el teorema de identificación de [E].

## 2. III.95 · Obtener un premio y localizar los cobros

En `escalas.md` 7–45 se tiene $B_t=t_r^{-1}(t)$, $t_r(b)=b^2/w_{1/b}$, $R_t=B_t^2$, $d(t/s)^\theta\le B_t/B_s\le C(t/s)^\Theta$ para $1\le s\le t$, con $0<\theta<1/3<\Theta<1/2$. Escribo $B=B_S$, $R=B^2$. Nunca se necesita $w_h/h$ acotado arriba o abajo.

**Dos costos distintos**, `relleno.md` 7–48. A $t=\sigma S$ y nivel $lB$, con $l$ fijo positivo, pongo $z_l=B/b_l$ y $N_l=l z_l$. III.91, `derecha.md` 3–23, 70–77, da $N_l$ entre múltiplos de potencias de $lB/B_t$, con exponentes $1+\omega,2-\omega$. Con $\sigma$ pequeño fijo y luego $S$ suficientemente grande, $B_t\le lB\le a t$. En particular $z_l$ crece al menos como una potencia positiva de $1/\sigma$. Para la excursión de radio $r_0$ en unidades de la madre, la expresión de III.87, `premio_superior.md` 70–94, tiene exceso sobre $C_0'N_l$ al menos
$$
      kD z_l^2-C_0(1+D)z_l-C_0' l z_l
                \ge (k/2)D z_l^2\qquad (D\ge r_0).
$$
Se cubre la banda tocada con $O(1+\sigma^{-2\Theta})$ celdas, pagando una sola vez este polinomio. Al fijar $r_0$ y los niveles antes de reducir $\sigma$ queda un error $o_\sigma(1)e^{-MN_l}$ para todo $M$ fijo. El caso $l$ creciente sin cota antes del límite no se deduce.

El camino entre centros cercanos tiene el minorante de III.91 por desplazamiento $O(1)$ y puede exigirse confinado tras descontar el error anterior. Para el mayorante basta III.91 con extremo libre sobre la unión de celdas. Exceptuada una excursión de radio $r_0/4$, un camino con puntas en el radio $10r_0$ está en una de $O(1)$ traslaciones **enteras** del núcleo, con margen para el redondeo. Así $e^{-CN_l}\le p_l\le q_l\le e^{-dN_l}$ y $q_l\le C_1p_l$. Si fracasara la selección de niveles, al iterar $x_{1.2l}>2x_l-d'N_{\lambda_0}-2\log C_1$, $x_l=-\log p_l$, resultaría $x_{1.2^m\lambda_0}\ge d\,2^{m-1}N_{\lambda_0}$ frente a $C'1.2^{m(2-\omega)}N_{\lambda_0}$. Basta $m$ fijo grande. Se fija también $C_3$ por el otro extremo del exponente. La lista se elige antes de $\sigma$ y el par ganador por probabilidades, sin consultar relojes.

**Ocurrencia disjunta.** Una trayectoria se certifica por su lista de cobros. El confinamiento y la visita son propiedades de esa trayectoria y permanecen al agregar marcas. Para BK basta la retención con $p=1/m\le1/2$ de III.55, `diferenciabilidad.md` 14–24. En una lista finita y distinguiendo el último bit, escribo $A_i,B_i$ para las secciones y $a_i,b_i$ para sus probabilidades. La sección de ocurrencia disjunta con bit uno es la unión de $A_1\square B_0$ y $A_0\square B_1$. La intersección contiene $A_0\square B_0$, la sección con bit cero. Por inducción la probabilidad total es a lo sumo
$$
 (1-2p)a_0 b_0+p(a_1b_0+a_0 b_1)
   =\mathbb P(A)\mathbb P(B)-p^2(a_1-a_0)(b_1-b_0).
$$
Al retener una lista Poisson de intensidad multiplicada por $m$, dos retenciones independientes dada la lista comparten intensidad $1/m$ de la original, de modo que las probabilidades condicionales convergen en segunda media a sus medias. Se obtiene BK en el límite. Las puntas acotadas limitan a finitas filas por monotonía del avance. Esto cubre exactamente el costo $q_J^2$ sin fijar de antemano qué dos caminos competirán.

**Relleno**, `relleno.md` 51–61. El fallo de las tres exclusiones cuesta $O(e^{-d'N_{\lambda_0}})p_{1.2J}$ antes de condicionar. Dado el exterior salvo probabilidad $\le \sigma^a/2$, el costo es $\le p_{1.2J}/4$. El fallo de enlaces se paga en $O(1+\sigma^{-2\Theta})$ celdas por III.86, `puentes.md` 7–14, 63, a costo $C_h\sigma^{h\theta}$ por celda más el fallo exponencial de acceso. Se sube $h$ antes de reducir $\sigma$. Condicionalmente queda $\le1/4$ salvo otro $\sigma^a/2$. Sólo se usa Harris para los dos eventos crecientes de núcleo y enlaces. Queda probabilidad $\ge p_{1.2J}/2$. A $\sigma$ fijo positivo su ínfimo en $S$ grande es positivo.

En unidades de $B$ el candidato central supera $F+1.2J-5C-1$. Evitando la franja se alcanza a lo sumo $F+1$, y visitándola con una punta fuera se descuenta más que el crecimiento de ambos bordes. Entre puntas interiores la contribución ajena a la losa es $\le F+14C+1$, de modo que $0.2J\ge20(C+1)$ fuerza el cobro $J$. Dos ganadores comparten una marca. Con entrada original la caída en una salida interior se limita por el enlace y el aumento por el techo, ambos con costo $M+14C$. Las salidas exteriores conservan el ganador que evitaba la franja. Son los cálculos de I.12, líneas 69–75.

**Premios prescritos y encuentro**, `relleno.md` 64–96. El orden de I.15, líneas 56–82, mantiene fijos la cantidad $m$ de componentes, la precisión $\lambda$, $e$ y $L'$ antes de reducir $\sigma$. Se toma $b$ con $mb\le r_0/10$ y $b\le d(\sigma/(2m))^{2\Theta}$ y después $\alpha<\sigma/(2m)$. La unidad propia del conector absorbe las puntas en radio $b$. Al condicionar el fondo en el éxito local se pierde un factor acotado por cada componente, pues basta olvidar las restricciones adicionales al éxito de núcleo, cuya fracción retenida es uniforme por partición finita. En cada conector o componente omitido se pierde a lo sumo dos por centro. En un trozo de fracción $s$ el término positivo de (Tramos) queda multiplicado por $(B_{sS}/B)^{1-2\xi}$, y el negativo por $B/B_{sS}$. Si el camino visita el núcleo pero sale con oscilación $\ge b/2$, el costo $e^{-d_b z_l^2}$ vence la densidad de los éxitos de ambos centros $e^{O(z_l)}$ para las listas fijas.

Para un camino inactivo que cobró localmente, $D\ge r_0-b$ y el resto acumula al menos $3D/4$ de oscilación. Basta $L'\ge10L+100(2H_{\max}+2\varepsilon+3)/r_0$ para absorber toda ganancia localizada. En un activo los errores totales se acotan por $\varepsilon/100+(2m-1)\lambda+(2m-1)e(3+A)^\xi$ y se eligen $\le\varepsilon$. Alcanzar $H_i-1$ exige el primer premio a nivel $J$ por margen de cuatro. El evento local controla la intersección también entre ambientes coincidentes en ese radio.

Para el punto común se impone primero el éxito de las dos losas largas independientes. En la breve, el techo para quien evita el núcleo es medible en su exterior. La pérdida para los caminos que visitan con una punta lejana domina la eventual mejora de los bordes. El mejor premio es al menos $1.2J-2C$ y los competidores a distancia uno requieren $J$ en la breve. El encuentro de los extremos mínimo y máximo obliga a todo óptimo intermedio a ocupar ese sitio, por cierre bajo mínimo y máximo de caminos. No se infiere una intersección común de una familia arbitraria a partir de intersecciones dos a dos.

## 3. III.96–97 · Frecuencia sin elegir previamente la separación

**Certificados del pasado**, `coronas.md` 7–35. Para una ventana de longitud $L$ y umbral de oscilación $b\sqrt L$ se ponen
$$
 s_k=2^kb^2t_r(\sqrt L),\quad h_k=L^{-1/2}(2^kb)^{-\theta/2},\quad
 a=h_kB_{s_k}\ge d(2^kb)^{\theta/2},\quad
 A=w_{h_k}(r)/w_{1/B_{s_k}}(r)\ge d a^\alpha .
$$
Incluso cuando $a$ supera $B_{s_k}^\delta$, $h_k$ es uniformemente pequeño para $L$ grande. Para $z=r\pm h_k$ y $b'=C(1+A a^{-\alpha})^{1/2}B_{s_k}$ se tiene $w_{1/b'}(z)\le C' a^{-\alpha} w_{h_k}(r)$ y $t_z(b')\ge s_k$. Así el argumento de `puentes.md` 18–31 admite ese uso. El desplazamiento de centros de origen para dos niveles sucesivos del mismo signo es $\ge d A R_{s_k}$ por masa de un intervalo de proporción fija. Supera a $L$ y a cada radio propio por un factor $\ge d' a^\alpha$ para $b$ grande. Bastan los destinos extremos con los desempates extremos si se quiere cubrir todos los orígenes, por III.83, `inmovilidad.md` 20–29. El cruce da menor incremento para la mayor pendiente. El costo de comparar los auxiliares con el equilibrio real es sumable en $k$, por lo que el orden se cumple eventualmente casi seguro. Sólo los fallos **entre auxiliares** y los del nivel cero entran en los eventos a multiplicar. Si se incluyera el fallo contra el equilibrio real, se perdería la independencia de las franjas temporales. El incremento de centrado en el nivel cero es $\le\sqrt L$.

**Suma de coronas**, `coronas.md` 40–102. En los segmentos de fracción $\sigma_k=2^k/S$ el factor positivo es a lo sumo
$$
 C\sigma_k^{\theta(1-2\xi-1/16)}
       \min(1,\delta/\sigma_k)^{3\theta/4},\qquad
 \delta=(1+s)/S.
$$
Separando en $\sigma_k\le\delta$ y su complemento, la suma es $O(\delta^{3\theta/4})$ porque el primer exponente supera $3\theta/4$. El término negativo domina $k'\delta^{-\theta}$ por oscilación de cada trozo. Se absorbe el crecimiento en la suma de oscilaciones a costo $O(\delta^{\theta/2})$. Vale también concatenando enlaces. Los fallos del control de la variable de la corona $k$ afectan a lo sumo $3+(16/\theta)\log_2^+(W_k/L_0)$ índices si $W_k>L_0$. Sus momentos exponenciales a parámetro fijo tienden a uno por las normas de todo orden de III.87, `premio_superior.md` 16–30.

En el corte inferior los fallos para una ventana $2^mR$ usan sólo una antigüedad $O(2^k L_0^2 2^{m(1/2+1/(2\theta))} S)$ por inversión de (Reloj). Agruparlos en los intervalos de índices $[j,j+l]$ de la línea 80 deja costo $\le C_q2^{-q(l+1)}$ para cada $q$ subiendo el orden original. Los intervalos disjuntos tienen relojes y auxiliares disjuntos. Basta extraer por longitud decreciente una subfamilia disjunta de longitud total $\ge\epsilon N/9$. Su costo unido es
$$
 n^{-a\epsilon/9}
 \left(1+\sum_{l\ge\log_2 L_0}C_q2^{-(q-a)(l+1)}\right)^{1+a_2N}.
$$
Elegir $a,q,L_0$ en este orden paga incluso la unión sobre $n^{A_0}$ centros. La penalización lineal permite propagar la cota $3/4$ de las alturas y los déficits aditivos no negativos dan (CaminoLibre) al volver a aplicar (FondoCaja) en los subtramos. Para ensayos con pasado o futuro se conservan grupos separados por orientación. En una clase módulo $k_0$ basta $2^{k_0}>D/d$ para multiplicar $p^m$ por la torre, sin condicionar conjuntamente en los éxitos previos de los demás grupos.

**Pérdida de destino**, `cambio.md` 3–35. La desigualdad $D(t')\ge D(t)$ para $t'>t$ resulta siguiendo $Y$ de $t$ a $t'$ y usando su incremento exacto. Un reencuentro después de un aumento estricto lo contradice. En la ley ordinaria la zona de `ramas.md` 67–74 vale con error de potencia, con margen hasta $J_*=\lfloor\log_2 T_n-\epsilon N\rfloor$ porque $T_n\gtrsim n^{1/(2\Theta)}$. Todos los ensayos se hacen primero en los centros enteros de ese volumen polinómico. En los índices con $D_j\le B_j$ se continúa desde $Y$ y se descuenta el déficit para acotar las ventanas en $.2,.9$. Entre un punto a distancia $R_j$ de $Y$ en $[.4,.65]$ y el punto del continuador en $.9$ basta III.93, `regularidad.md` 3–30. De ahí el costo fijo de cambiar la salida y el truncamiento de todos los óptimos requeridos.

Por III.94, `estabilidad.md` 39–58, se obtiene primero la separación $d$ del rival en $[.47,.54]$, luego un paso temporal $\omega$ por el módulo. La estabilidad de prefijos y sufijos se ensaya **en cada tiempo** de esa malla global, para todas las posiciones a la vez. Se reduce el radio $r_0$ después de fijar $\omega$. En lectura inversa se usan las dos listas $Q,P$ truncadas en $.9$, conjuntamente independientes de la losa, con el mismo convenio de mínimo. La coincidencia en $.8$ fija el sufijo posterior. Las franjas espaciales de paso $r_0R_j/20$ ya son una cantidad acotada según los parámetros anteriores, independiente de la duración $\zeta$ que ahora se reduce. La estabilidad se exige sólo a la duración elegida y sus márgenes son uniformes en ella. No se divide la probabilidad de fallo de la estabilidad por $r_0$.

Para $2^{-w}B_j\ge1$, $m_w=\lfloor c_*2^{w/\Theta}\rfloor$ deja $s_w=\zeta S_j/m_w\ge s_0$ y $B_{s_w}>2^{-w}B_j$ por `estabilidad.md` 31–36. El costo moderado para todos los $w\ge w_0$ es sumable por $\sum_w C(1+m_w^{2\Theta})e^{-d m_w}$. Cada franja consulta $O(m_w^{1+2\Theta})$ cajas de mezcla $1/m_w$, de segunda norma al cuadrado $\le1+C/m_w^2$. El costo de variación de la ley completa es $O(m_w^{-(1/2-\Theta)})=O(2^{-\gamma w})$ con $\gamma=(1/2-\Theta)/\Theta>0$. El testigo tiene al menos $m_w/2$ pasos y probabilidad de mejora acotada por abajo, incluso dada su elección, usando clases y sorteos frescos. Son las hipótesis exactas de `estabilidad.md` 7–29. El extremo hipotético $\Theta=1/2$ anularía este ahorro.

**Dos cuentas de una lista**, `cambio.md` 38–66 e I.13, líneas 83–141. Para índices y franjas prefijados, $X$ evita todas esas franjas y la continuación a cero desde $Y$ al final de una evita las posteriores por el aumento previo y el orden de los rivales. Con las futuras prohibidas, el máximo evitando además la presente es exterior a ésta. El competidor por su tercio central queda a distancia estrictamente menor que $B_{s_w}$ por $1+D_j\le 2^{-w}B_j$. Al integrar se retienen sólo la comparación de máximos y la existencia del testigo moderado. Así el ensayo $j$ ignora las franjas posteriores, y de mayor a menor se paga $\prod C_*2^{-\gamma w_j}$ conservando $\widehat E=\{\mathbb P(E\mid\mathcal O)>0\}$. Retener la elección original de $Y$ rompería este argumento.

En el segundo sorteo los éxitos locales condicionales cuestan al menos $p^k$ en $k$ franjas. El perfil de entrada varía a lo sumo $(M+14C)B_j\sum_{l\ge1}C'2^{-\theta Hl}\le B_j$ por $H$ grande. Leyendo de mayor a menor, hacia cero se prohíben las ya recuperadas. El segundo destino está en la entrada de la siguiente franja y a su derecha, o es $n$ en el último ensayo. En el original el segundo óptimo conserva $Y$ al menos hasta $.9$ por estabilidad del prefijo siguiente. Los continuadores hacia cero desde la salida vecina conservan el del punto de $Y$ desde $.8$ y por tanto evitan prohibiciones. El segundo problema termina antes de cualquier otra modificación posterior. Ambas listas de precios permanecen intactas, de modo que el nuevo relleno fuerza un cobro común.

Desde $\tau=\min(0,u+2^{j+l_j})$ el primer ganador va estrictamente a la izquierda de $Y$ hasta el segundo destino. Para el segundo se compara desde **su propia nueva salida** el continuador original hacia $n$, que coincide con $Y$ desde $.8$, con el continuador al destino auxiliar, a su derecha por orden. Hasta ese destino ambos se leen en los relojes originales. El último encuentro observado de los dos nuevos ganadores está pues entre el inicio de la franja y $\tau$. Hay a lo sumo $2+\omega^{-1}2^{l_j}$ comienzos y $O(1)$ centros por la posición del primero a esa hora. El algoritmo ignora $(i,u)$ y funciona con ancla determinista anterior al volumen de búsqueda. Dado el exterior, si la probabilidad del original es $e$ y la de inclusión en la enumeración nueva es $p'$, entonces $ep'\ge e p^k$. Sumando sobre listas da $\sum\mathbb P(\widehat E)\le\prod_j C_2p^{-1}2^{l_j}$. Así se evita un factor de volumen en la recuperación.

**Grupos de pérdida constante**, `cambio.md` 69–83. Un grupo con $m$ índices útiles aporta $w_j\ge w_*+\theta(m-1)-C$. El retraso sobrante total es $\sum(l_j-1)\le3\epsilon N+3$ incluidos el grupo final y el margen de zona. Descartar $l_j>\gamma w_j/4$ pierde a lo sumo $(8/\gamma)(3\epsilon N+3)$ si $w_*\ge8/\gamma$. Se elige $\epsilon$ antes de toda la regularidad. Queda peso $\theta\eta N/2$ y sólo ahora se toma una clase de grupos módulo $H$, de peso $\ge\theta\eta N/(2H)$ y separación suficiente. El costo por ensayo es $\le C_3 2^{-3\gamma w/4}$. Sacando $2^{-\gamma\theta\eta N/(8H)}$ queda $(1+\sum_{w\ge w_*} C_4 w2^{-\gamma w/2})^{C_5 N}$. Elegir $w_*$ último paga toda la entropía. Se obtiene frecuencia con fallo de potencia inversa en $n$, sin pretenderla en cada escala.

## 4. III.98 · Exterior medible y transferencia de la frecuencia

En `datos.md` 3–27, $S=2^j/c$, $N/4\le j\le N/2$, $d_j=2^{\lfloor\log_2 R_S\rfloor}$, el traslado de celdas del mismo nivel conserva filas, tiempos relativos y descendencia pues $cS=2^j$ y los anchos son potencias de dos. Un ancho repetido no altera la partición. Para $B_{2t}/B_t=1+\epsilon$ el incremento de masa en las dos bandas laterales se acota por $C\epsilon^\alpha$ veces la masa menor por comparación de centros y potencias relativas. De $2\le(1+\epsilon)^2(1+C\epsilon^\alpha)$ se obtiene separación uniforme de uno. Así $W$ fijo grande absorbe el cambio de centro aun en un paso. A razón $q=2^{-k}$ hay a lo sumo $C q^{-1-2\Theta}$ hijas. Con $R_S\gtrsim n^{\theta/2}$ quedan márgenes mucho mayores que cualquier potencia de $\log n$.

En `datos.md` 31–50 el corte superior queda al menos $2^j$ después de la separación incluso para las celdas candidatas del punto a tiempo desplazado entre cero y uno hacia el presente. Sobre el suceso de zona se admite también el corte 3. Se usa III.97 en $[N/4,N/2]$, con cambio de $B_{2^j}$ a $B_S$ acotado. Los déficits cruzados hacia $0,n$ desde $Y,X$ respectivamente suman, divididos por $B$, exactamente $(P-Q)(X)-(P-Q)(Y)$ en el corte superior. Se comprueban ambos accesos por puentes hasta el corte 3 y los continuadores originales. (EntornoLibre) da las cotas sublineales de los datos y la superior de los ganadores que evitan $U_C$. Los ganadores desde el compacto tienen déficit acotado y por tanto llegan a otro compacto en 3. La maximización allí conserva el módulo espacial de III.93. Esto separa $X,Y$ primero a una distancia fija y después permite redondear los puertos, con oscilación $\lambda$ en dos radios $\zeta$.

En `datos.md` 52–67 se debe condicionar únicamente en los relojes exteriores de cada caja determinista. Para $k$ fijo, el fallo condicional del fondo de la corona se mide con sus propios relojes restantes, aun variando la celda. Al poner $l=J+2-k$, su costo es $\le C_m p_0^{-1}L_0^{-m}2^{-l(m\theta/16-1)}$. Por $k$ el mayor $l$ fallido entre candidatos domina el número de índices fallidos, pues a cada $l$ le corresponde un solo índice y un número acotado de candidatos. Son variables independientes en $k$. Chernoff da la frecuencia con $L$ independiente del $W$ fijo, sin intersección sobre todos los $W$. Para las losas de premios se eligen tres opciones con fechas distintas entre opciones. Dos de ellas evitan una vecindad fija del centro entero. Para cada consulta la probabilidad de fallo exterior es $\le\sqrt\pi$ por Markov dado el éxito local independiente del exterior. Se unen las pruebas de todas las mallas de **precios redondeados y de puertos**, ya finitas antes de reducir $\pi,\sigma$. No se unen los componentes internos de la construcción de cada premio a través de los índices. A cada lado del tiempo central rige III.96 §3 con separación fija entre opciones.

La transferencia de `datos.md` 69 se aplica al fallo de frecuencia de la condición **exterior**. Bajo $\nu_n$, retirar $m_i>l$ y la falta de vacío en cuatro filas durante $(u-\tau,u)$ cuesta
$$
 O\!\left(e^{-dl}+\exp(C\log^{100}(2+l))\sqrt\tau\right).
$$
Con $I>0$ se tiene $X_a>0$, $d_b>d_a$. La palabra $i,i+1$ seguida de $d_a$ letras $i$ pone en esas dos filas $H_i+d_a,1+H_i$, donde $H_i=1+\max(h_i,h_{i-1})$. El primer destino prefiere $i$ al resto salvo posible empate con $i+1$, resuelto por $i$. El segundo prefiere estrictamente $i+1$. Como $d_b>0$, $H_i>h_{i+1}$ antes de procesar la segunda letra. Ésta es por tanto la separación. La lista de Mecke a borrar queda fijada por su longitud, la separación y $u$ con $s<u<s+\tau$, por el vacío. Para la implicación al suceso ordinario se paga el factor
$$
 C(1+l)^3((l+2)/\tau)^{l+2}.
$$
La palabra íntegra queda en cada recinto estudiado, aunque el punto esté en un borde de la celda. Su fila es la misma y la fecha de la separación retrocede menos de uno, de ahí la necesidad de todas las candidatas. Con $l=\lceil N^{1/3}\rceil,\ \tau=e^{-N^{1/3}}$, este factor es $\exp(O(N^{2/3}))$ y lo absorbe $O(n^{-\kappa})$. Ambos errores restantes son $O_p(N^{-p})$ para cada exponente fijo $p$ en el sentido de cotas deterministas con constante dependiente de $p$. Esta transferencia no sirve por sí sola para eventos ordinarios raros sólo a escala logarítmica.

## 5. III.99 · Identidad exacta pese al reemplazo

**Losa hija**, `empalme.md` 12–52. Conviene formular el éxito como en I.17, líneas 9–16, 112–117 y 161–165, para exteriores en versiones ordinarias de probabilidad plena y ensayos salvo tiempos de marca, de medida nula. Todos los rellenos son localmente finitos y sin simultaneidades accidentales. Para una hija determinista el fallo ordinario cuesta $C_p q^p$ a cualquier orden por (Tramos) y (TramosInf) con $V\le q^{-\theta/4}$ en una losa de tamaño materno. Si $\delta\le Cq$, el error compacto es $O(q^{\theta/2})$, y al sumar ambas desigualdades el enlace tiene oscilación $O(q^{3\theta/2})$. Se puede apretar por diez la tolerancia positiva y pedir enlaces en todos los subintervalos para toda salida de radio uno.

En un reemplazo admisible la región modificada queda en $|x|\le1/2$. Al alternar los umbrales $1,3/2$ se pagan los errores interiores y exteriores con mitad de la penalización de los tramos de oscilación $\ge1/3$. Quedan los dos bordes y los cortes de inserción. Cada marca de ensayo aporta $O(B^{-1}+q^{-\theta}/R)=O(q^\theta)$ por $qS\ge1$. La oscilación total está dominada por la suma de las oscilaciones de los tramos más los saltos de ensayo. Se obtiene (HijaTotalLibre) y con los complementos (MediaSupLibre).

Elegido $e_a=d_2a^{2\Theta}\le R_{2aS}/R$, el evento de III.95 §5 para todas las puntas de radio $2e_a$ admite probabilidad $p_c>0$ fijada antes de $a$. Los dos fallos condicionales de fondo y el del ambiente auxiliar cuestan cada uno menos de $p_c/100$ eligiendo $L$ primero. Entonces se toma $a$ pequeño y el techo de la losa media confina todo camino de valor $\ge-1$ al radio $1/8$. Los máximos originales y auxiliares coinciden allí. Para los dos radios cercanos a $\pm e_a$ los optimizadores permanecen separados los últimos $2\beta$ por el módulo de oscilación y el piso de premio en cada tramo. El punto común del tercio medio y el desempate por prefijos dan una separación interior con el margen $\beta$.

Para comparar valores al reemplazar una hija, se conserva el sitio superior del trozo y se usa el enlace nuevo hacia él. El antiguo trozo tiene oscilación $O_L(q^\theta)$ por el piso deducido de sus complementos, y premio a lo sumo $O_L(q^{\theta/2})$. El prefijo, de duración $\ge\beta/2$, admite cambio de extremo $o_q(1)$ a costo $\le\varepsilon_0$ por el módulo auxiliar. El nuevo máximo es así $\ge-1$. Para volver se usa (HijaTotalLibre) sobre el nuevo ganador, ahora confinado y con piso análogo, y el enlace original hacia su sitio superior. El error total por sentido queda $\le3\varepsilon_0$ con o sin palabra. El argumento evita pedir una cota punto a punto a distancia temporal arbitrariamente corta.

**Conectores, elecciones y éxito**, `empalme.md` 54–74. El tramo final de duración $b-\sigma$ devuelve el precio del puerto con error $3\lambda$ por enlace y penalización frente al crecimiento $3/4$, eligiendo $\lambda<d/1000$ y $\sigma<b/2$. El valor inicial $V$ y los dos medios $M^\pm$ quedan acotados por $A_0$ antes de elegir $m$. Un cruce de hileras recorre al menos $\min(2e_a,d)/2$, con penalización de orden $m^\theta$. Puede imponerse techo $-10-2A_0$. Sin cruce el desplazamiento en radios propios es $O_D(m^{2\Theta-1})$ y el fallo del techo absoluto uno cuesta $C_hm^{-h\theta}$ por III.86 más fallo de acceso. Los $2m$ conectores por ambiente se pagan con $h\theta>2$.

Se fijan las tres opciones de fechas, $\varepsilon_0<\lambda/[100(m+3)]$, radio $r_0$ y ancho $W$ por el control uniforme de III.93 en duraciones ya separadas de cero. Los óptimos auxiliares de comparación quedan dentro de $W$ por III.87, y los efectivos tampoco mejoran saliendo por el fondo en la muestra inicial. El fondo usado tras la segunda muestra es el de los **conectores conservados**. Se elige $H$ antes de $\pi,\sigma$ y $q$ al final. La primera opción admisible por los dos exteriores existe por intersección de dos subconjuntos de tamaño dos entre tres. No depende de la muestra de los conectores. Dada ésta, las alturas redondeadas se fijan en las listas probadas. Las dos primeras losas de premios se toman por identidad entre ambientes, y las otras $2m$ independientemente. El éxito de referencia cuesta al menos $p_c/2$ por unión de fallos sin condicionar en el punto común. El sorteo fresco, ordinario en cada marginal, tiene éxito conjunto con probabilidad al menos $p^{2m+2}(1-2(m+2)\sqrt\pi)$. Aunque $p$ dependa de $\sigma$, el producto $p_*$ es fijo positivo antes de los límites en tamaño.

**Comprobación determinista.** Con $Z^+=0$ y $2Z^-=P(q')+Q(q')-P(p)-Q(p)$, la ventaja de la hilera menos para $P$ y de la más para $Q$ es exactamente la mitad de la diferencia de puertos. Se pide $H$ las dos primeras veces y luego $H-U_l^\nu-\mathbf1_{l=1}M^\nu+\mathbf1_{l=m}Z^\nu$. Las correcciones son $\le C_0=A_0+2D+3$ en valor absoluto, incluidos redondeos. La concatenación da al menos
$$
 V+(m+2)H+Z^\nu+P_e(T^\nu)-E_0,\qquad E_0=3\lambda+10(m+3)\varepsilon_0<d/100 .
$$
Si se omiten pasos activos y se visita la caja, aparte de $b_*(H+C_0+1)$ con $b_*\le m+1$ queda a lo sumo
$$
 \sup_{z\ge0}\{2D(1+z)^{3/4}+C'(1+z)^\xi-k'[z-W-2(m+2)]^+\}.
$$
Es finito e independiente de $H$, al fijar todo lo anterior. Evitar la caja da a lo sumo $D$. Luego $H$ fuerza todos los pasos. Un cruce pierde nueve tras corregir $U_l$ y el primer cruce, si es en $l=1$, absorbe además la posible diferencia de $M$ con $2A_0$. La ventaja de puerto domina $2E_0$, y cualquier ganador cobra en cada losa al menos el valor pedido menos $2E_0$.

**Intercambio**, `empalme.md` 76–80. Para cada destino relativo en ambas versiones hay dos cobros comunes por el premio por encima del pedido menos uno, uno en cada una de las primeras dos losas breves. Toda la porción entre ellos queda en los relojes compartidos. Para los originales, intercambiar y aplicar minimalidad en ambos sentidos fija el mismo segmento elegido. Por eso la separación coincide en las dos versiones, en la fila izquierda y con tiempo interior. Con una palabra en una versión y la otra vacía se intercambian segmentos junto con la palabra, conservando la suma. Se obtiene $F_1(\varnothing)+F_2(\sigma')\le F_1(\sigma')+F_2(\varnothing)$ y la inversa invirtiendo qué versión recibe la palabra, para cada destino. Las constantes de anclaje y el centrado de extremos fijos desaparecen en el incremento. Las ganancias individuales y las de ambos órdenes de inserción coinciden exactamente. Así coinciden $I$ y $B_{ab}$ enteramente en unidades físicas, incluso si para dos palabras distintas cambian los caminos intermedios.

## 6. III.100 · Comparación de masas

**Cola de las masas y regularidad de la hija**, `comparacion.md` 20–44. Escribo $\mathcal O_C$ para los relojes exteriores a $U_C$ y $G_j=(C_j,\mathcal O_{C_j})$ para el dato revelado al nivel $j$ del punto marcado. Para una celda determinista,
$$
 m_C=\sum_i\int_{u<0}\mathbf1_{\{(i,u)\in C\}}
       \mathbb E_{\mathbb P}(I_{0,n}(i,u)\mid\mathcal O_C)\,du .
$$
La ley no normalizada del exterior junto con la elección de $C$ tiene densidad $m_C/M_n$ respecto de la ley exterior ordinaria, por Tonelli. Por nivel $\sum_C\mathbb E m_C=M_n$. Si $A=\nu_n(m_{C_j}>N^\gamma)$,
$$
 \mathbb P\{\exists C\text{ de ese nivel con }m_C>N^\gamma\}
 \le N^{-\gamma}M_n A,\qquad
 A\le C l^3 N^{-\gamma}A+C'e^{-d l}.
$$
La segunda desigualdad usa (ExteriorDirecto), con margen para las filas $l+2$ y la unidad precedente incluso en el borde. Para $l=\lceil N^{\gamma/6}\rceil$ el coeficiente de $A$ es $O(N^{-\gamma/2})$. Se absorbe sin hipótesis de independencia sobre los recintos que se superponen.

Sea $k=\lceil N^{1/3}\rceil,\ q=2^{-k}$. Para la hija determinista se usa la versión reforzada de §5. La cota superior se conserva al borrar marcas. Para el piso se retrocede desde la salida con el enlace reforzado, se permanece en la misma fila durante el intervalo de longitud a lo sumo uno que contiene las letras, y se retrocede con un segundo enlace. Se pueden ignorar las ganancias verticales. Los costos nuevos son $O(B^{-1})$ y $O(R^{-1})$, absorbidos por $q^{\theta/4}$ y $q^{\theta/2}$ respectivamente, y el segundo enlace comienza aún en radio uno. Esto permite borrar **sólo la palabra**. La prueba reforzada usa únicamente relojes de $U_C$, con independencia ordinaria del suceso $m_C\ge b_0$. El fallo marcado implica un fallo reforzado tras la inserción entre todas esas hijas de todas las madres con masa $\ge b_0$. En la ley ordinaria la unión cuesta
$$
 C_hq^{h-1-2\Theta}\sum_C\mathbb P(m_C\ge b_0)
 \le C_hq^{h-1-2\Theta} M_n/b_0.
$$
Aquí es indispensable controlar la suma sobre madres. La unión ingenua sobre $n^{A}$ posiciones costaría más de lo que gana $q^h$ a cualquier $h$ fijo. También fallaría usar los parámetros de transferencia de §4. Con $l=\lceil N^{1/8}\rceil,\ \tau=e^{-N^{1/8}}$ la densidad cuesta $\exp(O(N^{1/4}))$, absorbible por $e^{-d N^{1/3}}$ para $h>1+2\Theta$. El término $\exp(C\log^{100}(2+l))\sqrt\tau$ decae más rápidamente que $N^{-p}$ para cualquier $p$, pues $(\log N)^{100}=o(N^{1/8})$. Con la cola en $l$ queda (HijaMarcada).

**Borrado y desintegración**, `comparacion.md` 48–57. El dato de una hija $D$ determina el de la madre $C$. Dada ésta la transición marcada es
$$
 \Pi_C(D,d\omega)=\frac{m_D}{m_C}\,d\mathbb P_{U_C\setminus U_D}(\omega)
$$
sumada sobre hijas, por integración sobre la partición de $C$. Para la separación ordinaria a tiempo $t$ por la marca en $j=i+1$, las alturas sin centrar de entrada y los precios futuros cumplen $h_i\ge h_j$, $P_i\ge1+P_j$, $Q_i<1+Q_j$. La última desigualdad es estricta por preferencia por $i$ en empate. Eliminando la marca y escribiendo $f=1+(h_{i-1}-h_i)^+$ resulta
$$
 X_a=f,\quad d_a=0,\quad
 X_b=(f-(1+Q_j-Q_i))^+\le f-1,\quad d_b=f-X_b .
$$
Se incluye $Q_i=-\infty$. Así $B_{ab}=f-X_b\ge1$ e $I=(f^2-X_b^2)/2\ge1/2$. Esto verifica I.14 sin ninguna hipótesis de forma y también si $P_i=1+P_j$.

La marca en $i+1$ está dentro de $U_D$ aun cuando $(i,t)$ cae al borde de $D$. Por Mecke condicional en el exterior materno, para cada test no negativo del dato hijo la marginal de la medida de éxitos de masa $\ge p_*$ es dominada por $2m_C\Pi_C$. El test se conserva al borrar porque sólo lee el exterior de $U_D$ y la celda determinada por $(i,t)$, sin exigir que siga habiendo separación. Por tanto ambas masas maternas son $\ge p_*/2$. Dividir la submedida conjunta por $2\max(m_1,m_2)$ produce una porción dominada de ambas transiciones. Se completa por producto normalizado de los restos.

Para un par de datos hijos de esa porción se realiza una **nueva integración ordinaria común** en $U_D$. El exterior en la parte consultada de la losa hija ya coincide. La prueba buena es común y el traslado conserva el conteo, el tiempo y la posición relativa del ensayo. En ella son iguales las masas sin normalizar $\int I$ y $\int IZ_*$. La media de $Z_*$ en la parte buena, si ésta tiene masa, es la misma, pero pueden diferir las masas totales $m_{D_i}$. Como $0\le Z_*\le1$, para $g_j=\mathbb E_{\nu_n}(Z_*\mid G_j)$,
$$
 |g^{(1)}_{j-k}-g^{(2)}_{j-k}|
 \le\sum_{i=1,2}\nu^{(i)}(F_j\mid G^{(i)}_{j-k}).
$$
Si la parte buena tiene masa cero la desigualdad sigue siendo cierta. Condicionar la nueva integración en la separación observada en el primer sorteo invalidaría el argumento.

**Parada y frecuencia**, `comparacion.md` 59–65. Entre $j_0=\lfloor2N/5\rfloor$ y $j_1=\lceil(N+1)/4\rceil$ quedan $3N/20+O(1)$ niveles comunes a $n,n'$ con $n\le n'\le2n$. Las dos listas comienzan independientes. Se salta $k$ al intentar y uno si no se intenta. El indicador se revela **después** de elegir cada transición con las dos marginales correctas. Para cualquier función acotada del dato en $j_1$, las esperanzas condicionales marginales son martingalas respecto de la historia conjunta visitada, por la torre. Completar tras parar con transiciones verdaderas conserva por tanto ambas leyes finales y las series enteras de datos, incluidos niveles saltados por anidamiento. Después de observar un fracaso no se presupone que la última transición siga teniendo su ley original bajo ese condicionamiento.

La frecuencia y la cola de las masas dejan a lo sumo $4\eta N$ niveles no admisibles entre ambas listas, salvo error menor que $C_pN^{-p}$ para todo $p$. Sin éxito se hicieron al menos $(3N/20-4\eta N-k-O(1))/k\gtrsim N^{2/3}$ intentos para $\eta<1/1000$. Cada uno tiene probabilidad de éxito $\ge p_*/(2N^{1/4})$ dada la historia al iniciarlo. La torre sobre instantes de intento cuesta $\exp(-d N^{5/12})$ para completar tantos sin éxito. No se condiciona en frecuencias futuras. En éxito se suma el costo anterior sobre los $O(N)$ posibles índices y ambas listas, reteniendo sólo $\mathbf1_{m_{C_j}\ge p_*/2}$ que se lee en la hija. La torre lo transforma en (HijaMarcada) a orden $p+2$. Jensen y parada acotada dan $\mathbb E|g_{j_0}^{(1)}-g_{j_0}^{(2)}|\le C_pN^{-p}$. Promediar y usar $v\ge1,\ M_n\le C$ da la comparación de masas. Tomar dos muestras del mismo tamaño y aplicar Jensen con su independencia inicial da
$$
 \mathbb E_{\nu_n}|g_{j_0}-v/(2M_n)|\le C_pN^{-p}.
$$

## 7. Factorización para muchas filas y retorno a la ley ordinaria

**Un solo test exterior para todas las filas**, `comparacion.md` 67–77 y `browniano.md` 33–42. Escribo $d=b-a$ para la distancia de destinos y traslado $a$ a cero. En $j_0(d)$ basta la lista de celdas de edades en $[d,d^{A'}]$ y radios transversales $\le d^{3/2}$, ampliada por sus márgenes. Por III.92 basta $A'>1+1/(2\theta)$, pues $d^{1/(2\Theta)}\lesssim T_d\lesssim d^{1/(2\theta)}$ y $1/(2\Theta)>1$. Las fechas del corte superior son negativas y la duración entre cortes es $O(d^{2/5})$. Se permite consultar todas las filas del presente en $[-d^2,d^2]$. El cono hacia el corte superior cabe en radio $d^{A'+2}$ salvo cola de Poisson menor que cualquier potencia inversa. Hay sólo un polinomio fijo de celdas y sitios. Por III.79, `difusivo.md` 6–10, la norma $h$ del aumento sin centrar entre cortes es $O_h(d^{2/5})$, luego el fallo de $d^{9/20}$ cuesta $O_h(d^{-h/20})$ por sitio. Se aumenta $h$ antes de la unión y se transfiere por §4. La inserción preserva el cono futuro y sólo aumenta las alturas entre cortes, por lo que la implicación de la transferencia tiene el sentido requerido.

La aproximación exterior omite todos los relojes entre cortes, incluso fuera del recinto, y reinicia en el superior desde la entrada inferior, con el mismo anclaje. Fuera de la lista se fija el test aproximante igual a cero. Es medible en $G_{j_0}$. Por contracción, simultáneamente para todas las filas el error de altura en el éxito es $\le d^{9/20}$. Para $F$ acotada, invariante por constantes y con costos Lipschitz por coordenada $L_k$, esto implica
$$
 |\operatorname{Cov}_{\nu_d}(Z_*,F)|
 \le C_p(\log d)^{-p}\|F\|_\infty+C d^{9/20}\sum_k L_k.
$$
En efecto se acota primero la covarianza con la aproximación exterior por la desviación de $g_{j_0}$, después la diferencia de tests por el evento simultáneo. El número de filas no multiplica el término con $\|F\|_\infty$.

**Identidad de una unidad con constante independiente de la lista.** Doy una derivación directa a partir de I.3, líneas 63–106, 131–145 y III.90, líneas 18–38. Usar la diferencia $\mathcal P_b-\mathcal P_{b\setminus a}$ de las dos integrales de capas. Su extremo terminal es cero y el extremo remoto tiende a $v\mathbb EF$ para cada lista finita fija. Sea $s=d_b-d_a$. La diferencia integrada de los indicadores de inactividad de $a$ entre las dos rutas, al pagar la coordenada $b$, es
$$
 (X_b-X_a)^++s^+-(X_b+s-X_a)^+=B_{ab}.
$$
Si $s<0$, $X_b=0$ por el cruce de los dos destinos. Para $s\ge0$ es la identidad de mínimos. Los indicadores sólo difieren en $X_a>0,\ s>0$, en longitud total $\le2m_i$. Por ello la diferencia de **actividad** da $-B_{ab}$, y sustituir $F$ por el valor de fondo cuando los indicadores difieren cuesta a lo sumo $2m_i^2\mathbf1_{\{X_a>0,\ s>0\}}\sum_k L_k$. En la parte activa común, la integral de la diferencia absoluta de las coordenadas $k\ne b$ es a lo sumo $I^\circ_{kb}$ por las áreas de I.3, y la coordenada $b$ es común. Tras integrar, (ContactoLibre) y $M_{|k-b|}\le C$ dan directamente
$$
 \left|\int B_{ab}F\,d\lambda-v\mathbb EF\right|\le C_K\sum_k L_k.
$$
El retiro de la losa remota se hace antes de variar la lista. Esta resta cancela el extremo terminal sin estimar por separado la integral en $f_b$. El argumento justifica (UnidadLista) aun si el número de filas depende de $d$.

Finalmente, $2M_d\mathbb E_{\nu_d}(Z_* F)=\int B_{ab}F\,d\lambda$ y $2M_d\mathbb E_{\nu_d}Z_*=v$ implican
$$
 \left|\int I F\,d\lambda-M_d\mathbb E F\right|
 \le C_{K,p}\left((\log d)^{-p}\|F\|_\infty+
                (1+d^{9/20})\sum_k L_k\right).
$$
La esperanza a la derecha de la resta es **ordinaria**, no la del ambiente marginal de la ley marcada. Para los tests de III.100, $\sum L_k=O(n^{-1/2})$ y $d=n$. La comparación de tamaños sumada en potencias de dos con exponente $p+2$ y luego en un intervalo de razón dos da $|M_d-M_\infty|\le C_p(\log d)^{-p}$ y $v/2\le M_\infty\le C$. Si $n^{4/5}\le d\le C_A n$, los radios $C_A n$ caben en $d^2$ y $d^{9/20}\le C_A \sqrt n\,n^{-1/20}$. Se obtiene (ListaPerfil) con
$$
 C_{K,A,p}(\log n)^{-p}\left(\|F\|_\infty+\sqrt n\sum_k L_k\right).
$$
Por ejemplo para la derivada segunda de un test de $m$ medias de bloques con cota $H_3$ en las terceras derivadas, la suma cuesta $\le mH_3/\sqrt n$ contando multiplicidades. Para pares de filas a distancia menor que $n^{4/5}$ la fracción por producto de dos bloques de largo $l$ es a lo sumo $(2n^{4/5}+1)/l$. Se usa $M_d\le C$ y se omite la diagonal en las áreas. Este costo se hace de potencia si $l=\lfloor n^\delta\rfloor$ con $\delta>4/5$. Al crecer $m$ como una potencia fija del logaritmo hay que aumentar antes el exponente de la cota. La prueba no proporciona un error pequeño uniforme sobre toda familia sin control de $\sum L_k$. La identificación de la varianza y la convergencia funcional se deciden por el paso posterior de III.101.

## 8. Fuentes verificadas y versiones

* La desigualdad finita para productos de bits y los certificados positivos figura en [Harry Kesten’s work in probability theory, §7.2, teorema 7.2](https://link.springer.com/article/10.1007/s00440-021-01046-4). El antecedente en [D] corresponde a la ficha y resumen de [van den Berg, 1996, pp. 420–426](https://doi.org/10.2307/3215065). El argumento de §2 evita depender de una extensión topológica de BK.
* Para la intersección en el Poisson fresco, [Last y Penrose, teorema 20.4, ecuación (20.20)](https://stoch.math.kit.edu/img/Last/lastpenrose2017.pdf#page=229) admite indicadores crecientes de ambos eventos. Para añadir y borrar puntos, [teoremas 4.1, 4.4 y 4.5, ecuaciones (4.2), (4.11), (4.15)](https://stoch.math.kit.edu/img/Last/lastpenrose2017.pdf#page=39) admiten integrandos medibles no negativos. Aquí la intensidad es conteo por Lebesgue y las restricciones a dominios deterministas son Poisson independientes de los exteriores. Se condiciona antes de aplicar la fórmula.
* Como antecedentes y sin importar sus teoremas, cotejé la ficha de [Gu, Quastel y Xian](https://arxiv.org/abs/2611.33444) citada en I.3 y la de [Janjigian, Rassoul-Agha y Seppäläinen](https://arxiv.org/abs/2611.33433) citada en III.55. Sus resultados sobre otros modelos no se usan en la implicación auditada.

SHA-256, fecha local de modificación y ruta desde `avances/objetivo_2/`. Las versiones anteriores al tramo se citan para identificar los insumos concedidos y las páginas consultadas, sin extender a todas ellas el dictamen.

```text
1c082de9ff1a19bb011ab1efa2c56108ce753ea5415acd5c0c62106c65533c25  2026-12-13T23:42:17-03:00  manuscrito_forma.md
2e10e3e000ea06dfbbd84f6004c7f8ead76f64eb476fc7dcba08e04548a8fe08  2026-12-13T21:15:04-03:00  manuscrito_equilibrio.md
35a538d88fdc4ae93e57544c523271a227594da367cb53df29647c9d7f6a3a9e  2026-12-13T23:17:24-03:00  forma/relleno.md
50c22f822cb8a8019fb855456b24131be227f10034ff64cff84b4cb15744092a  2026-12-13T23:17:24-03:00  forma/coronas.md
715ea81cce729e5f52511ee7f9b7f073b924f23b0523cf87e569d6d1253f854e  2026-12-13T23:42:17-03:00  forma/cambio.md
65c9dce21ba3c3c408cc331a5bda09c38c0f8649fefaadab363462e49cf644f8  2026-12-13T23:18:14-03:00  forma/datos.md
717e672781d807be286d75e30be9f2cc15319a97cc07a3e5b6e4748e92ccab57  2026-12-13T23:19:59-03:00  forma/empalme.md
0ef91ae336d78161ce57132a31b0f0ca0580d2c19e9633b40ce7e85134f1f061  2026-12-13T23:23:29-03:00  forma/comparacion.md
344ed0f16f3154e187ba072526a048b940792a816bf4791feeb130a16e19d938  2026-12-13T23:32:23-03:00  forma/browniano.md
f3f338a66790d4be63cc30ea566f0068fe909527ae7b410b98ca7f784c8aa356  2026-12-13T22:55:34-03:00  forma/escalas.md
5f9dfeabdcec5947a89ffda3f49d4a5aa8d4f94e59130e20f28bbc79a9133d7d  2026-12-13T22:58:28-03:00  forma/puentes.md
e7eca20501f64d39d60d8b25d2adcf79202d1ad70f765077ac6c7db8fd9ecd9b  2026-12-13T23:32:23-03:00  forma/premio_superior.md
e6c88bf2828441a9333095afe8407c50adb503435c9761bcdb6daf315d0506ca  2026-12-13T23:05:29-03:00  forma/contactos.md
7852e109a0713973ef3368d3710199cd2c4ec17db7795a31a776f1bb36cf2413  2026-12-13T23:06:55-03:00  forma/derecha.md
de201c171f1935e4ff0f5ea01648ca61c6d51deac0ea758dd39324b548cff1cc  2026-12-13T23:11:15-03:00  forma/ramas.md
e8a63cedd7f0c0884f79b014629d3a63d6bf26533ccb5fa84d8035ded8cd4898  2026-12-13T23:11:15-03:00  forma/regularidad.md
f2d1c22681fb823746474240fba531150041a9b29c2c3df501785eeae2611010  2026-12-13T23:11:16-03:00  forma/estabilidad.md
66bcc67313d20644df5ca3674427c072beaacad854f818c77a7078b350725d75  2026-12-13T21:19:55-03:00  forma/diferenciabilidad.md
028a437bd4957c861413b60c2eaac9fac04aceb9a63b2465d9a9bf82b46c0bff  2026-12-13T22:41:07-03:00  forma/difusivo.md
383984825e5ca43d3e5ca4da5d3762e22b114afa64cd098cc52a5dd89a4aecfd  2026-12-13T23:32:23-03:00  forma/aristas.md
d9eb4e8520842e303bfc252b1388734eafbe1e9fe75d877deb9e0e3e0d0aee14  2026-12-13T22:51:55-03:00  forma/inmovilidad.md
9231750ee7d73043ff62938988832ed5a3cca5387b94d1c0a1b041457dff0339  2026-12-13T22:03:04-03:00  forma/acoplar.md
b446e9e3d39d2012491280be639caa6d2f20b9c3c616066a11960cbba2efc035  2026-12-13T22:33:09-03:00  forma/testigos.md
2c96e1099ba387f0c46b1798f8830d39836314a72f6396530c3970c7e9bb1d37  2026-12-13T22:01:27-03:00  forma/momentos_tiempo.md
9b14d01745efaf160e316900a519a95332824ce62c3bc7beb650952fcd9577d5  2026-12-13T23:31:07-03:00  forma/dos_bloques.md
4bc97e36d6e365bb1bf5bb04a7de0496d63acd34a09d672db325e6b142075ed9  2026-12-13T21:46:53-03:00  forma/encaje.md
58f2933b423c6d1c17bf0eeb16e83f94405b75bcd56a36d20a6903e904711ba6  2026-12-13T21:08:04-03:00  anticoncentracion.md
ac834cc15cdfcb10ec8a0f3b5bb040213bcfa8f755574729e61d9af975c4644c  2026-12-13T17:51:49-03:00  coalescencia.md
35d6bba2b043e06408a6b5fc590326d4cfa1149f1110e50f8a10a9159b3eeae0  2026-12-13T18:17:43-03:00  estabilidad.md
02375be77a99a038a9b26691e664e4e3d8ee8c1970316acfe8ab010435e0d1e3  2026-12-13T18:20:18-03:00  coronas.md
686a39c4fa109101f568cfa24f61b70cbf1e04736de2b507241f01e0590dcbae  2026-12-13T18:22:14-03:00  relleno.md
715753f6115f66fe34e9d1676ebf77a70601ea5097726c2292e61dd6819279ff  2026-12-13T19:05:51-03:00  cambio_destino.md
f986a7d9d3040a0a5af5d4c240d511e69f9d533ec599e9b72ed8d5cc21f9f67a  2026-12-13T18:35:44-03:00  inversa.md
a3ccb369c6856656298500c311a4965466eab4223bc143a11019999fd1f633d8  2026-12-13T18:33:24-03:00  premios_locales.md
a41c23d1742e0d8f30df1812ac1ddfebb615204e0df4c19d10e23ba94864eba7  2026-12-13T21:08:04-03:00  datos_exteriores.md
ee0986baa84dfd514e3db40a563b6f0be0ce5b49e33a4a872966f28568e90f43  2026-12-13T18:46:39-03:00  empalme.md
71c91f66dd9764711b9548851893b18782a3fb1e150501ee3291a6933839c866  2026-12-13T21:14:46-03:00  comparacion.md
c276975949f18464f802f0ef25b7f60dabb817973ef171552666779e276a03ef  2026-12-13T17:13:15-03:00  contactos.md
af3225e8304f70d6c41e2135546529ac3f1c36e9e7112617f5e98d95a18007b4  2026-12-13T18:14:55-03:00  palabra_marcada.md
b3ac47a03679aea5828bd30ac590299597c2117776cc2cfbc630349a2ff5e1ce  2026-12-13T18:54:20-03:00  tasa.md
ae9b6d301cbbb3ebb554625940809be373de2e1413edcc8da52d9edd04171587  2026-12-13T16:08:41-03:00  ../prediccion_bit.md
7aee037f6303ef625d33f477aef0583e097a15064e3c36035fb7d0b648c66991  2026-12-13T16:11:21-03:00  ../prueba_objetivo.md
0ee03802ef56c913eb9dccceeb131bc878d53747e5b022954ef9f3be946dd197  2026-12-12T18:36:08-03:00  ../../notas/A/OSBD_integrabilidad_bulk.md
32fc65cfb5f974f84819db9939c1e4a0045d770eaff62bf6606663b95c120090  2026-12-12T18:36:08-03:00  ../../notas/D/OSBD_obstruccion_CPo.md
```
