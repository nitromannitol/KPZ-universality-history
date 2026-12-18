# 105 · Acoplar las separaciones y comparar la respuesta al final

15 de diciembre de 2026, versión 1. BD bilateral clásico, Poisson de tasa uno por sitio de $\mathbb Z$ y equilibrio minimizante a pendiente $r$ en un compacto interior. Parejas de grupos y convenciones de 102 v1 §§1 y 5. Usamos 091 v1 §§1–2, 100 v1 §§1–5 y 8, 101 v1 §§1 y 6 y 104 v1 §§1–4. Desarrollamos revisiones/tasa_browniana.md (TB5)–(TB13) del 15 de diciembre. Las dos medidas tienen los filtros y el volumen de 104. Sólo se acoplan las transiciones de la medida de separación.

## 1. Comparación

Tomemos dos experimentos con $r,n$ comunes, permitiendo listas y premios físicos enteros deterministas distintos. Ponemos
$$
             \lambda=\mathsf M(1)/\mathsf P(1)
                     =1+M+O(n^{-4})\asymp1
$$
para cada uno. Hay constantes $C,\kappa>0$ uniformes en las elecciones y la pendiente en el compacto tales que
$$
 \begin{aligned}
       |\lambda_1-\lambda_2|&\le C n^{-\kappa},\\
       \sum_{C\text{ de índice }0}
        \int |m_C-\lambda p_C|\,d\mathbb P_{\mathcal O_C}
                   &\le C n^{-\kappa}.
 \end{aligned}
 \tag{763}
$$
La segunda cota vale en cada experimento. Con $J=j_+-j_-\asymp\log n$ y $b_0=\lfloor J/2\rfloor$, llegaremos al índice $b_0$ por un acoplamiento que intenta compartir los datos de 100 §3. La probabilidad de cada intento se mide en $\mathsf P^\circ$. Así se evita que el coste $C(1+L)^2$ de (760) reduzca la probabilidad de inicio. Se pagará ese factor al comparar $f_D$ de (762) una sola vez al final.

## 2. Pruebas en anillos temporales

Desde una madre $C$ de índice $a$ escribamos $H=b_0-a$, $q_h=2^{-h}$ y $D_h$ para la celda de índice $a+h$ del par marcado, con $D_0=C$ en esta notación. Sea $\ell$ un entero grande fijo, y por ahora $H\ge\ell$. Todas las coordenadas $s,x$, los premios $U$ y los diámetros $D_{\rm osc}$ de esta sección están en **unidades de la madre**, con la pendiente redondeada de (723). Sea $I_h$ el intervalo de tiempo del recinto $U_{D_h}$, de longitud $4q_h$ en esas unidades.

Para $\ell\le h<H$, la diferencia $I_h\setminus I_{h+1}$ consta de dos piezas de longitudes entre $3q_h/4$ y $5q_h/4$. En efecto al pasar a la subcelda de tiempo mitad, el centro se desplaza en $q_h/4$. Como última pieza tomamos $I_H$ entero. Los tiempos de borde son deterministas a descendencia fijada y casi seguramente no tienen marcas, también en las medidas (757). En cada pieza de nivel $h$ pedimos en todos los subintervalos las dos condiciones siguientes.

* En toda ruta que permanezca en $|x|\le2$ se tiene
$$
       U+k_0 q_h^{-\theta}D_{\rm osc}\le q_h^{\theta/2}.
 \tag{764}
$$
* Hacia cada salida en $|x|\le1$ existe un enlace en $|x|\le2$ con $U\ge-q_h^{\theta/2}$ y $D_{\rm osc}\le q_h^\theta$.

Se consideran las dos caras de cada marca. Se toma $k_0>0$ pequeño fijo, reduciendo desde el principio la constante de la primera prueba de 100 §4 si hace falta. Llamemos $F_h$ al fallo en el nivel $h$ y $F_{\ge h}=\bigcup_{s=h}^H F_s$. Estas pruebas usan sólo los relojes de sus piezas en radio dos, dentro del recinto de la madre. Para $h<H$ se sabe si ocurrió $F_h$ al conocer el estado de $D_{h+1}$, porque los relojes han quedado fuera de su recinto. Para la pieza final no se afirma esa visibilidad.

Si no hay fallo desde $\ell$ se cumplen las pruebas de 100 §4 para $D_\ell$. Para el techo de cualquier subintervalo de $I_\ell$ se suman los techos por piezas. La suma de diámetros domina al diámetro total, y cada descuento es al menos $k_0 q_\ell^{-\theta}$. Para el enlace de duración completa se concatena hacia atrás desde la salida en radio $1/2$ pues la suma de oscilaciones es $\le C q_\ell^\theta\le q_\ell^{\theta/2}<1/2$ al fijar $\ell$ grande. En los dos cálculos la suma de costes de premio es $\le C q_\ell^{\theta/2}\le q_\ell^{\theta/4}$. Se aumenta también $\ell$ hasta cumplir las condiciones geométricas de 100 para la hija, en particular la de $W R_{q_\ell S}/R_S$ y el margen temporal. El mínimo de $q_h S$ hasta el índice de observación tiende a infinito.

