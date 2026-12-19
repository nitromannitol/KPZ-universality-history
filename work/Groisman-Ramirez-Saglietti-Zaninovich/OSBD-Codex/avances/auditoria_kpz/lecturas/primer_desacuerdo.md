# Segunda lectura de N061 · Primer desacuerdo y transporte

14 de diciembre de 2026, Santiago. Lectura independiente del archivo de alternativas, contrastada con las pruebas 13–17. Los números de línea remiten a las versiones del final.

**Dictamen.** Sobre el núcleo hasta N059, se sostienen §§1–4 y las consecuencias indicadas en §6 antes de (CU). Se sostienen como implicaciones §5 con sus dos insumos y §7 con las hipótesis de la línea 161. No encontré un fallo que obligue a detener esas implicaciones. El orden importa. La arista de N058 para dos tiempos alimenta (Difusivo) y (Masas). El peso polinómico de §7 no interviene en ese paso. Incluyo al final una vía adicional, candidata, que da el peso polinómico con la sola cota superior de (CU) y el resto de V376 bajo (CU) sin presión.

## Leyes y signos

* **N061, 7–25.** Desde un instante ordinario del acoplamiento estacionario ordenado, la ausencia de discrepancia implica igualdad de las observaciones sin centrar. En el espacio son sumas de gradientes y en tiempo son aumentos de altura en la misma fila. Las diferencias de medias son $n\delta$ y al menos $t\delta\inf v'$, con ínfimo positivo en el compacto ampliado por N030, 198–204. N055, 3–10, da las dos colas por unión y Markov para $n,t\ge1$. La cota por uno cubre el tiempo corto. En $n=\lfloor A/\delta^2\rfloor$ se recupera V420, 2140–2150, localmente uniforme. Se compensa el reloj de la fila cero con el indicador predecible de desigualdad de las actividades previas. Cada evento cuenta una vez cualquiera sea el tamaño transferido. La espera ordinaria finita y la estacionariedad excluyen semirrectas vacías en ambos sentidos. Repartir cada intervalo entre eventos por su extremo izquierdo da $a_\delta\mathbb E^*(G-t)^+$ para la cola de la espera ordinaria. En $t=0$ y al integrar contra $qt^{q-1}$ se obtienen las otras dos fórmulas, también V389, 1219–1235. No hay paso por una ley de renovación.
* **N061, 29–37.** Tras centrar y reflejar N019, 133–138, el lado mayor es $(h_m(0)-h_{-l}(0)+r_n(m+l))/\sqrt n$ salvo el error de N048, 57–62. El lado menor contiene la Poisson independiente reflejada. Su varianza normalizada tiende a $b j/c$, y si $b=0$ el sumando es cero. Los pisos alteran los argumentos a lo sumo en dos nodos. N055, 63–68, da el paso al límite en tests convexos Lipschitz. Se comparan leyes escalares.
* **N061, 42–59.** N036, 19–33, y N059, 60–64, dan $y=0$ si $d_b<d_a$, y $x^+=0$ si $d_b>d_a$. En el segundo caso el sumando se reduce a $y^-+z-(y^-+z-x^-)^+$. La corrección terminal es $j/2$ y N059, 100–112, da exactamente el signo de la masa discreta. En la comparación de tres filas de V116, 28–61, si $s>p$ y $W_b\ge W_e$, el índice $z+s-p$ de $ab$ paga el de $ae$ porque $X_b+s-p\ge X_e$. Si $s<0$, $X_b\ge X_e+p-s$ basta para todo el tramo de $be$ utilizado. Para $0\le s\le p$ se empalman ambos. Si $X_b\ge X_a$, el primer trozo se paga con $be$ y el resto con $ab$. Vale para integrales y para sumas izquierdas. No se necesita un signo para el defecto triangular de $B$.
* **N061, 63–87, 150–156.** Para los vecinos el término de salto conjunto en el generador de $T_0T_1$ es $-M$. Con $a_0-a_1=M$ queda $a_{-1}=a_2$ y el resto de la recurrencia da $a_{-l}=a_{l+1}$ sin mezcla. En la suma por distancias, $2\sum_{m\le n}C_m-C_n$ da al último $a_n$ coeficiente uno, incluido $n=1$. Al usar $C_m=M_m-M/2$, se obtiene directamente $2\sum_{m\le n}M_m-C_n$. Por intervalos a ambos lados del cero, la acotación bilateral de las primitivas $C_m$ controla cada $\mathbb E X_nT_l$. Al descomponer el peso triangular de V389, 512–521, en superniveles, esto cuesta $O(n)$ para la mixta y N055 da $O(n)$ para la segunda potencia del gradiente. Las cuentas de V389, 554–560 y 602–606, concuerdan. Esta revisión no activa la antigua contrapositiva de presión ni deduce una cola exponencial de constantes $C_p$ a órdenes fijos.

