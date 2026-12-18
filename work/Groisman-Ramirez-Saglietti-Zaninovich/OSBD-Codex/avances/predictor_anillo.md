# Predicción de la corriente media en el anillo

**13 de diciembre de 2026. Resultado bajo (CU).** Damos un criterio en primera media con entrada ordinaria, una sola pendiente y todos los relojes futuros promediados. Si falla la potencia $p$, en cada anillo de una sucesión hay una masa en la que la predicción de la corriente espacial media se aparta de su media en orden $H$ a tiempos de orden $t$. En esos anillos obtenemos también una estimación en **todo** el intervalo de tiempos desde cero hasta una fracción fija de $t$. No se ha demostrado que esas predicciones cercanas al instante inicial tengan las cancelaciones necesarias para la potencia tres.

## 1. Criterio con una sola masa

En el anillo par de período $P$ y masa $j\in\mathbb Z$ ponemos $r=j/P$, $V_j=v_P(r)$. Usamos alturas $h_i$ de torsión $-j$ cuyos gradientes enteros están en la ley estacionaria ordinaria, invariante por traslaciones del ciclo. Se las hace evolucionar sin reanclar con relojes independientes de la entrada. Para $u>0$ escribimos
$$
 \bar h=P^{-1}\sum_{i=1}^P h_i,\qquad
 J_j(u)=\bar h(u)-\bar h(0),\qquad
 A_{j,u}(h)=\mathbb E[J_j(u)\mid h(0)=h]-u V_j,
 \qquad B_j(u)=\mathbb E|A_{j,u}|.
$$
La variable $A_{j,u}$ sólo depende de los gradientes. Tiene media cero. Para $2<p\le3$ ponemos $\xi=(p+1)/(2p)$ y $\nu=2/(p+1)$. Bajo (CU) son equivalentes localmente en pendientes interiores

* $\Delta_b(r)=O(b^p)$.
* Para toda sucesión $P\to\infty$, $j/P$ en un compacto interior, $P^{4/3}=o(u)$ y $u=o(P^{1/\xi})$, se cumple
$$
 \boxed{\displaystyle B_j(u)=o(P^2/u).}
 \tag{PrediccionMedia}
$$

Se puede sustituir $uV_j$ en este criterio por la constante determinista que minimiza la primera media del módulo del error. En efecto el error respecto de la media es a lo sumo el doble del error respecto de cualquier constante, por Jensen. También se puede usar la primera media de la diferencia de los predictores para **dos entradas independientes** del mismo equilibrio, pues está entre $B_j(u)$ y $2B_j(u)$. No se observa una diferencia de corrientes con relojes futuros ya realizados.

### 1.1. El corrector y una comparación exacta en dos masas

En una cadena finita de masas consecutivas usamos los perfiles directos $h^j$ estacionarios y ordenados, con los mismos relojes, de [objetivo.md](objetivo.md) §14.1. Las máscaras $b^j$ en el promedio siguiente se obtienen de una copia independiente y se anclan en cero. Escribimos
$$
 \mathcal H_j(h)=\mathbb E_b\max_i(h_i+b_i^j),\qquad
 \psi_j(h)=\mathcal H_j(h)-\bar h .
$$
Como en (MasaTres) y (CovPeriodo) de la nota citada, $u_i^j=\mathcal H_j(\Phi_i h^j)-\mathcal H_j(h^j)$ son las ganancias no negativas de una marca de prueba en $i$, con $\sum_i u_i^j=V_j$ para toda entrada. En particular
$$
 M_j(u)=\mathcal H_j(h^j(u))-\mathcal H_j(h^j(0))-uV_j
$$
es una martingala en la filtración directa, por compensación. Estas afirmaciones sólo requieren la estacionariedad de los gradientes de las máscaras en la dinámica traspuesta. Al actuar con la marca sobre $h$ o sobre $b$ se obtiene el mismo máximo. Al sumar las medias de las variaciones en la máscara, el término con la máscara reanclada se anula por estacionariedad y queda la velocidad de su ancla.

Si $\mathcal P_u$ denota el semigrupo directo de gradientes a la masa respectiva, se tiene
$$
 A_{j,u}=(I-\mathcal P_u)\psi_j .
\tag{DerivaMedia}
$$
El costo de centrar $\psi_j$ en una constante determinista está acotado por el rango de $h_i+ri$. Basta comparar con una recta de la misma masa y la misma altura espacial media. En particular por (GlobalN) de [multilineas.md](multilineas.md) §16.1, en la hipótesis de potencia $p$ se tiene $B_j(u)\le C P^\nu$ a toda duración. Como $2-\nu=1/\xi$, esto prueba la necesidad en (PrediccionMedia).

