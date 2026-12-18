# Revisión adversarial de [08] y del enunciado de campo de [06]

**13 de diciembre de 2026. Dictamen favorable en los rangos usados.** Revisé [08](08_geometria_minima.md), [06, §5](06_puntaje_y_campo.md), [revisión de 06, §§6–7](revision_06.md) y la entrada por fila de [revisión de 05, §5](revision_05.md). Los prefijos SHA256 de las versiones leídas son respectivamente 51e59616e640, 424466b35877, 2791897c7643 y d8192ada53c9. No encontré un paso inválido en la sustitución de (S1) ni en el traslado de las cotas a las cajas seleccionadas. La conclusión de [06] sobre el campo requiere la precisión de mensurabilidad que ya incorporó la nota. El acoplamiento casi seguro del libre se puede construir en un espacio de **gráficos cerrados**.

Releí [08] en su versión e290b22afb17, que ya incorpora las precisiones sobre el rango de (6), la fibra y la pendiente verdadera. Conviene conservar las tres condiciones siguientes al consolidar.

* Tanto (6) de [08] como su entrada puntual requieren aquí $H\ge\ell^\gamma$ para algún $\gamma>0$ fijo. En los recortes se puede disminuir $\gamma$. Sólo (5) incluye alturas arbitrarias. Una lectura de (6) sin rango y con sólo la condición indicada sobre los centros sería falsa. Por ejemplo, $H=3$, $J=\{2\}$ y celdas de longitud $4\ell$ con centros separados por $3\ell$ admiten casi seguramente un subintervalo vacío de duración positiva en su intersección. La probabilidad del lado izquierdo sería uno. En el rango de potencia, $K w_H=o(H\ell)$ excluye este problema automáticamente.
* El cálculo de pivote usa el **primer párrafo de [05, §3] y (5)**, incluso al omitir toda la comparación de energía. Para [05, (10)] se debe usar $D_\lambda=\sqrt\lambda$. Reemplazarlo en la pendiente $jD_\lambda$ por el $D=\sqrt\ell$ de [08] sin cambiar coordenadas produciría un error de orden $n_0D$ a pendiente distinta, mayor que el radio del tubo. Las escalas en cotas multiplicativas se pueden comparar.
* La tasa de (6) de [06] pertenece a la comparación gráfica con el libre. El límite al paisaje usa una entrada adicional de convergencia del libre. Para la ley débil ordinaria se interpolan los campos. Los supremos sobre compactos respecto de un campo continuo y los acotantes usados para la interpolación sí tienen sentido en la compleción para los campos crudos.

En §§1–4 y 6 verifico la ruta propuesta. En §5 doy una variante corta de la estimación por fila, para auditar por separado si se incorpora. En §§7–8 verifico la parte topológica. Son insumos la ley producto de Poisson de tasa uno, RSK y Greene, Mecke, las herramientas habituales de positividad total y asociación, y la tensión escalar de [M, (3.1)] para la geometría. Para el límite se toma la ley puntual completa de (3.1), la entrada de hipógrafos de [M, Teo. 14.7] y las propiedades del paisaje en [M, §14.2]. No cotejé bibliografía externa. Para tres brazos utilizo [07, (B3)] en el alcance de [su revisión independiente](revision_07.md).

## 1. De la cola de punta a duración simultánea

Para la masa de $L(v,r)+r-1$, manteniendo el Vandermonde al cuadrado, el producto MTP$_2$ a marginalizar es
$$
 \prod_i\pi_v(x_i-b)\prod_{i<j}(x_i-x_j)^2{\bf1}_{x_i>x_j}.
$$
Los factores son núcleos de diferencias logcóncavas de soporte intervalo. Al conservar $x_1,b$ resulta la masa de la primera partícula en $x_1-b$, hasta una constante independiente de $b$. La traslación se hace sobre todo $\mathbb Z$ y se extiende la masa de Poisson por cero. Se puede truncar las sumas primero y pasar al límite. El argumento de dos términos de [revisión de 06, §6] para marginalizar es correcto, incluido el caso de productos nulos. Las colas acumuladas son logcóncavas por convolución con semirrectas. La escala de (3.1) está entre $\sqrt v\,r^{-1/6}$ y $2^{2/3}$ veces ese valor para $v\ge r$. Una falta de tensión uniforme produciría una subsucesión que contradice (3.1). Los cuantiles de niveles $1/4,3/4$ a distancia acotada en esa escala dan el decaimiento geométrico de [M, Lema 14.13]. Para las brechas necesarias en (MF1), (MF2) y la repulsión de punta se usa la reducción de [07, §§3,6]. En particular la cola de una brecha necesita su cuantil superior y la repulsión su media inferior.

Se fija primero el evento de las dos colas en todas las franjas de filas y todos los extremos temporales enteros de la ventana ampliada, con umbral $C_A\Lambda$ y altura $\ge r_0$. Hay sólo un número polinómico de restricciones. Para $v\ge r$, el encierro exterior modifica la forma en $O(1)$ y la escala en un factor acotado. Para la cota inferior se redondea al interior sólo cuando la duración es comparable con $r\ell$, suficiente en la prueba. Por tanto, al poner $d=\sqrt v-\sqrt{\theta r}$, el error superior se acota por
$$
 C_A(1+\Lambda s_r)+C_A\Lambda r^{-1/6}|d|
 \le C'_A(\Lambda s_r+\Lambda^2 D r^{-1/3})+d^2/(2\sqrt\theta).
$$
La identidad de [08, (1)] deja la otra mitad del cuadrado. Para $v<r$ el término principal del lado derecho de (1) es al menos $\sqrt\theta\,r/2$, suficiente para encerrar en $r+O(1)$ unidades de tiempo. Para $r<r_0$ se suman los excesos por fila, con $\sup_{u\ge0}(C_A\sqrt{u\Lambda}-u/\sqrt\theta)=O_A(D\Lambda)$. Esto cubre cortes laterales y duraciones cero. La elección de $\theta$ se hace tras todas estas cotas. Fuera de $[\theta/2,2\theta]$ para la pendiente del tramo, el cuadrado aporta $\gtrsim Dr$, que domina el error para $r$ de potencia. Es la parte de [02, (G3)] que se necesita.

Para $h\le H\le2h$ los hasta tres errores de los tramos suman $O_A(\Lambda s_h)$, aun si un complemento es muy chico, porque $h\ge c_0\Lambda^{12}$. El otro extremo de la desigualdad se obtiene del libre global menos el déficit $b$. Resulta $d^2\lesssim_A D(\Lambda s_h+b)$. En $v-h\theta=2\sqrt{h\theta}\,d+d^2$ el segundo término se absorbe si $h^{-1/3}\sqrt{\Lambda+b/s_h}=o(1)$. En el encaje por duplicación, cada tramo de altura $r$ hereda déficit $\le b$ por sustitución entre los mismos cortes. Las variaciones de pendiente en unidades $\ell$ suman a lo sumo
$$
 C_A\sum_{r=h,2h,\ldots}\left(\sqrt\Lambda\,r^{-1/3}+
                                     \sqrt{b/D}\,r^{-1/2}\right).
