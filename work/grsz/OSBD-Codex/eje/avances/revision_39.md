# Revisión adversarial de [39] · Supresión, separación y cambio de centro

**13 de diciembre de 2026. Dictamen favorable** a las implicaciones (5)–(9) de [39](39_pruebas_de_distancia.md), versión con SHA256 f8844591bc9a5e7eb17b7aacc77dab1f634f45590712bab38ce5245e45666693. Son reglas condicionales sobre ensayos de máximos. No establecen esas distancias para los núcleos de OSBD. La precisión sobre cambios de valor incorporada después de (2) durante la revisión resuelve la única ambigüedad que detecté. Un descenso al retirar opciones deficitarias está cubierto. Un aumento arbitrario basado sólo en el déficit anterior sería falso, como muestro en §1.

Para [37, §2](37_plan_distancias.md), en §4 dejo una mejora de (7) para cotejo independiente. Se puede retener en cada paso un grupo que alcanza el máximo determinista global, usar sólo el margen global de los cruces y cobrar la prueba básica **sólo en los diámetros pequeños**. Para acotar el máximo global en (R5) se puede además prescindir de las estimaciones de una sola ley. El §6 verifica (9) y explica una alternativa si se dispone de (4) con parámetros $R$ ampliados.

## 1. Dominio y supresiones

Se usan [29, §1](29_varias_sustituciones.md) y [su revisión, §1](revision_29.md) para núcleos reales acotados semicontinuos superiores, con norma integrable, y perfiles semicontinuos superiores con máximo real salvo alternativas vacías. En particular los máximos son medibles y
$$
 |M-(\max f+\max g)|\le\|K\|_\infty,\qquad
 |M-m|\le N_K,\qquad N_K=\|K-p_0\|_{I^2}.
$$
La restricción a rectángulos cerrados es medible por máximos sobre compactos. La igualdad de restricciones puede comprobarse por igualdad de sus hipógrafos compactificados. Los perfiles restringidos a compactos se extienden por $-\infty$ fuera. Los diámetros $R_i$ de (5) se entienden siempre como cotas de longitud **al menos uno**, abarcando ambos soportes de cada par. No se obtiene coste cero por un par puntual.

Escribo $\Phi_b(z)=(z-b)_+$ para $b$ finito y $\Phi_{-\infty}(z)=z$. Para $b\le0$ finito, $\Phi_b(z)+b=\max(z,b)$ está acotado en módulo por $|z|$. La cancelación de constantes y la convergencia dominada validan el extremo $-\infty$ de todas las diferencias. La cola inferior a umbral finito usa $(b-z)_+=\Phi_b(z)-z+b$. De (B) se deducen así $F$ para la cola superior y $2F$ para la inferior. En (U), por distribución del máximo respecto de las uniones,
$$
 m=\max\{m(f_1,g_1),m(f_0,g),m(f,g_0)\}=m(f_1,g_1).
$$
Los dos perfiles que quedan son no vacíos y (B) da $2F$ para (2). En (S) se tiene $m=\max(m_1,m_2)$ y el coste $3F$ se sigue de (5) con dos copias.

**Qué cambios de perfil admite (U).** Sean $\widehat f\le f,\widehat g\le g$ perfiles admisibles. Supóngase que toda posición efectivamente disminuida tiene desventaja al menos $D$ en el perfil anterior, maximizando contra el otro perfil **completo**. Póngase
$$
 h_g(x)=\max_y\{p_0(x,y)+g(y)\},\qquad
 h_f(y)=\max_x\{f(x)+p_0(x,y)\}.
$$
Son reales continuas por la continuidad uniforme de $p_0$ en el compacto. Sirven las alternativas superpuestas
$$
 f_0=\min(f,m-D-h_g),\qquad g_0=\min(g,m-D-h_f).
$$
Son semicontinuas superiores y $f=\widehat f\vee f_0,\ g=\widehat g\vee g_0$. Verifican el déficit requerido. Esta construcción evita restringir a un complemento abierto, operación que puede romper la semicontinuidad. Si se comparan dos aumentos sobre una misma base y ambos añadidos son deficitarios en sus respectivos perfiles completos, se puede pasar por la base pagando dos supresiones.

