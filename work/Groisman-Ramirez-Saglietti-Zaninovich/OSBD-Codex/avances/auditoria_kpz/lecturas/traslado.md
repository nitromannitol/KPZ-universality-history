# III.100 · Segunda lectura del cambio de tiempos en N137

14 de diciembre de 2026, America/Santiago. Reconstrucción independiente de [49_masas.md](../prueba/49_masas.md), líneas 14–94. Después contrasté con III.100, V228, líneas 4526–4554. **Verifico (Transición-celdas), (Masa-excesiva), (Niveles-evento) y (Hija-marcada)** con los insumos previos indicados abajo, sin (CU). Las líneas 3–12 anuncian (Comparar). Su deducción queda fuera de este dictamen.

Fijo un compacto interior de pendientes, $c=v'(r)$ y los índices de N129, líneas 3–32. Las constantes son locales uniformes en $r$. Se considera por separado cada precio determinista. Uso sólo la definición de las dos pruebas de N131, líneas 26–42, sin conceder el empalme. Los premios de camino cuentan siempre los cobros efectivos, incluidas las permanencias, conforme a N017, líneas 5–22.

## 1. Desintegración y versiones medibles

N137, líneas 16–33 y 55–68. La ley de fondo es Poisson bilateral ordinaria $P$ y $\lambda=P\otimes\#\otimes du$ en $u<0$. Las alturas relativas de equilibrio se leen desde los relojes anteriores a un ancla racional y la evolución posterior, por N111, líneas 3–19. Esto permite construir $I=I_{0n}$ conjuntamente en los relojes, la fila y el corte. Los gradientes al límite izquierdo y los premios futuros se obtienen en intervalos finitos por las listas de marcas y agotamiento de las filas. En las integrales de $I$ se pueden omitir los cortes coincidentes con marcas del fondo. Fijo versiones borelianas, con valor cero en las excepciones de construcción.

En cada $C$ tomo literalmente $m_C(o)$ igual a la integral en puntos y relleno ordinario de $U_C$, conservando los relojes exteriores $o$. Así la igualdad de exteriores implica igualdad de esas funciones incluso al cambiar tiempos. Por Tonelli, para toda función positiva del dato de nivel $j$,
$$
 M_n E_{\nu_n} f(G_j)=\sum_C\int f(C,o)m_C(o)\,P_{\mathcal O_C}(do).
$$
En particular sólo pesan datos con $0<m_C<\infty$. Para cada descendiente $D$ separo el relleno de la madre en $U_D$ y $U_C\setminus U_D$, que son disjuntos por construcción. Al partir también el punto por $D$, la integral del primer relleno y del punto da $m_D(o,\omega)$. Dividir por $m_C(o)$ demuestra (Transición-celdas), incluida la normalización por suma e integración. La madre y su exterior se recuperan del dato hijo. Las elecciones de versiones se hacen para una familia numerable a precio fijo.

**Pruebas en todos los subintervalos.** En la losa de una hija y en $|x|\le3$ hay sólo finitas filas y casi seguramente finitas marcas. Se pueden enumerar la fila inicial, la sublista de saltos y las caras de los cortes. A conteos y orden de las marcas y cortes fijos, el número de cobros queda determinado. La condición de banda y los extremos de la posición se comprueban en las puntas y ambas caras de los saltos, por linealidad en los tramos de permanencia. Las pruebas y sus negaciones son combinaciones finitas de desigualdades lineales, estrictas o débiles, en los tiempos, tras distinguir los posibles máximos y mínimos. Se eliminan los dos tiempos de corte comparando cotas inferiores y superiores, y las cuantificaciones universales por complemento. Esto da sucesos borelianos incluso con puntos de corte elegidos tras ver el fondo. Para el enlace se enumeran sólo los candidatos contenidos en $|x|\le2$. Todo se decide con los relojes de $U_C$ si $W\ge3$ y $q$ es pequeño. La extensión empleada para obtener una cota probabilística no forma parte del ensayo.

