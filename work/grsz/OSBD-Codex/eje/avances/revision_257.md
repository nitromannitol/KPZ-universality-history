# Revisión adversarial de [257] · Losas aptas y comparadores lejanos

**14 de diciembre de 2026. Dictamen favorable desde los insumos citados.** Revisé [257](257_losas_aptas_para_amplificar_y_comparadores_lejanos.md), SHA-256 abreviado dc4190d0722cda0d. Se sostienen (1) y (2), con $H,q>0$ fijos y sin techo para la distancia en (2). No encontré una brecha que exija modificar la prueba. La cota (1) vale para todo $N>0$ finito con el error aditivo escrito. Ese término impide retirar el horizonte por esta sola estimación.

## 1. Ley y fuentes

Se usa el equilibrio ordinario de [254, §1](254_exceso_de_contacto_con_gradiente_y_cono_acotados.md), con la orientación de [59, §§1–2](59_transferencia_osbd.md) y la independencia de la entrada de [211, §§1–2](211_oscilacion_ordinaria_y_origen_estacionario.md). Cada avance cobra en la fila de llegada. La semilla con $j$ avances tiene $j+1$ columnas y vale $-\infty$ sin acceso. Los incrementos y los tests son invariantes al sumar una constante a todas las alturas. Para calcular con la historia hasta el borde izquierdo de una losa se ancla antes de ese borde. Anclar alturas absolutas en el destino posterior podría introducir información futura.

Tomé [255, (1), (3)–(4)](255_rareza_relativa_uniforme_para_gradientes_positivos.md), f770f6d51e20defc, con su [revisión](revision_255.md), y la definición de $V_i$ de [256, §1](256_amplificar_un_optimo_entrante_en_la_arista.md), 373005e0fdd0e632. El auxiliar de [255] se fija una vez y $\rho=r(c)\sim-M$ cae por debajo de él. No entra una cota de $A$ previa, la estimación de amplificación de [256] ni una hipótesis sobre la susceptibilidad. Para la parte ordinaria terminal bastan la ley de [211, (1)] con las independencias indicadas y las comparaciones de semilla.

Cotejé [223, §§2–4](223_desviaciones_en_distancias_arbitrarias.md), f4464f9da82fc0ba, y su [revisión](revision_223.md) con [C, §2, (Gauss)](../../notas/C/OSBD_covarianzas_KPZ.md), 980be04acc11db79, y el [tomo III de densidad fija, cap. 61 §§1–2](../../avances/objetivo_2/manuscrito_forma.md), 1c082de9ff1a19bb, [dictámenes favorables §§9 y 37](../../avances/objetivo_2/forma/revision.md), 02cb90f8783215c3. El parámetro de (Gauss) multiplica $1+|s|$ para cualquier pendiente $s$. En (Erosion) se puede usar $0\le z'\le b_0 T$ con constantes absolutas, antes de la conversión final en un compacto. La base de la erosión usa un solo compacto fijo. No se necesita uniformidad interior de (CU) al variar $c$. Se conserva el alcance de las revisiones de estas entradas, sin certificar aquí toda la línea superior.

## 2. Número creciente de comparaciones en (2)

Escribo $U$ para el umbral de (4), reservando $u$ para el tiempo del corte. Primero se fijan $A_0=10(H+2)$, el exponente $B_H$ de [257] y un $P>A_0+2$ en [208, (7)](208_forma_dual_y_curvatura_media.md). En particular $B_H>2B_{A_0}^{[223]}$ por la conversión $\ell=M^2$. En (3) se tiene $z'=m^{1/20}\le b_0T$ y la erosión $a$ satisface
$$
 a\le C m^{33/40},\qquad a/(Tc)\le C m^{-19/40+2/B_H}=o(1).
$$
La dirección erosionada queda en $[c/3,3c]$. Su apoyo $s'$ da pérdida inferior a lo sumo $a(v(s')-s'/2)=o(Mm^{9/10})$. Para la cola superior se usa el máximo afín anclado en el destino, con apoyo de la dirección original y parámetro de (Gauss) igual a una constante pequeña por $m^{9/10}$. El exponente es al menos de orden $m^{1/5}$ y absorbe $1+T$. Queda (3) con la falta de acceso incluida.

