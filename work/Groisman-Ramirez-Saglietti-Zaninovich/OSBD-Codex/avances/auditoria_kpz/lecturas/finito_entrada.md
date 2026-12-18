# Auditoría de la sustitución de losas a tiempo finito

**Dictamen independiente del 15 de diciembre de 2026.** Verifico [N288](../alternativas/finito_entrada.md), líneas 5–90, en el sentido de sus cuantificadores de dos escalas. El resultado incluye las corrientes de la entrada browniana, los tubos, la respuesta media con inclinación y la ley aproximada de los incrementos de salida. Los tests lipschitzianos se aplican al perfil reanclado. Los factores polinómicos tienen grado fijo, con número de términos y coeficientes de crecimiento a lo sumo polinómico en $l$, como pide la línea 28. No surge una objeción sustantiva. En §5 preciso dos límites del resultado para su uso posterior.

Hice la reconstrucción con las versiones de la tabla final. Acepto como insumos anteriores la construcción, el orden y la corriente media del equilibrio ordinario, las cotas de gradiente, difusividad, tránsito con el reloj propio, actividad de intervalos, (Flujo), la estimación (Lista-amplia) con su tasa de masas y (Radios). Para el segundo campo uso la referencia independiente de 73 y 75. Recalculé a partir de esos insumos los pasos que producen JP8, JQ1, JQ3 y las cotas geométricas pertinentes de 60–61. No se requiere identificar ningún límite de OSBD ni usar una presión cúbica.

**Alcance tras la segunda y tercera entregas.** Verifico también [N292](../alternativas/finito_visitas.md) y [N293](../alternativas/finito_barreras.md) en §§6–10. La precisión de independencia introducida en N292.114 atiende la única objeción de formulación que encontré. El resultado llega hasta (Masas) para listas finitas deterministas no vacías, de tamaño arbitrario y con posiciones y niveles del tamaño allí indicado. En §8 incluyo además una comprobación por cambio de deriva que evita el nuevo lema de huecos, y en §10 una forma de prescindir del uso previo de (Adj). Queda fuera del dictamen el paso del [programa cuantitativo](../alternativas/programa_cuantitativo.md), línea 26, a una tasa para las transiciones individuales.

## 1. Rango efectivo de JP8, JQ1 y JQ3

**Transporte y signo.** En N219.155–189 tomo $A=(a,b]\cap\mathbb Z$ de longitud a lo sumo $Dn$, $W_i=(h_{x_i}-h_0+r x_i)/\sqrt n$, $|x_i|\le Dn$, $q(t)=\lfloor ct\rfloor$, $T=n/c$. En el equilibrio ordinario, la altura corregida transportada $Z_i(t)$ de N219.160 tiene normas de orden $O(n^\Theta)$ por N063.16–26 y N068.31–52, con $1/3<\Theta<1/2$. Al sumar sus variaciones en $A$, los $n$ saltos de las filas móviles introducen $-\sum_{k=1}^n Y(A+k,k/c)$, donde $Y$ suma $\eta-r$. La martingala de los cobros, integrable en segunda norma por N031.88–92, se prueba contra $\phi(W)$ al inicio. Cada $Y$ transportado difiere del inicial en $Z_a-Z_b$. El término terminal de las alturas sumadas cuesta $O(n^{1+\Theta})$ en segunda norma. En la integral de la actividad centrada $X$ se puede mover el test con las filas. Su variación en segunda norma es a lo sumo $C n^{\Theta-1/2} C_1(\phi)$, donde $C_j$ suma supremos de las derivadas de orden $j$. N082.60–81 da $\|X\|_2\le C_{D,\epsilon}n^{1/2+\epsilon}$. Al dividir por $T$ resulta
$$
 |\mathbb E[(X(A)-cY(A))\phi(W)]|
 \le C_{D,\epsilon}\big(n^\Theta\|\phi(W)\|_2+n^{\Theta+\epsilon}C_1(\phi)\big).
$$
Se incluyen la última traslación y la posibilidad de intervalos a la izquierda. No se pide variar simultáneamente el precio de la muestra.

Con $A$ entre $0,x_i$ abierto a la izquierda y $s_i=\mathrm{sgn}(x_i)$ vale $W_i=-s_iY(A)/\sqrt n$. Por N059.46–71 el error terminal de usar $f_a\phi(W)$ en la integral de altura, sumado y dividido por $\sqrt n$, cuesta a lo sumo $C C_1(\phi)/n$. Cada derivada en una altura involucra $n^{-1/2}(\mathbf1_{\{x_k=a\}}-\mathbf1_{\{a=0\}})$ y se suman primero las filas. El segundo orden cuesta $C_D C_2(\phi)/\sqrt n$. Para las derivadas de primer orden, sustituir la integral de contacto por $M_\infty$ veces su media ordinaria a separación $j>0$ cuesta, antes de la normalización común $1/(cn)$,
$$
 C j^{-d}\|\partial_k\phi\|_\infty+
 C j^{1/4} n^{-1/2}\sum_h\|\partial_{kh}\phi\|_\infty
$$
por N245.48–56 con $\zeta=1/4$ y $0<d<1$ reducido si hace falta. Cada distancia se repite a lo sumo dos veces por extremo. El signo de N059.50 produce
$$
 -s_i\sum_{a\in A}(\mathrm{sgn}(a-x_k)-\mathrm{sgn}(a))
 =|x_i|+|x_k|-|x_i-x_k|+O(1)
$$
por integración del signo orientando el intervalo de cero a $x_i$. El error es de extremos, incluso con nodos repetidos o nulos. Por tanto con $\chi=2M_\infty/c$ y $\Sigma_{ik}=\chi(|x_i|+|x_k|-|x_i-x_k|)/(2n)$, el error en la identidad gaussiana para $W_i$ es
$$
 C_{D,u}\left[n^{-u}(\|\phi(W)\|_2+C_1(\phi))+n^{-1/4}C_2(\phi)\right],
 \qquad 0<u<\min(d,1/2-\Theta).
$$
Es la cota de N219.200–241. Para $\phi(W)=W_k$ se usan sólo las masas a tasa de potencia y las segundas normas de N055.3–9. Se puede entonces reemplazar $d$ por la tasa de las masas, como en N219.243–249.

**JP8.** Para $Z$ normal de covarianza $\Sigma$, independiente, se deriva en $t$ la esperanza de $G(\sqrt t W+\sqrt{1-t}Z)$. Los términos principales se cancelan incluso con matriz singular usando normales independientes antes de aplicar la matriz raíz. Los tres errores se multiplican por $1/(2\sqrt t),1/2,\sqrt t/2$, respectivamente, y se integran. Para $O(P)$ nodos de red de paso a lo sumo $C/P$ en $[-1,1]$, la interpolación cuesta $C_\gamma P^{-\gamma}$ para todo $\gamma<1/2$ por N055.63–68 tomando orden suficientemente alto. La convolución con un producto suave de radio $P^{-1/2}$ por coordenada cuesta $P^{-1/2}$ en norma uniforme. Dejar una derivada en el test lipschitziano por cocientes incrementales da $C_j(G)\le C_j P^j P^{(j-1)/2}$. Quedan $P^{5/2}n^{-u}$ y $P^4n^{-1/4}$ además de las dos aproximaciones. Por tanto N219.259–278 da una tasa positiva $n^{-e}$ eligiendo $6e<u$ y
$$
 2e<\rho<\min\{2(u-e)/5,(1/4-e)/4\},\qquad P=\lceil n^\rho\rceil .