## El tiempo de integración de §5

**N061, 92–143.** La ley es la de un único equilibrio estacionario ordinario. En norma dos la martingala de las $n$ corrientes cuesta $\sqrt{ntM}$, por ortogonalidad de saltos de relojes distintos. Se tiene
$$
 c\int_0^t\tau_{-\lfloor cu\rfloor}Y_n(0)\,du
 =\sum_{d=0}^{\lfloor ct\rfloor-1}\tau_{-d}Y_n(0)
   +\{ct\}\tau_{-\lfloor ct\rfloor}Y_n(0).
$$
El primer término cancela exactamente la suma de los bloques de corrientes. El segundo cuesta $O(\sqrt n)$. El resto de la integral usa $Z_0-Z_n$ con ese signo. Así se paga
$$
 C\big(\sqrt{nt_*}+\sqrt n+(n+t_*)t_*^\Theta\big)
 \le C'n t_*^\Theta,\qquad 1\le t_*\le n .
$$
La cota es un supremo de normas. No se necesita la norma del supremo. $R_n$ es continuo, adaptado y de variación finita, de modo que su producto con la martingala de $G_{n,m}$ no genera corchete. La cuarta norma local da integrabilidad de la integral compensada para $n,t_*$ fijos. El generador usa la **diferencia** de dos bloques de actividades de longitud $m$, dividida por $m$. Para deshacer el promedio los dos bordes cuestan $O(q)$ por la mixta individual y la identidad de polarización de $Y_n$ con su traslado.

Con $b=5/[2(3-\Theta)]$, $d=(1-2\Theta)/(3-\Theta)$, se cumple
$$
 b<1,\qquad \tfrac12+b(\Theta-1)=b\Theta-(1-d)/2=-d .
$$
La pérdida añadida es $(1-d)\epsilon\le\epsilon$. En el borde $\Theta=1/2$ se anula el ahorro. La cota de viaje N048, 57–62, por sí sola no permite tomar $\Theta<1/2$. Tampoco el control mixto prueba la cota de $X_m$ en norma dos.

**N061, 145.** A $t_*=n$, con exponentes $4/11,6/11$, el segundo error normalizado es $n^{4/11}m^{-5/11}$. Para $m\asymp n^{6/7}$ vale $n^{-2/77}$, igual que el borde sin cancelación. Para $m\asymp n^{15/16}$ vale $n^{-1/16}$, igual que $m/n$. El primer error es $n^{-3/22}$. Esto comprueba V007, 133–184, y V376, 218–241, en los regímenes indicados.

## Pérdidas y cambios de ley de §7