Sean ahora $k<l$ y $G=l-k$. Para la diferencia de los dos correctores vale
$$
 |\psi_l(h^l)-\psi_k(h^k)|\le 2G .
$$
En efecto los incrementos de $h^l-h^k$ son no positivos y la diferencia baja $G$ en un período, de modo que en $[1,P]$ se aparta de su media en a lo sumo $G$. En las máscaras ancladas $b^l-b^k$ sube $G$ y queda entre cero y $G$. La cota sigue comparando dentro de ambos máximos.

Ponemos
$$
 X=J_l(u)-J_k(u)-u(V_l-V_k),\qquad
 \Psi(s)=\psi_l(h^l(s))-\psi_k(h^k(s)),\qquad
 M=M_l(u)-M_k(u)=X+\Psi(u)-\Psi(0).
$$
Todas las medias en lo que sigue son ordinarias. La norma de un vector de ganancias incluye suma sobre los $P$ sitios. Entonces
$$
 \|M\|_2^2=u\|u^l-u^k\|^2,\qquad
 \mathbb E(\Psi(u)-\Psi(0))^2
 =2\mathbb E\big[\Psi(0)(A_{l,u}(h^l)-A_{k,u}(h^k))\big].
\tag{DosMedias}
$$
La primera identidad es la isometría, con los mismos relojes en ambas masas. La segunda usa la estacionariedad del par y $\mathbb E[M\mid(h^j(0))_j]=0$. Al proyectar $X$ cada término sólo consulta la respectiva entrada porque los relojes futuros son independientes de toda la cadena inicial. En consecuencia,
$$
 \boxed{\displaystyle
 \big(\sqrt u\,\|u^l-u^k\|-\|X\|_2\big)_+^2
 \le 4G\,\mathbb E|A_{l,u}(h^l)-A_{k,u}(h^k)|
 \le 4G(B_l(u)+B_k(u)).}
 \tag{CompararMedias}
$$
Hasta aquí no se necesita (CU) salvo para la estimación de $B_j$ a partir de la presión.


## 2. En el fallo, una corriente predecible en toda una ventana de tiempo

Usamos (Separar) de [objetivo.md](objetivo.md) §§18.3–18.6. En el fallo de la potencia $p$ existen anillos pares y masas $k<l$ tales que, con $H,t,\rho$ de los récords de aquella nota,
$$
 \begin{split}
 &P\asymp\sqrt{tH},\quad H^2=o(t),\quad t=o(H^p),\quad
 P^{4/3}=o(t),\quad t=o(P^{1/\xi}),\\
 &|k/P-\rho|+|l/P-\rho|\le C H/P,\quad
 G=l-k\asymp H,\qquad
 \|u^l-u^k\|\ge c_* H/\sqrt t .
 \end{split}
\tag{DatosMedia}
$$
Los períodos pueden elegirse pares redondeando al par más próximo en la construcción de las bandas altas de §18 de esa nota. Las ampliaciones de pendiente usadas en sus puentes y en las secantes de abajo son de [cruces.md](cruces.md) §2.

### 2.1. Desplazamiento de cada etiqueta durante una fracción corta de $t$

Entre las masas consecutivas $j,j+1$ hay una unidad de diferencia de gradientes. Denotamos su cantidad de avances en $[0,u]$ en la recta levantada por $N_j(u)$ y $c_j=P(V_{j+1}-V_j)$. Como [etiqueta_marcador.md](etiqueta_marcador.md) §1, con cada marca en la posición de la unidad ésta avanza si y sólo si el gradiente inferior allí es no negativo. Al avanzar, la diferencia de incrementos de altura es exactamente uno en esa fila y cero en las demás. Esto resulta de $f(x+1)-f(x)=\mathbf1_{\{x\ge0\}}$ para $f(x)=1+x^+$ y $x$ entero. Por tanto
$$
 \frac{N_j(u)}P=J_{j+1}(u)-J_j(u),\qquad
 \mathbb E N_j(u)=u c_j .
\tag{CuentaMedia}
$$
Para todo $\epsilon=\kappa 2^{-n}$, $n\in\mathbb N$, con $\kappa$ pequeña fija, $u=\epsilon t\ge H^{9/10}$, se tiene uniformemente en la ventana
$$
 \|N_j(u)-c_j u\|_2\le C P\epsilon^{7/12}.
\tag{CortaMedia}
$$

**Justificación.** En el perfil inferior un corte iniciado en la posición de la unidad y movido por la regla anterior sigue precisamente su trayectoria. Para los antepasados elegidos en la dinámica inferior con desempate a la izquierda el corte es la primera fila con origen al menos la posición inicial, en el levantamiento. Así los dos destinos vecinos del corte final tienen orígenes respectivamente menores que la posición inicial y mayores o iguales a ésta. Si durante $u$ todo desplazamiento de un óptimo hacia cualquier fila se aparta de $u v'(j/P)$ en a lo sumo $D$, lo mismo vale para la cantidad de avances del corte. Aquí se usa integralidad para el sitio inmediatamente anterior al corte.