$$
El intervalo es no vacío por $9e<1/4$, consecuencia de $\Theta>1/3$. Basta un exponente fijo por compacto de precios y el compacto espacial fijo $[-1,1]$.

**JQ1.** En N219.291–300 el orden a dos precios separados por $\delta$ da costo medio $\le 2\sqrt n\,\delta$ para la diferencia de alturas centradas y divididas por $\sqrt n$ en la posición 1. Truncar el cuadrado a $U^2$ cuesta $C_pU^{2-p}$ por N055.3–9 y cambia su constante de Lipschitz a $2U$. Añadiendo el error de covarianza queda $C_u n^{-u}+C U\sqrt n\,\delta+C_p U^{2-p}$. Con $U=n^\xi$, $p>2+u/\xi$ y $n=\lceil\delta^{-1/(u+1/2+\xi)}\rceil$ se obtiene la regularidad positiva requerida. El piso uniforme de $\chi$ viene de $M_\infty\ge v/2\ge1/2$ y $0<c<1$.

**JQ3.** En N245.118–148 se puede tomar cualquier tasa $e_2>0$ de JP8 y $e_3>0$ de JQ1 tras reducirlas. Para $H=n^{-1/2}$ y $t=n/w_H(r)$ se tiene $B_t(r)=\sqrt n$ exactamente y $B_t(r+Hz)\asymp\sqrt n$ en $|z|\le1$ por N068.21–45. El desajuste de filas es $\le n+1$. N149.20–35 controla así el nivel inclinado y el radio de los óptimos de la entrada en su propia ley. El máximo en $|i|\le nL$ con piso $-L$ y entrada nula inclinada está acotado superiormente por $\max(-L,\mathbb E[X(z)\mid\mathscr S])$ por la independencia y media cero del perfil centrado. Esto justifica restarlo aun con $L=\lceil n^\alpha\rceil$. El cambio de ley de N149.61–73 con test truncado a $\pm L^2$ y escala $nL$ deja
$$
 C_p L^{-p}+C L^2 n^{-e_2}+C\sqrt L n^{-e_3/2}+1/n
 \le C_\alpha n^{-d_*}
$$
para $d_*<\min(1,e_2,e_3/2)/2$, $\alpha<d_*/4$ y $p>d_*/\alpha$. En la convolución positiva de N149.78–109 el valor en $y<0$ tiene covarianza $y\chi/(2L)$ con la pendiente secante, con el signo correcto. El residuo es independiente y la medida de segundas derivadas tiene masa $\le2L$. La variación para $|z|\le z_0\le L^{-2}$ cuesta $C L^2 z_0 f''(0)+Ce^{-c_0 L^3}$.

Para $n=\lfloor h^{-2+2b}\rfloor$, $0<b<\min(1/4,d_*/(2(\beta+1)))$, $\alpha<b/8$ y $z_0=h\sqrt n$, el piso de N151.4–11 da $D_z^2 Q(0)\ge c_0 z^{\beta-1}$ en $[z_0/2,z_0]$. Se obtiene dividiendo primero los errores absolutos una pérdida relativa de orden a lo sumo $h^{d_*-(\beta+1)b}$ más el término exponencial dividido por el piso. La variación multiplicativa cuesta $O(h^{b-4\alpha})$. Con el mismo $H/w_H$ en todo el intervalo se comparan los logaritmos de $D_s^2v(r)$ para $h/2\le s\le h$. Suma geométrica y telescopio de N151.43–71 dan $v''$ continua y positiva, con error de potencia. La cota Lipschitz $C/h$ en el centro, ya usando (CU), da un exponente de Hölder positivo. Este cálculo no supuso $w_H\asymp H$ antes de demostrarlo. Si se da (CU) al inicio, las comparaciones de radios se deducen directamente de sus cotas bilaterales. Para N288 basta la existencia de los exponentes positivos y del piso local.

## 2. Geometría finita y tubos

**De 61 a 60.** Ahora $w_h\asymp h$, luego $B_S\asymp(1+S)^{1/3}$ por N068.31–45. N168.5–35 da (Momentos-E) para el equilibrio ordinario en una misma evolución, también con ancla y tiempos trasladados. De N001.32–64 recupero el techo en cajas. Hasta paso diádico $\eta\asymp s^{-1}$ el costo en la caja de escala $s$ dividida por $s^{1/3}$ es $O(\eta^{1/3-2/p})$ para los máximos sobre aristas. Al terminar, $O(s^2)$ rectángulos tienen variación residual de norma $O(1)$ cada uno por monotonía temporal de las alturas sin centrar y la cota de dos puntos. Basta subir a $p>6$. Para cajas $d,e$ en el bloque la variación entre ellas tiene norma $O(\sqrt{1+|d-e|})$ en esas unidades. El precio auxiliar $r+\mathrm{sgn}(e-d)K_0s^{-1/3}$ da el término determinista $C(K_0)-K_0|d-e|$, reservando la mitad para sumar las probabilidades a potencia alta. En escalas acotadas el recuento factorial de listas con dos elecciones por marca permite todo descuento fijo.

Al reunir bloques y escalas, $1/3-1/100-2/(3\cdot20)>1/4$, de modo que cabe el peso de N001.24–30. El corte en una posición a distancia al menos la mitad de la oscilación del camino respecto del destino da (Trayectoria) de N001.73–79. El peso de la posición de corte crece como la potencia $1/20$ y se absorbe en el descuento aumentando el control por un polinomio. Se puede aproximar la cara anterior de un salto por cortes desde la izquierda. El control es simultáneo en los caminos para un eje determinista a la vez.

