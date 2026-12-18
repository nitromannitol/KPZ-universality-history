# Segunda lectura independiente de N066 y N067

**Dictamen del 14 de diciembre de 2026.** Verifico la implicación de los insumos enumerados abajo a (Duplicación), localmente uniforme en el interior, sin (CU). La prueba admite duraciones arbitrarias bajo (Corto). No encontré una brecha que requiera fortalecer las hipótesis. El dictamen se limita a estas dos reconstrucciones, sin volver a certificar los insumos ni anticipar consecuencias sobre la curvatura.

Versiones en `prueba/`, horas de Santiago, SHA-256 y numeración desde el título.

| Archivo | Modificación 2026-12-14 | SHA-256 |
|---|---|---|
| `20_inmovilidad.md` | 20:42:53 | `66f91f32d30bd314517935d7e616684939586aa220e09c4dc0e4689b02138665` |
| `21_duplicacion.md` | 20:45:24 | `c5bc3bcceeb6fc6052903e6e9397ee63d6c898f3e56ab23cc87fc09bdce648b8` |

## Insumos concedidos

Las referencias siguientes designan el archivo por su prefijo. Los relojes son de Poisson independientes de tasa uno. La entrada a precio $z$ es ordinaria, con gradientes de media $z$ y flujo $v(z)$, independiente de todo el futuro. No hace falta una realización simultánea en todos los precios. Trabajo con sucesiones deterministas $r$ en un compacto $K\Subset I$, $h\downarrow0$, $T>0$. Fijo primero un compacto mayor interior que contenga los intervalos $[r-3h,r+3h]$ a partir de cierto índice.

* 01, líneas 5–22, para el alcance, la composición y los encuentros, con $H$ y cobros en $(a,b]$. 03, líneas 12–18, 67 y 133–138, para estacionariedad, flujo y (Poisson-cx). 06, líneas 198–204, para $v\in C^1$ y $v'$ estrictamente creciente en $I$.
* 04_listas, líneas 9–25 y 65, para la martingala sin recortar y la inversión de la lista de cobros. 13, líneas 57–75, para (Viaje) y (Piso). 15, línea 127, para la asociación de los relojes. 16, líneas 3–9, para (Difusivo), incluido el máximo espacial en todo orden finito.
* 18, líneas 3–28, 36–42 y 56, para (Tránsito), (Franja), la comparación al plazo final y los límites laterales. 19, líneas 93–109, para (Local-exacto) y (Escala-propia). Se excluye la aplicación condicional de la línea 111.

## N066

**20, líneas 3–24.** Con $B=1/h$, $R=B^2$, para cada $N$ fijo se tiene finalmente $NTw_h\le R$. Así $U_r(NT)\le 2CB$ y el radio de control de los óptimos es $R$, con constantes independientes de $N$. Primero fijo una tolerancia para la desviación de un óptimo hacia $\lfloor cNT\rfloor$ y para el déficit de su tránsito. El eje de la franja cambia a lo sumo una fila al redondear. Para quitar la entrada controlo la oscilación en ese radio determinista por (Difusivo), y sólo después aumento $D$. Con $D$ ya fijo, (Franja) en ambas orientaciones cuesta $C(1+\sqrt D)B$ y permite fijar $D'$. Ambos controles simultáneos fallan con probabilidad a lo sumo $1/5$.

Si el fallo en una celda tuviera probabilidad $\ge p>0$, bastan $k=O(1+D/\delta)$ traslaciones enteras por corte, independientes de $N$ en cantidad. Añadir marcas conserva todo camino anterior y sólo puede mejorar su premio aun con $r<0$, pues se conservan los desplazamientos. Las ausencias son decrecientes y la probabilidad conjunta es al menos $p^k$. Se puede restringir primero a filas finitas y agotar luego los orígenes. Elegidos $M\epsilon>D+2D'$ y luego $N$ con
$$
 1-(1-p^{kM})^{\lfloor N/M\rfloor}>1/2 ,
