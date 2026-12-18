# Auditoría adversarial de [412] y del balance racional

**15 de diciembre de 2026. Dictamen favorable.** Revisé [412, §§1–6](412_retiradas_hasta_la_escala_del_grupo_y_orden_71_sobre_30.md) `fa66e21d7fdd06cd34755c50d89402d7084656a1710adbad9e466aaaec0bb5df` y [balance_412.py](balance_412.py) `b3b7f1a199c1debaee4e410f1453a46e623d6867bf64e326dc85e4fa630d2d00`. Se obtiene [412, (1)] para todo $\epsilon>0$, con uniformidad en los intervalos deterministas indicados. El cambio de centro da el umbral suficiente $0<a<43/53$ de §6. La igualdad y el término total de orden $5/2$ quedan abiertos. No encontré una brecha pendiente.

La versión revisada ya distingue en §5 las dos expresiones límite de una frontera de la elección de lema en un problema efectivo. La distinción importa. Por ejemplo, $Y=0$ da $R\le\ell/16$ y no habilita [373, §1], aunque se evalúe en esa recta el límite del costo alto. Análogamente, [379, §1] exige $H>\ell$. En §6 queda identificado el parámetro $B_0$ con el $B$ de [407, §1].

Tomé como entradas los resultados anteriores con sus alcances verificados. Reconstruí los productos de cada región, volví a maximizar con aritmética racional mediante una partición propia y comparé además las evaluaciones individuales del programa. Las huellas de las notas recientes [400]–[411] concuerdan con sus dictámenes.

## 1. Ley, árbol y esquinas

La raíz es ordinaria. Hay $M=\lceil\ell^{120}\rceil$ filas independientes de Poisson de tasa uno y duración $M\ell$. En [265, (1)] se toma $|U|=\lceil\ell^{60}\rceil$ con márgenes de al menos $M/5$. El bloque de altura $R_*=2^{\lfloor5\log_2\ell\rfloor}$ se puede centrar dentro de $U$, redondeando hacia cualquiera de los dos lados en el empate. Los árboles y grupos se fijan antes de observar los relojes. Todas las restas en la raíz usan la anulación conjunta de [117]. Su diferencia con las convenciones de medias individuales y de parejas de [265, §2] se paga en una excepción de probabilidad $\le M e^{-\ell}$, usando por fila una ventana sucesiva de duración $\ell$. Los momentos del número de marcas absorben cualquier cantidad polinómica fija de términos.

Escribo $q=71/30=11/6+\Gamma$, $\Gamma=8/15$. Las alturas mínima y máxima del árbol son $H_0\asymp\ell^{1/5}$ y $R_{\rm alto}\asymp\ell^{13/5}$. Son diádicas y dividen $R_*$. El techo cúbico de [340, (3)] y su separación inferior de $\ell$ se cumplen en $R_{\rm alto}$. Después de dividir por fila, la calibración cuesta
$$
  1/(\ell s_{R_{\rm alto}})\asymp\ell^{-3/2-13/15}=\ell^{-q}.
$$
La aproximación de las hojas por [370, (4)] cuesta $\ell^{-5/2}H_0^{2/3}\lesssim\ell^{-q}$. En [117, (1)] se resta $\delta$ al sumar los costos de los hijos. Sustituirla por $Z_{r_*}$ añade al recuento la pareja de filas de ese corte. Cada pareja interna de un bloque alto pertenece a una hoja o al único padre en que se separa. Las fronteras restantes y la falta de una pareja en la longitud total cuestan $O(\ell^{-2}/R_{\rm alto})$ por fila, por [265, §2]. Esta es la suficiencia de [400, §3], ahora con $7/15<\Gamma<2/3$.

En [129, (3)] los signos son $+,+,-$ para los pares separados y $+$ para la esquina. Por los redondeos, $2H_0>\ell^{1/5}$ y $R_{\rm alto}\le\ell^{13/5}$. En todo el cierre $-4/5\le x\le8/5$ se tiene $y=3x/5-8/25\ge-4/5$ y $y\le x$. En particular $l$ crece al menos como potencia y $l\le H/16$. La potencia relativa de $\ell^{-5/2}l^{5/3}$ es $5y/3-x+\Gamma=0$.

* Para $x\le0$ se usa [400, (3)] sobre la diferencia de esquina y pareja, incluida la parte condicionada por visitas exteriores. El término adicional $\ell^{-5/2}H^{2/3}$ tiene potencia relativa $\Gamma-1-x/3\le-1/5$.
* Para $x>0$ se paga $|\mathbb E Z_{r_*}|$ con potencia relativa $-19/30-x$. Para la esquina se enumeran las filas de la izquierda en orden creciente y las de la derecha en orden decreciente. Las exigencias previas forman dos intervalos exteriores deterministas, tal como requieren [252, (2)] y [403, (2)]. En el primer tramo $1+x\le 2-1/100$. En los dos siguientes los márgenes de $2+2\rho/3-\eta$ sobre el extremo superior de $1+x$ son $99/1000$ y $97/3000$. Las potencias relativas restantes, en los extremos inferiores de los tres tramos, son $-947/1500,-91/750,-197/1500$, respectivamente. En los puntos de empalme ambos cálculos alcanzan.