En N001.83–117 la cota de todos los orígenes por salida fija usa sólo (Tramo), los niveles de tránsito y los máximos espaciales de N055.3–9. Para el piso simultáneo con $|i|,|j-cS|\le D S^{2/3}$, la inclinación $r-aS^{-1/3}$ mueve los orígenes de los dos destinos extremos a la derecha en un múltiplo de $a S^{2/3}$. El orden de los orígenes mínimos cubre los intermedios. La inclinación opuesta sobre las filas y tiempos reflejados da salidas a la derecha de la ventana final para todo origen inicial, con una posible fila de diferencia al invertir las listas. El costo es $O(a^2 S^{1/3})$ en ambos casos por el cambio de tangente y los máximos espaciales de radio $O(a S^{2/3})$. Al cruzar las dos opciones se descuenta el premio del par sobrante por (Tramo). El fallo cuesta $C_q a^{-q}$ hasta $a=\epsilon S^{1/3}$. Luego basta el piso determinista de orden $S$ para $H^+$ centrado. Así se recupera (Puente-E) también por esta vía. El acceso simultáneo en la ventana falla a costo $\le C e^{-\delta S}$ porque para $S$ grande todos los desplazamientos caen entre cero y $(1-\delta')S$, y hay a lo sumo $C_D S^{4/3}$ pares. Se usa aquí que el compacto de velocidades es interior.

**Aplicación a N288.32–44.** La ventana $[y_0,y_0+1]$ se traslada restando a ambas filas $\lfloor\theta+y_0/\Delta\rfloor$. Las ventanas de (Puente-E) y el peso terminal de (Trayectoria) tienen entonces radios uniformemente acotados en las unidades de 60. Las unidades $\tau,\sigma$ y sus recíprocos son acotados por N156.5–10. Para un camino de oscilación $R$ en las unidades de N288, $|x-y|\le R+2\Delta$. El control de los incrementos de entrada es simultáneo en la ventana. En radios $2^m$ el supremo centrado tiene norma a lo sumo $C_p 2^{m/2}$, por reflexión o N055.3–9 para el perfil ordinario centrado, con redondeo absorbido. La suma con pesos $2^{-3m/4}$ da un control $Z$ de todos los momentos. Para la parte determinista se paga $2R+O(1)$. El descuento lineal arbitrario absorbe así la deriva y $Z(1+R)^{3/4}$ dejando $Z'-R$.

En el evento de acceso se usa $x=y$ simultáneamente para el piso. En su complemento el candidato vertical se toma en $x=\Delta(j(y)-\theta)$ a distancia $\le c S\Delta+\Delta=O(1+S^{1/3})$. Tiene premio bruto no negativo, corrección inferior $-C S^{2/3}$ y el costo de la entrada en norma $p$ es $\le C_p(1+S^{1/3})$ por los máximos anteriores y la deriva. El factor exponencial de la excepción elimina ambas pérdidas al usar Hölder. De ahí la cota de corriente y, al comparar con $Z'-R$, la de **todas** las trayectorias de pérdida a lo sumo uno. El piso $H^+$ interviene sólo en la cota de momentos sobre el acceso.

Para $D>4\sup\Delta$ una trayectoria con $R<D/2$ permanece en el tubo y su origen real está a distancia $<D$, aun si el valor en el extremo abierto de la celda se obtiene sólo por aproximación. Las restricciones se deciden por las listas de cobros y las posiciones entre ellos, usando sólo marcas en el tubo. Poner cero sin camino o truncar a $\pm D$ es entonces inocuo salvo costo $C_j D^{-j}$ por cada centro. Los conjuntos de marcas son deterministas y disjuntos para grupos separados por más de $2D$. Se obtiene una sola familia para la lista completa, independiente de la entrada. Sólo los auxiliares de marcas tienen esa independencia con la entrada. La corriente calculada con ellos usa además los incrementos locales. Para la referencia se usa N229.44–53 trasladando el ancla, más N007.60–72 para la independencia de grupos.

## 3. Prueba con fase y precio móviles

**N288.62–68.** El traslado anterior sustituye la fase por $\{\theta+y_0/\Delta\}$. Se reancla el perfil usando incrementos estacionarios y se conserva la corrección $r(j-i)$. Para $r'=r-2u\sigma/(\tau S^{1/3})$, $|u|\le1$, basta $S$ suficientemente grande para trabajar en el compacto ampliado. Con $k=i(x)-i(0)$, $n=\lceil(L+1)/\Delta\rceil$ y $\Delta\le1$, la entrada estacionaria se escribe **exactamente**
$$
 B_{r'}(x)=\frac{\sqrt n}{\sigma S^{1/3}}B_n^{r'}(k/n)+2u k\Delta,\qquad
 |k|\le n,\qquad |k\Delta-x|\le\Delta .
$$
El perfil en el lado derecho es el de N055.63–68. La evaluación del interpolante en esa lista, aunque tenga tamaño creciente con $S$, cuesta una sola constante $O(\sqrt L)$ en norma uniforme. JP8 en $[-1,1]$ se aplica por composición directamente. El browniano evaluado tiene varianza por unidad espacial $\tau\chi(r')/\sigma^2$. Cambiar su amplitud con un mismo browniano cuesta $C\sqrt L\,S^{-e_3/3}$ por JQ1 y el piso de $\chi$. Los desplazamientos de abscisa cuestan $C(1+L)\Delta^{1/4}$ en media del supremo por la suma de seminormas de orden $1/4$ sobre unidades ampliadas. Por tanto, si $M$ acota módulo y constante de Lipschitz del test, basta
$$
 C M\left[\sqrt L\,n^{-e}+\sqrt L\, S^{-e_3/3}+(1+L)\Delta^{1/4}\right].
$$
Para $M,L$ de crecimiento polinómico fijo esto es $\le C l^k S^{-\nu}$ con algún $\nu>0$ y $k$ fijo. Basta exigir $a_m>(m+k)/\nu$ en N288.22–28. Esta cuenta evita pagar por las $O(L/\Delta)$ celdas.

**N288.70–79.** Restrinjo los orígenes a $I+[-l^2,l^2]$, después de trasladar $y_0$ a cero. A relojes fijos la salida en $I$ tiene constante uno, también asignando valor cero cuando el conjunto de opciones es vacío, pues la accesibilidad depende sólo de los relojes. Reanclar cuesta a lo sumo dos. Las leyes comparadas tienen fallo de recorte de probabilidad $\le C_p(1+|I|)l^{-2p}$ por las ventanas unitarias de §2. Esto vale sin exigir un acoplamiento entre entradas. Los supremos sobre celdas semiabiertas y las restricciones son medibles por las particiones finitas y la continuidad o constancia por celda. Para un test definido sólo en los perfiles posibles basta una extensión lipschitziana escalar conservando su cota. Los incrementos verdaderos en $I$ tienen normas de todos los órdenes $\le C_p(1+|I|)^2$, por suma de supremos unitarios. Truncar a una potencia estrictamente mayor que este crecimiento se paga a todo orden tomando $p$ suficientemente grande. Para la corriente en cero sirve truncar a $l$. Así los productos por polinomios de incrementos tienen el mismo tipo de error.

En la entrada escalonada el operador reproduce la altura estacionaria en la fila $j(0)$ corregida y dividida por $\sigma S^{1/3}$. Con $\lambda=r'-r$ su media es
$$
 \frac{S[v(r+\lambda)-v(r)-c\lambda]-\lambda[j(0)-i(0)-cS]}{\sigma S^{1/3}}
 =\frac{2\sigma v''(r)}{\tau^2}u^2+O(S^{-\eta/3}+S^{-2/3}),
$$
donde $\eta>0$ es un exponente de JQ3. El coeficiente es uno. Para $u=0$ los incrementos finales se leen en la ley ordinaria con fase $\{\theta+cS\}$. Aplicar de nuevo la comparación de entrada prueba la segunda línea de (Equilibrio-finito). En la referencia ambas igualdades son las de N232.9–21. La uniformidad es para cada $u,y$ determinista y para el intervalo de longitud polinómica que se fije.

## 4. Módulo y pérdida de estacionariedad continua

Para N288.83–90, $\omega_a$ en un intervalo compacto es $2$-Lipschitz en supremo. La rampa entre $b/2$ y $b$ tiene constante compuesta $4/b$. El precio browniano por reflexión y cubrimiento es
$$
 C(1+|I|/a)e^{-c_0 b^2/a}.
$$
Junto con §3 es rápido si $a^{-1},b^{-1}$ son a lo sumo polinómicos y $b/\sqrt a$ crece como potencia positiva. Al tomar límites laterales se puede trabajar en un intervalo levemente mayor y con paso duplicado para incluir ambos lados de los extremos. Para $|x'-x|\le\Delta$ elijo $b=l^{-m}$ y $a=l^{-2m-2}\ge\Delta$ elevando $a_m$ si hace falta. En el evento bueno se suman los módulos de salida e ingreso. En el malo aplico (Corriente-finita) a orden $2p$ con probabilidad de fallo $\le C l^{-2pm}$, disponible para este mismo umbral por §3. Queda $\|X(x')-X(x)\|_p\le C_{p,m}l^{-m}$. La traslación conjunta por $k\Delta$ es exacta en ley para el campo de corrientes y los incrementos de entrada. Para el resto de una traslación real cada incremento browniano cambia en norma $p$ a costo $C_p\sqrt\Delta$. Telescopio y Hölder cubren todo grado fijo, con costo polinómico por las longitudes de los incrementos.

## 5. Intentos de refutación y alcance

1. Para $y,y'$ distintos dentro de una misma celda terminal se tiene $P\beta(y)=P\beta(y')$ exactamente. La ley browniana de la diferencia no tiene átomo en cero. Hay por tanto una separación máxima en variación total para estas observaciones crudas. Es compatible con el control lipschitziano de §3 porque la anchura de la celda es $O(S^{-2/3})$. Un uso ulterior contra decisiones borelianas debe justificar su suavización.
2. La ley de salida reanclada y la media de la corriente no especifican la ley conjunta de la entrada y de la salida. La aproximación de la ley de **salida** en N288 no está demostrada condicionalmente a una elección de centros que dependa de los relojes de la propia losa. Las dos escalas permiten fijar primero una precisión y un número polinómico de pruebas o costos. No aportan un único exponente de $S$ para todas las precisiones. La comparación de visitas y la suma sobre las losas requieren cálculos adicionales.

