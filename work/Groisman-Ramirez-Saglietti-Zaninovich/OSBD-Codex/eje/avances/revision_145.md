# Revisión independiente de [145] · Dos filas entre dos pares ordenados

**Dictamen favorable para (3) y (5).** No encontré una falla en los empalmes, en el recorte de las optimizaciones ni en la ley armónica. La versión corregida incorpora la repulsión cúbica de [113] en lugar de la cota de [04, (P)] en la madre de altura $\lceil\lambda^{120}\rceil$. En §5 verifico que este cambio resuelve la objeción de alcance de la cita inicial.

Versión revisada de [145](145_reduccion_a_dos_pares_ordenados.md), SHA-256 cfb9fbbcd9c973da1e629b564e69c6014e7cde6e51ee13cac483c5bfeafea796. Cotejé el cambio respecto de la versión inicial 89526eaf2ec2. Tomé como insumos [141], [142], [144] y los resultados previos citados, verificando sus hipótesis en esta prueba. La ley es la de relojes independientes de Poisson de tasa uno, raíz de altura y duración deterministas, con $\ell=\lambda$ y pareja interior determinista. Se escoge el grado de ventana para cubrir también el tiempo $N\lambda$ de la raíz alta.

## 1. Los tres máximos y los cuatro problemas

Se borran las dos filas sin reducir el tiempo. Con cortes de ambos lados, $A(u-)$ recoge las marcas de las filas anteriores estrictamente anteriores a $u$ y $C(w)$ las de las filas posteriores estrictamente posteriores a $w$. Para una secuencia no vacía de las dos filas, los dos óptimos exteriores pueden concatenarse con ella. Recíprocamente toda cadena que usa la pareja se descompone así, pues las filas son vecinas. Para la clase vacía el óptimo es $L^\circ$. Esto prueba (1), incluida la posibilidad $u=w$.

Para cualquier ventana que restrinja sólo las marcas utilizables de las dos filas, llamo $M_\varnothing,M_i,M_j,M_{ij}$ a los cuatro máximos con los requisitos indicados, admitiendo la visita adicional en las dos exigencias simples. Restando $L^\circ$, son respectivamente
$$
 G=\max(0,x,y,z),\qquad X_*=\max(x,z),\qquad
 Y_*=\max(y,z),\qquad z .
$$
La interacción tiene signo $M_\varnothing+M_{ij}-M_i-M_j$. La operación de [145] equivale exactamente a
$$
 \Psi_b=\mathbf1_{\{G\le b\}}
       \{G+\max(-b,z)-\max(-b,X_*)-\max(-b,Y_*)\}.
$$
Esto incluye máximos vacíos. El indicador no cambia al aplicar el piso porque hay un cero en el máximo libre. Queda $|\Psi_b|\le4b$. En particular, para conservar el funcional basta conservar los cuatro problemas con exigencias. Sería excesivo exigir que se conserven los máximos de las clases exclusivas $x,y$ cuando quedan por debajo de $z$.

En la ventana completa, [127, §2] con el intervalo de dos filas da $0\le G-z=L-L_{\{i,j\}}\le K$, por dos incrementos de costo polilogarítmico. Así $z\ge-K>-b$ para $\lambda$ grande y el recorte inferior no opera en la fórmula anterior. En este evento el único error posible de (3) es $|Z_i|\mathbf1_{\{G>b\}}$. Las excepciones de potencia arbitraria se integran por los momentos del total de marcas y el tope $4b$. La convención de poner $Z_i=0$ en inviabilidad total es compatible con esto, ya que la probabilidad de tal inviabilidad es a lo sumo $Me^{-\lambda}$ por las $M$ franjas temporales sucesivas de longitud $\lambda$.

## 2. Empalmes para excluir la ganancia grande

Si $Z_i>0$, ninguno de $x,y,z$ puede realizar $G$, por sustitución en (2), luego $G=0$. Si $Z_i<0$, son necesarias $x>z$ e $y>z$. Por tanto todo óptimo $X$ de la primera clase es óptimo global exigiendo $i$, y todo óptimo $Y$ de la segunda lo es exigiendo $j$. En particular las llegadas de [141] son precisamente $u$ en $j$ de $Y$ y $v$ en filas $>j$ de $X$. Cuando existen son marcas distintas. [141, (2)] incluye la ausencia de llegada y el caso de existencia de elecciones con $|u-v|\ge L_0$. Pedir $S=\varnothing$, $Q=\{i,j\}$, $L_0=\lambda^{1/50}\in[1,\lambda]$ da el precio $\lambda^{-2-1/100+\epsilon}$ en primera media ponderada. No se cobra una probabilidad sin peso.

