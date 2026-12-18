# Revisión adversarial de [125] · Desplazamientos en una malla

**13 de diciembre de 2026. Dictamen favorable a (4), (5) y (6).** Revisé [125](125_desplazamientos_en_una_malla_y_momentos_del_peso.md), prefijo SHA-256 6071775aa29ce05a, tomando como entrada [124, (3)](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md), prefijo 1ad62b6c014b26ef. No encontré una inferencia inválida. La igualdad del cambio es exacta después de congelar el vector común y pasar a la ley de cálculo sin piso. Bajo los relojes originales queda el error de potencia arbitraria de (4). El mismo error en la media **condicional** de un peso basta para los momentos.

El alcance es el de la malla determinista, los parámetros fijados y las reglas medibles de §1. La ley es la de las $f$ filas independientes en $[0,T]$. La prueba de las tres cotas no requiere que (1) sea probable, ni estima la probabilidad de que todos los nodos sean buenos. Se necesita $Q$ polilogarítmico con $Q\ge\log^2(2+\ell)$, $1\le b\le B\le d\ell^{-\eta}$ y las cotas de crecimiento indicadas. En particular $d\ge\ell^\eta$ y $Q=o(d)$.

## 1. Qué se fija en la fibra

Para el nodo $j$ escribo $\mathcal F_j$ por los $C_i(T)$, todos los $R_i$ con sus tiempos, el exterior de la primera línea $C$ y sus dos alturas en $x_{j-1},x_{j+1}$. Puedo agregar el dato independiente de $\Phi$. Los tiempos de salto interiores de $C$ quedan libres con el piso indicado abajo. Las etiquetas físicas exteriores se reconstruyen por inversión. Fijar la palabra física exterior completa sería una restricción adicional. Tampoco fijo $C_k$, el vector $g$, el reparto $a$, el acierto de (1) ni las bondades de otros nodos.

Verifiqué la parte de [04, §3](04_costos_y_omision.md) que determina la ley. Para cada palabra de etiquetas la densidad de los tiempos ordenados es $e^{-fT}$. Se reparten esos mismos tiempos entre los saltos de $C$ y los de los $R_i$, disjuntos. En cada región de orden fijo sólo se permutan coordenadas. Dadas las trayectorias transformadas y los terminales hay una única inversión si se respeta el piso
$$
                 C(t)\ge L_{R_{2:f}}(0,t)\qquad(0\le t\le T).
$$
En efecto, en el descenso de $i$ a $i-1$ la opción terminal $R_i(z)+K_i(T)$ domina el piso inferior por una realización original compatible con los terminales y los $R_i$. La opción con extremo $u\ge z$ lo domina por concatenación a través de la fila $R_i$. El mínimo futuro de $C_i-R_i$ recortado por $K_i(T)$ empieza en cero, sube sólo en saltos de $C_i$ y conserva el terminal prescrito. Así se separan de nuevo $Y_i$ y $C_{i-1}$ y se puede seguir descendiendo. La necesidad del piso se obtiene también de la recursión de $B_i$ de [124, §1] con entrada en uno, pues $C_1\ge0$. Esto descarta multiplicidades dependientes del reparto.

El total $n=n_j$ queda fijado por las alturas extremas. Escribo $P_0$ para la ley de $n$ uniformes independientes ordenados en el par de intervalos, con el exterior dado. Por el cálculo de densidad, la ley condicional verdadera es
$$
       Z^{-1}\mathbf1_{\mathcal L}\,dP_0,\qquad Z=P_0(\mathcal L),
$$
donde $\mathcal L$ es el respeto del piso. En $P_0$ el reparto tiene pesos $p_a$ y dado $a$ las dos listas son independientes, cada una de uniformes ordenados. Los volúmenes son $(d^2)^a/a!$ y $(d^2)^{n-a}/(n-a)!$, como en [121, §2](121_suma_por_partes_en_el_reparto_de_saltos.md). Aquí se integran las listas interiores. Un normalizador separado para cada $a$ alteraría la cuenta. Se excluyen las coincidencias con nodos, con los tiempos expulsados o entre puntos, de probabilidad cero.

## 2. Existencia, legalidad e invariancia

Para evitar cualquier selección de una trayectoria según los datos exteriores se puede usar $q=\Pr(\mathcal B_j\mid\mathcal F_j)$. Si $q=0$, todos los términos condicionados que intervienen en (4) valen cero. Trabajemos donde $q>0$, de modo que $n\in[d^2,4d^2]$. Sea $\mathcal T$ el tubo de radio $H$ alrededor de $C_j^0$. Basta comparar con una realización buena $C^*$ en la fibra.

El $B_f^*$ construido con $C_k^*$ domina el piso por concatenación, puesto que $C_k^*$ domina el libre de las expulsiones hasta $k$. Para cualquier candidata $C'$ del tubo que une las puntas, (2) da $C'-B_f^*>3H$ en $I_j$. En el exterior se mantuvo el piso. Por §1 la candidata ya es legal. Esto permite aplicar la inversión sin presuponer la igualdad de los $C_k$.