$$
La suma tiende a cero bajo la misma condición, de modo que se puede fijar un solo compacto ampliado antes de descender. Se recupera (2) de [08]. La condición más fuerte de [02, (D)] implica ésta y su conclusión se deduce por $\sqrt{\Lambda+x}\le\sqrt\Lambda(1+x)$. Para (Sep) se conserva la raíz de $\Lambda$ sin introducir ningún $K$ adicional.

## 2. Separación sin (S1)

**Ensayo en ventanas.** Para dos salidas $s\le t$ desde un origen común, insertar después de $s$ un bloque de una letra mayor que todas las reales, más largo que la palabra. En un óptimo doble se puede concentrar el bloque en una cadena, que ya no admite letras reales posteriores. La primera fila del tableau mantiene altura $X_1(s)$ más el largo del bloque. Las letras nuevas en segunda fila se acumulan por reflexión de $X_1-X_2$ en su mínimo desde $s$. Por Greene la suma menos el bloque da la identidad de [08, §3] para longitudes sin escalera, incluida la igualdad de salidas.

La cuadrangular de [07, §2] funciona también para dos. Cuando dos etiquetas activas coinciden en $i$, se usan $i,i+1$ si $i<r$ y $r-1,r$ si $i=r$. Se conserva la disponibilidad de la fila que leyó la marca. Con etiquetas distintas se usa su orden. Estas coordenadas son monótonas durante la actividad común. Al agregar una entrada la etiqueta previa pasa al rango mayor y sólo puede subir, al retirar la salida mayor la restante puede volver a su fila original. Retirando sólo las eventuales marcas de los extremos temporales se completan los cambios en los huecos. Para las tablas de cortes ordenadas, mínimo y máximo conservan la separación y la suma de pesos. Se obtiene la cuadrangular con costo $O(1)$. Invertir tiempo y filas en las anclas de salida da la variación al mover las entradas. Se puede comparar cada vector al extremo izquierdo de su ventana y luego a los centros, lo cual incluye vectores incomparables. Se usan los libres **individuales con el emparejamiento original** y se ordena para el máximo doble. Se conserva la suma de las tangentes. Esta distinción evita el paso inválido de [T, §4].

En cada ancla el corredor de la secante gruesa tiene radio $O(w_r)$ porque se usa la pendiente real entre centros. Para precisar las pérdidas, $l=C\Lambda^{-6/5}w_r$ y $a_j=l2^{-j}$ hasta $a_j\in(1/2,1]$. El parámetro $u_j=C_1(\log\Lambda+j)$ de [R, (MF2)] satisface $u_j=O(\Lambda)\ll s_r$. La comparación binomial de [R] da la cola de la primera mitad aun con piso, pues fijada la palabra, un mayor número de tiempos en la primera mitad adelanta cada salto ordenado. Las raíces de las secantes sufren error unilateral $O(\sqrt{u_j/a})$ al duplicar longitud $a$, usando la dirección adecuada. Al parar cerca de $w_r$ se usa (MF1) y la variación de la derivada. Para las dos sumas de líneas y luego por resta, el costo de fallo es
$$
 C\sum_{j\ge0}2^j(1+\log\Lambda+j)e^{-c C_1(\log\Lambda+j)}
 \le\Lambda^{-10}
