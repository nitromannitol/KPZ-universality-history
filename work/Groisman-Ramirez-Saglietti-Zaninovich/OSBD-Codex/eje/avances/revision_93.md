# Revisión independiente de la omisión forzada

**13 de diciembre de 2026. Dictamen favorable a [93, (1) y §2](93_una_omision_forzada_en_tres_filas.md)**, versión de prefijo SHA-256 faea2ea864fef7a0. La precisión de §1 de usar la palabra en el orden original resuelve la única ambigüedad que encontré en la lectura inicial. Verifiqué el control simultáneo de las oscilaciones aun después de imponer el ensayo, con constante independiente de $J$. La terna de filas y la ventana son deterministas. La nota todavía no utiliza una terna elegida mediante el óptimo de una caja mayor.

## 1. Probabilidad de omitir la última fila

Para los libres en las primeras $i$ filas, una marca de $i$ permite prolongar **cualquier** óptimo anterior usando esa marca y aumenta el máximo exactamente en uno. Si aumenta $F_{i-1}$, el máximo en $i$ toma el mayor entre su valor previo y el nuevo $F_{i-1}$, pues un competidor que aproveche la nueva marca no puede haber pasado antes por $i$. Así la diferencia $W_i$ sube una unidad ante una marca propia y se reemplaza por $(W_i-1)_+$ ante un aumento de la entrada.

Al comparar con las filas desde la segunda, en esa fila todos los aumentos de este último sistema son marcas propias y por tanto también son aumentos del primero. Si en una fila posterior las entradas del segundo están incluidas entre las del primero, las diferencias comienzan en cero, las subidas propias coinciden y las bajadas adicionales sólo reducen la diferencia del primero. En un aumento compartido de la entrada, si el segundo transmite el aumento por tener diferencia cero, también lo hace el primero. Se propaga la inclusión. Esto da exactamente el orden estocástico utilizado en [93, §1], por traslación de los índices del segundo sistema.

En [91, (1)](91_dos_tableaux_y_el_indice_del_salto.md) la geométrica tiene media $1/(\lambda-1)$. La reversión en una fila lleva las subidas y los sucesos sin cambio en cero a las bajadas y los sucesos sin cambio en cero, o sea a todas las llegadas de la entrada. El balance detallado incluye los sucesos sin cambio. La salida tiene así tasa $\lambda$ y ley de Poisson, con independencia de los datos de las filas posteriores. Para la media basta sumar $\lambda u+m/(\lambda-1)$, sin independencia entre la salida final y el estado inicial. Con $u=m\ell-1$, $\lambda=1+\sqrt{m/u}$ y $\mathbb EF_1(u)=u$, resulta
$$
 (m-1)\mathbb EW_m(u)
 \le \sum_{i=2}^m\mathbb EW_i(u)=\mathbb EF_m(u)-u
 \le 2\sqrt{mu}.
$$
Esto da $\mathbb EW_m(u)\le 4\sqrt\ell$ uniformemente, incluido $m=2$.

En [69, §2](69_bordes_colas_superiores.md) se reflejaba la palabra para examinar un sufijo del alfabeto. Aquí se usa la inserción directa. Entonces $\lambda^{(r)}_1=F_r(u)$ a todos los niveles. La masa [69, (4)] de un arreglo de formas depende sólo de la forma terminal. Dados todos los demás largos, el conjunto exacto de valores de $\lambda^{(m-1)}_1$ es
$$
  [\,\max(\lambda^{(m)}_2,\lambda^{(m-2)}_1),\
                      \lambda^{(m)}_1\,]\cap\mathbb Z,
       \qquad \lambda^{(0)}_1=0 .
$$
La segunda longitud del penúltimo nivel, de existir, está acotada por $\lambda^{(m)}_2$. Ningún otro entrelazamiento restringe la variable. De aquí la uniformidad condicional de $W_m$ entre cero y el diámetro entero $D$ del intervalo y $\mathbb ED=2\mathbb EW_m$. Con reflexión no se justificaría esta afirmación sobre el $W_m$ original. Por ejemplo, para $m=3$ la forma final de una sola casilla y una casilla en el primer nivel reflejado fuerzan una única marca original en la fila tres y $W_3=1$.

Jensen da probabilidad de empate al menos $(1+8\sqrt\ell)^{-1}$. Independientemente se puede pedir exactamente una marca de $m-1$ y ninguna de $m$ en la unidad final, con probabilidad $e^{-2}$. En el empate se suma esa marca al óptimo en las primeras $m-1$ filas. Las cadenas que recogen alguna marca de $m$ terminan a más tardar en $u$. Por [59, §2](59_transferencia_osbd.md) toda cadena no vacía del plano que contribuye a la salida recoge tal marca. La rama vacía vale cero. Se obtiene (1), por ejemplo con $c=e^{-2}/9$ para $\ell\ge1$. Las puntas deterministas no son marcas casi seguramente.

## 2. Los ensayos de tres filas y la mejora estricta

Recalculé [70, (4)](70_bordes_orden_exacto.md) para tres filas. Tras reflejar tiempos y letras, la igualdad con la cuenta de la última fila original exige que las tres primeras longitudes sean iguales. Fijada la forma terminal sólo se elige la segunda longitud del nivel dos, con $z_2-z_3$ posibilidades, incluida la escalera en los $z_i$. Por [69, (4)], para tres variables independientes Poisson de media $v$,
$$
 \Pr(E_2(v))=v^{-3}\mathbb E\left[
   {\bf1}_{Y_1>Y_2>Y_3}
   (Y_1-Y_2)(Y_1-Y_3)(Y_2-Y_3)^2\right]\asymp (1+v)^{-1}.
