# Revisión independiente del costo de visitar todas las filas

**13 de diciembre de 2026. Dictamen favorable a [90, (1)–(5)](90_costo_de_visitar_todas_las_filas.md)**, versión de prefijo SHA-256 5230d53e3dc2. Usé el enunciado de [89, (1)](89_omision_en_una_ventana_competitiva.md), versión a8358a52e459. Verifiqué la geometría para bloques internos y ambos extremos, el umbral con las desigualdades en los sentidos necesarios, las clases de candidatos, la reparación y el paso a la forma. No encontré una implicación inválida.

La cota es para una caja determinista, uniforme en sus parámetros en el rango indicado. El máximo de omisiones se toma sobre **todas** las cadenas óptimas libres en los mismos relojes. Las hipótesis probabilísticas empleadas para seleccionar ventanas se imponen en un único evento de alta probabilidad. En el cálculo del ganador se estima una probabilidad sin ese condicionamiento.

En §§1–4 reviso el argumento de [90]. Separo dos aportes adicionales. En §5 obtengo una prueba de la cota de forma que evita la comparación de leyes de [67, (1)] y permite localizar la geometría en $C_A\log\ell$ filas con estimaciones de Poisson. En §6 verifico que el término de borde no puede bajarse de orden $\ell^{-1/2}$, ya en dos filas.

## 1. Restricciones a subintervalos internos

Escribo $T=m\ell$. Casi seguramente hay una lista finita de marcas con tiempos distintos en toda la caja. El valor $L$, el número $N$ y los eventos de existencia de testigos se leen por orden, etiquetas y tiempos de esa lista. Aun si la lista es vacía se puede tomar la cadena vacía y $N=m$. La excepción de huecos cubre ese caso.

Para una cadena de valor $L$ se fijan cortes
$$
  0=t_0\le t_1\le\cdots\le t_m=T,
$$
con las marcas elegidas de cada fila $r$ en $[t_{r-1},t_r]$. Se pueden repetir cortes para filas omitidas. En dos bandas contiguas de filas con los tiempos heredados, cualquier marca admisible de la primera precede a cualquiera de la segunda, si existen, porque el orden no estricto que dan los cortes sólo podría ser igualdad por simultaneidad. Por tanto **para cualquier elección compatible**, la restricción a $r+1,\ldots,r+d$ es óptima libre en $[t_r,t_{r+d}]$ y esas filas. Una sustitución mejor se concatenaría con el prefijo y el sufijo. La observación cubre $t_r=t_{r+d}$, con posibilidad de una sola marca en ese tiempo.

En [44, (6a)–(6b)](44_base_de_la_induccion.md) las bandas cortas llegan hasta $m_b=\lfloor\ell^{1/20}\rfloor$, incluida la altura uno. La cota superior permite $v=0$ y toda duración en la ventana. La inferior se usa en un intervalo entero estrictamente interior, con pendiente por ejemplo en $[\ell/8,5\ell]$ para $\ell$ grande si la inicial está en $[\ell/4,4\ell]$. El redondeo cambia $v+2\sqrt{dv}$ en $O(1+\sqrt d)$ y queda absorbido, como en [61, §2](61_bordes_logaritmicos.md). Así la inferior vale incluso a puntas abiertas y la superior a puntas cerradas.

Para $d>m_b$, los $\lceil d/m_b\rceil$ trozos equilibrados tienen alturas $d_l\in[m_b/3,m_b]$. Con sus duraciones heredadas $v_l$, la tangente común se suma exactamente y $x=\sum_l(d_l/d)x_l$ para $x_l=v_l/(d_l\theta)$. La función $x\mapsto x+1-2\sqrt x$ es convexa hasta el cero. Para la inferior los $v_l$ proporcionales permiten concatenar visitas en los interiores y suman exactamente las formas. En ambos casos
$$
 \sum_l d_l^{1/3}\le C d\,m_b^{-2/3}
                         \le C' d\ell^{-1/30}.
$$
Así resulta (2). La ventana de tiempos de longitud $\le\ell^{\nu+1}$ y todas las filas son de tamaño polinómico. Las cotas simultáneas de los trozos se aplican antes de elegir extremos, particiones o la pendiente de la tangente.

