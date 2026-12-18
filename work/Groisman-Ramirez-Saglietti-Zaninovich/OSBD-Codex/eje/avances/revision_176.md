# Revisión adversarial de [176] · Evento local en un tubo

**13 de diciembre de 2026. Dictamen favorable.** Revisé [176](176_control_local_medible_en_un_tubo.md), versión 1520b5cf928e, en las convenciones de [44, §2] y [58, (1)]. Comprobé la cola de (3) con [87, (1), (13) y §6], el corte de frontera de [164, §2] y las inferencias simultáneas de [176, §4]. No encontré una brecha. La medibilidad local puede incluso justificarse directamente en la sigma álgebra de las restricciones, como detallo a continuación.

## 1. Qué información usa el evento

Fijemos los parámetros deterministas, incluido $u$. Sea $T_u$ la región de [176, §1]. Al verificar (1) sólo se consideran cadenas formadas íntegramente por marcas de $T_u$. En (2) la condición superior sobre $R$ garantiza lo mismo. Una cadena de estas listas se puede ensayar sin mirar marcas intermedias omitidas ni conocer los cortes de ningún óptimo sin restricción de radio. En [44, §2] bastan el orden temporal estricto, el orden de las filas, la presencia de todas ellas y la pertenencia al intervalo cerrado.

La proyección de un boreliano mencionada en [176, §1] da medibilidad en la completación. Para ver directamente la medibilidad boreliana, dadas las listas finitas ordenadas de $T_u$, dividamos cada eje del cuadrado de puntas en puntos singulares e intervalos abiertos entre ellos. Incluimos los dos extremos y los valores interiores
$$
                t/w\quad\text{para }x,\qquad
                (t-m\lambda)/w\quad\text{para }y
$$
de todas las marcas de las listas. En cada celda producto son constantes las pertenencias de las marcas al intervalo, también cuando una o ambas coordenadas son singulares. Los candidatos de cada clase quedan fijos. Para (1) usamos la longitud máxima $N$ de cualquier candidato. Su ausencia significa fallo. Para (2) usamos la longitud máxima de los candidatos del anillo estricto en el borde interior, y su ausencia da éxito en esa celda para (2).

En cada prueba no vacía, la cantidad a comparar es
$$
          q_N(z)=z^2+\frac{N-mg(\lambda)-b_\lambda w z}{s_m},
                           \qquad z=y-x .
$$
En (1) se pide $-\varepsilon u\le q_N\le\varepsilon u$ y en (2) se pide $q_N\le-u$. Por continuidad basta el intervalo cerrado imagen de la clausura de la celda para **ese** polinomio. Se evalúan los extremos y, para el mínimo, el vértice si pertenece. No se cambia el conjunto de candidatos al pasar a la clausura. Son operaciones borelianas finitas dadas las longitudes de las listas, y hay una cantidad numerable de vectores de longitudes.

Por tanto los ensayos en regiones deterministas disjuntas son independientes por las restricciones de Poisson. La conclusión se conserva en las completaciones porque cada evento coincide salvo un nulo con uno de su sigma álgebra original. El vector de niveles y $P$ de §4 están determinados por el tubo mayor. Para deducir independencia de esos vectores por disjunción hay que considerar los tubos mayores. La disjunción a un solo nivel da independencia de los ensayos de ese nivel. La independencia se usa antes de cualquier selección o condicionamiento que pueda relacionar los ensayos.

## 2. Cola sin pérdida logarítmica en el exponente

Escribo $\theta>0$ para el exponente de [87, (1)]. Con $K=m,\ell=\lambda$ se cumple la hipótesis de grado. Para el rango no vacío de $u$,
$$
 34\sqrt u\le34\sqrt{C_0}\log^{1/3}(2+m)=o(m^\theta).
$$
El dominio de (4) cabe en $\mathcal D_{m^\theta}$. Las separaciones temporales están entre uno y tres. La duración física es positiva uniformemente pues hay al menos $m$ filas y $w\sqrt u=o(m\lambda)$. El error $m^{-4\theta}$ cabe en $\varepsilon u/2$ para $m$ grande y el fallo $O(m^{-100\theta})$ cabe en $C\exp(-c u^{3/2})$ usando $u^{3/2}\le C_0^{3/2}\log(2+m)$.

Para $J$ de [87, §6] tomemos los parámetros diádicos $b\asymp\sqrt u$, $\delta_0\asymp u^{-6}$ de [176, §2], con $b$ suficiente para contener el dominio. Para $u$ grande se verifica $b\delta_0^{1/3}=O(u^{-3/2})\le(t-s)/8$ y la suma de índices diádicos es $O(\log(2+u))$. En $M\le u$, [87, (13)] da error
$$
 O\big(u^{-1}\log^{2/3}(2+u)\big)\le\varepsilon u/4.