En las demás realizaciones ambos tiempos existen y están a distancia $<L_0$. La cola de $X$ **desde $v$ inclusivo** pesa $C(v-)$, pues cualquier mejora se podría empalmar al prefijo que ya visitó $i$. El prefijo de $Y$ anterior a $u$ pesa $A(u-)$ por el mismo argumento. Es importante que $C(v-)$ incluya la propia llegada de $X$. Escribo
$$
 R=L^\circ-A(u-)-C(v-).
$$

Sean $k_X,k_Y$ las cantidades de marcas de $i$ en $X$ y de $j$ en $Y$. Cuando $u<v$ denoto por $p$ el número de las primeras en $(u,v)$ y por $q$ el de las segundas en $[u,v)$.

* Si $u<v$, $R\ge0$ por monotonía de $C$. Al cortar $X$ justo antes de $u$ se pierden exactamente $p$ marcas de $i$ y su cola en $>j$. Si $k_X>p$ queda una visita a $i$. Pegar $Y$ desde $u$ da $z\ge x+y+R-p$, luego $x<p$. Si $k_X=p$, la contribución de las dos caras al peso de $X$ es $\le L^\circ$, de modo que $x\le p$.
* Si $u<v$ y $k_Y>q$, se toma $X$ antes de $v$ y $Y$ después de $v$. Se pierden $C(v-)$ de $X$ y $A(u-)+q$ de $Y$, dado que $Y$ tiene una marca de $j$ posterior a $v$ y no ha pasado a filas mayores. Se obtiene $z\ge x+y+R-q$ y $y<q$. Para $k_Y=q$ se usa directamente $y\le q$. Las dos cuentas se acotan por $K(1+L_0)$ simultáneamente mediante Chernoff y encierro por intervalos enteros.
* Si $v<u$, se pegan $X$ anterior a $v$ y $Y$ desde $u$. Se conservan las dos visitas y $z\ge x+y+R$. Por ambos signos estrictos $\max(x,y)<-R\le C(v-)-C(u-)$. Ambas llegadas son cortes de testigos de déficit $\le K$ en las fronteras $i,j$, con las filas omitidas atravesadas en tiempo cero si hace falta. [08, (2)] las coloca en el corredor de la cara derecha, cuyo centro puede variar en una fila, a precio $O(\lambda)\ll w_M$. La distancia $L_0\ll w_{M-j}$ permite [07, (MC3)] en tiempo invertido. La diferencia queda acotada por $\mu L_0+K(1+\sqrt{L_0})$.

En ambos órdenes $G\le K(1+L_0)\le b$, con margen $1/40-1/50=1/200$. Esto termina (3).

Como control finito adicional enumeré en memoria las 87 381 palabras de longitud hasta ocho en cuatro letras, con las dos centrales como pareja. En las 52 936 palabras que admiten visitar la pareja, comprobé los tres máximos y la fórmula con pisos para $b=1,2,3$. Hubo 1 616 palabras con interacción negativa según los cuatro máximos sin convención de inviabilidad total. Entre todos sus pares de elecciones óptimas de $X,Y$, verifiqué las desigualdades de los dos empalmes en las 800 elecciones con $u<v$ y del tercero en las 333 con $v<u$. En 765 faltaba la llegada derecha. La justificación uniforme es la anterior.

## 3. Localización en la raíz de $N$ filas

[144, (2)] permite $N=\lceil\lambda^{120}\rceil$, $i=\lfloor N/2\rfloor$ con pendiente $\lambda$, frente a la raíz de [142]. El error $O_\epsilon(\lambda^{-2-83/600+\epsilon})$ admite el exponente de (5). La caja privada tiene $N-2$ filas, pendiente $\theta=N\lambda/(N-2)$ y frontera tras $i-1$. Se tiene $s_{N-2}\asymp\lambda^{40+1/2}$, $w_{N-2}\asymp\lambda^{81}$, muy por debajo de la duración total. [08, (2)] ubica todos los cruces óptimos en el corredor de radio $K w_{N-2}$ alrededor de $(i-1)\theta$. Hay espacio para radio $V=\lambda^{40}$ a cada lado. El último máximo acaba con una caída unitaria de $C$, ya que $A$ sólo sube y no hay saltos simultáneos.