$$
se pasa al índice grande de la subsucesión para ese único $N$. La independencia sólo se usa entre losas. El bloque de fallos corta el camino largo dejando un prefijo anclado en cero y un sufijo anclado en $NT$. El precio total sería menor que $-DB$ en un evento de probabilidad positiva. No se piden máximos sobre intervalos con ambos extremos temporales libres.

**20, líneas 28–58.** La diagonal $\delta_i$ puede elegirse escalonada y lenta. Hay finitos destinos por celda y casi seguramente finitas palabras hacia ellos. Al retroceder desde $km$, $x_l$ es medible en los relojes estrictamente posteriores a $lT$. Condicionalmente en éstos la traducción a $x_l$ conserva la ley conjunta del éxito y el desplazamiento, también cuando se asigna el valor ficticio. Por inducción hay copias independientes y $x_0=\sum_lD_{i,l}$. El perfil a tiempo $lT$ es independiente de $x_l$. No se requiere que lo sea del éxito de las búsquedas.

Para $A_u(y)=h_y(u)-h_0(0)+ry-ju$, el precio de la trayectoria elegida en la losa $l$ da
$$
 A_{lT}(x_l)\ge A_{(l-1)T}(x_{l-1})-\delta_i B-O_l .
$$
La corrección se hace sobre el perfil después de llegar y antes de recomenzar. El costo medio de $O_l$ se calcula sin indicador, en un centro independiente del perfil. El de $X^{(k)}$ usa $|km-\lfloor ckT\rfloor|\le k$ y es $\le C(B+\sqrt k)$. Por centrado y (Piso), $\mathbb E S(x)^+\ge d\sqrt{|x|}-C$ en ambos sentidos. Se condiciona esta última estimación en todos los relojes posteriores a cero. Para el evento $E_k$ de éxitos resulta
$$
 d\,\mathbb E[\sqrt{|x_0|/R}\,\mathbf1_{E_k}]
 \le C(1+\sqrt k/B)+k\delta_i+Ck(\sqrt{\delta_i}+1/B)+C/B .
$$
Se toma primero el límite superior a $k$ fijo. Para $k=1$ el fallo tiene desplazamiento cero. Para $k>1$ se trunca la raíz a altura fija antes de eliminar $\mathbf1_{E_k}$. Así todo límite subsecuencial $D$ produce sumas de copias independientes ajustadas uniformemente en $k$. Si su función característica tuviera módulo menor que uno arbitrariamente cerca de cero, las potencias contradirían la equicontinuidad en cero. Dos frecuencias de razón irracional fuerzan una constante y el ajuste de las sumas fuerza cero. Esto excluye incluso orígenes raros muy alejados sin pagar su momento en el fallo.

**20, líneas 62–93.** Para $|z-r|\le h/4$ el error de la recta de apoyo es como máximo $Thw_h=o(B)$ y el corrimiento del destino es $\le Tw_h+1=o(R)$. Los dos máximos de oscilación en radios deterministas $\eta R+2$ tienen norma uno $\le C(\sqrt\eta B+1)$. Se deja $\eta\downarrow0$ después del límite en la sucesión. Así $X_z(T)^-/B\to0$ en probabilidad y en primera norma por la cota de segunda norma. La media cero da (Inmovilidad).

Para la lista de la línea 75 importa distinguir el centro de su altura aleatoria. Con $A_i=zi$ en una celda de centro $b$ y radio $\rho=o(R)$, $V_z(A)$ se calcula restando $h_b+zb$ **dentro de la esperanza**, de media cero aunque $|b|$ sea enorme. De ahí $0\le V_z(A)\le C\sqrt{\rho+1}$. La comparación en 18, líneas 36–42, aplicada sólo a $T$, cuesta $\mathbb E|X_z(T)|+C\sqrt{\rho+1}$. Para todo $\lambda>0$ fijo, Jensen y Doob dan
$$
 \mathbb P\{\sup Z_z>\lambda B\}
 \le \frac{\mathbb E M_T^+}{\lambda B-V_z(A)}=o(1)