Para estimar $D$ prolongamos la historia directa hasta que el tramo observado sea la parte final de una losa de duración $\kappa t$, partiendo del equilibrio conjunto. Por estacionariedad esta elección conserva la ley del tramo de interés. Cada óptimo desde la altura del corte intermedio se prolonga hacia atrás a uno completo, por la composición de máximos. Se aplica (SecanteMovil) de [rival_movil.md](rival_movil.md) §2 al extremo final de esta losa. Su cota incluye todos los sitios, luego permite el corte seleccionado por la unidad. La segunda norma del máximo de las desviaciones en $u$ es a lo sumo $C P 2^{-7n/12}$. Recordamos los puntos que permiten usarla aquí. El nivel inicial usa el rango ordinario de orden $H$, el puente característico y dos pendientes de apoyo. Para las mitades se ajusta una pendiente de malla al desplazamiento de todo el tramo y se aplica el control superior en las pendientes perturbadas en la mitad observada. La tolerancia en el desplazamiento de una celda de duración $w=\kappa t2^{-j'}$ es proporcional a $P2^{-7j'/12}$, y $1/2<2^{-7/12}$ permite absorber la mitad de la tolerancia anterior. Los insumos de puentes simultáneos y de máximos en las dos orientaciones de la prueba citada admiten la desviación $O(H/P)$ en la pendiente principal, uniformemente en $j$. No se usa una cota previa de difusión de la etiqueta. Centrar en la media sólo reduce la segunda norma del error. Se obtiene (CortaMedia).

### 2.2. Una sola elección de masa y todos los tiempos inferiores

Por (CuentaMedia) y (CortaMedia),
$$
 \|X\|_2\le C G\epsilon^{7/12}\le C' H\epsilon^{7/12}.
$$
En cambio por (DatosMedia), $\sqrt u\,\|u^l-u^k\|\ge c_* H\epsilon^{1/2}$. Elegimos $\epsilon_0=\kappa 2^{-n_0}$ fija suficientemente pequeña, y luego avanzamos en la sucesión para tener $\epsilon_0t\ge H^{9/10}$. De (CompararMedias) resulta
$$
 \mathbb E|A_{l,\epsilon_0t}(h^l)-A_{k,\epsilon_0t}(h^k)|
 \ge c_1\epsilon_0 H.
\tag{ParMedia}
$$
Por tanto en una de las dos masas, que denotamos por $j_*$, se cumple $B_{j_*}(\epsilon_0 t)\ge c_1\epsilon_0 H/2$. Como $(\epsilon_0t)H/P^2$ queda separado de cero, se contradice (PrediccionMedia). Queda demostrada la equivalencia.

Podemos asegurar además, sin elegir de nuevo la masa al cambiar de tiempo,
$$
 \boxed{\displaystyle
 B_{j_*}(u)\ge c_2\,u H/t
 \qquad(0<u\le\epsilon_1t)}
 \tag{TodoTiempoMedia}
$$
con $c_2,\epsilon_1>0$ fijos. En efecto por (DerivaMedia), el semigrupo y contracción en primera norma bajo la ley estacionaria, $B_j$ es subaditiva. Para $0\le w\le\alpha t$ con $\alpha>0$ fija pequeña, se tiene en ambas masas de (DatosMedia)
$$
 B_j(w)\le C H\alpha^{1/p}+o_\alpha(H).
\tag{RestoMedia}
$$
En efecto, denotemos por $W_w^{(P)}(r)$ el premio desde la recta corregida en un destino fijo del anillo. Para cada entrada de la masa $j$,
$$
 \mathbb E[J_j(w)\mid h]\ge \mathbb E W_w^{(P)}(r).
\tag{RectaMedia}
$$
Tras restar la recta, la corriente esperada promediada en el espacio es una función convexa del perfil corregido, invariante por corrimientos cíclicos. Aplicamos Jensen a esos corrimientos, cuyo promedio es un perfil constante. Así, como $A_{j,w}$ tiene media cero,
$$
 B_j(w)=2\mathbb E(A_{j,w})^-
 \le 2(wV_j-\mathbb EW_w^{(P)}(r)).
