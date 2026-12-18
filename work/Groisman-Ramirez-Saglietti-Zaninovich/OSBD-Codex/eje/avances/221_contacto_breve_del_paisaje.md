# Contactos breves en un empate de cuatro consultas al paisaje

**14 de diciembre de 2026.** Se obtiene una cota de potencia por celda temporal para la probabilidad de que las curvas exteriores de un empate se toquen sin compartir un segmento largo. Se usa como insumo una estimación para el paisaje límite del tomo VIII de la línea superior. Toda la prueba se desarrolla en el continuo.

## 1. Cuatro consultas

Sea $0<q<1/2$, $d=q^3$, $1+\log(1/q)\le A\le1/q$. Escribimos $K$ para cantidades de la forma $C A^C$ que pueden cambiar en cada uso. Tomemos $A^{-1}\le t\le A$, dos posiciones $-A\le a<b\le A$ y dos entradas semicontinuas superiores $f,g$ a tiempo cero, cada una con máximo finito alcanzado y con todos los puntos de valor finito en $[-A,A]$. Fuera del soporte se admite $-\infty$. Se dan antes de consultar el paisaje en $[0,t]$. Para $i=f,g$ y $y=a,b$ sean
$$
           M_{i,y}=\sup_x(i(x)+\mathcal L(x,0;y,t)).
$$
El evento a estimar exige que cada una de las cuatro consultas tenga una única curva óptima, incluyendo la elección de origen. Sean $p$ la de $g,a$ y $w$ la de $f,b$. Exigimos
$$
       M_{g,a}+M_{f,b}=M_{g,b}+M_{f,a}.
$$
Fijemos $0<\lambda\le t/2$ con $\lambda^{-1}\le A$. Uniformemente en los datos,
$$
 \Pr\left\{\begin{array}{l}
      \text{se cumplen unicidad y empate como arriba},\\
      p,w\text{ se encuentran en }[\lambda,t-\lambda],\\
      \text{no coinciden en ningún intervalo de longitud }d
             \end{array}\right\}
              \le C A^C q^2 .                                   \tag{1}
$$
No se exige separación mínima de los datos en espacio ni del valor de las dos entradas. Pueden usarse datos aleatorios independientes por condicionamiento. Se admite en toda la afirmación ampliar los radios y las duraciones o sus inversos hasta cualquier potencia prefijada de $A$, modificando $C$. En particular basta que $\lambda^{-1}$ sea polinómico en $A$. Las consultas con más de un óptimo no se incluyen en el evento al que se da la cota.

## 2. Dos cortes alrededor de un encuentro

Si hay dos encuentros, las dos curvas coinciden entre ellos. En efecto se intercambian los tramos comprendidos entre esas posiciones comunes. La aditividad de la acción y la optimalidad de cada tramo implican de nuevo optimalidad en ambas consultas y se usa su unicidad. Asimismo al intercambiar los dos sufijos en cualquier encuentro se obtienen los óptimos de $g,b$ y $f,a$. Se conserva la suma de los valores y coincide con la suma de los dos nuevos máximos. Se usan aquí [188, §2] y la caracterización por particiones de [183].

En lo que sigue se puede suponer que $10d<\lambda$ y que $K q^2<1/4$ para las cotas polinómicas fijas que se van indicando. En el complemento (1) es trivial tras aumentar la potencia. Tomemos $u$ de encuentro en el intervalo indicado y $j$ tal que $jd\le u<(j+1)d$. Sean
$$
             L=(j-2)d,\qquad R=(j+3)d .
$$
Entonces $p(L)\ne w(L)$ y $p(R)\ne w(R)$. A esos tiempos escribimos
$$
 F(v)=\sup_x\{f(x)+\mathcal L(x,0;v,L)\},\quad
 G(v)=\sup_x\{g(x)+\mathcal L(x,0;v,L)\},\quad
 B_y(v)=\mathcal L(v,R;y,t).
$$
Se cumple
$$
 \begin{split}
        (F-G)(p(L))&\ne (F-G)(w(L)),\\
        (B_b-B_a)(p(R))&\ne(B_b-B_a)(w(R)).                     \tag{2}
 \end{split}
$$
Para la primera desigualdad supongamos igualdad y mantengamos los sufijos de $p,w$ desde $L$. Intercambiamos las entradas dando a cada sufijo el prefijo óptimo para su nuevo dato. No se cambia la suma y por el empate se alcanzan los dos máximos interiores. En particular la curva óptima de $g,b$ pasaría por $w(L)$ además de tener que pasar por $p(L)$ por el intercambio en $u$. Es imposible. Para la segunda igualdad supuesta se mantienen los prefijos hasta $R$ y se cambian las puntas finales, optimizando los sufijos. El óptimo de $g,b$ pasaría por $p(R)$ pero el intercambio en $u$ lo obliga a pasar por $w(R)$. Queda demostrado (2).

