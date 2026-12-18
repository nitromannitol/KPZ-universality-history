# El orden de dos parejas después de dos contactos

## 1. Costo para cuatro puentes

Trabajamos con varianza dos. Sean dos parejas independientes de puentes brownianos de largo $d$, cada pareja condicionada al orden estricto entre sus dos líneas, con las cuatro puntas iniciales en orden y de diámetro $D_0$, y lo mismo al final con diámetro $D_1$. Entonces
$$
       \mathbb P\{\text{se conserva el orden entre las dos parejas}\}
                      \le C(D_0 D_1/d)^4 .
 \tag{CuatroPuentes}
$$
Se trata de la versión para dos pares de (TresPuentes) de [puentes](../campo/puentes.md). Basta tratar puntas estrictas y $a=D_0 D_1/(2d)\le1$. Para $x_1<\cdots<x_4$, $y_1<\cdots<y_4$ las puntas respectivas, trasladamos y reescalamos por separado las listas a $u_i,v_i\in[0,1]$ dividiendo por sus diámetros. La probabilidad de orden para los cuatro puentes libres es, por reflexión,
$$
                   e^{-a\sum_i u_i v_i}
                      \det(e^{a u_i v_j})_{i,j\le4}.
$$
Su valor es a lo sumo $C a^6\Delta(u)\Delta(v)$, con $\Delta$ el producto de las seis diferencias positivas. En efecto dividimos primero por $\Delta(u)$ mediante diferencias divididas en las filas, de órdenes de cero a tres. Su entrada de orden $i$ es una integral de la derivada de orden $i$ en la primera variable del núcleo contra una medida positiva de masa $1/i!$ independiente de $v$. Tiene derivadas de órdenes hasta tres en $v$ de módulo $\le C a^i$. Dividir por $\Delta(v)$ en las columnas mantiene esas cotas salvo constantes, y $0+1+2+3=6$. La probabilidad de orden en cada par libre de índices $i,i+1$ es
$$
                 1-e^{-a(u_{i+1}-u_i)(v_{i+1}-v_i)} .
$$
Dividir por estos dos factores para $i=1,3$ cuesta el recíproco de las diferencias correspondientes y $C a^{-2}$. Esto prueba (CuatroPuentes). Si los extremos no admiten el orden requerido entre las parejas la probabilidad es cero. Para igualdad de los dos extremos vecinos entre parejas se puede ampliar la separación por traslación y tomar el límite.

Así, si las dos parejas están ordenadas de arriba abajo cada una y se representan por $X_1>X_2$ e $Y_1>Y_2$, empezando $X_1,Y_1$ en cero, la cota sirve para el suceso
$$
              X_1(t)+Y_1(t)\le h \quad(0\le t\le d)