$$
En $w\le t^{1/4}$ el último costo es $O(t^{1/4})=o(H)$. Para $t^{1/4}\le w\le\alpha t$ usamos $V_j\le v(r)$ y (Ban) con desplazamiento $\lfloor w v'(r)\rfloor$ y la extensión de [cruces.md](cruces.md) §2. El costo es $O(H(w/t)^{1/p})$ más el de falta de acceso, absorbido por el camino vertical y la probabilidad menor que toda potencia inversa de $w$. El ancho requerido cabe para $\alpha$ pequeña por $R_w\le\sqrt{tH}\,\alpha^\xi$. Esto prueba (RestoMedia).

Fijamos ahora $\epsilon_1<\epsilon_0$ tan pequeña que el error de (RestoMedia) para $\alpha=\epsilon_1$ sea a lo sumo $c_1\epsilon_0 H/4$ al avanzar en la sucesión. Escribiendo $\epsilon_0t=n u+w$ con $0\le w<u$, resulta $n B_{j_*}(u)\ge c_1\epsilon_0 H/4$. Como $n\le\epsilon_0t/u$, queda (TodoTiempoMedia).

**Una consecuencia para la tasa instantánea.** Haciendo $u$ decrecer a cero a período fijo, resulta en esta masa
$$
 \mathbb E\left|P^{-1}\sum_i f(\eta_i)-V_{j_*}\right|\ge c_2 H/t .
$$
En efecto por compensación el predictor es la integral del semigrupo aplicado a esa tasa centrada. El semigrupo es continuo en primera norma en la ley estacionaria, primero para tasas acotadas por la probabilidad de alguna marca, y luego por truncamiento y contracción. El minorante no excluye la hipótesis de potencia tres por sí solo.


## 3. Comparación con la suma de las varianzas de las etiquetas

Para las mismas masas sea $\phi_j$ el corrector de [etiqueta_marcador.md](etiqueta_marcador.md) §3 en el perfil de masa $j$ y la unidad $F_j$ entre $j$ y $j+1$. Recordamos que $|\phi_j|\le1$. Como en esa nota,
$$
 M_{j+1}(u)-M_j(u)=\frac{N_j(u)-c_j u}P+\phi_j(u)-\phi_j(0).
$$
En efecto la diferencia de los dos potenciales en los perfiles con las alturas ancladas por la escalera $D_{F_j}$ es $F_j/P+\phi_j$ salvo una constante. Se conserva esa relación de alturas al evolucionar sin reanclar si la posición se levanta sin quitar sus vueltas. La diferencia de ganancias no depende de las constantes de anclaje.

Sea $\mathcal T_j=P^2\|u^{j+1}-u^j\|^2$ la tasa de varianza de (VarEtiqueta). Para cualquier intervalo $[a,b)\subset[k,l)$, a tiempo $u=\epsilon t$ como en (CortaMedia), se obtiene
$$
\begin{aligned}
 \frac u{P^2}\sum_{j=a}^{b-1}\mathcal T_j
 &\le C (b-a)\epsilon^{7/6}
  +4\,\mathbb E\sum_{j=a}^{b-1}
   \phi_j(0)(A_{j+1,u}(h^{j+1})-A_{j,u}(h^j))\\
 &\le C(b-a)\epsilon^{7/6}
  +4\left\|1+\sum_{j=a}^{b-2}|\phi_{j+1}-\phi_j|\right\|_2
    \left\|\max_{a<i\le b}|A_{i,u}(h^i)-A_{a,u}(h^a)|\right\|_2 .
\end{aligned}
\tag{ParcialesMedia}
$$
En la primera desigualdad se usa $(x+y)^2\le2x^2+2y^2$, la cuenta de (DosMedias) para cada $\phi_j$ y (CortaMedia). La segunda se obtiene por suma por partes empezando las sumas parciales en $a$, usando $|\phi_{b-1}|\le1$ y luego Cauchy–Schwarz. A diferencia del máximo en esta fórmula, el criterio de §1 usa una sola masa determinista sin costo por variación de los correctores. Damos de todas formas un control sobre esa variación en una ventana donde la energía de las etiquetas es grande.

## 4. Sincronización alrededor de cualquier masa de difusión grande

Además de las escalas $H,t,\rho$ de (DatosMedia), supongamos $P\sim A\sqrt{tH}$ con $A$ suficientemente grande fijo como en [sincronizacion.md](sincronizacion.md), y $|r-\rho|\le C H/P$, $r=j/P$, con $C$ fijo. Se permite elegir la masa $j$ en función de la sucesión. Si para alguna $d>0$ fija se cumple
$$
 D_j=\|u^j\|^2\ge d H^2/t ,
\tag{DifusionGrande}
$$
entonces las conclusiones de [sincronizacion.md](sincronizacion.md) §§1, 5, 7 y 8.1 valen en un intervalo
$$
 \boxed{\qquad |y-r|\le\delta H/P \qquad}
 \tag{CentroMedia}
