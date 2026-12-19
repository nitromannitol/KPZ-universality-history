# Visitas con sustracción de una función afín y separación de caminos

**13 de diciembre de 2026.** Lema para superar el umbral $9/11$. Se supone una cota centrada para las visitas **completas** hasta una altura. Se deducen controles para las visitas de intervalos con duración variable y la versión de [14] necesaria con esa sustracción. Se mantiene la ley de Poisson independiente por filas, y la simultaneidad en ventanas polinómicas de [08].

## 1. El costo que se restringe

Sean $3\le Y<6$ fijo, $\ell\le H_*\le\ell^Y$, $q_h=h/\ell$, $s_h=\sqrt\ell\,h^{1/3}$, $w_h=s_h^2$, $B_h=1+\sqrt{q_h}$. Las pendientes temporales se comparan con $\ell$ en compactos fijos ampliables. Usamos
$$
 p(\tau)=(1+\sqrt\tau)^{-2},\qquad d(\tau)=\kappa p'(\tau)<0,\qquad
 \rho(x)=x^2+\ell^{-1/2}|x|+\ell^{-10}.
$$
En particular $|d(\tau)|\le C\ell^{-2}$ y $|d'(\tau)|\le C\ell^{-3}$. Sea $v$ un centro determinista boreliano que cumple
$$
 0\le v(\tau)\le C/\ell,\qquad
 \ell|v(\mu)-v(\tau)-d(\tau)(\mu-\tau)|
 \le C_\alpha\ell^\alpha\rho((\mu-\tau)/\ell)
                      \quad\text{para todo }\alpha>0 .           \tag{A}
$$
Puede depender de $\ell$. Sea $0<\theta<\min(1/100,(1-Y/6)/20)$. Suponemos la estimación simultánea para toda altura $h\le H_*$ y toda caja de pendiente comparable $\lambda$,
$$
 |D_{\rm total}-h v(\lambda)|\le C_\theta\ell^\theta B_h.          \tag{D}
$$
La potencia de excepción se toma arbitraria. Si la estimación está disponible con cualquier pérdida de potencia, se puede elegir $\theta$ arbitrariamente pequeño en esta nota.

En un intervalo $I$ de filas, incluida la posibilidad de que sea vacío, para una cadena con tiempos de cruce fijados sea $V_I$ su duración efectiva, la suma de las duraciones de sus filas. Sea $E$ un subconjunto de las filas inicial y final de la caja que pertenezcan a $I$. Esas filas se cargan igual que las demás de $I$, pero quedan exentas de la visita obligatoria. Para una referencia $\tau$ definimos
$$
 C_\tau(I,V_I)=|I|v(\tau)+d(\tau)(V_I-\tau |I|),\qquad
 T_{I,E}^\tau=\min_\gamma\left\{\operatorname{def}(\gamma)-C_\tau(I,V_I(\gamma))\right\},
                                                                    \tag{1}
$$
exigiendo las visitas a $I\setminus E$. La pérdida es relativa al libre de la caja y se minimiza también en los cruces. Escribimos $T_I^\tau$ si $E$ es vacío y se pone $+\infty$ en inviabilidad. Los tiempos de corte usan los dos límites de cada marca. El mínimo se alcanza si hay un camino, pues al desdoblar los tiempos de la palabra finita en sus dos lados se trabaja en una unión finita de intervalos compactos ordenados, con proyección continua al tiempo real. El orden de las coordenadas es cerrado. Las cuentas son constantes en cada trozo entre marcas, incluidos los lados pertinentes. Así los problemas se reducen a poliedros compactos con objetivo afín y las variables son medibles. Las representaciones con varias filas de duración cero usan el mismo orden de lados.

Con los cruces de una partición conservados, las duraciones se suman por filas, y los términos $C_\tau$ se suman exactamente. En particular la restricción de un óptimo de (1) a una subfranja es óptima entre sus cruces, con los conjuntos intersecados y la misma referencia, por sustitución. Si $I$ comprende toda la caja y $E$ es vacío, la sustracción es constante en el problema. En ese caso $T_{\rm total}^\lambda=D_{\rm total}-h v(\lambda)$.

## 2. Visitas de intervalos a partir de (D)