Para la etapa de altura $j$ y duración $j\theta$ se particiona en el bloque elegido de altura $i\ge j/4$ y sus dos complementos, manteniendo sólo las alturas positivas. Por optimalidad y la cota inferior del todo, aplicada a la misma caja, al restar las tangentes se obtiene
$$
 c i\sqrt\theta\big(\sqrt{\theta_i/\theta}-1\big)^2
 \le C_A\sqrt\ell\left(j e(j)+\sum_l d_l e(d_l)\right)
 \le 4 C_A\sqrt\ell\, j e(j).
$$
Se ha usado la monotonía de $d e(d)$ y se han descartado pérdidas de signo favorable. Puesto que $\sqrt{\ell/\theta}\le2$, esto prueba (3) sin requerir comparabilidad previa de $\theta_i$.

Sea $d\ge M_0$ el bloque deseado. En una etapa $j>4d$, si un subintervalo escapa de los dos bloques extremos de longitud $q=\lceil3j/4\rceil$, debe empezar a más tardar en $j-q$ y terminar a partir de $q+1$, luego tiene al menos $2q-j+2>j/2$ filas. Por ello alguno lo contiene. En este rango $q\le7j/8$ para $\ell$ grande y el último paso de $d\le j\le4d$ a $d$ también cumple la condición $i\ge j/4$. La suma de los $j^{-1/3}$ de la lista es $\le C d^{-1/3}$ y su longitud es $\le C_\nu\Lambda$. Para $C_1>3C_A/2$ y positivo, con $C_A$ el exponente de $e$, la suma de las cotas en (3) es $o(1)$ uniformemente en $d\ge M_0$. En efecto el término restante es $O_\nu(\Lambda^{1+C_A/2}\ell^{-1/60})$. En cada paso válido
$$
  |\log(\theta_i/\theta)|\le 4|\sqrt{\theta_i/\theta}-1|
$$
una vez que el lado derecho de (3) es $\le1/2$. Las sumas parciales quedan por debajo de $\log 2$ para $\ell$ grande. Por inducción todas las pendientes quedan en $[\ell/2,2\ell]$, dentro del rango de la etapa siguiente. No hay que unir fallos adicionales sobre listas de cortes.

## 2. Ventana de tres intervalos y dos extremos de la caja

Podemos añadir al acierto que todo intervalo **abierto** de longitud $\ell/2$ en cada fila de la caja contiene una marca. Basta encerrar un intervalo de origen entero y longitud $\ell/2-2$ en cada uno y usar el vacío de Poisson. El fallo es menor que toda potencia inversa por el número polinómico de pruebas. Tampoco hay marcas en las divisiones deterministas de tiempo casi seguramente.

En un óptimo no puede haber una separación temporal $>\ell/2$ entre marcas elegidas sucesivas. Una marca interior en la fila anterior se intercalaría sin romper el orden. Si la primera marca se demora o la última llega demasiado temprano, se agrega una en la fila de la primera o la última, respectivamente. La cadena vacía tampoco es óptima en el acierto. Por tanto los dos huecos exteriores también son $\le\ell/2$.

Para $2\le l\le m-1$ el intervalo central es $[(l-1)\ell,l\ell]$ y la ventana ampliada es $W_l=[(l-2)\ell,(l+1)\ell]$. Si en el central llega la segunda marca de un salto de al menos dos etiquetas, la primera está en $W_l$. Para las etiquetas extremas $a<b$ del óptimo en $W_l$, los cortes $t_a,t_{b-1}$ están entre las dos marcas extremas de la ventana, en orden. En particular las $b-a-1$ filas internas tienen duración total a lo sumo $3\ell$, incluso las que no aportan marcas. Si $b-a-1\ge M_0$ esto contradice §1 porque $M_0>6$ para $\ell$ grande. Resulta $b-a+1\le M_0+1$, y si $a=b$ la cota es inmediata.

Para las omisiones de los extremos detallo cómo acotar grupos completos, sin pagar por salto.

