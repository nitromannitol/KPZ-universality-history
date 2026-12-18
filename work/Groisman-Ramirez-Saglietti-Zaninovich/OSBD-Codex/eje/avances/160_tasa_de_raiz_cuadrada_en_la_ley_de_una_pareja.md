# Precisión de raíz cuadrada en la ley de una pareja

**13 de diciembre de 2026.** Comparamos las tasas correspondientes a $\lambda$ y $2\lambda$, con la altura de la raíz suficientemente grande y el mismo truncamiento en ambas comparaciones. Para el signo negativo se divide según la separación de las dos llegadas. Esto permite que la probabilidad del ensayo y la de un retorno tardío se compensen con el precio de variar las tasas, usando [159, (2)].

## 1. Resultado y paso a las tasas físicas

Sea $N_\lambda=\lceil\lambda^{120}\rceil$, $i_\lambda=\lfloor N_\lambda/2\rfloor$ y
$$
          j(\lambda)=\lambda^2\mathbb E_{N_\lambda} Z_{i_\lambda},
$$
con la duración por fila igual a $\lambda$ y el convenio de [142, §1]. Con $J_*$ de [147, (1)], para todo $\epsilon>0$,
$$
                  |j(\lambda)-J_*|\le C_\epsilon
                                     \lambda^{-1/2+\epsilon}.      \tag{1}
$$
Vale también por partes positiva y negativa con las constantes respectivas de [147]. En particular, por [144, (1)] vale en cualquier raíz determinista de altura $M\in[\lambda^3,\lambda^P]$ de grado fijo con márgenes proporcionales, tomando el radio $\lceil\lambda^{3/2}\rceil$ para la comparación de las parejas. Esta última extensión se afirma para la media con signo.

Por [153, (1)] ya sabemos que $j(\lambda)\to J_*$, también con la correspondiente separación por signos. Nos bastará la estimación de $|j(\lambda)-j(2\lambda)|$ al orden indicado, pues podremos sumar en $\lambda,2\lambda,4\lambda,\ldots$ con $0<\epsilon<1/2$. Tomamos $0<\eta<1/10$ fijo, $m=\lfloor(1/2-\eta)\log_2\lambda\rfloor$ y usamos las escalas
$$
          h=1,2,4,\ldots,2^m,\qquad U=\lambda^{20},\quad V=\lambda^{40}.
$$
Para $\sigma=\lambda,2\lambda$ ponemos $\mu_\sigma=1+\sigma^{-1/2}$ y $q_\sigma=1/\mu_\sigma$. Todas las potencias y polilogaritmos de corte que siguen se eligen **comunes** a ambas tasas en función de $\lambda$. En particular usaremos enteros
$$
         b_0=\lceil K_0\rceil,\qquad b_h=\lceil K_1 h\rceil
                   \quad(h\ge1),\qquad K_1\ge 2 b_0 ,
$$
para polilogaritmos suficientemente grandes, que indicaremos en §2.

Definimos funcionales en las palabras físicas de [159, §1] leídas hasta $t$ desde el origen en ambos sentidos. Exigimos siempre el orden exterior en ambos lados hasta $t$, y en caso contrario damos valor cero. Para las ganancias $x,y,z,G$ de [145, (1)–(2)] con $L^\circ=0$ usamos estas dos reglas.

* $F_0(t)$ es $\Psi_{b_0}$ de [145, §1], incluyendo el indicador correspondiente.
* Para $h\ge1$ usamos $b_0<G\le b_h$, $G-z\le b_0$, $x>z$, $y>z$ y $Z=G+z-x-y<0$. Si se cumplen, elegimos en cada clase de $x,y$ la primera lista óptima de marcas interiores en orden lexicográfico de los tiempos, con prioridad a la lista más corta si una es prefijo de otra. Sea $u$ la primera marca de la lista de $y$ y $v$ la primera caída de $C$ después de la última marca de la lista de $x$. Exigimos que exista $v$, que ambas listas y $v$ estén en $[-t/2,t/2]$ y que
$$
             h^2\le |u-v|<4h^2 ,