En una caja de altura $h\le H_*$ y pendiente $\lambda$, para toda referencia comparable $\tau$, $\Delta=|\lambda-\tau|/\ell$, y $l=|I|$, se tiene simultáneamente
$$
 |T_{I,E}^\tau|\le
 C_{\theta,\alpha}\big(\ell^\theta B_l+\ell^\alpha q_l\rho(\Delta)\big)
                      \qquad(\alpha>0).                          \tag{2}
$$
Para $l=0$ el costo es cero. Las cuentas de escala que usaremos son
$$
 q_l(l^{-2/3}+\ell^{-1/2}l^{-1/3}+\ell^{-10}+\ell^{-5/2})
       \le C B_l \qquad(1\le l\le\ell^6).                         \tag{3}
$$
En efecto el segundo sumando es $q_l/s_l\le\sqrt{q_l}$ y el último se compara por $\sqrt{q_l}\le\ell^{5/2}$.

**Signo alto.** Imponemos los cruces libres en ambos extremos de $I$ y visitamos todas sus filas en esa subcaja. Si $l\ge\ell$, su pendiente $\mu$ cumple $|\mu-\lambda|/\ell\le K l^{-1/3}$ por [08, (2)]. El costo es $\le C_\theta\ell^\theta B_l+l v(\mu)-C_\tau(I,\mu l)$. Se aplica (A) con un exponente menor que $\min(\alpha,\theta)/4$, y (3). Si $l<\ell$, se amplía $I$ si hace falta hasta altura $\min(h,\max(l,\lceil\Lambda^{12}\rceil))$ conservando la restricción canónica en el exterior. Por [08, (2)] o por ser la caja completa, la pendiente es comparable. Se imponen todas las visitas en esa ampliación. El costo sin sustracción es $\le C_\theta\ell^\theta$, y como la duración total de la ampliación es $\le C\ell^2$, el módulo del término sustraído es acotado. En este rango se puede obtener cualquier pérdida $\ell^{\theta'}$ por [06, §2] y [08, (5)].

**Signo bajo.** Por $d<0$ se tiene siempre $C_\tau(I,V_I)\le C l/\ell$. Para $l\le 2\ell$ esto basta. Si $l>2\ell$ y el valor de una rival es negativo, su déficit bruto $b$ es $\le C q_l$. Pongamos $J=I\setminus E$. Es un intervalo de longitud $l'\ge l-2$ y $C_\tau(I,V_I)\le C_\tau(J,V_J)+C/\ell$. Por [08, (2)] en $J$ la pendiente $\mu=V_J/l'$ es comparable, pues
$$
 (l')^{-1/3}\sqrt{\Lambda+b/s_{l'}}\le K l^{-1/3}+C\ell^{-3/4}.