$$
En efecto para $v$ grande la esperanza es $O(v^2)$ por los momentos cuartos y $\gtrsim v^2$ en tres ventanas ordenadas de ancho y separación del orden de $\sqrt v$ por el límite normal. Para $v$ acotado sirve la palabra vacía.

La igualdad en el lado derecho completo implica la de cada prefijo al agregar todas las marcas restantes de la tercera fila a cualquier competidor. La igualdad en el izquierdo implica la de cada cola anteponiendo las marcas de la primera fila. En ambos casos se toma la punta del complemento del lado opuesto, también al cortar en una marca. Las dos condiciones se refieren a períodos disjuntos y la unidad especial tiene probabilidad $e^{-3}/4$ con independencia de ambos. Sus dos lados miden entre $b/3$ y $2b/3$, de modo que el ensayo completo cuesta $\asymp b^{-2}$ para cada unidad.

Si $x\in I_1$ e $y\in I_3$ son las dos marcas que se quieren conservar, el máximo en $[x,y]$ es exactamente
$$
                  N_1([x,n])+2+N_3([n+1,y]).
$$
La cota superior resulta de los tres tramos y se realiza con las dos marcas especiales, comenzando en $x$ y terminando en $y$. Perder cualquiera de las dos especiales cuesta al menos uno. Recoger ambas impide recoger una marca de la fila dos, pues tendría que estar entre ellas y allí no hay ninguna. La sustitución mantiene las puntas y las marcas exteriores. Vale simultáneamente para todas las elecciones, incluso si se escogen después de ver las marcas. El argumento en $[0,b]$ también obliga a todo óptimo a recoger las dos especiales. Dos éxitos en unidades distintas exigirían recoger una marca de la tercera fila antes de una de la primera, lo que demuestra la incompatibilidad incluso en unidades contiguas.

## 3. Oscilaciones condicionales

Orientado cada lado desde la unidad, e invirtiendo también las letras a la izquierda, la condición es $E_2(v)$. Condicionar además en el éxito de los otros dos tramos no cambia esta ley. Para un suceso $B$ de los incrementos en $[w,2w]$, con $1\le w\le v/2$,
$$
 \Pr(B\mid E_2(v))
 \le\Pr(B)\Pr(E_2(w))/\Pr(E_2(v))
 \le C(v/w)\Pr(B).
$$
Se usó la implicación hacia el prefijo y la independencia **antes** del condicionamiento. Los puntos de corte diádicos son deterministas para la unidad en examen.

Para una fila la oscilación del conteo centrado sobre todos los subintervalos de este tramo está acotada por dos veces el máximo absoluto de la martingala centrada desde el inicio del tramo, incluyendo sus límites laterales. Por Doob el cuarto momento de ese máximo es $\le(4/3)^4(w+3w^2)$. Al nivel $K\sqrt v(w/v)^{1/8}$, incorporando el factor anterior, la probabilidad condicional queda acotada por $C K^{-4}(w/v)^{1/2}$. En el resto de longitud en $[1,2)$ se paga directamente $Cv$ por condicionar, con momento cuarto acotado y umbral $K v^{3/8}$, dando $C K^{-4}v^{-1/2}$. Son sumables tanto las probabilidades como los umbrales divididos por $\sqrt v$. La unión en seis pares de fila y lado cuesta $O(K^{-4})$. Con $K$ numérico grande queda al menos la mitad de la masa de cada ensayo. La unidad central aporta oscilación acotada. Los subintervalos que cruzan varias piezas se descomponen sumando errores, lo que incluye todas las convenciones de puntas. Al sumar sobre $\asymp b$ ensayos incompatibles resulta probabilidad $\gtrsim b^{-1}$.

## 4. Aumento de tasa y dependencia en $J$

Los dos procesos adicionales tienen media $J\sqrt b$ cada uno. Por Doob en segundo momento la probabilidad de que alguna oscilación centrada adicional supere $\sqrt b$ es $\le32J/\sqrt b$. Este suceso de control es independiente de los ensayos y las oscilaciones iniciales, de modo que se multiplican las probabilidades. Las adiciones no tocan las unidades centrales y preservan la igualdad en cada lado, pues sólo se añaden marcas de la fila que ya alcanzaba el máximo. Se trabaja sin coincidencias casi seguramente. La cuenta en las zonas de tasa modificada es a lo sumo $b/2+2(J+C_*)\sqrt b$ en (2). Así el logaritmo de la densidad de la ley aumentada respecto de la original es $\le 8J(J+C_*)$ en el evento que interesa. Se vuelve a la ley original con el signo correcto y $C_*$ numérico, para cada $J$ fijado antes de hacer crecer $b$.

**Precisión adicional.** Incluso se puede tomar un umbral numérico de $b$ y una probabilidad $\ge c e^{-C J^2}/b$ para todo $J\ge1$. Si $\sqrt b\ge64J$ sirve Doob. En otro caso la media $a=J\sqrt b$ de cada proceso añadido es $\le64J^2$. Dividamos su intervalo en $k=\lfloor a\rfloor$ partes iguales y pidamos exactamente una marca añadida en cada una. La probabilidad es $e^{-a}(a/k)^k\ge e^{-a}$. En cualquier subintervalo la cuenta difiere en a lo sumo dos del valor proporcional a $k$ por las celdas de borde, y en a lo sumo tres del valor proporcional a $a$. Para $b\ge9$ esto cabe en $\sqrt b$. Se multiplican ambos costos y se aplica la misma comparación de densidades. Esta precisión no se necesita para el enunciado.
