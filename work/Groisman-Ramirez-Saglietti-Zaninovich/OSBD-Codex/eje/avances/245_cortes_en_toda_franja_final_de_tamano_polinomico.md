# Cortes cuando el último tramo tiene tamaño polinómico

**14 de diciembre de 2026.** Extendemos [234]–[235]. El tamaño que permite usar el signo de la media de un paso no tiene que dar por sí solo una probabilidad de fallo sumable sobre todas las ventanas.

## 1. Alcance

Sean $K,\ell,T,W$ de [235, §1] y $\nu\ge1$, $0<\epsilon<1$, $p\ge1$, $C_0\ge1$, $\sigma>0$ y $B>3+\sigma$ fijos. Para $0<q<1/2$ suponemos
$$
             q^{-(3+\sigma)}\le K\le \min(q^{-B},\ell^\nu).
                                                                    \tag{1}
$$
Entonces existe $a>0$ que se puede reducir, con las dos propiedades siguientes.

* Vale [234, (1)] con $r=q$ y costo $\le C q^{3-\epsilon}$. Esto cubre tres óptimos de semilla desde radio $C_0 q^{-a} W$ a radio $C_0 q^{2-a} W$ disjuntos en posiciones hasta el tiempo $T-s$, $s=q^3T$. Los centros siguen la característica de esa nota. También vale el corolario hacia un destino común.
* Salvo probabilidad $\le C q^p$ de los relojes de la losa, para toda entrada de [235, §1], desde la ventana de radio $C_0 q^{-a} W$ a la ventana de radio $C_0 W$, el número de posiciones distintas a tiempo $T-s$ de los elegidos inferiores es $\le C q^{-2-\epsilon}$. Lo mismo para los superiores. Se conserva la simultaneidad respecto de precios que pueden depender de los relojes.

Las constantes pueden depender de todos los parámetros fijos. Nos basta demostrarlo para $q$ suficientemente pequeño. Para los demás $q$ las cotas de probabilidad se hacen triviales por la elección de constantes.

## 2. Última escala y ternas

Ponemos $K_*=q^3 K$, $W_*=2K_*^{2/3}$, $S_*=\sqrt\ell K_*^{1/3}$. En [234, §§2–3] se puede reemplazar $K_l\ge q^{-7}$ por $K_l\ge q^{-\sigma}$ y tomar $a<\min(1/10,\sigma/20)$. En efecto la diferencia de radios está acotada por $C q^{-a} W_l=o(K_l)$ en cada aplicación de [226, (1)], incluyendo los dos radios vecinos hasta el redondeo. Los órdenes de los momentos para la banda simultánea se eligen después de $a$. La contracción de [234, (4)] y la pérdida de franjas en su §4 no usan la potencia siete. En §5 de esa nota se requiere que para cada parámetro fijo $\lambda=2^{-J}$ el menor tamaño tienda a infinito con $\ell$ grande. Se cumple por (1). En particular en la iteración se fija primero $J$ y después se hace $q$ pequeño. El paso de potencias de $\lambda$ a $q$ arbitrario se hace hacia $q'\ge q$ como en esa prueba, sólo usando el límite inferior sobre $K$ que sigue valiendo con $q'$. Se disminuye $a$ para absorber los factores fijos. Esto da la primera afirmación.

De la misma forma vale [235, §2] con (1). Partimos los destinos en $O(q^{-2})$ ventanas de radio $W_*$ centradas en $x$. La banda preliminar de [234, (2)] y el puente final se aplican porque $q^{-a}W_*=o(K_*)$. La subdivisión en mitades con radios iguales de [235, §2] no requiere una potencia mínima adicional. Salvo costo total $O(q^p)$ tenemos para todos los óptimos en cada ventana, en la última franja y en todos sus tiempos $u\in[0,1]$ relativos a ella,
$$
          |\pi(T-s+su)-(x-K_*+u K_*)|\le C q^{-a} W_* .           \tag{2}
$$
En efecto para cada nivel $j$ con $2^{-j} K_*\ge8$ el costo por ventana es $C_h q^{ah}2^{j(1-h/3)}$ con $h$ arbitrario, y el aumento de radio es $C q^{-a} 2^{-j/3}W_*$. La fluctuación adicional entre los nodos finales cuesta a lo sumo ocho columnas por monotonía.

## 3. Piso de los premios y tope para cada paso

Sea $\delta$ de [213, §1] con el mismo grado. Elegimos también
$$
          4a<\sigma\delta/2,\qquad 23a/3<\epsilon,\qquad
                    J=\lceil q^{-4a}\rceil .
$$
Se cumple $\log^2 K_*\le J\le K_*^\delta$ y $C q^{-a}\le K_*^\delta/2$ para $q$ pequeño. Usamos el tercio medio de la última franja, partido en $J$ pasos iguales. Para una subduración $V$ escribimos $k=V/\ell$, $M=\sqrt\ell$. El premio centrado de una pareja con avance $d$ resta $Vv-rd$, con el apoyo $r=r(1/\ell)$ y $v=v(r)$.

Consideremos primero todo el tercio, $k=K_*/3$. Entre extremos en (2) vale $|d-k|\le Cq^{-a} K_*^{2/3}=o(k)$. Por [208, (6)], con parámetro de comparación $\max(1/\ell,d/V)$ y $P>\nu+1$,
$$
           V D(1/\ell,d/V)
              \le C M\left(\frac{(d-k)^2}{k}+k\ell^{-2P}\right)
              \le C q^{-2a} S_* .