## 6. La visita suavizada

**Dictamen de [N292](../alternativas/finito_visitas.md).** Verifico las líneas 3–125. La precisión de independencia de la línea 114 resuelve el problema de alcance de N289, explicado en §7.

**Diagonal y salto, N292.7–36.** La ley de densidad $T_{0,L}(u,u)$ añade la deriva $2u\max(-L,\min(L,x))$ y deja los puentes intactos, también a la izquierda de cero. La comparación con $2u x$ se hace bajo cada ley con su corriente recortada en $[-L,L]$. Las dos derivas son $2$-Lipschitz. Por §2 la excepción cuesta $C_p L^{-p}$ para todo orden y el recorte tiene los mismos datos en la ventana. La primera línea de (Equilibrio-finito) da así $\sup_{|u|\le1}|m_L(u)-u^2|\simeq0$ sobre números reales.

En orden $j$ el cociente de la derivada de la densidad por la densidad es un Hermite escalado, de segunda norma $\sqrt{j!}(4L)^{j/2}$ bajo la ley inclinada. Por tanto $\sup |m_L^{(j)}|\le C_j L^{j/2}$, por §2 en esa ley. Si $L\le l^b$, el error al recuperar la derivada $j$ en cero mediante diferencias de paso $l^{-b_1}$ sobre $m_L(u)-u^2$ queda acotado por
$$
 C_j l^{-b_1+b(j+1)/2}+2^j l^{jb_1}\sup_{|u|\le1}|m_L(u)-u^2|.
$$
Para cada precisión elijo $b_1$ antes de fijar la precisión requerida en valores. El segundo término es rápido para ese $b_1$. Esto da la relación formal coeficiente a coeficiente sin pedir una cota uniforme de las densidades en la ley original.

Al inclinar uno o dos intervalos de longitud $8L$ en la salida, cada coeficiente es un polinomio de grado fijo en incrementos, cubierto por N288.60. En la entrada quedan inclinaciones y factores de corriente de exponentes $(p_i-p_{i+1})X(x_i)$. Localizar a radio $L$ en los extremos cuesta un error rápido por coincidencia y Hölder. Los grupos se separan simultáneamente. Las inclinaciones intermedias se integran a uno y las dos mitades vecinas a un extremo dan el factor $J_L$ tras restituir las corrientes y trasladar por §4. Así
$$
 J_L(0,p)J_L(p,0)\simeq1,\qquad
 J_L(0,p)J_L(p,q)J_L(q,0)\simeq1 .
$$
Las inversiones formales a grado fijo tienen costo polinómico porque los términos constantes son uno. Se obtiene $J_L(p,q)\simeq D_L(p)/D_L(q)$. Derivar en $p$ y poner $p=q=u$ usa sólo un grado adicional. El término de la derivada parcial en $p$ de $H_L(p,q;0)$ se anula por normalización. Por tanto $D_L'/D_L\simeq u^2$ y queda $(p^3-q^3)/3$ en el logaritmo.

**Huecos, N292.41–60.** La inclinación de salida en los dos huecos multiplicada por $\phi(W)$ cae bajo N288.60 al tomar un intervalo desde $a-L$ hasta $b+L$ y reanclar en $a$. El argumento cubre $a=b$. Al localizar todas las corrientes con radio $L/8$, la zona central usa incrementos sólo en $[a-L/8,b+L/8]$. Los dos grupos exteriores están separados entre sí y del centro. Reponer las corrientes dentro de cada esperanza separada tras completar los factores normalizados da en los dos extremos $J_L(0,u)J_L(w,0)$, con exponente cúbico $(-u^3+w^3)/3$. En el centro se obtiene $e^{-L(u^2+w^2)}\mathbb E[e^{uU+wV}\phi(W)]$. Los errores al restituir cada factor son rápidos por los momentos y la cota del test. El despeje invierte el signo cúbico, como en N292.49.

**Paso a variación total, N292.64–90.** El producto auxiliar se construye usando la lista unitaria de la referencia con $w=0$. Dos muestras independientes, con el signo de la segunda cambiado, producen los momentos mixtos requeridos contra el test central. En la ley a comparar se vuelve a localizar sólo la lista central en el acoplamiento de la malla entera. Se paga por coincidencia con las corrientes verdaderas, sin pedir compatibilidad con la lista aumentada de §2 de N292. Los incrementos adicionales de longitud $Q-L$ son independientes de toda esa terna localizada, ya que se usaron sólo incrementos entre $a-L$ y $b+L$ y auxiliares independientes de la entrada.

Para $g$ la densidad de las dos extensiones normales, $\|\partial^\gamma g\|_1\le C_\gamma Q^{-|\gamma|/2}$. La expansión en el vector de traslación $v$ hasta grado $m-1$ deja resto medio en norma uno $\le C_m Q^{-m/2}\mathbb E|v|^m$. En ambos experimentos $\mathbb E|v|^m\le C_m L^{m/2}$ porque las corrientes localizadas tienen momentos acotados sumando $D^m C_jD^{-j}$ con $j>m$ a los de la corriente real. Queda $C_m Q^{-m/4}$. Para cada coeficiente de la expansión, la densidad uniforme de radio $\epsilon$ cambia en norma uno a lo sumo $|a|/\epsilon$ al trasladarla por $a$. La diferencia de dos incrementos correspondientes cambia a lo sumo $2\|w-w'\|_\infty$. Por telescopio el test del centro tiene constante
$$
 2 C_\gamma Q^{-|\gamma|/2} (|\mathcal Y|-1)/\epsilon .
$$
Ello basta aun cuando el test de la terna sea boreliano. Para cualquier precisión prescrita se elige inicialmente $m$ usando la cota inferior de potencia de $Q$ y a continuación se invoca la comparación de momentos de los finitos grados menores. Los dos escalares se suavizan mediante los incrementos verdaderos de las extensiones.

