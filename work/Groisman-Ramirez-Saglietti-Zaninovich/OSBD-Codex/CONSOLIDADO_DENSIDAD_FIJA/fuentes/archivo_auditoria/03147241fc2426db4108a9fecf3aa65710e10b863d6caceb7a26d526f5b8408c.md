# Revisión de las dos comparaciones por puentes

**15 de diciembre de 2026.** Dictamen favorable para [N327](../alternativas/tres_puentes.md), incluido su refuerzo (Puentes exactos), y para [N324](../alternativas/columna_gibbs.md) en los usos de [N297](../prueba/72_unicidad.md), [N317](intercambio_cuantitativo.md) y [N323](../alternativas/cuspides.md). Las dos pruebas se aplican a sucesos distintos. En N327 se cobra el orden de tres puentes libres junto con los acercamientos. En N324 ya se ha impuesto una barrera inferior a una curva de Airy y se quiere mayorar la probabilidad de una barrera superior.

Comprobé las sumas SHA-256 locales contra VERSIONES.tsv antes de revisar. La tercera columna delimita el alcance del dictamen.

| Versión | SHA-256 | Objeto |
|---|---|---|
| N327 | 54c6c8992bc64f64fb6e5ec326416d60fa222907d5c6212a4c3b7acdb039c30a | §§1–4 |
| N328 | fd20862db06b1671f4e5f1a0724f94e30f4564fb1d7dc6d91de06b09a0b9b1c4 | Integración de los extremos en [§§5–6](disjuntas.md) |
| N324 | a99a910c544d47017f15b8ae25eea27085b8e9fed4c5ee20af3c4223cf1aa342 | §§1–3 |
| N297 | 6343eccc7c41dc280954790e4f6afa5ebb2972aa96a2fd17b30f70e369d669d0 | Líneas 19–39 y 158–199 |
| N317 | b7e92149360b63762d53a124d1919577bcb8c2782954a8a70a7cc0e1217e8ce2 | §§5.1–5.2, uso de la columna tras (Dos salidas) |
| N323 | 4ed9301e1474127a3948b2d1e63109f7cc2ddc6c6e6840d039c29146d6ee1afd | §2, punto 4 |

## 1. Prueba de N327

