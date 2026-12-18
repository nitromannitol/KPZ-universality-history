# 093 · Empates en una franja y unicidad de las geodésicas

15 de diciembre de 2026, versión 1. BD clásico en $\mathbb Z$, relojes de Poisson ordinarios independientes de tasa uno, retornos y adhesión lateral. Usamos 001 v2 §§1–4, 002 v2 §4, 086 v1 §6, 089 v1 §§1–2, 090 v1 §§1–5, 091 v1 §§1–6 y 092 v1 §3. Adaptamos la prueba por covarianzas de ../avances/auditoria_kpz/prueba/35_franja.md y ../eje/avances/309_probabilidad_de_casi_empate_en_una_franja.md del 14 de diciembre. Añadimos el uso con ventanas variables y la unicidad en todo límite de (658) para datos dados fuera de la losa.

## 1. Pasos moderados

Usamos las unidades y los centros de 091 §1 con $r$ en un compacto interior, $c=v'(r)$ y tiempo de referencia $T$. Sean $B=B_T$, $R=R_T$, con los exponentes de (654). En un intervalo de longitud $\zeta T$, $0<\zeta\le1$, tomamos $m$ pasos deterministas de duración $s=\zeta T/m\ge s_0$. En los cortes usamos celdas de ancho $R_s$ en la coordenada $i-ct$, con una misma traslación. Los pasos se evalúan en tiempo físico con el premio $Z$ de 091 y sin piso.

Para $J$ fijo suficientemente grande, salvo probabilidad $C N e^{-d m}$, todo camino que comience en alguna de $N$ celdas prefijadas y tenga $Z\ge-m B_s$ satisface en al menos $m/2$ de los pasos, con $a,a'$ los índices de las celdas de sus extremos,
$$
          |a-a'|\le J,\qquad Z_{\rm paso}\le J B_s .
   \tag{672}