## 7. Historiales adaptados

En N292.94–112, $\ell Q=q$ y $\sqrt\ell$ es la conversión de altura. Hay $O(\ell^{-10.01})$ incrementos, de modo que sumar los errores deterministas de lectura cuesta $O(\ell^{20.49})$. Las diferencias de cambio son diferencias de alturas verdaderas y se suman al último valor **presentado**, por lo que conservan el error anterior. El uso de $w$ independiente en las dos orientaciones se obtiene con el cambio de variable de N230.9–22 sobre el nivel Lebesgue a incrementos y núcleo fijos.

Fijado un itinerario, los datos de una visita del perfil $Y_d$ son la terna de §6 con signos positivos en la orientación directa. En la inversa el primer cambio es de $h'$ a $h$, de signo negativo en el primer escalar, y el de vuelta es de $h$ a $h'$, de signo negativo en el segundo. El término $Y_d(x_0)$ desaparece de las diferencias. El vector de incrementos centrales del producto es simétrico incluso con el ruido. Las proyecciones cubren una visita desde $x_0$, el fin de la observación en el perfil visitado, ambos a la vez o una visita sin lectura interior, incluso la inicial con parada inmediata.

En N292.118–125 la localización en la lista completa sólo cuesta $C_j H D^{-j}$ con $D=\sqrt Q/8$ y $H=O(\ell^{-10.01})$. Para un itinerario fijo las regiones de incrementos del prefijo, visita y sufijo tienen interiores disjuntos. Se usan centros separados al menos $2q$ entre grupos sucesivos y $2\ell D<q$. Los grupos son independientes antes de restringir por las decisiones. El ruido puede sortearse de antemano por subintervalo y perfil. No se vuelve atrás ni se usa dos veces un ruido.

Para cada prefijo numérico fijado, incluidas las instrucciones externas, el evento de un final concreto se prueba sobre los datos de la visita truncada a ese final. El dato de retorno se observa después de tomar la decisión. La restricción por el evento no aumenta la distancia en variación total de las leyes sin normalizar. La suma de las submedidas sobre los finales tiene masa uno, porque las visitas localizadas en todos sus finales se pueden definir en una única lista y las del intermediario en una lista independiente de la misma longitud. Para cada itinerario al multiplicar los núcleos así obtenidos se recupera el producto de los datos de grupos deterministas restringido por sus decisiones. Sumando itinerarios se identifica la ley, pero los errores se suman por pasos mediante contracción. Si $\varepsilon_l$ acota el error de una terna uniformemente, basta en cada orientación
$$
 C_j H D^{-j}+2(N+1)(N+2)\varepsilon_l .
$$
El costo es rápido tomando $j$ y la precisión de §6 después de fijar la deseada. No se presume independencia una vez conocido el final aleatorio de la visita.

**Precisión de independencia en N289.114, reparada en N292.114.** Si se exige a un parámetro sólo independencia marginal de la pareja y se permite que se mezcle con los ruidos, hay una lectura que viola la conclusión. Sea $N_1$ el primer ruido, uniforme de radio $a=\ell^{30.5}$. Sea $P=N_1$ si $h'$ es constante en algún entorno derecho de cero, y $P=-N_1$ en otro caso. El parámetro es uniforme e independiente de la pareja por simetría. La condición se cumple en la orientación directa por la partición de filas y falla casi seguramente en la inversa por los incrementos brownianos. En ambas orientaciones el primer incremento verdadero de $h$ tiene ley $N(0,2s)$ para $s\asymp\ell^{10}$ el paso fino. Un procedimiento que lee esa celda y decide según $P>0$ y el primer incremento presentado positivo tiene diferencia de probabilidades
$$
 \frac1{2a}\int_0^a\left(2\Phi\big(t/\sqrt{2s}\big)-1\right)\,dt
 \asymp \ell^{25.5}
$$
con $\Phi$ la función de distribución normal estándar. Ese orden es insuficiente para un error rápido. La nueva condición de N292.114 excluye el ejemplo. Basta condicionar en parámetros externos comunes, manteniendo la ley íntegra de la pareja y de los ruidos, como sucede en la aplicación a las barreras. El cambio de versión sólo modifica esa línea.

## 8. Contactos a posiciones de red y pruebas ruidosas

**N293.38–56.** Para cada losa de inicio $s$ pongo $S=Td$, $\ell=d^{2/3}$. El divisor de altura local es $\sigma S^{1/3}=\sqrt\ell\,\sigma T^{1/3}$ y el paso espacial es $h_T/\ell$. Restar $\lfloor\theta+cTs\rfloor$ a las dos filas deja la fase de llegada de N288.12 con el mismo $cS$. La trayectoria que no tiene acceso conserva $-\infty$. Tras el cambio de nivel a $w$ y bajo el recorte, los incrementos del primer perfil tienen exactamente ley browniana en las dos orientaciones. Para la directa no exijo nada de este tipo al segundo perfil.

**N293.59–76.** Con $U=F_0$ o $-G_0$ hay que distinguir el supremo local real $S_U(x)$ de la envolvente $\overline U$. Por continuidad del browniano se tiene $\sup(U-B)=\max(\overline U-B)$ sobre toda la recta si hay actividad. Si vale la condición de N293.61–63 y el browniano oscila a lo sumo $\alpha$ desde $x$ en $J_x$, un punto activo $y\in J_x$ con $U(y)>S_U(x)-\alpha$ cumple
$$
 \overline U(y)-B(y)>S_U(x)-B(x)-2\alpha
 \ge\max(\overline U-B)-7\alpha .
$$
Esto cubre intervalos abiertos por un lado, supremos no alcanzados y espigas en sus bordes. Nunca se cambia la barrera al examinar la salida escalonada.

Para cubrir el conjunto de puntos a distancia vertical $\le7\alpha$ del máximo se requieren a lo sumo $P_{\alpha^2}$ intervalos de radio $\alpha^2$ con la notación de N286.7–24. Recordé el argumento de N286.32–79 en el único orden necesario. Si el conjunto de tolerancia $u$ toca dos ventanas con hueco de longitud $a$, fijar los incrementos exteriores y el puente deja un salto normal de varianza $2a$, restringido por los dos máximos a un intervalo de longitud $2u$. Reemplazar ese salto por cualquier otro conserva un contacto en la unión de las ventanas, pues al aumentar el salto subsiste el de la derecha y al disminuirlo el de la izquierda. En la escala $s=2^jR$ las parejas de celdas de largo $s/8$ con índices a distancia de 7 a 17 cubren las separaciones entre $s$ y $2s$ y sus huecos miden al menos $3s/4$. Cada par consecutivo de una lista $R$-separada de longitud máxima da una pareja tocada, sin repeticiones a escala fija. En cada escala una cubierta por $P_R$ bolas de radio $R$ toca a lo sumo $C P_R$ envolventes de esas parejas. Por tanto
$$
 \mathbb E P_R\le 1+C(u/\sqrt R)\mathbb E P_R
$$
al sumar la serie en $2^{-j/2}$. Se absorbe para $R=C_0u^2$ con $C_0$ grande. Cubrir primero a esa escala y luego contar puntos separados a escala $\alpha^2$ da $\mathbb E P_{\alpha^2}\le C$ para $u=7\alpha$. La absorción se hace a forma fija y soporte compacto.

