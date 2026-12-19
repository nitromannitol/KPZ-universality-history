# Costo individual, pisos con peso y decorrelación en todas las escalas

**13 de diciembre de 2026.** Extensión de [04, (E3)] a radios comparables con la altura y paso de esa estimación a una regla local. Se evita la pérdida debida a cobrar la separación de pisos sin exigir la omisión. Las diferencias entre radios de lectura sólo se suman en el cálculo de las medias contra tests.

## 1. Pisos en una omisión

Se considera una caja determinista de $M$ filas de Poisson independientes de tasa uno, $M\ge\ell^{1+c}$ con $c>0$ fijo, tiempo $M\lambda$ con $\lambda\asymp\ell$, tamaño a lo sumo polinómico fijo. Se usan $s_h=\sqrt\ell h^{1/3},\ w_h=s_h^2,\ q_h=h/\ell$, $D=\sqrt\lambda$. Para una fila $i$ con márgenes $\ge c_0M$ se usan la omisión $O_i$ por la canónica inferior, el costo individual $c_i$ y el último máximo privado $s$ de las dos caras $A,C$ como en [04, §§1–2]. $K$ permite potencias del logaritmo de la ventana que pueden cambiar en cada uso. Los fallos de potencia arbitraria se piden con margen suficiente para todas las uniones e integraciones.

Sea $H$ un radio temporal de orden al menos una potencia positiva, $H\le w_M\ell^{-\rho}$ con $\rho>0$ fijo. Escribimos $\mathcal P_H$ para el fallo de separación de las cuerdas y pisos de [04, (P)], con cualquier polilogaritmo fijo en el umbral. Entonces para cada $\epsilon>0$,
$$
 \Pr(O_i,\mathcal P_H)\le C_\epsilon\ell^\epsilon
                       \ell^{-1}\sqrt H/s_M .                      \tag{1}
$$
Si $H<\ell$, la propia (P) de [04] lo da porque $(\sqrt H/s_M)^4\le M^{-4/3}\le\ell^{-1}$. Para $H\ge\ell$, el fallo implica, salvo excepción arbitraria, una brecha de las dos primeras líneas libres de una de las caras $\le K\sqrt H$ en un punto de la malla determinista de paso $H$ en el corredor de $s$. En efecto el radio del corredor es $K w_M$ y [07, (MC3)] permite redondear el punto y conservar la brecha con el umbral aumentado. La desviación de la cuerda respecto del perfil se acota por el mismo módulo.

### Reemplazar las últimas filas de una cara

Alrededor de $i$ tomamos una banda de $2n_0+1$ filas con $n_0=\lceil\Lambda^{12}\rceil$ como en [01, §2], y volvemos a muestrearla con relojes independientes, dejando las demás filas. En la cara izquierda se cambian las últimas $n_0$ filas. La lectura reflejada de la derecha tiene la misma descripción. Demostramos que una brecha $\le K\sqrt H$ en la malla anterior implica una brecha $\le K'\sqrt H$ en el **mismo sitio de la copia**, simultáneamente salvo excepción arbitraria en ambos entornos.

En ese sitio la caja de la cara tiene altura $\asymp M$, pendiente comparable y libre $L$. Por Greene hay dos cadenas disjuntas en marcas de peso total $\ge 2L-K\sqrt H$. Cada una tiene por tanto déficit $\le K\sqrt H$. Fijemos
$$
 h_0=\left\lceil\Lambda^B(n_0+\sqrt H/D)\right\rceil
$$
con $B$ grande fijo. Se tiene $n_0\le h_0=o(M)$, pues $\sqrt H/D\lesssim M^{1/3}$. Por [08, (2)] sus duraciones en las últimas $h_0$ filas son $\le C\ell h_0$. Se verifica la condición con $h_0^{-1/3}\sqrt{\Lambda+K\sqrt H/s_{h_0}}=o(1)$ tomando $B$ suficientemente grande. Se conservan los dos prefijos anteriores a las últimas $n_0$ filas. Si $v_1,v_2$ son las duraciones restantes respectivas, se tiene $v_1,v_2\le C\ell h_0$. En la copia se continúa cada cadena en una sola fila de las últimas $n_0$, distinta para cada una, por toda la duración que le queda. Son admisibles saltos de filas sin recoger marcas y ambas siguen disjuntas. La pérdida agregada es a lo sumo
$$
 K(1+\sqrt{\ell h_0})\le K' (D+\sqrt{D\sqrt H})\le K''\sqrt H .