## 2. Geometría y clasificación efectiva

Sea $R_j=2^jl$ y $Y=y+j\log_\ell 2$. Para $\ell$ grande, uniformemente incluso en la primera etapa,
$$
   \ell^{1+Y}/32\le R_j\le\ell^{1+Y}/16,\qquad
                      R_j/5\le m_j=\lfloor R_j/4\rfloor\le R_j/4 .
$$
La primera regla de $Y_*$ domina $y$ hasta $12/25$, pues $y\le x$ y $y(12/25)=-4/125$. La segunda también lo domina, pues $4x/3-2/5-y=11x/15-2/25>0$ allí. En $12/25$ hay dos alturas finales posibles, con $Y_*=9/50$ o $6/25$. Se hace al menos una retirada y como máximo $O(\log\ell)$.

Antes del paso $j$ se han retirado $R_j-l$ filas. El hueco mide $R_j$ o $R_j+l$. La frontera central deja al menos $m_j$ filas por lado antes y después de ese paso, y $f-\max A^+\le2R_j$. Al último paso $N$ le corresponde $Y_*- \log_\ell 2<Y_N\le Y_*$. En el par alejado se usa $m=\lfloor R_N/4\rfloor$ y el **nuevo** hueco. Así $m\asymp\ell^{1+Y_*}$. La retirada total $2R_N-l\le H/8$ deja longitudes $\ge 7H/16-H/8=5H/16$. No hace falta que esa retirada sea $o(H)$. Quedan las distancias $O(H)$ a los extremos lejanos, los márgenes macroscópicos de $f,f\pm m$ y la separación de grado respecto de $M$. [374, (2)] se usa sólo como telescopía. En particular cada interacción tiene su valor original independientemente del cambio de frontera entre etapas.

En el dominio medio con $x<12/25$ y $Y>0$ vale $Y\le9/50$. Si $Y\le0$ la media requiere $x>3/10$. Para $x\ge12/25$ el único modo de quedar en media es $R<\ell$, que da $Y<\log_\ell32$ y $x<8/15+(5/3)\log_\ell32$. Para entrar en el segundo recinto del §2 basta tomar $\log_\ell32\le1/250$. Esto cubre la franja en la que el redondeo o el prefactor de $R$ decide entre media y alta. En una alta efectiva $R\ge\ell$ implica $Y>0$. El factor $b_0/b$ con $b_0=\lceil\ell^\xi(1+\sqrt{R/\ell})\rceil$ es comparable a $\ell^{\max(Y,0)/2-p}$ también cuando $R/\ell$ queda acotado por constantes positivas.

## 3. Qué se paga en cada clase

En lo que sigue omito pérdidas arbitrarias y factores constantes. El objeto es el módulo de una media. Las cotas en valor absoluto de la variable que se usan en las esquinas y en la alta directa son más fuertes. Para las sumas de pesos hace falta conservar las cancelaciones dentro de la esperanza.

**Corta con $x\le0$.** Aquí $H\le\ell$, $m\asymp R$, $m\le H/4$ y la potencia de $m^3/H$ es $2+3Y-x\ge2/5$, de modo que se puede pedir $m^3/H\ge\ell^{1/3}$. Los cargos son nulos. En [410, (2)] escribo $z_R=(R/H)^{1/3}$. La suma simple lleva
$$
   P_1=q_H z_R^2,\qquad
   P_2=z_R\widetilde Z_H(q_H z_R)
                 \le z_R\widetilde Z_H(q_H).
$$
Las dos opciones que forman el mínimo en [390, (3)] son crecientes en el soporte. El peso de nodo malo y vecino es $z_R^3\asymp\ell^{Y-x}$, mientras el resto $T_d^n$ va sin esa ganancia. Se usa la extensión probada en [410, §4], esencial cerca de $x=-4/5$ donde fallan los antiguos mínimos de [389] y [409]. En [408, (1)] valen $R,m\le\ell$, $b\ll\sqrt\ell$ y $r=\lceil(d/\sqrt\ell)^3\rceil=o(m)$ con margen de potencia. Para el alejado con $x\le0$ valen el mismo margen de $m^3/H$ y los de [152, §1]. Se emplea [348, (7)] con [372, (4)] y [390, §2] en el orden uno. En los órdenes superiores se puede usar $\widetilde Z_H(q_H)\lesssim1$.

