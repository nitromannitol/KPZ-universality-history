# La pérdida por cambiar de destino después de una bifurcación

Se supone (CU) en un intervalo abierto. Todos los parámetros se eligen uniformemente para $\rho$ en un compacto interior $K$. Usamos los relojes ordinarios bilaterales y su equilibrio estacionario. Las alturas $h$ se centran por $+\rho x-vt$, los premios de camino llevan la diferencia de esos centrados. El premio de cada trayectoria usa el número efectivo de cobros. El valor en ausencia de camino es $-\infty$. La coordenada transversal absoluta es $x-ct$, $c=v'(\rho)$. En empates elegimos siempre el camino inferior.

## 1. Resultado

Sean $X,Y$ los caminos elegidos a los destinos $0,n$ a tiempo cero, con separación $(i,u)$ en el sentido de [palabra marcada](palabra_marcada.md). Usamos $(F,G)$ para las dos alturas finales y $P_t,Q_t$ para los premios futuros respectivos desde el corte $t$. Escribimos $X_t,Y_t$ en coordenadas físicas, tomando la posición posterior en épocas de marca. Para $u\le t\le0$ definimos
$$
                 D(t)=F-h(t,Y_t)-P_t(Y_t).
$$
Esta cantidad es no negativa, no decreciente y $D(0)=+\infty$. En efecto se puede seguir $Y$ entre dos cortes y luego cambiar de destino. La evolución de $h$ sobre $Y$ es exacta. Si $D(t')>D(t)$ con $D(t)<\infty$, todo óptimo desde $Y_t$ a $0$ debe estar separado de $Y$ desde $t'$ en adelante. De lo contrario se podría seguir $Y$ hasta el encuentro y ganar al menos lo mismo hacia $0$, por optimalidad de $Y$ en sus segmentos. Por orden, el camino inferior desde $Y_t$ hacia $0$ está entre $X$ e $Y$ siempre que tenga acceso.

**Teorema.** Sea $N=\log_2 n$ y $S_j=2^j$, $B_j=S_j^{1/3}$, $R_j=S_j^{2/3}$. Para cualesquiera $0<a<b<3/2$ y $\eta>0$ existen $\delta,\kappa>0$ tales que con probabilidad $\ge1-O(n^{-\kappa})$ se tiene $u+2^{bN}<0$ y
$$
 \boxed{\displaystyle
  \#\{j\in[aN,bN]\cap\mathbb Z:\ D(u+S_j)<\delta B_j\}\le\eta N.}
 \tag{Cambio}
$$
Los índices usan tiempo transcurrido desde la separación hacia el presente. El resultado es de frecuencia en las escalas de un punto aleatorio. No es una probabilidad de fallo de potencia en cada escala por separado.

## 2. Preparación de ensayos

Haremos la cuenta hasta $J_*=\lfloor(3/2-\epsilon)N\rfloor$ con $\epsilon>0$ chico, $3/2-\epsilon>b$. Su tamaño según $\eta$ se precisa al final y se fija **antes** de elegir las constantes de regularidad. Podemos suponer
$$
       n^{3/2-\epsilon/2}\le |u|\le n^{3/2+\epsilon},
                    \qquad |i-cu|\le n^{1+\epsilon}
 \tag{Zona}
$$
salvo probabilidad $O(n^{-\kappa_0})$ con $\kappa_0>0$ por (DosOrigenes), (OriM) y (TubM), como en [palabra marcada §2](palabra_marcada.md) para la ley ordinaria.

Fijemos primero centros deterministas $(z,u_0)$ de coordenadas enteras en volumen polinómico que incluyen $(i,\lfloor u\rfloor)$ en (Zona). Para éstos aplicamos [coronas §§2–3](coronas.md) en $aN\le j\le J_*$, salvo probabilidad $O(n^{-2})$ y exceptuando para cada centro a lo sumo $\epsilon N$ índices. Se repartirá ese presupuesto entre un número fijo de grupos. Los parámetros de los grupos se eligen sucesivamente. En lo que sigue se describe lo que se garantiza en los índices restantes, usando el centro de la separación. Sean $S=S_j,R=R_j,B=B_j$. Al dar fracciones temporales en esta preparación nos referimos a $u_0+\theta S$. La diferencia $|u-u_0|<1$ deja todos los márgenes utilizados para $n$ grande.

Llamamos **ensayables** a índices restantes con $D(u+S)\le B$. En tales índices se usará la losa de fracciones $[.2,.9]$. La rama $Y$ y la rama $X$ están en una ventana transversal compacta en unidades de $R$, y tienen módulo (ControlCamino), por el punto de partida en $i,i+1$ y sus déficits nulos. Esto se aplica también a los óptimos hacia $0$ desde puntos de $Y$ a tiempos entre $u$ y la fracción $.7$, cuando se miran desde su punto de partida hasta $.9$. En efecto se concatena la rama $Y$ anterior y el déficit hasta cualquier corte posterior es a lo sumo $D(u+S)\le B$. El control de los premios efectivos centrados en todo subintervalo de estos caminos es $\ge-C B$ por (Entorno) y el déficit. Todas las ventanas y constantes de esta etapa se fijan por las cotas de [coronas §2](coronas.md).

**Accesos y precios.** Se usan estas tres consecuencias en cualquier corte $t$ de fracción en $[.4,.65]$.

* Para los sitios a distancia $\le R$ de $Y_t$, tanto el puntaje $h(t,z')+P_t(z')$ como el análogo con $Q$ son al menos los máximos correspondientes menos $C B$. Para verlo se conserva la continuación desde la fracción $.9$ del óptimo que sale de $Y_t$ hacia cada destino. El tramo de $t$ a $.9$ tiene sus puntas en un compacto. Se requiere acceso y cota del valor absoluto centrado por $C B$ para todas las parejas en esas ventanas, por [coronas §3.1](coronas.md) en la losa $[.2,.9]$. Cambiar el sitio de partida en $t$ y mantener el de llegada en $.9$ cuesta a lo sumo $C B$ incluyendo las alturas en $t$. La cota análoga vale con $Q$ para **otro destino posterior** si su óptimo desde $h$ coincide con $Y$ por lo menos hasta $.9$. En este último caso se usa el sitio de $Y$ en $.9$.
* Todo óptimo hacia $0$ o $n$ desde esos sitios alcanza $.9$ en un compacto mayor prefijado, por el déficit $C B$ y (ControlCamino). Así, para ellos se conservan simultáneamente los óptimos al restringir los precios a ese compacto en $.9$. La altura en $.2$ puede truncarse en otra ventana compacta para los prefijos hacia esos mismos sitios en $t$, por (ControlCamino) hacia atrás. También se conservan los segmentos de $Y$ de $.2$ a $.9$ en las dos lecturas.
* Se fija una constante $C$ del tamaño necesario para (Datos) y (Salida) de [relleno §2](relleno.md) en torno a cualquier centro transversal de distancia a lo sumo $R/2$ de la rama en los cortes indicados, en una losa contenida en esas fracciones. Se usa la constante aditiva de (Entorno) y se aumenta la multiplicativa por la traslación. Todos estos parámetros se fijan antes de elegir la anchura y la duración de las franjas.


**Disponibilidad de franjas.** En el ensayo en la escala $S$ puede haber un camino $W$ hacia $0$ que salió de $Y$ en un ensayo anterior más pequeño, con déficit $\le B$ desde su partida. Suponemos que la partida y un aumento estricto de $D$ respecto de su valor al partir ya han ocurrido antes de la fracción $.2$. En ausencia de tal camino se pone $W=X$. En presencia de varios se puede tomar el que partió último, con desempate inferior. Desde su partida todos los anteriores están a su izquierda en sentido amplio por orden hacia $0$. Entonces $W$ queda estrictamente a la izquierda de $Y$ en $[.2,.9]$ y cumple todos los controles de camino anteriores, al prolongar desde la separación por $Y$.

Aplicamos (SinParCercano) de [estabilidad](estabilidad.md) en el tramo de fracciones $[.47,.54]$ para la altura truncada en $.2$, con la ventana de llegada en $.9$ que incluye a $Y$. El rival $W$ tiene premio en dicho tramo $\ge-C'B$ con $C'$ fijo por la primera parte de la preparación. Se puede garantizar, reduciendo $d>0$, una separación de al menos $dR$ en algún instante del tramo. Se usa [coronas §3](coronas.md), condicionando sólo en el pasado hasta $.2$. El ensayo cubre a la vez a todos los rivales con esas características. Se fija un paso global pequeño $\omega S$, con $\omega>0$ fijo según $d$ y (ControlCamino), para que en algún intervalo de la forma
$$
              [t_-,t_+]=[m\omega S,m\omega S+\alpha S],
       \quad m\in\mathbb Z,\quad 0<\alpha<\omega
$$
en las fracciones $[.4,.65]$ se conserve una separación mayor que $dR/2$. Basta un comienzo de la malla inmediatamente anterior a ese instante y usar el módulo. Para cada centro determinista hay sólo un número acotado de posibilidades, aun cuando se admite toda la recta en la malla global.

A todos estos comienzos aplicamos (Estabilidad), para la altura truncada en $.2$ como ambas entradas y pasando por el punto de $Y$ en $t_-$. La conclusión exigida es que los óptimos elegidos de equilibrio hasta los sitios en radio $20rR$ del punto de $Y$ en $t_-$ coincidan con $Y$ hasta la fracción $.3$. En efecto a ese tiempo tienen la misma posición por (Estabilidad), y se usa el prefijo común en la ley sin truncar. En cada $t_+$ aplicamos la versión inversa con entrada de referencia $Q$ y segunda entrada $P$ en $.9$, y también con $Q$ en ambas, con los truncamientos ya descritos. Pedimos que las continuaciones elegidas desde el radio $20rR$ de $Y_{t_+}$ hacia $0$ y hacia $n$ coincidan, a partir de la fracción $.8$, con las correspondientes desde $Y_{t_+}$. Se usa que $Y$ es también la trayectoria inferior leída hacia atrás desde los precios de $n$ hasta su punto en $.2$. La parte no truncada después de $.8$ se recupera por el sufijo elegido. Estas pruebas son de [coronas §3](coronas.md) con los pasados y los futuros por separado. Se fija $r$ suficientemente chico, $20r<\min(1,d/4)$, antes de fijar $\alpha$. La uniformidad de (Estabilidad) en fracciones en compactos lo permite. Se pide la prueba sólo para el $\alpha$ determinista que se utilizará.

Tomamos como centros de las franjas de radio $rR$ de [relleno](relleno.md) los múltiplos enteros de $rR/20$ en la coordenada transversal absoluta. Disminuyendo $\alpha$ según $r$ y el módulo, para una de las franjas $K_j$ en la losa indicada $Y$ permanece en su tercio central todo el tiempo y $W$ y todos los caminos a su izquierda la evitan. Para ello se elige el centro de malla más próximo a $Y$ en $t_-$. Las posiciones de $K_1$ del lema de relleno en ambos extremos están en los vecindarios de estabilidad. La lista determinista de franjas a ensayar por centro y escala tiene cardinal acotado independientemente de $\alpha$, pues $\omega$ ya está fijo.

Imponemos las propiedades siguientes a **toda** esa lista, antes de escoger la franja efectiva.

* En los relojes originales se tienen (Desvío) y el máximo superior $M B$ en $K_1$. Además se tienen las condiciones exteriores de [relleno §§1–2](relleno.md) para que al sustituir sólo la franja se logren los éxitos, incluido el adicional del final, con probabilidad $\ge p>0$. En efecto las probabilidades de fallo de los tres requisitos se hacen arbitrariamente chicas al elegir $\alpha$ pequeño por esa nota. Se vuelve a usar [coronas §3](coronas.md). La misma probabilidad condicional sigue valiendo dados todos los relojes exteriores a cualquier lista fija de esas franjas en tiempos disjuntos, con independencia de los rellenos.
* Para los niveles enteros $w\ge w_0$ con $\theta=2^{-w}$ y $\theta B\ge1$, ponemos
$$
       m_w=\left\lfloor \alpha S/[s_2(1+2\theta B)^3]\right\rfloor,
                \qquad s_w=\alpha S/m_w .
$$
Se usa $s_2$ grande fijo como en [estabilidad §5](estabilidad.md). Todo camino en el tercio central de una de esas franjas de premio centrado al menos $-C'B$ en su duración tiene al menos $m_w/2$ pasos de desplazamiento de índices acotado y premio efectivo $\le J_0 B_{s_w}$, en la malla de ancho $R_{s_w}$ y pasos temporales $s_w$. Los subíndices $s_w$ aquí son **duraciones**. Tomamos $C'$ suficientemente grande para $Y$ en cualquier subtramo de la preparación. Esto es (Moderado) de [anticoncentración §2](anticoncentracion.md). En efecto $m_w\asymp_{\alpha,s_2} 2^{3w}$, $m_w B_{s_w}\ge C'B$ para $w_0$ grande, y el número de índices iniciales en la unión es $O_{r,\alpha}(1+m_w^{2/3})$. El fallo $C e^{-k m_w}$ se suma en $w$. El costo es arbitrariamente chico para $w_0$ grande, de modo que esto también entra en el presupuesto de [coronas §3](coronas.md).

Llamamos **regulares** a los índices que pasaron las pruebas, incluida la parte no condicionada en $D$. En los ensayos sólo se usan las implicaciones anteriores cuando el índice regular cumple $D(u+S)\le B$. Quedan así a lo sumo $\epsilon N$ índices irregulares por centro en el éxito de probabilidad $1-O(n^{-2})$.


## 3. Costo conjunto de una lista fija

Fijemos índices $j_1<\cdots<j_k$ en el rango de §2. Para cada uno se fijan enteros $w_j\ge w_0$ y $l_j\ge1$ con $2^{-w_j}B_j\ge1$. Para índices seleccionados consecutivos $j<j'$ exigimos
$$
       j'-j\ge H,\qquad j+l_j\le j'-4
 \tag{Espacio}
$$
con $H\ge6$ suficientemente grande según las constantes ya fijadas. Fijemos también las $k$ franjas $K_j$ de la malla global de §2, con losas en orden y disjuntas. Se trata de datos deterministas, sin especificar el punto de separación.

Consideramos el suceso $E$ de que se den (Zona), el éxito de las pruebas de §2 con esos índices regulares, y para cada uno, escribiendo $D_j=D(u+S_j)$,
$$
        1+D_j\le 2^{-w_j}B_j,\qquad
        D(\min(0,u+2^{j+l_j}))>D_j ,
 \tag{Ensayo}
$$
y que las franjas prefijadas cumplan la selección de §2. Para cada $j$ se incluye como camino $W$ el óptimo inferior hacia $0$ desde la salida del ensayo inmediatamente anterior por $Y_{t_+}$ si hay tal ensayo. En efecto (Espacio) deja el aumento anterior antes de $.2$ del siguiente. La selección se entiende por las propiedades indicadas y puede ser determinista por primera elección en un orden fijo. En particular $X$ evita todas las franjas y cada continuación elegida desde $Y_{t_+}$ hacia $0$ evita todas las posteriores. Se escribe $t_\pm(j)$ para las fechas de la franja $j$.

Denotamos por $\mathcal O$ los relojes fuera de la unión de las franjas. Sea $\widehat E=\{\mathbb P(E\mid\mathcal O)>0\}$. Entonces
$$
                 \mathbb P(E)\le\mathbb P(\widehat E)
                          \prod_j C_* 2^{-w_j/2}.
 \tag{Cobro}
$$
Para probarlo, en el problema hacia $0$ prohibimos las franjas **posteriores** a la presente. Usamos los dos máximos con esas prohibiciones, uno $F_0$ evitando también la franja presente, otro $F_1$ con permanencia en ella de $t_-$ a $t_+$. En $E$ se tiene $F_0=F$ por $X$. Se tiene $F_1\le F_0$ y hay un testigo para $F_1$ de valor al menos $F_0-2^{-w_j} B_j$ que permanece en el tercio central, con la condición sobre sus pasos efectivos del §2. Basta tomar $Y$ hasta $t_+$, después la continuación inferior hasta $0$. Su pérdida es $D(t_+)\le D_j$. Para todas las listas se usa la misma ancla determinista anterior al rango de (Zona) ampliado, por [A] §3.2.

Estas condiciones sobre $F_0,F_1$ y el testigo se ensayan sin las demás condiciones de $E$. Se exige $F_0$ finito. No usan los relojes de las franjas posteriores. Fijados todos los relojes fuera de la presente, el umbral $F_0$ está fijado. Dentro de ella se aplica [anticoncentración §§2–3,6](anticoncentracion.md) como en [estabilidad §5](estabilidad.md). Se reemplaza cada una de las $O_{r,\alpha}(m_w^{5/3})$ cajas disponibles en su clase con probabilidad $1/m_w$. Se elige $w_0$ grande para que quepan las cajas. La mejora de un paso efectivo moderado produce una ganancia $\ge B_{s_w}>2^{-w}B_j$, con probabilidad de algún éxito $\ge p_0>0$ sobre el testigo. Se conserva el resto del camino y $F_1$ cruza $F_0$. El evento $F_1>F_0$ es creciente en estos relojes. Por la distancia de variación el costo de la prueba es a lo sumo $C m_w^{-1/6}\le C_*2^{-w/2}$. La constante no depende de la geometría fuera de la franja ni del número de prohibiciones futuras. Como se evita una franja exigiendo permanecer fuera en ambas posiciones de cada salto, no se mira ningún reloj de su interior.

Integramos primero la última franja, después la penúltima, etc., quedándonos siempre con $\mathbf1_{\widehat E}$ y las pruebas de índices menores, que son medibles fuera de lo que se integra. Esto prueba (Cobro). Aplicar directamente un producto de cotas condicionales en ambos lados habría sido injustificado.

## 4. Recuperación en orden inverso

Para cada exterior de $\widehat E$ salvo conjuntos nulos, tomemos una realización admisible de los interiores que da $E$. Basta razonar para cada realización original y después usar probabilidades condicionales, sin elegir un representante medible. En esta realización nos referimos a los caminos y datos como **originales**. Sustituimos las $k$ franjas por rellenos frescos independientes. Por §2, con probabilidad condicional al menos $p^k$ se obtienen todos los éxitos de [relleno](relleno.md) en las losas respectivas. En el argumento que sigue se usan esos éxitos, incluidos los del final del §2 de dicha nota. En la entrada de cada ensayo $j$, la alteración de todo el perfil tiene norma sup a lo sumo
$$
 (M+14 C)\sum_{i<j\text{ elegido}} B_i\le B_j
 \tag{Presupuesto}
$$
tomando $H$ grande por la progresión geométrica. La cota usa la contracción y las comparaciones para la entrada original, con la misma ancla.

Se conocen en el nuevo ambiente sólo las escalas y los enteros $l_j,w_j$, además de los destinos iniciales. Vamos a mostrar que la lista de posiciones y tiempos de las franjas pertenece a una lista calculable de a lo sumo
$$
                         \prod_j C_2\,2^{l_j}
 \tag{Listas}
$$
posibilidades. Al elegir una rama del procedimiento en la franja mayor se usan luego todas las franjas ya halladas en esa rama, aunque todavía no se conozca si fueron realmente las sustituidas.

**Problemas de recuperación.** Para el último ensayo los destinos son $0,n$. En general, una vez adivinadas las franjas superiores, en el ensayo $j$ usamos como primer problema el destino $0$ evitando todas las franjas adivinadas, con su premio completo en los demás lugares. Como segundo problema, si existe un siguiente ensayo $j'$, se usa una fila determinista en $t_-(j')$ cuya coordenada transversal está a $2rR_{j'}$ a la derecha del centro de la franja $j'$, redondeada al entero de fila inmediato superior. No se imponen restricciones al segundo problema. Su horizonte termina al comenzar la losa siguiente. Si falta acceso en alguna consulta se descarta esa rama de la enumeración.

Afirmamos lo siguiente sobre la rama de elecciones verdaderas.

* En el ambiente original, el ganador del primer problema sigue siendo $X$ y el valor sigue siendo $F$. El segundo ganador original coincide con $Y$ hasta la fracción $.3$ del ensayo siguiente, en particular hasta después de la fracción $.9$ del ensayo actual. Esto es la estabilidad hacia el pasado en $t_-(j')$, pues el destino auxiliar está dentro del radio $20rR_{j'}$ y a la derecha de $Y$ allí. Para el ensayo mayor se usa $Y$ directamente.
* En la salida $t_+(j)$, para los sitios a distancia $\le10rR_j$ del centro, las continuaciones inferiores originales hacia $0$ desde esos sitios coinciden desde $.8$ con la que parte de $Y_{t_+}$ hacia $0$, por estabilidad hacia el futuro. Por lo tanto evitan las franjas posteriores. Conservan el premio y la elección al imponer las prohibiciones. Los dos problemas cumplen (Salida) para la franja actual por §2, usando para el segundo la coincidencia de la rama original que se acaba de probar.
* En los relojes rellenados, **los datos futuros de los dos problemas de recuperación a partir de $t_+(j)$ son exactamente los mismos** que en los originales, incluidas las elecciones para los accesos posibles. En el primero todas las modificaciones posteriores ocurren dentro de regiones prohibidas. En el segundo no hay ninguna antes del destino. Así, por (Presupuesto), [relleno §2](relleno.md) obliga a ambos ganadores nuevos a visitar $K_j$, a tener sus puntas en $K_1$ durante la losa y a cobrar una marca común en la losa. No precisamos que esa marca esté en $K_j$.


**Cuándo se separan.** Sea $\tau=\min(0,u+2^{j+l_j})$. Es posterior a la fracción $.8$ y, si hay un ensayo siguiente, anterior al segundo destino. Desde $.8$ el primer ganador nuevo coincide con el óptimo inferior original hacia $0$ desde $Y_{t_+}$, pues la posición de salida está en la zona de estabilidad y el sufijo elegido es el mismo con las prohibiciones posteriores. En $\tau$ está estrictamente a la izquierda de $Y$ por (Ensayo) y $D(t_+)\le D_j$.

El segundo ganador nuevo, en cambio, está a la derecha de $Y$ en sentido amplio a tiempo $\tau$. Para el ensayo mayor es la estabilidad hacia $n$ desde la salida, pues la posición de salida está en el mismo vecindario. Para los otros, desde su posición nueva de salida consideremos en los relojes **originales** el óptimo inferior hacia $n$. Desde $.8$ coincide con $Y$ por la misma estabilidad. En el tiempo del destino auxiliar pasa por tanto a la izquierda de éste. El óptimo inferior desde esa posición de salida al destino auxiliar queda a la derecha en sentido amplio por orden de caminos con inicio común. Es precisamente la continuación del segundo ganador nuevo, ya que ese segmento no usa las sustituciones posteriores. La comparación se hace sólo hasta el destino auxiliar.

Las dos comparaciones valen desde $\tau$ hasta el segundo destino, incluida su época. En todo ese intervalo el primer camino está estrictamente a la izquierda de $Y$ y el segundo débilmente a su derecha. Se usa como separación observada $s'$ el supremo de los tiempos de coincidencia de los dos nuevos caminos hasta la época del segundo destino, descartando la rama si no se observó ninguno. Por el cobro común
$$
              t_-(j)\le s'\le\tau,\qquad
              0\le s'-t_-(j)\le 2^{l_j}S_j .
$$
Se pueden buscar estos caminos con el equilibrio ordinario nuevo, o desde una entrada común anterior al rango de tiempos de (Zona). Basta conservar las ramas del procedimiento con una separación observable en ese rango ampliado. En la rama verdadera la marca común en la losa garantiza esa separación.

**Cuenta.** La posición temporal inicial de la franja está en una lista de a lo sumo $2+\omega^{-1}2^{l_j}$ épocas de la malla global, leyendo $s'$. Para cada época basta mirar la posición del primer ganador nuevo en ella. El centro de la franja está a distancia a lo sumo $10rR_j$ de esa posición transversal, con paso de malla $rR_j/20$. Se retienen todas las posibilidades y se pasa al ensayo menor. Esto prueba (Listas). El procedimiento no usa la ubicación del centro original de la bifurcación, ni tiene que reconstruir los relojes anteriores a las sustituciones.

En particular, para escalas y niveles fijos, al sumar sobre las listas de franjas de malla que pueden intervenir,
$$
 \sum_{\text{franjas}}\mathbb P(\widehat E)
                    \le p^{-k}\prod_j C_2\,2^{l_j}.
 \tag{Recuperar}
$$
En efecto para cada lista fija sean $e=\mathbb P(E\mid\mathcal O)$ y $q$ la probabilidad condicional de que la enumeración la incluya en una realización ordinaria dado el mismo exterior. Con dos sorteos condicionales independientes, el argumento de recuperación da $e q\ge p^k e$. Luego $q\ge p^k\mathbf1_{\widehat E}$ y la probabilidad ordinaria de inclusión es al menos $p^k\mathbb P(\widehat E)$. El procedimiento es el mismo para todas las listas. Se suma y se usa (Listas) por realización, incluso si se cuenta toda la malla numerable. El desempate y las lecturas en conos finitos permiten las elecciones medibles. Si se incluye una rama imposible en una enumeración, se le exige igualmente el tope de opciones calculado desde una separación observada.

## 5. Selección de escalas

Fijamos $w_*$ grande respecto de $w_0$ y de las constantes finales de §§3–4. El entero $H$ de (Espacio) se escoge una vez y puede suponerse al menos seis. Ni $H$ ni las constantes de los costos en (Cobro) y (Recuperar) dependen de $w_*$. Supongamos que hay más de $\eta N$ índices en $[aN,bN]$ con $D_j<2^{-w_*-2}B_j$. Para $n$ grande los índices correspondientes cumplen $1+D_j\le2^{-w_*}B_j$. En todo el rango hasta $J_*$ consideramos los índices regulares que cumplen esta última cota. Hay más de $(\eta-\epsilon)N$.

Dividimos el rango completo en grupos máximos consecutivos con $D_j$ constante, incluyendo los índices descartados en la prueba de regularidad. En cada grupo que contenga algún índice regular con la cota, tomamos el **último** de ellos y ponemos
$$
             w_j=\left\lfloor\log_2\frac{B_j}{1+D_j}\right\rfloor.
$$
Si el grupo tiene $m$ índices regulares con la cota, $w_j\ge w_*+\lfloor(m-1)/3\rfloor\ge m/3$, pues dentro del grupo la razón crece por $2^{1/3}$ a cada paso. Así la suma de los $w_j$ tomados es al menos $(\eta-\epsilon)N/3$.

Para cada elegido se toma $l_j$ como el número de pasos hasta el primer índice con valor estrictamente mayor. En el grupo final, si se eligió un índice suyo, se usa como extremo $\lceil(3/2+\epsilon)N\rceil+1$, de modo que $\tau=0$ por (Zona). Dentro de un grupo seleccionado, detrás del último índice tomado sólo hay irregulares porque la razón allí sigue aumentando. En particular
$$
                \sum (l_j-1)\le3\epsilon N+3.
$$
Descartamos los grupos con $l_j>w_j/16$. Si $w_*\ge32$, esto elimina peso a lo sumo $32(3\epsilon N+3)$, ya que allí $w_j<32(l_j-1)$. Fijando desde el comienzo $\epsilon<\eta/2000$ además del margen de §2, para $N$ suficiente queda una suma de al menos $\eta N/5$. Esta eliminación **precede** a la elección de la clase espaciada. Se enumeran los grupos restantes en orden y se toma la clase de su número de orden módulo $H$ con mayor suma de $w_j$. Hay al menos $H-1$ grupos intermedios entre elegidos consecutivos de esta clase. Esto asegura (Espacio), incluida la holgura después del aumento. La suma seleccionada es al menos $\eta N/(5H)$.

Las franjas requeridas para esa lista existen por §2, ahora de menor a mayor índice. En particular (Ensayo) asegura la separación del rival del ensayo anterior antes de buscar la franja siguiente. Para cualquier lista de índices y niveles, uniendo ya sobre las franjas, (Cobro) y (Recuperar) dan la cota
$$
                 \prod_j C_3\,2^{l_j-w_j/2}
                 \ \le\ \prod_j C_3\,2^{-7w_j/16}.
$$
Se retira el factor $2^{-\sum w_j/8}\le2^{-\eta N/(40H)}$. La unión restante se acota por
$$
         \left(1+\sum_{w\ge w_*} C_3 w\,2^{-5w/16}\right)^{2N}
$$
contando incluso todos los subconjuntos del rango, y a lo sumo $w$ retrasos por nivel. Tomamos $w_*$ suficientemente grande para que el producto sea $O(n^{-\kappa})$ con $\kappa>0$. Al agregar los fallos de regularidad y de (Zona) se concluye (Cambio) con $\delta=2^{-w_*-2}$. La elección de $\epsilon$ no necesita conocer el valor de $H$, que puede depender de las constantes obtenidas después de fijar $\epsilon$.