$$
En efecto la cota superior del peso de cada cola se obtiene sumando en a lo sumo $n_0$ filas las desviaciones de cuentas en cualquier intervalo de longitud $\le C\ell h_0$, y la inferior de la nueva cola se obtiene en una sola fila. Sirve Chernoff en malla entera y monotonía, simultáneamente en los dos entornos. El último paso usa $H\ge\ell$.

El libre nuevo es a lo sumo $L+K D$, pasando una geodésica nueva al entorno anterior con el mismo argumento para una sola cadena. En este caso [08, (2)] directamente en las $n_0$ filas da duración $\le C\ell n_0$. Por la cota anterior del peso doble y Greene se obtiene la brecha afirmada, incluida la unidad de escalera. No se ha supuesto una desigualdad en sentido inverso para el entrelazamiento de las segundas líneas.

### Cobro de la omisión

En la copia, el evento de brecha pequeña en alguno de los puntos deterministas de las dos caras tiene probabilidad
$$
 \le K(w_M/H)(\sqrt H/s_M)^3=K\sqrt H/s_M
$$
por [07, §3]. No se requiere ya localizar el último máximo en la copia. En el entorno original, salvo fallo arbitrario, la omisión obliga al ensayo de una sola fila de [01, §§2 y 5] en la banda elegida. Fijado el exterior, su probabilidad es $\le K Z/\ell$ con $Z$ la longitud de la lista exterior de celdas de entrada a esa banda. En efecto se usa la lista para una banda de altura polilogarítmica, con dos gradientes a cada lado en la llegada, umbrales constantes, costo por Mecke $K/\ell^2$ por unidad de tiempo y ventanas de longitud $K\ell$. Se entiende el ensayo con la localización y los requisitos de gradientes, sin imponer la regularidad del exterior dentro de la probabilidad. Los momentos de $Z$ de todos los órdenes son polilogarítmicos por [01, §2]. Se corta la lista en $\ell^{\epsilon/2}$.

El ensayo de la banda original y la brecha en la copia son independientes dados los relojes exteriores. Se retiran antes los eventos de regularidad conjunta usados para deducir ambas condiciones necesarias. Se aplica la cota condicional del ensayo, se integra la probabilidad de brecha en la copia y se agregan los errores. Esto prueba (1).
## 2. Decorrelación de un costo individual

