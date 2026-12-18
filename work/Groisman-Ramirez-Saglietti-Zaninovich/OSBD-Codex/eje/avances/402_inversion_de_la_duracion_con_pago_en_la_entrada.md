# Inversión de la duración con pago en la entrada

**15 de diciembre de 2026. Objetivo A.** Extendemos la cota de [391] para grupos grandes al marco de [340, §4]. El tamaño del cargo real puede superar el parámetro de altura $d$ de la malla y la altura de la banda libre puede superar $\ell^{6/5}$. Esto permite usarla después de retirar una punta y aumentar el ancho de la banda.

## 1. Resultado

Usamos la raíz de [340, §4] de $M$ filas de Poisson ordinarias independientes, duración $M\lambda$ con $\lambda\asymp\ell$, la convención de [117] y los márgenes de [152, §1] y [336, §1] en ambas orientaciones, con las siguientes condiciones de tamaños y topes en lugar de las de esas notas. Los dos grupos $A,J$ son intervalos. Ellos y la frontera $f$ entre ellos son deterministas, con $|A|,|J|\in[H/4,H]$, $\max J-f,f+1-\min A\le C_0 H$ y al menos $m$ filas libres a cada lado de $f$. Pedimos, con exponentes positivos fijos y $M$ de grado fijo,
$$
 \begin{gathered}
     \ell<H\le\min(\ell^3,M\ell^{-c_2}),\qquad
           \ell^{c_1}\le m\le H/4,\qquad q_h=h/\ell,\qquad
                   s_h=\sqrt\ell h^{1/3},\quad w_h=s_h^2,\\
    b=\lceil\ell^\xi(1+\sqrt{q_H})\rceil,\quad
    B=b+\lceil C(1+q_H)\rceil=o(s_M),\\
    \ell^\eta\max(\sqrt\ell,2b)\le\min(d,e)
                         \le\max(d,e)\le s_m\ell^{-\eta},\\
    T_d=b s_H/d^2\le1,\quad T'_e=s_H/e^2,\quad
                U_d=T_d(d/s_m+T_d),\quad U'_e=T'_e(e/s_m+T'_e).
 \end{gathered}
$$
Las alturas $H,m$, los pasos $d,e$ y las mallas son deterministas. Los cargos de $A,J$ se redondean con la pérdida exacta por fila $v(\lambda)$ como en [340], con $C$ suficientemente grande. Con el valor $a$ para $A$ usamos el pago de entrada de [248, §2] y su desplazamiento $g^*$ en la malla izquierda de paso $d^2$. Para la suma simple $S_1$ de [156] con ese desplazamiento y la duración centrada y truncada $\Theta(C_f)$ en $J$ de [156, §5], vale
$$
 \boxed{\begin{aligned}
 \frac{|\mathbb E[S_1\Theta(C_f)]|}{w_H}
 \le C_\epsilon\ell^\epsilon\bigg[
    &\frac{b}{s_m}\big\{(d/s_m)^4+(e/s_m)^4+U_d+U'_e\big\}\\
    &+T_e' q_H(H^{-2/3}+1/s_H)+q_H H^{-1/3}/s_H\bigg] .
 \end{aligned}}                                                     \tag{1}
$$
Los polilogaritmos se fijan con las mismas convenciones de [391]. En particular la ley de (1) es la de la raíz sin condicionar.

## 2. Lecturas en la raíz

Escribimos $C_f=C_*$ y $F=F_f$ para las caras libres, $L=\max(C_*+F)$, $D_i$ para el costo sin centrar de imponer $A$ hasta la frontera $i$ con el extremo indicado, $k=f-m$. Por [340, §4] valen [248, (2)–(3)]. Así en una regularidad de fallo arbitrario,
$$
 \begin{aligned}
   C_i(z)+F_i(z)\ge L-50B &\implies |D_i(z)-a|\le b
                                                   &&(i=k,f),\\
   C_*(z)+F(z)\ge L-20b &\implies g^*(z)=D_f(z)-a .
 \end{aligned}                                                       \tag{2}
$$
El uso de $v(\lambda)$ absorbe el cambio de pendiente por [340, (1)]. La inversión sólo ve en $k$ un pago entero entre cero y $2b$. La función $g^*$ en todo el corredor es invariante en cada fibra buena y constante en cada intervalo de brecha $>2b$ por [248, §3], incluido el uso con diferentes mallas. Esto verifica [338, §1] para el desplazamiento izquierdo.

Para el desplazamiento derecho usamos exactamente $h$ de [336, §2] a parámetro $u\in[0,1]$ fijo, que indica si la duración en $J$ del sufijo canónico desde el corte, centrada y truncada y transformada a $[0,1]$, alcanza $u$. La invariancia al variar el nodo de la cara derecha y la constancia en un intervalo de brecha $>1$ sólo usan [124, §5] con tope uno, en las preguntas por las entradas óptimas a la banda reflejada. No se limita allí $m$ aparte de disponer de los márgenes de la frontera y de la ventana determinista. Se conserva la regla de últimos cruces en el sentido original.

Tomamos $g=g^*$ en $D(\cdot),\Delta,\Phi_h,\Phi_g$ de [336, §3]. La identidad (2) de esa nota es algebraica. Además $D(g)=D_A-a$ por (2) y [248, §3], con $D_A$ el costo en la raíz completa. Los máximos de $\Phi_g$ con perturbación de $F$ de módulo $\le b$ se toman en cortes de déficit libre $\le4b$, de modo que se puede usar la segunda igualdad de (2). Una diferencia estricta de las lecturas fuerza disjunción en las $m$ filas anteriores a $f$ por el intercambio de [126, §2] reflejado. En detalle se eligen dos máximos del lado mayor tras pasar los términos negativos al otro lado. Uno lleva prefijo libre y el otro prefijo con $A$. Si compartieran una marca en la banda, el intercambio de prefijos produciría candidatos para el otro lado con los mismos cortes en $f$, válidos allí por (2). Los déficits de las cadenas originales completadas con las colas libres son $\le 5b$ más el cargo correspondiente. Al pasar por $k$ se puede liberar el tramo del grupo impuesto recuperando al menos $a-b$ por la primera línea de (2), dejando intacta la banda. Así la detección de dos cadenas libres de déficit $\le20b$ disjuntas en la banda se mantiene. Para la variación de $\Phi_h$ y el paso de $D(h)$ al valor de $h$ en el último óptimo se mantiene [336, §3] con la disjunción en las $m$ filas posteriores a $f$.

## 3. Las dos mallas

Verificamos los usos de los márgenes en [336, §§4–5], [349] y [391].

* Para los nodos malos el presupuesto de relevancia es $20b$, separado de $d$ y de $e$. La detección en la cara de la malla usa la brecha duplicada del libre con el mismo $C_k$ o su análogo reflejado. Se conserva el precio $K(d_0/s_m)^4$ por [130, §§1 y 6] con $d_0=d$ o $e$. Allí sólo se pide margen de potencia bajo $s_m$, margen de la banda en la raíz y crecimientos de potencia de paso y altura. Para cruzar esa prueba con la disjunción opuesta de §2 se usa [119, (2)], con la testigo libre en un intervalo de nodo malo, como en [336, §4]. Sale $K(b/s_m)(d_0/s_m)^4$. La cuenta de intervalos relevantes es $\le C_\alpha\ell^\alpha$ para cada $\alpha>0$ salvo fallo arbitrario por [119, (3)]. La condición de nodo bueno cubre el uso de la brecha $>2b$ para la regla de pago y de la brecha $>1$ para el indicador.
* Los selectores de [152, §2] se calculan retirando $\max J-f$ o $f+1-\min A$ filas en las respectivas orientaciones, en ambos casos de orden $H$. La verificación con $b=o(s_m)$ y $H/M\le\ell^{-c_2}$ está en [340, §4]. El selector derecho deja el test medible en los dos exteriores de $A$. Su definición usa los relojes posteriores a $f$ y anteriores a $\min A$, aunque su propiedad de cubrir los nodos necesarios se verifique en el ambiente completo. En cada signo se mantienen las invariancias de §2 al aplicar [125, (4)] con selector. En particular el paso de fijar el exterior de una fibra no exige (2).
* Se aplica [346, (6)] con [338, §1] y la regla de cada cara de §2. Para la derecha basta amplitud uno. Los intervalos de los selectores, al intersectar una suma parcial, dejan segmentos de a lo sumo $2+w_H/d_0^2$ nodos. La cota se aplica a todos antes de seleccionar y se paga la misma cuenta de celdas de [391, §2]. El control de prefijos de cada suma seleccionada es así $C_\alpha\ell^\alpha U_d$ y $C_\alpha\ell^\alpha U'_e$ respectivamente. Para estas aplicaciones [337, §1] usa la frontera interior $f-m$ o la reflejada, $d_0\ge\sqrt\ell\,\ell^\eta$, $d_0\le s_m\ell^{-\eta}$ y la ventana de grado fijo.

Por el telescopado de [336, §4], con el módulo de [349, §3], resultan las dos comparaciones
$$
 \begin{aligned}
   |\mathbb E\Delta-\mathbb E[\widehat S_g D(h)]|
       &\le C_\epsilon\ell^\epsilon (b/s_m)\{(d/s_m)^4+U_d\},\\
   |\mathbb E\Delta-\mathbb E[\widehat S_h D(g)]|
       &\le C_\epsilon\ell^\epsilon (b/s_m)\{(e/s_m)^4+U'_e\}.
 \end{aligned}                                                       \tag{3}
$$
En efecto la variación total de la lectura se acota pagando una constante por intervalo relevante y se exige la disjunción de §2. La constante en la primera orientación sale del rango $[0,1]$, en la segunda de que toda modificación de $F$ tiene módulo $\le1$ y en $\Phi_g$ hay dos máximos. Con las sumas parciales ya controladas se usan [119, (2)] para la disjunción y el precio conjunto para nodo malo. Estos pasos se hacen a parámetro $u$ fijo con constantes y órdenes de fallo uniformes.

## 4. Quitar el producto recíproco

La prueba de [349, (2)] con el indicador derecho sólo usa el movimiento de un nodo en una unidad, la lectura del prefijo original hasta el último corte y su primer encuentro hacia atrás. El número de nodos de déficit dos usa $e$ de potencia positiva y la probabilidad de disjunción se cobra en bandas de longitudes entre $m$ y $f+1-\min A$ con [119, (2)]. La duración hasta la primera marca común se acota por [08, (2)] con presupuesto dos. De este modo se mantiene el precio $C_\epsilon\ell^\epsilon w_H/s_H$ en el producto con la duración centrada de $A$. Para aplicar [155, (1)] a $A$ con la suma derecha seleccionada y truncada se usa la extensión de [340, §3], con test medible hasta $\min A-1$ y desde $f+1$. Sirve el tope anterior $C_\alpha\ell^\alpha T'_e$ por [125, (5)] como en [336, (4)]. Sigue valiendo la media despreciable con selector por la identidad del nodo con lectura constante. Por tanto, con $D(g)=D_A-a$ salvo fallo arbitrario, queda [349, (3)] en la forma
$$
    |\mathbb E[\widehat S_h D(g)]|
          \le C_\epsilon\ell^\epsilon\{T'_e q_H(H^{-2/3}+1/s_H)
                                           +q_H H^{-1/3}/s_H\}.
$$
Se usa la orientación original en [155], sin identificar canónicas de lecturas invertidas.

En la otra comparación de (3) sustituimos $D(h)$ por $h(z_*)$ en el último corte óptimo libre, a costo $C_\epsilon\ell^\epsilon U_d b/s_m$ por §2 y el control de la suma seleccionada. La integración uniforme en $u$ da $1/2+\Theta(C_f)/(2K_0 w_H)$. Como en [391, §4], el término constante tiene media despreciable y en el producto con la duración se retira el selector por [156, (3)–(4)] en la versión con pago de entrada de [248, §3] y [340, §4]. Todos los topes son polinómicos y los fallos prefijados pueden absorberse tras reducir los exponentes de pérdida. Esto demuestra (1). $\square$
