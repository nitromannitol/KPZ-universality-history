# Capas enteras para una lista espaciotemporal

**14 de diciembre de 2026. Objetivo B.** A escala difusiva la actividad de la última lectura se puede comparar con la tasa media en tests suaves de todo el pasado de esa fila. Usar los extremos izquierdos de las capas retira exactamente la parte de contacto de orden uno.

## 1. Interpolación local

Ley ordinaria de [269], $r=r(c)$, $M=c^{-1/2}$ grande, $j=v(r)$. Sea $a=(x,t)$ y sea $\mathcal B$ una lista finita de puntas $b=(y,s)$ distintas entre sí y de $a$, con
$$
                              y\ge x,\qquad s\le t .
$$
Los puntos son deterministas. Leemos las alturas $h=(h_k)$ en ellos y en $a$, desde un ancla común. Sea $\phi$ una función de las alturas enteras, invariante por sumar una constante entera, con constantes de Lipschitz $L_b$ en cada una de las coordenadas $b\in\mathcal B$. Esto implica la cota $\sum_b L_b$ para la última coordenada. Usamos $e_k$ para los versores, $f_a=1+\eta_x(t)^+$ y
$$
                 \epsilon_M=\exp(-d\log M/\log\log M)
$$
para $d>0$ suficientemente pequeño. Se tiene
$$
 \boxed{\displaystyle
 \left|\mathbb E\sum_{l=0}^{f_a-1}\phi(h+l e_a)-j\mathbb E\phi(h)\right|
                           \le C\epsilon_M\sum_{b\in\mathcal B} L_b .} \tag{1}
$$
La constante es absoluta, sin pérdida en la separación, las épocas ni el número de puntos. La diferencia dentro del módulo es no negativa si $\phi$ es no creciente en todas las coordenadas $b$.

Se usan las versiones de 07–11 de la auditoría de densidad fija indicadas en [269, §1], la comparación (Origen) de 07 a precios fijos y las identidades de 09. El informe de 07 es `lecturas/encaje.md`, c8c9a1f144bbe9ea. En `../avances/auditoria_kpz/prueba/` se cotejaron además (Capas) de `03_equilibrio.md`, cf6eb30e13fe82ad, (Masa) de `04_listas.md`, 8498e4198f10e151, y (Retirada) de `17_contactos.md`, 054ba929901b8b99. La primera inspira el cálculo, que aquí se hace en la recta. Las otras dos cuentan con las revisiones favorables `lecturas/comun.md`, e25ef6f25cfe027f, y `lecturas/flujo.md`, 9e7821466d55b431, respectivamente. Lectura del 14 de diciembre. Las entradas de equilibrio y orden son las de [269] y [211]. No usamos la identificación de la varianza de [276, §4].

## 2. Las dos puntas del cálculo

Supongamos primero $\phi$ acotada y traslademos el primer tiempo a cero. Para la respuesta $A=h^i-h$ a la marca en la fila $i$ a tiempo $u\le t$ escribimos
$$
  P(h,A)=\sum_{w=1}^{A_a}\phi(h+(A-w)^+),\qquad
                      K(u)=\mathbb E\sum_i P(h,h^i-h).
$$
Una respuesta en una coordenada retirada, leída antes de $u$, es cero. Anclamos antes de las inserciones. Por el cono a horizonte finito y la ausencia de marcas ordinarias en los cortes, en el límite por la izquierda en $t$ sólo contribuye la fila $x$, y la respuesta en las demás coordenadas es cero. Así $K(t-)$ da el primer término de (1). Si todas las lecturas son simultáneas vale el mismo argumento. En cada horizonte finito la integrabilidad necesaria para límites y saltos se sigue de [269, (2)–(3)] y la cota de 09 después de (Rutas). En efecto para actuar a distancia $m\ge2$ las dos inserciones requieren una cadena con al menos $m-2$ avances ordinarios y a lo sumo dos avances omitidos. Con duración acotada por $T_*$, la unión cuesta $\le C(1+m)^2(1+T_*)^m/(m-2)!$. Las amplitudes simples y dobles se dominan a un tiempo dado por la suma de las dos actividades simples y en una unidad por las actividades al inicio más los crecimientos de los vecinos izquierdos. Basta aplicar Cauchy–Schwarz y sumar las colas.

