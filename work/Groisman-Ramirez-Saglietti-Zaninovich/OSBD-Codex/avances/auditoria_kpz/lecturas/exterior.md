# Segunda lectura de III.98 · Datos exteriores para el empalme

**Dictamen del 14 de diciembre de 2026, Santiago.** Verifiqué [N129](../prueba/44_datos.md) como implicación de N068, N073, N111, N122, N125 y del enunciado (Cambio-destino) de N126 con cierre en N128. No hallé una brecha en la implicación ni uso de (CU). Concedí esas premisas en sus alcances respectivos. No audité aquí la recuperación de N128, la parte determinista de III.99 ni la transición marcada de III.100. Reconstruí la prueba antes de contrastarla con los dictámenes de la edición.

Fijo un precio determinista $r$ de un compacto interior, $0<c_-\le c=v'(r)\le c_+<1$. Las cotas son uniformes en ese compacto, incluso para sucesiones deterministas de precios. Las afirmaciones casi seguras simultáneas sobre las mallas son para cada precio fijo. Los máximos de premios usan $H=-\infty$ sin acceso. El ajuste por momentos de $H^+$, con el cambio antes del centrado, sólo se usa pagando por separado la falta de acceso. En los déficits uso $h_i(t)+ri-v(r)t$ y premios con el mismo centrado. Denoto por $\mathbb P$ la ley estacionaria ordinaria bilateral y por $\nu_n$ la ley con densidad $I_{0n}/M_n$ respecto de $\mathbb P$ por conteo en fila y Lebesgue en tiempo negativo (N111, líneas 3–13).

## 1. Geometría y presupuesto de centros

**N129, líneas 3–32.** Sean $j,j-k$ en el rango de trabajo. Dos centros a índice fijo difieren en tiempo por $mS$ y en transversal por $l d_j$. La traslación física en filas vale $m2^j+l d_j\in\mathbb Z$. Preserva las subdivisiones, pues $S/S'=2^k$ y $d_j/d_{j-k}$ es entero por monotonía de $R_t$ y redondeo diádico. El sitio de coordenada cero en un corte $s=0,\pm2$ suma dos semimúltiplos de enteros pares. Para cada fila, las fronteras temporales e inclinadas dan un conjunto finito de horas por recinto, de medida nula. Esto usa $c>0$.