Para cualquiera de las cuatro optimizaciones de §1 en la raíz completa, el déficit es $\le K$ en el mismo acierto de [127]. Si una cadena óptima toma marcas de la pareja, sean $e,f$ los tiempos primero y último. Una banda de altura comparable con $\log^{12}(2+N^2\lambda)$ que contiene la pareja tiene duración $\le K\lambda$ por [08, (2)] para los cortes de esa cadena. Por tanto $0\le f-e\le K\lambda$. La cuenta usada en las dos filas es $\le f-e+K'D$ por concentración simultánea en las dos porciones temporales disjuntas. Se mantienen el prefijo anterior a $e$ y el sufijo posterior a $f$, y se recogen las marcas de la fila $i-1$ en $(e,f)$, al menos $f-e-K'D$. El orden de filas lo permite incluso si la última marca del prefijo ya estaba en $i-1$. Se incluye $e=f$ aumentando el error en una unidad. Las cuentas uniformes se obtienen en una malla entera por Chernoff, con encierro interior y exterior. La cadena resultante tiene un corte privado en $f$ y su déficit privado es $\le K''D$, por $L^\circ\le L$.

Si $|f-s|\ge U/2$, la existencia de esa cadena y del óptimo privado da la separación de [119, (1)] en una única frontera determinista. El par de tiempos es aleatorio y el enunciado ya es de existencia. Se usa la ley marginal de la caja privada con test seguro, $U/2\ll w_{N-2}$ y $K''D/\sqrt{U/2}=O(K\lambda^{-19/2})$. Fuera de esta excepción, $K\lambda\ll U/2$ deja **todas** las marcas usadas de la pareja dentro de la ventana. Si el libre se realiza sin ellas, sigue disponible sin cambio por el óptimo privado. Restringir las marcas admisibles sólo puede bajar los máximos y se conservan realizaciones de los cuatro. Por §1 se conserva $\Psi_b$. La diferencia de funcionales en la excepción cuesta a lo sumo $8b$, de modo que el error de localización en primera media es $O(\lambda^{-8})$. En falta de espacio puede definirse el recortado por cero. Después de pagar estas excepciones se promedia el recortado bajo la ley original completa, sin condicionar a que los cuatro óptimos estén localizados.

## 4. Desintegración en el último máximo privado

Para explicitar los datos se puede fijar en cada cara la totalidad de las líneas inferiores, el exterior de la primera fuera de $(s-V,s+V)$, las dos alturas laterales en $s$ y el tiempo de la caída. La ley de puentes de [07, §1] en su versión integrada se obtiene de la densidad constante de los tiempos ordenados y la biyección de registro con forma terminal fija. Los datos fijan las cantidades de saltos de cada tramo. Sólo la segunda línea interviene como piso de la primera. Si se reveló más información inferior, la ley resultante depende sólo de ese piso y de los demás datos indicados en [145], por lo que se puede olvidar la información adicional.

Para la selección de $s$ se distingue un salto de $C$ en la densidad de instantes ordenados, integrando en $ds$. Hay una sola caída elegible cuando el máximo es interior. Los extremos de las ventanas dependen ahora sólo de ese tiempo fijado. No hay empates de instantes entre caras ni otras marcas exactamente a distancia $U$ o $V$ de la distinguida, casi seguramente. Se restan $A(s)$ y $C(s-)$ a los respectivos perfiles. Las sumas privadas relativas a $L^\circ$ en el pasado y en el futuro se vuelven
$$
 -P^-(r)+Q^-(r),\qquad -1-P^+(r)+Q^+(r).
$$
La condición de último máximo pide que la primera sea $\le0$ y la segunda $<0$, ambas equivalentes al orden débil $P^\pm\ge Q^\pm$ por integridad. En el exterior la condición está decidida. En particular $A(0)=C(0-)=0$ y $C(0)=-1$ tras trasladar el origen. Los pisos y estos órdenes factorizan por lados, y no hay ponderación por longitud de meseta. Se obtienen dos parejas condicionalmente independientes de puentes. Los relojes borrados eran independientes de toda la caja privada. En la ventana con espacio, trasladarlos por $s$ deja la ley de dos procesos de tasa uno independientes y sin dependencia de los datos revelados.

## 5. Los pisos a altura de grado 120

La primera versión apelaba a [04, (P)]. Aunque el argumento de ese apartado sólo necesita las caras privadas, el enunciado inicial de [04] estaba limitado a $M\le\ell^Y$, $Y<8/3$. La sustitución por [113, (2)] incorporada durante la revisión resuelve esta cuestión. Comprobé directamente el argumento más corto.

En el corredor determinista del máximo ampliado en $2V$, las dos primeras longitudes de cada cara tienen el módulo [07, (MC3)] en su orientación de crecimiento, con pendiente común, para distancias $\le2V\ll w_{N-2}$. Esto se usa en las alturas $i-1,N-i-1\asymp N$. La diferencia de la pendiente del privado con la de referencia en la tasa satisface
$$
 \sqrt V\,|\theta^{-1/2}-\lambda^{-1/2}|
 =\sqrt{V/\lambda}\big(1-\sqrt{1-2/N}\big)
 \le 2\sqrt{V/\lambda}/N=O(\lambda^{-100.5}).