## 3. Una celda espacial y un máximo

Con fallo $O(q^{10})$ se cumplen simultáneamente las cotas siguientes con $K$ polinómicos, para todos los tiempos de la lista y las curvas consideradas.

1. Las posiciones están en $[-K,K]$ y a distancia temporal $\le 5d$ tienen desplazamiento $\le K q^2$.
2. Con $P(v;v')=\mathcal L(v,L;v',R)$ se tiene $P(v;v')\le Kq$ y $P(v;v)\ge-Kq$ en el radio de posiciones ampliado en tres.
3. En ese radio, $B_b$ tiene oscilación de módulo $\le Kq$ a distancias $\le K_1 q^2$ para cualquier $K_1$ polinómico prefijado.

En efecto exigimos que la variable en [183, (2)] sea $\le C A$, con $C$ suficientemente grande por su cola. En [183, (3)] con déficit cero, la izquierda domina $4|w-l|^2/t$ para una posición intermedia $w$ e interpolante $l$. La derecha es $\le K(1+\log(2+|w|))^{2/3}$, lo que da radio polinómico. El argumento de [183, (5)–(6)] tiene ahora pendiente inicial $\le K$, y las diferencias de punto medio a paso $h$ se acotan por $K h^{2/3}\log^{1/3}(K/h)$ ajustando $K\ge 2t$. La suma en las escalas hasta $5d$ y por encima da 1, absorbiendo $\log(1/q)$ en $A$. La misma cota parabólica para la duración $5d$ da 2.

Para 3 se puede trabajar en cada corte fijo con la cota espacial de [87, §6, párrafo anterior a (11)] para el residuo parabólico. En la malla diádica de paso $2^{-m}$, $m\ge0$, se acotan todos los incrementos adyacentes de ese residuo en el radio de trabajo ampliado en dos por $C 2^{-m/2}(A+m)$, salvo fallo $O(q^{10})$ tras unir las $K q^{-3}$ posibilidades de corte y $O(K2^m)$ pares a nivel $m$ y sumar en $m$. En efecto la cola de cada prueba es a lo sumo $C'\exp(-c'C^2(A+m)^2)$ por la cota espacial a tiempos iguales. Sumando desde el paso diádico comparable con $K_1 q^2$, usando continuidad y $K_1\ge1$ por ampliación, se obtiene 3 para el residuo. La parábola tiene derivada polinómicamente acotada en ese radio porque $t-R\ge\lambda/2$.

Por 1 las cuatro posiciones de (2) caben en un intervalo $I=[z,z+K_1q^2]$ de una lista determinista de $K q^{-2}$ posibilidades, eligiendo $K_1$ suficientemente grande y usando paso de media longitud. Sea $E(v)=\mathcal L(-A,0;v,L)$, con el extremo izquierdo ampliado si se ampliaron los soportes. Por (2), alguna de $F-E,G-E$ es no constante en $I$, y también $B_b-B_a$. Para **cada** $J=F,G$ se cumple además
$$
       \sup_I (J+B_b)\ge\sup_{[z-1,z+1]}(J+B_b)-K q .             \tag{3}
$$
En efecto la curva hacia $b$ para esa entrada pasa por puntos del intervalo tanto en $L$ como en $R$. Para $G$ esto se deduce del intercambio en $u$. Las cotas 2 y 3 dan como mayorante del máximo $M_{i,b}$ la izquierda de (3) más $Kq$. A su vez para cada $v\in[z-1,z+1]$ se puede cruzar diagonalmente el tramo central en $v$, logrando $J(v)+B_b(v)-Kq$ como mínimo.

## 4. Aplicación del contacto doble y revisión de dependencias

