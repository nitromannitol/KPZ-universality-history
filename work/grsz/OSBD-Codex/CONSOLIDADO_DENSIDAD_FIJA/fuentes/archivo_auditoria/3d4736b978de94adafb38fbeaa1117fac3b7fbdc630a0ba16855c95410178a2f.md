# Nacimiento obligatorio, módulo y compacidad en la escala cúbica

Segunda lectura independiente del 15 de diciembre de 2026, Santiago de Chile. Las líneas incluyen blancos. Las versiones examinadas figuran en §6.

**Dictamen.** Verifico [N178 §8](integral_escala.md) y [N188 §§1–3](../alternativas/nacimiento.md) desde los insumos detallados abajo. Para KG1 y KG2 se descargan las hipótesis cuantitativas pendientes en la especialización $B=T^{1/3},R=T^{2/3}$ de [G §§14.1–3](../../../notas/G/OSBD_RepQ_mejora_polinomica.md), concediendo (CU) o una vez obtenida por J64. La prueba directa de las conclusiones y la verificación de los insumos de [N011](compacidad.md) son independientes entre sí después de los controles en unidades propias. No empleo la presión, (IB) ni la identificación de un paisaje. En §§4–5 propongo una comparación adicional con costo logarítmico y un límite a la mejora de los exponentes. Son argumentos nuevos pendientes de otra lectura, ajenos al dictamen favorable anterior.

## 1. El módulo de N178, líneas 283–317

En el ambiente ordinario de [01, 5–22](../prueba/01_modelo.md) trabajo a precio determinista $r$, eventualmente móvil en un compacto interior de $I$, ampliado para los comparadores. Vale $c=v'(r)$, $j=v(r)$ y la pendiente espacial de la altura lineal es $-r$. El símbolo $j$ en las fórmulas de extremos denotará en cambio la fila de llegada. Tomo $B=B_T(r)$, $R=B^2$ de [22, 5–45](../prueba/22_escalas.md) y el campo de [26, 3–12](../prueba/26_cuatro.md). Las constantes son uniformes en dicho compacto y bajo traslaciones deterministas del marco. En una caja fija de las cuatro variables con duración macroscópica $\ge b>0$ se toman los supremos en una misma realización y se incluyen ambas caras de las marcas. Las normas de momentos usan $H^+$ antes de la corrección. La estimación de acceso de 26, 16 y la medibilidad de 26, 27 se mantienen. Para un compacto irregular, las desigualdades estrictas en las variables de las consultas pueden agotarse con márgenes cerrados $1/n$ y proyectarse desde el compacto, como en N178, 177.