$$
Así las puntas tienen errores $\le K\sqrt V$ respecto de $\mu V$. La caída reservada cuesta a lo sumo una unidad.

En cualquier semiventana, tras sustraer la misma recta de deriva a las dos líneas, la cuerda de la primera y el piso de la segunda se apartan de sus respectivos valores en un centro de malla a distancia $\le V$ de $s$ en a lo sumo $K\sqrt V$. En efecto las dos puntas y cada punto del piso distan a lo sumo $2V$ de ese centro. Si falla la separación requerida, hay una brecha superior de tamaño $\le K'\sqrt V$ en la malla, incluida la unidad de escalera. Cada centro determinista está a una duración $\asymp N\lambda$ del origen de cada cara. Para [113, (2)] esa duración supera la cantidad de filas y la escala $\sqrt t\,n^{-1/6}$ es comparable con $s_{N-2}$. La unión en las dos caras y en todos los centros cuesta
$$
 K\,\frac{w_{N-2}}V
        \left(\frac{\sqrt V}{s_{N-2}}\right)^3
 =K\,\frac{\sqrt V}{s_{N-2}}
 =O(K\lambda^{-20.5}),
$$
además del fallo arbitrario. Se usa la ley original, antes de cualquier condicionamiento por $s$. Incluso multiplicado por $8b$, este error es menor que $\lambda^{-8}$.

## 6. Paso a los dos pares armónicos y tamaño total del error

La separación de las cuerdas y sus pisos y los límites de las puntas son observables en los datos fijados. Las condiciones de regularidad de las curvas interiores se retiran tras deducir esas condiciones exteriores. Sin piso, a extremos enteros $a\ge b'$ de un par, el orden débil cuesta $(a-b'+1)/(a+1)\ge1/(a+1)$ por reflexión. Aquí $a=O(V)$. La cola de desvío de un puente de su cuerda a escala $\sqrt V$ por un polilogaritmo suficientemente grande absorbe el costo polinómico de los órdenes en ambos pares. La retirada de pisos cuesta por tanto una excepción arbitraria en variación total.

En [12, (12)] se usan directamente los dos prefijos de radio $U$ de puentes de largo $V$, sin la regla de una banda de $9r$ filas. Aquí $U/V=\lambda^{-20}$. Para comprobar el alcance incluso si los totales de cada par casi coinciden, sean $a,b'$ sus extremos, $i',j'$ los del prefijo, $d=i'-j'+1,\ e=a-b'+1,\ z=b'-i'-1$. Para los prefijos típicos $d\le K\sqrt U,\ e\le K\sqrt V$, $z\asymp V$. El factor de reflexión es
$$
 \frac{1-\prod_{l=1}^{d}(z+l)/(z+e+l)}{de/(a+1)} .
$$
En el numerador la suma de $e/(z+e+l)$ es $de/(\mu(V-U))$ con error relativo $O(K/\sqrt V)$. Aproximar el complemento del producto por esa suma cuesta en relativo $O(K\sqrt{U/V})$, uniformemente también para $d=1$ o $e=1$. El resto del cociente son las masas de Poisson de [12] con error relativo $O(K\sqrt{U/V})$ en ese rango. Las colas de ambos lados admiten cualquier potencia por los topes de prefijo de [12]. Así se obtiene la distancia en variación total indicada en [145], también al tomar el producto de las dos leyes e incorporar las dos filas independientes. Cada par límite tiene densidad $(P(U)-Q(U)+1)\mathbf1_{\{P\ge Q\}}$ frente a los relojes independientes de tasa $\mu$, sin otro factor.

El funcional restado por $L^\circ=A(s)+C(s-)$ sólo usa incrementos en ese prefijo y las marcas de la pareja. La contribución del reemplazo es $O(K b\lambda^{-10})$, que junto con la localización y el fallo de pisos da $O(\lambda^{-8})$. De (3), [144, (2)] y [142, (3)] resulta
$$
 v(\lambda)=\kappa_Dp(\lambda)-\mathbb E_*\Psi_b(U)
                  +O_\epsilon(\lambda^{-2-1/100+\epsilon}).
$$
La precisión se refiere a la función escalar con $\ell=\lambda$. El indicador $G\le b$ sigue en el funcional bajo la ley armónica. No se ha deducido su eliminación ni un límite para la interacción reescalada.