En [120, (4)](120_traslacion_local_del_costo_en_una_cara.md) cada opción con $y\in I_j$ y $y\ge z$ cumple
$$
       C^*(y)-L_{R_{k+1:f}}(z,y)>C_k^*(z)+3H .
$$
Al pasar a $C'$ el miembro izquierdo baja a lo sumo $2H$. Las opciones exteriores y las terminales quedan fijas. De ahí $C_k'=C_k^*$ en todo el dominio y $B_f'=B_f^*$. Queda probado que, en esta fibra, $\mathcal T\subseteq\mathcal L$ y $\mathcal B_j=\mathcal T$ salvo conjuntos nulos.

Para [124, (2)–(3)] se toma el tope $B$ y se ordena la unión de tiempos de ambas realizaciones, con los dos lados en cada marca. Los únicos desacuerdos de primera línea están en $I_j$, donde ambas brechas superan $3H>B+2$. Los relojes hasta $k$ y los déficits truncados coinciden en **todos** los tiempos físicos, incluso fuera de $I_j$. Así se conserva el vector entero $g$. Si $|i-j|\ge2$, el interior de $I_i$ y sus puntas se mantienen, incluso con un extremo compartido. En la norma que define $\mathcal B_i$ el error fuera de $I_i$ es siempre cero. Como $B_f$ es común, también quedan fijos $\mathcal B_i$ y $W_i$. Esto admite versiones exteriores medibles. Por ejemplo el vector común es $\bar g=\mathbb E[\mathbf1_{\mathcal B_j}g\mid\mathcal F_j]/q$ donde $q>0$.

## 3. Error al quitar el piso y cota del peso

Para $|a-n/2|\le4Qd$, la media en $P_0$ dado $a$ se desvía de la cuerda a lo sumo en $4Qd$. En cada mitad de cuenta $m$ y en el vértice $h/n$ de su escala relativa, el conteo desde el inicio de esa mitad es binomial de parámetros $m,h/n$. La cota de Hoeffding para un desvío de $900Qd$ cuesta a lo sumo $2e^{-cQ^2}$ porque $m\le4d^2$. La monotonía y el incremento de media $m/n\le1$ cubren el espacio entre vértices y ambos lados de cada salto. El reparto no central cuesta a lo sumo $2e^{-8Q^2}$. Con constantes absolutas se obtiene, uniformemente en las fibras con $q>0$,
$$
       P_0(\mathcal T^c)\le\delta=C(1+4d^2)e^{-cQ^2},
       \qquad 1-\delta\le Z\le1 .
$$
La cota es $O_A(\ell^{-A})$ para cada $A$. Si $h$ es una extensión acotada al espacio de cálculo de un integrando definido en el tubo, queda el control explícito
$$
      \left|Z^{-1}E_0[\mathbf1_{\mathcal T}h]-E_0 h\right|
           \le 2\delta\|h\|_\infty .
$$
Aquí se usa $P_0(\mathcal T)\le Z$. Se extienden las reglas usando $\bar g$, sin intentar invertir configuraciones ilegales.

Cuando alguna de las evaluaciones $\psi(a)$ o $\psi(a+g_j)$ es positiva, ambos índices y todos los intermedios están a distancia $\le3Qd$ de $n/2$ en las fibras que contribuyen. La identidad $p_{r+1}/p_r=(n-r)/(r+1)$ da módulo del logaritmo $\le C Q/d$ en cada paso. Ambos sentidos de traslación cuestan a lo sumo $C Qb/d=o(1)$ en el logaritmo total. Con la constante de Lipschitz de $\psi$ resulta
$$
        |W_j|\le M,\qquad M=C(Q+Q^{-1})b/d.
$$
Vale igualmente este control para el paréntesis de (3) con $\bar g_j$ en $P_0$ cuando $q>0$. Si ambas evaluaciones son nulas el peso es cero.

## 4. Signo, listas y auxiliares en (4)

Congelado $\bar g$, sea $F_r(a)$ la media en $P_0$ dado $a$ de $\Psi_r$ con ese vector. Esta media incluye las elecciones de §2 de [125]. Al borrar un subconjunto uniforme de rangos de una lista ordenada, la sublista restante tiene la ley de ordenar tantos uniformes independientes como puntos restantes. Se sigue por permutación uniforme previa de la muestra. Al añadir puntos independientes se obtiene la muestra ordenada del tamaño aumentado. Se conservan las independencias entre intervalos en esta ley de cálculo.

Al reparto $a$, con el nodo $j$ ya procesado, las cuentas efectivas en el par son
$$
           a+\bar g_{j-1}-\bar g_j,\qquad n-a+\bar g_j .
