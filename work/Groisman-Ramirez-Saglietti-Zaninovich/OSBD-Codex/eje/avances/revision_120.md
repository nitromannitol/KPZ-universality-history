# Revisión adversarial de [120] · Traslación local en una cara

**13 de diciembre de 2026. Dictamen favorable a (1)–(8).** Revisé [120](120_traslacion_local_del_costo_en_una_cara.md), prefijo SHA-256 127ae4990bcbd0c1, tomando [119](119_anticoncentracion_con_testigo_de_un_solo_lado.md), versión 7841aac02710d3de, y las entradas de colas, duración, módulo y visitas completas citadas. Recalculé la inversión, la legalidad de la fibra y la identificación de la segunda longitud. La cota de (8) alcanza el orden requerido para el **error de sustitución** de [117, (6)]. La esperanza con signo de la diferencia de máximos modificada queda separada.

## 1. Dominio, signos y el intercambio de (2)

La ley es producto de relojes de Poisson de tasa uno, caja, grupos y frontera deterministas, y malla de origen uniforme independiente donde se especifica. No se condiciona la caja por haber seleccionado un corte relevante. Con las partes enteras de la nota se tiene
$$
\begin{array}{c|rrrrrrr}
 & s_m&s_r&w_r&l&u&\sqrt l&\sqrt u\\ \hline
 \text{exponente de }\ell&0.832&0.822&1.644&1.614&1.602&0.807&0.801
\end{array}
$$
en comparabilidad por constantes. En particular $r=o(m)$, $m=o(M)$, $w_M=o(M\lambda)$, $w_r=o(r\lambda)$ y $20b\ll\sqrt u$. Tanto $I_L$ como $I_R$ y las últimas $r$ filas de la primera cara tienen las fronteras interiores de [119]. Se mantiene un margen de proporción fija eventualmente, aun con el $M$ más pequeño admitido. Los $A,B$ de los dos hijos recortados en [117, §3] satisfacen las condiciones tomando $f$ en su frontera original. El techo entero en $b$ no cuesta potencia.

Como $F-b\le F^b\le F$, $0\le\Phi(Y)\le b$. Para $|v|\le b$ los dos supremos de $\Phi(C+v)$ valen al menos $L-b$ y $L-2b$ respectivamente, ensayando un óptimo libre. Fuera de la región relevante las dos funciones valen a lo sumo $L-19b$. Esto vale también en los lados de los saltos de los perfiles auxiliares. Todo corte relevante admite completación libre en ambas caras con pérdida $\le20b$ y por [08, (2)] está en el corredor $|z-f\lambda|\le K w_M$. En la raíz y las dos caras en esos cortes hay duración comparable y [06, (3)] para visitas completas da costo $\le b/10$ eligiendo pérdida $<d-\tau$ y después $\ell$ suficientemente grande. El término principal es $O(\ell^\tau)$ y los errores cuestan $O_\alpha(\ell^\alpha(1+\ell^{\tau/2}+\ell^{\tau-5/6}))$. Esto incluye cualquier subconjunto de visitas por monotonía y ambas versiones de corte. No se toma una unión en los conjuntos de filas.

Así en la zona relevante se tiene $C-g=C_A$ y $F^b=F_B$. Los perfiles verdaderos son menores o iguales a sus versiones truncadas en todo el dominio, y coinciden en los máximos pertinentes. Queda $\Phi(C)-\Phi(C-g)=L-L_B-L_A+L_{A\cup B}$, el signo de [117, (1)]. La convención de inviabilidad total de [117] sólo afecta las excepciones. El total de marcas tiene momentos polinómicos de cualquier orden fijo.

