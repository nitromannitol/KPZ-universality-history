# Comparación antes del límite · IV. Una transición completa en ventanas crecientes

De [III](finito_barreras.md) pasamos a una versión cuantitativa de (Transición) de 72. Damos primero una cota que será suficiente para unir los campos. No empleamos resultados sobre la ley del límite de OSBD. Para una entrada singular, la comparación que se hace con gran precisión en los rectángulos es entre **leyes condicionadas a cajas de entrada**. Volver de esos condicionamientos a la entrada buscada se paga una vez por perfil completo.

## 1. Convención y conclusión

Usamos $A=A_{0,1}$ y $R=R_{0,1}$ de III, fase y precio deterministas, con las mismas uniformidades. Un tamaño polinómico en $l\ge2$ estará acotado por $C l^b$ para constantes fijas. En esta nota un error de probabilidad será arbitrariamente pequeño en potencias de $l$ si
$$
 \text{para cada }j>0\text{ existen }a,l_0,C_j
 \quad\text{tales que}\quad
      \mathbb P(\text{fallo})\le C_j l^{-j}
              \quad(l\ge l_0,\ T\ge \exp(l^a)).
 \tag{Escala-log}
$$
Se permite aumentar $a$ según $j$ y todos los exponentes fijos de tamaños y precisiones. También se admitirán errores de este tipo en media. A diferencia de I ahora se permite exigir un tiempo exponencial en una potencia fija de $l$. En las aplicaciones $l$ será una potencia pequeña de $\log T$. Se fijan siempre los órdenes de los errores antes de elegir la potencia.

Sea $D\ge1$. Sea $f$ determinista, activa en un subconjunto no vacío de $[-D,D]$, con $|f|\le D$ allí y $f=-\infty$ fuera. Permitimos espigas, curvas en un intervalo, datos con saltos y restricciones a conjuntos de celdas. Para cada $P$ se define $Pf(y)=\sup_x(f(x)+P(x;y))$. Si el dato es aleatorio su uso requerirá la medibilidad de las operaciones, como se especifica al final.

**Comparación de una transición.** Existen $c_0,c_1,C>0$ tales que, para $0<\epsilon\le 1/2$ y
$$
 u\ge C(D^2+\log(1/\epsilon)),\qquad
 Du^3\epsilon^{-2}\le c_0\log T,                    \tag{Tamaño}
$$
hay un acoplamiento de las leyes ordinarias de los dos núcleos en que, salvo probabilidad $\le Ce^{-c_1u}$, hay acceso en todo $[-D,D]^2$ y
$$
      \sup_{|y|\le D}|Af(y)-Rf(y)|\le\epsilon .
      \tag{Una}
$$
Se trata de una sola entrada, que se fija antes del acoplamiento. No se pide regularidad espacial de $f$ ni que se alcancen los supremos. La misma comparación permite usar $A^+$ localmente en el evento de acceso y la interpolación de 61 a tiempos 0 y 1. La prueba usa [la estimación de semilla](semilla_tasa.md) sólo por (Ventana), (Retorno) y (Rectángulo), sin la densidad de Tracy y Widom. En particular descarga la hipótesis (CI) de [la comparación por intercambio](../lecturas/intercambio_cuantitativo.md).

## 2. Reducción de la entrada

Aumentando $C$ en (Tamaño) se cumplen $D\le\sqrt u/4$ y
$$
 u_0\le u\le\sqrt{\log T},\qquad
 b(\Delta)\le c_2\epsilon,\qquad
 \Delta\le h=\frac{c_3\epsilon^2}u\le 1,
 \quad b(h)\le 2\sqrt{c_3}\epsilon ,
$$
para cualesquiera constantes pequeñas $c_2,c_3$ que fijaremos, con $\Delta,b$ de (Ventana). Las constantes de (Ventana) se usan para $a_0=1$.


Partimos $[-D,D]$ en intervalos de longitud $\le h$, usando $\lceil 2D/h\rceil$ piezas. De cada pieza activa tomamos un solo punto activo con altura a distancia $\le\epsilon/32$ del supremo de esa pieza. Obtenemos una lista $f_0$ de
$$
   1\le m\le C_{c_3} Du\epsilon^{-2}
$$
espigas. Por (Ventana), eligiendo $c_3$ pequeño se tiene, en la ley de cada $P=A,R$ y en el suceso de esa estimación,
$$
 0\le Pf-Pf_0\le\epsilon/16,\qquad
 \operatorname{osc}_{h}(Pf)\le\epsilon/32
               \quad\text{en }[-D,D].
$$
En la segunda expresión se comparan cualesquiera dos salidas a distancia $\le h$. El núcleo de $A$ es escalonado con partición determinista finita en esa caja, así que basta conocer los supremos de $f$ sobre las celdas **reales** que representa cada fila. El de $R$ es continuo, por lo que puede tomarse el supremo sobre el cierre de la gráfica de los pares activos posición y altura. Esto da medibilidad e incluso continuidad de $Rf$. Para la versión interpolada de $A$ las discrepancias en los vértices vecinos cuestan $\le C b(\Delta)$ en el mismo suceso. El tamaño de paso es inferior a $\Delta$ para $T$ grande.

## 3. Acoplar antes de retirar el condicionamiento