$$
En efecto sea $U(a,a')$ el máximo entre las dos celdas en un paso en unidades de $B_s$, con $-\infty$ en vacío. Por (656) y la cota $|a-a'|-1$ del diámetro por debajo, para $k,\lambda>0$ suficientemente pequeños,
$$
      V(a,a')=(U(a,a')+2k|a-a'|)^+,\qquad
                     \mathbb E e^{\lambda V(a,a')}\le C .
$$
Sumando por itinerarios deterministas, por independencia de los pasos, la probabilidad de que alguno tenga $\sum(V-k|a-a'|)>C_0m$ es a lo sumo
$$
       N\left(C e^{-\lambda C_0}
                     \sum_{j\in\mathbb Z}e^{-\lambda k|j|}\right)^m.
$$
Tomamos $C_0$ grande. En el complemento, el piso del premio total y la definición de $V$ dan $\sum k|a-a'|\le(C_0+1)m$ y $\sum V\le(2C_0+1)m$. Así se puede fijar $J$.

En cada paso para la celda inicial $a$ se toma una caja $Q$ de radio $D_0 R_s$ en la coordenada transversal en torno al centro de esa celda, durante ese paso. Para ciertos $D_0,s_0$ fijos, el suceso $E_Q$ de poder unir cada par de sitios con índices inicial $a$ y final $|a'-a|\le J$ con premio $Z\ge (J+1)B_s$ permaneciendo en la caja cumple
$$
                          \mathbb P(E_Q)\ge p_0>0 .
 \tag{673}
$$
En efecto (640) da la afirmación sin la restricción de permanencia. Por (656) con punta inicial en la celda, la existencia de un camino que dé ese premio y se aleje más de $D_0 R_s$ del centro cuesta $C e^{-dD_0}$. Se toma $D_0$ después del piso sin restricción. Se exigen ambas caras de cada salto en la caja. Los cobros se hacen en la fila posterior física, incluso al leer en sentido inverso. Por eso $E_Q$ sólo necesita los relojes de la caja y es creciente por adición de marcas. La posibilidad de omitir un cobro no cambia ningún máximo.

## 2. Condicionamiento en el exterior

Tomemos ahora la franja determinista de radio $D R$ en la coordenada $i-ct$ alrededor de un centro fijo, en ese intervalo de duración $\zeta T$. Puede usarse $D$ pequeño. Revelamos su exterior, incluyendo en su caso datos conjuntamente independientes de los relojes de la franja. Sea $L$ un máximo entre candidatos que permanecen en la franja en ese intervalo. Para cada par de sitios de las caras temporales se puede fijar con el exterior un sumando real o $-\infty$, al que se añade el premio $Z$ del tramo. Así se permiten restricciones entre los extremos y tramos anteriores y posteriores, siempre que cualquier enlace en la franja entre esos sitios sea admisible y esos otros pagos sean exteriores.

Para $z$ real determinado por el exterior, sea $A$ el suceso de que $L\le z$ y haya un candidato de valor $>z-B_s$ que permanezca en el tercio central de la franja y cumpla (672) en al menos $m/2$ pasos. Si $D R\ge 3(D_0+2)R_s$,
$$
  \mathbb P(A\mid\text{exterior})\le
                  C\sqrt{(1+D R/R_s)/m}.
 \tag{674}
$$
La constante es uniforme en $D,\zeta$. Sea $\mathcal Q$ el conjunto de cajas de los pasos correspondientes a las celdas que tocan el tercio central. Todas caben en la franja y hay a lo sumo $C m(1+D R/R_s)$. Escribamos, en la ley condicional,
$$
            F=\{L>z\},\qquad W_Q=\mathbf 1_{E_Q}/\mathbb P(E_Q)-1.
$$
Sea $A_Q$ la parte de $A$ con un testigo que cumple además (672) en el paso de $Q$ con la celda inicial de $Q$. Si se conserva el exterior de $Q$ y se cambia su interior por cualquier realización de $E_Q$, el testigo se puede mejorar en $B_s$ sustituyendo todo el paso, aun si el paso original había salido de $Q$. Se conservan sus extremos y los otros pasos.

Dado también el resto de la franja, si $A_Q$ tiene probabilidad positiva, se sigue que $E_Q$ implica $F$ casi seguramente en la caja por la sustitución anterior y Fubini. Entonces $\mathbb E[\mathbf 1_F W_Q]$ en la caja vale $\mathbb P(F^c)$ y domina la probabilidad de $A_Q$. Si ésta es nula se usa la asociación en la caja de los sucesos crecientes $E_Q,F$. La asociación se obtiene por la desigualdad de covarianza en un bit e inducción para bits independientes, y el paso a Poisson por aproximación de las observaciones en particiones como en 086 §6. Volviendo a la ley condicionada sólo en el exterior de la franja,
$$
       (m/2)\mathbb P(A)\le\sum_Q\mathbb P(A_Q)
            \le\mathbb E\left[\mathbf 1_F\sum_Q W_Q\right]
            \le C\sqrt{\mathbb P(F)\mathbb P(F^c)\,\#\mathcal Q}.
$$
Se centró el indicador y se usó Cauchy, pues cada caja interseca a lo sumo una cantidad acotada de las otras y (673) controla sus segundas normas. Esto prueba (674). La cota de excepción de §1 se usa por separado en la ley ordinaria.

## 3. Elección del margen

Para $0<b\le b_0$, $b B\ge1$ y $\zeta b^{-1/\Theta}$ suficientemente grande se puede tomar
$$
 \begin{aligned}
   m&=\lfloor a\zeta b^{-1/\Theta}\rfloor,\qquad s=\zeta T/m,\\
   s&\ge s_0,\qquad B_s>bB,\qquad m B_s/B\ge d\zeta b^{1-1/\Theta}.
 \end{aligned}
 \tag{675}
$$
En efecto $B\le C T^\Theta$ por (654), de modo que $m\le C^{1/\Theta}a\zeta T$. Además $B/B_s\le C(m/\zeta)^\Theta$. Se elige $a>0$ fijo pequeño. Por (654) también $R_s/R\le C b^{2\theta/\Theta}$ y $R/R_s\le C b^{-2}$. Por tanto, con $D\ge C_1 b^{2\theta/\Theta}$ y $C_1$ suficientemente grande, (674) cuesta a lo sumo
$$
         C\sqrt{(1+D)/\zeta}\ b^\gamma,\qquad
                    \gamma=(1/2-\Theta)/\Theta>0 .
 \tag{676}
$$
La elección de (675) presupone sólo $bB\ge1$. Así en BD la resolución mínima en esta estimación es una unidad del premio físico.


## 4. Anticoncentración de un máximo

En una losa de duración $T$ se fija en cada cara una ventana de radio $D_*R$ en las coordenadas anteriores con el mismo centro, $D_*$ fijo. Damos a cada par de filas extremas $i,j$ un precio conjunto $f(i,j)$ en los reales extendidos por $-\infty$, con al menos uno finito. Puede ser aleatorio independiente de la losa. Sea
$$
              F=\max_\pi\{f(i,j)+Z(\pi)\}
$$
sobre las trayectorias de punta a punta. Usamos $-\infty$ si no hay acceso. Uniformemente en los precios y para $1/B\le b\le1$,
$$
       \sup_{u\in\mathbb R}
          \mathbb P\{|F-u|\le b B\mid f\}
                         \le C_\delta b^{\gamma-\delta}
                  \qquad(0<\delta<\gamma).
 \tag{677}
$$
Primero trabajamos con $f$ fijo. Restamos su máximo, de modo que a un candidato de valor $\ge F-bB$ le corresponde un $Z\ge F-bB$. Para $l\ge1$, con fallo $\le C_p l^{-p}+C e^{-dT}$, tenemos $F\ge-lB$ por (622) y acceso en la pareja de precio máximo. Por (656) con punta en una de las ventanas, todos esos candidatos están en radio $Cl$ en unidades de $R$. También en cada subtramo tienen $Z\ge-ClB$ pues para los complementos usamos los techos de (656) desde los dos extremos exteriores. Pidiendo además $V\le l$ en (655), con la misma cota de fallo, en todo subtramo de duración $t$ cumplen
$$
                   D_{\rm tramo}\le C l^2((1+t)/T)^\theta.
 \tag{678}
$$
Esto usa únicamente las dos ventanas y los premios efectivos, sin consistencia de los empates.

En (677) basta $b$ pequeño. Tomamos $l=b^{-\delta}$ con $\delta$ como en el enunciado y una franja de radio $D R$ con $D=C' l$ suficientemente grande para que el radio $Cl$ quede en el tercio central. Usamos $\zeta=1$, margen $3b$ en (675) y umbral $u+bB$. En el suceso de interés el máximo restringido a la franja es $\le u+bB$ y hay un óptimo en el tercio central de valor $\ge u-bB$. Su premio efectivo es $\ge-lB\ge-mB_s$ a $b$ pequeño ya que $1/\Theta-1>\gamma$. El error de (672) es $\le C(1+D b^{-2})e^{-d m}$. Fuera de ese error se aplica (676). Eligiendo $p$ grande y usando $T\ge d b^{-1/\Theta}$ resulta (677). Se admite un centro determinado por la información de los precios. Los precios pueden tratarse por condicionamiento en todos los cálculos de esta sección.

## 5. Dos candidatos separados

Para los mismos datos, llamamos candidatos a distancia de premio $b$ a quienes alcanzan al menos $F-bB$ con precio finito. En vacío no contamos candidatos. Existen $a_0,\tau>0$ tales que uniformemente en $1/B\le b\le 1$
$$
 \begin{aligned}
 \mathbb P\{&\text{existen dos candidatos a distancia de premio }b\\
            &\text{separados en algún corte por más de }
                    b^{a_0}R\mid f\}\le C b^\tau.
 \end{aligned}
 \tag{679}
$$
Se admiten las dos caras de las marcas y las fechas extremas. Basta $b$ pequeño. Sea $K$ fijo con $K\theta>4$. Elegimos $a_0>0$ suficientemente pequeño según $K,\theta,\Theta$. Tomamos $d_0=b^{a_0}$, $l=1/d_0$ en §4 y dividimos la losa en partes de longitud $\zeta T$ con $\zeta=1/\lceil d_0^{-K}\rceil$. Como $1/T\le C b^{1/\Theta}$, pidiendo $K a_0<1/\Theta$ la oscilación en cada parte es menor que $d_0/100$ por (678).

Si hay dos candidatos como en (679), en una de esas partes podemos usar una franja de radio $D=d_0/10$ en unidades de $R$ que el primero atraviesa en su tercio central y el segundo evita por completo, incluidas ambas caras. Basta una malla espacial de paso $d_0/100$ en radio $Cl+1$. Hay $\le C d_0^{-K-2}$ franjas posibles contando las fechas. Para cada una sea $F_0$ el máximo en toda la losa condicionado a evitarla en esa parte y $F_1$ el máximo con estancia dentro en esa parte. $F_0$ depende sólo del exterior y el cálculo de $F_1$ permite cualquier enlace dentro. En el caso anterior
$$
          F_0>-\infty,\qquad F_1\le F_0+bB,\qquad
           \text{valor del primero}\ \ge F_0-bB.
$$
Usamos umbral $F_0+bB$ y margen $3b$ en (675). Elegimos $a_0$ con
$$
 \begin{aligned}
   a_0&<2\theta/\Theta,\qquad
        (K+1)a_0<1/\Theta-1,\\
   (3K/2+2)a_0&<\gamma/2 .
 \end{aligned}
$$
Así, $mB_s\ge ClB$, el radio admite las cajas de §2 y (672) para todos los caminos relevantes cuesta a lo sumo $C d_0^{-K-2}(1+b^{-2})e^{-d m}$ en la ley ordinaria. Para cada franja usamos (676) en el exterior con $F_0$ finito, sin condicionar en los éxitos de §4 ni en la identificación de los dos candidatos. La suma es $\le C d_0^{-3K/2-2}b^\gamma$. Tomando $p$ suficientemente grande en §4 resulta (679), por ejemplo con $\tau=\gamma/2$.

## 6. Geodésicas límite con datos exteriores

Sea $\mathcal L$ un límite de 091 §5. Fijemos tiempos $a<b$ y un compacto $K\subset\mathbb R^2$ de posiciones de sus extremos. Sea $f$ semicontinua superior en $K$ con valores reales o $-\infty$, con al menos un valor finito. Entonces
$$
          M=\max_{(x,y)\in K}\{f(x,y)+\mathcal L(x,a;y,b)\}
 \tag{680}
$$
tiene ley sin átomos. Casi seguramente elige una sola pareja y una sola geodésica entre sus puntas. Se permite elegir $K,f$ con información independiente del campo de esa losa, con las condiciones usuales de medibilidad, por ejemplo a través del hipógrafo cerrado con dominio en un compacto fijo. La afirmación de probabilidad uno es para cada elección prefijada. No implica que en una realización haya unicidad simultánea para todas las parejas.

En efecto, usemos la realización con convergencia uniforme local de 091 §6. Podemos suponer los datos fijos. Para duración física $T=(b-a)S$ la razón de escalas $B_T/B_S$ y la de $R_T/R_S$ están entre constantes positivas por (654). A cada pareja de sitios redondeados le asignamos el supremo de $B_S f$ de los puntos del compacto que se redondean a ella, con $-\infty$ en vacío. Por la convergencia uniforme en el compacto el máximo discreto dividido por $B_S$ converge a $M$. El argumento vale aun si el supremo dentro de una celda de redondeo no se alcanza. Aplicando (677) en un intervalo abierto fijo y pasando al límite se obtiene una cota $C_\delta t^{\gamma-\delta}$ para la probabilidad de un intervalo de longitud $t\le1$. En particular no hay átomos.

La existencia de la pareja es por semicontinuidad y la de las geodésicas es (660). Si hubiera dos geodésicas maximizantes distintas, aun de parejas distintas, en un tiempo interior racional $u$ diferirían en más de $d$ para algún $d>0$ racional por continuidad. Para cada una tomamos en el modelo discreto las puntas redondeadas y el sitio redondeado de su posición en $u$. Concatenamos dos óptimos entre esos tres sitios. Por convergencia uniforme local y (660), el valor con precio dividido por $B_S$ tiene límite inferior al menos $M$. Los dos candidatos tienen distancia de premio menor que cualquier $b'$ fijo positivo eventualmente, y separación en ese corte mayor que $dR_S/2$. Para $b'$ suficientemente pequeño esta separación supera $(b')^{a_0}R_T$. Por (679) y Fatou la probabilidad de tal par a $u,d$ fijos es $\le C(b')^\tau$. Se hace tender $b'$ a cero y se toma la unión numerable. Sólo se emplean sucesos medibles, pues se pueden expresar los dos máximos con posiciones en $u$ restringidas a intervalos compactos disjuntos de puntas racionales, usando (658). Esto da la unicidad incluso si una de las geodésicas propuestas no se obtuvo por límite de óptimos.

En particular para extremos deterministas en tal realización convergen las trayectorias de todos los óptimos discretos hacia esa geodésica en distancia uniforme, interpolando como en 091 §6. Basta la compacidad de esa sección y la unicidad. Este resultado identifica el camino dadas las fluctuaciones límite del campo. Queda por determinar la ley del campo.