Para una diferencia estrictamente positiva en (2), la suma de los supremos con $(v,F)$ y $(v',F^b)$ es mayor que la correspondiente a $(v,F^b)$ y $(v',F)$. Se toman casi maximizadores del primer par con error menor que $b$ y que un cuarto de la brecha. Son relevantes. Al quitar $v,v'$ y usar $F_B=F^b$ en la segunda, se obtienen dos cadenas de pérdidas $\le3b$ y $\le4b$. Compartir una marca de $I_R$ permitiría intercambiar sus colas después de esa marca. El requisito $B$ entero queda en la primera y las dos salidas de $f$ con sus lados quedan intactas, incluso cuando son diferentes. Esto contradice la brecha, pues para el primer supremo cruzado basta la cota inferior $F^b\ge F_B$. Para la diferencia negativa se permutan $v,v'$. Si las perturbaciones coinciden en todos los puntos relevantes, ambas diferencias de supremos coinciden. Queda (2) para perturbaciones cualesquiera acotadas como allí, incluso elegidas en la realización. La cota $\Pr(\mathcal E_R)\le K b/s_m$ es el caso sin test de [119, (2)] con presupuesto $20b$.

## 2. Dos precios distintos para (3)

Fijada la malla, todos los $a_j$ son interiores y $a_j=k\lambda+O_{\log}(w_M)$, $k=f-r$. Las visitas $A$ están antes de $k$. En un corte relevante $z\in J_j$, completar por $F(z)$ óptimos libre y con $A$ da pérdidas $\le21b$ en la raíz. Por [08, (2)] en las $r$ filas finales de la cara,
$$
 |a-a_j|+|a'-a_j|\le K w_r ,
 \qquad z-a,\ z-a',\ z-a_j=r\lambda+O_{\log}(w_r).
