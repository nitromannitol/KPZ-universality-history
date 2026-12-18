# Revisión independiente de [115] · Arranque afín y apoyo físico

**13 de diciembre de 2026. Dictamen favorable con las entradas declaradas.** Verifiqué la nueva interfaz de [115](115_arranque_directo_y_pendiente_de_apoyo.md) con [23](23_jerarquia_afin.md) y [24](24_iteracion_afin.md), y rehice el paso de (1) a (2)–(6). El cambio a $P=8/3$ exige aplicar las demostraciones de esas dos notas con ese valor, como se hace en [115, §2]. Sus enunciados originales empiezan en $P=3$. No encontré un uso del mínimo tres que sobreviva a las verificaciones siguientes. Tomo aquí las estimaciones citadas como insumos, con sus cuantificadores. Este dictamen distingue la validez de la reducción de la verificación interna de esos insumos.

## 1. Primera jerarquía

Fijos compactos ampliables, grado y potencia de excepción, [06, §3] da la estimación simultánea de $D_{\rm total}$ en altura polinómica arbitraria. La limitación estricta $Y<8/3$ de la inducción de [02] se usa en [06] **antes** de extender el rango por partición. Para $1\le h\le R=2^{\lfloor (8/3)\log_2\ell\rfloor}$ se tiene
$$
 h\ell^{-11/6}=\sqrt{q_h}\sqrt h\,\ell^{-4/3}\le\sqrt{q_h}.
$$
Con $v_2=\kappa/\lambda-b_P/\lambda^{3/2}$, [114, §1], vale $0\le v_2\le C/\ell$ para $\ell$ grande. Además $p'=-\lambda^{-1/2}(1+\sqrt\lambda)^{-3}$, $v_2'-\kappa p'=O(\ell^{-5/2})$, $v_2''=O(\ell^{-3})$. El resto de Taylor multiplicado por $\ell$ queda acotado por $C(x^2+\ell^{-1/2}|x|)$, $x=(\mu-\lambda)/\ell$. Esto da (A) y (D) de [22] hasta $H_*=R$ con toda pérdida. Allí $Y\ge3$ es un exponente de la **cota superior** $H_*\le\ell^Y$. Puede usarse $Y=3$.

En [23, §§2–4] verifiqué los puntos siguientes.

* Para la precisión requerida se elige primero una pérdida intermedia pequeña, luego $\delta$ suficientemente pequeño para [21] y $r=2^{\lceil(1+\delta)\log_2\ell\rceil}$. Divide $R$ y $\ell^{1+c}\le r\le\ell^{3/2}$ con $c>0$. En [10, §3] el redondeo diádico mantiene $M\asymp r$, los márgenes y las dos desigualdades de potencias con holgura. Se fija el mismo radio y tope de [20, §3] en la hoja y en la suma, para el telescopado exacto. Se usa [10, (11)] con el tope de [10, (7)] de exponente $\delta$. Ello conserva los usos de [06, §§1–2] y de (SP) en [10]. El único dato tomado directamente de [06, (3)] para arrancar es el de visitas completas.
* Para $2r\le h\le R$ la altura del padre es suficiente en [22, §4]. El incremento completo es independiente de la referencia por aditividad. [22, (6), (8)] requieren (D) sólo hasta $h$, incluso si la madre es mucho más alta. Se puede elegir $\theta$ menor que $\delta$ y tan pequeño como requiera la pérdida de media. En una banda de $9h$ la primera media se evalúa en vértices deterministas de los recortes, antes de (TRm). La regla acotada lee $3h$ filas y, en falta de marca para leer el corte, se aplica el convenio local de [15, §2]. El tope no actúa en la madre elegida en el evento simultáneo. Esta distinción evita aplicar una esperanza puntual después de la elección de extremos.
* En [23, (6)], para $h>r$ se tiene $g_h h^{1/3}/q_h=\ell^{-1/2}$ y $g_hL_h/q_h=\ell^\delta B_h/s_h\lesssim\ell^\delta$. En la hoja son respectivamente $O(\ell^{-1/2+\delta/3})$ y $O(\ell^{2\delta-5/6})$. Se conserva $0<g_h\le L_h\lesssim\ell^{2\delta}B_h$.
* En $M_0=\lceil\ell^{120}\rceil$, los márgenes $M_0/5$ de los bloques dejan márgenes de proporción fija en las bandas de $9h$. El retardo $\lfloor M_0/20\rfloor$ satisface ambos límites de [12, (2)]. Con test uno, para la regla de costo con tope $\ell^{10}$ y pérdida $\ell$ se paga $O(\ell^{11+8/9-40})=o(\ell^{-26})$. El promedio de las partes lineales en la tira macroscópica es a lo sumo $Kq_R M_0^{-1/3}$ por [08, (2)], donde $K$ admite polilogaritmos. Los restos por bloque se absorben con [22, (3)]. Esto acredita [23, (2)] sin (D) en $M_0$.
* En [23, (7)] el aporte de [21, (3)] en unidades multiplicadas por $\ell$ es $\le\ell^{-29}$. El de los puntajes es como máximo $C_\alpha K\ell^{\alpha-40-1/2+\delta/3}$. La elección de precisión en [12, (3)] precede al horizonte y puede cubrir [13, §1] en todas las ventanas de la aplicación. El módulo lineal de esos puntajes cuesta $C_\alpha K\ell^{\alpha+\delta/3-1/2}|x|$ más un residuo despreciable. Con [21, (8)] da (A) para la misma función $v_R$ de [15, (1)], independiente de $\delta$ y de los horizontes auxiliares.
* Para $u=nR\le\ell^6$ el margen $R$ da las lecturas de $3h$ filas a todo nivel. [21, (2)] se aplica a $u$ sin cota de visitas en la madre. En [13, (1)] se tiene $(u/h)^{2/3}g_h\lesssim\ell^{\delta/3}q_u/s_u$ y $q_u/s_u\le\sqrt{q_u}$ porque $u^{1/6}/\ell\le1$. El error de [23, (7)] cuesta $q_u\ell^{-22}\le\ell^{-17}$. Al transferir la cota inicial a $v_R$ se usa $q_h/\sqrt{q_R}\le\sqrt{q_h}$ para $h\le R$. En la partición del signo superior los bordes, incluidas las piezas irregulares, son de tamaños entre $R/3$ y $R$. Puede quedar vacía la tira interior. Con las duraciones reales de todas las piezas la suma lineal se anula.