Sea $\kappa_D$ la función de [03, (7)] evaluada en $\mu=1+1/D$. Para referencia, si $\Delta=|\lambda-\lambda'|/\ell$ y $A_0>0$ fijo,
$$
 |\kappa_D-\kappa_{\sqrt{\lambda'}}|
       \le K\ell^{-1/2}\Delta+O_{A_0}(\ell^{-A_0}),\qquad
 |\kappa_D-\kappa|\le C\ell^{-1/2}.                              \tag{2}
$$
En efecto el segundo enunciado es [03, (13)]. Para el primero en [03, (5)] se integra el módulo de la primera derivada sólo hasta $t=\ell^{2A_0+4}$, con costo $O_{A_0}(1+\log\ell)$, y se acotan ambas colas sin derivar por $O(\ell^{-A_0-2})$. En (7) de esa nota la raíz es suave y el denominador no se acerca a cero. No se ha integrado hasta infinito una mayorante que contiene $t^{-1}$.

Para todo $m$ con $\ell\le m\le c_0M/10$, y para cada familia de tests $Y_i$ de módulo $\le1$ legibles en la canónica y los relojes hasta la fila $i-1-m$, se tiene en cualquier conjunto determinista $\mathcal J$ con los márgenes de §1
$$
 \sum_{i\in\mathcal J}
  \big|\mathbb E[(c_i-\kappa_D\mathbf1_{O_i})Y_i]\big|
      \le C_\epsilon\ell^\epsilon q_M/s_m .                       \tag{3}
$$
Para esta cota se necesita que la contribución al error del fallo de pisos tras la selección en las ventanas de [04, §5] sea a lo sumo de orden $q_M/s_m$, incluso cuando $m$ es grande. La cota (1) a secas a radio máximo $H\asymp w_m$ da $q_M s_m/s_M$, que **no** es suficiente. La corrección es elegir el radio exigiendo a la vez la separación de los pisos, y cobrar el retorno con la brecha pequeña. Presentamos el detalle a continuación.
Denotemos por $G_i(W)$ la presencia en el último máximo privado $s$ de una brecha en alguna de las dos caras de tamaño $\le K\sqrt W$ (permitiendo un polilogaritmo fijo tan grande como se necesite). La prueba de (1) da
$$
 \Pr(O_i,G_i(W))\le C_\alpha\ell^\alpha
                      \ell^{-1}\sqrt W/s_M,                      \tag{4}
$$
pues para $W<\ell$ basta [04, (P)] con umbral mayor en la punta de cuerda. Se permiten ambos lados de la caída. Si $\mathcal R(a,u)$ es el retorno de [04, §4], para $a$ creciente como potencia y $a\le W\le w_m\ell^{-\rho}$ se tiene
$$
 \Pr(O_i,\mathcal R(a,u),G_i(W))
   \le C_\alpha\ell^\alpha
         \frac{(u+1)\sqrt W}{\ell\,s_M\sqrt a}+O_A(\ell^{-A}).
                                                                    \tag{5}
$$
En efecto se usa el desplazamiento de [04, (R1)] en las vecinas de la celda de $s$ de largo $a/4$. Se mantienen la omisión y $s$. Para un retorno futuro se sube el perfil $C$ y para uno pasado $A$. Si la brecha es la de la cara no modificada, queda fija. Si se modifica la primera línea de la cara de esa brecha, se conservan su piso y todo lo inferior, y la primera se sube en $\le\sqrt a$ en $s$. En las imágenes se tiene por tanto el evento de (4) con el polilogaritmo aumentado. La multiplicidad es $\le C(u+1)$ pues el máximo privado en la celda es afín en el reparto binomial y el máximo de los candidatos lejanos queda fijo en ese reparto. Se usan los candidatos con última marca lejana en el futuro y primera marca lejana en el pasado, además de los cruces sin visita. Cuando $u$ supera $\sqrt a$ se aplica (4) directamente. Los pesos binomiales y el número de imágenes se estiman como en [08, §4], con la restricción de piso. Ninguna condición de regularidad interior de la fuente se exige en la imagen.

En particular no hace falta conservar los relojes crudos de la cara cuyo perfil se sube. Para ver con detalle que se conserva $O_i$, en el privado se sube el máximo en el incremento $j$ y el conjunto de cruces óptimos se contrae sin perder el último. Los pesos de todas las visitas suben a lo sumo en $j$, pues sólo consultan esa cara en un extremo de la visita, y la exigencia estricta para una visita futura en [04, §2] se conserva. La fila privada y la otra cara no se tocan. El último cruce en la imagen distingue la celda en la suma de imágenes. La brecha de [04, (P)] en la fuente se cambió por la condición en el propio $s$ antes de variar la curva, usando (MC3) y su excepción de potencia arbitraria.

**Elección conjunta.** En [04, §§3 y 5] usamos la malla de radios con $\sqrt H_{\min}=\ell^\rho$, $\sqrt H_{\max}=s_m\ell^{-\rho}$ y cocientes de raíces sucesivas $\le\ell^{2\rho}$. Se elige el mayor que pasa el test (F) de esa nota **y** la separación de los cuatro pisos de §1. Esto se decide en los datos $\mathcal D_H$ de [04] con la marca privada y los dos valores $I(H)$ fijados. Se puede exigir la regularidad de los extremos de [04, (T)] en esos datos, pues sus fallos en el ambiente se pagan por la excepción arbitraria. La elección en la ley restringida a $O_i$ es medible antes de comparar los puentes, por el anidamiento de esos datos. El test del prefijo se prolonga como en [04, §3], sin condicionar las estimaciones de puentes a su regularidad interior. Al fallar todos los radios, en la escala mínima se paga [04, (R2)] o (4), de costo conjunto
$$
 \le C_\alpha K\ell^{\alpha+\rho}/(\ell s_m)
$$
por fila, usando $\Pr(O_i)\le K/\ell$ y $s_m\lesssim s_M$.

A radio elegido no se paga ningún fallo de pisos en [04, (E1)–(E2)]. Retirarlos y reponerlos en los datos separados cuesta una excepción de potencia arbitraria por [03, §3]. Para el radio máximo, la estimación (E1) sin ese sumando cuesta $K\Pr(O_i)/\sqrt H$. Para cada radio menor, sea $W$ el inmediatamente mayor. El fallo de (F) a ese radio da [04, (R2)–(R3)] con $b_W=K\sqrt W$ y se paga exactamente como en (E2). En el otro caso se tiene $G_i(W)$ en regularidad. Al repetir la prueba de (E2) se obtienen las cotas siguientes.

* Para el error $K/\sqrt H$ de [03, (8)] se multiplica por (4), a costo $\le C_\alpha K\ell^\alpha\sqrt{W/H}/(\ell s_M)$.
* El error $K/(1+j)$ con $j=J(H)$ se suma por niveles diádicos hasta $\sqrt H$. En $j\le u$ se tiene $\mathcal R(H/2,u+1)$ por la prueba de [04, (E1)] y se usa (5). Por encima de $\sqrt H$ basta el punto anterior.
* Si la palabra de prefijo que se retira es larga, hay un retorno a distancia $H/(10\Lambda^{C_2})$ con tolerancia polilogarítmica. Si al pasar del mínimo de la ventana al físico cambia una cola a umbral polilogarítmico, hay un retorno a distancia $H$ con esa tolerancia aumentada en uno. En ambos casos se usa (5), reponiendo los pisos antes de estimar en la ley original. El umbral polilogarítmico domina simultáneamente los costos individuales por la inserción de [01, §5].

En estas tres cuentas el precio por radio es a lo sumo $C_\alpha K\ell^\alpha(1+\sqrt{W/H})/(\ell s_m)$ más las excepciones. Los rangos de [04, (R2)–(R3)] para este $m$ sólo usan bloques de altura comparable con $m$ en las dos caras, con espacio por $m\le c_0 M/10$, y tolerancias $\le K\sqrt W\ll s_m$. La lectura local en el retorno corto está en la cara conservada del ensayo de disjunción. Los radios temporales son $\ll w_M,w_m$ con margen. Así se incluyen las alturas polinómicas y $m$ comparable con $M$. Se eligen $\rho,\alpha$ suficientemente pequeños según $\epsilon$ y se suman las filas, los radios y los umbrales como en [04, §5]. Resulta (3).
## 3. De las visitas globales a una misma regla local

Para un entero $u\ge\ell$, sea $\widehat c_i^{\,u}$ el costo individual entre dos marcas canónicas a lo sumo a $u$ filas de $i$, una de fila menor y la otra mayor, conservándolas y exigiendo una visita en $i$. Se usa cero si la canónica visita $i$. En otro caso se minimiza la pérdida de la sustitución, con tope $K_*$ que se asigna también a la falta de candidato. Fijamos por ejemplo $K_*=(\log(2+\ell))^{200}$, suficiente para las inserciones de [01, §5] a cualquier grado polinómico fijo tras aumentar $\ell$. Se usa el mismo tope en todos los radios. La regla es boreliana e invariante al trasladar el tiempo y sólo requiere los relojes y la canónica en esas filas. Para (6) se amplía el alcance de §1 a toda altura polinómica $M\ge\ell$. Si $i$ dista al menos $2u$ de las puntas en una caja determinista y tiene márgenes de proporción fija, entonces
$$
 \mathbb E|c_i-\widehat c_i^{\,u}|\le K/(\ell s_u).                \tag{6}
$$
Se repite la cuenta de [10, (8)] por fila usando [08, §5] en este rango ampliado. Una omisión tiene probabilidad $\le K/\ell$ y la inserción de [01, §5] da $c_i\le K_*$ salvo fallo arbitrario, pues hasta una marca a distancia temporal $O(\Lambda)$ se sacrifican marcas de $O(\Lambda^{12})$ filas por [08, (2)], con $O(\Lambda)$ marcas por fila. A ambos lados de $i$ se consideran la última marca común antes de esa fila y la primera después, con extremos ficticios si faltan. Si ambas son reales y están dentro del radio, el óptimo de una visita individual da entre ellas un candidato de costo $c_i$ por sustitución. Una discrepancia, salvo fallo arbitrario, exige una omisión y un arco de un óptimo individual que excede el radio en algún lado. En una banda determinista de altura comparable con $u$ a ese lado hay dos cadenas disjuntas en marcas de déficit polilogarítmico. Se usan [08, §§2–4] a escala $u$ con costo la omisión, de probabilidad $\le K/\ell$. La suma en la malla es polilogarítmica y $c_i\le K_*$ salvo la excepción pagada por momentos.

Fijemos $r$ diádico en $[\ell,\ell^2]$ y usemos todos los $h=2r,4r,\ldots,h_*$ hasta el mayor $\le\ell^{150}$. Sea
$$
 W_{i,h}=\widehat c_i^{\,h}-\widehat c_i^{\,h/2}.
$$
El puntaje es de módulo $\le K_*$ y no positivo. Para [12, (G)] se toma la banda de $9h$ filas con $i$ en su centro, redondeando la fila hacia abajo. Se puede situar la fila en el centro del bloque central de $h$ filas, de modo que $[i-h,i+h]$ quede en las $3h$ filas de lectura. El precio de (G) es
$$
 g_h=1/(\ell s_h).
$$
En efecto en los vértices de los recortes deterministas, con márgenes de más de $2h$ desde $i$, (6) da ese precio salvo un polilogaritmo. Se aplica (TRm) al módulo del puntaje, como en [10, (11)]. Se conserva la misma diferencia de costos entre marcas canónicas al coincidir en el tramo leído.

Escribamos $z_h(\lambda)$ para la media de [12] de ese puntaje, con precisión de (3) de dicha nota fijada por ejemplo en $\ell^{-200}$ antes del horizonte. Definimos
$$
 \varphi_r(\lambda)=-\sum_{2r\le h\le h_*}^{\rm diádico} z_h(\lambda).
$$
Se tienen para cada $\alpha>0$
$$
 |\varphi_r(\lambda)|\le C_\alpha\ell^\alpha/(\ell s_r),\qquad
 \ell|\varphi_r(\lambda)-\varphi_r(\lambda')|
 \le C_\alpha\ell^\alpha(\ell^{-1/2}\Delta+\ell^{-100}) .           \tag{7}
$$
Se usa [12, (1), (3)] y $h^{1/3}/s_h=\ell^{-1/2}$, con suma logarítmica en el cambio de pendiente.

Para raíces de altura $M\le 2\ell^{120}$ en el rango de §1 y $r\ell^\gamma\le m\le c_0 M/10$ con $\gamma>0$ fijo, vale
$$
 \boxed{\ 
 \sum_{i\in\mathcal J}
 \left|\mathbb E\big[(\widehat c_i^{\,r}
       -\kappa_D\mathbf1_{O_i}-\varphi_r(\lambda))Y_i\big]\right|
       \le C_\epsilon\ell^\epsilon q_M/s_m .
 \ }                                                              \tag{8}
$$
En efecto sea $h'$ el mayor diádico de la lista con $h'\le m/100$. Se descompone
$$
 \widehat c_i^{\,r}-\kappa_D\mathbf1_{O_i}-\varphi_r
  = c_i-\kappa_D\mathbf1_{O_i}
    +(\widehat c_i^{\,h'}-c_i)
    -\sum_{2r\le h\le h'}(W_{i,h}-z_h)
    +\sum_{h'<h\le h_*} z_h
$$
con las sumas diádicas. Se usa (3) para el primer término, (6) para el segundo y la primera de [12, (1)] para la cola. Si $h\le m\ell^{-\gamma'}$ para $0<\gamma'<\gamma/2$, el test $Y_i$ puede leerse hasta $m/2$ filas antes de la banda de $9h$ y se aplica [12, (2)] con ese retardo redondeado, de precio
$$
 C_\alpha\ell^\alpha g_h s_h/s_m=C_\alpha\ell^\alpha/(\ell s_m).
$$
Para los otros tamaños de la suma centrada basta la cota de módulos en (6) y [12, (1)], a lo sumo $C_\alpha\ell^{\alpha+\gamma'/3}/(\ell s_m)$. Se eligen $\gamma',\alpha$ pequeños según $\epsilon$ y se suman los precios. Se trata de productos con un test por fila. No se ha reemplazado una suma física por la suma de los módulos de todas las discrepancias grandes en una caja aleatoria.