## 2. Qué cuesta imponer un suceso en la llegada

N137, líneas 74–79. Tomo $\ell\ge2$ entero. Por N036, líneas 19–33 y 53–57, $I>0$ exige $X_0>0$, $d_n>d_0$, y $I\le m_i^2$. N058, líneas 171–186, permite descartar $m_i+K_i>\ell$ al costo integrado $Ce^{-d\ell}$, absorbiendo el cuadrado con parte del exponente. Fijo primero un intervalo acotado de épocas $J\subset(-\infty,0)$ y una única ancla entera anterior a $J-1$.

Con $\epsilon=1/(\ell+1)$ la transformación de N036, líneas 96–111, manda cada época antecesora $t$ en $(u-1,u)$ a
$$
 t'=u-1+(1-\epsilon)(t-u+1).
$$
Un reloj anterior en fila igual o vecina de uno movido, si está en la unidad, también es antecesor. Una marca posterior inmóvil sigue después. Así se preserva el orden de **cada par de filas iguales o vecinas**. Esto conserva el grafo de antecesoras, vuelve recuperable la lista desde el fondo contraído y deja iguales las alturas al corte anterior a las inserciones. En los símplices de tiempos por fila, la densidad de la imagen restringida es a lo sumo $(1-\epsilon)^{-\ell}\le e$, sin multiplicidad entre piezas. Sólo se necesitan las filas a distancia $\le\ell+1$ para decidir el corte de antecesoras.

El hueco en $i-1,i,i+1$ permite insertar en $i$ a época uniforme $s\in(u-\epsilon,u)$ y en $i+1$ a época $u$. Las demás marcas intermedias conmutan con la primera. En el ambiente de llegada $\eta$, sea $L_\ell(z,u;\eta)$ la cantidad de niveles enteros del intervalo $[h'_0-2\ell,h'_0]$ estrictamente por encima del máximo estricto previo a la marca de $(z,u)$ y a lo sumo iguales al posterior. El máximo usa los destinos y valores terminales de $\eta$. Por N036, líneas 75–93, $L_\ell(i+1,u;\eta)\ge X_0$. En efecto la fila $i$ realiza ambos destinos justo antes de la segunda marca, y después califica estrictamente hacia cero porque $d_n>d_0$. El salto cubre los últimos $X_0$ niveles hasta $h'_0-d_0$, con $X_0,d_0\le\ell$.

Aquí importa el orden en que se quitan restricciones. **Antes** de soltar el corte y el suceso de partida usamos $I\le\ell X_0$, la implicación hacia $A$ y que $s$ es la última marca de $i$ antes de $u$ en $\eta$. Conservamos esta última condición en la integración de pares. Con la densidad anterior, el factor $\epsilon^{-1}$ y Mecke de dos puntos (N017, líneas 111–119) resulta
$$
 \int_{u\in J} I\,\mathbf1_E\mathbf1_{\{m_i+K_i\le\ell\}}\,d\lambda
 \le e\ell(\ell+1) E_P\!\left[
 \mathbf1_A\sum_{(z,u)\in\eta,\ u\in J}L_\ell(z,u;\eta)\right].
$$
Cada segunda marca tiene a lo sumo una primera admisible. El ancla y $h'_0$ son comunes a toda la suma en una realización de llegada. Por monotonía del máximo estricto cada nivel se cuenta a lo sumo una vez, aun si el valor anterior era $-\infty$. Queda $e\ell(\ell+1)(2\ell+1)P(A)$. El agotamiento de $J$ y la cola anterior prueban (Niveles-evento). No hace falta que la posición del punto sea recuperable de una separación ordinaria, ni que $A$ sea independiente del máximo.

## 3. Dos intentos de romper el traslado de las trayectorias

