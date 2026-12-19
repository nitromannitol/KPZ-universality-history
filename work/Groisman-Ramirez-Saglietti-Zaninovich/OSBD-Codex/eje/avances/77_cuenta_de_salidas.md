# Número de intervalos de salida cerca del máximo

**13 de diciembre de 2026.** Para extender [75, (3)] a dos perfiles variables se necesita controlar las posibles salidas a la escala de la franja que se sustituye. Primero se acota la esperanza del número de intervalos necesarios. La selección se hará con el ambiente del prefijo, antes de revelar las franjas finales.

## 1. Datos y resultado

Fijemos $\nu\ge1$, $J\ge2$ entero y usemos la notación de [75, §2], en particular
$$
 \kappa=1/(30J),\quad p_0=10^6J,\quad
 \gamma_J=1/2-(1/4+1/2000)/J,\qquad
 m_b=\lfloor\ell^{1/(20J)}\rfloor .
$$
Aquí y para las dos notas siguientes pedimos
$$
                0<10^6(p_0+100)(\nu+1)\eta<\kappa .             \tag{1}
$$
Tomamos $0.95\ell\le\lambda\le1.05\ell$, $s_j=\sqrt\lambda j^{1/3}$ y $w_j=2\lambda j^{2/3}$. Llamamos ley real a las visitas o al libre de Poisson con sus propias tangentes de [74, §1]. Para la ley real y la browniana usamos como coordenadas los **desplazamientos físicos** de los tiempos desde la recta de pendiente $\lambda$. En las filas entre los niveles $i$ e $i+j$ escribimos
$$
      C_{i,j}(u,v)=D_{j,\lambda}(i\lambda+u,(i+j)\lambda+v).
$$
Se trata de las cantidades centradas de [74, §1] sin dividir. Se usa $-\infty$ para tiempos en orden inadmisible. Con tilde se indica el piso cero en la altura cruda si los tiempos son admisibles y el núcleo es de visitas. La ley se precisará en cada aparición. Para $m_b/3\le j\le\ell^\nu$ en un intervalo de desplazamientos de longitud $L w_j$ con $1\le L\le\ell^{300\eta}$, la distancia de [29, (1)] entre las leyes de $\widetilde C_{i,j}/s_j$ real y $C_{i,j}/s_j$ browniana es
$$
                  \le C\ell^{-\gamma_J}L^{p_0}\le \ell^{-1/3}.
                                                                    \tag{2}
$$
Es [75, (4)] por traslación y escala en los argumentos, pues $300\eta<1/(10000J)$ y $\gamma_J-300p_0\eta>1/3$. Las duraciones son comparables a $\lambda j$ en todo el cuadrado.

En altura $m\le\ell^\nu$ consideramos datos semicontinuos superiores deterministas $f,g_0$ de máximos reales sobre $I_m=[-R w_m,R w_m]$, con $R\ge1$ fijo. Pueden valer $-\infty$. Sus alturas están en unidades físicas, sin dividir por $s_m$. Sea $l$ entero con $m_b/3\le l\le m/2$. En la ley real pongamos
$$
    F_{m-l}(y)=\max_{x\in I_m}
       \{f(x)+\widetilde C_{0,m-l}(x,y)\},\qquad
    A_l(y)=F_{m-l}(y)+g_0(y),\qquad a_l=\max_{y\in I_m} A_l(y).
$$
Las variables son finitas en los máximos por el piso y las duraciones comparables. Los intervalos cerrados $[j w_l,(j+1)w_l]\cap I_m$, $j\in\mathbb Z$, no vacíos, se llaman celdas de nivel $l$. Una celda $I$ es activa si
$$
             \max_I A_l\ge a_l-T s_l,\qquad T=\ell^{10\eta}.
                                                                    \tag{3}
$$
Se cuentan ambos intervalos en una frontera compartida. Si $N_l$ es el número de celdas activas,
$$
                         \mathbb E N_l\le C\ell^{600\nu\eta}.   \tag{4}
