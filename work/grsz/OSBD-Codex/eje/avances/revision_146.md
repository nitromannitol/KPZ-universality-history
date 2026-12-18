# Revisión independiente de [146] · Cuatro letras

**Dictamen favorable.** Revisé [la versión 80ce21a106255e82](146_funcion_armonica_de_cuatro_letras.md). No encuentro una implicación inválida en (1)–(7). El retorno de (3) alcanza el semieje infinito. (5) es una comparación en error absoluto para funciones acotadas que conserva el indicador del orden privado. (7) se refiere sólo al prefijo de longitud $\sqrt\lambda$. Para la ley de referencia basta la definición de [145, (4)](145_reduccion_a_dos_pares_ordenados.md), sin invocar su conclusión sobre la forma física.

## 1. Transiciones y normalización

Sin saltos simultáneos, $X\otimes Y$ aumenta en cada salto de $Y$. Al saltar $X$, aumenta exactamente si su valor anterior igualaba al de $X$. Esto da los tres arrastres de §1. Los conjuntos de ternas perdidas en (1) son, respectivamente, las caras $u=a$, $v=b$ y $w=c$. Si $a=b$, perder $u=a$ al bajar la segunda coordenada ya está incluido en perder $v=b$. Si $b=c$, perder $v=b$ al bajar la tercera ya está incluido en perder $w=c$. Esto cubre el empate triple. Si la bajada mata, la cara correspondiente abarca todo el conjunto. En particular en $(0,0,0)$ sólo sobrevive $P$, con $H_q[1]=2+2q$ y probabilidad transformada uno.

Rehice la suma de pérdidas con tasas $1,1,\mu$. Es
$$
 \sum_{v=a}^b q^v(c-v+1)+q^bf_b+\mu+
 \sum_{v=0}^{b-1}q^v m_{v+1}.
$$
Insertando la identidad telescópica de §1 se obtiene la ganancia multiplicada por $\mu$, también para $\mu=1$ y para $b=0$. En cada longitud fija la suma de los pesos de las palabras transformadas es uno por iteración y los cocientes se cancelan salvo el inicial y el final. Así se conserva el reloj superpuesto de tasa $2+2\mu$ con sus tiempos y se obtiene (2) en toda ventana. Las probabilidades se asignan por letra aunque coincidan los estados de llegada.

## 2. RSK y retorno perpetuo

El libre de $Q,N_1,N_2,P$ menos la cuenta de $P$ es el máximo de $T_2-P$ sobre prefijos. La inversión de ambos órdenes preserva el libre y lleva la cuenta de $P$ a la longitud del primer nivel. Sólo se usa la inversión de [70, §2](70_bordes_orden_exacto.md). La cota de esa nota para dos o tres letras no se extrapola.

Fijada la forma final, de las seis longitudes inferiores hay tres primeras en $[x_1-l,x_1]$ y las demás están en $[x_4,x_1]$. Cada símbolo aparece entre $x_4$ y $x_1$ veces. Por [69, §2, (4)](69_bordes_colas_superiores.md) se suma una sola Vandermonde por tableau de inserción y la escalera aporta $t^{-6}$. El logaritmo del cambio de tasa es a lo sumo $2(\mu-1)(z_1-t)$, por $P+Q\le2z_1$. Así se obtiene la mayorante impresa aun para $z_1<t$. La Vandermonde, las tres longitudes libres y $(1+c)^2$ aportan grados $6,3,2$ en $\sqrt t(1+R)$, usando $l\le\sqrt t$. El exponente neto es $-1/2$. La generatriz centrada en $\pm4/\sqrt t$ es uniformemente acotada para $t\ge1$. Esto prueba (4) bajo la ley libre indicada.

Desde un estado vivo $x$ en $t$ y para $k=d+1$, se mata el proceso trasladado al primer cruce de $a<k$. Su peso armónico en todo horizonte finito tiene media libre $H_q(x-k\mathbf1)$ si $a\ge k$. En la comparación de pesos se reducen las tres cotas superiores de la suma, conservando $q^v$ para cada terna retenida. La pérdida es a lo sumo $3k(c+1)^2$, incluso con numerador cero si $a<k$, pues entonces hay a lo sumo $k$ valores de $u$. La minoración de supervivencia vale para cada horizonte con el mismo lado derecho. Se pasa al infinito por continuidad decreciente, sin requerir integrabilidad uniforme de la densidad futura. Al promediar en $t$ se cancela $H_q(x)$ y sólo se necesita (4) en ese instante. Como $l\log\mu\le1$, el denominador inicial absorbe $(l+1)^3$. La condición $(\mu-1)\sqrt t\le1$ no se requiere en tiempos posteriores.

## 3. Las dos comparaciones de leyes

En [12, §3](12_reinsercion.md) la densidad del par usa la brecha más uno. En (5) ambas integrales quedan sobre $E_l\cap\mathcal O$ con pesos $c+1-l$ y $(1-q)^2 H_q$. Para $l\ge1$ una primera letra $Q$ puede dejar viva la terna violando $\mathcal O$. La distinción es efectiva.

En (6) la primera suma normalizada vale $2D$ y la cola normalizada es $q^{a+1}[1+(a+1)(1-q)]$. El máximo del error de los dos tramos interiores con penalización $-s/D$ cuesta a lo sumo $C(K+K^2 D)$. Cambiando la potencia logarítmica queda $c-a\le KD$, de donde $(1+c)e^{-c_0 a/D}\le C(K+1)D$. El término $l$ cabe en el mismo error. Por reflexión la probabilidad de que la brecha libre no baje de $-l$ es la masa terminal en $[-l,l+1]$. El átomo máximo se acota condicionando por $Q(U)$. Por tanto el precio integrado es
$$
 K D(1+l)U^{-1/2}\le K\lambda^{-9}.
$$
En la excepción ambos pesos sobre la intersección están acotados por $1+c$. Cauchy–Schwarz permite absorberla en $\lambda^{-8}$.

En (7) las dos leyes tienen el mismo soporte de supervivencia. En el evento de cuentas típicas el cociente armónico terminal e inicial aporta al logaritmo a lo sumo $(c+l)\log\mu$. Sumado al logaritmo libre cuesta $K\sqrt W/D+O(W/D^2)$, de orden $K\lambda^{-1/4}$. La excepción sigue siendo de potencia arbitraria en ambas leyes por la mayorante cúbica del peso. Conviene explicitar que $K$ admite cambios de potencia logarítmica, como en [145, §1].

**Control finito complementario.** Comprobé la identidad de armonicidad coeficiente a coeficiente en $q$ tras multiplicar por $q$ para los 1330 estados $0\le a\le b\le c\le18$. En las 21845 palabras de longitud hasta siete verifiqué el máximo de prefijos por inserción de la palabra invertida con alfabeto invertido y la multiplicidad de los 2101 tableaux obtenidos. Estos controles sólo buscan contraejemplos finitos.
