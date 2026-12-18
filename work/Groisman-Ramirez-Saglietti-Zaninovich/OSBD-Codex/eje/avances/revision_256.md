# Revisión independiente de [256] · Amplificar un óptimo entrante

**14 de diciembre de 2026. Dictamen favorable.** Revisé [256](256_amplificar_un_optimo_entrante_en_la_arista.md), SHA-256 abreviado 373005e0fdd0e632, con [254](254_exceso_de_contacto_con_gradiente_y_cono_acotados.md), 5e8145f894c93269, y las definiciones de [255, (1)](255_rareza_relativa_uniforme_para_gradientes_positivos.md), f770f6d51e20defc. Se sostiene (1) con constante absoluta, incluidos $z=0$, $K=1$ y los accesos unilaterales. No encontré una brecha. El resultado mide la parte con $V_i$ y cono truncado. La estimación de la parte que falta sigue siendo una tarea separada.

## 1. Ley, ancla y niveles

Tomo $n\ge1$, $N>0$ finito, $S\ge2$, $0\le\epsilon\le1/2$, $z\ge0$ y $K\ge1$ enteros estos dos últimos. Se usan las alturas enteras ordinarias de [254, §1], con una misma ancla determinista anterior a $-N-S$, entrada estacionaria en diferencias independiente de los relojes futuros y sin recentrar durante la evolución. El test y las diferencias de alturas no dependen de la constante elegida. La entrada puede fijarse para las modificaciones de Poisson. Sólo se necesita la ley ordinaria y la regla gráfica. No intervienen las identidades de contacto de [254, (1)–(2)] ni las estimaciones de rareza de [255, §§2–3].

Contrasté en sólo lectura la [prueba reunida](../../avances/prueba_objetivo.md), 7aee037f6303ef62, §§79.3 y 81.7–8, y el [tomo III](../../avances/objetivo_2/manuscrito_forma.md), 1c082de9ff1a19bb, cap. 78 §§1 y 6. Las comparaciones deterministas empleadas aquí se verifican directamente para los dos destinos ordenados en tiempo cero. No se necesita la extensión a tiempos distintos ni transportar las constantes interiores, cuya auditoría integral en la otra línea sigue abierta.

En la lista de filas con al menos un acceso se escribe $\Delta_p=Q_p-P_p$, con $-\infty$ si sólo existe el acceso izquierdo y $+\infty$ si sólo existe el derecho. Se descartan las filas sin acceso a ninguno. Si $p<q$ y $Q_p,P_q$ son finitos, las rutas cruzadas se encuentran antes de los destinos, pues los saltos son unitarios y no hay dos marcas simultáneas. Intercambiar en la fila común da $P_p,Q_q$ finitos y $P_p+Q_q\ge Q_p+P_q$. Si falta un acceso cruzado, $\Delta_p\le\Delta_q$ se cumple directamente. Así para cada nivel entero $l$ hay a lo sumo una arista con $\Delta_i\le l<\Delta_j$, incluso si entre otras filas viables hay huecos. En $J_i$ las dos puntas necesarias $P_i,Q_j$ son finitas y $\Delta_i<\Delta_j$.

En $C_i(z)$, para $Y=h_i(u)$ y $b=Q_j-P_i$,
$$
 F\le Y+P_i+z,\qquad G\le Y+Q_j+z,\qquad h_j(u)\le Y+z,
 \qquad \Delta_i-b=Q_i-Q_j\le z.
$$
Además $b-\Delta_j=P_j-P_i\le z$ por el requisito adicional de [255]. Estas últimas desigualdades admiten lado izquierdo $-\infty$. Proyectar el entero $b$ sobre los enteros de $[\Delta_i,\Delta_j)$ desplaza a lo sumo $z+1$. El extremo superior, cuando es finito, se usa restándole uno. Esto verifica (2) y muestra dónde importa el requisito adicional. La elección sólo lee el futuro y queda intacta al modificar la losa.

Desde una fila de la clase izquierda, seguir un óptimo de $P$ hasta un corte posterior da una fila con acceso izquierdo. Si tuviera $Q>P+l$ en ese corte, anteponer el prefijo produciría la misma desigualdad en el origen. Análogamente desde la clase derecha siguiendo $Q$, una violación produciría $Q\le P+l$ en el origen. El prefijo lleva a lo sumo la altura ordinaria. Por tanto los máximos son no decrecientes, incluido el valor inicial $-\infty$ en una clase vacía. Si un máximo finito permanece constante, la continuación de un ganador realiza en cada corte intermedio tanto la altura en la fila ocupada como el máximo de su lado. De lo contrario la mejora estricta excedería ese valor constante.

## 2. Preparación de la losa e inserciones

