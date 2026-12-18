# Pérdida por cambio de destino en las escalas propias

**Sin (CU).** Para los dos destinos $0,n$ en tiempo cero, en equilibrio ordinario, sean $X,Y$ los dos óptimos inferiores y $(i,u)$ su separación. Tomamos las definiciones de [cambio de destino §1](../cambio_destino.md), en particular $D(t)$ es la pérdida para el destino cero al obligar a pasar por $Y_t$ con la altura de equilibrio a tiempo $t$. Es no decreciente para $u\le t\le0$, con $D(0)=\infty$. Si $D(t')>D(t)$, $t'>t$, todo óptimo desde $Y_t$ hacia cero evita $Y$ a partir de $t'$ por posibilidad de intercambio. El inferior queda a su izquierda.

Escribimos $S_j=2^j$, $B_j=B_{S_j}(r)$, $R_j=B_j^2$, $T_n=t_r(\sqrt n)$, $N=\log_2 n$. Para $0<a<b<1/(2\Theta)$ y $\eta>0$ hay $\delta,\kappa>0$ fijos tales que salvo probabilidad $O(n^{-\kappa})$,
$$
       u+2^{bN}<0,\qquad
       \#\{j\in[aN,bN]\cap\mathbb Z:D(u+S_j)<\delta B_j\}
                         \le\eta N .
 \tag{CambioLibre}
$$

## 1. Preparación

Por [ramas §3](ramas.md) en la ley ordinaria podemos exigir, salvo una probabilidad inversa de potencia,
$$
     n^{-\epsilon/2}T_n\le |u|\le n^\epsilon T_n,\qquad
                  |i-cu|\le n^{1+\epsilon}.
$$
Se llega hasta el índice $J_*=\lfloor\log_2 T_n-\epsilon N\rfloor$ con $\epsilon>0$ fijado en §3 antes de las constantes de regularidad, menor que $(1/(2\Theta)-b)/2$. Así $J_*>bN$ y el rango tiene longitud $O(N)$ por (Reloj).

Aplicamos [coronas §§2–3](coronas.md) al centro $(i,\lfloor u\rfloor)$ previo ensayo en todos los centros enteros del volumen polinómico resultante. Se permiten $\epsilon N$ excepciones y probabilidad de fallo global $O(n^{-2})$. Se conservan los requisitos de [cambio de destino §2](../cambio_destino.md) con los siguientes controles.

1. Cuando $D(u+S_j)\le B_j$, las ramas desde la separación y las continuaciones inferiores hacia cero desde la rama derecha hasta fracción $.7$ tienen déficit en cualquier subtramo hasta $.9$ a lo sumo $B_j$. Por (CaminoLibre) y (EntornoLibre) se obtienen el compacto para los extremos en unidades $R_j$, el módulo con exponente $\theta$ y el piso $-C B_j$ de premio. El precio desde cualquier punto a distancia $\le R_j$ de la rama derecha a fracciones en $[.4,.65]$ cuesta a lo sumo $C B_j$ respecto del óptimo, hacia cualquiera de los destinos. Se conserva la continuación desde $.9$ y se aplica [regularidad](regularidad.md) a todos los puentes de la ventana. Esto sirve también con un segundo destino cuyo ganador original coincida con $Y$ hasta $.9$. El mismo control del déficit permite truncar la entrada en $.2$ y los precios futuros en $.9$ en compactos fijos. Se toma $C$ grande para los requisitos de [relleno §3](relleno.md).

2. Se toma como rival $W$ la continuación inferior hacia cero desde la salida de un ensayo anterior sobre $Y$ si ya se produjo un aumento estricto de $D$ antes de $.2$, y $X$ en ausencia de tal ensayo. En el primer caso tiene déficit en el tramo acotado por el presupuesto anterior $\le B_j$, y los rivales de ensayos más antiguos quedan a su izquierda por orden. Con [estabilidad §2](estabilidad.md) en $[.47,.54]$ se logra separación $d R_j$ de $Y$ en algún instante para todos los rivales admisibles. Así una franja de la malla global de paso temporal $\omega S_j$ y espacial $r_0 R_j/20$, radio $r_0 R_j$ y duración $\zeta S_j$, contiene a $Y$ en el tercio central y evita a $W$ y los caminos a su izquierda. Se elige $\omega$ por $d$ y (CaminoLibre), después $20r_0<\min(1,d/4)$ suficientemente chico para las pruebas de [estabilidad §3](estabilidad.md), después $\zeta<\omega$ pequeña. Los prefijos elegidos por el desempate inferior desde la historia de equilibrio hacia la vecindad de radio $20r_0 R_j$ a la entrada de la franja coinciden con $Y$ hasta $.3$. Desde la vecindad a la salida, los sufijos elegidos por el mismo desempate hacia cada uno de $0,n$ coinciden desde $.8$ con los respectivos elegidos desde la posición de $Y$. Se usa una prueba condicional dada la entrada en $.2$ y por separado pruebas inversas dados los precios en $.9$. Para un centro determinista cuya lista de precios viables esté vacía se declara vacua la prueba condicional correspondiente. En su uso hay acceso por la continuación descrita en el primer punto. La cantidad de pruebas por centro e índice es acotada independientemente de $\zeta$. En toda la lista se exigen las condiciones originales y exteriores de [relleno §3](relleno.md) con probabilidad arbitrariamente alta al disminuir $\zeta$. Son ensayos de relojes a un lado del tiempo central, con fracciones en $[.2,.9]$.

3. Para $w\ge w_0$ y $2^{-w}B_j\ge1$ se usan en **cada** franja de esa malla pertinente al centro los pasos de (ElegirPasos) con $b'=2^{-w}$,
$$
            m_w=\lfloor c_* 2^{w/\Theta}\rfloor,\qquad
                 s_w=\zeta S_j/m_w .
$$
Así $B_{s_w}>2^{-w}B_j$ y $m_w B_{s_w}\ge C B_j$ para $w_0$ grande. Exigimos (ModeradoLibre) para todos los caminos con el piso $-C B_j$ en el tercio central. El fallo se suma en $w$ por la cota $C'(1+m_w^{2\Theta})e^{-d' m_w}$ y se hace arbitrariamente chico al aumentar $w_0$.