$$
con constantes uniformes fijados $d,C,A$. En particular hay una losa de duración $C' t$ que con probabilidad $\ge\epsilon'>0$ sincroniza simultáneamente los gradientes a esas pendientes, incluyendo todas las entradas. La variación de los correctores está acotada en cada norma fija en esa ventana. Esto amplía la elección de centro de aquella nota sin pedir un puente alto de la recta en la nueva pendiente.

### 4.1. Oscilación del máximo alrededor de la velocidad periódica

Escribimos $W_s=\max_{x,y}K_s^r(x,y)$ con todas las entradas y destinos en residuos como en §1 de la nota citada. Usamos $O(h)=\operatorname{osc}_i(h_i+ri)$ y $O(b)=\operatorname{osc}_i(b_i-ri)$. A toda duración $s$ se tiene
$$
 |W_s-sV_j-M_j(s)|\le O(h^j(0))+\mathbb E_b O(b^j).
\tag{BordesMedia}
$$
En efecto, para $a_i=h_i^j(0)+ri$ y $e_x=b_x^j-rx$, la diferencia de máximos antes de promediar en la máscara es
$\max_{i,x}(a_i+K_s^r(i,x)+e_x)-\max_i(a_i+e_i)$.
Se la acota sustituyendo en cada máximo los dos perfiles por sus máximos o mínimos. El lado derecho de (BordesMedia) tiene cuarta norma $O(H)$ por (Rango) de [cruces.md](cruces.md) §3, también para la máscara por reflexión y máximo de vecinos.

La cuarta norma de $W_t-tV_j$ es asimismo $O(H)$. Para el exceso se usa (TodoAnillo) de [objetivo.md](objetivo.md) §18.3 y $t(v(r)-V_j)=O(H)$ por (Fin) y (Ban) desde la recta, a desplazamiento característico. El mismo puente da el déficit, con momentos de orden cuatro por [cruces.md](cruces.md) §2 y el camino vertical para la falta de acceso. Todo esto es uniforme en el desplazamiento permitido de la pendiente. Por tanto los incrementos de $M_j$ en tramos sucesivos de duración $t$ tienen cuarta norma $\le C_1H$ por (BordesMedia) y estacionariedad.

Para $J\ge1$ entero se sigue que
$$
 \sqrt{dJ}\,H\le\|M_j(Jt)\|_2,\qquad
 \|M_j(Jt)\|_4\le C_2\sqrt J\,H .
$$
La primera es la isometría. Para la segunda basta expandir la cuarta potencia paso a paso. Si $a_n=\|M_j(nt)\|_4/(C_1H)$, el término lineal en el último incremento desaparece por la martingala, y Hölder da $a_n^4\le a_{n-1}^4+6a_{n-1}^2+4a_{n-1}+1$. Esto implica $a_n\le C\sqrt n$ por inducción. Por interpolación entre primera y cuarta norma la primera norma es al menos $c_3\sqrt J H$. Como la martingala es centrada la parte positiva tiene media al menos la mitad de ese valor. Recortando por debajo en $c_3\sqrt J H/4$ y usando Cauchy–Schwarz se obtiene probabilidad separada de cero de superar dicho nivel. Así, por (BordesMedia), para todo $J$ suficientemente grande,
$$
 \mathbb P\{W_{Jt}-Jt V_j\ge c_4\sqrt J\,H\}\ge\pi_0>0,\qquad
 \|W_{Jt}-Jt V_j\|_4\le C_3\sqrt J\,H .
\tag{MaximoMedia}
$$
Los eventos de esta fórmula usan solamente los relojes. La entrada estacionaria se introdujo para estimar sus probabilidades.


### 4.2. Elección del umbral y retorno a las ventanas de masas

Usamos (BordesSinc) de [sincronizacion.md](sincronizacion.md) §2 en la pendiente $r$, centrando ahora en $2tV_j$. La prueba por puentes simultáneos y máximo superior sigue válida por la uniformidad anterior, y el cambio de centrado cuesta $O(H)$. Sean $B$ una constante de tolerancia en unidades de $H$ y $7/8$ la probabilidad mínima de éxito. Fijamos $J_0$ suficientemente grande en (MaximoMedia) para que $c_4\sqrt{J_0}-B\ge1$. Concatenamos $L$ pares independientes de losas de duración $2t$ y $J_0 t$ respectivamente. En cada par, la primera une cualquier residuo al origen de un camino alto de la segunda, aunque éste se determine observando la segunda. Para $T=L(J_0+2)t$ obtenemos así
$$
 q(L)\ge (7\pi_0/8)^L,\qquad
 q(b)=\mathbb P\{W_T\ge TV_j+bH\}.