La cota de (Reloj) con su constante inferior por sí sola podría dar un cociente menor que uno al duplicar el tiempo. Para $B_{2t}/B_t=1+e$, $0<e<1$, tomo $h=1/B_{2t}$. Cada nuevo intervalo de longitud $eh$ tiene centro $z$ a distancia $\le3h/2$ de $r$. Por N068, líneas 5–25, su masa es $\le C e^\alpha w_h(z)\le C' e^\alpha w_h(r)$. La identidad del reloj da
$$
 2=(1+e)^2w_{(1+e)h}(r)/w_h(r)\le (1+e)^2(1+2C'e^\alpha).
$$
Esto fuerza $R_{2t}/R_t\ge1+d_0$ para $t$ grande, uniformemente. En un paso el corrimiento transversal del centro es $\le d_j/2$ y el temporal $\le S/2$. Basta $W\ge(1+d_0)/(2d_0)$ para absorber el corrimiento espacial. Si se repite el ancho el corrimiento espacial es cero y sigue habiendo dos mitades temporales. En $k$ pasos hay exactamente $2^k d_j/d_{j-k}\le 2C^2 2^{k(1+2\Theta)}$ celdas. Sólo las inclusiones a lo largo de una descendencia implican la inclusión inversa de las informaciones exteriores. No usé independencia entre recintos vecinos.

**N129, líneas 43–48 y 68–74.** Sea $(i,u)$ la separación ordinaria, con $i$ la fila inferior. N126, líneas 20–45, permite usar (Volumen) y (Cambio-destino) a $a=1/4,b=1/2$. En particular $|u|\ge d n^{1/(2\Theta)-\epsilon/2}\gg S$ uniformemente y $(i,u_0)$, $u_0=\lfloor u\rfloor$, está en una lista determinista de tamaño polinómico. Fijo **un** centro de esa lista para cada cálculo, sin condicionar en que sea el elegido. Para la fila $i$ en $[u_0,u_0+2]$ hay a lo sumo dos intervalos temporales y dos transversales por índice para $n$ grande. Basta una unión sobre sus combinaciones posibles, incluso en una esquina. Se prueba el requisito para todas las candidatas a la vez en los índices buenos de ese centro.

El corte $t_2=t_C+2S$ cumple $t_2-u\ge3S/2-1\ge2^j$. El intervalo $[t_2,t_3]$ queda en el futuro de $u_0$ a distancias entre $S$ y $4S$ para $n$ grande, y $t_2+2S<0$. Por (Reloj), $B_{2^j}/B_S\ge C^{-1}c_-^\Theta$. Por tanto $D(t_2)\ge d_*B_S$ en los índices de éxito de (Cambio-destino). $D$ puede valer infinito hasta comprobar los accesos.

## 2. Qué se puede guardar de la prueba de puertos

**N129, líneas 36–41 y 51–83.** N122, líneas 5–20 y 93–110, se aplica en $J=j+k_0$ con $k_0$ fijo suficiente. El corrimiento del eje es $\le R/2+2$, y $B_{2^J},R_{2^J}$ son comparables a $B,R$. Las dos ramas empiezan en $i,i+1$ a la salida de la separación y tienen déficit cero. Esto da un compacto $K$ que contiene al cero y las posiciones de ambas en $2,3$ con margen dos. Denoto por $h_s$ la altura centrada con ancla común dividida por $B$. Elijo en $[2,3]$ un ensayo sobre $K$ de acceso simultáneo y cota absoluta de los puentes por N073, líneas 12–29 y 56. Sus relojes están en una ventana lateral de razones fijas respecto de $u_0$. Sólo hace falta que $S$ sea suficientemente grande tras fijar las constantes.

Para un destino $e\in\{0,n\}$ uso $F_e$ para su altura con esa ancla y $P_e^0$ para su precio desde el corte $2$ antes de normalizar en cero. Si $z_e$ es la posición de su rama en $3$, entonces
$$
 0\le F_e-h_2(x)-P_e^0(x)
 \le h_3(z_e)-h_2(x)-U_{2,3}(x,z_e)\le C,\qquad x\in K.
$$
Esto prueba los accesos faltantes y $|F_e-P_e^0(0)|\le C'$. En todo sitio el máximo impone el techo $P_e(x)=P_e^0(x)-P_e^0(0)\le C'-h_2(x)$. La entrada $f=h_{-2}-h_{-2}(0)$ tiene la cota requerida por (Entorno). Cada camino entre cortes con datos normalizados da a lo sumo $F_e-P_e^0(0)-h_{-2}(0)$. De esta última cota sólo se guarda la restricción a quienes evitan $U_C$ por ambas caras de cada salto.

Es esencial esa restricción. Manteniendo el exterior con acceso desde el ancla superior, se puede realizar dentro del recinto una escalera desde la fila de $x=0$ en $-2$ hasta la de $x=0$ en $2$, con $4\cdot 2^j$ saltos y desvío transversal físico a lo sumo dos. Basta ubicar cada avance cerca del tiempo en que la recta central cruza la semifila correspondiente. Durante una permanencia interior se pueden imponer tantos cobros adicionales como se quiera. Cada lista finita admite pequeñas ventanas disjuntas con probabilidad positiva. Con $f(0)=P_e(0)=0$ los valores normalizados de esos caminos carecen de cota superior fija al variar el relleno. El máximo irrestricto de la realización de partida no es un dato transportable.

Para $X,Y$ en el corte $2$, las igualdades para sus destinos propios dan exactamente
$$
 (P-Q)(X)-(P-Q)(Y)
 =D(t_2)/B + F_n-h_2(X)-Q^0(X)\ge d_*.
$$
El déficit de todo óptimo desde $K$ está acotado por $C$ en unidades de $B$. Por aditividad lo está su tramo hasta $3$. (Camino-caja) da un compacto determinista $K'$ común de llegadas. Para cada destino se maximiza sobre la misma lista de sitios en $K'$ para todos los $x\in K$, conservando $-\infty$ en precios posteriores inaccesibles. El módulo de $U_{2,3}$ se hereda así sin error aun para datos posteriores arbitrarios con acceso. Se ensaya el módulo mediante N073 en la losa $[2,3]$, sin leer los precios posteriores en ese ensayo. El costo de cada ensayo lateral se reduce con las ventanas temporales fijas, como exige N122, líneas 79–90.

Si cada precio oscila $\le d_*/8$ en un radio fijo $\rho$, la diferencia obtenida implica $Y-X>\rho$ por el orden de las ramas. Fijo $d<\min(\rho/2,d_*/2)$ y $D$ antes de $\lambda$. Con un segundo radio $\rho'\le\rho$ para oscilación $\le\min(\lambda,d_*/8)$, tomo paso y $\zeta$ menores que $\rho'/8$ y que $1/8$. El redondeo de cada sitio cuesta espacialmente $\le1/(2R)$, menor que esos márgenes para $n$ grande. Al pasar a la malla se pierden a lo sumo cuatro veces $d_*/8$ en la diferencia. Las listas, la condición existencial de puertos y el techo de caminos evitantes son exteriores. La causalidad de N111, línea 17, se usa para $f$ reanclada, sin guardar $h_2,h_3$, $X,Y$ ni el ancla común.

## 3. Probabilidades ordinarias a exterior fijo

**N129, líneas 86–111.** Para cada celda determinista fijo la versión del núcleo
$$
 K_C(o,A)=\int {\bf1}_A(o,\omega)\,d\mathbb P^{\rm Pois}_{U_C}(\omega).
$$
La condición comprobada es $K_C(o,\text{fondo y enlaces})\ge1-p_0$. La cuenta usa auxiliares $W_k$ de N122, líneas 22–49, con centro entero fijo. En las unidades $T=2^J$ se tiene $\delta=(1+\Delta S)/T=(S/T)\Delta'$, y la oscilación vale $D' R/R_T$. Al convertir a unidades de la celda, el coeficiente del descuento es
$$
 k_*\, (B_T/B)(T/S)^\theta R/R_T
 = k_*(B/B_T)(T/S)^\theta\ge k_1>0 .
$$
El peso espacial y el término positivo sólo cambian por factores fijos. Lo mismo vale para los enlaces, en ambas orientaciones, y las constantes son independientes de $W$.

Para $l=J+2-k\ge1$ pongo $A_{kl}=\{W_k>L_0\,2^{l\theta/16}\}$. Si $K_C(o,A_{kl})\le p_0 2^{-l}$ para todas las coronas correspondientes, basta sumar en $l$. Un fallo cuesta $\le C_m p_0^{-1}L_0^{-m}2^{-l(m\theta/16-1)}$ por dos aplicaciones de Markov. Aunque cambie $C$, el valor de $K_C(o,A_{kl})$ sólo lee la parte exterior de la corona $k$, pues la integración del resto del interior da uno. Esto incluye la porción central de $k=0$. Si $Z_k$ es el mayor $l$ fallido para ese centro o cero, entonces los $Z_k$ son independientes en $k$. A $k,l$ fijos hay un único $j$ y a lo sumo cuatro candidatas. En particular el número de índices malos es $\le\sum_k Z_k$, y para $t>0$ fijo
$$
 \mathbb E e^{t Z_k}\le1+4 C_m p_0^{-1}L_0^{-m}
       \sum_{l\ge1}e^{tl}2^{-l(m\theta/16-1)}.
$$
Se fija $t$ para vencer el costo polinómico de los centros con el presupuesto de excepciones asignado, luego $m$ para que la serie converja y al final $L_0$ grande. Chernoff en $O(N)$ términos y unión sobre centros concluyen. No se requiere una afirmación simultánea para todos los $W$.

**N129, líneas 113–119.** Para una consulta fija de N125, líneas 28–47 y 118, $K_C(o,E)=\mathbb P(E)\ge p>0$. Por tanto
$$
 g_C(o)=K_C(o,E\cap G^c)/\mathbb P(E),\qquad
 \mathbb E_{\mathbb P} g_C\le\pi,\qquad
 \mathbb P(g_C>\sqrt\pi)\le\sqrt\pi .
$$
No aparece el inverso de la pequeña probabilidad $p$ en la última cota. Cada fallo sólo lee la parte exterior de su losa. Para una candidata, si dos opciones tuvieran sendas losas a distancia menor que $\sigma_0 S/3$ de $u_0$, su distancia mutua sería menor que $2\sigma_0 S/3$, imposible. Las losas alejadas de **todas** las candidatas se agrupan por signo de la distancia a $u_0$. Cada grupo por índice tiene costo $\le C_{\rm lista}\sqrt\pi$ y usa sólo una ventana de distancias en $[d'2^j,D'2^j]$ con $d'>0$ fijo. Se aplica N122, líneas 79–90, por separado a cada signo. No se requiere que todas las losas de una opción queden del mismo lado. La lista y la separación temporal se fijan antes de reducir $\pi$ y las duraciones.

## 4. Transferencia y alcance para III.99

**N129, línea 121.** Declaro fallida la condición de datos cuando $t_2\ge0$ o falta un ancla. Para una familia de condiciones exteriores escribo $b_j(o,C)$ para su indicador de fallo. El suceso ordinario que sirve en N111, líneas 38–51, es el de exceder el presupuesto al sumar en $j$ los máximos de $b_j$ sobre las celdas que contienen la fila de la separación entre su época y una unidad después. Este suceso es único para todos los puntos marcados. Los máximos son sobre listas finitas y el carácter semiabierto de las celdas resuelve los cortes de malla.

Sea $(i,v)$ el punto marcado. En la inserción de N111, líneas 23–33, toda letra tiene $|s|\le1/2+1/S$ y $|x|\le w/2+(1+c)/R$ en **cada** recinto de ese punto. La separación de llegada es $(i,u)$ con $u<v<u+1$. Los exteriores y las versiones $K_C$ guardadas se conservan índice a índice. Las relaciones casi seguras de la versión causal se leen en partida y llegada por la absoluta continuidad de la integración marcada y la fórmula de inserción de N111. Así, si fallan demasiados índices en la marca, fallan al menos esos mismos índices en el máximo ordinario. No hace falta saber qué hora $v$ produjo la separación de llegada.

Si el costo ordinario es $O(n^{-\kappa})$, con $l=\lceil a\sqrt{\log n}\rceil$, $\tau=e^{-l}$, el último término de (Palabra) vale a lo sumo $\exp((a^2-\kappa+o(1))\log n)$ salvo constante. El segundo es $\le C e^{-l/4}$ pues $(\log(2+l))^{100}=o(l)$. Tomar $a^2<\kappa$ da el costo marcado $C e^{-d'\sqrt{\log n}}$. La transferencia controla la frecuencia del **valor del núcleo ordinario** en el exterior marcado. La distribución del interior ya observado bajo $\nu_n$ puede estar sesgada por $I_{0n}$. No se aplicó independencia bajo esa ley.

**Uso admisible.** Para $n\le n'\le 2n$ se fijan los mismos parámetros y la misma lista canónica de ensayos en los índices comunes a igual $r$. El presupuesto de ambas leyes se puede expresar en unidades de $N$ reduciendo la tolerancia inicial, pues $N'\le N+1$. La uniformidad en $n'$ no exige una unión simultánea sobre sus $n+1$ valores. Cada exterior admisible ofrece al menos dos de tres opciones, así que el par permite escoger la primera común sólo con esos exteriores.

Para aplicar V165, líneas 48–72, la muestra de referencia se genera con marginal ordinaria **dado el par de exteriores** en cada realización y con región central compartida. Se puede realizar con Poisson fresco común en la parte identificada y fresco independiente en el resto. Las cotas de fallo del fondo se suman. Las elecciones redondeadas posteriores pertenecen a la lista determinista ya verificada. Condicionalmente en el par y en la primera muestra, se vuelven a sortear las losas breves disjuntas con la ley ordinaria, compartiendo enteramente las dos primeras por traslación. En éstas se exige el mismo $E$ en ambas cajas. En las restantes se usa independencia entre cajas. Para $m+2$ losas por caja, la probabilidad de todos los éxitos en esta etapa es al menos
$$
 p^{2m+2}(1-2(m+2)\sqrt\pi).
$$
La potencia cuenta dos requisitos compartidos y $2m$ independientes. La suma de errores se toma dado el éxito de los requisitos locales usando disjunción temporal e identidad del requisito compartido. No se necesita independencia entre los dos fallos de $G$ en una misma losa común. Tampoco se multiplica una cota para dos consultas arbitrarias superpuestas. La primera muestra sólo determina los objetivos y el éxito a comprobar en la segunda.

Como prueba de esfuerzo, dos bits exteriores independientes y justos $A,B$ y el bit común $A\oplus B$ producen marginal justa dado cada exterior separado, pero dado el par la probabilidad de uno es cero o uno. Esto invalida reutilizar sin más la cota de un ensayo común dado cada exterior por separado. El sorteo descrito evita este fallo. Las condiciones de N129 tampoco implican regularidad de la hija seleccionada en el éxito del empalme.

## 5. Contraste y versiones

V158, líneas 17–69, y V137, líneas 21–45 y 60–98, coinciden con los requisitos recuperados. En V137 sólo usé como referencia el tipo de condición, sin trasladar sus potencias bajo (CU). El orden de los sorteos y de la lista finita concuerda con V138, líneas 84–98, 109–117 y 161–165, y V165, líneas 59–72. Después de reconstruir el argumento cotejé V003, líneas 177–179, y V002, líneas 141–143. Para el uso posterior dejo explícita la ley ordinaria dado el par, condición de N125, línea 118.

Fechas locales de modificación y SHA-256 calculados sobre los archivos y cotejados con [VERSIONES.tsv](../VERSIONES.tsv).

| Fuente | Fecha | SHA-256 |
|---|---|---|
| [N129](../../../avances/auditoria_kpz/prueba/44_datos.md) | 2026-12-14T22:08:29-03:00 | `c91e178c0ed9616e529f684cc056022407d3905c5e1a9c9f12fa89366daa4607` |
| [N068](../../../avances/auditoria_kpz/prueba/22_escalas.md) | 2026-12-14T20:46:50-03:00 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| [N073](../../../avances/auditoria_kpz/prueba/26_cuatro.md) | 2026-12-14T20:54:22-03:00 | `cd5d885f26906a7bf1aa6659ee579f0eb629d1415311efb979aa13da627069a9` |
| [N111](../../../avances/auditoria_kpz/prueba/34_palabra.md) | 2026-12-14T21:41:55-03:00 | `ae3358b0a97c75edf0c7a815fdba0e7e4ac4c8f4e7148f9770f6d8bb6cf92db6` |
| [N122](../../../avances/auditoria_kpz/prueba/41_coronas.md) | 2026-12-14T21:57:42-03:00 | `37a6de390ae7ee37c49e9c7d2c7df5a1673fec30e78b76f1d8339e291fa72d2f` |
| [N125](../../../avances/auditoria_kpz/prueba/39_premios.md) | 2026-12-14T21:58:39-03:00 | `9fd6dc7502382f2aef056436c35d594eb9e71b94fb06e3d3294b36aac0695862` |
| [N126](../../../avances/auditoria_kpz/prueba/42_cambio.md) | 2026-12-14T22:00:49-03:00 | `bef77e2c584dccfe4cd70768bba648f88320604b7739cf534d52c0b7cf3aaf2f` |
| [N128](../../../avances/auditoria_kpz/prueba/43_recuperar.md) | 2026-12-14T22:04:55-03:00 | `7c0974aa6037936780e10124a2ed88c67db18ee6dfd209f14cc50216302b6384` |
| [V158](../../../avances/objetivo_2/forma/datos.md) | 2026-12-13T23:18:14-03:00 | `65c9dce21ba3c3c408cc331a5bda09c38c0f8649fefaadab363462e49cf644f8` |
| [V137](../../../avances/objetivo_2/datos_exteriores.md) | 2026-12-13T21:08:04-03:00 | `a41c23d1742e0d8f30df1812ac1ddfebb615204e0df4c19d10e23ba94864eba7` |
| [V165](../../../avances/objetivo_2/forma/empalme.md) | 2026-12-13T23:19:59-03:00 | `717e672781d807be286d75e30be9f2cc15319a97cc07a3e5b6e4748e92ccab57` |
| [V138](../../../avances/objetivo_2/empalme.md) | 2026-12-13T18:46:39-03:00 | `ee0986baa84dfd514e3db40a563b6f0be0ce5b49e33a4a872966f28568e90f43` |
| [V003](../../../CONSOLIDADO_DENSIDAD_FIJA/control/forma.md) | 2026-12-14T17:19:15-03:00 | `ccadfc8c44ba228af0475fd7231001cfd19b8e5b9beabaaef385eecb286b078d` |
| [V002](../../../CONSOLIDADO_DENSIDAD_FIJA/control/equilibrio.md) | 2026-12-14T17:20:07-03:00 | `edcb723099e1a33349a00d6872d73fecdcfe1bbdd8d4abf27e2c97d99d1f59e7` |