### 2.1. Un fallo lejano

Para cada $A>0$ fijo, uniformemente en los exteriores de la madre salvo nulos, se tiene
$$
 \begin{aligned}
         p_C(F_{\ge h})&\le C_A 2^{-Ah},\\
         m_C(F_{\ge h})&\le C_A(1+L)^2 2^{-Ah}.
 \end{aligned}
 \tag{765}
$$
Estas funciones se calculan para cualquier par de ensayo en la madre, sin exigir que se haya iniciado el acoplamiento. Las constantes de (765) son independientes de $\ell$ suficientemente grande.

En una pieza prefijada de nivel $s$ reforzamos las dos pruebas dividiendo las tres tolerancias positivas por diez y exigiendo enlaces hacia salidas de radio $3/2$, en la misma banda de radio dos. Bajo Poisson ordinario su fallo cuesta $C_p q_s^p$ para cada $p>0$ fijo. En efecto (655) en la madre con $V\le q_s^{-\theta/8}$ y $\Delta\le5 q_s$ da error $O(q_s^{5\theta/8})$ en premio y descuento $\ge k_0 q_s^{-\theta}$. El enlace de signo contrario junto al techo da diámetro $O(q_s^{13\theta/8})$, luego permanece en la banda. El uso de (655) en toda la recta sólo sirve para la cota ordinaria. Lo ensayado dentro del radio dos depende únicamente de esos relojes y tiene la misma ley dado el exterior de la madre.

En éxito reforzado se conservan las dos pruebas originales al borrar una marca cualquiera. Para el techo basta la inclusión de listas. Para los enlaces se divide el intervalo en la marca, se enlaza desde su cara posterior hacia la punta dada y se toma el enlace hasta esa posición en la cara anterior. Se juntan sin usar la marca. La posición intermedia está en radio $3/2$ y los dos costes y diámetros sumados caben en los presupuestos. El mismo argumento permite una pieza vacía si la marca es de borde.

Por lo tanto como suceso de imagen $\widehat E$ en (760) sirve la unión de fallos reforzados para todas las piezas posibles a niveles $s\ge h$. A nivel $s<H$ basta enumerar las celdas de índice $a+s+1$ para determinar las dos piezas, y en el último basta $D_H$. Son a lo sumo $C 2^{(1+2\Theta)(s+1)}$ posibilidades por (724). Sumando para $p>A+1+2\Theta$ se obtiene (765), sin independencia entre piezas elegidas.


## 3. Construcción del acoplamiento

Comenzamos con estados de índice cero independientes según las respectivas $\mathsf P^\circ$. Cada transición conjunta desciende el mismo número de índices en ambas muestras. El número se decide con la historia ya revelada. Al sumar las distintas alternativas del sorteo, cada marginal condicional en esa historia será la transición verdadera de su estado actual según $\mathsf P^\circ$ en 104 §2. Así al llegar a $b_0$ se habrá conservado en cada muestra la ley del estado final condicional en los dos estados iniciales. En efecto para cada función acotada del estado a $b_0$ se toman sus esperanzas condicionales en los estados anteriores. Por la torre siguen siendo una martingala en los pasos conjuntos, con número de pasos acotado. El último estado permite reconstruir todos los estados anteriores de esa muestra, incluidos los omitidos. Si se necesita se continúa desde allí hasta $J$ por las transiciones verdaderas.

**Inicio.** Cuando no hay un intento en curso, si faltan menos de $\ell$ índices hasta $b_0$ o una madre es inadmisible, se avanza un índice por transiciones independientes. En otro caso, al índice $a$ se ensaya 100 y se avanza $\ell$ índices. En la porción de éxito tomamos los dos estados correspondientes a las hijas $D_\ell$ que contienen la separación común por traslación. Su masa es $\ge p_*$ por (735). Cada marginal es una submedida de la transición requerida. En efecto para una hija fija la ley ordinaria de la revelación de $U_C\setminus U_{D_\ell}$ junto con separación en esa hija tiene peso $p_{D_\ell}$ por (758)–(759). La transición verdadera usa $p_{D_\ell}/p_C\ge p_{D_\ell}$. Los demás requisitos del éxito sólo reducen la medida.

