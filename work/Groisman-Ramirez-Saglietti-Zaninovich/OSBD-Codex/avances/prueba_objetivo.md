# Primera discrepancia de OSBD a densidad fija

**13 de diciembre de 2026 · Demostración bajo (CU) · Versión de lectura**

Para cada compacto interior $K$ existen $C_K,c_K,\delta_K>0$ tales que en el acoplamiento ordinario por los mismos relojes
$$
    \boxed{\displaystyle
      \sup_{\rho\in K}\mathbb P\{J_\delta(\rho)>n\}
               \le C_K e^{-c_K n\delta^2}
              \qquad (n\ge1,\ 0<\delta\le\delta_K).}
$$
Se obtiene primero $C_K/(n\delta^2)$, que ya prueba [I] (Objetivo). La cota exponencial y el control del segundo momento de la brecha temporal bajo Palm por eventos se deducen al final. La hipótesis (CU) permanece como supuesto. La identificación de la distribución límite de la altura es un problema adicional.

### Idea de la demostración

Al mover una marca de prueba a través de los relojes vecinos, la covarianza de la actividad con una suma espacial se expresa mediante una integral positiva. Sólo contribuyen aristas donde dos caminos futuros tienen una ventaja estricta al conectar los extremos en orden. En una primera etapa, dos inserciones consecutivas hacen crecer un máximo de lado. Se pueden contar los niveles que atraviesa ese máximo, lo que da todas las potencias de distancia mayores que dos.

La segunda etapa controla cuánto tiempo puede estar una de esas aristas cerca de ambos máximos. Se fija el certificado de un camino óptimo hacia la arista y se distinguen las cajas que visita. Un rival que pasa mucho tiempo fuera de ellas se controla aumentando la intensidad sólo en el exterior. Para un rival disjunto que se queda en ellas, la asociación de Poisson permite comparar con un camino en una banda prefijada. Si ninguno de los máximos crece, el orden de los encuentros obliga a que exista uno de esos dos rivales. La cuenta de niveles elimina entonces la pérdida logarítmica de la primera etapa.

### Recorrido

Se conservan los números y rótulos de las notas de trabajo para facilitar su cotejo. La [prueba principal](objetivo.md) se reproduce en los §§79–84. Los lemas intercalados conservan la numeración local de su archivo de origen. Las [revisiones y los intentos descartados](revision.md) se registran por separado.