N137, líneas 81–92. Sea $D$ la hija del punto $(i,u)$ y $[\alpha,\beta]$ su losa física. Se tiene $qS\ge n^{1/4}$ y la distancia temporal desde $u$ a sus bordes es al menos $3qS/2$. Toda operación está en $[u-1,u]$ y, si $\ell=O(\log n)$, en $U_C$ pues su coordenada transversal en la madre tiene módulo $\le 1/2+(\ell+2+c)/R$. Por eso no cambia $m_C$.

**Inversión del orden entre filas apartadas.** Podría cambiar el orden cronológico global. En un camino original, dos cobros consecutivos tienen filas iguales o consecutivas, pues cada avance cobra. Por tanto la lista completa de cobros mantiene su orden. En un tramo original $[a,b]$ de la losa se parte de la misma fila a época $a'=\max(\alpha,a-1)$, se ejecutan los mismos avances en sus nuevas marcas, se permanece en los demás tiempos y se termina en $b$. Toda marca original de la lista cae en este intervalo, ya que sólo se adelanta y en menos de una unidad. En las caras de corte se incluye el cobro cuando procede. Los adicionales por permanencia suman premio. Esta construcción cubre también una lista vacía o un salto de borde.

Si $U,D'$ son el premio centrado y la oscilación originales y $\widetilde U,\widetilde D$ los nuevos, se tiene
$$
 \widetilde U\ge U-v(r)/B,\qquad
 \widetilde D\ge D'-2c/R .
$$
En efecto la diferencia de filas extremas es la misma, el tiempo crece en a lo sumo uno y las posiciones correspondientes en los extremos y a ambos lados de los saltos cambian en a lo sumo $c/R$. Así el nuevo camino cabe en $|x|\le3$ si el original cabía en $|x|\le2$. El techo reforzado da el de N131 porque $v(r)/B+2k_2c q^{-\theta}/R=O_K(q^\theta)$ por N068, líneas 29–45. Conservar sólo las alturas después de la unidad habría dejado sin prueba los tramos que cortan esa unidad.

**Enlace que usaba una de las inserciones.** Se evita transportarlo. Retrocedo desde la salida con $|x|\le1/2$ por el enlace reforzado de $[u,\beta]$, cortado después de la marca de $u$. Permanezco en la fila hasta $u-1$ y uso el enlace reforzado de $[\alpha,u-1]$, cortado antes de las marcas del borde. La posición intermedia tiene módulo $\le1/2+q^{\theta/2}/10+c/R<1$. Los dos enlaces están intactos en el fondo original y las permanencias en la unidad aportan al menos $-v(r)/B$. Se obtiene
$$
 -U\le q^{\theta/4}/5+v(r)/B,\qquad
 D'\le q^{\theta/2}/5+c/R .
$$
Los dos miembros son menores que las tolerancias originales para $q$ chico, y la conexión queda dentro de $|x|\le2$. En consecuencia el fallo inicial fuerza fallo reforzado en la llegada para la misma hija, sin pedir que contenga una separación.

## 4. Costos y alcance

**Hija marcada, líneas 55–68 y 94.** Para una hija determinista uso N071, líneas 3–19, en un intervalo determinista de largo $S$ centrado en la época de la hija y con la recta de la madre. En toda su losa $\delta\le4q+1/S\le5q$. Exigir $V\le q^{-\theta/4}$ cuesta $C_hq^h$ para todo $h$, eligiendo orden de momento $\ge4h/\theta$. En posiciones acotadas el término positivo es $\le Cq^{\theta/2}$ y basta fijar $k_2\le k_*5^{-\theta}$ con $k_*$ el coeficiente de N071. Hacia la salida prescrita sumo las dos cotas de signos opuestos sobre el enlace, antes de imponer su banda. Resulta $D'\le C q^{3\theta/2}$ y queda contenida la trayectoria. Así se obtienen los dos refuerzos, incluidas las tolerancias divididas por diez.