Para $\ell^{-A_0}\le U\le1/8$, $m'=\lceil m^{3/2}\rceil$ y $k=\lceil128m'/U\rceil$ se verifican
$$
 T=\ell k\le257m^{3/2+2(A_0+1)/B_H}\le m^{8/5},
 \qquad m^{-1/10}/U\le m^{-1/10+2A_0/B_H}\le1/32 .
$$
Para cada lista de [223, §4], $w=(y-a_\pm)/k-1$ dista de $\mp U$ a lo sumo $(m'+1)/k\le U/64$. Con $\delta=\max(c,c(1+w))$ se cumple $c|w|\ge31c^{1+A_0}/32\ge\delta^{1+P}$ para $M$ grande. Los apoyos del centro corregido son $\rho-r(c(1+w))$, con término principal $M((1+w)^{-1/2}-1)$. El cociente del módulo de ese término por $UM$ queda entre $248/561$ y $264/(223+16\sqrt{223})$ usando el margen $U/32$. Basta error relativo $1/8$ en [208, (7)] para las cotas $3/8,3/4$ de las secantes. La resolución requerida es independiente de $m$.

Escribo $X_m=h_m-h_0+\rho m$ en el corte considerado. El intercambio de [216, §3](216_momentos_uniformes_del_equilibrio.md) vale por encuentro de rutas cruzadas con avances unitarios y sin marcas simultáneas. Al intercambiar se obtienen los accesos ordenados. Si los orígenes coinciden se usa directamente la optimalidad. En el acierto de las seis pruebas, un origen de $m$ a la izquierda de $a_+$ o igual daría $X_m\le13UMm/16$. Un origen de cero a la derecha de $a_-$ o igual daría $X_m\ge-13UMm/16$. Excluidos esos casos en cada cola respectiva, el segundo intercambio da un incremento centrado en $[m,m+m']$ de al menos $5UMm'/16$, o en $[-m',0]$ de a lo sumo $-5UMm'/16$. Se conserva cada signo incluso con empates. Al debilitar $5/16$ a un umbral estricto $1/4$ y aplicar estacionariedad, la suma de las dos probabilidades trasladadas es exactamente $p(m',U/4)$, sin factor dos. No se condiciona en los aciertos.

Con $s$ de [257, §2] y $U_j=4^{-j}/8$,
$$
 U_s\ge M^{-(H+1)\log4/\log(3/2)}/32\ge M^{-2A_0},
 \qquad \log m_s\ge M^{H+1}\log m .
$$
[223, (5)] se usa una vez, con $A_0$ fijo. Su prueba de primera media usa $\mathbb E|\eta_0|=2(v-1)-\rho=O(M)$ y un fallo de semilla independiente del perfil inicial. El exponente $1/10-A_0/B_{A_0}^{[223]}>1/12$ alcanza sin cota superior sobre $m_s$. Tanto $C_{A_0}m_s^{-1/12}$ como $Cs\exp(-b m^{1/20})$ son $o(e^{-3M^H})$. Esto verifica la iteración creciente sin trasladar a órdenes variables las constantes de [223, (1)].

## 3. Comparación en el corte anterior y costos bajo la medida de aristas

Se tiene $r^{196}\le D_0\le4M^{20}$. La inducción de $b_j\le D_j^{1/40}$ usa $4r^3\le r^{196/40}$ y $D_j^{1/200}\ge4$. Además
$$
 b_J\le C_H M^{3/10}(\log M)^{\log4/\log(6/5)}\le M^{1/2}.
$$
Las cotas son uniformes desde un mínimo fijo de $r$ hasta $M^{1/10}$. En cada ensayo $T\le200m^{5/4}\le m^{13/10}$ para $r$ grande. La erosión es $\le C m^{27/40}=o(m)$, pequeña también frente a $T/b^2=100m'$. Las pendientes de apoyo del centro sin corregir son $-r(d)$ con $0.99\le b^2d\le1.01$. Por [208, (3)–(4)] están en $[0.8b,1.2b]$ y los apoyos erosionados tienen módulo $O(b)$. El parámetro de (Gauss) puede ser una constante pequeña por $m$, con exponente al menos de orden $m^{7/10}$. Da (6) uniformemente, incluso con $r$ fijo grande y $M$ arbitrariamente grande.

En coordenadas trasladadas, si un ganador de cero procede de $x\ge a$, cruzarlo con $a\to m$ da $h_m-h_0\ge H(a,m)-H(a,0)\ge0.6bm$. Si procede de $x<a$, cruzarlo con $a\to-m'$ da $h_0-h_{-m'}\le H(a,0)-H(a,-m')\le1.2bm'+bm/5<2bm'$. Aquí $H$ lleva la duración del ensayo. Se inicia con $r^3<b_0/2$ en la notación de §3. El extremo izquierdo del par de nivel $j$ es siempre $i-\sum_{l=0}^jD_l$. Puede ensayarse toda la lista determinista aunque en un nivel previo haya fallado la prueba.

Para cada fallo de semillas basta $L=S+T\le C m^2$. Los relojes usados son independientes de $\mathcal G_u\vee\mathcal F_{u-L}$, con el anclaje de §1. Se aplica [255, (4)] a cada fallo solo. El costo relativo es $\le C\exp(Cm^{4\beta}-b'm^{1/20}/2)$. Como $4\beta<1/20$ y las distancias al menos se duplican, la suma cuesta $\le C\exp(-b'' D_0^{1/20})$ uniformemente en $J$. Incluso tras sumar en $D_0$ se obtiene $O_q(r^{-q})$. No hay un factor $\log\log M$ pendiente para $r$ fijo.

La última desigualdad propagada implica $X_{D_J}<-MD_J/8$ en coordenadas trasladadas. Este suceso de entrada es independiente de $\mathcal G_u$. Se descartan las condiciones de llegada a ese nivel y del candidato salvo $P_i>-\infty$. Por Tonelli, (2) y el cono de [255, §1], el costo total de esta parte es
$$
 \le4S (N+N^2/2)e^{-3M^H}\le C(1+N)^2e^{-M^H}.
$$
No se usó (2) bajo la ley condicionada por $C_i(z)$, ni [255, (4)] para un fallo que consulta la entrada remota.

## 4. Palabras y tiempos admisibles

Para una palabra fija leída hacia atrás desde $i$, elegir siempre la última marca posible maximiza el tiempo restante para el prefijo. Las esperas sucesivas dentro de una fila son las del Poisson inverso. Al cambiar de fila la época de entrada sólo depende de filas anteriores en la lectura y la fila nueva no se volverá a visitar después de abandonarla. Se obtiene la suma de $p$ exponenciales independientes. Para el test condicional basta la probabilidad de que quepa en la losa, calculada con sus relojes libres. Si el camino tiene más de $p$ cobros, sus últimos $p$ pueden tener menos retrocesos que el desplazamiento total. La suma correcta es
$$
 \sum_{a=0}^D\binom pa\le (p/D)^D(1+D/p)^p\le(ep/D)^D .
$$
En la primera clase $p/D_0\le r^4+r^3/2+1$ y ambos términos del mínimo de Chernoff dominan una constante por $r^2D_0$. En la otra $D=r^{196}$ es entero y la entropía $O(Sr^{-4}\log r)$ es $o(S/r^2)$. Los redondeos preservan ambos requisitos, incluido el de la vertical. El cono, el conteo inferior vertical y los huecos de todas las filas usan sólo esos mismos relojes. La malla de paso $\sqrt r/3$ detecta también huecos iniciales y terminales. Tras [255, (4)] el costo relativo es $\le C\exp(Cr^{400\beta}-b\sqrt r/2)=O_q(r^{-q})$.

En los aciertos, cualquier desplazamiento $\ge S/r^4$ pierde frente a la vertical con margen de al menos $S/(4r)$. En todo óptimo restante cada intervalo entre cobros carece de marcas interiores en la fila ocupada, pues se podrían cobrar sin cambiar el resto del camino. Si el intervalo acaba en cobro vertical, superar la altura de esa fila desde la predecesora en algún instante interior permitiría mejorar el prefijo en el cobro siguiente por monotonía temporal. Esto incluye el intervalo inicial. Los intervalos que terminan en avance y el terminal pierden a lo sumo $(1+S/r^4)\sqrt r\le(S-1)/r$ en total. Su intersección con $(u-S,u-1)$ conserva esa cota. Las puntas y las propias marcas tienen longitud nula. Así se verifica $V_i$ para todo óptimo en ese acierto y basta el criterio existencial de [256]. Los cálculos se hacen a $i,u$ fijos y se integran. La uniformidad de (1) en $n,N,z,\lambda_0$ no exige escoger una losa aleatoria antes de aplicar las probabilidades ordinarias.