Con $\tau=1/(K+1)$ se contraen las $k_i(u)$ marcas del cono de las dos puntas en la unidad final. Las cuatro filas $i-1,i,j,j+1$ quedan vacías en $(u-\tau,u)$ por acceso directo a alguna punta ficticia. Si una marca anterior no movida pudiera intercambiarse con una movida en filas iguales o vecinas, habría pertenecido al mismo cono. El orden relevante se conserva y el cono se recupera desde la salida. Dados los conteos en la banda finita necesaria para detectar $K+1$ antecesoras y el exterior, la transformación es inyectiva y su jacobiano por piezas es $(1-\tau)^{k_i(u)}$. El costo de densidad es $\le(1+1/K)^K\le e$ por [254, §4]. Vale para la **medida restringida** al evento de partida, sin dividir por la probabilidad de éste.

Para comprobar la conservación de $V_i$ puede etiquetarse cada camino al corte $u-1$ con su historia completa desde $u-S$, incluidos su origen y la longitud admisible acumulada. En la última unidad, cada operador de la fila $p$ sólo cambia las listas que terminan en $p$ a partir de las de $p-1,p$. Estos operadores de conjuntos conmutan a distancia al menos dos. Por el orden preservado se recuperan en $i$ las mismas posibilidades de historia previa y número de cobros posteriores. El orden de marcas a lo largo de una ruta válida tampoco cambia. La porción usada para medir admisibilidad es anterior a la unidad contraída. Las alturas al corte $u$ se conservan en cada fila mediante el mismo argumento en su cono finito. Se preservan por tanto el candidato y la existencia de un óptimo permitido. Cada elección medible puede hacerse de nuevo en el ambiente contraído.

Elijamos allí $\gamma$. Todos los tiempos y filas de las primeras $m$ inserciones se eligen respecto de esa trayectoria y de las alturas **antes de insertar**. Sea $p$ el número de esas marcas cobradas hasta un corte por un camino cualquiera en la losa modificada, todavía sin la especial. Su peso acumulado está acotado por la altura anterior a la modificación en su extremo más $p$. En una marca vieja esto se propaga por la actualización máxima y en una nueva de fila $q$ se usa $h_{q-1}(t-)\le h_q(t-)$. En particular también se controla un avance efectuado gracias a una nueva marca. Ignorar una marca no puede invalidar la cota. Como $\gamma$ gana las $m$ unidades sin cambiar de ruta, la nueva altura en $i$ es $Y+m$ y cada óptimo hacia $i$ debe cobrar las $m$ marcas.

La especial en $j$ se inserta después, en el intervalo vacío. Allí la altura de $i$ ya es $Y+m$. No puede propagarse a $j+1$ antes de $u$. Para un camino que termine en $j$, con $p$ de las $m$ marcas, el peso es a lo sumo $Y+z+1+p$, tanto si usa la especial desde $i$ o desde $j$ como si la ignora. Las demás filas mantienen su mayoración por la altura original más $p$. Resultan
$$
 h'_i(u)=Y+m,\qquad Y+m+1\le h'_j(u)\le Y+z+m+1 .
$$

## 3. Déficits finales y crecimiento forzado

Para el destino izquierdo las filas distintas de $j$ aportan a lo sumo $F+m$. Si $P_j$ existe, la contribución de $j$ es a lo sumo $Y+m+1+z+P_i+z$, y si falta se descarta. Para el derecho, los otros sitios aportan a lo sumo $G+m$ y $j$ a lo sumo $Y+m+1+z+Q_j$. Comparando con $i,j$ respectivamente se obtiene
$$
 F'=Y+m+P_i+\alpha,\qquad G'=Y+m+1+Q_j+\delta,
 \qquad 0\le\alpha\le2z+1,\quad 0\le\delta\le z .
$$
Así $G'-F'=b+1+\delta-\alpha$ y (2) implica $|l-(G'-F')|\le4(z+1)$. Los dos competidores pertenecen a sus clases, lo que da el resto de (4).

Para cualquier camino que alcance la altura en un ganador izquierdo se necesita $p\ge m-z$ al comparar $F+p$ con $Y+m+P_i$. Un ganador derecho fuera de $j$ exige $p\ge m+1-z$ por la comparación con $G+p$, lo cual hasta lo excluye en $z=0$. En $j$ se necesita $p\ge m-z$ por la cota previa a sumar $Q_j$. Se han controlado **todos** los ganadores, incluidos los empates. Si ambos máximos fueran constantes durante la losa, serían finitos ya en $u-S$ por sus valores finales en $u$. Las continuaciones de sus ganadores iniciales tendrían entonces que compartir una de las inserciones puesto que $2(m-z)>m$. Al corte inmediatamente posterior a ese cobro estarían en la misma fila pese a conservar clases disjuntas. Se sigue el aumento estricto. Si algún máximo empieza en $-\infty$, su aumento ya es forzoso.

## 4. Multiplicidad, Mecke e integración