El objetivo que reemplaza los lemas 6.2–6.4 de [Agarwal, Sarkar y Virág, v1, §6.1](https://arxiv.org/pdf/2611.18360v1#page=27) se alcanza sin pérdida arbitraria. Para puentes independientes de varianza dos en $[0,1]$, puntas estrictamente ordenadas, diámetro de las puntas **finales** a lo sumo $m\ge1$ y $j=1,2,3$ pruebas de huecos alternos de ancho $\epsilon$ en tiempos débilmente crecientes de $[c,1-c]$, el costo conjunto con el orden en todo el intervalo es
$$
                         C_c m^{3j}\epsilon^j.
$$
Es uniforme en los niveles iniciales. No se divide por la probabilidad de que los puentes guarden el orden. Si se hiciera esa división, la uniformidad en las puntas requeriría otra prueba.

### 1.1. Supervivencia y generador

Sean $x=X_1-X_2$, $y=X_2-X_3$ para movimientos independientes con derivas de módulo $\le1$ por línea, denotando las de los huecos por $\mu,\nu$. Las varianzas por unidad en los huecos son cuatro y la covarianza es $-2$. Por ello el coeficiente mixto del generador es $-2$. Para supervivencia durante una unidad el costo $C x$ se sigue de reflexión con densidad final inclinada por $\exp\{\mu(a-x)/4-\mu^2/8\}$ en la altura $a$. Para $x\le1$ la diferencia de gaussianas sin deriva es $\le C x(1+a)e^{-c'a^2}$ y se integra uniformemente. Para $x>1$ basta uno. Lo mismo vale para $y$. La asociación del movimiento intermedio, al que las dos pruebas responden en sentidos opuestos, permite multiplicar esos mayorantes para obtener $Cxy$. La asociación se prueba en una malla con incrementos independientes y pasa al intervalo compacto por continuidad usando márgenes estrictos.

Para $x+y\le1$, al trasladar en común los inicios a $[0,1]$ la fórmula por reflexión a la primera colisión de N297, líneas 191–197, separa el factor $xy(x+y)$ por diferencias divididas. En efecto la matriz de pasar de valores a diferencias divididas sucesivas es triangular con determinante en módulo $[xy(x+y)]^{-1}$. La derivada de orden dos de cada componente gaussiana, al igual que las de órdenes cero y uno, se acota en ese intervalo por $C e^{-c' b_i^2}$ con $b_i$ la coordenada de llegada. Al introducir las derivas se multiplican las tres densidades por los respectivos cocientes a punto final fijo. El producto es $\le C\exp(C\sum_i|b_i|)$ y por tanto integrable contra las cotas gaussianas. Para $x+y>1$ ya basta $Cxy$. Esto da los cuatro mayorantes de (Supervivencia).

### 1.2. Paradas

Verifiqué (Parada) con las derivas. En la modificación de $H=y(2x+y)$ por $e^{-4\psi(y)}$, en $y\le1$ el término que no es un múltiplo acotado de $H$, después de quitar el exponencial, es a lo sumo
$$
           2(2+8)y+2(2-16)(x+y)=-28x-8y.
$$
En $y\ge1$, $2y/H$ y $2(x+y)/H$ están acotados. Para $H=x$ se obtiene el coeficiente $\mu-16\le0$ en $x\le1$ y la misma comparación en $x\ge1$. Luego vale la propiedad de supermartingala con descuento hasta la primera salida del cuadrante, también al permutar los dos huecos. El valor descartado en la salida puede ser estrictamente positivo. Su signo favorece el mayorante. La localización y el paso por Fatou se justifican por no negatividad y continuidad hasta la salida.

Los primeros tiempos sucesivos de entrada en las franjas cerradas se pueden tomar a partir de la entrada anterior, incluyendo ese mismo instante. Por continuidad son tiempos de parada en la filtración usual y, por elección sucesiva del primero, detectan cualquier lista factible. Al truncarlos se guarda el indicador de éxito hasta el instante correspondiente. En el último se dispone de al menos una unidad adicional de supervivencia. Para las letras $x,y,x$, el costo allí es $\le C\epsilon H$. Retrocediendo hasta la letra $y$ da $\le C\epsilon^2(2x+\epsilon)$ y en la primera entrada el costo es $\le C\epsilon^3$. Para $x,y$ se retrocede desde $C\epsilon x$ y para $x$ basta supervivencia tras la primera entrada. Las coincidencias de tiempos están incluidas y no hay un límite de densidades cuando dos tiempos se aproximan.

### 1.3. Cambio de reloj

Tras pasar a $s=t/(1-t)$ y dividir cada puente por $1-t$, las nuevas medias son $X_i(0)+sX_i(1)$ y las covarianzas individuales $2\min(s,s')$. Las derivas admiten una traslación común que las acota por $m$. El ancho de las franjas pasa a ser a lo sumo $\epsilon/c$. La supervivencia en tiempo de puente hasta uno garantiza supervivencia en cualquier horizonte finito nuevo.

Para cada lista ordenada de índices de piezas de longitud $m^{-2}$, se fusionan índices iguales o contiguos y se agrega a cada bloque una pieza final. Si dos bloques estaban separados sólo por una pieza vacía, ahora se tocan en un único tiempo determinista, admisible para Markov. Al multiplicar las alturas por $m$ y las duraciones por $m^2$ cada bloque original tiene longitud a lo sumo tres, con una unidad reservada para supervivencia, las derivas son de módulo a lo sumo uno y el ancho es $\le m\epsilon/c$. Para el primer y el último bloque tampoco falta prolongación. La cota por lista es $C_c m^j\epsilon^j$ por multiplicación a tiempos deterministas, uniforme en los inicios. La unión sobre $O_c(m^{2j})$ listas da el resultado. También se puede elegir por convención la pieza derecha en un punto que coincida con dos bordes.

## 2. Integración de los extremos de N327 dentro de N328

Este paso permite emplear (Puentes exactos) sin pagar un recorte logarítmico para las puntas. En la notación y coordenadas locales de [N328, §6.1](disjuntas.md), para cada ventana $I=[0,t]$ escribamos
$$
        m_I=1+A_1(t)-A_3(t),\qquad J=[-S,S],\qquad S=Kt .
$$
Se cumple, para cada $r\in[0,9]$ y $K$ suficientemente grande fijado,
$$
 \left\|\mathbb E[Z_I^{-1}m_I^r\mid\mathcal F_J]\right\|_3
                \le C_K \exp(C_K t^3),\qquad t\ge1.
 \tag{Extremos}
$$
En efecto, bajo la ley $\mu$ de tres puentes en $J$ con orden y barrera sólo en los tramos exteriores de $I$, $m_I$ es medible en esos tramos. El cambio de ley de (Aceptación) da exactamente
$$
        \mathbb E[Z_I^{-1}m_I^r\mid\mathcal F_J]
                 =\frac{\mu(m_I^r)}{\mu(N)} .
$$
Se puede empezar truncando $m_I^r$. Aunque el diámetro no es monótono, se tiene $m_I\le1+B_1(t)-f(t)$ sobre el orden exterior. Para mayorar la potencia de ese último término sí se pueden subir los extremos como en la prueba de (Empuje), usando la parte positiva de la diferencia con $f(t)$.

En los extremos elevados, la probabilidad libre de $N_0$ es $\ge c$ por la prueba de N328, línea 186. La primera coordenada elevada en el corte $t$, antes de imponer $N_0$, es normal de media a lo sumo $y_1+C M$ y varianza $\le S$, con $y_1$ el extremo original en $S$. Como $f(t)\ge f(S)-M$ y $\sqrt S\le M$, se obtiene
$$
                   \mu(m_I^r)\le C_r(1+M+y_1-f(S))^r .
$$
El término $y_1-f(S)$ tiene la ley de la diferencia de la primera y la cuarta línea en cero, por estacionariedad tras compensar la parábola. Por N328 §5 y líneas 195–204, $\|\mu(m_I^r)\|_6\le C_{K,r}(1+t^{2r})$. Se elige $K$ de modo que $6C'K^{-1/2}<c$ en lugar de tres en la estimación de (A3). Así $\|\mu(N)^{-1}\|_6\le C_K \exp(C_K t^3)$. Hölder da (Extremos). La monotonía usada es la del [lema 2.7 de Corwin y Hammond, v2, p. 7](https://arxiv.org/pdf/1108.2291v2#page=7) con orden en dos tramos exteriores.

Para cada lista de ventanas ya fusionadas de N328 §6.2, el mismo condicionamiento en el exterior de la unión de los $J$ y Hölder en a lo sumo tres factores dan
$$
              \mathbb E\prod_I (Z_I^{-1}m_I^{3j_I})\le C_*
$$
si $1\le j_I\le3$ cuenta las pruebas en esa ventana. La constante depende del máximo $T_*$ de las longitudes, ya fijado por $K$. Al reducir cada ventana a duración uno, el ancho y el diámetro final sólo disminuyen porque $t\ge3$. El margen $1/(2T_*)$ sirve para todas. Se conserva el orden completo en el numerador de cada probabilidad de Gibbs y se quita sólo la barrera inferior. Por N327, con $\sum_I j_I=3$, se concluye
$$
     \mathbb P\{\exists q\in[-v,v]^3_{\le}:\ D(0^3,q)\le\epsilon\}
                         \le C v^3\epsilon^3,\qquad v\ge1 .
 \tag{Brechas con puntas integradas}
$$
Para este último paso se usó (Brechas) de N328 §2. Pasar de un umbral determinista $\epsilon$ a uno aleatorio posiblemente dependiente de las líneas requiere una justificación adicional. El resultado de aquí conserva el umbral determinista.

## 3. Prueba de N324

### 3.1. Ley y condicionamiento de una columna

El parámetro $w>0$, el destino $y$ y el centro $z$ son fijos, o fijados por datos independientes. En N297 la ley de la columna se deduce de las transiciones desde espigas, porque las desigualdades coordenadas de una columna se intersectan mediante un solo máximo con alturas deterministas. En N317 se usa la columna de referencia **después** de (Dos salidas). En ambos casos su ley continua es la de
$$
                    G(x)=w^{1/3} A_1((y-x)/w^{2/3}),
$$
por las definiciones 8.1 y 10.1 y el lema 10.2 de [Dauvergne, Ortmann y Virág, v7](https://arxiv.org/pdf/1812.00309v7#page=54). Basta realizar esta columna con su ensamble de Airy e independientemente de los dos brownianos de entrada. Esto no requiere un acoplamiento simultáneo con los ensambles de todas las otras columnas.

Se aplica a la línea parabólica el [teorema 3.1 de Corwin y Hammond, v2, p. 12](https://arxiv.org/pdf/1108.2291v2#page=12). El factor $2^{-1/2}$ que aparece allí al normalizar da aquí varianza dos. El reescalamiento espacial y de alturas y la inversión del eje preservan la ley de puente de esa varianza con las nuevas puntas. Al fijar el exterior de la línea primera en $[z-D,z+D]$, $D=w^{2/3}$, y su centro, la ley se desintegra en dos puentes condicionados cada uno a superar su barrera inferior. En efecto, para los puentes libres las dos ramas son independientes dado el centro, y el indicador de la condición se factoriza. Las dos aceptaciones son positivas por continuidad de la barrera, separación en los extremos y soporte de los puentes. Los enunciados condicionales son casi seguros para los datos de referencia.

La prueba $G(z\pm t)-G(z)\le b_\pm(t)$ es decreciente en las dos ramas **con el centro ya fijado**. La asociación de los puentes en malla finita de N324, línea 25, permite quitar ambas condiciones inferiores para un mayorante. La condición superior con desigualdad débil se comprueba en un denso. La inferior estricta en el intervalo cerrado es una unión creciente de las pruebas con márgenes uniformes positivos. Esto prueba el paso a tiempo continuo. Si $m$ es la pendiente de una rama leída desde el centro, su puente libre hasta un tiempo $r\le D/2$ tiene densidad respecto del movimiento de deriva $m$ y varianza dos igual a
$$
          \sqrt{\frac D{D-r}}\,
                 \exp\left(-\frac{(X(r)-mr)^2}{4(D-r)}\right)
                     \le \sqrt2 ,
$$
con inicio cero en incrementos. El producto en las dos ramas da el factor dos de (Columna). La condición de módulo pequeño, de dos signos, se descarta antes de esta comparación.

### 3.2. Módulo y escalas

Para el proceso compensado, [DOV v7, lema 2.4, p. 16](https://arxiv.org/pdf/1812.00309v7#page=16) da el control entre dos puntos directamente para toda distancia positiva. El mismo control figura en [(104), p. 57](https://arxiv.org/pdf/1812.00309v7#page=57) con constantes universales. En la fuente de aquel lema, [Dauvergne y Virág, *Bulk properties*, v4, lema 6.1, p. 29](https://arxiv.org/pdf/1812.00311v4#page=29), la última frase del enunciado extiende a toda distancia el resultado para la línea primera. Para ésta, en la prueba por Gibbs se puede retirar la barrera para una caída desde un extremo, sin ningún costo de supervivencia de orden entre líneas.

También se ve a partir del argumento de (O1) en N328 §5. Para una línea se omite el corrimiento de las puntas y el denominador de orden es uno. Así, si $a\ge C(\sqrt r+r^2)$, la probabilidad de un incremento compensado de módulo $>a$ en longitud $r$ es $\le C e^{-ca^2/r}$. Para $a\le C\sqrt r$ basta aumentar la constante. Para $a\le C r^2$ se usa la cola en un punto y que $a^{3/2}\ge c a^2/r$. Esto cubre todos los casos.

Al cambiar de escala en el intervalo original se cancela $w^{1/3}\sqrt{w^{-2/3}}=1$. La unión diádica en N324, línea 33, tiene costo sumable pues $2^n e^{-c C_0^2(b+\sqrt n)^2}$ se suma con cota $C e^{-c'b^2}$ cuando $C_0$ es suficientemente grande. La suma de las tolerancias es $\le C b\sqrt h$ para $b\ge1$. Cambiando constantes y cubriendo los valores acotados de $b$ por probabilidad uno se obtiene (Módulo-columna) tal como está escrito.

### 3.3. Aplicación de la comparación

En N297 la estimación se restringe a $|z|\le L+2q$ tras descartar la excepción rápida en que el conjunto de casi máximos $E_i$ no está contenido en $[-L,L]$. También sirve la cota directa $|z|\le 2L+q$ para toda la malla, sin cambiar los órdenes. En N317 se trabaja en $|z|\le L+2q$ por definición de actividad. Para $|x-z|\le D$, la derivada de $(x-y)^2/w$ en módulo está acotada por $2(|z-y|+D)/w$. Por (Módulo-columna) con $b=u$, las pendientes de las ramas están en módulo por debajo de
$$
               2(|z-y|+D)/w+u/\sqrt D
$$
salvo excepción de probabilidad $Ce^{-c u^2}$. Con $1/u\le w\le1$ y $|z|+|y|=O(u^{10})$ esto es $O(u^{11})$. El caso de $w$ separado de cero tiene la cota de N324 §2. El costo del módulo sobre la ventana de radio $4q$ se paga en la ley original. Tanto $u^{11}q$ como $u\sqrt q$ son $o(\alpha)$ para $q=\ell u^3$, $\alpha=\sqrt\ell u^4$ y $u=\ell^{-1/1000}$.

Al restringir a $u^{-28}<D/2$, sólo se retienen una prueba superior sobre la columna anclada y una prueba de récord entre los dos brownianos de entrada. Se fija el exterior de la columna y su centro y se aplica (Columna) a brownianos de entrada dados. Estos últimos se integran luego en su ley original independiente, junto con las ramas libres de sustitución. La cota sobre las pendientes es medible para esos datos de la columna. Las ramas del mayorante son independientes a pendientes dadas. Las derivas cambian por $u^{-14}$ y quedan acotadas incluso si las derivas de entrada llegan a $u^{1/10}$ como en N323 §2. El signo izquierdo de la deriva de la columna ya está en $m_-=(G(z-D)-G(z))/D$.

En N297 el umbral de supervivencia en la rama derecha y la separación de los tres inicios en la izquierda pueden tomarse ambos iguales a $a_0=4\alpha u^{14}$. En N317 y N323 se toma $a_0=5\alpha u^{14}$. Cada elección deja margen estricto en ambas desigualdades de contacto. Los costos son $C a_0$ y $C a_0^3$ por reflexión, uniformes en las pendientes permitidas. Al integrar el producto se obtiene $C\ell^2 u^{72}$ por par y por celda. Con $O(\ell^{-1}u^7)$ celdas y a lo sumo $u^{1/5}$ pares resulta
$$
                  C\ell u^{79+1/5}\le C\ell^{0.9}.
$$
Las excepciones rápidas soportan la misma unión. Es una cota ordinaria a parámetros deterministas, uniforme en los rangos indicados. No se necesita condicionar en un contacto previo, en otros destinos ni en los pesos del test. El argumento evita el [corolario 1.3 de Dauvergne, v4](https://arxiv.org/pdf/2302.00097v4#page=4) para estos usos y no prueba una dominación análoga para sucesos arbitrarios.