**Corta con $x>0$.** Las alturas cumplen $\ell<H\le\ell^{13/10}$, $1+Y\ge17/25$, $m\le R\le\ell$. Son suficientes para [389, §1] y [409, §1] incluso si $R<\ell^{18/25}$. Los dos cargos izquierdos son iguales. La razón de amplitudes es $\asymp\ell^{-p}$. El primer precio de [389, (1)] lleva además $\min(1,q_H(R/H)^{2/3})$, de potencia $\min(0,(x+2Y)/3)$. El segundo conserva sólo la razón. Por [409, (1)] se añade el factor $q_R/Q_H\asymp\ell^Y$ a la cuarta potencia de la malla y al vecino. No se añade al resto. En [408, (2)] se necesita aquí la primera línea sin $J$, pues $b\lesssim\ell^{3/20+\xi}\ll\sqrt\ell$. Para ambos signos se conserva la selección común y el filtro determinista del cambio de pesos.

**Media.** Se cumplen $\ell<H\le\ell^{77/50}<\ell^{17/10}$, $1+Y\ge43/50>18/25$ y $1+Y\le59/50<6/5$. El mínimo de $2+3Y-x$ en los recintos es $32/25$. Así se cumplen [379, §1] y las dos orientaciones de [152] y [336], con la extensión de [138, §1], por ejemplo con $\zeta=1/4$. Al soltar $P_R\le1$ en [379, (1)] ambos precios simples llevan $\ell^{-g_*}$, al igual que los tres de la malla. Para $R\le\ell$ la diferencia entre el cargo común y el propio es $O(1)$ por $Rv_2(\lambda)=O(1)$ y el redondeo. Se absorbe en la regularidad de [126, (2)] tomando la pérdida de [138, (1)] menor que $\xi$. Para $R>\ell$ se usan los cargos propios. La regla auxiliar de [379, §3] controla las diferencias de pesos, sin imponerla a las lecturas de duración.

**Alta.** Los supuestos de tamaño de [373, §1] admiten $H\le\ell^{13/5}<\ell^3$, $R\ge\ell$, $m\le H/4$ y $m$ de potencia inferior fija. Aquí y en la alejada positiva se aplica la extensión de [340, §4]. El cargo redondea la pérdida exacta, $B=o(s_M)$ porque $s_M\asymp\ell^{81/2}$, y el tope visto al invertir el pago de entrada es $2b$, por [248, §2]. No se requiere $B\ll d$ ni el antiguo techo $m\le\ell^{6/5}$. En la alta con malla [401, (2)] conserva $b_0/b\asymp\ell^{(Y-x)/2}$ en **todos** los sumandos, incluido $W_H$. El primer orden en (4) carece del factor $d/s_m$ y así lo cobré.

En la alta, si $\Delta\le g_*$, la aplicación de [405, (8)] es por su prueba. [373, §§2–3] da los dos desplazamientos antes de elegir malla y su distancia uniforme es $\le b_0$. Por [126, (4)] la diferencia de interacciones vale $2\{\Phi(C_f-g^-)-\Phi(C_f-g^+)\}$ en la regularidad. Su módulo es $\le2b_0$ y, para no anularse, exige disjunción a la derecha. La detección recupera el cargo a la salida de la banda por [248, (2)] y [340, §4]. Por [119, (2)] cuesta $O(K b/s_m)$ con $K$ polilogarítmico y margen en $b/s_m$. Resulta el precio directo $b_0 b/s_m$. Así se evita suponer que el nuevo dominio coincide con $x\ge23/17$ de [405].

**Alejada positiva.** El término con $T_d$ de [340, (4)] se reemplaza por $T_d(d/s_m+T_d)$ usando [346, (6)] en la prueba de [340, (5)]. Ello requiere $\sqrt\ell\,\ell^\eta\le d$ y $d\le s_m\ell^{-\eta}$. El pago transportado a tope $2b$ satisface la invariancia y constancia de [338, §1] en toda la malla por [248, §2]. Tras controlar primero los tramos deterministas y luego las celdas seleccionadas, se trunca la suma simple para probar el residuo de [340, §3]. Los órdenes siguientes ya cuestan $T_d^2$ o menos.

**Duración en (5).** Se separa el producto con la duración antes de insertar los selectores para el residuo. No se presupone independencia entre ambos productos. De [156, (7)] se obtiene $W_HT_d^{j-1}$ en el orden $j$, con [348, §5] para $x\le0$ y [340, §4] en el régimen de pago de entrada. Se usó $|\kappa_{\sqrt\ell}p'(\ell)|w_H\lesssim H^{2/3}/\ell=q_H H^{-1/3}$. Fuera de $[-3/5,6/5]$ basta sumar desde $j=1$. Dentro se suma desde $j=2$ y se trata el primer orden por separado en cada signo.