Para $i,u$ fijos sea $E_{i,u}$ el suceso fuente con el candidato, el tope del cono y $V_i$. Una vez pagada la densidad de la contracción, se puede integrar en la ley ordinaria restringida al vacío requerido, el candidato y $V_i$. Elijamos en esos ambientes el óptimo permitido por una regla fija. Respecto de la medida producto de conteo en filas y Lebesgue temporal, las $m$ marcas etiquetadas tienen densidad conjunta a lo sumo $A_0^{-m}$, con $A_0=(S-1)(1-\epsilon)>0$, porque a cada tiempo seleccionado corresponde una sola fila. La especial cuesta $\tau^{-1}$.

La fórmula factorial de Mecke se aplica condicionando en la entrada anterior a la losa. El integrando de preimagen, incluida la elección adaptativa de $\gamma$, se evalúa en el ambiente con la tupla retirada. Puede usarse primero una restricción de las tuplas a filas en una caja finita y luego convergencia monótona. No se exige independencia de las filas elegidas y los relojes. La medida es difusa y las tuplas son ordenadas por sus etiquetas.

Dada una imagen que admite preimagen, la especial es necesariamente la última marca de $j$ antes de $u$. Las otras $m$ se insertaron antes de $u-1$. Retirada sólo la especial, el ambiente intermedio es común a **todas** las tuplas posibles. Elijamos en él un óptimo hacia $i$ de longitud mínima, desempatando de forma medible. Para cada preimagen, este mismo óptimo contiene las $m$ inserciones, por el control de todos los caminos de §2. Su longitud es $\le S(1+\epsilon)+m$ por comparación con la trayectoria aumentada de cualquiera de las preimágenes. Con $B_0=\lfloor S(1+\epsilon)+m\rfloor$, hay a lo sumo $B_0(B_0-1)\cdots(B_0-m+1)$ tuplas. El producto ya incluye el etiquetado. No se multiplica por el número de óptimos, las posibles filas, los niveles ni por otro factorial. En consecuencia
$$
 \Pr(E_{i,u})\le e\,\tau^{-1}
       \left(\frac{S(1+\epsilon)+m}{A_0}\right)^m
       \Pr(W(i,u)).
$$
La derecha se lee en una misma ley ordinaria para todos los índices y cortes. No se tienen que realizar simultáneamente todas las modificaciones.

En una muestra con ancla común, $F,G$ son fijos al mover el corte. Por ello hay a lo sumo $8(z+1)+1$ niveles elegibles. Para cada uno, en un corte con $W$ sólo puede contribuir una arista por el orden de §1. El último aumento de un máximo que creció en esa losa lo deja ya a distancia a lo sumo $2z+1$ de su cota final. Hay a lo sumo $2z+2$ valores posteriores posibles por máximo, con salto desde $-\infty$ permitido. Cada aumento se cobra en un intervalo de longitud a lo sumo $S$. El cono de ambos destinos hasta $-N-S$ es finito casi seguramente, y las versiones en los tiempos exactos de las marcas no modifican la integral. Esto da (5) con mayorante explícito $2S(2z+2)(8(z+1)+1)$. Tonelli y $\tau^{-1}=K+1$ dan (1).

En el ejemplo tras (1), con $q=z+1$, el logaritmo del último factor es a lo sumo
$$
 4q\big(3\epsilon+(4q+1)/(S-1)\big)\le 26
$$
por $\epsilon\le1/(2q)$ y $S\ge2q^2$. En la observación final se entiende un intervalo **entre cobros consecutivos**, o desde la entrada hasta el primero, intersectado con $(u-S,u-1)$. Si acaba con una permanencia, la altura de la fila ocupada no cambia en su interior y el predecesor no puede superar esa altura antes del cobro sin contradecir optimalidad. Esto deja por estudiar los intervalos que acaban en un avance y el residuo final.

## 5. Control finito independiente

Como ensayo auxiliar generé en memoria 30000 pares de palabras sobre seis filas con entrada entera y destinos distintos ordenados. Calculé las alturas por actualización directa y los premios futuros por la recurrencia inversa, con falta de acceso permitida. En 17902 ensayos de arista con $0\le z\le3$ y algún tiempo admisible, inserté $4(z+1)$ marcas en posiciones admisibles y luego la especial tras un tramo vacío. De ellos, 958 tenían ambos accesos cruzados, 9566 carecían sólo de $P_j$, 2127 sólo de $Q_i$ y 5251 de ambos. En 6411 se insertó al menos una de las primeras marcas en una fila distinta de $i$. Conservé para cada altura el mínimo número de inserciones cobradas entre todos los óptimos. Se verificaron (2)–(4), las cotas de ese mínimo y el crecimiento de alguno de los dos máximos en todos los ensayos. Este control de signos y empates es finito y no interviene en la demostración de la estimación uniforme.