$$
para los sufijos considerados. Esto usa la desigualdad débil de Doob. Para los prefijos, la lista reflejada termina en $-i$ o $-i-1$, con pérdida a lo sumo $|z|$. Si al invertir queda una marca en el extremo abierto, se prolonga la trayectoria por permanencia hacia atrás una cantidad que tiende a cero. El extremo determinista del horizonte carece de marcas casi seguramente. Los dos límites de cada corte son admisibles por aproximación.

Las dos puntas del testigo quedan con alta probabilidad en radios deterministas $o(R)$ por (No-traslación). Los mayorantes a $r$ para prefijo y sufijo y la suma $\ge-\delta_iB$ dan cotas bilaterales simultáneas. Los mayorantes a $r\pm h/4$ sobre el prefijo acotan su desvío, pues $B/h=R$. Se elige después $\eta_i\downarrow0$ con $\eta_iR\ge2$. La existencia de alguna barrera es local a la franja. La trayectoria seleccionada para probar su probabilidad no necesita serlo.

**20, líneas 97–109.** Tras trasladar el destino a $m$, para $n=|a|$ la entrada $S(a)$ tiene ley $Q$ si $a<0$ y $-Q$ si $a>0$, con $Q$ como en 13, línea 57. A tiempo $n/c$ el costo de (Viaje) dividido por $B$ tiende a cero. El test $(\pm x/B-L-1)^+$ aplicado a la corriente centrada es convexo para ambos signos. (Poisson-cx) da un minorante que converge, al extraer $r\to r_0$, a la esperanza del exceso sobre $L+1$ de una normal de varianza $d v(r_0)/v'(r_0)>0$. La cota de segunda norma y Cauchy–Schwarz dan probabilidad inferior positiva. Este paso requiere más que el piso de primera norma. El evento de conexión usa sólo relojes futuros. Las oscilaciones en las puntas cuestan $o_{\mathbb P}(B)$ sin condicionarlas al éxito. Si persistiera la conexión, la intersección con $S(a)>(L+1)B$ forzaría $X_r(T)>B/2$ con probabilidad separada de cero.

## N067

**21, líneas 12–24.** En la corona $sR\le\sup|i(u)-a_n-cu|\le2sR$ el desvío del sufijo respecto de su propia duración tiene módulo al menos $sR-2\eta_iR-1\ge(s-2)R$. Se toma $z-r$ con su signo, de módulo $h/4$. El prefijo a $r$ y el sufijo a $z$ tienen cada uno un extremo temporal fijo, incluso si el máximo se toma justo antes de una marca. Se asigna entonces la marca al sufijo y se usa el límite lateral. El descuento es $\ge (s-2)B/4-hTw_h$. El costo de (Franja) es $C\sqrt s\,B$ para los tres precios. Para $s$ suficientemente grande según $L$, una trayectoria con $Z_r\ge-LB$ exige un exceso de orden $sB$. La suma diádica da la segunda cola. Para la primera se usa esta misma salida con $L=1$ y, en el centro, (Franja) a umbral $AB$. Así $\sup_n\mathbb E Y_n$ tiene una cota independiente del $L$ que se elegirá después. No se multiplica el error por el número de destinos.

**21, líneas 29–47.** Los dos centros de cada par tienen desfase normalizado en módulo tendiente a uno, con ambos signos válidos en (Cruce-costoso). La convergencia de $\mathbb E G_l^\sigma$ es uniforme por traslación. Al restringir a la unión de franjas, perder un máximo positivo o una conexión exige una salida respecto del eje del destino. Las barreras ya son locales. La diferencia entre las versiones de $V$ tiene norma $p$ a lo sumo la suma de sus normas $2p$ por la raíz de orden $2p$ de la probabilidad de alteración. Los dominios disjuntos en espacio y tiempo dan independencia aunque una fila se lea en épocas distintas. Para el incremento de $A$ a $2A$ se usan las clases de $2A$. Por expansión a orden par $2q\ge p$ y la desigualdad triangular, los costos son $\le C_{q,L}\sqrt k\, A e^{-d_{q,L}\sqrt A}$, sumables. La convergencia en norma a $k$ fijo y la constancia de la cota en $k$ prueban (Sumar-celdas).