* Con $x\le0$ [411, (1)] permite que $Q_H=q_H$ multiplique también a $U_d$. Las restantes condiciones de [404] se cumplen, en particular las de [391, §1] y los dos márgenes de [152, §1]. En la duración se conservan las dos sumas parciales de [411, §4].
* En la corta positiva y media, [391, (1)] sustituye el costo del primer orden de [368, §1] o [379, §4] sobre los desplazamientos directos. Se usa $Q_H=1$ y se mantienen los productos anteriores sin cambiar sus pruebas.
* En la alejada positiva, [402, (1)] se aplica con el propio cargo de entrada y la duración centrada y truncada en $J$. Permite $B$ mayor que un paso y $m$ mayor que $\ell^{6/5}$. En todos los casos los pasos y mallas son deterministas.

Se obtiene exactamente (6). El factor adicional de [409] nunca se usa en esa estimación.


## 4. Potencias reconstruidas por productos

Pongo $h=1+x$, $v=1+Y$, $S=1/2+h/3$, $\sigma=1/2+v/3$, $\pi=h-q=x-5/6-\Gamma$. Una potencia relativa de un precio será su exponente menos $\pi$. En esta cuenta se omiten $\xi,\theta$ y las pérdidas de los lemas. Los exponentes de $b$, $Q_H$, $d$, $e$ son $p,u,D,\sigma-a_e$ y los de $T_d,T'_e$ son $z=p+S-2D$, $z_e=S-2(\sigma-a_e)$. Los tres productos de referencia dan
$$
\begin{array}{c|c|c}
 \text{producto}&\text{potencia sin dividir}&\text{relativa}\\ \hline
 b^2 Q_H^2/s_m & 2p+2u-\sigma &\Delta\\
 q_H Q_H H^{-1/3} b/s_H & x+u-h/3+p-S & w\\
 q_H H^{-1/3} b Q_H/s_m & x-h/3+p+u-\sigma & E+u .
\end{array}
$$
Usé $x=2p+u$, por lo que $w=\Gamma-1/3+(u-p)/3$. La razón de amplitudes tiene potencia $-g_0$. En la corta, el factor suplementario lleva $Y-u$, dando $-g_*=-p+Y-u$. En las demás $g_*=g_0$. Por tanto el nodo malo cuesta $\Delta-g_*-4a_d$, el vecino $\Delta-g_*+p-D$ y el resto $\Delta-g_0+64z$. La alta directa requiere sólo $\Delta-g_*$. La elección de $4a_d$ en las altas con malla anula el primer exponente y en los otros casos domina tanto $\Delta-g_*$ como $E+u$.

En la primera línea de (5), la potencia relativa del factor $q_H T_d d/s_m$ es $A=z+5/6+\Gamma-a_d$. Se suma la potencia de $P_1$ menos $2h/3$ o la de $P_2$ menos $S$. En la segunda línea, $q_HT_d^2$ da $K_2=2z+5/6+\Gamma$ y las correcciones son $u-2h/3,-S$. En (4) el primer factor es $q_HT_d\ell^{-g_*}$, dando $A+a_d-g_*$ antes de $-2h/3$ o $-S$. El último costo de duración de (4) da $w-g_*$.

En $x\le0$ las dos alternativas para $\widetilde Z_H(q_H)$ comparten los exponentes $x$ y $-1/6+x/3$. Tomé el segundo argumento del mínimo de [390, (3)] en $x\le-1/2$, que añade $1/4+3x/4$. Tomé el primero en $x\ge-1/2$, que añade $3x/4$ y $-1/2-2x/3$ por [372, (3)]. Son mayorantes. Cada alternativa se comprueba hasta la frontera. El término con $Z$ incluye además la potencia de $P_2/Z$.

En (6) la parte de órdenes superiores da $w+z$. La llave de seis costos suma a $E+u$ una de las potencias
$$
     -4a_d,\quad -4a_e,\quad z-a_d,\quad 2z,\quad z_e-a_e,\quad 2z_e .
$$
Los tres últimos sumandos dan $x-h/3-\pi$ más, respectivamente,
$$
               x+z_e-2h/3,\qquad x+z_e-S,\qquad x-h/3-S .
$$
Al simplificar resultan las tres últimas filas de [412, §5]. El término que se usa sin segunda malla en (5) tiene $w\le0$ si $x\le-3/5$ o $x\ge6/5$. En el interior del intervalo el costo directo de duración puede ser positivo. La alta con malla satisface $w-g_*=1/5-2x/3+Y/2\le0$, con igualdad a lo largo del segmento $Y=4x/3-2/5$ entre $12/25$ y $6/5$.

## 5. Maximización racional independiente

Primero recorté por semiplanos el triángulo $-4/5\le x\le8/5,\ y\le Y\le x$, con fracciones. Para un segmento $UV$ y una restricción afín $f\ge0$ conservé los extremos admitidos y, ante signos opuestos, el punto $U+(V-U)f(U)/(f(U)-f(V))$. Mantuve también las caras de dimensión uno. Usé estos dominios dentro del triángulo.