Cada bola de radio $\alpha^2$ permite que $J_z$ la toque para $z$ en un intervalo de largo $2\alpha^2+2q$. Para la suma de N293.67 hay $O(1+\alpha^2/q)$ valores por bola. Para la media de N293.68 hay $O(1+\alpha^2/h_T)$, pero se divide por al menos $\delta/h_T$ traslaciones. Como $h_T\le q\le\alpha^2$ esto da $C\alpha^2/\delta$ aun si $T$ crece arbitrariamente respecto de $l$. El costo gaussiano por la oscilación es $Ce^{-c_0\alpha^2/q}$ en cada posición, multiplicado por $N$ en la suma y sin multiplicador en la media. No se necesita un evento de oscilación simultáneo en la malla de paso $h_T$. Si la forma está inactiva las dos cuentas son cero.

La asociación de N293.76 se comprueba para los incrementos orientados hacia afuera desde $x$ en cada rama. Las desigualdades con $h$ son crecientes y las de $-h$ decrecientes. Para dos funciones de sentidos opuestos de un incremento, la covarianza es no positiva comparando con una copia independiente. Se itera en los incrementos de la lista finita. La aproximación por una lista numerable de casi máximos deterministas en celdas de pasos decrecientes recupera cada desigualdad por continuidad del browniano, incluso si se trata de un punto aislado fuera de las mallas. Se fijan las formas y $b$ antes de aplicar la asociación, que produce el producto $p_{F_0}(x)p_{-G_0}(x-b)$ por estacionariedad.

**Control de las lecturas, N293.78–87.** En las unidades de N288 el par de celdas tiene largo $2q/\ell=2l^{0.01}$, que crece. Para aplicar N288.83 basta su primera comparación mediante rampa, válida a todo paso. El cubrimiento de §4 también sirve a paso creciente. El umbral es $\alpha/(8\sqrt\ell)$, cuya razón con la raíz del largo es de orden $\ell^{-0.0099}$. En el paso fino el largo es a lo sumo $\ell^9$ tras dividir por $\ell$ y el umbral $\ell^{5/2}$, de razón al menos $\ell^{-2}$. La diferencia de los perfiles en el extremo de la pareja de celdas tiene norma a lo sumo $C_p\sqrt\ell$. Para el suceso de superar $\alpha/4$ en uno de los $N$ extremos el costo es $\le C_p\ell^{-1+0.0149p}$. En el resto, la oscilación entre perfiles en dos celdas es a lo sumo $\alpha/8+\alpha/4+\alpha/8=\alpha/2$.

Las decisiones usan sólo los valores presentados. La seguridad en las dos celdas exige holgura $2\alpha$, mayor que la oscilación conjunta más $\ell^{10}$. La primera celda está vacía de soporte para la restricción aún no leída. En cada paso se deja certificada la del otro perfil en la siguiente. La verificación fina contra el supremo o el ínfimo en un subintervalo cerrado tiene error $\le \ell^3+\ell^{10}<2\ell^3$. Por eso la aceptación exige las restricciones relajadas, y con margen sólo puede fallar la segunda opción. A datos salvo $w$ fijos, pasar del margen a la relajación mueve dos extremos del intervalo admisible de $w$ en a lo sumo $4\ell^3$ cada uno. Intersecar con $[-M,M]$ no aumenta el costo. Aun si cambia el itinerario a cada $w$, la diferencia se integra a costo $\le 8\ell^3$ en masa, sin factor por celda.

**Costo de un rechazo de la segunda opción, N293.90–112.** La doble falta de seguridad exige $I_x+v-2\alpha\le z_j\le S_x+2\alpha$ y en el suceso bueno $|z_j-h(x)|\le\alpha$. Bajo las restricciones verdaderas, $h(x)\ge S_x-\alpha$ y $h(x)\le I_x+v+\alpha$, por aproximación a los extremos sobre $J_x$. En particular los dos extremos son finitos. Para $B_1=h-w$ y $b$ fijos, $w$ está en un intervalo de largo $4\alpha$ y para cada uno de esos valores, $v$ en otro de igual largo. La masa en $dw\,dv/(2\delta)$ es a lo sumo $8\alpha^2/\delta$. En los demás puntos se tiene
$$
 \begin{aligned}
 h(y)-h(x)&\ge F_0(y)-S_x-3\alpha,\\
 h(y)-h(x)&\le G_0(y-b)-I_x+4\alpha .
 \end{aligned}
$$
Son condiciones necesarias independientes de $w,v$. Se descartan el suceso bueno y la historia **después** de obtenerlas. La asociación y el recuento dan así en cada orientación el costo medio
$$
 C\frac{\alpha^2}{\delta}\sum_j p_{F_0}(x_j)
             \mathbb E_b p_{-G_0}(x_j-b)
 \le C\frac{\alpha^4}{\delta^2}(1+\alpha^2/q)
 \le C\ell^{1.8406}.
$$
El último exponente es $6(0.4851)-0.99-2(0.04)$. El factor $2M$ ya está en la masa $dw$. Se aplica explícitamente sólo a los errores en probabilidades de la lectura y de la oscilación. Es importante conservar el promedio horizontal, pues dos espigas alineadas en el inicio de una ventana pueden dar ambas probabilidades puntuales iguales a uno.

**Control alternativo sin N286.** Partir el soporte en $n_0\le C(1+L_0/\alpha^2)$ celdas cerradas de longitud $\alpha^2$. Si una contiene un punto a distancia vertical a lo sumo $7\alpha$ del máximo de $\overline U-B$, levantar la celda en $8\alpha$ con descenso lineal hasta cero en las dos vecinas fuerza a todos los nuevos máximos a estar en esas tres celdas. El cambio de deriva de $B$, restando su valor en cero, tiene energía $128$. La densidad gaussiana de N230.55–59 tiene norma $p$ acotada por $\exp(32(p-1))$. Hölder contra el evento de que el primer máximo original quede en las tres celdas da una cota de $C_p$ por la probabilidad de este último evento elevada a $1-1/p$. La suma sobre celdas cuesta $C_p n_0^{1/p}$ por solapamiento acotado. Sustituir así la media constante del número de bolas en las dos cuentas de contactos añade a lo sumo $C_p n_0^{2/p}$ al costo multiplicativo. Con $p=100$ aún queda el exponente
$$
 1.8406-2(0.01+0.9702)/100=1.820996>1.8 .
$$
Esto comprueba (Losa-finita) por una vía independiente de (Empaquetamiento), con las escalas originales de N293.

## 9. Composición y retirada de restricciones

**N293.116–132.** Para todo $s$ de la grilla temporal, la imagen de $\mathbb R$ por $i_s$ contiene todas las filas. Los premios crudos se componen a través de esa imagen con suma exacta de los centrados. La propiedad se preserva bajo supremos, sin necesitar que el supremo de un perfil se alcance en el borde abierto de una celda. Al invertir los tests se obtiene
$$
 \begin{aligned}
 A_{s,s+d}h\le G_1
 &\iff h\le -A_{s,s+d}^{\top}(-G_1),\\
 -R_{-s-d,-s}(-k)\ge F_1
 &\iff k\ge R_{-s-d,-s}^{\top} F_1 .
 \end{aligned}