**Envolvente.** Para $0<\gamma<\theta$, tomo $\varepsilon=(\theta-\gamma)/4$ y $0<\xi<\min(\theta/8,\varepsilon/(4\theta))$. En [24, 21–40](../prueba/24_tramos.md) se conservan los costos sin ponderar de cada pieza, incluidas las elecciones a extremo final prescrito y los subintervalos terminales. Con peso $2^{a\varepsilon/2}(1+|b'|)^\xi$ en nivel $a$ y celda prescrita $b'$, la suma a orden $p$ es finita para $p>\max(2/\varepsilon,1/\xi)$, pues hay $2^a$ piezas. Por tanto el supremo $W$ tiene todos los momentos fijos acotados. No se usa independencia entre piezas.

Para $s$ físico y $\delta=(1+s)/T$, el cálculo de 24, 45–67 sobre $O(1)$ piezas por nivel usa el exponente positivo
$$
 A=\theta(1-2\xi)-\varepsilon/2>\theta-\varepsilon .
$$
El descuento para la suma $D_*$ de los desplazamientos absolutos en unidades $R$ es $d\delta^{-\theta}D_*$ porque cada unidad $R_u$ de una pieza cuesta, al volver a $R$, el factor $B/B_u$. Con $a_0=\theta-\varepsilon$,
$$
 \sup_{z\ge0}\{C W\delta^{a_0} z^\xi-(d/2)\delta^{-\theta}z\}
 \le C' W^{1/(1-\xi)}\delta^{(a_0+\theta\xi)/(1-\xi)} .
$$
La potencia de $\delta$ supera $a_0$ y $\delta\le2$. Para el mayorante universal se corta en los extremantes de la oscilación $D$ de modo que $D_*\ge D$. En el minorante de existencia se pegan opciones locales con el extremo opuesto libre y se obtiene $-P\le F$, donde $P=Z_r/B$ y $F=V\delta^{a_0}(1+|x|)^\xi$ con $x$ la punta prescrita. En el mismo camino, $P+k\delta^{-\theta}D\le F$, luego $-P+k\delta^{-\theta}D\le3F$. Se absorbe el tres en $V$. Esto justifica ambas cotas de N178, 293, incluso si $D_*$ de la conexión omite una excursión.

**Radio móvil.** Para $T^{-1}\le\lambda\le\lambda_0$ pongo $\ell=\lambda^{\theta+\gamma}$. Los intervalos de elección de N178, 297–298 son no vacíos exactamente por la separación $\gamma<\theta$. Fijo en ellos $\rho,\delta_0$. En duraciones de malla $w\in[bT/2,CT]$ son válidos uniformemente
$$
 \frac{\ell^{-1/4}}{B_w^{\delta_0}}\le C T^{(\theta+\gamma)/4-\theta\delta_0}=o(1),\quad
 \ell R_w\ge dT^{\theta-\gamma},\quad
 B_w^{-1}\ell^{-\rho}\le C T^{(\theta+\gamma)\rho-\theta}=o(1).
$$
Con $\lambda_0$ pequeño, $a=\ell^{-1/4}$ supera el umbral de [23, 15–40](../prueba/23_puentes.md). El radio y el umbral admiten múltiplos fijos. El costo de los dos encierros es $\le C_p\ell^{p/4}$. En 23, 87–100 se cruza con ambos equilibrios y el término de precio residual es $O(\ell^{3/4})$. [16, 3–9](../prueba/16_difusivo.md) en $O(1/\ell)$ ventanas de anchura $O(1+\ell R_w)$ da costo $\le C_p\ell^{p(1/2-\rho)-1}$ para umbral constante por $\ell^\rho$. En la entrada se refleja el **máximo de dos vecinos**, pagando los módulos de una fila y $O(B_w^{-1})$ en ambas orientaciones. Como $c$ es interior, la separación física excede uno. Esto reconstruye la cota finita N178, 300–304. El límite superior para $\ell$ fijo de 23, 76–84 sería insuficiente.

En la caja temporal engrosada uso una losa de duración fija por $T$. Las conversiones por (Reloj) sólo cambian constantes. Por 23, 53–72 y la envolvente anterior se pueden exigir valores absolutos en la malla y $V$ a lo sumo $\lambda^{-\varepsilon}$. Incluyendo accesos y los $O(\lambda^{-2})$ pares de tiempos, la excepción total se acota por
$$
 C_p\left(\lambda^{p\varepsilon}+
 \lambda^{-2}\left[\lambda^{p\varepsilon}+\ell^{p/4}+
       \ell^{p(1/2-\rho)-1}+e^{-dT}\right]\right)
 \le C_{\gamma,q}\lambda^q
$$
para cada $q>0$ eligiendo $p$ grande. Se fija el radio antes de tomar el evento. Si se quieren todos los radios menores que uno dado, se puede unir en diádicos y absorber el factor dos de redondeo.

**Comparación.** Uso [26, 41–52](../prueba/26_cuatro.md) con tiempos a distancia $\lambda$ y posiciones a distancia $\ell$. El intervalo interior común pierde a lo sumo $3\lambda$ por extremo y dura al menos $b/2$. En cada borde $\delta\le C\lambda$, y el peso en la punta exterior es acotado. Se tiene $P+k'\lambda^{-\theta}D\le C\lambda^{\theta-2\varepsilon}$ y el otro signo en la conexión. Al sumar se obtiene
$$
 D_{\rm con}\le C\lambda^{2\theta-2\varepsilon}=o(\ell),
 \qquad 2\theta-2\varepsilon-(\theta+\gamma)=(\theta-\gamma)/2 .
$$
Las conexiones se pegan con el premio de malla, lo cual da piso global $-C\lambda^{-\varepsilon}$. El complemento de **cada borde por separado** conserva el otro extremo exterior y tiene mayorante $C\lambda^{-\varepsilon}$. Restando queda $P_i\ge-C'\lambda^{-\varepsilon}$ en ese borde óptimo, luego $D_i\le C''\lambda^{\theta-\varepsilon}$. Esto sólo lo coloca en la ampliación. Sería incorrecto inferir de aquí $D_i=O(\ell)$.

La separación de las filas interiores correspondientes es $\le D_i+C\ell$ en unidades $R$ porque $1/R\le C\lambda^{2\theta}$. Se cambia cada punta en $\le C(1+D_i/\ell)$ pasos dentro de la ampliación. El módulo se exigió simultáneamente. Contra el descuento conservado resulta el mayorante dirigido
$$
 C(\lambda^{\theta-2\varepsilon}+\ell^\rho)
 +\sum_{i=1}^2 (C\ell^{\rho-1}-k'\lambda^{-\theta}) D_i .
$$
La razón de los coeficientes positivos y negativos es $O(\lambda^{(\theta+\gamma)\rho-\gamma})=o(1)$ y ambas potencias libres superan $\gamma$. Intercambiar consultas da S37. Frente a [N081, 28–49](../alternativas/modulo.md), aquí se exige un solo radio espacial y se conserva el costo lineal de encadenar varios pasos. En cualquier malla de paso $\lambda_T\to0$, con $h=\max(\lambda_T,T^{-1})$, el error de interpolación con piso tiene norma $p$ a lo sumo $C_p(h^\gamma+h^{q/(2p)})$ por [26, 56–67](../prueba/26_cuatro.md), pues $h^{\theta+\gamma}\ge h$. Esto cierra la afirmación de N178, 291.

## 2. Retraso y nacimiento en N188, líneas 3–29

La definición de $H^\circ$ coincide con la lista de [C, 1230–1244](../../../notas/C/OSBD_covarianzas_KPZ.md). La primera marca admisible en la fila natal se puede agregar si falta, y las permanencias completan la lista. Acortando cada intervalo por ambos extremos a la malla interior fija de 26, 16, la duración $w$ sigue siendo de orden $T$ y $1\le j-i+1\le(1-d)w$ uniformemente para $T$ grande. Sólo se ensayan pares en ese margen. Las $j-i+1$ esperas exponenciales sucesivas usan filas distintas. El fallo simultáneo en ambos premios cuesta $Ce^{-d'T}$ después de unir las $O(T^2)$ parejas y las fechas de malla. Un nacimiento anterior permite esperar hasta el inicio del itinerario acortado.

Con $L=\log^2(2+T)$, todo intervalo abierto de longitud $L$ contiene una celda completa de longitud $L/4$ estrictamente interior. Las $O(T)$ filas y $O(T)$ celdas cuestan $CT^2 e^{-L/4}$. Fuera del fallo se puede aguardar en la fila inicial, cobrar al menos uno y luego seguir la semilla que comienza a $Ts+L$. El corrimiento $(x-cL/R,s+L/T)$ conserva la fila exactamente. El tiempo final sigue separado y
$$
 \frac{cL/R}{(L/T)^{\theta+\gamma}}
 \le C L^{1-\theta-\gamma}T^{\gamma-\theta}=o(1)
$$
para $\eta<\gamma<\theta$. Con un multiplicador espacial $a_T>0$ se sustituye $R$ por $a_TR$. En las unidades originales, fuera de las excepciones,
$$
 0\le \frac{H-H^\circ}{B}
 \le U_T(x,s;y,t)-U_T(x-cL/R,s+L/T;y,t)+\frac{v(r)L-1}{B}.
$$
El signo del término de tiempo es positivo al restaurar la duración larga. Ambos costos son $o(T^{-\eta})$. A $\lambda=L/T$, la excepción de S37 es $O_m(T^{-m})$ eligiendo $q>m$. El mismo orden cubre los huecos y la falta de acceso. En toda realización $0\le H^+-(H^\circ)^+\le H^+$. Por (Palabras), prolongando hasta una fecha común y uniendo sobre las filas finales, $\|\sup H^+\|_{2p}\le C_p T$. Hölder con $m>2p(1+\eta)$ basta para (1). Si únicamente $H$ es accesible, la distancia cruda es infinita. Este caso tiene probabilidad positiva a cada plazo finito apropiado, por ejemplo si se prohíben todas las marcas de la fila inicial y se logra una cadena de avances. La separación entre norma con piso y alta probabilidad sin piso es indispensable.

## 3. Descarga de KG1, KG2 y N011

**Unidades y cuantificadores.** [55, 66–72](../prueba/55_cocientes.md) da (CU) desde la curvatura ya demostrada. Si se concede (CU) directamente, basta usar sus secantes. En la envolvente convexa ampliada se tiene $2\kappa h\le w_h(r)\le2\Gamma h$. Por [22, 5–11, 31–45](../prueba/22_escalas.md) se admite cualquier $\beta>1$ en (Radios), con $\theta=1/(2+\beta)$. [61, 5–11, 37–67](../prueba/61_conversion.md) da la conversión, el puente y la interpolación. Sólo se necesita comparabilidad de unidades, sin límite de su cociente. En adelante en este apartado $B=T^{1/3}$, $R=T^{2/3}$, salvo el subíndice del reloj propio. En N188, 35–41, para cualquier $\epsilon>0$ se escoge $\max(0,1/3-\epsilon)<\eta<\theta<1/3$. Esto da $\|\sup(H^+-(H^\circ)^+)\|_p\le C_{p,\epsilon}T^\epsilon$. Una ampliación fija contiene los precios auxiliares de [G, 2686](../../../notas/G/OSBD_RepQ_mejora_polinomica.md) a distancia $\le K_0 T^{-1/3}$ para $T$ grande según $K_0$, con constantes independientes de $K_0$. Se vuelve a centrar en la velocidad de cada precio. Las mismas garantías valen con factores deterministas positivos acotados junto con sus inversas. Son cotas uniformes sobre elecciones deterministas. Para afirmaciones de ley conjunta se usa el mismo cambio de unidades para ambos premios en cada comparación.

**KG1 directo.** En [G, 2696–2711](../../../notas/G/OSBD_RepQ_mejora_polinomica.md) se pide un umbral $\delta^{1/4}$ en espacio y $\delta^{1/16}$ en tiempo a pasos $T^{-1/10}\le\delta\le\delta_0$. Uso §1 con $\gamma=1/4<\theta<1/3$ y $\lambda=\delta$. La separación espacial cabe con cualquier múltiplo fijo de $\delta$ al reducir $\delta_0$ porque $\theta+\gamma<1$. Para $H^\circ$ se aplica además §2 con $\eta=1/8$. Valen $T^{-1/8}\le\delta^{1/4}$ y $T^{-m}\le\delta^q$ con $10m\ge q$. Se obtiene (EspL) y la misma potencia $1/4$ en las dos fechas, simultáneamente en la caja. Funciona incluso para el supremo de incrementos en norma $p$ con piso, porque tiene momentos de orden $2p$ acotados por 26, 56–67 y §2 y se escoge $q>p/2$ en el error. En particular queda (IncL). Si se recorre un rango diádico de pasos, la excepción para todos los pasos menores o iguales que $\delta$ se suma geométricamente.

**KG2 directo.** El paso diádico de [G, 2715](../../../notas/G/OSBD_RepQ_mejora_polinomica.md) coincide con 61, 54–65. A ese paso la norma $p$ del error con piso en cada compacto es a lo sumo $C_p T^{-1/40}$ por el módulo anterior y convexidad de la interpolación. Frente al crudo con valor $-\infty$ se concluye sólo en probabilidad. La distancia conjunta entre ambas interpolaciones se anula en probabilidad en $C_{\rm loc}$ por §2 y agotamiento. Por tanto los dos límites en el mismo acoplamiento coinciden casi seguramente. Es posible adjuntar cualquier otra variable para la cual exista el límite conjunto con la semilla, sin postular convergencia de un ambiente suplementario no definido.

Por [26, 70–88](../prueba/26_cuatro.md) pasan al límite estacionariedad, independencia en intervalos deterministas de interiores disjuntos y composición simultánea. La independencia se comprueba primero sobre listas finitas de crudos. La composición usa el campo $H$ antes de poner el piso y el descuento lineal de los dos tramos con pesos en puntas exteriores. Para $H^\circ$ basta la igualdad de límites. En general la composición exacta de $H^\circ$ a tiempo finito es falsa. Por ejemplo, con una única marca en la fila inicial antes del corte, una única marca en la fila siguiente después y ninguna otra en esas dos filas, el premio completo hasta la fila siguiente vale dos. La segunda mitad desde la primera fila no admite nacimiento y la primera mitad no llega a la segunda fila. No existe concatenación de dos nacimientos.

Para (ColL), [G, 2725–2750](../../../notas/G/OSBD_RepQ_mejora_polinomica.md) y N188, 45–54, fijo $D\ge1$, $m\ne0$ entero y $m\le y-x\le m+1$. Tomo celdas temporales cerradas de lado $(1+|m|)^{-1}$ y un representante admisible $(a_*,d_*)$ en cada intersección no vacía, con $d-a\ge1/D$ y $|a|,|d|\le D$. Entonces $q_*=m/(d_*-a_*)$ es de módulo comparable a $|m|$ y $|y-x-q_*(d-a)|\le1+2D$. Para $v'(r_*)=c+q_*R/T$ y $l=\lfloor Rq_* a_*\rfloor$,
$$
 \lfloor v'(r_*)Ta+R(x-q_*a+l/R)\rfloor=i+l,
$$
y análogamente para $j+l$. Queda acotada la primera coordenada transformada si $|x|\le D$, luego la segunda por el control de la diferencia. Si $|y|\le D$ se toma $d_*$ en $l$. La traslación entera se hace en ley para cada celda. El cambio de centro con $\Delta=r_*-r$ es
$$
 \frac{T(d-a)[v(r_*)-v(r)-\Delta v'(r_*)]
   -\Delta[j-i-T(d-a)v'(r_*)]}B
 \le-\frac{\kappa T\Delta^2}{2DB}+C_D |\Delta|R/B
 \le-b_Dm^2+C_D'|m|,
$$
pues $|\Delta|\asymp_D |m|R/T$ y $R^2=TB$. Primero se pasa al límite en $T$ por cada $m$ y celda fijos. Por Portmanteau para superación estricta del umbral $-b_Dm^2/2$, aproximación en esa caja y Markov en la caja trasladada, el costo para $|m|$ grande es $\le C_{D,p}|m|^{-2p}$. La constante es común tras ese límite. La suma en $O_D((1+|m|)^2)$ celdas converge para $p>3/2$. Borel–Cantelli y $D$ enteros dan (ColL) con constante por ejemplo $b_D/8$ porque $|y-x|\le 2|m|$. Con unidades $B'=a_TB,R'=b_TR$ se usan $q_*R'/T$, $l=\lfloor R'q_*a_*\rfloor$ o su variante, y $(R')^2/(TB')=b_T^2/a_T$ queda entre constantes positivas.

**Las entradas exactas de N011, 13–36.** La desigualdad de tangencia (1) se deduce integrando la inversa de $v'$ de [06, 198–204](../prueba/06_velocidad.md), con secantes inversas entre $1/\Gamma$ y $1/\kappa$. Para la (2) aplico [25, 39–45](../prueba/25_excesos.md) a $T=w$, $t=w/m\ge1$, celda determinista terminal de la fila dada. El máximo de origen libre tiene precisamente el precio $X=W_w^j(z)-wv(z)$. El descuento es no negativo. Escribiendo $A=B_{w/m}(z)/w^{1/3}\le C'm^{-1/3}$ en el reloj propio, escojo $m$ entero fijo con $A\le d/2$ uniformemente. Así
$$
 \mathbb E e^{X/w^{1/3}}
 \le e^{AC_0m}\left(1+C A e^{-dm}\int_0^\infty e^{-(d-A)u}\,du\right)\le C'' .
$$
Para (3), con $k/w$ interior en la imagen del compacto ampliado, elijo $v'(z)=k/w$ y la pareja $(0,k)$ de (Puente-E), 61, 37–48. Se controla incluso el valor absoluto de $H^+(w,k)-wG(k/w)$ en norma $q$ por $C_q w^{1/3}$. La dirección exacta evita un error de centrado. Esto justifica N188, 58–65 sin invocar la deducción de (2) por presión ni [F, (Pu)] para (3).

**Comprobaciones de los estimados intermedios de [G].** Para $c_0T^{9/10}\le w\le \tau_1T$ en [G, 2688–2694](../../../notas/G/OSBD_RepQ_mejora_polinomica.md), las unidades son $w^{1/3},w^{2/3}$. En (Todos) y (SupTodos), G, 190–200 y 236–242, se inclina a la velocidad entre los representantes. El precio correspondiente pertenece a la ampliación para $T$ grande según $J$. Todos los pares están en la misma caja de (Puente-E) de radio dependiente sólo del diámetro relativo, y el defecto de tangencia es $O(w^{1/3})$ por (1) de N011. Esto da constantes independientes de $J$ y acceso salvo $Ce^{-dw}$. Para (LinV), G, 278–285, el exceso en toda la ventana a precio $z$ se controla por (Celda) de 22, 57–64, con origen libre. Para el déficit elegir el origen central trasladado por $-\lfloor v'(z)w\rfloor$, aplicar (Puente-E) y, en el fallo exponencial, usar $W_w^j(z)\ge0$. Para (LocBl) de G, 347–359, en esta escala basta la última afirmación de 23, 72 en el marco inclinado, también para los empates.

En G, 2702, con $u=\delta T$ y $h=\delta^{-3/4}R/T\le T^{-31/120}$, se tiene $uh=\delta^{1/4}R$, $uh^2=\delta^{-1/2}B$. Se admite $h$ en la ampliación. Para (Lej), G, 296–302, la diferencia de premios lineales contra $r$ obliga al desplazamiento con signo por la tangencia inferior, pues las fluctuaciones en las $O_D(\delta^{-2/3})$ ventanas cuestan a escala $uh^2$ la razón $\delta^{5/6}$. Para (CerM), G, 304–327, con $K$ de tangencia superior, tomar el paso de precio $e\vartheta h$, $e=\operatorname{sgn}(m-cu)$, $K\vartheta\le\kappa_0/16$ y $\kappa_0=\kappa/2$ de tangencia inferior. Al violar $|m-cu|\le\kappa_0uh/4$, la pérdida tras el resto y la reserva de un cuarto en el tramo anterior es al menos $\vartheta\kappa_0 uh^2/8$, mayor que tres errores $\epsilon uh^2$ para $\epsilon$ pequeño. La serie de costos del tramo anterior es $\sum_{n\ge0} C_p(\delta^{-1/2}+n\delta^{-3/4})^{-p}=O_p(\delta^{p/2})$ para $p>1$. En los comparadores el costo de exceder $\delta^{1/4}B$ en la última losa es $\le C_p\delta^{p/12-2/3}$, suficiente al aumentar $p$. El nacimiento antes del corte se garantiza por §2. Los conectores de G, 2717 se cubren por el cálculo de N011, 138–154 con (3), pues $T^{4-Q/120}$ tiende a cero para $Q>480$. Estos controles explican el alcance de la especialización. Quedan fuera de este dictamen las otras escalas de (EscL) y la condición adicional de aleatoriedad de G §14.4.

## 4. Candidata independiente. Costo uniforme logarítmico antes de (CU)

En un rectángulo físico determinista de diámetro temporal y espacial $\le AT$ considero todas las consultas de duración $w\ge bT$ con dirección física $(j-i)/w$ en un intervalo fijo $[c_1,c_2]\Subset(0,1)$, admitiendo ambas caras. Escribo
$$
 D_T=\sup\{H^+-(H^\circ)^+\}.
$$
Con supremo cero en el caso vacío, propongo para $x\ge0$ y $T$ grande,
$$
 \mathbb P\{D_T>x\}\le C(1+T)^2e^{-dx},\qquad
 \|D_T\|_p\le C_p\log(2+T).
 \tag{N}
$$
Para una sola consulta determinista el prefactor $(1+T)^2$ se suprime. Con ambos premios crudos se añade a la cota de probabilidad el costo $Ce^{-dT}$ del fallo de acceso. La ley es de relojes ordinarios. El rectángulo abarca incluso todos los marcos de N188 a precios de un compacto común, si sus traslaciones caben simultáneamente. No se necesita ningún módulo de escala propia para esta propuesta.

**Orígenes a tolerancia macroscópica.** Fijo dos velocidades $c_-<c_1<c_2<c_+$ estrictamente interiores y sus precios $z_\pm=-G'(c_\pm)$ por 06, 198–204. En el ambiente que se vaya a usar tomo una evolución estacionaria de cada precio, iniciada en un tiempo determinista anterior al rectángulo e independiente de los relojes posteriores, por [03, 18–28, 67](../prueba/03_equilibrio.md). Cada una comparte los relojes con los caminos de interés. Para cualquier $\nu>0$ fijo pequeño y $z=z_\pm$, hacia una fila fija $l$ en un intervalo determinista de longitud $u$, todo ganador con entrada de equilibrio cumple
$$
 |m-v'(z)u|\le\nu u
 \quad\text{salvo probabilidad }Ce^{-du}.
 \tag{A}
$$
Aquí $m$ es el desplazamiento. [07, 103–108](../prueba/07_encaje.md) sólo enuncia un error estirado, suficiente para la segunda cota de (N). Para verificar la potencia exponencial de (A), por el cono se restringe $m\le3u$ y, para cada $\epsilon>0$ fijo, [07, 46–52 y 82–92](../prueba/07_encaje.md) da simultáneamente
$$
 |h_{l-m}(0)-h_l(0)-zm|\le \epsilon u,\quad 0\le m\le3u ,
$$
salvo $Ce^{-du}$, escribiendo cero para el comienzo. En (Laterales) se elige primero $\delta$ fijo con $|z_0^\pm-z|\le\epsilon/6$ por continuidad de la inversa, luego $x=\epsilon u/2$ y se unen $O(u)$ índices. Para $m=0$ la diferencia se anula. Con $m_0=\lfloor v'(z)u\rfloor$, la primera parte de [01, 41–51](../prueba/01_modelo.md) da un candidato de premio con entrada, por encima de $h_l(0)$, al menos $uv(z)-3\epsilon u$ con el mismo tipo de excepción. Se usó continuidad de $G$ y $G(v'(z))+zv'(z)=v(z)$.

Para cada signo $e=\pm1$ escojo $\alpha>0$ pequeño fijo con
$$
 v(z+e\alpha)-v(z)-e\alpha v'(z)\le\alpha\nu/2
$$
por diferenciabilidad. En $e(m-v'(z)u)>\nu u$ el valor con entrada menos $h_l(0)$ no excede
$$
 W_u^l(z+e\alpha)-e\alpha m+\epsilon u
 \le uv(z)-\alpha\nu u/2+2\epsilon u
$$
salvo $Ce^{-du}$ por la otra parte de (Forma), 01, 45 y 78–83. Basta $\epsilon<\alpha\nu/10$. Esto prueba (A) para todos los empates. Para evitar dependencia del orden de elección, fijar primero $\nu,\alpha$ y sólo después $\epsilon,\delta$.

Para cubrir tiempos reales traslado el rectángulo a coordenadas acotadas por $C_AT$. Impongo (A) en todos los subintervalos de extremos enteros y duración $\ge bT/2$ hacia cada fila de una ampliación de tamaño $O_A(T)$ y en los dos precios. Impongo también que en cada intervalo entre enteros consecutivos el alcance hacia atrás desde cualquiera de esas filas sea $\le\nu T$. Son $O_A(T^3)$ ensayos y el fallo total es $\le Ce^{-dT}$. La ampliación puede tomarse con margen $(4A+10)T$ a cada lado.

En un intervalo real $[a,d]$ corto cualquier óptima de equilibrio en $\lceil a\rceil,\lfloor d\rfloor$. En la última fracción su desplazamiento es $\le\nu T$, prolongando en la fila terminal hasta el entero superior para aplicar el cono. El segmento central es óptimo con la entrada de equilibrio de su propio corte por (Caminos), 01, 17–22. Su desplazamiento es $\le (1+\nu)AT$ por (A), de modo que la fila alcanzada en $\lceil a\rceil$ queda en la ampliación. La primera fracción también avanza $\le\nu T$ por el cono, prolongando hacia el pasado en su fila inicial. Por tanto el error total respecto de $v'(z)(d-a)$ es $\le \nu(A+2)T+2$. Al elegir $\nu$ suficientemente pequeño frente a $b\min(c_1-c_-,c_+-c_2)$, los orígenes hacia cualquiera de las dos filas consecutivas de llegada estarán estrictamente a lados opuestos de la fila inicial de la consulta. La holgura absorbe una fila adicional. Las fechas enteras carecen de marcas casi seguramente y la discusión admite ambas caras en los extremos exteriores.

**El cruce.** Sea $F(l)$ el premio hasta $l$ desde una misma semilla en $k$, con nacimiento obligatorio, para $l$ y $l-1$ accesibles. Tomo $(l-k)/w\in[c_1,c_2]$ y $d$ el tiempo final en este ambiente. En el evento anterior,
$$
 \eta_l^{z_-}(d)\le F(l-1)-F(l)\le\eta_l^{z_+}(d).
 \tag{B}
$$
Para la cota superior, el ganador del equilibrio $z_+$ hasta $l$ parte estrictamente a la izquierda de $k$. Hasta el primer anillo admisible en $k$ no puede haber entrado allí, y justo después está en $k$ o a su izquierda. Se cruza con el camino de nacimiento hacia $l-1$ y se intercambian colas conservando el nacimiento. Por tanto $h_l^{z_+}(d)+F(l-1)\le h_{l-1}^{z_+}(d)+F(l)$. Para la cota inferior el ganador de $z_-$ hacia $l-1$ parte estrictamente a la derecha y se cruza con la semilla hacia $l$. Da $h_{l-1}^{z_-}(d)+F(l)\le h_l^{z_-}(d)+F(l-1)$. La prueba funciona igualmente para la semilla ordinaria, omitiendo la espera natal.

Ahora reflejo filas y tiempos. En la inversión de listas de C, 1232–1244 se invierten también las caras. Por ejemplo $(a,d]$ se refleja en $[-d,-a)$, con el estado de equilibrio correspondiente a cada cara. Al conservar exactamente las marcas permitidas, las igualdades valen para **todas** las consultas, sin aplicar una afirmación de tiempos deterministas a un tiempo elegido en los relojes. Para $k=-j$, $l=-i$, $F$ natal en los relojes reflejados, se tiene $H^\circ=F(l)$ y $H=\max(F(l),F(l-1))$. Se usan ahí las dos clases de primera fila cobrada, $i$ o $i+1$. Los dos accesos reflejados simultáneos fallan con costo $\le Ce^{-dT}$ por la malla interior de §2 aplicada con margen de una fila. En el éxito,
$$
 (\eta_{-i}^{z_-})^+\le H-H^\circ
       =(F(l-1)-F(l))^+\le(\eta_{-i}^{z_+})^+ ,
 \tag{C}
$$
con gradientes en la fecha reflejada del inicio original. Los equilibrios se construyen en los relojes ya reflejados. No se invierte la dinámica de un equilibrio.

**Todas las fechas.** Cada gradiente cambia sólo en las marcas de sus dos filas. El máximo en ambas caras de todo un intervalo se lee en los valores previos a esas marcas y en el extremo final determinista. Por [01, 113–119](../prueba/01_modelo.md), al evaluar antes de una marca, la inserción no cambia el integrando. Por estacionariedad y (Gradiente) de 07, 88–92, el costo de exceder $x$ es $\le C(1+2AT)e^{-dx}$ por fila y $\le C(1+T)^2e^{-dx}$ en total. Para un solo punto determinista basta la marginal ordinaria. Sumando los fallos de geometría y acceso queda el primer miembro de (N) acotado por ese costo más $Ce^{-d'T}$. Para $x\le C_0T$ se absorbe el último término reduciendo el exponente. Para $x>C_0T$ con $C_0$ grande, (Palabras) en todo el intervalo prolongado, con $O(T)$ filas finales o sólo una a consulta fija, da directamente la cola exponencial pues $D_T\le\sup H^+$. Integrando desde un múltiplo grande de $\log(2+T)$ se obtiene (N). En particular la consulta fija tiene momento exponencial a parámetro positivo uniforme.

## 5. Candidata de optimalidad y un extremo falso

En una ventana de N188 con $s<t,y$ fijos y $x$ recorriendo un intervalo de longitud positiva hay $N\ge dR_T\ge d' T^{2\theta}$ filas $l=-i$ en una sublista de pares disjuntos $\{l-1,l\}$. Todas las direcciones físicas están en un compacto interior común para $T$ grande. Sea $K=\lfloor(\theta/2)\log T\rfloor$. En el instante ubicado $2K$ unidades antes del final reflejado, en el equilibrio $z_-$ de §4 al menos la mitad de esas filas tiene $\eta_l\ge-K$ salvo probabilidad $Ce^{-dK}$ por (Gradiente) y Markov para la cantidad de malas. No se necesita independencia espacial. En las filas buenas pido en las últimas $2K$ unidades que $l$ no suene y $l-1$ suene al menos $2K$ veces. Condicionalmente al pasado de ese corte, estas pruebas son independientes y cada una tiene probabilidad $\ge c e^{-2K}$, pues $\mathbb P(\mathrm{Pois}(2K)\ge2K)$ se mantiene separada de cero por el límite normal. En el éxito la altura de $l$ se conserva y la de $l-1$ aumenta al menos $2K$. El gradiente final es $\ge K$. Así por (C)
$$
 \mathbb P\{D_T<K\}\le Ce^{-dT}+Ce^{-dK}+\exp(-c N e^{-2K})=o(1).
$$
La última exponencial tiende a cero porque $N e^{-2K}\ge d'T^\theta$. Se resta el fallo de (C) sin condicionar los ensayos en esa comparación. En estas ventanas el orden de la norma de $D_T$ es exactamente $\log T$. Para una sola pareja y cualquier entero $K$ grande con $2K\le bT$ el mismo ensayo da probabilidad $\ge c e^{-2K}-Ce^{-dT}$ de costo al menos $K$, pues se empieza con $\eta_l\ge-K$ con probabilidad al menos un medio. En particular el umbral $C\log T$ con $C$ fijo no admite fallo de **todas** las potencias. Sí se obtiene $C_m\log T$ para fallo $O(T^{-m})$, o $\log^2(2+T)$ para todas ellas.

La misma construcción en relojes directos, con semilla ordinaria, $s,t,x$ fijos y $y$ en un intervalo, usa la cota inferior de (B). Con probabilidad tendiente a uno algún incremento entre filas finales vecinas tiene módulo corregido al menos $K-|r|$. Se pueden representar esas filas a distancia espacial arbitrariamente pequeña en posiciones reales a lados de un salto del piso. Bajo (CU), con $\lambda=T^{-1}$, esto refuta la extensión de S37 a $\theta=\gamma=1/3$ en escala cúbica, que exigiría un costo físico acotado. También excluye el extremo $\eta=1/3$ en (1) de N188 para la norma simultánea en la primera ventana. No refuta ningún exponente estrictamente inferior de los enunciados auditados.

## 6. Inventario

Fechas de modificación local en Santiago de Chile, UTC−03. SHA-256 recalculados contra el inventario de la auditoría.

| Clave | Archivo | Modificación | SHA-256 |
|---|---|---|---|
| V414 | [OSBD_covarianzas_KPZ.md](../../../notas/C/OSBD_covarianzas_KPZ.md) | 2026-12-12 18:36:08 | `980be04acc11db79b873b09a0f80d79cddef8b4aab91db2c67f026eabeec851a` |
| V418 | [OSBD_RepQ_mejora_polinomica.md](../../../notas/G/OSBD_RepQ_mejora_polinomica.md) | 2026-12-12 18:36:08 | `4c3522746b7ad563c730bf0e3bb303b169d20a1a81d6444fb2e99cd5bd708079` |
| N017 | [01_modelo.md](../prueba/01_modelo.md) | 2026-12-14 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N019 | [03_equilibrio.md](../prueba/03_equilibrio.md) | 2026-12-14 18:43:54 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| N173 | [06_velocidad.md](../prueba/06_velocidad.md) | 2026-12-14 23:10:56 | `965f6e6cf985d7514776d2af7f53c957455f964d7be8af33efec848c178861a9` |
| N031 | [07_encaje.md](../prueba/07_encaje.md) | 2026-12-14 18:56:41 | `2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854` |
| N055 | [16_difusivo.md](../prueba/16_difusivo.md) | 2026-12-14 19:30:53 | `035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149` |
| N068 | [22_escalas.md](../prueba/22_escalas.md) | 2026-12-14 20:46:50 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| N076 | [23_puentes.md](../prueba/23_puentes.md) | 2026-12-14 20:56:07 | `adf0a143f3460292679926aa96087ac66b82ee9a2b2c373d09bd5c74d8373099` |
| N071 | [24_tramos.md](../prueba/24_tramos.md) | 2026-12-14 20:50:43 | `8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a` |
| N078 | [25_excesos.md](../prueba/25_excesos.md) | 2026-12-14 20:56:08 | `4ef92aba93c3821ebfec5ea82c83b0ddfc8debb411e4820a6a09f583c663d2bb` |
| N181 | [26_cuatro.md](../prueba/26_cuatro.md) | 2026-12-14 23:35:59 | `e0820c710d43634e6716f08f8dbe462d9742ec22f23a66d3beee89ce21dda3e8` |
| N151 | [55_cocientes.md](../prueba/55_cocientes.md) | 2026-12-14 22:39:09 | `a8f92a16dba8caee42d7d4629ae1239ca6a86ca81926f204ae2b770227809359` |
| N168 | [61_conversion.md](../prueba/61_conversion.md) | 2026-12-14 23:02:18 | `82b19268d97219296e35220523af13fb37c6a93881bbe5490c27785c69b54761` |
| N081 | [modulo.md](../alternativas/modulo.md) | 2026-12-14 20:59:17 | `c84d3480b8f369f77991bcd5710a8830f14d9768f52aefefb0b312e0a14016ca` |
| N011 | [compacidad.md](../lecturas/compacidad.md) | 2026-12-14 18:22:35 | `61580b5457ffcc7d4cc72775e90946e1eeb37a5f4956b8f27180b6ea50143d80` |
| N178 | [integral_escala.md](../lecturas/integral_escala.md) | 2026-12-14 23:30:17 | `3f0b6dc261529a5dcafc06be0503af1c70a7ece15525dbe17a6ac5ccc16ede9b` |
| N188 | [nacimiento.md](../alternativas/nacimiento.md) | 2026-12-14 23:45:06 | `9e37366b4ab6a32586198f017758ba0eac1ceab1dcd3598cb8aac589e8a63445` |