**21, líneas 51–64.** Para $k\ge1$ la holgura inicial al índice exterior $2k$ es de al menos $\lceil R\rceil$ respecto del centro y la final al más cercano es de al menos $\lceil R\rceil-1$. Las franjas son disjuntas y ordenadas en todo tiempo. Al cruzar cada barrera desde fuera se tiene coincidencia de fila después de una marca, pues los saltos son unitarios y no hay dos marcas simultáneas en distintas filas. Se pueden elegir encuentros en orden desde fuera hacia dentro, aunque luego haya reencuentros. Al empalmar se cobra la marca exactamente en el tramo que termina, sea por salto o por permanencia. No se condicionan estimaciones a esos cortes.

Si $b>0$ pares se conservan, el precio de cada tramo en unidades de $B$ se acota completándolo hasta las dos épocas deterministas.

| Tramo | Cuántos | Cota por tramo |
|---|---:|---|
| Hasta el primer encuentro | 1 | $1+Y_j$ |
| Del exterior al interior de un par | $b$ | $2-L$ |
| Entre dos pares | $b-1$ | $2+Y_j$ |
| Desde el último encuentro hasta $m$ | 1 | $1+Y_0$ |

En la segunda fila la conexión completada empieza en la celda exterior y termina en la interior. En las filas primera y tercera $j$ es el índice exterior del par al que se llega, distinto en cada pago. El total constante es $4b-Lb$. Agregar los demás $Y$ y $4$ por par descartado preserva la cota. Si $b=0$ basta $Y_0$. Se obtiene una sola desigualdad válida para todas las trayectorias, también con $k=0$.

**21, líneas 68–98.** Con $\mathbb E Y_n\le C_0$ fijo se elige $L>2(2C_0+44)$ y recién después se exige $\mathbb E G_l^\sigma\ge1/2$. Los costos de truncación y de momentos pueden depender de ese $L$. Para $p>4$,
$$
 \mathbb E(D_k^\sigma-10k)^+
 \le \frac{\mathbb E|D_k^\sigma|^p}{(10k)^{p-1}}
 \le C_{L,p}k^{1-p/2}.
$$
La suma da un mismo $F$ integrable para todos los orígenes. Se tiene $|x|/R<(2k+3)\lceil R\rceil/R\le4k+6$, de donde $-30k\le36-6|x|/R$. Para el equilibrio ordinario de $z=r\pm3h$ el costo por corona del exceso de $S_z(x)/B$ sobre $|x|/R$ es $O(2^{l(1-p/2)})$, sumable ya con $p>2$. El cambio de precio consume otros $3|x|/R$. Queda margen en la penalidad.

La identidad de la línea 90 se comprueba antes de promediar. El máximo vale $h_m(T)-h_0(0)+rm-jT$ en el equilibrio de $z$, pues los términos en $x$ se cancelan exactamente. Al sumar las medias para ambos precios también desaparece el redondeo de $m$. El lado izquierdo vale $T\int_0^{3h}w_u\,du\ge hT w_{2h}$. Si faltara duplicación local uniforme, la selección $T=R/\sqrt{w_hw_{2h}}$ estaría bien definida por monotonía estricta y daría
$$
 Tw_h/R=\sqrt{w_h/w_{2h}}\to0,\qquad
 hT w_{2h}/B=\sqrt{w_{2h}/w_h}\to\infty .
$$
Es incompatible con la cota recién probada en esa misma sucesión. No se empleó una comparación previa entre $w_h$ y $h$, una ley límite espacial ni una tasa cuantitativa de (Cruce-costoso).