$$
Por la segunda cota de (MaximoMedia) hay $b_0=C_4\sqrt L$ con $q(b_0)\le1/4$. Para $L$ grande y fijo, en la malla $b_0+(4B+1)\mathbb N$ hasta $L$ existe $b$ con $q(b-4B-1)^2\le q(b)/2$, pues si no el doble de la cola se acota por elevaciones sucesivas al cuadrado, en contradicción con el minorante exponencial.

Por BK para listas disjuntas de cobros, con probabilidad al menos $(7\pi_0/8)^L/2$ hay un camino al nivel $b$ y no hay dos con listas disjuntas al nivel $b-4B-1$. Se agregan dos bordes independientes de duración $2t$ cada uno pidiendo (BordesSinc). En la pendiente $r$, entre cualesquiera extremos hay un testigo de premio al menos $S V_j+(b-2B)H$, $S=T+4t$. Para hacer la comparación simultánea basta exigir además, para todos los caminos completos $\gamma$,
$$
 G(\gamma)+r n(\gamma)-S V_j
 \le M H-(H/P)|n(\gamma)-Sv'(r)|.
$$
Con $M$ fijo suficientemente grande se paga en probabilidad absoluta menos de la mitad del éxito anterior. En efecto se usan (TodoAnillo) en $r\pm H/P$, (CU), $S(H/P)^2=O(H)$ y $S(v(r)-V_j)=O(H)$, con $L,J_0$ ya fijos. Este cono encierra los desplazamientos de los testigos y de todos los óptimos a pendientes a distancia $\le H/(2P)$ de $r$ en $Sv'(r)+[-C_5P,C_5P]$. Para verlo se descuenta en cada camino el desplazamiento común $Sv'(r)$ al cambiar de pendiente. El resto de la perturbación cuesta a lo sumo la mitad de la penalización lineal del cono, y en el testigo su módulo es $O(H)$ por el mismo cono a pendiente $r$. Luego, para $2C_5\delta\le1$ y $\delta\le1/2$, el costo de volver a $r$ al comparar con el testigo es a lo sumo $H$. Así todos esos óptimos tienen en la parte central premio a $r$ al menos $TV_j+(b-4B-1)H$.

Esto da las tres conclusiones de [sincronizacion.md](sincronizacion.md) §1 en (CentroMedia). En efecto todo par de óptimos comparte una marca, el intercambio de colas da rango uno y los antepasados compatibles han de coincidir en residuos. La repetición en losas independientes da §5 de esa nota. Para sus §§7 y 8.1, la cota (DesplazarSinc) para una duración fija múltiplo de $t$ y pendientes $O(H/P)$ a distancia de $\rho$ sigue siendo la misma. La prueba de (VariacionSinc) para las distancias usa los cortes virtuales desde el último éxito y el orden de esos cortes al variar la masa. En particular si $F_i$ son las etiquetas consecutivas y $E_i=[F_{i+1}-F_i]_P$ las distancias orientadas, la suma de $E_i/P$ tiene normas de todo orden acotadas. La misma cota en la cadena independiente de máscaras y la convexidad de los máximos de §8.1 dan (CorrectorSinc). La elección del centro no modifica ninguna de esas identidades.

### 4.3. Una subventana de (DatosMedia)

En (DatosMedia) al menos un extremo, $e=k$ o $e=l$, cumple $\|u^e\|\ge c_*H/(2\sqrt t)$. Aplicamos (CentroMedia) en esa masa, tomando $A$ suficientemente grande desde la construcción de (Separar). Por (LipEtiqueta) de [etiqueta_marcador.md](etiqueta_marcador.md) §4,
$$
 \|u^j-u^i\|\le C_6 |j-i|/\sqrt t\qquad(i,j\in[k,l]).
$$
Más generalmente todos los índices del tramo recorrido desde $e$ hasta el primer índice con diferencia de norma $\|u^j-u^e\|\ge c_*H/(8\sqrt t)$ cumplen (DifusionGrande) con un mismo $d>0$ para $H$ grande. En efecto el exceso al cruzar es a lo sumo $C_6/\sqrt t$. El tramo tiene longitud comparable a $H$. Lo dividimos en un número acotado de intervalos de largo $\le\delta H/2$ con la constante uniforme de (CentroMedia). Por la desigualdad triangular alguno, $[a,b]$, satisface
$$
 \|u^b-u^a\|\ge c_7 H/\sqrt t .
$$
En particular $b-a\asymp H$. Se tiene (CorrectorSinc) en ese intervalo, y por Cauchy–Schwarz la suma de $\mathcal T_j/P^2$ sobre $a\le j<b$ es al menos $c_8 H/t$. Así (ParcialesMedia) también fuerza para $\epsilon$ fija suficientemente pequeña la cota inferior de orden $\epsilon H$ en segunda norma para el máximo de las predicciones parciales. La comparación directa (CompararMedias) da esa cota ya en primera norma para los dos extremos del intervalo.