* Sea $b_0$ la etiqueta de la última marca elegida en $[0,\ell]$. Las filas $1,\ldots,b_0-1$ tienen corte derecho a más tardar en $\ell$, por lo que su número es $< M_0$. Ahí caben todas las omisiones iniciales y todos los saltos con llegada en el primer intervalo.
* Sea $a_1$ la etiqueta de la primera marca elegida en $[T-2\ell,T]$ para $m\ge2$. Las filas $a_1+1,\ldots,m$ tienen corte izquierdo $\ge T-2\ell$ y por tanto su número es $<M_0$. En un salto con llegada en el último intervalo la marca anterior ocurre después de $T-2\ell$ porque la separación es $\le\ell/2$. Las omisiones de esos saltos y todas las finales quedan en este segundo grupo.

Los grupos existen por las cotas de los huecos exteriores y se permite que se solapen para cajas pequeñas. En el texto basta el caso $m\ge2M_0$.

## 3. Umbral y cuenta de ganadores

Fijado $l$ y un intervalo de **cardinalidad** $n=b-a+1$ con $I=[a,b]$, la suma $Y_I=P_a+X_I+S_b$ es realizable. El prefijo termina en una etiqueta $\le a$ y el sufijo comienza en una $\ge b$, si no son vacíos. La cadena interior puede no utilizar las etiquetas extremas. Los tiempos separan las partes incluso si una fila se usa en dos o tres partes. Para $l=2$ el prefijo tiene duración cero y para $l=m-1$ la tiene el sufijo, sin marcas en esas puntas. Si $m=3$ se dan las dos situaciones a la vez.

Si un testigo de salto en el intervalo central determina extremos $a,b$ en $W_l$, su peso está acotado por esa misma suma. Como $Y_I\le L$, hay igualdad en las tres contribuciones. En particular la parte interior es óptima para $X_I$, las dos marcas siguen siendo consecutivas en ella y la segunda llega en el tercio central. Así se cumple $\mathcal A_I$ en el sentido **existencial** de [89, §1]. Ninguna condición de exactitud de las etiquetas extremas de un óptimo de $X_I$ se agrega al aplicar [89].