$$
con diámetro inicial $h+g_X+g_Y$ para $h>0$ y brechas iniciales $g_X,g_Y$. Se aplica a $X_2,X_1,h-Y_1,h-Y_2$. Condicionar además cada par a estar por encima de un piso propio continuo bajo sus extremos sólo disminuye la probabilidad del suceso por [monotonía de puentes](https://arxiv.org/pdf/1108.2291#page=7). En esta aplicación se quitan los pisos antes de reflejar una pareja.

## 2. Leyes hasta un tiempo breve

Para el resto del cálculo, $0<r<1/2$ y $A\ge 1+\log(1/r)$. El uso de $K$ en una cota significa una constante de tamaño a lo sumo $C A^C$ que puede crecer al pasar de una fórmula a otra. Se fijan primero los exponentes de las cotas de los datos y el exponente de error $p>0$. Las potencias de $A$ y las constantes de las conclusiones pueden depender de ellos. Ningún $K$ puede depender adicionalmente de $r$. Un error que se puede fijar en $C_p r^p$ se llama aquí error arbitrario.

Consideremos una pareja ordenada de puentes sin piso de largo $d$, de puntas iniciales $x_1=0>x_2$ con $|x_2|\le K_1\sqrt d$ y desplazamientos de las dos líneas hasta sus puntas finales $y$ de módulo $\le K_1\sqrt d$. Las puntas internas del par son estrictas sin condición de separación mínima. Para $d'=d/A^m$, $m$ suficientemente grande, la ley del tramo hasta $d'$ está dominada en probabilidad por $K$ veces la de dos movimientos de Dyson empezados en $x$, más un error arbitrario uniforme en eventos.

En efecto la transición de Dyson en el cono de dos puntos ordenados, escribiendo $g(x)=x_1-x_2$ y $p^0_s$ para la transición gaussiana libre de las dos coordenadas, es
$$
          p_s^D(x,y)=p_s^0(x,y)
                 \big(1-e^{-g(x)g(y)/(2s)}\big)\frac{g(y)}{g(x)}.
$$
Se obtiene por reflexión y transformación armónica por la brecha, usando la identificación detallada en [traslaciones §1](../transiciones/trasladar.md) y cambiando a varianza dos. Sus puentes son los puentes ordenados. El cociente de densidades hasta $d'$ con valor $v$ es $p_{d-d'}^D(v,y)/p_d^D(x,y)$. Los factores de brechas y de orden dan un cociente acotado por
$$
                C\frac d{d-d'}(1+g(x)g(y)/d)\le K .
$$
Se usó $1-e^{-a}\asymp a/(1+a)$ en el denominador y $\le a$ en el numerador. El cociente gaussiano es a lo sumo
$$
               C\exp(C K_1 |v-x|/\sqrt d)
$$
al desarrollar el cuadrado, pues $d'\le d/2$. La variable $|v-x|/\sqrt{d'}$ tiene cola subgaussiana uniforme bajo Dyson, por la representación matricial y la cota de perturbación de autovalores por la norma de la matriz añadida. Equivalentemente se puede usar la fórmula anterior aprovechando el factor de orden cuando $g(x)$ es chico. Eligiendo $m$ grande en función de los grados, para $|v-x|\le C_p A^{C_2}\sqrt{d'}$ el cociente gaussiano es acotado, y en el resto su integral con el factor $K$ es un error arbitrario. Esto prueba la dominación. La misma prueba sin factores de orden sirve para puentes libres respecto de movimientos libres, reanclados por separado en sus puntos iniciales.

## 3. Dos tipos de contribución por pareja

Consideremos en $[0,d]$ dos pares independientes de puentes con datos de extremos fijos, desplazamientos de cada línea $\le K_1\sqrt d$. Para cada par se utiliza uno de estos tipos. Denotamos por $\xi_i$ los incrementos de sus líneas desde el inicio, numerando desde arriba.

* **Una línea de un par próximo.** Se condiciona por orden y eventualmente por un piso continuo propio. La brecha inicial cumple $g\le K_1 h$. El proceso observado es $Z(u)=\xi_1(u)$.
* **Dos líneas en serie.** Se usan puentes libres independientes y
$$
       Z(u)=\sup_{0\le v\le u}\big(\xi_2(v)+\xi_1(u)-\xi_1(v)\big).
$$

Para $h>0$, con $Z,Z'$ las dos contribuciones,
$$
             \mathbb P\big\{\sup_{0\le u\le d}[Z(u)+Z'(u)]\le h\big\}
                                  \le K h^4/d^2+C_p r^p .
 \tag{ParYSerie}
$$
Basta $h<\sqrt d$. En el primer tipo, por monotonía al condicionar en el otro par podemos retirar el piso. Usamos la dominación de §2 simultáneamente en el tramo hasta $d'=d/A^m$. En el segundo tipo, el movimiento con el máximo sobre los instantes de cambio de fila es en ley la línea superior de dos movimientos de Dyson empezados juntos en cero, por la transformación de [DOV, §2.3](https://arxiv.org/pdf/1812.00309#page=14) en la versión justificada en [traslaciones §1](../transiciones/trasladar.md) para origen común. Obtenemos así dos pares independientes de Dyson de brechas iniciales a lo sumo $K_1 h$.

Si $h\ge\sqrt{d'}$ basta la cota trivial con un factor $K$ ajustado. En el otro caso las cuatro puntas finales a tiempo $d'$ están en radio $K_2\sqrt{d'}$ tras el centrado de las líneas superiores en cero, salvo error arbitrario por la cola matricial. Condicionando en las puntas se usa (CuatroPuentes) y se paga $K h^4/(d')^2$. Para iniciar una pareja junta basta aproximar matricialmente por inicios $0,-\epsilon$, aumentando el techo en $2\epsilon$ por la cota uniforme de autovalores y haciendo $\epsilon\downarrow0$. Los factores $A^m$ y los factores polinómicos de §2 se absorben en $K$, aumentando el orden de las colas antes de multiplicarlas. Esto último es inmediato en el rango $A\le1/r$, que basta para (ParYSerie) cuando $h\ge r\sqrt d$. Para $A$ mayor se puede hacer toda la prueba con colas $C_p A^{-C_3}r^p$ para cualquier $C_3$, ya que los costos gaussianos a umbral $C_p A^{C_2}$ permiten los dos factores. Así la estimación vale también sin esa restricción.