$$
  omitiendo la cota inferior para $h=1$. Definimos $F_h(t)=Z$ si se satisfacen todos estos requisitos y cero en los demás casos.

Tenemos $|F_0|\le4b_0$ y $|F_h|\le b_0$ para $h>0$, pues $x,y\le G$. Cada $F_h(t)$ está soportado en las dos supervivencias de [147, §2] con nivel $b_h$ (incluido $h=0$). Además, para $h>0$ el suceso $\{F_h(t)\ne0\}$ implica $\mathcal B_h(t)$ de [159, §1] con umbral $b_0$. En efecto, los óptimos de clase se completan en las filas $E,F$ antes y después de cada lista. Sus déficits son $\le b_0$ y la primera caída de $C$ después de la lista de $x$ es la primera marca de $F$ en esa cadena. La marca añadida en cero se cuenta en este procedimiento.

## 2. Costo del truncamiento

Con $\mathcal M$ de [159, §1] afirmamos que para todo $\epsilon'>0$ y las dos elecciones de $\sigma$,
$$
 \left|j(\sigma)-q_\sigma^4\sum_{h\ge0}
                  \mathcal M_{\mu_\sigma,b_h}[F_h(U)]\right|
                   \le C_{\epsilon',\eta}
                                \lambda^{-1/2+\eta+\epsilon'}.     \tag{2}
$$
En esta suma y las siguientes $h\ge0$ indica cero y la lista diádica de §1.

Primero usamos los funcionales en la raíz física de $N_\sigma$ filas, trasladando al origen la última caída del máximo privado en el problema sin las dos filas. En el dominio temporal original completo no imponemos la condición de mitad interior. Las dos caras se restan en sus valores en el lado izquierdo de la caída, con lo cual se toma $L^\circ=0$. En la regularidad de [145, §1], simultánea a potencia de fallo tan grande como sea necesario, $G-z\le b_0$ para $K_0$ suficientemente grande. Así para $G\le b_0$ se recupera exactamente el valor de $Z_{i_\sigma}$ por $F_0$ y para $G>b_0$ sólo puede contribuir el signo negativo, con $x,y>z$.

Las llegadas $u,v$ de las listas elegidas en este caso son admisibles en [141, (2)]. Para $v$ sea $w$ la última marca de la lista en la fila $i_\sigma$. La primera caída de $C$ posterior a $w$ pertenece a un sufijo óptimo que comienza en esa marca de caída. En efecto el valor se mantiene desde $w$ hasta antes de la caída, y una cadena que lo realiza partiendo de allí debe usar esa marca, porque sin ella el valor baja. Sirve también desde $w$. Si no hay caída, se usa la ausencia de llegada. Se completan los otros tramos por optimización libre, pues $x,y$ son estrictamente mayores que $z$. Por [141, (2)] con $L_0=\lambda^{1-2\eta}\le\sigma$, la contribución, después de multiplicar por $\sigma^2$, de las ausencias y de las separaciones fuera de la lista es $\le C_{\epsilon',\eta}\lambda^{-1/2+\eta+\epsilon'}$. El límite superior excluido $4\cdot 2^{2m}$ supera $L_0$.

En cada intervalo de separaciones restante, [153, (2)] da $G\le K(1+\sqrt{|u-v|})\le b_h$ con $K_1$ suficientemente grande. Se usa la prueba de esa desigualdad, por empalmes y módulos simultáneos de las cuentas, válida para todas las distancias $\le\sigma$, pues $4\cdot2^{2m}\le\sigma$ para $\lambda$ grande. Los intervalos de separaciones son disjuntos. Así la suma recupera el funcional en el complemento de las excepciones indicadas.

Para el recorte a $[-U,U]$ repetimos [145, §2] con distancia de corte $U/8$ en la aplicación de [119, (1)]. Salvo probabilidad $\le K\sqrt{\sigma/U}+O_A(\lambda^{-A})$, **todo** óptimo de los cuatro problemas (libre, visita de cada fila y visita de ambas) que usa las filas retiradas tiene sus marcas interiores en $[-U/4,U/4]$. En efecto tienen todos déficit $\le b_0$, el tiempo en esas filas es $\le K\sigma$, y otra elección exigiría en la caja privada dos cruces a distancia al menos $U/8$ y déficit $K\sqrt\sigma$. Se conserva $F_0$ porque se preservan los máximos con exigencias. Para los otros funcionales se preservan también $G,z,\max(x,z),\max(y,z)$, de modo que se conservan las desigualdades estrictas $x>z$, $y>z$ y sus negaciones. Bajo ambas desigualdades, **todas** las listas de las clases de $x,y$ que realizan los máximos se conservan. Las elecciones son las mismas. La caída posterior a la última marca de la lista de $x$ ocurre antes de $U/2$ en coordenada trasladada, pues por [07, (MC3)] en el corredor la caída total en un intervalo de longitud $U/8$ es positiva. Se aplican los márgenes de [145, §2] con $\sigma\asymp\lambda$ y $U\ll w_{N_\sigma}$. Esto justifica la restricción de mitad interior, incluso en los casos de separación que iban a quedar fuera de la lista.

Los $F_h$ acotados se transfieren a la ley de [145, (4)] con tasa $\mu_\sigma$ por la desintegración de [145, §2]. En efecto las caras se usan sólo a través de sus incrementos desde el último máximo, y con alturas $N_\sigma$ los errores de variación total se mantienen $\le K\sqrt V/s_{N_\sigma-2}+K\sqrt{U/V}+O_A(\lambda^{-A})$. Las excepciones de los recortes y de la transferencia se pagan contra la suma de los topes, que es polilogarítmica. Las de regularidad de las ganancias originales se pagan por momentos antes de aplicar los topes.

Aplicamos ahora [146, (5)] a los dos semiejes como en [147, (7)] con cada funcional, pues por construcción está soportado en las dos supervivencias con $b_h+1\le\sqrt\sigma$. El precio por lado antes de la multiplicación por $\sigma^2$ es $\le K\lambda^{-8}$, usando $U=\lambda^{20}\asymp\sigma^{20}$ en la demostración de [146, (5)]. El orden exterior sigue incluido en el integrando. El prefactor del resultado en la medida $\mathcal M$ es $\sigma^2(1-q_\sigma)^4=q_\sigma^4$. Esto prueba (2).

## 3. Desde un horizonte hasta el siguiente

Fijamos $\mu=1$ o $\mu=\mu_\sigma$ y $b=b_h$. Sea $t_h=128(b_h+1)^2$. Para $t_h\le r\le r'\le U$ y $r\le\lambda$ se tiene
$$
 \begin{split}
   \mathcal M_{\mu,b}[|F_h(t_h)|]&\le K/(1+h),\\
   \mathcal M_{\mu,b}[|F_h(r')-F_h(r)|]&\le K/\sqrt r.
 \end{split}                                                       \tag{3}
$$
Aquí los polilogaritmos son uniformes en las escalas usadas. Para $h>0$ la primera desigualdad sigue de [159, (2)]. Para $h=0$ basta la masa total $H_q[b_0]H_q[b_0+1]\le K$.

En ambas supervivencias, si después de $r/4$ y hasta $r'$ ninguna primera coordenada baja hasta $3b+2$, la comparación de [147, §2] implica que toda palabra que use una marca interior fuera de $[-r/4,r/4]$ tiene ganancia menor que $-b$. Tampoco cambia el orden exterior entre $r$ y $r'$. En particular se conserva $F_0$ para su propio nivel. Para $h>0$ se conservan $G$ y el test $G-z\le b_0$ cuando $G>b_0$, pues se necesita $z>0$ en tal caso. Si además $x>z$ e $y>z$, las listas de óptimos permanecen idénticas y todas están en $[-r/4,r/4]$. Si falla alguna desigualdad estricta, tampoco puede pasar a cumplirse al agrandar la ventana sin un retorno. Para la hora $v$ basta que haya una caída de $C$ en $(r/4,r/2)$. La ausencia cuesta menos que cualquier potencia en $\mathcal M_{\mu,b}$, por la ley de Poisson en la medida libre, el peso (1) de [159] y $r\ge128(b_0+1)^2$ eligiendo $K_0\ge\log^2(2+\lambda)$. Así, salvo esa excepción, todo cambio necesita el retorno tras $r/4$.

Para $h>0$ una de las dos evaluaciones no nulas exige su ensayo $\mathcal B_h$. Aplicamos [159, (2)] con $T=r'$, $R=r/4$ a $t=r',r$ por separado, manteniendo para las dos la misma ley hasta $T$. Para $h=0$ usamos [146, (3)] con la masa total polilogarítmica y los niveles $b_0,b_0+1\le\sqrt{r/4}$. Esto demuestra la segunda línea de (3).

## 4. Variación de las tasas

Sea $W=\lambda^{1-\eta}$. Para $\lambda$ grande, todos los $t_h$ son menores que $W$. Entre $t_h$ y $W$ se aplica la estimación de densidades de [153, (4)] con los pesos **sin normalizar**. En concreto, sobre prefijos de longitud $s\in[t_h,W]$, salvo conjuntos de masa de potencia arbitraria para ambas medidas,
$$
 \left|\frac{d(q_\sigma^4\mathcal M_{\mu_\sigma,b_h})}
               {d\mathcal M_{1,b_h}}-1\right|
                             \le K\sqrt{s/\lambda}.                \tag{4}
$$
Para verlo, los dos prefijos vivos son los mismos y cada cociente de pesos finales es el de [146, (1)] en un mismo estado. Como $b_h+1\le\sqrt s$ y los dos contadores exteriores en cada lado distan de $s$ en $\le K\sqrt s$ fuera de las excepciones, la mayor holgura es $\le K'\sqrt s$. Esto acota en módulo los logaritmos de los cocientes de las funciones armónicas por $K\sqrt{s/\lambda}$. Lo mismo para las densidades de Poisson, por cancelación de la deriva lineal al desarrollar $\log\mu_\sigma$, y para el prefactor. El costo de las excepciones sigue siendo arbitrario por el grado polinómico de las densidades (1) de [159] respecto de sus propias medidas libres. Como $s\le W$, se obtiene (4).

Desde $t_h$ hasta $W$ duplicamos el horizonte, acortando el último paso. En el radio inicial la variación de la integral de $F_h(t_h)$ al cambiar las tasas según (4) es $\le K\sqrt{t_h/\lambda}/(1+h)\le K'/\sqrt\lambda$ por (3). En cada paso de $r$ a $r'\le2r$ aplicamos (4) al radio mayor sobre el incremento $F_h(r')-F_h(r)$. El costo es $\le K\sqrt{r'/\lambda}/\sqrt r\le K'/\sqrt\lambda$. Para pasar de $W$ a $U$ en la ley de tasa $\mu_\sigma$ usamos (3) con $r=W$, a costo $K/\sqrt W$. Sumando los radios y las escalas de separación se obtiene para cada $\sigma$ el mismo término de referencia,
$$
 \left|q_\sigma^4\sum_{h\ge0}\mathcal M_{\mu_\sigma,b_h}[F_h(U)]
                  -\sum_{h\ge0}\mathcal M_{1,b_h}[F_h(W)]\right|
                       \le K\lambda^{-1/2+\eta/2}.
$$
Esto usa sólo integrales finitas y no exige que el término de referencia converja por sí mismo. Con (2), eligiendo $\eta,\epsilon'$ menores que $\epsilon/3$ y sumando las diferencias como en §1 queda (1).

Las partes positiva y negativa se conservan en (2) por la disjunción de las clases en el cálculo físico y por los mismos precios absolutos de los términos descartados. Para los cambios de horizonte y de ley se usan respectivamente la propiedad de Lipschitz de ambas partes y el mismo tope de módulo. Esto demuestra también el enunciado por signos.