$$
con $C_1$ fijo grande. A lo largo de una rama los tres errores de (MF2) suman respectivamente $O(\sqrt{l\log\Lambda})$, $O(\Lambda^2)$ y $O(l\log\Lambda/s_r)$. La variación del último intervalo controla por monotonía el resto. Como $r\ge\ell^{\gamma'}$, $l$ crece como potencia y $l/s_r\le C\sqrt l$. Se llega a $C\sqrt l\,(\log\Lambda)^C$. Con una unidad por escalera, la repulsión cúbica en los centros da (3), absorbiendo el fallo anterior. Un factor $\Lambda^C$ en este módulo en vez de $(\log\Lambda)^C$ habría invalidado la cuenta siguiente.

**Número de itinerarios.** Es útil ensayar $\delta=\Lambda^{-p}$ con exponente libre. Para $N=\lceil\Lambda\rceil$ y $r_i\asymp h/N$, el déficit del tramo dividido por $s_{r_i}$ es $O(\Lambda^{-2/3})$ y cabe en $\sqrt\delta$ si $p<4/3$. Por (2), la duración de cada tramo de la primera cadena es $r_i\lambda+O_A(\sqrt\Lambda w_r)$ con $r=h/N$. Redondear la pendiente global al paso $\ell r^{-1/3}$ agrega $O(w_r)$ por tramo, sin acumulación al contar sucesores de una celda dada. El número por enlace es $\le C_A\Lambda^{1/2+p}$. El costo de (3) lo reduce a $C_A(\log\Lambda)^C\Lambda^{(1-p)/2}$, que contrae si $p>1$. Además $p+2/3<3$ garantiza que el fallo de separación cae en las ventanas ampliadas por una celda. La elección $6/5$ queda estrictamente dentro de los tres márgenes. Las alturas de enlace son al menos $\ell^{\gamma/2}$ para $\ell$ grande.

La restricción sólo exige su propio déficit local. Fijados franja, pendiente de malla y todas las celdas, los ensayos (3) dependen de filas disjuntas. En el producto se olvida tanto el evento de (2) como la compatibilidad del tiempo de cruce exacto en las fronteras comunes. El número de opciones iniciales es polinómico y el logaritmo de la cota del producto es $-(1/10+o(1))\Lambda\log\Lambda$. La unión y el pago único de (2) dan (Sep) con cualquier potencia de excepción. Los cortes de los extremos se pueden admitir. Para exigir cortes internos se puede aplicar el mismo argumento al tercio central, cuyo déficit normalizado cambia por un factor acotado y cuya pendiente es comparable por (2). El umbral $w_h/\Lambda^3$ admite cualquier factor fijo. No se usó un peso exponencial de enlace ni un argumento de azar independiente condicionado al itinerario.

## 3. Puentes, cociente de tres y anticoncentración

**Gibbs.** Fijada la forma terminal, el tableau de registro es uniforme e independiente de los tiempos uniformes ordenados. Para cada secuencia permitida de líneas de salto el peso diferencial es constante. Es también la ley de puentes de Poisson independientes con números de saltos fijados por las puntas, condicionados al orden de las líneas, estricto tras añadir la escalera. Dadas puntas, exterior y líneas inferiores se obtiene la factorización de interiores en ventanas disjuntas. El argumento vale con varias semiventanas de centro determinista. Para el centro seleccionado de [04, §3] se requiere la desintegración adicional de esa sección. Usar sólo Gibbs ordinario allí no estaría justificado.

En malla, las diferencias de los núcleos de Poisson producen factores MTP$_2$, al igual que los indicadores de orden. Dados los extremos y el orden interno del par se puede quitar el piso para aumentar la probabilidad del techo, decreciente en las alturas físicas. La ley producto de las dos caras admite la misma aplicación de asociación. Se refleja la cara opuesta después de este paso. En mallas anidadas densas el orden y el techo entre saltos determinan la condición continua casi seguramente. Los extremos se incluyen desde el inicio y la probabilidad de aceptación del orden con piso es positiva para casi todos los datos condicionados que se usan.

**Cociente.** Escribiendo $f(y)=(y)_{\underline a}$ y $g(y)=(y)_{\underline {a+b}}$, las filas del determinante triple, tras extraer los factoriales y potencias, son $1,f,g$. El determinante doble deja $\Delta_{12}f$ y la transición individual $g(y_3)$. Resulta exactamente el cociente de [08, §4]. Para diferencia hacia adelante,
$$
 \nabla f(y)=a(y)_{\underline{a-1}},\qquad
 \nabla\!\left(\frac{\nabla g}{\nabla f}\right)(y)
 =\frac{(a+b)b}{a}(y-a+1)_{\underline{b-1}}.
$$
La diferencia de los dos cocientes de incrementos es la de medias de $\nabla g/\nabla f$ ponderadas por $\nabla f$. Es a lo sumo $D_1$ veces la segunda cota de arriba evaluada en $y_3$. Al multiplicar por $\Delta_{23}f\le D_1\nabla f(y_3)$ y dividir por $g(y_3)$ queda
$$
 \frac{D_1^2 b(a+b)}{(y_3-a-b+2)(y_3-a-b+1)}
 \lesssim (D_0D_1/U)^2 .
$$
Se usó la comparabilidad de desplazamientos cruzados, que en [04, (P)] y [05, (9)] sale de la longitud $\asymp s_M^2$ y el error $K s_M$ en las puntas. Si el par ordenado es el superior se invierten tiempo y signo y se intercambian los diámetros. La cuenta no genera una potencia suplementaria del diámetro pequeño en el denominador.

**Movimiento de celda.** Para la primera cota de [08, §4] la portadora puede ser cualquiera. Para (4) se usa el último cruce óptimo en la orientación original, incluso al mover la cara izquierda. De (2) en los dos tramos, con alturas $r\ge c h$, se obtiene para el cruce un corredor de radio $K w_r$ y holgura de tiempo $\asymp r\ell$. La longitud $l=c_1w_h/(8\Lambda^3)$ satisface $l\ll w_r$ y $\sqrt l\asymp s_h/\Lambda^{3/2}$. (MC3) en la orientación creciente de la cara móvil da $n\asymp l$ y $|j-n/2|\le K\sqrt l$ para la suma y el reparto de las cuentas de las dos vecinas. Estos requisitos se descuentan en la fuente.

Se condiciona en los saltos centrales relativos, **sin fijar su altura de base**, en las puntas exteriores, el resto de la curva, el piso y toda la cara que se cobra. Para cada par de listas uniformes auxiliares, el peso de $j$ es proporcional a $\binom n j$ por el indicador de piso. Transferir $d$ tiempos de la segunda vecina a la primera eleva la curva entre cero y $d$ en todas partes y exactamente $d$ en la central. Si $K\le C\Lambda^k$, para $d\le\sqrt l/\Lambda^{k+2}$ el logaritmo del cociente binomial en el rango regular tiene módulo
$$
 O\big(d(|j-n/2|+d+1)/n\big)=O(1).
$$
Quedan $\gtrsim\sqrt l/\Lambda^{k+2}$ valores enteros $d>b+1$ por el margen de potencia de $(b+1)/s_h$. La segunda cadena cruza fuera de las tres celdas. Por ello el supremo en la central, afín en $j$ de pendiente uno, debía diferir del exterior fijo en a lo sumo $b$. Cada imagen tiene a lo sumo $2\lfloor b\rfloor+3$ preimágenes para esas listas y esa celda. El piso sigue satisfecho en todas las imágenes.

En el caso canónico el máximo sube exactamente en $d$, ningún nuevo cruce se vuelve óptimo y el extremo elegido sobrevive. Su restricción en la cara conservada es hereditaria y queda determinada por esa cara y el cruce, sin conocer el interior de los relojes de la otra cara. En las dos versiones todos los óptimos nuevos cruzan en la ampliación, por lo que al sumar sobre celdas basta un único cruce extremo elegido en cada imagen y el solapamiento tres. Se puede asignar cada frontera a una de las dos celdas. Las constantes toleran también el recuento doble de puntos frontera. La prueba da (4) para los costos indicados y admite las variantes de [01, §2] y [04, (R1)] con el ancho que les corresponde.

## 4. Costo por fila en la ruta propuesta

Fijemos una caja determinista de $H\ge\ell^\gamma$ filas, pendiente $\lambda\asymp\ell$ y $r$ con márgenes $\alpha H$. Ahora $D_\lambda=\sqrt\lambda$, $p=(1+D_\lambda)^{-2}$, $n=\lceil\Lambda^{12}\rceil$. Salvo fallo de (2) un bloque de $n$ filas no puede quedar entero sin marcas recogidas. Si falta $r$, hay una marca de llegada con predecesor $h\in[r-n,r-1]$ y salto $2\le b\le n$. En efecto, un salto mayor permitiría asignar duración cero a $n$ filas sin alterar la cadena. Ocurriría lo mismo si $r$ perteneciera a una racha vacía inicial o final, por el margen de filas. Los predecesores ensayados dejan márgenes al menos $\alpha H/2$.

En un corte ordinario $z$ de [05, §2] escribo $\mathcal P_h$ para la condición de pivote de $h$, sin sumar en $h$, y $U,V,W$ para las variables de esa nota. La llegada insertada en $h+b$ tiene predecesor $h$ si y sólo si se da $\mathcal P_h$ y $U_b=V_b=0$. El predecesor exige que la meseta de $A_{h+b}$ empiece en $h$ y para seleccionar la marca la cara futura debe empatar con $C_h$, pues de perder una unidad el índice menor $h$ ya empata tras la inserción. En las mesetas las condiciones de comparación con los demás índices son las del pivote en $h$. Es esencial el desempate inferior de la canónica. Por Mecke basta mayorar
$$
 \int_0^{H\lambda}\Pr(\mathcal P_h,W_2=1)\,dz
 \ \lesssim_{\log}\ \ell^{-1}                                    \tag{A}
$$
para un solo $h$, ya que $W_b\le W_2$ y hay a lo sumo $n^2$ elecciones. La masa $\int\Pr(\mathcal P_h)\,dz$ es la media de las llegadas de desplazamiento cero en $h$. Está acotada por $K\ell$ usando (2) en un bloque de $n$ filas que contiene $h$, Chernoff simultáneo en intervalos de duración $O(n\lambda)$ y momentos en la excepción. Usar sólo $\mathbb E L\lesssim H\ell$ en esta cuenta daría una cota para la **suma** sobre predecesores, insuficiente para la afirmación por fila.

El pivote implica $A_h+C_h\ge L-1$. Se pega un prefijo en $h$ con un sufijo desde $h$ a través del tiempo $z$, usando tiempos disjuntos. Los cortes antes y después de esa fila encierran $z$, y (2) da $|z-h\lambda|\le K\ell H^{2/3}$. Basta trabajar en este corredor para (A), con ley ordinaria antes de la inserción. En él $z$ y $H\lambda-z$ son comparables con $H\ell$.

**Verificación de [05, (10)] en este rango.** Para niveles $i\asymp H$, la estacionaria se toma con una fila fuente extra y $i$ huecos geométricos de media $1/\delta_\pm$ en el balance de [M, Lema 5.2]. A tiempo $z$ la suma terminal se desvía de $(1+\delta_\pm)z+i/\delta_\pm$ en $O_A(\sqrt z\,\Lambda)$ con excepción de potencia arbitraria por las colas de Poisson y de geométricas. Basta controlar cada sumando por separado. Para $e=C\sqrt\Lambda\,i^{-1/4}$ y $\delta_\pm=(1\pm e)\sqrt{i/z}$, el exceso determinista es $e^2\sqrt{zi}/(1\pm e)$, mayor que los errores al elegir $C$ grande. En las rutas opuestas se usan
$$
 j/\delta_++2\sqrt{z(i-j+1)}\le2\sqrt{zi}+\sqrt{z/i},\qquad
 \delta_-u+2\sqrt{(z-u)i}\le2\sqrt{zi}.
$$
Son consecuencias de la tangente de la raíz. La versión uniforme de [M, Lema 5.4] se obtiene en prefijos y sufijos por malla entera y aumentando la constante de Chernoff. Así se fuerza salida por la fuente para el signo más y desde una altura inicial para el menos. El cruce para más a nivel $h+j$ da $A_{h+j}-A_h\ge H^+_{h+j}-H^+_h$ intercambiando colas con el libre a $h$. Para menos a nivel $h$ se obtiene la desigualdad contraria con la otra estacionaria. El mismo argumento se invierte en la cara futura. El error de reemplazar la media de $j$ huecos por $j D_\lambda$ en unidades $D_\lambda$ es
$$
 O_A(n\sqrt\Lambda H^{-1/4}+n^2/H+nK H^{-1/3})=o(1)
$$
a esta escala inicial. La concentración de las sumas añade $O_A(\sqrt{n\Lambda}+\Lambda)$. Esto basta para (10) en los niveles necesarios y en particular no requiere $H/\ell$ grande.

**Fibras.** Se fija el exterior de [05, §3] con $X=U_n$, $Y'=V_n$. En la ley ordinaria las curvas interiores son independientes y uniformes con sus respectivas barreras de entrelazamiento. Restringir al pivote añade $U_j\le V_j+1$ junto con las condiciones exteriores. En particular $X\le Y'+1$ en las fibras del pivote. En $G_n$ de [05, (8)], la cuenta de [05, (12)] da $\mathbb E_nW_2\le Cp^2$. Para verificar la pérdida, al quitar las paredes individuales el orden cuesta al menos $1/n$ en probabilidad por el cociente $H_n$ de [05]. El numerador con dos ceros en ambas curvas reduce $n$ a $n-2$ con $X,Y'$ fijos, $H_{n-2}/H_n$ está acotado y el cociente de conteos sin orden es $O(D_\lambda^{-4})$. Las paredes se reponen con error de potencia arbitraria por las colas de la composición uniforme y la holgura de (8). Incluso perder un factor $n$ entero en este paso sería admisible en (A). El costo bueno integrado es $\le K\ell p^2$.

En la parte mala de $W_2$ se retira el pivote y se descartan los extremos atípicos. En la ley ordinaria, $G_n^c$ cuesta $\le K/H$ por (10) y la repulsión cúbica en $O(n)$ niveles con umbral $K D_\lambda$. No se impone $X\le Y'+1$ como parte de $G_n$. Permanecen sólo los extremos típicos y el fallo **exterior** de (8) al condicionar. El piso del pasado reduce la probabilidad de $U_2=0$, luego ésta es $\le Kp$. Para $g=C_h-\lambda_2^{-,H-h+1}$, todo techo del futuro es $\ge g$. Añadir $V_{n-1}\le g$ favorece $V_2=0$ por asociación. Si $a=\min(g,Y')$ y $m=n-1$, el cociente es $m(m-1)/[(a+m)(a+m-1)]$. Para $g\ge D_\lambda$ se paga $Kp$ y se conserva el factor exterior $K/H$. En $g<D_\lambda$ se olvida el fallo de (8) y se usa la repulsión de la brecha estricta. Por intervalos diádicos,
$$
 \mathbb E\frac{{\bf1}_{g<D_\lambda}}{(1+g)^2}
 \lesssim \sum_{d=1,2,4,\ldots\le 2D_\lambda}
 \frac{1}{d^2}\frac{d^3}{H D_\lambda^3}
 \lesssim \frac1{H D_\lambda^2}.                                  \tag{B}
