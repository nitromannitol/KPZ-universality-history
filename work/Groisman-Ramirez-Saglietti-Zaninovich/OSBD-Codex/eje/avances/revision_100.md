# Revisión independiente de las listas de cortes y los casi empates

**13 de diciembre de 2026. Dictamen favorable** para [(1)–(2) de 100](100_listas_de_cortes_y_casi_empates.md), versión de prefijo SHA-256 da5bd5be6fc2d9a9. Se preserva la ley necesaria para contar las imágenes con la precisión ya incorporada en §2 sobre las épocas exteriores del primer renglón. La comparación de masas se hace en un espacio con listas auxiliares y termina en una mayoración por la ley ordinaria del perfil. Ambas conclusiones son para $f$ determinista, uniformemente en el rango indicado.

## 1. Supremos y cortes

Casi seguramente los relojes de la caja tienen un número finito de marcas sin coincidencias. El perfil $X_f$ incluye en cada salto el valor superior, lo mismo que $Y_{f+1}$ al leerse desde el otro extremo. Por ello $M$ es semicontinuo superior con un número finito de valores. Los dos libres se concatenan en $v$ porque sus alfabetos son disjuntos. Para toda cadena existe un corte compatible tras $f$ filas, incluidas las cadenas que no recogen marcas en una de las dos partes. De aquí $\max M=L$ y toda celda cerrada cuyo máximo supera o iguala $L-b$ contiene un corte de una cadena de déficit $\le b$. El recíproco también vale.

No hay marcas en los extremos deterministas de la malla. Usar celdas cerradas conserva los supremos, incluso al contar dos celdas adyacentes. Los sucesos son medibles usando los valores y los extremos de los tramos de constancia. En particular en (2) se puede tomar el diámetro del conjunto cerrado $\{v:M(v)\ge L-B_0\}$. Basta considerar todos los índices de celda de la primera punta, sin discretizar ninguna de las dos puntas.

## 2. Qué se fija en el registro

Para cada palabra de $N$ letras la densidad en épocas ordenadas es $e^{-fT}$. Se cancelan el factorial y las potencias de $f,T$ entre la masa del total, la probabilidad de la palabra y la densidad ordenada. Por [69, §2](69_bordes_colas_superiores.md) la primera longitud después de cada prefijo es $X_f$ en ese instante. Fijada la inserción terminal, el conjunto de épocas separado por renglón determina el registro estándar por el orden global. En cada región de orden fijo el cambio desde la lista temporal a las listas por renglón es una permutación de coordenadas, de jacobiano absoluto uno. Cada registro permitido da una sola palabra por inversión.

El tamaño de cada lista está fijado por la inserción terminal. Dados los renglones desde el segundo, los órdenes inferiores ya son legales casi seguramente. Al completar con la primera lista ordenada basta que la primera longitud domine a la segunda en todo prefijo. En efecto que las formas sucesivas sean particiones es exactamente la condición para que las adiciones de casillas asignen un registro estándar. Las coincidencias de épocas son nulas. Se obtiene la densidad constante con el indicador de piso del capítulo.

Se fijan las épocas exteriores del primer renglón y las épocas de aumento en la central sin sus números globales. El registro estándar completo puede cambiar. También pueden cambiar etiquetas físicas fuera de la terna. Por ejemplo, $121$ y $211$ tienen el mismo tableau de inserción con filas $11$ y $2$. Si la primera época es anterior a la terna y la del segundo renglón está en la central, poner la otra época del primero en la vecina anterior da $121$ y ponerla en la posterior da $211$. La primera etiqueta exterior cambia entre ambos casos. Esta objeción a fijar las marcas físicas exteriores queda resuelta en la versión revisada. La cara $Y_{f+1}$ se puede fijar completa porque usa filas independientes.

## 3. Ley auxiliar y precio del cambio

Para un conjunto determinista $S$ de ternas disjuntas reúno en $\mathcal D$ los datos fijados de §2 de [100], incluido el total $n_i$ de las dos vecinas **por terna**. Denoto por $U$ la familia de dos listas de $n_i$ uniformes por terna en las respectivas vecinas y por $\nu_{\mathcal D}$ su ley producto. La ley condicional que proyecta al perfil correcto es
$$
 \frac1{Z(\mathcal D)}
 \mathbf1_{\{\text{piso respetado}\}}
 \prod_{i\in S} 2^{-n_i}\binom{n_i}{j_i}\,
       \nu_{\mathcal D}(dU)
$$
con medida de conteo en los $j_i$. En cada lista se toma el prefijo de la longitud asignada y luego se ordena. El volumen en las dos vecinas es $l^{n_i}/(j_i!(n_i-j_i)!)$, y las coordenadas auxiliares sobrantes integran uno. Así la fórmula usa una normalización común a todos los repartos y listas para $\mathcal D$ fijo, positiva casi seguramente. No se requiere que los $j_i$ sean binomiales después de imponer el piso.