La regularidad se refiere a las pruebas en los relojes y perfiles originales. Los auxiliares de (PasadoCorto) sólo se usan para acotar el costo de los fallos. Las condiciones de los caminos se aplican como implicaciones, sin condicionar en la separación ni en las pérdidas.


## 2. Lista fija y recuperación

Usamos enteros $w_j\ge w_0$, $l_j\ge1$ y franjas prefijadas para índices crecientes $j$ con
$$
           j'-j\ge H,\qquad j+l_j\le j'-4
$$
en cada pareja consecutiva, y las exigencias de (Ensayo) del [argumento original §§3–4](../cambio_destino.md),
$$
        1+D_j\le2^{-w_j}B_j,\qquad
        D(\min(0,u+2^{j+l_j}))>D_j,\qquad D_j=D(u+S_j).
$$
En cada franja exigimos las propiedades elegidas arriba con el rival del ensayo inmediatamente anterior. Para el evento conjunto $E$ con la regularidad requerida, la zona y estas condiciones, sea $\widehat E$ el suceso de probabilidad condicional positiva dados los relojes exteriores a todas las franjas. Las dos cuentas de aquella prueba dan ahora, con $\gamma=(1/2-\Theta)/\Theta>0$,
$$
 \mathbb P(E)\le\mathbb P(\widehat E)\prod_j C_* 2^{-\gamma w_j},
 \qquad
 \sum_{\rm franjas}\mathbb P(\widehat E)
                    \le\prod_j C_2 p^{-1}2^{l_j}.
 \tag{ListaLibre}
$$

Para la primera, prohibimos hacia cero las franjas posteriores a la ensayada. El máximo evitando además la presente queda fijado por el exterior de ésta y es el valor óptimo original en $E$, por $X$. El máximo restringido a cruzarla por dentro no lo supera, y $Y$ hasta la salida seguido de su continuación inferior a cero lo alcanza a menos de $B_{s_w}$. En efecto el aumento previo al ensayo siguiente garantiza que esa continuación evita todas las franjas posteriores. El testigo tiene los pasos moderados de §1. El costo por (VariacionLibre) es $\le C m_w^{-(1/2-\Theta)}$. Para integrar en orden de mayor a menor ensayo conservamos sólo estas pruebas de máximos y testigos, que no usan relojes de las franjas posteriores, y $\widehat E$. Se conserva la existencia de un testigo de pasos moderados que evite las franjas posteriores. Se descartan la elección original del testigo y el resto de la regularidad antes de integrar.