En la parte de éxito se guarda el dato del empalme, incluyendo si se quiere una referencia que lo certifique. Este dato auxiliar no impone el relleno ulterior de la hija. En la parte restante se toma el producto de los residuos marginales dividido por su masa común cuando ésta es positiva. En este caso se considera fallido el intento y se vuelve al modo libre.

**Continuación.** Supongamos que a edad $h\ge\ell$ del intento seguimos en dos estados correspondientes de $D_h$ y los anillos ya revelados desde $\ell$ hasta $h-1$ han pasado sus pruebas. Los relojes de $U_{D_\ell}\setminus U_{D_h}$ están compartidos. También los de $I_\ell$ en radio dos de la madre fuera de $U_{D_\ell}$, pues allí se usan los relojes comunes de la losa media de 100. Ambas propiedades valen al inicio del modo compartido.

Consideremos el mismo relleno ordinario de $U_{D_h}$ y el mismo par de ensayo en $D_h$ por traslación. El evento $F_{\ge h}$ es común a ambas muestras. Fuera de él, por §2 se cumplen las pruebas de la **primera** hija $D_\ell$ en el nuevo fondo. La sustitución completa de $U_{D_\ell}$ de 100 §3 admite fijar parte del relleno por los anillos ya revelados y completar el resto ahora. Así, para el par de ensayo considerado, se tienen registros recortados iguales por (727), y por 104 §1.1 coinciden las dos densidades $\Pi,H^\flat$. Esto se usa en las integrales de fondo sin punto impuesto en la fecha de ensayo. Los tiempos de fondo con punto son nulos para esa integración.


Si $h<H$ avanzamos un índice. Antes de normalizar, partimos del producto de ley ordinaria de relleno de $U_{D_h}$ y suma e integral sobre el par de $D_h$, ponderado por $\Pi$ y restringido al complemento de $F_{\ge h}$. Estas dos medidas son idénticas. Sea $b_h$ su masa común. Las proyectamos a los nuevos estados de $D_{h+1}$ usando el mismo sorteo. Dividiendo por $\max_i p_{D_h}^{(i)}$ obtenemos una submedida conjunta dominada en cada marginal por su verdadera transición de un índice. Se conserva sólo la proyección. En ella el anillo recién hecho visible pasó su prueba y los nuevos relojes revelados en el recinto de la hija son comunes, por lo que subsisten las condiciones de continuación. La restricción sobre los anillos aún no hechos visibles se descarta para el próximo paso.

En el producto normalizado de los residuos se registra un fracaso de duración $h+1$ y se vuelve al modo libre. La probabilidad condicional del fracaso en este paso es
$$
       1-\frac{b_h}{\max_i p_{D_h}^{(i)}}
              \le\sum_{i=1,2}
               \frac{p_{D_h}^{(i)}(F_{\ge h})}{p_{D_h}^{(i)}}.
 \tag{766}
$$
En efecto para cada muestra $b_h=p_{D_h}^{(i)}-p_{D_h}^{(i)}(F_{\ge h})$. Los denominadores nulos no se visitan bajo la ley de separación. El intento que llega activo a $b_0$ no se prolonga.

### 3.1. Duración de los fracasos

A partir del inicio de cada intento, la subley de los estados de cada marginal que llegan activos a edad $h$ está dominada por la transición de esa marginal desde su madre al índice $a+h$. Esto se prueba por inducción, primero con la subtransición de $\ell$ pasos y después con las de un paso. La dominación es válida dada cada historia, y la transición verdadera para el nuevo estado sólo usa el estado marginal actual. Una vez fijada la madre inicial, las funciones del lado derecho de (766) se calculan en cada estado marginal sin usar el certificado auxiliar ni la otra muestra. Por eso podemos integrar la cota quitando la restricción de haber llegado activo.

Para cada muestra el peso $p_{D_h}/p_C$ cancela el denominador en (766), y la suma e integración de los numeradores da $p_C(F_{\ge h})$ por (758). Así, condicionalmente en la historia al comenzar el intento, (759) y (765) dan
$$
 \begin{aligned}
   \Pr(\text{fracaso de duración }\ell)&\le 1-p_*,\\
   \Pr(\text{fracaso de duración }h+1)&\le 2 C_A p_*^{-1} 2^{-Ah}
                                  \quad(\ell\le h<H).
 \end{aligned}
 \tag{767}
$$
La estimación de la segunda línea parte del inicio del intento. En un estado intermedio de masa pequeña el cociente de (766) puede ser grande.

## 4. Alcanzar la escala de observación

Fijamos por ejemplo $A=2$ y aumentamos $\ell$ hasta que la suma de la segunda cota de (767) sobre $h\ge\ell$ sea $<p_*/4$. El piso $p_*$ se obtuvo en el empalme inicial antes de la elección de hija y permanece fijo. Por continuidad de la serie con pesos exponenciales, para algún $t>0$ fijo pequeño
$$
 \mathbb E\left[\left.\mathbf1_{\{\text{fracaso}\}}\,
        e^{t\,\text{duración}}\right|\text{historia al inicio}\right]
           \le1-p_*/2 .
 \tag{768}