En estas verificaciones de [23] no se ha necesitado el arranque excepcional de [16]. Las definiciones y el árbol de [15]–[16] que se reutilizan son deterministas o corresponden a la media truncada, sin invocar su comparación previa.

## 2. Subida de $8/3$ a $7/2$

Ahora $Y=7/2$ y $1+P/3-Y/2=5/36$. En los padres de [24, §2], $H\gtrsim R$ da $q_H/s_H=H^{2/3}\ell^{-3/2}\gtrsim\ell^{5/18}$. Absorbe el uno de [22, (7)]. La suma por generación dividida por $B_M$ está acotada por $C\ell^{3\eta+Y/2-1-P/3}=C\ell^{3\eta-5/36}$, lo cual deja margen para el logaritmo de la profundidad. La estimación de tiras y las hojas parciales a alturas $\le R$ admiten pérdidas arbitrarias. Se recupera así la media con pérdida arbitraria en raíces deterministas hasta $H_0$, incluso cuando (D) por encima de $R$ sólo tiene pérdida fija $\eta$. En [24, (6)] se emplea la rama correspondiente al tamaño de cada recorte con la misma referencia $\tau$.

Para $H>H_0\ge R$, $L=cH\ell^{-5\delta}\ge\ell^2$ con el nuevo $\delta<\eta/100$ de [24]. Verifiqué los márgenes de la localización
$$
 \begin{split}
 q_H\rho(KL^{-1/3})&\lesssim K'\ell^{10\delta/3}B_H,\qquad
 q_H\ell^{-5/2}\le B_H,\\
 b'/s_L&\lesssim\ell^{\eta+8\delta+5\delta/3+Y/6-1}=o(1).
 \end{split}
$$
El segundo término en la primera línea es el que se usa tras Young. Las hojas cuestan $O(\ell^{\eta-\delta}B_H)$ y la media total truncada cuesta $O(K\ell^{\alpha+10\delta/3+\delta/2}B_H)$, ambas potencias estrictamente inferiores a $\eta$. Los máximos en celdas se definen con la raíz redondeada y el nodo deterministas. En cada generación son independientes por filas antes de elegir el testigo. La cola de [24, §4] admite la unión polinómica. La iteración finita para una pérdida prescrita y luego para toda pérdida conserva (A) y (D) para el mismo $v_R$. Esto proporciona ambas entradas en $P_0=3$ por la rama ordinaria. La sucesión de [24, §5] alcanza cualquier $Y<6$ fijado, sin requerir uniformidad cuando $Y$ tiende a seis.

## 3. Paso al apoyo sin derivar una cota de error

