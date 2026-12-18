# Marcadores armónicos y cruce de un bloque de discrepancias

**Resultado parcial sin (CU).** Se construyen dos leyes de origen en el anillo mediante récords de torsión unitaria. Cada una tiene un transporte exacto hacia atrás. Al comparar dos pendientes se obtiene una tasa de cruce con el bloque intermedio, y una cota para contactos simultáneos en los que los dos orígenes anteriores tienen sus rangos en cierto orden. Persiste el otro orden, incluidos casos de empate de rangos. La reducción no demuestra por sí sola la cota de [multilineas.md](multilineas.md) §24 (Difusion).

## 1. Un origen único sin deshacer empates al azar

Sean $P\ge2$, $k\in\mathbb Z$, $r=k/P$ y $h$ una altura entera de torsión $-k$ en el levantamiento a la recta. Usamos $\Phi_i$ para la marca directa en el residuo $i$ del anillo y $\Psi_i$ para la marca traspuesta en una máscara $b_j=\max(a_j,a_{j+1})$ como en [etiquetas_anillo.md](etiquetas_anillo.md) §2. Al sonar $i$, la marca traspuesta aumenta $b_i$ en uno y reemplaza $b_{i-1}$ por $\max(b_{i-1},1+b_i)$ usando valores anteriores. Todo se entiende en cada levantamiento de la marca, respetando las torsiones. La máscara será independiente del directo, con gradientes enteros estacionarios cíclicos de la dinámica traspuesta. Sólo importa salvo una constante. Para elegir varias torsiones consecutivas en orden dentro de una línea usamos [etiquetas_anillo.md](etiquetas_anillo.md) §§1–2.

Sea $\sigma\in\{-,+\}$, identificado con $-1,+1$. Con una máscara $b^{k+\sigma}$ de torsión $k+\sigma$ pongamos $Q_j=h_j+b^{k+\sigma}_j$. Su torsión es $\sigma$. Tomamos como marcador $X^\sigma(h,b^{k+\sigma})$ el residuo que cumple
$$
\begin{array}{ll}
Q_j>\sup_{l>j} Q_l & (\sigma=-),\\
Q_j>\sup_{l<j} Q_l & (\sigma=+).
\end{array}
$$
Existe un único residuo de ese tipo. En efecto para torsión $+1$ el máximo acumulado desde $-\infty$ es finito, entero, no decreciente y de torsión uno. Tiene un solo salto de tamaño uno por período. Para torsión $-1$ se invierten los índices.

Denotamos por $u^\sigma(h)$ la ley del marcador al promediar sobre la máscara y abreviamos $u$ cuando el signo y la torsión se sobreentienden. Sean
$$
\chi_i^-(h)=\mathbf1_{\{\eta_i>0\}},\qquad
\chi_i^+(h)=\mathbf1_{\{\eta_i\ge0\}},\qquad
\kappa_i(j)=j-\chi_i(h)\mathbf1_{\{j\equiv i\pmod P\}} .
$$
El subíndice $i$ de $\kappa_i$ corresponde a la marca, y $\kappa_i$ usa el mismo signo que el marcador.

