# Revisión independiente del acoplamiento por cuantiles diádicos

**13 de diciembre de 2026. Dictamen favorable a [71, (1)–(5)](71_acoplamiento_diadico.md).** Verifiqué las dos colas de las leyes discretas, el redondeo de ambos cuantiles, la construcción conjunta y el fallo simultáneo. Para (1) y (4) el mismo acoplamiento y la misma constante sirven para toda potencia de excepción. Para (5) interviene además el costo de exigir visitas de [44, (4a)](44_base_de_la_induccion.md), con constante que puede depender de la potencia pedida. No encontré un paso inválido. Revisé [71] con prefijo SHA-256 d1cb1f67ba51b7ac.

## 1. Parámetro pequeño y estimación local en la zona central

Escribo $\Lambda=\log(2+\ell)$ y uso $F^{-1}(p)=\min\{j:F(j)\ge p\}$ para $0<p<1$. Para $n=0$ ambos cuantiles son cero. Si $0<n\le\Lambda^{10}$, se tiene $|\mu+\sigma z|\le\Lambda^{10}+\Lambda^6$ para $|z|\le\Lambda$. La binomial está entre cero y $n$. Para Poisson, con $C=4$,
$$
 \Pr(X\ge C\Lambda^{10})
 \le \exp(-(C-e+1)\Lambda^{10})
 <\phi(\Lambda+1)
 \le 1-\Phi(\Lambda).
$$
La desigualdad estricta vale para $\ell$ grande y la última se obtiene integrando de $\Lambda$ a $\Lambda+1$. Así todos los cuantiles necesarios son menores que $C\Lambda^{10}$, también si ese número es entero. El extremo negativo de $z$ queda cubierto por la no negatividad de la cuenta.

Para $n>\Lambda^{10}$, $\sigma\ge\Lambda^5/2$. En ambas leyes el parámetro $v$ de la expansión de Stirling de [71, §2] vale $x_j/\sqrt n$. Si $|x_j|\le5\Lambda$, entonces $|v|\le5\Lambda^{-4}$. Así $j\asymp n$ y en la binomial también $n-j\asymp n$, con error logarítmico de Stirling $O(1/n)$. Los exponentes que quedan después de separar los prefactores son
$$
 \begin{aligned}
 -n((1+v)\log(1+v)-v)
   &=-x_j^2/2+O(\Lambda^3/\sqrt n),\\
 -\tfrac n2\big((1+v)\log(1+v)+(1-v)\log(1-v)\big)
   &=-x_j^2/2+O(\Lambda^4/n).
 \end{aligned}
$$
Los cocientes de los prefactores frente a $(\sqrt{2\pi}\,\sigma)^{-1}$ son $(1+v)^{-1/2}$ y $(1-v^2)^{-1/2}$ respectivamente. Al exponenciar, el error relativo frente a $\phi(x_j)/\sigma$ es $O(\Lambda^3/\sigma)=O(\Lambda^{-2})$. La cuenta incluye el caso binomial de $n$ impar.

## 2. Control de la cola pequeña y paso al cuantil

Con $\theta=\pm5\Lambda/\sigma$, en las dos leyes la cota exponencial para la cola correspondiente a distancia $5\Lambda\sigma$ de la media tiene logaritmo a lo sumo
$$
 -25\Lambda^2+\tfrac12\sigma^2\theta^2+O(n|\theta|^3)
 =-\tfrac{25}{2}\Lambda^2+O(\Lambda^3/\sigma)
 \le-10\Lambda^2 .