$$
El error de [217, (3)] tiene norma de cualquier orden fijo $\le C_h S_*$. Para una pareja con acceso se usa $H=H^+$. La pérdida adicional mayor que $q^{-2a}S_*$ cuesta $\le C_h q^{2ah}$, exigiendo la cota sólo donde hay acceso. Por (1) los pares enteros a ensayar sobre todas las ventanas son de cantidad a lo sumo polinómica en $1/q$. Por ello, con fallo total $O(q^p)$, cada óptimo del tercio entre esas puntas tiene premio centrado $\ge-C q^{-2a} S_*$.

Por paso $k=K_*/(3J)$ tiende a infinito. Para toda pareja de los cortes consecutivos dentro de (2), aun ampliando el radio por $W_*$, tenemos
$$
          |d-k|/k\le C q^{-a}J K_*^{-1/3}=o(1)
$$
pues $5a<\sigma/3$. Por [217, (3)] y $D\ge0$, la parte positiva del premio centrado en unidades $M k^{1/3}$ tiene momentos acotados de todo orden. Basta imponer el tope $J^{2/5}$ en esas unidades. La probabilidad de una infracción con acceso es $\le C_h J^{-2h/5}$ por pareja. Sumando sobre las ventanas, pasos y parejas, en número a lo sumo polinómico en $1/q$, tenemos el tope simultáneo con fallo total $O(q^p)$. Esta parte de la prueba usa que $J$ crece como una potencia positiva de $1/q$.

## 4. Separación y cuenta

Para cada franja trasladada en columnas por $\lfloor x-K_*\rfloor$ se usa [213, (2)] a tamaño $K_*$ y longitud relativa $1/3$. Las bandas (2) caben en su dominio. Se mantienen las constantes $\lambda_0,d_0$ que dan esperanza estrictamente negativa de la variable recortada y su segundo momento acotado. La aplicación de [209] en **esa** estimación se hace en esperanza para cada lista fija, sin sumar sobre listas ni ventanas sus probabilidades de fallo.

Repetimos [213, §§3–4] con el tope simultáneo que acabamos de probar. Precisamente, para centros fijos en los cortes del tercio se maximiza por paso entre ventanas de radio $\lambda_0 W_*(3J)^{-2/3}$. Se recorta por abajo en $-D_0$ y por arriba en $J^{2/5}$ en unidades del paso. Por [213, (3)] la prueba creciente de suma recortada $\ge-d_0 J$ cuesta $\le e^{-d_0 J^{3/5}}$ en relojes frescos. Para las posiciones de un elegido de semilla se insertan las marcas de su lista. La regla inferior o superior de [235, §3] es estable al quitar marcas no usadas. Así la elección de esa lista es decreciente en el fondo y la prueba creciente usa sólo el fondo. La asociación y la reintegración de Mecke de [213, §4] cuestan a lo sumo $e^{-d_0 J^{3/5}}$ por pareja de puntas de la franja y regla. Se suma sobre una cantidad polinómica de ensayos en $1/q$, pues las puntas entran en $[-K_*^2,K_*^2]$ tras la traslación. No se condiciona en (2) ni en los topes.

En efecto un rival sin cobros comunes que permanezca cerca en los cortes y tenga premio centrado $\ge-d_0 J M k^{1/3}$ en el tercio, con $k=K_*/(3J)$, realiza la prueba creciente en el fondo cuando rige el tope. Cada tramo del rival usa sólo el fondo y su premio está bajo el tope por la cota simultánea en la muestra entera. Se puede entonces recortar el máximo del fondo sin perder ese premio. El costo total de excepciones sigue siendo $O(q^p)$. El piso del tercio excluye tal cercanía entre dos óptimos de la franja disjuntos del tipo de [235, §3], pues
$$
         d_0 J M k^{1/3}
                   =d_0 3^{-1/3} J^{2/3} S_* > C q^{-2a} S_*
$$
para $q$ pequeño. Se usó $8a/3>2a$. Cada camino es en esta franja el óptimo de semilla elegido para sus puntas. El desempate adicional de listas con posiciones idénticas no cambia los cobros de un óptimo, pues en cada permanencia debe cobrar todas las marcas.

Elegimos un representante por cada posición en $T-s$ de una misma entrada y ventana final. Por [235, §1] los representantes están ordenados y son disjuntos en ese tramo. Cada par consecutivo tiene en algún corte distancia superior a $\lambda_0 W_*(3J)^{-2/3}$. En cada corte la suma de las distancias de vecinos es $\le 2 C q^{-a} W_*$ por (2). Se obtienen $\le C q^{-a}J^{5/3}$ representantes por ventana y $\le C q^{-2-23a/3}$ en total. Todos los sucesos utilizados se establecen sobre los relojes, sin condicionar en los precios de entrada.

Aplicar directamente [235, (1)] con $K=(m/2)^{3/2}$ y $q=m^{-1/5}$ no estaba justificado, ya que requería $K\ge q^{-A}$ con $A\ge10$. Ahora sirven, por ejemplo, $\sigma=4$ y $B=8$ para esos valores.