**Contraejemplo a un aumento sin esa condición.** En $[0,1]$ tómense leyes puntuales $P$ en $p_0$ y $Q$ en $p_0+{\bf1}_{\{x=1\}}$. Cumplen las cuatro pruebas con $e=1$, $p=1$, $h=2$, $\rho=1/4$ y $C_*=27$. Para $D>2$ ni las colas se activan ni los cambios de (U), (S) afectan a ningún máximo. Para $D\le2$ basta $3F\le T$. También vale (4) con $C_H=2^H$ y el acoplamiento de separación es exacto. Fijemos salida puntual en cero de valor cero y entrada de valores $f(0)=0$, $f(1)=1-D$, con $-\infty$ en el resto. La opción en uno tiene desventaja $D$. Para $D>2$ la diferencia de medias del máximo vale cero. Subir $f(1)$ a dos la lleva a uno. Sin embargo $T(\sqrt D,D)\to0$, usando la ampliación de $R$ de [39, §1]. La hipótesis formal de (2) excluye ese aumento.

## 2. De los acoplamientos a las probabilidades

Si $N_K\le D/3$, una opción descartada en (U) o un cruce en (S) da a lo sumo $m-2D/3$, mientras que un par que alcanza $m$ y se conserva da al menos $m-D/3$. Por tanto en (U) coinciden el máximo completo y el reducido, salvo fallo $\le U(R,D/3)$. En (S) se pide además el acierto del acoplamiento de las **dos** restricciones conjuntas con las de copias independientes, dando fallo
$$
 \pi=U(R,D)+U(R,D/3).
$$
Sólo importan los dos rectángulos internos en la comparación de restricciones, y su igualdad basta para todos los umbrales a la vez. Si el acoplamiento dado se refiere sólo a las restricciones, se puede añadir el núcleo completo de la primera muestra con su ley condicional dadas ambas restricciones. El espacio de hipógrafos de [29, §1] es boreliano estándar, lo que permite esa desintegración. Con $N_K\le D$ tampoco se activa la parte positiva de ninguna de las colas correspondientes, inclusive en caso de empate. Así (4) con desigualdad estricta basta.

Si dos variables acopladas coinciden salvo fallo $\pi$, las probabilidades de un intervalo difieren a lo sumo en $\pi$. Para una partición ordenada de la recta, la suma de los módulos de las diferencias de probabilidad en los intervalos de la partición es a lo sumo $2\pi$ porque, salvo en el fallo, coinciden todos los indicadores. Esto verifica también la variación de la diferencia de funciones de distribución. Una familia de acoplamientos puntuales distinta en cada nivel no daría este último argumento. En los usos con datos aleatorios externos se requiere la ley condicional de las muestras completas y su independencia cuando se usan copias. Todos los cálculos siguientes son para datos fijados.

## 3. Telescopar las leyes completas en (5) y (6)

Para $z,v$ reales,
$$
 \Phi_b(\max(z,v))=\Phi_b(v)+\Phi_{\max(v,b)}(z)
                   =\Phi_b(z)+\Phi_{\max(z,b)}(v).                \tag{R1}
$$
La identidad incluye $b=-\infty$. En (5) se pasa del producto con todas las leyes $P$ al producto con todas $Q$ cambiando una sola marginal cada vez. Dadas las demás variables, el primer término constante de (R1) desaparece y el otro queda acotado por $F(R_i)$ en la diferencia de esperanzas. Esto da la suma. Con una sola alternativa se usa directamente (B).

Para (6), sean $\mu_J,\widehat\mu_J,\nu_J$ las leyes de $Z,\widehat Z,V$ respectivamente en el modelo $J=P,Q$. La independencia con las demás opciones da las dos leyes producto $\mu_J\otimes\nu_J,\widehat\mu_J\otimes\nu_J$. La medida que corresponde a la diferencia signada del lado izquierdo antes del módulo es
$$
 [(\mu_Q-\mu_P)-(\widehat\mu_Q-\widehat\mu_P)]\otimes\nu_P
       +(\mu_Q-\widehat\mu_Q)\otimes(\nu_Q-\nu_P).                \tag{R2}
$$
Al integrar la primera parte contra (R1), el primer corchete tiene masa cero y queda a lo sumo el primer supremo de (6). La segunda parte se obtiene integrando
$$
 z\longmapsto\Delta\Phi_{\max(z,b)}(V)