$$
Si a $b_0$ no hay un intento activo de edad $\ge J/8$, fuera del fallo de (761) en cada marginal hubo a lo sumo $2\eta J+\ell$ pasos libres sin ensayo, por inadmisibilidad o falta de margen final. Los niveles consumidos por un intento aún activo suman a lo sumo $J/8$. Por tanto la suma de las duraciones de los intentos fallidos es al menos $J/4$ para $n$ grande.

La esperanza de la exponencial con parámetro $t$ de la suma de las duraciones de los primeros $m$ intentos, restringida a que existan y fracasen esos $m$, es $\le(1-p_*/2)^m$ por la torre en sus fechas de inicio. Esto se hace antes de imponer las frecuencias. Sumando sobre $m\ge1$ y aplicando Markov,
$$
       \Pr(\text{sin intento activo de edad }\ge J/8
                  \text{ al llegar a }b_0)
             \le C n^{-\kappa_0}+C e^{-tJ/4}.
 \tag{769}
$$


## 5. Comparación única del peso

Si al llegar a $b_0$ queda activo un intento de edad $h=b_0-a$, usamos la pieza final $I_h$. Para un relleno común y un par de ensayo común, fuera de $F_h$ coinciden las densidades por §3, porque las piezas anteriores ya pasaron. Escribamos $m_i,p_i,f_i$ para los valores de los dos estados de llegada. Se tiene
$$
         |m_1-m_2|\le m_1(F_h)+m_2(F_h),\qquad
         |p_1-p_2|\le p_1(F_h)+p_2(F_h).
$$
Con la truncación de (762), esto da
$$
 |f_1-f_2|
   \le\frac{|m_1-m_2|+A_n|p_1-p_2|}{\max(p_1,p_2)}
   \le(1+A_n)\sum_{i=1,2}\frac{m_i(F_h)}{p_i}.
 \tag{770}
$$
Si $p_1\ge p_2$ se cambia primero el numerador a denominador $p_1$ y después el denominador. El último cambio cuesta a lo sumo $A_n(1-p_2/p_1)$, incluso al recortar. Esto prueba la primera desigualdad y la segunda usa $p_i(F_h)\le m_i(F_h)$.

Para cada inicio posible $a$ de edad $h\ge J/8$ repetimos la dominación de §3.1 hasta el índice final. Al integrar (770), en cada muestra se cancela $p_i$ con el peso de la transición desde la madre inicial. Los estados de $p_i=0$ no se visitan y basta incluirlos al mayorizar la integral del numerador. Dada la historia inicial el coste queda acotado por $2 C_A(1+A_n)(1+L)^2 2^{-Ah}/p_*$ por (765). Se suma sobre $a$. En el resto de las historias se usa $A_n$ y (769). Puesto que $A_n=O((1+\log n)^6)$ y $J\asymp\log n$, se obtiene para algún $\kappa>0$
$$
              \mathbb E|f_{D_{b_0}}^{(1)}-f_{D_{b_0}}^{(2)}|
                       \le C n^{-\kappa},
 \tag{771}
$$
donde aquí $D_{b_0}$ indica la celda final en índices absolutos. El coste logarítmico del cambio de peso se paga en la última comparación y queda absorbido por la cota de potencia.

Por (762) la esperanza marginal de $f$ en $\mathsf P^\circ$ es $\lambda+O(n^{-\kappa_0})$. Aplicando Jensen en (771) obtenemos la primera de (763), reduciendo si hace falta el exponente. Ahora tomamos dos muestras de los mismos datos, con estados iniciales independientes como antes. Sea $\bar f$ la esperanza marginal de $f$ dado el estado inicial. Dado el par de estados iniciales, cada esperanza condicional al llegar es precisamente la correspondiente $\bar f$, por la propiedad de las transiciones de §3. Por Jensen, (771) se mantiene para las dos $\bar f$. Promediando en la segunda obtenemos
$$
                 \mathbb E_{\mathsf P^\circ}|\bar f-\lambda|
                          \le C n^{-\kappa}.
$$
La proyección al índice cero de la medida $f\,d\mathsf P$ tiene densidad $\bar f p_C$ respecto de la suma de las leyes ordinarias de los exteriores. Proyectando (762) y usando la desigualdad anterior obtenemos la segunda de (763), incluso en los estados de $p_C=0$. En particular no usamos $m_C/p_C$ como martingala de la separación, que podría perder masa en estados de probabilidad nula.