## 5. Predicción de la actividad tras una espera

En la misma masa $j_*$ de §2 y para cierta constante fija $\epsilon_2>0$ se tiene una cota más fuerte que (TodoTiempoMedia). Sea
$$
 F_j(h)=P^{-1}\sum_i f(\eta_i)-V_j .
$$
Para todo $0\le v\le\epsilon_2t$ y $0<u\le\epsilon_2t$,
$$
 \boxed{\displaystyle
 \left\|\mathcal P_v A_{j_*,u}\right\|_1\ge c_9 uH/t,\qquad
 \left\|\mathcal P_v F_{j_*}\right\|_1\ge c_9 H/t.}
 \tag{EsperaMedia}
$$
La primera cantidad es la primera norma de la predicción desde la entrada inicial de la corriente espacial media centrada durante $[v,v+u]$, integrando también los relojes de la espera. La segunda es para la actividad instantánea a tiempo $v$.

Para probarlo fijamos $\epsilon_2<\epsilon_0/3$ de modo que el costo de (RestoMedia) para $\alpha=\epsilon_2$ sea a lo sumo $c_1\epsilon_0 H/8$. Escribimos $\epsilon_0t=v+nu+w$, $0\le w<u$. En la masa elegida,
$$
 A_{j_*,\epsilon_0t}
 =A_{j_*,v}+\sum_{a=0}^{n-1}\mathcal P_{v+a u}A_{j_*,u}
       +\mathcal P_{v+nu}A_{j_*,w} .
$$
Esto vale por (DerivaMedia), tomando $A_{j,0}=0$. Por contracción, el costo de la suma en primera norma es a lo sumo $n\|\mathcal P_v A_{j_*,u}\|_1$. Se absorben los dos restos como en §2 y se usa $n\le\epsilon_0t/u$. El límite $u\downarrow0$ de la primera desigualdad dividida por $u$ da la segunda.

En particular para la potencia $p$ bastaría probar, localmente y en la ventana de (PrediccionMedia),
$$
 \mathbb E\left|\mathbb E\left[
   P^{-1}\sum_i f(\eta_i(u))-V_j\mid h(0)\right]\right|
   =o(P^2/u^2).
\tag{ActividadMedia}
$$
En efecto (EsperaMedia) en $v=\epsilon_2t$ contradice ese control. Aquí no hemos probado la necesidad de (ActividadMedia).

## 6. Una prueba sobre los modos espaciales de la entrada

En (PrediccionMedia) se pueden conservar como pruebas sólo exponenciales de promedios lineales de la altura corregida inicial. Para un polinomio trigonométrico real $g$ de período uno y media cero definimos
$$
 Z_g=\exp\left(\frac{\mathrm i\,u}{P^3}
       \sum_{x=1}^P g(x/P)(h_x(0)+rx)\right),\qquad \mathrm i^2=-1 .
$$
Para $P$ mayor que el grado de $g$ esta variable no depende del ancla del perfil. El tiempo $u$ es el de la corriente observada. Bajo (CU), la potencia $p$ es equivalente a
$$
 \boxed{\displaystyle
 \frac u{P^2}\left|\mathbb E[(J_j(u)-uV_j)Z_g]\right|
 \longrightarrow0\quad\text{para cada }g\text{ fijo}}
 \tag{ModosMedia}
$$
en todas las sucesiones de (PrediccionMedia). La necesidad se sigue por condicionar primero en la entrada y aplicar (PrediccionMedia). Se admite verificar el criterio sólo para los coeficientes racionales en la base de senos y cosenos.

**Prueba de suficiencia.** En el fallo tomamos $u=\epsilon_0t$ y $j=j_*$ de §2. Interpolamos linealmente los valores
$$
 Y_P(x/P)=\frac u{P^2}\left(h_x(0)+rx-
     P^{-1}\sum_{i=1}^P (h_i(0)+ri)\right)
$$
en el círculo de longitud uno. Forman variables aleatorias en el espacio de funciones continuas de media cero, con la norma uniforme. Se tiene $u/P^2\asymp1/H$ por (DatosMedia). Sus normas uniformes tienen momentos de orden cuatro acotados por (Rango) de [cruces.md](cruces.md) §3. Además sus leyes son ajustadas en ese espacio por (ModuloInterior) de [vueltas.md](vueltas.md) §5.1 y estacionariedad. Para precisar la aplicación, el control del módulo allí se toma en un solo tiempo determinista en el tercio central. El perfil tiene la misma ley de gradientes que la entrada de aquí. En el fallo de $p\le3$ se puede usar en esa prueba la escala de altura mayor $\min(\sqrt w,H(w/t)^{1/3})$ a duraciones $w\le t$, porque los controles de puentes a esa escala se siguen ajustando la pendiente y el mayorante de (R) a parámetros $\ge1/H$ es a lo sumo $2H^3 a^3/t$. El margen de las perturbaciones es el de [cruces.md](cruces.md) §2. Por interpolación lineal el mismo control del módulo, con el radio disminuido por un factor fijo, vale en el círculo continuo.