Por independencia en $P$ del ensayo local fijo y el exterior de su madre, y por (Hijas), la unión $A$ de fallos reforzados con $m_C\ge b_0$ cuesta
$$
 P(A)\le C_h q^{h-1-2\Theta}\sum_C P(m_C\ge b_0)
       \le C_h q^{h-1-2\Theta} M_n/b_0 .
$$
La unión recorre todas las hijas, previa a la elección por el punto. La implicación de §3 y §2 con $\ell=k$, $h>1+2\Theta$, prueban (Hija-marcada) usando $M_n\ge1/2$ por N059, líneas 100–106 y N017, línea 31. Incluso para cada $p>0$ fijo se obtiene $C_{p,b_0}q^p$ eligiendo $h>p+1+2\Theta$ y $\ell=\lceil C_p' k\rceil$ con $d C_p'>p\log 2$. El margen de la madre sigue siendo suficiente. Esta mejora adicional no se requiere.

**Masa excesiva, líneas 35–51.** Con $A_C=\{m_C>t\}$ y $p_t=\nu_n(A_{C_j})$, §1 da $P(\bigcup_C A_C)\le M_np_t/t$. Elijo $\ell=\lfloor a t^{1/3}\rfloor$, $a>0$ fijo pequeño. Para $t$ grande hasta $N^L$ con $L$ fijo, el radio $\ell+2$ durante la unidad anterior cabe incluso en el borde de $C$ por $R\ge d n^{\theta/2}$ y $S\ge n^{1/4}$. Entonces por N059, líneas 124–133, o §2 con el exterior intacto,
$$
 (1-Ca^3) M_np_t\le Ce^{-d\ell}.
$$
Fijar $Ca^3\le1/2$ prueba (Masa-excesiva). Esta absorción usa la misma cola marcada en ambos miembros. Ningún paso usa independencia de los relojes interiores bajo $\nu_n$.

## Versiones comprobadas

Los nombres N corresponden a `avances/auditoria_kpz/prueba/` y V228 a `avances/objetivo_2/`. Fechas de modificación locales, UTC−03. Se verificaron los SHA-256 sobre los archivos leídos.

| ID y archivo | Fecha y hora | SHA-256 |
| --- | --- | --- |
| N137 · 49_masas.md | 2026-12-14 22:20:20 | e945456dcf8fa364c149f5afbf74f68bdf71c1557b56d99232b728d81d11275f |
| N017 · 01_modelo.md | 2026-12-14 18:43:33 | 93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9 |
| N036 · 09_intercambio.md | 2026-12-14 19:04:10 | e22f03afb8a2c04720e9b05b14263d66b934dfde61a589748eb083ff403178eb |
| N058 · 15_aristas.md | 2026-12-14 19:32:24 | 83f93389ec01586be202be1e94de3cba6dbed970474711f2c130f1582b714676 |
| N059 · 17_contactos.md | 2026-12-14 20:30:07 | 054ba929901b8b99ba560fffbe71605fc5541855076bca62d39083f1ab1e61c6 |
| N068 · 22_escalas.md | 2026-12-14 20:46:50 | c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae |
| N071 · 24_tramos.md | 2026-12-14 20:50:43 | 8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a |
| N111 · 34_palabra.md | 2026-12-14 21:41:55 | ae3358b0a97c75edf0c7a815fdba0e7e4ac4c8f4e7148f9770f6d8bb6cf92db6 |
| N129 · 44_datos.md | 2026-12-14 22:08:29 | c91e178c0ed9616e529f684cc056022407d3905c5e1a9c9f12fa89366daa4607 |
| N131 · 45_sustitucion.md | 2026-12-14 22:12:13 | e0e49d39dfbf6225bfeb841b8e96361457dcbf1054512730a22b3dce9be2fe6d |
| V228 · manuscrito_forma.md | 2026-12-13 23:42:17 | 1c082de9ff1a19bb011ab1efa2c56108ce753ea5415acd5c0c62106c65533c25 |