Para la lista $f_0$ usamos la caja $E$ de (Retorno) en cada una de las dos leyes, sorteando los núcleos independientemente de las entradas condicionadas. Denotemos por $V_P$ las salidas de esas entradas. Sobre la malla de extremos de las piezas anteriores leemos los $q\le C_{c_3} Du\epsilon^{-2}$ valores de $V_P$ en las dos leyes. Se tiene simultáneamente
$$
 \left\|V_P-Pf_0\right\|_{[-D,D]}\le\epsilon/32,\qquad
 \left\|V_P\right\|_{[-D,D]}\le C_4u
$$
junto con (Ventana), salvo costo $\le C(1+mu)e^{-du}$, usando (Retorno) y eligiendo $c_2$ pequeño. Las constantes $c_2,c_3$ ya quedan fijas.


Codificamos los vectores leídos en cajas semiabiertas de lado $\le\epsilon/4$ dentro de un cubo de radio $2C_4u$ con margen. El número de cajas es $\le(C_5u/\epsilon)^q$. Para cada caja se usa inclusión y exclusión a costo $2^q$ en (Rectángulo). Los umbrales son admisibles por (Tamaño), aumentando $u_0$. La suma de las diferencias de masas en valor absoluto no excede
$$
 C T^{-\zeta}\exp\left(Cmu^2+q\log(C_6u/\epsilon)\right)
 \le C T^{-\zeta}\exp\left(C_7 Du^3\epsilon^{-2}\right)
 \le C T^{-\zeta/2},
$$
pues $\log(u/\epsilon)\le C u$, eligiendo $c_0$ pequeño.

En cada caja emparejamos el mínimo de las masas mediante el producto de las dos leyes restringidas y normalizadas de sus muestras completas, usando ese mínimo como peso. Completamos con el producto normalizado de lo que resta. El costo de no compartir caja está acotado por la suma anterior y la masa fuera del cubo en una de las leyes. Las marginales son las leyes originales de las muestras de núcleo y entrada condicionada. Así, se puede exigir (Ventana) y (Retorno) en cada una al costo marginal, una sola vez. El total es $\le Ce^{-c_1u}$, absorbiendo $1+mu$ por la primera desigualdad de (Tamaño) con constante grande.

Cuando se comparte caja y valen esos sucesos, en cada nodo el error entre $Af$ y $Rf$ es a lo sumo $\epsilon/4+2(\epsilon/32+\epsilon/16)$. Se agregan $2\epsilon/32$ por la extensión a la ventana. Queda margen para la versión con interpolación. Se obtiene (Una) al proyectar el acoplamiento sobre las coordenadas de los núcleos. No se acoplaron las leyes de $Af$ y $Rf$ comparando directamente las probabilidades de sus cajas, lo que habría multiplicado la excepción de (Retorno) por el número de cajas.


## 4. Uso condicional y cambio de unidades

Sea $D\le C l^b$ con $b\ge0$ fijo y tomemos $\epsilon=l^{-j'}$ para $j'>0$ fijo. En (Tamaño) basta $u=l^{2b+1}$ y $T\ge\exp(l^a)$ con $a>7b+3+2j'$ para $l$ suficientemente grande. Así para dos leyes de salida, y un test en norma uniforme de módulo y constante Lipschitz $\le C l^{b'}$, la diferencia de medias es a lo sumo
$$
 C l^{b'}\big(l^{-j'}+2C e^{-c_1 u}\big).
$$
Basta para (Escala-log) eligiendo $j'>b'+j$. En muestras con inaccesibilidad se admite cualquier rellenado medible real en el cálculo de ese test. Están incluidas las lecturas en listas de destinos, las composiciones por máximos restringidos de salidas más costos exteriores acotados y los recortes de alturas por intervalos. Las listas de valores llevan la norma máxima.

Si los datos $f$, las restricciones y el test son medibles en un exterior independiente, se fija ese exterior y se usa la desigualdad de medias, sin escoger acoplamientos medibles. Se integra la diferencia condicional en valor absoluto. Se restringe primero a exteriores que satisfagan las cotas polinómicas requeridas. Para lo demás se usa la cota de los tests. Para los usos con intervalos cerrados, funciones continuas por piezas, saltos deterministas o en extremos conocidos del exterior y valores asignados allí, la medibilidad de las restricciones y supremos se obtiene incluyendo extremos, cortes de malla y conjuntos numerables densos en las piezas abiertas. También vale para listas aleatorias de espigas dadas las posiciones y alturas. La ley del exterior usado para fijar los datos no debe incorporar los sucesos (Ventana) de la losa objeto de comparación.


A duración $d=t-s\in[l^{-b''},1]$ se usa el horizonte $S=Td$. Se trasladan las filas por $-\lfloor\theta+cTs\rfloor$, dejando la fase fraccionaria, y se divide la altura por $d^{1/3}$. Las variables espaciales se dividen por $d^{2/3}$ y la entrada pasa a $d^{-1/3}f(d^{2/3}\cdot)$. Las fórmulas de las filas y del numerador son exactas. En la referencia rige el mismo cambio de escala. Tras aumentar los exponentes de tamaño y precisión sigue siendo suficiente una condición como (Escala-log) porque $l^{-b''}\exp(l^{a+1})\ge\exp(l^a)$ a $l$ grande. Esta aplicación sólo se refiere al núcleo crudo de la sublosa. No se necesita una interpolación en cada tramo para formar la composición exacta.