* Corta inferior hasta $x=0$, corta positiva de $0$ a $3/10$ con $Y\le0$.
* Los dos dominios de media de §2, subdividiendo el segundo por el signo de $Y$. El solapamiento sirve para probar cada mayorante con sus fronteras.
* Alta desde $12/25$, $0\le Y\le4x/3-2/5$, cortada por $\Gamma-x/2+Y/6=0$. La alta directa queda en $Y\le3x-16/5$, posible sólo desde $x=6/5$ al intersectar con $Y\ge y$.
* Alejada en $Y=x$ hasta $9/50$ y desde $6/5$, separando ambos signos de $x$, en $Y=9/50$ entre $9/50$ y $12/25$ y en $Y=4x/3-2/5$ entre $12/25$ y $6/5$.

A cada clase le añadí sus cortes propios de duración, $x=-1/2$ para el soporte, $x+2Y=0$ para la corta positiva y la igualdad de los argumentos del máximo de $4a_d$ donde corresponde. La diferencia $\Delta-g_*-E-u$ vale $1/3-2x/3+Y$ para la corta, $1/3-2x/3+\max(Y,0)/2$ para la media y $1/3+x/3-p>0$ para la alejada. Se incluyen, por ejemplo, los vértices $(1/5,-1/5),(2/7,-1/7),(16/55,-8/55),(203/400,1/100),(27/50,1/250)$. El máximo de cada rama afín en una cara se alcanza en un vértice. Para el máximo de varias formas afines también basta comprobar los vértices. La selección de la rama en cada cara se hace en su interior relativo, reteniéndola en toda la clausura.

Obtuve 21 caras contando los segmentos, 28 vértices geométricos distintos y 50 combinaciones de subclase y vértice. La evaluación de los productos por cara dio 1068 valores contando las repeticiones de caras contiguas. Los máximos son los siguientes. Los puntos exhiben una realización en el dominio cerrado del cálculo, que puede ser más amplio que el de las etapas efectivas.

| Fila de [412, §5] | Máximo | Caso en la clausura | $(x,Y)$ |
|---:|---:|---|---|
| 1 | $-1/10$ | Alta | $(6/5,2/5)$ |
| 2 | $0$ | Media | $(1/2,0)$ |
| 3 | $-37/600$ | Alejada | $(12/25,9/50)$ |
| 4 | $-32/5$ | Alta | $(6/5,2/5)$ |
| 5 | $0$ | Corta inferior | $(0,0)$ |
| 6 | $-13/600$ | Corta inferior | $(-1/2,-31/50)$ |
| 7 | $-1/150$ | Corta positiva | $(0,-8/25)$ |
| 8 | $-1/20$ | Media | $(3/10,-7/50)$ |
| 9 | $-7/60$ | Media | $(3/10,-7/50)$ |
| 10 | $-11/75$ | Alta | $(12/25,0)$ |
| 11 | $-23/150$ | Alta | $(12/25,0)$ |
| 12 | $0$ | Alta | $(6/5,6/5)$ |
| 13 | $0$ | Alta | $(6/5,2/5)$ |
| 14 | $0$ | Alejada | $(6/5,6/5)$ |
| 15 | $-1/8$ | Media | $(3/10,-7/50)$ |
| 16 | $0$ | Media | $(8/15,0)$ |
| 17 | $-4/75$ | Corta inferior | $(0,-8/25)$ |
| 18 | $-151/6000$ | Media | $(27/50,1/250)$ |
| 19 | $-73/375$ | Media | $(27/50,1/250)$ |
| 20 | $-67/300$ | Corta inferior | $(0,-8/25)$ |
| 21 | $-43/75$ | Corta inferior | $(0,-8/25)$ |
| 22 | $-1/30$ | Corta inferior | $(-3/5,-17/25)$ |
| 23 | $-12/125$ | Media | $(27/50,1/250)$ |
| 24 | $-2/15$ | Media | $(8/15,0)$ |

En la fila 5 se alcanza cero en $(0,0)$ también para las otras dos clases de (5). En la fila 13 el punto corresponde al precio directo. Para confrontar el programa repetí el recorte usando además todas sus rectas en el triángulo completo. Hallé exactamente sus 77 intersecciones, con 109 ternas de punto y modo, y contrasté una por una las 1368 evaluaciones con los exponentes de §4. Las 26 claves se reducen a 24 filas al reunir las tres de $I$. El control de esquina en $99/100$ está fuera de ese cálculo y lo comprobé aparte en §1. Ejecuté también el programa con sus aserciones activas.

### Doble lectura de las fronteras