$$
La constante puede depender de $\nu,J,\eta,R$. La prueba también vale si el prefijo es browniano. Para cualquier potencia positiva prefijada en (4) se puede tomar $\eta$ suficientemente chico antes de aumentar $\ell$. Los conjuntos de celdas activas son medibles con las primeras $m-l$ filas por [29, §1].
## 2. Una comparación a dos escalas próximas

Trabajemos en unidades propias de una banda de altura $j\in[m_b/3,\ell^\nu]$. Los argumentos de entrada están en $[-\ell^{4\eta},\ell^{4\eta}]$ y los de salida en un intervalo cerrado $I\subset[-2,2]$. Tomemos perfiles de prueba $f_0,g_1$ en esos intervalos como en [29, §1]. Para el núcleo $D$ en esas unidades se considera
$$
             X_D(y)=(f_0\star D)(y)+g_1(y),\qquad M_D=\max_I X_D .
$$
Sea $\ell^{-1/15}\le r\le1$ y cortemos $I$ por una malla regular de paso $r$, admitiendo piezas cerradas truncadas. Con $D$ real con piso o browniano, afirmamos
$$
       \mathbb E\,\#\{I_i:\max_{I_i} X_D\ge M_D-T\sqrt r\}
                                      \le C\ell^{40\eta}.        \tag{5}
$$

**Caso browniano, con margen $2T\sqrt r$.** Usaremos el argumento de [42, §3] con pendientes auxiliares de tamaño $\ell^{5\eta}$. Justificamos primero la uniformidad en la altura finita. Para $D=P_j$ se compara $H=f_0\star D$ en orden de incrementos con los dos movimientos estacionarios $L\preceq H\preceq U$ de [30, (1)–(3)], de varianza dos y derivas $-D_0,D_0$ con $D_0=\ell^{5\eta}$. Para cada $y$ fijo, el pasado de $U$ y el futuro de $L$ son independientes en incrementos. Las igualdades en ley valen antes de imponer el acierto de la comparación.

En efecto la construcción estacionaria de [30, §§2–3] vale en cada $j$ y aquí $D_0=o(j^{1/3})$. En la prueba de orden de [30, §4] se usan $K_0=\ell^{4\eta}$, $\Lambda=\log(2+\ell)$. En los dos extremos de salida el punto de comparación con desplazamiento $\pm D_0/2$ da valor al menos $D_0^2/5$ en la parte determinista, pues $D_0/j^{1/3}=o(1)$. Las dos desviaciones allí son $o(D_0^2)$ con fallo $O_A(\ell^{-A})$ por las colas de [30, §4]. Para el lado a excluir y $1/2\le t\le2$, con $t=1-2(x-y)j^{-1/3}$ la duración relativa, la parte lineal es a lo sumo $2D_0 K_0=o(D_0^2)$. Las cotas simultáneas brownianas y de [DOV, Prop. 2.7] de ese apartado con la nueva $\Lambda$ se absorben en la mitad de la pérdida cuadrática y $o(D_0^2)$, ya que $|x-y|\le C j^{1/3}$ en este rango. Para $t$ fuera de ese intervalo la pérdida de orden $j^{2/3}(1+t)$ absorbe los errores y la parte lineal por $D_0/j^{1/3}=o(1)$ y $j\ge\ell^\kappa$. Esto incluye $t=0$ por la duración nula. Se obtiene así la comparación simultánea con fallo de potencia arbitraria en $\ell$.

Para cada $I_i$ con $\max_{I_i}g_1$ finito sea $z_i$ el menor maximizador de $g_1$ allí. Los demás intervalos se omiten. Salvo fallo de potencia arbitraria la oscilación de $H$ en cada celda es $\le C\ell^{6\eta}\sqrt r$ por comparación, reflexión en ambos movimientos y unión en $O(1/r)$ tramos. Si el intervalo está a distancia de altura $\le2T\sqrt r$ del máximo, se requiere
$$
           H(z_i)+g_1(z_i)\ge H(z_j)+g_1(z_j)-3T\sqrt r
                               \qquad\text{para todo }j .
$$
En los incrementos desde $z_i$ hacia los otros puntos se usan las minoraciones por $U$ hacia el pasado y por $L$ hacia el futuro. Para cada $i$ son dos movimientos independientes con deriva $-D_0$ al alejarse de $z_i$. Se calculan las probabilidades para esta condición necesaria sin imponer el evento del encierro.