Para la segunda, las condiciones exteriores permiten nuevos rellenos independientes, con probabilidad conjunta al menos $p^{\#\{j\}}$ para $p>0$ fijo. Por (Reloj), el presupuesto para las modificaciones anteriores a $j$ es a lo sumo
$$
            (M+14C) B_j\sum_{l\ge1} C'2^{-\theta H l}\le B_j
$$
al aumentar $H\ge6$. Ésta es la única suma de escalas en la recuperación. Recorriendo los índices en orden inverso, hacia cero se prohíben las franjas ya halladas y el segundo destino es $n$ o la fila a $2r_0R_{j'}$ a la derecha del centro de la siguiente al comienzo de ésta, redondeada hacia arriba. El segundo ganador original coincide con $Y$ al menos hasta $.9$ por estabilidad del prefijo en la siguiente. Los sufijos originales hacia cero desde la zona de salida evitan las prohibiciones por la estabilidad desde $.8$. Los precios futuros de ambos problemas son por tanto los usados en el argumento de recuperación y los nuevos ganadores cobran una marca común. Desde $\tau=\min(0,u+2^{j+l_j})$ hasta el segundo destino están estrictamente separados. El primero queda a la izquierda de $Y$ por el aumento y la estabilidad del sufijo. El segundo queda débilmente a su derecha por estabilidad hacia $n$ y orden al truncar hasta el destino auxiliar, que está a la derecha de $Y$ allí.

Por el último encuentro, la lista de posibles comienzos de franja tiene tamaño $\le2+\omega^{-1}2^{l_j}$ y cada comienzo da $O(1)$ centros desde la posición del primer ganador. La enumeración en el nuevo ambiente depende sólo de los índices y niveles fijados. Dos sorteos condicionalmente independientes dado el exterior, como en (Recuperar), dan la segunda desigualdad de (ListaLibre). No hay factor de volumen por elegir la separación ni por las franjas.


## 3. Pérdida de frecuencia

Tomamos ahora $w_*$ grande y $\delta=2^{-w_*-2}$. Si se viola (CambioLibre) en el éxito global, hay más de $(\eta-\epsilon)N$ índices regulares hasta $J_*$ con $1+D_j\le 2^{-w_*}B_j$. En cada grupo consecutivo de $D_j$ constante, contando también los irregulares para definir los grupos, se toma el último regular con esa cota, si existe, con
$$
                  w_j=\lfloor \log_2(B_j/(1+D_j))\rfloor .
$$
Si hubo $m$ de ellos en el grupo, $w_j\ge w_*+\theta(m-1)-C$ por (Reloj). Para $w_*$ grande queda peso total $\ge\theta(\eta-\epsilon)N$. Se usa como retraso $l_j$ el número de pasos hasta el primer aumento estricto, contando para el grupo final el extremo $\lceil\log_2 T_n+\epsilon N\rceil+1$, que garantiza $\tau=0$. Por monotonía de $B_j$ sólo hay irregulares después del elegido en su grupo hasta $J_*$. Así $\sum(l_j-1)\le3\epsilon N+3$.

Eliminamos primero los grupos con $l_j>\gamma w_j/4$. Si $w_*\ge8/\gamma$ se pierde peso $\le (8/\gamma)(3\epsilon N+3)$. Eligiendo $\epsilon$ desde el comienzo suficientemente chico según $\eta,\gamma,\theta$ queda peso $\ge\theta\eta N/2$. Tomamos la clase de mayor peso en la enumeración de los grupos conservados módulo $H$. Así se cumplen las dos condiciones de separación de índices y la suma seleccionada es $\ge\theta\eta N/(2H)$. Para esos ensayos se pueden escoger las franjas en orden creciente por §1.

Por (ListaLibre) el costo para índices y niveles dados, uniendo ya sobre las franjas, es a lo sumo $\prod_j C_3 2^{-3\gamma w_j/4}$. Se retira un factor $2^{-\gamma\theta\eta N/(8H)}$ y se une con costo restante
$$
                  \left(1+\sum_{w\ge w_*}C_4 w\,2^{-\gamma w/2}\right)^{C_5 N}.
$$
Se toma $w_*$ grande una vez fijados $H$ y todas las constantes. Resulta una potencia inversa de $n$ como se afirmaba.