1. **N061, 161–163 y N053, 19–64.** Con $d=30000$, la suma sobre la clase de $Y$ de extremo $2^l$ pierde como máximo $C(1+a)^{d+1}2^{-4l}$ tras dividir por $w(z)$. El factor $a$ es la unión sobre las filas. Las palabras absorben las potencias de $a$ por encima de la clase inicial. (Consulta) cuesta a lo sumo $C(1+L)^{d+1}\sqrt\delta\,w(z)A_*$. N031, 93–98, permite la misma potencia en $1+\ell$ con cola exponencial en $x$ para (Sitio). Se integra contra $\Phi'$ en $\ell=0$, eligiendo el corte grande con coeficiente menor que $1/2$ antes de absorber $A_*$. Es esencial conservar la media integrada sobre $J_i,u,i$.
2. **N053, 68–107.** El horizonte de encaje $T=\exp[O(\log^2 s)]$ no es polinómico. Allí sería insuficiente disponer sólo de un fallo de orden arbitrario en $s^{-1}$. Para las rectas del segundo encaje se usa N039, 100–106, con exponente de logaritmo mayor que dos y que el del fallo pedido. Para el primer encaje N031, 54–65, da $\exp(-d'T_k^{5/12})$, que absorbe el costo en $T_{k+1}\le T_k^{3/2}$. N042, 80–86, permite centrar los intervalos. Las pruebas de máximo libre con momentos fijos se hacen sólo a horizontes polinómicos. En particular la antigüedad de un tramo de duración $L$ puede ser de orden $S$, y el factor $(1+S)^{d+1}$ sigue siendo polinómico en $h$.
3. **N061, 165–172.** Para $x=|\Delta i-cv|$, se usa $r+\lambda$ si $\Delta i>cv$, y $r-\lambda$ en el otro caso. La tangente deja a lo sumo $C v\lambda^2$. Con $v\le s$, el margen contra $s^{0.37}$ es $s^{0.38}$ y el costo relativo de la entrada a partir de $x=s^{0.69}$ es $O(s^{-0.035}\log^{C_2}s)$. Dentro de la banda, el error de entrada es $O(s^{0.345}\log^{C_2}s)$. Las comparaciones usan el máximo libre inferior y superior y todos los orígenes viables, sin fijar un óptimo sesgado. Se consultan los dos extremos $s^{0.69},s$ además de los enteros intermedios. La monotonía de la fila cubre los tiempos restantes, incluso la última fracción y el tramo próximo al destino. El margen $0.37-4/11>0$ permite pedir un orden de momento finito suficientemente grande para cada pérdida fija.
4. **N061, 174–180 y N058, 54–169.** En (Aumentar) se evalúa la densidad en el conteo aumentado y se descuenta su exceso bajo la ley conjunta original con las adiciones. Su costo cuadrático es $O(h^{-4.2})$. En (Lejos) se controla el conteo total antes de seleccionar la lista y se restan $O(S/L)$ cajas. El término crítico es $Z L^{-0.155}=Z^{-0.86}$ multiplicado por una potencia de $\log S$. En (Cerca) se fija la lista por Mecke. La inclusión de N058, 124, basta para usar la asociación con el evento creciente del fondo solo. La anchura $O(a^{0.69/30})$ cabe en $a^{1/20}$. El costo cuadrático de tasa es $O(a^{-1/20})$ y la ganancia $a^{9/20}/4$ domina $a^{2/5}$. Cauchy–Schwarz se aplica a la ley aumentada del fondo, antes de intersectar con la selección decreciente de la lista. Tras reintegrar se paga como máximo $A w(Z)$ por el fallo fresco.
5. Para épocas terminales distintas se usan en N058, 30–39 y 150–162, el cruce único al nivel fijado y los dos máximos en una losa anterior al menor tiempo. No se requiere monotonía espacial de la diferencia de premios. El conteo da $S Z^2=O(h^{28960})$. El factor $w(Z)$ se paga en los fallos de orden arbitrario antes de escoger $q=1$. Como $h\le 2r_0(1+z)$ y las constantes de los fallos se fijan antes de $r_0$, la absorción funciona a horizonte $N$ fijo con constante independiente de $N$ y de los dos destinos. Para las épocas iguales se recupera exactamente V389, 973–1010 y 1134–1144.

## Complemento candidato · Cómo obtener los insumos bajo regularidad bilateral

Este apartado es una derivación adicional para contrastar por separado. Utiliza N048 y N055 ya obtenidos por la ruta anterior al peso polinómico. Trabaja en ley ordinaria y con compactos interiores anidados. La convención del máximo libre $W$ es la de N048, 12–21, con premio crudo y origen libre.

**Basta la cota superior de (CU) para §7.** Supongamos $v'$ localmente Lipschitz. Si $\|W_y(s)-js\|_p\le C_p s^\beta$ para todo $p$ finito y $1/3\le\beta\le1/2$, tomemos
$$
 (1+\beta)/2<\alpha<1,\qquad
 \max(\beta,\alpha/2)<\gamma<2\alpha-1 .
$$
En un compacto algo menor, la prueba de N061, 165–172, con $\alpha,\gamma$ en lugar de $0.69,0.37$, confina a todos los óptimos del equilibrio en radio $3s^\alpha$ y al origen de todo ganador libre en radio $s^\alpha$, salvo fallo menor que cualquier potencia inversa. Aquí bastan N039 para la entrada y Markov a orden fijo arbitrario en la lista determinista de cortes para los tres máximos. El precio perturbado es $r\pm d_0s^{\alpha-1}$, que queda dentro del compacto de hipótesis.

Sea $V_y$ el máximo con piso cero restringido al tubo de radio $3s^\alpha$ y $Z_y$ el desvío característico de N061, 97. Al retirar la entrada del óptimo estacionario, se obtiene una cota inferior de $V_y$. Al poner la entrada al ganador libre se obtiene una cota superior de $W_y$. En el éxito,
$$
 js+Z_y-E_y\le V_y\le W_y\le js+Z_y+E_y,
$$
donde $E_y$ es la máxima oscilación centrada de la entrada respecto de $y-\lfloor cs\rfloor$ en radio $2s^\alpha+2$. La permanencia da $W_y\ge0$. Por N055 en ambos sentidos, $\|E_y\|_p\le C_p s^{\alpha/2}$. En el fallo bastan las normas de orden $2p$ de $W_y,Z_y,js$, de orden a lo sumo $s$, y $0\le V_y\le W_y$. Por tanto ambos máximos distan de $js+Z_y$ en norma $p$ a lo sumo $C_p s^{\alpha/2}$.

Tomemos $y'=y+\lceil10s^\alpha\rceil$. Los dos $V$ son independientes de igual ley por disjunción de los tubos deterministas para $s$ grande. Además $\|Z_y-Z_{y'}\|_p\le C_p s^{\alpha/2}$ por las dos diferencias espaciales en los cortes extremos. Así
$$
 \|V_y-\mathbb EV_y\|_p\le\|V_y-V_{y'}\|_p\le C_p s^{\alpha/2},
 \qquad |\mathbb EV_y-js|\le C s^{\alpha/2},
$$
por Jensen y $\mathbb EZ_y=0$. Esto mejora simultáneamente las normas de $W_y-js$ y de $Z_y$ a exponente $\alpha/2$. El inicio $\beta=1/2$ viene de N048, 22–42, pagando el fallo por las normas crudas. Con $(\alpha,\gamma)=(0.76,0.51)$ y después $(0.70,0.39)$ se obtiene $0.35<4/11$. Para todo $\Theta>1/3$ fijo se llega en un número finito de pasos eligiendo $\alpha/2=(1+\beta)/4+\eta$ con $\eta>0$ suficientemente pequeño. Esto no alcanza el extremo $1/3$.

**Con la cota inferior de (CU) se obtiene también la actividad de §5.** Para $0<\epsilon<1/4$ fijemos $b=3/2-\epsilon$. Elijamos $\beta>1/3$ tan próximo al extremo y $\alpha>(1+\beta)/2$ tal que $b\alpha<1$. La construcción anterior da tubos ordinarios de radio $3t^\alpha$ con fallos menores que toda potencia inversa. A distancia $l$ entre dos filas, usemos $t=l^b$ y $\lambda=l/t$. Dado el pasado hasta $-t$, en cada cálculo de la actividad sustituimos los relojes exteriores al tubo de radio $l/4$ por copias independientes, distintas para cada cálculo. Los dos pares de destinos vecinos tienen sus tubos pequeños dentro de esos recintos disjuntos. Cada observación conserva su ley condicional. Con probabilidad de fallo menor que toda potencia inversa en ley ordinaria, la original y la sustituta coinciden, pues en ambos ambientes los dos máximos se realizan dentro del mismo recinto. Los momentos de gradientes hacen despreciable el error en el producto por Hölder.

Para acotar la media condicional centrada de cada observación original, desde $-t$ se propagan entradas independientes del pasado de precios $r\pm\lambda$ con los mismos relojes futuros. Por la cota inferior de V420, 54–59, la separación de los centros es al menos $k l-1$, mayor que dos radios pequeños. Fuera de fallos del mismo orden, el cruce de N059, 36–40, encierra la actividad original entre las de comparación. Sus medias condicionales son $v(r\pm\lambda)$. Jensen condicional y Hölder en el fallo dan norma dos $O(\lambda)$ para la media centrada. La independencia condicional de los cálculos sustituidos da covarianza $O(l^{-1+2\epsilon})$. Sumando con las multiplicidades de cada distancia se obtiene $\|X_m\|_2\le C_\epsilon m^{1/2+\epsilon}$.

En consecuencia, bajo (CU) la fórmula de §5 da el resto $O_\epsilon(n^{-1/8+\epsilon})$ de V376, 227–241, escogiendo primero $\Theta>1/3$ suficientemente próximo a $1/3$ y después una pérdida suficientemente pequeña para la actividad. La cota superior unilateral alcanza para §7. El paso de separación de centros para las actividades sí usa la cota inferior lineal de velocidades. La argumentación adicional no certifica (CU) ni la existencia de la varianza límite.

## Archivos contrastados

SHA-256 de archivos del 14 de diciembre de 2026, salvo V007, V116, V376 y V389 del 13 y V420 del 12. Las rutas de las N son relativas a la carpeta de auditoría y las de las V a la raíz.

| Versión | Archivo | SHA-256 |
|---|---|---|
| N061 | alternativas/objetivo_uno.md | 9237c76d96104500451cd64d5547e0a81fd39576ec8af5efa21ce89d761615a2 |
| N048 | prueba/13_bandas.md | 26876aafe01f85b2c213aad9f36cc0a3e846c865869b02d552165a794eed6c69 |
| N053 | prueba/14_testigos.md | 32ed25d81821bcc72b45c3ccd773eb447c710c3ac0fad82fdf50969d22c76d31 |
| N058 | prueba/15_aristas.md | 83f93389ec01586be202be1e94de3cba6dbed970474711f2c130f1582b714676 |
| N055 | prueba/16_difusivo.md | 035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149 |
| N059 | prueba/17_contactos.md | 054ba929901b8b99ba560fffbe71605fc5541855076bca62d39083f1ab1e61c6 |
| N019 | prueba/03_equilibrio.md | cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03 |
| N030 | prueba/06_velocidad.md | 854da77aad4e8c0db2a4fd0667c81f957ff320fa7e63e6fe49118dcb74d82012 |
| N031 | prueba/07_encaje.md | 2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854 |
| N036 | prueba/09_intercambio.md | e22f03afb8a2c04720e9b05b14263d66b934dfde61a589748eb083ff403178eb |
| N039 | prueba/11_momentos.md | 0f729054bc455110c8613ef7893c4c0394b6c72ec5e51ad4f34eb17ac961e081 |
| N042 | prueba/12_secantes.md | e412e98c7777514d430e1542f05a4691df061e0d2649c51cc628879414a65566 |
| V007 | OSBD_2_varianza.md | 522db04e76f312d006b5938cb7fb3acda97641375b92276438be88413044fc9c |
| V116 | avances/objetivo_2/contactos.md | c276975949f18464f802f0ef25b7f60dabb817973ef171552666779e276a03ef |
| V376 | avances/objetivo_2/varianza.md | 58c822c68ea19fe469ca784dbf17554ddb04b48bc911ccc5740b5b271f16bead |
| V389 | avances/prueba_objetivo.md | 7aee037f6303ef625d33f477aef0583e097a15064e3c36035fb7d0b648c66991 |
| V420 | notas/I/OSBD_varias_lineas.md | 24dc17c62c30bcaa47017d0d31f9ed21138b93e5e0d47743a8d171ed42de4b70 |
