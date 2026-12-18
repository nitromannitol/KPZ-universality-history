# III.101 · Segunda lectura de la apertura de intervalos y del perfil browniano

**Dictamen.** Verifico N144, líneas 11–111, y N145, líneas 4–49, con las premisas anteriores tomadas en sus alcances. La tasa $C_A\exp(-d_A L_n)$, $L_n=(\log(2+n))^{1/5}$, sobrevive en cada compacto espacial y para la varianza por sitio. No encontré un uso de (CU), de (IB) ni de la existencia previa de la varianza límite. Esta lectura verifica la deducción desde III.100, sin volver a demostrar el empalme ni el acoplamiento de celdas. Para la tasa de listas hace falta el lema intermedio (Etiqueta-inicial) y la construcción de (Test-exterior). N144, línea 32, efectivamente vuelve a esos pasos. La segunda cota de (Comparar) en su enunciado aislado sólo admite una cantidad fija de argumentos.

Trabajo para $r$ determinista en un compacto $K$ interior, $c=v'(r)$, $j=v(r)$. Por N030, líneas 198–204, $c$ tiene piso positivo en $K$. Las constantes de abajo admiten dependencia en $K$ y en el radio espacial fijo $A$. Las alturas son de equilibrio ordinario $\mu_r$ a tiempo determinista, con $\eta_i=h_{i-1}-h_i$. El ancla puede elegirse antes de toda operación que se compare. $\lambda$ integra el fondo de relojes ordinario, cuenta filas y usa Lebesgue en $u<0$. Para $a<b$, $D=b-a$, escribo $\nu_D$ por la ley trasladada $I_{ab}\,d\lambda/M_D$ de ambiente con punto. N059, líneas 3–18, 75–106, y N111, líneas 3–17, dan $Z_*=B_{ab}/(2I_{ab})\in[0,1]$ en esa ley, $\mathbb E_{\nu_D}Z_*=j/(2M_D)$ y $j/2\le M_D\le C$. Ninguna altura se muestrea en una marca real elegida por su actividad.

## 1. Aumentar la longitud de la lista

En N144, líneas 11–21, la primera cota de N141, líneas 3–12, con $n=2^k$, $n'=2^{k+1}$, da un mayorante sumable $C e^{-d k^{1/5}}$. La cola desde $k_0$ se acota sacando $e^{-d k_0^{1/5}/2}$ y sumando el resto. Una última comparación al entero intermedio da $M_\infty$ con error $C e^{-d'L_n}$ uniforme, tras cambiar de base de logaritmo. Se define $\chi=2M_\infty/c\in[j/c,C_K]$.

**Prueba adversa para N144, líneas 23–37.** Tomé $D$ tan pequeño como $n^{4/5}$, filas hasta distancia $C_A n$ y multiplicidad arbitraria en cada fila. El radio en unidades de $D$ puede divergir y las multiplicidades pueden exceder toda potencia. Para $n$ grande, $C_A n\le D^2$. Reunir las repeticiones suma sus costos Lipschitz y permite añadir $a,b$ con costo cero si faltan. El suceso a controlar se pide para todas las filas distintas en $[-D^2,D^2]$ tras trasladar $a$ a cero.