Usamos (ContactoDoble) del tomo VIII de la línea de densidad fija, `../avances/objetivo_2/manuscrito_saltos.md`, cap. 175 §§1–3, SHA-256 abreviado `9566b0e75bf78ac0`. Para cada $j,z$ determinista usamos las hojas de $[0,L]$ y $[R,t]$, independientes, la segunda traspuesta como en ese enunciado. La transposición sin signo usa [Dauvergne y Virág, prop. 14.1](https://arxiv.org/pdf/2104.08210#page=108). La primera entrada es $f$ o $g$ con referencia en el extremo izquierdo y la segunda es la puntual de $b$ con referencia en $a$. Las dos entradas de cada prueba se sitúan a la derecha, en sentido amplio, de sus respectivas referencias. Las duraciones, sus inversas, los soportes, las referencias, el centro y las constantes de (3) y de longitud son polinómicos en $A$. En (ContactoDoble) el parámetro pequeño es $q$. No se condiciona en un encuentro, en un corte elegido ni en los controles de §3. Para cada opción, la probabilidad de las dos no constancias y (3) es $\le K q^7$. La unión sobre $2K q^{-3} K q^{-2}$ opciones y el fallo previo prueban (1). Las únicas uniones de posibilidades no deterministas se hicieron cubriéndolas con las dos listas deterministas. La unicidad y los encuentros se pueden leer en las curvas en el evento de unicidad mediante proyecciones analíticas con probabilidades completadas y la caracterización por particiones. Para datos fijados, cada máximo es medible por continuidad uniforme del núcleo en el compacto. Se proyecta la existencia de dos curvas óptimas distintas para excluir la no unicidad, y por separado la existencia de las cuatro curvas con las demás propiedades. Se usan predicados borelianos en el espacio de curvas continuas, pues una familia numerable densa de particiones basta y la entrada es semicontinua superior.

El argumento tiene como antecedente el cap. 177 §§3–5 de esa fuente. La igualdad exacta de la suma en el paisaje permite hacer los dos intercambios enteramente allí. Para el insumo 175, los caps. 173–174 y la comparación en 177 constan dictámenes independientes favorables en `../avances/objetivo_2/saltos/revision.md`, `c6c8b8635ce08111`, §§4–5 y 14, consulta del 14 de diciembre. En la cadena de 175 se usan el cap. 137 de `../avances/objetivo_2/manuscrito_transiciones.md`, `a0da8684f2b35614`, y los caps. 147–149 de `../avances/objetivo_2/manuscrito_campo.md`, `ea8937ae2dd7e102`, con los controles de `transiciones/revision.md` (`db08b4504da6a6e4`, §§5 y 11) y `campo/revision.md` (`548dcfc40482d334`, §§1 y 13) bajo el mismo directorio. Se usan de allí resultados sobre hojas de Airy, horizontes y líneas brownianas ordenadas, sustituyendo la localización en el cap. 147 §3 como se detalla a continuación. El cap. 175 combina un costo de orden $K q^3$ visto hacia la izquierda con un costo condicional de orden $K q^4$ mediante dos tiempos de primer aumento. La estimación (1) depende del lema de paisaje 175 como resultado de ese manuscrito.

## 5. Sustitución de la localización en el cap. 147

En la revisión se señaló que (TechoRecta) y (CajaAiry) del cap. 118, usados en el cap. 147 §3, se obtienen allí pasando desde OSBD a densidad fija. Para cortar esa dependencia, volvamos a duración uno por escala del paisaje. Con los datos y los destinos en $[-K_0,K_0]$ en esas unidades, se requiere que los dos perfiles de horizonte de derivas $\pm D$ tengan orígenes exteriores a ese intervalo en las dos salidas extremas indicadas en 147. Por marginalidad del horizonte y [215, (2)] en duración uno, el origen de signo positivo en la salida izquierda $y$ tiene ley
$$
                         y+D/2+\mathcal Z
$$
y para el otro en la salida derecha se cambia el signo de $D$. Esa fórmula sólo usa las invariancias de la hoja y el perfil browniano independiente. La unicidad para la lista fija es [214, §4], cuya prueba en el límite usa estacionariedad del horizonte y el incremento gaussiano en un hueco.

En la definición de $\mathcal Z$ se maximiza un browniano bilateral de varianza dos más $\mathcal L(x,0;0,1)$. Para $u\ge1$ exigimos que la variable en [183, (2)] sea $\le u$ y que el módulo del browniano sea $\le C u(1+|x|^{3/4})$ para todo $x$. La segunda excepción cuesta $C e^{-c_0 u^2}$ por reflexión en $[-1,1]$ y en los intervalos de radios $2^j$, sumando los costos $C\exp(-c_0 u^2 2^{j/2})$. Para $|x|\ge u$ con $u$ grande el valor es estrictamente menor que el de cero por el término $-x^2$. Así $\Pr(|\mathcal Z|\ge u)\le C e^{-c_0 u^{3/2}}$. Eligiendo $D=C_p(A+K_0)$ suficientemente grande obtenemos los dos orígenes exigidos salvo costo $O(q^p)$, sin independencia entre ellos. La desigualdad cuadrangular se obtiene cruzando geodésicas continuas e intercambiando sus sufijos en el contacto por [183] y [188]. Con esos orígenes y esa desigualdad se sigue la comparación de incrementos del cap. 147 §3. En §2 de ese capítulo la referencia a [30, §2] concierne a reversibilidad browniana, independiente del contacto de esta nota.

Con esta sustitución no se invoca (CU), la aproximación del reloj a densidad fija ni un resultado de coalescencia del eje. No se requiere pasar un límite en $c$.