En el acierto de [98, (1) y (3)](98_incrementos_en_dos_direcciones.md), un corte de déficit $\le b$ cae en ambas zonas con error relativo $o(\ell^{-1/80})$ porque $f,m-f\ge2\ell^{1/4}$. Aquí $D\Lambda^p\le B_0$ eventualmente. Para un múltiplo fijo de $B_0$ el argumento de [98, §2] sólo multiplica por una constante el término de raíz del déficit. Las dos duraciones son mucho mayores que $3l$ y, para las dos elecciones de $l$, se cumple $3l\le\ell H$. Desplazarse en la terna cambia la razón de pendiente del prefijo en $O(H/f)=O(\ell^{-6/25})$. Las tres celdas son completas y [98, (3)] da $j_i,n_i-j_i=\beta l+O(K\sqrt l)$ para ambas vecinas. Desde este punto se puede reemplazar la intersección con el acierto por los requisitos de corte y de estas cuentas. No se condiciona la ley anterior en el acierto ni se lo pide en la imagen.

Escribo $j,n$ para un reparto. Si $1\le d\le d_*$ entonces $j+d\le n$ para $\ell$ grande, y
$$
 \left|\log \frac{\binom n{j+d}}{\binom n j}\right|
 \le \sum_{a=1}^d
     \left|\log\frac{n-j-a+1}{j+a}\right|
 \le C d K/\sqrt l .
$$
Ambos términos del cociente son de orden $l$ y su diferencia es $O(K\sqrt l)$. Si $K\le C\Lambda^{p_1}$, se elige $C_1>p_1$. El costo por terna es entonces acotado. Con $U$ fijo, añadir $d$ puntos en la primera vecina y retirar $d$ en la segunda sólo aumenta la primera longitud. La diferencia parte de cero, llega a $d$ en la central y vuelve a cero en la vecina posterior. Los pisos y la forma terminal se conservan. Para varias ternas el costo es $\le C^{|S|}$.

## 4. Recuperación de las listas

En cada clase módulo ocho considero sólo los índices con ambas vecinas y central completas. En el acierto esto incluye todos los contados en la clase. Las ternas de estos índices son disjuntas. Para $s\le r$ y un conjunto $S$ de $s$ índices se usa el desplazamiento fijo $d_*$ en cada uno de ellos. Con $A>3r$ fijado antes de obtener $K,C_1$, basta $C_0>2(C_1+p)$ para lograr $d_*>2D\Lambda^p+2$. Ese $C_0$ sigue permitiendo $3l\le\ell H$ para $\ell$ grande.

Con $S,\mathcal D,U$ fijos el cambio en $j$ es inyectivo. Cada central seleccionada supera en la imagen el máximo global anterior, mientras toda terna no seleccionada de la clase se mantiene a lo sumo en dicho máximo. Sea $B_S$ el evento de que las ternas de $S$ superan estrictamente a todas las demás de la clase en sus máximos. El cálculo de §3, seguido de integración, da
$$
 \Pr(\text{acierto y todas las centrales de }S\text{ contadas})
                                  \le C^s\Pr(B_S).
$$
El lado derecho usa la ley original. En efecto se integra el peso de los repartos de destino y se amplía a todos los que satisfacen $B_S$. Así se pueden comparar ensayos con distintos datos auxiliares, sin suponer que la distribución de la imagen sea exactamente la ley condicionada en $B_S$.

A $s$ fijo, a lo sumo un conjunto $S$ verifica $B_S$, aun con empates internos. Para listas ordenadas la multiplicidad es $\le s!$. El momento factorial de orden $s$ del conteo de la clase con el indicador del acierto es $\le C^s s!$. La expansión de potencias en factoriales y $(\sum_{c=1}^8 Z_c)^r\le8^{r-1}\sum_c Z_c^r$ dan la cota en el acierto. En el fallo se paga $O_A((1+T)^r\ell^{-A})=O_A(\ell^{3r-A})$. Esto prueba (1).

## 5. Dos cortes separados

Para $l=W/8$ la terna de cualquier celda de $v$ tiene diámetro $3l<W$. Por tanto $v'$ pertenece al exterior de esa terna. Con una sola terna y los datos fijados, el supremo en la central es $a+j$ y el exterior es $b'$, con $a,b'$ independientes del valor del reparto en el sentido de que quedan fijos al variarlo. Aunque el máximo global pueda variar, las dos condiciones implican $|a+j-b'|\le B_0$. Hay a lo sumo $2B_0+3$ repartos de origen. Para un reparto de destino cada uno de ellos determina un único desplazamiento.

Se admiten al menos $c d_*$ enteros en $B_0+1<d\le d_*$. Cada desplazamiento lleva el máximo de la central por encima del máximo global de origen y deja inalterado el exterior. Todos los maximizadores nuevos están dentro de la terna, aunque el mayor valor pueda darse en una vecina. Al integrar la comparación de masas de §3 y sumar en las centrales basta contar cuántas ternas cerradas contienen al primer maximizador de un único perfil de destino. Son a lo sumo cuatro, incluidos los extremos de malla. El costo es $C(B_0+1)/d_*$ más el fallo pagado una vez.

Finalmente $l\asymp\ell^{1+1/240}$ y $d_*\asymp D\ell^{1/480}/\Lambda^{C_1}$. El exponente de $(B_0+1)/d_*$ sin logaritmos es $1/4000-1/480=-11/6000$. La holgura $11/6000-1/700=17/42000>0$ absorbe toda potencia fija de $\Lambda$. Esto confirma (2) con los dos instantes elegidos en el ambiente, sin una unión adicional en posiciones temporales.
