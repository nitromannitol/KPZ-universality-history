# Segunda lectura de Bernstein y del módulo temporal

Auditoría independiente del 14 de diciembre de 2026, hora de Santiago. Alcance limitado a las dos implicaciones a partir de los capítulos 01–26. No usé otros dictámenes. La tabla final identifica los textos y sus fechas locales. Todas las líneas se refieren a esas versiones.

**Veredicto.** Se verifican (Bernstein), (Bernstein-máximo), (Bernstein-tiempo) y (Vacío) de [N079](../prueba/27_bernstein.md) sin (CU). También se verifica [N081](../alternativas/modulo.md) para cada $0<\gamma<\theta$, con $\theta=1/3$ admisible bajo (CU). No encontré una implicación fallida. El segundo resultado se deduce de las pruebas cuantitativas de N071 y N076. Sus enunciados con potencias fijas o límite superior a radio fijo, tomados aisladamente, serían insuficientes. Esta lectura verifica el uso de las premisas y no reabre por entero la construcción de equilibrio ni la duplicación.

Se trabaja en compactos interiores deterministas, con las ampliaciones previas a elegir radios, en ley ordinaria de los relojes. Para N079 se toma el equilibrio con densidad determinista realizado desde el pasado y el mismo futuro para ambas pendientes. La uniformidad admite sucesiones deterministas de pendientes. No exige un suceso único para todos los precios. Para N081 la simultaneidad en tiempos, filas y caras de los cortes se toma para cada $T,\lambda,r$ dados.

## 1. Déficit y máximos afines

**N079, líneas 15–22.** Sea $F_t=D_t/B_t(z)$. Por N068, líneas 31–52, que aplica N063, líneas 100–109, $\sup\mathbb E F_t=C<\infty$ para $t\ge1$. El extremo desde el que se examina cada losa hacia el pasado es medible en las losas ya leídas. Basta desempatar por el menor origen entre los máximos, que existen por N017, líneas 7–22. Condicionalmente al futuro, el precio máximo de la nueva losa tiene la ley en cero, por independencia temporal y traslación espacial. Por iteración los **valores** son independientes. El trayecto concatenado es admisible y los centros $tv(z)$ son aditivos, de modo que $D_t\le\sum_{i=1}^m D_{t/m}^{(i)}$.

Elijo $m$ entero con $d m^\theta\ge2$ en (Reloj). Para $t\ge m$ la hipótesis inductiva en $t/m$ da $\mathbb E e^{2uF_t}\le2^m$. De ahí
$$
 \mathbb E e^{uF_t}\le e^{uA}+2^{m/2}\sqrt{C/A}.
$$
Primero tomo $A\ge 2^{m+2}C$, después $u>0$ con $e^{uA}\le3/2$ y con la base $1\le t\le m$ controlada por $D_t\le t v(z)$. Esta inducción cubre tiempos reales. El factor $2^m$ sólo obliga a disminuir el exponente fijo.

**N079, líneas 27–50.** Para $M$ grande y $a_0$ pequeño, $b=M/a$ cae en la zona de inversión y $t'=t_z(b)$. Con $m_*=T/t'$ y $w=w_a(r)$, N068, líneas 5–26, da
$$
 m_* = T a^2 w_{a/M}(z)/M^2,\qquad
 d NM^{-2-\beta}\le m_*\le C LN M^{-2-\alpha}.