1. [Convenciones y estimación de orígenes](#origenes). Se usa la regla que elige el menor antepasado en los empates.
2. [Identidad positiva](#identidad) y [control del extremo inicial](#resto). La versión cuantitativa permite un corte temporal polinómico.
3. [Primera estimación mediante dos marcas](#primera). Los §§79–80 dan $p=11/4$, suficiente para estudiar la banda angosta. El [§83](#arranque) proporciona un arranque que prescinde de [G] (Pol).
4. [Control relativo de sucesos raros](#relativo) y [orden de encuentros](#encuentros). Estos son los lemas auxiliares para el paso crítico.
5. [Estimación uniforme y regreso a la distancia](#uniforme). Los §§81–82 demuestran (AristaCercana), (ActividadAcotada) y (ObjetivoCU).
6. [Corrientes y segundo momento bajo Palm](#corrientes). El §84 cierra la estimación planteada al comenzar por la representación temporal.
7. [Implicación de ajuste a presión](#vacio). Se incluye como apéndice la prueba utilizada del sentido difícil de (Vacio).

Las notas de partida se encuentran en [A](../notas/A/OSBD_integrabilidad_bulk.md), [B](../notas/B/OSBD_presion_cubica.md), [F](../notas/F/OSBD_Bernstein_apertura.md) e [I](../notas/I/OSBD_varias_lineas.md). El [mapa de pruebas](../MAPA.md) indica las rutas en las copias de referencia. Decimos que está disponible la potencia $p$ cuando $\Delta_b(s)=P(b,s)-bv(s)=O_K(b^p)$ a $b\downarrow0$, con
$$
 W_t^y(s)=\max_x\{H_{0,t}(x,y)+s(y-x)\},\qquad
 P(b,s)=\lim_{t\to\infty}t^{-1}\log\mathbb E\exp(bW_t^0(s)).
$$
El reloj de cada fila tiene tasa uno. En una marca de $i$ se reemplaza $h_i$ por $1+\max(h_{i-1},h_i)$. Un camino cobra al permanecer en la fila de la marca o al avanzar a ella desde su vecina izquierda. Las trayectorias pueden esperar entre marcas.

---

<a id="origenes"></a>

## I. Convenciones, corriente y orígenes elegidos

Fuente en [objetivo.md](objetivo.md).

## 1. Enunciado y convenciones

En un intervalo abierto de pendientes se supone (CU) de [I]. La función $v$ es diferenciable, $0<v'<1$ y para cada compacto interior las secantes de $v'$ están entre dos constantes estrictamente positivas. Se amplía el compacto $K$ a un intervalo compacto interior con margen para todas las perturbaciones de pendiente. Las constantes de comparación pueden depender de ese intervalo. El desplazamiento de la semilla es $k-1\sim ct$ con $c=v'(\rho)$, no la pendiente $\rho$. Al calcular momentos se usa $H^+$ con valor cero en falta de acceso. Los máximos de caminos usan $H=-\infty$ sin acceso.

En los mismos relojes bilaterales de Poisson de tasa uno tomamos los equilibrios ordinarios de pendientes $\rho$ y $\rho+\delta$, $\delta>0$, de [A] §3. Se observa un sitio fijo en tiempo estacionario, con $\eta_i=h_{i-1}-h_i$, $f(x)=1+x^+$ y
$$
L_i=\eta_i^{\rho+\delta}-\eta_i^\rho,\qquad
d_i=f(\eta_i^{\rho+\delta})-f(\eta_i^\rho),\qquad
J_\delta(\rho)=\inf\{j\ge1:L_j>0\}.
$$
Buscamos para todo compacto interior $K$
$$
\boxed{\displaystyle
\lim_{A\to\infty}\limsup_{\delta\downarrow0}\sup_{\rho\in K}
\mathbb P\{J_\delta(\rho)>\lfloor A/\delta^2\rfloor\}=0.}
\tag{Objetivo}
$$
Esta cota superior de distancia se distingue de la prueba de (CU) para el modelo y de la identificación de las leyes límite de altura.

## 2. Primer desacuerdo entre corrientes

El orden se preserva porque tanto $f(x)$ como $x-f(x)$ son no decrecientes. La construcción bilateral y la ley de los grandes números de las corrientes se usan en el alcance de [A] §3, (Can) y §5. Si $A$ es una corriente de entrada anclada y $N$ el reloj de la fila siguiente, la alternativa vertical desde $-T$ deja de competir al crecer $T$ por $v(\rho)>1$. Esta última desigualdad sigue de $v\ge1$ y $v'>0$ en el abierto. Las dos salidas se calculan por [A] (Cola) con el mismo $N$, independiente de las dos entradas completas por unilateralidad. En la marca $j$, con $X_j^a$ la entrada desde la marca anterior y $W_{j-1}^a$ la altura de salida menos la de entrada en aquella marca, el aumento de salida es $1+(X_j^a-W_{j-1}^a)^+$ y $W_j^a=1+(W_{j-1}^a-X_j^a)^+$ por la actualización. El valor de $W_{j-1}^a$ depende del pasado.

Sea $\mathcal D$ el proceso de marcas en cero con $d_0(s-)>0$, $\mathcal T_\delta$ su primer punto positivo y $G$ el intervalo hasta el punto siguiente bajo Palm por **eventos** de $\mathcal D$. Por el orden y la ley de grandes números hay eventos en ambos sentidos temporales. En la filtración de las alturas y relojes hasta el presente, la intensidad por eventos es $a_\delta=\mathbb P(d_0>0)$ por compensación. La intensidad por masa es $\nu=\mathbb E d_0=v(\rho+\delta)-v(\rho)\asymp\delta$. Cada intervalo de longitud $G$ deja longitud $(G-t)^+$ para un origen cuya espera exceda $t$. Por transporte en tiempo,
$$
\mathbb P(\mathcal T_\delta>t)
=a_\delta\mathbb E^*_{\mathcal D}(G-t)^+
=\frac{\mathbb E^*_{\mathcal D}(G-t)^+}{\mathbb E^*_{\mathcal D}G}.
\tag{Eventos}
$$
No se usó renovación. En la ley de Palm por unidad de la misma corriente, al ordenar empates, sólo la última unidad de cada lote deja un intervalo positivo. De ahí que (Eventos) coincida con (Ord) de [colas_palm.md](colas_palm.md).

Para el siguiente lema se usa el desempate de §20 del archivo principal. En cada marca se conserva el predecesor de la izquierda cuando los valores previos son iguales. Denotamos por $\lambda_r(s)$ la probabilidad de que la fila cero a tiempo inicial tenga al menos un descendiente seleccionado en la recta a tiempo $s$. Su índice $r$ es la pendiente. El término $Q_r(s)$, que no se necesita aquí, es la probabilidad de supervivencia simultánea en dos futuros independientes con la misma entrada.

## 22. Una cota de potencia para el número de orígenes distintos

**Resultado parcial bajo (CU).** Suponemos una potencia de presión disponible $2\le p\le3$ localmente en el intervalo. Ponemos $U=s^{1/p}$, $R_s=\sqrt{sU}$, $a_s=R_s/s$, $c=v'(r)$. Para $s\ge1$ y $1\le L\le R_s+1$ sea $K_L(s)$ el número de orígenes **distintos** de los óptimos elegidos en §20 hacia $1,\ldots,L$ desde el equilibrio ordinario. Para todo $b\ge1$ fijo y uniformemente en compactos interiores,
$$
\boxed{\displaystyle
\|K_L(s)\|_b\le C_{K,b} U,\qquad
Q_r(s)\le\lambda_r(s)\le C_K s^{-(p-1)/(2p)} .}
\tag{DensidadMonge}
$$
En particular el primer tiempo de encuentro de los cortes vecinos en un solo futuro tiene momentos de todos los órdenes estrictamente menores que $(p-1)/(2p)$. Con la presión cuadrática de [B] ya se puede tomar $1/4$ como exponente de la cola. La cota sobre $Q_r$ pierde la independencia de los dos futuros.

### 22.1. Un rectángulo de premios

Escribimos $G(i,y)=H_{0,s}(i,y)$, con valor $-\infty$ en falta de acceso. Si hay acceso en todo $[a,b']\times[1,L]$, la función de cuatro extremos
$$
\mathcal R(a,b';x,y)=G(a,x)+G(b',y)-G(a,y)-G(b',x)
$$
es no negativa para $a\le b'$, $1\le x\le y\le L$, por intercambio entre los caminos con los extremos invertidos. Es aditiva al cortar cualquiera de los dos intervalos. Si todos los orígenes seleccionados están en $[a,b']$, entonces
$$
K_L(s)-1\le\mathcal R(a,b';1,L).
\tag{CobroMonge}
$$
En efecto, en cada cambio entre $x$ y $x+1$ los orígenes $i,j$ cumplen $i<j$. En $x+1$ la opción desde $i$ es estrictamente peor que la de $j$. La regla de §20 elige el menor origen posible, pues ante un empate en una marca el menor antepasado posible de la fila izquierda es a lo sumo el de la fila derecha. Esto se prueba inductivamente, manteniendo la monotonía de la lista de menores orígenes. En $x$ basta la desigualdad débil. Sumando se cancelan las alturas de entrada y por integralidad de los premios se obtiene $\mathcal R(i,j;x,x+1)\ge1$. Se amplía el intervalo de orígenes y se suman los intervalos de destino disjuntos. Con el otro desempate la desigualdad estricta se usa en $x$ y vale lo mismo.

### 22.2. Costo del rectángulo y del origen aleatorio

Tomamos $s$ grande, $m=\lfloor cs\rfloor$ y para $k\ge1$ diádico los intervalos
$$
I_k=[1-m-\lceil k R_s\rceil,\ L-m+\lceil k R_s\rceil]=[a_k,b_k].
$$
Paramos en el último $k$ con $k a_s\le\delta$, para $\delta>0$ suficientemente pequeño según el compacto ampliado. Todos los desplazamientos en estos rectángulos están entre $\epsilon s$ y $(1-\epsilon)s$ para una $\epsilon>0$ fija y sus velocidades pertenecen a la imagen por $v'$ del compacto ampliado. La probabilidad de que falte un acceso en el mayor rectángulo es $O(e^{-c_1s})$ por el cono y unión sobre $O(s^2)$ pares.

Para cada una de las cuatro esquinas del rectángulo con intervalo $I_k$, si $n$ es el desplazamiento, se tiene para todo $q\ge1$ fijo
$$
\|H^+(s,n)+rn-sv(r)\|_q\le C_q(1+k^2)U .
$$
En efecto se elige $r'$ con $v'(r')=n/s$. Por (CU), $|r-r'|\le Ck a_s$ y el cambio de centrado cuesta $Cs k^2 a_s^2=Ck^2 U$. El déficit en $r'$ se controla por [F] (Pu) como en §21.2. Para el exceso se usa la recta y [A] (Sand) en $r'$ a parámetro $1/U$, con la falta de acceso absorbida por su probabilidad exponencial. El término lineal se cancela al formar la diferencia rectangular. Por tanto, multiplicando por la indicadora de todos los accesos, la norma $q$ de la diferencia es $\le C_q(1+k^2)U$.

Para los extremos $1,L$ la probabilidad de que alguno de los orígenes elegidos quede fuera de $I_k$ es $\le C_q k^{-q}$ para todo $q$ fijo. Es [G] (OriM) en el régimen de potencia. También se ve directamente en la prueba de §21.2. Para un destino, en las coronas exteriores a $kR_s$ la penalización $d|n-m|$ es al menos $2^j k U$ en la corona que empieza a $2^j kR_s$. El exceso común desde las dos rectas tiene cola exponencial a escala $U$, y el déficit del candidato desde $m$ tiene todos los momentos a esa escala. La oscilación de la entrada en cada bola de radio $2^{j+1}kR_s$ tiene norma de orden $l$ a lo sumo $C_l (2^j k)^{2/(p+1)} U$ por (EspP). Se elige $l$ grande y se aplica Markov y suma geométrica. Esta prueba vale asimismo con $p=2$. Por monotonía de los orígenes el control incluye los destinos intermedios.

Separamos por el primer $k$ que encierra todos los orígenes. En $k=1$ usamos el costo de las cuatro esquinas. Para $k>1$ se intersecta con el fallo de $k/2$ y por Hölder la contribución en norma $b$ de (CobroMonge) es a lo sumo $C_{b,q}(1+k^2)U k^{-q/(2b)}$. La suma es $O_b(U)$. En falta de acceso o si no hubo tal $k$, se usa $K_L\le L$, con error menor que cualquier potencia inversa de $s$ al elegir $q$ grande, ya que el último $k$ es del orden de $1/a_s$. Esto prueba el primer control de (DensidadMonge).

En la recta, el número de orígenes distintos de una ventana es uno más el número de cambios entre vecinos. Cada familia no vacía tiene un primer descendiente, y cada cambio designa exactamente ese primer descendiente para el nuevo origen. Por transporte de masas la probabilidad de cambio en un par fijo es $\lambda_r(s)$. En detalle cada origen superviviente manda una unidad a su primer descendiente y por traslación las medias por sitio coinciden. Se tiene por tanto $\mathbb E K_L=1+(L-1)\lambda_r(s)$. Tomando $L=\lfloor R_s\rfloor+1$ se obtiene el segundo control, puesto que $U/R_s=s^{-(p-1)/(2p)}$. El caso de tiempos acotados se absorbe en las constantes.

---

<a id="identidad"></a>

## II. Mover una marca de prueba

Fuente en [prediccion_bit.md](prediccion_bit.md).

## 8. Una identidad positiva para la covarianza con la actividad

**Resultado parcial bajo (CU), independiente de la reducción al bit.** Para dos destinos en la recta, a distancia $n$, el exceso de una covarianza sobre una constante negativa es la integral de un contacto entre respuestas a una y a dos inserciones. Los dos órdenes de inserción se leen en el mismo entorno. El integrando no cambia de signo. Sólo puede ser positivo si dos ramas futuras desde sitios vecinos hacia los dos destinos tienen una desigualdad de Monge estricta. La identidad da finitud para cada $n$. La cota uniforme en $n$ se demuestra posteriormente en [Objetivo](objetivo.md) §§81–82.

Motivó el cálculo el [preprint de Gu, Quastel y Xian, teoremas 2.1 y 2.3](https://arxiv.org/pdf/2611.33444#page=6). Para el paisaje dirigido con recompensa terminal plana, su teorema 2.1 expresa la diferencia espacial de la covarianza de alturas mediante probabilidades de coalescencia. Su prueba utiliza integración por partes gaussiana en un modelo browniano. Esos resultados no se aplican a OSBD. Aquí se mueve una marca de Poisson en tiempo y se contabiliza su intercambio de orden con marcas vecinas.

### 8.1. Variables y fórmula

En un equilibrio ordinario bilateral de pendiente $s$ en un compacto interior consideramos las alturas directas a tiempo cero
$$
      F=h_0(0),\qquad G=h_n(0),\qquad Q=F-G-sn,\qquad
      C_n=\mathbb E[Q f(\eta_0(0))],\qquad f(z)=1+z^+ ,
$$
con $n\ge1$. La diferencia $Q$ es de media cero. En cada intervalo finito en que se varíen las marcas se anclan las alturas al principio del intervalo y se mantienen esas anclas al realizar todas las comparaciones.

Para un tiempo $v<0$ definimos $F_i$ mediante una marca adicional a ese tiempo en $i$ y $F_{i,j}$ mediante dos marcas en $i,j$ a ese tiempo, procesadas en ese orden. Para $j=i+1$ ponemos
$$
      A_i^F=F_i-F,\qquad g_i^F=A_{i+1}^F-A_i^F,\qquad
      d_i^F=F_{i,i+1}-F_{i+1,i}.
$$
Se define lo mismo para $G$. El tiempo $v$ se omite en los símbolos. Las $A_i$ y las $d_i$ son no negativas. En el orden $j,i$ la ganancia es el máximo de las dos ganancias simples, pues no hay un camino cobrando primero $j$ y luego $i$. En el orden $i,j$ se puede cobrar además esa pareja.

Con $a^-=\max(0,-a)$ se tiene
$$
  \boxed{\displaystyle
   C_n+\frac12\mathbb E f(\eta_0)^2
   =\int_{-\infty}^0
       \mathbb E\sum_{i\in\mathbb Z}
       \int_0^{(d_i^G-d_i^F)^+}
           \min\{(g_i^F)^-,(g_i^G)^-+z\}\,dz\,dv .}
 \tag{DeslizarActividad}
$$
En particular una cota superior uniforme en $n$ y localmente en la pendiente para esta integral implicaría (Objetivo). En efecto para $c_j=\operatorname{Cov}(f(\eta_0),\eta_j)$, $C_n=\sum_{j=1}^n c_j$. La suma hasta $L$ en (SumaActividad) de [borde y actividad](borde_actividad.md) es $\sum_{j\ge1}\Gamma(j/2^L)c_j$ por telescopía. Los pesos son no negativos, no crecientes, de soporte finito y acotados por $\Gamma(0)$. Por suma por partes basta la cota superior de $C_n$. El paso de (SumaActividad) al objetivo usa la comparación (FlujoActividad) de esa nota y [G] (Pol).

### 8.2. Mover la inserción a través de las marcas

Para funciones $\Psi:[0,\infty)^2\to\mathbb R$ continuas de crecimiento a lo sumo cuadrático y $\Psi(0,0)=0$ escribimos
$$
  L_v^F=\sum_i A_i^F,\qquad
  P_v=\sum_i\Psi(A_i^F,A_i^G).
$$
Sea, en una arista $j=i+1$, $x=g_i^F,y=g_i^G,d=d_i^F,e=d_i^G$, y
$$
 \mathcal D\Psi_i=
 \Psi(x^++d,y^++e)-\Psi(x^+,y^+)
           -\Psi(x^-+d,y^-+e)+\Psi(x^-,y^-).
$$
Para $-T\le a<b\le0$ la diferencia de las esperanzas al pasar de $a$ a $b$ cumple
$$
 \begin{aligned}
  \mathbb E[Q(L_b^F-L_a^F)]&=\int_a^b\mathbb E\sum_i d_i^F(g_i^G-g_i^F)\,dv,\\
  \mathbb E[P_b-P_a]&=\int_a^b\mathbb E\sum_i \mathcal D\Psi_i\,dv .
 \end{aligned}
 \tag{IntercambiarMarca}
$$
Se entiende $v=0$ como inserción inmediatamente antes de la lectura terminal.

En efecto en la configuración real, al mover una marca de prueba de izquierda a derecha en tiempo, sólo cambia su efecto al pasar una marca real de alguna de las dos filas vecinas. Las actualizaciones en la misma fila conmutan entre sí y también con las de filas a distancia mayor que uno. Se suman los cambios y se integra la marca real por Mecke. Si la marca real es de $i$ y la prueba es de $j$, en las variables del ambiente con esa marca real retirada, la respuesta de $F$ pasa de
$$
       F_{j,i}-F_i=x^+\quad\text{a}\quad F_{i,j}-F_i=x^++d .
$$
Si la real es de $j$ y la prueba de $i$, se pasa en cambio de $x^-+d$ a $x^-$. Para $G$ se usan $y,e$. Esto da la fórmula de $P_v$. En la primera línea de (IntercambiarMarca) hay que conservar el valor de $Q$ **con** la marca real. En el primer caso es $Q+A_i^F-A_i^G$, en el segundo es $Q+A_j^F-A_j^G$. La diferencia se multiplica por $d$ y da el integrando anunciado.

Para justificar la suma y Mecke, en una losa finita se puede truncar primero la suma en las filas de prueba y contabilizar los dos vecinos de cada una. Por la cuenta de palabras, una fila que está a distancia $m$ a la izquierda de un destino requiere al menos $m-2$ cobros ordinarios para poder influir en él después de una o dos inserciones, salvo el caso $m\le2$. La probabilidad tiene cola factorial para $m$ grande a $T$ fijo. Puede usarse también el cono hacia atrás, con las dos filas de la inserción tratadas como pasos gratuitos. El efecto de una marca es a lo sumo $f(\eta_i(v-))$ y el de las dos está acotado por la suma de esos dos costos originales por monotonía y conmutación con constantes. Los momentos de todo orden de un gradiente están disponibles por [F] (EspP). Por Hölder las esperanzas absolutas en Mecke, incluidas las multiplicadas por $Q$, son sumables e integrables a $n,T$ fijos. Esto justifica pasar al intervalo completo y reagrupar por aristas.


### 8.3. Cancelación y signo

Tomamos
$$
  \Psi(a,b)=\tfrac12(b^2-a^2)-\tfrac12((b-a)^+)^2 .
$$
Escribimos $h_i=h_i(v-)$, $H_i=1+\max(h_{i-1},h_i)$. Para $\ell=i,j$ sea $B_\ell^F$ el premio futuro desde $\ell$ hasta el destino de $F$, menos $F$, con $-\infty$ en falta de acceso. Ponemos
$$
 a_F=H_i+B_i^F,\qquad b_F=H_j+B_j^F,\qquad \tau=1+H_i-H_j
$$
y usamos variables análogas para $G$. Entonces
$$
 A_i^F=a_F^+,\quad A_j^F=b_F^+,\qquad
 d=\left(\tau+b_F-\max(0,a_F,b_F)\right)^+ .
$$
En efecto, la única opción nueva con la pareja es cobrar primero $i$ y luego $j$, quedando a altura $1+H_i$ en $j$. Para $G$ se obtiene la fórmula de $e$. Siempre $0\le d,e\le\tau^+$. Además
$$
 a_F+b_G\ \ge\ b_F+a_G .
$$
Si el segundo miembro es finito, dos caminos óptimos cruzados necesariamente se tocan, y se permutan las colas en un encuentro. Si alguna de esas dos conexiones falta, la desigualdad es automática.

Pongamos $r=e-d$. Si $r>0$ se cumple $x\le0$, porque $x>0$ haría $d=\tau^+$. Si $r<0$ se cumple $y=0$. En efecto $y>0$ es imposible por $e=\tau^+$. En el caso $y<0$ se tiene $a_G>\max(0,b_G)$ y es finito $b_F$ por $d>0$. Las cuatro conexiones existen entonces, y $a_F-b_F\ge a_G-b_G>0$ implica
$$
    d\le(\tau-(a_F-b_F))^+
        \le(\tau-(a_G-b_G))^+=e,
$$
contradicción.

Expandiendo los cuadrados y usando la primitiva de $w^+$ queda
$$
  d(y-x)-\mathcal D\Psi_i
   =\int_0^r\big\{-y+(y^+-x^++z)^+-(y^--x^-+z)^+\big\}\,dz .
$$
Para $r<0$ el integrando es cero entre $r$ y cero, por $y=0$. Para $r>0$ y $0\le z\le r$ se reduce a $\min(x^-,y^-+z)$ por $x\le0$. Así (IntercambiarMarca) aplicada a $Q L_v^F-P_v$ da exactamente la integral no negativa de (DeslizarActividad) entre los tiempos de corte. Falta evaluar los extremos.

## 9. Eliminación del corte inicial

### 9.1. Costo total de las inserciones y extinción hacia el futuro

Uniformemente en $v<0$ y localmente en $s$, para todo entero $b\ge1$ vale
$$
                   \mathbb E[(L_v^F)^b]\le C_b .
 \tag{MomentosCorte}
$$
Esto también vale para cualquier otro destino fijo, por traslación. Condicionamos en los relojes posteriores al corte. La lista de orígenes con acceso es finita casi seguramente y sus premios futuros son deterministas en esta condicional. Los puntajes son las alturas del corte más esos premios. Si $A_i^F>0$, el déficit del puntaje de $i$ respecto del máximo $F$ es menor que $f(\eta_i(v-))$ y $A_i^F\le f(\eta_i(v-))$. Aplicamos (CandidatosConPeso) y (GradienteTupla) de [persistencia en ventana](persistencia_ventana.md) §1 en la versión $b_i=a_i$ y peso uno, invirtiendo el índice espacial. En el desarrollo de la potencia de la suma se agrupan las tuplas según $k\le\max_{\ell\le b}f(\eta_{i_\ell})<k+1$. Todos los déficits son a lo sumo $k+1$ y en alguna coordenada el módulo del gradiente supera $k-2$. El costo para $k$ grande es a lo sumo $C_b(1+k)^{d_b+b}e^{-c_b k}$ por (GradienteTupla) con tiempo cero y unión sobre esa coordenada. Aquí la cantidad $A$ de esa estimación es acotada por (CandidatosConPeso). Para $k$ acotado basta esta última estimación sola. Sumando se obtiene (MomentosCorte).

En la misma ley ordinaria añadimos una marca en el origen a tiempo cero. Sean $U_i(t)$ la diferencia de alturas en la fila $i$ al tiempo $t\ge0$ y $M(t)=\sup_i U_i(t)$. El soporte es finito a cada tiempo por el cono desde el origen. Cada actualización en $i$ deja la diferencia entre sus valores previos en $i-1$ e $i$. Por tanto $M$ es no creciente y cada conjunto $\{i:U_i(t)\ge k\}$ con $k$ entero positivo sigue siendo un intervalo, acaso vacío. En efecto, si cambia el indicador en una fila, copia el de su vecina izquierda. Por capas,
$$
      \sum_i|U_i(t)-U_{i-1}(t)|=2M(t).
$$
Se tiene, para cada pendiente del compacto,
$$
                    \mathbb E M(t)\longrightarrow 0 .
 \tag{ExtincionMarca}
$$

Para probarlo, por estacionariedad y traslación en el espacio, usando los gradientes del sistema sin la marca artificial,
$$
 \begin{aligned}
  \mathbb E\sum_i U_i(t)&=\mathbb E L_{-t}^F\le C,\\
  \mathbb E\sum_i U_i(t)|\eta_i(t)|
                &=\mathbb E[L_{-t}^F|\eta_0(0)|]\le C .
 \end{aligned}
$$
Si $\mathbb P(M(t)>0)$ tuviese límite positivo, habría un $K$ fijo tal que, con probabilidad uniformemente positiva a todo tiempo determinista, el soporte fuese un intervalo no vacío $[I,R]$ con longitud, $M(t)$ y suma de $|\eta_i(t)|$ en ese intervalo acotadas por $K$. Esto se deduce de las dos cotas anteriores por Markov y la integralidad de las diferencias. En la unidad siguiente de tiempo, condicionando en el pasado, se puede exigir que en $[I-1,R+1]$ caigan sólo $2K+1$ marcas en $I-1$, seguidas de una marca por fila en $I,\ldots,R$ en ese orden. La probabilidad está acotada inferiormente por una constante positiva que depende sólo de $K$. Al terminar el primer grupo la altura común de $I-1$ supera ambas alturas iniciales de cada fila afectada. Las siguientes marcas propagan la igualdad, y no se deja escapar la diferencia por $R+1$. Esto da una cota inferior positiva para $\mathbb P(M(t)>0)-\mathbb P(M(t+1)>0)$, imposible. La dominación por $M(0)=f(\eta_0(0-))$ concluye la prueba.

### 9.2. Los dos términos iniciales

Escribimos $L_{-t}^{h_x(u)}$ para el costo total de inserciones a tiempo $-t$ medido en el destino $(x,u)$, y análogamente para $A$. Por la misma traslación y la fórmula de variación total, para $u>-t$,
$$
 \mathbb E\sum_i
 |A_i^{h_x(u)}(-t)-A_i^{h_y(u)}(-t)|
      \le 2|y-x|\mathbb E M(t+u).
 \tag{DosDestinosMarca}
$$
La suma está acotada en todas las normas fijas por (MomentosCorte). A destinos fijos converge a cero también en segunda norma por interpolación. Como $|\Psi(a,b)|\le C(a+b)|a-b|$, esto prueba $\mathbb E|P_{-t}|\to0$.

Para $u>0$ fijo tomamos $Q_u$ igual a la esperanza condicional de $Q$ dados los relojes de $(-u,0]$. El equilibrio de [A] §3 es función de los relojes pasados, luego $Q_u\to Q$ en segunda norma cuando $u\to\infty$. Para $t>u$, la variable $L_{-t}^{h_0(-u)}$ es independiente de $Q_u$. Además,
$$
        \|L_{-t}^F-L_{-t}^{h_0(-u)}\|_2\longrightarrow0
                    \qquad (t\to\infty).
$$
En efecto, cuando todos los orígenes a tiempo $-u$ con acceso al destino $F$ pertenecen a $[-K,0]$, la respuesta de $F$ a cada marca está entre las respuestas extremas de las alturas de esa lista. Por tanto la diferencia de las sumas en valor absoluto se acota por
$$
    \sum_{j=-K}^0\sum_i
       |A_i^{h_j(-u)}(-t)-A_i^{h_0(-u)}(-t)|.
$$
A $K$ fijo esto tiende a cero en primera norma por (DosDestinosMarca). El complemento tiene probabilidad que tiende a cero con $K$, uniformemente en $t>u$. Basta aplicar (MomentosCorte), primero para eliminar este complemento y luego para interpolar. Como $Q_u$ es centrada, se deduce $\mathbb E[Q_uL_{-t}^F]\to0$ a $u$ fijo. Por Cauchy y (MomentosCorte), al hacer $u\to\infty$ resulta $\mathbb E[Q L_{-t}^F]\to0$.

Finalmente $L_0^F=f(\eta_0)$ y $P_0=-f(\eta_0)^2/2$, pues $n\ge1$, $\Psi(a,0)=-a^2/2$ y $\Psi(0,b)=0$. El límite por convergencia monótona en la integral de §8.3 prueba (DeslizarActividad). No se necesita uniformidad en la velocidad de extinción para obtener la identidad en todo el compacto. $\square$

---

<a id="resto"></a>

## III. Cortar la integral a una antigüedad polinómica

Fuente en [extincion_marca.md](extincion_marca.md).

## 1. Una unidad de tiempo para aplicar Mecke

A tiempo cero añadimos una marca en la fila cero y denotamos por $U_x(t)$ la diferencia entre la altura modificada y la ordinaria en $(x,t)$. Las anclas son comunes al principio del ensayo, sin volver a fijarlas hasta el final. Escribimos $M(t)=\max_x U_x(t)$. Entonces
$$
                \boxed{\mathbb E M(t)\le C (1+t)^{-1/5}.}
                \tag{ExtincionEfectiva}
$$

**Prueba.** En una actualización en $i$, la diferencia nueva está entre las dos diferencias anteriores en $i-1,i$. El cono desde la marca es finito a tiempo finito. Así $M$ es no creciente y está acotado por $f(\eta_0(0-))=1+\eta_0(0-)^+$. Para $t\ge3$ ponemos $u=t-1$. Por monotonía, estacionariedad y Mecke en la fila cero,
$$
 \mathbb E M(t)
 \le \int_u^{u+1}\mathbb E M(w)\,dw
 =\mathbb E\sum_{v\in N_0\cap[-1,0]} D_v ,
 \qquad
 D_v=\max_x\big[h_x(u;N)-h_x(u;N-\delta_{(0,v)})\big] .
$$
En la suma el proceso $N$ es ordinario. Se puede fijar la entrada a tiempo $-1$, independiente de los relojes futuros. Al retirar una marca se conserva esa entrada. Para cada $v$ se tiene $D_v\le f(\eta_0(v-))$ por el mismo argumento de las diferencias.

Si $D_v>0$, existe al menos un destino para el cual todo óptimo ordinario debe cobrar la marca retirada. De lo contrario un óptimo seguiría siendo admisible con el mismo premio. En particular la trayectoria elegida desempatando hacia el vecino izquierdo pasa por la fila cero al tiempo $v$ y por alguna fila $a\ge0$ al tiempo cero. Su tramo desde ese corte tiene el antepasado elegido $a$ al usar el perfil ordinario $h(0)$ y el mismo desempate en las marcas posteriores. Por lo tanto la fila $a$ tiene algún descendiente en tiempo $u$.

Sea $l=\lceil\log t\rceil$. La probabilidad de que alguna ruta desde la fila cero a tiempo $v\in[-1,0]$ pueda exceder la fila $l$ al tiempo cero es a lo sumo $\mathbb P(\operatorname{Pois}(1)>l)$, pues se puede esperar desde $-1$ y usar la cadena de primeras marcas en las filas $1,2,\ldots$. En el complemento basta la unión sobre $0\le a\le l$. Con la pendiente fija y $p=2$, (DensidadMonge) de [objetivo](objetivo.md) §22 da
$$
 \mathbb P\{\exists v\in N_0\cap[-1,0]: D_v>0\}
       \le \mathbb P(\operatorname{Pois}(1)>l) + C(l+1)u^{-1/4}.
$$
No se condiciona la ley de supervivencia en los relojes anteriores.

Por [F] (EspP) ya con $p=2$ y por Mecke,
$$
 \mathbb E\sum_{v\in N_0\cap[-1,0]} f(\eta_0(v-))^{20}
                   =\mathbb E f(\eta_0(0))^{20}\le C .
$$
La suma de las amplitudes tiene décima norma acotada. Basta multiplicar el máximo de ellas por el conteo, usando Cauchy y la cota anterior. Hölder con exponente diez en esa suma y el evento de supervivencia prueba (ExtincionEfectiva), ya que $9/40>1/5$. Para tiempos acotados basta el momento inicial. $\square$

## 2. Un promedio espacial para el resto del corte

Para $n\ge1$, sean $F=h_0(0),\ G=h_n(0),\ Q=F-G-sn$ como en [predicción del bit](prediccion_bit.md) §§8–9. Escribimos $L_y=L_{-T}^{h_y(0)}$ para la suma en todas las filas de las respuestas a una inserción en $-T$. Sea $P_{-T}$ el potencial de §8.3 de esa referencia. Se cumple
$$
   \boxed{\displaystyle
    |\mathbb E[Q L_0]|+\mathbb E|P_{-T}|\le C(1+n)^{-1},
             \qquad T\ge (1+n)^{60}.}
   \tag{RestoActividad}
$$
Aquí el subíndice de $L_y$ es espacial. Para evitar una confusión, $L_0$ en esta sección se refiere al corte $-T$, no al corte terminal.

**Prueba.** Escribamos $A_i^y$ para la respuesta hacia $(y,0)$ de la inserción en $(i,-T)$. Sea $D(y)=\sum_i|A_i^y-A_i^0|$. Por (DosDestinosMarca) y (ExtincionEfectiva),
$$
        \|D(y)\|_1\le 2|y|\,\mathbb E M(T)\le C |y| T^{-1/5}.
$$
Para recordar la primera desigualdad, cada nivel positivo entero del campo $U$ sigue formando un intervalo porque en una marca sólo se puede conservar el indicador anterior o copiar el de la izquierda. La variación total es $2M$. Por traslación de cada inserción al origen se paga como máximo $|y|$ veces la variación total media. En cuarta norma basta $D(y)\le L_y+L_0$ y (MomentosCorte) de la referencia. Interpolando,
$$
       \|L_y-L_0\|_2\le \|D(y)\|_2\le C(|y|T^{-1/5})^{1/3}.
$$
Como $|\Psi(a,b)|\le C(a+b)|a-b|$ en el cuadrante positivo, por Cauchy
$$
              \mathbb E|P_{-T}|
                  \le C\|L_0+L_n\|_2\,\|D(n)\|_2
                  \le C(nT^{-1/5})^{1/3}.
$$

Tomemos $m=(1+n)^6$ y $Q_y=h_y(0)-h_{y+n}(0)-sn$. Por traslación y la cota anterior,
$$
 \begin{aligned}
  \mathbb E[Q L_0]&=\frac1m\sum_{y=1}^m\mathbb E[Q_y L_y],\\
  |\mathbb E[Q L_0]|&\le
       \|L_0\|_2\left\|\frac1m\sum_{y=1}^m Q_y\right\|_2
                +C n^{2/3}(m T^{-1/5})^{1/3}.
 \end{aligned}
$$
Aquí $\|Q_y\|_2\le Cn^{2/3}$ por [F] (EspP) con $p=2$. Por la misma cota
$$
 \left\|\frac1m\sum_{y=1}^m Q_y\right\|_2
   \le\frac1m\sum_{k=1}^n
          \left\|\sum_{y=1}^m(\eta_{y+k}(0)-s)\right\|_2
   \le C n m^{-1/3}.
$$
Sustituyendo $m,T$ resulta (RestoActividad). La prueba evita una tasa para la convergencia de la proyección de $Q$ sobre los relojes recientes. $\square$

Por (IntercambiarMarca) y la cancelación en (DeslizarActividad), la integral del lado derecho de (DeslizarActividad) sobre $[-T,0]$ difiere de $C_n+\mathbb E f(\eta_0)^2/2$ en a lo sumo $C/(1+n)$. La identidad es en la ley ordinaria. El único uso arriba de momentos de la suma sobre inserciones es (MomentosCorte), que emplea la potencia previa de [G] a través de (CandidatosConPeso).

---

<a id="primera"></a>

## IV. De la identidad a las potencias anteriores a la crítica

Fuente en [objetivo.md](objetivo.md).

## 79. Dos marcas y un máximo creciente

**Resultado bajo (CU).** En la ley ordinaria de equilibrio de pendiente $s\in K$, con $K$ compacto interior, se tiene
$$
 \boxed{\displaystyle
 -\tfrac12\mathbb E f(\eta_0)^2\le
 C_n(s)=\operatorname{Cov}_s\left(f(\eta_0),\sum_{a=1}^n\eta_a\right)
 \le C_K\log^4(2+n) .}
 \tag{ActividadLog}
$$
Aquí $f(x)=1+x^+$ y $n\ge1$. Se cuenta sólo una ganancia del máximo izquierdo en cierto nivel. Esto evita exigir una operación que produzca dos caminos óptimos separados en el corte mismo. El costo del cambio de medida se estima contrayendo los tiempos de las marcas anteriores que pueden influir en la inserción.

### 79.1. Integrando de dos marcas

Usamos [predicción del bit](prediccion_bit.md) §§8–9, (DeslizarActividad), y [extinción de marca](extincion_marca.md) para el corte finito. Recordamos las definiciones para fijar los signos. Escribimos $F=h_0(0),G=h_n(0)$ con un ancla común anterior a todo el cálculo. En el corte $v\in(-T,0)$, $T=(1+n)^{60}$, $h_i=h_i(v-)$ y $B_i^F,B_i^G$ son ahora los premios futuros **sin restar el valor final**, con $-\infty$ si falta acceso. Para una arista $i,j=i+1$ ponemos $H_a=1+\max(h_{a-1},h_a)$ y
$$
 a_F=H_i+B_i^F-F,\quad b_F=H_j+B_j^F-F,\quad
 x=b_F^+-a_F^+,\quad
 d=(1+H_i+B_j^F-F-\max(0,a_F,b_F))^+ .
$$
Los correspondientes símbolos de $G$ son $a_G,b_G,y,e$. El exceso $d$ mide la ventaja del orden $i,j$ respecto de $j,i$ al añadir dos marcas consecutivas en $v$. Definimos
$$
 I_i(v)=\int_0^{(e-d)^+}\min(x^-,y^-+z)\,dz .
$$
Por la prueba de (DeslizarActividad) hasta tiempo $-T$ y la cota del resto,
$$
 C_n(s)+\tfrac12\mathbb E f(\eta_0)^2
        =\int_{-T}^0\mathbb E\sum_i I_i(v)\,dv+ O_K(1).
 \tag{CorteActividad}
$$
La cota inferior de (ActividadLog) se sigue de la identidad de horizonte infinito. Se tiene $d,e\le(1+H_i-H_j)^+\le f(\eta_i)$, $x^-\le f(\eta_i)$ y por tanto $I_i\le f(\eta_i)^2$. Si $I_i>0$ entonces $x<0,\ e>d$, $a_F>0$ y $B_j^G$ es finito.

### 79.2. La cuenta determinista

En un ambiente real escribamos $\Delta=G-F$ para la diferencia de los dos valores finales y, moviendo el corte $u$, pongamos
$$
 L(u)=\max\{h_k(u)+B_k^F(u): B_k^F(u)>-\infty,\
                          B_k^G(u)<B_k^F(u)+\Delta\}.
 \tag{IzquierdaEstricta}
$$
El máximo vacío es $-\infty$. En cada corte se incluyen en $h$ las marcas ya procesadas y en $B$ sólo las restantes. Siempre $L\le F$. Es no decreciente. En efecto para un sitio admisible antes de una marca se sigue una continuación óptima a $F$ a través de esa marca. El puntaje hacia $F$ en el sitio alcanzado no baja. Si allí la desigualdad estricta fallase, siguiendo el mismo paso y luego la mejor continuación a $G$ ya fallaría antes. Esto también prueba la propiedad entre cortes arbitrarios. Por integralidad, para $b\ge0$ entero,
$$
 \#\{\text{marcas con salto estricto de }L
                     \text{ y }L(\text{después})\ge F-b\}\le b+1 .
 \tag{CuentaIzquierda}
$$

Supongamos $I_i(v)>0$ en el ambiente original. En el ambiente con dos marcas adicionales $i,j$ en ese orden, los valores finales son
$$
        F'=H_i+B_i^F+d,\qquad G'=1+H_i+B_j^G .
$$
Se usa la nueva diferencia $\Delta'=G'-F'$. Justo después de $j$ el sitio $i$ califica para (IzquierdaEstricta), pues
$$
       H_i+B_i^G\le G'-e<G'-d=H_i+B_i^F+\Delta' .
$$
Justo antes de $j$ sus dos premios futuros son $\max(B_i^F,1+B_j^F)=B_i^F+d$ y $1+B_j^G$. Ya no califica por igualdad. El sitio $j$ tampoco califica en ninguno de los dos cortes, pues $1+H_i+B_j^F\le F'$ y el premio de cada destino aumenta en uno hacia atrás en $j$ si es finito. Para los demás sitios ambos puntajes están inalterados respecto del ambiente original, en particular el de $F$ es a lo sumo $F$. Se concluye
$$
          L'(v-)\le F < H_i+B_i^F=L'(v)=F'-d,
 \tag{SaltoDos}
$$
donde $v-$ aquí se lee entre las dos inserciones y la prima distingue el ambiente modificado. Este argumento incluye la falta de acceso cruzado. No se afirma que las ramas que salen de $i$ y $j$ sean óptimas para ambos destinos a la vez.

### 79.3. Convertir las dos inserciones en un salto observado en los relojes ordinarios

En $(v-1,v)$ sea $\mathcal P$ el conjunto de marcas desde las que parte una cadena en tiempos estrictamente crecientes hasta la marca ficticia $(i,v)$, permitiendo saltos de fila de módulo a lo sumo uno, incluido cero. Sea $k_i(v)=|\mathcal P|$. Hay constantes absolutas $a,C>0$ tales que
$$
                  \mathbb P(k_i(v)>b)\le C e^{-a b}.
 \tag{TamanoPasado}
$$
En efecto, una cadena de al menos $m$ marcas tiene probabilidad $\le3^m/m!$ por la cuenta de palabras desde el extremo fijo. Se toma $m=\lfloor b/10\rfloor$ para $b$ grande. Sin tal cadena, todas las marcas están en una banda de $2m+1$ filas y la cola de su conteo total se acota por Chernoff.

Para enteros $b\ge1$ escribamos $E_i(v)=\{I_i(v)>0,\ f(\eta_i(v-))\le b,\ k_i(v)\le b\}$. Se cumple
$$
 \boxed{\displaystyle
      \int_{-T}^0\mathbb E\sum_i\mathbf1_{E_i(v)}\,dv
                         \le e(b+1)^2 .}
 \tag{MarcasReales}
$$
Aquí $e$ en el mayorante es la base del logaritmo natural. Ponemos $\epsilon=1/(b+1)$. Para $i,v$ fijos, contraemos todos los tiempos de $\mathcal P$ por la transformación
$$
         t\longmapsto v-1+(1-\epsilon)(t-v+1).
$$
Se preserva el orden de todo par de marcas a distancia de filas cero o uno. En efecto se conserva dentro de $\mathcal P$, y una marca exterior anterior y vecina de una interior también pertenecería al conjunto si su tiempo estuviese en la unidad. Las demás no se pueden cruzar en contra del orden. Por lo tanto $\mathcal P$ es identificable en la salida por la misma definición con extremo $(i,v)$, y la transformación es inyectiva. La altura en el corte no cambia, ya que los operadores en filas no vecinas conmutan.

La ley imagen restringida a $E_i(v)$ tiene densidad a lo sumo $(1-\epsilon)^{-b}\le e$ respecto del Poisson. En efecto, el evento $k_i(v)\le b$ y la lista de tiempos que se mueven en él se determinan en $|j'-i|\le b+1$ buscando hasta $b+1$ antecesoras. Se condiciona en el exterior de esa caja de una unidad temporal y en los conteos por fila en ella. En los símplices de tiempos ordenados la densidad original es constante. Se parte según los órdenes y el subconjunto a mover, y el jacobiano en cada pieza es $(1-\epsilon)^{k_i(v)}$. Por inyectividad no se paga el número de piezas. La evolución puede anclarse antes de $-T-1$, sin usar para el ancla las marcas que se mueven.

En la imagen no hay ninguna marca en las filas $i-1,i,j$ en $(v-\epsilon,v)$. Ponemos una marca en $i$ a tiempo $u$ uniforme en ese intervalo, seguida de una en $j$ a tiempo $v$. La primera conmuta con todas las que quedaron entre $u$ y $v$. Así las alturas inmediatamente antes y después de $j$ y los premios futuros son los de (SaltoDos), y no hubo otra marca en $i$ entre las dos. Al olvidar el resto de las restricciones, la integral de la izquierda de (MarcasReales) está acotada por $e/\epsilon$ veces
$$
   \sum_i\int_{-T}^0\int_{v-\epsilon}^v
       \mathbb P\left\{\begin{array}{l}
       \text{en el ambiente con las marcas }(i,u),(j,v),\\
       \text{la primera es la última de }i\text{ anterior a }v,\\
       \text{la segunda se cuenta en (CuentaIzquierda)}
                   \end{array}\right\}\,du\,dv .
$$
Por Mecke para pares de marcas esta integral es la esperanza del número de pares reales con esas propiedades. Para cada segunda marca la primera tiene a lo sumo una elección y el nivel $\Delta$ en (CuentaIzquierda) se calcula una sola vez en el ambiente real. Se obtiene la cota anunciada.

### 79.4. Truncamiento y una ganancia logarítmica

De hecho se obtiene una potencia menor del logaritmo. En (SaltoDos) el máximo izquierdo atraviesa, hasta $F'-d$ inclusive, al menos $a_F$ niveles enteros estrictamente por encima de $F$, incluso si su valor previo fuese $-\infty$. En particular, si $f(\eta_i)\le b$, se atraviesan al menos $x^-$ niveles en $[F'-2b,F']$, pues $x^-\le a_F\le f(\eta_i)$ y $d\le f(\eta_i)$. Como $e-d\le b$ en ese suceso, (MarcasReales) con el peso del número de niveles atravesados en lugar del indicador da
$$
          \int_{-T}^0\mathbb E\sum_i I_i(v)\mathbf1_{E_i(v)}\,dv
                  \le e\, b(b+1)(2b+1).
$$
El número de niveles cruzados se suma a lo largo de todos los saltos del mismo $L$ y cada nivel se cuenta a lo sumo una vez.

Los demás sumandos no nulos requieren $f(\eta_i)>b$ o $k_i(v)>b$. Se aplican (TamanoPasado), la cola exponencial local de [F] (EspP) y Cauchy con la cuarta potencia de $f$. En $-4T\le i\le0$ el pago integrado es $\le C_K T(1+T)e^{-c_K b}$. Para $i>0$ falta acceso a $F$. Para $i<-4T$ hace falta una cadena de $|i|$ avances específicos en duración $\le T$ y se paga $C_K T\sum_{m>4T}(T^m/m!)^{1/2}\le C'_K$. Basta fijar $b=\lceil C'_K\log(2+n)\rceil$ con $C'_K$ grande. Por (CorteActividad) resulta
$$
             \boxed{\displaystyle C_n(s)\le C_K\log^3(2+n).}
 \tag{ActividadLogTres}
$$
Esto incluye (ActividadLog). $\square$

## 80. Todas las potencias estrictamente inferiores a tres

**Consecuencia de (ActividadLogTres) bajo (CU).** Para todo compacto interior $K$ hay $C_K<\infty$ tal que, para $n\ge2$ y $s,s+\delta\in K$ en acoplamiento ordinario,
$$
   \boxed{\displaystyle
       \mathbb P\{J_\delta(s)>n\}
          \le \frac{C_K\log^3(2+n)}{\delta^2 n}.}
 \tag{VacioLogTres}
$$
Así, para cada $\gamma>2$ fijo se obtiene el ajuste a exponente $\gamma$ y, por [I] (Vacio), la potencia $p=(\gamma+1)/(\gamma-1)$ si $2<\gamma<3$. Dada una potencia anterior $\gamma_0>2$ se puede tomar, por ejemplo, $\gamma'=1+\gamma_0/2$. El costo logarítmico en (VacioLogTres) es independiente de esa elección. Para $\gamma=2$ queda una pérdida que diverge con $\delta\downarrow0$.

### 80.1. Comparación de actividad y gradiente

Usamos el cálculo de [borde y actividad](borde_actividad.md) §§1–4. Damos una verificación con un pequeño margen en la potencia que evita necesitar la estimación puntual óptima de dos observaciones. Para $n$ diádico, $w(x)=(1-|2x-1|)^+$, $w_i=w(i/n)$ escribimos
$$
       X=\sum_i w_i(f(\eta_i)-v(s)),\qquad
       Y=\sum_i w_i(\eta_i-s),\qquad c=v'(s).
$$
Por (CoronasActividad) y suma por partes se tiene
$$
                 \mathbb E XY\le C_K n\log^3(2+n).
$$
En efecto para $c_j=\operatorname{Cov}(f(\eta_0),\eta_j)$, la estacionariedad aplicada al producto de dos gradientes no vecinos da $c_j=c_{1-j}$ para $j\ge2$, usando mezcla espacial para fijar la constante en la ecuación de diferencias. La mezcla se obtiene aproximando por funciones de un número finito de filas de relojes por [A] §3. La autocorrelación de los pesos es $n\Gamma(j/n)+O(1)$ con $\Gamma(u)=\int w(x)w(x+u)\,dx$ no creciente para $u\ge0$, Lipschitz y de soporte $[-1,1]$. El corrimiento de un sitio en la simetría cuesta $O(n)$ en total y basta la cota superior de $\sum_{j=1}^l c_j=C_l$ para $l\le n$.

Supongamos disponible en una ampliación una potencia $2<p<3$ y pongamos $\nu=2/(p+1)$, $\xi=(p+1)/(2p)$. Para cada $\epsilon>0$ pequeño fijo usaremos
$$
            \|Y\|_2\le C n^\nu,\qquad
            \|\mathcal L Y\|_2\le C_\epsilon n^{\nu-1+\epsilon}.
$$
La primera se deduce por suma por partes de [F] (EspP). Para la segunda, $\mathcal L Y=\sum_i(w_{i+1}-w_i)(f(\eta_i)-v(s))$. Basta la cota de covarianza de dos actividades separadas por $l$ de orden $O_\epsilon(l^{-2(1-\nu)+2\epsilon})$, por suma doble. Esta cota es consecuencia de (DosPuntos) en [pasado simétrico](pasado_simetrico.md) §5. Para explicitar el margen, se puede proceder así.

Para $l$ grande tomamos duración $a=\lfloor l^{1/\xi-\epsilon}\rfloor$ y $\lambda=l^{-(1-\nu)+\epsilon}$. Condicionalmente en todo el pasado hasta $-a$, sustituimos en cada uno de los dos cálculos los relojes de fuera del tubo de radio $l/4$ alrededor de su característica por relojes nuevos independientes, separados entre sí y de todos los originales. Las dos observaciones resultantes son condicionalmente independientes y cada una conserva su ley condicional original. La probabilidad de cambiar alguna es $O_M(l^{-M})$ para todo $M$ por [G] (TubM) en régimen de potencia en ambos ambientes y ambos destinos vecinos, pues $l/a^\xi\sim l^{\xi\epsilon}$. Basta por Hölder que la esperanza condicional de la actividad centrada en cada sitio tenga segunda norma $O(\lambda)$.

En efecto desde $-a$ ponemos dos equilibrios de pendientes $s\pm\lambda$ con entradas independientes del pasado, compartiendo los relojes futuros con la observación. Sus actividades tienen esperanzas condicionales $v(s\pm\lambda)$. Por (CU), los orígenes típicos de la pendiente mayor quedan a la izquierda de los originales, y los de la menor a la derecha, aun comparando destinos vecinos. La separación de los centros es al menos $\kappa a\lambda-1$ y $a\lambda/a^\xi\sim l^{\xi\epsilon}$. Por [G] (OriM) y el intercambio de caminos se encierra la actividad entre ambas salvo una probabilidad $O_M(l^{-M})$ a todo orden. Para la cota superior se cruzan el óptimo de la pendiente mayor al destino derecho con el original al destino izquierdo. Al permutar colas resulta el orden de los gradientes, y se usa que $f$ es creciente. Para la otra cota se intercambian los papeles. El error en segunda norma aun después de condicionar es despreciable por Jensen y Hölder con los momentos locales. Como $v$ es localmente Lipschitz resulta la cota requerida.

En el intervalo $[0,n]$ ponemos $D(t)=\int_0^t(X(u)-cY(u))\,du$. Por (PrimitivaActividad) de la misma nota de borde,
$$
                       \sup_{0\le t\le n}\|D(t)\|_2\le C n^{1+1/p}.
$$
Recordemos que se reemplaza la integral de $X$ por las corrientes centradas ponderadas, con costo $O(\sqrt{nt})$ por compensación. Para $j=\lfloor ct\rfloor$, cada corriente centrada en $i$ es la suma inicial de los gradientes centrados de $i-j+1$ a $i$ más el desvío característico $h_i(t)-h_{i-j}(0)-tv(s)+sj$, de segunda norma $O((1+t)^{1/p})$ por §25.3. En $Y(u)$ se usa el mismo control en diferencias vecinas, con costo $O((1+u)^{1/p})$ por suma por partes y la variación acotada de los pesos. Integrar la suma trasladada con factor $c$ da la misma suma doble, salvo una fracción de un paso de costo $O(n^\nu)$.

Por integración por partes en $D(t)Y(t)$, continuidad de $D$ y estacionariedad,
$$
        n\,\mathbb E[(X-cY)Y]=\mathbb E[D(n)Y(n)]
                    -\int_0^n\mathbb E[D(u)\mathcal L Y(u)]\,du .
$$
A $n$ fijo se compensa la parte martingala por los momentos locales de cuarto orden y Hölder. Por Cauchy y $c$ separado de cero obtenemos
$$
         \mathbb E Y^2\le C_{K,\epsilon}
              (n\log^3(2+n)+n^{\nu+1/p+\epsilon}).
 \tag{ActividadSuaveLog}
$$

### 80.2. Dos aplicaciones, sin iterar hacia el extremo

Tomamos una potencia previa $p>2$ de [G] (Pol), menor que tres. Se fija $\epsilon>0$ tan pequeño que $\nu+1/p+\epsilon<7/6$, posible porque para $p=2$ la suma sin $\epsilon$ vale $7/6$. En particular $\mathbb E Y^2\le C_K n^{7/6}$. Si coinciden los primeros $n$ gradientes en las dos pendientes, los valores no centrados de $Y$ coinciden y las medias distan $\delta n/2$. Por Chebyshev,
$$
         \mathbb P(J_\delta(s)>n)\le C_K/(\delta^2 n^{5/6}),
$$
extendiendo a todo $n\ge2$ con el diádico inferior. Da ajuste para $\gamma=12/5$ y por [I] (Vacio) se dispone de la potencia $17/7$ localmente. Si la potencia previa era mayor se puede disminuir directamente.

En la segunda aplicación con $p=17/7$ se tiene $\nu+1/p=7/12+7/17=203/204$. Tomamos $0<\epsilon<1/204$. Entonces $\mathbb E Y^2\le C_K n\log^3(2+n)$, y el mismo argumento da (VacioLogTres). Todas las ampliaciones compactas son finitas en número y se hacen dentro del intervalo de (CU). Se obtiene también ajuste en la escala $\delta^{-2}\log^3(2/\delta)$, tomando primero $\delta\downarrow0$ a $A$ fijo y luego $A\to\infty$. $\square$

---

<a id="arranque"></a>

## V. Variante que parte de la presión cuadrática

Fuente en [objetivo.md](objetivo.md).

## 83. Control de dependencias desde la potencia dos

**Variante de arranque.** Se puede prescindir de [G] (Pol) en la prueba de §§79–82. Detallamos el argumento porque permite verificar que la primera ganancia de potencia no presupone ninguna mejora del exponente cuadrático. Se conservan las convenciones de §1. El recorrido usa [A] §3 y (Sand), [B] §2, [F] (Pu), (ColPu), (OrdP), (EspP) y el sentido difícil de [I] (Vacio) con la prueba de [auditoría del vacío](auditoria_vacio.md) §§1–5.

### 83.1. Insumos a potencia dos y momentos en el corte

De [A] usamos los equilibrios ordinarios conjuntos, su construcción por relojes pasados, el orden y $\mathbb E f(\eta_0)=v(s)$. Para la presión cuadrática, dado un vector de premios $b$ de soporte viable finito no vacío, sea $U(b)=\mathbb E_h\max_i(h_i+b_i)$, con $h_0=0$ en la entrada. La operación $R_i$ de anteponer una marca de $i$ aumenta $b_i$ en uno y sustituye $b_{i-1}$ por el máximo de su valor y el nuevo $b_i$. Entonces $q_i=U(R_i b)-U(b)\ge0$ y $\sum_i q_i=v(s)$. En efecto al anteponer una losa de duración $u$ el aumento medio es $uv(s)$ por estacionariedad en gradientes, y compensando en tiempo directo es $u\sum_i q_i$ pues el máximo con premios fijos se prueba en cada marca con el perfil ordinario previo. Sólo interesan las filas del soporte y el aumento se domina por $f$ local. Explorando hacia atrás desde un destino, los saltos de $U$ son así no negativos de suma de tasas ponderadas $v(s)$. La exponencial compensada, localizando a conos finitos y usando Fatou como en [B] §2, da con Jensen
$$
       0\le\Delta_\theta(s)\le e^{\theta v(s)}-1-\theta v(s)
                           \le C_K\theta^2,\qquad 0<\theta\le1.
$$

Esto activa [F] §§2 y 5 para $p=2$. En particular los testigos de [candidato estricto](candidato_estricto.md) §§3–4 para un sitio determinista se pueden usar ya con $\alpha=4/5$ en la prueba de [persistencia en una ventana](persistencia_ventana.md) §1. Para evitar depender del caso base ponderado de esa prueba, verificamos aquí lo que hace falta para (MomentosCorte).

Sea una lista determinista finita de suplementos $b_i$ y $N_z$ el número de sitios con puntaje $h_i+b_i$ a distancia $\le z$ del máximo. Para $m\ge1$ entero tomamos $A_m=\sup_z(1+z)^{-d_m}\mathbb E N_z^m$ para esa lista, inicialmente finito, con $d_0=0$ y $d_m>20(1+3d_{m-1})$. En la expansión por tuplas de $m$ sitios la prueba de (RecienteTupla), (GradienteTupla) y (TuboTupla) de la referencia vale con esos pesos uno. En detalle, al retroceder la entrada de todos los candidatos en una duración $u$ basta aumentar el déficit en el máximo de los $m$ crecimientos individuales, por monotonía del máximo de la lista. En la cuenta de palabras de (RecienteEstricto) se usa por ello una unión sobre $m$ extremos y sobre sus $O(m u')$ gradientes vecinos donde $u'$ es la cota de la clase de cobros. El momento auxiliar de un gradiente en una posición determinada por la tupla se elige de orden $>d_m+2$. Se absorbe con los testigos a $p=2$ exactamente como en (GradienteEstricto). Los tubos usan $1-4(1-4/5)>0$. En particular bajo la suma de tuplas a déficit $z$ se pueden descartar con costo $O_b(T^{-b})(1+z)^{d_m}A_m$ para todo $b$ los fallos de tubo de longitud $T$, de conteos recientes con cola exponencial y de gradientes de módulo mayor que $T$ a antigüedad $T$, aun en una cantidad polinómica de desplazamientos.

Para cada tupla realzamos el último sitio como en §81.2 con $T=\lceil T_*(1+z)^{20}\rceil$, tasa $12(1+z)/T$ y tubo de exponente $4/5$. El costo cuadrático de la tasa por el volumen es $O(T^{-1/10})$. La densidad mayor que dos se descarta en la realización aumentada como fallo de la prueba auxiliar sobre la tupla original. Con probabilidad al menos $1/2$ salvo los fallos indicados el máximo sube estrictamente, de modo que el nuevo ganador elegido está a distancia $\le10T$ del último sitio. Además el máximo sube a lo sumo $CT^2$, por el cono, los cobros hacia los sitios próximos y los gradientes en la entrada, como en §81.2. Los otros $m-1$ candidatos no bajan y quedan a déficit $\le z+CT^2$. Al volver a la ley ordinaria con densidad $\le2$ se suman los posibles últimos sitios alrededor de un solo ganador. Queda
$$
 \tfrac12\mathbb E N_z^m
   \le C T\,\mathbb E N_{z+CT^2}^{m-1}
               +C_bT^{-b}(1+z)^{d_m}A_m .
$$
Con $N_u^0=1$, por inducción, división por $(1+z)^{d_m}$ y $T_*$ grande, se absorbe el último término y $A_m$ es uniformemente acotada sobre las listas. Con el mismo control de gradientes en las tuplas, se aplica [predicción del bit](prediccion_bit.md) §9.1 a la lista de premios futuros fijada para obtener (MomentosCorte). La condicional en esa lista no utiliza información de la entrada. La extinción y el resto en [extinción de marca](extincion_marca.md) §§1–2 usan ya (DensidadMonge) de §22 con $p=2$. Esto completa las dependencias de §79 sin (Pol).

### 83.2. Primera aplicación de la comparación con $p=2$

En §80.1 los controles de tubos y orígenes a la escala con margen se deducen directamente de las pruebas ordinarias de [candidato estricto](candidato_estricto.md) §§3–4, sin peso. Basta en la duración $a=\lfloor l^{1/\xi-\epsilon}\rfloor$ usar exponente de tubo $\xi+\xi\epsilon/4$, ya que $a^{\xi+\xi\epsilon/4}=o(l)$ y $a\lambda\sim l$. El argumento vale en $p=2$. La cota característica de §25.3 también vale allí. En efecto, para tiempo $t\ge1$ sean $U=t^{1/p}$, $R=\sqrt{tU}$ y $m=\lfloor ct\rfloor$. Para $t\ge t_0(K)$ las pendientes $s\pm U/R$ y la velocidad $m/t$ pertenecen a los márgenes interiores correspondientes. El déficit de $h_m(t)-h_0(0)+sm-tV$ se controla en segunda norma por $CU$ mediante [F] (Pu), con $b=\varepsilon/U$ y $M=C b^{p-3}$. La falta de acceso se absorbe por el cono exponencial y la vertical desde $m$ con los momentos de [F] (EspP). Para el exceso, los máximos lineales a pendientes $s\pm U/R$ aportan $O(U)$ en segunda norma por (ColPu), pagando $O(U)$ de curvatura. Resta el máximo en $i$ de
$$
             h_i(0)-h_0(0)+si-(U/R)|i|.
$$
En $|i|\le2^j R$ la oscilación sin penalización tiene norma $q$ a lo sumo $C_q2^{j\nu}U$ para $q$ grande por (EspP) y subdivisión diádica. Al descontar $2^{j-1}U$ en cada corona, las segundas normas positivas son sumables por Hölder y Markov, pues $\nu<1$. En $1\le t<t_0(K)$ basta la suma de un número acotado de gradientes y una corriente en un intervalo acotado. Para esta última, los momentos de todo orden siguen de Hölder con el número de marcas y de Mecke aplicado a la suma de las potencias de las amplitudes locales. Así se justifica la misma primitiva temporal.

En (ActividadSuaveLog) usamos ahora $\epsilon=1/1000$ y $p=2$. El resultado es $\mathbb E Y^2\le C_K n^{2b_*}$ para el peso triangular con $b_*=3503/6000$. Sale el ajuste con $\gamma_*=1/(1-b_*)=6000/2497$ como en §80.2. La contrapositiva probada en [auditoría del vacío](auditoria_vacio.md) §§1–5 da presión a $p_*=2/b_*-1=8497/3503$. En la segunda aplicación
$$
            b_*+1/p_*+1/1000<1,
$$
así que se obtiene (VacioLogTres) y luego la potencia $11/4$ por la misma contrapositiva. Los únicos usos del sentido difícil de (Vacio) hasta aquí se hacen para exponentes estrictamente menores que tres. A partir de este punto se aplican §§81–82 sin modificaciones, ahora con los tubos de §81 sólo después de contar con $11/4$. $\square$

---

<a id="relativo"></a>

## VI. Rareza relativa con una arista prefijada

Fuente en [candidato_estricto.md](candidato_estricto.md).

## 1. Ley y normalización

Trabajamos en el equilibrio ordinario bilateral de pendiente $s$ de un compacto interior $K$, con $c=v'(s)$, y con permanencia del ancla durante cada comparación. Fijamos $n\ge1,N>0$. En cada corte determinista $v\in[-N,0]$ condicionamos por los relojes futuros $(v,0]$, que denotamos por $\mathcal G_v$. Dados éstos, $B_k^F,B_k^G$ son los premios futuros **sin centrar** desde $k$ a los sitios $0,n$ en cero, con $-\infty$ si falta acceso. En la arista $i,j=i+1$ pedimos
$$
 J_i(v)=\{B_i^F,B_j^G\text{ finitos},\
            B_i^F+B_j^G>B_i^G+B_j^F\}.
$$
Se puede añadir cualquier otra restricción medible en $\mathcal G_v$. En particular se puede prescribir que un nivel de esa información separe estrictamente o con la convención de [extinción de marca](extincion_marca.md) §3 las dos diferencias de premios $B^G-B^F$. No condicionamos en la posición de un ganador del equilibrio.

En $J_i(v)$ y para cualquier perfil $h$ escribimos
$$
 b_{i,k}=\max(B_k^F-B_i^F,B_k^G-B_j^G),\qquad
 M_i(h)=\max_k(h_k+b_{i,k}),\qquad
 D_i(h)=M_i(h)-h_i .
$$
La lista de precios finitos es casi seguramente finita por los conos de acceso. No es necesario que $b_{i,i}=0$. Basta $b_{i,i}\ge0$. En el perfil $h(v)$ la condición $D_i(h(v))\le z$ equivale exactamente a
$$
              F-h_i(v)-B_i^F\le z,\qquad G-h_i(v)-B_j^G\le z .
$$
En particular la segunda desigualdad usa $h_i$, no $h_j$. Para familias de variables no negativas $X=(X_i(v))$ ponemos
$$
 \mathcal I_z(X)=\int_{-N}^0\mathbb E\sum_i
             \mathbf1_{J_i(v)}\mathbf1_{\{D_i(h(v))\le z\}}X_i(v)\,dv ,
 \qquad A=\sup_{z\ge0}\frac{\mathcal I_z(1)}{(1+z)^d}
$$
con $d>0$ fijo arbitrario. A $n,N$ fijos es finito pues el número medio de orígenes con acceso al primer destino es $1+|v|$. La evolución de entrada se puede remontar tanto como haga falta, incluso antes de $-N$.

### 1.1. Retroceder la entrada sin cambiar la lista

Para $L\ge0$ determinista, dentro de la integral se puede usar $D_i(h(v-L))$ en lugar de $D_i(h(v))$, conservando $v$, $J_i(v)$ y todos los $b_{i,k}$, si los observables restantes se trasladan al mismo tiempo de entrada y sólo usan ese perfil en diferencias y $\mathcal G_v$. En efecto ambos perfiles en diferencias tienen la misma ley, independiente de $\mathcal G_v$. Esta sustitución es una igualdad de esperanzas a $v$ fijo. No se desplazan las fechas de los premios futuros ni los extremos de integración.

## 2. Testigos recientes y gradientes

Sea $L\ge1$ y $E_i(v)$ un evento tal que en $J_i(v)$
$$
    \mathbb P(E_i(v)\mid\mathcal G_v\vee\mathcal F_{v-L})
                                      \le\delta,\qquad 0\le\delta\le1,
$$
donde $\mathcal F_{v-L}$ es el pasado hasta $v-L$. Se permite aleatorización adicional independiente. En particular, basta que el evento sólo mire la losa $(v-L,v]$ y auxiliares independientes con la cota indicada a futuro fijo. No se exige independencia entre ensayos. Entonces
$$
 \boxed{\displaystyle
   \mathcal I_z(\mathbf1_E)
     \le C_{K,d}\sqrt{\delta}\,(1+L)^{d+2}(1+z)^d A .}
 \tag{RecienteEstricto}
$$
Para cualquier elección de índices enteros $k_i(v)$ medible en $\mathcal G_v$, y $w\ge0$, $\ell\ge0$ deterministas, se tiene además
$$
 \boxed{\displaystyle
   \mathcal I_z(\mathbf1_{\{|\eta_{k_i(v)}(v-\ell)|>w\}})
       \le C_{K,d}(1+\ell)^{d+2} e^{-c_{K,d}w}(1+z)^d A .}
 \tag{GradienteEstricto}
$$
Las constantes son independientes de los horizontes y de la arista. Si se elige un sitio después de observar los relojes de la losa, se puede usar una unión sobre un conjunto de sitios permitido por la información futura.

**Prueba.** Sea $m>d+2$ fijo. Introducimos
$$
 B=\sup_{z\ge0,\,k}
     \frac{\mathcal I_z((1+|\eta_{k_i(v)}(v)|)^m)}{(1+z)^d},
$$
donde $k$ recorre las elecciones medibles en el futuro de cada corte, conjuntamente medibles en los parámetros. Es finito por independencia del perfil, los momentos locales de [F] (EspP) y la cota del tamaño medio del cono. Vale $A\le B$.

Sea $P_i$ el mayor número de marcas cobrables por un camino con origen libre en $v-L$ y extremo $(i,v)$. Por [A] (Cam), condicionalmente en $\mathcal G_v\vee\mathcal F_{v-L}$, su cola en $u\ge16 L$ es a lo sumo $C e^{-c_1 u}$. Dividimos en $P_i\le u_0=\lceil16L\rceil$ y $u/2<P_i\le u$ con $u=2^a u_0$, $a\ge1$. En cada clase con extremo superior $u$, reteniendo la misma ancla desde $v-L$,
$$
 M_i(h(v))\ge M_i(h(v-L)),\qquad
 h_i(v)\le h_i(v-L)+u(1+Y_i),\quad
 Y_i=\max_{0\le b<u}|\eta_{i-b}(v-L)|.
$$
La primera desigualdad usa los caminos verticales. La segunda usa que cada origen posible está entre $i-u$ e $i$. Así el candidato observado exige en la entrada
$$
                  D_i(h(v-L))\le z+u(1+Y_i).
$$
La condición del lado izquierdo con el umbral indicado es medible en $\mathcal G_v\vee\mathcal F_{v-L}$. Para sumar su probabilidad con $J_i(v)$ basta la sustitución de §1.1. En $Y_i\le1$ usamos $A$, y en $2^{b-1}<Y_i\le2^b$ con $b\ge1$ usamos $B$ y la unión sobre los $u$ índices. Así el costo después de la suma e integración es a lo sumo
$$
 A(1+z+2u)^d+
 u B \sum_{b\ge1} 2^{-m(b-1)}(1+z+u(1+2^b))^d
                  \le C(1+u)^{d+1}(1+z)^d B .
$$
Antes de sumar, la probabilidad condicional de la clase y $E_i(v)$ se acota por $\delta$ en la clase inicial y por $C\sqrt{\delta}\,e^{-c_2u}$ en las restantes, por la cota de $P_i$ y el mínimo de ambas probabilidades. Por tanto se multiplican las cotas anteriores por esos factores. Al sumar en las clases resulta (RecienteEstricto) con $B$ en lugar de $A$.

Para retirar $B$ se usan los testigos del gradiente de [premio espacial](premio_espacial.md) §1.1, que no llevan peso. En un sitio determinista la excedencia de $w$ suficientemente grande en módulo se cubre, salvo un conjunto nulo, por un número acotado de eventos por nivel $b\ge0$, de duración hasta $C L_0^{b+1}w$ y probabilidad
$$
                 \le C (1+L_0^b w)^2 e^{-c_3 w2^b}.
$$
Aquí $L_0>1$ es fijo. El sitio puede elegirse por $\mathcal G_v$ ya que las pruebas sólo usan relojes hasta el instante observado $v-\ell$ y la elección queda fija al condicionar. Aplicamos la versión recién probada con $L=\ell+C L_0^{b+1}w$ aumentado a uno si hiciera falta. La suma es a lo sumo $C(1+\ell)^{d+2}e^{-c_4w}(1+z)^d B$. Con $\ell=0$ integramos desde $w_0$ contra $m(1+w)^{m-1}$, escogiendo $w_0$ tan grande que el coeficiente de $B$ sea menor que $1/2$. Hasta $w_0$ usamos $A$. Al tomar supremos se obtiene $B\le C A+B/2$. Esto prueba las dos cotas, ampliando la constante también para $w$ acotado. $\square$

## 3. Confinamiento relativo

Sea $p$ una potencia de presión disponible en una ampliación del compacto, admitiendo $p=2$. Fijemos
$$
      \xi=(p+1)/(2p)<\alpha<1,\qquad \beta=2p/(p-1).
$$
Hay $D<\infty$ tal que, para $S\ge1$ entero y $k_i(v)$ como en §2, si $U_i(v,S)$ es el evento de existencia de un óptimo de equilibrio hacia $(k_i(v),v)$ que sale en la losa de longitud $S$ de la banda
$$
       |x-k_i(v)+cu|\le D S^\alpha\qquad
                  \text{al tiempo }v-u,\quad 0\le u\le S ,
$$
entonces para todo $q>0$
$$
 \boxed{\displaystyle
       \mathcal I_z(\mathbf1_U)\le C_{K,d,q} S^{-q}(1+z)^d A .}
 \tag{TuboEstricto}
$$
Se puede usar en particular $k_i(v)=i$. Al tomar $p=2$ basta cualquier $\alpha>3/4$ menor que uno.

**Prueba.** Usamos la cobertura por testigos de [premio espacial](premio_espacial.md) §§2.1–2.2, antes de sumar sobre los candidatos. Recordamos el control de sus parámetros. Por traslación fijamos el extremo en cero y escribimos $a=S^{\alpha-1}$, $j_*=-\lfloor cS\rfloor$. En la entrada $v-S$, para $-3S\le j\le0$ se pide
$$
 |h_j-h_{j_*}+s(j-j_*)|\le C_1(Sa^2+a|j+cS|).
$$
Para cada fila, si $b_*=|j-j_*|>0$, (TestigoPremio) cubre el fallo por pruebas de nivel $l\ge0$ hasta esa entrada, de duración $\le L_0^{l+1} t_*$ con $t_*=C_0\max(S,b_*/a)$, y probabilidad $\le C(1+L_0^l t_*)^2\exp(-c_5 t_* a^\beta 2^l)$. Son pruebas en relojes. Se obtienen comparando rectas de pendientes $s\pm\theta^l a$ a horizontes $L_0^l t_*$ con $L_0\theta^\beta\ge2$. El paso al equilibrio en esa cobertura es por promediar los horizontes iniciales y conservar las pruebas de cada lista finita de niveles.

En la losa se pide el cono inverso de tamaño $\le3S$ y se controlan los máximos lineales por encima de su forma con error $Sa^2$ en las dos partes de cada corte entero, para cada fila del cono y para las pendientes $s,s\pm D_1a$ con $D_1>C_1+1$ fijo. Se pide la cota inferior del máximo total a $s$ con el mismo error. Por [F] (ColPu) y el cono, el conjunto de fallos de la losa tiene probabilidad $\le C(1+S)^C\exp(-c_6 S a^\beta)$ a $S$ suficientemente grande. En los éxitos, para una trayectoria desde $j$ hasta cero que pasa por $x$ a edad entera $u$, se resta del premio inclinado la penalización $D_1 a(|x-j-c(S-u)|+|x+cu|)$ a costo $O(Sa^2)$, usando la cota cuadrática de (CU) al variar la inclinación. Para el óptimo lineal total esto obliga a $|j+cS|\le C Sa$. Valorado con la entrada ordinaria, este competidor da al menos $h_{j_*}+sj_*+Sv(s)-CSa^2$, donde $v(s)$ denota el flujo. Para toda otra trayectoria la corrección de entrada se absorbe en la penalización dejando al menos $a|x+cu|$. Así los óptimos de equilibrio satisfacen la banda en los cortes enteros. La monotonía de los avances da todos los tiempos ampliando $D$.

Cada testigo de entrada admite (RecienteEstricto) con duración $S+L_0^{l+1} t_*$. Los fallos de losa la admiten con duración $S$. Condicionalmente en $\mathcal G_v$ el sitio de prueba está fijo, por lo que las probabilidades indicadas son también cotas condicionales al inicio de cada duración. Para las filas de la entrada se puede usar una cota común $t_*\le C S/a$ para las duraciones y prefactores, y $t_*\ge C_0 S$ para el exponente. Basta sumar sobre los $O(S)$ desplazamientos y los niveles. Los factores polinómicos se absorben porque $S a^\beta=S^{1-\beta(1-\alpha)}$ crece como potencia estricta. Esto da (TuboEstricto), usando la definición de $A$ para las duraciones acotadas. $\square$

**Alcance.** Todas las cotas son relativas al mismo $A$ de §1. El argumento usa que $J_i(v)$ y los precios permanecen fijos al revelar los relojes de la entrada. No autoriza conservar una posición de ganador elegida mirando el perfil de entrada al modificar esos relojes.

### 3.1. Destino anterior al corte de la lista

Con $\ell\ge0$ determinista, sea $U_i(v,S,\ell)$ el mismo fallo para el destino $(k_i(v),v-\ell)$, en la losa desde $v-\ell-S$ hasta $v-\ell$. La banda a edad $u$ es ahora $|x-k_i(v)+cu|\le DS^\alpha$ al tiempo $v-\ell-u$, para $0\le u\le S$. Se mantiene la prueba de candidato en $v$. Para todo $q>0$ se tiene
$$
 \boxed{\displaystyle
       \mathcal I_z(\mathbf1_{U(\cdot,S,\ell)})
           \le C_{K,d,q}(1+\ell)^{d+2}S^{-q}(1+z)^d A .}
 \tag{TuboAnteriorEstricto}
$$
En efecto cada prueba de relojes en §3 con duración $L$ hasta el destino usa ahora la ventana de duración $L+\ell$ hasta $v$. Su probabilidad condicional en $\mathcal G_v$ y en el pasado hasta $v-\ell-L$ sigue acotada por el mismo mayorante. En (RecienteEstricto) el nuevo costo se acota usando $1+L+\ell\le(1+L)(1+\ell)$, antes de sumar. La constante no depende del índice elegido por el futuro. El argumento admite también edades medibles en $\mathcal G_v$ acotadas por una cota determinista $\ell_*$, pagando el factor $(1+\ell_*)^{d+2}$, ya que se puede usar la ventana determinista de duración $L+\ell_*$ en cada prueba.

En particular sirven $\alpha=69/100$ y $p=11/4$ por [objetivo](objetivo.md) §80. Entonces $\xi=15/22<69/100$ y $1-\beta(1-\alpha)=9/350>0$. Este uso de §80 es posterior a la cota logarítmica. Los apartados anteriores para $p=2$ no la requieren.

## 4. Verificación de los testigos con horizontes deterministas

Damos un cierre directo para los dos testigos utilizados. Permite evitar el horizonte final variable en la prueba de [premio espacial](premio_espacial.md). Usamos [F] (ColPu), (OrdP), (EspP) en un compacto ampliado. Recordemos el paso de [F] a la ley ordinaria. El perfil inicial redondeado $\lfloor-s i+U\rfloor$ con fase uniforme independiente es espacialmente estacionario en gradientes. Para $c=v'(s)$ la convexidad de $v$ y (CU) hacen de $s$ el único minimizador de $v(r)-cr$, ya que otro daría un tramo afín con extremo en $s$. En el promedio de las leyes de gradientes sobre $[0,H]$ todo límite es un minimizador de [A] §3 por (MinE), estacionariedad del límite y Fatou para los costos positivos en las dos partes del gradiente. Por descomposición según densidad y unicidad del minimizador escalar tiene densidad determinista $s$. La unicidad en esa densidad por [A] (Can) identifica el límite ordinario. En particular las cotas uniformes sobre horizontes suficientemente grandes de [F] §5.4, tras el redondeo, pasan a las diferencias de sitios fijos por la topología discreta de los gradientes. Aquí se usa convergencia de promedios para (EspP), sin afirmar convergencia a horizonte exacto.

Para la cobertura de fallos en el equilibrio se puede proceder como sigue. En tiempo final cero, para dos sitios $x,x+m$ con $m\ge1$, escribimos $Y$ para su diferencia de alturas ordinarias, izquierda menos derecha, y $Y_t^r$ para la de la recta real de pendiente $r$ a horizonte $t$ en los mismos relojes. Sean $\kappa,\theta,L_0$ de [F] (OrdP). Fijemos $0<a\le a_*$ pequeño, $t\ge1$, $m\le\kappa at/4$, $ta^\beta\ge1$, y pongamos
$$
 t_j=L_0^j t,\qquad a_j=\theta^j a,\qquad
 L_0\theta^\beta\ge2 .
$$
Además de las dos comparaciones de (OrdP) en cada nivel $j$, pedimos en el nivel inicial que los cuatro máximos lineales hacia los dos extremos a pendientes $s\pm a$ disten de sus centros en a lo sumo $ta^2$. Cada fallo es un ensayo en los relojes de las últimas $L_0^{j+1}t$ unidades, con probabilidad $\le C\exp(-c_7 2^j t a^\beta)$ por [F] (ColPu) y (OrdP). En efecto $R_t(ta^2)=ta^\beta$ en la notación de [F] §5 y $t_j a_j$ es creciente.

Fuera de la unión de estos fallos y de un nulo se tiene
$$
                     |Y-sm|\le am+2ta^2 .
 \tag{TestigoEstricto}
$$
Para cerrar las comparaciones hasta un nivel $J$, comparamos allí las dos rectas a pendientes $s\pm a_J$ con el equilibrio de pendiente $s$, todos con la misma duración $t_J$. Los desplazamientos desde los extremos de las rectas difieren de $ct_J$ en el sentido indicado por el signo en al menos $3\kappa a_J t_J/4$, salvo error que tiende a cero por (ColPu) y la comparación con $s$ de [F] §5.3. Los desplazamientos de los óptimos ordinarios hacia ambos extremos distan de $ct_J$ en menos de $\kappa a_J t_J/4$ con probabilidad tendiente a uno. En efecto a horizonte $u$ sus errores divididos por $u^\xi$ forman una familia ajustada por el argumento de [objetivo](objetivo.md) §22.2, y
$$
           a_J t_J^{1-\xi}=(t_J a_J^\beta)^{1/\beta}\longrightarrow\infty .
$$
Para esa sola afirmación de ajuste se compara con el puente desde el origen característico, usando [F] (MedPu) y el cono para su falta de acceso. Los dos máximos lineales a pendientes $s\pm u^{\xi-1}$ penalizan todo desplazamiento de error $\ge D u^\xi$ en $D u^{1/p}$ a costo $O_{\mathbb P}(u^{1/p})$ por (CU) y (ColPu). En cada corona de radio $2^j D u^\xi$ la oscilación centrada de la entrada tiene primera norma $\le C(2^jD)^{2/(p+1)}u^{1/p}$ por (EspP) y subdivisiones diádicas. En estas subdivisiones se usa en cada nivel $l$ el máximo de $O(2^l)$ incrementos en norma de orden $q>(p+1)/2$, lo que da una serie de razón $2^{1/q-2/(p+1)}$. Markov y la suma geométrica en $j$ bastan.

Como $m\le\kappa a_J t_J/4$, los orígenes así comparados fuerzan el cruce entre la recta superior al extremo derecho y el equilibrio al izquierdo, y el cruce opuesto entre la recta inferior y el equilibrio. El intercambio da $Y_{t_J}^{s-a_J}\le Y\le Y_{t_J}^{s+a_J}$. El fallo de esta última comparación, que puede consultar el equilibrio, tiene probabilidad tendiente a cero. Por (OrdP) en los niveles anteriores y el ensayo inicial, la probabilidad de que fallen (TestigoEstricto) y ninguno de los ensayos en relojes es por tanto cero al hacer $J\to\infty$. No hay que multiplicar la probabilidad del fallo de cierre por un peso de candidatos antes de tomar el límite. La inclusión casi segura obtenida en un sitio determinista basta por unión numerable sobre sitios y Tonelli en el corte.

Para el testigo de §3 se usa $a=S^{\alpha-1}$ y $t=C_0\max(S,m/a)$, eligiendo $C_0$ grande. Para §2 basta $m=1$, $a$ pequeño fijo, $t$ proporcional a $w$ con un factor fijo que haga $a+2ta^2\le w/2$ y luego $w$ grande para absorber $|s|$. Así se recuperan los dos tipos de testigos, incluso sin los prefactores polinómicos de sus mayorantes.

---

<a id="encuentros"></a>

## VII. Dos máximos de lado y caminos en una banda angosta

Fuente en [extincion_marca.md](extincion_marca.md).

## 3. Dos máximos no decrecientes

Consideremos una trayectoria de alturas enteras en cualquier losa finita, con dos destinos $0,n$ al final y alturas terminales $F,G$. Sea $v$ un corte. Escribimos $B_i^F,B_i^G$ para los **premios futuros sin centrar** desde la fila $i$ en el corte a esos destinos, con valor $-\infty$ sin acceso. En la notación de [predicción del bit](prediccion_bit.md) §8.3 se suman por tanto $F,G$ a los respectivos $B$. Fijemos un entero $\ell$, que puede elegirse en función de la realización si se mantiene fijo mientras se mueve el corte. En los sitios $i\le n$ usamos los conjuntos
$$
 {\cal L}_\ell=\{i:B_i^F+\ell\ge B_i^G\},
 \qquad
 {\cal R}_\ell=\{i:B_i^F+\ell<B_i^G\}.
$$
Son un intervalo izquierdo y uno derecho. En efecto los accesos a $G$ forman un intervalo que termina en $n$. Si $i<j$ con $i\in{\cal R}_\ell$ y $j\in{\cal L}_\ell$, se tendrían los accesos cruzados y, por intercambio de colas,
$$
                  B_i^F+B_j^G\ge B_j^F+B_i^G,
$$
contrario a las comparaciones del nivel. En la convención de $\cal L$ se incluyen los sitios desde los cuales no hay ninguno de los dos accesos.

Si $h$ es la altura al corte, ponemos
$$
     L_\ell(v)=\max_{i\in{\cal L}_\ell}(h_i+B_i^F),
     \qquad
     R_\ell(v)=\max_{j\in{\cal R}_\ell}(h_j+B_j^G).
$$
Admitimos máximo $-\infty$. Entonces
$$
  \boxed{\displaystyle
       L_\ell(v),\ R_\ell(v)
        \ \text{son no decrecientes al avanzar }v .}
       \tag{MaximosNivel}
$$
En particular están acotados superiormente por $F,G$, respectivamente.

**Prueba.** Se cruza una marca en $j=i+1\le n$. Antes de la marca se usan las alturas $h_i,h_j$ y después las alturas $h_i,1+\max(h_i,h_j)$. Los premios futuros $B$ sin tilde en las fórmulas siguientes corresponden a después de la marca. Los de antes son
$$
    \widetilde B_i^A=\max(B_i^A,1+B_j^A),\qquad
    \widetilde B_j^A=1+B_j^A
           \qquad(A=F,G).
$$
Ninguna otra fila cambia. Si después ambas filas son del mismo lado, antes también lo eran y el máximo de los dos puntajes del lado se conserva. Si después $i\in{\cal L}_\ell$, $j\in{\cal R}_\ell$, hay dos casos.

* Si $i$ ya era del lado izquierdo, entonces $\widetilde B_i^F=B_i^F$. En efecto el valor $1+B_j^F$ por sí solo no compensa $1+B_j^G$ con el suplemento $\ell$. Por tanto $L_\ell$ se conserva. El valor de la fila $j$ a la derecha sólo puede aumentar.
* Si $i$ era del lado derecho, entonces $\widetilde B_i^G=1+B_j^G$, pues $B_i^G\le B_i^F+\ell$. El máximo de las dos filas a la derecha antes de la marca es el valor en $j$ después. Por tanto $R_\ell$ se conserva y la izquierda incorpora un candidato nuevo.

Las marcas a la derecha de $n$ son irrelevantes. En una losa de Poisson basta trabajar en el cono finito de los dos destinos. El mismo razonamiento funciona con una cantidad finita de marcas artificiales ordenadas. $\square$

Para un nivel dado, a cada aumento estricto de $L_\ell$ en una marca $v$ con valor posterior finito asociamos la lista de enteros
$$
        F-L_\ell(v)\ \le k < F-L_\ell(v-).
$$
Si el valor anterior es $-\infty$, la lista contiene todos los enteros por encima de su extremo inferior, incluyéndolo. Las listas de las distintas marcas son disjuntas por (MaximosNivel). Para toda sucesión sumable $w_k\ge0$,
$$
     \sum_{v:\ L_\ell(v)>L_\ell(v-)}
         \ \sum_{F-L_\ell(v)\le k<F-L_\ell(v-)}w_k
                       \le \sum_{k\ge0}w_k .
     \tag{ListasNivel}
$$
El nivel $\ell=G-F-1$ resulta útil porque lo determina la misma pareja terminal para todos los cortes. En ese caso $R_\ell=G$ en todo corte, ya que cualquier ganador de $G$ tiene $B_i^G-B_i^F\ge G-F$ si hay acceso a ambos destinos.

## 4. El nivel de una palabra de sólo dos marcas

Fijemos $j=i+1$. Usemos $h$ antes de la palabra y $B$ después de ella, sin centrar. Las alturas $F,G$ sin prima corresponden a omitir la palabra. Sean $H_k=1+\max(h_{k-1},h_k)$ y
$$
 a_A=H_i+B_i^A-A,\qquad b_A=H_j+B_j^A-A
              \qquad(A=F,G),\qquad \tau=1+H_i-H_j .
$$
Como en [predicción del bit](prediccion_bit.md) §8.3, escribimos
$$
 x=b_F^+-a_F^+,\qquad
 d=(\tau+b_F-\max(0,a_F,b_F))^+,\qquad
 e=(\tau+b_G-\max(0,a_G,b_G))^+ .
$$
Si la contribución a (DeslizarActividad) es positiva se tiene $x<0$ y $e>d$. En particular $a_F>0$, $B_i^F,B_j^G$ son finitos y $H_i>h_j$. Insertemos la palabra $i,j$ en ese orden sin otras marcas intermedias. Los nuevos premios finales son
$$
       F'=H_i+B_i^F+d,\qquad G'=1+H_i+B_j^G,
       \qquad d=(1+B_j^F-B_i^F)^+ .
$$
En efecto para el primer destino gana $i$ entre las inserciones simples y la pareja da el suplemento $d$. Para el segundo gana estrictamente la opción que va de $i$ a $j$.

**Proposición.** Con el nivel fijo $\ell=G'-F'-1$, al cruzar la segunda marca $j$ resulta
$$
 \boxed{\displaystyle
       F'-L_\ell(v)=d,\qquad
       F'-L_\ell(v-)\ge d+a_F .}
       \tag{NivelPareja}
$$
Aquí $v-$ indica el corte inmediatamente después de la primera marca y $v$ el posterior a la segunda. La lista de (ListasNivel) incluye los $a_F$ enteros $d,\ldots,d+a_F-1$. Se pueden omitir las $d$ marcas adicionales de [predicción del bit](prediccion_bit.md) §10 para este conteo.

**Prueba.** Después de la segunda marca,
$$
       B_i^G+\!H_i\le G'-e,\qquad
       B_j^F+1+H_i\le F'.
$$
La primera se debe a $G'=G+\max(0,a_G,b_G)+e$ y la segunda a la fórmula de $d$. Por ello
$$
      B_i^G\le B_i^F+G'-F'+d-e\le B_i^F+\ell ,
      \qquad B_j^G>B_j^F+\ell .
$$
Antes de la segunda marca se tiene
$$
     \widetilde B_i^G=1+B_j^G=G'-H_i,\qquad
     \widetilde B_i^F=B_i^F+d=F'-H_i.
$$
Así $i$ pasa de la derecha a la izquierda. El máximo izquierdo anterior considera sólo filas $k<i$, cuyas alturas al corte y premios posteriores a la palabra no se modificaron. Es a lo sumo $F$. El posterior incorpora $H_i+B_i^F=F+a_F>F$ y ningún otro candidato. Esto da (NivelPareja), incluidos los casos en que falta alguno de los accesos cruzados. $\square$

**Alcance.** (ListasNivel) es una cota determinista en un mismo ambiente. (NivelPareja) la activa en el ambiente modificado por la palabra. La suma de ensayos de inserción en distintos tiempos usa, a priori, ambientes modificados diferentes. No se identifica esa suma con la de (ListasNivel) sin una comparación de leyes.

## 5. Orden de los encuentros en una losa sin aumentos

**Lema determinista.** En una losa $[u,v]$ y al nivel fijo $\ell$, supongamos que $L_\ell,R_\ell$ son finitos en el corte final y no aumentaron durante la losa. Escribamos $L,R$ para esos valores constantes. Hay trayectorias $P_L,P_R$ desde sendos orígenes $a,b$ en el corte $u$ que realizan esos máximos en todos los cortes, en los lados respectivos. Sus prefijos son óptimos para la altura ordinaria. Se las puede tomar como los tramos de cualesquiera óptimos hacia $F,G$ desde dos orígenes que realizan los respectivos máximos al inicio de la losa.

Sea $\chi$ cualquier trayectoria que realice la altura ordinaria en algún sitio al final de la losa, con el perfil $h(u)$ como entrada. Para $A=L,R$, sea $E_A$ el conjunto de instantes de encuentro de $P_A$ con $\chi$ en la losa. Si una marca está presente, se distinguen el instante inmediatamente anterior y el inmediatamente posterior, en ese orden. Entonces
$$
 \boxed{\begin{aligned}
      R-L\le\ell \quad&\Longrightarrow\quad
        t_L<t_R\quad\text{para todo }(t_L,t_R)\in E_L\times E_R,\\
      R-L>\ell \quad&\Longrightarrow\quad
        t_R<t_L\quad\text{para todo }(t_L,t_R)\in E_L\times E_R.
 \end{aligned}}
 \tag{OrdenEncuentros}
$$
Así, para cualquier partición en dos subintervalos consecutivos de duraciones positivas, al menos uno de los dos caminos evita a $\chi$ en un subintervalo entero. Las duraciones pueden ser desiguales y el punto de corte puede incluirse en ambos subintervalos. En particular no hay costo por escoger un óptimo auxiliar usando toda la realización.

**Prueba.** Elijamos $a\in{\cal L}_\ell(u)$ y $b\in{\cal R}_\ell(u)$ que realizan $L,R$, y óptimos desde ellos a los destinos correspondientes. El primero permanece a la izquierda. Si en un corte intermedio pasase por un sitio $k$ del lado derecho, la misma ruta hasta $k$ y la continuación óptima de allí a $G$ darían $B_a^G(u)>B_a^F(u)+\ell$. El segundo permanece a la derecha porque un sitio izquierdo permitiría del mismo modo $B_b^G(u)\le B_b^F(u)+\ell$. En particular los dos caminos no se encuentran. En cada corte el prefijo del primero debe llevar la altura ordinaria en su sitio. Cualquier mejora aumentaría $L_\ell$ en ese corte, contra la hipótesis. La misma prueba se aplica al segundo. También todo prefijo de $\chi$ realiza la altura ordinaria por optimalidad.

Si $t_L\le t_R$, seguimos $P_L$ desde $a$ hasta el encuentro, luego $\chi$ hasta el encuentro con $P_R$, y finalmente $P_R$ hasta $G$. En cada empalme la altura acumulada de los dos prefijos coincide con la altura ordinaria. Por tanto
$$
       R\le h_a(u)+B_a^G(u)
          \le h_a(u)+B_a^F(u)+\ell=L+\ell .
$$
Si $t_R\le t_L$, el empalme contrario lleva desde $b$ hasta $F$ y da
$$
       L\le h_b(u)+B_b^F(u)
          < h_b(u)+B_b^G(u)-\ell=R-\ell .
$$
Esto prueba (OrdenEncuentros), incluso cuando algún acceso cruzado falta porque el propio empalme produciría tal acceso. Para la consecuencia sobre subintervalos, si ambos caminos tocasen a $\chi$ en ambos, se obtendrían las dos orientaciones incompatibles. $\square$

El lema concluye que uno de los caminos es disjunto de $\chi$ en la parte indicada. Por sí solo no asegura que sea disjunto de una banda que contenga a $\chi$.

## 6. Tiempo pasado en un tubo angosto prefijado

**Lema bajo la potencia $p=11/4$.** Trabajamos en la recta con relojes ordinarios de tasa uno en una losa de duración $S\ge1$. Tomemos $s$ en un compacto interior $K$ con potencia de presión $11/4$ localmente uniforme, disponible bajo (CU) por [objetivo](objetivo.md) §§79–80. Fijemos un conjunto medible determinista $\mathcal T\subset\mathbb Z\times[0,S]$ con a lo sumo $S^{1/20}$ sitios en cada sección temporal y una lista determinista $D$ de a lo sumo $S^2$ destinos en el corte final. Para un camino $\pi$ que parte de $x$ y termina en $y$ escribimos $H(\pi)$ para su número de cobros y
$$
       Z(\pi)=H(\pi)+s(y-x)-S v(s),\qquad
       U(\pi)=\int_0^S\mathbf1_{\{(\pi(u),u)\in\mathcal T\}}\,du .
$$
No fijamos la posición de entrada. Para todo $m>0$,
$$
 \boxed{\displaystyle
  \mathbb P\left\{\exists\pi:\ y\in D,\quad
               Z(\pi)\ge-S^{2/5},\quad U(\pi)\ge S/2\right\}
                 \le C_{K,m} S^{-m}.}
 \tag{TuboPrefijado}
$$
No se exige regularidad en el desplazamiento de las secciones del tubo. Se admiten constantes fijas en los límites del número de sitios, del número de destinos y del déficit, y cualquier fracción positiva fija en vez de $1/2$.

**Prueba.** Sea $V$ el volumen de $\mathcal T$ para conteo por Lebesgue. Sumamos en $\mathcal T$ un proceso independiente de tasa $\lambda=S^{-11/20}$. La ley de los relojes aumentados tiene densidad $D_+=e^{-\lambda V}(1+\lambda)^{N(\mathcal T)}$ respecto de la ley ordinaria, con
$$
                \mathbb E D_+^2=e^{\lambda^2 V}
                    \le \exp(S^{-1/20}).
$$
En el suceso considerado se fija un camino testigo usando los relojes iniciales. Se puede tomar el primero en un orden medible de listas, pues los conos hacia la lista finita de destinos son casi seguramente finitos. Condicionalmente en esos relojes, la cantidad de puntos nuevos en su fila ocupada tiene ley de Poisson de media $\lambda U(\pi)\ge S^{9/20}/2$. Se cobran todos sin alterar ningún avance del camino. Para $S$ grande con probabilidad condicional al menos $1/2$ hay $S^{9/20}/4$ o más. En ese caso el nuevo premio centrado es al menos $S^{9/20}/8$.

Para el máximo con entrada lineal corregido en el destino $y$, $W_S^y(s)=\max_x\{H_{0,S}(x,y)+s(y-x)\}$, por [A] (Sand) con $\theta=S^{-4/11}$,
$$
    \mathbb E\exp\{\theta (W_S^y(s)-S v(s))\}
        \le \exp\{S\Delta_\theta(s)\}\le C_K .
$$
En la ley ordinaria, por unión sobre $D$ y Markov,
$$
       \mathbb P\left\{\max_{y\in D} W_S^y(s)
                     \ge S v(s)+ S^{9/20}/8\right\}
               \le C_K S^2\exp(-S^{19/220}/8).
$$
El exponente positivo es $9/20-4/11$. Cauchy con la densidad $D_+$ da una cota menor que cualquier potencia para este último suceso en la ley aumentada. Por la ganancia condicional, el suceso de (TuboPrefijado) cuesta a lo sumo el doble de esa cota. Los cambios por constantes fijas sólo modifican los factores numéricos. $\square$

### 6.1. Uso con un tubo elegido a partir de un óptimo

Fijemos la entrada y los datos exteriores a la losa, independientes de sus relojes. Elijamos un óptimo $\chi$ hacia un destino fijo mediante un desempate entre certificados que no dependa de los relojes ajenos al certificado. Un certificado especifica las marcas cobradas en orden y la elección de predecesor en cada una. Una trayectoria puede omitir puntos de su propia fila cuando no avanza. En un máximo se incluyen todos los puntos cobrables sin modificar la trayectoria. Basta ordenar los empates por una regla determinista sobre las listas, por ejemplo por el orden lexicográfico de sus datos. El cono finito y la lista vacía para la trayectoria vertical sin cobros permiten hacer la selección de forma medible.

Condicionalmente en el certificado elegido, cualquier prueba creciente sobre los relojes **restantes** tiene probabilidad a lo sumo la que tiene con relojes frescos sobre toda la losa. La prueba puede depender del certificado, que se deja fijo en esa comparación. Para justificarlo se integra la lista elegida por Mecke múltiple, separando su longitud, sus filas y las decisiones en cada paso. Fijada la lista insertada, el suceso de que sea la elegida es decreciente en los puntos restantes. En efecto un rival de mejor premio o de igual premio y desempate preferente conserva su certificado al agregar puntos. Por Harris el producto de la indicadora de selección y la indicadora de la prueba creciente tiene esperanza acotada por el producto de sus medias. La comparación se integra sobre listas y da la cota condicional para casi todo certificado. Harris se puede aplicar en la losa numerable tomando conteos en refinamientos finitos de celdas. Para una función creciente, la esperanza condicional dados los conteos es creciente en ellos por acoplamiento de los puntos uniformes dentro de cada celda. Se pasa al límite por convergencia de martingalas.

En particular (TuboPrefijado) sigue siendo válido para la búsqueda de una trayectoria que **no usa marcas de $\chi$** en la losa considerada, con tubo y destinos elegidos en función del certificado de $\chi$ y de los datos exteriores. Basta usar como prueba en los relojes restantes la existencia de una lista que certifique las cotas y la ocupación del tubo. Es creciente, pues los puntos adicionales se pueden omitir. Si sólo se requiere disyunción en un subintervalo determinista, se aplica el lema a la trayectoria restringida a ese subintervalo, tomando allí $S$ como duración y exigiendo allí las cotas de premio, lista y ocupación. La comparación de Harris se hace con el certificado de toda la losa. No se está condicionando adicionalmente en que la trayectoria rival sea óptima ni en un suceso de buen comportamiento de los relojes restantes.

---

<a id="uniforme"></a>

## VIII. Estimación uniforme y conclusión

Fuente en [objetivo.md](objetivo.md).

## 81. Dos máximos a una arista de distancia

**Lema bajo (CU).** Vamos a demostrar una estimación sin factores logarítmicos. Se usan las potencias ya obtenidas en §§79–80 para controlar lo que puede cobrar un camino en una banda angosta. No se utiliza la presión cúbica.

### 81.1. Enunciado y organización de las cotas

Fijamos dos destinos ordinarios en $(0,0),(n,0)$, $n\ge1$, y el equilibrio entero de pendiente $s$ en un compacto interior $K$. Usamos $c=v'(s)$ y escribimos $V=v(s)$ para no confundir el flujo con la época del corte $v$. Se permite ampliar $K$ dentro del intervalo de (CU). En $v\in[-N,0]$, con $N$ finito arbitrario, sean $B_k^F,B_k^G$ los premios futuros sin centrar hacia esos dos destinos, como en §79. Sean $F,G$ sus alturas finales desde el equilibrio y $h_k=h_k(v)$ las alturas en el corte. Los cortes de Lebesgue casi seguramente no llevan una marca. Cuando se use un intervalo pasado se mantienen anclas desde antes de ese intervalo.

Con $j=i+1$ pedimos
$$
 J_i(v)=\{B_i^F,B_j^G\ \text{finitos},\
                       B_i^F+B_j^G>B_i^G+B_j^F\}.
$$
Este símbolo local para la condición de Monge se distingue de la distancia $J_\delta(s)$. Dados los relojes futuros y en $J_i(v)$ escribimos
$$
 b_{i,k}=\max(B_k^F-B_i^F,B_k^G-B_j^G),\qquad
 Y=h_i,\qquad D_i=\max_k(h_k+b_{i,k})-Y .
$$
Es una única lista de precios dada por el futuro. El precio puede ser $-\infty$. Se tiene $b_{i,i},b_{i,j}\ge0$. Para familias de sucesos $E=E_i(v)$ escribimos
$$
 \mu(E)=\int_{-N}^0\mathbb E\sum_i\mathbf1_{J_i(v)}\mathbf1_{E_i(v)}\,dv,\qquad
 M(z)=\mu(D_i\le z),\qquad A=\sup_{z\ge0}\frac{M(z)}{(1+z)^d}.
$$
Integrales de variables no negativas se denotan también por $\mu$. A $n,N$ fijos $A<\infty$ por el cono del primer destino. Probaremos, con un exponente absoluto $d$ fijo suficientemente grande,
$$
                  \boxed{ A\le C_K\quad\text{para todo } n,N .}
 \tag{AristaCercana}
$$

Tomamos $p=11/4$ por §80 y [I] (Vacio), $\xi=15/22$ y $\alpha=69/100$. Usaremos [candidato estricto](candidato_estricto.md) §§1–4 con esta elección. Se fija $z\ge0$ y se escribe $r=r_0\lceil1+z\rceil$ para un entero $r_0$ suficientemente grande que se elegirá al final. Servirán las escalas enteras
$$
       P=r^{20},\qquad W=10P,\qquad Z=W^4,\qquad
       L=Z^{12},\qquad S=2L^{30}.
 \tag{EscalasArista}
$$
Se trabaja siempre con las mismas escalas al comparar medidas para este $z$.

Llamaremos error a una cantidad no negativa acotada, para cada $q>0$, por $C_{K,d,q} r^{-q} A$. Toda suma de una cantidad polinómica en $r$ de errores con constantes uniformes sigue siendo un error. También lo es, **en intersección con $D_i\le u$ para $u$ polinómico en $r$**, el costo en $\mu$ de cualquiera de los siguientes fallos.

1. Una prueba de los relojes hasta $v$ en una losa de duración polinómica, eventualmente con auxiliares independientes, cuya probabilidad es menor que toda potencia inversa de $r$ a futuro e índice fijos, uniformemente en la entrada. Es (RecienteEstricto).
2. Que un gradiente en un sitio fijado por el futuro, incluso a una antigüedad polinómica, exceda en módulo una potencia positiva de $r$. Es (GradienteEstricto).
3. Que algún óptimo de equilibrio a un sitio fijado por el futuro, en un corte de antigüedad polinómica, se desvíe en las últimas $a$ unidades de tiempo más de $D a^\alpha$ de su característica, para $a$ que crece como potencia positiva de $r$. Es (TuboEstricto) y (TuboAnteriorEstricto). Se toma $D$ fijo localmente uniforme.

Estos controles se usan antes de condicionar en ningún ganador. Las constantes de los errores no dependen de $n,N,z,r_0$. La magnitud $A$ en los errores se refiere siempre a la misma pareja $n,N$ y pendiente, aun si el pasado consultado se extiende antes de $-N$.

### 81.2. Apartar a los competidores lejanos sin elegir ganadores de lado

Sea $E=E_i(v)$ el suceso formado por las siguientes cotas, todas con la misma $Y=h_i$,
$$
 \begin{array}{rll}
      h_k+b_{i,k}\le Y-3r &&(|k-i|>W),\\
      h_k\le Y+Z,\qquad b_{i,k}\le Z,\qquad
                      h_k+b_{i,k}\le Y+Z &&(|k-i|\le W).
 \end{array}
 \tag{RestriccionesArista}
$$
En particular $D_i\le Z$. Afirmamos
$$
                         M(z)\le C\mu(E)+\text{error}.
 \tag{AcercarArista}
$$

Para cada arista por separado añadimos un Poisson de tasa $12r/P$ en el tubo de §81.1 hacia $i$ en las últimas $P$ unidades. Si $D_i\le z$, fuera del error de confinamiento, un óptimo original hacia $i$ permanece en el tubo. Condicionalmente en los relojes originales se pueden cobrar sin cambiar los avances todas las marcas nuevas en la trayectoria ocupada. Con probabilidad al menos $3/4$ se ganan al menos $6r$.

Fuera de errores, ningún sitio a distancia mayor que $W$ puede mejorar, y todas las mejoras en los demás sitios cuestan a lo sumo $C P^2$ en altura. En efecto, para propagar una modificación se parte dentro del tubo, que cae en $[i-2P,i+2P]$, y se avanza hacia la derecha. La cadena de primeras marcas en las filas siguientes bajo tasa a lo sumo dos excluye el avance adicional de $8P$ salvo un fallo exponencial en $P$. Además el máximo de cobros hacia cada sitio a distancia $\le W$ en la losa aumentada es a lo sumo $40P$ salvo tal fallo por la cuenta de palabras. En las filas a distancia $\le 60P$ al inicio de la losa y en el corte original podemos exigir $|\eta|\le P$ por §81.1. Esto da el costo $C P^2$ comparando con la vertical desde el mismo sitio de llegada. También $|h_k-Y|\le C P^2$ inicialmente en $|k-i|\le W$, y por $D_i\le z$ queda $b_{i,k}\le z+C P^2$ allí.

Así se cumple $E$ en el ambiente aumentado, pues $z\le r$ y $Z$ domina a $P^2$. Para volver a la ley ordinaria la densidad es $D_+=\exp(-\lambda U)(1+\lambda)^m$ con $\lambda=12r/P$, volumen $U\le C P^{1+\alpha}$ y conteo $m$. Se tiene $\lambda^2 U\le C r^2 P^{\alpha-1}$ que decrece como una potencia de $r$. La probabilidad de $D_+>2$ **bajo la ley aumentada** es menor que toda potencia inversa de $r$, pues la media de $\log D_+$ allí es $O(\lambda^2 U)$ y basta la cola de Poisson a distancia constante por $1/\lambda$ de la media. Como prueba de los relojes y las adiciones se descuenta en la medida original bajo $D_i\le z$ por §81.1. Con $D_+\le2$ basta dos veces la probabilidad ordinaria de $E$, lo que prueba (AcercarArista).

### 81.3. La trayectoria elegida y las cajas de la losa

Fijamos la entrada en $v-S$ y el futuro posterior a $v$. En la losa $[v-S,v]$ elegimos un óptimo $\chi$ hacia $i$ por una regla fija de prioridad entre certificados, como en [extinción de marca](extincion_marca.md) §6.1. Un certificado especifica la lista ordenada de marcas cobradas y las decisiones de avance o permanencia. Puede omitir cobros verticales. Al maximizar se incluyen todos los posibles. Se toma por ejemplo el orden lexicográfico entre listas empatadas, con un orden fijo para la lista vacía. Se ancla la entrada en un sitio determinista.

**Forma de condicionamiento utilizada en lo que sigue.** Integramos por Mecke múltiple la lista de $\chi$, incluyendo la posibilidad de cero marcas. En cada integrando se fija una lista admisible $\pi$, con su valor $Y_\pi$ desde la entrada y su trayectoria, y se insertan sus puntos en un Poisson de fondo ordinario. Llamemos $D_\pi$ al suceso de que la lista quede elegida y se verifique $E$. Este suceso es decreciente en los puntos de fondo.

En efecto la selección prohíbe certificados mejores o empatados con prioridad, y en las restricciones se puede sustituir $Y$ por $Y_\pi$. Los únicos requisitos sobre alturas restantes son superiores. A futuro fijo los precios son constantes. Al reintegrar, la suma de las masas de $D_\pi$ da exactamente la probabilidad de $E$, porque hay una única lista elegida, incluyendo las decisiones. Se puede trabajar primero con cada longitud, palabra de decisiones y secuencia de filas, sobre el simple de tiempos estrictamente ordenados, y sumar por Tonelli. Conos finitos garantizan la selección, aun después de insertar una lista finita. No condicionamos simultáneamente en el buen comportamiento del resto de los relojes.

Dividimos la losa en $S/L$ tramos de duración $L$. En coordenada lateral $x-i+c(v-t)$ para una fila $x$ al tiempo $t$, usamos en cada tramo bandas de anchura $\lceil L^\alpha\rceil$ con extremos en los múltiplos de esa anchura. Conservamos todas las cajas así formadas cuya banda interseca $[-D_1 S^\alpha,D_1 S^\alpha]$, donde $D_1$ es grande fijo. Se adopta una partición semiabierta para las medidas. La unión determinista $\mathcal B$ tiene volumen $\le C S^{1+\alpha}$. Para una lista fija $\pi$ retiramos todas las cajas cuyo cierre toca la trayectoria, incluyendo ambos sitios en un avance y ambos lados de un corte temporal. Escribimos $\mathcal U_\pi$ para la unión de las cajas retiradas y $\mathcal R_\pi=\mathcal B\setminus\mathcal U_\pi$. No hay puntos de la lista en $\mathcal R_\pi$.

Llamamos regular a la lista si en cada tramo toca a lo sumo $C_0$ cajas conservadas, para una constante grande fija. Cuando es regular las secciones de $\mathcal U_\pi$ tienen a lo sumo $C L^\alpha$ sitios. La masa $\mu(E,\ \chi\text{ no regular})$ es un error. En efecto por el tubo de longitud $S$ hacia $i$ basta considerar sitios a distancia $\le 3S$ de $i$ en todos los cortes. El prefijo a cada corte es óptimo hacia su sitio. Aplicando los tubos de duración $L$ en todos esos sitios y en los $S/L$ extremos derechos deterministas de los tramos, cada tramo recorre en la coordenada lateral un intervalo de longitud $\le 2D L^\alpha+2$. Se usa §81.1 con $D_i\le Z$.

### 81.4. Excluir un rival que pasa mucho tiempo fuera de las cajas visitadas

Para $\pi$ fija, sea $Q_\pi$ la existencia de una trayectoria desde la entrada de la losa a alguna fila $|k-i|\le W$ en $v$, de valor final al menos $Y_\pi-2Z$ incluyendo la altura de entrada, que ocupe $\mathcal R_\pi$ por tiempo al menos $S/4$. Se admiten en este ensayo todos los relojes, incluso las marcas de $\pi$. Afirmamos
$$
                  \mu(E)\le 4\mu(E,\ Q_\chi^c)+\text{error}.
 \tag{ExteriorArista}
$$

En el integrando de Mecke aumentamos la intensidad del fondo en $\mathcal R_\pi$ en $\lambda=40Z/S$. Denotamos por $\mathbb P_+$ esta ley y $\mathbb P$ la ordinaria en el fondo. Como $D_\pi$ es decreciente, si ocurre tras la adición ya ocurría antes. Si antes se tenían $D_\pi$ y $Q_\pi$, elegimos un testigo de $Q_\pi$ antes de mirar los puntos adicionales. Durante la ocupación exterior se pueden cobrar sobre él marcas adicionales de media al menos $10 Z$ sin cambiar sus avances. Con probabilidad $\ge1-Ce^{-c_1 Z}$ el nuevo premio con entrada supera $Y_\pi+Z$, violando $D_\pi$ aun si la lista sigue elegida. Por adición independiente,
$$
       \mathbb P_+(D_\pi)\le
             \mathbb P(D_\pi\cap Q_\pi^c)+Ce^{-c_1 Z}\mathbb P(D_\pi).
 \tag{AumentoExterior}
$$
El cambio de ley es sobre el fondo antes de imponer $D_\pi$.

Para el minorante de la izquierda usaremos la densidad de $\mathbb P_+$ respecto de $\mathbb P$, que es
$$
           \mathcal Z_\pi=\exp(-\lambda|\mathcal R_\pi|)
                                  (1+\lambda)^{N_{\rm fondo}(\mathcal R_\pi)} .
$$
Al reintegrar sobre $D_\pi$ el conteo de fondo allí es el conteo **completo** del ambiente en $\mathcal R_\chi$ porque se quitaron todas las cajas tocadas por el certificado.

En el ambiente completo ordinario pidamos que para la unión $\mathcal B$ y cada caja por separado el conteo se aparte de su volumen $U$ a lo sumo en $(1+\sqrt U)\log^2 S$. Por Chernoff y el número polinómico de cajas el fallo bajo $E$ es un error por §81.1. En este éxito, simultáneamente para toda lista regular elegida,
$$
 \begin{aligned}
  |\log\mathcal Z_\chi|
   &\le C\lambda^2 S^{1+\alpha}
      +C\lambda\log^2 S\left(S^{(1+\alpha)/2}
                                      +(S/L)L^{(1+\alpha)/2}\right)\\
   &\le C Z^2 S^{\alpha-1}
         + C Z\log^2 S\left(S^{(\alpha-1)/2}+ L^{(\alpha-1)/2}\right)=o(1).
 \end{aligned}
$$
Se restaron del conteo de la unión sólo las cajas retiradas, a lo sumo $C_0 S/L$. En particular $Z L^{(\alpha-1)/2}=Z^{-0.86}$. No se usó concentración de un conteo de Poisson condicional en la elección del camino. Reintegrando las densidades sobre $D_\pi$ y descartando listas no regulares y los fallos de conteo, el lado izquierdo de (AumentoExterior) integrado es al menos $\mu(E)/2$ menos un error. El término exponencial es un error porque $\mu(E)\le(1+Z)^d A$. Queda (ExteriorArista).

### 81.5. Excluir un rival disjunto que permanece cerca

En cada una de las dos mitades de duración $a=S/2$, llamemos $Q_\pi^{\rm int}$ al suceso, unido sobre ambas mitades, de que haya en ella una trayectoria que cumpla las siguientes condiciones.

1. No cobra ninguna de las marcas de $\pi$ en esa mitad y termina en una fila a distancia $\le 3S$ de $i$.
2. Ocupa $\mathcal U_\pi$ durante al menos $a/2$ en la mitad.
3. Su premio $g$ en esa mitad y su desplazamiento $m$ satisfacen $g+s m-a V\ge-a^{2/5}$.

Se cumple
$$
                       \mu(E,\ Q_\chi^{\rm int})\le\text{error}.
 \tag{InteriorArista}
$$
Descartamos las listas no regulares como en §81.3. Para cada lista regular fija esta prueba es creciente sólo en el Poisson de fondo, pues se realiza con una lista de marcas disjunta de la de $\pi$. Por Harris su intersección con $D_\pi$ cuesta a lo sumo $\mathbb P(D_\pi)$ por la probabilidad fresca de la prueba. En cada mitad $\mathcal U_\pi$ es ahora una banda determinista de secciones de tamaño $\le C L^\alpha\le a^{1/20}$, y hay $\le a^2$ destinos. Por (TuboPrefijado) de [extinción de marca](extincion_marca.md) §6 el costo fresco es menor que toda potencia inversa de $a$. Reintegrando y usando $\mu(E)\le(1+Z)^d A$ se obtiene (InteriorArista).

El mecanismo de (TuboPrefijado) requiere una potencia previa suficientemente alta. Con $p=11/4$ una adición de tasa $a^{-11/20}$ en la banda tiene densidad acotada en segunda norma y permitiría ganar al menos $a^{9/20}/4$ con probabilidad condicional al menos $1/2$. Esto excede el déficit y la escala $a^{4/11}$ de la cola exponencial de la recta libre por [A] (Sand). La ocupación de media duración basta. La estimación se aplica en cada mitad desde un origen libre, sin restringir las marcas del certificado que el rival hubiera querido usar en la otra mitad.

### 81.6. Comprobaciones ordinarias para los caminos de los dos lados

En $E$ imponemos además, a costo de un error, las siguientes propiedades en el ambiente completo.

- Se cumple $|h_j-Y|\le r$ por (GradienteEstricto).
- Todo óptimo de equilibrio hacia $|k-i|\le W$ permanece en $\mathcal B$ y termina cada mitad a distancia $\le 3S$ de $i$. Esto se sigue del tubo de duración $S$ y $W=o(S^\alpha)$, eligiendo $D_1>D+2$ en §81.3.
- Cada uno de tales óptimos tiene premio centrado en cada mitad al menos $-a^{2/5}$.

Para la última propiedad, por los tubos de duración $a$ en las dos mitades, aplicados a los destinos de la lista completa de radio $3S$, basta considerar desplazamientos $m$ con $|m-ca|\le D a^\alpha$. Cada tramo es óptimo punto a punto. Para esos pares de extremos elegimos $s'$ en el margen con $v'(s')=m/a$, por (CU). La pérdida determinista al pasar de $a v(s')-s'm$ a $aV-sm$ es $O(a^{2\alpha-1})=O(a^{0.38})$. Por [F] (Pu) en la dirección exacta a $s'$ el déficit de $H^+$ tiene normas de todo orden de tamaño $O(a^{4/11})$. En efecto, como en [F] §5.1, se toman $b=\varepsilon a^{-4/11}$ y $M_*=C_0 b^{-1/4}$ en (SupPu). Se fija $C_0$ grande por la potencia $11/4$ y luego $\varepsilon$ pequeño para $a M_* b^3\le1$. El costo $(M_*a)^{1/3}$ es $O(a^{4/11})$ y el margen de velocidades es fijo. La falta de acceso tiene costo exponencial por el cono, pues las velocidades quedan separadas de uno. Por Markov a orden arbitrario y unión en un número polinómico de pares, el fallo está cubierto por una prueba reciente de §81.1. Se aplica en $D_i\le Z$. No se evaluó una cota puntual en un extremo previamente sesgado por selección.

### 81.7. Aumento forzoso de un máximo

Para cada corte $u$ y nivel entero fijo $\ell$ usamos las dos clases de [extinción de marca](extincion_marca.md) §3, según $B_k^G(u)\le B_k^F(u)+\ell$ o $B_k^G(u)>B_k^F(u)+\ell$. Denotamos sus respectivos máximos de $h_k(u)+B_k^F(u)$ y $h_k(u)+B_k^G(u)$ por $L_\ell(u),R_\ell(u)$, con valor $-\infty$ en vacío. Ambos son no decrecientes por (MaximosNivel), también siguiendo cada continuación óptima como en §79.2. En el corte $v$ ponemos $D_k^*=B_k^G-B_k^F$ cuando hay al menos un acceso, permitiendo valores infinitos. Por Monge los valores están ordenados en el índice, pues dos accesos cruzados obligan a tener ambos accesos alineados.

En $J_i(v)$ tenemos $D_i^*<D_j^*$. Elegimos el entero $\ell$ más próximo a $b_*=B_j^G-B_i^F$ en $[D_i^*,D_j^*)$. Es medible en el futuro y deja $i$ a la izquierda y $j$ a la derecha.

En $E$ con las propiedades de §81.6 se cumple
$$
 \begin{aligned}
   &|\ell-(G-F)|\le 5Z,\qquad
          F-L_\ell(v)\le Z,\qquad G-R_\ell(v)\le Z+r .
 \end{aligned}
 \tag{MargenNivel}
$$
En efecto $D_i^*-b_*\le b_{i,i}\le Z$ y $b_*-D_j^*\le b_{i,j}\le Z$, por lo que se cambia $b_*$ a lo sumo en $Z+1$. Además
$$
     0\le F-Y-B_i^F\le Z,\qquad -r\le G-Y-B_j^G\le Z .
$$
En el segundo minorante se usó el competidor $j$. Estos competidores también dan los déficits en (MargenNivel). Por la primera línea de (RestriccionesArista), todos los ganadores de ambos lados están en $|k-i|\le W$. Para ellos $h_k\ge Y-Z-r\ge Y-2Z$, pues allí $b_{i,k}\le Z$.

Afirmamos que en estas condiciones, si tampoco ocurren $Q_\chi$ ni $Q_\chi^{\rm int}$, al menos uno de los dos máximos aumenta estrictamente en $[v-S,v]$. En efecto, de permanecer constantes, elegimos sendos ganadores en el corte $v-S$ y prolongamos por óptimos hacia los destinos correspondientes. Cada uno permanece en su lado y sus prefijos llevan la altura ordinaria en todos los cortes hasta $v$, por la constancia de los máximos. Terminan la losa en ganadores de sus lados. Por (OrdenEncuentros) de [extinción de marca](extincion_marca.md) §5 uno de los dos caminos evita a $\chi$ en una mitad entera. En particular allí no cobra marcas de $\chi$. En breve, si a través de $\chi$ se pudiera pasar de la rama izquierda a la derecha, resultaría $R_\ell-L_\ell\le\ell$ por empalme. Si se pudiera pasar en el orden contrario resultaría $R_\ell-L_\ell>\ell$. Tener encuentros de ambos caminos con $\chi$ en ambas mitades daría los dos órdenes.

El camino así obtenido alcanza una altura de al menos $Y-2Z$ y queda en $\mathcal B$. Por $Q_\chi^c$ su tiempo en $\mathcal R_\chi$ a lo largo de la losa es menor que $S/4$. Luego en la mitad disjunta pasa al menos $S/4=a/2$ en $\mathcal U_\chi$. El control de premio de §81.6 en esa mitad da $Q_\chi^{\rm int}$, contradicción.

### 81.8. Integrar sobre el corte

Se cuenta en una misma realización ordinaria, sin inserciones. Para cada $v$, los intervalos $[D_i^*,D_{i+1}^*)$ de las aristas estrictas son disjuntos. Por lo tanto para cada nivel hay a lo sumo una arista que lo elige. El número de niveles a considerar en toda la integral es a lo sumo $10Z+1$ por (MargenNivel), ya que $G-F$ es fijo.

Para cada nivel, los cortes donde aumenta algún máximo durante las últimas $S$ unidades y satisface (MargenNivel) tienen longitud total $\le 2S(2Z+1)$. En efecto se considera el último aumento de ese máximo hasta el corte, que tiene valor posterior a distancia a lo sumo $2Z$ de su cota final. Por integralidad y monotonía hay a lo sumo $2Z+1$ tales aumentos por lado. Cada uno se cobra durante $S$ unidades a lo sumo. La prueba admite un salto desde $-\infty$. Basta el cono finito desde $-N-S$, y el ancla puede fijarse al inicio de ese intervalo.

Con (AcercarArista), (ExteriorArista), (InteriorArista) y §81.6 se deduce
$$
       M(z)\le C_K S Z^2 + C_{K,d,q}r^{-q}A .
$$
El exponente de $r$ en $S Z^2$ es $80(12\cdot30+2)=28960$. Fijamos $d=30000$, luego $q=1$ y $r_0$ suficientemente grande para que el último coeficiente sea a lo sumo $1/2$ para todo $z$. Dividimos por $(1+z)^d$ y tomamos supremo, con $r\le2r_0(1+z)$. Se obtiene $A\le C'_K+A/2$ y queda (AristaCercana). $\square$

## 82. Regreso al primer desacuerdo

**Demostración de (Objetivo) bajo (CU).** La cota (AristaCercana) da sin pérdida la cota que faltaba en §79. En efecto para el integrando de §79.1, $I_i(v)>0$ exige $x<0$ y $e>d$ en la notación de las dos inserciones. Por [predicción del bit](prediccion_bit.md) §10 la arista verifica $J_i(v)$. Para recordar la estricticidad, en la igualdad de Monge con los dos accesos cruzados se tendría $B_i^F-B_j^F=B_i^G-B_j^G$. Como $a_F>0$ y $x<0$, resulta $d=(1+B_j^F-B_i^F)^+\ge e$, imposible. Además
$$
       F<H_i+B_i^F,\quad G<1+H_i+B_j^G,\quad H_i=h_i+f(\eta_i),
$$
luego $D_i\le f(\eta_i)$ por integralidad, con el déficit de §81.1. Por $I_i\le f(\eta_i)^2$, (GradienteEstricto) de [candidato estricto](candidato_estricto.md) y (AristaCercana) tenemos uniformemente en el horizonte $N>0$, entero $n\ge1$ y pendiente $s\in K$
$$
   \int_{-N}^0\mathbb E\sum_i I_i(v)\,dv
     \le \sum_{a\ge1} a^2\mu(D_i\le a,\ f(\eta_i)=a)
     \le C_K \sum_{a\ge1} a^2(1+a)^{30000}e^{-c_K a}<\infty .
$$
Para $a=1$ basta $M(1)$ y para $a\ge2$ se toma el umbral $a-2$ en (GradienteEstricto). Basta tomar $N=(1+n)^{60}$ y usar (CorteActividad). Alternativamente se usa convergencia monótona y (DeslizarActividad). En particular
$$
                         \sup_{s\in K,\,n\ge1} C_n(s)<\infty .
 \tag{ActividadAcotada}
$$

Repetimos §80.1 con $p=11/4$ que ya se dedujo de la cota logarítmica. Ahora la suma por partes da $\mathbb E XY\le C_K n$, y $\nu+1/p=8/15+4/11<1$. Tomando $\epsilon>0$ con $\nu+1/p+\epsilon<1$ se obtiene $\mathbb E Y^2\le C_K n$ para el gradiente con pesos triangulares. Aquí $Y$ vuelve a tener la notación de §80.1. Para un compacto interior $K$ se trabaja en una ampliación que incluye $s+\delta$ para $s\in K$, $0<\delta\le\delta_K$. El argumento de §80.2 da, en el acoplamiento de los dos equilibrios ordinarios con los mismos relojes,
$$
             \sup_{s\in K}\mathbb P\{J_\delta(s)>n\}
                         \le \frac{C_K}{n\delta^2},\qquad n\ge2 .
 \tag{PrimeraDiscrepancia}
$$
Con $n=\lfloor A/\delta^2\rfloor$ a $A>0$ fijo el límite superior al bajar $\delta$ es a lo sumo $C_K/A$. Por tanto
$$
   \boxed{\displaystyle
        \lim_{A\to\infty}\limsup_{\delta\downarrow0}\sup_{s\in K}
           \mathbb P\{J_\delta(s)>\lfloor A/\delta^2\rfloor\}=0 .}
 \tag{ObjetivoCU}
$$
El origen es un sitio fijo en un instante ordinario. No aparece hipótesis de renovación, independencia de salidas ni Palm en la deducción. Esto concierne a (Objetivo) de [I] condicionado a (CU). El enunciado no establece la regularidad (CU) ni identifica una distribución límite para la altura con $k-1\sim ct$. $\square$

---

<a id="corrientes"></a>

## IX. Consecuencias en tiempo ordinario y bajo Palm

Fuente en [objetivo.md](objetivo.md).

## 84. Consecuencias para las corrientes y la brecha de Palm

Aplicamos una última vez [auditoría del vacío](auditoria_vacio.md) §§1–5, ahora a (ObjetivoCU) y $p=3$. Así
$$
                         \Delta_b(s)=O_K(b^3).
 \tag{PresionFinal}
$$
Por [F] (EspP) con esta potencia, la suma espacial centrada de $n$ gradientes ordinarios tiene varianza $\le C_K n$ y colas de Bernstein. Si no hay discrepancias en las $n$ aristas, las dos sumas sin centrar coinciden y sus medias distan $n\delta$. Al menos una se desvía en $n\delta/2$. Por tanto, reduciendo $\delta_K$ si es preciso,
$$
          \boxed{\displaystyle
            \mathbb P\{J_\delta(s)>n\}\le C_K e^{-c_K n\delta^2}
           \quad(n\ge1,\ s\in K,\ 0<\delta\le\delta_K).}
 \tag{ColaFinal}
$$
Aquí y en lo que sigue los controles de las dos leyes marginales se aplican en una ampliación fija del compacto.

Sea $\mathcal T_\delta$ la espera del §2 en la fila cero, desde el instante ordinario. Para $y=s,s+\delta$ sea $X^y(t)=h_0^y(t)-h_0^y(0)$, incremento de corriente en unidades de altura. Para $t\ge1$
$$
           \|X^y(t)-tv(y)\|_4\le C_K \sqrt t .
$$
En efecto con $m_y=\lfloor t v'(y)\rfloor$ descomponemos el incremento centrado en
$$
 h_0^y(t)-h_{-m_y}^y(0)+ym_y-tv(y)
        \quad+\quad h_{-m_y}^y(0)-h_0^y(0)-ym_y .
$$
El primer sumando tiene cuarta norma $O_K(t^{1/3})$ por el argumento característico de §83.2 a potencia tres, usando [F] (Pu) en cuarta norma y tomando $q$ bastante grande para sumar las cuartas normas en las coronas. El segundo tiene cuarta norma $O_K(\sqrt t)$ por (EspP). Las medias de las dos corrientes difieren en al menos $c_K t\delta$ por (CU). En ausencia de desacuerdo de salida los incrementos son iguales. Así por Markov
$$
               \mathbb P\{\mathcal T_\delta>t\}
                     \le\min(1,C_K\delta^{-4}t^{-2}),\qquad t>0 ,
$$
aumentando la constante para $t<1$.

Bajo Palm **por eventos de desacuerdo de salida** sea $G$ el tiempo al siguiente evento, retomando la notación de §2. Por (Eventos) y Tonelli, sin independencia entre brechas,
$$
 \frac{\mathbb E_{\mathcal D}^*G^2}{2\mathbb E_{\mathcal D}^*G}
       =\int_0^\infty\mathbb P(\mathcal T_\delta>t)\,dt
       \le C_K\delta^{-2}.
 \tag{SegundoMomentoPalm}
$$

La intensidad es finita y estrictamente positiva por la compensación predecible con el indicador de transferencia y la diferencia estricta de flujos. La cota de la espera al hacer $t\to\infty$ y la estacionariedad garantizan eventos hacia ambos sentidos del tiempo. En particular la identidad de longitudes da $\mathbb E_{\mathcal D}^*G=1/a_\delta$, con $a_\delta$ la intensidad por eventos. También se obtiene directamente para $A\ge1$
$$
     \boxed{\displaystyle
      \sup_{s\in K}
      \frac{\mathbb E_{\mathcal D}^*(G-A/\delta^2)^+}
           {\mathbb E_{\mathcal D}^* G}\le C_K A^{-2}.}
 \tag{TruncamientoFinal}
$$
Es el control buscado inicialmente por la representación temporal. Tanto (SegundoMomentoPalm) como (TruncamientoFinal) son consecuencias de la prueba espacial. No intervienen como hipótesis en (ObjetivoCU). $\square$

---

<a id="vacio"></a>

## Apéndice. De la distancia a la presión

Fuente en [auditoria_vacio.md](auditoria_vacio.md).

## 1. Enunciado

Se supone (CU) en un intervalo abierto y se fija $2<p\le3$, $\gamma=(p+1)/(p-1)$. La ley es la del acoplamiento estacionario por los mismos relojes antes y después del instante inicial, desde un sitio ordinario, sin sesgo de Palm. Se usan $A,B$ para las alturas de pendientes $\rho$ y $\rho+\delta$, respectivamente. Por orden, $B_i(s)-A_i(s)$ es no creciente en $i$. Las alturas evolucionan sin volver a anclarlas dentro de la losa.

**Proposición.** Si $\Delta_b(\rho)=O(b^p)$ falla en un compacto interior, se pueden elegir pendientes móviles en un intervalo compacto interior un poco mayor y escalas

$$
m=\Delta_b(\rho)/b^p\longrightarrow\infty,\qquad
H=1/b,\quad t=1/\Delta_b(\rho),\quad R=\sqrt{tH},\quad d=H/R\longrightarrow0.
$$

Existen constantes $\tau,h,\lambda,\epsilon_*>0$, independientes del índice de la sucesión, tales que para $T=\tau t$, $\ell=\lfloor hR\rfloor$ y $\delta=\lambda d$, con probabilidad al menos $\epsilon_*$ **todo óptimo de $B$ hacia $(0,T)$ se encuentra con todo óptimo de $A$ hacia $(\ell,T)$**. En ese evento

$$
\eta_i^{\rho+\delta}(T)=\eta_i^\rho(T)\qquad(1\le i\le\ell).
\tag{1}
$$

Un encuentro significa ocupar el mismo vértice, incluyendo las posiciones inmediatamente anteriores e inmediatamente posteriores a las marcas. Si dos caminos se encuentran, se intercambian sus tramos finales. La suma de premios, incluidos los valores iniciales propios de cada camino, se conserva. Por lo tanto

$$
B_0(T)+A_\ell(T)\le B_\ell(T)+A_0(T).
$$

El orden da la desigualdad contraria y fuerza (1). Para esta implicación basta que se encuentre un par. La prueba dará la afirmación simultánea más fuerte.

Por estacionariedad, $\mathbb P(J_\delta>\ell)\ge\epsilon_*$. Además

$$
\delta^\gamma R=\lambda^\gamma m^{1/(p-1)}\longrightarrow\infty.
$$

En consecuencia el ajuste localmente uniforme de $\delta^\gamma J_\delta$, incluso (UnVacio) con un error suficientemente pequeño, implica la potencia de presión. En particular, para $p=3$, la escala de la contradicción excede $\delta^{-2}$ por un factor divergente.

## 2. Insumos de las notas y elección de escalas

Se toman como lemas previos la existencia, el orden y el flujo $v(s)$ de [A] §3, la cota cuadrática de [B] y el teorema de puentes [F] §2 (Pu). No se presupone ninguna estimación espacial a potencia crítica. En [A] el costo $1+(1-c)\eta^++c\eta^-$ tiene coeficientes estrictamente positivos. Al promediar desde la recta redondeada, (MinE) y Fatou fuerzan igualdad de costos en el límite. La unicidad del minimizador para $c=v'(s)$ fuerza densidad determinista, y (Can) fuerza el orden en cualquier acoplamiento estacionario de relojes comunes. Aquí sólo se requieren primer momento, estacionariedad conjunta e independencia respecto de los relojes futuros. En particular

$$
\mathbb E|\eta^s_0|=2(v(s)-1)-s
$$

es uniformemente acotada en los compactos usados. La demostración de abajo trata explícitamente la falta de acceso incluso en el paso de segundo momento.

Ampliamos el compacto del fallo a un intervalo compacto $I$ contenido en la región de (CU), dejando margen exterior para los desplazamientos. Como en [F] (Esc), para $\zeta\downarrow0$ se maximiza

$$
\min(1,\operatorname{dist}(s,\partial I))^{4000}\Delta_a(s)/a^p,
\qquad s\in I,\quad \zeta\le a\le a_0 .
$$

El máximo diverge. Escribimos $\rho,b$ para los maximizadores, $d_0=\min(1,\operatorname{dist}(\rho,\partial I))$, $M=m b^{p-3}$, $c=v'(\rho)$. La cota $\Delta_a(s)\le Ca^2$ da $b\to0$, $m\le C/b$, $d_0\gtrsim b^{1/4000}$, $t\gtrsim b^{-2}$, $d\lesssim\sqrt b$. En $I_*=[\rho-d_0/10^4,\rho+d_0/10^4]$,

$$
\Delta_a(s)\le 2m a^p\le 2M a^3\quad(b\le a\le a_0),\qquad
\Delta_a(s)\le 2M b^2a\quad(0<a<b).
$$

La segunda cota usa convexidad en $a$. En particular $M t=H^3$. Para $D\ge1$ fijo, (SupPu) vale con $b_*=b/(4D)$ y $M_*=2(4D)^2M$ hasta duración $2Dt$. Por (Pu) y la parábola de (ParPu), para $u=\theta t$, $0<\theta\le 2D$ fijo y $|k-cu|\le C_0R+2$,

$$
\left\|\big(uv(\rho)-\rho k-H^+(u,k)\big)^+\right\|_2
\le C_D\theta^{1/3}H + C (k-cu)^2/u.
\tag{2}
$$

Se sustituye por cero el premio inaccesible sólo para momentos. La probabilidad de falta de acceso es $O(e^{-c_1u})$ por el cono de Poisson. El margen en velocidades es suficiente porque $R/t=o(d_0)$ y $u^{-1/1000}=o(d_0)$ para cada $\theta$ fijo. Para $\theta\le 1$ se toma $D=1$ independientemente de $\theta$. Puede cambiar el índice a partir del cual vale la estimación. La pérdida parabólica cuenta por separado.

## 3. Excursión con dos extremos deterministas

Reproducimos una variante de [G] (PunQ) para dejar claro que no requiere la potencia mejorada. Habrá $\tau,z,\pi>0$ fijos y $n=c\tau t+O(R)$ determinista, posiblemente dependiente del índice, tales que

$$
\mathbb P\{H_{0,\tau t}(-n,0)+\rho n-\tau t v(\rho)\ge zH\}\ge\pi.
\tag{3}
$$

Para $D\ge1$ grande fijo, sean $s=Dt$, $N=\lceil R\rceil$, $I_j=[jN,(j+1)N)\cap\mathbb Z$, $k=\lfloor cs\rfloor$. Definimos

$$
Z_j=\exp\left\{b\max_{i\in I_j,\ x\in I_0}
[H_{0,s}(i,k+x)+\rho(k+x-i)-s v(\rho)]\right\}.
$$

El exponencial de $-\infty$ vale cero. En cada losa se traslada la partición por $k$. Para un destino final fijo en el bloque central, la exponencial del máximo con origen libre se acota por la suma sobre listas de bloques de los productos de sus máximos por losa. Independencia temporal, traslación, raíz de orden igual al número de losas y definición de la presión dan

$$
e^D\le \sum_{j\in\mathbb Z}\mathbb E Z_j.
$$

Para $s'=\rho,\rho\pm d$, el máximo en $k+I_0$ de $W_s^x(s')-s v(s')$ tiene momento exponencial a parámetro $2b$ a lo sumo $C e^{CD}$. En efecto, desde el destino ganador se prolonga durante $t$ hasta un sitio fijo cerca del centro más $ct$. El costo inclinado es $O(H)$ con probabilidad condicional al menos $1/2$ por (2), pues cambiar de $\rho$ a $s'$ sólo cuesta $O(td^2+dR)=O(H)$. La supermultiplicatividad en el tiempo da para el destino fijo la cota $\exp\{(s+t)\Delta_{2b}(s')\}\le e^{C(D+1)}$. Esta supermultiplicatividad se obtiene eligiendo primero el ganador de la última losa y prolongándolo hacia atrás de manera óptima en la primera losa independiente.

Por tanto $\mathbb E Z_j^2\le C e^{CD}$. Usando $s'=\rho-d\operatorname{sgn}(j)$, la corrección en el exponente es a lo sumo $C(1+D)-|j|$ por (CU) y $bdR=1$, así que $\mathbb E Z_j\le C e^{C'D-|j|}$. Se toma $D$ grande fijo. Fuera de $|j|\le (C'+2)D+3$ la suma es a lo sumo uno. Dentro, algún $j$ determinista tiene $\mathbb E Z_j\ge2e$. Cauchy–Schwarz da $\mathbb P(Z_j>e)\ge\pi_0>0$.

Partimos **ambos** bloques de ese par en intervalos de longitud $\lceil\varepsilon^{2/3}R\rceil$. Alguna pareja de intervalos retiene una probabilidad al menos $c_2\varepsilon^{4/3}\pi_0$ de contener un camino que supere $H$ de excedencia inclinada. Antes y después de la losa central añadimos dos losas independientes, cada una de duración $\varepsilon t$. Desde el centro del primer intervalo menos $c\varepsilon t$ y hasta el centro del segundo más $c\varepsilon t$, redondeando a enteros, se conectan los extremos elegidos con los relojes centrales. Por (2), el costo individual es a lo sumo $C\varepsilon^{1/3}H$ con probabilidad condicional al menos $3/4$, contando la falta de acceso como fallo. Se fija $\varepsilon$ pequeño para que la suma de los dos costos sea menor que $H/2$. Trasladando obtenemos (3) con $\tau=D+2\varepsilon$, $z=1/2$. Esta construcción evita invocar un tubo para (3).

## 4. Dos puntas próximas y un cambio pequeño de pendiente

Fijemos $T=\tau t$ y $n$ de (3). Para $x=0,\ell$ escribamos

$$
Y_x=A_x(T)-A_{-n}(0)+\rho(n+x)-T v(\rho),\qquad
\mathcal F=\sigma(A(0),B(0)).
$$

Tomamos las constantes iniciales de las alturas determinadas por sus gradientes. Se tiene $\mathbb E Y_0=0$ por estacionariedad y flujo. Por (3) e independencia de las marcas futuras,

$$
q_0(v):=\mathbb P(Y_0>vH\mid\mathcal F)\ge\pi\quad(v<z).
$$

También existe $d_*>0$ tal que $\mathbb P(Y_0<zH/2)\ge d_*$. En efecto, en acceso, $Y_0^-$ se domina por el déficit de (2) desde $-n$, de segunda norma $O(H)$. En falta de acceso se tiene $A_0(T)\ge A_0(0)$ y la primera media de $Y_0^-$ sobre esa excepción es $O(Te^{-c_3T})$, por independencia del perfil inicial. Para $r_*=\mathbb P(Y_0<zH/2)$ resulta

$$
0=\mathbb E Y_0/H\ge (z/2)(1-r_*)-C\sqrt{r_*}-o(1).
$$

Así se puede evitar un segundo momento del perfil en [I] (PerRec). En particular, para $v\in E=[z/2,3z/4]$,

$$
\mathbb E[q_0(v)(1-q_0(v))]\ge\pi d_*.
\tag{4}
$$

**Oscilación de los valores.** Para $0<h\le1$ fijo y $\ell=\lfloor hR\rfloor$ afirmamos

$$
\mathbb E|Y_\ell-Y_0|\le C\sqrt h\,H.
\tag{5}
$$

Por estacionariedad basta la estimación inicial. La probamos junto con la cota de máximos de [G] (UnPuR). A duración $u=h^{3/2}t$, con $x=\lfloor cu\rfloor$ y $|i|\le hR$, consideremos

$$
Z_i'=A_x(u)-A_i(0)+\rho(x-i)-u v(\rho).
$$

Para $i$ determinista la media es cero. Para cualquier $i$ elegido por el perfil inicial, la media de la parte negativa es a lo sumo $C\sqrt h\,H$. En acceso se aplica (2) condicionalmente, con $|x-i-cu|\le hR+1$ y $(hR+1)^2/u\le C\sqrt h\,H$. En falta de acceso se usa el camino vertical y se controla la diferencia de alturas iniciales por la suma de los valores absolutos de los gradientes desde $-\lfloor hR\rfloor$ hasta $x$, cuyo costo en media es $O(u)$ para cada $h$ fijo e índices suficientemente avanzados. El error de acceso multiplica esa cota por $O(e^{-c_4u})$ condicionando primero en el perfil inicial. Ninguna constante de (5) crece al reducir $h$.

Poniendo $X_i=A_i(0)-A_0(0)+\rho i=Z_0'-Z_i'$ y eligiendo $i$ que maximice $X_i$ se obtiene $\mathbb E\max_{|i|\le hR}X_i\le C\sqrt h\,H$. Como $\mathbb E X_\ell=0$, se concluye (5) por $\mathbb E|X_\ell|=2\mathbb E X_\ell^+$. Además, por traslación y concatenación de intervalos de longitud $\lfloor R\rfloor$, para $y=-\lfloor cT\rfloor$ y $L\ge1$,

$$
\mathbb E\max_{|i-y|\le 2LR}
[A_i(0)-A_y(0)+\rho(i-y)]\le CLH.
\tag{6}
$$

Basta sumar los máximos no negativos de los incrementos a partir de los extremos de los intervalos recorridos hacia cada lado con $h=1$.

**Localización y comparación.** Sea $D(i)=A_0(T)-A_i(0)-H_{0,T}(i,0)$, infinito en falta de acceso. Para $L$ mayor que una constante fija se tiene, salvo error $C/L+o(1)$, simultáneamente en $L_j=2^jL$, $j\ge0$,

$$
L_jR\le |i-y|\le 2L_jR\quad\Longrightarrow\quad D(i)\ge c_5 L_j^2 H .
\tag{7}
$$

En efecto, por el cono de Poisson se pueden descartar los orígenes con $|i-y|>C_0T$ salvo error exponencial, eligiendo $C_0$ grande. Para $L_jR\le C_0T$ se escribe

$$
H_{0,T}(i,0)-\rho i-Tv(\rho)
\le W_T^0(\rho+w)-Tv(\rho+w)
+C T w^2-w(-i-cT).
$$

Elegimos el signo de $w$ igual al de $-i-cT$ y $|w|=\theta_0 L_jd$, donde $\theta_0>0$ es pequeña fija según $C_0,\tau$ y el compacto ampliado. Los dos últimos términos suman a lo sumo $-c_6 L_j^2H$. Los dos máximos lineales centrados no superan $c_6 L_j^2H/4$ salvo error $C e^{-c_7 L_j^2}$. Para esto se usa Chernoff a parámetro $b$ y $T\Delta_b(\rho+w)\le2\tau$ cuando $\rho+w\in I_*$. Fuera de $I_*$ se usa $T\Delta_b(\rho+w)\le CTb^2=o(L_j^2)$, ya que $L_j^2\gtrsim t b d_0^2$ y $b=o(d_0^2)$. El término de perfil en (6) no supera $c_6 L_j^2H/4$ salvo error $C/L_j$. Finalmente, la parte negativa de $A_0(T)-A_y(0)-\rho y-Tv(\rho)$ tiene media $O(H)$ por (2) y el tratamiento de falta de acceso ya usado. Markov y suma geométrica prueban (7).

Sean $a$ un origen óptimo de $A$ hacia $(0,T)$ e $i$ cualquiera de los orígenes óptimos de $B$ hacia ese mismo destino. Si $U_j=B_j(0)-A_j(0)$, la optimalidad da

$$
0\le D(i)\le U_i-U_a .
\tag{8}
$$

En (7) se tiene $|a-y|\le LR$. La oscilación de $U$ en $|j-y|\le2L_kR$ tiene media a lo sumo $4 L_kR\delta$ por monotonía. Con $\delta=\lambda d$, la probabilidad de que alguna de estas oscilaciones alcance $c_5 L_k^2 H$ es a lo sumo $C\lambda/L$. En el complemento, (7) y (8) implican $|i-y|\le LR$. Aplicando Markov una vez más a la oscilación central obtenemos para cada $e>0$

$$
\mathbb P\{\exists\ i\text{ óptimo de } B\text{ hacia }(0,T):D(i)>e H\}
\le C/L+C\lambda/L+C L\lambda/e+o(1).
\tag{9}
$$

Así podemos asegurar que todos esos caminos, al valorarlos con $A$, son casi óptimos. La multiplicidad de orígenes no requiere ninguna unión sobre sitios.

## 5. Ocurrencia disjunta en la ventana final

Sea $\mathcal M$ el evento de encuentro entre **cada** par de óptimos indicado en la proposición. Si falla, hay un par que no se encuentra y en particular no comparte marcas cobradas. En $\{Y_0>(v+2e)H\}$, fuera de $\mathcal M$, de la excepción de (9) y de $\{|Y_\ell-Y_0|>eH\}$, las dos trayectorias dan certificados disjuntos para $Y_0>vH$ e $Y_\ell>vH$ en el mismo perfil $A$. En efecto la primera cobra el premio individual máximo desde su propio origen, al ser óptima para $B$, y al sustituir el perfil pierde a lo sumo $D(i)$ respecto del óptimo para $A$.

Condicionalmente en $\mathcal F$ los dos eventos son crecientes en las marcas futuras, ya que las marcas adicionales se pueden cobrar sin cambiar de fila. Para aplicar [H] §4.2 se acotan primero los orígenes a una caja finita que incluya ambos destinos. Se discretiza el tiempo por celdas con indicadores de ocupación independientes. A partir de cierto refinamiento casi seguramente no hay empates entre tiempos en esa caja y cada lista de marcas cobradas certifica todavía la excedencia. En bits de parámetros $p'\le1/2$ la inducción de ocurrencia disjunta usa, para el último bit, probabilidades de secciones $a_i,b_i$ de los eventos y $c_{ij}$ de sus ocurrencias disjuntas. Con bit uno a lo sumo un certificado lo usa y la intersección de las opciones contiene la ocurrencia disjunta con bit cero. De allí

$$
\mathbb P(\text{ocurrencia disjunta})
\le(1-2p')c_{00}+p'(c_{10}+c_{01})
\le (1-2p')a_0b_0+p'(a_1b_0+a_0b_1)
\le\mathbb P(\text{primero})\,\mathbb P(\text{segundo}).
$$

La última diferencia a favor del producto es $p'^2(a_1-a_0)(b_1-b_0)$. Se pasa al límite en la malla y se agotan los orígenes. El evento de que existan dos caminos testigos con marcas disjuntas es creciente en el conjunto de orígenes disponibles. No se condiciona en los óptimos elegidos ni en su localización.

Con $q_\ell(v)=\mathbb P(Y_\ell>vH\mid\mathcal F)$ y $r_9$ igual a la cota de error de (9), resulta

$$
\mathbb E q_0(v+2e)
\le\mathbb E[q_0(v)q_\ell(v)]
+\mathbb P(\mathcal M)+r_9+ C\sqrt h/e.
$$

La integral en la recta de $\mathbb E|q_0(v)-q_\ell(v)|$ es a lo sumo $\mathbb E|Y_\ell-Y_0|/H$ por Tonelli y el acoplamiento. Integrando en $E$, de longitud $|E|=z/4$, y usando (4), (5) y la monotonía de $q_0$ se obtiene

$$
|E|\pi d_*
\le 2e+C\sqrt h
+|E|\big(\mathbb P(\mathcal M)+r_9+C\sqrt h/e\big).
$$

Se fija primero $e$ pequeño, luego $h$ pequeño, después $L$ grande y finalmente $\lambda>0$ pequeña. Cuando el índice es suficientemente grande resulta $\mathbb P(\mathcal M)\ge\pi d_*/2$. Esto prueba la proposición.