$$
Son las mismas que al reparto $a-\bar g_j$ antes de procesarlo. También coinciden la altura inicial $C(x_{j-1})-\bar g_{j-1}$, la altura final $C(x_{j+1})$ y las leyes de las modificaciones exteriores. La regla cubre $j=1,N$ y cualquier signo de los cargos. Sobre el soporte de $\psi(a)$ todas las cuentas de estos dos intervalos son viables, pues $n/2-4Qd-2b>0$ para $\ell$ grande. Se obtiene igualdad en ley del **perfil modificado entero**, que implica $F_j(a)=F_{j-1}(a-\bar g_j)$. No se requiere conservar la lista original junto con el perfil.

Preciso dos convenciones de §2 para esta lectura. Las elecciones auxiliares se generan con aleatoriedad nueva dada la realización completa, incluido el dato independiente de $\Phi$, que se mantiene fijo. Si hay cuentas negativas en intervalos exteriores, se usa una única regla local de completación y una misma extensión de módulo $\le b$, por ejemplo cero para los perfiles con descenso. Así coinciden las leyes exteriores aun sin invocar (1). La identidad no autoriza consultar en $\Phi$ la trayectoria original además de la modificada.

Reindexando se obtiene
$$
 \begin{aligned}
   \sum_a p_a\psi(a)\big(F_{j-1}(a)-F_j(a)\big)
     &=\sum_a\big[p_a\psi(a)-p_{a+\bar g_j}\psi(a+\bar g_j)\big]F_{j-1}(a).
 \end{aligned}
$$
El signo positivo en el subíndice del peso es el correcto. No se pierde término de borde porque $a-\bar g_j\in[0,n]$ cuando $\psi(a)>0$. La reposición de la ley verdadera por §3 cuesta a lo sumo $2\delta(2b+Mb)$ condicionalmente. Para el funcional constante uno, el paréntesis de (3) con vector congelado tiene media cero en $P_0$. Por tanto
$$
          |\mathbb E[W_j\mid\mathcal F_j]|\le 2\delta M
$$
también donde $q=0$. Esto da (4) al integrar. Se evita condicionar el cambio a las listas interiores o a un suceso global de regularidad.

## 5. Potencias por paridad

Fijada una paridad en $J$, expando la potencia par en tuplas ordenadas. Para una tupla con índice simple $j$, llámese $V$ al producto de los otros $2p-1$ factores. En $\mathcal B_j$ es común por §2 y se puede representar allí por $\bar V=\mathbb E[V\mathbf1_{\mathcal B_j}\mid\mathcal F_j]/q$ para $q>0$, poniendo cero en otro caso. Luego
$$
        W_j V=W_j\bar V\quad\text{casi seguramente},\qquad
        |\mathbb E[W_j V]|\le 2\delta M^{2p}.
$$
Sólo se usa la constancia en el soporte del factor simple. Este argumento incluye las repeticiones de otros índices. La contribución de todas esas tuplas es a lo sumo $2\delta |J|^{2p}M^{2p}$. Las restantes tienen a lo sumo $p$ índices distintos y su número es $\le C_p |J|^p$. Como $|J|\le N$ es polinómico, $\delta |J|^p\le1$ para cada $p$ fijo y $\ell$ grande. El factor $2^{2p-1}$ de sumar las dos paridades se absorbe en (5), con $K_p$ polilogarítmico. No se deduce independencia de pesos disjuntos ni se usa cancelación directa entre vecinos.

La unión en (6) cuesta a lo sumo $N K_p\ell^{-2p\epsilon}$ por Markov. Para $N\le C\ell^\kappa$ basta elegir $2p\epsilon>A+\kappa$ y absorber el polilogaritmo. El caso sin nodos interiores es trivial. La estimación de momentos se refiere a $J$ determinista y la maximal se refiere simultáneamente a los extremos de la suma inicial.

## 6. Contraste finito de la parametrización

Como búsqueda adicional de multiplicidades en §1, enumeré en memoria las palabras de longitud $m$ sobre $f$ etiquetas. Las agrupé por contenido de la primera fila terminal y palabra ordenada de expulsiones. Para cada grupo ensayé todas las ubicaciones de las expulsiones entre los $m$ instantes, asignando los demás a aumentos de primera línea. Verifiqué que cada ubicación legal tuviese una preimagen y que ninguna ilegal tuviese alguna. El piso se calculó por las longitudes de subsecuencias crecientes débiles de los prefijos expulsados.

| $f$ | $m$ | Grupos | Ubicaciones ensayadas | Legales y palabras |
|---|---|---|---|---|
| 3 | 9 | 599 | 43591 | 19683 |
| 4 | 8 | 3214 | 153339 | 65536 |
| 5 | 7 | 6695 | 180265 | 78125 |

La desintegración continua y la uniformidad de los errores se justifican en §§1–5 con independencia del contraste finito.
