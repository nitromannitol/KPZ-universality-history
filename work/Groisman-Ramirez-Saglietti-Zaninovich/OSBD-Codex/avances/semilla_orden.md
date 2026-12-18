# Orden en la semilla y estados activos

**Resultado parcial sin (CU).** Damos un acoplamiento para el orden del ganador de [objetivo.md](objetivo.md) §11 cuando se ordenan las brechas de la penúltima fila. En particular recupera la monotonía tras dos filas para entradas bilaterales. Se exhibe luego un obstáculo en dos filas para propagar una hipótesis más fuerte por el estado presente de la semilla. Ambos argumentos usan sólo la semilla de esa referencia.

## 1. Un acoplamiento con cambio de reloj en el umbral

Sean $U_j$ los tiempos de llegada a niveles $j$ de una entrada desde una semilla, conocidos desde $j=a$, y $V_d$ los tiempos de salida de la fila siguiente. En la aplicación $a=m-1$, $U_j=\tau_{m-1}(j)$ y $V_d=\tau_m(d)$. Para $d\ge a+1$,
$$
r_{a+1}=U_a,\qquad V_d=P(r_d),\qquad
r_{d+1}=\min(V_d,U_d),
$$
con $P$ la primera marca posterior del reloj propio. En efecto la salida alcanza $d$ tras la primera marca precedida por el alcance de $d-1$ en su propia fila o en la anterior. Se considera activa la etiqueta $d$ si $V_d<U_d$, caso en que $V_d=r_{d+1}$. En el caso inactivo $V_d=V_{d+1}$, casi seguramente dado $U$. Admitimos también un inicio con $r_{a+1}\le U_a$ dado, y llamamos $X_a=U_a-r_{a+1}$ a su reserva.

Sean $c_d$ costos no crecientes, y consideremos el mayor índice que minimiza $V_d+c_d$ en $d\ge a+1$, suponiendo que el conjunto de minimizadores es no vacío y acotado casi seguramente. Para todo umbral $q\ge a+1$, la probabilidad de que este índice sea a lo sumo $q$ es no decreciente en $X_a$ y en cada brecha $U_j-U_{j-1}$, $j>a$, con los costos fijos.

**Prueba.** Hasta $q$ inclusive, para cada paso usamos una exponencial de tasa uno $E_d$ independiente y la misma en ambos sistemas. Escribiendo $X_d=U_d-r_{d+1}$ y $B_d=X_{d-1}+U_d-U_{d-1}$, se tiene
$$
r_{d+1}-r_d=\min(E_d,B_d),\qquad X_d=(B_d-E_d)^+,\qquad
\mathbf1_{\{d\text{ activa}\}}=\mathbf1_{\{E_d<B_d\}} .
$$
Se obtiene la ley correcta de los tres observables al consultar el reloj sólo hasta $r_{d+1}$, pues a partir de ese tiempo de parada su resto es fresco. En particular, los $E_d$ usados en los pasos inactivos son variables auxiliares y no se guardan como tiempos de llegada. En los dos sistemas se ordenan los incrementos de $r$, las reservas y los indicadores.

Para $d\le q$ sólo importan los candidatos activos. Un inactivo tiene un sucesor de costo total menor o igual y se elige el mayor índice en caso de empate. Restando $r_{q+1}$ en cada sistema, los candidatos activos anteriores valen
$$
c_d-\sum_{j=d+1}^{q}(r_{j+1}-r_j).
$$
Al aumentar las brechas y la reserva inicial sólo pueden agregarse candidatos y disminuir el mínimo de este grupo. Después de $r_{q+1}$ usamos un mismo reloj propio en las dos realizaciones, trasladado a los respectivos orígenes. Los tiempos relativos de entrada son $X_q+U_j-U_q$ para $j\ge q$, que están ordenados. Por la recursión inicial y la monotonía de $P$, todos los tiempos relativos de llegada desde $q+1$ están ordenados en el mismo sentido. Queda preservada la desigualdad estricta de los dos mínimos que define el suceso pedido.