En la clase de longitud $n$ y residuo de $a$ módulo $n$, dos inicios distintos difieren al menos en $n$. Condiciono únicamente en los relojes exteriores a $I\times W_l$. Cada $Y_{I'}$ con $I'\ne I$ en la clase es medible en ese exterior. Vale también para $P_a,S_b$, aunque se compartan filas fuera del intervalo de tiempo. La ley dentro de $I\times W_l$ sigue siendo la de Poisson independiente de tasa uno en $n$ filas y duración $3\ell$. Por $M_0+2\le\Lambda^{C_0}$ para $C_0$ fijo suficientemente grande según $C_1$, [89, (1)] se aplica al umbral $B_I$ en el exterior, incluyendo $-\infty$ para clase unitaria. Las constantes son uniformes en el umbral.

Para un candidato ganador se necesita $X_I\ge B_I$, con igualdad admitida. Al lado derecho de [89, (1)] se obtiene en cambio $X_I>B_I$. En una realización común
$$
 \sum_{I\ \text{de la clase}}\mathbf1_{\{X_I>B_I\}}
 =\sum_{I\ \text{de la clase}}
             \mathbf1_{\{Y_I>\max_{I'\ne I}Y_{I'}\}}\le1 .
$$
Las igualdades entre máximos de una clase no producen multiplicidad en este lado de la estimación. Para sumar hay que haber promediado en el exterior propio de cada candidato. No se afirma que sean simultáneamente independientes los distintos umbrales. El número de candidatos por clase es $\le m$, lo que da (4). En este cálculo tampoco se fijan la geometría, una cadena elegida, los ganadores ni las cotas de los huecos.

## 4. Del conteo a las dos medias y a la forma

Sea $\mathcal G$ el acierto de §§1–2 más el de la reparación de abajo. Para cada $l$ interior, $Z_l$ indica que existe **algún** óptimo global con salto de al menos dos etiquetas y llegada en ese intervalo. Para una cadena fija, las filas omitidas entre pares consecutivos son grupos disjuntos por monotonía de etiquetas. Todos los de un mismo intervalo interior caben en las $M_0+2$ filas de §2 para esa cadena. No hace falta que dos cadenas distintas usen la misma banda. Determinísticamente, para $m\ge2M_0$,
$$
 N\mathbf1_{\mathcal G}\le 2M_0+(M_0+2)\sum_{l=2}^{m-1}\mathbf1_{\mathcal G} Z_l .
$$
Como hay a lo sumo $\sum_{n\le M_0+2}n=O(M_0^2)$ clases, (4) da
$$
 \mathbb E[N\mathbf1_{\mathcal G}]\le C M_0+C M_0^3m
                \big(\Lambda^C/\ell+C_Dm\ell^{-D}\big).
$$
Vale tomar $D>2\nu+2$. En el fallo basta $N\le m$. Para $m<2M_0$ basta la misma cota determinista incluso en el acierto.

Para $m\ge M_0$ se toman $\lfloor m/M_0\rfloor$ bloques y se añade el resto al último. Todos tienen alturas entre $M_0$ y $2M_0$. Para $m<M_0$ se toma toda la caja. Se usa en ellos [44, (4a)], ya que $2M_0\le m_b$ eventualmente y las duraciones por fila en los tiempos heredados son comparables a $\ell$. En el bloque único pequeño la pendiente es exactamente $\ell$. [44, (4a)] es simultánea en los extremos cerrados, por lo que vale en esos cortes elegidos con las marcas. Cada bloque que necesita reparación contiene al menos una omisión distinta y los otros conservan su parte de la trayectoria. El argumento de concatenación de §1 se aplica tras todos los reemplazos. Por tanto en $\mathcal G$,
$$
               0\le L-V\le C_A M_0^2\Lambda\,N .
$$
En $\mathcal G^c$, $L-V$ está entre cero y la cuenta de todas las marcas, de segundo momento $m^2\ell+(m^2\ell)^2$. Cauchy–Schwarz da costo $O_A(\ell^{2\nu+1-A/2})$. Por ejemplo se puede fijar $A>4\nu+6$ antes de elegir $C_1$ y las constantes de [89]. Esto demuestra (1).

Para OSBD la ley de las puntas deterministas permite usar $[0,T)$ o $[0,T]$ indistintamente casi seguramente. Por [59, §2](59_transferencia_osbd.md) toda visita completa es realizable desde la semilla y el plano sólo usa cadenas admisibles para el libre, lo cual da
$$
      0\le L-\max(0,h_G(T,m))\le L-V
$$
para todo perfil entre semilla y plano. Se mantiene la desigualdad tras elegir el perfil de modo medible con los relojes. La variable $N$ sigue contando las omisiones de los óptimos del libre.

El signo en (5) se deduce de $V\le L$ y los límites en media de [56, (2)](56_forma_de_visitas.md) y [67, (2)](67_defecto_medio.md) a pendiente fija. En el signo superior de [90] se elige grado $\nu=4$ y $m=\lfloor\ell^4\rfloor$. En [67, (1)] se usa sólo el término de duración $m\ell$ con $\lambda=\ell$. El error por fila es $O_\gamma(\ell^{1/2-\gamma}m^{-2/3})=O_\gamma(\ell^{-13/6-\gamma})$. Como $m^{-1}+\ell^{-1}\le C\ell^{-1}$, esto prueba (5) en el alcance indicado.

---

## 5. Otra prueba de la cota de forma, sin la comparación de leyes

El insumo de forma que usaré para el libre es sólo [67, §2], que se deduce de la construcción estacionaria en las filas. Para las visitas uso [56, §§1–3]. Las estimaciones siguientes son para el libre en tiempos deterministas.

### 5.1. Concavidad temporal

Sea $\mu_d(v)=\mathbb E L_d(0,v)$ para $v\ge0$. Para $1\le i\le d$ sea $H_i$ el libre en las primeras $i$ filas hasta el tiempo actual, y $D_i=H_{i+1}-H_i$ para $1\le i<d$. Al aparecer una marca en la fila $i$, cada $H_j$ con $j\ge i$ pasa a $\max(H_j,H_i+1)$ con el valor anterior de $H_i$. Sólo aumentan los de la meseta de $H_i$ desde $i$ hacia la derecha. Por tanto en los $D$ se suma uno en $i-1$ si existe y se resta uno en la primera coordenada positiva de $i,\ldots,d-1$ si existe.

La actualización de los $D$ preserva el orden coordenado. Si dos vectores ordenados no tienen la misma primera coordenada positiva en la cola, el mayor resta antes y allí el menor tenía cero. La resta posterior del menor, si ocurre, también conserva el orden. Partiendo de cero, los vectores de diferencias crecen estocásticamente con el tiempo, por comparación con el estado a tiempo $h\ge0$ y acoplando los relojes de un intervalo posterior de longitud $v$.

La tasa de aumento de $H_d$ es
$$
             r(D)=\sum_{i=1}^d\mathbf1_{\{D_i=\cdots=D_{d-1}=0\}},
$$
con el último indicador igual a uno. Es decreciente en $D$. Por la compensación de las marcas, $\mu_d(v)=\int_0^v\mathbb E r(D(s))\,ds$. El integrando es no creciente por la comparación precedente. Por tanto $\mu_d$ es cóncava y vale cero en el origen. Para $d=1$ es la identidad.

### 5.2. Concentración alrededor de la media

Para todo $\theta\in\mathbb R$,
$$
       \log\mathbb E e^{\theta L_d(0,v)}
                        \le (e^\theta-1)\mu_d(v).                \tag{A}
$$
Una demostración finita usa $p$ posiciones independientes, cada una vacía con probabilidad $1-dv/p$ y en otro caso con letra uniforme en $1,\ldots,d$, para $p\ge\max(1,dv)$. Sea $F$ la longitud de la mayor subsecuencia no decreciente de letras no vacías. Si $F_i$ es el valor al omitir la posición $i$, entonces $F-F_i\in\{0,1\}$ y $\sum_i(F-F_i)\le F$, pues las posiciones cuya retirada reduce el máximo pertenecen a cualquier subsecuencia óptima.

Para $Z>0$ escribo $\operatorname{Ent}(Z)=\mathbb E Z\log Z-(\mathbb E Z)\log(\mathbb E Z)$ y $\operatorname{Ent}_i$ análogamente integrando sólo la posición $i$. Por independencia,
$$
             \operatorname{Ent}(Z)
                     \le \sum_i\mathbb E\operatorname{Ent}_i(Z).
$$
En efecto la diferencia de entropías al revelar una posición más en la martingala de medias condicionales es $\mathbb E\operatorname{Ent}_i(\mathbb E_{>i} Z)$, donde $\mathbb E_{>i}$ integra las posiciones posteriores. Se acota por $\mathbb E\operatorname{Ent}_i(Z)$ por la convexidad conjunta de $u\log(u/w)-u+w$ aplicada con $u=Z$, $w=\mathbb E_i Z$. Sumando se obtiene la desigualdad.

Con $Z=e^{\theta F}$ se mayora la entropía de la posición $i$ sustituyendo $w=\mathbb E_i Z$ por $e^{\theta F_i}$ en la expresión anterior, pues $w=\mathbb E_i Z$ minimiza su media en esa posición. Por la propiedad de las diferencias,
$$
 \operatorname{Ent}(Z)
   \le(\theta-1+e^{-\theta})\mathbb E\!\left[Z\sum_i(F-F_i)\right]
   \le(\theta-1+e^{-\theta})\mathbb E[ZF].
$$
Para $K(\theta)=\log\mathbb E e^{\theta F}$ queda
$(1-e^{-\theta})K'(\theta)\le K(\theta)$. Por derivación el cociente $K(\theta)/(e^\theta-1)$ es no creciente a cada lado de cero y tiene límite $\mathbb E F$ allí. Al multiplicar por el denominador, que cambia de signo, queda la cota de (A) en ambos lados. Al aumentar $p$, la cuenta no vacía pasa a Poisson de media $dv$ y las etiquetas en su orden son independientes uniformes dada la cuenta, como las de las marcas de las $d$ filas. La cuenta domina $F$ y tiene momentos exponenciales uniformes en $p$ de todo orden fijo. Se puede pasar al límite y resulta (A).

### 5.3. Error finito del libre sólo por división en bloques

Escribamos $a(\ell)=\ell+2\sqrt\ell$. Para todo $m\ge1$, $\ell\ge1$ y $T=m\ell$,
$$
   0\le m a(\ell)-\mu_m(T)\le C\sqrt{T\log(2+T)}.               \tag{B}
$$
La primera desigualdad vale incluso para $\ell>0$. Basta concatenar $q$ bloques de $m$ filas de duración $T$ y pasar $q\to\infty$ por [67, (2)].

Para el otro sentido, cortamos un óptimo libre en $qm$ filas y duración $qT$ al pasar de cada bloque al siguiente. Redondeamos por abajo sus cortes temporales, dando
$$
  0=n_0\le n_1\le\cdots\le n_q=\lfloor qT\rfloor .
$$
Para cada lista determinista se usan en los bloques los libres $X_i$ en $[n_{i-1},n_i+1]$. Aunque estos tiempos se solapen, las filas son disjuntas y las variables de la lista son independientes. El libre total está acotado por el máximo sobre las listas de $\sum_i X_i$. Por concavidad temporal,
$$
 \sum_i\mathbb E X_i\le q\mu_m(T+1)
        \le q(1+1/T)\mu_m(T)\le q(\mu_m(T)+3),
$$
ya que $\mu_m(T)\le m a(\ell)\le3T$. El número de listas es
$\binom{\lfloor qT\rfloor+q-1}{q-1}\le [e(T+1)]^q$, por mayoración con el coeficiente para $\lfloor qT\rfloor+q$ y $q$. De (A) y la suma de exponenciales sobre estas listas, para $0<\theta\le1$,
$$
 \frac{\mu_{qm}(qT)}q
 \le\frac{\log(e(T+1))}{\theta}
              +\frac{e^\theta-1}{\theta}\,(\mu_m(T)+3).
$$
Elegir $\theta=\sqrt{\log(2+T)/(2T)}$ y pasar $q\to\infty$ a $m,\ell$ fijos por [67, (2)] prueba (B). No se ha condicionado en los cortes de la trayectoria.

### 5.4. Uso en la geometría de [90]

En una ventana polinómica fija de tiempos y filas, por (A) para $|\theta|\le1$ la probabilidad de que
$$
        |L_d-\mu_d(v)|>C_A(\sqrt{\mu_d(v)\Lambda}+\Lambda)
$$
en alguna banda y algún par de puntas enteras es $O_A(\ell^{-A})$. En efecto el logaritmo de la generadora centrada está acotado por $C\mu_d(v)\theta^2$ y basta usar los dos signos con $|\theta|=\min(1,\sqrt{\Lambda/\mu_d(v)})$ y aumentar la constante para la unión. El caso $\mu_d(v)=0$ es determinista.

Por la primera desigualdad de (B) con pendiente $v/d>0$, $\mu_d(v)\le v+2\sqrt{dv}\le2v+d$. Redondear hacia afuera da, para toda duración real $v\ge0$, la cota superior por $v+2\sqrt{dv}$ más
$$
                 C_A\big(\sqrt{(v+d)\Lambda}+\Lambda\big).
$$
El costo de redondear la forma es $O(1+\sqrt d)$. Para $v/d\in[\ell/4,4\ell]$, (B) y redondeo estrictamente interior dan la inferior por $v+2\sqrt{dv}-C_A\sqrt{d\ell\Lambda}$, también para el libre a puntas abiertas. Aquí $\log(2+v)\le C_\nu\Lambda$.

En la cota superior volvemos a la notación de [90, (2)] para la pendiente $\theta$ y la razón $x=v/(d\theta)$. Se tiene
$$
 v+2\sqrt{dv}
 =v(1+\theta^{-1/2})+d\sqrt\theta
                         -d\sqrt\theta(\sqrt x-1)^2 .
$$
El término $C_A\sqrt{v\Lambda}$ está acotado por $C_A\sqrt{d\theta\Lambda}(1+|\sqrt x-1|)$. El que lleva el valor absoluto se absorbe con la mitad de la pérdida cuadrática y $C'_A\sqrt\theta\,\Lambda$. En consecuencia se puede usar la superior (2) y la inferior **para el libre** con
$$
                    e(d)=\sqrt{\Lambda/d}+\Lambda/d .
$$
La prueba de §1 sólo necesita esa inferior en el libre para una banda heredada óptima. Se mantiene la monotonía de $d e(d)$ y la suma de errores de raíces desde $m$ hasta $d$ queda acotada por $C_A((\Lambda/d)^{1/4}+(\Lambda/d)^{1/2})$. Basta tomar $M_0=\lceil C'_A\Lambda\rceil$ con $C'_A$ grande para que la suma sea menor que $1/10$. La comparación de leyes de los ganadores usa ahora [89, (1)] con $C_0=2$ para $\ell$ grande. La reparación final sólo necesita [44, (4a)], cuya prueba es por huecos y conteos de Poisson. Esta vía basta para (1) de [90] sin las estimaciones brownianas de la base.

### 5.5. Paso a la forma de visitas

Por [56, (1)], si $T_m$ es la duración hasta completar las primeras visitas y $T=m\ell$,
$$
 \frac{\mathbb E V}{m}
 \le g\!\left(\ell+\frac{\mathbb E(T_m-T)_+}m\right).
$$
En efecto $\max(T,T_m)$ es admisible para esa pendiente y da al menos $V$ en cada realización. Como $T_m$ es suma de $m$ exponenciales estándar independientes, $\mathbb E(T_m-T)_+\le2^{m+1}e^{-T/2}$. Por concavidad y $0\le g(\ell)\le a(\ell)$, la diferencia entre $g(\ell+r)$ y $g(\ell)$ para $\ell\ge4,r\ge0$ es a lo sumo $r(g(\ell)-g(2))/(\ell-2)\le6r$. Por tanto, para $\ell$ grande,
$$
  0\le v(\ell)\le
       \frac{\mathbb E(L-V)}m+
       C\sqrt{\frac{\ell\log(2+m\ell)}m}+C e^{-c m\ell}.
$$
Con $m=\lfloor\ell^4\rfloor$ el término de raíz es $O(\ell^{-3/2}\sqrt{\Lambda})=o(\ell^{-1})$. Esto da [90, (5)] con el mismo grado cuatro, usando (1), [56] y sólo la parte estacionaria de [67].

## 6. Necesidad de un término de borde en las dos medias

Para $m=2$, $T=2\ell$, escribo $D(t)$ para la cuenta de la primera fila hasta $t$ menos la de la segunda. Dado el número total $r$ de marcas, en sus tiempos $D$ es una caminata simple simétrica de $r$ pasos. Considérese el evento $E$ en que $r\ge1$ y la caminata es estrictamente negativa en todos sus pasos. En $E$ tomar todas las marcas de la segunda fila es óptimo para el libre. Toda cadena que use la primera recoge como máximo el total de la segunda más $D(s)$, con $s$ la última marca elegida de la primera. Esto da $N\ge1$ y $L-V\ge1$, incluso si las visitas completas resultan inviables, porque la primera marca es de la segunda fila.

Para $r\ge1$,
$$
   \Pr(E\mid r)=2^{-r}\binom{r-1}{\lfloor(r-1)/2\rfloor}
                                       \ge c r^{-1/2}.
$$
Se fija el primer paso negativo y en los $r-1$ restantes se exige no superar el nivel de partida. Al reflejar hasta el primer paso que alcanza uno, para cada extremo no positivo se resta de la cuenta sin restricción la de caminos con extremo dos unidades más abajo. La suma telescópica da el coeficiente central y la cota se sigue de Stirling. Como $r$ tiene ley de Poisson de media $4\ell$, su probabilidad de estar en $[2\ell,6\ell]$ tiende a uno. En particular
$$
              \min\{\mathbb E(L-V),\mathbb E N\}
                                     \ge c'\ell^{-1/2}.
$$
Esto descarta en (1) una cota sólo por $C\Lambda^C m/\ell$ si se conservan las alturas pequeñas. No da una cota inferior para el defecto de la forma.