Tomo ahora directamente [115, (1)]. Para $m=\lfloor\ell^{6-\delta}\rfloor$, $0<\delta<1$, la estimación en la caja determinista de duración $m\lambda$ coincide, tras la reflexión conjunta de filas y tiempo si se necesita, con la pérdida bajo [67, §1] en el acierto. El piso cero en $K_m^0$ permite pagar el fallo por Cauchy–Schwarz. El total de marcas tiene norma $L^2$ de orden $m^2\ell$ y $m v_0\le Cm/\ell$. La potencia $A$ puede fijarse para absorber todo este error después de dividir por $m$. Por [67, (1)] con la ampliación explícita [72, (1)] a $\gamma=1/2-\alpha$,
$$
 \frac{\ell^\alpha B_m}{m}\asymp\ell^{-7/2+\delta/2+\alpha},
 \qquad
 \frac{s_m\ell^{-\gamma}}m\asymp\ell^{-4+2\delta/3+\alpha}.
$$
La segunda potencia es menor en $1/2-\delta/6$. Esto da (3) como estimación determinista uniforme por uniformidad de las medias. Para la afirmación de tamaño en (1) con $v$ físico, $v\ge0$ resulta de $K_m^0\le L_m$ pasando a las formas con pendiente fija, [56, (2)] y [67, (2)]. La cota superior $C/\ell$ resulta de (3).

En las dos pendientes se usa una misma elección de $v_0$ para $\alpha,\delta$ fijos. Basta $\alpha+\delta/2<\epsilon$ para (4). En el incremento $t=\ell^{-1}$ se tiene $x=\ell^{-2}$ y $\ell t=1$. Luego el cociente de $v$ difiere de $d$ en $O_\epsilon(\ell^{-5/2+\epsilon})$. La identidad
$$
 v(\lambda+t)-v(\lambda)-\big(1+\lambda^{-1/2}-b_\lambda\big)t
 =g(\lambda)+b_\lambda t-g(\lambda+t)
       -\frac{(\sqrt{\lambda+t}-\sqrt\lambda)^2}{\sqrt\lambda}
$$
fija el signo. El cuadrado dividido por $\sqrt\lambda$ es $O(\ell^{-7/2})$ y el residuo aditivo interior de [64, (2)] con $H=3$ es $O(\ell^{-11/2})$. Por [72, (1)] se paga $O(\ell^{-3+\alpha})$ tras dividir por $t$. El término principal de $b_\lambda$ es por tanto $1+\lambda^{-1/2}+\kappa\lambda^{-2}$. Todos los apoyos quedan cubiertos. La integración de (2) usa la continuidad absoluta local de $g$ por concavidad y su derivada casi por doquier, con $|d'|\le C\ell^{-3}$ en el compacto ampliado. Así se obtiene (5) con cualquier apoyo inicial, incluso en un punto de no diferenciabilidad.

## 4. Extremos elegidos según los relojes

Hasta $m$, $h\ell^{-7/2+\delta/2}\le\sqrt{q_h}$ y $B_h/s_h=\ell^{-1/2}h^{-1/3}+h^{1/6}/\ell\le2$. Después de $m$, $s_h/B_h\le\ell h^{-1/6}\lesssim\ell^{\delta/6}$. [74, (3)] es simultánea en las dos leyes puras por intersección de eventos en los mismos relojes. La resta usa el centro $h(a-g)$ en la duración real. Con la elección anterior de pérdidas resulta la cota con el mínimo. Una sola reflexión de la ventana completa traslada una convención de orientación a la otra sin seleccionar una reflexión aleatoria por caja.

Fíjese de antemano la constante de los desplazamientos $O(\log(2+\ell))$ y amplíense la ventana y el compacto por factores fijos. Para el intervalo efectivo del libre se usa primero su propio defecto con visitas completas y extremos cerrados. La finitud local permite aproximar puntas desde los lados sin marcas si hace falta. Cambiar los lados del libre cuesta a lo sumo dos marcas. Por (2) integrada, $h|v(\lambda')-v(\lambda)|\le C\ell^{-2}\log(2+\ell)$ al cambiar de duración en ese rango. Para los demás intervalos con las mismas columnas se pone un exterior cerrado y un interior abierto comunes. Sus diferencias de puntas son logarítmicas incluso incluyendo los redondeos. [59, (4)] y [61, (1)] encierran simultáneamente todas las visitas y alturas crudas entre el máximo de sufijos exterior y las visitas interiores, finitas en el evento y a distancia logarítmica. Esto cubre desplazamientos distintos para libre, visitas y perfil, sin acotar el peso libre ganado en una extensión temporal por un conteo uniforme falso. El supremo en perfiles queda controlado por los dos extremos del orden. Ningún paso requiere condicionar la ley de una caja a la selección de sus puntas.

**Alcance.** El control de (6) es simultáneo con fallo de toda potencia prefijada y con las mismas columnas al variar las puntas temporales. En $h\gtrsim\ell^6$ su escala permitida alcanza $s_h$ con pérdida arbitraria. La identificación (2) del apoyo sólo usa (1) a alturas estrictamente subcríticas y los insumos de comparación de leyes.