Uso N143, líneas 12–27, a escala $D$ y N148, líneas 38–43, 75–80. Para $N=\log_2 D$, el índice inicial es $\lfloor 2N/5\rfloor$ y $4S=O_K(D^{2/5})$ por N129, líneas 3–14. N068, líneas 31–45, y N111, líneas 55–71, permiten reducir a $D\le-u\le D^{A'}$, $|i-cu|\le D^{3/2}$, $A'>1+1/(2\theta)$, fuera de probabilidad marcada $C e^{-d\sqrt{\log D}}$. Las celdas posibles son una lista determinista polinómica. En cada una los cortes son $t_\pm=t_C\pm2S$, con $t_+<0$ y $[u-1,u]\subset(t_-,t_+)$ para puntos de la celda.

En ley ordinaria el alcance de los conos hasta $t_+$ se cubre con filas de módulo $\le D^{A'+2}$ salvo fallo menor que toda potencia inversa, por la cola de Poisson y unión sobre celdas y destinos. Los aumentos sin centrar en esas filas entre cortes tienen norma de orden $h$ a lo sumo $C_h D^{2/5}$ por N033, líneas 51–55, y $j$ acotado. Superar $D^{9/20}$ cuesta $C_h D^{-h/20}$ por fila y celda. Se elige $h$ fijo después de contar la unión polinómica. El fallo pertinente en la celda marcada implica el fallo de alguna celda de la lista tras las operaciones de N141, líneas 74–79. El cono posterior no cambia y en los aumentos quedan fijas las alturas iniciales mientras las finales sólo pueden subir. Se usa la misma ancla anterior. Con corte $\lceil N\rceil$, el costo marcado adicional es $O(e^{-dN})$. No se exige que el punto siga localizado en la llegada.

Omitir todos los relojes entre los cortes da una prueba $\widehat F$ medible en el dato exterior inicial, con $\|\widehat F\|_\infty\le\|F\|_\infty$, poniendo cero fuera de la lista de celdas. La causalidad de las diferencias al corte inferior y la invariancia aditiva bastan para leerla. En el éxito, al propagar por máximos desde $t_+$, el error de cada altura consultada es $\le D^{9/20}$. Por tanto
$$
 |\operatorname{Cov}_{\nu_D}(Z_*,F)|
 \le \|F\|_\infty\,\mathbb E_{\nu_D}|g_{j_0}-j/(2M_D)|
       +\mathbb E_{\nu_D}|F-\widehat F|
 \le C\|F\|_\infty e^{-dL_D}+D^{9/20}\sum_z L_z.
$$
La identidad de regreso es
$$
 j(\mathbb E_{\nu_D} F-\mathbb E F)
 =\int B_{ab}F\,d\lambda-j\mathbb E F
        -2M_D\operatorname{Cov}_{\nu_D}(Z_*,F).
$$
(Unidad) cuesta $C\sum_z L_z$. Su retiro al pasado se hace a lista fija y después se usa la desigualdad obtenida, independiente del tamaño. Multiplicando por $M_D/j$, agregando el cambio de masa y usando $L_D\ge d' L_n$ y $(1+D^{9/20})/\sqrt n\le C_A n^{-1/20}$, sale (Lista-perfil). Para tamaños acotados basta (Masas). No se requieren pruebas aleatorias elegidas según el fondo.

## 2. Signo, ventanas superpuestas y dimensión

N086, líneas 34–47 y 65–89, admite centros repetidos. Para $i\in J$ y $A_i=(a_i,a_i+\ell]\cap\mathbb Z$,
$$
 \Delta Q_i=-\frac{Y(A_i+1)}{\ell\sqrt n},\qquad
 \|\Delta Q_i\|_2\le C(\ell n)^{-1/2},\qquad
 \|n\Delta Q_i-T_i\|_1\le C\sqrt n/\ell.
$$
La primera igualdad telescopa las dos alturas de borde y la última cota sólo paga dos gradientes. Con N055, líneas 3–9, el Taylor multiplicado por $cn$ cuesta $CD_G/\ell$ en segundo orden, incluso si las ventanas coinciden. En (Campo-finito) tomo $\phi=\partial_iG$, aún invariante. Para cada uno de los tres costos $C_e$, $e=0,1,2$, se cumple $\sum_{i\in J}C_e(\partial_iG)\le D_G$. El signo de $\mathcal A_{ij}$ es el de $z-u$ en cada sumando porque el flujo al insertar en $u$ lleva $\operatorname{sgn}(u-z)$ y $T_i$ lleva el signo menos.

Para la función $F=\partial_{ij}G(Q)$, la suma de costos es a lo sumo
$$
 \sum_z\sum_h \frac{\mathbf1_{\{z\in A_h\}}}{\ell\sqrt n}
             \|\partial_{ijh}G\|_\infty
       =n^{-1/2}\sum_h\|\partial_{ijh}G\|_\infty .
$$
Todas las filas caben en un radio $C_A n$ de la menor fila del par. Para las parejas a distancia menor que $n^{4/5}$, a cada $u$ le tocan a lo sumo $2\lceil n^{4/5}\rceil+1$ valores de $z$, incluyendo la diagonal de peso cero. Su contribución al error de sustitución se acota por $C n^{4/5}\ell^{-1}\|\partial_{ij}G\|_\infty$ usando (Masas) y $M_\infty\le C$. Para las restantes la cota anterior con (Lista-perfil) paga las derivadas segundas y terceras. Sumar en $i,j$ consume a lo sumo el costo ya contenido en $D_G$.

Así en N144, líneas 41–80, todos los errores ajenos a la tasa de contactos son $O(D_G n^{-\gamma})$ con
$$
 \gamma=\min\big\{\delta-4/5,\ \delta(1-\Theta)-1/2,\
             \delta(1/2-\Theta-\epsilon),\ 1/2\big\}>0.
$$
Los redondeos se absorben en constantes. La elección de $\delta,\epsilon$ vale en todo $K$ por N068, líneas 37–45, incluso cuando $\Theta$ está muy cerca de $1/2$.

## 3. Abrir todos los intervalos

En N144, líneas 84–100, $\sum_{i,j\in J}s_{ij}\partial_{ij}G=0$ por simetría de las segundas derivadas. Con hueco $\ge\ell$ la primera fila de la primera ventana derecha es estrictamente mayor que la última de la izquierda, incluso en igualdad. Entonces
$$
 -\sum_{i\in J,j\notin J}\partial_{ij}G
   =\sum_{i,j\in J}\partial_{ij}G=\partial_J^2 G.
$$
Para dos posiciones y $G(x)=f(x_2-x_1)$ queda $+f''$, comprobando el signo. El coeficiente tras dividir por $cn$ es $M_\infty/(cn)=\chi/(2n)$. Una sola normal común al sufijo reproduce el término, con resto $\le C n^{-3/2}D_G$ por su tercer momento absoluto. En los huecos cortos se paga $C D_G/n$ usando $|s_{ij}|\le1$.

Sean $a^0,\ldots,a^p$ los estados ordenados de N144, línea 102, y $J_k$ el sufijo movido al paso $k$. Tomo $G_p=G$ y $G_{k-1}=\mathcal T_{J_k}G_k$. Cada $G_k$ es determinista e invariante y satisface $D_{G_k}\le D_G$. La suma de
$\mathbb E G_k(Q(a^k))-\mathbb E G_{k-1}(Q(a^{k-1}))$
telescopa. El número de pasos es exactamente $a_m-a_1\le 2(A+1)n$ y los de hueco corto suman $\sum_{i<m}\min(\ell,a_{i+1}-a_i)\le(m-1)\ell$. Resulta el costo $C_A D_G(e^{-d_A L_n}+m\ell/n)$. Aun si todos los huecos son cortos la cota vale, aunque puede no ser pequeña para listas arbitrarias.

El estado inicial común desaparece por invariancia. Cada diferencia sucesiva del vector gaussiano recibe exclusivamente las normales del hueco correspondiente, con varianza total $\chi(a_{i+1}-a_i)/n$. Estos grupos son independientes. Es la ley de las diferencias ordenadas de un browniano bilateral, también para una pareja que cruce cero y para repeticiones. Restar el valor del nodo cero recupera las ramas independientes. No se afirma independencia de los desplazamientos originales de OSBD.

## 4. Malla, varianza y pendientes móviles

En N145, líneas 4–20, puede usarse paso entero $\lfloor n/P\rfloor$ a cada lado de cero hasta cubrir $[-A,A]$. Para $n$ grande es al menos $n/(2P)$ y ambos extremos quedan en el compacto ampliado. El máximo de incrementos diádicos de paso $2^{-k}$ cuesta en primera norma $\le C_A 2^{k/8-k/2}$ en ambas leyes por N055, líneas 63–68, y por momentos gaussianos. Al multiplicar por $2^{k/4}$ queda una serie geométrica de razón $2^{-1/8}$, dando el costo $C_A P^{-1/4}$ al interpolar. El test anclado tiene constante a lo sumo dos en supremo. Pasar de la altura de un nodo a su media cuesta $\le C\ell^{-1}\sum_{k=1}^\ell\sqrt{k/n}\le C\sqrt{\ell/n}$ en primera norma.

Suavizar en las $m$ coordenadas a desviación $P^{-2}$ cuesta $C mP^{-2}$ en cada ley. Cada derivada de orden $e\le3$ de la densidad tiene norma integral $\le C_e P^{2e}$ por factorización, aun derivando repetidamente la misma coordenada. Así $D_G\le 1+C\sum_{e=1}^3 m^e P^{2e}\le C_A P^9$. El costo completo es
$$
 C_A\left(P^{-1/4}+P\sqrt{\ell/n}+P^{-1}
             +P^9 e^{-d_A L_n}+P^{10}\ell/n\right).
$$
Con $P=\lceil e^{\omega L_n}\rceil$, $9\omega<d_A/2$, ambos términos con $\ell/n$ decaen más rápido que cualquier potencia inversa de $P$, ya que $\delta<1$ es fijo. Se obtiene (Perfil-normal), con un exponente positivo común sobre $K$.

En N145, líneas 24–40, uso $A=1$. El valor $B_n^r(1)=-(S_n-nr)/\sqrt n$ está centrado. El test del cuadrado truncado en $U^2$ tiene constante $2U\le U^2$ para $U\ge2$. Las cuartas normas son uniformes y el retiro cuesta $C U^{-2}$. Con $U=2e^{dL_n/4}$ queda $O(e^{-dL_n/2})$ para la varianza por sitio. Esto identifica la constante ya definida por los contactos.

Por N019, líneas 18–28, el acoplamiento ordenado de dos precios existe y $\|S_n^r-S_n^s\|_1=n|r-s|$. La diferencia de las variables centradas y normalizadas tiene primera norma $\le2\sqrt n|r-s|$ y cuarta norma acotada. La interpolación a segunda norma usa peso $1/3$ en la primera. Al factorizar la diferencia de cuadrados y aplicar Cauchy–Schwarz se conserva ese exponente. Con $\Delta=|r-s|\in(0,1]$ y $n=\lceil\Delta^{-1}\rceil$ el costo es $O(\Delta^{1/6})$, absorbido en el módulo enunciado. El resto de pares usa acotación de $\chi$.

Por N055, líneas 63–68, hay ajuste en $C_{\rm loc}$. La continuidad de $\chi$ y la identificación en cada compacto dan N145, líneas 42–49, para toda sucesión determinista $r_n\to r$ interior. El error cuantitativo a tamaño $n$ compara con $\chi(r_n)$. Comparar con $\chi(r)$ requiere añadir el módulo según $|r_n-r|$. El paso de momentos de funcionales continuos con crecimiento polinómico en el supremo de un compacto usa (Difusivo) a orden mayor que el crecimiento pedido, trasladando los incrementos para cubrir el semieje negativo. No se deduce convergencia conjunta del proceso indexado por precios.

## 5. Comprobación independiente si sólo se conserva el enunciado de (Comparar)

Hay una vía cualitativa que evita (Lista-perfil). Fijar $m$ y $D_G$ acotados y cortar los pasos con hueco menor que $2\rho n$, $\rho>0$ fijo. Cuestan $O_A(m D_G\rho)$ por (Campo-finito) y (Masas), sin factorizar. En los demás, tras cancelar exactamente las parejas internas, todas las parejas cruzadas tienen distancia $\ge\rho n$ para $n$ grande. En la prueba $\partial_{ij}G(Q)$ se pueden sustituir las medias por los valores puntuales del perfil a costo $o(1)$ uniforme en cada integral de contacto antes de dividir por $cn$. En efecto la diferencia absoluta, dividida por $1+2D_G$, es un funcional Lipschitz del perfil con constante uniforme a $A,m,D_G$ fijos en la métrica de N059, líneas 117–123, porque sólo consulta un compacto fijo. Su media ordinaria tiende a cero por (Difusivo). En (Perfil-directo) se fija el corte, se envía primero $n$ a infinito y luego el corte a infinito. El test puntual utiliza sólo $m$ diferencias a un ancla y a escala de la pareja tiene radio y normalización comparables con constantes según $\rho,A$. Se aplica ahora literalmente N141, líneas 3–12. Al sumar, enviar $n$ a infinito y luego $\rho$ a cero, resulta (Lista-normal) cualitativamente. Los mismos argumentos con malla y suavizado fijos y después refinados dan (IB) cualitativa y, por uniformidad y truncación, convergencia localmente uniforme de la varianza. Su límite es continuo por la comparación a $n$ fijo. Esta ruta por sí sola no proporciona la tasa solicitada.

## Contraste y versiones

Reconstruí las estimaciones antes del contraste. V149, líneas 1–99, y V003, líneas 193–214, tratan tasas en potencias inversas de logaritmo. La malla mayor de N145 exige la cuenta explícita $P^9,P^{10}$ anterior. N146, líneas 3–10, delimita la clase fija de (Comparar). Mientras hacía esta lectura N142 se archivó como N147 y apareció N148. El único cambio en la línea 52 justifica la continuidad absoluta en los índices visitados. Se mantienen tanto (Etiqueta-inicial) como sus constantes y el uso aquí verificado.

Revisión del 2026-12-14T22:35:09-03:00 en America/Santiago. Fechas locales de modificación y SHA-256 contrastados con los archivos y VERSIONES.tsv. N147 conserva el texto leído como N142.

```text
N144  avances/auditoria_kpz/prueba/52_abrir.md  2026-12-14T22:30:17-03:00  da6a27a6cc74151042307a23432ba12936991b6364111b8417c4a0317c387cc3
N145  avances/auditoria_kpz/prueba/53_browniano.md  2026-12-14T22:30:50-03:00  b9b1539a47cf693ca2bb6f982d06dbbce9c5837c897bced17a2c7fa75c81dc47
N141  avances/auditoria_kpz/prueba/49_masas.md  2026-12-14T22:24:46-03:00  4b9bcdcc6c613f54b101b03b781770b6de39805a38b8e9c1236970bdb6b88fca
N142/N147  avances/auditoria_kpz/revisadas/50_acoplar_v1.md  2026-12-14T22:25:27-03:00  09bd61275e84ed8af6f6b5d747e9b28f94fde9ae1d0ea458a1dc7b24d88c12f8
N148  avances/auditoria_kpz/prueba/50_acoplar.md  2026-12-14T22:32:02-03:00  c89f0de35a31b25245aa13ee64848c0eb4e25995be6c50963f5717b42ab88af7
N143  avances/auditoria_kpz/prueba/51_factorizar.md  2026-12-14T22:26:10-03:00  f89b4836e4b2742a46b23006268fffa1c1f0915b05d5ab1b6e7d0deebc1fd90b
N019  avances/auditoria_kpz/prueba/03_equilibrio.md  2026-12-14T18:43:54-03:00  cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03
N030  avances/auditoria_kpz/prueba/06_velocidad.md  2026-12-14T18:54:04-03:00  854da77aad4e8c0db2a4fd0667c81f957ff320fa7e63e6fe49118dcb74d82012
N033  avances/auditoria_kpz/prueba/08_umbral.md  2026-12-14T19:01:49-03:00  9b95059957277a425ac265e4c5ca046486538a09b0df3f8a8e0d1900ec8fa359
N055  avances/auditoria_kpz/prueba/16_difusivo.md  2026-12-14T19:30:53-03:00  035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149
N059  avances/auditoria_kpz/prueba/17_contactos.md  2026-12-14T20:30:07-03:00  054ba929901b8b99ba560fffbe71605fc5541855076bca62d39083f1ab1e61c6
N068  avances/auditoria_kpz/prueba/22_escalas.md  2026-12-14T20:46:50-03:00  c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae
N086  avances/auditoria_kpz/prueba/29_ventanas.md  2026-12-14T21:08:21-03:00  d862fd27913b5f9c2ee6c4e200e4b464d3a3348791b3f7c16da050c59769bbed
N111  avances/auditoria_kpz/prueba/34_palabra.md  2026-12-14T21:41:55-03:00  ae3358b0a97c75edf0c7a815fdba0e7e4ac4c8f4e7148f9770f6d8bb6cf92db6
N129  avances/auditoria_kpz/prueba/44_datos.md  2026-12-14T22:08:29-03:00  c91e178c0ed9616e529f684cc056022407d3905c5e1a9c9f12fa89366daa4607
N146  avances/auditoria_kpz/lecturas/parada.md  2026-12-14T22:31:23-03:00  031c7d588cc22c4feef78e7046798d534617eeb9fa10926c6a9577848860b06e
V149  avances/objetivo_2/forma/browniano.md  2026-12-13T23:32:23-03:00  344ed0f16f3154e187ba072526a048b940792a816bf4791feeb130a16e19d938
V228  avances/objetivo_2/manuscrito_forma.md  2026-12-13T23:42:17-03:00  1c082de9ff1a19bb011ab1efa2c56108ce753ea5415acd5c0c62106c65533c25
V003  CONSOLIDADO_DENSIDAD_FIJA/control/forma.md  2026-12-14T17:19:15-03:00  ccadfc8c44ba228af0475fd7231001cfd19b8e5b9beabaaef385eecb286b078d
V002  CONSOLIDADO_DENSIDAD_FIJA/control/equilibrio.md  2026-12-14T17:20:07-03:00  edcb723099e1a33349a00d6872d73fecdcfe1bbdd8d4abf27e2c97d99d1f59e7
```