En el otro extremo,
$$
                          \lim_{T\to\infty} K(-T)=j\mathbb E\phi(h). \tag{2}
$$
Precisamos (Retirada) para nuestra lista. Si la respuesta es común en todas las alturas, el test se conserva en cada capa. En otro caso alguna diferencia respecto de $A_a$ tiene módulo al menos uno. Por [269, (3)], truncando las actividades en los conos a $C_0\log(2+T)$, sustituir $K(-T)$ por $\mathbb E[L_a^*\phi(h)]$, $L_a^*=\sum_i A^a_i$, cuesta $o(1)$ con la lista y el precio fijos. En efecto el costo truncado es a lo sumo
$$
   2\|\phi\|_\infty C_0\log(2+T)
                     \sum_{b\in\mathcal B}\mathbb E\sum_i|A^a_i-A^b_i|.
$$
El complemento se paga con la norma segunda de $L_a^*$ y (2) de [269] con $C_0$ grande.

Dados los relojes posteriores a $-T$, el premio futuro hacia $a$ es una lista finita en el corte. Condicionalmente la media de $L_a^*$ vale $j$ por (Masa). Para cualquier lista determinista no vacía de soporte finito, el máximo de las alturas de equilibrio más la lista tiene incremento medio $j$ por unidad de tiempo por estacionariedad de diferencias. La compensación iguala esa tasa a la suma de las medias de sus respuestas a inserciones, que sólo pueden actuar en su soporte.

Truncamos a un intervalo finito de filas a tiempo cero que contenga los conos de las lecturas. El fallo tiene probabilidad arbitrariamente pequeña al elegir grande el intervalo y depende sólo de los relojes posteriores a cero, así que con peso $L_a^*$ cuesta exactamente $j$ veces esa probabilidad. En $-T$ introducimos entradas auxiliares a precios $r\pm\delta$ en acoplamiento ordenado, independientes conjuntamente de la entrada original y de los relojes posteriores. Las propagamos por los mismos relojes. En el intervalo fijado, a tiempo cero la entrada original propagada queda entre ellas en orden de gradientes salvo probabilidad $O_{r,\delta}(\exp(-d_{r,\delta}T^{1/3}))$. En efecto (Origen) para las tres velocidades estrictamente separadas y el cruce entre óptimos a filas vecinas dan ese orden, como en (Retirada). Para el comparador superior, el origen hacia $i$ está a la izquierda del original hacia $i-1$ y el cruce da $h_i^++h_{i-1}\le h_{i-1}^++h_i$. La otra desigualdad se recibe con los papeles intercambiados. Por la segunda norma de $L_a^*$ el fallo cuesta $o(1)$ también con el peso.

En el intervalo los auxiliares difieren en algún gradiente con probabilidad $O(\delta)$ por orden, integralidad y las medias. Con peso cuesta $j$ veces esa cantidad por (Masa), válida también dando ambas entradas auxiliares. En ausencia de los tres fallos se conserva $\phi(h)$ al usar la entrada auxiliar inferior en los mismos relojes. Esa evaluación tiene esperanza ponderada exactamente $j$ veces su esperanza ordinaria. Enviamos $T$ a infinito, después $\delta$ a cero y al fin ampliamos el intervalo. Esto prueba (2) sin una tasa simultánea de separación de precios.

## 3. Variación entre lecturas

En la arista $i,i+1$ y la notación vectorial de [276, §2], por (Intercambio) la variación al mover la inserción hacia delante se obtiene integrando y sumando en el fondo sin las dos marcas el término
$$
 P(H-U,U+d')-P(H-U,U)-P(H-X,X+d')+P(H-X,X).