$$
Liberamos $J$ entre los mismos cortes. El déficit restante $b'\ge0$ es a lo sumo $b$, y $b\ge b'+D_{\rm total}^J$ por sustitución. Aplicando [08, (2)] otra vez, a la cadena liberada,
$$
 \Delta_J=|\mu-\lambda|/\ell
     \le K l^{-1/3}+C\sqrt{b'/(\sqrt\ell\, l)} .                  \tag{4}
$$
Así, por (D) y (A) con $0<\alpha'<\min(\theta,\alpha)/5$,
$$
 b-C_\tau(I,V_I)\ge b'-C_\theta\ell^\theta B_l
     -C_{\alpha'}\ell^{\alpha'}q_l\big(\rho(\Delta)+\rho(\Delta_J)\big)-C/\ell .
$$
El término de $\Delta_J$ que proviene del primer sumando de (4) cuesta $\le C_\theta\ell^\theta B_l$ por (3). El cuadrado del segundo da $C\ell^{\alpha'-3/2}b'$ y su contribución lineal satisface
$$
 C\ell^{\alpha'-1/2}q_l\sqrt{b'/(\sqrt\ell\,l)}
       \le b'/4+C'\ell^{2\alpha'}q_l\ell^{-5/2}.
$$
Se absorbe mediante (3) y $b'$. Esto prueba (2). Como consecuencia, cuando $\Delta\le K h^{-1/3}$ se tiene $|T_{I,E}^\tau|\le C_\theta\ell^\theta B_h$ para todo intervalo, aunque su longitud sea menor que $h$.
## 3. Separación con referencia común

Fijemos una canónica de una caja madre de pendiente $\lambda$, una franja de altura $h\le H_*$ y una rival óptima de (1) entre sus propios tiempos en esa franja, con referencia $\tau$ tal que $|\tau-\lambda|/\ell\le K h^{-1/3}$. Si son disjuntas en marcas, vale la conclusión simultánea [14, (1)] para $h\ge\ell^{19/10}$. Los polilogaritmos de proximidad pueden fijarse arbitrariamente. No es necesario suponer pendiente comparable para la rival en la franja original.

Para verificarlo revisamos los dos lugares de [14] que usaban el costo de visitas.

* En la base de [14, §4], la falta de la fracción requerida da dos cortes cercanos a los libres a distancia $\asymp h$ uno de otro. La pendiente de la subcaja rival es entonces la de la madre con error relativo $O_{\log}(h^{-1/3})$. En ella el déficit bruto es $\le C q_h+C_\theta\ell^\theta B_h$ por (2) y la cota superior de $C_\tau$. Este déficit dividido por $s_h$ decrece como potencia en $h\le\ell^2$. Se aplica la misma separación de [08, §3] y persistencia en la vecindad del corte.
* Para los nueve cortes de [14, (4)], sean $U$ la caja de la rival entre primero y último y $U_i$ las ocho cajas entre cortes sucesivos. Se respetan los lados de los tiempos de la rival. Las pendientes de todas difieren relativamente de $\tau$ en $O_{\log}(l^{-1/3})$, con $l$ la escala de los hijos de [14, §3]. Al liberar las ocho visitas **de los ocho tramos**, es decir, todas las exigencias en ellos, el déficit restante frente al libre de $U$ es exactamente
$$
 T_{I,E}^{\tau,U} -\sum_{i=1}^8 T_{I_i,E_i}^{\tau,U_i}.
$$
En efecto las restricciones son óptimas para (1) y las sustracciones se anulan al restar. Este déficit es $\le C_\theta\ell^\theta B_{\lceil l\rceil}$ por (2) y (3). Como $B_l/s_l\le C(\ell^{-1/2}+l^{1/6}/\ell)$ y $l\le\ell^Y$, es $\le s_l\ell^{-\chi/2}/2$ para algún $\chi>0$ fijo, por ejemplo $\chi=\tfrac12\min(1/3,1-Y/6)$. Esta es la única cota de proximidad de las visitas necesaria en la sustitución de los ocho tramos.

Los ensayos de [14, (2), (3), (6)] no requieren conocer duraciones ni referencia de la rival, sólo la pérdida de la cadena ya liberada y la proximidad de sus cruces. No se suma sobre referencias en las probabilidades. Se conserva la referencia al pasar a un hijo en la inducción de proporciones, y el requisito de proximidad se debilita cuando la altura decrece. La prueba de [14, §§3–4] da por tanto al menos $h\ell^{-\eta}$ cortes a distancia $\ge \ell^{-\eta}w_h$ para $\eta>0$ arbitrariamente pequeño. En particular esta separación vale cuando el costo local ordinario se refiere a visitas completas, pues asignar la sustracción en todas las filas no cambia el óptimo en una caja con tiempos fijos.
## 4. Imponer un corte

Sea una raíz determinista de $M$ filas de pendiente $\lambda$, un padre determinista en filas de altura $\ell^{1+c_1}\le H\le H_*$ para $c_1>0$ fijo, con dos hijos deterministas de altura $\ge c H$, $c>0$ fijo. En cada franja se usan los cruces de la canónica raíz. Para una referencia $|\tau-\lambda|/\ell\le K M^{-1/3}$ y el intervalo $I$ de visitas de la raíz se usa
$$
 X^\tau=T_{I_1}^{\tau,1}+T_{I_2}^{\tau,2}-T_{I_P}^{\tau,P}\ge0      \tag{5}
$$
con intersecciones con las franjas. La desigualdad es por concatenación y aditividad entre los cortes de la canónica. Se ponen cero los incrementos en inviabilidad de alguna de las tres cajas. Con la altura mínima indicada ello sólo sucede en la excepción arbitraria. El rango en altura es esencial para (8), como ilustra el contraejemplo de tres filas de [revisión de 22, §1](revision_22.md). No se exime ninguna fila en las tres cajas de (5).

Se tienen simultáneamente en las selecciones de tiempos canónicos, en el evento de las cotas de §2 y de regularidad,
$$
 X^\tau\le C_\theta\ell^\theta B_H .
                                                                    \tag{6}
$$
En efecto la pendiente de cada una de las tres cajas es próxima a la referencia con error relativo $\le K H^{-1/3}$ por [08, (2)]. En media para cualquier $\epsilon>0$,
$$
 \mathbb E X^\tau\le C_{\epsilon,\theta}\ell^{2\theta+\epsilon}
                \left(1+q_H/s_H\right).                           \tag{7}
$$
Si $I$ contiene al padre, $X^\tau$ coincide exactamente con el incremento ordinario $X$ de [10, (3)], y se tiene en ese caso
$$
 \mathbb E X\le C_{\epsilon,\theta}\ell^{2\theta+\epsilon} q_H/s_H .
                                                                    \tag{8}
$$
Para el incremento ordinario (6) y (8) no requieren fijar una referencia, pues se puede usar $\lambda$. (7)–(8) son uniformes en las elecciones deterministas indicadas.

### Anclas y filas ya visitadas

Se repite la elección de anclas de [14, §5] para $\pi$ y un óptimo de (1) del padre. Se usa la menor escala diádica $h=H,H/2,\ldots$ con dos anclas a distancias en filas entre $c'h$ y $h$ del corte, admitiendo los extremos ficticios en la mayor, con $0<c'<\min(c/2,1/8)$. Se detiene en $[\ell^\zeta,2\ell^\zeta)$ con $0<\zeta<1/20$ incluyendo ese tamaño como mínimo de la búsqueda. El tramo interior entre anclas tiene altura $\asymp h$, incluye las filas de las marcas reales y excluye las propias marcas conservadas, como en [10, §2.1]. Por ser marcas de $\pi$ sus tiempos quedan encerrados entre los cortes contiguos de las filas correspondientes. Las pendientes entre anclas y a ambos lados del corte de $\pi$ difieren de la de la raíz en un error relativo $O_{\log}(h^{-1/3})$ por [08, (2)]. La canónica es libre en la caja central por sustitución.

En el tramo interior se cobran **todas** las filas del intervalo original que pertenecen a él, incluidas las dos filas de las anclas si correspondieran. Se eximen de visitas únicamente las que tienen marca real congelada. La rival restringida minimiza entonces (1) con ese $E$. Al variar el tramo, la duración cargada en las partes exteriores de las filas de las anclas no cambia. El término constante por fila que se asignó al tramo no depende tampoco de la sustitución. Por tanto las diferencias de costos entre dos elecciones del interior coinciden exactamente con las diferencias de los costos en el padre. No se retira la sustracción de una fila entera por el mero hecho de que ya tenga una visita. Una ancla ficticia conserva también su exigencia de visita.

Se imponen dentro de las anclas los dos óptimos para (1) con las exigencias y exenciones intersecadas y el cruce intermedio fijado al de $\pi$. Se prolonga con los dos tramos exteriores de la rival. Su costo, menos el anterior, acota el incremento de (5) por arriba. Es la diferencia entre la suma de los dos $T$ locales y el central, gracias a la aditividad del libre central en el cruce de $\pi$. Por (2) se obtiene
$$
 X^\tau\le C_\theta\ell^\theta B_h .                             \tag{9}
$$
Para $h<\ell$ se usa el tope de tamaño pequeño de §2, que vale también a alturas hasta $4\ell$ por [06, §2], (SP) y el costo de duración acotado entre esos tiempos.

### Precio al liberar un segundo cruce

Si $h$ no es la escala mínima de la lista, en algún lado el tramo de distancias $0.6 c'h$ a $0.9 c'h$ no tiene marcas comunes. Se elige cualquier corte de ese tramo y se conservan los tiempos de la rival en las anclas y en ese corte. Sea $b$ el déficit bruto en el tramo central y $b'$ el que queda al liberar las dos partes entre esos tiempos. Por §2 y $d<0$,
$$
 b\le C q_h+C_\theta\ell^\theta B_h .
$$
Si $h<\ell$ basta $b'\le b\le C_\theta\ell^\theta$. Si $h\ge\ell$, las dos partes son de alturas comparables con $h$ y tienen pendientes comparables por [08, (2)] en el tramo central con déficit $b$. Se tiene en efecto
$h^{-1/3}\sqrt{\Lambda+b/s_h}=o(1)$, por $q_h/(\sqrt\ell\,h)=\ell^{-3/2}$ y $B_h/s_h\lesssim\ell^{-1/2}+h^{1/6}/\ell$. Denotando por $\Delta'$ el máximo de las diferencias relativas de ambas pendientes respecto de $\tau$, se tiene por [08, (2)] para $b'\le b$
$$
 \Delta'\le K h^{-1/3}+C\sqrt{b'/(\sqrt\ell\,h)} .
$$
Por la misma identidad de liberación de §3 con dos tramos y por (2),
$$
 b'\le C_{\theta,\alpha}
      \big(\ell^\theta B_h+\ell^\alpha q_h \rho(\Delta')\big).
$$
Tomamos $\alpha<\theta/5$. La absorción de §2 con (3) da
$$
 b'\le C_\theta'\ell^\theta B_h .                                \tag{10}
$$
Prolongando con las marcas congeladas y con $\pi$ en el exterior se conserva el cruce de la rival en la raíz, al mismo déficit $b'$ frente al libre. La pérdida de las visitas no aparece dos veces.

### Ensayos y suma

En $h\ge\ell^{39/20}$ se aplica la separación de §3 antes de liberar, en el tramo sin marcas comunes, con márgenes en la raíz $\gtrsim h$. Se obtiene para cualquier $\eta>0$ pequeño una multiplicidad $\gtrsim h\ell^{-\eta}$ de cortes separados a distancia $\gtrsim w_h\ell^{-\eta}$. Cada uno da después de liberar un testigo de (10). Se aplica [08, (4)] a escala comparable con $h\ell^{-3\eta/2}$ en los $O(h)$ candidatos. La separación conserva margen de potencia en el cociente de déficits, por la elección de $\theta$ y tomando $\eta$ pequeño según $Y$. Multiplicando por (9) y dividiendo por la multiplicidad necesaria, el gasto por escala es
$$
 K C_\theta\ell^{2\theta+3\eta/2} B_h^2/s_h
      \le K C_\theta'\ell^{2\theta+3\eta/2}q_h/s_h .               \tag{11}
$$
En $\ell\le h<\ell^{39/20}$ se obtiene lo mismo usando la malla de [08, §3] con el déficit bruto, pequeño frente a $s_h$ como en [14, §5]. Los gastos suman hasta $H$ por la progresión de $q_h/s_h$.

En $h<\ell$ con visitas parciales, la condición de omisión usada en [14] podría fallar porque la duración cobrada cambia con el cruce. Para (7) basta el tope de (9) en estas escalas, sin usar probabilidad pequeña. Si todas las filas del padre están exigidas, el óptimo del padre lo es para el déficit ordinario, también al restringir entre las anclas con las visitas ya realizadas exentas. La sustracción del tramo completo es constante. De modo que $X>0$ exige una omisión de la canónica allí. Se cobra el número de omisiones a distancia $\le h+2$ del corte de división por [08, (4)] en cada lado del ensayo de separación, exactamente como en [14, §5]. Se usa $H\ge\ell^{1+c_1}$ para los márgenes de [01, §5]. El gasto en tamaños menores que $\ell$ es a lo sumo
$$
 K C_\theta\ell^{2\theta}(\ell^{-1+\zeta}+\ell^{-5/6})
       \le K C_\theta'\ell^{2\theta}q_H/s_H .
$$
En la mínima escala se cobró la sola omisión. Las excepciones de regularidad del incremento se pagan por momentos de las marcas y la magnitud polinómica de los términos afines. Tomando $\eta$ pequeño según $\epsilon$ y absorbiendo logaritmos concluyen (7)–(8).

## 5. Dependencia en (D)

La formulación (1) se usa para tener una estimación de visitas parciales que hereda la duración de cada testigo específico. En (7) la constante por corte podrá absorberse cuando $H\gtrsim\ell^3$. En los incrementos de lectura local usados para construir centros se necesitan sólo visitas completas y por eso se dispone de (8). Siempre se aplica este resultado en una altura en que (D) ya está disponible. Al comienzo del procedimiento, hasta $\ell^3$ se puede tomar directamente [14, (7)] con [16] en los incrementos ordinarios, sin anticipar (A).