**Transporte.** Se tiene
$$
X(h,\Psi_i b)=\kappa_i(X(\Phi_i h,b))\pmod P ,
\qquad
\sum_{i=1}^P\big[(\kappa_i)_\#u(\Phi_i h)-u(h)\big]=0.
\tag{Origen}
$$
En el segundo miembro, $\#$ denota la imagen de una medida. Para probar la primera fórmula, en cada par $i-1,i$ la lista de valores $Q$ con marca directa es
$$
Q_{i-1},\quad\max(h_i,h_{i-1})+1+b_i.
$$
La lista con marca traspuesta es
$$
\max(Q_{i-1},h_{i-1}+1+b_i),\quad h_i+1+b_i .
$$
En los demás lugares no hay cambios. El máximo en el par es el mismo. Para torsión positiva gana el primer lugar que logra el máximo al recorrer desde la izquierda, si hay récord en el par. Para torsión negativa gana el primero desde la derecha. En ambos sentidos, si no hay récord la sustitución conserva el máximo del tramo y no crea un récord. Si había un récord en $i-1$ en la lista directa se conserva. Si lo había en $i$, al comparar los dos términos que producen el nuevo valor se obtiene precisamente $\kappa_i(i)$. Se usan aquí los empates en la dirección indicada y que no puede haber dos récords en el par, al ser dos residuos distintos. Al promediar en $i$ y en la máscara, la estacionariedad de sus gradientes da la segunda identidad.

En particular, con $\mathcal L$ el generador directo y $e_j$ la masa unitaria en $j$,
$$
\mathcal L u(h)=\sum_i j_i(h)(e_i-e_{i-1}),\qquad
j_i(h)=\chi_i(h) u_i(\Phi_i h).
\tag{CorrOrigen}
$$
Este transporte difiere de (FlujoTres) en [multilineas.md](multilineas.md). Aquí la ley $u$ cuenta un solo origen y el flujo usa su masa posterior.

**Relación con las ganancias.** Acoplemos la máscara de torsión $k$ con la de torsión $k+\sigma$, ordenando las alturas reflejadas en gradientes. En la notación de [multilineas.md](multilineas.md) (TresPerfiles),
$$
p_i(h,b^k)>0\quad\Longrightarrow\quad X^\sigma(\Phi_i h,b^{k+\sigma})=i,
\qquad a_i(h)\le f(\eta_i)u_i^\sigma(\Phi_i h).
\tag{MarcaOrigen}
$$
En efecto, la ganancia estricta indica que $i$ es el único residuo maximizador de $\Phi_i h+b^k$. Si $\sigma=+$, la escalera $b^{k+1}-b^k$ es no decreciente, así que $i$ adquiere un récord estricto desde la izquierda. Se compara también con los demás levantamientos del mismo sitio, estrictamente menores en el pasado espacial por la torsión. Para $\sigma=-$ se invierte la orientación. La última desigualdad se sigue de $p_i\le f(\eta_i)$ y del acoplamiento.

## 2. Cruce de un bloque de discrepancias por un marcador

Tomamos dos perfiles directos enteros $h^r,h^s$ en un equilibrio conjunto ordenado, con los mismos relojes y ley ordinaria, para $r=k/P<s=l/P$. Escribimos
$$
\delta=s-r,\quad G=P\delta=l-k,\quad
D_i=\eta_i^s-\eta_i^r,\quad d_i=f(\eta_i^s)-f(\eta_i^r),\quad
\beta_i=h_i^r-h_i^s .
$$
Entonces $\beta_i-\beta_{i-1}=D_i\ge0$, $\beta$ tiene torsión $G$ y baja en $d_i$ en los levantamientos de una marca en $i$. No elegimos una discrepancia típica por Palm. Los marcadores de §1 pueden elegirse con un signo en cada pendiente. Usaremos superíndices $r,s$ para distinguirlos y ocultaremos el signo respectivo.

Definimos $c_r=\mathbb E\sum_i j_i^r$, $c_s=\mathbb E\sum_i j_i^s$, con $j$ dado en (CorrOrigen). Se tiene
$$
\boxed{\begin{aligned}
\mathbb E\sum_i (d_i-D_i\chi_i^r)u_i^r(\Phi_i h^r)
 &= v_P(s)-v_P(r)-\delta c_r,\\
\mathbb E\sum_i (D_i\chi_i^s-d_i)u_i^s(\Phi_i h^s)
 &= \delta c_s-v_P(s)+v_P(r).
\end{aligned}}
\tag{CruceOrigen}
$$
Los factores entre paréntesis son no negativos, por la regla de $f$. En particular $c_r$ y $c_s$ son las derivadas laterales de $v_P$ en el lado del signo de cada marcador.

**Prueba.** Para cualquiera de las dos pendientes del marcador, la suma $\sum_i(\beta_i-\delta i)u_i$ menos $\beta_0$ es estacionaria y acotada en módulo por una constante dependiente de $G$. Aplicamos el generador al primer término. Por (CorrOrigen) y usando el valor posterior de $u_i$ al multiplicar el incremento de $\beta_i$ resulta
$$
\sum_i(D_i-\delta)j_i-\sum_i d_i u_i(\Phi_i h).
$$
El generador de $\beta_0$ tiene media $v_P(r)-v_P(s)$ por compensación. Sustituyendo ambas elecciones del marcador da las identidades. Para identificar la derivada derecha en $r$ usamos el mismo perfil $h^r$ con un superior de masa $k+1$. Entonces $D_i\in\{0,1\}$ y $d_i=D_i\chi_i^+(h^r)$, así que la primera identidad da $c_r=P[v_P(r+1/P)-v_P(r)]$ para signo $+$. La derivada izquierda se obtiene con un perfil inferior de masa $k-1$ y la segunda identidad, pues $d_i=D_i\chi_i^-(h^r)$ al usar $h^r$ como extremo superior. Las velocidades son afines en cada celda por [objetivo.md](objetivo.md) §3.2. Para estos acoplamientos auxiliares se puede empezar con la ley estacionaria dada y añadir una unidad o retirarla en un sitio uniforme. En los promedios temporales el perfil original conserva su marginal y la diferencia sólo tiene $P$ estados posibles, así que hay una ley conjunta estacionaria ordenada con esa marginal.

## 3. Dos contactos y el orden de sus orígenes anteriores

Dados los dos perfiles de §2, usamos máscaras independientes entre las líneas $r$ y $s$, y para cada marca de prueba $i$ mantenemos fija la máscara en el cálculo anterior y posterior de su propio marcador. Sean $X,Y$ los orígenes antes de la actualización directa en $r,s$ respectivamente y $X',Y'$ los orígenes después de actualizar ambas en $i$. Ponemos
$$
I_i=\mathbf1_{\{X'=i\}},\quad J_i=\mathbf1_{\{Y'=i\}},\qquad
x_i=[\beta_X-\beta_i+d_i]_G,\qquad y_i=[\beta_Y-\beta_i+d_i]_G,
$$
donde $[z]_G\in\{0,\ldots,G-1\}$ es el residuo. Los rangos $x_i,y_i$ usan las alturas $\beta_X,\beta_Y$ **anteriores** con el origen de rango en $\beta_i-d_i$ **posterior**. Esto rige también si alguno de los dos marcadores anteriores es $i$. El producto $I_i J_i$ usa los dos marcadores **posteriores**. Los signos se pueden elegir arbitrariamente.

**Proposición.**
$$
\boxed{\displaystyle
\mathbb E\sum_i I_i J_i\,
\mathbf1_{\{x_i>0,\ y_i\ge x_i\}}
\ \le\ \frac{c_s-c_r}{P}.}
\tag{DosOrigenes}
$$
También vale sustituyendo $I_i,J_i$ por los indicadores de ganancias positivas $p_i$ en las máscaras de torsión $k,l$ acopladas como en (MarcaOrigen), dejando intactas las condiciones sobre los rangos.

**Prueba.** Escribimos $K_\beta(v,w)=[\beta_w-\beta_v]_G$. Aplicamos estacionariedad a la media condicional de $K_\beta(X,Y)$ dados los dos directos. En la variación por una marca restamos además
$$
K_\beta(\kappa_i^r(X'),Y)-K_\beta(X,Y)
\quad\text{y}\quad
K_\beta(X,\kappa_i^s(Y'))-K_\beta(X,Y).
$$
Las sumas de sus esperanzas valen cero por (Origen) y por la independencia de las dos máscaras. No se está afirmando que su ley producto sea invariante al moverlas con el mismo reloj. Si $\beta'$ es el nuevo campo, resulta
$$
0=\mathbb E\sum_i\left[
K_{\beta'}(X',Y')-K_\beta(\kappa_i^r(X'),Y)
-K_\beta(X,\kappa_i^s(Y'))+K_\beta(X,Y)
\right].
\tag{Restar}
$$

Actualizar en $i$ sólo aumenta el valor de la lista de récords en ese residuo. Por tanto $X'=X$ cuando $I_i=0$, y análogamente para $Y$. Esto se ve mirando desde el lado del récord. En cada nivel del máximo acumulado, la primera llegada sólo puede cambiar al sitio modificado, y por torsión unitaria todo nivel da el mismo residuo.

Abreviemos $x=x_i,y=y_i$, $e=d_i-D_i\chi_i^r\ge0$, $g=D_i\chi_i^s-d_i\ge0$. El corchete de (Restar) es cero cuando ambos indicadores son cero. Si sólo $I_i=1$, vale
$$
[y]_G-[y-e]_G\le e.
$$
Si sólo $J_i=1$, vale
$$
[-x]_G-[-x-g]_G\le g.
$$
En ambos casos usamos $[z+a]_G-[z]_G\le a$ para $a\ge0$. Si $I_i=J_i=1$, el corchete vale
$$
-[y-e]_G-[-x-g]_G+[y-x]_G
\le e+g-[y]_G-[-x]_G+[y-x]_G.
$$
Este mayorante es exactamente $e+g-G\mathbf1_{\{x>0,\ y\ge x\}}$. Usamos ahora que la esperanza condicional de $I_i$ es $u_i^r(\Phi_i h^r)$ y análogamente para $J_i$. Al sumar y promediar, (Restar) y (CruceOrigen) dan
$$
G\,\mathbb E\sum_i I_i J_i\mathbf1_{\{x_i>0,\ y_i\ge x_i\}}
\le \mathbb E\sum_i(e I_i+g J_i)
=\delta(c_s-c_r),
$$
que es (DosOrigenes).

### 3.1. Qué se pierde en los residuos

De hecho se puede llevar la cuenta de todas las vueltas. Para $0\le a\le G$ escribimos $W(z,a)=\mathbf1_{\{[z]_G<a\}}$. Se tiene $[z]_G-[z-a]_G=a-GW(z,a)$. El mismo cálculo, sin desigualdades, da
$$
\boxed{\displaystyle
\mathbb E\sum_i\left[
 I_i W(y_i,e_i)+J_i W(-x_i,g_i)
 +I_iJ_i\mathbf1_{\{x_i>0,\ y_i\ge x_i\}}
\right]=\frac{c_s-c_r}{P}}
\tag{VueltasOrigen}
$$
con $e_i=d_i-D_i\chi_i^r$ y $g_i=D_i\chi_i^s-d_i$. Por ejemplo, si ambos contactos ocurren, $d_i>0$, $D_i\chi_i^r=0$ e $y_i<d_i$, se paga el primer término aunque falte el orden del tercero. Si $G=1$, la condición del tercero es vacía y las dos cuentas restantes son las de (CruceOrigen).

## 4. Alcance para la covarianza de las corrientes

Para los dos directos estacionarios, la covarianza asintótica por unidad de tiempo de sus incrementos de altura, con $P$ fijo, es
$$
C_P(r,s)=\mathbb E\sum_i a_i(h^r)a_i(h^s)
=\mathbb E\sum_i p_i(h^r,b^k)p_i(h^s,b^l).
$$
Las máscaras de torsión $k,l$ son independientes entre líneas. En efecto las dos martingalas de [multilineas.md](multilineas.md) §24.1 saltan en los mismos relojes. Por compensación el valor esperado de su covariación a tiempo $t$ es el primer miembro multiplicado por $t$. La diferencia de cada incremento centrado de altura y su martingala tiene segunda norma acotada a período fijo por la estacionariedad del corrector, así que Cauchy–Schwarz permite dividir por $t$ y tomar el límite. La segunda igualdad es condicionamiento en los directos.

Con cualquier tope $L>0$, por (MarcaOrigen) y (DosOrigenes) la parte en que ambas ganancias son a lo sumo $L$ y se da el orden $x_i>0,\ y_i\ge x_i$ está acotada por $L^2(c_s-c_r)/P\le L^2/P$. Las mismas cuentas sirven con cada término de (VueltasOrigen) restringido a doble contacto. El orden de los rangos se refiere al origen anterior de cada marcador auxiliar. No se ha demostrado que ese orden valga con probabilidad suficiente bajo las dos ganancias. En particular, cuando $D_i=0$ y $x_i=y_i=0$ no paga ninguno de los tres términos, y para $x_i>y_i$ con $D_i=0$ ocurre lo mismo. Falta además tratar las ganancias altas. No se ha obtenido la cota $C/(P\delta)$ para la covarianza completa.

## 5. Elegir sólo dos unidades entre las pendientes

**Proposición.** Para $G\ge2$ usamos un acoplamiento estacionario ordenado de todos los equilibrios de masas $k,k+1,\ldots,l$, con los mismos relojes directos. Se pueden conservar los dos extremos de §2. En efecto se reparten inicialmente las unidades de discrepancia de esos extremos entre las clases intermedias, una por clase, se usa el orden conservado en el tiempo y se promedian las leyes temporales. La marginal extrema queda fija y, dados sus gradientes, cada estado intermedio sólo añade una elección en un conjunto finito de posibilidades.

Para cada marca $i$ sean $X_i,Y_i$ los representantes de $X,Y$ en $[i,i+P-1]$. Definimos los rangos sin tomar residuos
$$
\bar x_i=d_i+\beta_{X_i}-\beta_i,\qquad
\bar y_i=d_i+\beta_{Y_i}-\beta_i .
$$
Están en $[0,G]$ porque $0\le d_i\le D_i$. Se cumple
$$
\boxed{\displaystyle
\mathbb E\sum_i I_iJ_i\,
\min(\bar x_i,\bar y_i)
\big(G-\max(\bar x_i,\bar y_i)\big)
\ \le\ {G\choose2}\frac{c_s-c_r}{P}.}
\tag{DosUnidades}
$$
Por tanto se paga también el orden contrario si los dos rangos están estrictamente entre cero y $G$.

**Prueba.** Numeramos las clases intermedias por $j=1,\ldots,G$. Sean $D_i^{(j)}$ y $d_i^{(j)}$ las diferencias de gradientes y de corrientes entre los equilibrios de masas $k+j-1$ y $k+j$. Cada clase tiene una única unidad en el período. Por orden de los gradientes e integralidad,
$$
D_i^{(j)}\chi_i^r\le d_i^{(j)}\le D_i^{(j)}\chi_i^s.
$$
La primera desigualdad vale porque la unidad salta cuando la pendiente inferior tiene gradiente no negativo. La segunda vale porque una unidad que salta requiere gradiente estrictamente positivo en la pendiente superior. El argumento cubre ambas convenciones en cada extremo.

Para cualquier subconjunto fijo $A$ de al menos una clase reemplazamos $D_i,d_i$ por sus sumas sobre $A$, $\beta$ por la suma de diferencias de alturas entre las parejas consecutivas seleccionadas y $G$ por $|A|$. Los dos marcadores no cambian. El cálculo de §2 se aplica con $\delta$ reemplazado por $|A|/P$ y con la suma de diferencias de velocidades sobre $A$ en lugar de $v_P(s)-v_P(r)$. Esta suma se cancela igual al añadir las dos identidades. También se aplica §3, por el signo de los dos errores para las clases elegidas. En particular (DosOrigenes) tiene el mismo lado derecho $(c_s-c_r)/P$, cualquiera que sea $A$.

Para cada residuo $Z$ en $[i,i+P-1]$ sea $S_i(Z)$ el conjunto de clases cuya unidad está en $(i,Z]$ o bien está en $i$ y salta en la marca de prueba. Estos conjuntos están anidados a medida que crece $Z$. Sus cardinalidades para $X_i,Y_i$ son $\bar x_i,\bar y_i$, y para el bloque reducido a $A$ basta intersectar los conjuntos con $A$. Si $|A|=2$, el suceso de la izquierda de (DosOrigenes) relativo a los rangos exige exactamente una unidad de $A$ en cada uno de los dos conjuntos. Por el anidamiento se debe elegir una unidad de su intersección y una del complemento de su unión. El número de elecciones es justamente el peso de (DosUnidades). Se aplica (DosOrigenes) a cada par determinista y luego se suma. No se condiciona la estacionariedad en una selección de clases dependiente de los perfiles.

En particular a pendientes con $G\asymp\sqrt P$ y $c_s-c_r=O(P^{-1/2})$, la parte de $\mathbb E\sum_i I_i J_i$ con rangos $x_i,y_i$ distintos de cero cuesta $O(P^{-1/2})$, usando sólo que el peso en (DosUnidades) es allí al menos uno. La condición sobre las derivadas laterales es adicional en esta observación. La estimación deja sin costo los casos en que un marcador anterior coincide en rango con el sitio de la marca posterior para el bloque completo. La selección de clases no los separa.

## 6. Cargar la amplitud completa con niveles de récord

La construcción siguiente usa directamente las dos máscaras que dan las ganancias, y dos perfiles adicionales en la línea directa. Describimos primero el transporte para torsiones de cualquier módulo.

### 6.1. Un marcador con $m$ niveles

Para $m\ge1$ entero y altura $h$ de torsión $-k$ tomamos ahora $b$ de torsión $k+\sigma m$. Para $Q=h+b$ y $z\in\mathbb Z$ definimos
$$
X_z(Q)=
\begin{cases}
\min\{j:Q_j\ge z\},&\sigma=+,\\
\max\{j:Q_j\ge z\},&\sigma=- .
\end{cases}
$$
Estas posiciones son finitas en el levantamiento y $X_{z+m}=X_z+\sigma P$. El marcador toma el residuo de $X_z$ con $z$ uniforme módulo $m$, independiente de los datos. Los niveles de ambas líneas se eligen independientemente. Al probar una marca se usa el mismo nivel antes y después de la marca en cada línea.

**Transporte corregido.** Para una marca en $i$ escribimos $X_z'=X_z(\Phi_i h+b)$ y $\bar X_z=X_z(h+\Psi_i b)$ en el levantamiento. La comparación de los dos pares de sitios de §1 da
$$
\bar X_z=X_z'-\widetilde\chi_i\mathbf1_{\{X_z'\equiv i\pmod P\}},
\qquad
\begin{cases}
\widetilde\chi_i\le\chi_i^-(h),&\sigma=-,\\
\widetilde\chi_i\ge\chi_i^+(h),&\sigma=+ .
\end{cases}
\tag{RamaNivel}
$$
El indicador $\widetilde\chi_i$ se permite dependiente de $h,b,z$ y, fuera del suceso indicado, se toma igual a $\chi_i^\sigma$. En efecto, la primera pareja que alcanza el nivel es la misma en ambas listas, por conservación del máximo local. Si el representante en la lista directa actualizada es $i-1$, se mantiene en la lista traspuesta. Si es $i$ y la búsqueda es desde la derecha, se mueve hacia $i-1$ sólo si $h_i+1+b_i<z$, lo que obliga a $h_{i-1}>h_i$. Si la búsqueda es desde la izquierda, se mueve hacia $i-1$ siempre que $h_{i-1}+1+b_i\ge z$, en particular cuando $h_{i-1}\ge h_i$. Aquí se usa el levantamiento concreto del representante. La comparación no da las igualdades de los indicadores para $m>1$, pues los dos términos pueden superar el umbral aunque uno sea menor.

El promedio de la ley de $\bar X_z$ módulo $P$ sobre las $P$ marcas, la máscara y los niveles uniformes es la ley $u$ anterior a la marca. Esto se obtiene por estacionariedad de los gradientes de la máscara y porque una variación de anclaje entera sólo permuta los niveles módulo $m$. La primera fórmula de (RamaNivel) prueba por tanto (CorrOrigen) con flujo
$$
\widetilde j_i(h)=
\mathbb E_{b,z}\big[\widetilde\chi_i\mathbf1_{\{X_z'\equiv i\pmod P\}}\big].
$$
El promedio usa niveles $z=1,\ldots,m$.

**Velocidad secante.** Si $h$ es un equilibrio de pendiente $r=k/P$,
$$
\widetilde c=\mathbb E\sum_i\widetilde j_i(h)
=\frac{P}{\sigma m}\left[v_P(r+\sigma m/P)-v_P(r)\right].
\tag{SecanteNivel}
$$
En efecto sea $A(Q)=m^{-1}\sum_{z=1}^m X_z(Q)$, ahora sin tomar residuos. Como $X_{z+m}(Q)=X_z(Q)+\sigma P$, al sumar uno a todas las alturas $A$ disminuye en $\sigma P/m$. Así $A(Q)+(\sigma P/m)Q_0$ depende sólo de las diferencias y es integrable a período fijo. Para verlo basta acotar la cantidad de vueltas necesarias para alcanzar cada umbral con $Q_0=0$ por una constante más el rango de los valores en un período dividido por $m$. Los rangos tienen primera media por [multilineas.md](multilineas.md) §1. Al evolucionar sólo la directa, la tasa media de incremento de $A$ es $-(\sigma P/m)v_P(r)$, por estacionariedad del término corregido. Al evolucionar sólo la traspuesta es $-(\sigma P/m)v_P(r+\sigma m/P)$. La diferencia de ambas tasas es la media de los desplazamientos de (RamaNivel) por compensación, lo que prueba (SecanteNivel).

### 6.2. Los dos perfiles interiores

Tomamos $m,n\ge1$ con $m+n<G=l-k$, perfiles directos ordenados de masas $k,k+m,l-n,l$ y las dos máscaras independientes $b^k,b^l$. Sean
$$
r_*=(k+m)/P,\qquad s_*=(l-n)/P,
\qquad L=h^r-h^{r_*},\qquad U=h^{s_*}-h^s .
$$
Las dos escaleras $L,U$ son no decrecientes y de torsiones $m,n$. La lista inferior $h^{r_*}+b^k$ tiene torsión $-m$ y la superior $h^{s_*}+b^l$ tiene torsión $n$. Sea $\beta^*=h^{r_*}-h^{s_*}$ de torsión $G_*=G-m-n$, $D_i^*,d_i^*$ las discrepancias y transferencias de ese bloque interior. Para las listas de prueba usamos niveles independientes uniformes módulo $m,n$ y los indicadores $I_i,J_i$ de los marcadores posteriores en $i$. Los rangos $x_i,y_i$ se calculan como en §3 sustituyendo $\beta,d_i,G$ por $\beta^*,d_i^*,G_*$.

Afirmamos que vale (VueltasOrigen) con
$$
e_i=d_i^*-D_i^*\widetilde\chi_i^{r_*},\qquad
g_i=D_i^*\widetilde\chi_i^{s_*}-d_i^*,
\qquad
c_r=\frac{P}{m}[v_P(r_*)-v_P(r)],\quad
c_s=\frac{P}{n}[v_P(s)-v_P(s_*)].
\tag{InteriorNivel}
$$
En esta fórmula los dos primeros factores pueden depender del nivel y de la máscara. Por (RamaNivel) son no negativos y no exceden $G_*$. Al repetir §2 con $\widetilde j$, la cantidad $\mathbb E\sum_i(e_i I_i+g_i J_i)$ es $(G_*/P)(c_s-c_r)$. En (Restar) se usan los orígenes traspuestos del mismo nivel de cada lista como reemplazo de $\kappa_i(X')$, $\kappa_i(Y')$. Las sumas substraídas siguen teniendo media cero por independencia entre las líneas de prueba dado el directo y por la estacionariedad indicada tras (RamaNivel). El resto del cálculo es puntual y vale incluso con los indicadores dependientes del nivel. Así resulta la afirmación.

### 6.3. Todos los niveles de la ganancia

Denotemos por $L',U'$ las escaleras después de actualizar en $i$. Sean
$$
M_r=\max_j(h_j^r+b^k_j),\qquad M_s=\max_j(h_j^s+b^l_j).
$$
Para cada $a=1,\ldots,\min(m,p_i(h^r,b^k))$ y $b=1,\ldots,\min(n,p_i(h^s,b^l))$ tomamos
$$
z_a=M_r+a-L'_i,\qquad w_b=M_s+b+U'_i.
$$
En la primera lista tras la marca, la primera llegada desde la derecha a $z_a$ está en el residuo $i$. El valor en $i$ alcanza el umbral por definición de la ganancia y las demás posiciones a su derecha que no son copias de $i$ valen a lo sumo $M_r-L'_i$. En los otros levantamientos de $i$ la primera llegada puede ser más a la derecha que $i$ si la ganancia supera $m$, manteniendo el residuo. Análogamente desde la izquierda, el segundo marcador tras la marca tiene residuo $i$ en los niveles $w_b$. Se trata de niveles distintos módulo $m,n$ en cada una de las listas respectivas.

Si $X_a$ e $Y_b$ eran las posiciones anteriores de primera llegada a estos niveles en el levantamiento, entonces
$$
L_{X_a}\le L'_i-a,\qquad U_{Y_b}\ge U'_i+b.
$$
Por tanto $X_a<i$ e $Y_b\ge i$ usando $L_{i-1}\le L'_i\le L_i$ y $U_{i-1}\le U'_i\le U_i$. Esas desigualdades se refieren a las escaleras **exteriores** y no implican un orden en las unidades interiores. Para
$$
x_{i,a}=[\beta^*_{X_a}-\beta^*_i+d_i^*]_{G_*},\qquad
y_{i,b}=[\beta^*_{Y_b}-\beta^*_i+d_i^*]_{G_*}
$$
se sigue de (InteriorNivel) y (DosOrigenes) que
$$
\boxed{\displaystyle
\mathbb E\sum_i\sum_{a,b}\mathbf1_{\{x_{i,a}>0,\ y_{i,b}\ge x_{i,a}\}}
\le \frac{mn}{P}
\left(\frac{v_P(s)-v_P(s_*)}{s-s_*}
-\frac{v_P(r_*)-v_P(r)}{r_*-r}\right).}
\tag{CargarNivel}
$$
Las sumas interiores usan el rango recortado por las dos ganancias indicado arriba. La elección de niveles dependientes de las listas sólo se hace al contar pares dentro de todos los niveles módulo $m,n$. En particular no se está condicionando ninguna ley uniforme en esas elecciones. También se puede aplicar la selección de dos clases de §5 dentro del bloque interior, pues las comparaciones de (RamaNivel) conservan el signo para cualquier subconjunto de clases.

La suma sin el indicador sería el producto de las dos ganancias truncadas en $m,n$ en cada sitio. Para concluir la cota sobre la covarianza faltaría controlar los niveles en que no se paga una vuelta. Incluso si $X_a$ e $Y_b$ están en lados opuestos de $i$, pueden coincidir en rango con $i$ módulo $G_*$ o tener el orden inverso. Tampoco se ha afirmado una cota sobre las dos secantes mejor que la que se deduce de la convexidad de $v_P$.

### 6.4. Una elección adicional de las clases de rango

En §6.2, si se han acoplado las masas enteras intermedias, se puede usar en las identidades de rango cualquier subconjunto no vacío de las clases entre $k+m$ y $l-n$, tal como en §5. Se admite incluso agregar a esa lista de clases elegibles las dos inmediatamente exteriores. Para la unidad entre $k+m-1$ y $k+m$, su transferencia es $D_i^{(j)}\chi_i^-(h^{r_*})$, que por (RamaNivel) domina $D_i^{(j)}\widetilde\chi_i^{r_*}$ y que está dominada por $D_i^{(j)}\widetilde\chi_i^{s_*}$. Para la unidad entre $l-n$ y $l-n+1$ se usa que su transferencia es $D_i^{(j)}\chi_i^+(h^{s_*})$. Se mantienen así los signos que permitieron aplicar §5.

## 7. Un hueco necesario bajo el sesgo de las dos respuestas

**Resultado condicional al fallo de la presión cúbica.** Supongamos (CU), y la cota local de presión de potencia $2\le p<3$ en una ampliación fija de las pendientes que se usan. Se puede usar $p=2$ por [B], o una potencia previa de [G] si se trabaja en un compacto donde está disponible. Si falla la potencia tres, tomamos la sucesión de [objetivo.md](objetivo.md) §14.3 con exponente ensayado **tres** allí. Escribimos $P,k,H$ para sus períodos, masas centrales y escalas verticales $H_*$, y $t$ para la escala temporal. Así $P\asymp\sqrt{tH}$, $H/\sqrt P\to\infty$. Para distinguir las masas armónicas de los marcadores de esta nota usamos la notación $u_i^j$ de [objetivo.md](objetivo.md) (CovPeriodo) **sólo en este §7**. Es la ganancia media en la torsión $j$, antes denotada por $a_i(h^{j/P})$. Sea
$$
D_k=\mathbb E\sum_i(u_i^k)^2\ge c H^3/P^2 .
$$

Para el sitio $i$ y el sistema conjunto de los perfiles directos sobre el período usamos la ley de probabilidad
$$
\mathbb Q_P(A)=\frac{1}{D_k}\mathbb E\sum_{i=1}^P(u_i^k)^2\mathbf1_{A(i)}.
$$
Se han integrado ya las dos máscaras independientes. Este sesgo difiere tanto del origen ordinario como de una etiqueta típica.

Sean $B=\lfloor P^{1/4}\rfloor$, $L_0=\lfloor P^\alpha\rfloor$, con
$$
0<\alpha<\frac{p+1}{8}.
$$
Miramos las discrepancias $D^0$ del bloque de masas $k$ a $k+B$, es decir $D_i^0=\eta_i^{(k+B)/P}-\eta_i^{k/P}$. Entonces
$$
\boxed{\displaystyle
\mathbb Q_P\left\{
\sum_{d=1}^{L_0}D^0_{i-d}>0,\qquad
\sum_{d=1}^{L_0}D^0_{i+d}>0
\right\}\ \longrightarrow\ 0.}
\tag{HuecoContacto}
$$
Se puede reemplazar el bloque por cualquier bloque determinista de igual ancho dentro de $o(\sqrt P)$ masas del centro. El sitio $i$ no se cuenta en ninguna de las dos sumas. La afirmación es que, con probabilidad tendiendo a uno, desde el sitio sesgado hay un intervalo vacío de ese largo a un lado, sin seleccionar de antemano cuál.

### 7.1. Oscilación local en el anillo

Ponemos $\nu=2/(p+1)$. Para $0<\alpha<1/2$ y $\epsilon>0$ fijos, si $r$ está en el compacto indicado, entonces para cada $A>0$,
$$
\mathbb P\left\{
 \max_{j,\ |d|\le 4P^\alpha}
 |h_{j+d}-h_j+rd|>P^{\alpha\nu+\epsilon}
\right\}\le C_A P^{-A}.
\tag{LocalContacto}
$$
Para $b$ traspuesto se cambia el signo de la corrección. Se dan detalles de la elección de escalas porque la cota local es más pequeña que el rango global.

Aplicamos el encaje de [multilineas.md](multilineas.md) §7 en un horizonte $P/10$, sobre todos los destinos de una ventana de longitud $8P^\alpha+4$. Con fallo exponencialmente pequeño, todos sus conos hacia el pasado están en un intervalo de menos de $P$ sitios. Se puede completar esa zona a la recta independiente y usar en la misma losa dos equilibrios de la recta con pendientes $r\pm e$, $e=P^{-\alpha(1-\nu)}$, con entradas al inicio de la losa independientes de sus marcas. La cantidad
$$
P e^2=P^{1-2\alpha(1-\nu)}\gg P^\nu
$$
excede a la escala global por una potencia. Así en el cono, al anclar las entradas en un sitio de la ventana, el error respecto de las tres rectas es menor que $aPe^2$ para cualquier $a>0$ fijo, salvo fallo menor que toda potencia inversa. Para el anillo es [multilineas.md](multilineas.md) (GlobalN) en momentos de orden grande y para las rectas se usa [F] (EspP) y unión en los sitios. Para $p=2$ se puede usar directamente la estimación de rango a todos los órdenes de §7 de aquella nota, con la pérdida arbitrariamente pequeña $P^{1/q}$.

Para cada pendiente $s$ y también en $s\pm w$, $w=b e$ con $b>0$ fijo pequeño, las alturas desde las rectas en los destinos dados difieren de sus valores hidrodinámicos en a lo sumo $aPe^2$ con el mismo tipo de fallo, por [C] (Gauss). En efecto $P e^2$ excede también a $\sqrt P$ por una potencia. Se usa aquí la realización en la recta dentro de los conos. Si $d$ es el desplazamiento de un ganador desde las alturas reales, al usarlo en la recta de $s$ pierde a lo sumo $2aPe^2$. Al evaluarlo en las dos rectas perturbadas se obtiene
$$
|d-(P/10)v'(s)|\le C P(w+a e^2/w)
$$
por (CU). Fijando primero $b$ pequeño y luego $a$ pequeño, el error es menor que $(P/10)\kappa e/4$, donde $\kappa$ es la cota inferior de curvatura. Los orígenes hacia los pares de sitios consecutivos quedan, por tanto, en el orden requerido para el intercambio de colas del §7 citado. Esto encierra cada gradiente del anillo en la ventana entre los dos de la recta. Al sumar un tramo de longitud $|d|\le4P^\alpha$ el error por cambiar la pendiente es a lo sumo $4P^{\alpha\nu}$. La cota (LocalContacto) sigue por [F] (EspP) en todos los tramos y unión en las ventanas. Los márgenes de pendiente y las constantes se eligen en la ampliación antes de tomar $P$ grande. Reflejando las filas y pasando al máximo de dos vecinos se obtiene la versión para $b$.

### 7.2. El sesgo al mover el par de pendientes

La estimación (ModuloCov) de [objetivo.md](objetivo.md) da
$$
\|u^{j+l}+u^{j-l}-2u^j\|\le C(l/H)\sqrt{D_k}
\qquad (|j-k|\le H,\ 1\le l\le H),
$$
donde la norma al cuadrado suma en los sitios e integra en la ley conjunta. Usamos en la derecha $D_k\ge c H^2/t$. Como las componentes son no negativas, al centrar en $k$ se deduce $\|u^{k+l}\|\le C\sqrt{D_k}$ para $|l|\le H$. En la identidad
$$
u^{k+l}-u^k=\tfrac12(u^{k+2l}-u^k)-\tfrac12(u^{k+2l}+u^k-2u^{k+l})
$$
iteramos al doble hasta llegar a distancia entre $H/2$ y $H$. Cada paso cuesta a lo sumo $C(|l|/H)\sqrt{D_k}$ tras su factor diádico. Resulta
$$
\|u^{k+l}-u^k\|
\le C\frac{|l|}{H}\left(1+\log\frac{H}{|l|}\right)\sqrt{D_k}
\qquad(1\le |l|\le H/2).
\tag{NormaContacto}
$$
En particular para cualquier pareja de masas $j,j'$ a distancia $o(H)$ de $k$ y todo evento $A(i)$ de los perfiles directos, por Cauchy–Schwarz,
$$
\frac1{D_k}\mathbb E\sum_i u_i^j u_i^{j'}\mathbf1_{A(i)}=
\mathbb Q_P(A)+o(1).
\tag{CambiarContacto}
$$
El error es uniforme en los eventos y en parejas dentro de una ventana determinista de radio $o(H)$. Podemos acoplar todos los perfiles en orden conservando los extremos de cualquier bloque ya dado que sea necesario, por el argumento de §5 y el de los perfiles auxiliares de §2. Las máscaras para calcular las ganancias se toman independientes entre los dos factores después de fijar los directos.

### 7.3. Bloques de prueba y etiquetas ausentes en los extremos

Elegimos exponentes $d,b,f$ tales que
$$
\alpha\nu<d<b<1/4,\qquad d<f<1/2-b.
$$
Esto es posible por la condición sobre $\alpha$. Ponemos $m=\lfloor P^b\rfloor$, $N=\lfloor P^f\rfloor$. En masas estrictamente por debajo del bloque central tomamos $N$ bloques consecutivos de $m$ unidades y en masas por arriba otros $N$ del mismo ancho. La ventana ampliada de masas tiene radio $O(B+Nm)=o(\sqrt P)$. El bloque central se mantiene entre cualquiera de los dos bloques de prueba de lados distintos.

A cada prueba inferior le asignamos un intervalo de masas $[j,j+m]$, y a cada superior uno $[j'-m,j']$. Elegimos en la construcción de §6 las masas $j,j+m,j'-m,j'$ en ese orden y las máscaras de las pendientes $r=j/P$ y $s=j'/P$. Para cada sitio $i$ llamamos buena a la pareja de pruebas cuando no tiene unidades de ninguno de esos dos bloques en $[i-2L_0,i+2L_0]$. Las unidades del bloque central no están incluidas en esta condición.

A excepción de un evento de probabilidad menor que cualquier potencia de $P^{-1}$, para todos los sitios la cantidad de unidades entre la menor y la mayor de las masas consideradas en esa vecindad es $O(P^d)$. En efecto, aplicamos (LocalContacto) con exponente final menor que $d$ a los dos extremos. La corrección por la diferencia de pendientes cuesta a lo sumo $C P^\alpha(B+Nm)/P=o(1)$. En el acierto la fracción de parejas malas entre las $N^2$ pruebas es $O(P^d/N)=o(1)$ en cada sitio. El costo de la excepción también tiende a cero bajo $\mathbb Q_P$, ya que $0\le u_i^k\le v_P(k/P)\le C$, la suma de esas masas es $v_P(k/P)$ y $D_k\ge c P^{-1/2}$.

### 7.4. Cargar todos los niveles al detectar unidades a ambos lados

Fijamos una pareja determinista de pruebas. Sea $A(i)$ el evento de §7 (HuecoContacto) intersectado con que la pareja sea buena en $i$. Aplicamos (LocalContacto) a los perfiles de las dos masas exteriores y a sus máscaras con exponente final menor que $d$, y requerimos además que las ganancias no superen $P^d$. Esta última condición se deduce, para $P$ grande, del mismo control a un paso con exponente final menor que $d$ y $p_i\le1+\eta_i^+$. El precio de las excepciones en la suma esperada de productos es menor que toda potencia inversa, uniformemente en la pareja, por [multilineas.md](multilineas.md) (MomN) y Cauchy–Schwarz. En particular todas las ganancias están cubiertas por la cuenta de niveles de §6.3.

Fijamos una realización con $A(i)$ y ambas ganancias positivas. Escribimos $Q=h^r+b^j$, $\widetilde Q=h^s+b^{j'}$. Por la definición de ganancia, $M_r-Q_i\le1+(\eta_i^r)^+\le C P^d$ y lo mismo para $M_s-\widetilde Q_i$. La oscilación local da
$$
M_r-Q_{i+2L_0}\le C P^d,\qquad
M_s-\widetilde Q_{i-2L_0}\le C P^d .
$$
La escalera exterior $L$ de §6.2 es constante en la vecindad y su marca en $i$ no la mueve. Lo mismo ocurre con $U$. Así el origen anterior $X_a$ del nivel $z_a$ no puede estar más a la derecha que $i-2L_0$ por $L_{X_a}\le L'_i-a$. En la otra dirección, el candidato $i-P+2L_0$ tiene valor en la lista anterior
$$
Q_{i+2L_0}-L'_i+m\ge M_r+a-L'_i=z_a
$$
para $P$ grande, porque $a\le P^d=o(m)$. Por tanto en los levantamientos de §6.3,
$$
i-P+2L_0\le X_a\le i-2L_0,\qquad
i+2L_0\le Y_b\le i+P-2L_0.
$$
La segunda acotación usa el candidato $i+P-2L_0$ y la escalera $U$. Para cada uno de los dos residuos, su representante en $[i,i+P-1]$ queda a distancia al menos $2L_0$ de ambos extremos $i,i+P$.

Ahora usamos para los rangos sólo las $B$ clases centrales. En cada nivel elegido el conjunto de clases del §5 para el origen anterior contiene al menos una unidad por la condición en $[i+1,i+L_0]$ y su complemento contiene al menos una por la condición en $[i-L_0,i-1]$. Por consiguiente en (DosUnidades) el peso es al menos uno para todos los pares de niveles cobrados, sin necesitar un orden adicional. Por §6, sumando en los $m^2$ niveles y en los pares de clases centrales,
$$
\mathbb E\sum_i \mathbf1_{A(i)}u_i^j u_i^{j'}
\le m^2 {B\choose2}\frac{c_s-c_r}{P}+O_A(P^{-A}).
$$
Las velocidades son las secantes de (InteriorNivel). Por la acotación de las pendientes de soporte antes de (ModuloCov), $c_s-c_r\le C H/P$. La cota dividida por $D_k$ es por tanto a lo sumo
$$
C m^2 B^2/H^2+o(1)=o(1)
$$
por $b<1/4$ y $H\gg\sqrt P$. El error es uniforme en la pareja. Aplicamos (CambiarContacto) a la izquierda y promediamos sobre las $N^2$ parejas. Se retira la condición de pareja buena por §7.3. Esto prueba (HuecoContacto).

**Alcance.** Este hueco es necesario para una sucesión de fallo y se observa en el anillo bajo el sesgo por el cuadrado de la respuesta armónica. No es el vacío ordinario de [I]. Incluso la distancia estudiada es pequeña frente al espacio medio por unidad central, de orden $P^{3/4}$ en la ley ordinaria. No se ha demostrado una contradicción entre (HuecoContacto) y los equilibrios de OSBD.

## 8. Un hueco mayor mediante las vueltas completas

El control de las vueltas en [vueltas.md](vueltas.md) §3 da una mejora de §7. Además permite usar la misma escala de masas que en (VentanaCov). El primer paso amplía (LocalContacto) usando un intervalo de tiempo que puede ser mayor que el período.

### 8.1. Oscilación a toda escala de potencia menor que el período

**Proposición bajo (CU).** Con los parámetros de §7.1, (LocalContacto) vale para cualquier $0<\alpha<1$.

**Prueba.** Mantenemos $\nu=2/(p+1)$ y elegimos
$$
e=P^{-\alpha(1-\nu)},\qquad \tau=(1-\alpha)(1-\nu)/2,\qquad
T=\lfloor P^{1+\alpha(1-\nu)-\tau}\rfloor.
$$
Así
$$
T e\asymp P^{1-\tau}=o(P),\qquad
T e^2\asymp P^{\nu+\tau}\gg P^\nu,
\qquad R_T=T^{1/(2-\nu)}=o(P),\qquad T^{1/p}=o(P^\nu).
$$
Se consideran un perfil del anillo de pendiente $r$ y dos perfiles de la recta de pendientes $r\pm e$, todos en equilibrio al principio de una losa de duración $T$. Se eligen las marcas de modo que los tres sistemas coincidan en sus relojes en una banda determinista a precisar. Basta que se acoplen en esa banda sus marcas, sin requisito sobre las entradas que se pueden tomar independientes de esas marcas.

Fijamos un destino $j$ al final de la losa y una de las tres pendientes $s$. Escribimos $c=v'(s)$, $z_0=j-\lfloor cT\rfloor$. Vamos a probar, para todo $a>0$ fijo, que salvo fallo de probabilidad $O_A(P^{-A})$ para todo $A>0$, todos los óptimos hacia ese destino satisfacen
$$
|x(u)-j+c(T-u)|\le a T e\qquad (0\le u\le T).
\tag{TuboLocal}
$$

Para $\lambda>0$ fijo pequeño requerimos a tiempo inicial
$$
h_z(0)-h_{z_0}(0)+s(z-z_0)
\le P^{\nu+\tau/2}+\lambda e |z-z_0|
\qquad(z\in\mathbb Z).
\tag{EntradaLocal}
$$
En el anillo se cumple con el costo indicado por (GlobalN), usando el rango de §7 de [multilineas.md](multilineas.md) si $p=2$. En la recta, para $|z-z_0|\le P$ basta [F] (EspP) y unión. Para $n=|z-z_0|>P$ se usa $en/n^\nu\ge n^{(1-\alpha)(1-\nu)}$, de modo que la suma de errores también es menor que cualquier potencia inversa de $P$.

La altura final en $j$ menos $h_{z_0}(0)$, corregida por $s(j-z_0)-T v(s)$, es al menos $-P^{\nu+\tau/2}$ con el mismo tipo de error. Usamos el puente fijo desde $z_0$. En la recta sirve [multilineas.md](multilineas.md) §3 (P) y el control de acceso. En el anillo vale (Ban) con la cota de los momentos de todos los órdenes justificada allí en §§7 y 16.1. Se cumplen $P\gg R_T$ y $T^{1/p}\ll P^{\nu+\tau/2}$.

Para la cota superior, en cada tiempo entero $u\in[0,T]$ y cada $x\in[j-3T,j]$ escribimos $d=x-j+c(T-u)$. Si una trayectoria desde $z$ pasa por $x$ en $u$, su valor centrado como antes no supera, en (EntradaLocal),
$$
P^{\nu+\tau/2}+\lambda e(|d|+1)
+\max_{\sigma=\pm1}\big[ W_{0,u}^{x}(s+\sigma\lambda e)
-u v(s)-\sigma\lambda e c u\big]
+W_{u,T}^{j}(s-\operatorname{sign}(d)b e)
-(T-u)v(s)+\operatorname{sign}(d)b e(j-x)
$$
para $b>0$ fijo pequeño. Se usan máximos desde rectas corregidas en el destino, en la losa y el ambiente respectivos. En la primera parte se usó $|z-z_0|\le |x-z-cu|+|d|+1$. En la segunda el término de inclinación exige el desplazamiento exacto $j-x$ en el levantamiento. Con fallo menor que toda potencia inversa, cada máximo desde recta en esta lista es a lo sumo su duración por la velocidad correspondiente más $P^{\nu+\tau/2}$. Esto sigue por Chernoff a parámetro $T^{-1/p}$, la cota de presión en el compacto ampliado, [A] (Sand) y, en el anillo, (Clon) para la exponencial creciente. Hay un número polinómico de términos. El cono hacia el pasado no sale de $[j-3T,j]$ salvo error exponencial por la cadena de primeras marcas.

Con (CU), el valor centrado queda acotado por
$$
3P^{\nu+\tau/2}+\lambda e+C(\lambda^2+b^2)Te^2-(b-\lambda)e|d|.
$$
Tomando por ejemplo $\lambda=b/4$ y luego $b$ suficientemente pequeño en función de $a$, para $|d|\ge aTe/2$ esta expresión es menor que $-P^{\nu+\tau/2}$ si $P$ es grande. Así se excluye esa desviación en los puntos enteros. La trayectoria no decrece en el espacio y el centro cambia en a lo sumo uno por unidad de tiempo, así que se obtiene (TuboLocal) para todo $u$.

Consideramos ahora todos los destinos de una ventana de longitud $8P^\alpha+4$. Elegimos $a<\kappa/4$ donde $\kappa$ es la cota inferior de curvatura. Para los tres perfiles la unión de los tubos deterministas tiene, a tiempo fijo, una envolvente de longitud $O(P^\alpha+Te)$ por la cota superior de curvatura. Para $P$ grande ésta cabe en el período, aun ampliada dos sitios a cada lado. Usamos en esa banda los mismos relojes del anillo completados a la recta y fuera de ella relojes independientes. Que la banda se desplace varias vueltas no altera la ley en la recta, porque levantamientos distintos de una misma fila usan conjuntos temporales disjuntos. La unión de los fallos sobre los destinos sigue siendo de orden $O_A(P^{-A})$ para todo $A$.

En los tiempos iniciales los orígenes de los tres perfiles hacia dos vecinos se separan en el orden necesario por (TuboLocal), al ser $Te\to\infty$ y $a<\kappa/4$. El intercambio de colas es legal en ambos ambientes, ya que las trayectorias enteras y sus empalmes quedan en la banda de marcas compartida. Al igual que en §7.1 se encierra el gradiente del anillo entre los dos de la recta. El costo del cambio de pendiente en cada tramo es $O(P^{\alpha\nu})$. Usando [F] (EspP) en todos los tramos de la ventana y luego unión en las ventanas se concluye (LocalContacto) con la ampliación anunciada.

### 8.2. Aplicación al bloque de discrepancias

**Teorema condicional al fallo.** Con la notación de §7, sea $G=G(P)$ un número entero positivo de unidades centrales con $G=o(H)$ y $L_0=\lfloor P^\alpha\rfloor$, ahora con
$$
0<\alpha<\frac{p+1}{4}.
$$
Entonces (HuecoContacto) vale también para el bloque de masas $k$ a $k+G$ a esa escala espacial. En particular se puede tomar $G=\lceil\sqrt P\rceil$ y, sin necesitar una potencia previa mayor que dos, cualquier $\alpha<3/4$.

**Prueba.** Tomamos $m=n=\lceil\sqrt P\rceil$. En [vueltas.md](vueltas.md) §§1–3 usamos como masas exteriores $k-m,k+G+n$ y como interiores $k,k+G$. Los anchos exteriores son $o(H)$ y exceden a cualquier constante por $\log P$. Usamos las mismas convenciones de levantamiento, pesos por nivel $a_{i,z},b_{i,w}$, promedios $a_i,b_i$ sobre las máscaras y velocidades secantes $c_-,c_+$. El primer término de la cota (Fracciones), dividido por $D_k$, es a lo sumo $C(m^2+n^2)/H^2=o(1)$ por $c_+-c_-\le C H/P$, consecuencia de las pendientes de soporte antes de (ModuloCov). En su error tomamos exponente dos. Así, por (NormaContacto),
$$
\|a-u^k\|+\|b-u^k\|=o(\sqrt{D_k}).
$$
Para los productos de fracciones estrictas, por (Parciales),
$$
\mathbb E\sum_{i,z,w}a_{i,z} b_{i,w}
\mathbf1_{\{a_{i,z}<1,\ b_{i,w}<1\}}
\le 2mn\frac{c_+-c_-}P=o(D_k).
\tag{SinVueltas}
$$
Se requiere la aproximación de los promedios por las ganancias armónicas. No se deduce de (CargarNivel) solo.

Por (LocalContacto) en §8.1, con fallo menor que cualquier potencia inversa de $P$, las oscilaciones corregidas en tramos de longitud $2L_0$ de los dos directos interiores y las dos máscaras exteriores son $o(m)$ uniformemente en los sitios. Elegimos $\epsilon>0$ con $\alpha\nu+\epsilon<1/2$. La diferencia de pendientes al combinar cada directo y su máscara cuesta a lo sumo $2L_0 m/P=o(m)$. También todas las subidas de una sola marca de los directos son $o(m)$ en este evento por la misma comparación local a distancia uno.

Si $a_{i,z}>0$, levantamos el sitio de la marca a $i=X'_z$. En la lista anterior $Q=h^{k/P}+b^{k-m}$, de torsión $-m$, el candidato $i+2L_0-P$ satisface
$$
Q_{i+2L_0-P}=Q_{i+2L_0}+m
\ge Q_i+m-o(m)\ge z.
$$
En la última comparación usamos que el valor posmarca en $i$ alcanza $z$ y subió $o(m)$. Por consiguiente $X_z\ge i+2L_0-P$. Si el peso es uno, todas las $G$ unidades del bloque se cuentan en $\beta'_i-\beta(X_z)$ para $\beta=h^{k/P}-h^{(k+G)/P}$, y no hay unidades en $[i+1,i+L_0]$. De hecho $\beta(X_z)\ge\beta(i+2L_0)-G$ y $\beta'_i\le\beta(i)$. La igualdad $\beta'_i-\beta(X_z)=G$ fuerza $\beta(i+2L_0)=\beta(i)$.

Para $b_{i,w}=1$, levantamos a $i=Y'_w$ y usamos $i-2L_0+P$ en la lista de torsión $n=m$ para ver que $Y_w\le i-2L_0+P$. Entonces $\beta(Y_w)\le\beta(i-2L_0)+G$ y $\beta'_i\ge\beta(i-1)$. La identidad $\beta(Y_w)-\beta'_i=G$ obliga a $\beta(i-2L_0)=\beta(i-1)$, por lo que no hay unidades en $[i-L_0,i-1]$.

Sea $A(i)$ la presencia de unidades en ambos intervalos de (HuecoContacto). En ese evento el producto de pesos está cubierto por (SinVueltas), salvo el fallo del control local, que cuesta $o(D_k)$ porque cada peso es a lo sumo uno y la cantidad de sumandos es $Pmn$. Al promediar en las dos máscaras independientes condicionalmente en los directos se obtiene $\mathbb E\sum_i\mathbf1_{A(i)} a_i b_i=o(D_k)$. La norma de la diferencia ya estimada y Cauchy–Schwarz permiten reemplazar $a_i b_i$ por $(u_i^k)^2$, lo que prueba la afirmación.

**Alcance.** Para $G=\lceil\sqrt P\rceil$ la longitud del hueco puede elegirse mayor en orden que el espacio medio por unidad $P/G$. No se obtiene una cota en la ley ordinaria. Una contradicción requeriría controlar la selección de esos huecos por las respuestas armónicas. El paso anterior no presupone el ajuste difusivo de sumas espaciales.