$$
contra $\mu_Q-\widehat\mu_Q$. Basta acoplar $Z,\widehat Z$ en **una** ley, aquí $Q$. Fuera de la discrepancia la diferencia es cero y en ella cuesta a lo sumo dos veces el segundo supremo. Así se obtiene (6). Si sólo se conoce el acoplamiento en $P$ se cambian los órdenes en (R2). No se pide una pareja común de acoplamientos entre $Q$ y $P$.

El segundo término es necesario incluso para máximos de variables acotadas. Fijemos ahora $0\le\pi\le1$. Sea $\widehat Z=0$ y sea $Z=-4$ con probabilidad $\pi$, cero en el resto, con esas mismas leyes bajo $P,Q$. En ambas leyes $V$ es independiente del bloque. Tomemos $V=0$ bajo $Q$ y $V$ de valores equiprobables $-4,2$ bajo $P$. Entonces $\Delta\Phi_t(V)$ vale uno en $t=-4$, menos uno en cero, y su supremo en módulo es uno por linealidad a trozos. El primer supremo de (6) es cero. Para $b=-4$ el lado izquierdo es exactamente $2\pi$.

## 4. Reunión de grupos y una condición global suficiente

Para (7) se trabaja sucesivamente con un bloque aún conjunto formado por una sublista consecutiva y con los grupos ya separados, todos éstos independientes entre sí y del bloque. En cada ley el bloque tiene dos versiones, con un solo núcleo o con dos núcleos independientes tras separar un grupo extremo del resto. Se toman las envolventes en cada lado para aplicar §2. El orden de los soportes mantiene los huecos al tomar esas envolventes. Los perfiles unidos por máximo tienen sus soportes en ellas. Por (S) con el margen **del bloque en ese paso**, el primer término de (6) cuesta $T(R,D)$. Los grupos ya independientes forman $V$ en (6), cuyo coste es la suma de sus $F(R_i)$ por (5). En el primer paso, sin $V$, sólo se paga $T$.

Si $\sigma_1,\ldots,\sigma_{j-1}$ es el orden de retirada de grupos extremos, al sumar estas desigualdades resulta
$$
 \left|\Delta\Phi_b(M)-\Delta\Phi_b(M^{\rm ind})\right|
 \le (j-1)T(R,D)+2\pi\sum_{r=1}^{j-2}(j-1-r)F(R_{\sigma_r}).    \tag{R3}
$$
Una suma vacía vale cero. Cada ley al final de un paso coincide con la ley inicial del siguiente, aunque el acoplamiento se haga de nuevo en cada paso. Esto verifica (7) porque $R_i$ se puede tomar igual a $R$ y $2\sum_{r=1}^{j-2}(j-1-r)=(j-1)(j-2)$ para $j\ge2$. Con $j=1$ la diferencia es cero. La condición suficiente dada en [39, §3] es correcta. Si $m_i\ge m-D$ y los cruces son $\le m-2D$, toda sublista tiene máximo al menos $m-D$, por lo que conserva el déficit $D$.

También comprobé el último párrafo de [39, §3]. En dos grupos ya independientes, se cambia primero uno por supresión local y luego el otro. En ambas aplicaciones de (6) el grupo sin cambio, completo o ya reducido, cuesta $F(R)$ por (B). La discrepancia de cada supresión cuesta $\le U(R,D/3)$ por el §2 y el primer supremo a lo sumo $T(R,D)$. La suma da $2T+4FU(R,D/3)$ incluso si los dos máximos internos deterministas difieren mucho en altura.

### Mejora para los diámetros de [37, §2]

Basta imponer
$$
                       m(f_i,g_k)\le m-D\qquad(i\ne k)           \tag{R4}
$$
respecto del máximo **global**, conservando el requisito de huecos y orden. En efecto existe $i_*$ con $m_{i_*}=m$. Se separan primero los índices a su izquierda desde el extremo izquierdo, y luego los de su derecha desde el extremo derecho. El bloque aún conjunto siempre contiene $i_*$ y su máximo determinista sigue valiendo $m$. Por tanto (R4) da la condición local en todas las separaciones efectivamente usadas. Así se obtiene (R3) sin margen adicional, aunque en otras sublistas los cruces pudieran alcanzar el máximo local.