$$
El fallo de $M\le u$ tiene la cola pedida. Hay a lo sumo $C(b/\delta_0)^4=O(u^{26})$ puntos de redondeo. En ellos $1/2\le h\le4$ y [87, §6] controla $|J|/h^{1/3}$ uniformemente en las posiciones. La unión a nivel $\varepsilon u/4$ cuesta $C u^{26}e^{-c_\varepsilon u^{3/2}}\le C' e^{-c'_\varepsilon u^{3/2}}$ para $u$ grande. Basta ampliar el prefactor para el intervalo inicial. Se trata de una unión de probabilidades marginales. El redondeo se aplica al paisaje y la comparación con el campo de visitas se usa en las posiciones exactas, incluidas las que se elegirán mirando la cadena.

## 3. Corte, extensión y centros

Completamos los relojes con las filas exteriores necesarias para usar (4). El recorrido de [164, §2] parte de $(wx,0)$ dentro de la frontera y pasa por todas las marcas. Si alguna tiene radio mayor que $16\sqrt u$, hay contacto por continuidad. En el paso de $p-1$ a $p$ a tiempo constante se toma $p_-=p_+=p-1$. En una fila $p$, separando sus marcas en el tiempo de contacto y asignando una eventual marca del corte una sola vez, las opciones para $(p_-,p_+)$ son
$$
 (p,p),\qquad (p-1,p-1),\qquad (p,p-1)
$$
según contribuya sólo a la izquierda, sólo a la derecha o a ambas. Esto incluye los extremos en que una parte de la cadena queda vacía. Como $\lambda/w=1/(2m^{2/3})$, se tiene $15\sqrt u\le |X_\pm|\le17\sqrt u$.

Denoto por $E_-,E_+$ los óptimos normalizados añadidos, de $(x,-1)$ a $(x,0)$ y de $(y,1)$ a $(y,2)$. Los óptimos de las dos cajas extendidas son
$$
 H_-=\mathcal H(x,-1;X_-,p_-/m),\qquad
 H_+=\mathcal H(X_+,p_+/m;y,2).
$$
Sus duraciones en las coordenadas del campo pertenecen a $[1,2]$ y el tiempo físico de contacto por ambos lados es $t_*=p_\pm\lambda+wX_\pm$. Los enlaces son compatibles por el orden de tiempos y la ausencia casi segura de coincidencias entre filas distintas. Si una parte es vacía, su enlace por sí solo es admisible en la caja extendida correspondiente.

Escribiendo $a=p_--p_+\in\{0,1\}$, la suma de los centros de [58, (1)] para las dos cajas es
$$
 (3m+a)c_\lambda+b_\lambda(3m\lambda+w(y-x))
   =3mg(\lambda)+b_\lambda w(y-x)+a c_\lambda .
$$
En particular la fila compartida no agrega ninguna duración. Por concatenación,
$$
 H_-+H_+\ge Z(\gamma)+E_-+E_+-a c_\lambda/s_m .
$$
En (4) los enlaces valen al menos $-\varepsilon u$ cada uno y ambas diferencias de posiciones de las cajas extendidas tienen módulo al menos $14\sqrt u$. Resulta
$$
 Z(\gamma)\le -196u+4\varepsilon u+|c_\lambda|/s_m\le -190u ,
$$
pues [57, (2)] da $|c_\lambda|/s_m=O(m^{-1/3})$. La caja original tiene óptimo al menos $-5u$ por (4). Así todo óptimo está en el tubo de (1), y las cadenas del anillo satisfacen (2) ya que $-(y-x)^2-u\ge-5u$. La preimagen de $\mathcal G(u)$ contiene el acierto de (4) salvo nulos. Por marginalización $\Pr_{T_u}(\mathcal G(u)^c)\le\Pr(\text{falla (4)})$, sin incluir en el evento local ni el paisaje ni los enlaces.

## 4. Paso entre niveles

En el éxito del nivel superior existe el menor nivel $u$ indicado en [176, §4]. Si $u>u_0$, su predecesor $u/2$ es a lo sumo $P$ o es menor que $\max(x^2,y^2)$. Si $u=u_0$ basta $u\le P$. Esto prueba $u\le2(P+x^2+y^2)$ y todos los niveles desde $u$ son buenos. El máximo finito en (1) se alcanza, lo que da (5) y la parte de (6) dentro de ese tubo. Para el primer nivel superior $v$ que contiene una cadena restante,
$$
 H_0\sqrt v/2 < H_0\sqrt{v/2}<R(\gamma)\le H_0\sqrt v .
$$
Las puntas caben en el dominio de ese nivel y (2) implica (6). El argumento incluye un único nivel y las igualdades en las fronteras exteriores. El éxito local por sí solo no controla cadenas que salgan del mayor tubo.