* En $x=-1/2,\ Y=-31/50$ la fila 6 vale $-13/600$ por la izquierda y $-19/300$ por la derecha. El programa ensaya el mayor en la igualdad. Ello controla ambos.
* En $x=0,\ Y<0$ la potencia de $P_1$ en la corta converge a $2Y/3$ por ambos lados. La de $P_2/Z$ llega a $Y/3$ por la izquierda y a cero por la derecha. En $Y=-8/25$ dan $-17/150$ y $-1/150$ en las filas 6 y 7. Omitir el límite positivo daría un margen demasiado optimista. En $x=Y=0$ el primer argumento de [390, (3)] da potencia cero y coincide así con $Z=1$ del otro lado en el cálculo de potencias.
* En $x=3/10,\ Y=-7/50$ el primer precio simple cuesta $-79/1200$ en corta y $-13/400$ en media. También se incluyeron los dos lados de $Y=0$ donde cambia la regla de la malla. El signo de $Y$ en la clausura no reemplaza la prueba de $R\ge\ell$.
* En la alejada con $x=12/25$ el vecino da $-37/600$ para $Y=9/50$ y $-8/75$ para $Y=6/25$. Las dos retiradas finales son válidas. En $x=6/5,\ Y=2/5$ hay igualdad en la alta entre los dos métodos. El precio directo da cero y la malla tiene $a_d=0$, $z=-1/10$ y nodo malo de potencia cero antes de pérdidas. Los cortes $x=-3/5,6/5$ de la duración se incluyeron con las dos estimaciones.

### Márgenes uniformes

En los usos respectivos y antes de pérdidas, mis mínimos fueron
$$
\begin{aligned}
 1+Y&\ge1/5,&\sigma-p&\ge37/150,\\
 a_d&\ge0,& D-1/2&\ge1/15,& D-p&\ge11/30,\\
 \sigma-a_e-1/2&\ge1/60,&\sigma-a_e-p&\ge178/375,&z_e&\le-2/5 .
\end{aligned}
$$
El mínimo de $\sigma-p$ incluye la alta directa en $(8/5,16/25)$. En cortas y medias, donde la inversión exige $B$ en vez de $2b$, obtuve además
$$
             D-2p\ge89/400,\qquad
             \sigma-a_e-2p\ge307/1500
$$
para los pasos utilizados. Es relevante que $B$ tiene potencia a lo sumo $2p+\xi$ uniformemente incluso cuando $q_H$ tiende lentamente a uno. El margen de $m^3/H$ para la corta positiva es $26/25$ antes de redondear.

Por ejemplo se pueden tomar $\theta=\xi=\delta<\min(10^{-6},\alpha/10^4)$ y un margen de pasos $\eta$ menor que $\delta/10$. La desigualdad $d\le s_m\ell^{-\eta}$ persiste incluso donde $a_d=0$. La potencia de $T_d$ aumenta en $3\delta$ y sigue estrictamente negativa. Los productos exhibidos cambian en sus exponentes a lo sumo en $194\delta$, cifra que incluye $2\delta+64\cdot3\delta$ del resto. Los cargos redondeados sólo intervienen en las condiciones de admisibilidad ya comprobadas. Se pueden tomar las pérdidas auxiliares de regularidad menores que $\xi$ y las de los lemas de precio suficientemente pequeñas según $\alpha$. Se fija $n=64$ antes de elegir el grado de las excepciones. El costo de esas excepciones es arbitrariamente pequeño en potencias por los topes polinómicos y los momentos del conteo. La suma de etapas deja una pérdida logarítmica. La cuenta uniforme (2) es sobre padres deterministas y no condiciona el ambiente por una selección del peor padre.

## 6. Cierre, signo y alcance de los centros

Cada altura aporta por fila a lo sumo $C_\alpha\ell^\alpha(R_*/H)P_H/R_*=C_\alpha\ell^{-q+\alpha}$. Con $\alpha<\epsilon/2$ también se absorbe la suma sobre alturas. Se llega, por las medias individuales y de vecinas de [265, §2], a
$$
 v(\ell)=\frac{\kappa_{\sqrt\ell}}{(1+\sqrt\ell)^2}
                         -\ell^{-2}j(\ell)+O_\epsilon(\ell^{-q+\epsilon}).
$$
De [143, (1)] el primer término tiene coeficientes $\kappa,-b_P,c_{\rm ind}$. Por [160, (1)] el segundo resta $J_*$ en potencia $-2$ a error $O_\epsilon(\ell^{-5/2+\epsilon})$. [149, (1)] y [161, §1] justifican la positividad de $c_{\rm ind}-J_*$. Al pasar de la pérdida a $g$ se invierte el signo. De [265, (2)] se obtiene por otra parte
$$
 g-g_3=\ell^{-2}(j-J_*)-T(\ell,U)+O(\ell^{-5/2}\log\ell).
$$
Así se prueba la misma estimación para $T$, uniforme en los $U$ deterministas especificados. No se deduce aquí un coeficiente total de orden $5/2$. El empleo del centro físico en [340] y [373] sólo usa sus cotas anteriores, sin circularidad con el nuevo resto.

**Altura puntual.** Se aplican [407, (1)] en $(0,0)$, $\lambda=\ell,\ d=k\ge1$ entero, $0<\gamma<1/2$, y [63, (1)] en $m=\infty$ con dos perfiles concentrados en cero. El último paso acota la masa de la referencia Tracy–Widom en el intervalo barrido por la traslación
$$
       \frac{k|g-g_3|}{\sqrt\ell k^{1/3}}
                \le C_\epsilon k^{2/3}\ell^{-43/15+\epsilon}.