En particular, sea
$$
 \mathcal A_D=\{(x,y):f(x)+p_0(x,y)+g(y)\ge m-D\}.
$$
Este conjunto es compacto y no vacío. Supongamos que está cubierto por $j$ rectángulos cerrados alineados, ordenados en ambos lados con separaciones $\ge\sqrt D$. Supongamos que cada rectángulo toca el conjunto, reduciendo $j$ si hace falta. Se restringen $f,g$ a las proyecciones compactas de $\mathcal A_D$ y se aplica (U) una vez por la construcción del §1. Dentro de cada rectángulo se toman las dos proyecciones de su intersección con $\mathcal A_D$ como soportes del grupo. Todo cruce entre grupos queda fuera de $\mathcal A_D$ y se cumple (R4).

Para controlar la prueba básica del máximo original se puede evitar el término de discrepancia de (R3). Escribamos $d(Z)=\sup_b|\Delta\Phi_b(Z)|$ para una alternativa con sus dos leyes. Por (R1), si $X,Y$ son independientes en cada modelo,
$$
                       d(\max(X,Y))\le d(X)+d(Y).
$$
En efecto se cambia primero la ley de $X$ fijando la de $Y$ y luego la de $Y$ con la nueva ley de $X$. No se requiere una comparación entre $X$ e $Y$. En cada paso, si $Z$ es el bloque aún conjunto, $X$ el grupo extremo y $Y$ el bloque restante, (S) dice que $d(Z)\le T(R,D)+d(\max(X,Y))$ tomando $X,Y$ independientes. Se paga $d(X)\le F(R_i)$ y se itera sobre **la diferencia de las leyes del bloque restante**. Con la supresión inicial y $j-1$ separaciones queda
$$
            |\Delta\Phi_b(M)|\le jT(R,D)+\sum_{i=1}^j F(R_i).     \tag{R5}
$$
Aquí $R_i\ge1$ abarca **los dos** intervalos del rectángulo $i$. Para (R5) sólo se necesitan (U) y (S) en el diámetro global, y (B) en los diámetros locales. Se ha evitado tanto (B) en la ventana grande como la hipótesis de acoplamiento y (4). Para perfiles recibidos por condicionamiento habría que acreditar la cobertura con los parámetros deseados y controlar por separado sus fallos.

La distinción con (7) es que allí se mide el **error** de cambiar al máximo de todas las copias independientes. Si se acota ese error por el triángulo al final de esta recursión, sin la supresión previa, sólo se obtiene $(j-1)T+2\sum_i F(R_i)$. Cuando se necesita el factor pequeño $\pi$ para dicho error se conserva (R3), que sí usa (4) y los acoplamientos de [39, §2].

## 5. Cambio de centro

Sea $A(x,y)=a+b_1(y-x)$, $\|A\|_\infty\le L$. En el acoplamiento $K'=K+A$, la variación de cada máximo y de cada prueba de parte positiva o negativa es a lo sumo $L$, también en $b=-\infty$ para la prueba básica. Para el máximo de dos copias independientes se añaden **simultáneamente** los mismos valores deterministas a ambas copias. Así cada uno de los costes de (U) y (S) es a lo sumo $2L$ incluso sin descuento.