Para un perfil continuo de prueba $y$ de media cero evaluamos el predictor sobre la entrada $h_x=-rx+(P^2/u)y(x/P)$. Se admiten estas alturas reales en los relojes del anillo. Sea
$$
 L_P(y)=(u/P^2) A_{j,u}(h).
$$
Estas funciones son $2$-Lipschitz en la norma uniforme. La evolución del máximo no aumenta la máxima diferencia entre dos perfiles de la misma torsión y hay que restar la diferencia inicial de las medias. Además $|L_P(0)|$ está uniformemente acotado por el control de $uV_j-\mathbb EW_u^{(P)}(r)$ usado en (RestoMedia), o por (Ban) a duración $u$. En consecuencia,
$$
 L_P(Y_P)=(u/P^2) A_{j,u}(h(0)),\qquad
 \mathbb E|L_P(Y_P)|\ge c_{10}>0 ,
$$
con segundas normas acotadas. La primera igualdad usa que el predictor no depende del ancla.

Pasando a una subsucesión podemos suponer $Y_P\Rightarrow Y$ y $L_P\to L$ uniformemente en cada compacto del espacio de perfiles. Para lo segundo basta una diagonal sobre un conjunto numerable denso, el control de $L_P(0)$ y la cota común de Lipschitz. La convergencia conjunta de $(Y_P,L_P(Y_P))$ se sigue del ajuste y de esa convergencia uniforme en compactos. Por integrabilidad uniforme tenemos $\mathbb E|L(Y)|\ge c_{10}$ y $\mathbb E L(Y)=0$.

El exponente de $Z_g$ es $\mathrm i P^{-1}\sum_x g(x/P)Y_P(x/P)$. Esas sumas sin el factor imaginario convergen a $\int_0^1 g y$ uniformemente en compactos de perfiles por equicontinuidad. Por (ModosMedia), al condicionar en la entrada y pasar al límite,
$$
 \mathbb E\left[L(Y)\exp\left(\mathrm i\int_0^1 g(x)Y(x)\,dx\right)\right]=0
 \qquad\text{para todo }g.
$$
Se pasa de coeficientes racionales a reales por continuidad dominada. La unicidad de la transformada de Fourier en cada dimensión finita implica que la esperanza condicional de $L(Y)$ dado cualquier número finito de coeficientes de Fourier de $Y$ es cero. Todos los coeficientes juntos determinan $Y$, por ejemplo reconstruyendo la función continua por sus medias de Fejér. La convergencia de las esperanzas condicionales da $L(Y)=0$ casi seguramente, contradicción. Esto prueba (ModosMedia).


### 6.1. La identidad del generador que sí se obtiene

Por compensación (ModosMedia) pide exactamente que tienda a cero el módulo de
$$
 \frac{u^2}{P^2}
 \,\frac1u\int_0^u \mathbb E[Z_g(h(0)) F_j(h(v))]\,dv .
$$
Hay una identidad del generador para una proyección espacial diferente. A período fijo suficientemente grande, para $\lambda=u/P^3$,
$$
 0=\mathbb E \mathcal L Z_g
 =\mathbb E\left[Z_g\sum_x
       \big(\exp(\mathrm i\lambda g(x/P) f(\eta_x))-1\big)\right].
$$
Se usa la media cero discreta de $g$ para la estacionariedad. En consecuencia por el resto cuadrático de la exponencial y (MomN) de [multilineas.md](multilineas.md),
$$
 \frac{u^2}{P^2}
 \left|\mathbb E\left[Z_g\,P^{-1}\sum_x
          g(x/P)(f(\eta_x)-V_j)\right]\right|
 \le C_g\frac{u^3}{P^5}=o(1)
$$
en la ventana, pues $1/\xi\le3/2$. Esta cota tiene el factor adicional $g(x/P)$ en la actividad y observa el mismo instante de la prueba. No da el promedio espacial sin ese factor en (ModosMedia). Agregar una constante al polinomio de prueba cambiaría el anclaje de la exponencial bajo la evolución y la primera igualdad del generador dejaría de estar justificada. Hasta aquí no se ha obtenido la cancelación de la corriente media pedida por el criterio.