En [objetivo.md](objetivo.md) (MinNivel), al comparar $k$ y $k+1$ se alinea el mismo nivel de entrada poniendo $d$ en el primer problema y $d+1$ en el segundo. Se pueden omitir en el segundo problema los índices adicionales más chicos, que sólo ayudan. Para $m=2$ las brechas de $U$ a comparar son las de una única fila de nacimientos, por lo que en ambos problemas son exponenciales independientes y pueden tomarse idénticas. Al omitir el primer índice del segundo problema su reserva inicial es no negativa y queda determinada por el reloj propio ya consultado y las entradas anteriores. El argumento da $D_s(k+1)\ge D_s(k)$ de (Respuesta). Para $m>2$ serviría ordenar en ley como vectores las brechas de $\tau_{m-1}$ desde el primer nivel accesible y las de la misma ley desplazadas en una unidad hacia niveles mayores. El acoplamiento del umbral no da este último orden.

## 2. Estados iniciales activos con exceso ordenado

En una semilla de dos filas, al alcanzar la segunda el nivel $d\ge2$, sea $z$ la altura de la primera menos $d-1$. Se usa el tiempo de parada $\tau_2(d)$ para ambos relojes. La brecha de salida al nivel siguiente y el nuevo estado tienen la regla
$$
(z\le0)\quad W=E,\quad z'=z-1+N(E),
\qquad
(z\ge1)\quad W=0,\quad z'=z-1,
$$
donde $E$ es exponencial de tasa uno y $N$ es un Poisson independiente de tasa uno. En efecto, al llegar a $d$, si la primera ya tiene altura al menos $d$, la marca de la segunda alcanza también $d+1$. En otro caso hace falta exactamente la marca siguiente de la segunda. Los empates de marcas tienen probabilidad cero. Al alcanzar $d=2$, $z$ tiene la ley geométrica $\mathbb P(z=j)=2^{-j-1}$ en $j\ge0$, por contar marcas de la primera durante la espera de la segunda. Para $d=3$ ambos estados $-1,0$ tienen probabilidad positiva.

**Obstrucción.** Numeramos las brechas futuras desde $W_1$. Entre los dos estados activos $z=-1$ y $z=0$, las brechas bajo $-1$ no dominan en ley como vector creciente a las de $0$. Esto sucede aunque una altura menor en la primera fila favorece la actividad inmediata. Para $L=20$ consideremos el suceso creciente
$$
\{W_1>3\}\ \cup\
\big\{W_1\ge2,\ \max_{3\le j\le L+1} W_j>0\big\}.
$$
En ambos sistemas $W_1$ es exponencial de tasa uno. Condicionado en $W_1=e$, el estado para la segunda brecha es $N(e)-2$ o $N(e)-1$, respectivamente. Partiendo del estado $h$ para esa segunda brecha, la probabilidad de que sean nulas las brechas tercera a $L+1$ vale
$$
Q(h)=
\begin{cases}
2^{h-L},&h\le0,\\
\mathbf1_{\{h\ge L\}},&h\ge1.
\end{cases}
$$
En la primera rama, después de la segunda brecha el estado es $h-1$ más una geométrica con la ley anterior y se pide que sea al menos $L-1$. En la rama restante se resta una unidad al estado por cada brecha nula.

Por ello en $2\le e\le3$ la diferencia de probabilidades condicionales del suceso creciente, tomando primero $-1$, es
$$
\mathbb E[Q(N(e)-1)-Q(N(e)-2)]
=\exp(-e)\left[2^{-L}\left(\tfrac14+\tfrac e2-\tfrac{e^2}2\right)
+\frac{e^{L+1}}{(L+1)!}\right]<0.
$$
Sólo contribuyen los conteos $0,1,2,L+1$. El paréntesis cuadrático no supera $-3/4$ y $2^{20}3^{21}/21!<1/100$. Fuera de ese intervalo la diferencia es cero. Esto prueba la obstrucción por integración.

Aquí se fijaron estados presentes de la propia semilla. Sigue sin decidirse el orden vectorial tras promediar con las leyes de los estados en dos niveles consecutivos. Tampoco queda refutado el orden de los ganadores, que sólo emplea una clase específica de sucesos crecientes de las brechas.