Cuando $L\le D/8$, en $N_K\le D/4$ se tiene $N_{K'}\le3D/8$. Las colas dan cero en los dos núcleos y los términos suprimidos en (U) quedan por debajo de los conservados por al menos $D/4$ en ambos. En (S) se añade el evento de igualdad conjunta de las restricciones con las copias. Esa igualdad persiste tras el cambio de centro y en ambas versiones los cruces pierden. Las dos pruebas de máximos, completo e independiente, coinciden antes del cambio y también después. En el fallo se paga a lo sumo $2L$ por la diferencia de sus cambios. Así los tres costes están dominados por
$$
 2L\{U(R,D/4)+U(R,D)\}
      \le 2C_H(4^H+1)L(1+D/R^{\rho_0})^{-H}.
$$
Para $L\le C_0R^{\rho_0}$ y $D<8L$, basta $2L\le 2(1+8C_0)^H L(1+D/R^{\rho_0})^{-H}$. Esto prueba (8). En (S) la adición a una comparación previa se justifica escribiendo el coste como $|s(Q')-s(P)|$, con
$$
 s(J)=\mathbb E_J\Phi_b(M)-\mathbb E_{J^{\otimes2}}\Phi_b(M^{\rm ind}).
$$
Se intercala $s(Q)$. La segunda esperanza es cuadrática en la ley. Reemplazarla por una expresión lineal de $Q'-P$ perdería términos. Las condiciones $H\ge h$ y $\rho_0\le\rho$ permiten pasar al descuento de (1) cuando además se controla la amplitud $L$ con el tamaño disponible.

## 6. La cota de una sola ley y el rango de los niveles

Por (4) a todo nivel, con $s=R^{\rho_0}$ y $H>2$,
$$
 \mathbb E N_K^2
   \le 2C_H s^2\int_0^\infty t(1+t)^{-H}\,dt
   =\frac{2C_H s^2}{(H-1)(H-2)}.
$$
En (B) se resta $\Phi_b(m)$ en cada ley y se paga $\mathbb E N_K$. En las colas se paga $N_K$ sólo si se activa la cola. En (U) se paga a lo sumo $2N_K$ por la igualdad de los máximos deterministas y sólo en la discrepancia del §2. En (S) las dos versiones tienen valor de referencia $m=\max(m_1,m_2)$, por lo que la diferencia de las pruebas está acotada en módulo por $N_K+N_{K_1}+N_{K_2}$, y se anula salvo fallo del acoplamiento o de la cota en el núcleo conjunto. Para las dos copias bastan las normas en los rectángulos propios si sólo se han acoplado las restricciones. Sus momentos se dominan por los de la norma en $I^2$ usando las leyes marginales.

La desigualdad de Cauchy–Schwarz por cada ley da así $Cs(1+D/s)^{-H/2}$ en los tres casos, sin suponer independencia entre los errores y el evento malo. La suma en las dos leyes prueba (9). Como $R\ge1$, $\rho_0\le\rho$ y $H/2\ge h$, si $eR^p\ge C s$ con la constante adecuada se obtienen las cuatro pruebas. En el régimen de $eR^p$ pequeño no se recupera por esta vía el factor $e$.

**Variante con niveles ampliados.** Con (4) a todo nivel se puede mejorar el exponente $H/2$ a $H-1$. Para cualquiera de los errores no negativos $N$ anteriores y el evento malo $E$ correspondiente,
$$
 \mathbb E[N{\bf1}_E]\le D\Pr(E)+\int_D^\infty\Pr(N>t)\,dt
      \le C s(1+D/s)^{-(H-1)} .                                \tag{R6}
$$
En efecto $\Pr(E)\le C(1+D/s)^{-H}$ por el §2. El cálculo sirve también si (4) sólo se pide hasta $R^2$ en cada parámetro, **siempre que** para el mismo intervalo y la misma ley se permita todo parámetro mayor con constante uniforme. Para $t>R^2$ se toma $R'=\sqrt t$ en (4), con lo que la integral posterior a $R^2$ cuesta como máximo
$$
 C\int_{R^2}^\infty t^{-H(1-\rho_0/2)}\,dt
     \le C R^{2-H(2-\rho_0)}
     \le C s(1+D/s)^{-(H-1)}\qquad (D\le R^2).
$$
La convergencia se sigue de $H\ge2h+4$ y $\rho_0<1/2$. Esto sirve igualmente para el primer momento tomando $D=0$ en la integral. Si sólo se dispone de un rango finito de parámetros falta controlar el resto de la integral.

Este último reparo es real con un único parámetro fijo. Por ejemplo en $I=[0,1]$ con $R=1$, tomar $P$ puntual en $p_0$ y $Q$ en $p_0+A{\bf1}_{\{x=0\}}$ con probabilidad $2^{-H}$ y en $p_0$ en el resto. Para $A>1$ se cumple (4) hasta nivel uno con $C_H=1$ y el acoplamiento de separación es exacto porque a lo sumo un rectángulo ve la variable aleatoria. Sin embargo la prueba de media a entrada y salida cero cuesta $2^{-H}A$, arbitrariamente grande. Por eso hace falta el alcance que [39, §5] pide expresamente, una ampliación uniforme como en (R6) u otro control de momentos.