$$
Con el costo pasado se obtiene $Kp^2/H$ por corte. Integrar sobre el corredor de ese $h$ cuesta $K\ell p^2 H^{-1/3}$. Queda (A) y por tanto la cota por fila.

Esta prueba usa las partes relativas a $W_2$ de [05, (11)–(12)]. La cota de (11) para todo el peso firmado, el costo cuadrático de (3), el traslado en energía, (6) y (N) no intervienen. En particular aplicar (11) entero en una caja con $H\ll\ell$ sería una extrapolación injustificada de la parte de $pW_1$. El orden lógico correcto deja disponible la estimación de [revisión de 05, §5] para probar luego (3) de esa nota de conteo.

## 5. Variante para (A) sin las pendientes estacionarias de [05]

Esta sección propone un acortamiento independiente de la auditoría anterior. Usa (2) de [08], el módulo de la primera línea en dos caras grandes, la cola escalar, la repulsión cúbica, el pivote y la ley de fibra de [05, (5)]. No se usa esta variante para emitir el dictamen.

En el corredor anterior, a $h,z$ fijos, basta la condición exterior
$$
 X,Y'\ge D_\lambda.                                                 \tag{E}
$$
Para verla, tómese $l=n\lambda$. Con la notación de [05] extendida a tiempos variables, por concatenación
$$
\begin{split}
 X&\ge L_{h+1:h+n}(z-l,z)-[A_h(z)-A_h(z-l)],\\
 Y'&\ge L_{h:h+n-1}(z,z+l)-[C_{h+n}(z)-C_{h+n}(z+l)] .