$$
La comparación de distribuciones es válida con y sin piso, con $-\infty$ en el crudo inviable. El piso se toma antes de centrar. Los orígenes de la banda son deterministas y las elecciones medibles de [407] incluyen cambios temporales de módulo $\le B_0\log(2+\ell)$ y perfiles entre semilla y plano o visitas completas. La cota cuantitativa no requiere techo para $k$. La conclusión con el crudo es de Kolmogórov y no afirma control de momentos de una altura que puede ser infinita en módulo.

**Campos.** En la notación propia de [406], con $T=K\ell$, $W=2K^{2/3}$ y $w_K=\ell W$, se mantienen los rangos de [406, §§1 y 4], $h,u\in[1/2,2]$, $D\le s_K$, $E\le W$, $|h-1|+|u-1|+E/W\le\Delta\le1$. Los símbolos $D,E,u,\Delta$ de esa nota son distintos de los del balance. Para $d_0=j-i$ y $\widehat b=1+\ell^{-1/2}+\kappa\ell^{-2}$, los centros a restar en el orden de [326, (2)–(4)] son
$$
\begin{aligned}
   &K(t-s)g_3+\widehat b\,\widehat w(y-x),\\
   &d_0 g_3+\widehat b\,w_K(y-x),\\
   &d_0 g_3+\widehat b\,\{T(t-s)-\ell d_0\}.
\end{aligned}
$$
En la tercera carta se toma el avance efectivo aun con los cambios de índices. En la primera se mantiene $K(t-s)$ incluso si se perturba una columna. Los desplazamientos de tiempos dejan los centros nominales. En un compacto fijo, los multiplicadores de $g_3$ son $O(K)$ y los de $\widehat b$ son $O(\ell K^{2/3})$, pues $|d_0-K(t-s)|\le W|y-x|+2E+2$ en la tercera carta. Por [115, (2)] el error de pendiente es $O_\epsilon(\ell^{-5/2+\epsilon})$, sin derivar el resto de (1). Dividir por $s_K$ o $\widehat s\asymp s_K$ da conjuntamente
$$
       O_{\epsilon,\mathcal C}\big(K^{2/3}\ell^{-43/15+\epsilon}
                              +K^{1/3}\ell^{-2+\epsilon}\big).
$$
La desigualdad triangular mantiene [406, (4)] con esta adición, para las normas fijas con piso y $0<\epsilon<1/4$ en la cota original. En el crudo el cambio determinista vale en el suceso de acceso común y se usa la probabilidad de fallo de [406, §1]. Los supremos simultáneos y el acoplamiento por sucesiones deterministas se conservan. Los dos primeros campos usan el mismo paisaje y el tercero su reflexión espacial.

Con $K,\ell\to\infty$, $\Delta+D/s_K\to0$ y $K\le\ell^\nu$, las dos condiciones de decaimiento, dejando margen para las pérdidas, son $2\nu/3<43/15$ y $\nu/3<2$. La primera obliga a $\nu<43/10$ y es suficiente para ambas. Para la altura basta la primera con $k\to\infty$ en lugar de $K$. Si el número de columnas crece con potencia fija $a$ del tiempo, el cociente relevante es $a/(1-a)$ y se obtiene $0<a<43/53$.

**Límite del cálculo.** En $x=Y=0$ las filas 2 y 5 exigen $\Gamma-4a_d\le0$ y $\Gamma+a_d-2/3\le0$. Luego $\Gamma\le8/15$ si se mantienen estos productos y sólo se ajusta el paso. Ese punto se alcanza en la geometría de [412], por ejemplo para $\ell=H=2^{25j}$ y la etapa de índice $8j$ con $j$ entero grande, para la cual $R=\ell/16$. Las potencias de alturas y etapas se pueden aproximar también en sucesiones con redondeos. Es una obstrucción a esa optimización concreta. La igualdad en el umbral de convergencia y la optimalidad del exponente para la forma siguen sin resolverse.

## 7. Versiones de los insumos cotejados

Se indican prefijos SHA-256 de 16 dígitos. Los dos archivos auditados llevan sus huellas completas en el encabezado.