Agrupamos los representantes en listas de diámetro a lo sumo $D_0^{-2}$ y separación mutua al menos $\ell^{22\eta}r$. Bastan $C\ell^{32\eta}$ listas por división en intervalos de ese diámetro y clases de residuos de los índices de malla módulo $\lceil\ell^{22\eta}\rceil+3$. En una lista con $k$ puntos, sea $E_i$ el evento de que $z_i$ maximiza $B(z_j)+g_1(z_j)$ en la lista para un movimiento de varianza dos sin deriva. Las probabilidades suman uno por la ausencia de empates. En los incrementos gaussianos ordenados de la lista se agrega la deriva con el signo correspondiente a cada lado de $z_i$ y se aumenta el valor en $z_i$ por $3T\sqrt r$. La condición necesaria implica la de máximo tras ese aumento. La suma de los cuadrados de los cambios en las medias de los incrementos divididos por las varianzas es $\le C$, pues la deriva se paga por $C D_0^2$ por el diámetro y sólo a lo sumo dos incrementos cambian además en $3T\sqrt r$. El costo de éstos es $\le C T^2/\ell^{22\eta}$. Por Hölder con exponente $b>1$ y la densidad gaussiana trasladada se obtiene en la lista una suma de probabilidades a lo sumo
$$
              e^{Cb}\sum_i\Pr(E_i)^{1-1/b}\le e^{Cb} k^{1/b}
$$
más el costo de las excepciones. Con $b=\sqrt{\log\ell}$ esto es $\ell^{o(1)}$ porque $k\le C\ell^{1/15}$. La unión en las listas da (5) con margen doble.

**Ley real.** Para cada celda se sube $g_1$ en $2T\sqrt r$ sobre ese intervalo cerrado, obteniendo $M_D^{(i)}$. Este cambio conserva la semicontinuidad superior, también en los puntos de borde. Si se cumple la condición en (5) se tiene $M_D^{(i)}-M_D\ge T\sqrt r$. Por (2) las medias de ambos máximos cambian en $\le\ell^{-1/3}$ cada una al pasar a la ley browniana, usando el límite de umbrales hacia $-\infty$. Para la referencia el aumento es a lo sumo $2T\sqrt r$ por el indicador de la condición con margen doble. Por tanto la esperanza en (5) se acota por el doble de la ya estimada más
$$
                C\ell^{-1/3}/(T r^{3/2})=o(1).
$$
Esto prueba (5) uniformemente en los datos de ambos lados. A diferencia del cambio por un cociente de distribución, aquí se usó la prueba de medias con el dato aumentado en cada celda.
## 3. Relación entre niveles y filtración

Trabajamos con estimaciones simultáneas de [74] con $\kappa/4$ en lugar de $\kappa$ y la misma $\eta$ de (1). Se cubren las duraciones comparables y los grados de ventana que se usan a continuación. Los fallos cuestan $O_A(\ell^{-A})$ para todo $A>0$. En el acierto se pueden omitir los pisos en todas las ventanas con duración comparable por [74, (2)].

Si $m/2\le n<m$ y $\ell^\kappa\le d\le m-n$, para $x,y\in I_m$ tomemos el máximo
$$
       V(x,y)=\max_u \{ C_{0,n}(x,u)+\widehat C_{n,d}(u,y)\},
$$
donde cada franja es pura y puede ser de un tipo distinto. El segundo sumando se centra en la tangente de su ley. Entonces
$$
        |V(x,y)-C_{0,n}(x,y)|\le C\ell^{4\eta}s_d.              \tag{6}
$$
En efecto con $u=y$ basta [74, (2)] para el signo bajo. Para el alto se usa [74, (5)] con tiempos trasladados por $y$ y con entrada $x-y$. Se tiene $|x-y|\le C_R w_{n+d}$ por $n\ge m/2$. La segunda banda da la pérdida cuadrática de [74, §4]. El aumento total en unidades $s_d$ es a lo sumo, para $v=|u-y|/w_d$,
$$
         C\ell^{2\eta}\sqrt{1+v}+C\ell^\eta-c v^2/(1+v)
                              \le C'\ell^{4\eta}.