$$
En N078, líneas 57–63, la celda determinista puede ser la de la llegada y $D R_T$ es la oscilación física entera. El máximo afín centrado es precisamente $Z_z$ sobre un óptimo, por N018, líneas 3–6. Para $m_*\ge2$, se corta en $m=\lfloor m_*\rfloor$ losas, con $B_{T/m}(z)\le C b$. El cálculo anterior da
$$
 \mathbb P(D_T>A b m_*)\le 2^m\exp(-u A m_*/C)\le e^{-d' m_*}
$$
para $A$ fijo grande. Junto con (Multiescala), esto controla a la vez el valor absoluto del precio centrado por $C b m_*$ y la oscilación de cada óptimo por $C b^2m_*$. El desvío a edad $u$ respecto de la llegada es la diferencia transversal entre $-u$ y cero, dominada por esa oscilación. Las razones a $saw$ y $sw$ quedan acotadas por $CLM^{-1-\alpha}$ y $CLM^{-\alpha}$. Se fija $M$ después de $L,\varepsilon$. Si $m_*<2$, entonces $N$ está acotado por una constante de $M$ y basta agrandar el prefactor de la probabilidad. No se reemplazó $w_a(r)$ por $a$.

## 2. Paso al pasado infinito y colas

**N079, líneas 54–72.** Las cuatro cuartas partes del intervalo de radio $a_l$ tienen masa comparable para $dv'$ por N068, línea 11. Cada cuarto exterior aporta $\ge d_2 w_l$. Si $w_l\le C_D w_{l+1}$ por N067, líneas 3–7, se puede tomar $L\ge8 C_D$, con $N_{l+1}/N_l\ge2$ y $s_{l+1}w_{l+1}/(s_lw_l)\ge8$. El $L$ así fijado entra en el resultado anterior. En la edad común $s_l$ la fila del precio mayor hacia $n$ menos la del menor hacia cero es a lo sumo
$$
 n-(d_2-2\varepsilon)s_lw_l<0.
$$
El precio mayor es el horizonte largo en el lado negativo y el corto en el positivo. El intercambio de colas conserva el premio conjunto, incluidos ambos datos iniciales, y da $F_{\rm mayor}(0)+F_{\rm menor}(n)\ge F_{\rm mayor}(n)+F_{\rm menor}(0)$ para las alturas finales de entrada lineal. Quedan exactamente los signos de las líneas 58–59. Aquí un control del origen del óptimo largo por sí solo no justificaría el cruce.

La suma de errores cuesta $C\sum_l e^{-d2^lN}\le C'e^{-dN}$ para $N\ge1$. Por N031, líneas 3–20, en el ambiente común y para $n$ fijo,
$$
 \|Y^{r\pm a_l}_{s_l}(n)-S_n\|_1
 \le n a_l+\|Y^r_{s_l}(n)-S_n\|_1\longrightarrow0.
$$
Una única subsucesión casi segura para ambos signos basta en la intersección de éxitos. No se toma un límite en $n$ dentro de este paso. Finalmente $x/a\ge4n$ y $C_3\ge1/d_2$ garantizan el cruce. La identidad $F_z(i)=-zi+W_s^i(z)$ da error total $\le na+2\varepsilon C_3x\le3x/4$. Con $N=C_3\min(a_0x,x^2/(4n))$ se obtiene la cola, absorbiendo $N<1$.

**N079, líneas 74–91.** Para $Y=S_n-rn$ la cola de $|Y|/\sqrt n$ sobre $y\ge1$ es $\le Ce^{-dy}$, suficiente para Taylor centrado con $|u|\sqrt n\le d/2$. En el otro rango y con $|u|\le d/4$, la integral de $|u|e^{|u|y}\mathbb P(|Y|>y)$ hasta $n$ es $\le C|u|\sqrt n\, e^{Cnu^2}$ por completar el cuadrado y la parte posterior a $n$ está acotada. El logaritmo del prefactor es $O(nu^2)$ por la separación de cero. La cola integrada da $C(\sqrt{np}+p)$ en norma $p$. Para $p\ge\log(2+n)$ la unión cuesta a lo sumo $e$. Para $p$ menor, el costo de cada nivel del encadenamiento incluye $2^{l/(p+l)}\le2$ y la parte lineal suma $O(\log^2(2+n))=O(\sqrt n)$. La misma partición sirve para sufijos, usando traslación, sin reversibilidad espacial ni independencia de incrementos.

**N079, líneas 93–117.** N029, líneas 20–35, permite el parámetro positivo proporcional a $\min(x/t,1)$. El lado negativo sólo necesita $x\le jt$. Con $m'=\lfloor\epsilon x^2/t\rfloor$ y $\epsilon x^2/t\ge2$, se tiene $\epsilon x^2/(2t)\le m'\le t$ si $\epsilon\sup j^2\le1$. Como $B_s\le C\sqrt s$ a $s\ge1$, el logaritmo de la cota por copias es a lo sumo
$$
 (\epsilon\log2-d_1\sqrt{\epsilon/2})x^2/t,
$$
negativo para $\epsilon$ pequeño. Una comprobación independiente más corta de ambas colas de $W_t$ usa (Recta) de N017, líneas 53–83, y $|\mathbb E W_t-jt|\le C B_t\le C'\sqrt t$ por N068. Para $x>2C'\sqrt t$ basta Chernoff alrededor de la media, y por debajo basta una constante mayor.

El alcance del destino es Poisson de media $t$. Para $m=\lceil4(t+x)\rceil$ el error de la entrada en ese cono se domina por el máximo de sufijos centrados en $[-m+1,0]$, y $m\le5(t+x)$. Esto paga el exponente requerido incluso con $x\gg t$. Por N019, líneas 5–28, la actividad en la marca es $f(\eta_0(s-))=1+\eta_0(s-)^+$. Sin diferencias de actividad, las corrientes coinciden. Sin diferencias de gradientes, coinciden las sumas. Las separaciones de medias son $n[v(r+\delta)-v(r)]\ge n\delta\inf v'$ y $n\delta$, con ínfimo positivo en el casco compacto por (Inversas), capítulo 06, líneas 198–204. Una unión en las dos marginales basta, sin sesgo de Palm ni independencia de las esperas.

## 3. Radios temporales decrecientes

**N081, líneas 7–26.** Los parámetros existen por continuidad desde el extremo $(\rho,\epsilon,q,p_0)=(\theta,0,2\theta,1/2)$ tomando primero $\rho<\theta$, luego $\epsilon>0$, después $q<\rho+\theta-\epsilon$ y al final $p_0<1/2$. En N071, líneas 23–40, al sustituir $\theta/16$ por $\zeta>0$, basta que el orden $m$ cumpla $m\zeta>1$ y $m\xi>1$. En las líneas 45–67 el exponente geométrico pasa a $\theta(1-2\xi)-\zeta>\rho$ con $\xi,\zeta$ suficientemente pequeños. Para $0<\delta\le2$ se absorbe $CW\delta^\rho D_*^\xi$ contra medio descuento por maximización, a costo
$$
 C W^{1/(1-\xi)}\delta^{(\rho+\theta\xi)/(1-\xi)}.
$$
La potencia de $\delta$ supera $\rho$. Para la conexión se suma la cota superior del mismo camino al minorante sin descuento, lo que controla la oscilación interna aunque los desplazamientos de las piezas se cancelen. Ajustando constantes se recupera el descuento en la cota con $-P$.

**N081, líneas 28–33.** Para una duración interior $w\asymp T$ y cada radio de la lista, $d\ge\lambda^q/2\ge T^{-q}/2$. La condición estricta $q<2\theta$ permite elegir $\delta_0\in(q/(4\theta),1/2)$ en N076, líneas 15–40. Entonces
$$
 d^{-1/4}\le C T^{q/4}\le B_w^{\delta_0},\quad
 dR_w\ge cT^{2\theta-q},\quad
 B_w^{-1}d^{-p_0}\le C T^{q p_0-\theta}\longrightarrow0.
$$
El cambio de unidades entre $w$ y $T$ cuesta factores fijos. Al achicar $\lambda_0$ se supera también el mínimo admisible de inclinación. El control de orígenes falla con probabilidad $O_m(d^{m/4})$ porque se puede subir el orden de momentos incluso si el $\alpha$ de N068 es pequeño. Por N055, líneas 3–9, en cada una de $O(1/d)$ ventanas espaciales el costo en norma $m$ es $O_m(\sqrt d\, B_w)$. Se paga $O_m(d^{m(1/2-p_0)-1})$ para exceder una fracción fija de $d^{p_0}B_w$. El sesgo de inclinación cuesta $O(d^{3/4})$. N076, líneas 87–100, permite la reflexión para la otra punta, pues $dR_w\to\infty$ cubre una fila adicional y el precio de una fila se absorbe por la tercera desigualdad. Este argumento evita intercambiar un límite superior a radio fijo con el radio móvil.

Hay $O(\lambda^{-2}(1+|\log\lambda|))$ pruebas. Como $d\le 2\lambda^{\theta-2\epsilon}$, se puede elegir $m$ después del orden de fallo deseado. Los accesos cuestan $O(e^{-cT})$ antes de la unión. Los momentos de (Puentes) y de la envolvente anterior pagan $\lambda^{-\epsilon}$ como umbral, subiendo de nuevo el orden. El acceso en el compacto continuo lo suministra N073, línea 16.

**N081, líneas 35–51.** En la malla común de N073, líneas 34–52, los huecos tienen duración $\le3\lambda T$ y $\delta\le C\lambda$. La punta prescrita en cada hueco está acotada en unidades transversales. Para la conexión sumo las dos desigualdades con signos opuestos de $P$ y obtengo $D_{\rm con}\le C\lambda^{\rho+\theta-\epsilon}$. Las conexiones pueden por tanto unirse dentro de la ampliación espacial. Dan al óptimo total precio $\ge-C\lambda^{-\epsilon}$. Suprimir sólo un borde deja un intervalo con la otra punta exterior prescrita, de precio $\le C\lambda^{-\epsilon}$. Por resta cada borde tiene $P\ge-C'\lambda^{-\epsilon}$ y $D_{\rm opt}\le C\lambda^{\theta-\epsilon}$. No se pide todavía que las puntas interiores del óptimo sean acotadas.

La distancia transversal en cada fecha interior es ahora $\le D_{\rm opt}+\lambda+2/R+C\lambda^{\rho+\theta-\epsilon}\le D_{\rm opt}+C'\lambda^q$, pues $q<2\theta<1$. Es menor que el radio máximo para $\lambda$ pequeña. El radio diádico superior, respetando el mínimo, cuesta $C(D_{\rm opt}^{p_0}+\lambda^{q p_0})$. Al restar los valores de ambas consultas queda por cada borde
$$
 \sup_{D\ge0}(C D^{p_0}-k\lambda^{-\theta}D)
 =\lambda^{\theta p_0/(1-p_0)}\sup_{z\ge0}(Cz^{p_0}-kz).
$$
Se invierten las consultas. Con las otras dos potencias $\rho-\epsilon$ y $qp_0$, esto prueba el módulo anunciado. El caso extremo $\lambda=1/T$ queda cubierto por las desigualdades estrictas en la comparación de filas. No se alcanza $\gamma=\theta$ por esta prueba.

Por N073, líneas 54–67, en el fallo a paso $\lambda_T\asymp T^{-1/10}$ la contribución a norma $p$ se acota por $2\|\sup |U_T^+|\|_{2p}\mathbb P(\text{fallo})^{1/(2p)}$ en el compacto ampliado. Se toma orden de fallo mayor que $2p\gamma$. La norma corresponde a $H^+$ antes del centrado, y el crudo con $-\infty$ se compara en probabilidad. Bajo (CU), $w_h\asymp h$ da $B_t\asymp t^{1/3}$ y permite la potencia inferior $1/3$ en (Reloj). El ejemplo con $\theta=8/25$ da exactamente $77/300,51/200,72/275>1/4$ y $17/120<18/125$ en la inclinación. Queda verificado el orden $T^{-1/40}$ para la interpolación. No se deduce de aquí la ley límite.

## Textos y control de versión

Todas las fechas son del 14 de diciembre de 2026, UTC−03. Se recalcularon los SHA-256 de los archivos leídos contra VERSIONES.tsv. Las rutas que comienzan por número son de la carpeta prueba.

| Versión | Texto | Hora | SHA-256 |
|---|---|---|---|
| N017 | [01_modelo.md](../prueba/01_modelo.md) | 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N018 | [02_apoyo.md](../prueba/02_apoyo.md) | 18:35:39 | `17a5597754487839154366b695384d7c5163c20d041ed35a1bdf6c6d89bf6914` |
| N019 | [03_equilibrio.md](../prueba/03_equilibrio.md) | 18:43:54 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| N029 | [04_listas.md](../prueba/04_listas.md) | 18:50:29 | `8498e4198f10e151bcafb624a87c404afacc072d8f365c456a45f5baee257812` |
| N030 | [06_velocidad.md](../prueba/06_velocidad.md) | 18:54:04 | `854da77aad4e8c0db2a4fd0667c81f957ff320fa7e63e6fe49118dcb74d82012` |
| N031 | [07_encaje.md](../prueba/07_encaje.md) | 18:56:41 | `2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854` |
| N055 | [16_difusivo.md](../prueba/16_difusivo.md) | 19:30:53 | `035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149` |
| N063 | [19_replicas.md](../prueba/19_replicas.md) | 20:39:29 | `fc1d77cac1e6a6401a026dcd8a18631c65b9453bae65e8547c774881f892af60` |
| N067 | [21_duplicacion.md](../prueba/21_duplicacion.md) | 20:45:24 | `c5bc3bcceeb6fc6052903e6e9397ee63d6c898f3e56ab23cc87fc09bdce648b8` |
| N068 | [22_escalas.md](../prueba/22_escalas.md) | 20:46:50 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| N076 | [23_puentes.md](../prueba/23_puentes.md) | 20:56:07 | `adf0a143f3460292679926aa96087ac66b82ee9a2b2c373d09bd5c74d8373099` |
| N071 | [24_tramos.md](../prueba/24_tramos.md) | 20:50:43 | `8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a` |
| N078 | [25_excesos.md](../prueba/25_excesos.md) | 20:56:08 | `4ef92aba93c3821ebfec5ea82c83b0ddfc8debb411e4820a6a09f583c663d2bb` |
| N073 | [26_cuatro.md](../prueba/26_cuatro.md) | 20:54:22 | `cd5d885f26906a7bf1aa6659ee579f0eb629d1415311efb979aa13da627069a9` |
| N079 | [27_bernstein.md](../prueba/27_bernstein.md) | 20:57:47 | `07c7c1335c95de365106d8ba51db3cef6a6fa14880ee295b2138dd02aa5ea60b` |
| N081 | [modulo.md](../alternativas/modulo.md) | 20:59:17 | `c84d3480b8f369f77991bcd5710a8830f14d9768f52aefefb0b312e0a14016ca` |