$$
Usé las generadoras centradas de [71, §2], incluyendo el factor $1/2$ en el argumento de $\cosh$ para la binomial. La suma de masas gaussianas de la malla fuera de $[-5\Lambda,5\Lambda]$ también es $O(e^{-10\Lambda^2})$, por las dos integrales de cola más a lo sumo dos rectángulos de altura $\phi(5\Lambda)$ y base $1/\sigma$. Para $|x_k|\le2\Lambda$ se cumple uniformemente
$$
 \frac{\sigma e^{-10\Lambda^2}}{\phi(x_k)}
 \le \sqrt{2\pi}\,\ell^{P'/2} e^{-8\Lambda^2}=o(1).
$$
Aquí se usa que $P'$ está fijo antes de tomar $\ell$ grande.

Sea $a=1/\sigma$. Extendiendo sólo la malla gaussiana a todos los enteros, las sumas de Riemann dan
$$
 \begin{array}{ll}
 0\le a\sum_{j\le k}\phi(x_j)-\Phi(x_k)\le a\phi(x_k),
       &x_k\le0,\\
 0\le 1-\Phi(x_k)-a\sum_{j>k}\phi(x_j)\le a\phi(x_k),
       &x_k>0.
 \end{array}
$$
En la segunda fila se excluye $k$ para comparar con $1-F(k)$. En ambas filas la integral de la cola elegida dividida por $\phi(x_k)$ es $\int_0^\infty e^{-|x_k|t-t^2/2}\,dt\le\sqrt{\pi/2}$. Multiplicando la suma de la semirrecta correspondiente por el error relativo de §1, y agregando los errores de malla y truncación, resulta [71, (3)]. En particular el error absoluto conserva el factor $\phi(x_k)$ hasta los dos extremos del rango.

Con $D=C_2\Lambda^3$ y $k_\pm=\lfloor\mu+\sigma z\pm D\rfloor$ se tiene
$$
 D\le\sigma(z-x_{k_-})<D+1,\qquad
 D-1<\sigma(x_{k_+}-z)\le D .
$$
Para $|z|\le\Lambda$ esto sitúa ambos extremos en $[-2\Lambda,2\Lambda]$ una vez fijado $C_2$. En ese intervalo menor de $x_{k_-}$ a $x_{k_+}$ la oscilación de $\log\phi$ es a lo sumo $2\Lambda(2D+1)/\sigma=O(C_2/\Lambda)$. Para $\ell$ grande el máximo de la densidad allí es a lo sumo el doble del mínimo. Cada incremento normal desde $z$ hasta el extremo respectivo, en valor absoluto, es al menos $(D-1)\min\phi/\sigma$. Con $C_2>4(C_1+1)$ esto supera el error de (3) en ambos extremos. Queda
$$
 F(k_-)<\Phi(z)<F(k_+),\qquad
 k_-+1\le F^{-1}(\Phi(z))\le k_+ .
$$
Se obtiene error $\le D$ en este régimen y, junto con §1, [71, (2)]. El argumento no perdió uniformidad en los valores de $z$ próximos a un salto del cuantil.

## 3. Ley del árbol y evento simultáneo

Para una ventana de longitud $T$ se puede elegir $m=\lceil\log_2\max(1,T)\rceil$, incluido $m=0$. La normal que determina la cuenta y el incremento totales es distinta de la que divide la raíz si $m>0$. Condicionalmente a todos los datos de niveles anteriores, la nueva normal estándar del nodo $I$ es independiente de ellos y su imagen por $\Phi$ es uniforme. La cuenta se reparte por la ley binomial de parámetros $N_I,1/2$, aun si $N_I=0$. Al repartir una Poisson de media $l$ se obtienen en las dos mitades cuentas independientes de ley Poisson de media $l/2$. Para el movimiento, los incrementos $(B_I\pm\sqrt l\,Z_I)/2$ son gaussianos centrados de varianza $l/2$ y covarianza cero bajo la ley sin condicionar. Por inducción hay independencia de las cuentas a cada nivel y también de los incrementos brownianos a ese nivel, dentro de cada familia.

Los puntos uniformes dados los totales y los puentes independientes dados los incrementos completan las leyes continuas. Para fijar el origen de un movimiento bilateral se pueden extender los incrementos por ambos lados con incrementos independientes y restar en toda la trayectoria el valor en el tiempo físico cero. Las parejas de procesos de filas diferentes son independientes. Se permite que las dos componentes de una misma pareja sean dependientes. Si los relojes ya están dados, la misma ley conjunta se puede realizar con auxiliares independientes. Para cada cuantil que produjo el valor $j$, se toma un uniforme en $(F(j-1),F(j))$ con la distribución $F$ correspondiente al nodo y luego se aplica $\Phi^{-1}$. Por el reparto condicional de las cuentas, estos uniformes resultan independientes y uniformes en $(0,1)$ al reconstruir por niveles.

Hay $O(\ell^{2P})$ nodos en total. Para una cuenta marginal Poisson de media $l\ge1$ tomemos $\theta=\min(1,\Lambda/\sqrt l)$. Se tiene $l(e^{\pm\theta}-1\mp\theta)\le l\theta^2\le\Lambda^2$ y $\theta(\sqrt l\,\Lambda+\Lambda^2)\ge\Lambda^2$. Luego
$$
 \Pr\{|N_I-l|>C(\sqrt l\,\Lambda+\Lambda^2)\}
 \le 2e^{-(C-1)\Lambda^2}.
$$
Con $C$ fijo mayor que uno se obtiene $|\sqrt{N_I}-\sqrt l|\le C'\Lambda$ en el acierto. Si $l\ge\Lambda^2$ basta dividir por $\sqrt l$ y si $l<\Lambda^2$ ambas raíces son $O(\Lambda)$. Todas las cuentas son $\le\ell^{P+3}$ para $\ell$ grande. Las pruebas $|Z|\le\Lambda$ de las normales y las de oscilación browniana $\le C''\Lambda$ en las unidades tienen fallo $O(e^{-c\Lambda^2})$ por cola normal y reflexión. La unión cuesta en total
$$
 C_P\ell^{2P}e^{-c\Lambda^2}=O_{A,P}(\ell^{-A})
$$
para cada $A>0$ con el mismo evento. Se usan las marginales para esta unión. El paso al cuantil de parámetro aleatorio $N_I$ es determinista sobre el evento porque (2) vale para **todos** los parámetros y valores de la normal en esos rangos.

## 4. Errores del árbol, puntas y franjas

Si $\varepsilon_I=N_{I_-}-N_I/2-\sqrt{N_I} Z_I/2$, resulta
$$
 E_{I_-}=\tfrac12 E_I+\varepsilon_I+(\sqrt{N_I}-\sqrt l)Z_I/2,
 \qquad E_{I_+}=E_I-E_{I_-},
$$
con $E_I=N_I-l-B_I$. Así $|E_{I_\pm}|\le |E_I|/2+C\Lambda^{10}+C'\Lambda^2$. El error inicial es $O(\Lambda^{10})$, y por la serie geométrica también lo es el de cada nodo. El factor $\Lambda$ adicional de (1) procede de la descomposición de cada prefijo entero en a lo sumo $m+1$ nodos. En una unidad parcial las cuentas son $O(\Lambda^2)$, la oscilación browniana es $O(\Lambda)$ y el término de duración es $\le1$. Esto controla los dos límites de cada prefijo. Por resta se obtienen todas las convenciones de puntas para $u<v$. Para $u=v$ el intervalo vacío da cero y el singleton cerrado se obtiene por diferencia de los dos límites en $u$. Así (1) vale también para intervalos escogidos después de observar los procesos.

En una banda sin coincidencias de marcas entre filas, para cada partición con cortes no decrecientes se pueden tomar todas las marcas de los intervalos cerrados respectivos, también cuando algún intervalo es un punto. Las marcas quedan en orden temporal estricto. Recíprocamente, dada una cadena libre se puede cortar después de cada fila en el último tiempo recogido hasta esa fila, usando $u$ si el prefijo está vacío y $v$ en la última punta. La suma de las cuentas así obtenida domina el peso de la cadena. Esto identifica el máximo sobre particiones con el libre de [44, §2]. Sumar (1) en las filas de cualquier partición y maximizar da (4) simultáneamente sin pagar por el número de cortes.

Para $1\le d\le\ell^{1/20}$ y $c\ell d\le v-u\le C\ell d$ se intersecta con el evento de [44, (4a)]. El costo en crudo es $\le C_Pd\Lambda^{11}+C_A d^2\Lambda$ y se divide por $s_d(\lambda)=\sqrt{\lambda}\,d^{1/3}$ con $\lambda\asymp\ell$. Se obtienen las dos potencias de $d$ de (5). En el acierto la viabilidad hace inactivo el piso. En el fallo, con piso de magnitud $\ell^D$, un mayorante del error absoluto crudo en todas las franjas es
$$
 \ell^D+N_{\rm total}+\ell^P+\sum_i\operatorname{osc}(B_i).
$$
La cuenta total en la ventana original tiene media $\le\ell^{2P}$ y cada oscilación en la ventana tiene norma de orden $2p$ a lo sumo $C_p\ell^{P/2}$. Por tanto, para $1\le p<\infty$ fijo, la norma de orden $2p$ del mayorante es polinómica y la contribución a la norma de orden $p$ en el fallo se reduce por un factor $O_{A,p}(\ell^{-A/(2p)})$. Se elige $A$ según $p,P,D$. Así queda la versión con piso en momentos. La afirmación concierne a la ventana determinista fijada en [71, §1] y a todas sus subventanas.