\end{split}
$$
Los dos libres de $n$ filas son $\ge l+2nD_\lambda-C_A\Lambda D_\lambda n^{1/3}$ salvo fallo de potencia arbitraria por [08, §1]. Los dos corchetes se leen en perfiles de altura $\asymp H$ en su orientación creciente. El corredor de (2) permite radio $C_A\sqrt\Lambda\,w_H$ y $n\lambda=o(w_H)$. [R, (MF2)] en longitud $l$ y con parámetro $C'_A\Lambda$ acota cada corchete por
$$
 (1+D_\lambda^{-1})l+
 O_A\big(D_\lambda\sqrt{n\Lambda}+\Lambda+nD_\lambda\Lambda H^{-1/3}\big).
$$
El desplazamiento de $n$ filas en el segundo perfil se absorbe en el corredor. Todos los errores son $o(nD_\lambda)$. Se obtiene (E) con excepción de potencia arbitraria en la ley ordinaria antes de cualquier condicionamiento. Al condicionar se retiene (E) y se olvidan las pruebas que la produjeron.

Para $g<D_\lambda$ se repite (B) sin el pivote. En la cuenta de ceros del pasado alcanza $X\ge D_\lambda$ aun perdiendo $n^2$. Para $g\ge D_\lambda$ se conserva el pivote y ya no hace falta una distinción por tubos. Fijado su exterior, la ley uniforme de (5) de [05] es asociada porque el conjunto de pares admisibles es cerrado por mínimo y máximo. El evento $W_2=1$ es decreciente. **Primero** se quita el piso del pasado, una restricción creciente, lo cual sólo aumenta su probabilidad. **Después** se condiciona en
$$
 U_{n-1},V_{n-1}\le d=\lfloor D_\lambda\rfloor,
$$
suceso decreciente de masa positiva que la vuelve a aumentar. En efecto las dos curvas nulas hasta $n-1$ son posibles y los extremos ya satisfacen el orden. Las barreras individuales han desaparecido, pues los techos del futuro son $\ge g\ge d$ y (E) garantiza compatibilidad con los extremos. Queda la ley de dos secuencias independientes no decrecientes de $n-1$ posiciones en $\{0,\ldots,d\}$, condicionadas por $U_j\le V_j+1$.

La probabilidad de ese orden es al menos $1/n$. Para verlo se añade en ambas secuencias un extremo artificial $d$ y se parte de cero. Los incrementos dan dos composiciones débiles uniformes de $d$ en $n$ partes, invariantes por rotación conjunta. Rotar después de un máximo de las sumas parciales de la diferencia de incrementos hace que todas las diferencias acumuladas sean $\le0$. Entre las $n$ rotaciones hay al menos una válida, contando multiplicidad. En consecuencia, con $m=n-1$,
$$
 \Pr(W_2=1\mid\mathcal P_h,\text{exterior})
 \le n\left(\frac{m(m-1)}{(d+m)(d+m-1)}\right)^2\le Kp^2 .
$$
La pérdida polilogarítmica es inocua al multiplicar por la masa integrada $K\ell$ del pivote. Así se vuelve a obtener (A). Esta variante es sólo para la estimación por fila. El cálculo de [05, (N)] requiere una cancelación más precisa que no da esta mayoración.