$$
Con $k=-z-\beta$ en la segunda línea se conserva la medida de nivel completa. En la acción traspuesta del intervalo de la referencia, primero se aplica $R_{-s,0}^{\top}$ a $f$ y luego $R_{-s-d,-s}^{\top}$. La dirección del tiempo en la elección de los intervalos negativos evita toda inversión de la ley de $R$. Las identidades cubren los dos tiempos exteriores nulos con la convención de acción identidad. Se obtiene (Paso-finito) para las masas finitas comprobadas abajo.

Para cada $b=kh_T$ se cumple $i_u(x+b)=i_u(x)+k$ en todos los tiempos y todos los puntos, incluso los bordes. La traslación de los relojes en el tramo exterior conserva su ley y lo mantiene independiente de ambas losas y del otro tramo exterior. Así en la esperanza para $g_*$ se pueden usar las formas $F_1,G_1(\cdot-b)+v$ a $b,v$ fijos. Esto permite recortar ambas formas **antes** de trasladar, y usar N292.114 con las barreras ya fijas. La ley condicionada de los dos perfiles y de los ruidos es la requerida en esa línea.

**Techo y piso, N293.134–163.** Para el tramo de OSBD de duración positiva $S'=(1-s-d)T$ el parámetro de (Tramo) satisface $d\le (1+S')/T\le2$. Los dos errores de redondeo son $O(T^{-2/3})$ en las unidades de N001.24–30. El costo en el descuento es $O(T^{-2/3}d^{-1/3})=O(T^{-1/3}S^{-1/3})$. El peso terminal se acota por $C(1+D_0)^{1/20}$ para todos los puntos de la lista simultáneamente. Con descuento inicial suficientemente grande se obtiene el término lineal negativo de (Exterior). Para $R$ se usa N229.44–51 a cada duración, mayorando $-u^2/s$ por $-|u|+1$ en $s\le1$. La cota es uniforme en las dos variables por ese control, sin unir probabilidades sobre las listas. Con tramo nulo la forma sólo contiene las espigas originales.