$$
Aquí $d'$ es el vector llamado $d$ en esa nota. Las dos marcas en filas iguales o no adyacentes conmutan. En las adyacentes, integrar la marca real por Mecke da los dos cambios de orden con signos opuestos. Si $U_k>0$, $d'_k$ es el techo común $D_0$ de (Datos-arista) de 09. Para $w>D_0$ se cumple $(U+d'-w)^+=(U-(w-D_0))^+$ y para $1\le w\le D_0$ vale $U+(d'-w)^+$. Si $U_a=0$ sólo se cobran las últimas $d'_a$ capas. La suma se reduce a
$$
                   P(H-X,X)+P(H,d')-P(H-X,X+d').                   \tag{3}
$$
Se comparan los dos recorridos a nivel $H_a+z$, $-X_a\le z<d'_a$. Para cada coordenada $b$ todavía activa las alturas relativas a $H_b$ en el recorrido separado y en el unido son respectivamente
$$
 C_b(z)=
 \begin{cases}
     \max(-X_b,z),&z<0,\\
     (d'_b-d'_a+z)^+,&z\ge0,
 \end{cases}
 \qquad
 Q_b(z)=\max(-X_b,d'_b-d'_a+z).
$$
Las coordenadas retiradas son idénticas. Por [276, §2], si $d'_a>d'_b$ entonces $X_b=0$, con lo que $Q_b=C_b$. Si $r_0=d'_b-d'_a\ge0$, $Q_b\ge C_b$ con igualdad para $z\ge0$ y
$$
  \sum_{z=-X_a}^{d'_a-1}(Q_b(z)-C_b(z))
   =\sum_{z=-X_a}^{-1}\sum_{l=0}^{r_0-1}{\bf1}_{\{z+l\ge-X_b\}}
   =\sum_{l=0}^{r_0-1}\min(X_a,X_b+l)=D_{ab}.
$$
Esta es la suma entera de [276, (3)]. Por tanto (3) tiene el signo afirmado para un test decreciente en las otras variables. Su módulo está acotado por $\sum_{b\ \mathrm{activo}} L_bD_{ab}$. Para cada $b$ se integra sólo hasta su propia época $s$. El resultado de [276] da en total $\le C\epsilon_M\sum_b L_b$.

## 4. Pasar una lectura temprana

Al atravesar $s<t$ hacia adelante se suprimen las respuestas de sus destinos. Para cada uno sólo la inserción en su propia fila $y$ contribuye al cambio. Si $A^a_y$ es su respuesta en $a$, con $f_b=1+\eta_y(s)^+$ se paga a lo sumo
$$
  L_b\mathbb E\sum_{w=1}^{A^a_y}(f_b-w)^+
      \le L_b\mathbb E[f_b(f_b-1)/2]\le C L_b M^{-1/2}.
$$
La última desigualdad usa $\Pr(f_b>1)\le j-1=O(1/M)$ y [269, (2)]. El cambio es no negativo para el mismo test decreciente. La cota se puede reemplazar por cero si $y>x$ por falta de acceso. Sumando y usando (2) se prueba (1) para tests acotados. El recorte de los valores a $[-R,R]$ mantiene las constantes y el signo. Para quitarlo se usa la integrabilidad del producto de $f_a$ con la suma de los módulos de las diferencias de alturas y con $f_a$ mismo, por [269] y la finitud de la lista.

## 5. Varianza temporal

Para $Y_t=h_0(t)-h_0(0)-jt$ y $V(t)=\mathbb E Y_t^2$,
$$
                      0\le V'(t)-j\le C\epsilon_M,\qquad t>0.       \tag{4}
$$
En efecto con $a=(0,t)$, $b=(0,0)$ y $\phi=Y_t$, la diferencia de (1) vale $\mathbb E[(f_a-j)Y_t]+\mathbb E[f_a(f_a-1)]/2$. La identidad por compensación de [269, §3] da (4). La derivada es continua a tiempos positivos por ausencia de marcas fijas e integrabilidad de los supremos en intervalos acotados. En particular (4) controla **todas** las duraciones simultáneamente en cuanto a constantes, incluso las menores que una unidad. $\square$