Como búsqueda finita de errores de signo enumeré los pares de recorridos de $n=3,4,5$ y $1\le X,Y'\le4$, $X\le Y'+1$, con todas las barreras no decrecientes entre cero y el extremo respectivo, exigiendo $\beta_1\ge1$. En las 7 981 fibras no vacías verifiqué los dos sentidos de la comparación anterior para $d=\min(X,Y',\beta_1)$ y el cociente final. Para el cociente de §3 verifiqué su cota de numerador con factoriales enteros en las 79 576 elecciones de $1\le a,b\le7$, $a+b\le y_1<y_2<y_3<30$. Son controles finitos, separados de las pruebas uniformes.

## 6. Extremos móviles, árbol y compatibilidad

**(OC).** Tomo de [07] el costo $K\delta^{9/8}+O_A(\ell^{-A})$ con exponente logarítmico independiente de $B$ para $\delta=\Lambda^{-B}$. En altura $H\ge\ell^\gamma$, $d_0=\lceil\Lambda\rceil$ y $h_0=\lfloor\alpha H/(8d_0)\rfloor$ se tiene $h_0\ge\ell^{\gamma/2}$ para $\ell$ grande. La entrada por fila de §4 sigue valiendo tras cada recorte por los márgenes fijos. Con cortes laterales el test de omisión se transmite por herencia del tramo canónico entre encuentros en la rejilla común. En el caso mixto la esquina con el inicio del primer flanco y la salida del segundo tiene ambos encuentros por planaridad y orden. Si falta un encuentro en un borde, la canónica testigo queda entre los flancos y éstos tampoco pueden encontrarse allí. Las tres restricciones son óptimas, geométricamente disjuntas, y su existencia entre la pieza de ese borde y la ventana de salida depende sólo de las filas recortadas. Se pueden invertir tiempo y filas en el borde final con el costo acotado de las marcas de extremos que admite (B3).

La variación del extremo opuesto en su celda completa afecta la salida predicha en $O((h_0/H)w_H)=O(w_{h_0})$. Si $E_j$ es el desplazamiento de la duración entre centros tras $j$ recortes, con $H'$ la altura actual,
$$
 |E_{j+1}|\le(1-h_0/H')|E_j|+C(w_H+K w_{h_0}).
$$
La iteración hasta $d_0$ añade como máximo $C(\Lambda+K\Lambda^{1/3})w_H$. El exponente se fija antes de $B$. Las ventanas de las salidas se cubren con $K$ celdas de ancho a lo sumo $w_H$. Se pide la existencia de la terna en el borde retirado y una canónica con el test en las filas restantes, olvidando la coincidencia exacta del cruce y la localización antes de multiplicar probabilidades. Es una unión en las $O(\Lambda^{2/3}\delta^{-1})$ piezas de **un** borde. La unión en pares de piezas se paga sólo en los vértices. Para el supremo de probabilidades a profundidad $j$ queda
$$
 F_j\le K_B|J|/\ell+C\Lambda^{C_*}\delta^{1/8}F_{j+1}
                 +O_A(\ell^{-A}).
$$
Se fija $B>8(C_*+3)$, y $\Lambda^{-2d_0}$ domina el resto terminal aun con un factor polinómico. Las probabilidades excepcionales toleran los factores de logaritmo ajustando su potencia al inicio. Se obtiene (6), incluso si $H/\ell\to0$. La misma recurrencia, con suma de valores no negativos y primera media en los vértices, da (TRm) para los puntajes acotados de [02, §2] y [06, §3]. En esas aplicaciones sus radios de lectura son $O(\ell)$ con márgenes de orden $\ell^{1+\zeta}$ o mayores. Para el segundo signo de [02, §2] se optimizan primero los bordes sin visitas y se conserva el tramo intermedio con su déficit propio. No hace falta un traslado de la ley de toda la caja seleccionada.

**(SP).** En un padre de largo $R>\ell^{3\delta_0}$ los hijos tienen largos $r_i\asymp R/b\gtrsim\ell^{2\delta_0}$ para $b=\lceil\ell^{\delta_0}\rceil$, $\delta_0=\varepsilon/10$. Los hijos que se ensayan dejan espacio para $r_i$ filas a cada lado y para aplicar (2) entre la entrada del padre y la de esa ampliación. El paso $\ell^{-P-2}$ en la pendiente agrega a todos los tiempos un error de a lo sumo $\ell^{-2}$ si $P$ domina el grado en filas. Redondear la entrada del padre agrega una unidad. Por eso se ensayan $O_{\log}((R/r_i)^{2/3})$ opciones de entrada de la ampliación y, dada una, $K$ salidas por la duración de las $3r_i$ filas reales. En cada opción el intervalo fijo del hijo ocupa el tercio central. El costo de (6) da
$$
 K(R/r_i)^{2/3} r_i/\ell\le K b^{-1/3}R/\ell\le K\ell^{-4\delta_0}.
$$
Con diferencia de índices cinco, los cuatro hijos intermedios superan conjuntamente la suma de las dos ampliaciones hacia adentro, pues los anchos difieren en a lo sumo uno. La independencia se aplica a los ensayos ampliados **para un entero de entrada y una pendiente de malla fijos**. Elegir $L$ hijos en una clase cuesta $\le\binom bL(K\ell^{-4\delta_0})^L\le\ell^{-2\delta_0 L}$. Se fija $L$ contra la unión polinómica de nodos, enteros, pendientes e intervalos. El número de generaciones es acotado, y el costo de los ocho hijos extremos en cada padre no cambia esa conclusión. Los $O(\ell^{4\delta_0})$ trozos iniciales y las hojas de largo $\le\ell^{3\delta_0}$ dan $O_{A,\varepsilon}(\ell^{7\delta_0})$. Un intervalo más largo se cubre con $\le C(1+|I|/\ell)$ intervalos cortos. No se exige ocupación controlada de un padre seleccionado bajo una ley condicional.

**Verificación de los tamaños.**

* [01, §§2–5] usa (Dur) para bandas y fracciones de altura $\asymp\Lambda^{12}$ con déficit hasta $2D_\lambda$ y para prefijos o sufijos mayores. Los ensayos de separación tienen altura $\gtrsim\ell^{1/8}$ salvo factores constantes. El déficit $K D_\lambda$ tras cambiar bandas entra en (4) en esos cortes porque $K h^{-1/3}$ decrece como potencia. No se le aplica (Dur) en la banda cambiada después del traslado. El caso de costo canónico carga omisiones en una sola cara. Sustituir el logaritmo de la ventana por otro comparable altera únicamente factores fijos en la separación y los múltiplos de $\Lambda^{12}$.
* [02, §§2–6] usa primero (D) y luego (2) de [08] tras las sustituciones. En la cuenta de arcos largos $m=\lfloor\min(h/100,\ell^{7/4})\rfloor\gtrsim\ell$, los bloques útiles tienen déficit $\le s_m/(2\Lambda)$ y se puede usar el tercio central. El presupuesto en el corte conservado es $B_h=C\ell^{\varepsilon_0}\sqrt{h/\ell}$. Su cociente con $s_m$ es $O(\ell^{-1+\varepsilon_0}h^{1/6})$ cuando $m\asymp h$ y $O(\ell^{\varepsilon_0+(Y-1)/2-13/12})$ cuando $m\asymp\ell^{7/4}$. Ambos admiten (4). La nueva malla tiene $O(\Lambda)$ cortes por bloque, suficiente para la suma de candidatos.
* [03] tiene su propio cálculo de puentes. En [04, §§2–5] la banda fija de (R2) tiene altura comparable con $\ell$ y el mayor presupuesto de separación $K\sqrt{H_{\max}}$ es $\le K\ell^{-\rho}s_m$. El costo en (R2) o (R3) se puede leer en la cara conservada. Los radios temporales de (R1) crecen como potencia aunque sean menores que $\ell$, dentro de (MF2). Los pisos y techos usan el cociente de §3 de este dictamen. (SP) se aplica a intervalos de $O(\ell)$ filas.
* [05, §§1,4] usa fracciones polilogarítmicas para evitar saltos grandes y alturas de potencia para los corredores de punta. [06, §§1–3] usa (Dur) a esa altura polilogarítmica en la reparación, (SP) hasta el borde en las hojas y la base, y (1) de [08] en los bloques de potencia para pendientes extremas. No se ha necesitado (Sep) a altura polilogarítmica ni (6) a altura acotada.

Estas comprobaciones tratan las dependencias geométricas. Los cálculos internos de energía y de costos privados de [03]–[05], y el cierre de la inducción de [02], tienen sus propios dictámenes.

## 7. Acoplar el libre sin condicionar en una función cruda

La reconstrucción de [revisión de 06, §6] es suficiente. Verifiqué por separado la mensurabilidad de los datos, el techo y la cota inferior uniforme. Se trata de $K=T^{a+o(1)}$, $0<a<1$ fijo, y del libre en los tiempos y las filas de [M, (14.5)–(14.8)]. La ley de cada configuración de relojes es la de una familia independiente de Poisson de tasa uno. Sólo se requiere preservarla para cada índice $n$.

**Datos medibles.** Las configuraciones forman un espacio estándar de Borel. Los dos libres son conjuntamente borelianos en relojes y parámetros. En una región acotada se pueden separar por el número y las filas de las marcas, ordenarlas temporalmente y maximizar sobre un número finito de elecciones. Las comparaciones de tiempos incorporan ambos extremos, el piso de filas y los pasos de altura semientera. En todo el dominio $U=\{s<t\}$ se agota por esas regiones. El mismo argumento sirve para los dos extremos de perfil y para las evaluaciones de un perfil medible usando la fórmula de [M, §14.2] como máximo finito. Se fijan valores $-\infty$ ante desorden físico según [M]. En un compacto de $U$ los extremos físicos están ordenados para $n$ grande.

El cierre del hipógrafo golpea un abierto de la base numerable si ya lo golpea el conjunto generador. Esta condición es una proyección de un boreliano, universalmente medible. Lo mismo vale para el cierre de un gráfico. Se añade el punto de la compactificación y se toma una versión boreliana del cerrado aleatorio, posible porque el espacio de cerrados es metrizable compacto. El acuerdo casi seguro sirve en cada reconstrucción. La aplicación desde $C(U)$ al hipógrafo cerrado es continua para la topología localmente uniforme por [M, (14.3)–(14.4)] y es inyectiva, de modo que su inversa en la imagen es boreliana. También puede recuperarse el paisaje por sus evaluaciones en un denso numerable. Estas observaciones permiten aplicar Skorokhod a [M, Teo. 14.7] y reconstruir los relojes según su ley condicional dado el hipógrafo interpolado. La versión boreliana y el cerrado construido con los relojes recuperados coinciden casi seguramente para todos los $n$.

**Techo y mallas.** La cota superior para puntos móviles de $\widetilde P_n$ viene de la convergencia de hipógrafos. Una eventual desviación hacia $+\infty$ en el interior se detectaría ya a una altura finita del hipógrafo. Para $P_n$ se usa el mapa $\varrho_n$ de [M, Lema 14.8], que mantiene el tiempo físico exacto, desplaza el espacio $O(K^{-2/3})$ y la coordenada temporal $O(K^{-1})$, y deja error $\le(\sqrt\ell+2)/\sigma$ entre valores centrados. Compacidad y continuidad dan convergencia a cero del exceso positivo uniforme en ambos campos.

A un punto fijo, las filas de $P_n$ son de $\lfloor Ks\rfloor$ a $\lfloor Kt\rfloor$, incluidas. Para $\widetilde P_n$ la primera fila entera utilizable es $\lceil Ks\rceil$ y la última $\lfloor Kt\rfloor$, por los dos tipos verticales de (14.7). Las dos alturas en filas son $Kh+O(1)$ para $h=t-s$. Los extremos deterministas no son marcas casi seguramente. La forma en duración $Th+\tau\zeta$ tiene término lineal $\beta\tau\zeta$ y cuadrático $-\sigma\zeta^2/h$, con error de redondeo y resto $O(\sqrt\ell)=o(\sigma)$. El cociente de las escalas tiende a $h^{1/3}$. De (3.1) y [M, (14.2)] sigue la convergencia de cada marginal a la del paisaje. Aplicando $\arctan$, la parte positiva de la diferencia tiende a cero en media por el techo y la diferencia de medias tiende a cero por la convergencia marginal. Esto da convergencia en probabilidad en cualquier malla finita del mismo acoplamiento.

**Piso.** En los puntos $p_j^\pm$ de [M, §14.5] la coordenada temporal de $p_j^+$ es $(\lceil 2^j s\rceil+1)2^{-j}$. Por anidamiento el paso al nivel siguiente tiene magnitud $2^{-j-1}$ o $2^{-j}$. La versión negativa es análoga. Las coordenadas espaciales distan $O(2^{-2j/3})$ y sólo hay $O(2^{5j/3})$ enlaces por nivel en regiones acotadas. Para $J=\lfloor(3/4)\log_2 K\rfloor$ se tiene $Kh\gtrsim K^{1/4}$ en todos los enlaces hasta el último. La identidad de la raíz en [revisión de 06, §6] da error entre forma y centro $\le C\sigma h^{1/3}$, incluidos los extremos semienteros. Aplicando la cola de punta, la suma de fallos desde nivel $L$ es a lo sumo
$$
 C\sum_{j\ge L} 2^{5j/3}\exp(-c\eta 2^{j/3}/j^2)\longrightarrow0
$$
para $\eta>0$ fijo. La cota vale para ambos libres.

Para conectar puntos arbitrarios con la última malla, la duración es comparable con $T2^{-J}$ y hay filas interiores aun con redondeos. En una de ellas basta la cota inferior simultánea de Poisson por extremos enteros interiores. El error al centrar y dividir por $\sigma$ queda en
$$
 O(K^{-1/12}+K^{-5/24}\sqrt{\log(2+TK)}+\log(2+TK)/\sigma)=o(1).
$$
El supuesto de exponente fijo permite absorber los logaritmos. En $P_n$ se concatenan intervalos semiabiertos y en $\widetilde P_n$ se concatena en el mismo vértice de (14.7). Los dos centros son aditivos en sus respectivas coordenadas. Así un par arbitrario del compacto queda minorado por el valor en el par central de nivel $L$ menos $2\eta\sum_{j\ge L}j^{-2}+o(1)$. Para $L$ grande todos esos pares centrales están en un compacto ampliado del dominio. La convergencia en esa malla finita y la continuidad del paisaje, primero en $n$ y después en $L$, dan la convergencia uniforme local en probabilidad. Esta fuerza ya alcanza para [06, §5].

**Versión casi segura.** Se toman ahora cierres de gráficos en la compactificación por un punto de $U\times[-\infty,+\infty]$, añadiendo el punto al infinito. Es importante conservar también $+\infty$ en la vertical al pasar de hipógrafos a gráficos. La convergencia localmente uniforme en probabilidad recién probada implica la convergencia en ley del par de cerrados al par de gráficos del mismo paisaje. En efecto cada subsucesión admite extracción casi segura en un agotamiento compacto. Todo límite de puntos con base interior pertenece al gráfico continuo límite, también al aproximar puntos del cierre por puntos reales del gráfico. Cada punto de éste se aproxima evaluando en su propia base. Los restantes límites son el punto añadido. Skorokhod en el producto de cerrados y ley condicional de los relojes dado el par permiten reconstruir ambos campos. Si persistiera una desviación en un compacto, se extraerían bases y valores convergentes por compacidad de la vertical, contradiciendo que el único valor límite allí es el del paisaje. La reconstrucción usa la igualdad de los cierres, suficiente aunque un cierre no determine la elección puntual en cada salto.

## 8. Campo de [06] en la ley gráfica y en distribución

**Comparación gráfica.** Para $a<7/9$ fijo, $M=\lfloor Kt\rfloor-\lfloor Ks\rfloor+1=Kh+O(1)$ y $V=Th+\tau\zeta$ crecen en ventanas polinómicas en $\ell=T/K$ sobre cada compacto de $U$. En una malla de paso $\Delta=\ell^{-B}$ la probabilidad de dos marcas en alguna celda, de todas las filas juntas, es $O(R_0^2 T_0\Delta)$ si hay $R_0$ filas en una ventana física de longitud $T_0$, por el segundo momento factorial. Se puede elegir $B$ según la excepción deseada. El redondeo interior y el exterior mantienen las filas y los perfiles trasladados. Un camino se prolonga en las filas inicial y final, admitiendo incluso una llegada en el tiempo inicial. La diferencia de los dos libres es a lo sumo dos al retirar las marcas de las celdas extremas. Así se encierra el defecto del rectángulo intermedio por los dos defectos redondeados con error a lo sumo dos, incluso si el peso de la semilla cambia mucho. En los redondeos se aplica la reflexión simultánea de la ventana y (3) de [06]. La corrección $M v(V/M)$ varía $O(\Delta/\ell^2)$ por redondeo.

Para el centro se tiene $V/M=\ell(1+O_{\mathcal C}(K^{-1/3}))$. Como $|v'|\lesssim\ell^{-2}$, la sustitución por $(\kappa Q-b_P R)h$ cuesta $O_{\mathcal C}((1+K^{2/3})/\ell)$, con $Q,R$ de [06, §5]. Dividir por $\sigma\asymp\sqrt\ell K^{1/3}$ da $o(1)$ pues $\nu=a/(1-a)<7/2$. Los tres cocientes de [06, (3)] son, antes de $\ell^\epsilon$, de órdenes $\ell^{-1/2}K^{-1/3}$, $K^{1/6}/\ell$ y $K^{2/3}\ell^{-7/3}$. El margen del último se anula en $\nu=7/2$. Se llega al supremo de [06, (6)] en la ley gráfica con ambos signos y a la comparación con el paisaje en el acoplamiento de §7. No se obtiene una tasa de acoplamiento del libre con el paisaje.

**Obstrucción boreliana.** El contraejemplo de [revisión de 06, §7] es correcto. A $n$ fijo el suceso de una sola marca en la última fila durante $(T,T+\tau)$ y ninguna otra en todo el rectángulo indicado tiene masa positiva. Con perfil plano el camino puede empezar en esa misma fila. El salto como función de $y$ es $\mathbf 1_{y>U_*}/\sigma$, con $U_*$ uniforme independiente del exterior. La separación uniforme entre dos posiciones distintas es $1/\sigma$. También tras $\arctan$ hay una separación positiva uniforme a $n$ fijo, pues los valores en el segmento están acotados deterministamente allí. Una unión arbitraria de bolas abiertas suficientemente pequeñas permite codificar un subconjunto no Lebesgue medible de las posiciones del salto. Si la preimagen fuera medible en la compleción, por secciones y Fubini una sección típica en los relojes exteriores haría medible ese subconjunto de $(0,1)$. Por continuidad de la restricción al segmento, la dificultad ya está presente en la topología localmente uniforme del campo original.

**Reparación.** Para una referencia finita continua, el supremo en perfiles de las discrepancias se reduce a semilla y plano por monotonía. La proyección sobre los parámetros del compacto da mensurabilidad en la compleción. Para el libre como referencia, en cada compacto y para $n$ suficientemente grande el libre es finito. Con la convención para vértices inválidos de [06, §5] la interpolación multilineal es una variable boreliana en $C(U)$ para cualquier sucesión medible de perfiles, por la base numerable de evaluaciones y la continuidad de cada realización. En un compacto ligeramente ampliado, todos los vértices pertinentes y puntos crudos son finitos a la vez con probabilidad tendiente a uno por la estimación de semilla. Allí las interpolaciones también quedan entre sus dos extremos. El máximo de las cuatro discrepancias cruzadas entre campos crudos e interpolados de semilla y plano es medible en la compleción y controla el supremo sobre perfiles. En el acoplamiento, por convexidad de los pesos y diámetro $2/n$ de una celda en dimensión cuatro, ese máximo está acotado por
$$
 2\sup_G\|\widehat B_n^G-\mathcal L\|_{\mathcal C'}
       +\omega_{\mathcal L,\mathcal C'}(2/n).
$$
Se puede fijar el acotante en $+\infty$ en el fallo de finitud. Como depende sólo de los relojes, su convergencia a cero en probabilidad vale también en la ley original. Esto evita condicionar en el campo discontinuo o construir un acoplamiento distinto para cada perfil.

Para precisar la formulación con esperanzas exteriores, en las funciones con valores extendidos se usa, para un agotamiento compacto $C_j$ de $U$,
$$
 d(f,g)=\sum_{j\ge1}2^{-j}
 \min\{1,\sup_{C_j}|\arctan f-\arctan g|\}.
$$
Se eligen $C_j$ crecientes con interiores que cubren $U$. La topología inducida sobre $C(U,\mathbb R)$ es la habitual, pues una función continua finita está acotada en cada compacto. Los acotantes anteriores y la cola sumable dan $d(I_n^{G_n},\widehat B_n^{G_n})\to0$ en probabilidad exterior. Para la interpolación se tiene convergencia débil ordinaria en $C(U,\mathbb R)$ por el acoplamiento, o por encierro entre las interpolaciones extremas en cada compacto. Para un test acotado continuo $F$ en el espacio de funciones extendidas, por tensión se elige un compacto $\mathcal K\subset C(U,\mathbb R)$ que contenga las interpolaciones con alta probabilidad. Para todo $\eta>0$ existe $\delta>0$ tal que $x\in\mathcal K$ y $d(x,y)<\delta$ implican $|F(x)-F(y)|<\eta$, por compacidad. Esta propiedad sólo pide que uno de los puntos esté en $\mathcal K$. Es suficiente para obtener convergencia de esperanzas exteriores e interiores a $\mathbb E F(\mathcal L)$. No hace falta suponer continuidad uniforme sobre toda una vecindad abierta de $\mathcal K$.

**Alcance.** El resultado de campo corresponde a reinicios en cada origen y preserva la ley gráfica en cada tamaño. En la lectura de [06, §5] se conserva el rango de [06, §4], $0<a<7/9$ fijo, con el centro $\widehat\chi$ y la escala $\sigma$ allí indicados. Las pruebas verificadas no cubren el extremo ni una evolución desde un perfil macroscópico dado. El límite puntual requiere el insumo escalar completo y el de campo la entrada independiente de hipógrafos. La revisión de §5 de este dictamen queda pendiente si se desea usar esa simplificación adicional.