En una unidad espacial, cubrir por $O(\ell^{-1})$ intervalos normalizados da para la corriente del paso de OSBD norma $p>2$ del supremo a lo sumo $C_p\ell^{1/2-1/p}$. Sumar sus potencias ponderadas por $(1+|j|)^{-3p/4}$ y usar el mayorante browniano da N293.147. La referencia cumple el mismo control por (Salida). Para los pisos se fija una espiga de cada lista antes de ver los núcleos. La diagonal de $R$ trae el error $Z(1+D_0)^{1/4}$. Para la diagonal de $A$ hacia $y_g$ se traslada el eje por su fila de partida. El desplazamiento difiere de $cS'$ en menos de una fila, con $S'\ge S$ si es positivo. Por (Puente-E) en su propia escala el costo en unidades de altura del horizonte completo lleva el factor $(S'/T)^{1/3}\le1$, salvo fallo de acceso de probabilidad $\le C e^{-c_1S}$. La identidad a duración cero no tiene fallo.

Las dos posiciones permanecen en los soportes recortados. Aun con ese recorte y en ambas orientaciones, verificar las dos restricciones en esos puntos obliga en acceso a
$$
 |z|\le C D_0+C Z(1+D_0)^{3/4}
$$
con $Z$ de todos los momentos uniforme e independiente del nivel. En $Z\le l^{0.001}$ el exponente total del segundo sumando es $0.00175<0.002$. En $|x|\ge L_0/2-1$ el cociente del término de crecimiento más alto con el descuento lineal está acotado por $C l^{0.001-0.01/4}=C l^{-0.0015}$, que tiende a cero. Esto elimina las restricciones exteriores y $|h(x_0)|\le C(l^{0.002}+l^{0.0085})<M=l^{0.02}$. La masa fuera del suceso de $Z$ pequeño se paga con la cota sobre $|z|$ y momentos altos. No hay condición de continuidad espacial de la salida de OSBD en este argumento.

**Fallo de acceso, N293.166–170.** Si $S'>0$ se cumple exactamente
$$
 i_{s+d}(y_g+cS'h_T)=i_1(y_g).
$$
Por ello, para la forma trasladada se puede evaluar $-G_*$ en $y_g+b+cS'h_T$ como segunda prueba de la masa completa. Su precio centrado pierde a lo sumo $C T^{2/3}$ al usar el camino vertical y su posición está a distancia $O(T^{1/3})$ de $y_g+b$. Con N293.147 esto deja una cota de segunda norma de la longitud vertical completa de a lo sumo $C(1+D_0+T^{2/3})^2$. La masa recortada se acota directamente por $2M$ aun si toda la forma recortada está inactiva. No se compara mediante una masa sólo recortada en espacio, que podría ser infinita. Cauchy–Schwarz deja un costo acotado por
$$
 C\big(M+(1+D_0+T^{2/3})^2\big)e^{-c_1 S/2}.
$$
Como $T=l^{3/2}S$, el supremo sobre $S\ge l^a$ para $a>0$ es rápido. La misma selección vertical aplicada a $J(s)$ en el tramo $[s,1]$, usando su duración propia si es positivo, prueba su finitud.

## 10. Suma y uniformidad

**N293.174–196.** A parámetros $b,v$ fijos la identidad de leyes de §9 permite aplicar la triangular fuera de la esperanza en las formas. Al promediar en $b,v$ y condicionar en las formas exteriores, §8 se aplica a cualquier número finito de escalones en el soporte recortado, o a las espigas en los tiempos extremos. Los errores de recorte son uniformes en cada parámetro por separado. El resultado es
$$
 \max_{s\in\{0,d,\dots,1-d\}}\mathbb E_* |J_*(s)-J_*(s+d)|
 \le C\ell^{1.8}.
$$
No se suma sobre las posiciones de las espigas, ni se usa el supremo aleatorio en $s$. Para los mismos $b,v$ en todos los pasos la suma cuesta $C\ell^{1.8-1.5}=C\ell^{0.3}$ en media. El extremo de la referencia es $K(R_{0,1};-g_*,-f)=K(R_{0,1};f,g_*)$ por (Adj) aplicado en la referencia, o por el argumento de abajo.

En cada masa de orientación directa volver a $g$ cambia el ínfimo en a lo sumo $\delta+\omega_\delta(P\beta)$ en $[-D_0-1,D_0+1]$. La parte positiva conserva esa cota aun cuando cambia el candidato que determina el ínfimo. En el horizonte completo, por §4 con $a=\delta$, $b=\delta^{1/4}$, el costo de superar el umbral es rápido y el supremo tiene segunda norma a lo sumo $C(1+D_0)^2$. Para $R$ se puede aplicar directamente la cota browniana. Se obtiene $C\ell^{0.01}$, uniforme en $S\ge l^a$ para algún $a$ fijo suficientemente grande y $l$ grande. Aquí $a$ vuelve a designar el exponente del horizonte.

**Contabilidad independiente de dos escalas.** Para comprobar que la elección de $a$ no se vuelve circular, bastan por ejemplo los siguientes márgenes.

* En §7 pedir error $\le C l^{-8}$ por terna y elegir $j=4000$ en la localización completa. Entonces $HD^{-j}=O(l^{-9.99})$ y la composición de las visitas cuesta $O(l^{-6})$. El factor $2M=2l^{0.02}$ lo mantiene de orden menor que $l^{-4}$.
* Para la terna, un grado de truncamiento $m_0=4000$ en §6 da $Q^{-m_0/4}=l^{-10}$. El costo de suavizar el centro es a lo sumo $C_{m_0}l^{40.01}$, y cada operación formal requiere sólo finitos grados y pérdidas de potencias fijas. Al pedir el error deseado de las derivadas se escoge primero $b_1$ para el resto de las diferencias, luego la precisión en valores. En todos esos cambios los momentos pueden aumentarse sin aumentar el grado de la comparación de leyes. El exponente de $S$ en la comparación de entrada de §3 es estrictamente negativo en todos los casos.
* En §8 basta $p=600$ para la diferencia de perfiles en los extremos de las parejas. Para los módulos se puede pedir error $\le C l^{-16}$ por subintervalo antes de sumar sobre $O(l^{10.01})$ de ellos. En §9 un momento 6000 de $Z$ paga la masa exterior en acceso a costo menor que $C l^{-4}$, pues fuera de $Z\le l^{0.001}$ la esperanza de $Z$ cuesta a lo sumo $C l^{-5.999}$.

Estas elecciones muestran que se exige un conjunto finito de precisiones, cada una válida en una semirrecta $S\ge l^{a_i}$ después de fijar los costos de los tests. Se toma $a$ mayor que todos los $a_i$ y positivo. El número de puntos físicos de red puede superar cualquier potencia de $l$. Sólo aparece en las evaluaciones por composición con Lipschitz uniforme, las medias discretas de §8 o los fallos con costo exponencial de §9.

Con $m=\lfloor T^\lambda\rfloor$, $0<\lambda<1/(1+2a/3)$, $S=T/m\ge m^{2a/3}=l^a$. Además $D_0=m^{2/(3\cdot1000)}$. Para cualquier $0<\zeta<2\lambda/(3\cdot1000)$, cuando $T$ es grande $T^\zeta\le D_0$ y $C\ell^{0.01}\le C' T^{-\zeta}$. Esto verifica la misma potencia en el tamaño de las listas en posición y altura y en la cota de (Masas). La cardinalidad de cada lista sólo se supuso finita. Los supremos sobre los parámetros de N293 son exteriores a la esperanza.

**Comprobación sin (Adj) previa.** En §§6–9 se puede reemplazar el campo directo por otra copia independiente de $R$. Las identidades de momentos de equilibrio son entonces exactas, sirven los tubos de N007 y la cota de N229.44–51 da techo y piso en ambas formas sin fallo. En este último piso también para la segunda forma se permite el término $Z(1+D_0)^{1/4}$, absorbido por la cota de $|z|$. Para promediar $b$ basta cualquier malla de paso $\le q$ por estacionariedad espacial continua. Para cada par de listas fijas y $m\to\infty$ la suma anterior compara $K(R;f,g_*)$ con $K(R;-g_*,-f)$ a costo $C\ell^{0.3}$, sin invocar inversión de la ley de pares. Para retirar el desplazamiento en el segundo término se usa ahora el módulo de la **entrada** browniana en el supremo de $-g_*-\beta$, y en el primero el de la salida. El costo tiende a cero y se obtiene $K(R;f,g)=K(R;-g,-f)$ para cada par determinista de listas finitas. Es exactamente la igualdad usada en N293.180. Una vez obtenida para todas esas listas, se puede aplicar en cada $T$ y a parámetros fijos en el problema mixto. Esta comprobación elimina cualquier posible dependencia de una identificación cualitativa de OSBD.

## Versiones comprobadas

Rutas relativas a la carpeta de auditoría. Comparé los SHA-256 completos con [VERSIONES.tsv](../VERSIONES.tsv). La tabla usa los prefijos y fechas locales de las versiones consultadas. El programa aún no tenía rótulo en el inventario.

| Versión | Fuente | Fecha y hora local | SHA-256 |
|---|---|---|---|
| N288 | [Entrada](../alternativas/finito_entrada.md) | 2026-12-15 03:25:44 | 1c10fb64b78cdb49f81304dc97609b7608f7c2746dac0fd71ec6774e5160347b |
| N289, N291 | [Visitas originales](../revisadas/finito_visitas_v1.md) | 2026-12-15 03:29:56 | 96799edbb4e01694a3c0a222480d5f95f4eac0ef3621d48750d3bd0384bcf1fd |
| N292 | [Visitas](../alternativas/finito_visitas.md) | 2026-12-15 03:31:15 | 51eec92702830f94212d61cab85378ac3f8336cde9a4281b34b6a8106234edd5 |
| N293 | [Barreras](../alternativas/finito_barreras.md) | 2026-12-15 03:33:52 | 2b3b6fbb61577c13a1c3a564fd97241d2906e63a718600f0487c0a271f89ed0f |
| N286 | [Empaquetamiento](../alternativas/hueco_browniano.md) | 2026-12-15 03:18:47 | 56e2e46c6a93 |
| N290 | [Traslaciones relativas](hueco_browniano.md) | 2026-12-15 03:30:25 | b11ddc8e1afc |
| Plan | [Programa](../alternativas/programa_cuantitativo.md) | 2026-12-15 03:23:15 | 507100b83dac1af64538189f65fbcb96639a61f8f89becc1b1871721f79f5b33 |
| N245 | [Potencia](../alternativas/potencia.md) | 2026-12-15 01:15:26 | 93d0ac1ebf1a |
| N219 | [Transporte puntual](potencia.md) | 2026-12-15 00:53:28 | b6560cef93db |
| N031 | [07](../prueba/07_encaje.md) | 2026-12-14 18:56:41 | 2bdf74abb146 |
| N055 | [16](../prueba/16_difusivo.md) | 2026-12-14 19:30:53 | 035086319a91 |
| N059 | [17](../prueba/17_contactos.md) | 2026-12-14 20:30:07 | 054ba929901b |
| N063 | [19](../prueba/19_replicas.md) | 2026-12-14 20:39:29 | fc1d77cac1e6 |
| N068 | [22](../prueba/22_escalas.md) | 2026-12-14 20:46:50 | c4a38a55157c |
| N082 | [28](../prueba/28_mezcla.md) | 2026-12-14 21:00:53 | 820a8767ba9f |
| N149 | [54](../prueba/54_curvatura.md) | 2026-12-14 22:34:49 | 0b4bcebb8463 |
| N151 | [55](../prueba/55_cocientes.md) | 2026-12-14 22:39:09 | a8f92a16dba8 |
| N001 | [60](../prueba/60_compacidad.md) | 2026-12-14 18:25:20 | 8d40c343c841 |
| N168 | [61](../prueba/61_conversion.md) | 2026-12-14 23:02:18 | 82b19268d972 |
| N229 | [70](../prueba/70_interfaces.md) | 2026-12-15 00:52:20 | 8ad3c73df092 |
| N230 | [71](../prueba/71_barreras.md) | 2026-12-15 00:52:20 | 4d98ca8502d9 |
| N231 | [72](../prueba/72_transicion.md) | 2026-12-15 00:52:20 | d8bd38640c61 |
| N232 | [73](../prueba/73_referencia.md) | 2026-12-15 00:52:20 | 7310862c0d6d |
| N156 | [74](../prueba/74_osbd.md) | 2026-12-14 22:45:07 | a6be33d5442d |
| N007 | [75](../prueba/75_tubos.md) | 2026-12-14 18:24:02 | b8f4c029dc71 |