$$
El cálculo es simultáneo y también permite maximizar en $x$ sumando $f$ en ambas expresiones.

Tomemos dos niveles $l,h$ con $m_b/3\le l$, $2l\le h\le\min(m/2,\ell^{1/10}l)$. Aplicamos (6) con $n=m-h$ y $d=h-l$ a franjas de la misma ley real. Se obtiene
$$
                 \sup_{y\in I_m}|F_{m-l}(y)-F_{m-h}(y)|
                                 \le C\ell^{4\eta}s_h .         \tag{7}
$$
Por ello cada $y$ que atestigua (3) en el nivel $l$ también atestigua la actividad de toda celda que lo contiene en el nivel $h$. Aquí se usa $T s_l+2C\ell^{4\eta}s_h\le T s_h$ porque $s_l/s_h\le2^{-1/3}$.

Fijemos ahora una celda $I$ del nivel $h$ y veamos en cuántos intervalos de la malla de nivel $l$ que la cortan puede haber un testigo en $I$. Para todos los $y\in I$ representamos $F_{m-l}(y)$ por composición con las $d$ filas nuevas. Podemos restringir el corte $u$ al intervalo $I$ ampliado por $\ell^{2\eta}w_d$ por cada lado. En efecto para cada $x\in I_m$ se aplica [74, (4)] a las últimas $d$ filas de la banda pura. El desvío nominal desde $y$ en la interpolación es
$$
                    |x-y|\,d/(m-l)\le C_R w_d .
$$
La restricción retiene un óptimo, y se puede usar $\widetilde C$ en las dos piezas por viabilidad simultánea en todo el rectángulo. Los tiempos en el prefijo son comparables pues $m-h\ge m/2$, $d\le m/2$ y $\ell^{2\eta}m^{-1/3}=o(1)$.

Formamos siempre esta versión restringida con pisos en las piezas, incluso fuera del acierto. Condicionalmente a las primeras $m-h$ filas, la entrada es $F_{m-h}$ dada en el intervalo ampliado, extendiendo su fórmula en $y$ fuera de $I_m$ cuando sea necesario. Se deja el dominio de $x$ en $I_m$. En unidades $w_d,s_d$ con origen espacial en el centro de $I$, la entrada queda en $[-\ell^{4\eta},\ell^{4\eta}]$, la salida en $[-2,2]$ porque $w_h/w_d\le2^{2/3}$. Se añade $g_0/s_d$ en la salida, omitiendo $I$ si el máximo de $g_0$ allí es $-\infty$. Si un punto de la celda chica cumple (3), en el acierto también lo hace respecto del máximo restringido a $I$ y con margen $T s_l/s_d$ en unidades propias. El paso de las celdas chicas es $r=w_l/w_d\in[\ell^{-1/15},1]$, con $s_l/s_d=\sqrt r$. Se aplica (5) a la ley condicional de las filas nuevas sin imponer el acierto, y se multiplica por el indicador de actividad de $I$ en el nivel $h$, ya conocido en las primeras $m-h$ filas.

Sumando en $I$ y pagando el fallo global mediante el número determinista de celdas se obtiene, para cualquier $A>0$,
$$
                 \mathbb E N_l\le C\ell^{40\eta}\mathbb E N_h
                                           +O_A(\ell^{-A}).
$$
Basta contar una vez cada celda chica activa y el procedimiento puede sobrecontar en las fronteras. Si $l>m/4$, $N_l\le C_R$. En otro caso elegimos $h=\min(\lfloor m/2\rfloor,\lfloor\ell^{1/10}l\rfloor)$ y repetimos con $h$ en lugar de $l$. Para $\ell$ grande hay a lo sumo $\lceil11\nu\rceil+1$ pasos, pues en cada paso salvo el último se multiplica al menos por $\ell^{1/11}$. Esto da (4). En todo el argumento se condiciona en filas anteriores sólo para estimar una cantidad local que ya se definió sin imponer el evento de localización.