* Árbol, esquinas y calibración. [117](117_diferencias_mixtas_con_exigencias_previas.md) `ae6c38970910ce94`, [129](129_cancelacion_y_expansion_con_error_235_sobre_126.md) `1f0dcbbaa32d79ce`, [252](252_amplificar_con_las_visitas_exteriores_fijas.md) `0ae71438f3f3acc1`, [265](265_forma_con_el_grupo_interior_y_corrimiento_logaritmico.md) `afb4f0a5c0201a82`, [340](340_calibracion_y_grupos_separados_hasta_altura_cubica.md) `206eaa709a4ecfe5`, [370](370_parejas_con_exigencias_intermedias_y_borde_exacto.md) `cf0dcf710ba14ce9`, [374](374_retirar_por_etapas_las_visitas_proximas_al_corte.md) `80959e04ce394865`, [400](400_pareja_del_corte_con_las_exigencias_exteriores.md) `d9c2b565480d9355`, [403](403_bandas_a_la_distancia_de_las_dos_omisiones.md) `fd5250c84aa14519`, [405](405_tres_correcciones_hasta_orden_79_sobre_34.md) `a3b76872b2ca2177`.
* Fibras, selección y duración. [119](119_anticoncentracion_con_testigo_de_un_solo_lado.md) `7841aac02710d3de`, [126](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) `dcc64de5b6b66256`, [136](136_precio_de_dos_omisiones_en_la_malla.md) `5cefd1c4237c5d20`, [138](138_margenes_mas_alla_de_tres_medios.md) `b12ddea5a2ca3d20`, [152](152_seleccionar_nodos_con_los_dos_exteriores.md) `6b748df8f1d58faf`, [156](156_cambios_sucesivos_en_una_malla.md) `f3a558366d172231`, [248](248_centrar_antes_de_la_ultima_banda_libre.md) `466963f942d4039b`, [336](336_invertir_la_duracion_por_la_otra_cara_del_corte.md) `3ece84130f911ad8`, [337](337_contar_brechas_pequenas_en_tiempos_separados.md) `adc9cc1f1bbfd91c`, [338](338_cancelacion_de_las_diferencias_segundas_de_la_primera_linea.md) `05a27d2dd2465782`, [346](346_el_segundo_precio_de_cada_brecha_en_una_lista_ordenada.md) `b0cc7475faa841da`, [348](348_el_soporte_completo_del_test_en_el_promedio_por_pivotes.md) `3ff07266e9b43b22`, [349](349_el_indicador_binario_y_la_duracion_del_prefijo.md) `1dc9de85547a5066`, [367](367_el_prefijo_a_su_propio_extremo_y_las_visitas_finales.md) `56116961474f6135`, [368](368_dos_grupos_izquierdos_en_una_malla_comun.md) `6df5a29fb6ca161e`, [372](372_el_soporte_en_el_costo_individual_de_visita.md) `0963c1ccd68ea2c2`, [373](373_diferencia_a_todos_los_ordenes_de_la_malla.md) `d98da779f5e9ea84`, [379](379_retirada_con_cargo_directo_y_doble_malla.md) `f5f547d59f98df06`, [389](389_numero_de_ventanas_con_cambio_y_precio_integrado_del_pivote.md) `5d61c1b0e0671c85`, [390](390_conservar_el_soporte_en_todas_las_ventanas_aceptadas.md) `13287c3256d100cb`, [391](391_precio_de_la_duracion_en_las_dos_sumas_parciales.md) `00309d75ff44922f`, [401](401_centrar_la_duracion_en_un_perfil_exterior_al_nodo.md) `a9859d51dae53c01`, [402](402_inversion_de_la_duracion_con_pago_en_la_entrada.md) `68f174f12f7a4373`, [404](404_una_omision_en_la_cara_opuesta_a_la_malla_de_duracion.md) `a776d5c2203386fe`, [408](408_omision_y_nodo_malo_con_testigos_distintas.md) `1f62bd42e40e41ca`, [409](409_resta_de_pesos_en_un_nodo_alejado_de_la_lectura.md) `c22f83b84c21ad48`, [410](410_ventanas_temporales_separadas_para_un_grupo_retirado.md) `92f3f522cc716c36`, [411](411_soporte_de_las_sumas_parciales_al_elevar_el_sufijo.md) `b22e285a9d576063`.
* Forma, ley puntual y campos. [56](56_forma_de_visitas.md) `86a13225ca7f4fb1`, [63](63_densidad_uniforme.md) `e0da2775f98d7d15`, [66](66_estimaciones_osbd.md) `ab454e764ba5ebf1`, [75](75_tasa_puntual.md) `4bee087ffeedde6f`, [115](115_arranque_directo_y_pendiente_de_apoyo.md) `46c6907530d1f715`, [143](143_tercer_termino_del_costo_individual.md) `08e20f4c5a0f0836`, [149](149_signo_del_tercer_coeficiente_fisico.md) `4a99ea384d3399f8`, [160](160_tasa_de_raiz_cuadrada_en_la_ley_de_una_pareja.md) `1372af17861c2b17`, [161](161_tres_correcciones_hasta_treinta_y_nueve_cuarenta_y_nueveavos.md) `d76daca9c3cc9f84`, [326](326_osbd_hasta_el_eje_sin_restriccion_de_crecimiento.md) `4381f4a96a32cd89`, [406](406_tres_campos_en_ventanas_crecientes_sin_grado_fijo.md) `677500df061e9c43`, [407](407_la_tasa_de_una_altura_y_las_pruebas_de_dos_extremos.md) `d437bab528f4528d`.