$$
Se usaron $l=o(w_r)$ y $b\ll s_r$. También los tiempos de prefijo son comparables con $k\lambda$ y los tres $D$ son $\le b/10$ por simultaneidad. La restricción a las últimas $r$ filas sólo optimiza el libre $V$. En el cálculo con $A$ se puede ensayar $a$, y en el libre se puede ensayar $a'$. Esto da exactamente $D(a')\le g(z)\le D(a)$. Si $g(z)>g_j$ se toma $(y_1,y_2)=(a,a_j)$, y si $g(z)<g_j$ se toma $(a_j,a')$. Ambos casos dan $D(y_1)>D(y_2)$.

El libre a $y_1$ y el óptimo con $A$ a $y_2$ deben ser disjuntos en marcas en $I_L$. Si se encontraran allí, se intercambiarían los prefijos hasta el encuentro, conservando la parte que contiene las visitas completas a $A$ en la ruta que acaba en $y_1$. Se obtendría $C_{k,A}(y_1)+C_k(y_2)\ge C_k(y_1)+C_{k,A}(y_2)$, equivalente a $D(y_1)\le D(y_2)$. El razonamiento no presupone el orden temporal de las salidas.

Para prolongar ambas rutas se usa **el mismo** $z$. En $v=z-y_i$ y $v=z-a$, [113, (10)] da el libre de las $r$ filas igual a $r(\lambda+2\sqrt\lambda)+\beta_\lambda(v-r\lambda)+O_{\log}(s_r)$. El término cuadrático es $O_{\log}(w_r^2/(r\ell^{3/2}))=O_{\log}(s_r)$ y se tiene también la cota inferior porque $v/r\asymp\ell$. Por [07, (MC3)], $C_k(y_i)-C_k(a)=\beta_\lambda(y_i-a)+O_{\log}(s_r)$ desde el origen determinista en altura $k\asymp M$. Se cancela el término lineal y se cobran $20b$ y, en el segundo prefijo, a lo sumo $b/10$. La pérdida en la raíz es $\le K s_r$ por ruta. Por tanto $Z_1$ implica $\mathcal E_{I_L}(K s_r)$ salvo fallo arbitrario. [119, (2)] con test seguro da el primer precio ya que $K s_r/s_m\le\ell^{-\eta}$ para algún $\eta>0$.

Para la intersección se vuelve al evento **original** $Z_1$ con presupuesto $20b$. Es la existencia de una cadena de esa pérdida cuya salida $z$ en $f$ pertenece a una de las celdas y satisface $g(z)\ne g_j$. La equivalencia en ambos sentidos sale de la completación por libres. En esta propiedad sólo entran la malla fijada y la primera cara, incluido el lado de la salida. La referencia a $L$ está exclusivamente en el umbral de pérdida. Se puede usar [119, (2)] en $I_R$ con esa propiedad, obteniendo $K(b/s_m)\Pr(Z_1)$ más el error arbitrario. Usar en cambio la disjunción izquierda a presupuesto $K s_r$ como test de la segunda comparación no justificaría el factor $b/s_m$.

## 3. Inversión, únicos pisos y recuperación de todos los costos

En filas crecientes, débilmente ordenadas, sea $Y_i$ la cuenta de la fila $i$ y
$$
 K_i(t)=\sup_{v\le t}(C_{i-1}(v)-Y_i(v)),\quad
 C_i=Y_i+K_i,\qquad R_i=C_{i-1}-K_i.
$$
Los $R_i$ son las expulsiones de letras $i$ de la primera fila de RSK. Al recibir un aumento de $C_{i-1}$, se expulsa una letra $i$ si queda alguna disponible, y en otro caso crece $K_i$. Las letras $i$ presentes en esa fila son $C_i-C_{i-1}=Y_i-R_i$, lo que verifica esta regla. Los saltos originales se reparten sin repetición entre $C_f$ y $R_2,\ldots,R_f$. Con esos datos y los terminales $C_i(T)$ se conocen $K_i(T)=C_{i-1}(T)-R_i(T)$.

Se tiene $C_i-R_i\ge K_i$ con igualdad justo antes del próximo aumento de $K_i$, si existe. Así
$$
 K_i(z)=\min\{K_i(T),\inf_{y\ge z}(C_i(y)-R_i(y))\},\qquad
 C_{i-1}=R_i+K_i,\quad Y_i=C_i-K_i.
$$
Todos los ínfimos recorren los tiempos desdoblados por los lados. Un aumento del mínimo futuro truncado ocurre en un aumento unitario de $C_i$ y allí queda $K_i=C_i-R_i$. Así la reconstrucción produce cuentas de saltos unitarios disjuntas y reproduce el máximo corrido. Los terminales se mantienen al descender por los índices. Para garantizar la no negatividad y la compatibilidad con las inversiones siguientes basta
$$
                 C_i(t)\ge L_{R_{2:i}}(0,t).
$$
En efecto esta desigualdad implica $C_i\ge R_i$. Para cada opción de ínfimo de $C_{i-1}(z)$, concatenar el libre hasta $z$ en $R_{2:i-1}$ y la fila $R_i$ hasta $y$ da
$$
 C_i(y)-R_i(y)+R_i(z)\ge L_{R_{2:i-1}}(0,z).
$$
La opción $K_i(T)+R_i(z)$ satisface la misma cota por la realización válida que originó los datos. Descendiendo se recuperan todos los relojes. La necesidad del piso se ve insertando la palabra expulsada, cuyo libre es la segunda longitud. Con los datos procedentes de una realización legal ningún otro piso oculto se impone sobre la primera línea. La biyección respeta el conjunto de tiempos y la densidad constante de los tiempos ordenados y etiquetas. Esto justifica mantener los contadores expulsados con sus tiempos y los terminales, aun al variar los saltos de $C$.

Desarrollar los ínfimos hasta $k$ deja las opciones terminales en $U_k$. En las demás opciones se resta la suma de incrementos de $R_{k+1},\ldots,R_f$ con partición temporal ordenada de $[z,y]$. Minimizar sobre la partición resta exactamente el libre de esos contadores. Ello prueba (4), incluido $G_k\ge0$. Si se cambia el dato superior, el mínimo que produce $C_k$ varía a lo sumo en el error uniforme de la entrada. En $G_k$ se suma el error del propio dato y el del supremo, de ahí el factor dos. Estas fórmulas variacionales sirven también para la interpolación, sin invocar la existencia de relojes para $C^0$.

En una celda que cumple (5), con las mismas puntas, terminales, expulsiones y exterior, para una candidata $C'$ con $\|C'-C^0\|_\infty\le H$ vale
$$
 C'(y)-L_{R_{k+1:f}}(z,y)\ge C'_k(z)+2H
              \qquad(y\in J_j,\ z\le y).
$$
Se puede borrar la celda del ínfimo en **cada** $z$. El resultado es un mismo perfil en todo el intervalo temporal. Si una trayectoria cercana es legal, ese perfil domina el libre de $R_{2:k}$. Por concatenación con los contadores restantes, el supremo que se resta en $G'_k(y)$ domina el libre de $R_{2:f}$. En la celda se deduce el piso para $C'$ y en el exterior ya estaba verificado. Por la inversión anterior esto basta para la legalidad de cada candidata de saltos unitarios, origen y terminal fijos, sin saltos comunes con los expulsados y **dentro de la tolerancia $H$**. La conclusión usa una realización legal cercana con los mismos datos. El test por sí solo no afirma que la zona cercana tenga masa positiva para cada dato abstracto.

Las inversiones hasta $k$ recuperan los mismos relojes originales de todas las primeras $k$ filas. Por tanto se conocen también los óptimos con $A$, incluso si son inviables. Todos los $a_i$ dependen sólo de la malla y de parámetros deterministas. Esto conserva el vector entero $(g_i)_i$, incluidos costos con $a_i$ en la propia celda modificada. La recuperación no se limita a los valores libres de una sola salida.

## 4. Fallo del test y segunda longitud en (6)

Las mallas independientes se pueden fijar para la estimación de regularidad. [07, (MC3)] en toda la celda da $\|C-C^0\|_\infty\le H/10$ salvo fallo de potencia arbitraria eligiendo $K_1$ suficiente. Si falla (5) se puede tomar $y$ con $G_k^0(y)\le4H+H/10$, y por la cota de dos errores se tiene $G_k(y)\le5H$. De un punto relevante $z$ de la misma celda a $y$ hay distancia a lo sumo $l\ll w_f,w_{M-f}$. Los módulos de las dos caras tienen derivas $\beta_\lambda$ y $-\beta_\lambda$. Así $C(y)+F(y)\ge L-K\sqrt l$, pues $20b\ll\sqrt l$.

Para verificar la duplicación usé dos etiquetas iniciales $1,2$ y el orden $2,1$ en cada salto de $C_k$. Las demás letras, mayores, corresponden a las filas físicas $k+1,\ldots,f$. Al terminar cada par, la primera fila de inserción es como si se hubiera ingresado sólo una letra $1$. En efecto antes del par no queda ninguna $2$ en esa fila. La entrada $2$ desplaza la primera letra mayor si existe, y $1$ desplaza a $2$. Se recupera la primera longitud $C(y)$ y, además de las expulsiones de las filas mayores, se expulsa una $2$ por salto de $C_k$. Si hay dos expulsiones simultáneas, la mayor sale antes que $2$. Los contadores de las mayores siguen siendo $R_{k+1:f}$ por la recursión desde $C_k$.

La segunda longitud es el libre en esa palabra expulsada. En el mismo tiempo no se pueden tomar ambas expulsiones por su orden decreciente. Si se toma una mayor, se corta antes del par, y si se toma la copia $2$, después. Cortar entre las dos no mejora. Resulta exactamente
$$
 \sup_{z'\le y}\{C_k(z')+L_{R_{k+1:f}}(z',y)\}=C(y)-G_k(y)
$$
con los dos lados de los cortes. Por Greene hay dos cadenas disjuntas de suma $2C(y)-G_k(y)$ y cada una pesa al menos $C(y)-G_k(y)$. En cada una se puede cambiar su tramo inicial de las dos copias por un óptimo físico de las primeras $k$ filas hasta el corte al resto. Esto no baja el peso porque cada cadena tomó a lo sumo una copia por aumento. Se preserva la disjunción en las $r$ filas siguientes. Completar ambas por el mismo sufijo libre desde $y$ deja déficit $\le K\sqrt l$ en la raíz. Todos los empalmes conservan los lados y pueden elegir prefijos físicos distintos.

Se aplica [119, (2)] en las últimas $r$ filas de la cara izquierda, con presupuesto $K\sqrt l$, test seguro y $\sqrt l/s_r=\ell^{-0.015}$. Así se obtiene el primer precio de (6). Para el segundo se conserva en $I_R$ la existencia de una salida relevante de $f$ en una celda que falla (5), ahora con presupuesto $20b$. El test usa la primera cara y la malla fijada. Se quitan las condiciones de regularidad antes de la comparación. Es la probabilidad de $Z_2$ la que se multiplica por $K b/s_m$.

## 5. Fajas y alcance final

A paso $u$ fijo [119, (3)] da media acotada de la cantidad de celdas con un corte relevante, pues $20b/\sqrt u$ decrece como potencia. Cada una queda a distancia $\le u$ de la malla aleatoria de paso $l$ con probabilidad $\le3u/l$. [119, (4)] da así la primera parte de (7). La forma conjunta conserva a origen fijo la propiedad de salida cercana a la frontera de malla, y se promedia después. Incluir ambas fronteras en las fajas cubre los dos lados de una discontinuidad artificial, sin contar dos veces en la definición de $\widetilde g$.

En (1) se compara $v=-g$ con $v'=-\widetilde g$ por (2). En regularidad toda discrepancia relevante fuerza $Z_1$. La primera media del error está acotada por $b\Pr(Z_1\cap\mathcal E_R)$ más las excepciones pagadas con momentos. Para la unión de los tres sucesos en $\mathcal E_R$ se suman los precios relativos $\ell^{-0.01}$, $\ell^{-0.015}$ y $\ell^{-0.012}$. Para cobrar la cantidad de celdas, se trunca en $\ell^\epsilon$ usando [119, (3)] de cualquier orden fijo grande y la cota determinista $K w_M/l$ sobre el total de celdas. Los factores polilogarítmicos admiten tomar pérdidas de entrada menores que la final. Así se obtiene (8), con $2d+1/750-0.01<-1/400$. La uniformidad de estas medias es para cada par determinista de grupos y las posiciones permitidas. No incluye una selección del par por los relojes.

## 6. Comprobación finita de las convenciones de inversión

Enumeré las $5^7=78125$ palabras de siete instantes con cuatro etiquetas físicas y la opción de instante vacío. Con $Y_i$ el contador de la etiqueta $i$ se actualizó $C_i(t)=\max(C_{i-1}(t),C_i(t-1)+\Delta Y_i(t))$ y $\Delta R_i=\Delta C_{i-1}+\Delta Y_i-\Delta C_i$. Agrupé por los terminales y la palabra de expulsiones con sus tiempos. En las 27483 fibras resultantes se probaron las 92128 candidatas de primera línea que sitúan su número de incrementos en instantes sin expulsión. Exactamente 78125 respetaban en todo tiempo el piso dado por la longitud creciente débil de la palabra expulsada. Cada una tuvo exactamente una preimagen.

Para cada palabra, $1\le k\le3$ y los siete finales no iniciales se insertó por filas la palabra que intercala en orden temporal los pares $2,1$ de $C_k$ con las letras superiores a $k$, desplazadas para quedar sobre $2$. Se compararon las dos longitudes con $C_f(y)$ y el máximo explícito de $C_k(z)+L_{R_{k+1:f}}(z,y)$ para $0\le z\le y$, usando en el último libre sólo tiempos estrictamente posteriores a $z$. Las 1640625 comparaciones resultaron exactas. Hubo 225490 coincidencias de tiempo entre un salto de $C_k$ y una de las expulsiones superiores al recorrer las palabras y los tres niveles. La prueba de §§3–4 da las identidades generales. El recuento finito sólo controla el orden de las coincidencias y la especificación de las fibras.
